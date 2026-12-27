"""Puts the painted portraits of Norb in his disguises and hats into the game, from the pictures on the branch norb-portraits:
    git archive origin/norb-portraits astra | tar x -C /tmp/norb
    python art/src/build_norb_portraits.py /tmp/norb/astra/norb
They may be called disguise-hv, hat-cone and norb-bare there, or what art/norb-wanted/list.md says.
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

CLOTHES = {"norb-beige", "norb-black", "norb-pajamas", "norb-shower"} # his other coats, with his own fedora


def ours(name: str) -> str:
    if name.removeprefix("face-") in CLOTHES: return name.removeprefix("face-")
    if name == "norb-bare": return "norb-hat-none"
    return name.replace("disguise-", "norb-as-") if name.startswith("disguise-") else "norb-" + name if name.startswith("hat-") else name


WANTED |= {"norb-hat-none"} | CLOTHES
got = set()
for f in sorted(pathlib.Path(sys.argv[1]).glob("*.png")):
    stem = ours(f.stem)
    if stem not in WANTED:
        print("not on the list:", f.name)
        continue
    im = Image.open(f).convert("RGB")
    if im.width != im.height: sys.exit(f"{f.name} isn't square: {im.size}")
    im.resize((420, 420), Image.LANCZOS).save(OUT / f"face-{stem}.webp", quality=88, method=6)
    got.add(stem)
print(len(got), "in, still to come:", *sorted(WANTED - got))
