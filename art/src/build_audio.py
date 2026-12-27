"""Makes every tune in the game, and most of its sounds, from arithmetic. Thirteen sounds are takes that
Everett picked by ear: they live in art/sounds, and picked() sets how loud they are.

    python art/src/build_audio.py [name ...]      (needs numpy and soundfile)

Tunes go to game/music/<name>.ogg and loop. Sounds go to game/sounds/<name>.ogg.
"""
import os, sys, zlib
import numpy as np
import soundfile

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../game')
R = 32000
NAMES = {n: i for i, n in enumerate('C C# D D# E F F# G G# A A# B'.split())}
rng = np.random.default_rng(1947)


def hz(n):
    """'A4' or a midi number to a frequency."""
    if isinstance(n, str):
        n = NAMES[n[:-1]] + 12 * (int(n[-1]) + 1)
    return 440.0 * 2 ** ((n - 69) / 12)


def midi(n):
    return NAMES[n[:-1]] + 12 * (int(n[-1]) + 1)


def tt(s):
    return np.arange(int(s * R)) / R


def env(t, a, d, hold=0.0):
    return np.minimum(1, t / max(a, 1e-4)) * np.exp(-np.maximum(0, t - a - hold) / d)


def low(x, f):
    """A soft low pass, done in one go on the spectrum."""
    X = np.fft.rfft(x)
    q = np.fft.rfftfreq(len(x), 1 / R)
    return np.fft.irfft(X / np.sqrt(1 + (q / f) ** 4), len(x))


def high(x, f):
    return x - low(x, f)


def noise(n):
    return rng.standard_normal(n)


# ------------------------------------------------------------ instruments: (freq, seconds) -> sound

def pluck(f, s, bright=0.5):
    """A plucked string."""
    n = int(max(s, 0.35) * R)
    p = int(R / f)
    b = low(noise(p + 64), 900 + 5000 * bright)[:p]
    b -= b.mean()
    out = np.empty(n)
    k = 0
    keep = 0.996 - 0.02 * (f / 1000)
    while k < n:
        m = min(p, n - k)
        out[k:k + m] = b[:m]
        b = keep * 0.5 * (b + np.roll(b, 1))
        k += m
    out *= np.minimum(1, (n - np.arange(n)) / (0.05 * R))
    return out / (np.abs(out).max() + 1e-6)


def pizz(f, s):
    t = tt(0.32)
    return (np.sin(2 * np.pi * f * t) + 0.5 * np.sin(4 * np.pi * f * t) * np.exp(-t * 20) + 0.25 * np.sin(6 * np.pi * f * t) * np.exp(-t * 30)) * env(t, 0.003, 0.09)


def ep(f, s):
    t = tt(s + 0.5)
    return np.sin(2 * np.pi * f * t + 1.3 * np.exp(-t * 5) * np.sin(2 * np.pi * f * t) + 0.25 * np.exp(-t * 14) * np.sin(2 * np.pi * f * 14 * t)) * env(t, 0.004, 0.5, 0.05) * np.minimum(1, (s + 0.5 - t) / 0.3)


def mar(f, s):
    t = tt(0.5)
    return (np.sin(2 * np.pi * f * t) + 0.3 * np.sin(2 * np.pi * f * 3.93 * t) * np.exp(-t * 30)) * env(t, 0.002, 0.13)


def bell(f, s):
    t = tt(1.4)
    return (np.sin(2 * np.pi * f * t) + 0.5 * np.sin(2 * np.pi * f * 2.76 * t) * np.exp(-t * 5) + 0.25 * np.sin(2 * np.pi * f * 5.4 * t) * np.exp(-t * 9)) * env(t, 0.002, 0.35)


def bass(f, s):
    t = tt(s + 0.08)
    x = np.sin(2 * np.pi * f * t) + 0.35 * np.sin(4 * np.pi * f * t) + 0.12 * np.sin(6 * np.pi * f * t)
    return x * env(t, 0.006, 0.6, s * 0.4) * np.minimum(1, (s + 0.08 - t) / 0.08)


def chip(f, s):
    # a square, a bit rounded off, stepping down in volume the way the old ones did
    t = tt(s)
    x = np.tanh(4 * (np.sin(2 * np.pi * f * t) + 0.25))
    return x * np.ceil(np.maximum(0, 1 - 0.75 * t / max(s, 1e-3)) * 8) / 8 * np.minimum(1, (s - t) / 0.004)


def tuba(f, s):
    t = tt(s + 0.06)
    x = sum(np.sin(2 * np.pi * f * k * t) / k ** 1.4 for k in range(1, 7))
    return np.tanh(x * 1.2) * env(t, 0.03, 0.35, s * 0.5) * np.minimum(1, (s + 0.06 - t) / 0.06)


def brass(f, s):
    t = tt(s + 0.1)
    swell = 1 - 0.7 * np.exp(-t * 9)
    x = sum(np.sin(2 * np.pi * f * k * t * (1 + 0.0004 * np.sin(33 * t))) / k * swell ** (k * 0.7) for k in range(1, 10) if f * k < R / 2.2)
    return x * env(t, 0.03, 1.4, s) * np.minimum(1, (s + 0.1 - t) / 0.1)


def reed(f, s):
    """A clarinet that has seen things."""
    t = tt(s + 0.05)
    v = 1 + 0.004 * np.sin(2 * np.pi * 5.2 * t) * np.minimum(1, t * 3)
    ph = 2 * np.pi * np.cumsum(f * v) / R
    x = np.sin(ph) + 0.4 * np.sin(3 * ph) + 0.18 * np.sin(5 * ph) + 0.08 * np.sin(2 * ph)
    return x * np.minimum(1, t / 0.03) * np.minimum(1, (s + 0.05 - t) / 0.05)


def squeeze(f, s):
    """An accordion: two reeds that nearly agree, and somebody's arms."""
    t = tt(s + 0.06)
    x = sum((np.sign(np.sin(2 * np.pi * f * d * t)) * .3 + np.sin(2 * np.pi * f * d * t) + .5 * np.sin(4 * np.pi * f * d * t) + .35 * np.sin(6 * np.pi * f * d * t)) for d in (1, 1.007))
    return low(x, 3800) * np.minimum(1, t * 22) * np.minimum(1, np.maximum(0, s + .06 - t) * 18) * (.86 + .14 * np.sin(2 * np.pi * 1.1 * t)) * .5


def organ(f, s):
    t = tt(s + 0.05)
    x = sum(a * np.sin(2 * np.pi * f * k * t + 0.6 * np.sin(2 * np.pi * 6.1 * t) * 0.3) for k, a in [(0.5, 0.5), (1, 1), (2, 0.6), (3, 0.3), (4, 0.2)])
    return x * np.minimum(1, t / 0.012) * np.minimum(1, (s + 0.05 - t) / 0.05)


def pad(f, s):
    t = tt(s + 1.0)
    x = sum(np.sin(2 * np.pi * f * d * t + p) + 0.3 * np.sin(4 * np.pi * f * d * t + p) for d, p in [(1, 0), (1.004, 1), (0.996, 2)])
    return x * np.minimum(1, t / 0.7) * np.minimum(1, (s + 1 - t) / 1.0)


def theremin(notes, beat, total):
    """One voice that slides between notes: [(name or None, beats)]."""
    n = int(total * R)
    f = np.zeros(n)
    a = np.zeros(n)
    k = 0.0
    last = None
    for name, b in notes:
        i, j = int(k * beat * R), int((k + b) * beat * R)
        j = min(j, n)
        if name:
            f[i:j] = midi(name)
            a[i:j] = 1
            last = midi(name)
            if j - i > 2400:
                a[j - 1600:j] = 0.35
        else:
            f[i:j] = last or 60
        k += b
    f[f == 0] = last or 60
    w = int(0.09 * R)
    ker = np.hanning(w)
    ker /= ker.sum()
    f = np.convolve(np.pad(f, w, mode='edge'), ker, 'same')[w:-w]
    a = np.convolve(np.pad(a, w), ker, 'same')[w:-w]
    t = np.arange(n) / R
    f = 440 * 2 ** ((f + 0.28 * np.sin(2 * np.pi * 5.6 * t) - 69) / 12)
    ph = 2 * np.pi * np.cumsum(f) / R
    return (np.sin(ph) + 0.22 * np.sin(2 * ph) + 0.08 * np.sin(3 * ph)) * a


def kick(f=0, s=0):
    t = tt(0.3)
    return np.sin(2 * np.pi * (45 * t + 6 * (1 - np.exp(-t * 28)))) * np.exp(-t * 14)


def snare(f=0, s=0):
    t = tt(0.22)
    return high(noise(len(t)), 1200) * np.exp(-t * 22) * 0.5 + np.sin(2 * np.pi * 190 * t) * np.exp(-t * 30) * 0.6


def brush(f=0, s=0):
    t = tt(0.18)
    return high(noise(len(t)), 3000) * np.minimum(1, t / 0.03) * np.exp(-t * 20) * 0.5


def hat(f=0, s=0):
    t = tt(0.06)
    return high(noise(len(t)), 6500) * np.exp(-t * 80) * 0.6


def block(f=0, s=0):
    t = tt(0.12)
    return np.sin(2 * np.pi * 1050 * t) * np.exp(-t * 55) + 0.5 * np.sin(2 * np.pi * 1610 * t) * np.exp(-t * 70)


# ------------------------------------------------------------ writing tunes down

class Tune:
    def __init__(self, beats, bpm):
        self.beat = 60 / bpm
        self.n = int(beats * self.beat * R)
        self.L = np.zeros(self.n)
        self.R = np.zeros(self.n)
        self.beats = beats

    def add(self, x, at, vol, side=0.0):
        """Puts sound in at a beat. What runs over the end comes round to the start, so it loops cleanly."""
        i = int(at * self.beat * R) % self.n
        while len(x):
            m = min(len(x), self.n - i)
            self.L[i:i + m] += x[:m] * vol * min(1, 1 - side)
            self.R[i:i + m] += x[:m] * vol * min(1, 1 + side)
            x, i = x[m:], 0

    def line(self, inst, text, vol, at=0.0, side=0.0, up=0, long=0.92, swing=0.0):
        """'C4:1 E4:.5 -:.5 C4+E4:2' : notes, chords and rests with their length in beats."""
        k = at
        cache = {}
        for w in text.split():
            name, b = w.split(':')
            b = float(b)
            if name != '-':
                late = swing if abs((k % 1) - 0.5) < 0.01 else 0
                for one in name.split('+'):
                    key = (one, b)
                    if key not in cache:
                        cache[key] = inst(hz(midi(one) + up), b * self.beat * long)
                    self.add(cache[key] * rng.uniform(0.86, 1.0), k + late, vol, side)
            k += b
        return k

    def beat_(self, inst, pattern, step, vol, side=0.0, bars=1, skip=()):
        """'x--x' : one hit per x, repeated to fill the tune."""
        x = inst()
        k = 0
        i = 0
        while k < self.beats - 1e-6:
            c = pattern[i % len(pattern)]
            if c != '-' and int(k) not in skip:
                self.add(x * rng.uniform(0.75, 1), k, vol * (1.3 if c == 'X' else 1), side)
            k += step
            i += 1

    def save(self, name, room=0.18, loud=0.16):
        for ch in ('L', 'R'):
            x = getattr(self, ch)
            wet = np.zeros(self.n)
            for d, g in ((0.031, .5), (0.047, .42), (0.071, .36), (0.103, .3), (0.149, .22), (0.211, .16), (0.307, .1)):
                wet += np.roll(x, int((d + (0.004 if ch == 'R' else 0)) * R)) * g
            setattr(self, ch, x + low(wet, 3200) * room)
        x = np.stack([self.L, self.R], 1)
        x *= loud / (np.sqrt((x ** 2).mean()) + 1e-9)
        x = np.tanh(x * 1.1) / 1.1
        put('music', name, x)


# How loud each picked take is at its loudest (for the two that loop: on the whole), in decibels as ears weigh them.
# Close to the sound each one took over from, except that the animals and the groan used to shout.
PICKED = {'airnight': -23.5, 'rain': -14.5, 'thunder': -14, 'door': -21, 'creak': -15, 'paper': -17.5, 'splash': -18, 'munch': -18.5, 'cheer': -16.5, 'groan': -11, 'cluck': -16, 'moo': -11, 'hoot': -11}


def put(folder, name, x, take=False):
    if folder == 'sounds' and name in PICKED and not take:
        return  # a take was picked instead
    os.makedirs(os.path.join(ROOT, folder), exist_ok=True)
    x = np.asarray(x, dtype=np.float32)
    path = os.path.join(ROOT, folder, name + '.ogg')
    # written in slices: the encoder falls over when handed a long sound whole
    with soundfile.SoundFile(path, 'w', R, 1 if x.ndim == 1 else x.shape[1], format='OGG', subtype='VORBIS') as f:
        for i in range(0, len(x), 8192):
            f.write(x[i:i + 8192])
    print(folder, name, round(len(x) / R, 1), 's')


# ------------------------------------------------------------ the tunes

def title():
    # a drive-in flying saucer picture, played slightly too seriously
    t = Tune(64, 104)
    ch = [('A2', 'A3+C4+E4'), ('F2', 'A3+C4+F4'), ('D2', 'A3+D4+F4'), ('E2', 'G#3+B3+E4')] * 2 + [('D2', 'A3+D4+F4'), ('A2', 'A3+C4+E4'), ('B2', 'A3+D#4+F#4'), ('E2', 'G#3+D4+E4')] * 2
    for i, (b, c) in enumerate(ch):
        k = i * 4
        lo = midi(b)
        for q, d in ((0, 0), (1.5, 0), (2, 7), (3, 12), (3.5, 7)):
            t.add(bass(hz(lo + d), 0.4), k + q, 0.5)
        t.line(lambda f, s: pluck(f, s, 0.8), f'-:1 {c}:.5 -:1 {c}:.5 {c}:.5 -:.5', 0.13, k, 0.3)
        t.line(organ, f'{c}:3.6', 0.035, k, -0.3)
    tune = [('A4', 1.5), ('C5', .5), ('E5', 2), ('F5', 1), ('E5', .5), ('C5', .5), ('A4', 2), ('D5', 1.5), ('F5', .5), ('A5', 2), ('G#5', 1.5), ('E5', .5), ('B4', 2),
            ('A4', 1.5), ('C5', .5), ('E5', 2), ('A5', 1), ('G5', .5), ('F5', .5), ('C5', 2), ('D5', 1), ('E5', 1), ('F5', 1), ('D5', 1), ('E5', 3), (None, 1),
            ('F5', 3), ('E5', .5), ('D5', .5), ('C5', 3), ('A4', 1), ('D#5', 2), ('F#5', 1), ('A5', 1), ('G#5', 3), (None, 1),
            ('F5', 1), ('A5', 1), ('D5', 2), ('E5', 1), ('C5', 1), ('A4', 2), ('B4', 1), ('D#5', 1), ('F#5', 2), ('E5', 3), (None, 1)]
    t.add(theremin(tune, t.beat, 64 * t.beat), 0, 0.2)
    t.beat_(kick, 'x---x-x-', .5, 0.55)
    t.beat_(snare, '--x---x-', .5, 0.22)
    t.beat_(hat, 'xxxx', .5, 0.14, 0.4)
    t.save('title', 0.35)


def town():
    # a town that waves at you
    t = Tune(64, 118)
    ch = 'C C F C  A D G G  C C F F  C G C C'.split()
    tri = {'C': ('C2', 'G2', 'E4+G4'), 'F': ('F2', 'C2', 'F4+A4'), 'G': ('G2', 'D2', 'F4+B4'), 'A': ('A2', 'E2', 'E4+C#5'), 'D': ('D2', 'A2', 'F#4+C5')}
    for i, c in enumerate(ch):
        a, b, m = tri[c]
        t.line(tuba, f'{a}:1 -:1 {b}:1 -:1', 0.34, i * 4)
        t.line(pizz, f'-:1 {m}:1 -:1 {m}:1', 0.22, i * 4, 0.35)
    t.line(reed, 'G4:.5 E4:.5 C4:1 -:.5 C4:.5 E4:.5 G4:.5 A4:1 A4:.5 B4:.5 G4:2 F4:.5 A4:.5 C5:1 A4:1 F4:1 G4:1.5 E4:.5 C4:2 '
                 'C#4:.5 E4:.5 A4:1 G4:1 E4:1 F#4:.5 A4:.5 C5:1 B4:.5 A4:.5 F#4:1 G4:1 D4:1 B3:1 D4:1 G4:2 -:2', 0.14, 0, -0.25, swing=0.08)
    t.line(mar, 'E5:.5 G5:.5 E5:.5 C5:.5 G4:1 C5:1 E5:.5 G5:.5 A5:.5 G5:.5 E5:2 F5:.5 A5:.5 F5:.5 C5:.5 A4:1 C5:1 F5:1 A5:1 C6:2 '
                'G5:.5 E5:.5 C5:1 E5:.5 G5:.5 C6:1 B5:.5 A5:.5 G5:.5 F5:.5 D5:1 B4:1 C5:1 G4:1 C5:1 -:1 G5:.5 F#5:.5 G5:.5 E5:.5 C5:1 -:1', 0.3, 32, -0.2, swing=0.08)
    t.beat_(brush, '-x-x', 1, 0.3, 0.2)
    t.beat_(block, 'x---x-x---x-x---', .5, 0.05, 0.5)
    t.save('town', 0.2)


def abc(s):
    """A tune written small: letters and lengths, with : for beats."""
    return [(None if x.split(':')[0] == '-' else x.split(':')[0], float(x.split(':')[1])) for x in s.split()]


def carol():
    # God Rest Ye Merry, Gentlemen (traditional), played by somebody who suspects the gentlemen
    t = Tune(76, 112)
    one = 'E4:1 E4:1 B4:1 B4:1 A4:1 G4:1 F#4:1 E4:1 D4:1 E4:1 F#4:1 G4:1 A4:1 B4:3 '
    tune = abc(one + one + 'B4:1 C5:1 A4:1 B4:1 C5:1 D5:1 E5:1 B4:1 A4:1 G4:1 E4:1 F#4:1 G4:1 A4:2 G4:1 A4:1 B4:2 C5:1 B4:1 B4:1 A4:1 G4:1 F#4:1 E4:2 G4:1 F#4:1 A4:2 G4:1 A4:1 B4:1 C5:1 D5:1 E5:1 B4:1 A4:1 G4:1 F#4:1 E4:3')
    t.add(theremin(tune, t.beat, 76 * t.beat), 0, 0.075, 0.15)
    k = 0
    for n, d in tune:
        if n:
            t.add(pluck(hz(midi(n)), d * t.beat, 0.7), k, 0.12, -0.3)
        k += d
    for i, c in enumerate(['E2', 'E2', 'C2', 'B1', 'E2', 'E2', 'C2', 'B1', 'A1', 'D2', 'E2', 'D2', 'G2', 'E2', 'C2', 'A1', 'B1', 'E2', 'E2']):
        for q, d in ((1, 0), (2, 7), (3, 12), (4, 7)):
            if i * 4 + q < 76:
                t.add(bass(hz(midi(c) + (12 if midi(c) < 36 else 0) + d), 0.34), i * 4 + q, 0.4)
    for k in np.arange(1, 75, 1.0): # sleigh bells. Whose?
        x = tt(0.22)
        c = sum(np.sin(2 * np.pi * f * x) for f in (5230, 6120, 7410, 8850)) * np.exp(-x * 26) * (0.6 if k % 2 else 1.0)
        t.add(c, k, 0.02, 0.45)
    t.save('carol', 0.5, 0.12)


