class_name Tv
extends Verity
## SPOILERS. Chapter seven: What Are They Hiding? Somebody has read all eleven thousand posts, and he's got a truck.
## It runs from the case ch7 (cases.gd), after the main story, and then puts him back where he was. Steps work as in story.gd.
## Chapter eight is cover.gd, and chapter nine is live.gd.

const ASIDES := ["tv"]
const NAMES := {"Rex Verity": "ffc85a", "Pam": "c8a0e8", "Boom Mike": "9ad0b0", "Makeup Lady": "ffa8c8", "Snack Guy": "b8d88a"}
const LOOKS := {
	"Rex Verity": {"skin": "d89a68", "hair": "e8e8ec", "hair_style": "short", "top": "b89a60", "coat": "a08450", "legs": "6a5a40", "tie": "c8382e", "belly": 0.2, "tall": 1.08},
	"Pam": {"skin": "8a5a40", "hair": "2a1e1e", "hair_style": "bun", "top": "26262c", "legs": "26262c", "glasses": "d84a6a", "badge": true, "tall": 0.96},
	"Boom Mike": {"skin": "e8c0a0", "hair": "b04a1c", "hair_style": "waves", "beard": "full", "top": "4a6a5a", "legs": "3a3a44", "shorts": true, "socks": "e8e4d8", "belly": 0.4, "jowl": 0.4, "tall": 1.14},
	"Makeup Lady": {"skin": "f0c8b0", "hair": "d84a9a", "hair_style": "beehive", "dress": "2a2a32", "apron": "e8a0c0", "tall": 0.95},
	"Snack Guy": {"skin": "b07a58", "hair": "1e1a1c", "hair_style": "short", "top": "8ac04a", "legs": "3a3a44", "apron": "f0ece0", "tall": 1.0},
}
const PLACES := {"lot": {"door": "gate", "zoom": 12.0, "clock": "ON AIR", "notes": [[10, 9, "Makeup"], [26, 9, "PROPS (NO EVIDENCE)"], [43, 9, "Where they cut me"], [61, 9, "Rex sleeps here"], [31, 27, "THE CHAIR"], [54, 22, "Celery"]]}}
const CASES := [
	{"id": "ch7", "from": 7, "sticker": "broadcast", "post": ["TV CREW IN TOWN", "Nobody has been told to act normal, but everybody is", "A truck with a face on it has been given a ticket. The star of the show said our town was \"nice\", and asked if it could stop. Mrs. Hendershot's gnomes were interviewed. They had no comment."], "title": "Chapter Seven: What Are They Hiding?", "lead": "Somebody's read my posts. All of them. He's got a truck, a scarf, and fourteen seasons.",
		"stops": [
			{"at": "pc", "place": "basement", "hint": "There's an email. It isn't a coupon. It's in the basement, on the computer.", "talk": [["Norb", "\"You've got mail.\" I've GOT mail. And it isn't a coupon."], ["Norb", "\"Dear Mr. Plunkett. We've read your posts. All eleven thousand.\""], ["Norb", "\"We'll be in the square at ten. Yours, Rex Verity.\""], ["Norb", "...REX VERITY. From \"What Are They HIDING?\", with REX VERITY. I've got him on a mug."], ["Norb", "He READ them. Somebody read them."], [null, "scream"], ["Norb", "That was the cat."]], "story": "tv_arrive"}],
		"at": "cork", "place": "basement", "hint": "Put him on The Board. There's a gap, next to Bigfoot.", "talk": [["Norb", "I need a new string. The good red. This one goes in the middle."], ["Norb", "He asks what everybody else is hiding. So what's Rex Verity hiding?"]],
		"q": ["He's an ALIEN", "He's never found ANYTHING", "That's not his real HAIR"], "right": 1,
		"wrong": ["I've met aliens. They're nicer. And they'd have found the snack table.", "", "It IS real. I checked. I stood behind him for a while."],
		"after": [["Norb", "Fourteen seasons. Not one light. Not one footprint. Just a drawer, and a note that says \"ONE DAY\"."], ["Norb", "I've found everything. I've been to the Moon. And I'm the one nobody believes."], ["Norb", "Nobody but a green pen. That goes up here too. On its own. With a question mark."], ["Norb", "And now I've got to make sure he goes home with nothing."]],
		"truth": "Rex Verity's never found a thing. He's got rubber feet, pie tins, and one empty drawer. And tomorrow night he's walking through Lane Thirteen, because of my mouth.", "end": "There's a line crossed out on the crew's schedule. \"TUESDAY: DO NOT FILM THE BINGO HALL. WE PROMISED.\" Promised WHO?"},
]
## Where the crew stands, by how much of the tour is done: Rex, Pam, Mike.
const STOPS := [[Vector3(49.2, 0, 36.0), Vector3(50.6, 0, 36.4), Vector3(48.6, 0, 37.2)], [Vector3(32.6, 0, 36.0), Vector3(34.0, 0, 36.4), Vector3(32.0, 0, 37.2)], [Vector3(69.8, 0, 63.4), Vector3(71.4, 0, 63.6), Vector3(70.4, 0, 64.4)]]
const TOUR := [["tv_t_steve", "Show Rex something: Regular Steve", "He's on Maple Street. He's standing normally.", "@Regular Steve"], ["tv_t_ida", "Show Rex something: the gnomes", "Mrs. Hendershot's front yard. Nine gnomes. They all face east.", "@Mrs. Hendershot"], ["tv_t_lanes", "Show Rex something: Pudding Lanes", "It's only bowling. I'll show him the bowling.", "lanes"]]
const DIG := [["tv_l_feet", "Look around the props trailer", "Rex says I can look at anything. ANYTHING.", "tv_feet"], ["tv_l_pie", "Look at the flying saucers", "There's a rack of them. In a trailer.", "tv_pies"], ["tv_l_mail", "Look through the tub of mail", "They're all my posts. Somebody's been over them, in green pen.", "tv_mail"], ["tv_l_real", "Open the drawer marked REAL EVIDENCE", "This is it. Fourteen seasons of it. My hands are damp.", "tv_real"]]

func toured() -> int:
	var n := 0
	for q: Array in TOUR: n += int(G.did(q[0]))
	return n


func _trucks() -> void:
	if g.place.things.has("tv_truck"): return
	g.place.put("tv_truck", 97.0, 39.4, 90, {}, Places.u("tv_truck", "The truck", "\"WHAT ARE THEY HIDING? WITH REX VERITY.\" His face is nine feet tall. One of his eyebrows is wider than my bed."))
	g.place._mark_paths()


func _untruck() -> void:
	if g.place.things.has("tv_truck"): g.place.remove("tv_truck")


## The lot: who's about, by which part of which evening it is.
func lot() -> void:
	if G.place != "lot": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	_put(REX, 28.4, 26.2, 180, "stand")
	_put(PAM, 33.4, 31.6, 180, "arms")
	_put(MIKE, 26.4, 31.6, 180, "hold")
	_put("Makeup Lady", 8.0, 8.6, 180)
	_put("Snack Guy", 52.6, 22.2, 270, "bored")


