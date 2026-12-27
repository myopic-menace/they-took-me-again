class_name Flock
extends RefCounted
## SPOILERS. The Honorable Goose: a day in office, with Norb in a bush. You are the mayor.
## It runs from the case "A Day In Office" (cases.gd), and then goes back to where Norb was.
## Steps work as in story.gd. While one of these is on, G.hero is "Goose". He only ever says one word, so nobody records him.

const LOOKS := {
	"duckpond": "Office.", "statue": "Man. Hard. Sat on him.", "newsbox": "Paper. My face. Ate it.", "pigeon": "Staff.", "swing": "No.", "copcar": "Warm lid. Good lid.", "busstop": "They wait here. For me? For me.",
	"mailbox": "Bit this. Would again.", "stevebox": "\"NO JUNK MAIL.\" Is a man in a coat. Is four of something in a coat. Don't care.", "fizz": "Hums. I hum back.", "watertower": "High pond. Cruel.", "gnome0": "Small men. All stopped. Good.",
	"townflag": "Not bread.", "mayordesk": "Desk. Mine.", "oldmayors": "All the ones before. None of them could swim.", "holemap": "Holes. Every one's a small pond. FIX SOME. KEEP SOME.", "lawbooks": "Ate nine. Now I am the law.", "oldsandwich": "Sandwich. Under glass. Who does this. WHO DOES THIS.",
	"nbush": "This bush has knees.", "redphone": "Loud egg.", "bradvan": "Slept on it. Did other things on it.", "bench": "Mine.", "tree": "Tall. Dirty. Full of cousins.", "helium": "Bird food? No. Bad.", "pump": "Not a drink. Checked.",
	"dinerbin": "Second office.", "dinerstar": "\"ALL YOU CAN EAT.\" They changed the sign. After me.", "jukebox": "It starts. I scream. It stops.", "bingodoor": "Something in there smells like cake.", "watersign": "Danger? Yes. Me.", "gazebo": "Good roof.",
}
const SHRUGS := ["Not bread.", "Mine.", "I'll allow it.", "Fought it. Won.", "Hm. No.", "Looks at me. I look at it. It loses.", "Seen it from above. Better.", "Could sit on it. Won't.", "That's going to be mine later.", "Shiny. Not shiny enough.", "Turned my back on it. That's an insult."]
## What people say to him, and not to Norb: [name ("" for anybody else), which steps ([] for all of them), lines].
const SAYS := [
	["Sheriff Buckley", [], ["Mr. Mayor. Nothing to report. The bench is clear, if you want it."]],
	["Wanda", [], ["No shoes, no service, sugar. ...Oh, go ahead. You're the mayor."]],
	["Brad", [], ["Bro. Mr. Bro. Can I get a picture? ...Ow. OW. Okay. No picture."]],
	["Kiran", [], ["We don't take bread, Mr. Mayor. ...Okay. I'll take the bread."]],
	["Mom", [], ["Hello, Mr. Mayor. You've got something on your beak, hon. ...There."]],
	["Ms. Quill", [], ["Shh. ...I'm so sorry, Mr. Mayor. It's a habit."]],
	["Regular Steve", [], ["MR. MAYOR. I ALSO HAVE A NECK."]],
	["", [], ["I voted for you, Mr. Mayor. I'd do it again.", "Oh! Go ahead, Mr. Mayor. You were here first.", "Mr. Mayor, about my taxes. ...No. No, you're right.", "I don't have any bread, Mr. Mayor. I'm sorry. I'll bring some Thursday.",
		"You're shorter than I expected, Mr. Mayor. In a good way.", "There's a pothole on my street, Mr. Mayor. ...You've been IN it?", "I shook your wing at the fair. I've still got the mark.", "My kid wants to be you when she grows up. We've had a talk.", "He looked at me. The MAYOR looked at me.", "Nobody's ever listened to me like that, Mr. Mayor."]],
]
const ACTUALLYS := ["HONK."]
const FILES := "No pockets."
const CRUSTS := [[37.0, 47.0], [40.6, 46.8], [39.0, 49.2], [41.6, 48.3], [36.3, 48.6]]
const STAKES := [[33.6, 46.4], [44.6, 47.0], [35.6, 51.2], [42.6, 51.0]]
const VOTERS := {"Gus": "h_v0", "Dot": "h_v1", "Some Kid": "h_v2", "Mrs. Hendershot": "h_v3"}
const PAVERS := ["Len", "Other Len", "Young Len"]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


## His one word, said the way it's written.
static func call_out(words: String) -> void:
	if "HONK" not in words.to_upper(): return
	var soft := words != words.to_upper()
	Sound.play("honk", -11.0 if soft else -5.0, 0.72 if soft else 1.22 if "?" in words else 0.92 if "!" in words else 1.0)


## The honk key. Whoever's nearest takes it personally.
static func honk(game: Game) -> void:
	var me := game.norb
	Sound.play("honk", -4.0, randf_range(0.9, 1.1))
	me.pose = "honk"
	game.stage.shake = 0.15
	game.get_tree().create_timer(0.45, false).timeout.connect(func() -> void:
		if is_instance_valid(me) and me.pose == "honk": me.pose = "stand")
	var best: Person = null
	var far := 2.8
	for n: String in game.place.folk:
		var p: Person = game.place.folk[n]
		var d := p.position.distance_to(me.position)
		if p.visible and d < far and game.place.clear(me.position, p.position):
			far = d
			best = p
	if best == null:
		return
	me.face_to(best.position)
	if best.pose in ["stand", "bored"]:
		best.pose = "panic"
		best.face_to(me.position)
		game.get_tree().create_timer(0.8, false).timeout.connect(func() -> void:
			if is_instance_valid(best) and best.pose == "panic": best.pose = "stand")
	var on: Dictionary = game.story.now.get("on", {})
	if on.has("@" + best.who) and game.story.usable("@" + best.who): game.use("@" + best.who)


# ================================================================ the town, from down here

