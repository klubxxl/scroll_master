#!/usr/bin/env python3
"""
Generator sprite'ów petów dla Scroll Master.

Generuje placeholder pety jako PNG z prostymi kształtami i kolorami.
Każdy pet ma 3 klatki animacji (idle) wygenerowane automatycznie.

Użycie:
    python3 tools/generate_pets.py                  # generuje wszystkie pety
    python3 tools/generate_pets.py --pet slime       # generuje jednego peta
    python3 tools/generate_pets.py --size 128        # niestandardowy rozmiar
    python3 tools/generate_pets.py --spritesheet     # generuj jako spritesheet
"""

import json
import argparse
import math
from pathlib import Path
from PIL import Image, ImageDraw

ROOT = Path(__file__).parent.parent
CONFIG = ROOT / "config" / "game_config.json"
OUTPUT = ROOT / "assets" / "pets"


def hex_to_rgb(hex_color: str) -> tuple:
    h = hex_color.lstrip("#")
    return tuple(int(h[i:i+2], 16) for i in (0, 2, 4))


def lighter(color, amount=40):
    return tuple(min(255, c + amount) for c in color)


def darker(color, amount=40):
    return tuple(max(0, c - amount) for c in color)


def draw_blob(draw, cx, cy, r, color, frame=0):
    """Slime/blob kształt - bounce animation."""
    squeeze = [0, -3, 3][frame]
    rx = r + squeeze
    ry = r - squeeze
    draw.ellipse([cx - rx, cy - ry, cx + rx, cy + ry], fill=color)
    draw.ellipse([cx - rx + 4, cy - ry + 2, cx + rx - 4, cy + ry - 6],
                 fill=lighter(color, 30))
    # Oczy
    eye_y = cy - ry // 3
    draw.ellipse([cx - 8, eye_y - 4, cx - 3, eye_y + 4], fill=(255, 255, 255))
    draw.ellipse([cx + 3, eye_y - 4, cx + 8, eye_y + 4], fill=(255, 255, 255))
    draw.ellipse([cx - 6, eye_y - 2, cx - 4, eye_y + 2], fill=(0, 0, 0))
    draw.ellipse([cx + 4, eye_y - 2, cx + 6, eye_y + 2], fill=(0, 0, 0))


def draw_fox(draw, cx, cy, r, color, frame=0):
    """Lis - tail wag animation."""
    body_y = cy + 2
    # Ciało
    draw.ellipse([cx - r, body_y - r + 5, cx + r, body_y + r - 2], fill=color)
    # Głowa
    hr = r * 2 // 3
    head_y = cy - r // 2
    draw.ellipse([cx - hr, head_y - hr, cx + hr, head_y + hr], fill=color)
    # Uszy
    draw.polygon([(cx - hr + 2, head_y - hr), (cx - hr + 8, head_y - hr - 14),
                  (cx - hr + 16, head_y - hr + 2)], fill=color)
    draw.polygon([(cx + hr - 2, head_y - hr), (cx + hr - 8, head_y - hr - 14),
                  (cx + hr - 16, head_y - hr + 2)], fill=color)
    # Ogon
    tail_angle = [-15, 0, 15][frame]
    tx = cx + r + 5 + tail_angle // 3
    draw.ellipse([tx - 8, body_y - 12, tx + 8, body_y + 4], fill=lighter(color))
    # Oczy i nos
    draw.ellipse([cx - 6, head_y - 4, cx - 2, head_y + 2], fill=(0, 0, 0))
    draw.ellipse([cx + 2, head_y - 4, cx + 6, head_y + 2], fill=(0, 0, 0))
    draw.ellipse([cx - 2, head_y + 4, cx + 2, head_y + 7], fill=(0, 0, 0))