static func place(key: String, p: Place) -> void:
	if key != "lot": return
	p.size_up("lot", 72, 44, Color("4a4a50"), 7)
	p.tune = "tense"
	p.ground(0, 38, 72, 6, Color("5a5a60"), 7)
	p.ground(0, 0, 72, 3, Color("55783c"), 6)
	for q: Array in [["makeup", "Makeup", 4, "e8a0c0", "6a4a5a"], ["props", "Props", 20, "c0503a", "5a4a3a"], ["edit", "Editing", 37, "5a6a8a", "2e3440"], ["rex", "Rex's trailer", 54, "c8a050", "5a4630"]]:
		p.house(q[0], q[2], 5, 13, 7, {"c": q[3], "p": 9, "rc": "8a8a90", "roof": "flat"})
		p.room(q[0], q[1], q[2], 5, 13, 7, Color(q[4]), 5, Color(q[3]).lerp(Color("c8c0b0"), 0.6), 0)
		for x in 2: p.window(q[2] + 2 + x * 8, 12, 0)
	p.door(10, 12, 0, {"id": "tv_d_makeup", "name": "Makeup", "c": "d87aa0"})
	p.door(26, 12, 0, {"id": "tv_d_props", "name": "Props", "c": "a83a2a"})
	p.door(43, 12, 0, {"id": "tv_d_edit", "name": "Editing", "lock": "\"EDITING. KEEP OUT. REALITY IN PROGRESS.\"", "c": "4a5a7a"})
	p.door(60, 12, 0, {"id": "tv_d_rex", "name": "Rex's trailer", "lock": "There's a gold star on it. It's a sticker. It's from a dentist.", "c": "8a6a30"})
	p.spots.merge({"gate": Vector3(35.0, 0, 37.0), "chair": Vector3(30.0, 0, 26.0), "steps_rex": Vector3(60.5, 0, 13.6), "steps_edit": Vector3(43.5, 0, 13.6), "makeup": Vector3(10.5, 0, 9.8), "stage": Vector3(32.0, 0, 28.0)})
	# ---- makeup
	for x: float in [6.4, 9.4]: p.put("tv_mirror", x, 5.5, 0, {}, Places.u("tv_mirror", "Mirror with lights", "Twenty bulbs. I can see all of me. That's TOO many bulbs."))
	p.put("chair", 6.4, 7.4, 180)
	p.put("couch", 15.0, 6.2, 0)
	p.put("hp_heads", 11.9, 5.5, 0)
	# ---- props
	p.put("tv_feet", 22.0, 5.8, 0, {}, Places.u("tv_feet", "Feet", "\"LEFT, BIG.\" I've got that toe on a poster."))
	p.put("tv_pies", 26.6, 5.7, 0, {}, Places.u("tv_pies", "Flying saucers", "\"NEAR.\" \"FAR.\" \"WOBBLY.\""))
	p.put("tv_real", 31.6, 6.0, 0, {}, Places.u("tv_real", "A drawer marked REAL EVIDENCE", "\"ONE DAY.\" It's a nice drawer, though."))
	p.put("sm_racks", 21.4, 9.4, 90)
	p.put("tv_bigfoot", 31.8, 9.6, 300, {}, Places.u("tv_bigfoot", "Half a Bigfoot", "It's only the top half. There's a zipper. There's a name in the neck. \"PROPERTY OF GREG\"."))
	p.put("boxes", 28.8, 10.8, 0)
	p.put("tv_mail", 24.2, 6.2, 0, {}, Places.u("tv_mail", "A tub of mail", "Four hundred and sixty envelopes. All of them are me."))
	# ---- editing
	p.put("tv_edit", 41.0, 5.8, 0, {}, Places.u("tv_edit", "The edit desk", "Nine screens. I'm on six of them. I look GUILTY on all six."))
	p.put("chair", 41.0, 7.4, 180)
	p.put("tv_tapes", 47.6, 5.7, 0, {}, Places.u("tv_tapes", "Tapes", "\"SEASON 1.\" \"SEASON 2.\" \"NOISES.\" \"MORE NOISES.\""))
	p.put("couch", 38.6, 9.6, 90)
	# ---- Rex's
	p.put("bed", 56.0, 6.6, 0, {"c": "3a4a8a"}, Places.u("tv_bed", "Rex's bed", "Rocket sheets. They're the same as mine. They're the same YEAR as mine."))
	p.put("tv_fan", 61.0, 5.6, 0, {}, Places.u("tv_fan", "A shelf of awards", "\"BEST SCARF IN CABLE.\" There's just the one. He's put a plant either side, so it looks like three."))
	p.put("tv_phone", 65.4, 6.2, 0, {}, Places.u("tv_phone", "Telephone", "There's one number on the speed dial. It says \"MA\"."))
	p.put("dresser", 65.6, 9.6, 270)
	# ---- the set
	p.put("tv_stage", 32.0, 23.6, 0, {}, {"free": true})
	p.put("tv_back", 32.0, 20.4, 0, {}, Places.u("tv_back", "The backdrop", "It's a painting of my town, at night. They've put in a volcano."))
	p.put("tv_seat", 30.0, 24.0, 90, {}, {"free": true})
	p.put("tv_seat", 34.0, 24.0, 270, {}, {"free": true})
	p.put("tv_cam", 28.6, 29.6, 160, {}, Places.u("tv_cam", "Camera One", "There's a red light on it. That means it's looking. They're ALWAYS looking."))
	p.put("tv_cam", 35.8, 29.6, 200)
	for x: float in [24.6, 39.6]: p.put("tv_light", x, 26.4, 0)
	for i in 3: p.put("bleachers", 23.6 + i * 8.4, 34.2, 180)
	p.put("tv_sign", 44.0, 31.0, 330, {}, Places.u("tv_sign", "APPLAUSE", "It tells you when to clap. ...I just clapped."))
	# ---- round the edges
	p.put("tv_snacks", 54.0, 22.2, 90, {}, Places.u("tv_snacks", "The snack table", "Celery. Celery. A dip that's ALSO celery."))
	p.put("tv_truck", 60.0, 32.0, 90, {}, Places.u("tv_truck2", "The truck", "His face is nine feet tall. There's a bird on his nose. It suits him."))
	p.put("tv_truck", 12.0, 32.0, 90)
	p.put("generator", 50.0, 14.6, 0, {}, Places.u("tv_gen", "Generator", "It hums in B flat. That's the key LIES are in."))
	p.put("tv_cable", 46.0, 17.4, 0, {}, {"free": true})
	p.put("tv_cable", 20.0, 17.0, 40, {}, {"free": true})
	for x: float in [2.0, 19.0, 36.0, 53.0, 69.5]: p.put("lamppost", x, 15.6 if x > 2.0 and x < 69.0 else 24.0, 0)
	for x: float in [21.0, 26.5, 32.0, 37.5, 43.0]: p.put("tube", x, 31.0, 0, {"lc": "ffdcb0", "e": 1.8, "r": 8.0}, {"free": true}) # over the seats, or nobody in front of them can be seen
	for q: Array in [[8.0, "ffe0e8", 1.4], [15.0, "ffe0e8", 1.0], [24.0, "ffe8c8", 1.4], [31.0, "ffe8c8", 1.4], [41.0, "b8ccff", 1.0], [47.0, "b8ccff", 0.8], [58.0, "ffd8a0", 1.4], [64.0, "ffd8a0", 1.2]]:
		p.put("tube", q[0], 8.8, 0, {"lc": q[1], "e": q[2], "r": 7.0}, {"free": true})
	for i in 24: p.put("chainlink", 1.5 + i * 3.0, 3.4, 0)
	for x: float in [18.6, 52.0]: p.put("dumpster", x, 8.6, 90)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("tv_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var o := Vector3.ZERO
	var dark := Color("25262a"); var steel := Color("8c9296"); var white := Color("e8e4d8"); var gold := Color("d8a840"); var red := Color("c8382e")
	match kind:
		"tv_truck":
			m.size = v.call(2.5, 3.2, 7.4)
			m.box(v.call(0, 1.9, -0.9), v.call(2.4, 2.5, 5.4), Color("2e2450")).box(v.call(0, 0.55, 0), v.call(2.2, 0.35, 7.0), dark).box(v.call(0, 1.45, 2.75), v.call(2.3, 1.7, 1.5), Color("3a3068")).box(v.call(0, 1.75, 3.45), v.call(2.0, 0.8, 0.2), Color("a8c8d8"), 0, 0.1).box(v.call(0, 0.8, 3.6), v.call(2.3, 0.4, 0.2), steel)
			for z: float in [-2.7, -1.6, 2.5]:
				for x: float in [-1.05, 1.05]: m.at(v.call(x, 0.46, z), v.call(0, 0, 90)).cyl(v.call(0, -0.15, 0), 0.46, 0.46, 0.3, dark, 0, 0, 12).cyl(v.call(0, -0.17, 0), 0.2, 0.2, 0.34, steel, 0, 0, 8).at()
			for sx: float in [-1.0, 1.0]: # his face, nine feet tall
				m.box(v.call(sx * 1.21, 1.9, -0.9), v.call(0.03, 2.2, 5.0), Color("4a3a80")).ball(v.call(sx * 1.2, 1.85, -2.3), v.call(0.06, 0.72, 0.6), Color("d89a68")).ball(v.call(sx * 1.19, 2.5, -2.3), v.call(0.07, 0.4, 0.68), Color("f0f0f4")).ball(v.call(sx * 1.26, 2.0, -2.52), v.call(0.02, 0.07, 0.07), dark).ball(v.call(sx * 1.26, 2.0, -2.08), v.call(0.02, 0.07, 0.07), dark).box(v.call(sx * 1.265, 1.55, -2.3), v.call(0.02, 0.09, 0.4), Color.WHITE).box(v.call(sx * 1.25, 1.05, -2.3), v.call(0.03, 0.26, 0.8), red)
				m.say(v.call(sx * 1.24, 2.45, 0.1), v.call(0, 90 * sx, 0), "WHAT ARE THEY", 0.36, Color("ffe08a")).say(v.call(sx * 1.24, 1.9, 0.1), v.call(0, 90 * sx, 0), "HIDING?", 0.66, Color.WHITE).say(v.call(sx * 1.24, 1.35, 0.1), v.call(0, 90 * sx, 0), "WITH REX VERITY", 0.26, Color("ffe08a"))
			m.cyl(v.call(0, 3.15, -1.8), 0.05, 0.05, 0.5, steel).ball(v.call(0, 3.75, -1.7), v.call(0.62, 0.62, 0.16), white)
		"tv_mirror":
			m.size = v.call(1.7, 1.0, 0.7)
			m.box(v.call(0, 0.8, 0.1), v.call(1.8, 0.08, 0.7), white).box(v.call(-0.8, 0.4, 0.1), v.call(0.08, 0.8, 0.6), white).box(v.call(0.8, 0.4, 0.1), v.call(0.08, 0.8, 0.6), white).box(v.call(0, 1.6, -0.2), v.call(1.6, 1.3, 0.06), Color("f0e0d0")).box(v.call(0, 1.6, -0.16), v.call(1.3, 1.02, 0.03), Color("a8c4d0"), 0, 0.15)
			for i in 5: m.ball(v.call(-0.7 + i * 0.35, 2.18, -0.14), v.call(0.055, 0.055, 0.055), Color("fff0c0"), 0, 1.8)
			for i in 3:
				for x: float in [-0.73, 0.73]: m.ball(v.call(x, 1.25 + i * 0.3, -0.14), v.call(0.055, 0.055, 0.055), Color("fff0c0"), 0, 1.8)
			for i in 5: m.cyl(v.call(-0.55 + i * 0.27, 0.84, 0.15), 0.045, 0.045, 0.1 + (i % 3) * 0.06, [red, gold, Color("d87aa0"), Color("7aa0d8"), white][i])
			m.light(v.call(0, 1.8, 0.4), Color("ffe8c0"), 0.8, 4.0)
		"tv_feet":
			m.size = v.call(1.9, 1.9, 0.7)
			for y: float in [0.3, 1.05, 1.8]: m.box(v.call(0, y, 0), v.call(1.9, 0.06, 0.65), Color("8a6440"), 1)
			for x: float in [-0.92, 0.92]: m.box(v.call(x, 0.95, 0), v.call(0.07, 1.9, 0.65), Color("8a6440"), 1)
			for i in 5:
				var at: Vector3 = v.call(-0.62 + (i % 3) * 0.6, 0.42 + (i / 3) * 0.75, 0.02); var c := [Color("5a4030"), Color("5a4030"), Color("6a8a5a"), Color("8a7a9a"), Color("5a4030")][i] as Color
				m.ball(at, v.call(0.19, 0.12, 0.29), c, 15)
				for k in 4: m.ball(at + v.call(-0.14 + k * 0.09, -0.02, 0.29), v.call(0.05, 0.05, 0.06), c.lightened(0.12))
			m.say(v.call(0, 0.94, 0.34), o, "FEET (ASSORTED)", 0.13, dark)
		"tv_pies":
			m.size = v.call(2.4, 2.0, 0.7)
			for x: float in [-1.15, 1.15]: m.bar(v.call(x, 0, 0), v.call(x, 2.1, 0), 0.04, steel).box(v.call(x, 0.04, 0), v.call(0.1, 0.08, 0.7), steel)
			m.bar(v.call(-1.15, 2.05, 0), v.call(1.15, 2.05, 0), 0.04, steel)
			for i in 4:
				var x: float = -0.82 + i * 0.55; var y: float = [1.45, 1.1, 1.55, 0.95][i]
				m.bar(v.call(x, 2.05, 0), v.call(x, y, 0), 0.008, white).cyl(v.call(x, y - 0.06, 0), 0.24, 0.15, 0.09, Color("c0c4c8"), 0, 0.1).cyl(v.call(x, y - 0.1, 0), 0.14, 0.24, 0.04, Color("a8acb0")).ball(v.call(x, y + 0.03, 0), v.call(0.1, 0.09, 0.1), Color("8affc8"), 0, 0.7)
				m.box(v.call(x, y - 0.3, 0.05), v.call(0.42, 0.15, 0.01), white).say(v.call(x, y - 0.3, 0.06), o, ["NEAR", "FAR", "WOBBLY", "NO"][i], 0.1, dark, "hand")
		"tv_real":
			m.size = v.call(1.1, 1.3, 0.7)
			m.box(v.call(0, 0.65, 0), v.call(1.1, 1.3, 0.66), Color("6a4a2c"), 1).box(v.call(0, 0.85, 0.34), v.call(0.98, 0.62, 0.05), Color("8a6238"), 1).box(v.call(0, 0.28, 0.34), v.call(0.98, 0.38, 0.05), Color("8a6238"), 1).bar(v.call(-0.16, 0.72, 0.41), v.call(0.16, 0.72, 0.41), 0.03, gold).box(v.call(0, 0.97, 0.375), v.call(0.86, 0.2, 0.02), gold).say(v.call(0, 0.97, 0.39), o, "REAL EVIDENCE", 0.12, dark)
			m.light(v.call(0, 1.9, 0.5), Color("ffe0a0"), 0.7, 3.0)
		"tv_bigfoot":
			m.size = v.call(1.0, 1.9, 0.8)
			m.cyl(o, 0.06, 0.06, 1.0, steel).cyl(o, 0.4, 0.4, 0.06, steel).ball(v.call(0, 1.25, 0), v.call(0.46, 0.5, 0.32), Color("5a4030"), 15).ball(v.call(0, 1.85, 0.04), v.call(0.25, 0.28, 0.25), Color("5a4030"), 15).ball(v.call(0, 1.82, 0.22), v.call(0.16, 0.17, 0.1), Color("8a6a50"))
			for x: float in [-1.0, 1.0]: m.bar(v.call(x * 0.4, 1.5, 0), v.call(x * 0.62, 0.85, 0.12), 0.13, Color("5a4030"), 15).ball(v.call(x * 0.08, 1.88, 0.31), v.call(0.03, 0.04, 0.02), dark)
			m.box(v.call(0, 1.25, 0.32), v.call(0.03, 0.6, 0.02), gold)
		"tv_edit":
			m.size = v.call(3.0, 1.2, 0.9)
			m.box(v.call(0, 0.74, 0.1), v.call(3.0, 0.08, 0.95), Color("4a4a52")).box(v.call(0, 0.37, -0.2), v.call(2.9, 0.7, 0.1), Color("3a3a42"))
			for i in 9:
				var x: float = -0.95 + (i % 3) * 0.95; var y: float = 1.1 + (i / 3) * 0.5
				m.box(v.call(x, y, -0.2), v.call(0.88, 0.47, 0.3), dark).box(v.call(x, y, -0.04), v.call(0.76, 0.37, 0.02), Color("3a5a7a") if i % 4 else Color("6a3a2a"), 0, 0.7)
				if i % 3 != 1: m.ball(v.call(x, y - 0.06, -0.03), v.call(0.09, 0.11, 0.01), Color("ecc4aa"), 0, 0.5).box(v.call(x, y + 0.04, -0.015), v.call(0.27, 0.025, 0.01), dark).box(v.call(x, y + 0.09, -0.015), v.call(0.15, 0.08, 0.01), dark)
			for i in 12: m.box(v.call(-1.2 + i * 0.2, 0.81, 0.32), v.call(0.05, 0.05, 0.18), [red, gold, Color("7fd6a0")][i % 3], 0, 0.4)
			m.light(v.call(0, 1.6, 0.6), Color("8ab8e0"), 0.9, 4.5)
		"tv_tapes":
			m.size = v.call(2.0, 2.0, 0.5)
			m.box(v.call(0, 1.0, -0.18), v.call(2.0, 2.0, 0.08), Color("3a3a42"))
			for r in 4:
				m.box(v.call(0, 0.08 + r * 0.5, 0), v.call(2.0, 0.05, 0.45), Color("4a4a52"))
				for i in 14: m.box(v.call(-0.88 + i * 0.135, 0.27 + r * 0.5, 0), v.call(0.11, 0.3 + (i * 7 % 3) * 0.02, 0.3), [dark, Color("3a3048"), Color("48302e"), Color("2e4038")][(i * 5 + r) % 4]).box(v.call(-0.88 + i * 0.135, 0.28 + r * 0.5, 0.155), v.call(0.07, 0.16, 0.01), white)
		"tv_fan":
			m.size = v.call(1.6, 1.2, 0.5)
			m.box(v.call(0, 0.5, 0), v.call(1.6, 1.0, 0.45), Color("5a3a24"), 1)
			for x: float in [-0.55, 0.55]: m.cyl(v.call(x, 1.0, 0), 0.1, 0.13, 0.2, Color("a8583a")).ball(v.call(x, 1.36, 0), v.call(0.2, 0.24, 0.2), Color("4a7a3a"), 15)
			m.cyl(v.call(0, 1.0, 0), 0.12, 0.08, 0.1, dark).bar(v.call(0, 1.1, 0), v.call(0, 1.3, 0), 0.03, gold).ball(v.call(0, 1.42, 0), v.call(0.13, 0.13, 0.06), gold, 0, 0.3)
		"tv_phone":
			m.size = v.call(0.6, 0.8, 0.6)
			m.box(v.call(0, 0.35, 0), v.call(0.6, 0.7, 0.55), Color("5a3a24"), 1).box(v.call(0, 0.76, 0), v.call(0.34, 0.12, 0.3), Color("d8c8a0")).bar(v.call(-0.2, 0.88, 0), v.call(0.2, 0.88, 0), 0.05, Color("d8c8a0")).ball(v.call(-0.2, 0.85, 0), v.call(0.07, 0.06, 0.07), Color("d8c8a0")).ball(v.call(0.2, 0.85, 0), v.call(0.07, 0.06, 0.07), Color("d8c8a0"))
		"tv_stage":
			m.size = o
			m.box(v.call(0, 0.04, 0), v.call(15.0, 0.08, 7.0), Color("4a3a6a"), 5).box(v.call(0, 0.05, 3.5), v.call(15.0, 0.1, 0.1), gold, 0, 0.5)
			m.at(v.call(0, 0.09, 0.4)).cyl(o, 2.6, 2.6, 0.012, Color("6a4a8a"), 0, 0, 24).cyl(v.call(0, 0.004, 0), 1.9, 1.9, 0.012, Color("8a5aa0"), 0, 0, 24).at()
		"tv_back":
			m.size = v.call(14.0, 4.4, 0.4)
			m.box(v.call(0, 2.2, 0), v.call(14.0, 4.4, 0.16), Color("1a1a3a"))
			for i in 30: m.ball(v.call(-6.6 + fmod(i * 4.37, 13.2), 2.6 + fmod(i * 1.31, 1.6), 0.09), v.call(0.03, 0.03, 0.01), Color.WHITE, 0, 1.2)
			for i in 8: m.box(v.call(-5.8 + i * 1.35, 0.7 + (i * 3 % 4) * 0.12, 0.09), v.call(1.1, 1.4 + (i * 3 % 4) * 0.24, 0.03), Color("2e2e58")).box(v.call(-5.8 + i * 1.35, 0.9, 0.115), v.call(0.22, 0.24, 0.01), Color("ffd86a"), 0, 0.9)
			for i in 5: m.box(v.call(5.3, 0.4 + i * 0.5, 0.1), v.call(3.0 - i * 0.52, 0.5, 0.03), Color("5a3040").lightened(i * 0.03))
			m.ball(v.call(5.3, 2.85, 0.12), v.call(0.42, 0.26, 0.03), Color("ff7a2a"), 0, 1.4).ball(v.call(2.6, 2.45, 0.1), v.call(0.4, 0.4, 0.02), Color("f0ead0"), 0, 0.6)
			m.say(v.call(-0.4, 3.45, 0.13), o, "WHAT ARE THEY HIDING?", 0.82, Color("8affc8"), "title")
			m.light(v.call(0, 3.4, 2.4), Color("b090ff"), 1.2, 9.0)
		"tv_seat":
			m.size = v.call(0.8, 1.2, 0.8)
			m.box(v.call(0, 0.36, 0), v.call(0.8, 0.24, 0.76), Color("a83a4a")).box(v.call(0, 0.86, -0.3), v.call(0.8, 0.9, 0.18), Color("a83a4a")).box(v.call(0, 0.12, 0), v.call(0.66, 0.24, 0.6), dark)
			for x: float in [-0.4, 0.4]: m.box(v.call(x, 0.56, 0), v.call(0.12, 0.2, 0.7), Color("8a2a3a"))
		"tv_cam":
			m.size = v.call(0.8, 1.7, 0.8)
			for i in 3: m.bar(v.call(0, 1.1, 0), Vector3.FORWARD.rotated(Vector3.UP, i * TAU / 3) * 0.5, 0.035, steel)
			m.box(v.call(0, 1.4, 0), v.call(0.42, 0.42, 0.8), dark).at(v.call(0, 1.4, 0.4), v.call(90, 0, 0)).cyl(o, 0.15, 0.19, 0.3, Color("3a3a42")).at().ball(v.call(0, 1.4, 0.7), v.call(0.15, 0.15, 0.03), Color("5a7a9a"), 0, 0.3).ball(v.call(0.12, 1.66, 0.3), v.call(0.05, 0.05, 0.05), red, 0, 2.4).box(v.call(0, 1.72, -0.1), v.call(0.2, 0.2, 0.3), Color("3a3a42"))
		"tv_light":
			m.size = v.call(0.6, 3.0, 0.6)
			m.bar(o, v.call(0, 3.0, 0), 0.045, steel).box(v.call(0, 0.04, 0), v.call(0.9, 0.06, 0.12), steel).box(v.call(0, 0.04, 0), v.call(0.12, 0.06, 0.9), steel).box(v.call(0, 3.1, 0), v.call(0.8, 0.5, 0.3), dark).box(v.call(0, 3.1, -0.17), v.call(0.68, 0.4, 0.04), Color("fff4d8"), 0, 2.0).light(v.call(0, 2.9, -0.9), Color("fff0d0"), 1.3, 8.0)
		"tv_sign":
			m.size = v.call(1.8, 2.0, 0.4)
			for x: float in [-0.7, 0.7]: m.bar(v.call(x, 0, 0), v.call(x, 1.4, 0), 0.04, steel)
			m.box(v.call(0, 1.7, 0), v.call(2.0, 0.6, 0.2), dark).box(v.call(0, 1.7, 0.1), v.call(1.86, 0.48, 0.03), Color("c83a2a"), 0, 0.9).say(v.call(0, 1.7, 0.125), o, "APPLAUSE", 0.34, Color.WHITE)
		"tv_mail":
			m.size = v.call(1.0, 0.8, 0.7)
			m.box(v.call(0, 0.32, 0), v.call(1.0, 0.64, 0.66), Color("4a6a98")).box(v.call(0, 0.63, 0), v.call(1.06, 0.06, 0.72), Color("5a7cae"))
			for i in 9: m.at(v.call(-0.4 + i * 0.1, 0.68, -0.02 + (i % 3) * 0.03), v.call(-14 + (i % 4) * 7, 0, (i % 3) * 6 - 6)).box(o, v.call(0.02, 0.26, 0.42), Color("f0ead8").darkened((i % 3) * 0.06)).at()
			m.say(v.call(0, 0.36, 0.34), o, "LATER", 0.2, white, "hand")
		"tv_note": # up on a wall, by The Board
			m.size = v.call(0.4, 1.9, 0.1)
			m.box(v.call(0, 1.62, 0.02), v.call(0.36, 0.46, 0.015), Color("f4efe0")).ball(v.call(0, 1.82, 0.04), v.call(0.02, 0.02, 0.02), red)
			for i in 4: m.box(v.call(-0.03, 1.74 - i * 0.07, 0.031), v.call(0.22 - (i % 2) * 0.05, 0.016, 0.004), Color("1f8a4a"))
			m.box(v.call(0.1, 1.45, 0.031), v.call(0.07, 0.016, 0.004), Color("1f8a4a"))
		"tv_snacks":
			m.size = v.call(2.6, 0.9, 0.9)
			m.box(v.call(0, 0.45, 0), v.call(2.6, 0.9, 0.85), white).box(v.call(0, 0.91, 0), v.call(2.7, 0.03, 0.95), Color("d8e8d0"))
			for i in 3:
				m.cyl(v.call(-0.85 + i * 0.85, 0.92, 0), 0.24, 0.3, 0.12, steel)
				for k in 7: m.bar(v.call(-0.85 + i * 0.85, 0.98, 0), v.call(-0.85 + i * 0.85 + cos(k * 0.9) * 0.2, 1.32, sin(k * 0.9) * 0.2), 0.03, Color("9aca6a"))
		"tv_cable":
			m.size = o
			for i in 10: m.bar(v.call(-3.0 + i * 0.6, 0.03, sin(i * 1.1) * 0.5), v.call(-2.4 + i * 0.6, 0.03, sin((i + 1) * 1.1) * 0.5), 0.035, dark)
		_: return false
	return true


static func steps(s_: Story) -> Array:
	return Tv.new(s_)._steps()


# ================================================================ chapter seven

func _steps() -> Array:
	return [
	{"id": "tv_arrive", "aside": true, "no_cases": true, "place": "pudding", "spot": "square", "turn": 180.0, "hour": 10.0, "title": ["CHAPTER SEVEN", "What Are They Hiding?"], "goal": "Meet Rex Verity", "sub": "He's in the square. In the FLESH. I've combed my beard.", "at": "@" + REX, "need": ["tv_met"],
		"cast": func() -> void:
			if G.place != "pudding": return
			_trucks()
			crew([Vector3(98.2, 0, 34.4), Vector3(100.9, 0, 33.9), Vector3(96.6, 0, 36.0)], Vector3(98.0, 0, 38.0)),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			g.cam(Vector3(98.0, 0, 34.8), 9.5)
			await g.wait(1.1)
			await say(REX, "Pudding Falls, Ohio. It looks... normal.")
			await say(REX, "But what if normal... is what they WANT you to see?")
			await say(MIKE, "Plane.")
			await say(REX, "...What if normal... is what they...")
			await say(MIKE, "Truck. Sorry. It's ours.")
			await say(PAM, "That'll do. We'll put a noise on it.")
			await say("Norb", "It's him. That's his real NECKERCHIEF. It's got a real KNOT in it.")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": {
			"@" + PAM: func() -> void: await talk([[PAM, "Are you the parking man?"], ["Norb", "I'm the BASEMENT man."], [PAM, "Then you want Rex. Don't touch the scarf."]]),
			"@" + MIKE: func() -> void: await talk([[MIKE, "Shh. I'm getting the birds."], ["Norb", "What are they saying?"], [MIKE, "It's just the one bird. And it isn't a bird. It hums."], ["Norb", "...I like you."]]),
			"@" + REX: _meet},
		"after": func() -> void: await g.ui.fade(1.0, 0.4)},

	{"id": "tv_tour", "aside": true, "no_cases": true, "place": "pudding", "spot": "steve", "turn": 270.0, "hour": 11.0, "goal": TOUR[0][1], "sub": TOUR[0][2], "goals": TOUR, "need": ["tv_t_steve", "tv_t_ida", "tv_t_lanes"],
		"at": func() -> String:
			for q: Array in TOUR:
				if not G.did(q[0]): return q[3]
			return "lanes",
		"cast": func() -> void:
			if G.place != "pudding": return
			_trucks()
			var n := mini(toured(), 2)
			crew(STOPS[n], [Vector3(47.4, 0, 35.0), Vector3(30.4, 0, 34.6), Vector3(68.5, 0, 61.6)][n])
			if n == 1:
				g.place.drop("Mrs. Hendershot")
				_put("Mrs. Hendershot", 30.8, 35.2, 60),
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await talk([["Norb", "Something this town's hiding. Where do I even start?"], ["Norb", "I'll start small. I'll start with the man who's got tentacles."]]),
		"on": {
			"@" + PAM: func() -> void: await talk([[PAM, "We've got an hour of light, and nine minutes of budget."]]),
			"@" + MIKE: func() -> void: await talk([[MIKE, "Your sandals squeak. I've had to call it \"atmosphere\"."]]),
			"@" + REX: func() -> void: await talk([[REX, "Lead on, Norbert. And walk... slower. Like you've SEEN something."]]),
			"@Regular Steve": _steve,
			"@Mrs. Hendershot": _ida},
		"tick": func(_dt: float) -> void: # nothing to press at the bowling alley: walking up to it is enough
			if g.busy == 0 and G.place == "pudding" and G.did("tv_t_ida") and not G.did("tv_t_lanes") and not G.did("tv_slip") and g.norb.position.distance_to(Vector3(68.5, 0, 62.4)) < 3.0:
				G.flags["tv_slip"] = true
				_lanes(),
		"after": func() -> void:
			await g.ui.fade(1.0, 0.5)
			_untruck()},

	{"id": "tv_lot", "aside": true, "no_cases": true, "place": "lot", "spot": "gate", "turn": 0.0, "hour": 17.0, "title": ["THE BACK OF THE OLD SUPERMARKET, 5 PM.", "Behind The Scenes"], "goal": DIG[0][1], "sub": DIG[0][2], "goals": DIG + [["tv_faced", "Ask Rex about it", "He's on the set. There's got to be an explanation. There's always an explanation. It's usually me.", "@" + REX]], "need": ["tv_l_feet", "tv_l_pie", "tv_l_mail", "tv_l_real", "tv_faced"],
		"at": func() -> String:
			for q: Array in DIG:
				if not G.did(q[0]): return q[3]
			return "@" + REX,
		"cast": lot,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "Trailers. Cables. A man whose whole JOB is snacks.")
			await say(REX, "Make yourself at home, Norbert! Props are in the red one. Nothing's off limits. We've got nothing to hide.")
			await say("Norb", "\"Nothing to hide.\" That's the name of episode sixty.")
			g.hush()
			g.loose(),
		"on": {
			"@Makeup Lady": func() -> void:
				if G.did("tv_powder"):
					await talk([["Makeup Lady", "Don't sweat, honey."], ["Norb", "It's not sweat. It's ANTICIPATION."]])
					return
				await talk([["Makeup Lady", "Sit down, honey. Let's take that shine off."], ["Norb", "That's not shine. That's natural."], ["Makeup Lady", "Is any of this a chin?"]])
				await g.play(CoverGames.play("still"))
				await talk([["Makeup Lady", "There. You look like yourself, but on purpose."], ["Norb", "...My neck feels seen."]])
				G.flags["tv_powder"] = true
				G.cred += 2,
			"@Snack Guy": func() -> void: await talk([["Snack Guy", "It's just the one table."], ["Norb", "Is it free?"], ["Snack Guy", "It's for crew."], ["Norb", "I've got a badge."], ["Snack Guy", "...That's a good badge."], [null, "munch"], ["Norb", "It's celery. It's a table of celery. Who HURT you?"]]),
			"@" + PAM: func() -> void: await talk([[PAM, "You're on at six. You'll say what you know, and we'll cut out most of it."], ["Norb", "Which bits?"], [PAM, "The bits with facts in."]]),
			"@" + MIKE: func() -> void: await talk([[MIKE, "I've been recording this parking lot for an hour. There's a second hum."], ["Norb", "What did Rex say?"], [MIKE, "He said take it out."]]),
			"@" + REX: _faced,
			"tv_feet": func() -> void: await _look("tv_l_feet", [["Norb", "Feet. Rubber feet. \"LEFT, BIG.\" \"RIGHT, BIG.\" \"SPARE.\""], ["Norb", "I know that toe. That's the toe from episode nine. I've got that toe on a poster."], ["Norb", "...They must have made a copy. To protect the original."]]),
			"tv_pies": func() -> void: await _look("tv_l_pie", [["Norb", "Pie tins. On fishing line. There's a chart. \"NEAR.\" \"FAR.\" \"WOBBLY.\""], ["Norb", "I've written four thousand words about the WOBBLY one."], ["Norb", "I said no human hand could have done it. It was a human hand. It was Mike's."]]),
			"tv_mail": _mail,
			"tv_real": func() -> void:
				if not (G.did("tv_l_feet") and G.did("tv_l_pie")):
					g.bark("\"REAL EVIDENCE.\" I'm saving it for last. Like a yolk.")
					return
				await _look("tv_l_real", [["Norb", "\"REAL EVIDENCE.\" All of it. Fourteen seasons. Just me, and the truth, and a drawer."], [null, "creak"], ["Norb", "...It's empty."], ["Norb", "There's a sticky note. It's old. It says \"ONE DAY\"."]])},
		"after": func() -> void: await g.ui.fade(1.0, 0.4)},

	{"id": "tv_shoot", "aside": true, "no_cases": true, "place": "lot", "spot": "chair", "turn": 90.0, "hour": 18.0, "goal": "", "sub": "", "need": ["tv_shot"],
		"cast": func() -> void:
			lot()
			if G.place != "lot": return
			g.place.drop(REX)
			_put(REX, 34.0, 24.0, 270, "sit")
			_put(PAM, 30.6, 27.8, 160, "arms") # in the picture with them, not under the words
			_put(MIKE, 28.6, 27.4, 150, "hold"),
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(30.0, 0, 24.0)
			g.norb.turn(PI / 2, true)
			g.norb.pose = "sit"
			g.cam(Vector3(32.0, 0, 26.8), 9.5)
			g.ui.fade(0.0, 0.8)
			await g.wait(0.9)
			await say(PAM, "Local expert, take one. Norbert, when he talks, you just nod.")
			await say("Norb", "What if he gets something wrong?")
			await say(PAM, "He'll get all of it wrong. You just nod.")
			await say("Norb", "...ALL of it?")
			await say(MIKE, "Rolling.")
			g.hush()
			var k := await g.play(Swallow.new())
			G.choices["tv_nod"] = k
			if k > 0.6:
				await say(PAM, "And cut. He never said a word.")
				await say("Norb", "I've bitten through my pen.")
			else:
				await say(PAM, "Cut. We'll keep the bit where he fell off the chair.")
				await say("Norb", "Somebody had to say it! It's SEVEN! Everybody knows it's seven!")
			await say(REX, "That was gold, Norbert. You've got a face people believe. It's all that worry.")
			await say("Norb", "Will the real things be in it? The things I said?")
			await say(REX, "Watch tonight. Nine o'clock. Bring your mother.")
			g.hush()
			g.norb.pose = "stand"
			g.cam_back()
			g.loose()
			s.done.call_deferred("tv_shot"),
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "tv_watch", "aside": true, "no_cases": true, "place": "basement", "spot": "room", "turn": 0.0, "hour": 21.0, "title": ["THE COMMAND CENTER, 9 PM.", "As Seen On TV"], "goal": "", "sub": "", "need": ["tv_seen"],
		"cast": func() -> void:
			if G.place != "basement": return
			_put("Mom", 7.6, 5.4, 250)
			_put("Zib", 7.2, 3.4, 200),
		"run": func() -> void:
			g.lock()
			g.cam(Vector3(6.4, 0, 5.6), 7.0)
			g.ui.fade(0.0, 0.8)
			await g.wait(0.8)
			await say("Zib", "I've made popcorn. I didn't know when to stop. There's more in the washer.")
			await say("Mom", "Shh. He's on. My boy's on.")
			g.hush()
			await g.play(Telly.new())
			await say("Mom", "They've spelled it with one T.")
			await say("Norb", "I never said that. I said that about the DEHUMIDIFIER!")
			await say("Zib", "You were wonderful. You said \"mops\" like you MEANT it.")
			await say("Norb", "He's going through Lane Thirteen. On television. With a camera.")
			await say("Mom", "Tomorrow? But that's Thursday, hon. Glorna's bringing a tray bake.")
			await say("Norb", "Eleven thousand posts. I just wanted ONE person to look at this town.")
			await say("Norb", "He's LOOKING, Mother.")
			await say("Mom", "What do you want to do, sweetheart?")
			await g.wait(0.5)
			await say("Norb", "I never thought I'd say this. To anybody.")
			await say("Norb", "...We've got to cover it up.")
			g.hush()
			g.cam_back()
			g.loose()
			s.done.call_deferred("tv_seen"),
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot:
				await g.ui.title("END OF CHAPTER SEVEN", "He's Never Wanted To Be Wrong Before.", 2.8)
			g.loose()
			G.flags["resume_spot"] = "kitchen" # up the stairs from where he was
			s.come_back()}]