def silent():
    # Silent Night (Gruber, 1818), on a music box in a dark living room
    t = Tune(72, 78)
    g = 'G4:1.5 A4:.5 G4:1 E4:3 '
    tune = abc(g * 2 + 'D5:2 D5:1 B4:3 C5:2 C5:1 G4:3 A4:2 A4:1 C5:1.5 B4:.5 A4:1 ' + g + 'A4:2 A4:1 C5:1.5 B4:.5 A4:1 ' + g + 'D5:2 D5:1 F5:1.5 D5:.5 B4:1 C5:3 E5:3 C5:1.5 G4:.5 E4:1 G4:1.5 F4:.5 D4:1 C4:6')
    k = 0
    for n, d in tune:
        if n:
            f = hz(midi(n) + 12)
            x = tt(min(3.0, d * t.beat + 1.2))
            t.add((np.sin(2 * np.pi * f * x) + 0.35 * np.sin(2 * np.pi * f * 3.01 * x) * np.exp(-x * 5)) * np.exp(-x * 2.2), k, 0.13, 0.1)
        k += d
    for i, c in enumerate(['C3+G3+E4'] * 4 + ['G2+D3+B3'] * 2 + ['C3+G3+E4'] * 2 + ['F2+C3+A3'] * 2 + ['C3+G3+E4'] * 2 + ['F2+C3+A3'] * 2 + ['C3+G3+E4'] * 2 + ['G2+D3+B3'] * 2 + ['C3+G3+E4'] * 3 + ['G2+D3+B3'] + ['C3+G3+E4'] * 2):
        t.line(pad, f'{c}:3', 0.045, i * 3)
    t.save('silent', 0.45, 0.16)


def night():
    # crickets, a long porch, and something up there
    t = Tune(48, 66)
    for i, c in enumerate(['A2+E3+C4', 'F2+C3+A3', 'D2+A2+F3', 'E2+B2+G#3', 'A2+E3+C4', 'F2+C3+E4', 'B2+F3+D4', 'E2+B2+D4']):
        t.line(pad, f'{c}:5.6', 0.05, i * 6)
    t.line(ep, '-:1 E4:1 A4:1 C5:3 -:1 C5:1 A4:1 F4:3 -:1 F4:1 A4:1 D5:2 C5:1 B4:4 -:2 -:1 E5:1 C5:1 A4:3 -:1 A4:1 C5:1 E5:3 D5:2 B4:1 F4:3 E4:4 -:2', 0.14, 0, 0.2)
    t.add(theremin([(None, 20), ('E5', 2), ('D5', 1), ('C5', 1), (None, 18), ('G#4', 2), ('B4', 2), (None, 2)], t.beat, 48 * t.beat), 0, 0.05, -0.4)
    for k in np.arange(0, 48, 1.31):
        x = tt(0.5)
        c = np.sin(2 * np.pi * 4300 * x) * (np.sin(2 * np.pi * 23 * x) > 0.1) * np.sin(np.pi * x / 0.5)
        t.add(low(c, 7000), k + rng.uniform(0, .3), 0.022, rng.uniform(-.8, .8))
    t.save('night', 0.5, 0.1)


def basement():
    # beats to refresh a forum to
    t = Tune(64, 78)
    ch = [('D2', 'F3+A3+C4+E4'), ('G2', 'F3+B3+D4+E4'), ('C2', 'E3+G3+B3+D4'), ('A2', 'E3+G3+C#4+F4')] * 4
    for i, (b, c) in enumerate(ch):
        k = i * 4
        t.line(ep, f'{c}:2.5 -:.5 {c}:1', 0.075, k, -0.1, swing=0.1)
        lo = midi(b)
        for q, d, s in ((0, 0, 1.2), (1.5, 0, .4), (2.5, 7, .4), (3, 12, .5)):
            t.add(bass(hz(lo + d), s * t.beat), k + q, 0.42)
    t.line(reed, '-:16 A4:1.5 C5:.5 E5:1 D5:1 B4:3 -:1 G4:1.5 B4:.5 D5:1 E5:1 C#5:3 -:1 F5:1 E5:.5 D5:.5 C5:1 A4:1 B4:1.5 D5:.5 F5:2 E5:4 -:4', 0.055, 0, 0.35, swing=0.1)
    t.line(mar, '-:.5 E5:.5 D5:1 -:2 -:.5 D5:.5 B4:1 -:2 -:.5 B4:.5 G4:1 -:1 D5:1 C#5:1 -:3', 0.14, 48, -0.4, swing=0.1)
    t.beat_(kick, 'x--x--x-x-------', .5, 0.7)
    t.beat_(snare, '--x-', 1 / 2 * 1, 0.0)
    t.beat_(snare, '-x', 1, 0.26)
    t.beat_(hat, 'x-xxx-x-', .5, 0.12, 0.3)
    t.L += low(noise(t.n), 90) * 0.35 + np.sin(2 * np.pi * 60 * np.arange(t.n) / R) * 0.004
    crack = np.zeros(t.n)
    crack[rng.integers(0, t.n, 260)] = rng.uniform(-1, 1, 260)
    t.L += low(crack, 5000) * 0.5
    t.R += low(np.roll(crack, 900), 5000) * 0.5
    t.save('basement', 0.22, 0.12)


def farm():
    # a banjo, on a porch, with a cow problem
    t = Tune(64, 126)
    ch = 'G G C G  G E A D  G G C C  G D G G'.split()
    roll = {'G': 'G3 B3 D4 G4 B3 D4 G4 D4', 'C': 'G3 C4 E4 G4 C4 E4 G4 E4', 'D': 'F#3 A3 D4 F#4 A3 D4 A4 D4', 'E': 'G#3 B3 E4 G#4 B3 E4 B4 E4', 'A': 'A3 C#4 E4 A4 C#4 E4 G4 E4'}
    banjo = lambda f, s: pluck(f, 0.4, 1.0)
    for i, c in enumerate(ch):
        for j, n in enumerate(roll[c].split()):
            t.add(banjo(hz(n), 0.3), i * 4 + j * .5, 0.15 if j % 3 else 0.22, 0.3)
        a = midi(c + '2')
        a -= 12 if a > 43 else 0
        t.add(bass(hz(a), .5), i * 4, 0.6)
        t.add(bass(hz(a + 7), .5), i * 4 + 2, 0.5)
    t.line(reed, '-:16 -:16 D5:1 B4:.5 A4:.5 G4:1 B4:1 D5:1 E5:.5 D5:.5 B4:2 C5:1 E5:1 G5:1 E5:.5 C5:.5 E5:2 -:2 D5:.5 E5:.5 D5:.5 B4:.5 G4:1 B4:1 A4:1 F#4:1 A4:1 C5:1 B4:.5 A4:.5 G4:3 -:4', 0.1, 0, -0.3)
    t.beat_(brush, '-x', 1, 0.4)
    t.beat_(block, 'x---', .5, 0.06, -0.5)
    t.save('farm', 0.14)


def ship():
    # music for a waiting room nine thousand minutes long
    t = Tune(64, 122)
    ch = [('F2', 'E4+A4+C5'), ('F2', 'E4+A4+C5'), ('G2', 'F4+B4+E5'), ('G2', 'F4+B4+E5'), ('G2', 'F4+A#4+D5'), ('C2', 'E4+A#4+D5'), ('F2', 'E4+A4+C5'), ('F#2', 'E4+A#4+C5')] * 2
    for i, (b, c) in enumerate(ch):
        k = i * 4
        t.line(organ, f'{c}:.75 -:.75 {c}:.5 -:1 {c}:.5 -:.5', 0.045, k, 0.3)
        lo = midi(b)
        for q, d in ((0, 0), (1.5, 7), (2, 7), (3.5, 0)):
            t.add(bass(hz(lo + d), .3), k + q, 0.42)
    blip = lambda f, s: seq((ep(f, s) * 0.8, 0), (bell(f * 2, s) * 0.2, 0))
    t.line(blip, 'C5:1.5 A4:.5 A4:.5 E4:1.5 -:.5 C5:1 A4:.5 A4:.5 E4:1 -:1 B4:1.5 G4:.5 G4:.5 E4:1.5 -:.5 B4:1 G4:.5 F4:.5 D4:1 -:1 '
                 'A#4:1.5 G4:.5 G4:.5 D4:1.5 -:.5 A4:1 G4:.5 E4:.5 C4:1 -:1 A4:2 C5:1 E5:1 D#5:2 C5:1 A#4:1 '
                 'E5:1.5 C5:.5 A4:1 C5:1 E5:1 F5:.5 E5:.5 C5:2 D5:1.5 B4:.5 G4:1 B4:1 E5:3 -:1 D5:1.5 A#4:.5 G4:1 A#4:1 D5:1 E5:.5 D5:.5 A#4:2 C5:3 A4:1 -:4', 0.2, 0, -0.15)
    for k in (15, 31, 47, 62):
        x = tt(0.35)
        t.add(np.sin(2 * np.pi * (900 * x + 500 * np.sin(2 * np.pi * 7 * x) / 7)) * np.exp(-x * 7), k, 0.05, rng.uniform(-.7, .7))
    t.beat_(brush, 'x-xxx-xx', .5, 0.2, 0.2)
    t.beat_(block, 'x--x--x---x--x--', .5, 0.09, -0.4)
    t.beat_(kick, 'x--xx--x', .5, 0.3)
    t.save('ship', 0.3, 0.12)


def homeworld():
    # seven beats to the bar, because of the extra finger
    t = Tune(84, 150)
    ch = ['F3 A3 C4 E4', 'G3 B3 D4 F#4', 'E3 G3 B3 D4', 'A3 C4 E4 G4'] * 3
    for i, c in enumerate(ch):
        k = i * 7
        n = c.split()
        for j, q in enumerate([0, 1, 2, 3, 2, 1, 3, 0, 2, 3, 1, 2, 3, 2]):
            t.add(mar(hz(midi(n[q]) + 12), .3), k + j * .5, 0.2 if j % 4 else 0.3, 0.35 if j % 2 else -0.35)
        lo = midi(n[0]) - 24
        for q in (0, 2, 4, 5.5):
            t.add(bass(hz(lo if q != 4 else lo + 7), .35), k + q, 0.45)
        t.line(pad, '+'.join(n) + ':6.4', 0.028, k)
    t.add(theremin([(None, 28), ('E5', 3), ('C5', 2), ('D5', 2), ('F#5', 5), ('D5', 2), ('B4', 3), ('D5', 2), ('G5', 2), ('E5', 7), ('A5', 3), ('G5', 2), ('E5', 2), ('F#5', 3), ('D5', 2), ('B4', 2), ('E5', 5), ('G5', 2), ('C5', 5), (None, 2)], t.beat, 84 * t.beat), 0, 0.1)
    t.beat_(kick, 'x---x--x--x---', .5, 0.45)
    t.beat_(hat, '--x-x-x-x-x-xx', .5, 0.12, 0.4)
    t.beat_(block, 'x-----x---x---', .5, 0.07, -0.4)
    t.save('homeworld', 0.34, 0.14)


def tense():
    # crouched behind a very thin tree
    t = Tune(64, 112)
    for i, (r, c) in enumerate([('A2', 'C4+D#4'), ('A2', 'C4+E4'), ('F2', 'B3+D#4'), ('E2', 'B3+D4')] * 2 + [('D2', 'C4+F4'), ('D2', 'B3+F4'), ('A2', 'C4+E4'), ('A2', 'C4+D#4'), ('A#2', 'D4+F4'), ('F2', 'C4+D#4'), ('E2', 'B3+D4'), ('E2', 'D4+G#4')]):
        k = i * 4
        lo = midi(r)
        for q, d in ((0, 0), (1, 1), (2, 0), (3, -1)):
            t.add(pizz(hz(lo + d), .3), k + q, 0.5, -0.2)
            t.add(bass(hz(lo + d - 12), .2), k + q, 0.3)
        t.line(pizz, f'-:.5 {c}:.5 -:1.5 {c}:.5 -:1', 0.2, k, 0.35)
    t.line(reed, '-:8 E4:.5 -:.5 D#4:.5 -:.5 E4:.5 -:1.5 G4:.5 F#4:.5 F4:1 E4:2 -:8 A4:.5 -:.5 G#4:.5 -:.5 A4:.5 -:1.5 C5:.5 B4:.5 A#4:1 A4:2', 0.1, 0, 0.1)
    # and somebody else's feet, from the other side of the tree
    t.line(mar, '-:32 A4:.5 -:1 F4:.5 D4:1 -:1 G#4:.5 -:1 F4:.5 D4:1 -:1 E5:.5 -:.5 D#5:.5 -:.5 E5:.5 -:1.5 C5:.5 B4:.5 A4:1 -:2 D5:.5 -:1 A#4:.5 F4:1 -:1 D#5:.5 -:1 C5:.5 A4:1 -:1 G#4:.5 -:.5 B4:.5 -:.5 D5:1 -:1 E5:1 -:3', 0.22, 0, -0.25)
    t.beat_(block, 'x-xx--x-', .5, 0.08, 0.5)
    t.beat_(kick, 'x---', .5, 0.25)
    t.save('tense', 0.3, 0.11)


def audit():
    # a march for one man and all his facts
    t = Tune(64, 108)
    ch = 'C G A F  C F G G  A E F C  D G C C'.split()
    tri = {'C': 'C4+E4+G4', 'G': 'B3+D4+G4', 'A': 'C4+E4+A4', 'F': 'C4+F4+A4', 'E': 'B3+E4+G#4', 'D': 'D4+F#4+A4'}
    for i, c in enumerate(ch):
        k = i * 4
        a = midi(c + '2')
        a -= 12 if a > 43 else 0
        for q, d in ((0, 0), (1, 7), (2, 12), (3, 7)):
            t.add(tuba(hz(a + d), .4), k + q, 0.34)
        t.line(brass, f'{tri[c]}:3.5', 0.028, k, -0.3)
        t.line(pizz, f'-:.5 {tri[c]}:.5 ' * 4, 0.1, k, 0.4)
    t.line(brass, 'G4:1.5 C5:.5 E5:1.5 D5:.5 B4:1 G4:3 A4:1.5 C5:.5 E5:1 A5:1 F5:3 -:1 G5:1.5 E5:.5 C5:1 E5:1 F5:1 A5:1 C6:1.5 A5:.5 G5:3 D5:1 B4:2 G4:2 '
                  'E5:1.5 E5:.5 A5:1 E5:1 G#5:2 E5:2 F5:1.5 E5:.5 C5:1 A4:1 E5:2 G5:2 F#5:1 A5:1 D6:1.5 C6:.5 B5:1 G5:1 A5:1 B5:1 C6:4 -:4', 0.085, 0, 0.1)
    t.beat_(snare, 'x-xxx-x-x-xxxxxx', .5, 0.13)
    t.beat_(kick, 'x-x-', 1 / 1, 0.5)
    t.save('audit', 0.3, 0.15)


def moon():
    # what plays in a rest stop, very slowly, with one sixth of the weight
    t = Tune(96, 92)
    ch = ['F3 A3 C4 E4', 'D3 F3 A3 C4', 'G3 A#3 D4 F4', 'C3 E3 G3 A#3', 'A3 C4 E4 G4', 'D3 F#3 A3 C4', 'G3 A#3 D4 F4', 'C3 E3 A#3 D4'] * 4
    for i, c in enumerate(ch):
        k = i * 3
        n = c.split()
        t.add(bass(hz(midi(n[0]) - 12), .9), k, 0.42)
        for q in (1, 2):
            t.line(ep, '+'.join(n[1:]) + ':.8', 0.075, k + q, 0.25)
        t.line(pad, '+'.join(n) + ':2.8', 0.02, k, -0.2)
    t.line(ep, 'C5:2 A4:1 F4:3 D5:2 A#4:1 G4:3 E5:1 G5:1 E5:1 F#5:2 D5:1 A#4:1 D5:1 F5:1 E5:3 ' * 2, 0.16, 0, 0.1)
    t.add(theremin([(None, 48), ('C5', 3), ('F5', 3), ('D5', 3), ('E5', 3), ('G5', 3), ('F#5', 3), ('F5', 3), ('E5', 3), ('A5', 3), ('F5', 3), ('D5', 3), ('A#4', 3), ('E5', 3), ('A4', 3), ('A#4', 3), ('C5', 3)], t.beat, 96 * t.beat), 0, 0.1)
    t.beat_(brush, '-xx', 1, 0.1, 0.3)
    t.beat_(kick, 'x--', 1, 0.22)
    t.beat_(block, '-----x------', .5, 0.06, -0.4)
    t.save('moon', 0.34, 0.13)


def mall():
    # bossa nova from a ceiling, last serviced in 1998
    t = Tune(64, 112)
    ch = ['F3 A3 C4 E4', 'F3 A3 C4 E4', 'G3 B3 D4 F4', 'G3 B3 D4 F4', 'G3 A#3 D4 F4', 'C3 A#3 D4 E4', 'A3 C4 E4 G4', 'D3 F#3 A3 C4',
          'A#3 D4 F4 A4', 'D#3 G3 C#4 F4', 'A3 C4 E4 G4', 'G#3 B3 D#4 F#4', 'G3 A#3 D4 F4', 'C3 A#3 C#4 E4', 'F3 A3 C4 E4', 'C3 A#3 D4 F#4']
    for i, c in enumerate(ch):
        k = i * 4
        n = c.split()
        root = midi(n[0]) - 12
        for q, up, b in ((0, 0, 1.4), (1.5, 7, .5), (2, 7, 1.4), (3.5, 0, .5)):
            t.add(bass(hz(root + up), b * t.beat), k + q, 0.36)
        t.line(ep, '-:.5 {0}:.5 -:.5 {0}:.5 -:.5 {0}:1 {0}:.5'.format('+'.join(n[1:])), 0.075, k, 0.3)
        t.line(pad, '+'.join(n[1:]) + ':3.9', 0.014, k, -0.2)
    air = ('C5:1.5 A4:.5 E5:2 -:.5 D5:.5 C5:.5 A4:.5 G4:2 B4:1.5 G4:.5 D5:2 -:.5 C5:.5 B4:.5 C#5:.5 D5:2 '
           'D5:1.5 A#4:.5 F5:2 E5:1 D5:.5 A#4:.5 G4:2 G4:.5 A4:.5 C5:1 E5:1 G5:1 F#5:1.5 D5:.5 A4:2 '
           'F5:1.5 D5:.5 A5:2 G5:1 F5:.5 D#5:.5 C#5:2 E5:1.5 C5:.5 G5:2 F#5:1 D#5:.5 B4:.5 G#4:2 '
           'A#4:.5 D5:.5 F5:1 A5:1 F5:1 E5:1 C#5:1 A#4:1 G4:1 A4:3 -:1 -:4')
    t.line(reed, air, 0.085, 0, -0.25)
    t.line(mar, '-:62 G5:.5 A5:.5 C6:.5 E6:.5', 0.2, 0, 0.35)
    t.line(bell, 'C6:1 A5:1 F5:2', 0.05, 60, 0.4)  # attention, shoppers. There is nothing.
    t.beat_(brush, 'x-xx-xx-', .5, 0.09, 0.2)
    t.beat_(block, 'x--x--x---x--x--', .5, 0.06, -0.4)
    t.beat_(kick, 'x--xx--x', .5, 0.15)
    t.save('mall', 0.3, 0.13)


