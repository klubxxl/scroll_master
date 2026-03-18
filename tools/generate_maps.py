#!/usr/bin/env python3
"""
Generator map (tła) dla Scroll Master.

Generuje placeholder mapy jako PNG z gradientami, dekoracjami i nazwami.
Łatwo zastąpić prawdziwą grafiką - wystarczy podmienić pliki w assets/maps/.

Użycie:
    python3 tools/generate_maps.py                  # generuje wszystkie mapy
    python3 tools/generate_maps.py --map meadow     # generuje jedną mapę
    python3 tools/generate_maps.py --size 1024 768  # niestandardowy rozmiar
"""

import json
import argparse
import math
import random
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).parent.parent
CONFIG = ROOT / "config" / "game_config.json"
OUTPUT = ROOT / "assets" / "maps"


def hex_to_rgb(hex_color: str) -> tuple:
    h = hex_color.lstrip("#")
    return tuple(int(h[i:i+2], 16) for i in (0, 2, 4))


def blend(c1, c2, t):
    return tuple(int(a + (b - a) * t) for a, b in zip(c1, c2))


def draw_gradient(img, color_top, color_bottom):
    draw = ImageDraw.Draw(img)
    w, h = img.size
    for y in range(h):
        t = y / h
        c = blend(color_top, color_bottom, t)
        draw.line([(0, y), (w, y)], fill=c)


