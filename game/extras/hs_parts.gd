class_name HsParts
extends RefCounted
## House fronts, put together from the same few pieces: walls, windows, a dozen sorts of roof, porches, shutters, garages.
## A house nobody can get into is one mesh, all four sides and the roof. A house he can go into has real walls (place.gd),
## and gets its roof and its trimmings from here, so nobody can tell which is which by looking at the roof.
## The front faces +z, the middle of the house is the origin, and it all stands on the ground. (hs_lots.gd puts them down.)

const TRIM := Color("dcd6c6")
const PANE := Color("5f7f92")
const FLOOR := 2.6 # to the top of the first floor, as in place.gd
const UPPER := 2.1

## w, d: how big. up: a second floor. roof: which. pitch: how steep, against the span. door: where along the front.
## win: windows in front, [x, how wide]. A door and a window at the front never overlap in any of these.
const STYLES := {
	"ranch": {"w": 11, "d": 7, "roof": "gable", "pitch": 0.27, "door": -1.0, "win": [[-3.5, 2.2], [1.0, 1.4]], "garage": 3.85, "porch": "stoop", "chimney": -0.3},
	"cape": {"w": 9, "d": 7, "roof": "gable", "pitch": 0.5, "door": 0.0, "win": [[-2.7, 1.2], [2.7, 1.2]], "dormers": 2, "shutters": true, "porch": "stoop", "chimney": 0.36},
	"square": {"w": 8, "d": 7, "up": true, "roof": "hip", "pitch": 0.19, "door": -1.5, "win": [[1.6, 2.2]], "porch": "full"},
	"farm": {"w": 9, "d": 7, "up": true, "roof": "gable", "pitch": 0.24, "door": 0.0, "win": [[-2.8, 1.2], [2.8, 1.2]], "porch": "full", "chimney": -0.36},
	"bungalow": {"w": 8, "d": 7, "roof": "front", "pitch": 0.32, "door": -1.5, "win": [[1.6, 2.2]], "porch": "deep", "attic": true},
	"trailer": {"w": 11, "d": 4, "roof": "tin", "pitch": 0.1, "door": 1.0, "win": [[-3.8, 1.8], [-1.2, 1.0], [3.8, 1.2]], "porch": "awning", "skirt": true},
	"aframe": {"w": 7, "d": 7, "roof": "aframe", "pitch": 0.8, "door": 0.0, "win": [[-1.6, 1.0], [1.6, 1.0]], "porch": "deck", "attic": true},
	"salt": {"w": 9, "d": 7, "roof": "salt", "pitch": 0.5, "door": 0.0, "win": [[-2.8, 1.2], [2.8, 1.2]], "porch": "hood", "chimney": 0.0},
	"dutch": {"w": 9, "d": 7, "roof": "dutch", "pitch": 0.5, "door": 2.0, "win": [[-1.7, 2.2]], "dormers": 2, "porch": "hood"},
	"brick": {"w": 10, "d": 7, "roof": "hip", "pitch": 0.3, "door": -0.5, "win": [[-3.2, 1.8], [2.6, 2.2]], "porch": "stoop", "bricks": true, "awnings": true},
	"tudor": {"w": 9, "d": 7, "roof": "gable", "pitch": 0.46, "door": -1.0, "win": [[-3.2, 1.0], [2.0, 2.2]], "porch": "none", "gablet": 2.0, "beams": true, "chimney": 0.4},
	"colonial": {"w": 10, "d": 7, "up": true, "roof": "gable", "pitch": 0.2, "door": 0.5, "win": [[-3.4, 1.0], [-1.6, 1.0], [2.6, 1.0], [4.2, 0.8]], "shutters": true, "porch": "hood", "chimney": 0.47},
	"cabin": {"w": 9, "d": 7, "roof": "gable", "pitch": 0.4, "door": -2.0, "win": [[1.0, 1.2], [3.0, 1.2]], "porch": "full", "chimney": 0.3, "c": ["8a6242", "7a5438", "9a7450", "6e5a48"], "p": 1},
	"cottage": {"w": 8, "d": 7, "roof": "front", "pitch": 0.55, "door": -1.5, "win": [[1.6, 1.2]], "attic": true, "shutters": true, "porch": "stoop"},
	"lodge": {"w": 11, "d": 7, "roof": "shed", "pitch": 0.24, "door": 2.0, "win": [[-3.6, 2.8], [-0.6, 1.8]], "porch": "none", "garage": 3.95},
	"queen": {"w": 9, "d": 7, "up": true, "roof": "hip", "pitch": 0.42, "door": -2.0, "win": [[0.3, 1.2]], "porch": "hood", "tower": 3.0, "chimney": -0.3},
}
## Siding, roof, door and shutters, that go together. Everybody's had their own idea, and nobody's had a new one since 1974.
const PAINTS := [
	["b8ac88", "5a5048", "8a3a34"], ["88a2ac", "4c5258", "b8923e"], ["c8b078", "6a4e40", "2e5c52"], ["a890a6", "50485a", "4a3a5a"],
	["98ae84", "5c4640", "8a4a32"], ["ccc2ac", "3e4a56", "2c567a"], ["bc8468", "54443e", "e0d6c0"], ["80a69c", "5a5a52", "c09a40"],
	["cca694", "6e5450", "4a6a4a"], ["a8a082", "46524a", "8a3444"], ["d8c688", "5e5a56", "3e6a8a"], ["8c9ab6", "3e3e48", "c0683a"],
	["d0a878", "4a5a52", "3a4a6a"], ["7a94a0", "6a4a3c", "e0c070"], ["b46a5c", "3c3a40", "d8d0bc"], ["a4b4a0", "4c4452", "7a3040"], ["dcc8a4", "7a4c3c", "46684c"], ["9a88a0", "544c44", "c8a048"]]