def hill():
    # forty minutes of accordion, from further off than you'd like
    t = Tune(96, 126)
    ch = 'Am Am Dm Am E E Am Am C G C C Dm Am E Am F F C C Dm Am E E Am Dm Am Am E E Am Am'.split()
    tri = {'Am': ('A2', 'E3', 'C4+E4+A4'), 'Dm': ('D3', 'A2', 'D4+F4+A4'), 'E': ('E2', 'B2', 'D4+E4+G#4'), 'C': ('C3', 'G2', 'C4+E4+G4'), 'G': ('G2', 'D3', 'B3+D4+G4'), 'F': ('F2', 'C3', 'C4+F4+A4')}
    for i, c in enumerate(ch):
        a, b, m = tri[c]
        t.line(tuba, f'{a if i % 2 == 0 else b}:1 -:2', 0.2, i * 3)
        t.line(squeeze, f'-:1 {m}:.7 -:.3 {m}:.7 -:.3', 0.035, i * 3, 0.3)
    t.line(squeeze, 'E4:1 A4:1 C5:1 B4:1.5 A4:.5 E4:1 F4:1 A4:1 D5:1 C5:3 B4:1 C5:.5 B4:.5 G#4:1 E4:3 A4:1 C5:.5 B4:.5 A4:1 A4:2 -:1 '
                    'G4:1 C5:1 E5:1 D5:1.5 C5:.5 B4:1 C5:1 E5:1 G5:1 E5:3 F5:1 E5:.5 D5:.5 A4:1 C5:1.5 B4:.5 A4:1 G#4:1 B4:1 E5:1 A4:2 -:1 '
                    'A5:1.5 G5:.5 F5:1 C5:3 G5:1.5 F5:.5 E5:1 C5:3 F5:1 E5:.5 D5:.5 A4:1 E5:1.5 D5:.5 C5:1 B4:1 G#4:1 B4:1 E5:3 '
                    'C5:1 B4:.5 A4:.5 E4:1 F4:1 A4:1 D5:1 C5:1.5 B4:.5 A4:1 E4:3 G#4:1 B4:1 D5:1 C5:.5 B4:.5 G#4:1 E4:1 A4:3 -:3', 0.1, 0, -0.15)
    t.line(squeeze, 'A3:12 E3:6 A3:6 C4:12 D4:6 E3:3 A3:3 F3:6 C4:6 D4:6 E3:6 A3:12 E3:6 A3:6', 0.03, 0, 0.1)
    t.beat_(brush, '-xx', 1, 0.05, 0.3)
    t.save('hill', 0.42, 0.15)


def lake():
    # a banjo that has given up, a slow harmonica, and frogs
    t = Tune(64, 84)
    for i, (a, b, c) in enumerate([('G2', 'D3', 'B3 D4 G4'), ('E2', 'B2', 'G3 B3 E4'), ('C2', 'G2', 'E3 G3 C4'), ('D2', 'A2', 'F#3 A3 D4')] * 4):
        t.line(bass, f'{a}:1.5 -:.5 {b}:1 -:1', 0.16, i * 4)
        x, y, z = c.split()
        t.line(pluck, f'{x}:.5 {z}:.5 {y}:.5 {z}:.5 {x}:.5 {y}:.5 {z}:.5 {y}:.5', 0.1, i * 4, 0.3)
    t.line(reed, '-:4 -:1 B4:1 D5:1.5 B4:.5 G4:3 -:1 A4:1.5 G4:.5 F#4:2 -:1 G4:1 B4:1 D5:1 E5:2.5 D5:.5 B4:1 G4:3 E4:1 A4:4 '
                 '-:2 D5:1 B4:1 G4:2 E4:2 -:1 G4:1 A4:1 C5:1 E5:3 D5:1 B4:4 G4:2 E4:2 -:2 A4:1 F#4:1 D4:3 -:1', 0.055, 0, -0.25)
    for k in np.arange(2, 62, 3.7):
        x = tt(0.34)
        c = np.sin(2 * np.pi * (170 + 60 * x) * x) * (np.sin(2 * np.pi * 34 * x) > 0) * np.sin(np.pi * x / 0.34)
        t.add(low(c, 1400), k + rng.uniform(0, 1.4), 0.07, rng.uniform(-.9, .9))
    for k in np.arange(0, 64, 1.9):
        x = tt(0.4)
        c = np.sin(2 * np.pi * 4600 * x) * (np.sin(2 * np.pi * 21 * x) > 0.1) * np.sin(np.pi * x / 0.4)
        t.add(low(c, 7000), k + rng.uniform(0, .3), 0.014, rng.uniform(-.8, .8))
    t.save('lake', 0.4, 0.12)


def under():
    # a vibraphone in a tunnel, a bass that walks on tiptoe, and a drip
    t = Tune(48, 92)
    for i, (n, c) in enumerate([('A1 C2 E2 G2 F#2 E2', 'G3+C4+E4'), ('D2 F2 A2 C3 B2 A2', 'F3+A3+C4'), ('G1 B1 D2 F2 E2 D2', 'F3+B3+D4'), ('C2 E2 G2 B2 A2 G2', 'E3+G3+B3'),
                                ('F1 A1 C2 E2 D2 C2', 'E3+A3+C4'), ('B1 D2 F2 A2 G2 F2', 'D3+F3+A3'), ('E2 G#2 B2 D3 C3 B2', 'D3+G#3+B3'), ('A1 E2 A2 G2 E2 C2', 'C4+E4+G4')]):
        t.line(pizz, ' '.join(f'{x}:1' for x in n.split()), 0.34, i * 6)
        t.line(ep, f'-:1.5 {c}:.5 -:1 {c}:.5 -:2.5', 0.05, i * 6, 0.3)
    t.line(bell, '-:3 E5:1 G5:.5 A5:1.5 -:1 A5:1 F5:.5 D5:3.5 -:1 D5:.5 F5:1 G5:.5 B5:2 -:1 G5:1 E5:4 -:2 C5:.5 E5:1 A5:1.5 G5:1 -:1 F5:1 D5:.5 A4:3.5 -:1 G#4:.5 B4:1 D5:.5 E5:2 -:1 C5:1 A4:4', 0.07, 0, -0.3)
    t.beat_(brush, '--x---', 1, 0.06, 0.2)
    for k in np.arange(1, 47, 4.3): # the drip
        x = tt(0.2)
        t.add(np.sin(2 * np.pi * (900 + 1500 * x) * x) * np.exp(-x * 26), k + rng.uniform(0, 1), 0.08, rng.uniform(-.8, .8))
    t.save('under', 0.4, 0.2)


def fair():
    # a steam organ with one pipe out of tune, going round, and round
    t = Tune(72, 168)
    for i, (n, c) in enumerate([('C2 G2', 'E4+G4+C5'), ('C2 G2', 'E4+G4+C5'), ('G2 D2', 'F4+G4+B4'), ('G2 D2', 'F4+G4+B4'), ('G2 D2', 'F4+G4+B4'), ('G2 D2', 'D4+F4+B4'), ('C2 G2', 'E4+G4+C5'), ('C2 E2', 'E4+G4+C5'),
                                ('A1 E2', 'E4+A4+C5'), ('E2 B1', 'E4+G#4+B4'), ('A1 E2', 'E4+A4+C5'), ('F1 C2', 'F4+A4+C5'), ('C2 G2', 'E4+G4+C5'), ('A1 E2', 'E4+G4+C#5'), ('D2 G2', 'F4+A4+C5'), ('G1 D2', 'F4+G4+B4'),
                                ('F1 C2', 'F4+A4+C5'), ('F#1 C2', 'F#4+A4+C5'), ('C2 G2', 'E4+G4+C5'), ('A1 E2', 'E4+G4+C#5'), ('D2 A2', 'F4+A4+D5'), ('G1 D2', 'F4+G4+B4'), ('C2 G2', 'E4+G4+C5'), ('C2 G1', 'E4+G4+C5')]):
        a, b = n.split()
        t.line(pizz, f'{a if i % 2 == 0 else b}:1 -:2', 0.36, i * 3)
        t.line(reed, f'-:1 {c}:.4 -:.6 {c}:.4 -:.6', 0.03, i * 3, 0.35)
    t.line(reed, 'E5:1 D#5:.5 E5:.5 G5:1 E5:2 C5:1 D5:1 C#5:.5 D5:.5 F5:1 D5:3 F5:1 E5:.5 F5:.5 A5:1 G5:2 F5:1 E5:1 G5:1 C6:1 C6:2 -:1 '
                 'C6:1 B5:.5 A5:.5 E5:1 B5:2 G#5:1 A5:1 G5:.5 F5:.5 C5:1 A5:3 G5:1 F#5:.5 G5:.5 E5:1 C#5:2 E5:1 F5:1 A5:1 D5:1 B4:2 G4:1 '
                 'A5:1 A5:.5 G5:.5 F5:1 F#5:2 A5:1 G5:1 E5:1 C5:1 C#5:3 D5:1 F5:1 A5:1 B5:2 D6:1 C6:1 G5:.5 E5:.5 G5:1 C5:2 -:1', 0.05, 0, -0.15)
    t.line(bell, 'E6:1 -:5 D6:1 -:5 F6:1 -:5 C6:.5 E6:.5 G6:1 -:4 A5:1 -:5 A5:1 -:5 G6:1 -:5 F6:1 -:5 A6:1 -:5 G6:1 -:5 D6:1 -:5 C7:1 -:5', 0.05, 0, 0.3)
    t.beat_(brush, 'x-x-x-', 1, 0.05, 0.1)
    t.save('fair', 0.4, 0.16)


def lanes():
    # a bowling alley's own cassette, 1989: hair spray, a keytar, and somebody's older brother on drums
    t = Tune(64, 112)
    for i, (b, c) in enumerate([('F2', 'F3+A3+C4+E4'), ('G2', 'F3+B3+D4'), ('E2', 'G3+B3+D4'), ('A2', 'E3+A3+C4')] * 2 + [('D2', 'F3+A3+C4'), ('G2', 'F3+B3+D4'), ('C2', 'E3+G3+B3'), ('A2', 'G3+C#4+E4')] * 2):
        k = i * 4
        lo = midi(b)
        for q, d in ((0, 0), (.5, 12), (1.5, 0), (2, 12), (2.5, 0), (3, 7), (3.5, 12)):
            t.add(bass(hz(lo + d), .22), k + q, .42)
        t.line(ep, f'{c}:1.5 {c}:1 -:.5 {c}:1', .085, k, .3)
        t.line(pad, f'{c}:3.6', .02, k, -.35)
    t.line(organ, 'C5:1.5 A4:.5 C5:1 E5:1 D5:2 B4:1 -:1 B4:1.5 G4:.5 B4:1 D5:1 C5:3 -:1 C5:.5 C5:.5 A4:.5 C5:.5 E5:1 F5:1 G5:1.5 F5:.5 D5:2 E5:1 D5:.5 B4:.5 G4:1 B4:1 C5:.5 B4:.5 A4:2 -:1 '
                  'F5:1.5 E5:.5 D5:1 C5:1 D5:1 F5:.5 D5:.5 B4:2 E5:1.5 D5:.5 C5:1 B4:1 C#5:1 E5:1 G5:2 F5:.5 F5:.5 E5:.5 F5:.5 A5:2 G5:1 F5:.5 G5:.5 D5:2 E5:1.5 G5:.5 E5:2 C#5:1 E5:1 A4:2', .075, 0, -.15)
    t.line(chip, '-:14 E5:.25 G5:.25 A5:.25 C6:.25 A5:1 -:15 A5:.25 G5:.25 E5:.25 C5:.25 A4:1 -:14 B5:.25 G5:.25 E5:.25 D5:.25 C5:1 -:15', .018, 0, .45)
    t.beat_(kick, 'x--xx---', .5, .5)
    t.beat_(snare, '--x---x-', .5, .3)
    t.beat_(hat, 'xxxxxxxX', .5, .1, .35)
    t.save('lanes', .3, .15)


def cozy():
    # a small room with the lamps on. Everybody in it knows something
    t = Tune(64, 92)
    ch = ['C3+E3+G3+B3', 'E3+G3+A3+C4', 'F3+A3+C4+E4', 'F3+G3+B3+D4', 'E3+G3+B3+D4', 'E3+G3+A3+C#4', 'F3+A3+C4+D4', 'F3+G3+B3+D4',
          'F3+A3+C4+E4', 'F#3+A3+C4+D#4', 'E3+G3+B3+C4', 'E3+G3+A3+C#4', 'F3+A3+C4+D4', 'F3+G3+B3+D4', 'C3+E3+G3+A3', 'F3+G3+B3+D4']
    lo = ['C2 E2 G2 B2', 'A2 G2 E2 C2', 'D2 F2 A2 F2', 'G2 F2 D2 B1', 'E2 G2 B2 G2', 'A2 E2 C#2 E2', 'D2 F2 A2 C3', 'B2 A2 G2 G1',
          'F2 A2 C3 A2', 'F#2 A2 C3 A2', 'G2 E2 C2 E2', 'A2 G2 E2 C#2', 'D2 E2 F2 A2', 'G2 F2 E2 D2', 'C2 G2 E2 C2', 'G2 A2 B2 G2']
    for i in range(16):
        t.line(pizz, ' '.join(f'{x}:1' for x in lo[i].split()), .4, i * 4)
        t.line(ep, f'-:1 {ch[i]}:.5 -:1 {ch[i]}:1 -:.5' if i % 2 else f'{ch[i]}:1.5 -:1 {ch[i]}:.5 -:1', .06, i * 4, .3, swing=.12)
    t.line(reed, '-:1 G4:.5 A4:.5 B4:1 D5:1 C5:1.5 A4:.5 E4:2 -:1 F4:.5 G4:.5 A4:1 C5:1 B4:1.5 G4:.5 D4:2 -:1 E4:.5 G4:.5 B4:1 E5:1 D5:.5 C#5:.5 A4:1 G4:2 F4:1 A4:.5 C5:.5 D5:2 B4:1 A4:1 G4:2', .06, 0, -.25, swing=.12)
    t.line(mar, 'C5:.5 E5:.5 A5:1 G5:.5 E5:.5 C5:1 D#5:1 F#5:.5 A5:.5 C6:2 B5:.5 G5:.5 E5:1 G5:2 E5:.5 C#5:.5 A4:1 C#5:1 E5:1 F5:1 D5:.5 A4:.5 F4:2 G4:.5 B4:.5 D5:1 F5:2 E5:1 G5:1 C5:2 -:1 B4:1 D5:1 -:1', .17, 32, -.2, swing=.12)
    t.beat_(brush, 'x-x-', 1, .1, .2)
    t.beat_(brush, '-x-x', 1, .2, .2)
    t.save('cozy', .35, .13)


def mom():
    # the title's own tune, with the lights on: slower, in three, and in the major
    t = Tune(72, 88)
    ch = 'C C Am C F F G C  C C Am Em F G C C  F C D G F C Dm G'.split()
    tri = {'C': ('C3', 'E3+G3+B3'), 'Am': ('A2', 'E3+G3+C4'), 'F': ('F2', 'A3+C4+E4'), 'G': ('G2', 'F3+B3+D4'), 'Em': ('E2', 'G3+B3+D4'), 'D': ('D3', 'F#3+A3+C4'), 'Dm': ('D3', 'F3+A3+C4')}
    for i, c in enumerate(ch):
        a, m = tri[c]
        t.line(pizz, f'{a}:1 -:2', 0.42, i * 3)
        t.line(ep, f'-:1 {m}:.8 -:.2 {m}:.8 -:.2', 0.06, i * 3, 0.25)
        t.line(pad, f'{m}:3', 0.02, i * 3, -0.2)
    air = ('C5:2 E5:1 G5:3 A5:1 G5:1 E5:1 C5:3 F5:2 A5:1 C6:3 B5:1 G5:1 D5:1 E5:3 '
           'C5:2 E5:1 G5:3 C6:1 B5:1 A5:1 E5:3 F5:1 G5:1 A5:1 F5:1 E5:1 D5:1 C5:3 -:3 '
           'A5:2 G5:.5 F5:.5 E5:3 D5:1 F#5:1 A5:1 G5:3 A5:1 C6:1 F5:1 G5:1 E5:1 C5:1 D5:1 E5:1 F5:1 G4:2 B4:1')
    k = 0
    for n, d in abc(air):
        if n:
            f = hz(midi(n))
            x = tt(min(3.0, d * t.beat + 1.2))
            t.add((np.sin(2 * np.pi * f * x) + 0.2 * np.sin(4 * np.pi * f * x) + 0.3 * np.sin(2 * np.pi * f * 3.01 * x) * np.exp(-x * 6)) * np.exp(-x * 2.2), k, 0.13, 0.1)
        k += d
    t.line(reed, 'E4:3 E4:3 E4:3 G4:3 A4:3 A4:3 G4:3 G4:2 -:1 E4:3 E4:3 E4:3 G4:3 A4:3 B4:3 G4:3 -:3', 0.035, 0, -0.3)
    # and for eight bars there's a flying saucer outside the window
    t.add(theremin([('A4', 2), ('G4', .5), ('F4', .5), ('E4', 3), ('D4', 1), ('F#4', 1), ('A4', 1), ('G4', 3), ('A4', 1), ('C5', 1), ('F4', 1), ('G4', 1), ('E4', 1), ('C4', 1), ('D4', 1), ('E4', 1), ('F4', 1), ('G4', 2), (None, 1)], t.beat, 24 * t.beat), 48, 0.05)
    t.save('mom', 0.42, 0.13)


def clues():
    # string, pins, and a clock that knows
    t = Tune(64, 96)
    ch = [('A2', 'A3+C4+E4'), ('A2', 'A3+C4+F4'), ('A2', 'A3+C4+F#4'), ('A2', 'A3+C4+F4'), ('D2', 'A3+D4+F4'), ('D2', 'A3+D4+F#4'), ('E2', 'G#3+D4+F4'), ('E2', 'G#3+D4+E4')] * 2
    for i, (b, c) in enumerate(ch):
        k = i * 4
        lo = midi(b)
        for q, d in ((0, 0), (.5, 12), (1.5, 7), (2.5, 12), (3, 0), (3.5, 7)):
            t.add(pizz(hz(lo + d), .3), k + q, 0.34, -0.2)
        t.line(ep, f'{c}:1.5 -:2.5', 0.07, k, 0.3)
        t.line(pad, f'{c}:4', 0.022, k, -0.3)
    t.line(mar, '-:2 A4:.5 C5:.5 E5:1 F5:1 E5:3 -:2 A4:.5 C5:.5 F#5:1 F5:1 E5:1 C5:2 -:2 D5:.5 F5:.5 A5:1 F#5:1 D5:3 -:1 B4:.5 D5:.5 F5:1 E5:1 G#4:4', 0.2, 32, 0.15)
    t.beat_(block, 'x-', 1, 0.09, 0.45)
    t.beat_(block, '-x', 1, 0.05, 0.45)
    t.beat_(kick, 'x---', 1, 0.2)
    t.save('clues', 0.4, 0.1)


# ------------------------------------------------------------ the sounds

def sweep(a, b, s, curve=1.0):
    t = tt(s)
    f = a * (b / a) ** ((t / s) ** curve)
    return np.sin(2 * np.pi * np.cumsum(f) / R)


def seq(*parts):
    """Sounds one after another, [(sound, start)]."""
    n = max(int(k * R) + len(x) for x, k in parts)
    o = np.zeros(n)
    for x, k in parts:
        i = int(k * R)
        o[i:i + len(x)] += x
    return o


def dream():
    # a music box that can't quite remember it, over a very slow bed
    t = Tune(64, 66)
    ch = ['F3+A3+C4+E4', 'E3+G#3+B3+D#4', 'D3+F3+A3+C4', 'C#3+F3+G#3+B3'] * 2 + ['A#2+D3+F3+A3', 'A2+C#3+E3+G#3', 'G2+A#2+D3+F3', 'C3+E3+A#3+D4'] * 2
    for i, c in enumerate(ch):
        t.line(ep, f'{c}:4', 0.07, i * 4, -0.2 if i % 2 else 0.2)
        t.add(bass(hz(midi(c.split('+')[0]) - 12), 3.2 * t.beat), i * 4, 0.2)
    t.line(mar, 'C6:1 A5:.5 E5:.5 G5:2 -:1 B5:.5 G#5:.5 D#5:2 A5:1 F5:.5 C5:.5 E5:2 -:1.5 G#5:.5 F5:1 -:1 '
                'C6:1 A5:.5 E5:.5 G5:1 A5:1 B5:1.5 D#6:.5 B5:2 A5:1 C6:.5 A5:.5 F5:2 E5:1 -:3 '
                'D6:1 A5:.5 F5:.5 A5:2 C#6:1 G#5:.5 E5:.5 G#5:2 A#5:1 F5:.5 D5:.5 F5:2 E5:1 G5:1 A#5:1 D6:1 '
                'D6:1.5 A5:.5 F5:2 C#6:1.5 G#5:.5 E5:2 A#5:1 A5:1 G5:1 F5:1 E5:4', 0.11, 0, 0.3)
    t.add(theremin([('E4', 8), ('D#4', 8), ('F4', 8), ('E4', 8), ('D4', 8), ('C#4', 8), ('D4', 8), ('C4', 8)], t.beat, 64 * t.beat), 0, 0.05)
    # somebody's snoring, a long way off
    for k in range(1, 64, 8):
        x = tt(2.2)
        t.add(low(noise(len(x)), 260) * np.sin(np.pi * x / 2.2) ** 2 * (1 + .5 * np.sin(2 * np.pi * 24 * x)), k, 0.35, -0.5)
    t.save('dream', 0.6, 0.12)


