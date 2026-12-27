class_name Keepsake
extends RefCounted
## SPOILERS. Some cases leave a mark: a while after one's closed, something where it happened has changed, for good.
## It turns up while he isn't there, it never moves, and nobody says a word about it unless he looks. A case that was closed before
## there were any marks has left its own already. One row a case, and any other file can put a KEEPSAKES of its own beside these.

const WAIT := 300.0 # seconds from closing it to the mark
const AWAY := 26.0 # and he can't be nearer than this when it turns up
const NEAR := 3.6 # from here he sees it, and says so once

## By case: the place, what it's called, what he says when he first comes by, what he says when he looks,
## and what's put out: [prop, x, z, turn, options, more about using it]. The first is the one he can look at.
const KEEPSAKES := {
	"pie": {"in": "pudding", "name": "Pie forty one", "say": "Two forks.",
		"look": "Pie forty one, under glass, with two forks. One of them's been used. I didn't see that.",
		"put": [["ks_pie", 11.7, 57.8, 0, {}, {"y": 1.05, "free": true, "reach": 1.6}]]},
	"tenders": {"in": "pudding", "name": "A new store policy", "say": "There's a LIMIT now?",
		"look": "\"TENDERS: ONE BAG EACH.\" And under it, in brackets: \"WANDA.\"",
		"put": [["ks_easel", 32.4, 57.2, 0, {"t": "TENDERS:\nONE BAG EACH", "s": "(WANDA.)", "c": "f2e2b0"}, {"reach": 1.4}]]},
	"pump": {"in": "pudding", "name": "A sign about pump four", "say": "That's new. That's very specific.",
		"look": "\"THERE IS NO PUMP FOUR.\" There's an arrow under it, so you know which one it isn't.",
		"put": [["sign", 39.6, 52.4, 20, {"t": "THERE IS NO\nPUMP FOUR\n<---", "w": 1.7, "h": 1.1, "y": 0.6, "px": 0.26, "c": "2f5a3a"}, {}]]},
	"birds": {"in": "pudding", "name": "Gerald's friend", "say": "Gerald's got company.",
		"look": "This one's real. He's brought Gerald half a pretzel. Gerald hasn't told him.",
		"put": [["pigeon", 95.2, 34.0, 285, {}, {"free": true, "reach": 1.2}], ["ks_pretzel", 94.95, 33.75, 20, {}, {"free": true}]]},
	"book": {"in": "pudding", "name": "Return box", "say": "Ms. Quill's put a box out.",
		"look": "\"RETURN IT HERE. YOU KNOW WHO YOU ARE. ALL OF YOU.\" It's empty. She's left a cushion in it.",
		"put": [["ks_bookbox", 68.6, 35.7, 0, {}, {"reach": 1.4}]]},
	"numbers": {"in": "pudding", "name": "A box at the curb", "say": "Every house has put a box out.",
		"look": "\"PRUNES. FREE.\" There's a box at every house on Maple Street. They've all been out since the same morning. Nobody wanted to go first.",
		"put": [["ks_prunes", 25.6, 35.9, 8, {}, {"reach": 1.4}], ["ks_prunes", 8.6, 35.8, -14, {"n": 1}, {}], ["ks_prunes", 51.6, 35.8, 20, {"n": 2}, {}], ["ks_prunes", 75.4, 35.9, -6, {"n": 3}, {}], ["ks_prunes", 88.6, 35.8, 12, {"n": 4}, {}]]},
	"ducks": {"in": "pudding", "name": "An arrow", "say": "The duck sign's got an arrow on it.",
		"look": "Somebody's nailed an arrow under NO DUCKS. It points straight up. Two people have looked at the sky, and one's gone to get a telescope.",
		"put": [["ks_up", 31.7, 44.9, 0, {}, {"reach": 1.4}]]},
	"hoa": {"in": "pudding", "name": "A carrot with a sign", "say": "That carrot's got its own sign.",
		"look": "\"DO NOT PULL. THIS IS HOLDING UP SOMEBODY'S CEILING.\" It's the most responsible vegetable I've ever met.",
		"put": [["ks_carrot", 34.9, 35.3, 0, {}, {"reach": 1.4}]]},
	"forecast": {"in": "pudding", "name": "Lou's folding chair", "say": "Lou's left his chair out.",
		"look": "It says LOU on the back. There's an umbrella next to it, and he's never opened it. The price is still on.",
		"put": [["ks_louchair", 40.6, 35.3, 300, {}, {"reach": 1.4}]]},
	"postcard": {"in": "pudding", "name": "A very bright bulb", "say": "Is that a LIGHTHOUSE bulb?",
		"look": "She's got a new porch light, and it's aimed at the sky. There's a card on the switch. \"9:00. ON. OFF. ON. THAT MEANS HELLO, DEAR.\"",
		"put": [["ks_beam", 31.6, 34.7, 0, {}, {"free": true, "reach": 1.4}]]},
	"falls": {"in": "east", "name": "A board under the sign", "say": "They've changed the hours.",
		"look": "It said \"OFF AT 9 PM\". There's a new board under it. \"FINE. TEN.\" I know that handwriting. It does the gas receipts.",
		"put": [["ks_fine", 81.6, 22.12, 0, {}, {"free": true, "reach": 1.8}]]},
	"hole9": {"in": "east", "name": "A basket of golf balls", "say": "They've sent some back.",
		"look": "Forty years of golf balls, washed. There's a card. \"FOUND THESE.\" It's typed, and there's a sorry on the back in very small letters.",
		"put": [["ks_balls", 21.3, 45.6, 0, {}, {"reach": 1.6}]]},
	"drivein": {"in": "east", "name": "A parking sign", "say": "Somebody's got her own spot.",
		"look": "\"RESERVED: MRS. P.\" And under it, in newer paint, \"AND ONE.\" ...I'll bring the crackers.",
		"put": [["ks_spot", 43.6, 47.2, 0, {}, {"reach": 1.5}]]},
	"room6": {"in": "east", "name": "Two lawn chairs", "say": "Brad's still using the second chair.",
		"look": "Two chairs, facing up. I only carried one out here. I didn't leave a note. He's put a blanket on it, for whoever it is.",
		"put": [["ks_lookout", 53.0, 28.0, 180, {}, {"reach": 1.6}]]},
	"solder": {"in": "mall", "name": "A plaque on the floor", "say": "They've put up a plaque.",
		"look": "\"WALT STOOD HERE. 1994 TO 2018. HE NEVER LOST HIS PLACE.\" He came back to read it. There was a line.",
		"put": [["ks_plaque", 27.2, 12.0, 0, {}, {"free": true, "reach": 1.5}]]},
	"crow": {"in": "farm", "name": "A mirror", "say": "They've brought him a mirror.",
		"look": "The crows have stood a mirror behind him, the way a barber does. So he can see the back of the hat. I think he's pleased with it.",
		"put": [["ks_mirror", 26.3, 23.7, 45, {}, {"reach": 1.4}]]},
	"todd": {"in": "lake", "name": "A strip of tape", "say": "That notice needed fixing.",
		"look": "It used to say \"MISSING: TODD\". I had a pen on me. Now it says \"WINNING: TODD\".",
		"put": [["ks_winning", 43.2, 23.45, 0, {}, {"free": true, "reach": 1.6}]]},
}

