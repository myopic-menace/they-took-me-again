"""Makes game/art/ from the paintings Everett picked. They came from ChatGPT, on the branch astra-overnight:
    git archive origin/astra-overnight astra | tar x -C /tmp/astra
    python art/src/build_art.py /tmp/astra/astra
"""
import json, pathlib, sys
from PIL import Image, ImageFilter

SRC = pathlib.Path(sys.argv[1])
OUT = pathlib.Path(__file__).resolve().parents[2] / "game/art"
OUT.mkdir(exist_ok=True)


def put(im, name, q=84):
    im.save(OUT / f"{name}.webp", quality=q, method=6)


# the title screen, a little larger than it was painted
im = Image.open(SRC / "covers/string.webp").convert("RGB")
im = im.resize((1936, 960), Image.LANCZOS).filter(ImageFilter.UnsharpMask(1.6, 60, 2))
put(im, "title-string", 86)
for name in ["curbside", "refrigeration", "sunset"]:
    put(Image.open(SRC / f"round-2/titles/{name}.webp").convert("RGB").resize((1920, 1080), Image.LANCZOS), "title-" + name, 82)

for f in sorted((SRC / "round-2/loading").glob("*.webp")):
    if f.stem == "command-center":
        continue # he took this one out
    put(Image.open(f).convert("RGB").resize((1920, 1080), Image.LANCZOS), "go-" + f.stem, 80)

for d in ["cast", "extended"]:
    for f in sorted((SRC / d).glob("*.webp")):
        put(Image.open(f).convert("RGB").crop((0, 0, 303, 303)), "face-" + f.stem, 88)

prints = []
for d, kind in [("round-2/magazines", "mag"), ("round-2/ads", "ad"), ("round-2/posters", "poster")]:
    for f in sorted((SRC / d).glob("*.webp")):
        prints.append((kind + "-" + f.stem, Image.open(f).convert("RGB")))
for f in sorted((SRC / "pictures").glob("*.webp")):
    kind, name = f.stem.split("-", 1)
    im = Image.open(f).convert("RGB")
    kind = {"magazine": "mag"}.get(kind, kind)
    if kind == "avatar":
        put(im, f.stem, 88)
    else:
        prints.append((f"{kind}-{name}", im))
for name, im in prints:
    put(im, name, 84)

# small copies, all on one sheet, for the walls and the collection
sheet = Image.new("RGB", (10 * 96, 7 * 128))
where = {}
for i, (name, im) in enumerate(sorted(prints)):
    k = min(96 / im.width, 128 / im.height)
    s = im.resize((round(im.width * k), round(im.height * k)), Image.LANCZOS)
    x, y = i % 10 * 96, i // 10 * 128
    sheet.paste(s, (x, y))
    where[name] = [x, y, s.width, s.height]
put(sheet, "prints", 88)

stick = Image.new("RGBA", (6 * 192, 4 * 192))
spots = {}
for i, f in enumerate(sorted((SRC / "round-2/stickers").glob("*.png"))):
    stick.paste(Image.open(f).convert("RGBA").resize((192, 192), Image.LANCZOS), (i % 6 * 192, i // 6 * 192))
    spots[f.stem] = i
stick.save(OUT / "stickers.webp", quality=88, method=6)
print(json.dumps(where).replace("], ", "],\n"))
print(json.dumps(spots))
