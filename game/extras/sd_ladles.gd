class_name SdLadles
extends RefCounted
## The Handle Points The Way. Somebody's chalked ladles on the sidewalks, from Gravy Boulevard to the far end of town. The handle says
## which way the next one is. There's something in every bowl, and at the end he's asked about it. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_ladles"): f {n: 1} (found), t (when he last found one), in (he's been let in on it), job (what he does there), k (knocks since).

const SIDE := {"id": "sd_ladles", "n": 3, "title": "The Handle Points The Way", "sticker": "pyramid",
	"lead": "A ladle. In chalk. There's an onion in the bowl, and the handle's pointing somewhere. You don't give a drawing a HANDLE like that. It's directions.",
	"truth": "It's a secret society, and I'm in it. That's all I'm saying. That's the oath."}
const PERCY := "Percy Ludlow"
const SPOON := "Man With A Spoon"
const NAPKIN := "Woman With A Napkin On"
const BOWL := "Man With A Bowl"
const TAIL := [[4, SPOON], [6, NAPKIN], [8, BOWL]] # who falls in behind him, and from which ladle on
const NAMES := {PERCY: "e8c890", SPOON: "a8c0d0", NAPKIN: "e8b0b8", BOWL: "c0d0a0"}
const LOOKS := {
	SPOON: {"skin": "d8a888", "hair": "4a3a30", "hair_style": "short", "beard": "stubble", "top": "6a7a86", "legs": "4a4a52", "tall": 1.04},
	NAPKIN: {"skin": "a87858", "hair": "3a2c28", "hair_style": "bun", "top": "8a5a68", "legs": "4a4450", "tall": 0.92},
	BOWL: {"skin": "ecc8a8", "hair": "b8a890", "hair_style": "ring", "top": "7a8a5a", "legs": "5a4a3a", "belly": 0.3, "tall": 0.96},
	PERCY: {"skin": "e8a890", "hair": "f0eee8", "hair_style": "tufts", "beard": "tache", "top": "2f5a40", "coat": "2f5a40", "legs": "3a3a40", "belly": 0.9, "tie": "c8a03a", "jowl": 1.0}}
const MEDALS := {"sd_lid": ["Keeper Of The Lid", "I can't say what lid.", "Follow the handles to the end."]}
const FACTS := ["Every secret society starts with somebody who couldn't get into another one.", "Chalk's made of tiny sea creatures. Every hopscotch is a very flat beach.",
	"They say a secret handshake's got to have three parts. In, something, and out."]

## [x, z, which way the handle goes, what's in the bowl, its color, which street, what he says]
const ALL := [
	[30.0, 71.0, "east", "an onion", "e8d8a8", "Gravy Boulevard", ""],
	[51.0, 73.0, "south", "a carrot", "e8843a", "Spoon Lane, at the top", "A CARROT. And there's something by the handle, in very small letters. \"NOT THAT WAY.\" I was looking that way. How did it know?"],
	[51.0, 121.0, "east", "a potato", "b08a5a", "Custard Street, at Spoon Lane", "There's a potato in this one. It might be a rock. It's got a FACE, so it's a potato."],
	[88.0, 121.0, "east", "an ear of corn", "f0d04a", "Custard Street, the middle", "Somebody's done a hopscotch right over it. I had to do the hopscotch. It's the only way to READ it. Corn."],
	[121.0, 121.0, "south", "a green bean", "6ab85a", "Custard Street, at Fork Lane", "A green bean. ONE. That's a very careful amount."],
	[121.0, 149.0, "east", "a mushroom", "d8c8b8", "Noodle Street, at Fork Lane", "There's TWO here. This one's got a mushroom. The other one's got a pickle in it, and it's been crossed out. Hard."],
	[177.0, 149.0, "south", "peas", "7ac84a", "Noodle Street, at Ladle Lane", "Peas. And it's on LADLE LANE. They're not even hiding it. That's how good they are."],
	[177.0, 177.0, "south", "a slice of bread", "d8b078", "Pickle Street, at Ladle Lane", "It's a slice of bread. You don't bring out the bread till the bowls are on the table. So we're nearly there."],
	[177.0, 205.0, "west", "a bay leaf", "5a8a4a", "Last Street", "A bay leaf. You put it in, and nobody knows what it does, and you take it out. It's a PASSWORD you can cook."],
]
const WRONG := [118.2, 149.0] # the one that's crossed out, beside number five
const TURN := {"east": 0, "south": -90, "west": 180, "north": 90}
const DOOR := [170.0, 205.0] # out in front of the lodge, for as long as it hasn't got a lobby
const SLOT := "ld_slot" # the door with the slot in it, inside (landmarks.gd). It's shut, and it stays shut