## The pond's in the way of everybody but him.
static func pond(p: Place, open: bool) -> void:
	if open == p.has_meta("pond"): return
	if open:
		var kept := {}
		for t: Vector2i in p.blocks:
			if t.x < 33 or t.x > 45 or t.y < 44 or t.y > 52: continue
			var wet: Array = p.blocks[t].filter(func(b: Array) -> bool: return b[1] == null and (b[0] as Rect2).size == Vector2.ONE)
			if wet.is_empty(): continue
			kept[t] = wet
			p.blocks[t] = p.blocks[t].filter(func(b: Array) -> bool: return b not in wet)
		p.set_meta("pond", kept)
	else:
		var kept: Dictionary = p.get_meta("pond")
		for t: Vector2i in kept: p.blocks[t].append_array(kept[t])
		p.remove_meta("pond")
	p._new.append(Rect2i(32, 43, 15, 11)) # it's asked only for where something's changed
	p._mark_paths()


static func wet(at: Vector3) -> bool:
	return Game.me.place.key == "pudding" and at.x > 34 and at.x < 44 and at.z > 45 and at.z < 51 and Vector2(floorf(at.x) - 38.5, (floorf(at.z) - 47.5) * 1.5).length() < 4.2


## Everything of his is put away, and the town's as he left it.
static func tidy() -> void:
	for k: String in ["pudding", "office"]:
		if not Game.me.places.has(k): continue
		var p: Place = Game.me.places[k]
		if k == "pudding": pond(p, false)
		for id: String in p.things.keys():
			if id.begins_with("h_") or id == "nbush": p.remove(id)
		if p.has_meta("goose"): (p.get_meta("goose") as Node3D).visible = true
		if p.has_meta("bushat"): p.remove_meta("bushat")


func _swap(p: Place) -> void: # there's only one of him
	if p.has_meta("goose"):
		var n: Node3D = p.get_meta("goose")
		n.visible = false
		p.unblock(n)


func folk() -> void:
	var p := g.place
	var id: String = s.now.id
	if G.place == "office":
		_swap(p)
		p.person("Ms. Quill", 10.7, 6.8, 300)
		if not p.things.has("nbush"): p.put("pottednorb", 4.0, 8.9, 40, {}, Places.u("nbush", "A potted plant", "", {"reach": 1.6}))
		return
	if G.place != "pudding": return
	Mayor.square(p)
	_swap(p)
	pond(p, true)
	for i in CRUSTS.size():
		if id == "h_swim" and not G.did("h_c%d" % i) and not p.things.has("h_crust%d" % i):
			p.put("crust", CRUSTS[i][0], CRUSTS[i][1], i * 70.0, {}, Places.u("h_crust%d" % i, "Bread", "", {"free": true, "reach": 0.9}))
	if id in ["h_swim", "h_walk", "h_press", "h_pave"] and not p.things.has("nbush"):
		var at: Vector2 = {"h_swim": Vector2(31.4, 46.6), "h_walk": Vector2(33.4, 44.0), "h_press": Vector2(91.4, 35.4)}.get(id, Vector2(32.0, 48.6))
		p.put("bushnorb", at.x, at.y, 40, {}, Places.u("nbush", "A bush", "", {"free": true, "reach": 1.5}))
	if id == "h_swim":
		p.person("Sheriff Buckley", 30.0, 40.4, 270) # going the other way. He was never here
	if id in ["h_swim", "h_walk"]:
		p.person("Gus", 46.4, 36.2, 20)
		p.person("Dot", 60.6, 36.5, 10)
		p.person("Some Kid", 73.8, 36.2, 0)
		p.person("Mrs. Hendershot", 85.6, 36.2, 20)
	if id == "h_press":
		if not p.things.has("h_stand"): p.put("pressstand", 97.2, 32.6, 0, {}, Places.u("h_stand", "The microphones", "", {"free": true, "reach": 1.6}))
		for q: Array in [["Ms. Quill", 98.9, 33.2, 300], ["Wanda", 94.8, 35.6, 150], ["Brad", 96.0, 36.4, 165], ["Some Kid", 97.4, 36.6, 180], ["Sheriff Buckley", 98.8, 36.3, 200], ["Dot", 93.6, 34.4, 120], ["Regular Steve", 100.2, 35.4, 230]]:
			p.person(q[0], q[1], q[2], q[3])
	if id == "h_pave":
		if not p.things.has("h_truck"):
			p.put("pavetruck", 40.4, 41.6, 90, {}, Places.u("h_truck", "A truck full of hot tar", ""))
			p.put("pavesign", 36.0, 44.5, 0, {}, Places.u("h_sign", "A sign", "", {"free": true}))
		for i in STAKES.size():
			if not G.did("h_s%d" % i) and not p.things.has("h_stake%d" % i):
				p.put("surveystake", STAKES[i][0], STAKES[i][1], i * 50.0, {}, Places.u("h_stake%d" % i, "A stake", "", {"free": true, "reach": 1.0}))
		p.person("Mr. Paverly", 38.4, 44.6, 30)
		for i in PAVERS.size():
			if not G.did("h_d%d" % i):
				var q: Array = [[32.6, 47.4, 90], [39.6, 51.8, 180], [45.4, 49.0, 270]][i]
				p.person(PAVERS[i], q[0], q[1], q[2])


## The bush keeps up. It never moves while he's looking at it.
func bush(dt: float) -> void:
	var p := g.place
	if not p.things.has("nbush"): return
	var n: Node3D = p.things.nbush.node
	var me := g.norb
	me.set_meta("wet", wet(me.position))
	if s.now.id != "h_walk": return
	var d := (me.position - n.position) * Vector3(1, 0, 1)
	var seen := absf(angle_difference(me.rotation.y, atan2(-d.x, -d.z))) < 0.9
	if d.length() > 22.0: n.position = p.nearest_free(me.position - me.facing() * 14.0)
	elif d.length() > 3.4 and not seen:
		n.position += d.normalized() * dt * minf(9.0 if g.robot else 5.2, d.length() * 1.3)
		n.position.y = absf(sin(me._t * 11.0)) * 0.09
		n.rotation.z = sin(me._t * 11.0) * 0.07
		if fmod(me._t, 0.42) < dt: Sound.play("step", -20.0, 1.6)
	else:
		if n.position.y > 0.01 and d.length() < 9.0 and seen:
			g.bark(Fresh.of(["I'm a bush.", "Rustle. Rustle rustle.", "Don't mind me. I'm DECIDUOUS."]), n)
		n.position.y = 0.0
		n.rotation.z = 0.0
	p.things.nbush.at = n.position