def school():
    # the marching band, after dark, with only three people in it
    t = Tune(64, 92)
    ch = [('Bb2', 'D4+F4'), ('Eb2', 'G3+Bb3'), ('F2', 'A3+C4'), ('Bb2', 'D4+F4'), ('G2', 'Bb3+D4'), ('C2', 'G3+Bb3'), ('F2', 'A3+C4'), ('F2', 'A3+Eb4')] * 2
    fl = lambda s: s.replace('Bb', 'A#').replace('Eb', 'D#')
    for i, (b, c) in enumerate(ch):
        k = i * 4
        lo = midi(fl(b))
        t.add(bass(hz(lo), 1.1 * t.beat), k, 0.4)
        t.add(bass(hz(lo + 7 if lo > 33 else lo + 7), 0.9 * t.beat), k + 2, 0.34)
        t.line(reed, fl(f'-:1 {c}:.5 -:1.5 {c}:.5 -:.5'), 0.035, k, -0.3)
    t.line(reed, fl('-:4 F4:1 Bb4:1 D5:1.5 C5:.5 A4:3 -:1 Bb4:1 D5:1 F5:2 G5:1.5 F5:.5 D5:2 Eb5:1 D5:1 C5:1 Bb4:1 A4:3 -:1 C5:3 -:1 '
                    '-:4 G4:1 Bb4:1 Eb5:1.5 D5:.5 C5:3 -:1 D5:2 F5:2 G5:1 F5:1 D5:1 Bb4:1 C5:2 Eb5:2 D5:1 C5:1 A4:2 Bb4:3 -:1'), 0.06, 0, 0.2)
    t.line(mar, fl('-:16 D6:.5 Bb5:.5 F5:1 -:2 -:.5 Eb6:.5 D6:1 -:2 C6:.5 A5:.5 F5:1 -:2 -:4'), 0.08, 0, 0.4)
    t.beat_(kick, 'x---', 1, 0.4)
    t.beat_(snare, '--x---xx', .5, 0.12, 0.1)
    t.save('school', 0.55, 0.12)


def plant():
    # a waltz for a machine that's very pleased with itself
    t = Tune(96, 152)
    ch = 'D D G D  Em A D A7  Bm F#m G D  Em A7 D D  G G D Bm  Em A7 F# F#  Bm G D E7  A7 A7 D D'.split()
    tri = {'D': ('D2', 'A2', 'F#4+A4'), 'G': ('G2', 'D2', 'G4+B4'), 'Em': ('E2', 'B2', 'G4+B4'), 'A': ('A2', 'E2', 'E4+C#5'), 'A7': ('A2', 'E2', 'G4+C#5'),
           'Bm': ('B2', 'F#2', 'F#4+B4'), 'F#m': ('F#2', 'C#2', 'F#4+A4'), 'F#': ('F#2', 'C#2', 'F#4+A#4'), 'E7': ('E2', 'B2', 'G#4+D5')}
    for i, c in enumerate(ch):
        a, b, m = tri[c]
        t.line(tuba, f'{a if i % 2 == 0 else b}:1 -:2', 0.3, i * 3)
        t.line(pizz, f'-:1 {m}:1 {m}:1', 0.2, i * 3, 0.35)
    air = ('A4:2 F#4:1 A4:2 D5:1 B4:1 A4:1 G4:1 F#4:3 G4:2 B4:1 A4:2 C#5:1 D5:1 C#5:1 B4:1 A4:3 '
           'B4:2 D5:1 C#5:2 A4:1 B4:1 A4:1 G4:1 F#4:2 D4:1 E4:1 F#4:1 G4:1 A4:1 B4:1 C#5:1 D5:3 -:3 '
           'B4:1 D5:1 G5:1 F#5:1 E5:1 D5:1 A4:1 D5:1 F#5:1 D5:3 G5:2 E5:1 C#5:2 A4:1 A#4:1 C#5:1 F#5:1 E5:2 C#5:1 '
           'D5:2 F#5:1 B4:2 D5:1 A4:1 F#4:1 A4:1 G#4:3 A4:1 C#5:1 E5:1 G5:1 E5:1 C#5:1 D5:3 -:3')
    t.line(reed, air, 0.1, 0, -0.25)
    t.line(mar, air.replace('5:', '6:').replace('4:', '5:'), 0.1, 0, 0.3)
    t.line(bell, 'D6:1 A5:1 F#5:1', 0.05, 45, 0.4)
    t.beat_(block, 'x--x--', .5, 0.07, 0.5)
    t.beat_(brush, '-xx', 1, 0.16, -0.3)
    for k in range(0, 96, 6):  # and the shape machine, two rooms away
        x = tt(0.3)
        t.add(np.sin(2 * np.pi * (70 * x + 3 * (1 - np.exp(-x * 30)))) * np.exp(-x * 14), k, 0.22)
        x = tt(0.35)
        t.add(high(noise(len(x)), 2600) * np.exp(-x * 9) * np.minimum(1, x * 40), k + 1, 0.05, 0.4)
    t.save('plant', 0.25)


def lint():
    # a march for a very small town: somebody's plucking the elastic
    t = Tune(116, 128)
    ch = 'F F C7 C7 C7 C7 F F  F F7 Bb Bbm F C7 F C7  Dm Dm A7 A7 Bb F G7 C7  F F7 Bb Bbm F C7 F F'.split()
    tri = {'F': ('F2', 'C3', 'A4+C5'), 'C7': ('C3', 'G2', 'A#4+E5'), 'F7': ('F2', 'A2', 'A4+D#5'), 'Bb': ('A#2', 'F2', 'A#4+D5'), 'Bbm': ('A#2', 'F2', 'A#4+C#5'),
           'Dm': ('D3', 'A2', 'A4+D5'), 'A7': ('A2', 'E3', 'G4+C#5'), 'G7': ('G2', 'D3', 'B4+F5')}
    for i, c in enumerate(ch):
        a, b, m = tri[c]
        t.line(pizz, f'{a}:1 -:1 {b}:1 -:1', 0.4, i * 4)
        t.line(mar, f'-:1 {m}:.5 -:.5 -:1 {m}:.5 {m}:.5', 0.12, i * 4, 0.3)
    air = ('C5:1 F5:.5 G5:.5 A5:1 F5:1 C5:1 A5:1 C6:2 A#5:1 G5:.5 A5:.5 A#5:1 G5:1 E5:1 G5:1 C5:2 '
           'E5:.5 F5:.5 G5:1 A#5:1 D6:1 C6:1 A#5:1 G5:2 A5:1 C6:.5 A5:.5 G5:1 E5:1 F5:1 F5:1 F5:1 -:1 '
           'C5:1 F5:.5 G5:.5 A5:1 C6:1 D#6:1 C6:1 A5:1 F5:1 D6:1.5 A#5:.5 F5:1 D5:1 C#5:1 F5:1 A#5:2 '
           'A5:1 C6:1 F5:1 A5:1 G5:1 E5:1 D5:1 E5:1 F5:1 A5:1 F5:1 -:1 C5:1 D5:1 E5:1 G5:1 '
           'F5:2 A5:1 D6:1 F6:3 E6:1 E6:2 C#6:1 A5:1 G5:3 A5:1 A#5:1 D6:1 F6:1 D6:1 C6:1 A5:1 F5:2 '
           'B5:1 D6:1 G5:1 B5:1 C6:2 G5:1 E5:1 C5:1 F5:.5 G5:.5 A5:1 C6:1 D#6:1 C6:1 A5:1 F5:1 '
           'D6:1.5 A#5:.5 F5:1 D5:1 C#5:1 F5:1 A#5:2 A5:1 C6:1 A5:1 F5:1 G5:1 C6:1 E5:1 G5:1 F5:1 C5:1 F5:1 -:1 -:4')
    t.line(reed, air, 0.09, 0, -0.2)
    t.line(bell, air, 0.05, 0, 0.35)
    t.beat_(block, 'x-xxx-x-', .5, 0.08, 0.4)
    t.beat_(brush, '-x', 1, 0.14, -0.3)
    for k in range(6, 128, 16):  # a drip, off the hose
        x = tt(0.18)
        t.add(np.sin(2 * np.pi * np.cumsum(700 + 2600 * x) / R) * np.exp(-x * 26), k + .5, 0.14, 0.5)
    t.save('lint', 0.25)


def decaf():
    # a clock, a bass that would rather be in bed, and something out on the lawn
    t = Tune(96, 92)
    ch = 'Dm Dm Bb A7  Dm Dm Gm A7  Bb Bb F F  Gm Gm A7 A7  Dm Bb Gm A7  Dm Dm A7 A7'.split()
    low_ = {'Dm': 'D2 A2 F2 A2', 'Bb': 'A#1 F2 D2 F2', 'A7': 'A1 E2 C#2 G2', 'Gm': 'G1 D2 A#1 D2', 'F': 'F1 C2 A1 C2'}
    mid = {'Dm': 'D3+F3+A3', 'Bb': 'D3+F3+A#3', 'A7': 'C#3+E3+G3', 'Gm': 'D3+G3+A#3', 'F': 'C3+F3+A3'}
    for i, c in enumerate(ch):
        t.line(bass, ' '.join(f'{x}:.5 -:.5' for x in low_[c].split()), 0.5, i * 4)
        t.line(pad, f'{mid[c]}:4', 0.055, i * 4, -0.25)
        if i % 2: t.line(pizz, f'-:2.5 {mid[c]}:.5 -:.5 {mid[c]}:.5', 0.14, i * 4, 0.3)
    air = ('-:4 A4:.5 -:.5 A4:.5 G#4:.5 A4:2 -:4 C#5:1.5 A#4:.5 A4:2 '
           '-:4 D5:.5 -:.5 D5:.5 C#5:.5 D5:2 A#4:1.5 A4:.5 G4:2 E4:4 '
           'F4:1 A#4:1 D5:2 C5:1 A#4:1 F4:2 A4:1 C5:1 F5:2 E5:1 C5:1 A4:2 '
           'G4:1 A#4:1 D5:2 F5:1 D5:1 A#4:2 E5:3 D#5:1 E5:3 -:1 '
           'A4:.5 -:.5 A4:.5 G#4:.5 A4:2 F4:.5 -:.5 F4:.5 E4:.5 F4:2 G4:1 A#4:1 D5:2 C#5:4 '
           'D5:3 -:1 -:4 C#5:1 A4:1 G4:1 E4:1 A4:3 -:1')
    t.line(reed, air, 0.1, 0, 0.15)
    t.line(bell, air, 0.03, 0, -0.3, 12)
    t.beat_(block, 'xo'.replace('o', '-'), .5, 0.06, 0.35)
    t.beat_(brush, '-x', 1, 0.13, -0.2)
    t.beat_(kick, 'x-x-', 1, 0.3)
    t.save('decaf', 0.35)


def airport():
    # what they play while you wait, and you're always going to wait
    t = Tune(104, 112)
    ch = ('Fmaj7 Bbmaj7 Fmaj7 Bbmaj7  Am7 Dm7 Gm7 C9  Fmaj7 Bbmaj7 Am7 D7  Gm7 C9 F6 C9  '
          'Bbmaj7 C9 Am7 Dm7  Gm7 C9 Fmaj7 F7  Bbmaj7 Bbm6').split()
    root = {'Fmaj7': 'F2 C3', 'Bbmaj7': 'A#2 F2', 'Am7': 'A2 E3', 'Dm7': 'D3 A2', 'Gm7': 'G2 D3', 'C9': 'C3 G2', 'D7': 'D3 A2', 'F6': 'F2 C3', 'F7': 'F2 C3', 'Bbm6': 'A#2 F2'}
    mid = {'Fmaj7': 'A3+C4+E4', 'Bbmaj7': 'A3+D4+F4', 'Am7': 'G3+C4+E4', 'Dm7': 'F3+A3+C4', 'Gm7': 'F3+A#3+D4', 'C9': 'E3+A#3+D4', 'D7': 'F#3+C4+D4', 'F6': 'F3+C4+D4', 'F7': 'A3+D#4+F4', 'Bbm6': 'G3+C#4+F4'}
    for i, c in enumerate(ch):
        a, b = root[c].split()
        t.line(bass, f'{a}:1.5 {a}:.5 {b}:1.5 {b}:.5', 0.4, i * 4)
        t.line(ep, f'{mid[c]}:1 -:.5 {mid[c]}:.5 -:.5 {mid[c]}:.5 -:.5 {mid[c]}:.5', 0.09, i * 4, 0.3)
        t.line(pad, f'{mid[c]}:4', 0.04, i * 4, -0.3)
    air = ('C5:1.5 A4:.5 E5:2 D5:1 C5:.5 D5:.5 F5:2 C5:1.5 A4:.5 E5:2 D5:4 '
           'E5:1.5 C5:.5 G4:2 F5:1 E5:.5 D5:.5 A4:2 A#4:1 C5:.5 D5:.5 F5:1 D5:1 E5:3 -:1 '
           'C5:1.5 A4:.5 E5:2 D5:1 C5:.5 D5:.5 A5:2 G5:1.5 E5:.5 C5:2 F#5:1 E5:1 D5:2 '
           'F5:1.5 D5:.5 A#4:2 E5:1 D5:.5 C5:.5 A#4:2 A4:4 -:4 '
           'D5:1 F5:1 A5:2 G5:1 E5:1 D5:2 E5:1 G5:1 C5:2 A4:4 '
           'A#4:1 D5:1 F5:1 A5:1 G5:2 E5:2 E5:4 D#5:4 D5:4 C#5:3 -:1')
    t.line(mar, air, 0.2, 0, -0.15)
    t.line(bell, air, 0.035, 0, 0.3)
    t.beat_(brush, 'x-xxx-xx', .5, 0.07, 0.25)
    t.beat_(block, 'x--x--x---x-x---', .5, 0.05, -0.35)
    for k in (0, 56): # "would the owner of..."
        t.line(bell, 'A5:.5 F5:.5 C5:1', 0.09, k + 2, 0.0)
    t.save('airport', 0.32)


def sim():
    # the town again, on four beeps and no budget. It has forgotten one of the notes
    t = Tune(132, 64)
    ch = 'C C Am Am F F G G  C C Am Am F G C C'.split()
    arp = {'C': 'C4 E4 G4 E4', 'Am': 'A3 C4 E4 C4', 'F': 'F3 A3 C4 A3', 'G': 'G3 B3 D4 B3'}
    low = {'C': 'C2', 'Am': 'A1', 'F': 'F1', 'G': 'G1'}
    for i, c in enumerate(ch):
        t.line(chip, ' '.join(f'{x}:.25' for x in arp[c].split() * 4), 0.05, i * 4, 0.4 if i % 2 else -0.4)
        t.line(chip, f'{low[c]}:.5 -:.5 {low[c]}:.5 -:.5 {low[c]}:.5 {low[c]}:.5 -:1', 0.13, i * 4)
    air = ('G4:.5 E4:.5 G4:.5 C5:1 -:.5 B4:.5 A4:.5 G4:1.5 E4:.5 C4:2 '
           'A4:.5 E4:.5 A4:.5 C5:1 -:.5 B4:.5 C5:.5 A4:3 -:1 '
           'F4:.5 A4:.5 C5:.5 F5:1 -:.5 E5:.5 D5:.5 C5:1.5 A4:.5 F4:2 '
           'G4:.5 B4:.5 D5:.5 G5:1 -:.5 F#5:.5 F5:.5 D5:4 '
           'G4:.5 E4:.5 G4:.5 C5:1 -:.5 B4:.5 A4:.5 G4:.25 G4:.25 G4:.25 G4:.25 G4:.25 G4:.25 G4:.25 G4:.25 -:2 '
           'A4:.5 E4:.5 A4:.5 C5:1 -:.5 B4:.5 C5:.5 A4:3 -:1 '
           'F4:.5 A4:.5 C5:1 A4:.5 G4:.5 F4:1 G4:.5 B4:.5 D5:1 B4:.5 A4:.5 G4:1 '
           'C5:1 G4:.5 E4:.5 C4:2 -:4')
    t.line(chip, air, 0.1, 0, 0.1)
    for b in range(64):
        n = noise(int(len(tt(.09))))
        t.add(high(n, 2500) * np.exp(-np.linspace(0, 7, len(n))), b + (.5 if b % 8 == 7 else 0), 0.05 if b % 2 else 0.025, 0.0)
    t.save('sim', 0.32)


def quest():
    # a tavern, a long time ago, on the only two instruments he owns
    t = Tune(96, 176)
    ch = 'Dm Dm C C Dm Dm Am Am  F F C C Dm C Dm Dm  F F C C Bb Bb Am Am  Dm Dm C C Dm Am Dm Dm'.split()
    arp = {'Dm': 'D3 A3 D4', 'C': 'C3 G3 E4', 'Am': 'A2 E3 C4', 'F': 'F2 C3 A3', 'Bb': 'A#2 F3 D4'}
    for i, c in enumerate(ch):
        a = arp[c].split()
        t.line(pluck, f'{a[0]}:1 {a[1]}:1 {a[2]}:1', 0.12, i * 3, -0.25)
        t.line(tuba, f'{a[0]}:2 -:1', 0.05, i * 3)
    air = ('D5:1 E5:.5 F5:.5 E5:1 D5:2 A4:1 C5:1 D5:.5 E5:.5 D5:1 C5:2 G4:1 '
           'D5:1 E5:.5 F5:.5 G5:1 A5:2 F5:1 E5:1 F5:.5 E5:.5 D5:1 E5:3 '
           'A5:1.5 G5:.5 F5:1 C5:2 F5:1 E5:1.5 D5:.5 C5:1 G4:3 '
           'A4:1 D5:1 F5:1 E5:1 C5:1 E5:1 D5:3 -:3 '
           'A5:1 A5:.5 G5:.5 A5:1 C6:2 A5:1 G5:1 G5:.5 F5:.5 G5:1 E5:3 '
           'F5:1 F5:.5 E5:.5 F5:1 D5:2 F5:1 E5:3 C#5:3 '
           'D5:1 E5:.5 F5:.5 E5:1 D5:2 A4:1 C5:1 D5:.5 E5:.5 D5:1 C5:2 G4:1 '
           'A4:1 D5:1 F5:1 E5:1 C5:1 A4:1 D5:6')
    t.line(reed, air, 0.07, 0, 0.2)
    t.line(pluck, air, 0.05, 0, 0.1)
    t.beat_(block, 'x-xx-x', .5, 0.06, 0.35)
    t.beat_(kick, 'x--', 1, 0.16)
    for k in (45, 93): # a dropped die
        for j in range(5): t.line(block, 'C5:.25', 0.09, k + j * (.42 - j * .05), -0.4)
    t.save('quest', 0.3)


