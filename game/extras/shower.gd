class_name Shower
extends RefCounted
## The Great Shower. He's been washing at the kitchen sink since summer, and Mom wants it back. It's a boss fight, and he's bringing a duck.
## It runs from the case "shower", from chapter two on. Afterwards the tub will have him again any time, and it keeps his best.
## The place "shower" is his own bathroom, the way it looks from in there.

const ASIDES := ["sh"]
const MOM := "Mom"
const BOSS := "The Great Shower"
const NAMES := {"The Great Shower": "8ad8f0"}
const LOOKS := {"The Great Shower": {"skin": "b8c8d0", "hair": "9aa8b0", "hair_style": "ring", "hat": "sh_head", "top": "8ab8c8", "legs": "8ab8c8", "tall": 1.0}}
const PLACES := {"shower": {"door": "mat", "zoom": 13.0, "clock": "IT'S TIME", "notes": [[15, 27, "The mat. SAFE"], [6, 13, "HOT"], [24, 13, "COLD"], [15, 7, "IT"]]}}
const MEDALS := {"sh_clean": ["The Order Of The Bath", "It's a rubber duck, on a ribbon. I've EARNED that duck.", "Beat the Great Shower."], "sh_moods": ["Weatherproof", "I've seen it at its worst. It's seen ME at mine.", "Get through all seven of the Great Shower's moods with the hat mostly dry."]}
## Once it's been beaten it comes back in a different mood every time: what it's called, and what it says about it.
const MOODS := {
	"drip": ["LOW PRESSURE", "TODAY I AM MOSTLY DRIPS.", "Big slow ones. They don't MISS, they just take a while."],
	"steam": ["A LOT OF STEAM", "FIND ME.", "I can't see my own hat."],
	"soap": ["SOAP ON THE FLOOR", "MIND YOUR STEP.", "I've got no grip. I've got no grip on anything."],
	"side": ["THE ONE ON THE HOSE", "I BROUGHT MY BROTHER.", "There's one coming in from the side."],
	"flush": ["SOMEBODY KEEPS FLUSHING", "I DO NOT CONTROL THIS.", "It goes slow, and then it goes fast."],
	"dark": ["THE BULB'S GONE", "BOO.", "It's all right. I'm used to it. I live in a basement."],
	"duck": ["THE DUCK'S IN CHARGE", "WHOSE DUCK IS THAT.", "The Sergeant's fetching the suds. I just have to stand near his beak."]}
const CASES := [
	{"id": "shower", "from": 2, "sticker": "slime", "post": ["WATER PRESSURE DROPS ACROSS TOWN", "Two hour event \"not a burst main\"", "Residents of Maple Street reported low pressure, steam, and singing. The water company sent a man. He stood in the street with his hat off. \"I didn't like to interrupt,\" he said. He has asked if there's one on Thursday."], "title": "The Great Shower", "lead": "I wash at the kitchen sink. Like a COWBOY. Mom's shut the kitchen. She's got a chart. I've been told there's something I have to do, and it's in the bathroom.",
		"stops": [
			{"at": "@Mom", "place": "pudding", "hint": "Mom's in the kitchen. She's standing in front of the sink. With her arms out.", "talk": [["Mom", "Norbert, honey. Step away from the sink."], ["Norb", "I'm having my wash."], ["Mom", "I know, hon. You've been having it since the summer. I've got a colander to do."], ["Norb", "PRESIDENTS washed in a basin."], ["Mom", "We've got a shower, hon. You haven't been near it for forty one days. I've done a chart."], ["Norb", "That's a very HIGH bar."], ["Mom", "There'll be no more tenders in this house till you've been in that shower."], [null, "thunder"], ["Norb", "...You wouldn't."], ["Mom", "It's bathing or it's bologna."]], "story": "sh_out"}],
		"at": "pc", "place": "basement", "hint": "Write it up, on the computer, while I'm still warm. The world should know what's in there.", "talk": [["Norb", "I've been inside. I was in there for two hours. I've looked right up into the holes."], ["Norb", "So why have I been scared of it since I was twelve?"]],
		"q": ["There's something in the WATER. It THINKS", "It's the only room with no SCREEN", "The duck"], "right": 1,
		"wrong": ["I had it tested. It's water. The lab wrote \"PLEASE STOP\".", "", "The duck's been nothing but good to me."],
		"after": [["Norb", "Everywhere else I've got something on. The radio. The other radio. Forty tabs."], ["Norb", "You can't take a screen in there. I've tried. It's just you, and a noise, and everything you've ever said."], ["Norb", "And then I sort of... sang over it."], ["Norb", "...I had four good ideas in there. FOUR. I had to write them in the steam."]],
		"truth": "It isn't the water. It's the quiet. It's the one room in the house where there's nobody in there but me. He turned out to be all right. He's got a decent TENOR.", "end": "There was a dry cleaning ticket on the back of the bathroom door. \"ONE SUIT. LET OUT AT THE MIDDLE. READY TUESDAY. N.P.\" Whose SUIT?"},
]
const OUT := [["sh_ida", "Get out of it: ask Mrs. Hendershot", "She's got a hose. That's OUTSIDE water. It might count.", "@Mrs. Hendershot"], ["sh_law", "Get out of it: ask the Sheriff", "She can't just take a man's sink. There'll be a law.", "@Sheriff Buckley"], ["sh_note", "Get out of it: ask Ms. Quill", "The library's got a book for everything. There'll be one about how a sink's BETTER for you.", "@Ms. Quill"]]
const KIT := [["sh_k_towel", "Get ready: a towel", "There's one on the end of Mom's bed. It's the GOOD one.", "mombed"], ["sh_k_soap", "Get ready: soap", "Mom's dresser. There's a little shell. It's for guests.", "momdresser"], ["sh_k_duck", "Get ready: somebody to go in with", "Down the back of the couch. He's been there since I was six.", "couch"]]
const FIGHT := [["sh_f_knobs", "The first trial: Hot and Cold", "Try the two knobs. Neither of them means what it says.", "sh_hot"], ["sh_f_spray", "The second trial: the Rain", "Look up at the shower head. It's got two hundred eyes.", "sh_head"], ["sh_f_hair", "The last trial: the Bottle", "\"LATHER. RINSE. REPEAT.\" It never says when to stop.", "sh_bottle"]]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("shower")
static func medal(id: String) -> bool: return box().get("beaten", false) if id == "sh_clean" else id == "sh_moods" and moods().size() >= MOODS.size()
## The moods he's got through, with the hat mostly dry.
static func moods() -> Array:
	var b := box()
	if not b.get("moods") is Array: b["moods"] = []
	return b["moods"]
static func by(gentle: float, regular: float) -> float: return ConGames.by(gentle, regular)
static func steps(st: Story) -> Array: return Shower.new(st)._steps()


func say(who: String, words: String) -> void: await s.say(who, words)


func talk(l: Array) -> void: await ConCon.new(s).talk(l)


func ask(l: Array) -> int:
	g.lock()
	s.right = 0
	var i := await g.ask(l)
	s.right = -1
	g.hush()
	g.loose()
	return i


static func play(which: String, o := {}) -> Mini: return {"downwind": Downwind, "knobs": Knobs, "spray": Spray, "bottle": Bottle}[which].new(o)


# ================================================================ in there

