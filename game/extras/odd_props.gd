class_name OddProps
extends RefCounted
## His card, and everything that gets shifted and packed. (odd.gd, odd_games.gd)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("od_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	match kind:
		"od_board":
			m.size = v.call(0.9, 1.5, 0.3)
			for x: float in [-0.4, 0.4]: m.bar(v.call(x, 0, 0), v.call(x, 1.62, 0), 0.035, Color("6a4a34"))
			m.box(v.call(0, 1.14, 0), v.call(1.0, 0.86, 0.06), Color("a88a60"), 1).box(v.call(0, 1.36, 0.04), v.call(0.66, 0.32, 0.02), Color("fff6c8"), 0, 0.25)
			m.say(v.call(0, 1.41, 0.056), Vector3.ZERO, "ODD JOBS", 0.12, Color("8a2a2a")).say(v.call(0, 1.29, 0.056), Vector3.ZERO, "ODD IS FINE", 0.07, Color("2c2620"))
			for i in 3: m.at(v.call(-0.31 + i * 0.31, 0.94, 0.045), v.call(0, 0, i * 5 - 6)).box(Vector3.ZERO, v.call(0.24, 0.32, 0.01), [Color("f6f0dc"), Color("cfe4f0"), Color("e4f0c8")][i], 0, 0.2).box(v.call(0, 0.13, 0.01), v.call(0.03, 0.03, 0.02), Color("b8443a")).at()
		"od_rooms":
			var c := OddGames.Couch.C
			var p: Dictionary = OddGames.Couch.PLANS[o.plan]
			var free := func(x: int, y: int) -> bool: return p.rooms.any(func(r: Array) -> bool: return x >= r[0] and x < r[0] + r[2] and y >= r[1] and y < r[1] + r[3])
			var wall: Color = {"straight": Color("9a7050"), "ell": Color("7a9a80"), "ess": Color("b87a70"), "stairs": Color("a898b8"), "doors": Color("8a98a8"), "museum": Color("a89880"), "u": Color("a8a8a4"), "bath": Color("8ab0b8")}[o.plan]
			for y in 15:
				for x in 30:
					var at := Vector3((x + 0.5) * c, 0, (y + 0.5) * c)
					if free.call(x, y):
						var goal: bool = Rect2(p.to[0], p.to[1], p.to[2], p.to[3]).has_point(Vector2(x, y))
						m.box(at + Vector3(0, -0.05, 0), Vector3(c, 0.1, c), Color("8ac070") if goal else Color("a87c50") if o.plan != "bath" or x > 11 else Color("b88a60"), 5 if o.plan == "bath" and goal else 1, 0.25 if goal else 0.0)
					else:
						var near := false
						for i in 9: if free.call(x + i % 3 - 1, y + i / 3 - 1): near = true
						if near: m.box(at + Vector3(0, 0.45, 0), Vector3(c, 0.9, c), wall, 0).box(at + Vector3(0, 0.915, 0), Vector3(c, 0.03, c), wall.lightened(0.45))
		"od_couch":
			var col := Color(str(o.get("c", "7a5a8a")))
			m.soft(v.call(0, 0.0, 0.04), v.call(2.06, 0.34, 0.72), 0.08, col, 15).soft(v.call(0, 0.3, -0.29), v.call(2.06, 0.62, 0.22), 0.09, col.darkened(0.1), 15)
			for x: float in [-0.93, 0.93]: m.soft(v.call(x, 0.17, 0.04), v.call(0.22, 0.46, 0.72), 0.09, col.darkened(0.16), 15)
			for x: float in [-0.42, 0.42]: m.soft(v.call(x, 0.2, 0.08), v.call(0.8, 0.15, 0.56), 0.06, col.lightened(0.18), 15)
			m.at(v.call(0.6, 0.34, -0.06), v.call(-30, 20, 12)).soft(Vector3.ZERO, v.call(0.34, 0.3, 0.12), 0.05, Color("e8c860"), 15).at()
			for x: float in [-0.9, 0.9]: for z: float in [-0.28, 0.32]: m.box(v.call(x, -0.21, z), v.call(0.08, 0.1, 0.08), Color("3a2a20"))
		"od_plant":
			m.cyl(Vector3.ZERO, 0.17, 0.24, 0.34, Color("b8603a")).cyl(v.call(0, 0.33, 0), 0.21, 0.21, 0.02, Color("3a2a20"))
			for i in 8: m.bar(v.call(0, 0.34, 0), v.call(cos(i * 0.8) * 0.32, 0.72 + (i % 3) * 0.16, sin(i * 0.8) * 0.32), 0.05, Color("4a8a4a") if i % 2 else Color("3a7440"), 0, 0, 5, 0.015)
		"od_vase":
			var col := Color(str(o.get("c", "c84a5a")))
			m.cyl(Vector3.ZERO, 0.2, 0.2, 0.42, Color("e4dccc"), 0, 0, 10).cyl(v.call(0, 0.42, 0), 0.08, 0.17, 0.2, col).cyl(v.call(0, 0.62, 0), 0.17, 0.06, 0.18, col).cyl(v.call(0, 0.8, 0), 0.06, 0.1, 0.08, col.lightened(0.3)).cyl(v.call(0, 0.6, 0), 0.175, 0.175, 0.05, Color("f0e4c0"))
		"od_cat":
			m.cyl(Vector3.ZERO, 0.32, 0.32, 0.03, Color("c86a6a"), 15).soft(v.call(0, 0.13, 0), v.call(0.46, 0.22, 0.32), 0.12, Color("d88a40")).ball(v.call(0.2, 0.2, 0.1), v.call(0.11, 0.1, 0.1), Color("d88a40"))
			for z: float in [0.05, 0.16]: m.cyl(v.call(0.2, 0.27, z), 0.035, 0.0, 0.07, Color("b86a2a"))
			for i in 3: m.box(v.call(-0.12 + i * 0.1, 0.235, 0), v.call(0.035, 0.03, 0.26), Color("a85a20"))
			m.bar(v.call(-0.2, 0.1, 0.05), v.call(0.02, 0.08, 0.24), 0.04, Color("d88a40"))
		"od_table":
			m.cyl(v.call(0, 0.5, 0), 0.52, 0.52, 0.06, Color("8a5a38"), 1, 0, 18).cyl(Vector3.ZERO, 0.2, 0.08, 0.5, Color("6a4228"))
			m.cyl(v.call(0.1, 0.56, 0.1), 0.06, 0.07, 0.1, Color("f0ece0")).box(v.call(-0.16, 0.58, -0.05), v.call(0.26, 0.04, 0.2), Color("3a5a8a"))
		"od_lamp": m.cyl(Vector3.ZERO, 0.16, 0.14, 0.04, Color("3a3430")).bar(v.call(0, 0.04, 0), v.call(0, 0.95, 0), 0.025, Color("3a3430")).cyl(v.call(0, 0.9, 0), 0.21, 0.13, 0.26, Color("ffe0a0"), 0, 1.2).light(v.call(0, 1.1, 0), Color("ffd090"), 0.8, 2.5)
		"od_lawn":
			var w: float = o.wide
			var d: float = o.deep
			m.box(v.call(0, -0.12, 0), v.call(w + 0.1, 0.2, d + 0.1), Color("5a4a34")) # and a fence round it, or it'd never stop
			for z: float in [-d / 2 - 0.14, d / 2 + 0.14]:
				for y: float in ([0.24, 0.5] if z < 0 else [0.2]): m.box(v.call(0, y, z), v.call(w + 0.4, 0.07, 0.05), Color("f0ece0"))
				for i in int(w * 2) + 1: m.box(v.call(-w / 2 + i * 0.5, 0.32 if z < 0 else 0.15, z), v.call(0.14, 0.64 if z < 0 else 0.3, 0.05), Color("f8f4e8"))
			for x: float in [-w / 2 - 0.14, w / 2 + 0.14]: for i in int(d * 2) + 1: m.box(v.call(x, 0.26, -d / 2 + i * 0.5), v.call(0.05, 0.52, 0.14), Color("f8f4e8"))
		"od_grass":
			m.box(v.call(0, 0, 0), v.call(1, 0.06, 1), Color("4a7a3a"), 6)
			for i in 13:
				var q := Vector3(sin(i * 5.1 + int(o.n)) * 0.42, 0, cos(i * 3.7 + int(o.n) * 2) * 0.42)
				m.bar(q, q + v.call(sin(i * 2.0) * 0.1, 0.24 + (i % 4) * 0.05, cos(i * 1.7) * 0.06), 0.06, [Color("5c9a44"), Color("6cae4e"), Color("4c8a3c")][i % 3], 0, 0, 4, 0.01)
			if int(o.n) == 2: m.ball(v.call(0.1, 0.36, 0.1), v.call(0.06, 0.06, 0.06), Color("f4e060"))
		"od_cut": m.box(v.call(0, 0, 0), v.call(1, 0.06, 1), Color(str(o.c)), 6)
		"od_bed":
			m.box(v.call(0, 0.06, 0), v.call(0.94, 0.12, 0.94), Color("5a4030"))
			for i in 9: m.bar(v.call(-0.3 + (i % 3) * 0.3, 0.1, -0.3 + (i / 3) * 0.3), v.call(-0.3 + (i % 3) * 0.3, 0.34, -0.3 + (i / 3) * 0.3), 0.025, Color("4a8a3a")).ball(v.call(-0.3 + (i % 3) * 0.3, 0.4, -0.3 + (i / 3) * 0.3), v.call(0.1, 0.09, 0.1), [Color("e8587a"), Color("f0c040"), Color("e87a3a")][i % 3])
		"od_till": _till(m)
		"od_item": _item(m, o.k)
		_: return false
	return true