def heist():
    # cool, careful, and wearing sandals
    t = Tune(64, 116)
    walk = {'Em': 'E2 G2 A2 A#2 B2 A#2 A2 G2', 'Am': 'A2 C3 D3 D#3 E3 D#3 D3 C3', 'B7': 'B2 D#3 F#3 A3 G3 F#3 D#3 B2'}
    ch = 'Em Em Em Em Am Am Em Em B7 Am Em B7 Em Em Am Em'.split()
    for i, c in enumerate(ch):
        t.line(bass, ' '.join(f'{x}:.5' for x in walk[c].split()), 0.2, i * 4)
        stab = {'Em': 'G3+B3+D4+F#4', 'Am': 'G3+C4+E4+A4', 'B7': 'A3+D#4+F#4+B4'}[c]
        t.line(ep, f'-:1.5 {stab}:.5 -:1.5 {stab}:.5', 0.06, i * 4, -0.3)
    air = ('-:4 B4:.5 D5:.5 E5:1 -:2 -:4 G5:.5 F#5:.5 D5:.5 B4:.5 A4:1 B4:1 '
           'C5:.5 E5:.5 A5:1 -:1 G5:.5 E5:.5 D#5:.5 E5:.5 C5:1 -:2 B4:.5 D5:.5 E5:1 -:2 -:4 '
           'F#5:1.5 D#5:.5 B4:2 E5:1.5 C5:.5 A4:2 G4:.5 A4:.5 A#4:.5 B4:.5 D5:1 E5:1 D#5:1 F#5:1 B5:2 '
           'E5:.5 -:.5 E5:.5 -:.5 G5:1 F#5:1 E5:.5 D5:.5 B4:3 C5:.5 E5:.5 G5:.5 A5:.5 G5:1 E5:1 E5:1 B4:1 E4:2')
    t.line(brass, air, 0.075, 0, 0.25)
    t.beat_(brush, 'x-xxx-xx', .5, 0.08, 0.2)
    t.beat_(hat, '--x---x-', .5, 0.05, -0.2)
    t.beat_(block, '-------x------x-', .5, 0.06, 0.4)
    t.beat_(kick, 'x---x-x-', .5, 0.12)
    t.save('heist', 0.3)


def tuesday():
    # a very nice morning. The last bar is the first bar
    t = Tune(64, 132)
    ch = 'G Em C D G Em C D C G Am D C D G G'.split()
    lo = {'G': 'G2:1 D3:1 B2:1 D3:1', 'Em': 'E2:1 B2:1 G2:1 B2:1', 'C': 'C3:1 G2:1 E3:1 G2:1', 'D': 'D3:1 A2:1 F#3:1 A2:1', 'Am': 'A2:1 E3:1 C3:1 E3:1'}
    hi = {'G': 'B3+D4+G4', 'Em': 'B3+E4+G4', 'C': 'C4+E4+G4', 'D': 'A3+D4+F#4', 'Am': 'C4+E4+A4'}
    for i, c in enumerate(ch):
        t.line(bass, lo[c], 0.17, i * 4)
        t.line(ep, f'-:1 {hi[c]}:.5 -:1.5 {hi[c]}:.5 -:.5', 0.07, i * 4, -0.3)
    air = ('D5:.5 G5:.5 B5:1 A5:.5 G5:.5 D5:1 E5:.5 G5:.5 B5:1 A5:2 G5:.5 E5:.5 C5:1 E5:.5 G5:.5 C6:1 B5:1 A5:1 F#5:2 '
           'D5:.5 G5:.5 B5:1 A5:.5 G5:.5 D5:1 E5:.5 G5:.5 B5:1 A5:2 G5:.5 E5:.5 C5:1 E5:.5 G5:.5 C6:1 B5:1 A5:1 D6:2 '
           'C6:1 G5:1 E5:1 G5:1 B5:1.5 G5:.5 D5:2 C5:.5 E5:.5 A5:1 G5:.5 E5:.5 C5:1 D5:1 F#5:1 A5:2 '
           'C6:.5 B5:.5 A5:.5 G5:.5 E5:2 D5:.5 E5:.5 F#5:.5 A5:.5 C6:2 B5:1 G5:1 D5:1 B4:1 G4:3 -:1')
    t.line(brass, air, 0.07, 0, 0.2)
    t.beat_(brush, 'x-xxx-xx', .5, 0.08, 0.2)
    t.beat_(block, 'x---x---', .5, 0.05, -0.4)
    t.beat_(kick, 'x---x---', .5, 0.12)
    t.save('tuesday', 0.3)


def ohio():
    # a parade. It's nearly the right song
    t = Tune(64, 120)
    ch = 'C C F C C Am D G C C F C F C G C'.split()
    lo = {'C': 'C3:1 G2:1 C3:1 G2:1', 'F': 'F2:1 C3:1 F2:1 C3:1', 'G': 'G2:1 D3:1 G2:1 B2:1', 'Am': 'A2:1 E3:1 A2:1 E3:1', 'D': 'D3:1 A2:1 D3:1 F#3:1'}
    hi = {'C': 'E4+G4+C5', 'F': 'F4+A4+C5', 'G': 'D4+G4+B4', 'Am': 'E4+A4+C5', 'D': 'F#4+A4+D5'}
    for i, c in enumerate(ch):
        t.line(tuba, lo[c], 0.12, i * 4)
        t.line(reed, f'-:1 {hi[c]}:.5 -:1.5 {hi[c]}:.5 -:.5', 0.035, i * 4, -0.3)
    air = ('G5:1.5 E5:.5 C5:1 E5:1 G5:1 C6:2 G5:1 A5:1.5 F5:.5 A5:1 C6:1 G5:3 -:1 '
           'E5:1.5 F5:.5 G5:1 G5:1 A5:1 E5:2 C5:1 D5:1 F#5:1 A5:1 F#5:1 G5:2 B5:.5 A5:.5 G5:1 '
           'G5:1.5 E5:.5 C5:1 E5:1 G5:1 C6:2 D#6:1 C6:1.5 A5:.5 F5:1 A5:1 G5:3 -:1 '
           'A5:1 A5:.5 G5:.5 F5:1 A5:1 G5:1 E5:1 C5:2 D5:1 E5:.5 F5:.5 B4:1 D5:1 C5:3 -:1')
    t.line(brass, air, 0.08, 0, 0.2)
    t.line(ep, air, 0.03, 0, -0.2)
    t.beat_(brush, 'x-xxx-xx', .5, 0.12, 0.1)
    t.beat_(kick, 'x---x---', .5, 0.18)
    t.save('ohio', 0.3)


def court():
    # very serious. It keeps losing its place
    t = Tune(64, 96)
    ch = 'Am Am E E Am Dm E Am F C Dm E Am Dm E Am'.split()
    lo = {'Am': 'A2:1 E2:1 A2:1 C3:1', 'E': 'E2:1 B2:1 E3:1 G#2:1', 'Dm': 'D3:1 A2:1 D3:1 F2:1', 'F': 'F2:1 C3:1 F2:1 A2:1', 'C': 'C3:1 G2:1 C3:1 E2:1'}
    hi = {'Am': 'A3+C4+E4', 'E': 'G#3+B3+E4', 'Dm': 'A3+D4+F4', 'F': 'A3+C4+F4', 'C': 'G3+C4+E4'}
    for i, c in enumerate(ch):
        t.line(tuba, lo[c], 0.1, i * 4)
        t.line(pluck, f'{hi[c]}:1 {hi[c]}:1 {hi[c]}:1 {hi[c]}:1', 0.05, i * 4, -0.3)
    air = ('A4:.5 B4:.5 C5:.5 A4:.5 E5:1 E5:1 A5:.5 G#5:.5 A5:.5 E5:.5 C5:2 B4:.5 C5:.5 D5:.5 B4:.5 G#4:1 B4:1 E5:1.5 -:.5 E4:2 '
           'A4:.5 B4:.5 C5:.5 A4:.5 E5:1 E5:1 F5:.5 E5:.5 D5:.5 F5:.5 A5:2 G#5:.5 F#5:.5 E5:.5 D5:.5 C5:.5 B4:.5 G#4:1 A4:2 -:2 '
           'C5:1 F5:1 A5:1 F5:1 G5:1 E5:1 C5:2 F5:.5 E5:.5 D5:.5 C5:.5 D5:1 A4:1 G#4:1 B4:1 E5:2 '
           'A5:.5 G#5:.5 A5:.5 E5:.5 C5:1 A4:1 D5:.5 E5:.5 F5:.5 D5:.5 A4:1 F5:1 E5:.5 D5:.5 C5:.5 B4:.5 G#4:1 B4:1 A4:1 -:1 A3:1 -:1')
    t.line(pluck, air, 0.11, 0, 0.2)
    t.line(reed, air, 0.025, 0, -0.1)
    t.beat_(block, '--------------x-', .5, 0.12)
    t.save('court', 0.3)


def noir():
    # ten past eight, and it's raining on the bass player
    t = Tune(76, 96)
    ch = 'Am Am Dm6 Dm6 Am F7 E7 E7  Am Am Dm6 Dm6 F7 E7 Am E7  Dm6 Dm6 Am Am B7 B7 E7 E7'.split()
    walk = {'Am': 'A2 C3 E3 G3', 'Dm6': 'D3 F3 A3 B3', 'F7': 'F2 A2 C3 D#3', 'E7': 'E2 G#2 B2 D3', 'B7': 'B2 D#3 F#3 A3'}
    mid = {'Am': 'G3+C4+E4', 'Dm6': 'F3+B3+D4', 'F7': 'A3+D#4+G4', 'E7': 'G#3+D4+G4', 'B7': 'A3+D#4+F#4'}
    for i, c in enumerate(ch):
        n = walk[c].split()
        if i % 2: n = n[::-1]
        t.line(bass, ' '.join(f'{x}:1' for x in n), 0.42, i * 4)
        t.line(ep, f'-:1.5 {mid[c]}:.5 -:1 {mid[c]}:1', 0.11, i * 4, 0.35)
    air = ('-:1 E5:1.5 D5:.5 C5:1 B4:.5 C5:.5 A4:3 -:1 A4:.5 B4:.5 D5:1 F5:1 E5:3 -:1 '
           '-:1 E5:1.5 D5:.5 C5:1 D#5:1 C5:.5 A4:.5 G4:1 A4:1 G#4:4 -:2 B4:1 D5:1 '
           '-:1 E5:1.5 G5:.5 E5:1 D5:.5 C5:.5 A4:3 -:1 D5:.5 F5:.5 A5:1 B5:1 A5:3 -:1 '
           'G5:1 F5:.5 D#5:.5 C5:1 A4:1 B4:1 G#4:1 E4:2 A4:4 -:4 '
           'F5:1.5 E5:.5 D5:1 B4:1 D5:2 A4:2 E5:1.5 D5:.5 C5:1 A4:1 C5:2 G4:2 '
           'D#5:1.5 F#5:.5 A5:1 F#5:1 D#5:1 B4:1 A4:2 G#4:1 B4:1 D5:1 E5:1 G#5:3 -:1')
    t.line(reed, air, 0.12, 0, -0.2)
    t.beat_(brush, 'x-xx', 1, 0.13, 0.25)
    t.beat_(brush, '---x---x', .5, 0.08, -0.25)
    x = tt(6.0)
    for k in range(0, 96, 7):  # rain
        n = len(tt(7 * 60 / 76 + .8))
        q = high(noise(n), 3000) * np.hanning(n) ** .3
        t.add(q, k, 0.022, 0.0)
    t.save('noir', 0.35)


