"""Merritt Crane, Kenny and Wade Bixby, put together from paintings that are already there, the way build_mended_faces.py does it:
Merritt is Philippa with Skip's cap on, in the colors of extras/crane.gd, and Kenny is Greg with what he's been growing, in the store's green,
and Wade is Norris in beige.
    python art/src/build_rival_faces.py
"""
import math, pathlib
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
ART = pathlib.Path(__file__).resolve().parents[2] / 'game/art'
BIG = 840

def load(n): return Image.open(ART / f'face-{n}.webp').convert('RGB').resize((BIG, BIG), Image.LANCZOS)
def mask(points, soft=1.5):
    m = Image.new('L', (BIG, BIG)); ImageDraw.Draw(m).polygon(points, fill=255)
    return m.filter(ImageFilter.GaussianBlur(soft))
def dyed(im, where, color):
    """The same ink, on another color: where is how much of a pixel is dyed, 0 to 1."""
    a = np.asarray(im).astype(float); lit = a.max(2, keepdims=True) / 255
    top = np.percentile(lit[where > .5], 80)
    return Image.fromarray(np.clip(a * (1 - where[..., None]) + np.array(color) * np.minimum(lit / top, 1.25) * where[..., None], 0, 255).astype('uint8'))
def soft(b): return np.asarray(Image.fromarray((b * 255).astype('uint8')).filter(ImageFilter.GaussianBlur(1))) / 255
def save(im, n): im.resize((420, 420), Image.LANCZOS).save(ART / f'face-{n}.webp', quality=90, method=6)

def merritt():
    a = load('philippa'); n = np.asarray(a).astype(int); y = np.mgrid[:BIG, :BIG][0]
    dress = (y > 680) & (n[..., 2] > n[..., 1] + 14) & (n[..., 0] > n[..., 1] + 10)
    band = np.asarray(mask([(215, 706), (285, 694), (400, 770), (470, 798), (540, 800), (570, 785), (575, 765), (608, 780), (590, 822), (540, 838), (440, 832), (330, 790)], .5)) / 255
    hair = (n[..., 0] > n[..., 1] * 1.75) & (n[..., 0] < 175) & (n[..., 2] < n[..., 1] + 25)
    face = np.asarray(mask([(400, 240), (520, 120), (640, 250), (640, 480), (600, 570), (520, 560), (520, 800), (330, 760), (345, 500), (250, 470), (250, 360), (330, 350)], .5)) > 128
    out = dyed(a, soft(dress) * (1 - band), (206, 152, 62))
    out = dyed(out, soft(dress) * band, (54, 128, 110))
    out = dyed(out, soft(hair & ~face & (y < 790)), (186, 78, 42))
    s = load('skip'); q = np.asarray(s).astype(int)
    s = dyed(s, soft((q[..., 0] > q[..., 1] * 2.2) & (q[..., 0] > 40) & (np.mgrid[:BIG, :BIG][0] < 400)), (134, 112, 82))
    cap = [(0, 0), (839, 0), (839, 200), (712, 215), (714, 275), (690, 302), (640, 302), (626, 270), (600, 236), (560, 233), (500, 238), (420, 250), (330, 270), (278, 276), (230, 318), (190, 362), (168, 386), (146, 372), (112, 330), (0, 330)]
    dx, dy = 14, -28
    moved = Image.new('RGB', (BIG, BIG)); moved.paste(s, (dx, dy)); moved.paste(s.crop((0, 0, BIG, 30)), (dx, 0)) if dy > 0 else None
    moved.paste(moved.crop((dx, 0, dx * 2, BIG)), (0, 0))
    return Image.composite(moved, out, mask([(x + dx if 0 < x < 839 else x, max(0, v + dy)) for x, v in cap]))

def kenny():
    a = load('greg'); n = np.asarray(a).astype(int); y = np.mgrid[:BIG, :BIG][0]
    shirt = (y > 600) & (abs(n[..., 0] - n[..., 2]) < 32) & (n[..., 2] > n[..., 0] - 12) & (n[..., 0] > 60)
    out = dyed(a, soft(shirt), (74, 142, 92)).resize((BIG * 2, BIG * 2), Image.LANCZOS)
    d = ImageDraw.Draw(out)
    for i in range(15): # it's early days
        u = i / 14; x, v = LIP[0][0] + (LIP[1][0] - LIP[0][0]) * u, LIP[0][1] + (LIP[1][1] - LIP[0][1]) * u - math.sin(u * math.pi) * 6
        lean = (u - .5) * 16
        d.line([(x * 2, v * 2), ((x + lean * .5) * 2, (v + 6) * 2), ((x + lean) * 2, (v + 11 + (i % 3) * 2) * 2)], fill=(58, 36, 24), width=5)
    return out.resize((BIG, BIG), Image.LANCZOS)

def wade():
    a = load('norris'); n = np.asarray(a).astype(int); y = np.mgrid[:BIG, :BIG][0]
    hair = (y < 520) & (n[..., 0] > n[..., 1] * 1.75) & (n[..., 0] < 185)
    shirt = (y > 560) & (n[..., 0] > 150) & (n[..., 2] > 120) & (n[..., 0] - n[..., 2] < 75)
    return dyed(dyed(a, soft(hair), (176, 146, 98)), soft(shirt), (206, 184, 142))

LIP = [(456, 442), (580, 440)]

if __name__ == '__main__':
    save(merritt(), 'merritt-crane'); save(kenny(), 'kenny'); save(wade(), 'wade-bixby')