func _look(flag: String, lines: Array) -> void:
	await talk(lines)
	s.done(flag)


func _meet() -> void:
	var rex: Person = g.place.folk[REX]
	g.lock()
	g.cam(Vector3(99.2, 0, 34.6), 6.5)
	await g.walk(g.norb, Vector3(99.3, 0, 33.2), 2.4, 225) # he's waited nine years for this. So it's close up, with both their faces in it
	g.face(g.norb, rex)
	g.face(rex, g.norb)
	await talk([[REX, "You must be Norbert."], ["Norb", "...Hhhhhh."], [PAM, "Is he all right?"], [REX, "They all do it. Give him a second."], ["Norb", "I've got your mug."]])
	var i := await pick("tv_hello", ["\"I've seen every episode. TWICE.\"", "\"There was a mistake in episode forty one.\"", "\"Is that the REAL scarf?\""])
	await talk([[REX, ["Twice! Pam. That's MORE than us. He's the one.", "...There was. Nobody ever wrote in. Pam, he's the one.", "...Pam. He's the one."][i]],
		[REX, "Every town's got a man who KNOWS, Norbert. He's usually in a basement."], ["Norb", "I've got a DEHUMIDIFIER down there."], ["Norb", "And you READ them. All of them. You read my posts."], [PAM, "They come in the mail. Printed out. An envelope every Friday, for nine years."], ["Norb", "...From who?"], [PAM, "There's never a name. We thought it was you."], ["Norb", "I'd have used a better envelope."],
		[REX, "I want you on the show. My Local Expert."], [PAM, "Here's your badge. It's laminated."],
		[null, "item"], ["Norb", "It's laminated."], [REX, "Show us three things this town's hiding, and we'll shoot tonight."], ["Norb", "Only three?"]])
	g.cam_back()
	g.loose()
	s.done("tv_met")