## The counter, the belt, and a paper bag with one side off so that he can see in.
static func _till(m: Kit.Mesher) -> void:
	var w := OddGames.Bag.W
	var h := OddGames.Bag.H
	var paper := Color("c8a070")
	m.box(Vector3(5.6, -1.1, 0.4), Vector3(30, 2.6, 5.0), Color("4a6a4a")).box(Vector3(5.6, 0.12, 0.4), Vector3(30, 0.2, 5.3), Color("d0c8b0"), 1)
	m.box(Vector3(w / 2.0, 0.28, 0), Vector3(w + 0.3, 0.12, 1.7), paper.darkened(0.2), 15)
	m.box(Vector3(w / 2.0, 0.3 + h / 2.0, -0.85), Vector3(w + 0.3, h, 0.08), paper.darkened(0.28), 15)
	for x: float in [-0.1, w + 0.1]: m.box(Vector3(x, 0.3 + h / 2.0, 0), Vector3(0.12, h, 1.7), paper, 15)
	for y in h: # where things would go
		for x in w: m.box(Vector3(x + 0.5, 0.35 + y + 0.5, -0.8), Vector3(0.08, 0.08, 0.02), paper.darkened(0.45))
	m.box(Vector3(11.6, 1.6, 0), Vector3(11.0, 0.7, 2.2), Color("5a6468")).box(Vector3(11.6, 2.0, 0), Vector3(11.0, 0.12, 1.9), Color("2a2c30")) # the belt
	for i in 10: m.box(Vector3(6.6 + i * 1.1, 2.07, 0), Vector3(0.06, 0.03, 1.9), Color("44484e"))
	m.box(Vector3(-3.0, 6.4, -3.0), Vector3(4.6, 1.3, 0.2), Color("2f5a3a")).say(Vector3(-3.0, 6.4, -2.88), Vector3.ZERO, "THANK YOU", 0.68, Color("f0e060"))


