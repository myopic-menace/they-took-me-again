class_name OneStar
extends RefCounted
## SPOILERS. A closed case that wasn't. In "Two Stars" (two_stars.gd) he put four hundred reviews down to a pigeon. The pigeon only
## gave the stars. It was all there the first time: shoulders ten feet up, a door too narrow for a person, and Kiran saying how good
## the autocorrect was.

const HIM := "Man With A Ladder"
const PAINTS := ["e8e4d8", "5a9a6a", "4a78b0", "b0503a", "e0b84a"] # every house he's been to
const BIRD := [98.6, 31.2]

const CASES := [
	{"id": "onestar", "from": 6, "needs": ["stars"], "rest": ["stars", 12], "sticker": "television", "tell": 3, "far": true, "title": "One Star", "lead": "I closed this one. \"It's a PIGEON.\" But there's a new review, and it's OF the pigeon. He only got one star.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "\"PIGEON. One star.\" It came off Kiran's tablet, same as the rest. He's at Circuit Barn, on Maple Street.", "got": "It was posted at noon, and the pigeon wasn't there. He hasn't been there in weeks. So I got it wrong.",
				"talk": [["Kiran", "Dude. Somebody's being mean to the bird."], ["Norb", "\"PIGEON. One star. Takes all the credit.\" He's reviewed himself?"], ["Kiran", "That's what I said. But he hasn't been in, man. Not since I told everybody it was him."],
					["Norb", "Who'd you tell?"], ["Kiran", "Like, everybody. He's a famous critic now. He's over at the statue. It's mostly crackers."], ["Norb", "This was posted at noon. YESTERDAY noon."], ["Kiran", "Yeah."],
					["Norb", "Then who's been using your tablet?"], ["Kiran", "You said it was a pigeon, man."], ["Norb", "I know what I said."]]},
			{"at": "os_bird", "place": "pudding", "hint": "The famous critic's got himself a spot. He's at the statue, in the square, on Maple Street. I've got to ask him some questions. I'll bring a cracker.", "got": "He doesn't fly. He won't. And there's stripes across his toes, in the color of every house in town.",
				"talk": [["Norb", "\"OUR CRITIC. PLEASE TIP.\" He's the size of a cantaloupe."], ["Norb", "He's looking at the step. He wants to get down off it. He's looking at me."], ["Norb", "Go on, then. You're a bird. ...No? He's shaking his head."],
					["Norb", "He's walking around to the side, where it's lower."], ["Norb", "He doesn't fly. So how'd he get on Ezekiel's shoulders? How'd he get on the ROOF of the diner?"], [null, "paper"],
					["Norb", "He's got stripes across his toes. White, green, blue, barn red. It's house paint. He's been standing on something."], ["Norb", "He had a job. He saw the whole town. And I got him a sign."]]},
			{"at": "@Kiran", "place": "pudding", "hint": "A pigeon who won't fly, and a review he never wrote. Something goes on at that counter at noon, and I need to HEAR it. Back to Kiran, at Circuit Barn, on Maple Street.", "got": "It's a man's voice. He asks the pigeon what it was like up there, and then he says it out loud for him.",
				"talk": [["Norb", "Show me the tablet. Which key's the most worn?"], ["Kiran", "The little microphone. It's, like, the only one."], ["Norb", "That's not typing."], ["Kiran", "No, man. You say it, and it types it. That's why his spelling's so good."],
					["Norb", "You told me that was AUTOCORRECT!"], ["Kiran", "I said it was really good autocorrect."], ["Norb", "...You did. You did say that. I wrote it down."], ["Norb", "Does it keep what it hears?"], ["Kiran", "Oh, yeah. It keeps everything. There's a whole noon in there. It's mostly the door."]],
				"mini": "one_star:tape", "then": [["Norb", "It's a man, and he's asking the pigeon. \"What's it like up there?\""], ["Kiran", "What does the pigeon say?"], ["Norb", "He pecks. Once for each star."], ["Norb", "He said, \"Mind the top one.\" The top WHAT?"]]},
			{"at": "os_door", "place": "pudding", "hint": "You can't get a person through that door. But you can get a VOICE through it. He stands outside. I'll look at the step, in front of Circuit Barn, on Maple Street.", "got": "Two scrapes on the step, a foot apart, in the same paint. Whatever he's got, it's too long to bring in.",
				"talk": [["Norb", "It's four inches. He'd fit an arm in. He could just about reach the tablet."], ["Norb", "And there's two scrapes on the step, a foot apart. It's the same paint. It's what's on the pigeon."],
					["Norb", "He leaves something out here, every day at noon. It's got two feet. It's been to every house in town, and it won't go through a door."]]},
			],
		"at": "@Man With A Ladder", "place": "pudding", "hint": "It's got two feet, and paint from every house in town, and somebody carries it. He goes up and down Gravy Boulevard, past the diner. He always says, \"Watch your head.\"",
		"talk": [[HIM, "Watch your head."], ["Norb", "You stop at Circuit Barn at noon. You never go in."], [HIM, "It doesn't do corners."], ["Norb", "I told everybody it was the pigeon."], [HIM, "...I saw. He's got a sign."]],
		"q": ["It was YOU. You've been up on every roof in town", "It's the LADDER. It's been working alone", "He does the stars. You do the WORDS"], "right": 2,
		"wrong": ["EVERY roof? I'd need a lie down after one.", "It isn't much of a talker.", ""],
		"after": [[HIM, "Well. He can't spell."], [HIM, "I was just standing there one day, holding it. And he walked up."], ["Norb", "He walked?"], [HIM, "He doesn't care for flying. He likes a rung."], [HIM, "He gets to the top, and he has a good look around. Then he comes down, and I ask him."],
			["Norb", "And he pecks."], [HIM, "Once for each star. I say what I think he meant."], [HIM, "I've lived here all my life. I'd never seen the top of most of it."], ["Norb", "..."], ["Norb", "And then I got him a sign."],
			[HIM, "It's all right. He's done very well."], [HIM, "We'd got to four hundred and six."], ["Norb", "Bring the ladder."], [HIM, "Where to?"], ["Norb", "The statue. He can have his job back. And YOU'RE going up."], [HIM, "Who'll hold it?"], ["Norb", "I will."]],
		"encore": {"mini": "one_star:hold", "then": [[HIM, "He gave you four, you know. The first time."], ["Norb", "It says two. \"Man in hat. Two stars.\""], [HIM, "I took two off."], ["Norb", "WHY?"], [HIM, "You never look up."]]},
		"truth": "A pigeon gives the stars, and a man who's scared of heights holds the ladder and does the words. The first time, I stopped looking when it got funny.",
		"end": "\"TOP OF LADDER. Five stars. Windy. Would not do again.\" He's been up twice since.",
		"post": ["CRITIC HAD HELP", "A correction, and a man with a ladder", "The Post said a pigeon did it. It did about a fifth of it. The reviews will go on, at noon, by the same two parties. The sign at the statue has been taken down, and the public is thanked, and asked to please stop with the crackers."]},
]
const FACTS := ["A door that's open four inches keeps a person out. It doesn't keep a VOICE out. I've had to think about that one."]
const PASSING := ["Watch your head. I have to watch mine now.", "It's got nine rungs. I've met all nine.", "He did the water tower. Five stars. He won't say why.", "Can't stop. We're at the church at noon.", "I had a look over the hedge today. There's more hedge.", "It isn't for anything. It's for looking."]
const TALKS := [
	[["Norb", "What's up there, ladder man?"], [HIM, "The other side of everything."], ["Norb", "...Write that down."], [HIM, "He gave it a three."]],
	[[HIM, "He's off crackers. He's back to four rungs a minute."], ["Norb", "Is that good?"], [HIM, "It's good for a bird who won't use the other way."]],
	[[HIM, "I went up again this morning."], ["Norb", "How far?"], [HIM, "Far enough to wave. Nobody looked."], ["Norb", "I'll look tomorrow."]]]