## They all go on ahead to the next one.
func _on(flag: String) -> void:
	g.lock()
	await g.ui.fade(1.0, 0.35)
	G.flags[flag] = true
	s.people(G.place)
	await g.ui.fade(0.0, 0.35)
	g.loose()
	s.done(flag)


## Nearer, while they're filming.
func _near(at: Vector3) -> void:
	g.cam(at, 6.8)


func _steve() -> void:
	if G.did("tv_t_steve"):
		await talk([["Regular Steve", "I AM STILL BEING THAT."]])
		return
	_near(Vector3(48.2, 0, 36.2))
	await talk([[REX, "Sir! Rex Verity. And you are?"], ["Regular Steve", "REGULAR STEVE. IT IS A FAMILY NAME. MY MOTHER WAS ALSO REGULAR."], [REX, "And what do you do, Steve?"],
		["Regular Steve", "BUSINESS. I DO IT FROM NINE TO FIVE. THEN I SIT, AND SAY \"PHEW\"."], [PAM, "He's a little stiff."], [REX, "Norbert. You're the expert. Is there something... OFF, about this man?"],
		["Norb", "Is there something off? Is there something OFF? He's got..."], ["Regular Steve", "NORBERT."], ["Regular Steve", "PLEASE."], ["Norb", "..."], ["Norb", "I've waited my whole LIFE for somebody to ask me that."]])
	var i := await pick("tv_steve", ["\"He's Canadian.\"", "\"He's an accountant.\"", "\"No. He's just shy.\""])
	await talk([["Norb", ["He's Canadian.", "He's an accountant.", "No. There's nothing off about him. He's just... shy."][i]],
		["Regular Steve", ["YES. I AM FROM ALL OF CANADA.", "YES. I HAVE COUNTED SO MANY ACCOUNTS. THERE WERE NINE.", "I AM VERY SHY. PLEASE FILM MY LAMP INSTEAD."][i]],
		[REX, ["Cut. We can't do Canada. We've got viewers there.", "Cut. I felt my eyes close.", "Cut. You can't scare people with shy."][i]], [PAM, "Next one. Moving on."],
		["Norb", "What did I just do? I HAD him. On television."], ["Regular Steve", "THAT WAS KIND. I WILL BRING YOU A LAMP."]])
	g.cam_back()
	await _on("tv_t_steve")


