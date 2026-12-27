class_name CvParts
extends RefCounted
## The town's own buildings, seen from the street: city hall, the courthouse, the hospital, the schools. (cv_town.gd puts them down.)
## Each is one mesh. Everything's in metres from the building's north west corner: x to the east, z to the south, y up.
## Only the south and east sides have anything on them, because that's where he's seen from.
##
## The mesh hangs from a point up over the roof line, so that place.gd takes all of it away when he goes in (Place._outdoors).

const UP := 2.9
const O := Vector3(0, -UP, 0.4)
const TRIM := Color("d8d0bc")
const PANE := Color("4f6c80")
const STONE := Color("cfc6b2")
const DARK := Color("26282e")
const STEEL := Color("8c9296")
const BRASS := Color("d0a848")

static var _panes: Array = [] # every window the last building had, for lighting them: [side, along, y, out, how wide, how tall]


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


## From one corner to the other.
static func bx(m: Kit.Mesher, x0: float, x1: float, z0: float, z1: float, y0: float, y1: float, c: Color, pat := 0, glow := 0.0) -> void:
	m.at().box(v((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2) + O, v(x1 - x0, y1 - y0, z1 - z0), c, pat, glow)


## Walls with a flat roof on, and an edge round it.
static func mass(m: Kit.Mesher, x0: float, x1: float, z0: float, z1: float, y0: float, y1: float, c: Color, pat: int, rc: Color, edge := TRIM) -> void:
	bx(m, x0, x1, z0, z1, y0, y1, c, pat)
	bx(m, x0 + 0.1, x1 - 0.1, z0 + 0.1, z1 - 0.1, y1, y1 + 0.06, rc, 13)
	for q: Array in [[x0 - 0.12, x1 + 0.12, z1 - 0.18, z1 + 0.12], [x0 - 0.12, x1 + 0.12, z0 - 0.12, z0 + 0.18], [x0 - 0.12, x0 + 0.18, z0 + 0.18, z1 - 0.18], [x1 - 0.18, x1 + 0.12, z0 + 0.18, z1 - 0.18]]:
		bx(m, q[0], q[1], q[2], q[3], y1 - 0.22, y1 + 0.36, edge, 13)


static func ledge(m: Kit.Mesher, x0: float, x1: float, z0: float, z1: float, y: float, h: float, c := TRIM, out := 0.2) -> void:
	bx(m, x0 - out, x1 + out, z0 - out, z1 + out, y, y + h, c, 13)


## `n` windows between two points, along the south side (east = false) or up the east side. `out` is the wall they're in.
## The same, but only the three sides that anybody ever sees: the south, the east and the top. For all the small stuff.
static func chip(m: Kit.Mesher, x0: float, x1: float, z0: float, z1: float, y0: float, y1: float, c: Color, pat := 0, glow := 0.0) -> void:
	var a := O + v(x0, y0, z0)
	var b := O + v(x1, y1, z1)
	m.at().quad(v(a.x, a.y, b.z), v(b.x, a.y, b.z), b, v(a.x, b.y, b.z), c, pat, glow)
	m.quad(v(b.x, a.y, b.z), v(b.x, a.y, a.z), v(b.x, b.y, a.z), b, c, pat, glow)
	m.quad(v(a.x, b.y, b.z), b, v(b.x, b.y, a.z), v(a.x, b.y, a.z), c, pat, glow)


static func wins(m: Kit.Mesher, a: float, b: float, out: float, n: int, y: float, w: float, h: float, east := false, trim := TRIM, bars := 1) -> void:
	for i in n:
		var at := a + (b - a) * (i + 0.5) / n
		var put := func(along: float, yy: float, ww: float, hh: float, from: float, to: float, c: Color, glow := 0.0) -> void:
			if east: chip(m, out + from, out + to, along - ww / 2, along + ww / 2, yy, yy + hh, c, 0, glow)
			else: chip(m, along - ww / 2, along + ww / 2, out + from, out + to, yy, yy + hh, c, 0, glow)
		put.call(at, y - 0.1, w + 0.22, h + 0.2, -0.02, 0.05, trim)
		put.call(at, y, w, h, 0.0, 0.07, PANE, 0.1)
		for k in bars: put.call(at - w / 2 + w * (k + 1) / (bars + 1), y, 0.05, h, 0.0, 0.09, trim)
		put.call(at, y + h * 0.5, w, 0.05, 0.0, 0.09, trim)
		put.call(at, y - 0.16, w + 0.34, 0.1, 0.0, 0.16, trim.darkened(0.08))
		_panes.append([east, at, y, out, w, h])


static func words(m: Kit.Mesher, t: String, x: float, y: float, z: float, px: float, c: Color, east := false, font := "title") -> void:
	m.at().say(v(x, y, z) + O, v(0, 90 if east else 0, 0), t, px, c, font)


static func post(m: Kit.Mesher, x: float, z: float, y0: float, y1: float, r: float, c := STONE) -> void:
	m.at().cyl(v(x, y0, z) + O, r, r * 0.88, y1 - y0, c, 13, 0, 12)
	bx(m, x - r * 1.35, x + r * 1.35, z - r * 1.35, z + r * 1.35, y0, y0 + 0.16, c.lightened(0.05), 13)
	bx(m, x - r * 1.3, x + r * 1.3, z - r * 1.3, z + r * 1.3, y1 - 0.14, y1, c.lightened(0.05), 13)


## Columns, with a pointed gable on top of them, facing south.
static func portico(m: Kit.Mesher, x0: float, x1: float, z: float, deep: float, y: float, n: int, rise: float, c: Color, rc: Color) -> void:
	for i in n:
		if n % 2 == 0 or i != n / 2: post(m, x0 + 0.4 + (x1 - x0 - 0.8) * i / (n - 1), z + deep - 0.4, 0.0, y, 0.24, c)
	bx(m, x0, x1, z, z + deep, y, y + 0.62, c, 13)
	bx(m, x0 - 0.15, x1 + 0.15, z, z + deep + 0.15, y + 0.62, y + 0.78, c.lightened(0.06), 13)
	m.loose = true # it's at the front, and nobody behind the building sees that
	m.at(v((x0 + x1) / 2, y + 0.78, z + deep / 2 - 0.6) + O, v(0, 90, 0)).gable(v(0, 0, 0), v(deep + 1.6, rise, x1 - x0 + 0.6), rc, 3, c.darkened(0.06), 13).at()
	m.loose = false


static func clock(m: Kit.Mesher, x: float, y: float, z: float, r: float, east := false) -> void:
	m.at(v(x, y, z) + O, v(0, 0, -90) if east else v(90, 0, 0))
	m.cyl(v(0, -0.02, 0), r + 0.1, r + 0.1, 0.06, DARK, 0, 0, 20).cyl(v(0, 0.02, 0), r, r, 0.06, Color("f0e8d0"), 0, 0.25, 20).at()
	for q: Array in [[240.0, 0.66, 0.05], [350.0, 0.42, 0.07]]: # twenty to twelve, whenever he looks
		var a := deg_to_rad(q[0])
		var tip: Vector3 = (v(0, cos(a), 0) + (v(0, 0, -1) if east else v(1, 0, 0)) * sin(a)) * r * float(q[1])
		var o := v(x, y, z) + O + (v(0.11, 0, 0) if east else v(0, 0, 0.11))
		m.bar(o, o + tip, q[2], DARK, 0, 0, 5)


## A rolling door, shut.
static func bay(m: Kit.Mesher, x0: float, x1: float, z: float, h: float, c: Color) -> void:
	bx(m, x0 - 0.16, x1 + 0.16, z - 0.02, z + 0.08, 0.0, h + 0.16, TRIM, 13)
	bx(m, x0, x1, z, z + 0.1, 0.0, h, c)
	for i in int(h / 0.5): bx(m, x0 + 0.06, x1 - 0.06, z + 0.05, z + 0.13, 0.08 + i * 0.5, 0.48 + i * 0.5, c.lightened(0.07))
	for i in 3: bx(m, lerpf(x0, x1, (i + 0.5) / 3) - 0.3, lerpf(x0, x1, (i + 0.5) / 3) + 0.3, z + 0.1, z + 0.15, h * 0.62, h * 0.62 + 0.3, PANE, 0, 0.12)


## Two doors, side by side, that don't open.
static func doors(m: Kit.Mesher, x: float, z: float, h: float, c: Color, glass := false) -> void:
	bx(m, x - 1.12, x + 1.12, z - 0.02, z + 0.07, 0.0, h + 0.14, TRIM, 13)
	for s: float in [-1.0, 1.0]:
		var a := x + (0.03 if s > 0 else -0.97)
		bx(m, a, a + 0.94, z, z + 0.1, 0.0, h, c, 0 if glass else 1)
		bx(m, a + 0.16, a + 0.78, z + 0.02, z + 0.125, 0.3 if glass else h * 0.55, h - 0.2, PANE if glass else c.lightened(0.08), 0, 0.12 if glass else 0.0)
		bx(m, x + s * 0.12 - 0.03, x + s * 0.12 + 0.03, z + 0.1, z + 0.17, 0.95, 1.3, BRASS)


## What's on the roof, and hums.
static func vents(m: Kit.Mesher, y: float, l: Array) -> void:
	m.loose = true
	for q: Array in l:
		bx(m, q[0], q[0] + 1.3, q[1], q[1] + 1.0, y, y + 0.75, STEEL.darkened(0.15), 10)
		m.at().cyl(v(q[0] + 0.65, y + 0.75, q[1] + 0.5) + O, 0.36, 0.36, 0.08, DARK, 0, 0, 10)
	m.loose = false


## The ground floor, but for the hole in the front where there's a real room with real walls. `r` is that room. The rest is closed off
## (closed.gd), and this goes a hair outside its walls.
static func round_room(m: Kit.Mesher, w: float, d: float, r: Array, h: float, c: Color, pat: int) -> void:
	if r[0] > 0: bx(m, -0.07, r[0] + 0.12, -0.07, d + 0.07, 0, h, c, pat)
	if r[0] + r[2] < w: bx(m, r[0] + r[2] - 0.12, w + 0.07, -0.07, d + 0.07, 0, h, c, pat)
	if r[1] > 0: bx(m, r[0], r[0] + r[2], -0.07, r[1], 0, h, c, pat)


# ---------------------------------------------------------------- the city's

static func hall(m: Kit.Mesher) -> void:
	var c := Color("d2c6a8")
	var rc := Color("6a6660")
	round_room(m, 30, 10, CvTown.INFO.hall.room, 2.6, c, 13)
	bx(m, -0.18, 10.0, 9.9, 10.2, 0, 0.5, c.darkened(0.2), 2)
	bx(m, 20.0, 30.18, 9.9, 10.2, 0, 0.5, c.darkened(0.2), 2)
	bx(m, 29.9, 30.2, 0, 10.1, 0, 0.5, c.darkened(0.2), 2)
	ledge(m, 0, 30, 0, 10, 2.55, 0.7)
	mass(m, 0, 30, 0, 10, 3.2, 6.0, c, 13, rc)
	for x: float in [0.0, 21.0]:
		wins(m, x + 0.5, x + 8.5, 10.07, 4, 1.0, 1.0, 1.3)
		wins(m, x + 0.5, x + 8.5, 10.0, 4, 3.7, 1.0, 1.5)
	wins(m, 9.6, 20.4, 10.0, 5, 3.7, 0.9, 1.0)
	wins(m, 0.6, 9.4, 30.07, 4, 1.0, 1.0, 1.3, true)
	wins(m, 0.6, 9.4, 30.0, 4, 3.7, 1.0, 1.5, true)
	portico(m, 9.6, 20.4, 10.0, 1.7, 4.9, 6, 1.7, STONE, Color("7a8a80"))
	words(m, "CITY HALL", 15.0, 5.2, 11.74, 0.56, Color("3a3228"))
	# the clock tower
	m.loose = true
	bx(m, 12.7, 17.3, 2.7, 7.3, 6.0, 6.9, STONE, 13)
	bx(m, 13.0, 17.0, 3.0, 7.0, 6.9, 10.0, c, 13)
	ledge(m, 13.0, 17.0, 3.0, 7.0, 10.0, 0.25)
	clock(m, 15.0, 8.5, 7.02, 1.15)
	clock(m, 17.02, 8.5, 5.0, 1.15, true)
	for x: float in [13.5, 16.5]:
		for z: float in [3.5, 6.5]: post(m, x, z, 10.25, 11.7, 0.16)
	m.at().ball(v(15.0, 10.95, 5.0) + O, v(0.5, 0.6, 0.5), BRASS, 0, 0.1)
	m.cyl(v(15.0, 11.7, 5.0) + O, 2.35, 2.35, 0.2, STONE, 13, 0, 16).soft(v(15.0, 11.9, 5.0) + O, v(4.0, 3.2, 4.0), 99.0, Color("5f9a88"), 0, 0, 8, 16)
	m.bar(v(15.0, 13.4, 5.0) + O, v(15.0, 14.6, 5.0) + O, 0.05, BRASS).ball(v(15.0, 14.6, 5.0) + O, v(0.16, 0.16, 0.16), BRASS)
	m.loose = false
	vents(m, 6.05, [[3.0, 3.0], [24.0, 4.0]])


static func court(m: Kit.Mesher) -> void:
	var c := Color("d8d0c0")
	mass(m, 0, 16, 0, 10, 0, 5.3, c, 13, Color("7a6a5a"))
	bx(m, -0.12, 16.12, -0.1, 10.14, 0, 0.55, c.darkened(0.25), 2)
	for x: float in [0.0, 12.4]:
		wins(m, x + 0.2, x + 3.4, 10.0, 2, 1.1, 0.8, 1.5)
		wins(m, x + 0.2, x + 3.4, 10.0, 2, 3.4, 0.8, 1.1)
	wins(m, 5.0, 11.0, 10.0, 3, 3.2, 0.9, 1.1)
	doors(m, 8.0, 10.0, 2.35, Color("5a3a24"))
	portico(m, 3.9, 12.1, 10.0, 1.7, 4.4, 4, 1.9, STONE, Color("7a6a5a"))
	words(m, "COURTHOUSE", 8.0, 4.7, 11.74, 0.46, Color("3a3228"))
	# the scales, in the point of the gable
	var g := v(8.0, 5.75, 11.8) + O
	m.at().bar(g, g + v(0, 0.75, 0), 0.05, BRASS).bar(g + v(-0.62, 0.58, 0), g + v(0.62, 0.74, 0), 0.04, BRASS)
	m.ball(g + v(-0.62, 0.28, 0), v(0.24, 0.07, 0.1), BRASS).ball(g + v(0.62, 0.44, 0), v(0.24, 0.07, 0.1), BRASS)
	# the lockup, round the side
	var j := Color("8e8c86")
	mass(m, 16.0, 25.0, 1.0, 9.0, 0, 3.5, j, 2, Color("5a5854"), j.darkened(0.2))
	for i in 5: # too high up to look out of
		var x := 17.2 + i * 1.65
		if i == 2: continue
		bx(m, x - 0.45, x + 0.45, 8.98, 9.06, 2.1, 2.65, DARK)
		for k in 4: bx(m, x - 0.36 + k * 0.24 - 0.025, x - 0.36 + k * 0.24 + 0.025, 9.02, 9.1, 2.1, 2.65, STEEL)
	for i in 3:
		var z := 2.6 + i * 2.4
		bx(m, 24.98, 25.06, z - 0.45, z + 0.45, 2.1, 2.65, DARK)
		for k in 4: bx(m, 25.02, 25.1, z - 0.36 + k * 0.24 - 0.025, z - 0.36 + k * 0.24 + 0.025, 2.1, 2.65, STEEL)
	bx(m, 19.95, 21.05, 8.98, 9.08, 0, 2.15, Color("4a5a62"), 10)
	bx(m, 20.25, 20.75, 9.02, 9.12, 1.45, 1.7, DARK)
	words(m, "JAIL", 20.5, 3.1, 9.16, 0.5, Color("e8dcb8"))
	m.loose = true
	for i in 10: m.at().bar(v(16.2 + i * 0.96, 3.8, 9.0) + O, v(16.2 + i * 0.96, 4.7, 9.0) + O, 0.025, STEEL, 0, 0, 4)
	for i in 9: m.bar(v(25.0, 3.8, 1.0 + i) + O, v(25.0, 4.7, 1.0 + i) + O, 0.025, STEEL, 0, 0, 4)
	for y: float in [4.0, 4.3, 4.6]: m.bar(v(16.0, y, 9.0) + O, v(25.0, y, 9.0) + O, 0.015, STEEL, 0, 0, 3).bar(v(25.0, y, 1.0) + O, v(25.0, y, 9.0) + O, 0.015, STEEL, 0, 0, 3)
	m.loose = false


static func fire(m: Kit.Mesher) -> void:
	var c := Color("a0463a")
	mass(m, 0, 18, 0, 10, 0, 5.2, c, 2, Color("5a4a46"))
	ledge(m, 0, 18, 0, 10, 3.35, 0.14, TRIM, 0.08)
	m.loose = true
	mass(m, 14.6, 18.3, 5.0, 10.3, 5.0, 8.6, c.darkened(0.05), 2, Color("5a4a46")) # where the hoses dry
	wins(m, 15.2, 17.7, 10.3, 1, 6.3, 0.9, 1.4)
	wins(m, 5.8, 9.5, 18.3, 2, 6.3, 0.8, 1.4, true)
	m.loose = false
	wins(m, 0.6, 14.4, 10.0, 6, 3.8, 1.0, 0.95)
	wins(m, 0.8, 9.2, 18.0, 4, 3.8, 1.0, 0.95, true)
	wins(m, 0.8, 9.2, 18.0, 3, 1.0, 1.0, 1.2, true)
	bay(m, 0.8, 4.5, 10.0, 3.0, Color("d8d0c0"))
	bay(m, 10.4, 14.1, 10.0, 3.0, Color("d8d0c0"))
	bx(m, 15.6, 16.8, 9.98, 10.4, 0, 2.2, Color("2a4a6a"), 1) # the little door
	# the one that's open, and what's looking out of it
	bx(m, 5.44, 9.36, 9.98, 10.08, 0, 3.16, TRIM, 13)
	bx(m, 5.6, 9.2, 10.0, 10.1, 0, 3.0, Color("0c0c0e"))
	var r := Color("c8342a")
	var e := v(7.4, 0, 10.0)
	bx(m, e.x - 1.15, e.x + 1.15, 10.05, 11.5, 0.45, 1.35, r)
	bx(m, e.x - 1.12, e.x + 1.12, 10.05, 11.3, 1.35, 2.45, r.lightened(0.05))
	bx(m, e.x - 1.0, e.x + 1.0, 11.25, 11.36, 1.45, 2.2, PANE, 0, 0.15)
	bx(m, e.x - 0.03, e.x + 0.03, 11.3, 11.4, 1.45, 2.2, r)
	bx(m, e.x + 1.08, e.x + 1.17, 10.2, 11.1, 1.45, 2.15, PANE, 0, 0.12)
	bx(m, e.x - 1.2, e.x + 1.2, 11.45, 11.62, 0.4, 0.62, STEEL.lightened(0.25))
	for i in 4: bx(m, e.x - 0.5, e.x + 0.5, 11.48, 11.55, 0.74 + i * 0.14, 0.8 + i * 0.14, STEEL.lightened(0.3))
	for s: float in [-1.0, 1.0]:
		m.at().ball(v(e.x + s * 0.82, 0.96, 11.52) + O, v(0.2, 0.2, 0.08), Color("fff0b8"), 0, 0.5)
		m.ball(v(e.x + s * 0.7, 2.56, 10.9) + O, v(0.22, 0.16, 0.16), Color("ff4a3a"), 0, 0.7)
		m.at(v(e.x + s * 1.06, 0.42, 10.75) + O, v(0, 0, 90)).cyl(v(0, -0.14, 0), 0.42, 0.42, 0.28, DARK, 0, 0, 14).at()
	for s: float in [-0.35, 0.35]: m.bar(v(e.x + s, 2.7, 10.05) + O, v(e.x + s, 2.7, 11.7) + O, 0.05, STEEL.lightened(0.3), 0, 0, 5) # the end of a ladder
	for i in 4: m.bar(v(e.x - 0.35, 2.7, 10.3 + i * 0.4) + O, v(e.x + 0.35, 2.7, 10.3 + i * 0.4) + O, 0.035, STEEL.lightened(0.3), 0, 0, 5)
	bx(m, 4.6, 10.2, 10.02, 10.16, 4.85, 5.5, Color("e8dcc0"))
	words(m, "STATION 1", 7.4, 5.17, 10.18, 0.56, Color("8a2a22"))
	vents(m, 5.25, [[3.0, 3.0]])


static func hosp(m: Kit.Mesher) -> void:
	var c := Color("d4d6cc")
	var band := Color("5a9a9a")
	round_room(m, 26, 12, CvTown.INFO.hosp.room, 2.6, c, 14)
	ledge(m, 0, 26, 0, 12, 2.5, 0.75, band, 0.2)
	bx(m, 0, 26, 0, 12, 3.2, 5.1, c, 14)
	ledge(m, 0, 26, 0, 12, 5.0, 0.2, band, 0.06)
	mass(m, 0, 26, 0, 12, 5.2, 7.2, c, 14, Color("7a7e7c"), band)
	for y: float in [3.6, 5.5]:
		wins(m, 0.4, 25.6, 12.0, 13, y, 1.1, 1.05)
		wins(m, 0.4, 11.6, 26.0, 6, y, 1.1, 1.05, true)
	wins(m, 14.4, 20.0, 12.07, 3, 1.0, 1.1, 1.1)
	wins(m, 0.4, 11.6, 26.07, 5, 1.0, 1.1, 1.1, true)
	bay(m, 21.2, 25.0, 12.07, 2.3, Color("c8ccc4"))
	# somewhere dry to be dropped off
	bx(m, 5.5, 14.5, 12.0, 15.0, 2.75, 3.05, band, 13)
	bx(m, 5.4, 14.6, 14.9, 15.1, 2.65, 3.2, Color("f0ece0"))
	words(m, "HOSPITAL", 10.0, 2.93, 15.12, 0.42, Color("2a6a70"))
	for x: float in [5.9, 14.1]: post(m, x, 14.6, 0, 2.75, 0.13, Color("e0e0d8"))
	# the big one, so that it can be found
	m.loose = true
	for x: float in [3.0, 5.0]: bx(m, x - 0.06, x + 0.06, 10.4, 10.52, 7.2, 8.0, STEEL)
	bx(m, 2.7, 5.3, 10.3, 10.55, 7.9, 10.0, Color("2a5a9a"))
	words(m, "H", 4.0, 8.95, 10.57, 2.0, Color("f4f0e4"))
	m.loose = false
	vents(m, 7.25, [[10.0, 3.0], [14.0, 6.0], [20.0, 3.0]])
	m.loose = true
	m.at().cyl(v(21.5, 7.25, 8.0) + O, 2.2, 2.2, 0.12, Color("6a6e70"), 13, 0, 20)
	for q: Array in [[20.6, 20.85, 7.0, 9.0], [22.15, 22.4, 7.0, 9.0], [20.85, 22.15, 7.9, 8.1]]: bx(m, q[0], q[1], q[2], q[3], 7.36, 7.4, Color("e8d050"))
	m.loose = false


static func bus(m: Kit.Mesher) -> void:
	var c := Color("d8ccb0")
	var red := Color("b04a3a")
	round_room(m, 22, 9, CvTown.INFO.bus.room, 2.6, c, 14)
	ledge(m, 0, 22, 0, 9, 2.5, 0.75, c.lightened(0.08), 0.24)
	for y: float in [2.62, 2.88]: ledge(m, 0, 22, 0, 9, y, 0.1, red, 0.27)
	m.loose = true
	mass(m, 2.4, 16.0, 0.6, 7.4, 3.2, 4.4, c, 14, Color("6e6a64"), red)
	wins(m, 3.0, 15.4, 7.4, 7, 3.45, 1.3, 0.55)
	wins(m, 1.0, 6.8, 16.0, 3, 3.45, 1.3, 0.55, true)
	m.loose = false
	bx(m, 0, 22, 0, 9, 3.2, 3.27, Color("6e6a64"), 13)
	wins(m, 18.4, 21.6, 9.07, 2, 1.0, 1.0, 1.1)
	wins(m, 0.8, 8.2, 22.07, 4, 1.0, 1.1, 1.1, true)
	# a fin, for no reason
	bx(m, 16.4, 18.0, 5.4, 9.5, 0, 8.0, red, 14)
	m.loose = true
	for i in 3: bx(m, 16.25 - i * 0.02, 16.42, 5.2, 9.62, 3.6 + i * 1.6, 3.72 + i * 1.6, c.lightened(0.1))
	m.loose = false
	words(m, "B\nU\nS", 17.2, 5.9, 9.52, 1.25, Color("fff0c8"))
	words(m, "BUS", 18.03, 6.6, 7.45, 1.3, Color("fff0c8"), true)
	m.loose = true # a roof over nobody
	bx(m, 22.0, 32.0, 1.6, 4.0, 3.0, 3.2, c.lightened(0.08), 13)
	bx(m, 22.0, 32.1, 3.95, 4.1, 2.94, 3.28, red)
	for x: float in [25.0, 31.4]: post(m, x, 2.8, 0, 3.0, 0.12, Color("e0dcd0"))
	m.loose = false


static func rec(m: Kit.Mesher) -> void:
	var c := Color("b8885c")
	round_room(m, 22, 10, CvTown.INFO.rec.room, 2.6, c, 2)
	ledge(m, 0, 12, 0, 10, 2.5, 0.75, Color("d8d0bc"))
	bx(m, 0.1, 11.9, 0.1, 9.9, 3.2, 3.3, Color("6a645c"), 13)
	# the gym, under half a barrel
	bx(m, 12.0, 22.07, -0.07, 10.07, 0, 3.6, c, 2)
	var n := 12
	for i in n:
		var a := PI * i / n
		var b := PI * (i + 1) / n
		var p := func(q: float, z: float) -> Vector3: return v(17.0 - cos(q) * 5.25, 3.5 + sin(q) * 2.6, z) + O
		m.at().quad(p.call(a, 10.3), p.call(b, 10.3), p.call(b, -0.3), p.call(a, -0.3), Color("5a7a80"), 10)
		for z: float in [10.05]: m.tri(p.call(a, z), p.call(b, z), v(17.0, 3.5, z) + O, Vector3.BACK, Vector3.BACK, Vector3.BACK, Color("d8c8a0"), Vector2(cos(a) * 5, 0), Vector2(cos(b) * 5, 0), Vector2.ZERO, Vector2(13, 0))
		m.bar(p.call(a, 10.3), p.call(b, 10.3), 0.1, Color("d8d0bc"), 0, 0, 5)
	words(m, "THE REC", 17.0, 4.5, 10.12, 0.95, Color("8a3a2a"))
	wins(m, 0.8, 9.2, 22.07, 4, 2.2, 1.3, 0.9, true)
	# somebody was let loose with some paint
	for i in 6:
		var x := 13.1 + i * 1.45
		var k: Color = [Color("d86a4a"), Color("e8b84a"), Color("5a9a6a"), Color("4a8ab0"), Color("9a6ab0"), Color("d87a9a")][i]
		bx(m, x - 0.26, x + 0.26, 10.05, 10.12, 0.95, 1.8, k)
		m.at().ball(v(x, 2.08, 10.08) + O, v(0.24, 0.24, 0.05), [Color("ecc4aa"), Color("8a5a40"), Color("c89070")][i % 3])
		for s: float in [-1.0, 1.0]:
			m.bar(v(x + s * 0.24, 1.65, 10.1) + O, v(x + s * 0.68, 1.9, 10.1) + O, 0.06, k, 0, 0, 5)
			bx(m, x + s * 0.14 - 0.09, x + s * 0.14 + 0.09, 10.05, 10.12, 0.35, 0.95, DARK)


static func old(m: Kit.Mesher) -> void: # the senior center. The walls and the roof are place.gd's
	m.loose = true
	m.at(v(9.0, 3.5, 4.0) + O).cyl(v(0, 0.3, 0), 0.05, 0.05, 1.7, STEEL).at()
	bx(m, 8.4, 9.6, 3.98, 4.03, 5.1, 5.25, BRASS)
	m.loose = false


static func water_works(m: Kit.Mesher) -> void:
	var c := Color("9aa8a4")
	mass(m, 0, 9, 0, 7, 0, 3.8, c, 2, Color("5a6664"))
	wins(m, 0.6, 4.6, 7.0, 2, 1.3, 1.1, 1.3)
	wins(m, 0.6, 6.4, 9.0, 3, 1.3, 1.1, 1.3, true)
	doors(m, 6.8, 7.0, 2.1, Color("3a5a6a"))
	bx(m, 0.7, 8.3, 7.02, 7.12, 2.75, 3.4, Color("2a5a7a"))
	words(m, "WATER WORKS", 4.5, 3.06, 7.14, 0.42, Color("e8f0e8"))
	vents(m, 3.85, [[2.0, 2.0], [5.0, 3.0]])
	m.yard = true
	for q: Array in [[15.0, 5.0, 4.2], [25.0, 5.0, 4.2]]: # going round, very slowly
		var at := v(q[0], 0, q[1]) + O
		m.at().cyl(at, q[2], q[2], 1.3, Color("a8a8a0"), 13, 0, 28)
		m.cyl(at + v(0, 1.3, 0), q[2] - 0.3, q[2] - 0.3, 0.03, Color("5a94a4"), 19, 0, 28)
		for i in 28: m.bar(at + v(cos(TAU * i / 28), 0, sin(TAU * i / 28)) * q[2] + v(0, 1.33, 0), at + v(cos(TAU * (i + 1) / 28), 0, sin(TAU * (i + 1) / 28)) * q[2] + v(0, 1.33, 0), 0.14, Color("b8b8ae"), 0, 0, 5)
		m.cyl(at, 0.5, 0.5, 2.1, Color("8a928e"), 13, 0, 12)
		m.at(at + v(0, 1.9, 0), v(0, 35 if q[0] < 20 else -20, 0)).box(v(q[2] / 2, 0, 0), v(q[2], 0.1, 0.7), STEEL, 10).box(v(q[2] / 2, 0.75, 0.33), v(q[2], 0.05, 0.05), Color("e8c84a")).box(v(q[2] / 2, 0.75, -0.33), v(q[2], 0.05, 0.05), Color("e8c84a"))
		for i in 5: m.box(v(0.4 + i * 0.85, 0.38, 0.33), v(0.04, 0.75, 0.04), Color("e8c84a"))
		m.at()
	for z: float in [3.2, 4.2]: # all of it comes through here
		m.bar(v(9.0, 0.8, z) + O, v(11.0, 0.8, z) + O, 0.32, Color("3a7ab0"), 0, 0, 10)
		m.at(v(9.9, 0.8, z) + O, v(0, 0, 90)).cyl(v(0, -0.08, 0), 0.42, 0.42, 0.16, Color("2a5a8a"), 0, 0, 12).at()
	m.bar(v(19.0, 0.6, 5.0) + O, v(21.0, 0.6, 5.0) + O, 0.3, Color("3a7ab0"), 0, 0, 10)
	m.yard = false


static func power(m: Kit.Mesher) -> void:
	var c := Color("8a5a4c")
	mass(m, 0, 16, 2, 10, 0, 6.0, c, 2, Color("4a4644"), c.darkened(0.25))
	for i in 5: bx(m, 0.1 + i * 3.85, 0.5 + i * 3.85, 9.95, 10.2, 0, 6.0, c.darkened(0.12), 2)
	wins(m, 0.6, 15.6, 10.0, 4, 2.2, 1.9, 2.9, false, Color("3a3a3c"), 3)
	wins(m, 2.4, 9.6, 16.0, 2, 2.2, 1.9, 2.9, true, Color("3a3a3c"), 3)
	bx(m, 1.2, 14.8, 10.02, 10.26, 5.3, 5.95, Color("26303a"))
	words(m, "POWER & LIGHT", 8.0, 5.6, 10.28, 0.56, Color("ffd87a"))
	m.loose = true
	for i in 3: # three chimneys, one of them only for show
		var x := 3.0 + i * 5.0
		m.at().cyl(v(x, 5.8, 4.4) + O, 0.95, 0.68, 7.4, Color("9a6a58"), 2, 0, 16)
		for y: float in [11.4, 12.3]: m.cyl(v(x, y, 4.4) + O, 0.78, 0.76, 0.45, Color("e8e0d0"), 0, 0, 16)
		m.cyl(v(x, 13.2, 4.4) + O, 0.78, 0.78, 0.14, DARK, 0, 0, 16)
		m.ball(v(x, 13.45, 4.4) + O, v(0.1, 0.1, 0.1), Color("ff3a2a"), 0, 3.0, 5, 8)
	m.loose = false
	m.yard = true
	for i in 3: # and what comes out
		var x := 19.6 + i * 3.4
		bx(m, x - 1.0, x + 1.0, 3.6, 5.4, 0.1, 2.0, Color("7a8a80"), 10)
		for k in 5: bx(m, x - 1.12, x + 1.12, 3.8 + k * 0.34, 3.88 + k * 0.34, 0.4, 1.8, Color("6a7a70"))
		for k: float in [-0.6, 0.0, 0.6]:
			for j in 3: m.at().cyl(v(x + k, 2.0 + j * 0.26, 4.5) + O, 0.15, 0.1, 0.22, Color("7a4a3a"), 0, 0, 8)
			m.bar(v(x + k, 2.8, 4.5) + O, v(x + k, 4.6, 8.2) + O, 0.018, DARK, 0, 0, 3)
	for x: float in [18.2, 28.2]:
		for q: Array in [[-0.5, 0.5], [0.5, 0.5], [-0.5, -0.5], [0.5, -0.5]]: m.at().bar(v(x + q[0], 0, 8.2 + q[1]) + O, v(x + q[0] * 0.3, 6.6, 8.2 + q[1] * 0.3) + O, 0.05, STEEL, 0, 0, 4)
		for y in 5: m.bar(v(x - 0.45 + y * 0.05, y * 1.2, 8.6 - y * 0.05) + O, v(x + 0.4 - y * 0.05, y * 1.2 + 1.2, 8.6 - y * 0.07) + O, 0.03, STEEL, 0, 0, 3)
	for y: float in [4.6, 6.0]: m.at().bar(v(17.4, y, 8.2) + O, v(29.0, y, 8.2) + O, 0.07, STEEL, 0, 0, 5)
	m.yard = false


# ---------------------------------------------------------------- the schools

static func elem(m: Kit.Mesher) -> void:
	var c := Color("b0604a")
	mass(m, 0, 11.5, 0, 9, 0, 3.7, c, 2, Color("6a6058"))
	mass(m, 20.5, 32, 0, 9, 0, 3.7, c, 2, Color("6a6058"))
	mass(m, 11.5, 20.5, 0, 9.8, 0, 5.4, c.lightened(0.04), 2, Color("6a6058"))
	for x: float in [0.0, 20.5]:
		wins(m, x + 0.4, x + 11.1, 9.0, 5, 1.0, 1.6, 1.6, false, TRIM, 2)
		for i in 5: # what they've made this week: suns, mostly
			var at := x + 0.4 + 10.7 * (i + 0.5) / 5
			for k in 3: bx(m, at - 0.62 + k * 0.45, at - 0.3 + k * 0.45, 9.05, 9.085, 1.1 + ((i + k) % 2) * 0.12, 1.42 + ((i + k) % 2) * 0.12, [Color("f0d050"), Color("e87a6a"), Color("7ac0e0"), Color("8ad07a")][(i * 2 + k) % 4])
	wins(m, 0.5, 8.5, 32.0, 4, 1.0, 1.5, 1.6, true, TRIM, 2)
	wins(m, 12.0, 20.0, 9.8, 4, 3.3, 1.0, 1.2)
	doors(m, 16.0, 9.8, 2.2, Color("3a6a9a"), true)
	bx(m, 13.9, 18.1, 9.8, 11.2, 2.5, 2.7, Color("3a6a9a"))
	bx(m, 11.8, 20.2, 9.82, 9.95, 4.75, 5.4, Color("e8dcc0"))
	words(m, "ELEMENTARY", 16.0, 5.06, 9.97, 0.58, Color("8a3a2a"))
	m.loose = true
	bx(m, 14.9, 17.1, 3.6, 5.8, 5.4, 6.6, Color("e8e0d0"), 9) # the bell
	for q: Array in [[15.05, 3.75], [16.95, 3.75], [15.05, 5.65], [16.95, 5.65]]: bx(m, q[0] - 0.1, q[0] + 0.1, q[1] - 0.1, q[1] + 0.1, 6.6, 7.7, Color("e8e0d0"))
	m.at().cyl(v(16, 6.85, 4.7) + O, 0.42, 0.2, 0.6, BRASS, 0, 0.05, 12)
	m.at(v(16, 7.7, 4.7) + O, v(0, 45, 0)).cyl(v(0, 0, 0), 1.9, 0.03, 1.4, Color("4a5a60"), 3, 0, 4).at()
	m.loose = false


static func mid(m: Kit.Mesher) -> void:
	var c := Color("bcb08e")
	mass(m, 0, 26, 0, 10, 0, 5.8, c, 14, Color("6e6a60"), Color("7a6a4a"))
	ledge(m, 0, 26, 0, 10, 2.85, 0.3, Color("7a6a4a"), 0.08)
	for y: float in [1.0, 3.7]: # one long window, with the blinds all at different heights
		for q: Array in [[0.6, 10.2]] + ([[15.8, 25.4]] if y < 2 else [[10.6, 25.4]]):
			wins(m, q[0], q[1], 10.0, roundi((q[1] - q[0]) / 1.6), y, 1.45, 1.4, false, Color("5a5648"))
	wins(m, 0.4, 9.6, 26.0, 5, 1.0, 1.5, 1.4, true, Color("5a5648"))
	wins(m, 0.4, 9.6, 26.0, 5, 3.7, 1.5, 1.4, true, Color("5a5648"))
	doors(m, 13.0, 10.0, 2.2, Color("8a4a2a"), true)
	bx(m, 10.6, 15.4, 10.0, 14.0, 2.6, 2.82, Color("8a4a2a"), 13)
	for x: float in [10.9, 15.1]: post(m, x, 13.7, 0, 2.6, 0.1, Color("c8c0a8"))
	bx(m, 17.0, 25.6, 10.02, 10.1, 5.16, 5.8, Color("8a4a2a"))
	words(m, "CRUMBLE MIDDLE", 21.3, 5.46, 10.14, 0.46, Color("fff0d0"))
	vents(m, 5.85, [[5.0, 3.0], [12.0, 5.0], [18.0, 3.0]])


static func high(m: Kit.Mesher) -> void:
	var c := Color("8c4a40")
	mass(m, 0, 24, 0, 11, 0, 6.0, c, 2, Color("5a5450"))
	ledge(m, 0, 24, 0, 11, 2.9, 0.22, TRIM, 0.08)
	mass(m, 24, 38, 0, 12, 0, 6.8, Color("a87a5c"), 2, Color("5a5450"), Color("d0a848")) # the gym
	for y: float in [1.0, 3.7]:
		for x: float in [0.4, 15.4]: wins(m, x, x + 8.2, 11.0, 4, y, 1.4, 1.5, false, TRIM, 2)
	bx(m, 8.8, 15.2, 10.9, 11.4, 0, 6.5, STONE, 13)
	wins(m, 9.0, 15.0, 11.4, 3, 3.7, 1.2, 1.5)
	doors(m, 12.0, 11.4, 2.3, Color("5a2a26"))
	m.at().bar(v(11.5, 1.12, 11.62) + O, v(12.5, 1.12, 11.62) + O, 0.05, STEEL.lightened(0.2)).ball(v(12.0, 0.98, 11.66) + O, v(0.12, 0.14, 0.06), BRASS) # a chain on it
	bx(m, 8.6, 15.4, 11.0, 11.5, 5.55, 6.7, STONE.lightened(0.06), 13)
	words(m, "HIGH SCHOOL", 12.0, 6.12, 11.52, 0.62, Color("5a2a26"))
	# on the end of the gym, as big as it goes
	bx(m, 25.4, 36.6, 12.0, 12.05, 1.2, 5.4, Color("d8b04a"))
	var sp := Color("f4ecd8")
	m.ball(v(28.3, 3.4, 12.06) + O, v(1.0, 1.35, 0.1), sp).bar(v(28.3, 2.2, 12.06) + O, v(28.3, 1.45, 12.06) + O, 0.12, sp, 0, 0, 6)
	for s: float in [-1.0, 1.0]:
		m.ball(v(28.3 + s * 0.34, 3.65, 12.16) + O, v(0.13, 0.2, 0.04), DARK).bar(v(28.3 + s * 0.6, 4.12, 12.18) + O, v(28.3 + s * 0.16, 3.92, 12.18) + O, 0.05, DARK, 0, 0, 4)
		m.ball(v(28.3 + s * 1.25, 2.7, 12.08) + O, v(0.32, 0.32, 0.12), sp).bar(v(28.3 + s * 0.8, 3.0, 12.06) + O, v(28.3 + s * 1.25, 2.7, 12.06) + O, 0.09, sp, 0, 0, 5)
	bx(m, 27.9, 28.7, 12.1, 12.18, 3.0, 3.1, DARK)
	words(m, "GO\nSPOONS", 32.9, 3.35, 12.08, 1.25, Color("7a2a22"))
	vents(m, 6.05, [[4.0, 3.0], [18.0, 5.0]])
	vents(m, 6.85, [[28.0, 4.0], [33.0, 4.0]])


static func pre(m: Kit.Mesher) -> void:
	var c := Color("e0b85a")
	bx(m, 0, 11, 0, 8, 0, 2.7, c, 9)
	bx(m, -0.08, 11.08, -0.08, 8.08, 0, 0.35, Color("5a8ab0"), 13)
	m.at(v(5.5, 2.75, 4.0) + O)
	HsParts.hip(m, 12.0, 9.0, 2.3, Color("b85a4a"))
	doors(m, 5.5, 8.0, 2.0, Color("4a8a6a"), true)
	for q: Array in [[1.6, Color("d86a5a")], [3.3, Color("5a9ac0")], [7.7, Color("8a6ab0")], [9.4, Color("5aa06a")]]:
		m.at(v(q[0], 1.45, 8.0) + O, v(90, 0, 0)).cyl(v(0, 0, 0), 0.68, 0.68, 0.08, q[1], 0, 0, 18).cyl(v(0, 0.02, 0), 0.52, 0.52, 0.1, PANE, 0, 0.12, 18).at()
		bx(m, q[0] - 0.52, q[0] + 0.52, 8.1, 8.14, 1.43, 1.48, q[1])
	wins(m, 0.8, 7.2, 11.0, 3, 1.0, 1.1, 1.0, true, Color("d86a5a"))
	# seven stars, and one that somebody added
	var up := v(3.4, 3.0, 8.75) + O
	bx(m, 2.4, 8.6, 8.55, 8.7, 2.8, 4.5, Color("23305a"))
	for q: Array in [[0.0, 0.95], [0.75, 1.2], [1.4, 1.0], [2.05, 0.85], [2.15, 0.25], [3.2, 0.2], [3.4, 0.85], [4.6, 1.1]]: m.at().ball(up + v(q[0], q[1], 0), v(0.11, 0.11, 0.05), Color("ffe88a"), 0, 0.6, 5, 8)
	bx(m, 3.2, 7.8, 8.6, 8.8, 2.34, 2.84, Color("f0e8d0"))
	words(m, "LITTLE DIPPERS", 5.5, 2.57, 8.83, 0.42, Color("1c2650"))


# ---------------------------------------------------------------- smaller things

static func small(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	m.size = Vector3.ZERO
	match kind:
		"cv_spot": pass # somewhere to stand, and nothing to see
		"cv_flag":
			m.size = v(0.4, 7.0, 0.4)
			m.cyl(v(0, 0, 0), 0.32, 0.26, 0.4, STONE, 13).bar(v(0, 0.3, 0), v(0, 7.0, 0), 0.05, STEEL.lightened(0.2)).ball(v(0, 7.05, 0), v(0.11, 0.11, 0.11), BRASS)
			var c := Color(o.get("c", "3a6a8a"))
			for i in 4: # there's always a bit of a wind
				var a := v(0.05 + i * 0.5, 0, sin(i * 1.3) * 0.12)
				var b := v(0.55 + i * 0.5, 0, sin((i + 1) * 1.3) * 0.12)
				for y: Array in [[5.6, 6.8, c]]:
					m.quad(a + v(0, y[0], 0), b + v(0, y[0], 0), b + v(0, y[1], 0), a + v(0, y[1], 0), y[2], 15)
					m.quad(b + v(0, y[0], -0.01), a + v(0, y[0], -0.01), a + v(0, y[1], -0.01), b + v(0, y[1], -0.01), y[2], 15)
			m.ball(v(1.0, 6.2, 0.1), v(0.3, 0.24, 0.05), Color("e8c890"))
		"cv_tower": # a ball on a stick. The one in the old town's got legs
			m.size = v(2.6, 9.0, 2.6)
			var pale := Color("b8ccd0")
			m.cyl(v(0, 0, 0), 1.3, 0.7, 1.4, pale, 10, 0, 14).cyl(v(0, 1.4, 0), 0.7, 0.6, 5.2, pale, 10, 0, 14).cyl(v(0, 6.2, 0), 0.6, 2.0, 1.3, pale, 0, 0, 18)
			m.ball(v(0, 8.3, 0), v(2.7, 1.7, 2.7), pale, 10, 0, 12, 24).cyl(v(0, 8.2, 0), 2.74, 2.74, 0.28, Color("4a7a94"), 0, 0, 24)
			m.box(v(0, 1.0, 1.12), v(0.8, 1.9, 0.2), Color("4a6a7a"), 1)
			m.say(v(0, 8.98, 2.58), v(-16, 0, 0), "SPARE", 0.62, Color("a84a3a"), "title")
			m.ball(v(0, 10.1, 0), v(0.12, 0.12, 0.12), Color("ff3a2a"), 0, 3.0)
		"cv_fence":
			var n: float = o.n
			m.size = v(n, 1.9, 0.2)
			var c := Color(o.get("c", "8c9296"))
			var posts := maxi(1, roundi(n / 2.5))
			for i in posts + 1: m.bar(v(-n / 2 + n * i / posts, 0, 0), v(-n / 2 + n * i / posts, 1.9, 0), 0.04, c, 0, 0, 5)
			for y: float in [0.1, 1.86]: m.bar(v(-n / 2, y, 0), v(n / 2, y, 0), 0.025, c, 0, 0, 4)
			for i in int(n / 0.42):
				var x := -n / 2 + i * 0.42
				var to := minf(x + 0.6, n / 2)
				m.quad(v(x, 0.1, 0), v(x + 0.02, 0.1, 0), v(to + 0.02, 1.86, 0), v(to, 1.86, 0), c).quad(v(to, 0.1, 0.01), v(to + 0.02, 0.1, 0.01), v(x + 0.02, 1.86, 0.01), v(x, 1.86, 0.01), c)
			if o.get("sharp", 0):
				for i in int(n / 0.3): m.bar(v(-n / 2 + i * 0.3, 1.95, -0.08), v(-n / 2 + i * 0.3 + 0.28, 2.12, 0.08), 0.014, c.lightened(0.1), 0, 0, 3)
		"cv_fountain":
			m.size = v(4.0, 1.6, 4.0)
			m.cyl(v(0, 0, 0), 2.1, 2.0, 0.5, STONE, 13, 0, 20).cyl(v(0, 0.5, 0), 1.75, 1.75, 0.02, Color("6aa4b4"), 19, 0, 20)
			for i in 20: m.bar(v(cos(TAU * i / 20) * 1.95, 0.52, sin(TAU * i / 20) * 1.95), v(cos(TAU * (i + 1) / 20) * 1.95, 0.52, sin(TAU * (i + 1) / 20) * 1.95), 0.13, STONE.lightened(0.06), 0, 0, 5)
			m.cyl(v(0, 0.4, 0), 0.3, 0.2, 1.0, STONE, 13).cyl(v(0, 1.35, 0), 0.25, 0.95, 0.28, STONE.lightened(0.05), 13, 0, 14).cyl(v(0, 1.62, 0), 0.82, 0.82, 0.02, Color("8ac0cc"), 19, 0, 14)
			m.soft(v(0, 1.85, 0), v(0.75, 0.5, 0.75), 0.2, Color("d8a860")).ball(v(0, 2.12, 0), v(0.12, 0.12, 0.12), Color("a83a30")) # it's a pudding
			for i in 8: m.bar(v(cos(TAU * i / 8) * 0.9, 1.6, sin(TAU * i / 8) * 0.9), v(cos(TAU * i / 8) * 1.2, 0.55, sin(TAU * i / 8) * 1.2), 0.035, Color("a8d4dc"), 0, 0.12, 4)
		"cv_ambulance":
			m.size = v(2.1, 2.4, 4.8)
			var w := Color("e8e6dc")
			m.soft(v(0, 1.45, -0.7), v(2.1, 1.9, 3.3), 0.1, w).soft(v(0, 1.0, 1.6), v(1.95, 1.0, 1.6), 0.16, w).soft(v(0, 1.7, 1.15), v(1.85, 0.8, 0.9), 0.14, w)
			m.box(v(0, 1.72, 1.58), v(1.6, 0.6, 0.08), Color("2a3a44")).box(v(0, 1.2, -0.7), v(2.13, 0.24, 3.2), Color("d06a3a"))
			for x: float in [-1.0, 1.0]:
				m.box(v(x * 0.94, 1.72, 1.15), v(0.04, 0.5, 0.6), Color("2a3a44"))
				m.ball(v(x * 0.6, 2.46, 0.6), v(0.2, 0.12, 0.14), Color("ff4a3a"), 0, 0.5).ball(v(x * 0.68, 0.98, 2.38), v(0.17, 0.17, 0.06), Color("fff0b8"), 0, 0.4)
				for z: float in [-1.4, 1.5]: m.at(v(x * 0.95, 0.42, z), v(0, 0, 90)).cyl(v(0, -0.13, 0), 0.42, 0.42, 0.26, DARK, 0, 0, 14).at()
			m.box(v(0, 0.5, 2.4), v(2.0, 0.18, 0.12), STEEL)
			m.say(v(1.06, 1.85, -0.7), v(0, 90, 0), "OW", 0.62, Color("d06a3a"))
		"cv_goal":
			var c := Color("e8c84a")
			m.size = v(0.4, 6, 0.4)
			m.bar(v(0, 0, 0), v(0, 2.6, 0), 0.12, c, 0, 0, 8).bar(v(0, 2.6, -2.6), v(0, 2.6, 2.6), 0.08, c, 0, 0, 6)
			for z: float in [-2.6, 2.6]: m.bar(v(0, 2.6, z), v(0, 6.2, z), 0.07, c, 0, 0, 6)
			m.cyl(v(0, 0, 0), 0.3, 0.3, 1.5, Color("3a5aa0"), 15)
		"cv_score":
			m.size = v(5.0, 5.0, 0.5)
			for x: float in [-2.0, 2.0]: m.box(v(x, 1.4, 0), v(0.22, 2.8, 0.22), STEEL)
			m.box(v(0, 3.6, 0), v(5.6, 2.4, 0.3), Color("1e3a30")).box(v(0, 4.95, 0.02), v(5.8, 0.7, 0.34), Color("d8b04a"))
			m.say(v(0, 4.94, 0.2), v(0, 0, 0), "SPOON STADIUM", 0.52, Color("7a2a22"), "title")
			m.say(v(-1.4, 4.2, 0.16), v(0, 0, 0), "SPOONS", 0.36, Color("f0ead8")).say(v(1.4, 4.2, 0.16), v(0, 0, 0), "THEM", 0.36, Color("f0ead8"))
			m.say(v(-1.4, 3.35, 0.16), v(0, 0, 0), "0", 1.0, Color("ff7a4a"), "pc").say(v(1.4, 3.35, 0.16), v(0, 0, 0), "61", 1.0, Color("ff7a4a"), "pc")
		"cv_mast":
			m.size = v(0.4, 9, 0.4)
			m.bar(v(0, 0, 0), v(0, 9.0, 0), 0.13, STEEL, 0, 0, 8, 0.08).box(v(0, 9.1, 0), v(2.2, 0.12, 0.12), STEEL)
			for i in 4: m.at(v(-0.84 + i * 0.56, 9.35, 0.1), v(35, 0, 0)).box(v(0, 0, 0), v(0.44, 0.4, 0.2), DARK).box(v(0, 0, 0.11), v(0.36, 0.32, 0.02), Color("fff4d0"), 0, 0.7).at()
		"cv_pitch": # all the paint on the field, from its north west corner
			var white := Color("e8ecd8")
			for i in 11: m.box(v(8.0 + i * 4, 0.006, 12.0), v(0.14, 0.012, 14.0), white)
			for z: float in [5.0, 19.0]: m.box(v(28.0, 0.008, z), v(48.0, 0.016, 0.18), white)
			for x: float in [4.0, 52.0]: m.box(v(x, 0.006, 12.0), v(0.18, 0.012, 14.0), white)
			for i in 9: m.at(v(12.0 + i * 4, 0.03, 16.9), v(-90, 0, 0)).say(Vector3.ZERO, Vector3.ZERO, str(50 - absi(i - 4) * 10), 1.6, white, "title")
			m.at()
			m.size = Vector3.ZERO
		"cv_court": # a playground's, half worn off
			for i in 8: m.box(v(i, 0.006, 0.6 if i % 3 else 0.0), v(0.9, 0.012, 0.08), Color("e8d86a"))
			m.size = Vector3.ZERO
		"cv_diamond": # where they play kickball
			for q: Array in [[0.0, 3.6], [3.6, 0.0], [0.0, -3.6], [-3.6, 0.0]]: m.at(v(q[0], 0, q[1]), v(0, 45, 0)).box(v(0, 0.03, 0), v(0.5, 0.06, 0.5), Color("e8e4d8"))
			for a: float in [45.0, -45.0]: m.at(v(3.6 if a > 0 else -3.6, 0, 0), v(0, a, 0)).box(v(0, 0.006, 0), v(7.0, 0.012, 0.1), Color("e8ecd8"))
			m.at()
			m.size = Vector3.ZERO
		"cv_letters": # the sort with letters that come off
			m.size = v(3.0, 2.3, 0.4)
			m.box(v(0, 0.35, 0), v(3.0, 0.7, 0.4), Color("8a4a40"), 2).box(v(0, 1.45, 0), v(3.0, 1.5, 0.24), Color("3a3a40")).box(v(0, 1.45, 0.11), v(2.8, 1.3, 0.04), Color("f0ecdc"), 0, 0.12)
			m.say(v(0, 1.45, 0.14), v(0, 0, 0), o.t, o.get("px", 0.4), Color("26242a"), "title")
		"cv_dark": # a way through, with no light on
			m.box(v(0, 1.05, 0.03), v(1.3, 2.1, 0.04), Color("020203"))
			for s: float in [-1.0, 1.0]: m.box(v(s * 0.69, 1.08, 0.05), v(0.1, 2.16, 0.1), Color(o.get("c", "d8d0bc")))
			m.box(v(0, 2.18, 0.05), v(1.48, 0.1, 0.1), Color(o.get("c", "d8d0bc")))
			if o.has("t"): m.box(v(0, 1.94, 0.09), v(1.1, 0.26, 0.03), Color("26303a")).say(v(0, 1.94, 0.11), v(0, 0, 0), o.t, 0.17, Color("f0ead8"))
		"cv_glass": # a counter, with somebody behind it and a hole to talk through
			var w: float = o.get("w", 3.0)
			m.size = v(w, 2.2, 0.5)
			m.box(v(0, 0.5, 0), v(w, 1.0, 0.5), Color(o.get("c", "6a4a34")), 17).box(v(0, 1.02, 0.02), v(w + 0.06, 0.06, 0.62), Color("c8bfa8"), 14)
			for i in int(w) + 1: m.box(v(-w / 2 + i * w / int(w), 1.55, 0), v(0.06, 1.0, 0.06), BRASS.darkened(0.2))
			m.box(v(0, 2.08, 0), v(w, 0.1, 0.1), BRASS.darkened(0.2))
		"cv_wall": # a machine for taking a number from
			m.size = v(0.35, 1.3, 0.35)
			m.bar(v(0, 0, 0), v(0, 1.0, 0), 0.04, STEEL).cyl(v(0, 0, 0), 0.2, 0.18, 0.05, STEEL).soft(v(0, 1.15, 0), v(0.34, 0.36, 0.26), 0.1, Color("c84a42")).box(v(0, 1.02, 0.14), v(0.13, 0.12, 0.02), Color("f0ead8"))
		"cv_cards": # a hand of something
			m.size = v(1.2, 0.8, 1.2)
			m.cyl(v(0, 0.7, 0), 0.62, 0.62, 0.05, Color("3a6a4a"), 15, 0, 16).cyl(v(0, 0, 0), 0.3, 0.06, 0.7, Color("5a4030"))
			for i in 7: m.at(v(sin(i * 2.1) * 0.36, 0.735 + i * 0.002, cos(i * 1.7) * 0.32), v(0, i * 51.0, 0)).box(v(0, 0, 0), v(0.13, 0.008, 0.19), Color("f0ecdc") if i % 3 else Color("a83a40")).at()
		"cv_rocker":
			m.size = v(0.7, 1.1, 0.8)
			var c := Color(o.get("c", "e0d8c4"))
			for x: float in [-0.28, 0.28]:
				for i in 6: m.bar(v(x, 0.03 + pow((i - 3) / 3.0, 2) * 0.1, -0.45 + i * 0.16), v(x, 0.03 + pow((i - 2) / 3.0, 2) * 0.1, -0.29 + i * 0.16), 0.03, c, 0, 0, 4)
				m.bar(v(x, 0.05, 0.25), v(x, 0.7, 0.25), 0.03, c, 0, 0, 5).bar(v(x, 0.7, 0.28), v(x, 0.7, -0.25), 0.035, c, 0, 0, 5).bar(v(x, 0.05, -0.2), v(x, 1.15, -0.34), 0.03, c, 0, 0, 5)
			m.box(v(0, 0.42, 0.03), v(0.56, 0.05, 0.56), c, 1)
			for i in 4: m.bar(v(-0.18 + i * 0.12, 0.45, -0.24), v(-0.18 + i * 0.12, 1.08, -0.33), 0.018, c, 0, 0, 4)
		_: return false
	return true


static var _where := {} # the windows of each
## A whole building, or only its windows with the light on: `lit` is which of them.
static func build(id: String, m: Kit.Mesher, lit := false) -> void:
	var f := {"hall": hall, "court": court, "fire": fire, "hosp": hosp, "bus": bus, "rec": rec, "old": old, "water": water_works, "power": power, "elem": elem, "mid": mid, "high": high, "pre": pre}
	m.size = Vector3.ZERO
	if not lit or not _where.has(id):
		_panes = []
		(f[id] as Callable).call(Kit.Mesher.new() if lit else m)
		_where[id] = _panes
	if not lit:
		m.at()
		m.size = Vector3.ZERO
		return
	var n := 0
	for q: Array in _where[id]:
		n += 1
		if id == "high":
			if n != 3: continue # it's shut. There's just the one
		elif (n * 7 + id.length() * 3) % (2 if id in ["hosp", "power"] else 5) != 0: continue # nearly everybody's gone home
		if q[0]: chip(m, q[3] + 0.06, q[3] + 0.082, q[1] - q[4] / 2 + 0.04, q[1] + q[4] / 2 - 0.04, q[2] + 0.04, q[2] + q[5] - 0.04, Color("ffd890"), 0, 0.9)
		else: chip(m, q[1] - q[4] / 2 + 0.04, q[1] + q[4] / 2 - 0.04, q[3] + 0.06, q[3] + 0.082, q[2] + 0.04, q[2] + q[5] - 0.04, Color("ffd890"), 0, 0.9)
	m.at()
	m.size = Vector3.ZERO
