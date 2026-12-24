"""Makes the second round of painted faces, from the sheets on the branch astra-faces. Each sheet has four takes on one person
(A and B on top, C and D below), and these are the ones Everett picked:
    git archive origin/astra-faces astra | tar x -C /tmp/faces
    python art/src/build_faces.py /tmp/faces/astra/faces-2
"""
import pathlib, sys
from PIL import Image

SRC = pathlib.Path(sys.argv[1])
OUT = pathlib.Path(__file__).resolve().parents[2] / "game/art"
PICKS = {
    1: ("lonesome-lou", "A"), 2: ("some-kid", "B"), 3: ("mr-batterby", "D"), 4: ("judge-pike", "C"), 5: ("jogging-man", "B"),
    6: ("mr-moss", "D"), 7: ("joyce", "A"), 8: ("pete", "D"), 9: ("kevin", "B"), 10: ("curtis", "D"),
    11: ("peterson", "B"), 12: ("mr-fabrice", "B"), 13: ("captain-marcel", "B"), 14: ("weatherman-dell", "A"), 15: ("lady-with-a-leash", "A"),
    16: ("gordon", "A"), 17: ("walt", "A"), 18: ("weatherman-nell", "D"), 19: ("king-randall", "D"), 20: ("paperboy", "A"),
    21: ("professor-gloob", "A"), 22: ("reginald", "D"), 23: ("lionel", "A"), 24: ("goblin-phil", "D"), 25: ("big-lorraine", "A"),
    26: ("gary", "B"), 27: ("sir-brenda", "A"), 28: ("hank", "A"), 29: ("mr-paverly", "C"), 30: ("leonard-pym", "B"),
}
EDGE = 7 # the takes are ruled off from each other

for n, (name, take) in PICKS.items():
    im = Image.open(SRC / f"B{n:02}.webp").convert("RGB")
    half = im.width / 2
    x, y = "ABCD".index(take) % 2 * half, "ABCD".index(take) // 2 * half
    im.resize((420, 420), Image.LANCZOS, box=(x + EDGE, y + EDGE, x + half - EDGE, y + half - EDGE)).save(OUT / f"face-{name}.webp", quality=88, method=6)