func _ida() -> void:
	if not G.did("tv_t_steve") or G.did("tv_t_ida"):
		await talk([["Mrs. Hendershot", "There's a truck in the square with a man's face on it. I've given it a ticket."]])
		return
	_near(Vector3(31.2, 0, 35.8))
	await talk([[REX, "Ma'am. Nine gnomes. All facing east. What are they... WAITING for?"], ["Mrs. Hendershot", "The bus, dear."], [REX, "Who really put them there?"], ["Mrs. Hendershot", "You've got Nebraska plates. One low tire. And you've been crying in that truck."],
		[REX, "...I haven't."], ["Mrs. Hendershot", "11:42. \"He says he hasn't.\""], [PAM, "Can we use that?"], [REX, "We can NOT use that. Norbert. What's she writing in that book?"], ["Norb", "That book's got every light in the sky since 1974. With times."]])
	var i := await pick("tv_ida", ["\"Recipes.\"", "\"Parking. It's ALL parking.\"", "\"...I could never read her writing.\""])
	await talk([["Norb", ["It's recipes. She writes them down in case somebody STEALS them.", "It's parking. It's all parking. It's the most boring book in Ohio.", "Nobody knows. It's her handwriting. It looks like a spider with a grudge."][i]],
		["Mrs. Hendershot", ["It's mostly cobbler.", "He's quite right. Would you like me to read you 1981?", "I was a nurse, dear."][i]], [REX, "Cut. This town's nice. I can't use nice. Have you got anything with a door?"],
		["Norb", "There's the bowling alley. That's got a door. It's only bowling. It's the least hidden place in town."], ["Norb", "(Two down. Nobody's hurt. I'm GOOD at this. Why am I good at this?)"]])
	g.cam_back()
	await _on("tv_t_ida")


