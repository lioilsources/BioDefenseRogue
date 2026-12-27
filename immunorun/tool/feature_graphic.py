#!/usr/bin/env python3
"""Grafika pro Google Play (1024×500) z pozadí menu a postavy z ikony appky.

    python3 tool/feature_graphic.py

Výstup: fastlane/metadata/android/<cs-CZ|en-US>/images/featureGraphic.png
Font DynaPuff bere z balíčku cute_kid_fonts v ~/.pub-cache (spusť napřed flutter pub get).
"""
import glob
import os
from PIL import Image, ImageDraw, ImageFilter, ImageFont

APP = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
META = os.path.join(APP, "..", "fastlane", "metadata", "android")
W, H = 1024, 500
SUBTITLES = {  # = menuSubtitle v app_cs.arb / app_en.arb
    "cs-CZ": "Imunitní buňka vs. infekce",
    "en-US": "Immune cell vs. infection",
}


def font(size, weight):
    paths = sorted(glob.glob(os.path.expanduser(
        "~/.pub-cache/git/CuteKidFonts-*/fonts/DynaPuff-Variable.ttf")))
    f = ImageFont.truetype(paths[-1], size)
    try:
        f.set_variation_by_axes([weight])
    except OSError:
        pass
    return f


def background():
    bg = Image.open(os.path.join(APP, "assets/images/bg/bg-menu.webp")).convert("RGB")
    scale = max(W / bg.width, H / bg.height)
    bg = bg.resize((round(bg.width * scale), round(bg.height * scale)), Image.LANCZOS)
    left, top = (bg.width - W) // 2, (bg.height - H) // 2
    bg = bg.crop((left, top, left + W, top + H)).filter(ImageFilter.GaussianBlur(3))
    # darken the right side so the title stays readable
    shade = Image.new("L", (W, H))
    ImageDraw.Draw(shade).rectangle((0, 0, W, H), fill=0)
    for x in range(W):
        a = int(150 * max(0.0, (x - 300) / (W - 300)))
        ImageDraw.Draw(shade).line((x, 0, x, H), fill=a)
    return Image.composite(Image.new("RGB", (W, H), (10, 20, 30)), bg, shade)


def hero():
    fg = Image.open(os.path.join(APP, "assets/icon/icon_foreground.png")).convert("RGBA")
    fg = fg.crop(fg.getbbox())
    h = 400
    return fg.resize((round(fg.width * h / fg.height), h), Image.LANCZOS)


def text_with_shadow(img, xy, text, f, fill):
    shadow = Image.new("RGBA", img.size)
    ImageDraw.Draw(shadow).text((xy[0] + 4, xy[1] + 5), text, font=f, fill=(0, 0, 0, 170))
    img.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(4)))
    ImageDraw.Draw(img).text(xy, text, font=f, fill=fill)


def main():
    base = background().convert("RGBA")
    char = hero()
    base.alpha_composite(char, (10, (H - char.height) // 2))
    title, sub = font(108, 700), font(34, 500)
    for loc, subtitle in SUBTITLES.items():
        img = base.copy()
        x = 500
        text_with_shadow(img, (x, 130), "IMUNIO", title, (255, 255, 255, 255))
        text_with_shadow(img, (x + 6, 285), subtitle, sub, (255, 214, 196, 255))
        out = os.path.join(META, loc, "images")
        os.makedirs(out, exist_ok=True)
        path = os.path.join(out, "featureGraphic.png")
        img.convert("RGB").save(path, optimize=True)
        print(os.path.relpath(path, os.path.join(APP, "..")))


if __name__ == "__main__":
    main()