def sounds():
    s = {}
    t = tt(0.05)
    s['tick'] = np.sin(2 * np.pi * 1400 * t) * np.exp(-t * 110)
    t = tt(0.09)
    s['pick'] = np.sin(2 * np.pi * 720 * t) * np.exp(-t * 50) + np.sin(2 * np.pi * 1080 * t) * np.exp(-t * 60) * .6
    t = tt(0.11)
    s['step'] = low(noise(len(t)), 700) * np.exp(-t * 45) + np.sin(2 * np.pi * 85 * t) * np.exp(-t * 40)
    s['steps'] = seq(*[(s['step'] * (1 - i * .1) + 0, i * .17) for i in range(6)])
    t = tt(0.05)
    s['key'] = high(noise(len(t)), 1800) * np.exp(-t * 130) + 0.5 * np.sin(2 * np.pi * 310 * t) * np.exp(-t * 90)
    t = tt(0.55)
    creak = np.sin(2 * np.pi * np.cumsum(260 + 110 * t + 25 * np.sin(40 * t)) / R)
    s['door'] = seq((high(noise(3000), 900) * np.exp(-np.arange(3000) / 300) * .7, 0), (low(np.sign(creak) * np.abs(np.sin(2 * np.pi * 31 * t)) ** 6, 1500) * np.exp(-t * 5) * .5, .03))
    t = tt(0.42)
    s['whoosh'] = low(noise(len(t)), 1800) * np.sin(np.pi * t / .42) ** 2 * 1.4 + sweep(240, 620, .42) * np.sin(np.pi * t / .42) ** 2 * .2
    s['item'] = seq(*[(bell(hz(n), 1) * .5, i * .07) for i, n in enumerate(['G5', 'B5', 'D6'])])
    s['clue'] = seq(*[(bell(hz(n), 1) * .4, i * .13) for i, n in enumerate(['E5', 'A#5', 'A5', 'E6'])], (theremin([('E4', 1), ('A#4', 1.4)], .3, .9) * .25, 0))
    s['lock'] = seq((bell(hz('C6'), 1) * .5, 0), (bell(hz('G6'), 1) * .5, .1), (organ(hz('C4'), .5) * .12, 0))
    s['win'] = seq(*[(brass(hz(n), d) * .22, k) for n, k, d in [('C5', 0, .1), ('C5', .13, .1), ('E5', .26, .1), ('G5', .39, .45), ('E5', .39, .45), ('C5', .39, .45)]])
    t = tt(0.3)
    s['bonk'] = np.sin(2 * np.pi * np.cumsum(330 - 420 * t) / R) * np.exp(-t * 12) + .5 * block()[:len(t)].sum() * 0
    t = tt(0.16)
    s['pin'] = (np.sin(2 * np.pi * 1250 * t) + .7 * np.sin(2 * np.pi * 1930 * t) + .4 * np.sin(2 * np.pi * 2710 * t)) * np.exp(-t * 42)
    t = tt(1.5)
    s['roll'] = low(noise(len(t)), 220) * (1 + .5 * np.sin(2 * np.pi * 9 * t)) * np.minimum(1, t * 8) * np.minimum(1, (1.5 - t) * 3) * 2.5
    t = tt(3.4)
    wob = 2 ** (1.1 * np.sin(2 * np.pi * (2.2 + 1.4 * t) * t) / 12 * 3)
    f = 170 * 2 ** (t * .75) * wob
    ph = 2 * np.pi * np.cumsum(f) / R
    s['abduct'] = (np.sin(ph) + .5 * np.sin(1.503 * ph) + .3 * np.sin(2.01 * ph)) * np.minimum(1, t * 2) * np.minimum(1, (3.4 - t) * 1.6) + low(noise(len(t)), 500) * t / 3.4 * .6
    t = tt(0.4)
    s['thud'] = np.sin(2 * np.pi * (60 * t + 5 * (1 - np.exp(-t * 25)))) * np.exp(-t * 11) * 1.4 + low(noise(len(t)), 900) * np.exp(-t * 28) * .7
    s['alert'] = seq((reed(hz('D#5'), .08) * .5, 0), (reed(hz('A5'), .3) * .5, .1))
    s['caught'] = seq(*[(brass(hz(n), d) * .3, k) for n, k, d in [('D#4', 0, .2), ('D4', .26, .2), ('C#4', .52, .2), ('C4', .78, .7)]])
    t = tt(1.5)
    s['sleep'] = low(noise(len(t)) * (np.sin(2 * np.pi * 27 * t) > -.2), 420) * np.maximum(0, np.sin(np.pi * t / .75)) ** 2 * 2.4 + sweep(420, 260, 1.5) * np.maximum(0, np.sin(np.pi * t / .75)) * (t > .75) * .22
    s['camera'] = seq((s['key'] * 1.0, 0), (s['key'] * .7, .07), (low(noise(int(.7 * R)), 1500) * np.sign(np.sin(2 * np.pi * 63 * tt(.7))) * .25 * np.minimum(1, tt(.7) * 20) * np.minimum(1, (.7 - tt(.7)) * 10), .2))
    t = tt(1.3)
    s['fizz'] = seq((high(noise(1600), 1500) * np.exp(-np.arange(1600) / 200), 0), (high(noise(len(t)), 4200) * np.exp(-t * 3) * .5, .04), *[(sweep(300, 520, .09) * np.hanning(int(.09 * R)) * .8, .75 + i * .15) for i in range(4)])
    s['locked'] = seq((s['key'] * .9 + 0, 0), (low(noise(2500), 600) * np.exp(-np.arange(2500) / 400), .02), (low(noise(2500), 600) * np.exp(-np.arange(2500) / 400), .16))
    t = tt(1.0)
    s['boot'] = seq((np.sin(2 * np.pi * 880 * tt(.12)) * .4, 0), (low(noise(len(t)), 260) * np.minimum(1, t * 4) * (1 - t) * 1.5 + np.sin(2 * np.pi * 120 * t) * .1 * (1 - t), .1), *[(s['key'] * .5, .3 + .05 * i * (1 + i % 3 * .4)) for i in range(9)])
    t = tt(3.0)
    x = high(low(noise(len(t)), 3800), 500) * (1 + .4 * np.sin(2 * np.pi * t / 3 * 5)) + np.sin(2 * np.pi * np.cumsum(900 + 500 * np.sin(2 * np.pi * t / 3)) / R) * .12
    k = int(.2 * R)
    x[:k] = x[:k] * np.linspace(0, 1, k) + x[-k:] * np.linspace(1, 0, k)
    s['static'] = x[:-k] * .5
    t = tt(1.5)
    f = 520 + 260 * np.minimum(1, t * 7) + 30 * np.sin(2 * np.pi * 8 * t)
    ph = 2 * np.pi * np.cumsum(f) / R
    s['scream'] = np.tanh(2 * (np.sin(ph) + .6 * np.sin(2 * ph) + .5 * np.sin(3 * ph))) * np.minimum(1, t * 20) * np.minimum(1, (1.5 - t) * 3) * .5
    s['slam'] = seq((s['thud'], 0), (sum(brass(hz(n), .5) for n in ['C3', 'G3', 'C4', 'E4', 'G4']) * .16, 0))
    n = int(2.6 * R)
    claps = np.zeros(n)
    for i in range(420):
        j = int(rng.uniform(0, 2.4) * R)
        m = min(900, n - j)
        claps[j:j + m] += (high(noise(900), 900) * np.exp(-np.arange(900) / 160))[:m] * rng.uniform(.1, .5)
    s['cheer'] = claps * np.minimum(1, (2.6 - tt(2.6)) * 1.3)
    t = tt(0.6)
    ph = 2 * np.pi * np.cumsum(620 + 380 * np.sin(np.pi * np.minimum(1, t / .55)) ** 1) / R
    s['meow'] = (np.sin(ph) + .5 * np.sin(2 * ph) + .3 * np.sin(3 * ph)) * np.sin(np.pi * t / .6) ** .7 * .5
    t = tt(1.4)
    ph = 2 * np.pi * np.cumsum(120 + 45 * np.sin(np.pi * t / 1.4)) / R
    s['moo'] = low(np.tanh(3 * (np.sin(ph) + .5 * np.sin(2 * ph))), 700) * np.sin(np.pi * t / 1.4) ** .5
    t = tt(0.32)
    s['beep'] = np.sin(2 * np.pi * 1000 * t) * np.minimum(1, t * 200) * np.minimum(1, (.32 - t) * 200) * .8
    t = tt(0.55)
    s['ring'] = (np.sin(2 * np.pi * 850 * t) + np.sin(2 * np.pi * 1130 * t)) * (np.sin(2 * np.pi * 22 * t) > -.2) * np.minimum(1, (.55 - t) * 8) * .5
    t = tt(1.5)
    f = 105 - 28 * t + 7 * np.sin(2 * np.pi * 4.5 * t)
    x = np.tanh(3 * np.sin(2 * np.pi * np.cumsum(f) / R)) + .3 * noise(len(t)) * (t < .12)
    s['groan'] = (low(x, 520) + .45 * low(high(x, 700), 1300) * np.sin(np.pi * t / 1.5)) * np.minimum(1, t * 12) * np.minimum(1, (1.5 - t) * 2.2) * .7
    t = tt(.2)
    s['snip'] = seq((high(noise(len(t)), 3500) * np.exp(-t * 60) * .8 + np.sin(2 * np.pi * 3100 * t) * np.exp(-t * 45) * .4, 0), (high(noise(len(t)), 2500) * np.exp(-t * 80) * .9, .11))
    t = tt(2.6)
    # a table of people from somewhere else, who have only just found out about laughing
    wet = np.random.default_rng(41)
    laugh = []
    for who in range(5):
        at, base, gap = who * .05, [300, 520, 190, 410, 640][who], [.13, .1, .17, .12, .09][who]
        for i in range(int((1.35 - at) / gap)):
            n = gap * .8
            u = tt(n)
            f = base * (1 + .25 * np.sin(np.pi * u / n)) * (1.1 - i * .02) * wet.uniform(.95, 1.06)
            ph = 2 * np.pi * np.cumsum(f + 30 * np.sin(2 * np.pi * 37 * u)) / R
            laugh.append(((np.sin(ph) + .4 * np.sin(2 * ph) + .2 * np.sin(3 * ph)) * np.hanning(len(u)) * .3 * (1 - i * gap / 1.8), at + i * gap))
    s['aliens'] = low(seq(*laugh), 3000)
    t = tt(2.6)
    s['whir'] = low(np.tanh(2 * np.sin(2 * np.pi * np.cumsum(70 + 50 * np.minimum(1, t * 1.5)) / R)), 900) * np.minimum(1, t * 6) * np.minimum(1, (2.6 - t) * 5) * .5
    s['squeak'] = seq((sweep(900, 1500, .1) * np.hanning(int(.1 * R)), 0), (sweep(1300, 800, .13) * np.hanning(int(.13 * R)), .13))
    t = tt(0.34)
    hoo = np.sin(2 * np.pi * 330 * t + .6 * np.sin(2 * np.pi * 5 * t)) * np.sin(np.pi * t / .34)
    s['hoot'] = seq((hoo * .7, 0), (hoo, .42))
    t = tt(0.22)
    croak = np.sin(2 * np.pi * 190 * t) * (np.sin(2 * np.pi * 38 * t) > 0) * np.sin(np.pi * t / .22)
    s['ribbit'] = seq((low(croak, 1500), 0), (low(croak, 1500) * 1.2, .2))
    s['chitter'] = seq(*[(sweep(900 + 300 * (i % 3), 600, .05) * np.hanning(int(.05 * R)) * (.6 + .4 * (i % 2)), i * .062) for i in range(9)])
    t = tt(0.26)
    honk = np.sign(np.sin(2 * np.pi * np.cumsum(330 + 90 * np.sin(np.pi * t / .26)) / R)) * np.sin(np.pi * t / .26) ** .5
    s['honk'] = seq((low(high(honk, 420), 2300), 0), (low(high(honk[:int(.17 * R)], 420), 2300) * .8, .3))
    t = tt(0.5)
    s['splash'] = low(noise(len(t)), 2600) * np.exp(-t * 9) * np.minimum(1, t * 60) + sweep(700, 260, .5) * np.exp(-t * 14) * .25
    t = tt(0.09)
    s['pop'] = np.sin(2 * np.pi * np.cumsum(260 + 5200 * t) / R) * np.sin(np.pi * t / .09)
    chomp = high(low(noise(int(.07 * R)), 2400), 350) * np.exp(-tt(.07)[:int(.07 * R)] * 40)
    s['munch'] = seq(*[(chomp * (1 - i * .12), i * .13) for i in range(4)])
    t = tt(0.3)
    s['paper'] = high(noise(len(t)), 2200) * (np.sin(2 * np.pi * 13 * t) ** 2 * .6 + .2) * np.sin(np.pi * t / .3) * .7
    s['good'] = seq(*[(bell(hz(n), .8) * .4, i * .08) for i, n in enumerate(['E5', 'A5'])])
    s['bad'] = seq((reed(hz('D#4'), .14) * .4, 0), (reed(hz('A3'), .3) * .4, .13))
    s['ding'] = bell(hz('E6'), 1.2) * .5
    t = tt(1.4)
    s['boom'] = np.sin(2 * np.pi * (42 * t + 7 * (1 - np.exp(-t * 12)))) * np.exp(-t * 3.4) * 1.5 + low(noise(len(t)), 420) * np.exp(-t * 4.5) * 1.6
    s['thump'] = s['thud'] * 1.0
    s['shake'] = seq(*[(s['step'] * (.9 - i * .1), i * .07) for i in range(6)])
    cl = lambda f, d: np.sign(np.sin(2 * np.pi * np.cumsum(f * (1 + .35 * np.sin(np.pi * tt(d) / d))) / R)) * np.sin(np.pi * tt(d) / d) ** .7
    s['cluck'] = low(high(seq((cl(520, .07) * .7, 0), (cl(500, .06) * .6, .13), (cl(560, .06) * .6, .25), (cl(720, .24), .38)), 500), 2600)
    s['stamp'] = seq((s['thud'] * 1.0, 0), (s['key'] * .8, .02))
    t = tt(0.6)
    s['rustle'] = high(low(noise(len(t)), 5200), 900) * np.abs(np.sin(2 * np.pi * 5 * t)) * np.sin(np.pi * t / .6) * .6
    t = tt(2.3)
    s['vacuum'] = (low(noise(len(t)), 2600) * .8 + .5 * low(np.sign(np.sin(2 * np.pi * np.cumsum(118 + 26 * np.minimum(1, t * 3) + 3 * np.sin(2 * np.pi * 1.3 * t)) / R)), 900) + .25 * np.sin(2 * np.pi * 1180 * t)) * np.minimum(1, t * 6) * np.minimum(1, (2.3 - t) * 4)
    t = tt(0.75)
    s['purr'] = low(noise(len(t)), 420) * np.abs(np.sin(2 * np.pi * 13 * t)) ** 2 * np.sin(np.pi * t / .75) * 5
    t = tt(0.5)
    s['creak'] = low(np.sign(np.sin(2 * np.pi * np.cumsum(180 + 240 * t) / R)) * np.abs(np.sin(2 * np.pi * 27 * t)) ** 5, 1700) * np.sin(np.pi * t / .5) * .6
    s['chime'] = seq(*[(bell(hz(n), 1.4) * .35, i * .19) for i, n in enumerate(['C5', 'F5', 'A5', 'G5', 'C6'])])
    s['clunk'] = seq((s['thud'] * .9, 0), (s['pin'] * .5, .05), (s['thud'] * .5, .12))
    s['bassnote'] = bass(hz('A2'), 0.7) * .9
    s['flutter'] = seq(*[(low(high(noise(int(.035 * R)), 500), 3200) * np.hanning(int(.035 * R)) * (1 - i * .08), i * .048) for i in range(11)])
    t = tt(0.16)
    beep = (np.sign(np.sin(2 * np.pi * 415 * t)) + np.sign(np.sin(2 * np.pi * 523 * t))) * np.hanning(len(t)) ** .3
    s['beepbeep'] = seq((low(beep, 1900), 0), (low(beep, 1900), .22))
    t = tt(0.9)
    s['hum'] = (np.sin(2 * np.pi * 98 * t) + .6 * np.sin(2 * np.pi * 196.6 * t) + .3 * np.sin(2 * np.pi * 293 * t)) * np.hanning(len(t))
    t = tt(4.0)
    # rain on a hat, a road and a lot of trash cans
    drops = np.random.default_rng(77)
    x = high(low(noise(len(t)), 6500), 900) * .32 + low(noise(len(t)), 500) * .5
    for i in range(1500):
        j = int(drops.uniform(0, 3.96) * R)
        n = int(drops.uniform(.004, .02) * R)
        x[j:j + n] += np.sin(2 * np.pi * drops.uniform(700, 3400) * np.arange(n) / R) * np.exp(-np.arange(n) / n * 4) * drops.uniform(.05, .5)
    k = int(.3 * R)
    x[:k] = x[:k] * np.linspace(0, 1, k) ** .5 + x[-k:] * np.linspace(1, 0, k) ** .5
    s['rain'] = x[:-k]
    t = tt(4.2)
    roll = 1 + .7 * np.sin(2 * np.pi * 2.1 * t + 2 * np.sin(2 * np.pi * .7 * t))
    s['thunder'] = seq((low(noise(len(t)), 260) * roll * np.exp(-t * 1.0) * np.minimum(1, t * 14) * 2.6 + low(noise(len(t)), 80) * np.exp(-t * .8) * 3 * np.minimum(1, t * 6), .06), (low(high(noise(int(.35 * R)), 250), 2600) * np.exp(-tt(.35) * 13) * .8, 0))
    for k, x in s.items():
        x = x / (np.abs(x).max() + 1e-9) * .8
        n = min(len(x), 160)
        if k not in ('static', 'rain'):
            x[-n:] *= np.linspace(1, 0, n)
        put('sounds', k, x)


def floors():
    """What he walks on: one short scuff for each kind of floor."""
    def scuff(d, lo, hi, fall, heel=0.0, f=120, soft=60):
        t = tt(d)
        x = low(high(noise(len(t)), lo), hi) * np.exp(-t * fall) * np.minimum(1, t * soft)
        return x / (np.abs(x).max() + 1e-9) + heel * np.sin(2 * np.pi * f * t) * np.exp(-t * 45)
    s = {
        'stepgrass': seq((scuff(.13, 700, 4200, 30, .25, 80, 40) * .8, 0), (scuff(.08, 1800, 6500, 45, 0, 80, 60) * .35, .045)),
        'stepwood': scuff(.12, 120, 1100, 48, 1.3, 170, 300),
        'stepsoft': scuff(.11, 80, 620, 36, .7, 90, 70),
        'stepmetal': scuff(.2, 500, 3200, 50, .7, 150, 300) + .28 * np.sin(2 * np.pi * 610 * tt(.2)) * np.exp(-tt(.2) * 26) + .16 * np.sin(2 * np.pi * 987 * tt(.2)) * np.exp(-tt(.2) * 30),
        'stepdirt': seq((scuff(.12, 300, 2600, 34, .4, 85, 50), 0), (scuff(.05, 1500, 5000, 70) * .4, .05)),
        'stepwet': seq((scuff(.12, 400, 3000, 32, .3, 90, 60) * .7, 0), (sweep(520, 900, .07) * np.hanning(int(.07 * R)) * .22, .03)),
        # loose stones: one heavy push, and then a dozen of them knocking together as they settle
        'stepgravel': seq((scuff(.16, 260, 2100, 24, .35, 95, 40) * .8, 0), *[(scuff(.035, 1500 + 260 * (i % 5), 5200 + 380 * (i % 4), 95) * (.75 - .045 * i), .008 + .0135 * i + .004 * (i % 3)) for i in range(12)]),
    }
    for k, x in s.items():
        x = x / (np.abs(x).max() + 1e-9) * .8
        x[-160:] *= np.linspace(1, 0, 160)
        put('sounds', k, x)


def two_more():
    """The bell between rounds of an argument, and a horn for a raid."""
    x = bell(hz('E5'), 1) + .6 * bell(hz('B5'), 1)
    put('sounds', 'bell', .8 * x / np.abs(x).max())
    n = int(1.5 * R)
    x = np.zeros(n)
    for f, at, s in (('A2', 0, .35), ('E3', .38, .9)):
        for d in (1, 1.006, .5):
            h = brass(hz(f) * d, s)[:n - int(at * R)]
            x[int(at * R):int(at * R) + len(h)] += h * (.5 if d == .5 else 1)
    x = low(x, 2200)
    put('sounds', 'horn', .8 * x / np.abs(x).max())


def places():
    """The sound of nobody saying anything, one for each kind of place. They go round and round."""
    def ring(x, over=1.0):  # the end melts into the beginning
        k = int(over * R)
        x = x.copy()
        up = np.linspace(0, 1, k) ** .5
        x[:k] = x[:k] * up + x[-k:] * up[::-1]
        return x[:-k]
    def drop(x, at, y, vol):
        i = int(at * R)
        m = min(len(y), len(x) - i)
        if m > 0: x[i:i + m] += y[:m] * vol
    def wind(s, f, slow):
        t = tt(s)
        return low(noise(len(t)), f) * (.6 + .4 * np.sin(2 * np.pi * slow * t + rng.uniform(0, 6)))
    L = 25.0
    t = tt(L)
    s = {}
    day = wind(L, 420, .08) * .5
    for i in range(15):  # a few birds, none of them in a hurry
        at, base = rng.uniform(.5, L - 2.5), rng.uniform(2300, 3900)
        for j in range(int(rng.integers(2, 6))):
            d = rng.uniform(.05, .11)
            drop(day, at + j * rng.uniform(.11, .17), sweep(base * rng.uniform(.9, 1.15), base * rng.uniform(.8, 1.25), d) * np.hanning(int(d * R)), rng.uniform(.06, .22))
    s['airday'] = day
    night = wind(L, 300, .06) * .35
    for f, rate, vol in ((4150, 2.6, .09), (4420, 2.15, .06), (3890, 3.1, .045)):  # crickets
        on = np.clip(np.sin(2 * np.pi * rate * t) * 3 - 1.2, 0, 1) * np.abs(np.sin(2 * np.pi * 27 * t))
        night += np.sin(2 * np.pi * f * t) * on * vol * (.6 + .4 * np.sin(2 * np.pi * t / L * rng.integers(1, 4)))
    s['airnight'] = night
    s['airroom'] = wind(L, 170, .04) * .8 + (.05 * np.sin(2 * np.pi * 60 * t) + .028 * np.sin(2 * np.pi * 120 * t) + .012 * np.sin(2 * np.pi * 180 * t)) * (1 + .15 * np.sin(2 * np.pi * .12 * t))
    s['airship'] = wind(L, 240, .1) + .07 * np.sin(2 * np.pi * 48 * t + 1.4 * np.sin(2 * np.pi * .08 * t)) + .04 * np.sin(2 * np.pi * 72.3 * t) + .012 * np.sin(2 * np.pi * 384 * t) * (.5 + .5 * np.sin(2 * np.pi * .16 * t))
    cave = wind(L, 210, .05)
    for i in range(11):
        f = rng.uniform(900, 1700)
        n = tt(.5)
        at = rng.uniform(.3, L - 2)
        for echo, v in ((0, 1), (.19, .4), (.38, .16)):
            drop(cave, at + echo, np.sin(2 * np.pi * (f * n + 260 * n * n)) * np.exp(-n * 16), .3 * v)
    s['aircave'] = cave
    for k, x in s.items():
        x = ring(x)
        x = x / (np.sqrt((x ** 2).mean()) + 1e-9) * .06
        put('sounds', k, np.tanh(x))


def nearby():
    """What goes on and on beside one thing or another. game/extras/earshot.gd says where. They go round and round."""
    def ring(x, over=.4):
        k = int(over * R)
        up = np.linspace(0, 1, k) ** .5
        y = x[:-k].copy()
        y[:k] = y[:k] * up + x[-k:] * up[::-1]
        return y
    def drop(x, at, y, vol):  # what runs over the end comes round again
        i = np.arange(len(y)) + int(at * R)
        np.add.at(x, i % len(x), y * vol)
    s = {}
    t = tt(6.4)
    s['car'] = ring(low(high(noise(len(t)), 120), 700) * .8 + low(noise(len(t)), 160) * 1.5 + .16 * np.tanh(2 * np.sin(2 * np.pi * 42 * t + .8 * np.sin(2 * np.pi * 21 * t))))
    s['wash'] = ring(low(noise(len(t)), 260) * (.65 + .35 * np.sin(2 * np.pi * 1.25 * t)) + .1 * np.sin(2 * np.pi * 50 * t) + low(high(noise(len(t)), 500), 1500) * .5 * np.maximum(0, np.sin(2 * np.pi * .625 * t)) ** 3)
    n = np.zeros(int(4 * R))  # a wheel that's freewheeling, and a tire
    x = tt(.012)
    for i in range(64):
        drop(n, i / 16 + rng.uniform(0, .003), np.sin(2 * np.pi * 2600 * x) * np.exp(-x * 500), rng.uniform(.12, .2))
    s['wheels'] = n + ring(low(noise(int(4.4 * R)), 480)) * .35
    n = np.zeros(int(6 * R))  # sixty clocks, and no two of them agree
    x = tt(.03)
    for i in range(26):
        rate, f, v, at = [1, 2, 2, 4, 1.5][i % 5], rng.uniform(1500, 4200), rng.uniform(.05, .2), rng.uniform(0, 1)
        for k in range(int(6 * rate)):
            drop(n, at + k / rate, np.sin(2 * np.pi * f * (1 if k % 2 else .86) * x) * np.exp(-x * 220), v)
    s['clocks'] = n
    n = ring(low(noise(int(6.4 * R)), 320)) * .12
    for i in range(46):
        x = tt(rng.uniform(.03, .08))
        f = rng.uniform(380, 900)
        drop(n, rng.uniform(0, 6), np.sin(2 * np.pi * (f + f * 5 * x) * x) * np.hanning(len(x)), rng.uniform(.05, .22))
    s['bubbles'] = n
    t = tt(4)
    s['mains'] = sum(a * np.sin(2 * np.pi * 60 * k * t) for k, a in ((1, .3), (2, 1), (4, .35), (6, .16), (10, .05))) * (1 + .06 * np.sin(2 * np.pi * .5 * t))
    n = np.zeros(int(8 * R))  # somebody else's high score
    for at, notes in ((0, 'C5 E5 G5 C6'), (1.5, 'A4 A4 C5'), (3, 'G5 E5 C5 G4'), (4.75, 'D5 F5 A5'), (6.25, 'C5 G4 C5')):
        for k, m in enumerate(notes.split()):
            drop(n, at + k * .125, low(chip(hz(m), .1), 2600), .2)
    s['bleeps'] = n
    for k, x in s.items():
        for _ in range(5):
            x = np.tanh(x * 10 ** ((-20 - loudness(x, True)) / 20) / .9) * .9
        put('sounds', k, x)


