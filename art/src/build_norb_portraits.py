"""Puts the painted portraits of Norb in his disguises and hats into the game, from the pictures on the branch norb-portraits:
    git archive origin/norb-portraits astra | tar x -C /tmp/norb
    python art/src/build_norb_portraits.py /tmp/norb/astra/norb
Then `godot --headless --path game --import`, and this again with --settings: a new .webp.import needs the same [params] as
the other faces (compress/mode=1 and mipmaps), or the packaging stops. game/art.gd uses whichever it finds by itself.
"""
import pathlib, re, sys
from PIL import Image

OUT = pathlib.Path(__file__).resolve().parents[2] / "game/art"
WANTED = set(re.findall(r"`(norb-(?:as|hat)-\w+)\.png`", (OUT.parents[1] / "art/norb-wanted/list.md").read_text()))

if "--settings" in sys.argv:
    params = lambda t: t[t.index("[params]"):]
    good = params((OUT / "face-norb.webp.import").read_text())
    for f in list(OUT.glob("face-norb-as-*.import")) + list(OUT.glob("face-norb-hat-*.import")):
        t = f.read_text()
        f.write_text(t.replace(params(t), good))
    sys.exit()

got = set()
for f in sorted(pathlib.Path(sys.argv[1]).glob("*.png")):
    if f.stem not in WANTED:
        print("not on the list:", f.name)
        continue
    im = Image.open(f).convert("RGB")
    if im.width != im.height: sys.exit(f"{f.name} isn't square: {im.size}")
    im.resize((420, 420), Image.LANCZOS).save(OUT / f"face-{f.stem}.webp", quality=88, method=6)
    got.add(f.stem)
print(len(got), "in, still to come:", *sorted(WANTED - got))
