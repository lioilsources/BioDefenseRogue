#!/usr/bin/env python3
"""Generuje položky z art/icons/manifest.json a art/fx/manifest.json v ComfyUI (Qwen-Image).

  COMFY_URL=http://<host>:8188 python3 art/generate.py icons <id> [<id> …]
  COMFY_URL=http://<host>:8188 python3 art/generate.py fx bg-arena-plice

Na SPARKu jen přes frontu: sparkctl exec <projekt> comfyui <min> "<název>" -- python3 art/generate.py …
Výstup jde do art/<sada>/drafts/ (v .gitignore) a hotové soubory se přeskočí, takže jde navázat.
Ikony dostanou i výřez BiRefNet (<id>_<seed>_cut.png), dlaždice zacelený šev (<id>_<seed>_seam.png):
posun o půl strany a img2img jen v kříži uprostřed. Závislosti: Pillow.
"""
import io
import json
import os
import sys
import time
import urllib.parse
import urllib.request
import uuid
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

ROOT = Path(__file__).resolve().parent
URL = os.environ.get("COMFY_URL", "http://127.0.0.1:8188").rstrip("/")
SEAM = 320          # px, šířka zaceleného pásu
SEAM_DENOISE = 0.95 # při 0,6 zůstala u výrazné struktury vidět hrana


def _get(path):
    with urllib.request.urlopen(URL + path, timeout=60) as r:
        return r.read()


def _upload(img, name):
    buf = io.BytesIO()
    img.save(buf, "PNG")
    b = uuid.uuid4().hex
    body = (
        f'--{b}\r\nContent-Disposition: form-data; name="overwrite"\r\n\r\ntrue\r\n'
        f'--{b}\r\nContent-Disposition: form-data; name="image"; filename="{name}"\r\n'
        f"Content-Type: image/png\r\n\r\n"
    ).encode() + buf.getvalue() + f"\r\n--{b}--\r\n".encode()
    req = urllib.request.Request(
        URL + "/upload/image", body, {"Content-Type": f"multipart/form-data; boundary={b}"})
    return json.load(urllib.request.urlopen(req, timeout=60))["name"]


def _run(graph):
    """Zařadí graf, počká a vrátí obrázky podle id uzlu."""
    req = urllib.request.Request(
        URL + "/prompt", json.dumps({"prompt": graph}).encode(),
        {"Content-Type": "application/json"})
    res = json.load(urllib.request.urlopen(req, timeout=60))
    if res.get("node_errors"):
        raise SystemExit(f"ComfyUI: {res['node_errors']}")
    pid = res["prompt_id"]
    while True:
        hist = json.loads(_get(f"/history/{pid}")).get(pid)
        if hist:
            if hist["status"]["status_str"] != "success":
                raise SystemExit("ComfyUI: " + str([
                    m[1].get("exception_message") for m in hist["status"]["messages"]
                    if m[0] == "execution_error"]))
            out = {}
            for node, o in hist["outputs"].items():
                for i in o.get("images", []):
                    q = urllib.parse.urlencode(
                        {"filename": i["filename"], "subfolder": i["subfolder"], "type": i["type"]})
                    out[node] = Image.open(io.BytesIO(_get("/view?" + q)))
            return out
        time.sleep(2)


def _base(prompt, negative, seed, denoise=1.0):
    """Stejné nastavení jako manifest.backend.sampler."""
    return {
        "unet": {"class_type": "UNETLoader", "inputs": {
            "unet_name": "qwen_image_fp8_e4m3fn.safetensors", "weight_dtype": "default"}},
        "clip": {"class_type": "CLIPLoader", "inputs": {
            "clip_name": "qwen_2.5_vl_7b_fp8_scaled.safetensors", "type": "qwen_image"}},
        "vae": {"class_type": "VAELoader", "inputs": {"vae_name": "qwen_image_vae.safetensors"}},
        "shift": {"class_type": "ModelSamplingAuraFlow", "inputs": {"model": ["unet", 0], "shift": 3.1}},
        "pos": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["clip", 0], "text": prompt}},
        "neg": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["clip", 0], "text": negative}},
        "ks": {"class_type": "KSampler", "inputs": {
            "model": ["shift", 0], "positive": ["pos", 0], "negative": ["neg", 0],
            "latent_image": ["lat", 0], "seed": seed, "steps": 20, "cfg": 2.5,
            "sampler_name": "euler", "scheduler": "simple", "denoise": denoise}},
        "dec": {"class_type": "VAEDecode", "inputs": {"samples": ["ks", 0], "vae": ["vae", 0]}},
        "out": {"class_type": "PreviewImage", "inputs": {"images": ["dec", 0]}},
    }


def generate(prompt, negative, seed, size):
    g = _base(prompt, negative, seed)
    g["lat"] = {"class_type": "EmptySD3LatentImage",
                "inputs": {"width": size[0], "height": size[1], "batch_size": 1}}
    return _run(g)["out"].convert("RGB")