const FACTS := ["A town keeps its own records. They're only filed as signs.", "If you want to know what happened somewhere, look for the newest nail."]


static func marks() -> Dictionary: return Extras.table("KEEPSAKES")


## When each case's mark is due, in seconds of play.
static func box() -> Dictionary: return Extras.box("keepsake")


static func _note() -> void:
	var b := box()
	var old := not b.has("began") # closed before there were any marks
	b["began"] = true
	for id: String in marks():
		if not b.has(id) and int(G.cases.get(id, 0)) < 0: b[id] = 0.0 if old else G.seconds + WAIT


static func due(id: String) -> bool:
	return box().has(id) and G.seconds >= float(box()[id])


## The town as it is now, and he's the one that it's changed for.
static func _his() -> bool: return G.special == "" and not G.hero in ["Barb", OneMore.KID]


static func people(p: Place) -> void:
	if not _his(): return
	_note()
	for id: String in marks():
		if marks()[id]["in"] == p.key and due(id): put_out(p, id)


static func put_out(p: Place, id: String) -> void:
	if p.things.has("ks_" + id): return
	var m: Dictionary = marks()[id]
	for i in m.put.size():
		var q: Array = m.put[i]
		p.put(q[0], q[1], q[2], q[3], q[4], Places.u("ks_" + id, m.name, m.look, q[5]) if i == 0 else q[5])
	p.mark_new()


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.7 or g.norb == null or g.place == null or not _his(): return
	_t = 0.0
	_note()
	var b := box()
	for id: String in marks():
		var m: Dictionary = marks()[id]
		if m["in"] != g.place.key or not due(id): continue
		var far := Vector2(g.norb.position.x - float(m.put[0][1]), g.norb.position.z - float(m.put[0][2])).length()
		if not g.place.things.has("ks_" + id):
			if far > AWAY: put_out(g.place, id)
		elif far < NEAR and G.hero == "Norb" and not b.has("saw_" + id) and g.place.room_of(g.norb.position) == g.place.room_of(Vector3(m.put[0][1], 0, m.put[0][2])):
			b["saw_" + id] = true
			g.bark(m.say)
			return
	_hello(g)