def draw_grass(draw, w, h):
    random.seed(42)
    for _ in range(80):
        x = random.randint(0, w)
        y = random.randint(h // 2, h)
        length = random.randint(10, 25)
        green = random.randint(80, 180)
        draw.line([(x, y), (x + random.randint(-5, 5), y - length)],
                  fill=(30, green, 20), width=2)


def draw_flowers(draw, w, h):
    random.seed(123)
    colors = [(255, 100, 100), (255, 200, 50), (200, 100, 255), (255, 150, 200)]
    for _ in range(20):
        x = random.randint(20, w - 20)
        y = random.randint(h // 2 + 20, h - 20)
        c = random.choice(colors)
        r = random.randint(4, 8)
        draw.ellipse([x - r, y - r, x + r, y + r], fill=c)
        draw.ellipse([x - 2, y - 2, x + 2, y + 2], fill=(255, 255, 100))


def draw_path(draw, w, h):
    points = [(w // 4, h), (w // 3, h * 2 // 3), (w // 2, h // 2),
              (w * 2 // 3, h // 3), (w * 3 // 4, 0)]
    for i in range(len(points) - 1):
        draw.line([points[i], points[i + 1]], fill=(180, 150, 100), width=20)
        draw.line([points[i], points[i + 1]], fill=(200, 170, 120), width=12)


def draw_trees(draw, w, h):
    random.seed(77)
    for _ in range(15):
        x = random.randint(30, w - 30)
        y = random.randint(h // 4, h - 40)
        trunk_h = random.randint(20, 40)
        draw.rectangle([x - 4, y, x + 4, y + trunk_h], fill=(100, 60, 20))
        for dy in range(0, 30, 8):
            r = 20 - dy // 2
            green = random.randint(20, 80)
            draw.polygon([(x - r, y - dy), (x + r, y - dy), (x, y - dy - 20)],
                         fill=(20, green, 10))


def draw_mushrooms(draw, w, h):
    random.seed(99)
    for _ in range(10):
        x = random.randint(20, w - 20)
        y = random.randint(h // 2, h - 10)
        draw.rectangle([x - 2, y, x + 2, y + 8], fill=(220, 200, 180))
        draw.ellipse([x - 8, y - 6, x + 8, y + 2], fill=(200, 30, 30))
        draw.ellipse([x - 4, y - 4, x - 1, y - 1], fill=(255, 255, 255))


def draw_fog(img, w, h):
    overlay = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    odraw = ImageDraw.Draw(overlay)
    random.seed(55)
    for _ in range(8):
        x = random.randint(-50, w)
        y = random.randint(0, h // 2)
        rx, ry = random.randint(80, 200), random.randint(30, 60)
        odraw.ellipse([x, y, x + rx, y + ry], fill=(200, 220, 200, 40))
    img.paste(Image.alpha_composite(img.convert("RGBA"), overlay).convert("RGB"))


def draw_lava(draw, w, h):
    random.seed(33)
    for _ in range(12):
        x = random.randint(0, w)
        y = random.randint(h * 2 // 3, h)
        rx = random.randint(30, 80)
        draw.ellipse([x - rx, y - 10, x + rx, y + 10],
                     fill=(255, random.randint(80, 150), 0))
        draw.ellipse([x - rx // 2, y - 6, x + rx // 2, y + 6],
                     fill=(255, 220, 50))


def draw_rocks(draw, w, h):
    random.seed(44)
    for _ in range(20):
        x = random.randint(0, w)
        y = random.randint(0, h)
        r = random.randint(8, 25)
        gray = random.randint(50, 100)
        draw.ellipse([x - r, y - r // 2, x + r, y + r // 2], fill=(gray, gray - 10, gray - 20))


def draw_fire(draw, w, h):
    random.seed(66)
    for _ in range(15):
        x = random.randint(0, w)
        y = random.randint(h // 3, h)
        for dy in range(0, 20, 3):
            r = 8 - dy // 3
            if r <= 0:
                break
            alpha = max(0, 255 - dy * 12)
            draw.ellipse([x - r, y - dy - r, x + r, y - dy + r],
                         fill=(255, 150 - dy * 5, 0))


def draw_crystals(draw, w, h):
    random.seed(88)
    colors = [(100, 200, 255), (200, 100, 255), (100, 255, 200), (255, 100, 200)]
    for _ in range(15):
        x = random.randint(20, w - 20)
        y = random.randint(20, h - 20)
        c = random.choice(colors)
        height = random.randint(15, 35)
        half_w = random.randint(5, 12)
        draw.polygon([(x, y - height), (x - half_w, y), (x + half_w, y)], fill=c)
        lighter = tuple(min(255, v + 60) for v in c)
        draw.polygon([(x, y - height), (x, y), (x + half_w, y)], fill=lighter)


def draw_glow(img, w, h):
    overlay = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    odraw = ImageDraw.Draw(overlay)
    random.seed(111)
    colors = [(100, 200, 255, 30), (200, 100, 255, 25), (100, 255, 200, 20)]
    for _ in range(12):
        x = random.randint(0, w)
        y = random.randint(0, h)
        r = random.randint(20, 60)
        c = random.choice(colors)
        odraw.ellipse([x - r, y - r, x + r, y + r], fill=c)
    img.paste(Image.alpha_composite(img.convert("RGBA"), overlay).convert("RGB"))


def draw_stalactites(draw, w, h):
    random.seed(222)
    for _ in range(12):
        x = random.randint(0, w)
        length = random.randint(20, 60)
        half_w = random.randint(4, 10)
        gray = random.randint(60, 100)
        draw.polygon([(x - half_w, 0), (x + half_w, 0), (x, length)],
                     fill=(gray, gray, gray + 20))


def draw_clouds(draw, w, h):
    random.seed(333)
    for _ in range(8):
        x = random.randint(0, w)
        y = random.randint(0, h // 2)
        for dx in range(-30, 40, 15):
            r = random.randint(15, 30)
            draw.ellipse([x + dx - r, y - r, x + dx + r, y + r],
                         fill=(255, 255, 255))


def draw_rainbow(draw, w, h):
    colors = [(255, 0, 0), (255, 127, 0), (255, 255, 0),
              (0, 255, 0), (0, 0, 255), (75, 0, 130), (148, 0, 211)]
    cx, cy = w // 2, h
    for i, c in enumerate(colors):
        r = 250 - i * 12
        draw.arc([cx - r, cy - r, cx + r, cy + r], 180, 360, fill=c, width=8)


def draw_stars(draw, w, h):
    random.seed(444)
    for _ in range(40):
        x = random.randint(0, w)
        y = random.randint(0, h)
        r = random.randint(1, 3)
        brightness = random.randint(200, 255)
        draw.ellipse([x - r, y - r, x + r, y + r],
                     fill=(brightness, brightness, random.randint(180, 255)))


FEATURE_FUNCS = {
    "grass": lambda d, i, w, h: draw_grass(d, w, h),
    "flowers": lambda d, i, w, h: draw_flowers(d, w, h),
    "path": lambda d, i, w, h: draw_path(d, w, h),
    "trees": lambda d, i, w, h: draw_trees(d, w, h),
    "mushrooms": lambda d, i, w, h: draw_mushrooms(d, w, h),
    "fog": lambda d, i, w, h: draw_fog(i, w, h),
    "lava": lambda d, i, w, h: draw_lava(d, w, h),
    "rocks": lambda d, i, w, h: draw_rocks(d, w, h),
    "fire": lambda d, i, w, h: draw_fire(d, w, h),
    "crystals": lambda d, i, w, h: draw_crystals(d, w, h),
    "glow": lambda d, i, w, h: draw_glow(i, w, h),
    "stalactites": lambda d, i, w, h: draw_stalactites(d, w, h),
    "clouds": lambda d, i, w, h: draw_clouds(d, w, h),
    "rainbow": lambda d, i, w, h: draw_rainbow(d, w, h),
    "stars": lambda d, i, w, h: draw_stars(d, w, h),
}


def generate_map(map_cfg, override_size=None):
    w, h = override_size or tuple(map_cfg["size"])
    bg = hex_to_rgb(map_cfg["bg_color"])
    darker = tuple(max(0, c - 40) for c in bg)

    img = Image.new("RGB", (w, h))
    draw_gradient(img, bg, darker)
    draw = ImageDraw.Draw(img)

    for feature in map_cfg["features"]:
        if feature in FEATURE_FUNCS:
            FEATURE_FUNCS[feature](draw, img, w, h)

    # Nazwa mapy na obrazku
    try:
        font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 24)
    except OSError:
        font = ImageFont.load_default()

    text = f"{map_cfg['name']} (T{map_cfg['tier']})"
    bbox = draw.textbbox((0, 0), text, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    tx, ty = (w - tw) // 2, 15
    draw.rectangle([tx - 8, ty - 4, tx + tw + 8, ty + th + 4],
                   fill=(0, 0, 0, 180) if img.mode == "RGBA" else (0, 0, 0))
    draw.text((tx, ty), text, fill=(255, 255, 255), font=font)

    OUTPUT.mkdir(parents=True, exist_ok=True)
    path = OUTPUT / f"{map_cfg['id']}.png"
    img.save(path)
    print(f"  ✓ Mapa: {path.name} ({w}x{h})")
    return path


def main():
    parser = argparse.ArgumentParser(description="Generator map dla Scroll Master")
    parser.add_argument("--map", help="ID mapy do wygenerowania (domyślnie: wszystkie)")
    parser.add_argument("--size", nargs=2, type=int, help="Rozmiar w h (np. --size 1024 768)")
    args = parser.parse_args()

    with open(CONFIG) as f:
        config = json.load(f)

    override_size = tuple(args.size) if args.size else None

    print("🗺️  Generowanie map...")
    for m in config["maps"]:
        if args.map and m["id"] != args.map:
            continue
        generate_map(m, override_size)

    print("Gotowe!")


if __name__ == "__main__":
    main()