static func place(key: String, p: Place) -> void:
	if key != "shower": return
	p.size_up("shower", 30, 32, Color("9fc4cc"), 14)
	p.sky = false
	p.tint = Color("b8dce8")
	p.glow = 0.55
	p.tune = "tense"
	p.ground(0, 0, 30, 22, Color("c8dce0"), 14)
	p.ground(12, 22, 6, 10, Color("d87a90"), 4)
	p.ground(10, 10, 10, 9, Color("8ab4c0"), 14)
	p.spots = {"mat": Vector3(15.0, 0, 28.6), "arena": Vector3(15.0, 0, 18.0), "hot": Vector3(8.6, 0, 14.6)}
	p.put("sh_head", 15.0, 5.4, 0, {}, Places.u("sh_head", "It", "", {"reach": 3.6}))
	p.put("sh_knob", 5.6, 12.0, 40, {"t": "HOT", "c": "d8483a"}, Places.u("sh_hot", "The pillar of Hot", "", {"reach": 2.6}))
	p.put("sh_knob", 24.4, 12.0, 45, {"t": "COLD", "c": "3a7ad8"}, Places.u("sh_cold", "The pillar of Cold", "It says cold. It was scalding in 1998. I've never forgiven it.", {"reach": 2.6}))
	p.put("sh_bottle", 23.4, 19.0, 50, {}, Places.u("sh_bottle", "The Bottle", "", {"reach": 2.4}))
	p.put("sh_soap", 6.6, 19.4, 20, {}, Places.u("sh_soaplook", "The guest soap", "It's shaped like a shell. No guest has ever dared. I'm the first man to see its other side."))
	p.put("sh_drain", 15.0, 14.6, 0, {}, {"free": true})
	p.put("sh_ducky", 20.0, 24.6, 300, {}, Places.u("sh_ducky", "Sergeant Quackers", "He was smaller outside. He's looking right at it. He's not blinking."))
	for i in 4: p.put("sh_curtain", 1.6, 5.0 + i * 5.4, 90, {}, {"free": true})
	for i in 5: p.put("sh_curtain", 4.4 + i * 5.4, 1.6, 0, {}, {"free": true})
	for q: Array in [[9.4, 24.6, 60], [22.6, 27.8, 20]]: p.put("sh_puddle", q[0], q[1], q[2], {}, {"free": true})
	for q: Array in [[15, 27, "ffe8e0", 1.0], [15, 15, "d0f0ff", 1.1], [6, 14, "ffb0a0", 0.9], [24, 14, "a0c0ff", 0.9], [15, 8, "c0f0ff", 1.2], [23, 20, "e0ffd8", 0.7], [7, 20, "ffe8f0", 0.6]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 11.0}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sh_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var steel := Color("b8c4ca"); var dark := Color("2a3036"); var white := Color("f4f4ee"); var water := Color("8ad8f0")
	match kind:
		"sh_head": # what it looks like from underneath
			m.size = v.call(5.0, 6.0, 1.6)
			m.box(v.call(0, 2.6, -0.6), v.call(1.3, 5.2, 0.5), steel).box(v.call(0, 0.3, 0), v.call(4.6, 0.6, 1.8), Color("d8e4e8"), 14).box(v.call(0, 0.8, -0.1), v.call(3.4, 0.5, 1.4), Color("d8e4e8"), 14)
			m.bar(v.call(0, 5.0, -0.6), v.call(0, 5.6, 0.5), 0.36, steel)
			m.at(v.call(0, 4.7, 1.0), v.call(-72, 0, 0)).cyl(z0, 1.7, 1.7, 0.4, steel, 0, 0.1, 26).cyl(v.call(0, 0.4, 0), 1.0, 0.6, 0.6, steel, 0, 0, 20).cyl(v.call(0, -0.02, 0), 1.55, 1.55, 0.03, dark, 0, 0, 26)
			for r in 4:
				for i in 5 + r * 5: m.ball(v.call(cos(i * TAU / (5 + r * 5)) * (0.3 + r * 0.37), -0.05, sin(i * TAU / (5 + r * 5)) * (0.3 + r * 0.37)), v.call(0.055, 0.04, 0.055), water, 0, 1.6)
			m.at()
			for x: float in [-1.0, 1.0]: m.ball(v.call(x * 1.5, 1.35, 0.5), v.call(0.32, 0.32, 0.32), Color("e8c050"), 0, 0.2).bar(v.call(x * 1.5, 1.0, 0.5), v.call(x * 0.5, 2.6, -0.3), 0.14, steel)
			m.light(v.call(0, 3.6, 2.4), Color("a0e8ff"), 1.6, 9.0)
		"sh_knob":
			m.size = v.call(2.0, 3.6, 2.0)
			var c := Color(o.get("c", "d8483a"))
			m.cyl(z0, 1.1, 0.9, 0.5, Color("d8e4e8"), 14, 0, 18).cyl(v.call(0, 0.5, 0), 0.55, 0.55, 2.2, steel, 0, 0, 16)
			m.at(v.call(0, 3.1, 0.2), v.call(75, 0, 0)).cyl(z0, 0.6, 0.6, 0.4, steel, 0, 0.1, 18)
			for i in 4: m.bar(v.call(0, 0.3, 0), v.call(cos(i * TAU / 4 + 0.4) * 1.15, 0.3, sin(i * TAU / 4 + 0.4) * 1.15), 0.2, steel).ball(v.call(cos(i * TAU / 4 + 0.4) * 1.15, 0.3, sin(i * TAU / 4 + 0.4) * 1.15), v.call(0.26, 0.26, 0.26), steel)
			m.cyl(v.call(0, 0.4, 0), 0.5, 0.45, 0.14, c, 0, 0.7, 18).at().say(v.call(0, 1.6, 0.6), z0, o.get("t", ""), 0.5, c.lightened(0.3), "title").light(v.call(0, 3.0, 1.4), c.lightened(0.3), 1.0, 5.0)
		"sh_bottle":
			m.size = v.call(2.0, 4.2, 1.4)
			m.soft(v.call(0, 1.6, 0), v.call(2.0, 3.2, 1.3), 0.3, Color("5aa86a")).cyl(v.call(0, 3.2, 0), 0.5, 0.45, 0.5, white, 0, 0, 16).box(v.call(0, 1.7, 0.66), v.call(1.6, 1.9, 0.04), white)
			for i in 3: m.say(v.call(0, 2.25 - i * 0.5, 0.7), z0, ["LATHER", "RINSE", "REPEAT"][i], 0.36, dark if i < 2 else Color("c83a32"), "title")
			m.light(v.call(0, 2.4, 1.6), Color("c8ffd0"), 0.6, 4.0)
		"sh_soap":
			m.size = v.call(2.4, 0.9, 1.7)
			m.ball(v.call(0, 0.35, 0), v.call(1.2, 0.5, 0.85), Color("f0b8c8"))
			for i in 7: m.bar(v.call(-0.95 + i * 0.317, 0.72 - absf(i - 3) * 0.09, 0.55), v.call(-0.2 + i * 0.067, 0.75, -0.62), 0.06, Color("f8d0dc"))
		"sh_drain":
			m.size = z0
			m.cyl(v.call(0, 0.005, 0), 1.5, 1.5, 0.02, steel, 0, 0, 24)
			for r in 3:
				for i in 6 + r * 5: m.cyl(v.call(cos(i * TAU / (6 + r * 5)) * (0.4 + r * 0.4), 0.022, sin(i * TAU / (6 + r * 5)) * (0.4 + r * 0.4)), 0.12, 0.12, 0.01, dark, 0, 0, 8)
		"sh_ducky":
			m.size = v.call(1.8, 2.0, 1.8)
			var y := Color("ffd23a")
			m.ball(v.call(0, 0.65, 0), v.call(0.9, 0.65, 1.0), y).ball(v.call(0, 1.6, 0.4), v.call(0.55, 0.55, 0.55), y).ball(v.call(0, 0.95, -0.95), v.call(0.3, 0.24, 0.4), y).ball(v.call(0, 1.5, 0.98), v.call(0.26, 0.1, 0.24), Color("f08030"))
			for x: float in [-1.0, 1.0]: m.ball(v.call(x * 0.86, 0.75, -0.05), v.call(0.16, 0.36, 0.56), y.darkened(0.08)).ball(v.call(x * 0.24, 1.76, 0.85), v.call(0.08, 0.1, 0.05), dark)
		"sh_duck": # the size he is really
			m.size = v.call(0.3, 0.3, 0.3)
			var y := Color("ffd23a")
			m.ball(v.call(0, 0.08, 0), v.call(0.12, 0.09, 0.14), y).ball(v.call(0, 0.21, 0.05), v.call(0.08, 0.08, 0.08), y).ball(v.call(0, 0.2, 0.14), v.call(0.04, 0.015, 0.035), Color("f08030"))
			for x: float in [-1.0, 1.0]: m.ball(v.call(x * 0.035, 0.235, 0.115), v.call(0.013, 0.016, 0.01), dark)
		"sh_curtain":
			m.size = z0
			for i in 18: m.cyl(v.call(-2.6 + i * 0.3, 0, sin(i * 1.7) * 0.1), 0.2, 0.18, 5.2, Color("f0c8d4") if i % 6 < 3 else Color("a8d8e0"), 15, 0, 8)
			m.bar(v.call(-2.8, 5.25, 0), v.call(2.8, 5.25, 0), 0.06, steel)
		"sh_puddle":
			m.size = z0
			m.cyl(v.call(0, 0.006, 0), 0.9, 0.9, 0.006, Color("a8dcec"), 19, 0, 18).cyl(v.call(0.7, 0.006, 0.4), 0.5, 0.5, 0.006, Color("a8dcec"), 19, 0, 14)
		_: return false
	return true


## What he's got for a face, when he's talking.
static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "sh_head": return false
	var steel := Color("b8c4ca")
	m.bar(Vector3(0, y + 0.22, -0.12), Vector3(0, y - 0.1, 0.1), 0.09, steel)
	m.at(Vector3(0, y - 0.13, 0.3), Vector3(-80, 0, 0)).cyl(Vector3.ZERO, 0.3, 0.3, 0.05, steel, 0, 0.02, 26).cyl(Vector3(0, 0.05, 0), 0.24, 0.12, 0.12, steel, 0, 0, 20).cyl(Vector3(0, -0.006, 0), 0.27, 0.27, 0.01, Color("2a3036"), 0, 0, 26)
	for r in 3:
		for i in 6 + r * 6: m.ball(Vector3(cos(i * TAU / (6 + r * 6)) * (0.08 + r * 0.075), -0.012, sin(i * TAU / (6 + r * 6)) * (0.08 + r * 0.075)), Vector3(0.013, 0.01, 0.013), Color("8ad8f0"), 0, 1.6)
	m.at()
	return true


static func people(p: Place) -> void:
	if p.key == "pudding" and G.hero == "Norb" and G.special == "" and not p.things.has("sh_tub") and (box().get("beaten", false) or G.step_id == "sh_arm"):
		p.put("sh_duck", 18.4, 27.1, 20, {}, Places.u("sh_tub", "The tub", "", {"reach": 1.7, "y": 0.6, "free": true}))


