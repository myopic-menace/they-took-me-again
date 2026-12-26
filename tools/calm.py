#!/usr/bin/env python3
"""Norb shouts one word in nearly every line, and then none of them is loud. This puts the plain ones back in ordinary letters.
   tools/calm.py              says what it would change
   tools/calm.py --write      changes it, and says how many in each file
   tools/calm.py --write cases.gd extras/sd_inch.gd      only those
Same text in, same text out, and a second run finds nothing to do. Run it on a version once everything's in it, before the
checks. A branch made before that runs it too, before it's merged, and then both sides agree.

A shouted word becomes ordinary when it's the last one before a full stop, or when the same line has another that's worth more.
It stays before "!", in a sentence of one word ("BRAD."), beside another ("A COAT RACK"), when he says the same thing again
louder, and when it's a small word before a question mark ("For WHO?"). Not touched at all: anything quoted inside a line, lines that are
mostly capitals (Steve, signs), titles and labels, answers ("q"), whatever the code compares or looks up, and tools/calm_keep.txt."""
import collections, glob, os, re, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "game")
STR = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
WORD = re.compile(r"[A-Za-z][A-Za-z']*")
MINE = ("I'M", "I'VE", "I'LL", "I'D")
SHORT = set("AM PM TV DMV UFO UFOS HOA VHS VCR DJ ID OK PS PO AA RV CD ETA DIY MC USA US II III IV VI VII NP BP BLT ATM WPUD LPHOA CB FM ZIP FAQ".split())
NAMES = {"mars": "Mars", "peg": "peg", "i'm": "I'm", "i've": "I've", "i'll": "I'll", "i'd": "I'd", "mom": "Mom", "mother": "Mother", "todd": "Todd", "merv": "Merv", "nick": "Nick", "zib's": "Zib's", "zib": "Zib", "birdie": "Birdie", "acres": "Acres", "china": "China", "god": "God", "dad": "Dad", "moon": "Moon", "bigfoot": "Bigfoot", "polo": "Polo", "regular": "regular", "hon": "hon"}
NAMES.update({k: k.capitalize() for k in "megatrent shakespeare sid dan winthrop english spain sweden switzerland wales france french german germany italy italian canada canadian mexico japan japanese russia russian european europe africa america american iowa texas florida idaho utah nevada kansas indiana kentucky michigan delaware nebraska chicago dayton akron".split()})
ASKED = set("who what why how when where me you him her it that this us them they he she we mine yours is do did does are was now here one".split())
low, cap = collections.Counter(), collections.Counter()


def files() -> list:
    return sorted(f for f in glob.glob(ROOT + "/*.gd") + glob.glob(ROOT + "/extras/*.gd") if os.path.basename(f) != "noel.gd")  # The Claus File stays as it is


def learn() -> None:
    """How a word's written when nobody's shouting it."""
    for f in files():
        for m in STR.finditer(open(f, encoding="utf8").read()):
            t = m.group(1).replace("\\n", ". ")
            if " " not in t: continue  # an id
            for w in WORD.finditer(t):
                s, before = w.group(), t[:w.start()].rstrip()
                if s[0].islower(): low[s.lower()] += 1
                elif s[1:].islower() and before and before[-1] not in '.?!:"\\(': cap[s.lower()] += 1


def shout(w: str) -> bool: return len(w) > 1 and w == w.upper()
def short(w: str) -> bool: return w in SHORT or low[w.lower()] + cap[w.lower()] == 0


def plain(w: str, first: bool, left: str) -> str:
    k = w.lower()
    if k in ("mom", "mother", "dad") and re.search(r"\b(my|your|his|her|its|their|our|a|the|own|ninety) $|'s $", left, re.I): return k
    if k in ("sheriff", "cliff", "lance", "lane", "barmaid") and re.search(r"\b(a|got a) $", left, re.I) and not left.endswith("It's a ") or k == "lance" and left.endswith("a ") or k == "dot" and left.endswith("the ") or k == "maple" and left.endswith("made of "): return k
    if k in ("king", "king's") and left.endswith("Mattress "): return k.capitalize()
    if k in NAMES and not first: return NAMES[k]
    return w[0] + w[1:].lower() if first or cap[k] > 3 * low[k] and cap[k] > 1 else k


SAID = r'(?:[A-Z][\w.\' ]{0,20}: +)?\\"(?:(?!\\").)+\\"'