const BRICKS := ["9a6652", "a8786a", "8a5a50", "b08a6c"]


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


## Everything there is to know about one house: the style, the paint, and whatever's been said about it.
static func plan(style: String, paint: int, more := {}) -> Dictionary:
	var o: Dictionary = STYLES[style].duplicate()
	var q: Array = PAINTS[posmod(paint, PAINTS.size())]
	o.merge({"style": style, "c": q[0], "rc": q[1], "dc": q[2], "p": 9})
	if o.c is Array: o.c = o.c[posmod(paint, o.c.size())] # logs don't come in lilac
	if o.get("bricks", false):
		o.c = BRICKS[posmod(paint, BRICKS.size())]
		o.p = 2
	if style == "tudor": o.p = 13
	if style == "trailer": o.p = 10
	o.merge(more, true)
	return o


static func eaves(o: Dictionary) -> float:
	return FLOOR + (UPPER if o.get("up", false) else 0.0)


## Stands on the wall of one side: x runs along it, z comes out of it.
static func side(m: Kit.Mesher, o: Dictionary, which: int) -> void:
	var w: float = o.w
	var d: float = o.d
	m.at([v(0, 0, d / 2 + 0.06), v(w / 2 + 0.06, 0, 0), v(0, 0, -d / 2 - 0.06), v(-w / 2 - 0.06, 0, 0)][which], v(0, which * 90.0, 0))


## Every window there is, as [side, x, the bottom of it, how wide, how tall].
static func windows(o: Dictionary) -> Array:
	var l: Array = []
	var w: float = o.w
	var d: float = o.d
	for q: Array in o.win: l.append([0, q[0], 0.95, q[1], 1.05])
	if o.style == "aframe": return l + [[0, 0.0, 3.0, 1.5, 0.9]] # no sides to it
	l.append([1, d * 0.2, 0.95, 1.2, 1.05])
	if d > 5: l.append([1, -d * 0.24, 0.95, 1.0, 1.05])
	l.append([3, 0.0, 0.95, 1.2, 1.05])
	if o.get("up", false):
		for x: float in ([-w * 0.3, 0.0, w * 0.3] if not o.has("tower") else [-w * 0.24]): l.append([0, x, 3.2, 1.0, 1.05])
		for x: float in [-d * 0.24, d * 0.24]: l.append([1, x, 3.2, 1.0, 1.05])
	if o.get("attic", false): l.append([0, 0.0, FLOOR + 0.35, 1.1, 0.7])
	return l