static func verb(id: String) -> String:
	return {"sh_tub": "Have a shower", "sh_hot": "Turn it", "sh_head": "Look up", "sh_bottle": "Read the Bottle"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if not id.begins_with("sh_"): return false
	var c := Shower.new(st)
	if id == "sh_tub" and not G.step_id.begins_with("sh_"):
		await c.rematch()
		return true
	if id in ["sh_tub", "sh_hot", "sh_head", "sh_bottle"]:
		c.g.bark({"sh_tub": "Not without a towel, a soap, and a witness.", "sh_hot": "It says hot. We'll see.", "sh_head": "It's dripping. It's counting.", "sh_bottle": "I'm not reading ahead. I don't want to know how it ends."}[id])
		return true
	return false


## All three of them, one after the other, against the clock on the wall of his own dignity.
func rematch() -> void:
	var b := box()
	if await ask(["Get in", "Not today"]) == 1: return
	var sum := 0.0
	var left: Array = MOODS.keys().filter(func(q: String) -> bool: return q not in moods())
	var mood: String = left.pick_random() if not left.is_empty() else MOODS.keys().pick_random()
	if int(b.get("n", 0)) == 0: mood = "drip" # the gentle one first
	await talk([["The Great Shower", MOODS[mood][1]], ["Norb", MOODS[mood][2]]])
	for w: String in ["knobs", "spray", "bottle"]:
		var k: float = await g.play(play(w, {"mood": mood} if w == "spray" else {}))
		sum += k
		if w == "spray" and k >= 0.65 and mood not in moods():
			moods().append(mood)
			g.ui.toast("Mood: %s" % MOODS[mood][0].capitalize(), "%d of %d got through, with the hat on." % [moods().size(), MOODS.size()], UI.GREEN)
	b["n"] = int(b.get("n", 0)) + 1
	var was := float(b.get("best", 0.0))
	b["best"] = maxf(was, snappedf(sum, 0.01))
	Flyer.tell("tub", {"n": roundi(sum * 100)})
	Sound.play("win" if sum > was else "good")
	g.ui.toast("Clean: %d out of 300" % roundi(sum * 100), "My best ever. Somebody should be told." if sum > was else "Best: %d. I left a bit behind the ears." % roundi(was * 100), UI.AMBER)
	g.bark(Fresh.of(["I squeak. Listen. I squeak!", "I smell like a small pink shell. It's very DIGNIFIED.", "I'm pruney. I've got the hands of a wizard.", "I had another idea in there. It's gone. It was about hats.", "I sang a whole song. The tiles knew the harmony.", "The mirror's gone foggy. I look like a witness."]))
	G.save()


# ================================================================ how it goes

func _after(l: Array) -> String:
	for q: Array in l:
		if not G.did(q[0]): return q[3]
	return l[-1][3]


func _fetch(flag: String, lines: Array, item: String) -> void:
	if G.did(flag):
		g.bark("I've got what I came for.")
		return
	await talk(lines)
	if item != "":
		Sound.play("item")
		g.ui.toast(item, "", UI.GREEN)
	s.done(flag)


func _steps() -> Array:
	return [
	{"id": "sh_out", "aside": true, "no_cases": true, "place": "pudding", "spot": "porch", "turn": 90.0, "hour": 15.0, "title": ["MAPLE STREET, 3 PM. NO SINK.", "The Great Shower"], "goal": OUT[0][1], "sub": OUT[0][2], "goals": OUT, "need": ["sh_ida", "sh_law", "sh_note"], "at": func() -> String: return _after(OUT),
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "Bathing or bologna. My own mother."], ["Norb", "I'm perfectly clean. I do it at the sink, a bit at a time, with a cloth. That's how they do cathedrals."], ["Norb", "There'll be a way out of it. There's three people in this town who owe me a favor. They don't know they do."]]),
		"on": {
			"@Mom": func() -> void: await talk([["Mom", "The water's hot, hon. It's been hot since March."]]),
			"@Mrs. Hendershot": func() -> void:
				if G.did("sh_ida"):
					await talk([["Mrs. Hendershot", "Hose is still on, dear."], ["Norb", "I'm still DRY, Ida."]])
					return
				await talk([["Norb", "Ida. If somebody were to stand near your sprinkler. By accident. Would you sign something?"], ["Mrs. Hendershot", "Forty one days, dear."], ["Norb", "What is?"], ["Mrs. Hendershot", "I've got it in the book. \"September the fifth. Bathroom light, on. Shouting. Bathroom light, off.\""], ["Norb", "It STARTED it."], ["Mrs. Hendershot", "I've got a hose here. Hold still."], [null, "splash"], ["Norb", "IDA!"], ["Mrs. Hendershot", "That was the gnomes, dear. They're ahead of you in the line."]])
				s.done("sh_ida"),
			"@Sheriff Buckley": func() -> void:
				if G.did("sh_law"):
					await talk([["Sheriff Buckley", "It's a family matter, son. I'm staying out of it. I've met your mother."]])
					return
				await talk([["Norb", "Dale. I've been at that sink since the summer. I've got squatter's rights."], ["Sheriff Buckley", "It's not a crime to wash in a sink, Norbert. I looked into it."], ["Norb", "HA!"], ["Sheriff Buckley", "I looked into it because your mother called."], ["Norb", "What did she say?"], ["Sheriff Buckley", "She said you'd be along at ten past, and would I be kind about it."]])
				s.done("sh_law"),
			"@Ms. Quill": func() -> void:
				if G.did("sh_note"):
					await talk([["Ms. Quill", "Shh. It still ends the same way, Mr. Plunkett."]])
					return
				await talk([["Norb", "Have you got anything on how showers are BAD for you? It's for a friend. He's a cathedral."], ["Ms. Quill", "\"A History of Soap.\" Seven hundred pages."], ["Norb", "And how does it end?"], ["Ms. Quill", "Everyone lives longer."], ["Norb", "...Have you got a different one?"], [null, "stamp"], ["Norb", "You've stamped my sleeve. It says \"OVERDUE\"."], ["Ms. Quill", "Does it."]])
				s.done("sh_note")},
		"after": func() -> void:
			await talk([["Norb", "Nobody. NOBODY'S on my side. Not even the duck."], ["Norb", "...I'll just have to get the tenders another way."]])
			await g.ui.fade(1.0, 0.5)},

	{"id": "sh_wind", "aside": true, "no_cases": true, "place": "pudding", "spot": "living", "turn": 90.0, "hour": 18.0, "goal": "Get into the kitchen", "sub": "There's a plate on the table. I can hear it cooling. She can't see me.", "at": "table", "need": ["sh_caught"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([[MOM, "I'm only setting these on the counter. For nobody."], ["Norb", "Tenders. She's made tenders."], ["Norb", "And I don't NEED a shower. I found Dad's old aftershave. \"Stag At Dusk.\" It said to use a dab. I did a dab on everything."], ["Norb", "I can do this. I'm silent. I'm a shadow. ...I'm a shadow with a stag in it."]]),
		"on": {
			"@Mom": func() -> void: await talk([[MOM, "I'm not looking, hon. I don't need to look."]]),
			"table": func() -> void:
				var k := await g.play(Downwind.new())
				if k > 0.7: await talk([["Norb", "Every one. She never even turned around."], [MOM, "Put them back, honey."], ["Norb", "HOW?"], [MOM, "That's your father's aftershave, hon. I'd know it through a wall."]])
				else: await talk([[MOM, "Norbert."], ["Norb", "I'm the mailman."], [MOM, "The mailman doesn't smell like my wedding, honey."]])
				await talk([[MOM, "Sit down a second, hon."], [MOM, "It's only water. What is it you think's going to happen in there?"], ["Norb", "...It's loud. And then it's quiet."], [MOM, "I'll be right outside the door. I'll do my crossword."], ["Norb", "...The whole time?"], [MOM, "It's a big crossword."]])
				s.done("sh_caught")},
		"after": func() -> void: await g.ui.fade(1.0, 0.4)},

	{"id": "sh_arm", "aside": true, "no_cases": true, "place": "pudding", "spot": "hall", "turn": 0.0, "hour": 19.0, "title": ["MAPLE STREET, 7 PM.", "The Gathering Of Things"], "goal": KIT[0][1], "sub": KIT[0][2], "goals": KIT + [["sh_go", "Get in", "The bathroom's across the hall. It's humming. It knows.", "sh_tub"]], "need": ["sh_k_towel", "sh_k_soap", "sh_k_duck", "sh_go"], "at": func() -> String: return _after(KIT + [["sh_go", "", "", "sh_tub"]]),
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Norb", "Nobody goes in there without equipment."]]),
		"on": {
			"@Mom": func() -> void: await talk([[MOM, "Seven across. \"Long overdue.\" Six letters."], ["Norb", "Very FUNNY, mother."]]),
			"mombed": func() -> void: await _fetch("sh_k_towel", [["Norb", "The good towel. It's got an anchor on it. Nobody's dried anything on this since the bicentennial."], ["Norb", "It's a cape. I'm just saying what everybody's thinking."]], "The Good Towel"),
			"momdresser": func() -> void: await _fetch("sh_k_soap", [["Norb", "It's a shell. It's pink. There's a card: \"GUESTS ONLY\"."], ["Norb", "I've lived here thirty four years. I think I'm nearly a guest."]], "The Guest Soap"),
			"couch": func() -> void: await _fetch("sh_k_duck", [["Norb", "A pen. A pretzel. A smaller pretzel. ...There you are."], [null, "squeak"], ["Norb", "Sergeant Quackers. They told me you'd retired."], [null, "squeak"], ["Norb", "One last job, old friend."]], "Sergeant Quackers"),
			"sh_tub": func() -> void:
				if not (G.did("sh_k_towel") and G.did("sh_k_soap") and G.did("sh_k_duck")):
					g.bark("Not without a towel, a soap, and a witness.")
					return
				await talk([[MOM, "I'm just out here, hon."], ["Norb", "If I'm not back by nine, the forum password's \"TRILBY\". All capitals."], [MOM, "I know, honey. I pay for it."], [null, "door"], ["Norb", "...It's bigger than I remember."]])
				s.done("sh_go")},
		"after": func() -> void: await g.ui.fade(1.0, 0.9, Color("dff4ff"))},

	{"id": "sh_fight", "aside": true, "no_cases": true, "place": "shower", "spot": "mat", "turn": 180.0, "hour": 19.5, "title": ["IN THERE.", "Taker Of Hats"], "goal": FIGHT[0][1], "sub": FIGHT[0][2], "goals": FIGHT, "need": ["sh_f_knobs", "sh_f_spray", "sh_f_hair"], "at": func() -> String: return _after(FIGHT),
		"run": func() -> void:
			g.lock()
			g.norb.wear(bare())
			g.ui.fade(0.0, 1.2)
			g.cam(Vector3(15.0, 0, 8.0), 15.0)
			await g.wait(1.4)
			Sound.play("thunder")
			g.stage.shake = 0.6
			await say(BOSS, "FORTY ONE DAYS. YOU NEVER CALLED.")
			await say("Norb", "It talks. I knew it talked!")
			await say(BOSS, "drip.")
			await say("Norb", "...Did it say that, or was that ME?")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": {
			"sh_hot": _knobs, "sh_head": _spray, "sh_bottle": _bottle,
			"sh_ducky": func() -> void: await talk([[null, "squeak"], ["Norb", "He says to go for the handles."] if not G.did("sh_f_knobs") else ["Norb", "He says he's proud of me. He says not to let it go to my hat."]])},
		"after": func() -> void: await g.ui.fade(1.0, 1.0, Color("dff4ff"))},

	{"id": "sh_dry", "aside": true, "no_cases": true, "place": "pudding", "spot": "porch", "turn": 90.0, "hour": 21.6, "title": ["TWO HOURS LATER. THERE'S NO HOT WATER LEFT ON MAPLE STREET.", "Squeaky"], "goal": "See what the noise is", "sub": "There's people in the street. They've brought chairs.", "at": "@Mrs. Hendershot", "need": ["sh_done"],
		"cast": func() -> void:
			if G.place != "pudding": return
			for q: Array in [[MOM, 12.9, 34.9, 220], ["Mrs. Hendershot", 14.0, 38.2, 320], ["Regular Steve", 12.4, 38.8, 0], ["Sheriff Buckley", 15.6, 38.0, 310], ["Ms. Quill", 10.6, 38.6, 30], ["Kiran", 9.2, 38.0, 40]]: g.place.person(q[0], q[1], q[2], q[3], "cheer" if q[0] == "Regular Steve" else "stand"),
		"run": func() -> void:
			g.norb.wear(Game.norb_look())
			g.ui.fade(0.0, 0.9)
			await talk([[null, "cheer"], ["Norb", "What's everybody doing here?"], [MOM, "The window was open, hon."], ["Norb", "What window?"], [MOM, "You did eleven songs."]]),
		"on": {
			"@Mom": func() -> void: await talk([[MOM, "There he is. You did the high bit, hon. Your dad never got the high bit."]]),
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "YOU WENT INTO THE WATER BY CHOICE. AND YOU CAME OUT WITH A SONG. IS THAT WHERE THEY ARE KEPT."]]),
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "I came about the noise. I stayed for the second verse."]]),
			"@Ms. Quill": func() -> void: await talk([["Ms. Quill", "It was very loud, Mr. Plunkett. I didn't shush it."]]),
			"@Kiran": func() -> void: await talk([["Kiran", "Dude. Do you take requests?"]]),
			"@Mrs. Hendershot": func() -> void:
				await talk([["Mrs. Hendershot", "\"October. Norbert. Eleven songs.\" I've had to start a new page."], ["Mrs. Hendershot", "Do the one about the moon again, dear."], ["Norb", "That was private. That was for the duck."], [MOM, "Your dad used to sing in there. I'd do my crossword."], ["Norb", "Did you finish it?"], [MOM, "All but one."], ["Norb", "\"Long overdue.\" Six letters. It's SHOWER, mother."], [MOM, "So it is."], [null, "cheer"], [MOM, "There's tenders on the counter. I made double."]])
				s.done("sh_done")},
		"after": func() -> void:
			box()["beaten"] = true
			G.clean = 1.0
			g.ui.toast("Clean", "The tub's there whenever I want another round. It KNOWS me now.", UI.AMBER)
			await g.ui.fade(1.0, 0.5)
			G.flags["resume_spot"] = "kitchen"
			s.come_back()},
	]