const TAILED := {
	4: [["Norb", "There's a man behind me. He stopped when I stopped. He's looking at a hedge."], ["Norb", "That's a tail. That's the worst tail I've ever seen. He's got a SPOON on him."]],
	6: [["Norb", "And there's two of them now. They nodded to each other. That's a HANDOVER."], ["Norb", "She's got a napkin tucked in. She's trying to look like a curtain."]],
	8: [["Norb", "THREE. That one's carrying a bowl. He saw me looking, and he put it on his head."], ["Norb", "All right. I'll lead them right to the top. Let's see who blinks."]]}
const TAILS := {
	SPOON: [[["Norb", "Why are you following me?"], [SPOON, "I'm not. I'm going the same way."], ["Norb", "Which way's that?"], [SPOON, "...Which way are you going?"]], [["Norb", "What's the spoon for?"], [SPOON, "What spoon?"]]],
	NAPKIN: [[[NAPKIN, "Don't mind me. I'm just out for a walk."], ["Norb", "You've got a NAPKIN on."], [NAPKIN, "It's a scarf."]], [["Norb", "Who do you work for?"], [NAPKIN, "I was on the phones at the mill. Till April."], ["Norb", "What happened in April?"], [NAPKIN, "They stopped ringing."]]],
	BOWL: [[["Norb", "That's a bowl."], [BOWL, "It's a hat."], ["Norb", "It's got a rim."], [BOWL, "So's yours."]], [[BOWL, "You do know where you're going?"], ["Norb", "Of COURSE I do."], [BOWL, "Oh, good. Oh, that's a relief."]]]}

