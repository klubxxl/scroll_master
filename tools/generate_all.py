#!/usr/bin/env python3
"""
Główny skrypt generujący WSZYSTKIE assety gry Scroll Master.

Użycie:
    python3 tools/generate_all.py          # generuj wszystko
    python3 tools/generate_all.py --clean  # wyczyść i wygeneruj od nowa

To jest jednokomendowy generator - uruchom i gotowe!
"""

import subprocess
import sys
import shutil
from pathlib import Path

ROOT = Path(__file__).parent.parent
TOOLS = ROOT / "tools"
ASSETS = ROOT / "assets"


def run(script, *args):
    cmd = [sys.executable, str(TOOLS / script)] + list(args)
    result = subprocess.run(cmd, cwd=str(ROOT))
    if result.returncode != 0:
        print(f"BŁĄD: {script} zakończył się kodem {result.returncode}")
        sys.exit(1)


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Generuj wszystkie assety")
    parser.add_argument("--clean", action="store_true", help="Wyczyść assets/ przed generowaniem")
    args = parser.parse_args()

    if args.clean and ASSETS.exists():
        print("🧹 Czyszczenie assets/...")
        shutil.rmtree(ASSETS)

    print("=" * 50)
    print("  SCROLL MASTER - Generator Assetów")
    print("=" * 50)
    print()

    run("generate_maps.py")
    print()
    run("generate_pets.py")
    print()
    run("generate_eggs.py")

    print()
    print("=" * 50)

    # Podsumowanie
    total = 0
    for ext in ["*.png"]:
        files = list(ASSETS.rglob(ext))
        total += len(files)

    print(f"  Wygenerowano {total} plików PNG")
    print(f"  Lokalizacja: {ASSETS}/")
    print("=" * 50)


if __name__ == "__main__":
    main()