## No coat. He's kept the hat on, and he's gone in in his swimming things.
static func bare() -> Dictionary:
	var l := Game.norb_look()
	for k: String in ["coat", "print", "sandals", "socks"]: l.erase(k)
	l.merge({"top": "3a5a8a", "pat": 9, "legs": "3a5a8a", "straps": "f4f4ee"}, true)
	return l


func _knobs() -> void:
	if G.did("sh_f_knobs"):
		g.bark("It's JUST right. I'm not touching it. Nobody touch it.")
		return
	await talk([[BOSS, "HOT IS COLD. COLD IS HOT. THERE IS A DELAY."], ["Norb", "How long a delay?"], [BOSS, "LONG ENOUGH."]])
	await g.play(Knobs.new())
	await talk([["Norb", "It's... nice. It's actually sort of nice."], [BOSS, "..."], ["Norb", "It didn't like that."]])
	s.done("sh_f_knobs")


func _spray() -> void:
	if not G.did("sh_f_knobs"):
		g.bark("Not till I've done the handles. It'd be RECKLESS. It'd be brisk.")
		return
	if G.did("sh_f_spray"):
		g.bark("It's just water now. It's just falling down.")
		return
	await talk([[BOSS, "GIVE ME THE HAT."], ["Norb", "NEVER."], [BOSS, "NOBODY WEARS A HAT IN HERE."], ["Norb", "Then nobody's ever been in here like me."], [null, "squeak"], ["Norb", "He says: keep moving."]])
	var k := await g.play(Spray.new())
	await talk([["Norb", "Dry. Bone dry. Everything else is soaked. But LOOK at that brim." if k > 0.6 else "It got the hat. It's all right. It's felt. It's felt worse."], ["Norb", "I'm two kinds of weather. I'm a wet DAY, with a dry bit on top."]])
	s.done("sh_f_spray")


func _bottle() -> void:
	if not G.did("sh_f_spray"):
		g.bark("\"LATHER.\" You can't lather dry. I know that much.")
		return
	if G.did("sh_f_hair"): return
	await talk([["Norb", "It's gone quiet. It's just the water, and... I hate this bit."], ["Norb", "This is where it all comes back. \"You too,\" I said. To a waiter. In 2009."], [BOSS, "AND THE SPEECH. IN EIGHTH GRADE."], ["Norb", "We're not talking about the speech."], [MOM, "You all right in there, hon?"], ["Norb", "...I'm fine, mother! I'm just reading a BOTTLE!"]])
	await g.play(Bottle.new())
	g.lock()
	Sound.play("splash")
	await say("Norb", "\"REPEAT.\" It wants me to go around forever. That's how it gets people.")
	await say("Norb", "Well, I've stopped. I just... stopped. You can DO that.")
	await say(BOSS, "...")
	await say(BOSS, "MOST PEOPLE DO.")
	await say("Norb", "...")
	await say("Norb", "It's a good echo in here, isn't it?")
	await say(BOSS, "I'VE BEEN TOLD IT IS.")
	await say("Norb", "La.")
	Sound.play("chime")
	await g.wait(0.7)
	await say("Norb", "LAAAAA.")
	g.stage.shake = 0.4
	Sound.play("win")
	await say("Norb", "Oh, I'm good.")
	g.hush()
	g.loose()
	s.done("sh_f_hair")


# ================================================================ the kitchen, and which way the aftershave's going