func swim(_dt: float) -> void:
	var me := g.norb
	var was: bool = me.get_meta("wet", false)
	var now := wet(me.position)
	me.set_meta("wet", now)
	if now != was: Sound.play("splash", -10.0)


# ================================================================ the day

func _next_crust() -> String:
	for i in CRUSTS.size():
		if not G.did("h_c%d" % i): return "h_crust%d" % i
	return ""


func _next_voter() -> String:
	for k: String in VOTERS:
		if not G.did(VOTERS[k]): return "@" + k
	return ""


func _next_job() -> String:
	for i in STAKES.size():
		if not G.did("h_s%d" % i): return "h_stake%d" % i
	for i in PAVERS.size():
		if not G.did("h_d%d" % i): return "@" + PAVERS[i]
	return "@Mr. Paverly"


func _eat(i: int) -> void:
	if not g.place.things.has("h_crust%d" % i): return
	g.lock()
	g.norb.pose = "peck"
	Sound.play("splash", -8.0, 1.4)
	await g.wait(0.7)
	g.place.remove("h_crust%d" % i)
	Sound.play("munch", -4.0)
	g.norb.pose = "stand"
	G.flags["h_c%d" % i] = true
	var n := CRUSTS.size() - range(CRUSTS.size()).filter(func(k: int) -> bool: return not G.did("h_c%d" % k)).size()
	match n:
		1: await say("Norb", "He eats. Sourdough. White. He's not a CRUST snob. He's a man of the people.")
		2: await say("Norb", "Where does the bread COME from? It's there every morning. Five pieces. There's a budget. There's a shadow budget.")
		3: await say("Norb", "He's staring at my bush. Everybody stay calm. By everybody, I mean the spider.")
		4: await say("Norb", "My leg's asleep. My leg's the only one who GOT any.")
		5: await say("Norb", "Breakfast's over. He's getting out. He's shaking himself off. ...He's looking at his watch. No. It's a leg.")
	g.hush()
	g.loose()
	s.done("h_c%d" % i)


func _greet(who: String) -> void:
	var p: Person = g.place.folk[who]
	p.face_to(g.norb.position)
	var l: Array = {
		"Gus": [["Gus", "Mornin', Mr. Mayor."], ["Goose", "HONK."], ["Gus", "Yep. ...Yep. You're not wrong."], ["Gus", "That's the best talk I've had all week."]],
		"Dot": [["Dot", "Morning, hon. I sorted your mail. It's mostly birdseed, and one from the Governor. I ate the birdseed."], ["Goose", "HONK?"], ["Dot", "It was dark."]],
		"Some Kid": [["Some Kid", "Is it true you've got teeth on your tongue?"], ["Goose", "HONK!"], [null, "shake"], ["Some Kid", "..."], ["Some Kid", "It's true. Best mayor ever."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "You stepped on my begonias, Mr. Mayor."], ["Goose", "HONK."], ["Mrs. Hendershot", "Well. If it's for the town."], ["Mrs. Hendershot", "There's a bush behind you, dear. It wasn't there a minute ago. It's got a hat on."]]}[who]
	await talk(l)
	s.done(VOTERS[who])


func _flee(who: String) -> void:
	var p: Person = g.place.folk[who]
	p.pose = "panic"
	Sound.play("whoosh", -6.0)
	var to: Vector3 = g.place.nearest_free(Vector3(42.6, 0, 43.0))
	for q: Vector3 in g.place.path(p.position, to):
		var d := q - p.position
		p.turn(atan2(d.x, d.z))
		p.speed = 5.0
		var tw := g.create_tween()
		tw.tween_property(p, "position", q, maxf(0.01, d.length() / 7.0))
		await tw.finished
	Sound.play("door", -4.0)
	g.place.drop(who)