## What he's asked: [what, the answers, which, what they say if it's wrong]
const ASKED := [
	["What goes in first?", ["A carrot", "An onion", "A potato", "A bay leaf"], 1, "No. You've got to start with it, or the rest of it's just hot vegetables."],
	["And what never goes in, whatever Leland says?", ["A mushroom", "Peas", "A pickle", "Bread"], 2, "We LIKE that. That goes in. Go and have another look."],
]
const JOBS := ["Keep the lid", "Do the ladles again when it rains", "Stand outside and look SUSPICIOUS"]
const TOOK := [
	[[PERCY, "The lid. You're sure? You hold it, and you lift it when somebody comes up. It's hot, and there's no glory in it."], ["Norb", "What do I say to them?"], [PERCY, "Nothing. You just look like you were expecting them."], ["Norb", "...I can do that."]],
	[[PERCY, "It has to be chalk. If it's paint, it's a sign, and somebody'll come along and read it. Chalk's only for people who are looking down."], ["Norb", "Your potato looks like a rock."], [PERCY, "That's Leland's. He'll be glad of the help."]],
	[[PERCY, "What for?"], ["Norb", "So it looks like there's something going ON in here. Something with robes."], [PERCY, "You know, my father had a cape."], ["Norb", "He was AHEAD of his time."]],
]
const AFTER := [
	[[PERCY, "Thirty-eight, last night. There's always room at the end."], ["Norb", "I'm not here to eat. I'm on duty."], [PERCY, "You're both, son. Everybody's both."]],
	[[PERCY, "What goes in first?"], ["Norb", "An onion."], [PERCY, "Correct. It's getting so I like hearing it."]],
	[["Norb", "Anything to report?"], [PERCY, "Somebody new. Came all the way from the trailers. Didn't say a word, and then he asked for the recipe."], ["Norb", "Did you give it to him?"], [PERCY, "He's got to find the ladles like anybody else."]],
	[[PERCY, "Leland wants to put pickles in."], ["Norb", "He swore."], [PERCY, "He had his fingers crossed. We've added that to the oath."]],
	[["Norb", "I saw somebody at the post office who's... I didn't see anybody."], [PERCY, "Good man."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func found(i: int) -> bool: return sub().get("f", {}).has(str(i))
static func how_many() -> int: return sub().get("f", {}).size()
static func name_of(i: int) -> String: return "sd_la%d" % i
static func medal(id: String) -> bool: return id == "sd_lid" and Sides.at(SIDE.id) == Sides.DONE


## Where he knocks.
static func door_id(p: Place) -> String: return SLOT if p.key != "pudding" or p.things.has(SLOT) else "sd_ladoor"


## The furthest along the trail that he's got.
static func last() -> int:
	var n := -1
	for i in ALL.size(): if found(i): n = i
	return n


static func can(p: Place) -> bool:
	return p.key == "pudding" and Streets.out("lodge") and (ALL + [DOOR]).all(func(q: Array) -> bool: return Vector3(q[0], 0, q[1]).distance_to(p.nearest_free(Vector3(q[0], 0, q[1]))) < 1.2)


static func note() -> Dictionary:
	var g: Game = Game.me
	var i := last()
	if i == ALL.size() - 1:
		if sub().get("no", false): return {"hint": "The hall on Last Street. They want to know what was in the bowls. If one's missing on this page, I walked PAST it.", "at": door_id(g.place)}
		return {"hint": "It points at a hall, with its lights on. It's LAST Street. Of course it is. Knock.", "at": door_id(g.place)}
	var hint := "The last ladle's on %s. The handle points %s." % [ALL[i][5], (ALL[i][2] as String).to_upper()]
	var slow := G.seconds - float(sub().get("t", 0.0)) > (50.0 if Settings.level == 0 else 120.0)
	if slow and g.place.key == "pudding" and g.norb: hint += " I make the next one %s of me." % Sides.bearing(g.norb.position, Vector3(ALL[i + 1][0], 0, ALL[i + 1][1]))
	return {"hint": hint}


static func got() -> Array:
	var l: Array = []
	for i in ALL.size():
		if found(i): l.append("%s: %s." % [ALL[i][5], ALL[i][3]] + (" And a pickle, crossed out." if i == 5 else ""))
	if sub().get("in", false): l.append("I didn't see anybody.")
	return l


# ================================================================ out on the sidewalk

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	_draw(p, 0)
	if Sides.at(SIDE.id) == Sides.WAITING or p.things.has(name_of(1)): return
	for i in range(1, ALL.size()): _draw(p, i)
	p.put("sd_ladle", WRONG[0], WRONG[1], 180, {"what": "a pickle", "c": "5a8a3a", "out": 1}, {"free": true, "y": 0.012})
	if door_id(p) != SLOT: p.put("hs_spot", DOOR[0], DOOR[1], 0, {}, {"id": "sd_ladoor", "name": "The lodge", "reach": 1.6, "free": true})


static func _draw(p: Place, i: int) -> void:
	if p.things.has(name_of(i)): return
	var q: Array = ALL[i]
	p.put("sd_ladle", q[0], q[1], TURN[q[2]], {"what": q[3], "c": q[4], "hop": 1 if i == 3 else 0}, {"id": name_of(i), "name": "A drawing, in chalk", "reach": 1.4, "free": true, "y": 0.012})


static func verb(id: String) -> String: return "Knock" if id == "sd_ladoor" else "Read it" if id.begins_with("sd_la") else ""
static func wants(id: String) -> bool: return id == name_of(0) and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	if TAILS.has(id.trim_prefix("@")):
		var who := id.trim_prefix("@")
		var l: Array = TAILS[who]
		var said: Dictionary = sub().get("said", {})
		sub()["said"] = said
		said[who] = int(said.get(who, 0)) + 1
		await s.g.talk(l[(int(said[who]) - 1) % l.size()])
		return true
	if not id.begins_with("sd_la"): return false
	var g := s.g
	if id == "sd_ladoor":
		await _knock(s)
		return true
	var i := int(id.trim_prefix("sd_la"))
	if Sides.at(SIDE.id) == Sides.DONE:
		g.bark(["It's been gone over again. It rained, and somebody went out and went OVER it.", "It's only a drawing. Keep walking. Nothing to see. ...Is that convincing?", "Left it. It's not for me. It's for whoever's next."][i % 3])
		return true
	if found(i):
		g.bark("It's %s. The handle points %s." % [ALL[i][3], (ALL[i][2] as String).to_upper()])
		return true
	if not sub().has("f"): sub()["f"] = {}
	sub().f[str(i)] = 1
	sub()["t"] = G.seconds
	if not Sides.on(SIDE.id):
		if Seasons.white(g.place): await g.talk([["Norb", "The whole sidewalk's under snow. Except here. Somebody's SWEPT this bit. So I'm meant to see it."]])
		await g.talk([["Norb", "Somebody's drawn on the sidewalk. It's a ladle. It's got an ONION in it."], ["Norb", "It isn't kids. Kids don't do shading."], ["Norb", "And the handle's a lot longer than it needs to be. It's pointing east. So that's where I'm going."]])
		Sides.begin(g, SIDE.id)
		people(g.place)
	else:
		if TAILED.has(i) and last() == i: await g.talk([["Norb", ALL[i][6]]] + TAILED[i])
		else: g.bark(ALL[i][6])
		Sides.found(g, SIDE.id, "%s. The handle points %s." % [(ALL[i][3] as String).left(1).to_upper() + (ALL[i][3] as String).substr(1), (ALL[i][2] as String).to_upper()])
	return true


# ================================================================ whoever's behind him

static var _trail: PackedVector3Array = []

## They walk where he walked, one behind the other. When he stops, so do they, and look at something else.
static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.norb == null or g.place.key != "pudding" or not Sides.on(SIDE.id): return
	var p := g.place
	var here := G.follow == SIDE.id and G.special == ""
	if not here and not p.folk.has(SPOON): return
	var me := g.norb.position
	if _trail.is_empty() or _trail[-1].distance_to(me) > 12.0: _trail = PackedVector3Array([me])
	elif _trail[-1].distance_to(me) > 0.25: _trail.append(me)
	if _trail.size() > 60: _trail = _trail.slice(20)
	for k in TAIL.size():
		var who: String = TAIL[k][1]
		if not here or last() < TAIL[k][0]:
			p.drop(who)
			continue
		var to := _trail[maxi(0, _trail.size() - 1 - 7 * (k + 1))]
		if not p.folk.has(who): _join(p, who, p.nearest_free(me + Vector3(-1.6 * (k + 1), 0, -0.4)))
		var n: Person = p.folk[who]
		var d := (to - n.position) * Vector3(1, 0, 1)
		if d.length() > 16.0: n.position = to
		elif d.length() > 0.12 and (_trail.size() > 7 * (k + 1)):
			var v := clampf(d.length() * 2.0, 1.2, 7.0)
			n.position += d.normalized() * minf(d.length(), v * dt)
			n.speed = v
			n.turn(atan2(d.x, d.z))
			continue
		if n.speed > 0.0: n.turn(randf() * TAU)
		n.speed = 0.0


static func _join(p: Place, who: String, at: Vector3) -> void:
	var n := p.person(who, at.x, at.z, 0)
	n.add_child(Kit.prop("sd_la_tail", {"n": [SPOON, NAPKIN, BOWL].find(who)}))


# ================================================================ the lodge

## The slot in the door is somebody else's, most of the time (closed.gd asks here first).
static func door(s: Story, id: String) -> bool:
	if id != SLOT or last() < ALL.size() - 1: return false
	if Sides.at(SIDE.id) == Sides.DONE:
		sub()["turn"] = int(sub().get("turn", 0)) + 1
		if int(sub().turn) % 2 == 0: return false
	await _knock(s)
	return true


static func _knock(s: Story) -> void:
	var g := s.g
	g.lock()
	Sound.play("thud", -8.0, 0.8)
	await g.wait(0.25)
	Sound.play("thud", -8.0, 0.8)
	await g.wait(0.7)
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
		g.loose()
		return
	if last() < ALL.size() - 1: # only out on the sidewalk
		await g.talk([[PERCY, "There's nobody in."], ["Norb", "That's what somebody who was in would say."]])
		g.loose()
		return
	if not sub().get("no", false): await g.talk([[PERCY, "There's nobody in."], ["Norb", "I followed the ladles."], [PERCY, "...What ladles?"], ["Norb", "The ones that come all the way from Gravy Boulevard. There's nine. There's ten, if you count the one you're ASHAMED of."], [PERCY, "Hm."]])
	for q: Array in ASKED:
		await g.talk([[PERCY, q[0]]])
		g.lock()
		var i := await g.ask(q[1])
		if g.robot and not sub().get("miss", false): i = q[2]
		g.hush()
		g.loose()
		if i != q[2]:
			sub()["no"] = true
			await g.talk([[PERCY, q[3]]])
			g.loose()
			return
	await _in(s)
	g.loose()


static func _in(s: Story) -> void:
	var g := s.g
	Sound.play("door")
	await g.wait(0.4)
	var p := g.place
	var by: Vector3 = p.things[door_id(p)].at
	var at := p.nearest_free(by + Vector3(1.2, 0, 0.7 if door_id(p) == SLOT else -0.9))
	p.person(PERCY, at.x, at.z, 0)
	g.face(g.norb, p.folk[PERCY])
	g.face(p.folk[PERCY], g.norb)
	g.cam((at + g.norb.position) * 0.5, 7.5)
	for k in 3:
		if not p.folk.has(TAIL[k][1]): _join(p, TAIL[k][1], at)
		var n: Person = p.folk[TAIL[k][1]]
		n.position = p.nearest_free(g.norb.position + Vector3(-1.2 - k * 0.9, 0, 0.9 if k == 1 else 0.3))
		n.speed = 0.0
		g.face(n, p.folk[PERCY])
	if G.hour < 17.5 or G.hour >= 20.0: # nobody's eating yet, and he's about to see them at it
		await g.talk([[PERCY, "You're early. Or you're late. It's at six."], ["Norb", "WHAT'S at six?"], [PERCY, "I couldn't say."], ["Norb", "Then I'll WAIT for it."]])
		g.ui.fade(1.0, 0.5)
		await g.wait(0.7)
		g.set_hour(18.1, true)
		g.ui.fade(0.0, 0.7)
		await g.wait(0.8)
	await g.talk([["Norb", "So this is it. The Loyal Order of the Ladle. Who do you run? The bank? The weather?"], [PERCY, "Suppers, mainly."], ["Norb", "That's what they'd call... hold on. I can see in, through the slot. That's a very long table."], ["Norb", "There's a lot of chairs. There's stew."],
		[PERCY, "Six o'clock, every night. Anybody who's a little short that week."], ["Norb", "But that's... that's only a NICE thing."], [PERCY, "Keep your voice down."],
		[PERCY, "My father started it. He had a banner made. \"FREE SUPPER.\" You know how many came?"], ["Norb", "How many?"], [PERCY, "None. Folks here would sooner go hungry than be seen going in under that banner."], [PERCY, "So he burned it, and he told one fella it was a secret society. There was an oath. There was a password. You weren't supposed to know."],
		[PERCY, "Thirty, the first week."], ["Norb", "..."], [PERCY, "Nobody minds being let in on a secret."], ["Norb", "And the ladles are so nobody's got to ask."], [PERCY, "You're quick. Most of them get it around the second bowl."],
		["Norb", "Then what are THOSE three? They've been tailing me since Custard Street."], [PERCY, "They're not tailing you, son. They've been walking past those ladles all week."], [PERCY, "They were waiting for somebody who looked like he knew where he was going."],
		["Norb", "...And that was ME?"], [PERCY, "Evening, folks. It's on the table."], [BOWL, "It IS a bowl."], ["Norb", "I know."],
		["Norb", "That's... I know that person. In the blue sweater. He's having seconds. He's laughing."], ["Norb", "I didn't see anybody."], [PERCY, "Well, now. That's the oath. You're the first one who ever said it without being told."], [PERCY, "We could use a hand, if you've got one. What are you good at?"]])
	g.lock()
	var i := await g.ask(JOBS)
	g.hush()
	g.loose()
	sub()["in"] = true
	sub()["job"] = i
	await g.talk(TOOK[i] + [["Norb", "Do I get a handshake?"], [PERCY, "It's just a regular handshake. We mean it, that's all."]])
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	for w: String in [PERCY, SPOON, NAPKIN, BOWL]: p.drop(w)
	g.set_hour(20.0, true)
	g.cam_back()
	g.ui.fade(0.0, 0.8)
	await g.wait(0.8)
	g.bark("I had two bowls. For the paperwork.")
	Sides.finish(g, SIDE.id)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_la_tail": # what each of them's got on them
		m.size = Vector3.ZERO
		match int(o.get("n", 0)):
			0: m.bar(Vector3(0.34, 0.72, 0.1), Vector3(0.34, 1.0, 0.14), 0.014, Color("c8ccd0"), 0, 0, 6).ball(Vector3(0.34, 1.05, 0.15), Vector3(0.045, 0.065, 0.02), Color("c8ccd0"), 0, 0, 6, 8)
			1: m.box(Vector3(0, 1.13, 0.2), Vector3(0.26, 0.3, 0.02), Color("f4f0e6"))
			2: m.cyl(Vector3(0, 0.98, 0.34), 0.09, 0.17, 0.1, Color("6a8ab0"), 0, 0, 14)
		return true
	if kind != "sd_ladle": return false
	m.size = Vector3(1.8, 0.02, 0.8)
	m.swept(Vector3(0.05, -0.004, 0), 2.7, 1.5)
	var c := Color("f4f2ea")
	var y := 0.004
	var line := func(a: Vector2, b: Vector2, col: Color, w := 0.045) -> void: # a stroke of chalk, flat on the ground
		var d := (b - a).normalized().orthogonal() * w * 0.5
		m.quad(Vector3(a.x - d.x, y, a.y - d.y), Vector3(b.x - d.x, y, b.y - d.y), Vector3(b.x + d.x, y, b.y + d.y), Vector3(a.x + d.x, y, a.y + d.y), col, 0, 0.03)
		m.quad(Vector3(a.x + d.x, y, a.y + d.y), Vector3(b.x + d.x, y, b.y + d.y), Vector3(b.x - d.x, y, b.y - d.y), Vector3(a.x - d.x, y, a.y - d.y), col, 0, 0.03)
	var mid := Vector2(-0.55, 0)
	for i in 14: line.call(mid + Vector2.from_angle(TAU * i / 14.0) * 0.36, mid + Vector2.from_angle(TAU * (i + 1.15) / 14.0) * 0.36, c, 0.06)
	line.call(Vector2(-0.19, 0.03), Vector2(0.92, 0.03), c, 0.06)
	line.call(Vector2(-0.19, -0.05), Vector2(0.92, -0.05), c, 0.03)
	line.call(Vector2(0.92, -0.05), Vector2(1.06, -0.02), c, 0.07)
	line.call(Vector2(1.06, -0.02), Vector2(0.98, 0.12), c, 0.07)
	var col := Color(o.get("c", "ffffff") as String)
	var turned := func(l: Array, w := 0.05) -> void: # what's in the bowl: strokes, from the middle
		for i in range(0, l.size(), 2): line.call(mid + l[i], mid + l[i + 1], col, w)
	match o.get("what", ""):
		"an onion": turned.call([Vector2(-0.14, 0.02), Vector2(0, 0.17), Vector2(0, 0.17), Vector2(0.14, 0.02), Vector2(0.14, 0.02), Vector2(0, -0.12), Vector2(0, -0.12), Vector2(-0.14, 0.02), Vector2(0, -0.12), Vector2(0.03, -0.24), Vector2(0, 0.16), Vector2(0, -0.1)])
		"a carrot": turned.call([Vector2(-0.09, -0.08), Vector2(0, 0.22), Vector2(0, 0.22), Vector2(0.09, -0.08), Vector2(-0.09, -0.08), Vector2(0.09, -0.08), Vector2(0, -0.08), Vector2(-0.07, -0.22), Vector2(0, -0.08), Vector2(0.07, -0.22)])
		"a potato": turned.call([Vector2(-0.17, 0.02), Vector2(-0.06, 0.13), Vector2(-0.06, 0.13), Vector2(0.13, 0.11), Vector2(0.13, 0.11), Vector2(0.18, -0.03), Vector2(0.18, -0.03), Vector2(0.04, -0.13), Vector2(0.04, -0.13), Vector2(-0.17, 0.02), Vector2(-0.05, -0.01), Vector2(-0.03, 0.01), Vector2(0.06, 0.0), Vector2(0.08, 0.02)])
		"an ear of corn": turned.call([Vector2(0, -0.2), Vector2(0, 0.2), Vector2(-0.07, -0.14), Vector2(-0.07, 0.14), Vector2(0.07, -0.14), Vector2(0.07, 0.14)], 0.055)
		"a green bean", "a pickle": turned.call([Vector2(-0.17, -0.1), Vector2(-0.03, 0.05), Vector2(-0.03, 0.05), Vector2(0.17, 0.11)], 0.07 if o.what == "a green bean" else 0.15)
		"a mushroom": turned.call([Vector2(-0.18, 0), Vector2(0, -0.17), Vector2(0, -0.17), Vector2(0.18, 0), Vector2(-0.18, 0), Vector2(0.18, 0), Vector2(-0.04, 0), Vector2(-0.04, 0.17), Vector2(0.04, 0), Vector2(0.04, 0.17)])
		"peas": turned.call([Vector2(-0.14, 0.0), Vector2(-0.06, 0.0), Vector2(0.06, -0.08), Vector2(0.14, -0.08), Vector2(0.02, 0.12), Vector2(0.1, 0.12)], 0.09)
		"a slice of bread": turned.call([Vector2(-0.13, 0.15), Vector2(0.13, 0.15), Vector2(0.13, 0.15), Vector2(0.13, -0.1), Vector2(0.13, -0.1), Vector2(-0.13, -0.1), Vector2(-0.13, -0.1), Vector2(-0.13, 0.15), Vector2(-0.16, -0.14), Vector2(0.16, -0.14)])
		"a bay leaf": turned.call([Vector2(0, 0.24), Vector2(0, -0.22), Vector2(0, 0.17), Vector2(-0.11, 0), Vector2(-0.11, 0), Vector2(0, -0.2), Vector2(0, 0.17), Vector2(0.11, 0), Vector2(0.11, 0), Vector2(0, -0.2)])
	if int(o.get("out", 0)):
		line.call(Vector2(-0.95, -0.38), Vector2(0.5, 0.38), Color("d8564a"), 0.09)
		line.call(Vector2(-0.95, 0.38), Vector2(0.5, -0.38), Color("d8564a"), 0.09)
	if int(o.get("hop", 0)): # somebody's hopscotch
		for i in 5:
			var x := -1.5 + i * 0.62
			for q: Array in [[Vector2(x, -0.31), Vector2(x + 0.62, -0.31)], [Vector2(x, 0.31), Vector2(x + 0.62, 0.31)], [Vector2(x, -0.31), Vector2(x, 0.31)]]: line.call(q[0], q[1], Color("e89ab8"), 0.04)
		line.call(Vector2(1.6, -0.31), Vector2(1.6, 0.31), Color("e89ab8"), 0.04)
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the ladles, " + t)
	var s := g.story
	G.extra.erase("sides")
	await g.go("pudding", "porch")
	if not can(g.place):
		if Streets.out("lodge"):
			for q: Array in ALL + [DOOR]: if Vector3(q[0], 0, q[1]).distance_to(g.place.nearest_free(Vector3(q[0], 0, q[1]))) >= 1.2: bad.call("%s, %s can't be stood on" % [q[0], q[1]])
		print("ROBOT the ladles have to wait for the lodge")
		return
	for i in ALL.size() - 1: # does each handle point at the next?
		var d := Vector2(ALL[i + 1][0] - ALL[i][0], ALL[i + 1][1] - ALL[i][1]).normalized()
		if d.dot({"east": Vector2.RIGHT, "west": Vector2.LEFT, "south": Vector2.DOWN, "north": Vector2.UP}[ALL[i][2]]) < 0.97: bad.call("number %d points the wrong way" % i)
		if g.place.path(g.place.nearest_free(Vector3(ALL[i][0], 0, ALL[i][1])), g.place.nearest_free(Vector3(ALL[i + 1][0], 0, ALL[i + 1][1]))).is_empty(): bad.call("he can't walk from %d to the next" % i)
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	if g.place.things.has(name_of(1)): bad.call("they're all out before he's seen the first")
	var way := door_id(g.place)
	for i in ALL.size():
		if not g.place.things.has(name_of(i)): return bad.call("number %d isn't there" % i)
		await s.use(name_of(i))
		if how_many() != i + 1: bad.call("number %d doesn't count" % i)
		await s.use(name_of(i))
		if i == 3: await s.use(way)
		sub()["t"] = -500.0
		if i < ALL.size() - 1 and "steps" not in note().hint: bad.call("no help when he's slow")
	G.follow = SIDE.id
	for k in 60: # they come along behind, and they talk
		g.norb.position += Vector3(0, 0, -0.3)
		tick(g, 0.1)
	for q: Array in TAIL:
		if not g.place.folk.has(q[1]): return bad.call("%s isn't behind him" % q[1])
		if g.place.folk[q[1]].position.distance_to(g.norb.position) > 9.0: bad.call("%s can't keep up" % q[1])
		for k in 3: await s.use("@" + str(q[1]))
	G.follow = ""
	tick(g, 0.1)
	if g.place.folk.has(SPOON): bad.call("they follow him when he isn't following it")
	G.follow = SIDE.id
	sub()["no"] = true
	if note().get("at", "") != way: bad.call("no arrow to the door")
	sub()["no"] = false
	sub()["miss"] = true
	for i in 40:
		if sub().get("in", false): break
		if i == 20: sub()["miss"] = false # it's only luck till then, and he knows the answers
		await s.use(way)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("they never let him in")
	if [PERCY, SPOON, NAPKIN, BOWL].any(func(w: String) -> bool: return g.place.folk.has(w)): bad.call("Percy's still out there")
	for i in 10: await s.use(way)
	await s.use(name_of(0))
	for l: Array in TOOK: await g.talk(l)
	if not medal("sd_lid"): bad.call("no medal")
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT %d ladles, and a supper at %s" % [ALL.size(), way])
	G.extra.erase("sides")