def cutout(raw, name):
    """Výřez BiRefNet. Díry uvnitř objektu, které nejsou černé, se zaplní původním
    obrázkem (model bere průsvitnou buňku jako pozadí; černá mezera mezi výběžky
    zůstane). Pak ořez + 6 % okraj a doplnění na čtverec."""
    g = {
        "img": {"class_type": "LoadImage", "inputs": {"image": _upload(raw, f"{name}.png")}},
        "rmbg": {"class_type": "BiRefNetRMBG", "inputs": {
            "image": ["img", 0], "model": "BiRefNet-general", "refine_foreground": True,
            "mask_blur": 0, "mask_offset": 0, "invert_output": False,
            "background": "Alpha", "background_color": "#222222"}},
        "cut": {"class_type": "PreviewImage", "inputs": {"images": ["rmbg", 0]}},
    }
    cut = _run(g)["cut"].convert("RGBA")
    # Okolí = co je spojené s okrajem obrázku; zbytek je vnitřek objektu.
    solid = cut.getchannel("A").point(lambda a: 255 if a > 127 else 0)
    solid = ImageOps.expand(solid, 1, 0)
    ImageDraw.floodfill(solid, (0, 0), 128)
    inner = solid.crop((1, 1, 1 + cut.width, 1 + cut.height)).point(
        lambda v: 0 if v == 128 else 255)
    r, g_, b = raw.filter(ImageFilter.GaussianBlur(4)).split()
    light = ImageChops.lighter(ImageChops.lighter(r, g_), b).point(
        lambda v: 255 if v > 40 else 0)
    inner = ImageChops.multiply(inner, light)
    inner = inner.filter(ImageFilter.MinFilter(9)).filter(ImageFilter.GaussianBlur(2))
    img = Image.composite(raw.convert("RGBA"), cut, inner)

    img = img.crop(img.getchannel("A").point(lambda a: 255 if a > 8 else 0).getbbox())
    side = round(max(img.size) * 1.12)
    out = Image.new("RGBA", (side, side))
    out.paste(img, ((side - img.width) // 2, (side - img.height) // 2))
    return out.resize((1024, 1024), Image.LANCZOS)


def level(img):
    """Srovná pozvolné rozdíly jasu, jinak je na ploše vidět mřížka dlaždic."""
    w, h = img.size
    big = Image.new("RGB", (w * 3, h * 3))
    for x in range(3):
        for y in range(3):
            big.paste(img, (x * w, y * h))
    low = big.filter(ImageFilter.GaussianBlur(w / 6)).crop((w, h, 2 * w, 2 * h))
    mean = Image.new("RGB", (w, h), img.resize((1, 1), Image.BOX).getpixel((0, 0)))
    return ImageChops.add(ImageChops.subtract(img, low, 1, 128), mean, 1, -128)


def _heal(img, mask, prompt, negative, seed, name):
    mask = mask.filter(ImageFilter.GaussianBlur(20))
    g = _base(prompt, negative, seed, SEAM_DENOISE)
    g["img"] = {"class_type": "LoadImage", "inputs": {"image": _upload(img, f"{name}.png")}}
    g["mimg"] = {"class_type": "LoadImageMask", "inputs": {
        "image": _upload(mask.convert("RGB"), f"{name}_mask.png"), "channel": "red"}}
    g["enc"] = {"class_type": "VAEEncode", "inputs": {"pixels": ["img", 0], "vae": ["vae", 0]}}
    g["lat"] = {"class_type": "SetLatentNoiseMask", "inputs": {
        "samples": ["enc", 0], "mask": ["mimg", 0]}}
    return Image.composite(_run(g)["out"].convert("RGB"), img, mask)


def seam(img, prompt, negative, seed, name):
    """Dva průchody, v obou se mění jen vnitřek, takže kraje na sebe dál navazují:
    kříž uprostřed po posunu o půl strany, pak zbytky šva z okrajů prvního průchodu."""
    w, h = img.size
    img = level(ImageChops.offset(img, w // 2, h // 2))
    mask = Image.new("L", (w, h), 0)
    d = ImageDraw.Draw(mask)
    d.rectangle((w // 2 - SEAM // 2, 0, w // 2 + SEAM // 2, h), fill=255)
    d.rectangle((0, h // 2 - SEAM // 2, w, h // 2 + SEAM // 2), fill=255)
    d.rectangle((0, 0, w - 1, h - 1), outline=0, width=48)
    img = _heal(img, mask, prompt, negative, seed, name)

    img = ImageChops.offset(img, w // 4, h // 4)
    mask = Image.new("L", (w, h), 0)
    d = ImageDraw.Draw(mask)
    for x, y in ((3 * w // 4, h // 4), (w // 4, 3 * h // 4)):
        d.ellipse((x - 150, y - 150, x + 150, y + 150), fill=255)
    return _heal(img, mask, prompt, negative, seed, name)


def main():
    kind, ids = sys.argv[1], sys.argv[2:]
    m = json.loads((ROOT / kind / "manifest.json").read_text())
    drafts = ROOT / kind / "drafts"
    drafts.mkdir(exist_ok=True)
    entries = {e["id"]: e for e in m.get("icons") or m["items"]}
    for id_ in ids:
        e = entries[id_]
        prompt = ", ".join((m["styles"][e["style"]], m["tones"][e["tone"]], e["subject"]))
        tile = e.get("kind") == "tile"
        for seed in e["seeds"] + e.get("retry_seeds", []):
            name = f"{id_}_{seed}"
            raw = drafts / f"{name}.png"
            if not raw.exists():
                t = time.time()
                generate(prompt, m["negative"], seed, e.get("size") or m["size"]).save(raw)
                print(f"{raw.name}  {time.time() - t:.0f} s", flush=True)
            cut = drafts / f"{name}_cut.png"
            if (kind == "icons" or e.get("cutout")) and not cut.exists():
                cutout(Image.open(raw), name).save(cut)
                print(cut.name, flush=True)
            sewn = drafts / f"{name}_seam.png"
            if tile and not sewn.exists():
                img = Image.open(raw)
                if "crop" in e:  # [x, y, strana] bez rozostřeného kraje
                    x, y, side = e["crop"]
                    img = img.crop((x, y, x + side, y + side)).resize(img.size, Image.LANCZOS)
                seam(img, prompt, m["negative"], seed, name).save(sewn)
                print(sewn.name, flush=True)


if __name__ == "__main__":
    main()