class Downwind extends Mini:
	## She can't see him. He mustn't be upwind. He's got half a bottle of aftershave on, and it goes where the fan blows it.
	const PLATES := [Vector2(150, 130), Vector2(720, 120), Vector2(430, 220), Vector2(180, 330), Vector2(690, 330)]
	const STOPS := [Vector2(300, 110), Vector2(600, 180), Vector2(540, 340), Vector2(290, 300), Vector2(440, 100)]
	var me := Vector2(60, 230)
	var mom := Vector2(300, 110)
	var to := 1
	var rest := 1.0
	var wind := 0.4
	var wind_to := 0.4
	var turn := 5.0
	var nose := 0.0
	var got := {}
	var eaten := {} # which plate, and how long he's been at it
	var puffs: Array = [] # [where, how old]
	var out := 0.0
	var said := ""
	var said_t := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func chew() -> float: return Shower.by(1.0, 1.6)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		said_t -= dt
		var k := Shower.by(0.72, 1.0)
		var v := Controls.stick()
		me = (me + v * 170.0 * dt).clamp(Vector2(30, 90), Vector2(850, 400))
		turn -= dt
		if turn <= 0.0:
			turn = randf_range(2.6, 4.6)
			wind_to = wind + randf_range(0.7, 1.9) * (1 if randf() < 0.5 else -1)
			Sound.play("whoosh", -10.0)
		wind = lerpf(wind, wind_to, 1.0 - exp(-dt * 1.4))
		if rest > 0.0: rest -= dt
		else:
			mom = mom.move_toward(STOPS[to], 92.0 * k * dt)
			if mom.distance_to(STOPS[to]) < 2.0:
				to = (to + 1 + randi() % (STOPS.size() - 1)) % STOPS.size()
				if randf() < 0.45: # she's heard something
					for i in STOPS.size(): if STOPS[i].distance_to(me) < STOPS[to].distance_to(me): to = i
				rest = randf_range(0.5, 1.4)
		out -= dt
		if out <= 0.0:
			out = 0.07
			puffs.append([me + Vector2(randf_range(-8, 8), randf_range(-14, 4)), 0.0, randf_range(-0.22, 0.22)])
		var hit := false
		for p: Array in puffs:
			p[1] += dt
			p[0] += Vector2.from_angle(wind + p[2]) * 150.0 * dt
			if p[0].distance_to(mom) < 34.0: hit = true
		puffs = puffs.filter(func(p: Array) -> bool: return p[1] < 2.0)
		var was := nose
		nose = clampf(nose + (0.55 * k if hit else -0.13) * dt + (0.8 * dt if me.distance_to(mom) < 44.0 else 0.0), 0.0, 1.0)
		if nose > 0.5 and was <= 0.5:
			said = Fresh.of(["...Is something on?", "...Walter?", "Hello?"])
			said_t = 1.5
			Sound.play("alert", -6.0)
		for i in PLATES.size():
			if got.has(i) or me.distance_to(PLATES[i]) >= 40.0: continue
			var was_ := float(eaten.get(i, 0.0))
			eaten[i] = was_ + dt
			if fmod(eaten[i], 0.5) < fmod(was_, 0.5): Sound.play("munch", -4.0)
			if eaten[i] >= chew(): got[i] = true
		if got.size() == PLATES.size():
			Sound.play("win")
			end(1.0 - nose * 0.15, 0.6)
		elif nose >= 1.0:
			Sound.play("bad")
			said = "NORBERT."
			said_t = 9.0
			end(got.size() / 5.0 * 0.6 + 0.05, 1.2)

	var hall: Scenery
	var tender: Scenery

	func _hall() -> void:
		hall = Scenery.new(self, Vector2(860, 360), 22, {"tilt": 42.0})
		hall.wall(Color("a4504a"), 8, Color("d8ccb8")).ground(Color("c4b8a0"), 5)
		for i in 4: hall.m.soft(hall.floor_at(110 + i * 210, 34) + Vector3(0, 0.3, 0), Vector3(1.9, 0.6, 0.4), 0.1, Color("b83a34"), 15)
		for p: Vector2 in PLATES:
			var at := hall.floor_at(p.x - 10, p.y - 62 + 40)
			hall.m.cyl(at, 0.3, 0.06, 0.08, Color("6a7074"), 0, 0, 14).bar(at, at + Vector3(0, 0.66, 0), 0.05, Color("8a9094")).soft(at + Vector3(0, 0.7, 0), Vector3(1.16, 0.09, 0.8), 0.04, Color("b08050"), 1).cyl(at + Vector3(0, 0.75, 0), 0.24, 0.28, 0.03, Color("f4f0e4"), 0, 0.05, 20)
			for x: float in [-0.78, 0.78]: hall.m.cyl(at + Vector3(x, 0, 0), 0.12, 0.05, 0.4, Color("8a9094")).cyl(at + Vector3(x, 0.4, 0), 0.2, 0.2, 0.08, Color("b83a34"), 15, 0, 14)
		var b := Kit.Mesher.new().bar(Vector3(-0.16, 0.06, 0), Vector3(0.16, 0.07, 0.03), 0.08, Color("d8983a"), 12, 0, 8, 0.06)
		for i in 6: b.ball(Vector3(-0.18 + i * 0.07, 0.11, cos(i * 1.9) * 0.05), Vector3(0.04, 0.035, 0.04), Color("c8842e").lightened((i % 3) * 0.1), 12)
		tender = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70), {"tilt": 42.0})

	func _draw() -> void:
		frame("DOWNWIND", "%s: stand by a plate to eat. Keep the aftershave away from her." % Controls.key("move"))
		var a := area.position
		var r := Rect2(a + Vector2(10, 62), Vector2(860, 360))
		if hall == null: _hall()
		hall.show(self, r.position)
		for i in PLATES.size():
			if not got.has(i): tender.stand(self, a + PLATES[i] + Vector2(0, 12))
			if eaten.has(i) and not got.has(i): draw_arc(a + PLATES[i], 27, -PI / 2, -PI / 2 + TAU * eaten[i] / chew(), 26, UI.GREEN, 6)
		for p: Array in puffs:
			if r.grow(-10).has_point(a + p[0]): draw_circle(a + p[0], 8 + p[1] * 11, Color(0.62, 0.36, 0.66, 0.34 * (1.0 - p[1] / 2.0)))
		ConGames.norb(self, a + me + Vector2(0, 34), 0.62, -1.0 if Controls.stick().x < 0 else 1.0)
		Dolls.draw(self, "Mom", a + mom + Vector2(0, 38), 0.68, {"face": signf(STOPS[to].x - mom.x) if rest <= 0.0 else 1.0})
		draw_rect(Rect2(a + mom + Vector2(-16, -12), Vector2(32, 30)), Color("e8dcc0"))
		draw_arc(a + mom + Vector2(0, -36), 40, -PI / 2, -PI / 2 + TAU * nose, 30, ConGames.RED if nose > 0.6 else UI.AMBER, 6)
		if said_t > 0.0: ConGames.bubble(self, a + mom + Vector2(0, -92), said, ConGames.RED if ended else UI.AMBER)
		var f := a + Vector2(440, 446)
		draw_circle(f, 22, Color("2a2e30"))
		for i in 3: draw_line(f, f + Vector2.from_angle(t * 9 + i * TAU / 3) * 17, Color("a8b0b4"), 6)
		var d := Vector2.from_angle(wind)
		draw_line(f + d * 28, f + d * 42, UI.GREEN, 7); draw_colored_polygon(PackedVector2Array([f + d * 58, f + d * 38 + d.orthogonal() * 14, f + d * 38 - d.orthogonal() * 14]), UI.GREEN)
		text(a + Vector2(640, 40), "Tenders: %d of 5" % got.size(), 24, UI.AMBER, Kit.bold)


# ================================================================ hot and cold