## At nine at night, if he's on Maple Street and Kevin's got his card, the Moon goes off, and on again. He's got a switch for it.
static func _hello(g: Game) -> void:
	if g.place.key != "pudding" or not due("postcard") or g.place.room_of(g.norb.position) >= 0 or G.hour < 21.0 or G.hour > 21.7: return
	if absf(g.norb.position.x - 31.0) > 16.0 or absf(g.norb.position.z - 38.0) > 9.0 or int(box().get("moon", -1)) == Hours.days(): return
	box()["moon"] = Hours.days()
	var sun := g.stage.sun
	var was := sun.light_energy
	var t := g.create_tween()
	for k in 2:
		t.tween_callback(Sound.play.bind("tick", -10.0)).set_delay(0.5)
		t.tween_property(sun, "light_energy", 0.02, 0.2)
		t.tween_property(sun, "light_energy", was, 0.2).set_delay(0.45)
	if G.hero == "Norb": g.bark("The Moon just blinked." if not box().has("moon_said") else "Evening, Kevin.")
	box()["moon_said"] = true


# ================================================================ things

const WOOD := Color("7a5a38")
const PAPER := Color("f0e8d0")

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ks_"): return false
	var steel := Color("9aa0a4")
	match kind:
		"ks_pie":
			m.size = Vector3(0.5, 0.4, 0.5)
			m.cyl(Vector3.ZERO, 0.23, 0.25, 0.03, Color("f4f0e6"), 0, 0, 20).cyl(Vector3(0, 0.03, 0), 0.16, 0.2, 0.06, steel, 0, 0, 18).cyl(Vector3(0, 0.09, 0), 0.2, 0.13, 0.05, Color("d8983a"), 0, 0, 18)
			for i in 3: m.box(Vector3(-0.06 + i * 0.06, 0.143, 0), Vector3(0.018, 0.008, 0.13), Color("9a2a34"))
			for i in 8: # a glass cover: its edges are all there is to see of it
				var a := i * TAU / 8.0
				m.bar(Vector3(cos(a) * 0.23, 0.04, sin(a) * 0.23), Vector3(cos(a) * 0.15, 0.25, sin(a) * 0.15), 0.006, Color("d8ecf0"), 0, 0.2).bar(Vector3(cos(a) * 0.15, 0.25, sin(a) * 0.15), Vector3(0, 0.3, 0), 0.006, Color("d8ecf0"), 0, 0.2)
			m.ball(Vector3(0, 0.32, 0), Vector3(0.03, 0.03, 0.03), Color("d8ecf0"), 0, 0.2)
			for x: float in [0.34, 0.44]:
				m.bar(Vector3(x, 0.02, 0.14), Vector3(x, 0.02, -0.03), 0.012, steel, 0, 0.1).box(Vector3(x, 0.02, -0.08), Vector3(0.05, 0.015, 0.08), steel, 0, 0.1)
			m.at(Vector3(-0.34, 0.09, 0.06), Vector3(-14, 0, 0)).box(Vector3.ZERO, Vector3(0.22, 0.17, 0.015), PAPER, 0, 0.1).say(Vector3(0, 0, 0.012), Vector3.ZERO, "41", 0.13, Color("9a2a34")).at()
		"ks_easel":
			m.size = Vector3(1.2, 1.2, 0.4)
			for x: float in [-0.56, 0.56]: m.bar(Vector3(x, 0, 0.16), Vector3(x * 0.9, 1.2, -0.02), 0.025, WOOD).bar(Vector3(x, 0, -0.24), Vector3(x * 0.9, 1.18, -0.04), 0.02, WOOD)
			m.at(Vector3(0, 0.72, 0.07), Vector3(-9, 0, 0)).box(Vector3.ZERO, Vector3(1.4, 0.86, 0.03), Color(str(o.get("c", "f0e8d0")))).say(Vector3(0, 0.14, 0.02), Vector3.ZERO, str(o.get("t", "")), 0.22, Color("8a2a20")).say(Vector3(0, -0.27, 0.02), Vector3.ZERO, str(o.get("s", "")), 0.17, Color("3a3050"), "hand").at()
		"ks_pretzel":
			m.size = Vector3(0.1, 0.1, 0.1)
			for i in 7: m.ball(Vector3(cos(i * 0.52) * 0.09, 0.03, sin(i * 0.52) * 0.09), Vector3(0.035, 0.03, 0.035), Color("a8682c"), 0, 0, 5, 7)
		"ks_bookbox":
			m.size = Vector3(0.7, 1.2, 0.6)
			m.box(Vector3(0, 0.5, 0), Vector3(0.7, 0.9, 0.55), Color("2f4a6a")).box(Vector3(0, 0.97, 0), Vector3(0.78, 0.07, 0.63), Color("26405c")).box(Vector3(0, 0.82, 0.28), Vector3(0.5, 0.08, 0.02), Color("0c1218"))
			m.box(Vector3(0, 0.45, 0.285), Vector3(0.58, 0.5, 0.015), PAPER, 0, 0.05).say(Vector3(0, 0.5, 0.296), Vector3.ZERO, "RETURN\nIT HERE", 0.16, Color("26405c")).say(Vector3(0, 0.3, 0.296), Vector3.ZERO, "ALL OF YOU", 0.085, Color("8a2a20"), "hand")
			for x: float in [-0.28, 0.28]: m.box(Vector3(x, 0.03, 0), Vector3(0.08, 0.06, 0.5), Color("26405c"))
		"ks_prunes":
			m.size = Vector3(0.6, 0.5, 0.5)
			var card := Color("b8925c")
			m.box(Vector3(0, 0.2, 0), Vector3(0.6, 0.4, 0.45), card, 1).box(Vector3(0, 0.41, 0), Vector3(0.52, 0.02, 0.37), Color("3a2430"))
			m.at(Vector3(-0.36, 0.42, 0), Vector3(0, 0, 32)).box(Vector3.ZERO, Vector3(0.18, 0.015, 0.45), card.lightened(0.08)).at().at(Vector3(0.36, 0.42, 0), Vector3(0, 0, -32)).box(Vector3.ZERO, Vector3(0.18, 0.015, 0.45), card.lightened(0.08)).at()
			for i in 9: m.ball(Vector3(-0.2 + (i % 5) * 0.1, 0.43, -0.09 + (i / 5) * 0.16), Vector3(0.05, 0.04, 0.045), Color("4a2a44"), 0, 0, 5, 7)
			m.say(Vector3(0, 0.2, 0.23), Vector3.ZERO, ["PRUNES.\nFREE.", "FREE\nPRUNES", "PRUNES\n(MANY)", "PLEASE", "SPOONS\nWANTED"][int(o.get("n", 0)) % 5], 0.14, Color("3a2430"))
		"ks_up":
			m.size = Vector3(0.35, 1.9, 0.2)
			m.box(Vector3(0, 0.6, 0), Vector3(0.09, 1.2, 0.07), WOOD, 1).box(Vector3(0, 1.4, 0.03), Vector3(0.26, 0.8, 0.04), Color("f0d060"), 0, 0.08)
			for i in 6: m.box(Vector3(0, 1.82 + i * 0.05, 0.03), Vector3(0.56 - i * 0.095, 0.05, 0.04), Color("f0d060"), 0, 0.08)
			m.say(Vector3(0, 1.36, 0.055), Vector3.ZERO, "D\nU\nC\nK\nS", 0.16, Color("3a3050"))
		"ks_carrot":
			m.size = Vector3(0.6, 0.9, 0.4)
			m.cyl(Vector3.ZERO, 0.26, 0.2, 0.06, Color("5a4030"), 6).cyl(Vector3(0, 0.04, 0), 0.16, 0.14, 0.14, Color("e8782a"), 0, 0.05, 14)
			for i in 7: m.bough(Vector3(0, 0.17, 0), Vector3(cos(i * 0.9) * 0.2, 0.55 + (i % 3) * 0.09, sin(i * 0.9) * 0.2), Vector3(0.07, 0.13, 0.07), Color("4a8a3a"), 0.02)
			m.box(Vector3(0.45, 0.3, 0.1), Vector3(0.05, 0.6, 0.04), WOOD).box(Vector3(0.45, 0.66, 0.13), Vector3(0.66, 0.36, 0.03), PAPER, 0, 0.05).say(Vector3(0.45, 0.66, 0.15), Vector3.ZERO, "DO NOT\nPULL", 0.14, Color("8a2a20"))
		"ks_louchair":
			m.size = Vector3(0.7, 0.9, 0.6)
			for x: float in [-0.28, 0.28]:
				m.bar(Vector3(x, 0, 0.24), Vector3(x, 0.5, -0.2), 0.02, steel).bar(Vector3(x, 0, -0.24), Vector3(x, 0.95, -0.26), 0.02, steel).bar(Vector3(x, 0.02, -0.24), Vector3(x, 0.44, 0.24), 0.02, steel)
			m.box(Vector3(0, 0.45, 0), Vector3(0.56, 0.03, 0.46), Color("3a6a9a")).box(Vector3(0, 0.8, -0.26), Vector3(0.56, 0.28, 0.03), Color("3a6a9a")).say(Vector3(0, 0.8, -0.24), Vector3.ZERO, "LOU", 0.18, Color("f4f0e6")).say(Vector3(0, 0.8, -0.28), Vector3(0, 180, 0), "LOU", 0.18, Color("f4f0e6"))
			m.bar(Vector3(0.44, 0.03, 0.05), Vector3(0.4, 0.8, -0.12), 0.04, Color("b83a3a")).bar(Vector3(0.4, 0.8, -0.12), Vector3(0.38, 0.95, -0.16), 0.015, WOOD).box(Vector3(0.45, 0.68, -0.04), Vector3(0.09, 0.12, 0.01), PAPER)
		"ks_beam":
			m.size = Vector3(0.3, 0.9, 0.3)
			m.cyl(Vector3.ZERO, 0.12, 0.1, 0.05, steel).bar(Vector3(0, 0.04, 0), Vector3(0, 0.7, 0), 0.03, steel)
			m.at(Vector3(0, 0.72, 0), Vector3(-28, 0, 0)).cyl(Vector3.ZERO, 0.1, 0.2, 0.22, Color("3a4450"), 0, 0, 14).ball(Vector3(0, 0.2, 0), Vector3(0.2, 0.1, 0.2), Color("fff4d0"), 0, 1.8).at()
			m.light(Vector3(0, 1.3, 0.1), Color("fff0c8"), 2.2, 6.0)
		"ks_fine":
			m.size = Vector3(1.0, 0.8, 0.1)
			m.at(Vector3(0.12, 0.72, 0), Vector3(0, 0, -4)).box(Vector3.ZERO, Vector3(1.3, 0.4, 0.04), Color("c8a068"), 1).say(Vector3(0, 0, 0.03), Vector3.ZERO, "FINE. TEN.", 0.26, Color("3a2a20"), "hand").at()
			for x: float in [-0.45, 0.68]: m.ball(Vector3(x, 0.74, 0.03), Vector3(0.025, 0.025, 0.015), steel)
		"ks_balls":
			m.size = Vector3(1.1, 0.9, 0.9)
			for i in 14:
				var a := i * TAU / 14.0
				m.bar(Vector3(cos(a) * 0.42, 0, sin(a) * 0.42), Vector3(cos(a) * 0.54, 0.5, sin(a) * 0.54), 0.018, steel)
			for y: float in [0.03, 0.25, 0.5]:
				var r := 0.42 + y * 0.24
				for i in 14: m.bar(Vector3(cos(i * TAU / 14) * r, y, sin(i * TAU / 14) * r), Vector3(cos((i + 1) * TAU / 14) * r, y, sin((i + 1) * TAU / 14) * r), 0.018, steel)
			for i in 58:
				var r := 0.066 * sqrt(float(i))
				m.ball(Vector3(cos(i * 2.4) * r, 0.44 + 0.36 * (1.0 - r * 1.7), sin(i * 2.4) * r), Vector3(0.07, 0.07, 0.07), Color("f8f8f4") if i % 9 else Color("f0a0b8"), 0, 0.1, 4, 6)
			m.at(Vector3(0.1, 0.36, 0.56), Vector3(-8, 0, 3)).box(Vector3.ZERO, Vector3(0.6, 0.3, 0.02), Color("e8dcc0"), 0, 0.08).say(Vector3(0, 0, 0.015), Vector3.ZERO, "FOUND THESE.", 0.1, Color("3a3050")).at()
		"ks_spot":
			m.size = Vector3(0.9, 1.5, 0.2)
			m.bar(Vector3(0, 0, 0), Vector3(0, 1.5, 0), 0.035, steel).box(Vector3(0, 1.25, 0.04), Vector3(1.1, 0.56, 0.03), Color("f4f0e6"), 0, 0.12).say(Vector3(0, 1.28, 0.06), Vector3.ZERO, "RESERVED:\nMRS. P.", 0.19, Color("2f5a8a"))
			m.at(Vector3(0.05, 0.8, 0.05), Vector3(0, 0, 3)).box(Vector3.ZERO, Vector3(0.8, 0.27, 0.03), Color("f0d060"), 0, 0.12).say(Vector3(0, 0, 0.02), Vector3.ZERO, "AND ONE", 0.18, Color("8a2a20"), "hand").at()
		"ks_lookout":
			m.size = Vector3(1.9, 0.8, 0.8)
			for k in 2:
				var x0 := -0.5 + k * 1.0
				var c: Color = [Color("c8783a"), Color("4a8a9a")][k]
				for i in 4: m.box(Vector3(x0, 0.32, 0.24 - i * 0.14), Vector3(0.55, 0.02, 0.11), c if i % 2 else Color("f0ece0")).at(Vector3(x0, 0.4 + i * 0.07, -0.3 - i * 0.12), Vector3(-58, 0, 0)).box(Vector3.ZERO, Vector3(0.55, 0.12, 0.02), c if i % 2 else Color("f0ece0")).at()
				for x: float in [-0.29, 0.29]: m.bar(Vector3(x0 + x, 0, 0.3), Vector3(x0 + x, 0.5, -0.25), 0.018, steel).bar(Vector3(x0 + x, 0, -0.5), Vector3(x0 + x, 0.5, 0.2), 0.018, steel).bar(Vector3(x0 + x, 0.3, -0.2), Vector3(x0 + x, 0.66, -0.74), 0.018, steel)
			m.soft(Vector3(0.5, 0.37, 0.05), Vector3(0.6, 0.09, 0.45), 0.04, Color("8a3a4a"), 15).box(Vector3(0.5, 0.42, 0.05), Vector3(0.6, 0.012, 0.09), Color("e8c04a"))
			m.cyl(Vector3(0, 0, 0.2), 0.06, 0.06, 0.26, Color("3a6a4a")).cyl(Vector3(0, 0.26, 0.2), 0.05, 0.045, 0.07, steel)
		"ks_plaque":
			m.size = Vector3(0.8, 0.8, 0.4)
			m.box(Vector3(0, 0.3, -0.05), Vector3(0.09, 0.6, 0.09), Color("5a4a3a")).box(Vector3(0, 0.02, -0.05), Vector3(0.5, 0.04, 0.3), Color("5a4a3a"))
			m.at(Vector3(0, 0.66, 0), Vector3(-42, 0, 0)).box(Vector3.ZERO, Vector3(1.05, 0.62, 0.05), Color("b08a3a"), 0, 0.06).box(Vector3(0, 0, 0.02), Vector3(0.96, 0.53, 0.03), Color("c8a04a"), 0, 0.1).say(Vector3(0, 0.05, 0.045), Vector3.ZERO, "WALT\nSTOOD HERE", 0.15, Color("3a2a18"), "title").say(Vector3(0, -0.2, 0.045), Vector3.ZERO, "1994 - 2018", 0.1, Color("3a2a18")).at()
		"ks_mirror":
			m.size = Vector3(0.6, 1.2, 0.4)
			m.bar(Vector3(0, 0, -0.35), Vector3(0, 0.95, -0.08), 0.03, WOOD)
			m.at(Vector3(0, 0.62, 0), Vector3(-10, 0, 0)).box(Vector3.ZERO, Vector3(0.52, 0.95, 0.06), Color("4a4e54")).box(Vector3(0, 0, 0.03), Vector3(0.44, 0.86, 0.02), Color("bcd8e4"), 0, 0.35).at(Vector3(0.05, 0.75, 0.045), Vector3(-10, 0, -30)).box(Vector3.ZERO, Vector3(0.05, 0.42, 0.01), Color("f4fcff"), 0, 0.6).at()
			m.bar(Vector3(0.2, 0.02, 0.24), Vector3(0.32, 0.02, 0.16), 0.012, Color("18181c")).ball(Vector3(-0.2, 0.03, 0.22), Vector3(0.05, 0.02, 0.05), Color("c8a04a"))
		"ks_winning":
			m.size = Vector3(1.0, 0.3, 0.1)
			m.at(Vector3(0, 1.72, 0.02), Vector3(0, 0, 3)).box(Vector3.ZERO, Vector3(1.24, 0.34, 0.015), Color("f0d060"), 0, 0.1).say(Vector3(0, 0, 0.012), Vector3.ZERO, "WINNING:", 0.27, Color("2f5a3a"), "hand").at()
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var was := G.cases.duplicate()
	G.extra.erase("keepsake")
	G.hero = "Norb"
	for id: String in marks():
		var m: Dictionary = marks()[id]
		if Cases.find(id).is_empty(): push_error("ROBOT FAILED no such case: " + id)
		for w: String in [m.look, m.say]: if w.length() > 175: push_error("ROBOT FAILED too long: " + w)
		G.cases[id] = -1
	_note()
	for id: String in marks():
		if not due(id): push_error("ROBOT FAILED an old case has left no mark: " + id)
	for key: String in ["pudding", "east", "mall", "farm", "lake"]:
		for id: String in marks():
			var m: Dictionary = marks()[id]
			if m["in"] != key: continue
			var at := Vector3(m.put[0][1], 0, m.put[0][2])
			await g.go(key, at + Vector3(0, 0, 1.0))
			if not g.place.things.has("ks_" + id):
				push_error("ROBOT FAILED nothing's changed after " + id)
				continue
			g.norb.position = g.place.beside(at) if g.place.has_method("beside") else g.norb.position
			_t = 1.0
			tick(g, 0.1)
			if not box().has("saw_" + id): push_error("ROBOT FAILED he can't get near enough to see " + id)
	# one that's closed now takes a while, and doesn't turn up under his nose
	G.extra.erase("keepsake")
	G.cases.clear()
	_note()
	G.cases["pie"] = -1
	_note()
	if due("pie"): push_error("ROBOT FAILED the mark's there before he's out of the door")
	box()["pie"] = G.seconds
	await g.go("pudding", Vector3(15, 0, 60))
	if not g.place.things.has("ks_pie"): push_error("ROBOT FAILED the mark didn't turn up")
	G.cases = was
	G.extra.erase("keepsake")