static func window(m: Kit.Mesher, x: float, y: float, w: float, h: float, o := {}) -> void:
	m.box(v(x, y + h / 2, 0.02), v(w, h, 0.03), PANE, 0, 0.12)
	var panes := maxi(1, roundi(w))
	for i in range(1, panes): m.box(v(x - w / 2 + i * w / panes, y + h / 2, 0.035), v(0.09, h, 0.05), TRIM)
	for i in panes: m.box(v(x - w / 2 + (i + 0.5) * w / panes, y + h / 2, 0.03), v(0.035, h, 0.04), TRIM)
	m.box(v(x, y + h / 2, 0.03), v(w, 0.04, 0.04), TRIM)
	for s: float in [-1.0, 1.0]: m.box(v(x + s * (w / 2 + 0.02), y + h / 2, 0.04), v(0.08, h, 0.08), TRIM)
	m.box(v(x, y - 0.02, 0.06), v(w + 0.2, 0.07, 0.14), TRIM)
	m.box(v(x, y + h + 0.03, 0.05), v(w + 0.16, 0.08, 0.1), TRIM)
	if o.get("shutters", false): shutters(m, x, y, w, h, Color(o.dc))
	if o.get("awnings", false): awning(m, x, y + h, w + 0.3, Color(o.dc))


static func shutters(m: Kit.Mesher, x: float, y: float, w: float, h: float, c: Color) -> void:
	for s: float in [-1.0, 1.0]:
		m.box(v(x + s * (w / 2 + 0.24), y + h / 2, 0.035), v(0.34, h + 0.06, 0.06), c)
		for i in 3: m.box(v(x + s * (w / 2 + 0.24), y + h * (0.22 + i * 0.28), 0.07), v(0.24, 0.05, 0.015), c.darkened(0.22))


## A striped one, over a window.
static func awning(m: Kit.Mesher, x: float, y: float, w: float, c: Color) -> void:
	var n := maxi(3, roundi(w / 0.3))
	for i in n:
		var a := x - w / 2 + i * w / n
		var b := a + w / n
		var q := c if i % 2 == 0 else Color("e4dcc8")
		m.quad(v(a, y - 0.12, 0.7), v(b, y - 0.12, 0.7), v(b, y + 0.3, 0.05), v(a, y + 0.3, 0.05), q)
		m.quad(v(a, y - 0.28, 0.7), v(b, y - 0.28, 0.7), v(b, y - 0.12, 0.7), v(a, y - 0.12, 0.7), q.darkened(0.12))


## A door that's only ever going to be a door: the same one as in place.gd.
static func door(m: Kit.Mesher, x: float, c: Color) -> void:
	m.box(v(x, 1.03, 0.02), v(0.94, 2.06, 0.05), c, 1)
	for y: float in [0.55, 1.5]: m.box(v(x, y, 0.04), v(0.66, 0.7, 0.04), c.lightened(0.07), 1)
	m.ball(v(x + 0.36, 1.0, 0.08), v(0.04, 0.04, 0.04), Color("d0a848"), 0, 0.0, 4, 6)
	doorframe(m, x)


static func doorframe(m: Kit.Mesher, x: float) -> void:
	for s: float in [-1.0, 1.0]: m.box(v(x + s * 0.54, 1.06, 0.05), v(0.12, 2.12, 0.1), TRIM)
	m.box(v(x, 2.17, 0.05), v(1.2, 0.12, 0.1), TRIM)


# ---------------------------------------------------------------- roofs

## A roof with this outline, seen from its end, as [z, y] from the front eave to the back one. It runs along x.
static func extrude(m: Kit.Mesher, line: Array, long: float, inset: float, rc: Color, c: Color, p: int, pat := 3) -> void:
	var x := long / 2
	var up := 0.0
	for i in line.size() - 1:
		var a := Vector2(line[i][0], line[i][1])
		var b := Vector2(line[i + 1][0], line[i + 1][1])
		if a.x > b.x and b.y >= a.y: m.quad(v(-x, a.y, a.x), v(x, a.y, a.x), v(x, b.y, b.x), v(-x, b.y, b.x), rc, pat, 0.0, Vector2(0, up))
		else: m.quad(v(x, b.y, b.x), v(-x, b.y, b.x), v(-x, a.y, a.x), v(x, a.y, a.x), rc, pat, 0.0, Vector2(0, up))
		up += a.distance_to(b)
	var k := Vector2(p, 0)
	for s: float in [-1.0, 1.0]: # its two ends, which are made of house
		var e := s * (x - inset)
		for i in range(1, line.size() - 1):
			var l := [line[0], line[i], line[i + 1]].map(func(q: Array) -> Vector3: return v(e, q[1], q[0]))
			var u := [line[0], line[i], line[i + 1]].map(func(q: Array) -> Vector2: return Vector2(q[0] * s, q[1]))
			m.tri(l[0], l[1], l[2], v(s, 0, 0), v(s, 0, 0), v(s, 0, 0), c, u[0], u[1], u[2], k)
		for i in line.size() - 1: # a board along the edge
			var a := v(s * x, line[i][1], line[i][0])
			var b := v(s * x, line[i + 1][1], line[i + 1][0])
			m.quad(a - v(0, 0.16, 0), b - v(0, 0.16, 0), b, a, TRIM.darkened(0.08)) if s * (a.z - b.z) > 0 else m.quad(b - v(0, 0.16, 0), a - v(0, 0.16, 0), a, b, TRIM.darkened(0.08))
	var f: Array = line[0]
	m.box(v(0, f[1] - 0.06, f[0]), v(long, 0.13, 0.06), TRIM.darkened(0.08))