func steps() -> Array:
	var on_crusts := {"nbush": func() -> void: await talk([["Goose", "HONK?"], ["Norb", "...Tweet."]])}
	for i in CRUSTS.size(): on_crusts["h_crust%d" % i] = _eat.bind(i)
	var on_voters := {"nbush": func() -> void:
		await talk([["Goose", "HONK."], ["Norb", "I'm a bush, Your Honor. I'm on MY side of the sidewalk."]])}
	for k: String in VOTERS: on_voters["@" + k] = _greet.bind(k)
	var on_park := {"nbush": func() -> void: await talk([["Norb", "Psst. Your Honor. There's men. There's a truck full of road."], ["Norb", "I'd help. But I'm rooted here."]]),
		"h_truck": func() -> void: g.bark("Hot. Black. Smells like the end of ponds."),
		"h_sign": func() -> void: g.bark("\"COMING SOON.\" No."),
		"@Mr. Paverly": _paverly}
	for i in STAKES.size(): on_park["h_stake%d" % i] = _stake.bind(i)
	for i in PAVERS.size(): on_park["@" + PAVERS[i]] = _len.bind(i)
	return [
	{"id": "h_swim", "hero": "Goose", "no_cases": true, "place": "pudding", "spot": Vector3(33.4, 0, 47.6), "turn": 60.0, "hour": 6.6, "title": ["THE DUCK POND, 6:30 AM", "The Honorable Goose"], "goal": "Have breakfast", "sub": "There's bread on the pond. You can swim. You're EXCELLENT at it.", "at": _next_crust, "need": ["h_c0", "h_c1", "h_c2", "h_c3", "h_c4"],
		"cast": folk, "tick": swim,
		"run": func() -> void:
			g.lock()
			g.norb.pose = "asleep"
			g.ui.fade(0.0, 1.4)
			await g.wait(1.2)
			g.stage.watch = g.place.things.nbush.node
			await g.wait(0.6)
			await say("Norb", "Six thirty A.M. I'm in a bush. I've been in it since four. There's a spider. We've got an understanding.")
			await say("Norb", "Nobody knows what the mayor DOES all day. Today, I find out. All of it. On tape.")
			g.stage.watch = null
			await g.wait(0.5)
			g.norb.pose = "stand"
			await say("Goose", "honk.")
			await say("Norb", "He's up. The most powerful bird in Pudding Falls. He looks at the town. The town looks away.")
			await say("Norb", "He's seen me. ...No. He's seen a bush. I'm GREAT at this.")
			g.hush()
			g.loose()
			g.ui.toast("You are the mayor", "%s honks. Whoever's nearest will take it personally." % Controls.key("lecture"), Color("9ac0ff")),
		"on": on_crusts},

	{"id": "h_walk", "hero": "Goose", "no_cases": true, "place": "pudding", "back": Vector3(33.4, 0, 45.0), "goal": "Walk to work", "sub": "Say good morning to the voters, on Maple Street. All four of them.", "at": _next_voter, "need": VOTERS.values(),
		"cast": folk, "tick": bush, "on": on_voters},

	{"id": "h_press", "hero": "Goose", "no_cases": true, "place": "pudding", "spot": Vector3(92.4, 0, 33.6), "turn": 60.0, "hour": 9.0, "goal": "Face the press", "sub": "The town square. There are microphones. They're about beak height.", "at": "h_stand", "need": ["h_pressed"],
		"cast": folk,
		"on": {"nbush": func() -> void: await talk([["Norb", "Ask him about the pension. Somebody. ANYBODY. I can't. I'm FLORA."]]),
			"h_stand": func() -> void:
			g.norb.position = Vector3(97.2, 0, 31.9)
			g.norb.turn(0, true)
			await talk([["Ms. Quill", "The mayor will take five questions. One at a time. In a whisper."], ["Brad", "I've got a question. Why is he a goose?"], ["Ms. Quill", "The mayor will take five OTHER questions."]])
			await g.play(Press.new())
			g.norb.pose = "honk"
			Sound.play("cheer", -4.0)
			await talk([["Wanda", "He just GETS it, you know?"], ["Brad", "It's a GOOSE! It's a goose at a MICROPHONE! He doesn't know what he's SAYING!"], ["Ms. Quill", "Neither did the last one. And he was flat."],
				["Regular Steve", "I ALSO SUPPORT THE LARGE DUCK."], ["Norb", "Not ONE slip. Five questions, and he never once said \"no comment\". He's either honest, or he's the best I've ever seen."]])
			g.norb.pose = "stand"
			s.done("h_pressed")}},

	{"id": "h_budget", "hero": "Goose", "no_cases": true, "place": "office", "spot": "door", "turn": 180.0, "hour": 11.0, "goal": "Do the paperwork", "sub": "The desk. There's a pile. There's always a pile.", "at": "mayordesk", "need": ["h_signed"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await g.wait(0.6)
			await talk([["Norb", "I got in. Nobody's stopped me. I'm a plant. In BOTH senses."]]),
		"on": {"nbush": func() -> void: await talk([["Goose", "HONK?"], ["Ms. Quill", "I don't remember ordering a fern, Mr. Mayor. ...It's breathing very heavily, for a fern."], ["Norb", "..."], ["Norb", "Photosynthesis."]]),
			"mayordesk": func() -> void:
			g.norb.position = Vector3(8.0, 0, 3.9)
			g.norb.turn(0, true)
			await talk([["Ms. Quill", "The usual, Mr. Mayor. If it's good for the town, sit on it, and I'll call that a stamp."], ["Ms. Quill", "If it isn't, bite it. I've brought spare paper. I've brought a lot of spare paper."]])
			await g.play(Budget.new())
			await talk([["Ms. Quill", "That's the whole year done. The last mayor took nine. He never turned a page."], ["Ms. Quill", "There's just this one. It's odd. It's already been approved."], [null, "paper"], ["Ms. Quill", "\"DUCK POND. TO BE FILLED IN, AND PAVED. FORTY PARKING SPACES. TODAY, THREE O'CLOCK.\""],
				["Goose", "..."], ["Norb", "The pond? They can't pave the POND! That's where I didn't learn to SWIM!"], ["Ms. Quill", "Did that fern just shout?"], [func() -> void: g.norb.pose = "honk"], ["Goose", "HONK!"], ["Ms. Quill", "Yes, Mr. Mayor. I'll hold your calls."]])
			s.done("h_signed")}},

	{"id": "h_pave", "hero": "Goose", "no_cases": true, "place": "pudding", "spot": Vector3(31.0, 0, 44.9), "turn": 90.0, "hour": 15.0, "goal": "Save the pond", "sub": "Pull up the four stakes. Then have a word with the men. You've only got one word.", "at": _next_job, "need": ["h_saved"],
		"cast": folk, "tick": swim,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.6)
			g.stage.watch = g.place.folk["Mr. Paverly"]
			await g.wait(0.7)
			await say("Mr. Paverly", "That's a lovely flat pond. Lovely. You'd hardly know you were standing on it. Right, Len. Pave it.")
			await say("Len", "There's a goose, boss.")
			await say("Mr. Paverly", "It says NO DUCKS, Len. Read the sign.")
			await say("Len", "It's not a duck, boss.")
			g.stage.watch = null
			await g.wait(0.4)
			g.hush()
			g.loose(),
		"on": on_park},

	{"id": "h_dusk", "hero": "Goose", "no_cases": true, "place": "pudding", "spot": Vector3(36.0, 0, 44.4), "turn": 180.0, "hour": 18.7, "goal": "Say good night to the pond", "sub": "It's been a long day. The sign, by the water.", "at": "duckpond", "need": ["h_stayed"],
		"cast": folk, "tick": swim,
		"on": {"duckpond": _dusk},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.2)
			if not g.robot:
				await g.ui.title("THE HONORABLE GOOSE", "He Declined To Comment.", 2.8)
			g.loose()
			tidy()
			G.place = "basement"
			G.step = s.index("after") - 1}]


func _stake(i: int) -> void:
	if not g.place.things.has("h_stake%d" % i): return
	g.lock()
	g.norb.pose = "peck"
	await g.wait(0.6)
	Sound.play("pop", -3.0)
	g.place.remove("h_stake%d" % i)
	g.norb.pose = "stand"
	G.flags["h_s%d" % i] = true
	g.loose()
	g.bark(["Stick. Mine.", "Also mine.", "Mine. Bad stick.", "That's all the sticks. Now the men."][range(4).filter(func(k: int) -> bool: return G.did("h_s%d" % k)).size() - 1])
	s.done("h_s%d" % i)


