"""Makes the sheets and the list for whoever paints Norb's portraits, from what game/tests/portraits.tscn shot:
    python art/src/build_norb_list.py /tmp/portraits art/norb-wanted
Fedoras first, because he wears those the most. The picture he can't be seen wearing (the invisible trilby) is left out.
"""
import json, pathlib, sys
from PIL import Image, ImageDraw, ImageFont

src, out = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
out.mkdir(parents=True, exist_ok=True)
LOOK = {"hv": "white hard hat, orange safety vest with silver stripes over a blue work shirt, a clipboard under his arm",
    "st": "folded white paper cap with a red line, white shirt, green store apron with a blank name tag",
    "dl": "brown delivery cap, brown uniform shirt with a small yellow badge (no words on it), a parcel under his arm",
    "tr": "white sun hat, coral vacation shirt, a camera on a strap around his neck",
    "gu": "navy night guard's cap, light blue uniform shirt, black tie, small yellow badge, a flashlight",
    "sc": "no hat, his hair as it is in `face-norb-bare.webp`, white doctor's coat over teal scrubs, a stethoscope around his neck",
    "bw": "white beekeeper's suit, wide cream hat with the net veil down. His face shows clearly through the net",
    "tx": "black top hat with a purple band, black tuxedo, white shirt, black bow tie"}
font = ImageFont.load_default(20)
all_ = [q for q in json.loads((src / "list.json").read_text()) if not q[0].endswith("wm_nohat")]
kinds = [("Disguises", [q for q in all_ if "-as-" in q[0]]),
    ("Fedoras", [q for q in all_ if "-hat-" in q[0] and ("fedora" in q[0] + q[1].lower())]),]
seen = {q[0] for _, l in kinds for q in l}
kinds.append(("Other hats", [q for q in all_ if q[0] not in seen]))
md, n = [], 0
for kind, l in kinds:
    md += [f"## {kind} ({len(l)})", ""]
    for i in range(0, len(l), 10):
        n += 1
        im = Image.new("RGB", (5 * 400, 2 * 430), (20, 34, 40))
        d = ImageDraw.Draw(im)
        md += [f"Batch {n}, sheet `batch-{n:02d}.jpg`", ""]
        for j, (f, name, words) in enumerate(l[i:i + 10]):
            x, y = j % 5 * 400, j // 5 * 430
            d.text((x + 8, y + 3), f, fill="white", font=font)
            im.paste(Image.open(src / f"{f}.png").convert("RGB").resize((396, 396), Image.LANCZOS), (x + 2, y + 30))
            md.append(f"- `{f}.png`: {name}. {LOOK[f[8:]][0].upper() + LOOK[f[8:]][1:] + '.' if '-as-' in f else words}")
        md.append("")
        im.save(out / f"batch-{n:02d}.jpg", quality=85)
TOP = "# Norb's portraits: what to paint\n\nOne finished painting per disguise and per hat. Look at the sheet of the batch for the shape and the colors. It's made of simple blocks, so don't copy the blocks. The words are Norb's jokes about each hat: they say what it is, don't write them in the picture.\n\n"
(out / "list.md").write_text(TOP + "\n".join(md))
print(len(all_), "pictures,", n, "batches", {k: len(l) for k, l in kinds})
