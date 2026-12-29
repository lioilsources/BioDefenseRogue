#!/usr/bin/env python3
"""Nahraje texty záznamu z fastlane/metadata do App Store Connect a Google Play.
Nic neodesílá ke kontrole.

  python3 tool/push_store_listing.py ios|android [--dry-run]

iOS: název, podtitul a privacy URL (appInfo), popis, klíčová slova, promo text, support
a marketing URL (verze k úpravě). Chybějící lokalizace založí. Poznámky k vydání jen
u verze, která není první (u 1.0 je App Store nebere).
Android: title, short_description, full_description přes edit (+ commit).
Klíče: stejně jako tool/upload_store_screenshots.py.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import upload_store_screenshots as u  # noqa: E402

DRY = "--dry-run" in sys.argv
PRIVACY = "https://lioilsources.github.io/BioDefenseRogue/privacy.html"
SUPPORT = "https://lioilsources.github.io/BioDefenseRogue/support.html"
MARKETING = "https://olin.now"


def read(d, name):
    f = d / name
    return f.read_text().strip() if f.exists() else ""


def push_ios():
    app = u.asc(f"/v1/apps?filter[bundleId]={u.BUNDLE}")["data"][0]["id"]
    info = [i for i in u.asc(f"/v1/apps/{app}/appInfos")["data"]
            if i["attributes"].get("appStoreState") in u.EDITABLE or i["attributes"].get("state") in
            {"PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED"}]
    if not info:
        raise SystemExit("žádné appInfo k úpravě")
    info = info[0]["id"]
    ver = [v for v in u.asc(f"/v1/apps/{app}/appStoreVersions?filter[platform]=IOS")["data"]
           if v["attributes"]["appStoreState"] in u.EDITABLE][0]
    first = len(u.asc(f"/v1/apps/{app}/appStoreVersions?filter[platform]=IOS")["data"]) == 1
    info_locs = {l["attributes"]["locale"]: l["id"] for l in
                 u.asc(f"/v1/appInfos/{info}/appInfoLocalizations?limit=200")["data"]}
    ver_locs = {l["attributes"]["locale"]: l["id"] for l in
                u.asc(f"/v1/appStoreVersions/{ver['id']}/appStoreVersionLocalizations?limit=200")["data"]}
    for d in sorted(p for p in (u.META / "ios").iterdir() if (p / "name.txt").exists()):
        loc = d.name
        ia = {"name": read(d, "name.txt"), "subtitle": read(d, "subtitle.txt"), "privacyPolicyUrl": PRIVACY}
        va = {"description": read(d, "description.txt"), "keywords": read(d, "keywords.txt"),
              "promotionalText": read(d, "promotional_text.txt"), "supportUrl": SUPPORT,
              "marketingUrl": MARKETING}
        if not first and read(d, "release_notes.txt"):
            va["whatsNew"] = read(d, "release_notes.txt")
        print(f"  {loc}: {ia['name']} {'(nová)' if loc not in ver_locs else ''}")
        if DRY:
            continue
        if loc in info_locs:
            u.asc(f"/v1/appInfoLocalizations/{info_locs[loc]}", "PATCH", {"data": {
                "type": "appInfoLocalizations", "id": info_locs[loc], "attributes": ia}})
        else:
            u.asc("/v1/appInfoLocalizations", "POST", {"data": {
                "type": "appInfoLocalizations", "attributes": {"locale": loc, **ia},
                "relationships": {"appInfo": {"data": {"type": "appInfos", "id": info}}}}})
        if loc not in ver_locs:  # nová lokalizace appInfo založí i lokalizaci verze
            ver_locs = {l["attributes"]["locale"]: l["id"] for l in u.asc(
                f"/v1/appStoreVersions/{ver['id']}/appStoreVersionLocalizations?limit=200")["data"]}
        if loc in ver_locs:
            u.asc(f"/v1/appStoreVersionLocalizations/{ver_locs[loc]}", "PATCH", {"data": {
                "type": "appStoreVersionLocalizations", "id": ver_locs[loc], "attributes": va}})
        else:
            u.asc("/v1/appStoreVersionLocalizations", "POST", {"data": {
                "type": "appStoreVersionLocalizations", "attributes": {"locale": loc, **va},
                "relationships": {"appStoreVersion": {"data": {"type": "appStoreVersions", "id": ver["id"]}}}}})
    print("hotovo (ke kontrole nic neodesláno)")


def push_android():
    tok = u.play_token()
    base = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{u.BUNDLE}/edits"
    import json, urllib.request, urllib.error

    def call(url, method="GET", body=None):
        req = urllib.request.Request(url, json.dumps(body).encode() if body is not None else None,
                                     {"Authorization": "Bearer " + tok, "Content-Type": "application/json"},
                                     method=method)
        try:
            r = urllib.request.urlopen(req).read()
            return json.loads(r) if r else {}
        except urllib.error.HTTPError as e:
            raise SystemExit(f"{method} {url}: {e.code} {e.read().decode()[:400]}")

    edit = call(base, "POST", {})["id"]
    for d in sorted(p for p in (u.META / "android").iterdir() if (p / "title.txt").exists()):
        body = {"language": d.name, "title": read(d, "title.txt"),
                "shortDescription": read(d, "short_description.txt"),
                "fullDescription": read(d, "full_description.txt")}
        print(f"  {d.name}: {body['title']}")
        if not DRY:
            call(f"{base}/{edit}/listings/{d.name}", "PUT", body)
    if DRY:
        call(f"{base}/{edit}", "DELETE")
    else:
        call(f"{base}/{edit}:commit", "POST")
        print("edit commitnut")


if __name__ == "__main__":
    target = next((a for a in sys.argv[1:] if not a.startswith("-")), "")
    {"ios": push_ios, "android": push_android}.get(target, lambda: sys.exit(__doc__))()