static func _item(m: Kit.Mesher, k: String) -> void:
	var q: Array = OddGames.Bag.THINGS[k]
	var s := Vector3(q[0] - 0.08, q[1] - 0.08, 1.0) # it fills its squares, near enough
	var x := s.x / 2.0
	var y := s.y / 2.0
	var z := 0.51
	match k:
		"eggs":
			m.box(Vector3(0, -0.18, 0), Vector3(s.x, 0.5, 1.0), Color("a8a098"), 15)
			for i in 4: m.ball(Vector3(-0.69 + i * 0.46, 0.14, 0.18), Vector3(0.2, 0.27, 0.2), Color("f4e4cc") if i % 2 else Color("e0b890"))
		"bread":
			m.soft(Vector3.ZERO, Vector3(s.x, s.y, 0.95), 0.3, Color("d09a58"), 15)
			for i in 5: m.box(Vector3(-1.0 + i * 0.5, 0.4, 0.1), Vector3(0.12, 0.09, 0.7), Color("e8c080"))
		"chips":
			m.soft(Vector3.ZERO, Vector3(s.x, s.y * 0.94, 0.9), 0.34, Color("e0a030")).box(Vector3(0, y - 0.04, 0), Vector3(s.x * 0.92, 0.12, 0.2), Color("b87818")).box(Vector3(0, -y + 0.04, 0), Vector3(s.x * 0.92, 0.12, 0.2), Color("b87818"))
			m.ball(Vector3(0, 0, 0.36), Vector3(0.62, 0.5, 0.14), Color("c83a2a")).say(Vector3(0, 0, 0.53), Vector3.ZERO, "CHIPS", 0.4, Color("fff4c0"))
		"bulb": m.ball(Vector3(0, 0.1, 0), Vector3(0.34, 0.35, 0.34), Color("fff4c8"), 0, 0.9).cyl(Vector3(0, -0.46, 0), 0.13, 0.17, 0.26, Color("a8acb0"))
		"cake":
			m.cyl(Vector3(0, -y, 0), 0.94, 0.94, 0.1, Color("e8e4d8"), 0, 0, 18).cyl(Vector3(0, -y + 0.1, 0), 0.8, 0.8, 1.1, Color("f4c8d4"), 0, 0, 18).cyl(Vector3(0, -y + 0.6, 0), 0.82, 0.82, 0.14, Color("fff8f0"), 0, 0, 18)
			for i in 5: m.ball(Vector3(-0.5 + i * 0.25, 0.42, 0.3 - (i % 2) * 0.3), Vector3(0.12, 0.14, 0.12), Color("c83a4a"))
		"peach": m.ball(Vector3(0, -0.04, 0), Vector3(0.4, 0.4, 0.4), Color("f0a068")).ball(Vector3(-0.14, 0.02, 0.16), Vector3(0.28, 0.3, 0.27), Color("e8785a")).box(Vector3(0.12, 0.38, 0), Vector3(0.26, 0.05, 0.16), Color("5a9a4a"))
		"milk":
			m.box(Vector3(0, -0.24, 0), Vector3(s.x, 1.4, 0.92), Color("f4f4f0")).at(Vector3(0, 0.46, 0), Vector3(0, 90, 0)).gable(Vector3.ZERO, Vector3(0.92, 0.44, s.x), Color("4a7ac8"), 0, Color("4a7ac8"), 0).at()
			m.box(Vector3(0, 0.88, 0), Vector3(0.1, 0.12, 0.9), Color("f4f4f0")).say(Vector3(0, -0.2, z), Vector3.ZERO, "MILK", 0.34, Color("3a5aa8"))
		"can":
			m.cyl(Vector3(0, -y, 0), 0.42, 0.42, 0.92, Color("b8bcc0"), 0, 0, 14).cyl(Vector3(0, -0.34, 0), 0.435, 0.435, 0.66, Color("3a7a9a"), 0, 0, 14).say(Vector3(0, -0.02, 0.45), Vector3.ZERO, "BEANS", 0.24, Color("fff4d0"))
		"melon":
			m.ball(Vector3.ZERO, Vector3(0.94, 0.92, 0.8), Color("4a8a40"))
			for i in 5: m.box(Vector3(-0.6 + i * 0.3, 0, 0.62 - absf(i - 2) * 0.13), Vector3(0.09, 1.1 - absf(i - 2) * 0.24, 0.2), Color("2a5a2c"))
		"turkey":
			m.ball(Vector3(-0.1, 0, 0), Vector3(1.05, 0.88, 0.8), Color("e4c0a0")).box(Vector3(-0.1, -0.1, 0.62), Vector3(1.1, 0.5, 0.3), Color("d84a3a")).say(Vector3(-0.1, -0.1, 0.78), Vector3.ZERO, "TURKEY", 0.3, Color("fff4d0"))
			for a: float in [-0.5, 0.5]: m.bar(Vector3(0.7, a * 0.6, 0.1), Vector3(1.32, a, 0.2), 0.2, Color("d8ac88"), 0, 0, 8, 0.1)
		"litter":
			m.soft(Vector3.ZERO, Vector3(s.x, s.y, 0.95), 0.16, Color("8a6ab0"), 15).box(Vector3(0, 0.1, 0.46), Vector3(1.5, 1.3, 0.06), Color("f4f0e4")).say(Vector3(0, 0.36, z), Vector3.ZERO, "CAT", 0.55, Color("5a3a80")).say(Vector3(0, -0.14, z), Vector3.ZERO, "LITTER", 0.38, Color("5a3a80"))
			m.say(Vector3(0, -1.05, z), Vector3.ZERO, "20 LB", 0.34, Color("f4e8a0"))
		"soda":
			m.cyl(Vector3(0, -y, 0), 0.42, 0.42, 1.2, Color("3a9a5a"), 0, 0.2, 14).cyl(Vector3(0, 0.24, 0), 0.42, 0.14, 0.44, Color("3a9a5a"), 0, 0.2, 14).cyl(Vector3(0, 0.68, 0), 0.16, 0.16, 0.24, Color("e8c040")).cyl(Vector3(0, -0.6, 0), 0.435, 0.435, 0.56, Color("e8f0d0"), 0, 0, 14).say(Vector3(0, -0.32, 0.45), Vector3.ZERO, "FIZZ", 0.3, Color("2a6a3a"))
		"cereal":
			m.box(Vector3.ZERO, Vector3(s.x, s.y, 0.8), Color("d8583a")).say(Vector3(0, 0.95, 0.41), Vector3.ZERO, "LOAFIES", 0.42, Color("ffe880")).ball(Vector3(0, -0.4, 0.38), Vector3(0.66, 0.36, 0.1), Color("f4f0e4"))
			for i in 5: m.ball(Vector3(-0.4 + i * 0.2, -0.24 + (i % 2) * 0.12, 0.46), Vector3(0.11, 0.09, 0.07), Color("c88a40"))
		"roll":
			for i in 4:
				var c := Vector3(-0.48 + (i % 2) * 0.96, -0.92 + (i / 2) * 0.94, 0)
				m.cyl(c, 0.44, 0.44, 0.88, Color("f8f8f8"), 0, 0, 14).cyl(c + Vector3(0, 0.88, 0), 0.15, 0.15, 0.01, Color("a8886a"))
		"pizza": m.box(Vector3(0, -0.12, 0), Vector3(s.x, 0.62, 1.0), Color("e4d4b0")).box(Vector3(0, -0.12, 0.505), Vector3(s.x, 0.18, 0.01), Color("c83a2a")).say(Vector3(0, -0.12, 0.53), Vector3.ZERO, "THIS WAY UP", 0.2, Color("fff4d0"))
		"stick":
			m.soft(Vector3.ZERO, Vector3(s.x, 0.66, 0.66), 0.32, Color("c8883e"), 15)
			for i in 6: m.at(Vector3(-1.5 + i * 0.6, 0.27, 0.14), Vector3(0, 0, 30)).box(Vector3.ZERO, Vector3(0.36, 0.08, 0.3), Color("ecc88a")).at()
		"jar":
			m.cyl(Vector3(0, -y, 0), 0.38, 0.38, 0.7, Color("8ab048"), 0, 0.15, 14).cyl(Vector3(0, 0.24, 0), 0.34, 0.34, 0.18, Color("d8443a"), 0, 0, 14).box(Vector3(0, -0.14, 0.34), Vector3(0.5, 0.34, 0.1), Color("f4f0e4"))
		"noodle": m.soft(Vector3.ZERO, Vector3(s.x, 0.8, 0.8), 0.12, Color("e85a3a")).say(Vector3(0, 0, 0.42), Vector3.ZERO, "NOODLES", 0.34, Color("ffe880"))