func _len(i: int) -> void:
	var who: String = PAVERS[i]
	g.place.folk[who].face_to(g.norb.position)
	var honk_ := [func() -> void:
		g.norb.pose = "honk"
		g.place.folk[who].pose = "panic"
		g.stage.shake = 0.4]
	var l: Array = [
		[["Len", "I've paved a hornet's nest. I've paved a Mime. I'm not frightened of a..."], honk_, ["Goose", "HONK!"], ["Len", "I've got a FAMILY!"]],
		[["Other Len", "Nice birdie. Nice... boss? BOSS? It's making EYE CONTACT."], honk_, ["Goose", "HONK!"], ["Other Len", "I'm in the truck! I LIVE in the truck now!"]],
		[["Young Len", "Hello. It's my first day."], honk_, ["Goose", "HONK!"], ["Young Len", "It's my last day."]]][i]
	g.lock()
	await talk(l)
	g.norb.pose = "stand"
	await _flee(who)
	g.loose()
	s.done("h_d%d" % i)


func _paverly() -> void:
	if _next_job() != "@Mr. Paverly":
		await talk([["Mr. Paverly", "Not now, birdie. Three fine men and four good stakes say there's a parking lot here by supper."]])
		return
	g.lock()
	var p: Person = g.place.folk["Mr. Paverly"]
	p.face_to(g.norb.position)
	await say("Mr. Paverly", "Now, now. No need for that. I've got a contract. It's all legal. I asked the mayor himself.")
	await say("Goose", "HONK?")
	await say("Mr. Paverly", "The one before. I said, \"Mr. Mayor, can I pave the pond?\" And he looked me right in the eye, and he didn't say no.")
	await say("Mr. Paverly", "I went back every Friday, for nine years. Never once said no. Lovely fella. Never blinked.")
	await say("Norb", "He was CARDBOARD!")
	await say("Mr. Paverly", "...Who said that?")
	await say("Norb", "Nobody. I'm a bush.")
	await say("Mr. Paverly", "Well, he signed it. There. That's his mark.")
	await say("Norb", "That's PIZZA!")
	g.norb.pose = "peck"
	await g.wait(0.5)
	Sound.play("paper")
	await g.wait(0.3)
	Sound.play("munch")
	await say("Mr. Paverly", "That's my... he's EATING it. That was the only copy!")
	g.norb.pose = "stand"
	await say("Goose", "HONK.")
	await say("Mr. Paverly", "...")
	p.pose = "bored"
	await say("Mr. Paverly", "You know what? Fine. I never even LIKED paving. It was Dad's thing. \"One day, son, all this will be flat.\"")
	await say("Mr. Paverly", "I just like it when there's a hole, and then there isn't one.")
	await say("Norb", "...")
	await say("Norb", "Sir. Mister. I'm speaking as a bush. This town's got thirty four potholes. I've fallen in every one.")
	await say("Mr. Paverly", "Thirty four?")
	await say("Norb", "Nobody's touched them since 1996. There's one on Pickle Street with a FISH in it.")
	p.pose = "stand"
	await say("Mr. Paverly", "Oh, Mr. Mayor. I'd do that for nothing.")
	g.norb.pose = "cheer"
	await say("Goose", "HONK.")
	Sound.play("stamp")
	await say("Norb", "He's sitting on the man's foot. That's a stamp. It's official. I've just watched a government work.")
	Sound.play("cheer", -4.0)
	g.norb.pose = "stand"
	g.hush()
	await g.ui.fade(1.0, 0.8)
	for k: String in g.place.things.keys():
		if k in ["h_truck", "h_sign", "nbush"]: g.place.remove(k)
	g.place.drop("Mr. Paverly")
	g.loose()
	s.done("h_saved")


func _dusk() -> void:
	g.lock()
	var p := g.place
	g.norb.position = p.nearest_free(Vector3(34.2, 0, 47.4))
	g.norb.turn(PI * 0.5, true)
	g.norb.pose = "sit"
	await g.wait(1.0)
	var v := Flight.new()
	p.add_child(v)
	if g.robot: v.t = 6.0
	Sound.play("honk", -20.0, 1.3)
	await g.wait(1.0)
	Sound.play("honk", -17.0, 1.15)
	g.norb.pose = "up"
	g.stage.want_zoom = 13.0
	await g.wait(1.6 if not g.robot else 0.1)
	await say("Goose", "honk?")
	p.person("Norb", 30.6, 49.4, 45)
	var him: Person = p.folk["Norb"]
	Sound.play("rustle", -4.0)
	await say("Norb", "Don't get up. It's just me. I was the bush. I was ALSO the fern.")
	var to := p.nearest_free(Vector3(33.2, 0, 48.3))
	him.turn(atan2(to.x - him.position.x, to.z - him.position.z))
	him.speed = 1.4
	var tw := g.create_tween()
	tw.tween_property(him, "position", to, 1.8 if not g.robot else 0.05)
	await tw.finished
	him.speed = 0.0
	him.turn(PI * 0.5)
	him.pose = "ground"
	await say("Norb", "That's them, isn't it? One, Two and Three. From the fair.")
	await say("Norb", "They got out. They're going south. They looked really good up there.")
	await say("Goose", "honk.")
	await say("Norb", "You could go. You've got wings. I've got a bus pass, and I get nervous past the motel.")
	if g._robot: s.right = 1
	var i := await g.ask(["Spread your wings", "Look at the town", "Honk"])
	s.right = -1
	match i:
		0:
			g.norb.pose = "cheer"
			await g.wait(1.4)
			g.norb.pose = "sit"
			await say("Norb", "...")
			await say("Norb", "And you put them AWAY again. Yeah. I do that with my suitcase.")
		1:
			g.norb.turn(PI)
			await g.wait(0.9)
			await say("Norb", "Yeah. It's not much. It's got one light, and it's mostly amber.")
		2:
			g.norb.pose = "honk"
			await say("Goose", "HONK!")
			g.norb.pose = "sit"
			await say("Norb", "...They're not turning around. But they HEARD you.")
	g.norb.pose = "sit"
	await say("Norb", "Everybody asks why I never left. Like it's a thing that's WRONG with me.")
	await say("Norb", "Somebody's got to know where all the potholes are.")
	await say("Goose", "honk.")
	await say("Norb", "...Yeah. You, too.")
	p.person("Sheriff Buckley", 29.0, 45.2, 90)
	var cop: Person = p.folk["Sheriff Buckley"]
	cop.speed = 1.3
	var tw2 := g.create_tween()
	tw2.tween_property(cop, "position", p.nearest_free(Vector3(32.6, 0, 45.8)), 2.2 if not g.robot else 0.05)
	await tw2.finished
	cop.speed = 0.0
	cop.face_to(g.norb.position)
	await say("Sheriff Buckley", "Evenin', Mr. Mayor. Got you the heel off the... oh. Norbert.")
	await say("Norb", "It's you. You're the bread.")
	await say("Sheriff Buckley", "I had ducks here, once. I got to likin' it. Then they went. I wrote down that it was gas.")
	await say("Sheriff Buckley", "...You didn't see me here, son.")
	await say("Norb", "See who? I'm a bush.")
	g.norb.pose = "peck"
	Sound.play("munch", -4.0)
	await g.wait(1.2)
	g.norb.pose = "sit"
	await say("Goose", "honk.")
	g.hush()
	v.queue_free()
	g.loose()
	s.done("h_stayed")