static func hip(m: Kit.Mesher, w: float, d: float, h: float, rc: Color) -> void:
	var x := w / 2
	var z := d / 2
	var r := maxf(0.02, (w - d) / 2) if w >= d else 0.02
	m.quad(v(-x, 0, z), v(x, 0, z), v(r, h, 0), v(-r, h, 0), rc, 3)
	m.quad(v(x, 0, -z), v(-x, 0, -z), v(-r, h, 0), v(r, h, 0), rc, 3)
	m.quad(v(x, 0, z), v(x, 0, -z), v(r, h, -0.01), v(r, h, 0.01), rc, 3)
	m.quad(v(-x, 0, -z), v(-x, 0, z), v(-r, h, 0.01), v(-r, h, -0.01), rc, 3)
	m.box(v(0, -0.06, z), v(w, 0.13, 0.06), TRIM.darkened(0.08)).box(v(x, -0.06, 0), v(0.06, 0.13, d), TRIM.darkened(0.08))


## Everything over the walls of the first floor. Heights are from the ground.
static func top(m: Kit.Mesher, o: Dictionary) -> void:
	var w: float = o.w
	var d: float = o.d
	var c := Color(o.c)
	var rc := Color(o.rc)
	var p: int = o.p
	var y := eaves(o)
	if o.get("up", false):
		m.at().box(v(0, FLOOR + UPPER / 2, 0), v(w + 0.12, UPPER, d + 0.12), c, p)
		m.box(v(0, FLOOR, 0), v(w + 0.2, 0.12, d + 0.2), TRIM)
		for q: Array in windows(o):
			if q[2] > FLOOR:
				side(m, o, q[0])
				window(m, q[1], q[2], q[3], q[4], {"shutters": o.style in ["farm", "colonial"] and q[0] == 0, "dc": o.dc})
	var span := d + 0.9
	var h: float = span * o.pitch
	var at := v(0, y, 0)
	match o.roof: # the walls stick out 0.06, and the ends come a hair further than that, or the tops of the walls show under them
		"gable": extrude(m.at(at), [[span / 2, 0.0], [0.0, h], [-span / 2, 0.0]], w + 0.9, 0.38, rc, c, p)
		"front":
			span = w + 0.9
			h = span * o.pitch
			var out := 1.7 if o.porch == "deep" else 0.0 # it comes out over the porch
			extrude(m.at(at + v(0, 0, out / 2), v(0, 90, 0)), [[span / 2, 0.0], [0.0, h], [-span / 2, 0.0]], d + 0.9 + out, 0.38, rc, c, p)
		"shed": extrude(m.at(at), [[span / 2, 0.0], [-span / 2 + 0.02, h], [-span / 2, 0.0]], w + 0.9, 0.38, rc, c, p)
		"hip": hip(m.at(at), w + 0.9, span, h, rc)
		"salt": extrude(m.at(at), [[span / 2, 0.0], [span * 0.14, h * 0.8], [-span / 2, 0.0]], w + 0.8, 0.33, rc, c, p)
		"dutch": extrude(m.at(at), [[span / 2, 0.0], [span * 0.34, h * 0.62], [0.0, h * 0.86], [-span * 0.34, h * 0.62], [-span / 2, 0.0]], w + 0.8, 0.33, rc, c, p)
		"tin": extrude(m.at(at), [[span / 2 - 0.3, 0.0], [0.0, h], [-span / 2 + 0.3, 0.0]], w + 0.3, 0.08, rc.lightened(0.3), c, p, 10)
		"aframe":
			var half := w / 2 + 0.5
			extrude(m.at(v(0, 0.1, 0), v(0, 90, 0)), [[half, 0.0], [0.0, w * o.pitch], [-half, 0.0]], d + 1.2, 0.56, rc, c, 1)
	if o.get("attic", false):
		for q: Array in windows(o):
			if q[2] > FLOOR:
				m.at(v(0, 0, d / 2 + (1.77 if o.porch == "deep" else 0.07)))
				window(m, q[1], q[2], q[3], q[4])
	m.loose = true
	for i in int(o.get("dormers", 0)):
		var x: float = (i - (o.dormers - 1) / 2.0) * w * 0.5
		var z := span * (0.4 if o.roof == "dutch" else 0.35)
		m.at()
		m.box(v(x, y + 1.6, z - 1.1), v(1.5, 1.3, 2.2), c, p)
		m.at(v(x, y + 2.25, z - 1.1), v(0, 90, 0)).gable(v(0, 0, 0), v(2.6, 0.62, 1.9), rc, 3, c, p)
		m.at(v(0, 0, z))
		window(m, x, y + 1.15, 0.95, 0.9)
	m.loose = false
	if o.has("gablet"): # a second, steeper gable, at the front
		var x: float = o.gablet
		m.at().box(v(x, FLOOR / 2, d / 2 + 0.2), v(3.4, FLOOR, 0.5), c, p)
		extrude(m.at(v(x, y, d / 2 - 1.2), v(0, 90, 0)), [[2.0, 0.0], [0.0, 2.6], [-2.0, 0.0]], 4.0, 0.3, rc, c, p)
		m.at(v(0, 0, d / 2 + 0.52))
		window(m, x, y + 0.45, 0.8, 0.8)
		if o.get("beams", false):
			var b := Color("4a3428")
			for s: float in [-1.0, 1.0]: m.bar(v(x + s * 1.6, y + 0.05, 0.0), v(x + s * 0.75, y + 1.3, 0.0), 0.06, b, 0, 0, 4)
			m.box(v(x, y, 0.01), v(3.5, 0.16, 0.08), b).box(v(x, y + 1.36, 0.01), v(1.5, 0.12, 0.08), b)
	if o.has("tower"): # round, with a hat on. Only for a house that stays shut: it goes down to the ground
		var x: float = o.tower
		m.at().cyl(v(x, 0, d / 2 - 0.4), 1.5, 1.5, y + 0.7, c.lightened(0.06), 0, 0, 16).cyl(v(x, y + 0.7, d / 2 - 0.4), 1.85, 0.03, 2.4, rc.lightened(0.05), 3, 0, 16)
		for q: float in [0.0, FLOOR - 0.06, y + 0.6]: m.cyl(v(x, q, d / 2 - 0.4), 1.56, 1.56, 0.14, TRIM, 0, 0, 16)
		for q: float in [1.0, 3.3]:
			for a: float in [-20.0, 50.0]:
				m.at(v(x, 0, d / 2 - 0.4) + v(sin(deg_to_rad(a)), 0, cos(deg_to_rad(a))) * 1.5, v(0, a, 0))
				window(m, 0, q, 0.8, 1.1)
		m.loose = true
		m.at().ball(v(x, y + 3.15, d / 2 - 0.4), v(0.12, 0.12, 0.12), Color("c8a040"))
		m.loose = false
	if o.has("chimney"):
		var x: float = w * o.chimney
		var t: float = y + h + (0.55 if absf(o.chimney) < 0.45 else 0.0)
		m.loose = true
		m.at().box(v(x, (y + t) / 2, -d * 0.12), v(0.8, t - y, 0.7), Color("8a5a4a"), 2).box(v(x, t, -d * 0.12), v(0.95, 0.14, 0.85), Color("6a4a40")).cyl(v(x, t, -d * 0.12), 0.16, 0.14, 0.3, Color("a86a4a"), 0, 0, 8)
		m.loose = false
	m.at()