def around():
    """What each kind of place sounds like, behind the music: shops, homes, kitchens, streets. game/extras/ambience.gd says which goes
    where. Nothing in here may sound like something he'd go and look for: no doorbell, no telephone, no steps, no voices."""
    L = 25.0
    t = tt(L)
    n = len(t)
    end = L - 1.0  # the last second melts into the first

    def drop(x, at, y, vol):
        i = int(at * R)
        m = min(len(y), n - i)
        if m > 0: x[i:i + m] += y[:m] * vol

    def far(x, room=.16, k=.5, soft=1500):  # the same, from the other end of a big room
        out = x.copy()
        for j in range(1, 7):
            d = int(room * j * R * (1 + .07 * (j % 3)))
            out[d:] += low(x, soft / j ** .4)[:n - d] * k ** j
        return out

    def wind(f, slow, deep=.4): return low(noise(n), f) * (1 - deep + deep * np.sin(2 * np.pi * round(slow * end) / end * t + rng.uniform(0, 6)))
    def hum(f, *parts): return sum(a * np.sin(2 * np.pi * f * k * t + k) for k, a in parts)
    def tap(f, d, fall): return np.sin(2 * np.pi * f * tt(d)) * np.exp(-tt(d) * fall)
    def cup(f): return (tap(f, .3, 26) + .6 * tap(f * 2.31, .3, 38) + .35 * tap(f * 3.87, .3, 60)) * .5
    def dull(f, d=.12): return low(noise(int(d * R)), f) * np.exp(-tt(d) * 34)
    def some(count, first=.6, last=1.6): return np.sort(rng.uniform(first, L - last, count))
    def bird(x, lo, hi, vol, most=6):
        at, base = rng.uniform(.5, L - 2.5), rng.uniform(lo, hi)
        for j in range(int(rng.integers(2, most))):
            d = rng.uniform(.05, .11)
            drop(x, at + j * rng.uniform(.11, .17), sweep(base * rng.uniform(.9, 1.15), base * rng.uniform(.8, 1.25), d) * np.hanning(int(d * R)), vol)

    def bed(k=1.0): return (wind(260, .04) * .7 + hum(60, (1, .04), (2, .03), (3, .014))) * k
    s = {}

    # ------------------------------------------------ indoors
    x = bed(.35)  # a home: a clock in another room, a pipe, the boards settling
    for i in range(int(L)): drop(x, i + .1, tap(1900 if i % 2 else 1650, .03, 190), .07)
    for at in some(3): drop(x, at, low(np.sign(np.sin(2 * np.pi * np.cumsum(rng.uniform(120, 170) + 60 * tt(.4)) / R)) * np.abs(np.sin(2 * np.pi * 23 * tt(.4))) ** 6, 900) * np.hanning(int(.4 * R)), .1)
    for at in some(4): drop(x, at, tap(rng.uniform(420, 560), .2, 30), .07)
    s['airhome'] = x

    x = bed(.35) + low(high(noise(n), 700), 2600) * .012  # a shop: tubes that buzz, a hanger, a box put straight
    buzz = np.tanh(3 * np.sin(2 * np.pi * 120 * t)) * (1 + .3 * np.sin(2 * np.pi * 3 / end * t))
    x += high(low(buzz, 2400), 300) * .035
    for at in some(5): drop(x, at, dull(rng.uniform(500, 1400)), rng.uniform(.15, .35))
    for at in some(3): drop(x, at, high(low(noise(int(.25 * R)), 4800), 1200) * np.hanning(int(.25 * R)), .06)
    s['airshop'] = x

    x = bed(.35) + low(high(noise(n), 250), 900) * .035  # somewhere to eat: the fan over the stove, plates, spoons
    for at in some(19):
        f = rng.uniform(1700, 3900)
        for j in range(int(rng.integers(1, 4))): drop(x, at + j * rng.uniform(.07, .22), cup(f * rng.uniform(.94, 1.06)), rng.uniform(.03, .1))
    for at in some(5): drop(x, at, dull(700) + tap(rng.uniform(600, 900), .12, 40) * .4, .22)
    s['airfood'] = far(x, .05, .35)

    x = bed(.8) + hum(100, (1, .11), (2, .07), (3, .035), (5, .012)) * (1 + .08 * np.sin(2 * np.pi * 7 / end * t))  # a wall of refrigerators, and a till
    x += low(noise(n), 1300) * .035
    for at in some(5): drop(x, at, tap(1320, .07, 8) * np.hanning(int(.07 * R)), .05)
    for at in some(4): drop(x, at, dull(900), .3)
    s['aircold'] = x

    x = wind(520, .05, .2) * .2 + hum(60, (2, .012))  # an office: air out of a grille, somebody typing in fits and starts
    for at in some(8, .6, 3.5):
        k = at
        for j in range(int(rng.integers(4, 17))):
            drop(x, k, high(low(noise(int(.03 * R)), 3600), 700) * np.exp(-tt(.03) * 170), rng.uniform(.1, .2))
            k += rng.uniform(.07, .2)
    for at in some(3): drop(x, at, high(low(noise(int(.35 * R)), 5200), 1300) * np.hanning(int(.35 * R)) * (1 + np.sin(2 * np.pi * 11 * tt(.35))), .05)
    s['airoffice'] = x

    x = wind(340, .04) * .13  # a great big room: whatever falls over in it takes a while to finish
    hit = np.zeros(n)
    for at in some(6, .6, 3): drop(hit, at, dull(rng.uniform(350, 900), .16) + .3 * tap(rng.uniform(180, 420), .16, 26), rng.uniform(.4, .9))
    for at in some(3, .6, 3): drop(hit, at, tap(rng.uniform(900, 1500), .1, 50), .16)
    s['airhall'] = x + far(hit, .17, .66) * .6

    x = bed(.3)  # books: a page, a clock that's in no hurry
    for i in range(0, int(L), 2): drop(x, i + .1, dull(1100, .06), .28); drop(x, i + 1.1, dull(800, .06), .24)
    for at in some(5): drop(x, at, high(low(noise(int(.4 * R)), 5600), 1400) * np.hanning(int(.4 * R)) * (.4 + np.sin(2 * np.pi * 4 * tt(.4)) ** 2), rng.uniform(.05, .1))
    s['airbooks'] = far(x, .11, .4)

    x = wind(150, .05, .25) * 1.3 + hum(50, (1, .08), (2, .05))  # a cellar: a boiler, and what goes round in the pipes
    x += low(high(noise(n), 180), 520) * .12 * np.clip(np.sin(2 * np.pi * 2 / end * t) * 2, 0, 1)
    for at in some(5):
        f = rng.uniform(300, 520)
        for j in range(int(rng.integers(2, 5))): drop(x, at + j * rng.uniform(.13, .3), tap(f, .25, 22) + .5 * tap(f * 2.7, .25, 34), .1 * .8 ** j)
    s['airboiler'] = x

    beat = np.zeros(n)  # a works: something goes round, something comes down, and lets its breath out
    for i in range(int(L / 1.6)):
        drop(beat, i * 1.6 + .1, dull(260, .3) * 1.6 + tap(95, .3, 14) * .5, .5)
        drop(beat, i * 1.6 + .75, high(low(noise(int(.35 * R)), 5000), 1500) * np.exp(-tt(.35) * 11) * np.minimum(1, tt(.35) * 60), .07)
    x = wind(420, .08, .15) * .5 + hum(45, (1, .1), (2, .08), (3, .05), (5, .02))
    s['airworks'] = far(x + beat, .09, .45)

    x = wind(480, .1) * .18  # a barn: straw, a rope, boards
    for at in some(9): drop(x, at, high(low(noise(int(.3 * R)), 4600), 900) * np.hanning(int(.3 * R)) * np.abs(np.sin(2 * np.pi * 9 * tt(.3))), rng.uniform(.05, .13))
    for at in some(4): drop(x, at, low(np.sign(np.sin(2 * np.pi * np.cumsum(90 + 70 * tt(.7)) / R)) * np.abs(np.sin(2 * np.pi * 17 * tt(.7))) ** 6, 700) * np.hanning(int(.7 * R)), .16)
    s['airbarn'] = x

    hit = np.zeros(n)  # lanes: a ball a long way off, and what it does
    for at in (2.0, 9.5, 17.5):
        r = tt(1.9)
        drop(hit, at, low(noise(len(r)), 240) * (1 + .4 * np.sin(2 * np.pi * 9 * r)) * np.minimum(1, r * 2) * np.minimum(1, (1.9 - r) * 9), .8)
        for j in range(int(rng.integers(5, 10))): drop(hit, at + 1.86 + rng.exponential(.1), tap(rng.uniform(820, 1350), .16, 34), .3)
    s['airlanes'] = bed(.45) + far(hit, .1, .42, 2200) * .8

    # ------------------------------------------------ out of doors
    x = wind(520, .08) * .2  # downtown: cars a few streets away, a rope against a flagpole, pigeons
    for at in some(5, .2, 5):
        r = tt(4.6)
        drop(x, at, low(high(noise(len(r)), 160), rng.uniform(600, 900)) * np.sin(np.pi * r / 4.6) ** 3, rng.uniform(.16, .3))
    for at in some(5): drop(x, at, tap(1180, .5, 9) + .5 * tap(2890, .5, 16), .022); drop(x, at + rng.uniform(.3, .6), tap(1180, .5, 9), .014)
    for at in some(4, .6, 2.5):
        r = tt(.95)
        drop(x, at, np.sin(2 * np.pi * np.cumsum(330 + 50 * np.sin(np.pi * r / .95) + 14 * np.sin(2 * np.pi * 21 * r)) / R) * np.sin(np.pi * r / .95) ** 1.5 * (1 + .5 * np.sin(2 * np.pi * 21 * r)), .055)
    for _ in range(3): bird(x, 3000, 4200, .05, 4)
    s['airtown'] = x

    x = wind(330, .06) * .2  # and at night, when it's the signs that can be heard
    x += high(low(np.tanh(2 * np.sin(2 * np.pi * 120 * t)), 1500), 200) * .03 * (1 + .5 * np.sin(2 * np.pi * 2 / end * t))
    for at in some(3, .2, 6):
        r = tt(5.4)
        drop(x, at, low(high(noise(len(r)), 140), 560) * np.sin(np.pi * r / 5.4) ** 3, rng.uniform(.12, .2))
    on = np.clip(np.sin(2 * np.pi * 2.25 * t) * 3 - 1.2, 0, 1) * np.abs(np.sin(2 * np.pi * 27 * t))
    x += np.sin(2 * np.pi * 4200 * t) * on * .02
    s['airtownnight'] = x

    gust = .55 + .3 * np.sin(2 * np.pi * 2 / end * t) + .15 * np.sin(2 * np.pi * 5 / end * t + 2)
    x = low(high(noise(n), 350), 2100) * .11 * gust + wind(300, .05) * .1  # woods: it's mostly leaves
    for _ in range(9): bird(x, 1900, 3400, rng.uniform(.03, .11))
    for at in some(2, 1, 4):  # somebody's at work on a tree
        for j in range(11): drop(x, at + j * .055, tap(760, .05, 80) + dull(1500, .05) * .5, .13 * (1 - abs(j - 5) * .1))
    for at in some(2, 1, 4):
        for j in range(3):
            r = tt(.3)
            drop(x, at + j * .5, low(np.tanh(3 * np.sin(2 * np.pi * np.cumsum(560 - 160 * r + 30 * np.sin(2 * np.pi * 45 * r)) / R)), 1700) * np.sin(np.pi * r / .3), .028)
    s['airwoods'] = x

    x = wind(260, .05) * .5  # snow: nothing's singing, and the wind has the place to itself
    x += low(high(noise(n), 420), 1300) * .2 * gust ** 2
    f = 640 + 130 * np.sin(2 * np.pi * 2 / end * t + 1) + 45 * np.sin(2 * np.pi * 5 / end * t)
    X = low(noise(n), 22)  # a whistle with some air in it
    x += np.sin(2 * np.pi * np.cumsum(f + X / X.std() * 14) / R) * np.clip(gust - .55, 0, 1) ** 1.5 * .09
    s['airwinter'] = x

    x = low(high(noise(n), 500), 2600) * .09 * gust + wind(380, .07) * .2  # fall: dry leaves going along the ground, and hardly a bird
    for at in some(10):
        for j in range(int(rng.integers(3, 9))): drop(x, at + j * rng.uniform(.03, .1), high(low(noise(int(.05 * R)), 5600), 1500) * np.hanning(int(.05 * R)), rng.uniform(.06, .16))
    for _ in range(3): bird(x, 2300, 3300, .05, 4)
    s['airfall'] = x

    x = wind(420, .07) * .2 + hum(56, (1, .05), (2, .07), (3, .05), (4, .02)) * (1 + .2 * np.sin(2 * np.pi * 14 * t))  # a fair: its generator, and canvas
    for at in some(9): drop(x, at, low(high(noise(int(.22 * R)), 160), 1100) * np.exp(-tt(.22) * 15) * np.minimum(1, tt(.22) * 50), rng.uniform(.25, .5))
    for _ in range(4): bird(x, 2500, 3800, .05)
    s['airfair'] = x

    for k, x in s.items():
        m = int(1.0 * R)  # the end melts into the beginning
        up = np.linspace(0, 1, m) ** .5
        x[:m] = x[:m] * up + x[-m:] * up[::-1]
        x = x[:-m]
        for _ in range(5):
            x = np.tanh(x * 10 ** ((AROUND.get(k, -24) - loudness(x, True)) / 20) / .8) * .8
        put('sounds', k, x)


AROUND = {'airhome': -27, 'airbooks': -27, 'airboiler': -26, 'airroom': -27, 'airwinter': -25}