def draw_cat(draw, cx, cy, r, color, frame=0):
    """Kot - blink animation."""
    # Ciało
    draw.ellipse([cx - r, cy - r + 8, cx + r, cy + r], fill=color)
    # Głowa
    hr = r * 2 // 3
    head_y = cy - r // 3
    draw.ellipse([cx - hr, head_y - hr, cx + hr, head_y + hr], fill=color)
    # Uszy (trójkątne)
    draw.polygon([(cx - hr, head_y - hr + 4), (cx - hr + 5, head_y - hr - 12),
                  (cx - hr + 14, head_y - hr + 4)], fill=color)
    draw.polygon([(cx + hr, head_y - hr + 4), (cx + hr - 5, head_y - hr - 12),
                  (cx + hr - 14, head_y - hr + 4)], fill=color)
    # Wąsy
    draw.line([(cx - 15, head_y + 2), (cx - 6, head_y)], fill=lighter(color, 80), width=1)
    draw.line([(cx + 15, head_y + 2), (cx + 6, head_y)], fill=lighter(color, 80), width=1)
    # Oczy (blink w klatce 1)
    if frame == 1:
        draw.line([(cx - 8, head_y - 3), (cx - 2, head_y - 3)], fill=(0, 0, 0), width=2)
        draw.line([(cx + 2, head_y - 3), (cx + 8, head_y - 3)], fill=(0, 0, 0), width=2)
    else:
        draw.ellipse([cx - 8, head_y - 6, cx - 2, head_y], fill=(0, 0, 0))
        draw.ellipse([cx + 2, head_y - 6, cx + 8, head_y], fill=(0, 0, 0))
        draw.ellipse([cx - 6, head_y - 5, cx - 4, head_y - 3], fill=(255, 255, 255))
        draw.ellipse([cx + 4, head_y - 5, cx + 6, head_y - 3], fill=(255, 255, 255))


def draw_wolf(draw, cx, cy, r, color, frame=0):
    """Wilk - howl animation."""
    body_y = cy + 4
    draw.ellipse([cx - r - 2, body_y - r + 6, cx + r + 2, body_y + r], fill=color)
    hr = r * 2 // 3
    head_y = cy - r // 3
    head_tilt = [0, -4, -2][frame]
    draw.ellipse([cx - hr, head_y - hr + head_tilt, cx + hr, head_y + hr + head_tilt],
                 fill=color)
    # Uszy ostre
    draw.polygon([(cx - hr + 2, head_y - hr + head_tilt),
                  (cx - hr + 6, head_y - hr - 16 + head_tilt),
                  (cx - hr + 14, head_y - hr + head_tilt)], fill=darker(color))
    draw.polygon([(cx + hr - 2, head_y - hr + head_tilt),
                  (cx + hr - 6, head_y - hr - 16 + head_tilt),
                  (cx + hr - 14, head_y - hr + head_tilt)], fill=darker(color))
    # Oczy
    ey = head_y - 2 + head_tilt
    draw.ellipse([cx - 7, ey - 3, cx - 2, ey + 3], fill=(255, 50, 50))
    draw.ellipse([cx + 2, ey - 3, cx + 7, ey + 3], fill=(255, 50, 50))
    draw.ellipse([cx - 5, ey - 1, cx - 3, ey + 1], fill=(0, 0, 0))
    draw.ellipse([cx + 3, ey - 1, cx + 5, ey + 1], fill=(0, 0, 0))


def draw_dragon(draw, cx, cy, r, color, frame=0):
    """Smok - wing flap animation."""
    # Ciało
    draw.ellipse([cx - r, cy - r + 8, cx + r, cy + r + 4], fill=color)
    # Skrzydła
    wing_offset = [0, -8, -4][frame]
    draw.polygon([(cx - r, cy), (cx - r - 18, cy - 20 + wing_offset),
                  (cx - r - 5, cy + 5)], fill=lighter(color, 20))
    draw.polygon([(cx + r, cy), (cx + r + 18, cy - 20 + wing_offset),
                  (cx + r + 5, cy + 5)], fill=lighter(color, 20))
    # Głowa
    hr = r // 2
    head_y = cy - r // 2
    draw.ellipse([cx - hr, head_y - hr, cx + hr, head_y + hr], fill=color)
    # Rogi
    draw.polygon([(cx - 6, head_y - hr), (cx - 4, head_y - hr - 10),
                  (cx - 2, head_y - hr)], fill=darker(color))
    draw.polygon([(cx + 2, head_y - hr), (cx + 4, head_y - hr - 10),
                  (cx + 6, head_y - hr)], fill=darker(color))
    # Oczy
    draw.ellipse([cx - 6, head_y - 3, cx - 2, head_y + 3], fill=(255, 100, 0))
    draw.ellipse([cx + 2, head_y - 3, cx + 6, head_y + 3], fill=(255, 100, 0))
    # Ogon
    draw.line([(cx, cy + r + 2), (cx + 15, cy + r + 10), (cx + 20, cy + r + 5)],
              fill=darker(color), width=3)