# ---------------------------------------------------------------- the front

static func post(m: Kit.Mesher, x: float, z: float, h: float, thick := 0.14, foot := false) -> void:
	m.box(v(x, h / 2, z), v(thick, h, thick), TRIM)
	if foot: m.box(v(x, 0.45, z), v(0.5, 0.9, 0.5), Color("8a5a4a"), 2).box(v(x, 0.94, z), v(0.58, 0.1, 0.58), TRIM.darkened(0.1))


## What's stuck to the outside, once there are walls: the porch, the steps, and the garage door. He can walk in under a porch.
static func trim(m: Kit.Mesher, o: Dictionary) -> void:
	var w: float = o.w
	var d: float = o.d
	var x: float = o.door
	var z := d / 2
	var rc := Color(o.rc)
	var deck := Color("8c7a62")
	m.at()
	match o.porch:
		"stoop":
			m.box(v(x, 0.05, z + 0.55), v(1.7, 0.1, 1.1), Color("9a968a"), 13)
			for s: float in [-1.0, 1.0]: m.bar(v(x + s * 0.8, 0.1, z + 1.0), v(x + s * 0.8, 0.85, z + 1.0), 0.025, Color("3a3a40"), 0, 0, 5).bar(v(x + s * 0.8, 0.85, z + 1.0), v(x + s * 0.8, 0.95, z + 0.1), 0.025, Color("3a3a40"), 0, 0, 5)
		"full":
			m.box(v(0, 0.04, z + 0.85), v(w, 0.08, 1.7), deck, 1)
			for i in 4: post(m, -w / 2 + 0.15 + i * (w - 0.3) / 3.0, z + 1.55, 2.3)
			m.quad(v(-w / 2 - 0.2, 2.3, z + 1.9), v(w / 2 + 0.2, 2.3, z + 1.9), v(w / 2 + 0.2, 2.75, z), v(-w / 2 - 0.2, 2.75, z), rc, 3)
			m.box(v(0, 2.24, z + 1.88), v(w + 0.4, 0.14, 0.06), TRIM)
			for s: float in [-1.0, 1.0]: m.quad(v(s * (w / 2 + 0.2), 2.2, z), v(s * (w / 2 + 0.2), 2.2, z + 1.9), v(s * (w / 2 + 0.2), 2.3, z + 1.9), v(s * (w / 2 + 0.2), 2.75, z), Color(o.c), o.p) if s < 0 else m.quad(v(w / 2 + 0.2, 2.2, z + 1.9), v(w / 2 + 0.2, 2.2, z), v(w / 2 + 0.2, 2.75, z), v(w / 2 + 0.2, 2.3, z + 1.9), Color(o.c), o.p)
		"deep": # under the roof itself, on brick feet
			m.box(v(0, 0.04, z + 0.85), v(w, 0.08, 1.7), deck, 1)
			for q: float in [-w / 2 + 0.3, x + 1.1, w / 2 - 0.3]: post(m, q, z + 1.45, FLOOR, 0.2, true)
			m.box(v(0, FLOOR - 0.1, z + 1.45), v(w, 0.2, 0.2), TRIM)
		"hood":
			m.box(v(x, 0.05, z + 0.5), v(1.5, 0.1, 1.0), Color("9a968a"), 13)
			m.at(v(x, 2.42, z + 0.5), v(20, 0, 0)).box(v(0, 0, 0), v(1.9, 0.08, 1.1), rc.lightened(0.08), 3).box(v(0, -0.02, 0.55), v(1.94, 0.14, 0.05), TRIM).at()
			for s: float in [-1.0, 1.0]: m.bar(v(x + s * 0.8, 1.75, z + 0.08), v(x + s * 0.8, 2.25, z + 0.85), 0.04, TRIM, 0, 0, 4)
		"awning":
			m.box(v(x, 0.05, z + 0.7), v(2.8, 0.1, 1.4), deck, 1)
			for s: float in [-1.0, 1.0]: m.bar(v(x + s * 1.3, 0, z + 1.35), v(x + s * 1.3, 2.15, z + 1.35), 0.03, Color("a0a4a4"), 0, 0, 5)
			for i in 8: m.quad(v(x - 1.5 + i * 0.375, 2.15, z + 1.55), v(x - 1.125 + i * 0.375, 2.15, z + 1.55), v(x - 1.125 + i * 0.375, 2.45, z), v(x - 1.5 + i * 0.375, 2.45, z), Color(o.dc) if i % 2 else Color("d8d2c2"))
		"deck":
			m.box(v(0, 0.04, z + 0.9), v(w - 0.4, 0.08, 1.8), deck, 1)
	if o.has("garage"):
		var g: float = o.garage
		m.box(v(g, 1.05, z + 0.03), v(2.7, 2.1, 0.06), Color("c4bdac"))
		for i in 4: m.box(v(g, 0.3 + i * 0.5, z + 0.065), v(2.5, 0.38, 0.03), Color("d2cbb9"))
		m.box(v(g, 2.16, z + 0.05), v(2.9, 0.12, 0.1), TRIM).box(v(g, 0.62, z + 0.09), v(0.3, 0.05, 0.04), Color("5a5a5a"))
	if o.get("skirt", false): m.box(v(0, 0.2, 0), v(w + 0.16, 0.4, d + 0.16), Color("8a8a84"), 10)