def humming():
    """More of what goes on and on beside something (see nearby): what's on the stove, a set that nobody's watching."""
    def ring(x, over=.4):
        k = int(over * R)
        up = np.linspace(0, 1, k) ** .5
        y = x[:-k].copy()
        y[:k] = y[:k] * up + x[-k:] * up[::-1]
        return y
    def drop(x, at, y, vol):
        i = np.arange(len(y)) + int(at * R)
        np.add.at(x, i % len(x), y * vol)
    def tap(f, d, fall): return np.sin(2 * np.pi * f * tt(d)) * np.exp(-tt(d) * fall)
    s = {}
    N = int(6 * R)
    x = ring(high(low(noise(int(6.4 * R)), 7000), 1800)) * .3
    for i in range(420):
        d = rng.uniform(.002, .009)
        drop(x, rng.uniform(0, 6), high(noise(int(d * R)), 1500) * np.exp(-np.linspace(0, 4, int(d * R))), rng.uniform(.1, .9) ** 2)
    s['sizzle'] = x
    x = ring(high(low(noise(int(14.4 * R)), 2600), 500)) * (.05 + .035 * np.repeat(rng.uniform(0, 1, 28), R // 2))  # a set in the corner, through a wall of its own: scenes that change, a sting now and then, and no words
    for at, notes in ((1.2, 'G3 C4 E4'), (5.7, 'A3 F3'), (8.9, 'D4 B3 G3 G3'), (12.1, 'C4 G4')):
        for k, m in enumerate(notes.split()):
            drop(x, at + k * .22, high(low(reed(hz(m), .3), 1300), 300), .11)
            drop(x, at + k * .22, high(low(brass(hz(m) * 1.5, .25), 1300), 300), .05)
    s['telly'] = x
    x = np.zeros(int(4 * R))  # one clock
    for i in range(4): drop(x, i, tap(1750 if i % 2 else 1420, .05, 150) + .5 * tap(3300, .05, 260), .8)
    s['tock'] = x + low(noise(len(x)), 300) * .002
    t = tt(6.4)
    s['boiler'] = ring(low(noise(len(t)), 190) * 1.4 + low(high(noise(len(t)), 250), 900) * .16) + sum(a * np.sin(2 * np.pi * 50 * k * tt(6)) for k, a in ((1, .1), (2, .12), (3, .05)))
    x = ring(low(noise(int(6.4 * R)), 420)) * .25
    for i in range(5):
        drop(x, i * 1.2, low(noise(int(.25 * R)), 380) * np.exp(-tt(.25) * 20) * 2 + tap(110, .25, 16) * .6, .8)
        drop(x, i * 1.2 + .5, high(low(noise(int(.2 * R)), 4600), 900) * np.exp(-tt(.2) * 16), .25)
        drop(x, i * 1.2 + .85, tap(820, .07, 60), .25)
    s['press'] = x
    x = np.zeros(int(4 * R))  # film, going past a lamp
    for i in range(72): drop(x, i / 18, high(low(noise(int(.02 * R)), 3800), 700) * np.exp(-tt(.02) * 240), .5 if i % 2 else .3)
    s['projector'] = x + ring(low(noise(int(4.4 * R)), 700)) * .12
    x = ring(low(noise(int(8.4 * R)), 340)) * .5  # a fire
    for i in range(70):
        d = rng.uniform(.004, .03)
        drop(x, rng.uniform(0, 8), high(low(noise(int(d * R)), 4500), 500) * np.exp(-np.linspace(0, 5, int(d * R))), rng.uniform(.2, 1.1) ** 2)
    s['hearth'] = x
    t = tt(8)  # water that comes up to the edge, and thinks better of it
    x = ring(high(low(noise(int(8.4 * R)), 1500), 220)) * (.2 + .8 * np.maximum(0, np.sin(2 * np.pi * 3 / 8 * t)) ** 2 + .5 * np.maximum(0, np.sin(2 * np.pi * 5 / 8 * t + 1)) ** 3) * .5
    for i in range(16):
        d = rng.uniform(.04, .09)
        f = rng.uniform(320, 620)
        drop(x, rng.uniform(0, 8), np.sin(2 * np.pi * (f + 3 * f * tt(d)) * tt(d)) * np.hanning(int(d * R)), rng.uniform(.04, .14))
    s['lap'] = x
    x = ring(high(low(noise(int(14.4 * R)), 3000), 900)) * .02  # cages: small opinions, and a wheel
    for i in range(13):
        at, base = rng.uniform(0, 14), rng.uniform(2400, 4300)
        for j in range(int(rng.integers(1, 5))): drop(x, at + j * .12, sweep(base * rng.uniform(.9, 1.1), base * rng.uniform(.8, 1.2), .06) * np.hanning(int(.06 * R)), rng.uniform(.08, .25))
    for i in range(14): drop(x, 4 + i * .16, sweep(1100, 1350, .06) * np.hanning(int(.06 * R)), .05)
    s['cages'] = x
    x = ring(low(high(noise(int(16.4 * R)), 300), 1200)) * .1  # a coffee machine, making a point
    a = tt(1.8)
    drop(x, .4, high(low(noise(len(a)), 6500), 2200) * np.minimum(1, a * 12) * np.minimum(1, (1.8 - a) * 6) * (1 + .3 * np.sin(2 * np.pi * 27 * a)), .32)
    for i in range(16): drop(x, 7 + i * .19 + rng.uniform(0, .04), sweep(340, 700, .06) * np.hanning(int(.06 * R)), .2)
    s['steam'] = x
    x = ring(low(noise(int(5.4 * R)), 500)) * .2  # popcorn
    for i in range(44): drop(x, rng.uniform(0, 5), low(noise(int(.03 * R)), 1700) * np.exp(-tt(.03) * 130) + tap(rng.uniform(300, 520), .03, 110) * .5, rng.uniform(.3, 1))
    s['popping'] = x
    for k, x in s.items():
        for _ in range(5):
            x = np.tanh(x * 10 ** (((-24 if k in ('tock', 'popping', 'projector', 'steam') else -20) - loudness(x, True)) / 20) / .9) * .9
        put('sounds', k, x)


def candle():
    """The tune in the toaster (extras/candle.gd): one pin of it, the way somebody hums it, and all of it. In three, by nobody famous."""
    def pin(f, s):
        t = tt(s)
        return (np.sin(2 * np.pi * f * t) + 0.35 * np.sin(2 * np.pi * f * 3.01 * t) * np.exp(-t * 6) + 0.12 * np.sin(2 * np.pi * f * 6.2 * t) * np.exp(-t * 16)) * np.minimum(1, t / 0.002) * np.exp(-t * 2.6)

    def mm(f, s):
        t = tt(s)
        ph = 2 * np.pi * np.cumsum(f * (1 + 0.006 * np.sin(2 * np.pi * 5.0 * t) * np.minimum(1, t * 4))) / R
        x = np.sin(ph) + 0.3 * np.sin(2 * ph) + 0.1 * np.sin(3 * ph)
        return low(x, 1500) * np.minimum(1, t / 0.06) * np.minimum(1, (s - t) / 0.12)

    x = pin(hz('C5'), 1.6)
    put('sounds', 'cn_pin', .7 * x / np.abs(x).max())
    x = mm(hz('C4'), 0.62)
    put('sounds', 'cn_hum', .5 * x / np.abs(x).max())
    t = Tune(54, 100)
    long = (1, 1, 1, 2, 1, 2, 1, 3)
    k = 0
    for line in ('E5 G5 C6 A5 G5 E5 D5 G5', 'E5 G5 C6 A5 G5 E5 G5 D5', 'F5 A5 C6 B5 A5 G5 A5 E5', 'A5 C6 A5 G5 E5 G5 D5 C5'):
        for n, d in zip(line.split(), long):
            t.add(pin(hz(n), min(3.0, d * t.beat + 1.4)), k, 0.16, 0.1)
            k += d
    for i, c in enumerate('C3+G3+E4 C3+G3+E4 G2+D3+B3 G2+D3+B3 C3+G3+E4 F2+C3+A3 C3+G3+E4 G2+D3+B3 F2+C3+A3 G2+D3+B3 A2+E3+C4 C3+G3+E4 F2+C3+A3 C3+G3+E4 G2+D3+B3 C3+G3+E4'.split()):
        t.line(pad, f'{c}:3', 0.04, i * 3)
        for q, n in enumerate(c.split('+')):
            t.add(pin(hz(midi(n) + 12), 1.4), i * 3 + q, 0.05, -0.25)
    t.save('cn_tune', 0.45, 0.16)


# ------------------------------------------------------------ second and third tunes for where he spends his days

KINDS = {'': (0, 4, 7), 'm': (0, 3, 7), '7': (0, 4, 7, 10), 'm7': (0, 3, 7, 10), 'M7': (0, 4, 7, 11), '6': (0, 4, 7, 9), 'm6': (0, 3, 7, 9), 'o': (0, 3, 6, 9)}


def chord(name):
    """'F#m7' to how far up its root is, and its notes, close together around middle C."""
    r = name[:2] if name[1:2] == '#' else name[:1]
    root = NAMES[r]
    return root, sorted(55 + (root + k - 55) % 12 for k in KINDS[name[len(r):]])


def down_to(root, lowest):
    return lowest + (root - lowest) % 12


def sung(t, inst, bars, vol, at, side=0.0, up=0, long=0.92, swing=0.0, each=4):
    """A tune written a bar at a time: every bar has to add up."""
    for i, b in enumerate(bars):
        long_ = sum(float(w.split(':')[1]) for w in b.split())
        assert abs(long_ - each) < 1e-6, (i, b, long_)
        t.line(inst, b, vol, at + i * each, side, up, long, swing)


def crickets(t, every, vol, f=4300):
    for k in np.arange(0, t.beats, every):
        x = tt(0.5)
        c = np.sin(2 * np.pi * f * x) * (np.sin(2 * np.pi * 23 * x) > 0.1) * np.sin(np.pi * x / 0.5)
        t.add(low(c, 7000), k + rng.uniform(0, .3), vol, rng.uniform(-.8, .8))


def town_b():
    # the same town, after lunch
    A = 'F Dm Gm7 C7 F Dm Gm7 C7'.split()
    B = 'A#6 F Gm7 C7 A#6 A7 Dm G7'.split()
    C = 'F Dm Gm7 C7 A#6 C7 F F'.split()
    ch = A + B + C
    t = Tune(len(ch) * 4, 96)
    for i, c in enumerate(ch):
        root, n = chord(c)
        lo = down_to(root, 40)
        for q, d in ((0, 0), (2, 7), (3.5, 7 if i % 2 else 0)):
            t.add(bass(hz(lo + d - (12 if lo + d > 52 else 0)), .5), i * 4 + q, 0.42)
        for q in (1, 2.5):
            for m in n:
                t.add(ep(hz(m), .4), i * 4 + q, 0.06, 0.3)
        if i >= 8:
            for j, m in enumerate((n + n[1:-1][::-1] + n)[:8]):
                t.add(pluck(hz(m + 12), .3, .4), i * 4 + j * .5, 0.05, 0.45)
    sung(t, reed, ['-:1 A4:.5 C5:.5 F5:1 E5:.5 C5:.5', 'D5:1.5 A4:.5 F4:2', '-:1 G4:.5 A#4:.5 D5:1 C5:.5 A#4:.5', 'G4:1 A4:.5 A#4:.5 C5:2',
                   '-:1 C5:.5 D5:.5 F5:1 G5:.5 F5:.5', 'D5:1.5 F5:.5 A4:2', 'A#4:1 D5:1 G5:1 F5:.5 D5:.5', 'E5:1 C5:1 -:2'], 0.12, 0, -0.25, swing=0.08)
    sung(t, mar, ['D5:1 F5:.5 D5:.5 A#4:1 D5:1', 'C5:1 F5:.5 C5:.5 A4:2', 'A#4:.5 D5:.5 G5:1 F5:1 D5:1', 'E5:.5 G5:.5 C6:1 A#5:.5 G5:.5 E5:1',
                  'F5:1 D5:.5 F5:.5 G5:1 F5:1', 'E5:1 C#5:.5 E5:.5 G5:1 E5:1', 'F5:1.5 D5:.5 A4:1 D5:1', 'B4:.5 D5:.5 F5:1 D5:1 B4:1'], 0.26, 32, -0.2, swing=0.08)
    sung(t, reed, ['C5:1 A4:.5 C5:.5 F5:2', 'E5:.5 D5:.5 A4:1 F4:1 A4:1', 'A#4:1 G4:.5 A#4:.5 D5:2', 'C5:.5 A#4:.5 G4:1 E4:1 G4:1',
                   'F4:1 A#4:1 D5:1 F5:1', 'E5:1.5 D5:.5 C5:1 A#4:1', 'A4:3 -:1', '-:4'], 0.11, 64, -0.25, swing=0.08)
    sung(t, mar, ['-:4'] * 6 + ['-:2 C5:.5 F5:.5 A5:1', 'C6:1 A5:.5 F5:.5 C5:1 -:1'], 0.22, 64, 0.3, swing=0.08)
    t.beat_(brush, '-x-x', 1, 0.22, 0.2)
    t.beat_(block, 'x-----x---------', .5, 0.04, 0.5)
    t.save('town_b', 0.24, 0.155)


def town_c():
    # off to the store, with a list, and a theory about the list
    A = 'G6 Em7 Am7 D7 G6 E7 Am7 D7'.split()
    B = 'CM7 Cm6 G6 E7 A7 A7 Am7 D7'.split()
    C = 'G6 Em7 Am7 D7 CM7 D7 G6 G6'.split()
    ch = A + B + C
    t = Tune(len(ch) * 4, 112)
    for i, c in enumerate(ch):
        root, n = chord(c)
        nxt = down_to(chord(ch[(i + 1) % len(ch)])[0], 38)
        lo = down_to(root, 38)
        third = 3 if 'm' in c else 4
        walk = [lo, lo + third, lo + 7, nxt - 1 if nxt > lo else nxt + 1]  # on foot, and round the corner into the next bar
        for q, m in enumerate(walk):
            t.add(bass(hz(m), .42), i * 4 + q, 0.4)
        for q in (.5, 2.5) if i % 2 else (1.5, 3):
            for m in n:
                t.add(pluck(hz(m), .3, .6), i * 4 + q, 0.055, 0.35)
    sung(t, ep, ['D5:1 B4:.5 D5:.5 G5:1 E5:1', 'D5:.5 B4:.5 G4:1 -:1 B4:1', 'C5:1 A4:.5 C5:.5 E5:1 C5:1', 'A4:1 F#4:1 -:1 A4:1',
                 'B4:1 D5:.5 E5:.5 G5:1 D5:1', 'E5:1 G#4:1 B4:1 D5:1', 'C5:1 E5:.5 G5:.5 A5:1 G5:1', 'F#5:1 D5:1 -:2'], 0.17, 0, -0.2, swing=0.12)
    sung(t, brass, ['E5:2 G5:1 E5:1', 'D#5:2 C5:1 D#5:1', 'D5:1.5 B4:.5 G4:2', 'G#4:1 B4:1 E5:2', 'C#5:1 E5:.5 G5:.5 E5:2', 'A5:1 G5:.5 E5:.5 C#5:2',
                    'C5:1 E5:1 A5:1 G5:1', 'F#5:1 E5:.5 D5:.5 C5:1 A4:1'], 0.045, 32, -0.15, swing=0.12)
    sung(t, ep, ['D5:1 B4:.5 D5:.5 G5:1 B5:1', 'G5:.5 E5:.5 D5:1 -:1 B4:1', 'C5:1 E5:1 A5:1 E5:1', 'F#5:1 D5:.5 F#5:.5 A5:1 -:1',
                 'G5:1 E5:.5 G5:.5 B5:1 G5:1', 'A5:1 F#5:1 D5:1 F#5:1', 'G5:3 -:1', '-:4'], 0.16, 64, -0.2, swing=0.12)
    t.beat_(brush, 'x-xx', 1, 0.16, 0.2)
    t.beat_(hat, '-x', 1, 0.1, 0.4)
    t.save('town_c', 0.22, 0.155)


def town_d():
    # a waltz for somebody walking a small dog
    A = 'C Am7 Dm7 G7 C A7 Dm7 G7'.split()
    B = 'F Fm6 C A7 Dm7 G7 C C'.split()
    C = 'Am Em F C Dm7 A7 D7 G7'.split()
    ch = A + B + C + A[:4] + B[4:]
    t = Tune(len(ch) * 3, 132)
    for i, c in enumerate(ch):
        root, n = chord(c)
        t.add(bass(hz(down_to(root, 40)), .6), i * 3, 0.42)
        for q in (1, 2):
            for m in n:
                t.add(pizz(hz(m), .3), i * 3 + q, 0.09, 0.35)
    first = ['E5:2 G5:1', 'C5:2 E5:1', 'D5:1 F5:1 A5:1', 'G5:2 -:1', 'E5:2 C5:1', 'C#5:1 E5:1 G5:1', 'F5:2 D5:1', 'B4:2 -:1']
    last = ['D5:1 F5:1 A5:1', 'G5:1 F5:1 D5:1', 'C5:3', '-:3']
    sung(t, bell, first, 0.09, 0, -0.2, each=3)
    sung(t, reed, ['A4:1 C5:1 F5:1', 'G#4:1 C5:1 F5:1', 'E5:2 G4:1', 'A4:1 C#5:1 E5:1'] + last, 0.1, 24, -0.25, each=3)
    sung(t, pluck, ['C5:1 E5:1 A5:1', 'G5:2 E5:1', 'F5:1 A5:1 C6:1', 'G5:2 E5:1', 'F5:1 D5:1 A4:1', 'C#5:1 E5:1 A5:1', 'F#5:1 A5:1 D5:1', 'G5:2 -:1'], 0.17, 48, -0.1, each=3)
    sung(t, bell, first[:4] + last, 0.09, 72, -0.2, each=3)
    sung(t, reed, ['C5:3', 'A4:3', 'F4:3', 'B4:2 -:1', 'A4:3', 'B4:3', 'E4:3', '-:3'], 0.05, 72, 0.25, each=3)
    t.beat_(brush, '-xx', 1, 0.12, 0.2)
    t.save('town_d', 0.28, 0.155)


def night_b():
    # everybody's in bed but one
    ch = 'Em7 CM7 Am7 B7 Em7 GM7 CM7 B7 Am7 Em7 CM7 Em7'.split()
    t = Tune(len(ch) * 4, 60)
    for i, c in enumerate(ch):
        root, n = chord(c)
        for m in [down_to(root, 40)] + n:
            t.add(pad(hz(m), 3.7 * t.beat), i * 4, 0.045)
        t.add(bass(hz(down_to(root, 38)), 1.6), i * 4, 0.16)
    sung(t, ep, ['-:1 G4:1 B4:1 E5:1', 'D5:.5 B4:.5 G4:3', '-:1 C5:1 E5:1 A4:1', 'F#4:1 D#5:3', '-:1 B4:1 E5:1 G5:1', 'F#5:.5 D5:.5 B4:3', '-:1 E5:1 G5:1 E5:1', 'D#5:1 B4:3',
                 '-:1 C5:1 E5:1 C5:1', 'B4:1 G4:3', 'E4:1 G4:1 B4:2', 'E4:3 -:1'], 0.13, 0, 0.2)
    crickets(t, 1.27, 0.02)
    t.save('night_b', 0.5, 0.1)


def night_c():
    # a porch light, and what's going round it
    ch = 'Dm7 A#M7 Gm7 A7 Dm7 FM7 Gm7 A7 A#M7 C7 FM7 A7 Gm7 A7 Dm Dm'.split()
    t = Tune(len(ch) * 3, 72)
    for i, c in enumerate(ch):
        root, n = chord(c)
        t.add(bass(hz(down_to(root, 38)), 1.2), i * 3, 0.2)
        for j, m in enumerate((n * 2)[:6]):
            t.add(pluck(hz(m + (12 if j > 2 else 0)), .5, .15), i * 3 + j * .5, 0.075, 0.35 - 0.12 * j)
        for m in n:
            t.add(pad(hz(m), 2.8 * t.beat), i * 3, 0.018, -0.2)
    sung(t, reed, ['A4:3', '-:1 F4:1 D4:1', 'G4:2 A#4:1', 'A4:3', '-:1 D5:1 F5:1', 'E5:2 C5:1', 'D5:1 A#4:1 G4:1', 'C#5:3', 'D5:2 F5:1', 'E5:2 C5:1', 'A4:3', '-:1 C#5:1 E5:1',
                   'D5:2 A#4:1', 'A4:1 G4:1 E4:1', 'D4:3', '-:3'], 0.075, 0, -0.25, each=3)
    crickets(t, 1.43, 0.02, 4500)
    t.save('night_c', 0.5, 0.1)


def basement_b():
    # beats to refresh a different forum to
    ch = 'FM7 Em7 Dm7 CM7 FM7 Em7 A7 Dm7 FM7 Em7 Dm7 CM7 A#M7 Am7 Gm7 C7'.split()
    t = Tune(len(ch) * 4, 74)
    for i, c in enumerate(ch):
        root, n = chord(c)
        lo = down_to(root, 38)
        for q, b in ((0, 1.6), (2.5, .5)):
            for m in n:
                t.add(ep(hz(m), b * t.beat), i * 4 + q + (0.1 if q % 1 else 0), 0.07, -0.1)
        for q, d, b in ((0, 0, 1.1), (1.5, 0, .4), (2, 7, .8), (3.5, 0, .4)):
            t.add(bass(hz(lo + d - (12 if lo + d > 50 else 0)), b * t.beat), i * 4 + q, 0.42)
    sung(t, mar, ['-:1 C5:.5 E5:.5 A5:1 G5:1', 'E5:1.5 D5:.5 B4:2', '-:1 A4:.5 D5:.5 F5:1 A5:1', 'C5:1.5 B4:.5 G4:2', '-:1 C5:.5 E5:.5 A5:1 C6:1', 'B5:1 G5:1 E5:2', '-:1 E5:.5 G5:.5 C#5:2', 'D5:3 -:1'], 0.15, 0, 0.35, swing=0.1)
    sung(t, reed, ['A4:2 C5:1 E5:1', 'D5:1.5 B4:.5 G4:2', 'F4:1 A4:1 D5:2', 'E5:3 -:1', 'D5:2 F5:1 D5:1', 'C5:1.5 E5:.5 A4:2', 'A#4:1 D5:1 F5:1 D5:1', 'E5:3 -:1'], 0.05, 32, -0.3, swing=0.1)
    t.beat_(kick, 'x----x--x-------', .5, 0.65)
    t.beat_(snare, '-x', 1, 0.22)
    t.beat_(hat, 'xxx-xxxx', .5, 0.1, 0.3)
    dusty(t)
    t.save('basement_b', 0.24, 0.12)


def basement_c():
    # it's four in the morning, and he's on page nine
    ch = 'Am7 Dm7 G7 CM7 FM7 Dm7 E7 Am7 Dm7 G7 Em7 A7 Dm7 E7 Am7 Am7'.split()
    t = Tune(len(ch) * 4, 82)
    for i, c in enumerate(ch):
        root, n = chord(c)
        lo = down_to(root, 38)
        for q in (.5, 2):
            for m in n:
                t.add(ep(hz(m), .7), i * 4 + q + (0.1 if q % 1 else 0), 0.065, 0.2)
        for q, d in ((0, 0), (1, 0), (2.5, 7), (3, 12)):
            t.add(bass(hz(lo + d), .45), i * 4 + q + (0.1 if q % 1 else 0), 0.4)
    sung(t, pluck, ['E5:1 C5:.5 A4:.5 -:2', 'F5:1 D5:.5 A4:.5 -:2', 'D5:1 B4:.5 G4:.5 -:1 F4:1', 'E4:1 G4:1 B4:2', 'A4:1 C5:.5 E5:.5 -:2', 'F5:1 D5:1 A4:2', 'G#4:1 B4:.5 D5:.5 E5:2', 'C5:1 A4:3'], 0.16, 0, -0.3, swing=0.1)
    sung(t, bell, ['F5:1 A5:1 -:2', 'G5:1 D5:1 -:2', 'E5:1 G5:1 -:2', 'E5:1 C#5:1 -:2', 'D5:1 F5:1 A5:2', 'G#5:1 E5:1 -:2', 'A5:3 -:1', '-:4'], 0.05, 32, 0.35, swing=0.1)
    t.beat_(kick, 'x-----x-x--x----', .5, 0.6)
    t.beat_(snare, '-x', 1, 0.2)
    t.beat_(hat, 'x-x-x-xx', .5, 0.11, 0.3)
    dusty(t)
    t.save('basement_c', 0.24, 0.12)


def dusty(t):
    """An old record, or an old computer."""
    t.L += low(noise(t.n), 90) * 0.35
    crack = np.zeros(t.n)
    crack[rng.integers(0, t.n, int(t.n / R * 5))] = 1
    crack *= rng.uniform(-1, 1, t.n)
    t.L += low(crack, 5000) * 0.5
    t.R += low(np.roll(crack, 900), 5000) * 0.5


def loudness(x, whole):
    """The weighting that broadcasters use, done on the spectrum. whole: all of it, not only the loudest third of a second."""
    f = np.fft.rfftfreq(len(x), 1 / R)
    z = np.exp(-2j * np.pi * f / 48000)
    h = (1.53512485958697 - 2.69169618940638 * z + 1.19839281085285 * z ** 2) / (1 - 1.69065929318241 * z + .73248077421585 * z ** 2)
    h *= (1 - 2 * z + z ** 2) / (1 - 1.99004745483398 * z + .99007225036621 * z ** 2)
    k = np.fft.irfft(np.fft.rfft(x) * h, len(x)) ** 2
    if not whole:
        n = min(len(k), int(.35 * R))
        c = np.cumsum(np.r_[0, k])
        k = (c[n:] - c[:-n]).max() / n
    return -.691 + 10 * np.log10(np.mean(k) + 1e-12)


def levels():
    """Not a tune: how loud every sound is at its loudest, for TRIM in game/sound.gd."""
    for n in sorted(os.listdir(os.path.join(ROOT, 'sounds'))):
        if n.endswith('.ogg'):
            x, _ = soundfile.read(os.path.join(ROOT, 'sounds', n))
            print(f'{n[:-4]:10} {loudness(x, False):6.1f}')


def picked():
    """The takes in art/sounds, at the right loudness. What pokes out over the top is rounded off, not cut."""
    for name, goal in PICKED.items():
        x, r = soundfile.read(os.path.join(ROOT, '../art/sounds', name + '.flac'))
        # to our rate on the spectrum, which takes the end as joined to the beginning: just right for a loop
        n = round(len(x) * R / r)
        x = np.fft.irfft(np.fft.rfft(x)[:n // 2 + 1], n) * n / len(x)
        for _ in range(6):  # rounding off costs a little loudness, so go round again
            x = x * 10 ** ((goal - loudness(x, name in ('airnight', 'rain'))) / 20)
            a = np.abs(x)
            x = np.where(a > .6, np.sign(x) * (.6 + .28 * np.tanh((a - .6) / .28)), x)
        put('sounds', name, x, True)


ALL = [title, town, night, basement, farm, ship, homeworld, tense, audit, moon, mall, hill, lake, under, fair, lanes, cozy, dream, school, plant, lint, noir, sim, airport, decaf, quest, heist, tuesday, ohio, court, carol, silent, mom, clues, sounds, floors, two_more, places, nearby, around, humming, candle, town_b, town_c, town_d, night_b, night_c, basement_b, basement_c, picked]
if __name__ == '__main__':
    want = sys.argv[1:]
    if want == ['levels']:
        levels()
    for f in ALL:
        if not want or f.__name__ in want:
            rng = np.random.default_rng(zlib.crc32(f.__name__.encode()))
            f()