class Knobs extends Mini:
	## The water does what he told it a moment ago. Somebody's always running a tap.
	const WHO := [["Mom's started the dishwasher.", 0.26], ["Somebody flushed. SOMEBODY FLUSHED.", 0.34], ["Next door filled a kiddie pool.", -0.22], ["The gnomes have got a sprinkler.", 0.2], ["The boiler's had an idea.", -0.3]]
	var knob := 0.12
	var temp := 0.1
	var push := 0.0
	var push_t := 0.0
	var soon := 5.0
	var good := 0.0
	var line := ""
	var line_t := 0.0
	var pipe: Array = [] # what the knob said a while ago
	var yelp := 0.0

	func matters() -> int: return 1

	func need() -> float: return 9.0

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		knob = clampf(knob + Controls.stick().x * 0.42 * dt, 0.0, 1.0)
		pipe.append([t, knob])
		var late := Shower.by(0.35, 0.7)
		while pipe.size() > 1 and pipe[0][0] < t - late: pipe.pop_front()
		push_t -= dt
		if push_t <= 0.0: push = lerpf(push, 0.0, 1.0 - exp(-dt * 3.0))
		soon -= dt
		line_t -= dt
		yelp -= dt
		if soon <= 0.0:
			soon = randf_range(4.5, 7.0)
			var q: Array = WHO.pick_random()
			push = q[1] * Shower.by(0.6, 1.0)
			push_t = 2.6
			line = q[0]
			line_t = 2.6
			Sound.play("whir", -4.0)
		temp = lerpf(temp, clampf(float(pipe[0][1]) + push, 0.0, 1.0), 1.0 - exp(-dt * 2.4))
		if absf(temp - 0.5) < wide():
			good += dt
			if fmod(good, 1.0) < dt: Sound.play("bassnote", -10.0, 0.8 + good * 0.05)
		elif yelp <= 0.0 and (temp > 0.82 or temp < 0.16):
			yelp = 2.4
			line = "HOT HOT HOT HOT." if temp > 0.5 else "I can't feel my knees."
			line_t = 1.3
			Sound.play("scream", -10.0, 1.2)
		if good >= need():
			Sound.play("win")
			end(clampf(1.25 - (t - need()) / 60.0, 0.3, 1.0), 0.6)
		elif t > 80.0: end(0.2, 0.6)

	func wide() -> float: return Shower.by(0.15, 0.12)

	var tiles: Scenery
	var tap: Node3D

	func _tiles() -> void:
		tiles = Scenery.new(self, Vector2(876, 420), 520, {"tilt": 8.0})
		tiles.wall(Color("a4ccd4"), 14)
		var steel := Color("b8c4ca")
		tiles.m.bar(tiles.wall_at(203, -10, 0.1), tiles.wall_at(203, 8, 0.6), 0.09, steel).bar(tiles.wall_at(203, 4, 0.6), tiles.wall_at(203, 40, 0.7), 0.16, steel, 0, 0, 14, 0.5).cyl(tiles.wall_at(203, 52, 0.7), 0.5, 0.52, 0.12, Color("98a4aa"), 0, 0, 16)
		tiles.m.ball(tiles.wall_at(598, 262, 0.0), Vector3(0.88, 0.88, 0.14), steel, 0, 0, 10, 24).ball(tiles.wall_at(598, 262, 0.08), Vector3(0.64, 0.64, 0.14), Color("d8e4e8"), 0, 0, 10, 24)
		var b := Kit.Mesher.new()
		for i in 4: b.bar(Vector3.ZERO, Vector3(sin(i * PI / 2), cos(i * PI / 2), 0) * 0.96, 0.12, Color("d8483a") if i == 0 else Color("8a969c"), 0, 0, 10, 0.15)
		tap = tiles.put(Kit.show(b.ball(Vector3(0, 0, 0.08), Vector3(0.27, 0.27, 0.16), Color("f4f4ee")).done()), tiles.wall_at(598, 262, 0.3))

	func _draw() -> void:
		frame("HOT AND COLD", "%s turns the handle. The water's a little slow." % Controls.key("move"))
		var a := area.position
		var ang := -2.4 + knob * 4.8
		if tiles == null: _tiles()
		if not is_equal_approx(tap.rotation.z, -ang):
			tap.rotation.z = -ang
			tiles.again()
		tiles.show(self, a + Vector2(2, 58))
		var c := Color("4a8ae8").lerp(Color("f0f8ff"), clampf(temp * 2.0, 0, 1)) if temp < 0.5 else Color("f0f8ff").lerp(Color("f0583a"), temp * 2.0 - 1.0)
		for i in 26: # what's coming down
			var y := fmod(t * 420.0 + i * 61.0, 330.0)
			draw_line(a + Vector2(140 + (i % 9) * 16 + sin(i) * 5, 118 + y), a + Vector2(140 + (i % 9) * 16 + sin(i) * 5, 142 + y), Color(c, 0.85), 4)
		var shiver := Vector2(sin(t * 60) * 3.0, 0) if temp < 0.3 or temp > 0.72 else Vector2.ZERO
		var hot := clampf(temp * 2.0 - 1.1, 0, 0.7)
		var blue := clampf(0.8 - temp * 2.2, 0, 0.6)
		Dolls.bust(self, Shower.bare().merged({"skin": Dolls.him_flushed(Color("e8583a") if hot > 0.0 else Color("8ab0e8"), maxf(hot, blue)).get("skin", "ecc4aa")}, true), a + Vector2(205, 330) + shiver, 54.0, {"gape": 0.8 if hot > 0.35 or blue > 0.35 else 0.0, "clip": Rect2(a + Vector2(2, 58), Vector2(876, 419))})
		var g := Rect2(a + Vector2(360, 120), Vector2(480, 54)) # the gauge
		for i in 48: draw_rect(Rect2(g.position + Vector2(i * 10, 0), Vector2(10, 54)), Color("4a8ae8").lerp(Color("f0f8ff"), i / 24.0) if i < 24 else Color("f0f8ff").lerp(Color("f0583a"), (i - 24) / 24.0))
		draw_rect(Rect2(g.position + Vector2((0.5 - wide()) * 480, -8), Vector2(wide() * 960, 70)), Color("2a9a5a"), false, 5)
		middle(g.position + Vector2(240, -18), "JUST RIGHT", 20, Color("14502e"), Kit.bold)
		var x := g.position.x + temp * 480
		draw_colored_polygon(PackedVector2Array([Vector2(x, g.end.y - 10), Vector2(x - 14, g.end.y + 20), Vector2(x + 14, g.end.y + 20)]), Color("16161a"))
		text(a + Vector2(460, 330), "COLD", 24, Color("2a5ab8"), Kit.bold); text(a + Vector2(692, 330), "HOT", 24, Color("b83a2a"), Kit.bold)
		bar(a + Vector2(360, 424), 480, good / need(), UI.GREEN)
		text(a + Vector2(360, 462), "Getting used to it", 20, Color("22343a"), Kit.bold)
		if line_t > 0.0: ConGames.bubble(self, a + Vector2(600, 226), line, UI.AMBER, 22)


# ================================================================ the rain

