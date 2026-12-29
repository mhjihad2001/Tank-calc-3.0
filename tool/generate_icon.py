#!/usr/bin/env python3
"""Generate the Tank Calc app icon for every platform.

Motif: a storage tank with an amber liquid level and a dip-gauge
ruler, on the app's deep refinery teal (#0E5A5A) with safety amber
(#F2A007) — matching lib/core/theme/app_theme.dart.

Drawn at 4x and downscaled for anti-aliasing. Outputs:
  assets/icon/icon-1024.png            master (also store listing)
  assets/icon/icon-foreground-1024.png transparent adaptive foreground
  android mipmap ic_launcher.png + ic_launcher_foreground.png
  android mipmap-anydpi-v26 adaptive icon xml
  ios AppIcon.appiconset/*.png (sizes parsed from Contents.json)
  web/icons/Icon-*.png, web/favicon.png
  windows/runner/resources/app_icon.ico

Run: python3 tool/generate_icon.py   (requires Pillow)
"""
import json
import math
import os

from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TEAL = (14, 90, 90, 255)        # #0E5A5A
TEAL_DARK = (9, 64, 64, 255)
AMBER = (242, 160, 7, 255)      # #F2A007
WHITE = (255, 255, 255, 255)
SS = 4  # supersampling factor


def draw_motif(size, inset_ratio=0.16):
    """Tank + liquid level + dip ruler on a transparent canvas."""
    s = size * SS
    img = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    m = s * inset_ratio
    # Tank body: rounded-top cylinder silhouette.
    left, right = m, s - m
    top, bottom = s * 0.24, s * 0.82
    radius = (right - left) * 0.10
    d.rounded_rectangle([left, top, right, bottom], radius=radius, fill=WHITE)
    # Roof dome line.
    d.arc([left, top - s * 0.10, right, top + s * 0.14],
          start=180, end=360, fill=WHITE, width=int(s * 0.035))
    # Amber liquid fill (lower ~55%) clipped inside the tank outline.
    level = top + (bottom - top) * 0.45
    liquid = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    ld = ImageDraw.Draw(liquid)
    wave = [(x, level + math.sin((x - left) / (right - left) * math.pi * 3)
             * s * 0.012)
            for x in range(int(left), int(right) + 1, 4)]
    ld.polygon(wave + [(right, bottom), (left, bottom)], fill=AMBER)
    mask = Image.new("L", (s, s), 0)
    md = ImageDraw.Draw(mask)
    md.rounded_rectangle([left, top, right, bottom], radius=radius, fill=255)
    img.paste(liquid, (0, 0), Image.composite(
        liquid.split()[3], Image.new("L", (s, s), 0), mask))
    d = ImageDraw.Draw(img)
    # Dip-gauge ruler: vertical teal bar with tick marks on the right.
    ruler_x = right - (right - left) * 0.16
    d.rounded_rectangle(
        [ruler_x, top + s * 0.05, ruler_x + s * 0.055, bottom - s * 0.05],
        radius=s * 0.02, fill=TEAL)
    for i in range(6):
        y = top + s * 0.09 + i * (bottom - top - s * 0.18) / 5
        tick = s * 0.035 if i % 2 == 0 else s * 0.022
        d.line([ruler_x + s * 0.008, y, ruler_x + s * 0.008 + tick, y],
               fill=WHITE, width=int(s * 0.010))
    # Level marker triangle pointing at the liquid surface.
    tri = s * 0.045
    d.polygon([(left - tri * 0.4, level - tri / 2),
               (left - tri * 0.4, level + tri / 2),
               (left + tri * 0.6, level)], fill=AMBER)
    return img.resize((size, size), Image.LANCZOS)


def full_icon(size, rounded=True, inset_ratio=0.16):
    """Motif on teal background (rounded corners for legacy launchers)."""
    s = size * SS
    bg = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(bg)
    if rounded:
        d.rounded_rectangle([0, 0, s - 1, s - 1], radius=s * 0.20, fill=TEAL)
    else:
        d.rectangle([0, 0, s - 1, s - 1], fill=TEAL)
    # subtle darker base band
    d.rectangle([0, s * 0.86, s, s], fill=TEAL_DARK)
    bg = bg.resize((size, size), Image.LANCZOS)
    bg.alpha_composite(draw_motif(size, inset_ratio))
    return bg


def save(img, *parts):
    path = os.path.join(ROOT, *parts)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path)
    print("wrote", os.path.relpath(path, ROOT), img.size)


def main():
    # Masters
    save(full_icon(1024, rounded=False), "assets/icon/icon-1024.png")
    save(draw_motif(1024, inset_ratio=0.24),
         "assets/icon/icon-foreground-1024.png")

    # Android legacy + adaptive foreground
    for folder, px in [("mipmap-mdpi", 48), ("mipmap-hdpi", 72),
                       ("mipmap-xhdpi", 96), ("mipmap-xxhdpi", 144),
                       ("mipmap-xxxhdpi", 192)]:
        save(full_icon(px), "android/app/src/main/res", folder,
             "ic_launcher.png")
        # Adaptive foreground is 108dp canvas, motif inside safe zone.
        fg_px = int(px * 108 / 48)
        save(draw_motif(fg_px, inset_ratio=0.26),
             "android/app/src/main/res", folder, "ic_launcher_foreground.png")
    adaptive_dir = os.path.join(
        ROOT, "android/app/src/main/res/mipmap-anydpi-v26")
    os.makedirs(adaptive_dir, exist_ok=True)
    with open(os.path.join(adaptive_dir, "ic_launcher.xml"), "w") as f:
        f.write('<?xml version="1.0" encoding="utf-8"?>\n'
                '<adaptive-icon '
                'xmlns:android="http://schemas.android.com/apk/res/android">\n'
                '    <background android:drawable="@color/ic_launcher_background"/>\n'
                '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
                '</adaptive-icon>\n')
    colors = os.path.join(ROOT, "android/app/src/main/res/values/colors.xml")
    with open(colors, "w") as f:
        f.write('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
                '    <color name="ic_launcher_background">#0E5A5A</color>\n'
                '</resources>\n')
    print("wrote adaptive icon xml + colors.xml")

    # iOS: sizes from Contents.json, square (system masks corners), no alpha bg
    iconset = os.path.join(
        ROOT, "ios/Runner/Assets.xcassets/AppIcon.appiconset")
    with open(os.path.join(iconset, "Contents.json")) as f:
        contents = json.load(f)
    for entry in contents["images"]:
        filename = entry.get("filename")
        if not filename:
            continue
        points = float(entry["size"].split("x")[0])
        scale = float(entry["scale"].rstrip("x"))
        px = round(points * scale)
        icon = full_icon(px, rounded=False).convert("RGB")
        icon.save(os.path.join(iconset, filename))
        print("wrote ios", filename, px)

    # Web
    save(full_icon(192), "web/icons/Icon-192.png")
    save(full_icon(512), "web/icons/Icon-512.png")
    # Maskable: full-bleed bg, motif inside the 80% safe zone.
    save(full_icon(192, rounded=False, inset_ratio=0.24),
         "web/icons/Icon-maskable-192.png")
    save(full_icon(512, rounded=False, inset_ratio=0.24),
         "web/icons/Icon-maskable-512.png")
    save(full_icon(64), "web/favicon.png")

    # Windows .ico (multi-size)
    ico_path = os.path.join(ROOT, "windows/runner/resources/app_icon.ico")
    full_icon(256, rounded=False).save(
        ico_path, format="ICO",
        sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64),
               (128, 128), (256, 256)])
    print("wrote windows app_icon.ico")


if __name__ == "__main__":
    main()