static func at() -> int: return int(G.cases.get("onestar", 0))


static func closed() -> bool: return at() == -1


## What the man says when he goes by, once he's been up.
static func passing(who: String) -> Array: return PASSING if who == HIM and closed() else []


static func talks(who: String) -> Array: return TALKS if who == HIM and closed() else []


static func out(p: Place) -> bool: return p != null and p.key == "pudding" and G.hero == "Norb"


## The critic's at his statue from when Kiran says so, and the scrapes are there to be seen from when he'd know what they were.
static func _want() -> Dictionary:
	var d := {}
	if at() >= 1: d["os_bird"] = ["os_bird", BIRD[0], BIRD[1], 40, {}, {"free": true, "name": "A famous critic", "reach": 1.7, "look": Fresh.of(["He's asleep. No, he's looking at a cracker.", "Somebody's left him half a waffle. He's only one bird.", "He won't discuss his work."])}]
	if at() >= 3: d["os_door"] = ["os_door", 108.5, 36.6, 0, {}, {"free": true, "name": "Two scrapes on the step", "reach": 1.25, "look": "A foot apart. White, green, blue, barn red."}]
	return d


static func people(p: Place) -> void: if out(p): _set_out(p)


static func moved(s: Story, _id: String) -> void:
	var g := s.g
	if not out(g.place) or g.norb == null: return
	_set_out(g.place)
	if at() == CASES[0].stops.size() and not g.place.folk.has(HIM) and g.life.place == g.place: # it's late, and he's still out: he's got nobody to go home for
		g.life._join(HIM, g.place.nearest_free(Vector3(Life.WHO[HIM].goes[0][0], 0, Life.WHO[HIM].goes[0][1])))