def calm(t: str) -> str:
    """Somebody else talking, in quotes from start to end (Norb: \\"...\\"), is talk as well. A sign isn't: it's nearly all capitals."""
    if re.fullmatch(SAID + "(?: +" + SAID + ")*", t):
        return re.sub(r'(\\")((?:(?!\\").)+)(\\")', lambda m: m[1] + calm_one(m[2]) + m[3], t)
    return calm_one(t)


def calm_one(t: str) -> str:
    if not re.search(r'[.?!]', t) or " " not in t: return t
    hidden = [(m.start(), m.end()) for m in re.finditer(r'\\".*?\\"|\{[^}]*\}|\\n', t)]
    ws = [w for w in WORD.finditer(t) if not any(a <= w.start() < b for a, b in hidden) and not re.match(r"\.[a-z]", t[w.end():])]
    loud = [w for w in ws if shout(w.group()) and not short(w.group())]
    if not loud or len(loud) * 2 > len(ws): return t
    rank = []
    for w in loud:
        i, left, right = ws.index(w), t[:w.start()], t[w.end():]
        first = not left.strip() or bool(re.search(r'[.?!:][\\"\')]*\s*$|\\"$|\($|\\n$', left))
        end = re.match(r'\s*(\.\.\.|[.?!,;:]|\\")', right)
        e = end.group(1) if end else "." if not right.strip() else ""
        said = re.split(r"[.?!]+", left)
        again = len(said) > 1 and said[-2].strip() != "" and said[-2].strip().lower() == (said[-1] + w.group()).strip().lower()
        big = lambda j, gap: 0 <= j < len(ws) and ws[j].group() == ws[j].group().upper() and ws[j].group() not in ("I",) + MINE and ws[j].group() not in SHORT and re.fullmatch(" +", gap) is not None
        beside = i > 0 and big(i - 1, t[ws[i - 1].end():w.start()]) or i + 1 < len(ws) and big(i + 1, t[w.end():ws[i + 1].start()])
        worth = 9 if first and e not in ("", ",") or again or beside else 6 if e == "!" else 1 if e in (".", "...", '\\"') else (2 if w.group().lower() in ASKED else 1) if e == "?" else 4
        rank.append((worth, w, first, left))
    best = max(rank, key=lambda r: r[0])[1]
    for worth, w, first, left in reversed(rank):
        if worth >= 6 or worth > 1 and w is best: continue
        t = left + plain(w.group(), first, left) + t[w.end():]
    return t


def main() -> None:
    write = "--write" in sys.argv
    only = [a for a in sys.argv[1:] if a != "--write"]
    learn()
    keep = [l.strip() for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "calm_keep.txt"), encoding="utf8") if l.strip() and l[0] != "#"]
    code = "\n".join(open(f, encoding="utf8").read() for f in files() + glob.glob(ROOT + "/tests/*.gd"))
    held = set()  # compared, looked up, or a key
    for m in re.finditer(r'(?:[=!]=|\bin|\bhas\(|\bcontains\(|\bbegins_with\(|\bends_with\(|\bfind\(|\breplace\(|\btrim_prefix\(|\btrim_suffix\()\s*"((?:[^"\\\n]|\\.)*)"', code): held.add(m.group(1))
    for m in re.finditer(r'"((?:[^"\\\n]|\\.)*)"\s*(?::(?!=)|[=!]=|\bin\b)', code): held.add(m.group(1))
    held = [h for h in held if any(shout(w) for w in WORD.findall(h)) and " " in h]
    total = 0
    for f in files():
        name = os.path.relpath(f, ROOT)
        if only and name not in only: continue
        n, out = 0, []
        for line in open(f, encoding="utf8").read().split("\n"):
            def one(m: re.Match) -> str:
                nonlocal n
                a, b = m.group(1), calm(m.group(1))
                before = line[:m.start()]
                if a == b or re.search(r'"(?:title|name|sign|q|end)":\s*(?:\[[^\]]*)?$', before) or any(k in a for k in keep) or any(h in a for h in held): return m.group(0)
                n += 1
                if not write: print("%s: %s\n  > %s" % (name, a, b))
                return '"' + b + '"'
            out.append(line if line.lstrip().startswith("#") else STR.sub(one, line))
        if n:
            total += n
            print("%5d  %s" % (n, name), file=sys.stderr)
            if write: open(f, "w", encoding="utf8").write("\n".join(out))
    print("%5d  altogether" % total, file=sys.stderr)


if __name__ == "__main__": main()