## The whole of a house that nobody's getting into.
static func shut(m: Kit.Mesher, o: Dictionary) -> void:
	var w: float = o.w
	var d: float = o.d
	var c := Color(o.c)
	if o.style != "aframe":
		m.at().box(v(0, FLOOR / 2, 0), v(w + 0.12, FLOOR, d + 0.12), c, o.p)
		m.box(v(0, 0.11, 0), v(w + 0.2, 0.22, d + 0.2), Color("8a867c"), 13)
		if not o.get("bricks", false) and o.style != "trailer":
			for q: Array in [[1, 1], [1, -1], [-1, 1]]: m.box(v(q[0] * (w / 2 + 0.03), FLOOR / 2, q[1] * (d / 2 + 0.03)), v(0.16, FLOOR, 0.16), TRIM)
	else: m.at().box(v(0, 1.0, 0.0), v(w - 2.1, 2.0, d + 0.12), c, 1)
	var front: Array = windows(o).filter(func(q: Array) -> bool: return q[2] < FLOOR)
	for q: Array in front:
		side(m, o, q[0])
		if o.has("gablet") and q[0] == 0 and absf(q[1] - o.gablet) < 1.0: m.at(v(0, 0, d / 2 + 0.45))
		window(m, q[1], q[2], q[3], q[4], o if q[0] == 0 else {})
	side(m, o, 0)
	door(m, o.door, Color(o.dc))
	side(m, o, 2) # round the back, for whoever goes and looks
	door(m, w * 0.2, Color("8a8a80"))
	m.at()
	top(m, o)
	trim(m, o)