static func _set_out(p: Place) -> void:
	var d := _want()
	var new_ := false
	for id: String in ["os_bird", "os_door"]:
		if p.things.has(id) and not d.has(id): p.remove(id)
		elif d.has(id) and not p.things.has(id):
			var q: Array = d[id]
			p.put(q[0], q[1], q[2], q[3], q[4], (q[5] as Dictionary).merged({"id": id}))
			new_ = true
	if new_ and Game.me != null and Game.me.place == p and Game.me.norb != null: p.mark_new()


## Over to the statue, the three of them. The sign's come down.
static func at_statue(g: Game) -> void:
	var p := g.place
	if not out(p) or g.norb == null: return
	p.remove("os_bird")
	p.put("os_bird", BIRD[0] - 0.2, BIRD[1] + 0.9, 20, {"free": 1}, {"id": "os_bird", "free": true, "name": "", "reach": -9.0})
	g.norb.position = p.nearest_free(Vector3(BIRD[0] + 1.2, 0, BIRD[1] + 2.2))
	if p.folk.has(HIM):
		p.folk[HIM].position = p.nearest_free(Vector3(BIRD[0] - 1.0, 0, BIRD[1] + 2.0))
		for c: Dictionary in g.life.crew: if c.who == HIM: c.path = PackedVector3Array()
	p.enter(g.norb.position)
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)


static func verb(id: String) -> String: return {"os_bird": "Interview him"}.get(id, "")


# ================================================================ how it's all made

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"os_bird":
			m.size = Vector3(1.5, 1.2, 0.8)
			_bird(m, Vector3(-0.2, 0, 0.1), 1.0)
			if o.has("free"): return true
			m.bar(Vector3(0.62, 0, -0.1), Vector3(0.62, 1.0, -0.1), 0.03, Color("8a6a48")).box(Vector3(0.62, 0.92, -0.06), Vector3(0.86, 0.5, 0.03), Color("f4efe0"), 0, 0.08)
			m.say(Vector3(0.62, 1.03, -0.04), Vector3.ZERO, "OUR CRITIC", 0.15, Color("2a2a30")).say(Vector3(0.62, 0.83, -0.04), Vector3.ZERO, "PLEASE TIP", 0.15, Color("a83028"))
			for i in 11: m.at(Vector3(-0.2 + sin(i * 2.4) * (0.35 + 0.03 * i), 0.012, 0.35 + cos(i * 2.4) * 0.2), Vector3(0, i * 37, 0)).box(Vector3.ZERO, Vector3(0.1, 0.014, 0.1), Color("e0b870"), 0, 0.03).at() # it's mostly crackers
		"os_door":
			m.size = Vector3.ZERO
			m.swept(Vector3(0, 0, -0.5), 0.9, 0.9)
			for x: float in [-0.2, 0.2]: for i in 5: m.box(Vector3(x, 0.02, -0.7 + i * 0.11), Vector3(0.1, 0.01, 0.1), Color(PAINTS[i]), 0, 0.1)
		_: return false
	return true