func _lanes() -> void:
	g.lock()
	for n: String in [REX, PAM, MIKE]:
		if g.place.folk.has(n): g.face(g.place.folk[n], g.norb)
	if g.place.folk.has(REX): g.face(g.norb, g.place.folk[REX])
	_near(Vector3(69.4, 0, 62.4))
	await say(REX, "A bowling alley.")
	await say("Norb", "It's just a bowling alley. There's shoes. There's a machine that gives you a duck.")
	await say(REX, "How many lanes?")
	await say(PAM, "It says twelve on the sign.")
	await say(REX, "Twelve lanes. Nothing here. Come on, let's go home.")
	await say("Norb", "Well, ACTUALLY, it's thir...")
	Sound.play("static")
	g.stage.shake = 0.1
	await g.wait(1.0)
	await say("Norb", "...Twelve. It's twelve.")
	await say(REX, "You said \"thir\".")
	await say(MIKE, "He said \"thir\". I've got it. It's a lovely clean \"thir\".")
	await say(REX, "Norbert. What's behind lane thirteen?")
	g.hush()
	g.loose()
	var i := await pick("tv_lane", ["\"Nothing.\"", "\"Mops.\"", "\"It's bad luck to SAY.\""])
	await talk([["Norb", ["Nothing. NOTHING. Who said that?", "Mops. It's where they keep the mops. There's a lot of mops.", "It's bad luck to say. It's bad luck to film. It's mostly bad luck to film."][i]],
		[REX, "\"%s\" That's what they ALWAYS say." % ["Nothing.", "Mops.", "Bad luck."][i]], [REX, "Pam. Call the network. We've got a door."],
		["Norb", "My own mouth. My own beautiful, CORRECT mouth."]])
	g.cam_back()
	s.done("tv_t_lanes")


func _mail() -> void:
	if G.did("tv_l_mail"):
		g.bark(["\"It's out for me too.\" Somebody looks up.", "There's no name on any of them. There's a stamp, and it's always on straight."][int(G.looked.get("tv_mail_n", 0)) % 2])
		G.looked["tv_mail_n"] = int(G.looked.get("tv_mail_n", 0)) + 1
		return
	await talk([["Norb", "It's me. It's ALL me. Nine years of me, in a tub marked \"LATER\"."], ["Norb", "And they've been read. Somebody's written in the margins. That isn't Rex's writing. He signs with a star."]])
	await g.play(Margins.new())
	await talk([["Norb", "\"Green. Over water. I BELIEVE her.\""], ["Norb", "There's never been a GREEN one on the show. I've seen every episode. They're all white. It's a pie tin."], ["Norb", "So it isn't about the show."], ["Norb", "Nebraska postmark. No name. Who writes to somebody for nine YEARS, and doesn't say it's them?"]])
	s.done("tv_l_mail")


func _faced() -> void:
	if not (G.did("tv_l_feet") and G.did("tv_l_pie") and G.did("tv_l_mail") and G.did("tv_l_real")):
		await talk([[REX, "Have a poke about, son. The props are in the red one."]])
		return
	await talk([["Norb", "The foot in episode nine. It's rubber."], [REX, "That's a good foot. That foot got us a second season."], ["Norb", "And the drawer. There's nothing IN it."], [REX, "..."], [REX, "It's a nice drawer, though."],
		["Norb", "Fourteen seasons. You never found anything?"], [REX, "I found a man in Utah who'd seen a light. I drove fourteen hours. It was a light."], [REX, "So you lower your voice, and you say \"what if\". Nobody can arrest you for a \"what if\"."],
		["Norb", "I had a banner. I was in the FAN CLUB. I was the secretary."], [REX, "There was a fan club?"], ["Norb", "...There were two of us. The other one was the cat."], [PAM, "Places, please! Five minutes!"], [REX, "It's only TELEVISION, son. Go and sit in the chair."]])
	s.done("tv_faced")


# ================================================================ two pages

static func play(which: String) -> Mini:
	return {"swallow": Swallow, "telly": Telly, "margins": Margins}[which].new()


