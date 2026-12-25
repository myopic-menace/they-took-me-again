"""Makes the third round of painted faces, for the people in the bigger town, from the pictures on the branch town-faces.
One picture each. They were painted a little farther off than the others, so each is cut in to match:
    git archive origin/town-faces astra | tar x -C /tmp/faces
    python art/src/build_town_faces.py /tmp/faces/astra/faces-3
Then the names go in FACES in art.gd.
"""
import pathlib, sys
from PIL import Image

SRC = pathlib.Path(sys.argv[1])
OUT = pathlib.Path(__file__).resolve().parents[2] / "game/art"
CUT = 880 # of 1024, from the top, in the middle
WHOLE = {"morty": 960, "percy-ludlow": 1000, "clement-abernathy": 1000, "census-man": 1000} # they're holding something
WHOLE["casserole-lady"] = 690 # and she isn't any more. It's a basket now
LEFT_OUT = set() # the ones that didn't come out right

for f in sorted(SRC.glob("*.png")):
    if f.stem in LEFT_OUT: continue
    im = Image.open(f).convert("RGB")
    k = WHOLE.get(f.stem, CUT)
    x = (im.width - k) // 2
    im.resize((420, 420), Image.LANCZOS, box=(x, 0, x + k, k)).save(OUT / f"face-{f.stem}.webp", quality=88, method=6)