# ================================================================ the ones who went

class Flight extends Node3D:
	## Seven of them, in a V, going over.
	var wings: Array = []
	var t := 0.0

	func _ready() -> void:
		for i in 7:
			var row := ceilf(i / 2.0)
			var side := 1.0 if i % 2 else -1.0
			var b := Node3D.new()
			b.position = Vector3(side * row * 0.95, 0, -row * 0.85)
			add_child(b)
			var m := Kit.Mesher.new()
			var c := Color("d8d0c0")
			m.ball(Vector3.ZERO, Vector3(0.13, 0.11, 0.3), c, 15).bar(Vector3(0, 0.02, 0.22), Vector3(0, 0.06, 0.62), 0.045, c, 15).ball(Vector3(0, 0.07, 0.66), Vector3(0.055, 0.05, 0.08), c).bar(Vector3(0, 0.07, 0.72), Vector3(0, 0.06, 0.82), 0.025, Color("e8902a"))
			b.add_child(Kit.show(m.done()))
			for x: float in [-1.0, 1.0]:
				var w := Node3D.new()
				var mm := Kit.Mesher.new()
				mm.ball(Vector3(x * 0.32, 0, -0.03), Vector3(0.34, 0.02, 0.15), c.darkened(0.12), 15)
				w.add_child(Kit.show(mm.done()))
				b.add_child(w)
				wings.append([w, x, i])
		rotation.y = deg_to_rad(20)
		_process(0.0)

	func _process(dt: float) -> void:
		t += dt
		position = Vector3(34.5, 5.0, 36.0) + Vector3(sin(rotation.y), 0, cos(rotation.y)) * t * 1.7
		for w: Array in wings: w[0].rotation.z = w[1] * (0.1 + sin(t * 7.0 + w[2] * 0.8) * 0.55)


# ================================================================ small games

static func play(which: String) -> Mini:
	return Press.new() if which == "press" else Budget.new()


## His head, side on, for the small games. `turn` 1 looks right, -1 looks left.
static func head(c: CanvasItem, at: Vector2, k: float, way: float, open: float, clip := Rect2()) -> void:
	var gape := snappedf(open, 0.25)
	Solid.stand(c, "goose %.2f %d" % [gape, int(way)], at, k, _head.bind(way, gape), {"size": Vector2(210, 260), "low": 120.0, "yaw": 14.0 * way, "clip": clip})


static func _head(c: Solid, way: float, open: float) -> void:
	var at := Vector2.ZERO
	var k := 1.0
	c.deep = 40.0
	var w := Color("f4f0e6")
	c.draw_line(at + Vector2(-26 * way, 150) * k, at + Vector2(-6 * way, 10) * k, w, 46 * k)
	c.draw_circle(at, 34 * k, w)
	for s_: float in [-1.0, 1.0]:
		var y := (open * 16.0 * s_ + 4.0) * k
		c.draw_colored_polygon(PackedVector2Array([at + Vector2(26 * way * k, -4 * k + y * 0.4 + s_ * 6 * k), at + Vector2(26 * way * k, 14 * k + y * 0.4 + s_ * 2 * k), at + Vector2(84 * way * k, 8 * k + y * 1.6)]), Color("e8902a") if s_ < 0 else Color("c8741e"))
	c.draw_circle(at + Vector2(9 * way, -9) * k, 6 * k, Color("141414"))
	c.draw_circle(at + Vector2(11 * way, -11) * k, 2 * k, Color.WHITE)
	c.draw_rect(Rect2(at + Vector2(-34, -38) * k, Vector2(68, 9) * k), Color("1c1c20"))
	c.draw_rect(Rect2(at + Vector2(-22, -84) * k, Vector2(44, 48) * k), Color("1c1c20"))
	c.draw_rect(Rect2(at + Vector2(-22, -50) * k, Vector2(44, 9) * k), Color("a83238"))