static var _shapes := {} # {style: [its mesher, with the paint left out: which paint each corner has, how much of it, and what's added]}

## One in this paint, for Kit.prop() to find. Every house of a style is the same shape, and only the paint's its own: so the
## shape is worked out once, from what comes out in black, and in pure red (the siding), green (the roof) and blue (the door).
static func ready(style: String, paint: int, kind := "hs_house") -> Dictionary:
	var look := {"style": style, "paint": paint}
	var key := kind + str(look)
	if Kit.meshes.has(key): return look
	if not _shapes.has(style):
		var none := Kit.Mesher.new()
		shut(none, plan(style, paint, {"c": "000000", "rc": "000000", "dc": "000000"}))
		var m := Kit.Mesher.new()
		shut(m, plan(style, paint, {"c": "ff0000", "rc": "00ff00", "dc": "0000ff"}))
		var which := PackedInt32Array()
		var much := PackedFloat32Array()
		for i in range(0, m.c.size(), 3): # the corners of a triangle are all one color
			var q := m.c[i] - none.c[i]
			which.append(0 if q.r > 0.001 else 1 if q.g > 0.001 else 2 if q.b > 0.001 else -1)
			much.append(maxf(q.r, maxf(q.g, q.b)))
		m.apart()
		m.c = none.c
		_shapes[style] = [m, which, much]
	var from: Kit.Mesher = _shapes[style][0]
	var which: PackedInt32Array = _shapes[style][1]
	var much: PackedFloat32Array = _shapes[style][2]
	var o := plan(style, paint)
	var paints: Array[Color] = [Color(o.c), Color(o.rc), Color(o.dc)]
	var c := from.c.duplicate()
	for i in which.size():
		if which[i] < 0: continue
		var q := c[i * 3] + paints[which[i]] * much[i]
		q.a = 1.0
		c[i * 3] = q
		c[i * 3 + 1] = q
		c[i * 3 + 2] = q
	var m := Kit.Mesher.new()
	m.v = from.v
	m.n = from.n
	m.uv = from.uv
	m.uv2 = from.uv2
	m.c = c
	Kit.meshes[key] = [m.done(), Vector3.ZERO, from.texts, from.lights] # no size: the lot sees to what can't be walked through
	return look


