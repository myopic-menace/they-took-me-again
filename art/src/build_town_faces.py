"""Makes the third round of painted faces, for the people in the bigger town, from the pictures on the branch town-faces.
One picture each. They were painted a little farther off than the others, so each is cut in to match:
    git archive origin/town-faces astra | tar x -C /tmp/faces
    python art/src/build_town_faces.py /tmp/faces/astra/faces-3
Then the names go in FACES in art.gd. After Godot has imported them, a new .webp.import needs the same [params] as
the other faces (compress/mode=1 and mipmaps), or the packaging stops.
"""
import pathlib, sys
from PIL import Image

SRC = pathlib.Path(sys.argv[1])
OUT = pathlib.Path(__file__).resolve().parents[2] / "game/art"
CUT = 880 # of 1024, from the top, in the middle
WHOLE = {"morty": 960, "percy-ludlow": 1000, "clement-abernathy": 1000, "census-man": 1000} # they're holding something
WHOLE |= {"welcome-basket-lady": 1024, "man-with-a-tape-measure": 1000, "woman-with-a-white-flag": 1000, "man-with-a-flashlight": 960, "man-with-a-leash": 1024, "old-man-at-the-board": 960}
WHOLE |= {"lonnie": 960, "not-the-sheriff": 960, "ranger-peg": 960, "mr-olmstead": 960, "skullcrusher": 960, "gleeb": 960, "cow-47": 960, "birdwatcher": 960}
LEFT_OUT = {"casserole-lady"} # it's a basket now, so she was painted again

for f in sorted(SRC.glob("*.png")):
    if f.stem in LEFT_OUT: continue
    im = Image.open(f).convert("RGB")
    k = WHOLE.get(f.stem, CUT)
    x = (im.width - k) // 2
    im.resize((420, 420), Image.LANCZOS, box=(x, 0, x + k, k)).save(OUT / f"face-{f.stem}.webp", quality=88, method=6)
