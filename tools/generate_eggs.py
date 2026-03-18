#!/usr/bin/env python3
"""
Generator jajek i animacji otwierania dla Scroll Master.

Generuje:
- Jajka (statyczne PNG z wzorami)
- Klatki animacji otwierania (crack → glow → hatch)

Użycie:
    python3 tools/generate_eggs.py                   # generuje wszystko
    python3 tools/generate_eggs.py --egg fire_egg    # jedno jajko
    python3 tools/generate_eggs.py --frames 8        # więcej klatek animacji
"""

import json
import argparse
import math
import random
from pathlib import Path
from PIL import Image, ImageDraw

ROOT = Path(__file__).parent.parent
CONFIG = ROOT / "config" / "game_config.json"
OUTPUT_EGGS = ROOT / "assets" / "eggs"
OUTPUT_ANIM = ROOT / "assets" / "animations"


def hex_to_rgb(hex_color: str) -> tuple:
    h = hex_color.lstrip("#")
    return tuple(int(h[i:i+2], 16) for i in (0, 2, 4))


def lighter(color, amount=40):
    return tuple(min(255, c + amount) for c in color)


def darker(color, amount=40):
    return tuple(max(0, c - amount) for c in color)


def draw_egg_shape(draw, cx, cy, w, h, color):
    """Rysuj kształt jajka (elipsa z węższą górą)."""
    # Dolna część szersza
    draw.ellipse([cx - w, cy - h // 3, cx + w, cy + h], fill=color)
    # Górna część węższa
    draw.ellipse([cx - w + 4, cy - h, cx + w - 4, cy + h // 3], fill=color)
    # Środek łączący
    draw.ellipse([cx - w + 2, cy - h // 2, cx + w - 2, cy + h // 2], fill=color)
    # Highlight
    draw.ellipse([cx - w // 2, cy - h // 2, cx - w // 4, cy - h // 4],
                 fill=lighter(color, 50))


def draw_pattern_plain(draw, cx, cy, w, h, color):
    pass


def draw_pattern_leaves(draw, cx, cy, w, h, color):
    random.seed(42)
    leaf_color = (30, 120, 30)
    for _ in range(6):
        lx = cx + random.randint(-w + 8, w - 8)
        ly = cy + random.randint(-h // 2, h // 2)
        draw.ellipse([lx - 5, ly - 3, lx + 5, ly + 3], fill=leaf_color)
        draw.line([(lx - 4, ly), (lx + 4, ly)], fill=darker(leaf_color), width=1)


def draw_pattern_flames(draw, cx, cy, w, h, color):
    random.seed(77)
    for _ in range(8):
        fx = cx + random.randint(-w + 10, w - 10)
        fy = cy + random.randint(-h // 3, h // 2)
        for dy in range(0, 12, 3):
            r = 5 - dy // 3
            if r <= 0:
                break
            draw.ellipse([fx - r, fy - dy - r, fx + r, fy - dy + r],
                         fill=(255, 200 - dy * 10, 0))


def draw_pattern_stars(draw, cx, cy, w, h, color):
    random.seed(88)
    for _ in range(10):
        sx = cx + random.randint(-w + 8, w - 8)
        sy = cy + random.randint(-h // 2, h // 2)
        r = random.randint(2, 5)
        draw.polygon([(sx, sy - r), (sx + 2, sy - 2), (sx + r, sy),
                       (sx + 2, sy + 2), (sx, sy + r), (sx - 2, sy + 2),
                       (sx - r, sy), (sx - 2, sy - 2)],
                     fill=(255, 255, random.randint(150, 255)))


def draw_pattern_golden(draw, cx, cy, w, h, color):
    # Złote paski
    for i in range(-3, 4):
        y = cy + i * 8
        draw.line([(cx - w + 10, y), (cx + w - 10, y)],
                  fill=lighter(color, 30), width=2)
    # Klejnot
    draw.ellipse([cx - 6, cy - 6, cx + 6, cy + 6], fill=(255, 255, 255))
    draw.ellipse([cx - 4, cy - 4, cx + 4, cy + 4], fill=(255, 200, 50))


PATTERN_FUNCS = {
    "plain": draw_pattern_plain,
    "leaves": draw_pattern_leaves,
    "flames": draw_pattern_flames,
    "stars": draw_pattern_stars,
    "golden": draw_pattern_golden,
}


def generate_egg(egg_cfg, size_override=None):
    size = size_override or egg_cfg["size"]
    color = hex_to_rgb(egg_cfg["color"])
    cx, cy = size // 2, size // 2
    ew, eh = size // 3, size * 2 // 5

    OUTPUT_EGGS.mkdir(parents=True, exist_ok=True)

    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)

    # Cień
    draw.ellipse([cx - ew - 2, cy + eh - 4, cx + ew + 2, cy + eh + 8],
                 fill=(0, 0, 0, 60))

    draw_egg_shape(draw, cx, cy, ew, eh, color)

    pattern_func = PATTERN_FUNCS.get(egg_cfg["pattern"], draw_pattern_plain)
    pattern_func(draw, cx, cy, ew, eh, color)

    path = OUTPUT_EGGS / f"{egg_cfg['id']}.png"
    img.save(path)
    print(f"  ✓ Jajko: {path.name}")
    return path


def generate_hatch_animation(egg_cfg, num_frames=6, size_override=None):
    """
    Generuje klatki animacji otwierania jajka:
    1. Jajko drży (klatki 0-1)
    2. Pęknięcia (klatki 2-3)
    3. Glow/świecenie (klatka 4)
    4. Otwarcie z efektem (klatka 5)
    """
    size = size_override or egg_cfg["size"]
    color = hex_to_rgb(egg_cfg["color"])
    cx, cy = size // 2, size // 2
    ew, eh = size // 3, size * 2 // 5

    anim_dir = OUTPUT_ANIM / egg_cfg["id"]
    anim_dir.mkdir(parents=True, exist_ok=True)

    for frame in range(num_frames):
        progress = frame / max(1, num_frames - 1)  # 0.0 → 1.0
        img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        draw = ImageDraw.Draw(img)

        # === Faza 1: Drżenie (0-30%) ===
        if progress < 0.3:
            shake = int(3 * math.sin(frame * 8))
            draw_egg_shape(draw, cx + shake, cy, ew, eh, color)
            pattern_func = PATTERN_FUNCS.get(egg_cfg["pattern"], draw_pattern_plain)
            pattern_func(draw, cx + shake, cy, ew, eh, color)

        # === Faza 2: Pęknięcia (30-60%) ===
        elif progress < 0.6:
            crack_intensity = (progress - 0.3) / 0.3
            draw_egg_shape(draw, cx, cy, ew, eh, color)
            pattern_func = PATTERN_FUNCS.get(egg_cfg["pattern"], draw_pattern_plain)
            pattern_func(draw, cx, cy, ew, eh, color)

            # Pęknięcia
            num_cracks = int(3 + crack_intensity * 5)
            random.seed(int(egg_cfg["size"]))
            for i in range(num_cracks):
                start_x = cx + random.randint(-10, 10)
                start_y = cy + random.randint(-eh // 2, eh // 2)
                points = [(start_x, start_y)]
                for _ in range(3):
                    px = points[-1][0] + random.randint(-8, 8)
                    py = points[-1][1] + random.randint(-5, 5)
                    points.append((px, py))
                for j in range(len(points) - 1):
                    draw.line([points[j], points[j + 1]], fill=(40, 40, 40), width=2)

            # Światło przez pęknięcia
            if crack_intensity > 0.5:
                glow = Image.new("RGBA", (size, size), (0, 0, 0, 0))
                gdraw = ImageDraw.Draw(glow)
                alpha = int(60 * crack_intensity)
                gdraw.ellipse([cx - ew // 2, cy - eh // 2, cx + ew // 2, cy + eh // 2],
                              fill=(255, 255, 200, alpha))
                img = Image.alpha_composite(img, glow)

        # === Faza 3: Glow/eksplozja (60-80%) ===
        elif progress < 0.8:
            glow_intensity = (progress - 0.6) / 0.2
            # Jajko rozdziela się
            half_offset = int(glow_intensity * 15)
            # Lewa połówka
            left = Image.new("RGBA", (size, size), (0, 0, 0, 0))
            ld = ImageDraw.Draw(left)
            draw_egg_shape(ld, cx - half_offset, cy, ew, eh, color)
            left_crop = left.crop((0, 0, cx, size))
            img.paste(left_crop, (0, 0), left_crop)
            # Prawa połówka
            right = Image.new("RGBA", (size, size), (0, 0, 0, 0))
            rd = ImageDraw.Draw(right)
            draw_egg_shape(rd, cx + half_offset, cy, ew, eh, color)
            right_crop = right.crop((cx, 0, size, size))
            img.paste(right_crop, (cx, 0), right_crop)

            # Centralne światło
            glow = Image.new("RGBA", (size, size), (0, 0, 0, 0))
            gdraw = ImageDraw.Draw(glow)
            for r in range(int(30 * glow_intensity), 0, -2):
                alpha = int(120 * (1 - r / (30 * glow_intensity + 1)))
                gdraw.ellipse([cx - r, cy - r, cx + r, cy + r],
                              fill=(255, 255, 200, alpha))
            img = Image.alpha_composite(img, glow)

        # === Faza 4: Otwarcie (80-100%) ===
        else:
            final_progress = (progress - 0.8) / 0.2
            # Skorupki opadają
            shell_y = int(20 * final_progress)
            shell_alpha = int(255 * (1 - final_progress))

            for dx in [-20, 20]:
                shell = Image.new("RGBA", (size, size), (0, 0, 0, 0))
                sd = ImageDraw.Draw(shell)
                sd.ellipse([cx + dx - 8, cy + shell_y - 5, cx + dx + 8, cy + shell_y + 5],
                           fill=(*color, shell_alpha))
                img = Image.alpha_composite(img, shell)

            # Promienie
            num_rays = 8
            ray_length = int(30 * final_progress)
            draw = ImageDraw.Draw(img)
            for i in range(num_rays):
                angle = (i / num_rays) * 2 * math.pi
                ex = cx + int(ray_length * math.cos(angle))
                ey = cy + int(ray_length * math.sin(angle))
                draw.line([(cx, cy), (ex, ey)],
                          fill=(255, 255, 200, int(200 * (1 - final_progress))), width=3)

            # Sparkle w centrum
            sparkle_r = int(15 * (1 - final_progress * 0.5))
            draw.ellipse([cx - sparkle_r, cy - sparkle_r, cx + sparkle_r, cy + sparkle_r],
                         fill=(255, 255, 255, int(200 * (1 - final_progress * 0.3))))

            # Particles
            random.seed(42)
            for _ in range(int(12 * final_progress)):
                px = cx + random.randint(-30, 30)
                py = cy + random.randint(-30, 30) - int(20 * final_progress)
                pr = random.randint(2, 4)
                draw.ellipse([px - pr, py - pr, px + pr, py + pr],
                             fill=(255, 255, random.randint(100, 255), 180))

        path = anim_dir / f"frame_{frame:02d}.png"
        img.save(path)
        print(f"  ✓ Animacja {egg_cfg['id']}: klatka {frame}/{num_frames - 1}")

    # Spritesheet animacji
    sheet = Image.new("RGBA", (size * num_frames, size), (0, 0, 0, 0))
    for i in range(num_frames):
        frame_img = Image.open(anim_dir / f"frame_{i:02d}.png")
        sheet.paste(frame_img, (i * size, 0))
    sheet_path = anim_dir / "spritesheet.png"
    sheet.save(sheet_path)
    print(f"  ✓ Spritesheet: {sheet_path}")


def main():
    parser = argparse.ArgumentParser(description="Generator jajek i animacji")
    parser.add_argument("--egg", help="ID jajka (domyślnie: wszystkie)")
    parser.add_argument("--size", type=int, help="Rozmiar (np. 128)")
    parser.add_argument("--frames", type=int, default=6, help="Liczba klatek animacji (domyślnie: 6)")
    parser.add_argument("--no-animation", action="store_true", help="Bez animacji")
    args = parser.parse_args()

    with open(CONFIG) as f:
        config = json.load(f)

    print("🥚 Generowanie jajek...")
    for egg in config["eggs"]:
        if args.egg and egg["id"] != args.egg:
            continue
        generate_egg(egg, args.size)

    if not args.no_animation:
        print("\n🎬 Generowanie animacji otwierania...")
        for egg in config["eggs"]:
            if args.egg and egg["id"] != args.egg:
                continue
            generate_hatch_animation(egg, args.frames, args.size)

    print("\nGotowe!")


if __name__ == "__main__":
    main()