class Press extends Mini:
	## Five questions. One word. Four ways of putting it. There isn't a wrong one, and that's politics.
	const WAYS := ["HONK.", "HONK?", "HONK!", "(stare)"]
	const Q := [
		["Wanda", "What are you going to do about the potholes?", ["\"He says it's in hand.\"", "\"He wants to know WHOSE potholes.\"", "\"He says NOT ON HIS WATCH!\"", "\"He's looking at MY pothole. He knows.\""]],
		["Some Kid", "Could you beat a swan?", ["\"He says it's been done.\"", "\"He asked what's a swan. SAVAGE.\"", "\"He says bring two.\"", "\"He's thinking about the swan. He's smiling.\""]],
		["Sheriff Buckley", "Do I still get Tuesdays off?", ["\"That's a yes. I'm hearin' a yes.\"", "\"He asked when I'm on. Fair.\"", "\"He says take WEDNESDAY too!\"", "\"...I'll come in Tuesday.\""]],
		["Dot", "Taxes, hon. Up, or down?", ["\"Flat. He said flat.\"", "\"He says what taxes. I like him.\"", "\"UP THE LAKE! He said it!\"", "\"I'm going to go and pay mine. Right now.\""]],
		["Brad", "Do you even UNDERSTAND the question?", ["\"He says he does. He sounds disappointed.\"", "\"He asked if YOU do, Brad.\"", "\"He says next question!\"", "\"Brad looked away first. Write that down.\""]]]
	var at_ := 0
	var pick := 0
	var said := -1
	var wait := 0.0
	var like := 0.35
	var got: Array[int] = []

	func auto() -> void:
		for i in Q.size(): got.append(i % 4)
		end()

	func step(dt: float) -> void:
		if said >= 0 and not ended:
			wait -= dt
			if wait <= 0.0:
				said = -1
				at_ += 1
				if at_ >= Q.size():
					at_ = Q.size() - 1
					said = got[-1]
					end(1.0, 0.1)

	func choose(i: int) -> void:
		if said >= 0 or ended: return
		said = i
		got.append(i)
		wait = 3.0
		like = minf(1.0, like + 0.13)
		if i < 3: Sound.play("honk", -4.0, [1.0, 1.22, 0.9][i])
		else: Sound.play("tick")
		get_tree().create_timer(0.6, false).timeout.connect(func() -> void: Sound.play("cheer" if i != 3 else "camera", -9.0))

	func box(i: int) -> Rect2:
		return Rect2(area.position + Vector2(36 + i * 204, 418), Vector2(192, 62))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.4: return
		if e.is_action_pressed("g_left"): pick = (pick + 3) % 4
		elif e.is_action_pressed("g_right"): pick = (pick + 1) % 4
		elif e.is_action_pressed("g_use"): choose(pick)
		elif e is InputEventMouse:
			for i in 4:
				if box(i).has_point(mouse_at(e)):
					pick = i
					if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: choose(i)

	var square: Scenery
	var stand: Scenery # what he's behind

	func _square() -> void:
		square = Scenery.new(self, Vector2(840, 340), 206, {"sky": Looker.sky(Color("8ab4c8")), "night": Looker.dark(), "dim": 0.9})
		square.open().ground(Looker.ground(Color("9a9888")), 13, 0.8)
		var b := square.floor_at(600, 206) + Vector3(0, 0, -0.9) # the town hall
		square.m.box(b + Vector3(0, 1.3, 0), Vector3(5.6, 2.6, 0.6), Color("a8604c"), 2).box(b + Vector3(0, 2.62, 0.05), Vector3(5.9, 0.14, 0.8), Color("e8e0d0"))
		for i in 6: square.m.box(b + Vector3(-2.25 + i * 0.9, 1.55, 0.31), Vector3(0.42, 0.74, 0.03), Color("e8e0d0")).box(b + Vector3(-2.25 + i * 0.9, 1.55, 0.33), Vector3(0.34, 0.66, 0.03), Color("3a4e60"))
		for i in 3: square.prop("bush", 40 + i * 110, 196, {}, i * 70.0, 1.3)
		square.prop("tree", 246, 190, {"s": 0.62, "n": 3})
		stand = Scenery.new(self, Vector2(290, 170), 96, {"clear": true})
		stand.m.box(stand.floor_at(135, 94) + Vector3(0, -0.04, 0), Vector3(3.1, 0.1, 0.5), Color("9a6a48"), 1).box(stand.floor_at(135, 100) + Vector3(0, -0.75, 0), Vector3(2.9, 1.4, 0.24), Color("7a5038"), 1)
		for x: float in [-1.0, 0.0, 1.0]: stand.m.box(stand.floor_at(135, 100) + Vector3(x * 0.95, -0.6, 0.13), Vector3(0.74, 0.8, 0.03), Color("8a5c40"), 1)
		for i in 3:
			var to := stand.over(216 + i * 10, 30 - i * 8, 92)
			stand.m.bar(stand.floor_at(180 + i * 22, 92), to, 0.026, Color("2a2a2e")).ball(to, Vector3(0.12, 0.13, 0.12), [Color("a83238"), Color("3a5a8a"), Color("3a7a4a")][i], 3)

	func _draw() -> void:
		frame("QUESTIONS FOR THE MAYOR", "%s  Answer        Question %d of %d" % [Controls.key("use"), at_ + 1, Q.size()])
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 340))
		if square == null: _square()
		square.show(self, r.position)
		for i in 7: # the crowd, from where he's standing
			var c := r.position + Vector2(470 + i * 58, 196 + (i % 2) * 16)
			var hop := absf(sin(t * 9.0 + i)) * 9.0 if said >= 0 and said != 3 else 0.0
			Dolls.draw(self, ["Wanda", "Gus", "Mrs. Hendershot", "Kiran", "Ms. Quill", "Hank", "Dot"][i], c + Vector2(0, 88 - hop), 0.92, {"face": -1.0, "walk": 0.0, "pose": "cheer" if said >= 0 and said != 3 else "stand"})
			if i % 3 == 0: draw_circle(c + Vector2(-26, 30 - hop), 6, Color("1a1a1e"))
		Flock.head(self, r.position + Vector2(130, 130), 1.35, 1.0, 1.0 if said in [0, 1, 2] and wait > 2.3 else 0.0, r)
		stand.show(self, r.position + Vector2(20, 170))
		var q: Array = Q[at_]
		draw_rect(Rect2(r.position + Vector2(290, 18), Vector2(534, 118)), Color(0.05, 0.06, 0.07, 0.88))
		text(r.position + Vector2(308, 46), (q[0] as String).to_upper(), 20, Color(UI.NAMES.get(q[0], "c8d0c8")), Kit.bold)
		text(r.position + Vector2(308, 76), q[1], 23, UI.TEXT)
		if said >= 0: text(r.position + Vector2(308, 116), q[2][said], 21, UI.AMBER)
		text(r.position + Vector2(560, 326), "THEY LIKE HIM", 18, Color("1c1c20"), Kit.bold)
		bar(r.position + Vector2(690, 312), 134, like, UI.GREEN)
		for i in 4:
			var b := box(i)
			var on := i == pick and said < 0 or i == said
			draw_rect(b, Color("2c3a34") if on else Color("1b1f21"))
			draw_rect(b, UI.GREEN if on else UI.LINE, false, 2.0)
			middle(b.get_center() + Vector2(0, 10), WAYS[i], 28, UI.TEXT if on else UI.DIM, Kit.title)