def draw_bird(draw, cx, cy, r, color, frame=0):
    """Feniks/ptak - glow animation."""
    wing_spread = [0, 6, 3][frame]
    # Ciało
    draw.ellipse([cx - r + 4, cy - r + 10, cx + r - 4, cy + r], fill=color)
    # Skrzydła
    draw.polygon([(cx - r + 6, cy), (cx - r - 14 - wing_spread, cy - 10),
                  (cx - r - 8 - wing_spread, cy + 8)], fill=lighter(color))
    draw.polygon([(cx + r - 6, cy), (cx + r + 14 + wing_spread, cy - 10),
                  (cx + r + 8 + wing_spread, cy + 8)], fill=lighter(color))
    # Głowa
    hr = r // 2
    head_y = cy - r // 3
    draw.ellipse([cx - hr, head_y - hr, cx + hr, head_y + hr], fill=color)
    # Dziób
    draw.polygon([(cx, head_y + 2), (cx - 3, head_y + 6), (cx + 3, head_y + 6)],
                 fill=(255, 200, 50))
    # Oczy
    draw.ellipse([cx - 5, head_y - 3, cx - 2, head_y + 1], fill=(0, 0, 0))
    draw.ellipse([cx + 2, head_y - 3, cx + 5, head_y + 1], fill=(0, 0, 0))
    # Ogon (pióra)
    for i in range(-2, 3):
        draw.line([(cx + i * 3, cy + r), (cx + i * 6, cy + r + 15)],
                  fill=lighter(color, 40), width=2)


SHAPE_FUNCS = {
    "blob": draw_blob,
    "fox": draw_fox,
    "cat": draw_cat,
    "wolf": draw_wolf,
    "dragon": draw_dragon,
    "bird": draw_bird,
}


def generate_pet(pet_cfg, rarities, size_override=None, spritesheet=False):
    size = size_override or pet_cfg["size"]
    color = hex_to_rgb(pet_cfg["color"])
    rarity = rarities[pet_cfg["rarity"]]
    rarity_color = hex_to_rgb(rarity["color"])

    OUTPUT.mkdir(parents=True, exist_ok=True)

    frames = []
    for frame in range(3):
        img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        draw = ImageDraw.Draw(img)

        # Glow effect dla rzadkich
        if rarity["glow"]:
            cx, cy = size // 2, size // 2
            for gr in range(20, 0, -2):
                alpha = 10
                draw.ellipse([cx - size // 2 + gr, cy - size // 2 + gr,
                              cx + size // 2 - gr, cy + size // 2 - gr],
                             fill=(*rarity_color, alpha))

        shape_func = SHAPE_FUNCS.get(pet_cfg["shape"], draw_blob)
        shape_func(draw, size // 2, size // 2, size // 4, color, frame)

        # Ramka z kolorem rzadkości
        draw.rectangle([0, 0, size - 1, size - 1], outline=rarity_color, width=2)

        frames.append(img)

    if spritesheet:
        sheet = Image.new("RGBA", (size * 3, size), (0, 0, 0, 0))
        for i, f in enumerate(frames):
            sheet.paste(f, (i * size, 0))
        path = OUTPUT / f"{pet_cfg['id']}_sheet.png"
        sheet.save(path)
        print(f"  ✓ Pet spritesheet: {path.name} ({size * 3}x{size})")
    else:
        for i, f in enumerate(frames):
            path = OUTPUT / f"{pet_cfg['id']}_{i}.png"
            f.save(path)
            print(f"  ✓ Pet frame: {path.name}")

    return frames


def main():
    parser = argparse.ArgumentParser(description="Generator petów dla Scroll Master")
    parser.add_argument("--pet", help="ID peta (domyślnie: wszystkie)")
    parser.add_argument("--size", type=int, help="Rozmiar sprite'a (np. 128)")
    parser.add_argument("--spritesheet", action="store_true", help="Generuj jako spritesheet")
    args = parser.parse_args()

    with open(CONFIG) as f:
        config = json.load(f)

    print("🐾 Generowanie petów...")
    for pet in config["pets"]:
        if args.pet and pet["id"] != args.pet:
            continue
        generate_pet(pet, config["rarities"], args.size, args.spritesheet)

    print("Gotowe!")


if __name__ == "__main__":
    main()
