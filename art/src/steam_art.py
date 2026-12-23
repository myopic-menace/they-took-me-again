"""Adds the title to the posed pictures and writes release/steam-art and game/icon.png.

    godot --rendering-driver vulkan --path game res://tests/pose.tscn -- --window --out=POSES
    python art/src/steam_art.py POSES
"""
import os, sys
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '../../release/steam-art')
FONT = os.path.join(HERE, '../../game/fonts/title.ttf')
GREEN, AMBER = (138, 255, 200), (255, 200, 100)


def title(im, x, y, size, anchor='l', gap=0.98):
    d = ImageDraw.Draw(im)
    for i, (words, c, k) in enumerate((('THE', GREEN, 0.5), ('BASEMENT', GREEN, 1.0), ('FILES', AMBER, 1.0))):
        font = ImageFont.truetype(FONT, int(size * k))
        for dx, dy, col in ((size * 0.05, size * 0.06, (0, 0, 0)), (0, 0, c)):
            d.text((x + dx, y + dy), words, font=font, fill=col + (255,), anchor=anchor + 's', stroke_width=max(2, size // 22), stroke_fill=(6, 10, 14, 255))
        y += size * gap


os.makedirs(OUT, exist_ok=True)
read = lambda n: Image.open(os.path.join(sys.argv[1], n + '.png')).convert('RGB')
save = lambda im, n: im.save(os.path.join(OUT, n + '.png'))
save(read('hero'), 'hero')
cover = read('cover'); title(cover, 300, 650, 92, 'm'); save(cover, 'cover')
header = read('header'); title(header, 34, 240, 80); save(header, 'header')
logo = Image.new('RGBA', (760, 420), (0, 0, 0, 0)); title(logo, 380, 110, 116, 'm'); save(logo, 'logo')
icon = read('icon'); save(icon, 'icon'); icon.save(os.path.join(HERE, '../../game/icon.png'))