class Margins extends Mini:
	## His own posts, with somebody else's green pen in the margins. One of them's been marked harder than the rest.
	const PAGES := [
		["GEESE: WHO'S PAYING THEM?", ["They've got a uniform. They've got a", "SCHEDULE. That's not a bird. That's a job."], "Fair.", "The geese. It says \"Fair.\" That's the best REVIEW I've ever had."],
		["HATS THROUGH THE AGES, PART 40", ["The brim is never just a brim. We'll start", "with the Romans, and we'll take our time."], "Skipped this one. Sorry.", "SKIPPED it? Part forty's where it gets going."],
		["MY MOTHER'S DISHWASHER KNOWS MORSE", ["It said S. It said O. It said S again.", "Then it said it was on rinse."], "Count again?", "They counted. They got up, and they counted a dishwasher."],
		["A LADY AT THE COUNTER SAW A LIGHT", ["Green. Over water. It didn't make a sound.", "Everybody laughed, so she stopped telling it.", "I wrote it down. I BELIEVE her."], "YES", ""],
		["THE MAYOR'S SHADOW IS LATE", ["By about a second. I've TIMED it.", "He goes in. And then HE goes in."], "Ha!", "\"Ha!\" I wasn't joking. ...It's a friendly sort of \"Ha\", though."],
		["RANCH IS OLDER THAN ROME", ["Nobody's ever been able to tell me", "that it isn't."], "Looked it up. It isn't.", "They looked it up. For me. That's a trip to a library."],
		["WHY IS THE MOON OUT WHEN I LOOK?", ["Every time. EVERY time. That's not", "astronomy. That's attention."], "It's out for me too.", "\"For me too.\" So they look up. At night."]]
	const HIT := 3
	var at := 0
	var slide := 0.0
	var way := 1.0
	var said := "Seven pages, off the top. One of them's been marked a lot harder than the rest."
	var found := false
	var seen := {0: true}

	func matters() -> int: return 0

	func auto() -> void:
		at = HIT
		_take()

	func _turn(by: int) -> void:
		at = posmod(at + by, PAGES.size())
		way = signf(by)
		slide = 1.0
		seen[at] = true
		Sound.play("paper", -8.0)

	func _take() -> void:
		if at == HIT:
			found = true
			said = "That pen's gone right through. It's been folded up small, and it's been opened a hundred times."
			Sound.play("clue")
			end(1.0, 2.6)
		else:
			said = PAGES[at][3]
			Sound.play("tick", -6.0)

	func step(dt: float) -> void:
		slide = maxf(0.0, slide - dt * 4.5)

	func _input(e: InputEvent) -> void:
		if ended or found or t < 0.5: return
		if e.is_action_pressed("g_left"): _turn(-1)
		elif e.is_action_pressed("g_right"): _turn(1)
		elif Mini.pressed(e):
			if e is InputEventMouseButton:
				var x := mouse_at(e).x - area.get_center().x
				if absf(x) > 270.0: _turn(int(signf(x)))
				else: _take()
			else: _take()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("A GREEN PEN", "Left and right: turn the pages. %s: that's the one that mattered." % Controls.key("use"))
		var green := Color("1f8a4a")
		var ink := Color("2a2824")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 366))
		draw_rect(r, Color("5a4634"))
		for i in 6: draw_rect(Rect2(r.position + Vector2(0, 58 + i * 61), Vector2(840, 2)), Color("4c3a2a"))
		for i in 3: # the rest of them, underneath
			draw_rect(Rect2(r.position + Vector2(166 + i * 6, 16 - i * 3 + 6), Vector2(520, 340)), Color("d8d2c0").darkened(0.06 * i))
		var p := Rect2(r.position + Vector2(160 + slide * 60.0 * way, 14), Vector2(520, 342))
		draw_rect(p, Color("f4efe0"))
		for sx: float in [-1.0, 1.0]:
			var c := Vector2(r.get_center().x + sx * 350.0, r.get_center().y)
			draw_colored_polygon(PackedVector2Array([c + Vector2(sx * 24, 0), c + Vector2(-sx * 10, -30), c + Vector2(-sx * 10, 30)]), Color("e8d8b0", 0.85))
		var q: Array = PAGES[at]
		text(p.position + Vector2(24, 34), "TruthHound_88", 19, Color("6a665c"), Kit.pc)
		text(p.position + Vector2(24, 74), q[0], mini(27, int(780.0 / q[0].length() * 1.18)), ink, Kit.bold)
		if at == HIT: # it's been carried about
			for f: float in [0.33, 0.66]: draw_line(p.position + Vector2(p.size.x * f, 0), p.position + Vector2(p.size.x * f, p.size.y), Color("d4ccb4"), 3)
			draw_line(p.position + Vector2(0, p.size.y * 0.5), p.position + Vector2(p.size.x, p.size.y * 0.5), Color("d4ccb4"), 3)
		for i in (q[1] as Array).size():
			var y := 122.0 + i * 38.0
			text(p.position + Vector2(24, y), q[1][i], 23, ink)
			if at == HIT or i == (q[1] as Array).size() - 1:
				var w := minf(Kit.ui.get_string_size(q[1][i], HORIZONTAL_ALIGNMENT_LEFT, -1, 23).x, 470.0)
				for k in 3 if at == HIT else 1:
					var l := PackedVector2Array()
					for j in 13: l.append(p.position + Vector2(24 + w * j / 12.0, y + 6 + k * 3 + sin(j * 2.1 + k * 1.7 + at) * 1.6))
					draw_polyline(l, green, 4.0 if at == HIT else 2.0)
		if at == HIT:
			middle(p.position + Vector2(260, 306), q[2], 66, green, Kit.hand)
			for k in 3: draw_line(p.position + Vector2(196, 316 + k * 5), p.position + Vector2(326, 313 + k * 6), green, 5)
			draw_circle(p.position + Vector2(330, 316), 7, Color("5a4634")) # right through
		else:
			text(p.position + Vector2(496.0 - Kit.hand.get_string_size(q[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 34).x, 286), q[2], 34, green, Kit.hand)
		text(p.position + Vector2(24, 326), "%d of %d" % [at + 1, PAGES.size()], 18, Color("8a8474"))
		middle(Vector2(area.get_center().x, area.position.y + 462), said, mini(23, int(1750.0 / maxf(1.0, said.length()))), UI.AMBER if found else UI.TEXT)


class Swallow extends Mini:
	## Rex gets things wrong, and he's not allowed to say so. Hold to bite down on it. He's got to breathe, too.
	const WRONG := [["Two of the nine continents are missing.", "SEVEN! There are SEVEN!"], ["The Moon is, of course, a star.", "It's a rock. I've BEEN there!"], ["Bees can't see the color bee.", "That isn't a COLOR!"],
		["The pyramids were built in 1961.", "By whom? With WHAT?"], ["That's a fedora you're wearing.", "It's a TRILBY! The brim's NARROW!"], ["Ranch is only mayonnaise that gave up.", "TAKE THAT BACK."]]
	var n := 0
	var urge := 0.15
	var air := 1.0
	var clock := 0.0
	var slips := 0
	var burst := 0.0
	var words := ""

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func bad() -> bool: # he's in the middle of being wrong
		return clock > 0.9 and clock < 3.9

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		if burst > 0.0:
			burst -= dt
			if burst <= 0.0: _next()
			return
		clock += dt
		var held := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		var k := Settings.by(0.72, 1.0)
		air = clampf(air + (-0.3 * k if held else 0.42) * dt, 0.0, 1.0)
		urge = clampf(urge + ((0.5 + n * 0.055) * k if bad() else -0.16) * dt - (0.62 * dt if held and air > 0.0 else 0.0), 0.0, 1.0)
		if fmod(t, 0.5) < dt and urge > 0.6: Sound.play("tick", -8.0, 1.0 + urge)
		if urge >= 1.0 or (air <= 0.0 and held):
			burst = 2.0
			slips += 1
			words = WRONG[n][1] if urge >= 1.0 else "HHHHHHHHH! ...Sorry. I forgot to breathe."
			Sound.play("slam")
			urge = 0.1
			air = 1.0
		elif clock > 4.9: _next()

	func _next() -> void:
		clock = 0.0
		n += 1
		if n >= WRONG.size():
			n = WRONG.size() - 1
			clock = 0.0
			Sound.play("ding")
			end(1.0 - slips / 6.0, 0.7)

	func _draw() -> void:
		frame("JUST NOD", "Hold %s to bite your tongue. Let go to breathe." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("241c34"))
		for i in 7: draw_rect(Rect2(r.position + Vector2(i * 120, 0), Vector2(60, 330)), Color("2c2340"))
		draw_rect(Rect2(r.position + Vector2(0, 330), Vector2(840, 90)), Color("18131f"))
		var q := r.position + Vector2(230, 200) # Rex, pleased with himself
		var bob := sin(t * 9) * 3 if bad() else 0.0
		draw_rect(Rect2(q + Vector2(-62, 70), Vector2(124, 96)), Color("b89a60")); draw_colored_polygon(PackedVector2Array([q + Vector2(-34, 62), q + Vector2(34, 62), q + Vector2(6, 100)]), Color("c8382e"))
		draw_circle(q + Vector2(0, bob), 58, Color("d89a68")); draw_circle(q + Vector2(-4, -42 + bob), 50, Color("e8e8ec")); draw_circle(q + Vector2(0, 4 + bob), 50, Color("d89a68"))
		for sx: float in [-1.0, 1.0]: draw_circle(q + Vector2(sx * 18, -6 + bob), 6, Color.BLACK)
		draw_rect(Rect2(q + Vector2(-20, 24 + bob), Vector2(40, 6 + absf(sin(t * 11)) * 14 if bad() else 7.0)), Color("ffffff"))
		var p := r.position + Vector2(610, 200) # and him, not
		var held := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		var hot := maxf(urge, 1.0 - air)
		var j := Vector2(randf_range(-1, 1), randf_range(-1, 1)) * urge * 6.0
		var skin := Color("ecc4aa").lerp(Color("e8584a") if urge > 1.0 - air else Color("9a7ad0"), hot * 0.8)
		draw_circle(p + Vector2(0, 130), 84, Color("2b2a30")); draw_circle(p + j, 62 + hot * 8, skin); draw_circle(p + j + Vector2(0, 46), 42, Color("6a4a2c")); draw_circle(p + j + Vector2(0, 26), 42, skin)
		if not Worn.on(self, p + j + Vector2(0, -42), 184): draw_rect(Rect2(p + j + Vector2(-92, -56), Vector2(184, 14)), Color("2a2830")); draw_rect(Rect2(p + j + Vector2(-50, -108 - urge * 12), Vector2(100, 54)), Color("2a2830"))
		for sx: float in [-1.0, 1.0]:
			draw_circle(p + j + Vector2(sx * 24, -10), 17, Color("20202a")); draw_circle(p + j + Vector2(sx * 24, -10), 14, Color.WHITE); draw_circle(p + j + Vector2(sx * 24 - 6, -10), 5, Color.BLACK)
		if burst > 0.0: draw_circle(p + j + Vector2(0, 32), 19, Color("5a1a20"))
		elif held: draw_line(p + j + Vector2(-20, 32), p + j + Vector2(20, 32), Color("5a1a20"), 5)
		else: draw_arc(p + j + Vector2(0, 38), 13, PI * 1.15, PI * 1.85, 10, Color("5a1a20"), 4)
		if clock > 0.4 or burst > 0.0:
			var mine := burst > 0.0
			var f := Rect2(r.position + Vector2(420 if mine else 30, 18), Vector2(390 if mine else 430, 50))
			draw_rect(f, Color("fffbe8") if not mine else Color("ffd8c8"))
			var ws := words if mine else "\"%s\"" % WRONG[n][0]
			middle(f.get_center() + Vector2(0, 8), ws, mini(22, int(740.0 / maxf(1.0, ws.length()) * 1.05)), Color("1a1a20"), Kit.bold)
		text(r.position + Vector2(24, 362), "WELL, ACTUALLY", 20, UI.TEXT, Kit.bold); bar(r.position + Vector2(220, 348), 590, urge, Color("ff6a5a") if urge > 0.65 else UI.AMBER)
		text(r.position + Vector2(24, 396), "AIR", 20, UI.TEXT, Kit.bold); bar(r.position + Vector2(220, 382), 590, air, Color("8ad8e8") if air > 0.3 else Color("c88aff"))


class Telly extends Mini:
	## What they made out of him. It goes by on its own, or a press at a time.
	const SHOTS := [["title", "WHAT ARE THEY HIDING?", "With Rex Verity"], ["norb", "NORBERT PLUNKET, 34", "\"I've got a... down there.\""], ["norb", "LOCAL EXPERT (BASEMENT)", "\"Somebody had to... bite... my mother.\""], ["steve", "HE CALLS HIMSELF \"STEVE\"", "\"I feel tired. Like YOU.\""],
		["ida", "WHAT DOES SHE KNOW?", "\"The bus, dear.\" [SCARY NOISE]"], ["lane", "AND THEN, THIS", "\"It's thir...\" \"It's thir...\" \"IT'S THIR...\""], ["rex", "TOMORROW. NINE O'CLOCK.", "\"We go through that door. LIVE.\""]]
	var n := 0
	var since := 0.0

	func auto() -> void:
		end()

	func _on() -> void:
		if n >= SHOTS.size() - 1:
			Sound.play("static", -6.0)
			end(1.0, 0.3)
			return
		n += 1
		since = 0.0
		Sound.play(["static", "thunder", "slam"][n % 3], -8.0)

	func step(dt: float) -> void:
		since += dt
		if not ended and since > 5.5: _on()

	func _input(e: InputEvent) -> void:
		if ended or since < 0.5 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		_on()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.8))
		var c := size / 2
		draw_line(c + Vector2(-20, -290), c + Vector2(-130, -372), Color("a8a8ae"), 5); draw_line(c + Vector2(20, -290), c + Vector2(110, -376), Color("a8a8ae"), 5)
		draw_style_box(_wood(), Rect2(c - Vector2(470, 300), Vector2(940, 600)))
		var r := Rect2(c - Vector2(430, 262), Vector2(720, 520))
		draw_rect(r.grow(10), Color("101014")); draw_rect(r, Color("1a2440"))
		for i in 3: draw_circle(c + Vector2(382, -190 + i * 90), 30, Color("c8b890")); draw_line(c + Vector2(382, -190 + i * 90), c + Vector2(382, -190 + i * 90) + Vector2.from_angle(i * 1.3 - 1.0) * 26, Color("3a2a1a"), 6)
		for i in 9: draw_rect(Rect2(c + Vector2(346, 90 + i * 15), Vector2(72, 6)), Color("2a1c10"))
		var q: Array = SHOTS[n]
		var m := r.get_center()
		var z := 1.0 + since * 0.05
		match q[0]:
			"title":
				for i in 40: draw_circle(r.position + Vector2(fmod(i * 137.0, 720), fmod(i * 71.0, 420)), 2, Color.WHITE)
				draw_circle(m + Vector2(200, -120), 54, Color("e8e4d0")); draw_colored_polygon(PackedVector2Array([m + Vector2(-60, 30), m + Vector2(60, 30), m + Vector2(190, 200), m + Vector2(-190, 200)]), Color("8affc8", 0.25)); draw_circle(m + Vector2(0, 6), 46, Color("9aa8b0")); draw_rect(Rect2(m + Vector2(-120, 4), Vector2(240, 24)), Color("7a8890"))
			"norb":
				draw_rect(r, Color("24140e"))
				var p := m + Vector2(0, 10)
				_bust(r, p + Vector2(0, 230), 180, Color("15141a")); draw_circle(p, 110 * z, Color("c89a80")); draw_circle(p + Vector2(0, 80), 76 * z, Color("4a3018")); draw_circle(p + Vector2(0, 40), 78 * z, Color("c89a80")); draw_rect(Rect2(p + Vector2(-165, -112) * z, Vector2(330, 24) * z), Color("17161c")); draw_rect(Rect2(p + Vector2(-90, -205) * z, Vector2(180, 96) * z), Color("17161c"))
				for sx: float in [-1.0, 1.0]: draw_circle(p + Vector2(sx * 44, -20), 32, Color("17161c")); draw_circle(p + Vector2(sx * 44, -20), 27, Color.WHITE); draw_circle(p + Vector2(sx * 44 + sin(since * 6) * 8, -20), 8, Color.BLACK)
				draw_circle(p + Vector2(0, 56), 14 + absf(sin(since * 8)) * 12, Color("4a1418"))
			"steve":
				draw_rect(r, Color("2a3a2a"))
				_bust(r, m + Vector2(0, 260), 190, Color("b09a70")); draw_circle(m, 105 * z, Color("a48cc4")); draw_rect(Rect2(m + Vector2(-135, -96) * z, Vector2(270, 18) * z), Color("201a18")); draw_circle(m + Vector2(0, -110) * z, 66 * z, Color("201a18"))
				for sx: float in [-1.0, 1.0]: draw_circle(m + Vector2(sx * 42, -10), 28, Color.WHITE); draw_circle(m + Vector2(sx * 42, -10), 9, Color.BLACK)
				draw_rect(Rect2(m + Vector2(-46, 40), Vector2(92, 14)), Color("3a2418"))
			"ida":
				draw_rect(r, Color("3a2030"))
				for i in 9: var x := r.position.x + 60 + i * 75; draw_circle(Vector2(x, m.y + 60), 24, Color("e0b090")); draw_colored_polygon(PackedVector2Array([Vector2(x - 28, m.y + 48), Vector2(x + 28, m.y + 48), Vector2(x, m.y - 60)]), Color("c8382e")); draw_rect(Rect2(x - 26, m.y + 80, 52, 60), Color("3a5a8a"))
				draw_arc(Vector2(r.position.x + 60 + fmod(since * 1.4, 9.0) * 75, m.y + 40), 60, 0, TAU, 24, Color("ff3a2a"), 7)
			"lane":
				draw_rect(r, Color("0e0c14")); draw_rect(Rect2(m + Vector2(-90, -150) * z, Vector2(180, 320) * z), Color("4a3a2a")); draw_circle(m + Vector2(64, 20) * z, 10, Color("d8b050")); middle(m + Vector2(0, -60), "13", int(76 * z), Color("e8d8a0"), Kit.bold)
			"rex":
				draw_rect(r, Color("1a1430")); _bust(r, m + Vector2(0, 260), 190, Color("b89a60")); draw_circle(m + Vector2(-6, -60) * z, 100 * z, Color("e8e8ec")); draw_circle(m + Vector2(0, 14) * z, 98 * z, Color("d89a68")); draw_colored_polygon(PackedVector2Array([m + Vector2(-70, 110), m + Vector2(70, 110), m + Vector2(12, 190)]), Color("c8382e"))
				for sx: float in [-1.0, 1.0]: draw_circle(m + Vector2(sx * 38, 0), 11, Color.BLACK); draw_line(m + Vector2(sx * 60, -34), m + Vector2(sx * 20, -26), Color("c8c8cc"), 9)
				draw_line(m + Vector2(-26, 58), m + Vector2(26, 54), Color("6a2a20"), 7)
		draw_rect(Rect2(r.position + Vector2(0, 396), Vector2(720, 86)), Color("a8241c")); draw_rect(Rect2(r.position + Vector2(0, 390), Vector2(720, 6)), Color.WHITE)
		text(r.position + Vector2(20, 432), q[1], 32, Color.WHITE, Kit.bold); text(r.position + Vector2(20, 468), q[2], 25, Color("ffe8c0"))
		for y in range(0, 520, 4): draw_rect(Rect2(r.position + Vector2(0, y), Vector2(720, 1)), Color(0, 0, 0, 0.22))
		if since < 0.18:
			for i in 90: draw_rect(Rect2(r.position + Vector2(randf() * 680, randf() * 510), Vector2(40, 6)), Color(1, 1, 1, randf() * 0.6))

	## Somebody's shoulders, as far down as the screen goes, and not out over the front of the set.
	func _bust(r: Rect2, at: Vector2, big: float, c: Color) -> void:
		var low := asin(clampf((r.end.y - at.y) / big, 0.0, 1.0))
		var l := PackedVector2Array()
		for i in 33: l.append(at + Vector2.from_angle(lerpf(PI - low, TAU + low, i / 32.0)) * big)
		draw_colored_polygon(l, c)

	func _wood() -> StyleBoxFlat:
		var b := StyleBoxFlat.new()
		b.bg_color = Color("6a452a"); b.set_corner_radius_all(26); b.set_border_width_all(6); b.border_color = Color("43290f")
		return b