## He's had a lot of crackers.
static func _bird(m: Kit.Mesher, at_: Vector3, k: float) -> void:
	var grey := Color("8a94a4")
	m.at(at_, Vector3(0, 20, 0), Vector3.ONE * k)
	m.ball(Vector3(0, 0.34, 0), Vector3(0.3, 0.28, 0.34), grey, 15).at(at_ + Vector3(0, 0.36, -0.34).rotated(Vector3.UP, deg_to_rad(20)) * k, Vector3(16, 20, 0), Vector3.ONE * k).soft(Vector3.ZERO, Vector3(0.2, 0.05, 0.34), 0.02, grey.darkened(0.3)).at(at_, Vector3(0, 20, 0), Vector3.ONE * k)
	for x: float in [-1.0, 1.0]:
		m.ball(Vector3(x * 0.25, 0.36, -0.06), Vector3(0.07, 0.17, 0.27), grey.darkened(0.18), 15).ball(Vector3(x * 0.075, 0.74, 0.26), Vector3(0.022, 0.026, 0.02), Color("e87a3a")).ball(Vector3(x * 0.08, 0.742, 0.272), Vector3(0.011, 0.013, 0.012), Color("14141a"))
		m.bar(Vector3(x * 0.1, 0.01, 0.06), Vector3(x * 0.1, 0.12, 0.02), 0.025, Color("e07a5a"))
		for t: float in [-0.05, 0.0, 0.05]:
			m.bar(Vector3(x * 0.1, 0.014, 0.05), Vector3(x * 0.1 + t, 0.014, 0.2), 0.018, Color("e07a5a"))
		m.box(Vector3(x * 0.1, 0.03, 0.12), Vector3(0.13, 0.012, 0.03), Color(PAINTS[1 if x < 0 else 2]), 0, 0.1).box(Vector3(x * 0.1, 0.03, 0.16), Vector3(0.14, 0.012, 0.025), Color(PAINTS[3 if x < 0 else 0]), 0, 0.1)
	m.bar(Vector3(0, 0.44, 0.16), Vector3(0, 0.7, 0.18), 0.15, Color("5a8a7a"), 15, 0, 9, 0.085).ball(Vector3(0, 0.72, 0.2), Vector3(0.095, 0.095, 0.105), Color("6a7a90")).bar(Vector3(0, 0.71, 0.29), Vector3(0, 0.69, 0.38), 0.028, Color("3a3a40"), 0, 0, 6, 0.01)
	m.at()


# ================================================================ the small games

static func play(which: String) -> Mini:
	match which:
		"tape": return Tape.new({"title": "THE TABLET, AT NOON", "each": 0.08})
		"hold": return Hold.new({"title": "HOLDING THE LADDER"})
	return Mini.new()