class Spray extends Mini:
	## Everything can get wet but the hat. Catch the suds, then scrub.
	const LAYERS := ["CHEESE DUST", "BASEMENT", "LAST SUMMER", "THE INCIDENT", "SOMETHING WITH A NAME"]
	const HIT := ["The BRIM!", "It's gone down my neck.", "That one curved.", "Not the CROWN!"]
	var me := Vector2(440, 400)
	var head := 440.0
	var drops: Array = [] # [where, how fast, how big]
	var suds: Array = []
	var lather := 0
	var layer := 0
	var hat := 5
	var wet := 0
	var safe := 0.0
	var shoot := 1.2
	var kind := 0
	var kind_t := 5.0
	var more := 1.5
	var said := ""
	var said_t := 0.0
	var scrub := 0.0
	var fan := 0.0
	var mood := ""
	var going := Vector2.ZERO
	var duck := Vector2(120, 400)
	var fog: Array = []

	func matters() -> int: return 1

	func begin() -> void:
		mood = o.get("mood", "")
		for i in 11:
			var r := randf_range(65, 105)
			fog.append([Vector2(440, randf_range(60 + r, 476 - r)), randf_range(0.12, 0.3), r, randf() * TAU]) # where, how fast, how big, where from

	## How fast it's all coming down.
	func pace() -> float:
		match mood:
			"drip": return 0.62
			"steam", "dark": return 0.85
			"soap": return 0.66
			"flush": return 0.55 if fmod(t, 7.0) < 4.5 else 1.35
			"side": return 0.88
		return 1.0

	func auto() -> void: end(1.0)

	func _drop(at: Vector2, v: Vector2, r := 8.0) -> void: drops.append([at, v * Shower.by(0.7, 1.0) * (0.72 if mood == "drip" else 1.0), r * (1.75 if mood == "drip" else 1.0)])

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		said_t -= dt
		safe -= dt
		scrub -= dt
		var slow := 0.5 if Input.is_action_pressed("g_run") else 1.0
		going = going.lerp(Controls.stick() * (310.0 if mood == "soap" else 285.0) * slow, 1.0 - exp(-dt * (8.0 if mood == "soap" else 60.0)))
		me = (me + going * dt).clamp(Vector2(30, 190), Vector2(850, 440))
		head = 440.0 + sin(t * (0.5 + layer * 0.09)) * 280.0
		var from := Vector2(head, 124)
		kind_t -= dt
		if kind_t <= 0.0:
			kind = (kind + 1 + randi() % 3) % 4
			kind_t = randf_range(3.6, 5.2)
			shoot = 0.55
		shoot -= dt * pace()
		if mood == "side" and fmod(t, 3.4) < dt:
			for i in 3: _drop(Vector2(6, 215 + randf_range(0, 60) + i * 78), Vector2(215, 0), 8.0)
		if mood == "duck" and not suds.is_empty() and lather < 3:
			var to: Vector2 = suds[0][0]
			duck = duck.move_toward(to if duck.distance_to(to) > 8.0 else me, 150.0 * dt)
			if duck.distance_to(to) <= 8.0:
				suds[0][0] = to.move_toward(me, 210.0 * dt)
				suds[0][1] = maxf(suds[0][1], 1.0)
				duck = suds[0][0]
		for q: Array in fog: q[0].x = 440.0 + sin(t * q[1] + q[3]) * (436.0 - q[2])
		if shoot <= 0.0:
			match kind:
				0: # a fan, with somewhere to stand
					for i in 7 + layer: _drop(from, Vector2.from_angle(PI / 2 + (i - (6 + layer) / 2.0) * 0.27) * 175.0)
					shoot = 0.95
				1: # it goes round
					fan += 0.37
					for i in 2 + layer / 2: _drop(from, Vector2.from_angle(PI / 2 + sin(fan + i * TAU / 3.0) * 1.2) * 205.0, 7.0)
					shoot = 0.14
				2: # it's aiming
					var d := (me + Vector2(0, -20) - from).normalized()
					for i in 3: _drop(from, d.rotated((i - 1) * 0.16) * (245.0 + layer * 9.0), 9.0)
					shoot = 0.62
				3: # a wall, with a gap in it
					var gap := randf_range(140, 740)
					for i in 24:
						if absf(i * 38.0 + 6 - gap) > Shower.by(92.0, 68.0): _drop(Vector2(i * 38.0 + 6, 124), Vector2(0, 165.0), 8.0)
					shoot = 1.35
			Sound.play("splash", -20.0, randf_range(1.2, 1.6))
		more -= dt
		if more <= 0.0 and suds.size() < 3:
			more = randf_range(1.0, 2.0)
			suds.append([Vector2(randf_range(70, 810), randf_range(230, 430)), 7.0])
		for q: Array in suds: q[1] -= dt
		suds = suds.filter(func(q: Array) -> bool:
			if q[0].distance_to(me) < 38.0 and lather < 3:
				lather += 1
				Sound.play("pop", -2.0, 0.9 + lather * 0.15)
				return false
			return q[1] > 0.0)
		for d: Array in drops:
			d[0] += d[1] * dt * (pace() if mood == "flush" else 1.0)
			if safe <= 0.0 and scrub <= 0.0 and Rect2(me + Vector2(-19, -46), Vector2(38, 20)).grow(d[2] * 0.55).has_point(d[0]):
				hat -= 1
				wet += 1
				safe = 1.6
				said = Fresh.of(HIT)
				said_t = 1.2
				Sound.play("splash")
				if hat <= 0:
					if wet >= 15:
						said = "Fine. It's wet. We're ALL wet."
						said_t = 3.0
						end(0.25, 1.6)
						return
					hat = 5
					safe = 3.0
					said = "It's all right. I've got a spare. Under it."
					said_t = 2.4
				break
		drops = drops.filter(func(d: Array) -> bool: return d[0].y < 486 and d[0].x > -10 and d[0].x < 890)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or not pressed(e): return
		get_viewport().set_input_as_handled()
		if lather < 3:
			said = "It's not FOAMY enough."
			said_t = 0.9
			Sound.play("tick", -8.0)
			return
		lather = 0
		layer += 1
		scrub = 1.1
		drops.clear()
		Sound.play("boom", -4.0)
		said = LAYERS[layer - 1] + ": GONE."
		said_t = 1.5
		if layer >= LAYERS.size():
			Sound.play("win")
			end(clampf(1.0 - wet * 0.07, 0.35, 1.0), 1.3)

	func _man(f: Vector2) -> void: # as he came, and the hat
		Dolls.draw(self, Shower.bare(), f, 0.58, {"lift": 0.18 + sin(t * 9.0) * 0.06})

	var stall: Scenery
	var rose: Node3D
	var hose: Node3D

	func _draw() -> void:
		frame("THE GREAT SHOWER", "%s dodges, %s for small steps. Three suds, then %s to SCRUB." % [Controls.key("move"), Controls.key("run"), Controls.key("use")])
		var a := area.position
		if stall == null:
			stall = Scenery.new(self, Vector2(876, 420), 420, {"tilt": 0.0, "dim": 0.55})
			stall.wall(Color("3a6a80"), 14)
			for x: float in [10.0, 866.0]: stall.m.cyl(stall.wall_at(x, 420, 0.1), 0.14, 0.14, 5.8, Color("5a8a9c"), 0, 0, 10)
			var b := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.64, 0.64, 0.2), Color("b8c4ca"), 0, 0, 10, 24).ball(Vector3(0, -0.05, 0.12), Vector3(0.5, 0.5, 0.12), Color("2a3036"), 0, 0, 10, 24)
			for i in 13:
				var q := Vector2.from_angle(i * TAU / 8) * 0.35 if i < 8 else Vector2.from_angle(i * TAU / 5) * 0.16
				b.ball(Vector3(q.x, q.y - 0.05, 0.22), Vector3.ONE * 0.05, Color("8af0ff"), 0, 0.8)
			for z: float in [-1.0, 1.0]: b.bar(Vector3(z * 0.42, 0.48, 0.24), Vector3(z * 0.1, 0.32, 0.26), 0.06, Color("4a565c")) # it's cross
			rose = stall.put(Kit.show(b.done()), Vector3.ZERO)
			hose = stall.put(Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0, 0, 1), 0.11, Color("a8b4ba")).done()), stall.wall_at(438, -2, 0.3))
		rose.position = stall.wall_at(head - 2, 46, 0.5) + Vector3(0, Scenery.HIGH, 0)
		hose.look_at_from_position(hose.position, rose.position, Vector3(0, 0, 1), true)
		hose.scale.z = hose.position.distance_to(rose.position)
		stall.again()
		stall.show(self, a + Vector2(2, 58))
		for q: Array in suds:
			var c: Vector2 = a + q[0]
			var o_ := 1.0 if q[1] > 1.6 or fmod(q[1], 0.3) > 0.12 else 0.35
			for i in 5: draw_circle(c + Vector2.from_angle(i * 1.26 + t) * 11, 11, Color(1, 0.86, 0.93, o_))
			draw_circle(c, 12, Color(1, 1, 1, o_))
		if mood == "soap":
			for i in 7: draw_arc(a + Vector2(80 + i * 122, 250 + (i * 97) % 190), 26 + (i % 3) * 9, 3.5, 5.3, 12, Color(1, 0.86, 0.93, 0.35), 5)
		if mood == "side": draw_rect(Rect2(a + Vector2(0, 200), Vector2(16, 260)), Color("b8c4ca"))
		if mood == "duck":
			draw_circle(a + duck, 20, Color("ffd83a")); draw_circle(a + duck + Vector2(14, -18), 13, Color("ffd83a"))
			draw_colored_polygon(PackedVector2Array([a + duck + Vector2(25, -22), a + duck + Vector2(40, -16), a + duck + Vector2(25, -12)]), Color("e8802a")); draw_circle(a + duck + Vector2(18, -21), 2.5, Color("16161a"))
		for d: Array in drops:
			var v: Vector2 = d[1].normalized()
			draw_line(a + d[0] - v * d[2] * 1.7, a + d[0], Color("8ad8f0"), d[2] * 1.1); draw_circle(a + d[0], d[2], Color("b8f0ff"))
		if mood == "steam":
			for q: Array in fog:
				for i in 12: draw_circle(a + q[0], q[2] * (1.0 - i * 0.07), Color(0.85, 0.93, 0.97, 0.075))
		elif mood == "dark":
			for i in 44: # what he can see, by the light of nothing
				for k in 21:
					var p := a + Vector2(2 + i * 19.91, 58 + k * 20)
					var far := clampf((minf(p.distance_to(a + me), p.distance_to((a + Vector2(head, 104))) + 40.0) - 110.0) / 190.0, 0.0, 0.8)
					if far > 0.0: draw_rect(Rect2(p, Vector2(19.91, 20)), Color(0.02, 0.03, 0.05, far))
		if safe <= 0.0 or fmod(safe, 0.2) < 0.12:
			_man(a + me + Vector2(0, 40))
			draw_rect(Rect2(a + me + Vector2(-21, -48), Vector2(42, 22)), UI.GREEN, false, 2)
			for i in lather: draw_circle(a + me + Vector2(-16 + i * 16, 4), 11, Color(1, 0.92, 0.97, 0.95))
		if lather == 3 and not ended:
			draw_rect(Rect2(a + me + Vector2(-58, -86), Vector2(116, 32)), Color(0.1, 0.08, 0.14, 0.9))
			middle(a + me + Vector2(0, -62), "SCRUB!", 26, Color("ffc8e0"), Kit.bold)
		if scrub > 0.0: draw_arc(a + me, (1.1 - scrub) * 420.0, 0, TAU, 50, Color(1, 0.85, 0.93, scrub), 22)
		var b := Rect2(a + Vector2(300, 30), Vector2(330, 16)) # how much of it there is left
		draw_rect(b, Color("2a1416")); draw_rect(Rect2(b.position, Vector2(330.0 * (1.0 - layer / 5.0), 16)), Color("c83a4a"))
		for i in 4: draw_line(b.position + Vector2(66 * (i + 1), 0), b.position + Vector2(66 * (i + 1), 16), Color("121416"), 3)
		if layer < 5: text(b.position + Vector2(0, -4), LAYERS[layer], 16, UI.DIM, Kit.bold)
		for i in 5:
			var p := a + Vector2(700 + i * 34, 30)
			var c := Color("d8d0e0") if i < hat else Color("2a2e30")
			draw_rect(Rect2(p + Vector2(-14, 6), Vector2(28, 4)), c); draw_rect(Rect2(p + Vector2(-8, -6), Vector2(16, 12)), c)
		if mood != "": # over the drops
			var w := Kit.bold.get_string_size(MOODS[mood][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
			draw_rect(Rect2(a + Vector2(854 - w, 450), Vector2(w + 16, 26)), Color("14262e"))
			text(a + Vector2(862 - w, 470), MOODS[mood][0], 18, Color("b8ccd4"), Kit.bold)
		if said_t > 0.0: ConGames.bubble(self, a + me + Vector2(0, -92), said, Color("ffc8e0") if scrub > 0.0 else UI.AMBER)


# ================================================================ the Bottle

class Bottle extends Mini:
	## It says what to do, and he does it. And then it says to do it again. It doesn't say when to stop.
	const DIRS := ["left", "right", "up", "down"]
	const WORDS := ["LATHER", "RINSE", "SCRUB", "EARS"]
	const COLS := ["ffc8e0", "8ad8f0", "ffd86a", "a8e8a0"]
	const DOUBTS := ["\"You too,\" I said. To a waiter.", "I waved. She was waving at somebody BEHIND me.", "I called my teacher \"Mom\". Twice. He was a big man.", "I held that door for forty feet.", "The speech. The cards were in the wrong order."]
	var seq: Array = []
	var n := 0 # which round
	var at_ := 0
	var showing := 0.0
	var state := 0 # telling him, his turn, right, wrong, asking
	var clock := 0.8
	var lit := -1
	var lit_t := 0.0
	var slips := 0
	var pick := 0
	var extra := 0

	func matters() -> int: return 1

	func rounds() -> int: return 5 if not o.get("party", false) else 99

	func auto() -> void: end(1.0)

	func begin() -> void: for i in 3: seq.append(randi() % 4)

	func beat() -> float: return Shower.by(0.72, 0.5)

	func step(dt: float) -> void:
		if ended or t < 0.7: return
		lit_t -= dt
		clock -= dt
		match state:
			0:
				if clock <= 0.0:
					if at_ < seq.size():
						_light(seq[at_])
						at_ += 1
						clock = beat()
					else:
						state = 1
						at_ = 0
						clock = Shower.by(6.0, 4.0)
			1:
				if clock <= 0.0: _wrong()
			2:
				if clock <= 0.0:
					n += 1
					if n >= rounds(): state = 4
					else: _again(true)
			3:
				if clock <= 0.0: _again(false)

	func _again(more: bool) -> void:
		if more: seq.append(randi() % 4)
		at_ = 0
		state = 0
		clock = 0.6

	func _light(i: int) -> void:
		lit = i
		lit_t = beat() * 0.72
		Sound.play("beep", -6.0, [0.8, 1.0, 1.25, 0.65][i])

	func _wrong() -> void:
		slips += 1
		Sound.play("bad", -4.0)
		if o.get("party", false): # one slip, on Game Night
			end(0.0, 1.0)
			return
		if slips >= 6: # it lets him off
			state = 4
			return
		state = 3
		clock = 1.6

	func choice(i: int) -> Rect2: return Rect2(area.position + Vector2(346 + i * 246, 276), Vector2(232, 64))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7 or (e is InputEventKey and e.echo): return
		if state == 4:
			if e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
				pick = 1 - pick
				Sound.play("tick", -10.0)
			elif e is InputEventMouseMotion:
				for i in 2: if choice(i).has_point(mouse_at(e)): pick = i
				return
			elif e is InputEventMouseButton and not choice(pick).has_point(mouse_at(e)): return
			elif pressed(e):
				if pick == 1 or extra >= 2:
					Sound.play("win")
					end(clampf(1.0 - slips * 0.14, 0.3, 1.0), 0.5)
				else:
					extra += 1
					Sound.play("splash")
					n = rounds() - 1
					_again(false)
			else: return
			get_viewport().set_input_as_handled()
			return
		if state != 1: return
		for i in 4:
			if not e.is_action_pressed("g_" + DIRS[i]): continue
			get_viewport().set_input_as_handled()
			_light(i)
			if seq[at_] != i:
				_wrong()
				return
			at_ += 1
			clock = Shower.by(6.0, 4.0)
			if at_ >= seq.size():
				state = 2
				clock = 0.9
				Sound.play("good", -4.0)
			return

	var tiles: Scenery

	func _tiles() -> void:
		tiles = Scenery.new(self, Vector2(876, 420), 380, {"tilt": 10.0, "dim": 0.62})
		tiles.wall(Color("5c96a8"), 14).ground(Color("a8b8bc"), 14)
		tiles.m.bar(tiles.wall_at(583, -10, 0.3), tiles.wall_at(583, 30, 0.7), 0.06, Color("c8d0d4")).cyl(tiles.wall_at(583, 50, 0.8), 0.62, 0.2, 0.26, Color("c8d0d4"), 0, 0, 20)
		for x: float in [780.0, 836.0]: tiles.m.ball(tiles.wall_at(x, 250, 0.14), Vector3(0.19, 0.19, 0.12), Color("c8d0d4")).box(tiles.wall_at(x, 250, 0.27), Vector3(0.12, 0.12, 0.02), Color("c84a3a") if x < 800.0 else Color("4a7ac8"))
		var at := tiles.wall_at(169, 392, 0.9)
		tiles.m.soft(at + Vector3(0, 2.36, 0), Vector3(3.06, 4.7, 1.0), 0.34, Color("5aa86a"), 0, 0.06).cyl(at + Vector3(0, 4.66, 0), 0.6, 0.56, 0.54, Color("f4f4ee"), 0, 0, 20)
		tiles.m.box(at + Vector3(0, 2.4, 0.51), Vector3(2.54, 3.3, 0.02), Color("f4f4ee"), 0, 0.12)
		tiles.prop("rubberduck", 320, 408, {}, 30, 1.0)

	func _line(a: Vector2, words: String, px: int, c: Color, font: Font) -> void:
		var w := font.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
		draw_rect(Rect2(a + Vector2(585 - w / 2.0 - 12, 452 - px), Vector2(w + 24, px + 12)), Color(0.05, 0.05, 0.06, 0.8))
		middle(a + Vector2(585, 453), words, px, c, font)

	func _draw() -> void:
		frame("THE BOTTLE", "Do what it says, in the order it SAYS it." if state != 4 else "%s to choose. No hurry." % Controls.key("move"))
		var a := area.position
		if tiles == null: _tiles()
		tiles.show(self, a + Vector2(2, 58))
		for i in 26: # it's on
			var y := fposmod(i * 71.0 + t * 520.0, 330.0)
			draw_line(a + Vector2(470 + (i * 37) % 230, 122 + y), a + Vector2(470 + (i * 37) % 230, 134 + y), Color(0.75, 0.9, 1.0, 0.3), 2)
		for i in 3: middle(a + Vector2(171, 206 + i * 62), ["LATHER.", "RINSE.", "REPEAT."][i], 32, Color("c83a32") if i == 2 and (state == 2 or state == 4) else Color("22343a"), Kit.title)
		middle(a + Vector2(171, 376), "time number %d" % (n + 1 + extra), 18, Color("5a6a6a"))
		var c := a + Vector2(585, 262)
		for i in 4:
			var d: Vector2 = [Vector2(-128, 0), Vector2(128, 0), Vector2(0, -98), Vector2(0, 98)][i]
			var on := lit == i and lit_t > 0.0
			var r := Rect2(c + d - Vector2(76, 40), Vector2(152, 80))
			draw_rect(r, Color(COLS[i]) if on else Color(COLS[i]).darkened(0.62)); draw_rect(r, Color(COLS[i]), false, 3)
			middle(c + d + Vector2(0, 9), WORDS[i], 26, Color("16202a") if on else Color(COLS[i]), Kit.bold)
		Dolls.bust(self, "Norb", c, 27.0, {"lids": 0.0 if state == 3 else -1.0, "clip": Rect2(c - Vector2(60, 90), Vector2(120, 132))})
		for i in mini(n + 1, 5): draw_circle(c + Vector2(-32 + i * 16, 30), 12, Color(1, 0.94, 0.98, 0.95))
		match state:
			0: _line(a, DOUBTS[mini(n, 4)], 21, Color("a8d0e0"), Kit.hand)
			1: _line(a, "Your turn: %d of %d" % [at_, seq.size()], 24, UI.GREEN, Kit.bold)
			2: _line(a, "REPEAT.", 34, ConGames.RED, Kit.title)
			3: _line(a, "It's in my eye. Again. From the top.", 23, ConGames.RED, Kit.bold)
			4:
				draw_rect(Rect2(a + Vector2(320, 130), Vector2(530, 250)), Color(0.03, 0.06, 0.08, 0.93))
				middle(a + Vector2(585, 190), "REPEAT." if extra == 0 else "REPEAT, IT SAYS.", 40, ConGames.RED, Kit.title)
				middle(a + Vector2(585, 234), "It's never going to tell me to stop. Is it?", 22, UI.TEXT, Kit.hand)
				for i in 2:
					var r := choice(i)
					draw_rect(r, Color(0.54, 1.0, 0.78, 0.2) if pick == i else Color(1, 1, 1, 0.05)); draw_rect(r, UI.GREEN if pick == i else UI.LINE, false, 2)
					middle(r.get_center() + Vector2(0, 9), ["Repeat", "...Stop"][i], 27, UI.TEXT, Kit.bold)
		if state == 1: bar(a + Vector2(440, 462), 290, clock / Shower.by(6.0, 4.0), UI.AMBER)


# ================================================================ the robot

static func robot(g: Game) -> void:
	for w: String in ["downwind", "knobs", "spray", "bottle"]:
		var m := play(w)
		g.ui.over.add_child(m)
		m.area = Rect2(200, 130, 880, 540)
		for i in 9000:
			if m.ended or (w == "bottle" and m.state == 4): break
			m.t += 0.04
			m.step(0.04)
		if not m.ended and w in ["knobs", "bottle"] and not (w == "bottle" and m.state == 4): push_error("ROBOT FAILED: %s never ends" % w)
		m.queue_free()
	box()["beaten"] = true
	await g.go("pudding", "hall")
	if not g.place.things.has("sh_tub"): push_error("ROBOT FAILED: no tub")
	await g.story.use("sh_tub")
	if int(box().get("n", 0)) != 1 or float(box().get("best", 0)) < 2.9: push_error("ROBOT FAILED: he's not clean")
	for i in MOODS.size() - 1: await g.story.use("sh_tub")
	if not medal("sh_moods"): push_error("ROBOT FAILED: seven showers, %d moods" % moods().size())
	for q: String in MOODS:
		var m := play("spray", {"mood": q})
		g.ui.over.add_child(m)
		m.area = Rect2(200, 130, 880, 540)
		for i in 1500:
			if m.ended: break
			m.t += 0.04
			m.step(0.04)
			if i % 60 == 0: await g.get_tree().process_frame
		if not m.me.is_finite() or m.drops.size() > 400: push_error("ROBOT FAILED: %s, %d drops" % [q, m.drops.size()])
		m.queue_free()