## The same windows with the light on, a hair further out. `kind`: "" a lamp, "tv" a television, "one" only the first of them.
static func lit(m: Kit.Mesher, o: Dictionary, kind := "") -> void:
	var l := windows(o)
	if o.has("glass"): l = o.glass + l.filter(func(q: Array) -> bool: return q[2] > FLOOR)
	if o.style == "aframe": l = l.filter(func(q: Array) -> bool: return q[0] == 0)
	if kind != "": l = l.slice(0, 1)
	var warm := Color("ffc070") if kind != "tv" else Color("8ab8ff")
	for i in l.size():
		var q: Array = l[i]
		if kind == "" and (i * 7 + int(o.w) + int(o.get("k", 0))) % 5 == 0: continue # somebody's always got one off
		side(m, o, q[0])
		if o.has("gablet") and q[0] == 0 and absf(q[1] - o.gablet) < 1.0: m.at(v(0, 0, o.d / 2.0 + 0.45))
		if o.porch == "deep" and q[2] > FLOOR: m.at(v(0, 0, o.d / 2.0 + 1.75))
		var panes := maxi(1, roundi(q[3])) * 2
		for k in panes: # between the bars
			for j in 2: m.box(v(q[1] - q[3] / 2 + (k + 0.5) * q[3] / panes, q[2] + q[4] * (0.25 + 0.5 * j), 0.045), v(q[3] / panes - 0.05, q[4] / 2 - 0.05, 0.01), warm.darkened(0.08 * ((k + j) % 2)), 0, 0.95)
	m.at()


# ---------------------------------------------------------------- fences

const FENCES := ["", "picket", "hedge", "stone", "wire", "rail"]

## `n` meters of it along x, from the origin, all in one piece.
static func fence(m: Kit.Mesher, kind: String, n: float, c: Color) -> void:
	m.size = v(n, 0.9, 0.2)
	match kind:
		"picket":
			for i in int(n * 3.0):
				var x := -n / 2 + (i + 0.5) / 3.0
				m.box(v(x, 0.38, 0), v(0.14, 0.76, 0.03), c).quad(v(x - 0.07, 0.76, 0.015), v(x + 0.07, 0.76, 0.015), v(x + 0.005, 0.86, 0.015), v(x - 0.005, 0.86, 0.015), c)
			for y: float in [0.22, 0.6]: m.box(v(0, y, -0.03), v(n, 0.07, 0.03), c.darkened(0.1))
		"hedge":
			m.size = v(n, 0.9, 0.5)
			m.soft(v(0, 0.42, 0), v(n, 0.84, 0.5), 0.1, Color("45613a"), 6)
		"stone":
			m.size = v(n, 0.6, 0.34)
			m.box(v(0, 0.24, 0), v(n, 0.48, 0.3), Color("8f8a80"), 13)
			for i in int(n / 0.5): m.soft(v(-n / 2 + 0.25 + i * 0.5, 0.5, 0), v(0.46, 0.16 + (i % 3) * 0.03, 0.36), 0.06, Color("a09a8e").darkened((i * 5 % 4) * 0.05), 13, 0, 4, 6)
		"wire":
			for i in int(n / 1.4) + 1: m.bar(v(-n / 2 + minf(i * 1.4, n), 0, 0), v(-n / 2 + minf(i * 1.4, n), 1.0, 0), 0.03, Color("8a9298"), 0, 0, 5)
			for y: float in [0.3, 0.65, 0.98]: m.box(v(0, y, 0), v(n, 0.02, 0.02), Color("9aa2a8"))
			for i in int(n / 0.3): m.bar(v(-n / 2 + i * 0.3, 0.05, 0), v(-n / 2 + i * 0.3 + 0.3, 0.98, 0), 0.008, Color("9aa2a8"), 0, 0, 3)
		"rail":
			for i in int(n / 1.5) + 1: m.box(v(-n / 2 + minf(i * 1.5, n), 0.4, 0), v(0.13, 0.84, 0.13), Color("6a5038"), 1)
			for y: float in [0.34, 0.68]: m.box(v(0, y, 0.0), v(n, 0.1, 0.05), Color("7a5e42"), 1)