class Budget extends Mini:
	## Sit on what's good for the town. Bite what isn't.
	const P := [
		["Fill the pothole on Pickle Street", "$40. Fish to be rehomed.", true, "SAT ON. The fish says thank you."],
		["A fence, around the duck pond", "To keep the public safe from \"whatever's in there\".", false, "BITTEN. He's what's in there."],
		["A new lamp for the library", "Ms. Quill's been reading by toaster.", true, "SAT ON."],
		["A solid gold statue of Brad", "From: Brad.", false, "BITTEN. Twice."],
		["Mend the swings", "One child is still on them. Going around.", true, "SAT ON. Get that kid some juice."],
		["Rename the town \"New Brad\"", "From: a concerned citizen (Brad).", false, "BITTEN. Then the envelope."],
		["Bread, assorted", "For \"meetings\".", true, "SAT ON. Very firmly."],
		["Forty dogs", "No reason given.", false, "BITTEN. HARD."],
		["Fireworks, nightly, 3 AM", "\"For morale.\" From: the Department of Weather Balloons.", false, "BITTEN. Noticed."],
		["Fix the W in the school sign", "It's said PUDDING FALLS HIGH OL SCHOOL since 1994. There isn't a W.", true, "SAT ON. Nobody knows what it does."],
		["Cake, very large. Tuesday", "\"Enough for everybody. He mustn't know. N.P.\"", true, "SAT ON. No questions."],
		["Goose Control Officer", "Full time. Net provided.", false, "BITTEN. The net, too."]]
	var n := 0
	var left := 1.0
	var state := 0 # 0 waiting for him, 1 it's been dealt with
	var did := 0
	var wait := 0.0
	var good := 0
	var line := ""
	var x := 1.0

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		x = maxf(0.0, x - dt * 4.0)
		if state == 0:
			left -= dt / Settings.by(11.0, 7.0)
			if left <= 0.0: deal(0)
		else:
			wait -= dt
			if wait <= 0.0:
				if n + 1 >= P.size(): end(float(good) / P.size(), 0.1)
				else:
					n += 1
					state = 0
					left = 1.0
					x = 1.0
					Sound.play("paper", -8.0)

	func deal(which: int) -> void:
		if state != 0 or ended: return
		state = 1
		did = which
		wait = 1.5
		var yes: bool = P[n][2]
		if which == 0:
			line = "HE'S GONE TO SLEEP ON IT. That counts."
			good += 1 if yes else 0
			Sound.play("sleep", -6.0)
		elif (which == 1) == yes:
			good += 1
			line = P[n][3]
			Sound.play("stamp" if yes else "munch", -3.0)
		else:
			line = "HE BIT IT. Ms. Quill's got a spare. She's writing \"yes\" on it." if yes else "HE SAT ON IT. Ms. Quill's \"lost\" it. She's very good."
			Sound.play("bonk", -4.0)
		if which == -1: Sound.play("honk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or state != 0: return
		if e.is_action_pressed("g_left"): deal(-1)
		elif e.is_action_pressed("g_right"): deal(1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: deal(-1 if mouse_at(e).x < area.get_center().x else 1)

	func _draw() -> void:
		frame("THE TOWN BUDGET", "Left: BITE it, if it's bad.        Right: Sit on it, if it's good.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		Solid.table(self, r, Color("6e4a34"))
		for i in mini(5, P.size() - n - 1): draw_rect(Rect2(r.position + Vector2(612 + i * 3, 34 - i * 5), Vector2(170, 60)), Color("d8d0b8").darkened(0.05 * i))
		var q: Array = P[n]
		var c := r.position + Vector2(420 + x * 185, 205)
		if state == 1 and did == -1: c.x -= (1.5 - wait) * 60.0
		var paper := Rect2(c - Vector2(230, 130), Vector2(460, 250))
		draw_rect(Rect2(paper.position + Vector2(7, 9), paper.size), Color(0, 0, 0, 0.35))
		draw_rect(paper, Color("ece4cc"))
		text(paper.position + Vector2(24, 38), "FORM %d-B: REQUEST FOR MONEY" % (n + 1), 17, Color("8a7a5a"), Kit.bold)
		draw_line(paper.position + Vector2(24, 50), paper.position + Vector2(436, 50), Color("b0a484"), 2)
		text(paper.position + Vector2(24, 96), q[0], 27, Color("22201c"), Kit.bold)
		draw_multiline_string(Kit.ui, paper.position + Vector2(24, 136), q[1], HORIZONTAL_ALIGNMENT_LEFT, 412, 21, 4, Color("4a4438"))
		if state == 1:
			if did == -1:
				for i in 6: draw_circle(paper.position + Vector2(0, 60 + i * 26) + Vector2(cos(i * 2.0) * 16, 0), 24, Color("664530"))
			elif did == 1:
				draw_set_transform(paper.position + Vector2(330, 196), -0.2)
				for i in 3: draw_line(Vector2(0, 34), Vector2(-30 + i * 30, -30), Color("a83238"), 11)
				draw_colored_polygon(PackedVector2Array([Vector2(0, 30), Vector2(-28, -22), Vector2(0, -14), Vector2(28, -22)]), Color("a83238"))
				draw_set_transform(Vector2.ZERO)
			draw_rect(Rect2(r.position + Vector2(90, 350), Vector2(660, 44)), Color(0, 0, 0, 0.8))
			middle(r.position + Vector2(420, 380), line, 23, UI.AMBER)
		else:
			bar(r.position + Vector2(300, 366), 240, left, UI.GREEN if left > 0.35 else Color("ff7a5a"))
		var bite := state == 1 and did == -1
		Flock.head(self, r.position + Vector2(84 + (70 if bite else 0), 200 + sin(t * 2.0) * 4.0), 1.1, 1.0, absf(sin(t * 14.0)) if bite else 0.0, r)
		text(r.position + Vector2(20, 408), "%d of %d" % [n + 1, P.size()], 19, Color("c8b89a"))