class Tape extends Turns.Desk:
	## An hour of a shop with nobody in it. Go along it, and it clears up where somebody's talking. Keep what the man says.
	## [where in the hour, how loud, what's heard, whether it's him, what Norb says about it]
	const HEARD := [
		[0.06, 0.5, "I'm going to lunch, breeze. You're in charge.", false, "That's Kiran. He's talking to the door."],
		[0.19, 0.9, "Watch your head.", true, "That isn't Kiran. That's somebody outside."],
		[0.31, 0.7, "HELLO. IS THIS A STORE. IT IS AJAR.", false, "That's Steve. You can hear the hat."],
		[0.43, 0.8, "Well? What's it like up there? Is it windy?", true, "Up WHERE? Who's he asking?"],
		[0.55, 0.45, "Beep. Beep. Beep. Your printer is lonely.", false, "That's a printer. It's got nothing to do with it. It's very sad, though."],
		[0.68, 0.85, "Five pecks. \"Statue. Five stars. Never moves. Good shoulders.\"", true, "That's IT! That's the review! He's saying it out LOUD!"],
		[0.79, 0.6, "Folks, if you've lost a goat, we've got a goat.", false, "That's a commercial. I hope it's a commercial."],
		[0.92, 0.9, "Down we go. Mind the top one.", true, "The top one. The top one of WHAT?"]]
	const NEAR := 0.028
	const PIC := Rect2(40, 96, 800, 150)
	var x := 0.0
	var got: Array = []
	var done := false

	func teach() -> Array: return ["Go along the tape with left and right.", "The words clear up when you're close. The tall bits are voices.", "Keep the four things the man at the door says."]

	func begin() -> void: said = "It's an hour of nobody. I'll go along till it's somebody."

	func need() -> int: return HEARD.filter(func(q: Array) -> bool: return q[3]).size()

	func near() -> int:
		for i in HEARD.size(): if absf(HEARD[i][0] - x) < NEAR: return i
		return -1

	func auto() -> void:
		for i in HEARD.size():
			if HEARD[i][3] and not i in got:
				x = HEARD[i][0]
				keep()
				return

	func step(dt: float) -> void:
		super(dt)
		if done or robot: return
		var way_ := Input.get_axis("g_left", "g_right")
		if way_ == 0.0: return
		var was := near()
		x = clampf(x + way_ * dt * (0.09 if near() >= 0 else 0.2), 0.0, 1.0)
		if near() != was and near() >= 0: Sound.play("tick", -12.0)

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if e is InputEventMouse and (e is InputEventMouseMotion and e.button_mask & MOUSE_BUTTON_MASK_LEFT or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			var at_: Vector2 = get_global_transform().affine_inverse() * e.global_position - area.position
			if PIC.grow(10).has_point(at_):
				get_viewport().set_input_as_handled()
				x = clampf((at_.x - PIC.position.x) / PIC.size.x, 0.0, 1.0)
				return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			keep()

	func keep() -> void:
		var i := near()
		if i < 0:
			say("That's a shop with nobody in it. It's very well recorded.", false)
			return
		if i in got: return
		say(HEARD[i][4], HEARD[i][3])
		if not HEARD[i][3]: return
		got.append(i)
		if got.size() >= need():
			done = true
			end(marks(), 3.4)

	## What can be made out from here: all of it when he's on it, and less and less as he goes off.
	func words() -> String:
		var i := -1
		for k in HEARD.size(): if i < 0 or absf(HEARD[k][0] - x) < absf(HEARD[i][0] - x): i = k
		var off := absf(HEARD[i][0] - x)
		if off > 0.075: return "kssshhh"
		var clear := clampf(1.0 - (off - NEAR * 0.6) / 0.055, 0.0, 1.0)
		var s := ""
		for k in (HEARD[i][2] as String).length():
			var ch: String = HEARD[i][2][k]
			s += ch if ch == " " or fmod(k * 0.618 + 0.37, 1.0) <= clear else "."
		return s

	func _draw() -> void:
		frame(o.title, "" if done else "[%s] [%s] go along     %s: keep that bit     %d of %d" % [Controls.key("left"), Controls.key("right"), Controls.key("use"), got.size(), need()])
		var r := Rect2(area.position + PIC.position, PIC.size)
		draw_rect(r.grow(8), Color("1c2024"))
		draw_rect(r, Color("16282a"))
		var mid := r.get_center().y
		for i in 200:
			var a := i / 199.0
			var tall := 0.05 + 0.05 * absf(sin(i * 12.9898))
			for q: Array in HEARD: tall = maxf(tall, q[1] * smoothstep(0.03, 0.006, absf(a - q[0])) * (0.55 + 0.45 * absf(sin(i * 2.7))))
			var mine := got.any(func(k: int) -> bool: return absf(HEARD[k][0] - a) < NEAR)
			draw_rect(Rect2(r.position.x + a * r.size.x - 1.5, mid - tall * r.size.y * 0.46, 3, tall * r.size.y * 0.92), UI.GREEN if mine else Color("6ac0b0") if absf(a - x) < NEAR else Color("3a6a68"))
		var to := r.position.x + x * r.size.x
		draw_line(Vector2(to, r.position.y - 8), Vector2(to, r.end.y + 8), UI.AMBER, 3.0)
		draw_colored_polygon(PackedVector2Array([Vector2(to - 9, r.position.y - 18), Vector2(to + 9, r.position.y - 18), Vector2(to, r.position.y - 6)]), UI.AMBER)
		text(area.position + Vector2(40, 280), "12:00", 18, UI.DIM)
		text(area.position + Vector2(796, 280), "1:00", 18, UI.DIM)
		block(Rect2(area.position + Vector2(60, 282), Vector2(760, 60)), "\"%s\"" % words(), 27, UI.TEXT if near() >= 0 else UI.DIM, Kit.hand, true)
		for i in got.size(): middle(area.position + Vector2(440, 366 + i * 24), HEARD[got[i]][2], 19, UI.GREEN, Kit.hand)
		speaks(462)


class Hold extends Turns.Desk:
	## Nine rungs. The wind pushes it, he pushes back, and as long as it's near enough straight, the man goes up.
	const PIC := Vector2(848, 384)
	const TOP := 9
	const EACH := 1.35 # a rung
	const UP := ["That's one. I know that one.", "Is that two? It feels like two.", "This one's new.", "I can see the top of a hedge.", "I can see somebody's gutter. I've DONE that gutter.", "Are you still there?", "There's a hat on the statue. I never knew what was IN it.", "That's eight. Dad always shut his eyes. I can see why.", ""]
	const TALK := [["Norb", "Well? What's it like?"], [HIM, "..."], [HIM, "It's windy."], ["Norb", "How many stars?"], [HIM, "Give me a minute. I'm not done."]]
	var view: SubViewport
	var ladder: Node3D
	var man: Person
	var me: Person
	var bird: Node3D
	var lean := 0.0
	var fast := 0.0
	var rung := 0
	var part := 0.0
	var stuck := false
	var top := -1.0 # how long he's been up there
	var line := 0
	var done := false

	func teach() -> Array: return ["The wind pushes the ladder over. Push it back with left and right.", "He only climbs while it's near enough straight.", "There's no hurry. He's not in one."]

	func begin() -> void:
		said = "Don't look down. Don't look up, either. Look at the rung."
		var night: bool = Game.me != null and Hours.dark(Game.me.hour)
		view = SpyGames.world(self, Vector2i(PIC), Vector3(0.6, 3.6, 14.0), Vector3(0.2, 2.45, 0), 5.5, Color("2a3a62") if night else Color("9cc4d8"), night)
		var m := Kit.Mesher.new()
		m.box(Vector3(0, -0.06, 0), Vector3(20, 0.1, 6), Color("b4aea0"), 13).box(Vector3(0, 0.6, -2.6), Vector3(20, 1.2, 0.8), Color("4a7a44"), 15)
		for i in 7: m.bar(Vector3(-7.5 + i * 2.5, 0, -3.2), Vector3(-7.5 + i * 2.5, 2.4, -3.2), 0.13, Color("5a4030")).ball(Vector3(-7.5 + i * 2.5, 2.7 + (i % 3) * 0.3, -3.2), Vector3(1.0, 0.9, 0.6), Color("5a8a4a").darkened((i % 2) * 0.12), 15)
		for q: Array in [[-4.2, 4.5, 1.5], [3.6, 4.0, 1.9], [0.4, 4.8, 1.1]]: m.ball(Vector3(q[0], q[1], -5.0), Vector3(q[2], 0.22, 0.2), Color("4a5a88") if night else Color("f4f8fa"), 0, 0.3)
		SpyGames.stand(view, Kit.show(m.done()), 0, 0)
		SpyGames.stand(view, Kit.prop("statue"), 0.9, -0.9)
		ladder = Node3D.new()
		view.add_child(ladder)
		ladder.position = Vector3(0, 1000, 0.1)
		var l := Kit.Mesher.new()
		var wood := Color("b08850")
		for s: float in [-0.27, 0.27]: l.bar(Vector3(s, 0, 0), Vector3(s, 4.0, 0), 0.045, wood)
		for i in TOP: l.bar(Vector3(-0.27, step_at(i + 1), 0), Vector3(0.27, step_at(i + 1), 0), 0.034, wood.lightened(0.1)).box(Vector3(-0.1 + (i % 3) * 0.1, step_at(i + 1) + 0.03, 0.01), Vector3(0.09, 0.02, 0.06), Color(PAINTS[i % 5]))
		ladder.add_child(Kit.show(l.done()))
		man = Person.make(HIM, Cast.look(HIM))
		ladder.add_child(man)
		man.pose = "hold"
		man.rotation.y = PI
		bird = Node3D.new()
		var b := Kit.Mesher.new()
		OneStar._bird(b, Vector3.ZERO, 0.62)
		bird.add_child(Kit.show(b.done()))
		ladder.add_child(bird)
		me = Person.make("Norb", Game.norb_look())
		SpyGames.stand(view, me, -0.75, 0.15, 90)
		me.pose = "hold"
		_place()

	static func step_at(i: int) -> float: return i * 0.42

	func _place() -> void:
		var up := step_at(rung) + 0.42 * smoothstep(0.35, 1.0, part)
		man.position = Vector3(sin(part * TAU) * 0.03, minf(up, step_at(TOP - 2)) , 0.22)
		bird.position = Vector3(0.0, 4.02, 0.0)
		bird.rotation.y = sin(t * 0.7) * 0.5
		ladder.rotation.z = -lean * 0.2
		me.position.x = -0.75 + lean * 0.12

	func gust() -> float: return sin(t * 0.9) * 0.55 + sin(t * 2.3 + 1.0) * 0.4 + (0.65 if fmod(t, 5.2) < 0.9 else 0.0) * (1.0 if fmod(t, 10.4) < 5.2 else -1.0)

	func step(dt: float) -> void:
		super(dt)
		if top >= 0.0:
			top += dt
			lean = lerpf(lean, 0.0, minf(1.0, dt * 3.0))
			_place()
			return
		var push := Input.get_axis("g_left", "g_right") if not robot else clampf(-lean * 4.0 - fast * 1.5, -1.0, 1.0)
		if not robot and push == 0.0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): push = signf(get_global_mouse_position().x - (get_global_transform() * area.get_center()).x)
		var hard := Settings.by(0.95, 1.2) * (0.7 + rung * 0.05)
		fast += (gust() * hard + lean * 0.6 + push * 2.3) * dt
		fast *= exp(-dt * 2.6)
		lean += fast * dt * 1.7
		if absf(lean) >= 1.0:
			lean = signf(lean)
			fast = 0.0
			if not stuck:
				stuck = true
				say("He's shut his eyes. He's hugging it. I've got it, I've GOT it.", false)
		elif stuck and absf(lean) < 0.4: stuck = false
		if not stuck and absf(lean) < 0.5:
			part += dt / EACH
			if part >= 1.0:
				part = 0.0
				rung += 1
				said = "\"%s\"" % ("It was bolted to something, the last time." if rung == 3 and Sides.at("sd_rungs") == Sides.DONE else UP[rung - 1])
				good = true
				Sound.play("tick", -8.0)
				if rung >= TOP:
					top = 0.0
					said = ""
					Sound.play("clue", -6.0)
		_place()

	func auto() -> void: if top > 0.3: on()

	func _input(e: InputEvent) -> void:
		if ended or done or top < 0.5 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		on()

	func on() -> void:
		if done: return
		top = 0.0
		line += 1
		if line >= TALK.size():
			line = TALK.size() - 1
			done = true
			OneStar.at_statue(Game.me)
			end(marks(), 1.4)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: go on" % Controls.key("use") if top >= 0.0 else "[%s] [%s] keep it straight     rung %d of %d" % [Controls.key("left"), Controls.key("right"), rung, TOP])
		draw_texture_rect(view.get_texture(), Rect2(area.position + Vector2(16, 54), PIC), false)
		if top < 0.0:
			var c := area.position + Vector2(440, 74)
			draw_rect(Rect2(c - Vector2(180, 8), Vector2(360, 16)), Color(0, 0, 0, 0.55))
			draw_rect(Rect2(c - Vector2(90, 8), Vector2(180, 16)), Color(UI.GREEN, 0.45))
			draw_circle(c + Vector2(lean * 172, 0), 10, UI.GREEN if absf(lean) < 0.5 else UI.AMBER)
			speaks(442)
		else:
			var q: Array = TALK[line]
			block(Rect2(area.position + Vector2(40, 442), Vector2(800, 56)), ("Norb: " if q[0] == "Norb" else "") + q[1], 27, UI.TEXT if q[0] == "Norb" else UI.GREEN, Kit.hand, true)
