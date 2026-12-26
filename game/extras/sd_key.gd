class_name SdKey
extends RefCounted
## The Key To The City. It's at the bottom of the fountain, it says what it is, and it doesn't fit anything. He can try it in every shut
## door in town. It isn't for a lock: there's a square hole in the end, and it winds the clock on City Hall, which has said twenty to
## twelve for nine years. From then on it's right.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_key"): tried {door: 1}, t (when he last got anywhere), peg (he's found where it goes), told (he's talked to Ansel).

const SIDE := {"id": "sd_key", "any_door": true, "n": 4.7, "title": "The Key To The City", "sticker": "locked",
	"lead": "It was in the fountain. It's got a tag on it. \"KEY TO THE CITY.\" Anybody could've had the whole city. I'm going to find out what it opens.",
	"truth": "It never opened a thing. It winds the clock. He threw in the KEY, and went home with the dime, and he laughed all the way."}
const FACTS := ["For nine years, City Hall was twenty minutes from lunch. That does something to a government.", "There's a man on the short wave who says what time it is, every minute, all night. He's the only broadcaster with no agenda.",
	"A key's only a very short map, of ONE thing."]
const TURNS := 12
const HIM := "Ansel, at City Hall" # the shop sends its own one home when nobody's near
const WINDS := ["It won't go in. It's too big. This is a key for a door you'd have to walk UP to.", "It went in a bit, and stopped. I said \"sorry\". I don't know who to.", "No. That's one lock I can cross off. It's a big town.",
	"It rattled. Somebody inside turned the TV down. We both stood there.", "Not this one. It's not even the right shape. It's like trying to mail a trumpet."]
const ROBERTA := [["Roberta", "Folks have started looking up, on the way in."], ["Norb", "And?"], ["Roberta", "Now they know how long they've been waiting. I've had four complaints."], ["Norb", "...I'm sorry."], ["Roberta", "Don't be. I've been here since before it stopped. It's nice to know when it's five."]]
const BACK := [
	[["Ansel", "I go by on a Sunday, and I look up. And then I look at my watch."], ["Norb", "You don't WEAR a watch."], ["Ansel", "No. I like to do the arm."]],
	[["Ansel", "I had it from your radio man again last night. Eleven o'clock, on the dot."], ["Norb", "You listen to him?"], ["Ansel", "I said goodnight. It seemed rude not to."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func tries() -> int: return sub().get("tried", {}).size()
static func enough() -> int: return 3 if Settings.level == 0 else 5
static func hall(p: Place) -> Vector2i: return p.get_meta("civic").hall


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.has_meta("civic") and p.get_meta("civic").has("hall") and p.has_meta("shops") and p.get_meta("shops").has("ck")


static func note() -> Dictionary:
	if sub().has("told"): return {"hint": "Ansel's meeting me at City Hall. There's a little brass door in the wall, to the left of the way in.", "at": "sd_peg"}
	var slow := G.seconds - float(sub().get("t", 0.0)) > (60.0 if Settings.level == 0 else 150.0)
	var shop := "Ask at the clock shop, About Time. It's downtown."
	if sub().has("peg"): return {"hint": "It fits a peg, in the wall at City Hall. Something a long way UP went clunk. Somebody in town must know what's up there. " + (shop if slow else ""), "at": "sh_ck_door" if slow else ""}
	if tries() >= enough(): return {"hint": "It isn't for a lock. It goes over a square peg. What gets turned twelve times, every Sunday?" + (" " + shop if slow else ""), "at": "sh_ck_door" if slow else ""}
	if tries() >= 2: return {"hint": "%d locks, and none of them. It's got no teeth. On the back of the tag: \"TWELVE TURNS. NOT THIRTEEN.\"" % tries()}
	return {"hint": "It's the key to the city. So it opens something. Try it on a few doors that are always shut. There's no shortage."}


static func got() -> Array:
	var l: Array = []
	if tries() > 0: l.append("%s it doesn't open: %d." % ["A door" if tries() == 1 else "Doors", tries()])
	if tries() >= 2: l.append("The tag: \"KEY TO THE CITY. TWELVE TURNS. NOT THIRTEEN.\"")
	if tries() >= enough(): l.append("It's got a square hole in the end. It goes over a peg. There was one by somebody's step, and that's the sprinklers.")
	if sub().has("peg"): l.append("It fits a peg in the wall at City Hall.")
	if sub().has("told"): l.append("It's for the clock. Ansel's father wound it, every Sunday for forty-four years. Nobody knew where the key went.")
	return l


# ================================================================ where things are

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	var c := hall(p)
	if Sides.at(SIDE.id) == Sides.WAITING and not p.things.has("sd_key"):
		p.put("sd_key", c.x + 7.9, c.y + 16.5, 30, {}, {"id": "sd_key", "name": "Something in the fountain", "reach": 1.9, "free": true, "y": 0.5})
		p.things.sd_key.at = Vector3(c.x + 7.9, 0, c.y + 17.0)
	if Sides.at(SIDE.id) != Sides.WAITING and not p.things.has("sd_peg"): p.put("sd_peg", c.x + 14.5, c.y + 12.08, 0, {}, {"id": "sd_peg", "name": "A little brass door", "reach": 1.6, "free": true}).set_meta("wall", true)
	if Sides.at(SIDE.id) == Sides.DONE: _point(_hang(p), G.hour)


static func verb(id: String) -> String: return {"sd_key": "Reach in", "sd_peg": "Look inside" if Sides.at(SIDE.id) != Sides.DONE else "Look at the peg"}.get(id, "")
static func wants(id: String) -> bool: return id == "sd_key"


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_key":
		Sound.play("splash", -8.0)
		await g.talk([["Norb", "There's something in there with the wishes. It's not a penny."], ["Norb", "...It's a key. It's as long as my hand. There's a tag. \"KEY TO THE CITY.\""], ["Norb", "They keep it in the fountain. That's either very stupid or very, very clever."]])
		g.place.remove("sd_key")
		sub()["t"] = G.seconds
		Sides.begin(g, SIDE.id)
		people(g.place)
	elif id == "sd_peg":
		if Sides.at(SIDE.id) == Sides.DONE: g.bark(Fresh.of(["It's wound. I can hear it, if I put my ear on City Hall. Nobody ASKED what I was doing.", "Twelve on Sunday. Ansel does six, and I do six. He counts OUT LOUD, so it's really about fourteen."]))
		elif sub().has("told"): await _wind(s)
		elif sub().has("peg"): g.bark("I'm not turning that any further till I know what it's ATTACHED to.")
		else:
			await g.talk([["Norb", "There's a little door in the wall. There's a peg in there. It's square."], ["Norb", "A square peg. And I've got a key with a square hole." if tries() < enough() else "A square peg. I know what THOSE do. I'm going to stand well back."]])
			Sound.play("clunk")
			await g.talk([["Norb", "It FITS! It TURNS! It..."], ["Norb", "Something went clunk. It was a long way up."], ["Norb", "I'm not doing the other eleven and a half without somebody who knows what that was."]])
			sub()["peg"] = 1
			sub()["t"] = G.seconds
			Sides.found(g, SIDE.id, "It fits a peg, in the wall at City Hall.")
	else: return false
	return true


## Somebody's shut door. He has a go at each of them once, till he's worked out that it isn't for a door.
static func door(s: Story, at: String) -> bool:
	if not Sides.on(SIDE.id) or sub().has("peg") or sub().has("told") or tries() >= enough() or sub().get("tried", {}).has(at): return false
	if not sub().has("tried"): sub()["tried"] = {}
	sub().tried[at] = 1
	var n := tries()
	Sound.play("locked")
	await s.g.talk([["Norb", WINDS[(n - 1) % WINDS.size()]]] + ([["Norb", "Hold on. It's got no teeth. And there's something on the back of the tag."], ["Norb", "\"TWELVE TURNS. NOT THIRTEEN.\" ...What happens at thirteen?"]] if n == 2 else []))
	if n == enough(): await _sprinkle(s.g)
	sub()["t"] = G.seconds
	if n == 2 or n == enough(): Sides.found(s.g, SIDE.id, "It's got no teeth, and there's more on the tag." if n == 2 else "It goes over a square peg. That one was the sprinklers. There's got to be one for the city.")
	G.save()
	return true


## There's a peg by the step. It's square, and so's the hole in the end of the key.
static func _sprinkle(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "And now something's sticking in my leg."], ["Norb", "It's a little brass peg, by the step. It's square. It doesn't seem to be holding anything up."]])
	var l := ["Try the door again, HARDER", "Step over it, politely", "Look at the END of the key"]
	while true:
		var i := await g.ask(l)
		if g.robot: i = l.size() - 1
		g.hush()
		if i == l.size() - 1: break
		if (l[i] as String).begins_with("Try"): await g.talk([["Norb", "I gave it everything I've got. Something went crack."], ["Norb", "It was me."]])
		else: await g.talk([["Norb", "I've stepped over it. ...I've stepped BACK over it."], ["Norb", "I can't leave it. It's looking at me."]])
		l.remove_at(i)
	await g.talk([["Norb", "There's a hole in the end of the key. It's square."], ["Norb", "It FITS! It TURNS! It's..."]])
	Sound.play("splash", -4.0)
	await _spray(g)
	await g.talk([["Norb", "It's the sprinklers."], ["Norb", "So it doesn't go into something. Something goes into it. And that was half of ONE turn."], ["Norb", "What does twelve do?"]])
	g.loose()


static func _spray(g: Game) -> void:
	var at := g.norb.position
	var drops: Array[Node3D] = []
	for i in 44:
		var d := Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.075, 0.1, 0.075), Color("a8dcf4"), 0, 0.3).done())
		d.visible = false
		g.place.add_child(d)
		drops.append(d)
	g.norb.pose = "cower"
	for f in 54:
		for i in drops.size():
			var t := f / 30.0 - i * 0.022
			if t < 0.0: continue
			var a := i * 2.4
			var k := fmod(t, 0.8)
			drops[i].visible = true
			drops[i].position = at + Vector3(cos(a), 0, sin(a)) * lerpf(1.9, 0.2, k / 0.8) + Vector3(0, 0.1 + 6.4 * k - 6.6 * k * k, 0)
		await g.wait(1.0 / 30.0)
	for d in drops: d.queue_free()
	g.norb.pose = "stand"


# ================================================================ Ansel

static func first(s: Story, id: String) -> bool:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE: return await _after(s, id)
	if id != "@Ansel" or not Sides.on(SIDE.id): return false
	if sub().has("told"):
		await g.talk([["Ansel", "I'll be along. I'll be right behind you."], ["Norb", "You're always right behind everybody."]])
		return true
	await g.talk([["Norb", "I need to know what this is a key to."], ["Ansel", "Let's have a... "], ["Ansel", "..."], ["Ansel", "Where did you get that? No, don't tell me. Tell me. Where did you GET that?"], ["Norb", "The fountain, at City Hall. It's the key to the city. It doesn't fit anything."],
		["Ansel", "No. It wouldn't. That was a joke of his."], ["Ansel", "It's for the clock. The big one. My father wound it every Sunday, forty-four years. Twelve turns. Then he'd come home for his eggs."], ["Norb", "That clock's stopped."],
		["Ansel", "Nine years ago. He wound it on the Sunday, and he came home laughing. I asked him what was so funny. He patted his pockets. He said he'd tell me at breakfast."], ["Ansel", "Well. There wasn't one."], ["Ansel", "It's an eight day clock. It did its eight days, and it stopped. Twenty to twelve."], ["Norb", "..."],
		["Ansel", "I had the floor up, looking for that key. How'd it get in a fountain?"], ["Norb", "...Did he ever make a wish?"], ["Ansel", "Every week. He'd put his hand in his pocket on the way past, and throw in a..."], ["Ansel", "..."],
		["Norb", "I think that week he threw in the wrong thing."], ["Ansel", "Oh, Dad."], ["Ansel", "He threw in the key. That's what was so funny."], ["Norb", "..."], ["Ansel", "Nine years I've waited for that one. It's good, too."],
		["Ansel", "You go on ahead. There's a little brass door by the front steps. I'll be two minutes. I say two."]])
	sub()["told"] = 1
	sub()["t"] = G.seconds
	Sides.found(g, SIDE.id, "It's for the clock on City Hall. Meet Ansel there.")
	return true


## City Hall looks different, and Ansel's got something new to say about it. Now and then.
static func _after(s: Story, id: String) -> bool:
	var g := s.g
	var k := int(sub().get("k_" + id, 0))
	match id:
		"cv_hall_out":
			g.bark(["It says %s. It IS %s. I've checked it against the radio. We're in agreement." % [said(G.hour), said(G.hour)], "Two of the columns still aren't touching anything. But they're not touching it ON TIME."][k % 2])
		"@Roberta":
			if k > 0 or CvTown.num("number") > 0: # what she's always said about the clock isn't so any more
				if CvTown.num("t_Roberta") % CvTown.TALK.Roberta.size() == CvTown.TALK.Roberta.size() - 1 and CvTown.num("number") == 0: CvTown.box()["t_Roberta"] = CvTown.num("t_Roberta") + 1
				return false
			await g.talk(ROBERTA)
		"@Ansel":
			if k >= BACK.size(): return false
			await g.talk(BACK[k])
		_: return false
	sub()["k_" + id] = k + 1
	return true


# ================================================================ twelve turns

static func _wind(s: Story) -> void:
	var g := s.g
	var p := g.place
	var c := hall(p)
	g.lock()
	g.ui.fade(1.0, 0.4)
	await g.wait(0.5)
	var at := p.nearest_free(Vector3(c.x + 13.0, 0, c.y + 14.6))
	p.person("Ansel", at.x, at.z, 30, "stand", HIM)
	g.norb.position = p.nearest_free(Vector3(c.x + 14.8, 0, c.y + 14.4))
	g.face(g.norb, p.folk[HIM])
	g.ui.fade(0.0, 0.5)
	if not sub().has("met"): await g.talk([["Ansel", "There you are! I was starting to wonder."], ["Norb", "You're early."], ["Ansel", "I'm what?"], ["Norb", "You got here before me."], ["Ansel", "..."], ["Ansel", "You know what he wished for? Every week, for forty-four years?"], ["Norb", "What?"], ["Ansel", "That I'd be on time."],
		["Norb", "..."], ["Ansel", "Don't tell him. He'll want his dimes back."], ["Ansel", "Go on. Twelve turns. You count. I'm no good at it, I get to talking."]])
	sub()["met"] = 1
	var how := await g.play(Winding.new())
	if how <= 0.0:
		await g.talk([["Ansel", "Take your time. I always take mine, and then some of yours. It's not going anywhere. It's famous for it."]])
		p.drop(HIM)
		g.loose()
		return
	Sound.play("clunk")
	await g.talk([["Norb", "Twelve. It's ticking."], ["Ansel", "Now we tell it the time. What is it?"], ["Norb", "What do you mean, what IS it? You've got sixty clocks."], ["Ansel", "I set those by the train."], ["Norb", "And who does the train set ITS by?"], ["Ansel", "City Hall."],
		["Norb", "...So nobody in this whole town knows what TIME it is."], ["Ansel", "I suppose we've all been being polite about it."], ["Norb", "I do."],
		["Norb", "There's a man on the short wave. Every minute, all night, he says what time it is. That's ALL he says. I've been writing him down since I was twelve. I thought he was a code."], ["Ansel", "What does he say?"], ["Norb", "The time."], ["Norb", "...He was just saying the time."], ["Norb", "It's %s, Ansel. I'd put my HAT on it." % said(G.hour)]])
	var face := _hang(p)
	_point(face, 11.0 + 40.0 / 60.0)
	g.cam(Vector3(c.x + 19.0, 3.0, c.y + 12.0), 17.0)
	await g.wait(1.4)
	var from := 11.0 + 40.0 / 60.0
	var till := fposmod(G.hour, 12.0)
	while till < from: till += 12.0
	for i in 45:
		_point(face, lerpf(from, till, smoothstep(0.0, 1.0, (i + 1) / 45.0)))
		if i % 6 == 0: Sound.play("tick", -6.0)
		await g.wait(0.05)
	for i in 3:
		Sound.play("bell", -4.0)
		await g.wait(0.9)
	g.cam_back()
	await g.talk([["Ansel", "Would you listen to that."], ["Norb", "It isn't on the hour. Why's it ringing?"], ["Ansel", "It's got nine years to say. I know the feeling. Let it."], ["Ansel", "..."], ["Ansel", "You hang on to that key. I'd only be late."], ["Norb", "You WEREN'T, though."], ["Ansel", "No."], ["Ansel", "I wasn't, was I?"]])
	p.drop(HIM)
	g.loose()
	Purse.earn(g, 12, "A dollar a turn. It's what they paid his father.")
	Sides.finish(g, SIDE.id)


## What he'd call it: "twenty to twelve".
static func said(h: float) -> String:
	var five := int(roundf(fposmod(h, 24.0) * 12.0))
	var hr := five / 12
	var m := five % 12
	const NUM := ["twelve", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven"]
	const WHAT := ["", "five after ", "ten after ", "a quarter after ", "twenty after ", "twenty-five after ", "", "twenty-five to ", "twenty to ", "a quarter to ", "ten to ", "five to "]
	var n: String = NUM[(hr + (1 if m > 6 else 0)) % 12]
	return n + " o'clock" if m == 0 else n + " thirty" if m == 6 else WHAT[m] + n


# ================================================================ a clock that's right

static func _hang(p: Place) -> Array:
	if p.has_meta("sd_face"): return p.get_meta("sd_face")
	var c := hall(p)
	var on: Node3D = null
	for n: Node3D in p._still.get_children():
		if n.get_meta("kind", "") == "cv_house" and Vector2(n.position.x - c.x - 4.0, n.position.z - c.y - 1.6).length() < 0.5: on = n
	var hands: Array = []
	if on != null:
		for q: Array in [[Vector3(15.0, 8.5, 7.25), 0.0], [Vector3(17.25, 8.5, 5.0), 90.0]]: # hung on the building, so it goes when that does
			var f := Kit.prop("sd_face")
			f.position = q[0] + CvParts.O
			f.rotation.y = deg_to_rad(q[1])
			on.add_child(f)
			for k: int in 2:
				var h := Kit.prop("sd_hand", {"n": k})
				h.position.z = 0.06 + 0.04 * k
				f.add_child(h)
				hands.append(h)
	p.set_meta("sd_face", hands)
	return hands


static func _point(hands: Array, h: float) -> void:
	for i in hands.size(): hands[i].rotation.z = -TAU * (fposmod(h, 12.0) / 12.0 if i % 2 == 0 else fposmod(h, 1.0))


static var _next := 0.0
static var _was := -1

static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 2.0
	if g.place == null or not g.place.has_meta("sd_face"): return
	_point(g.place.get_meta("sd_face"), G.hour)
	var now := int(G.hour)
	if now != _was and _was >= 0 and g.busy == 0 and g.norb != null and G.hour - now < 0.2:
		var c := hall(g.place)
		if Vector2(g.norb.position.x - c.x - 19.0, g.norb.position.z - c.y).length() < 70.0: Sound.play("bell", -12.0)
	_was = now


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	const BRASS := Color("d0a848")
	match kind:
		"sd_key":
			m.size = Vector3(0.6, 0.2, 0.3)
			m.bar(Vector3(-0.1, 0.1, 0), Vector3(0.34, 0.1, 0), 0.04, BRASS, 0, 0.25)
			for x: float in [-0.13, 0.13]: m.at(Vector3(-0.2, 0.1, x), Vector3(0, 0, 0)).cyl(Vector3.ZERO, 0.12, 0.12, 0.03, BRASS, 0, 0.25, 9).at()
			m.box(Vector3(0.05, 0.13, 0.12), Vector3(0.2, 0.01, 0.12), Color("e8dcc0"))
		"sd_peg":
			m.size = Vector3(0.5, 1.6, 0.1)
			m.box(Vector3(0, 1.25, 0), Vector3(0.52, 0.52, 0.05), BRASS.darkened(0.3))
			m.box(Vector3(0, 1.25, 0.02), Vector3(0.42, 0.42, 0.05), Color("2a2420"))
			m.box(Vector3(0, 1.25, 0.08), Vector3(0.1, 0.1, 0.1), BRASS, 0, 0.15)
			m.at(Vector3(0.28, 1.25, 0.16), Vector3(0, -65, 0)).box(Vector3.ZERO, Vector3(0.44, 0.46, 0.03), BRASS, 0, 0.1).at()
		"sd_face":
			m.size = Vector3.ZERO
			m.at(Vector3.ZERO, Vector3(90, 0, 0)).cyl(Vector3(0, -0.02, 0), 1.17, 1.17, 0.04, Color("fff6dc"), 0, 0.4, 20).at()
			for i in 12:
				var a := TAU * i / 12
				m.at(Vector3(sin(a) * 0.98, cos(a) * 0.98, 0.03), Vector3(0, 0, -rad_to_deg(a))).box(Vector3.ZERO, Vector3(0.1 if i % 3 == 0 else 0.05, 0.2, 0.02), Color("26282e")).at()
		"sd_hand":
			m.size = Vector3.ZERO
			var long := 0.6 if int(o.n) == 0 else 0.92
			m.box(Vector3(0, long / 2.0 - 0.08, 0), Vector3(0.15 if int(o.n) == 0 else 0.09, long, 0.03), Color("26282e"))
		_: return false
	return true


# ================================================================ "you count, I get to talking"
class Winding extends Mini:
	## He turns, and he counts. Nothing on the screen says how many it's been, and Ansel says numbers.
	const CHAT := ["He had five brothers. Four of them were called Bill.", "It's three flights up. He'd do them two at a time.", "He'd be ninety, this year. Ninety-one. No, ninety.", "He kept eight pens in that pocket. Seven of them worked.", "What's that, ten? No? Don't mind me.", "We lived at number six. Then at number nine.", "He got married at eleven. In the MORNING, I mean.", "It was four eggs. Never three. He was very firm on three.", "Is that seven? I had seven. It might've been my knee."]
	const SAYS := {"early": ["That isn't twelve. It'd run down before the weekend. Go on from where you are.", "Not yet. It's still got some give in it. Keep going."], "over": ["THIRTEEN! That's the spring let go. It's all right. It's only air. From the top."]}
	var n := 0
	var ang := 0.0
	var to := 0.0
	var says := ""
	var line := 0
	var miss := 0
	var spin := 0.0
	var shown := false
	var hush_ := 0.0

	func begin() -> void:
		line = randi() % CHAT.size()
		shown = Settings.easy
		says = "I won't say a word."

	func helped() -> void: shown = true
	func rolls() -> Array: return []

	func turn() -> void:
		if to - ang > 0.6 or spin > 0.0: return
		n += 1
		to += TAU / 2.0
		if n > SdKey.TURNS:
			Sound.play("whir")
			spin = 1.6
			_missed(SAYS.over[0])
			return
		Sound.play("clunk", -8.0, 0.9 + n * 0.01)
		if n >= 2 and n % 2 == 0 and hush_ <= 0.0:
			says = CHAT[line % CHAT.size()]
			line += 1

	func stop() -> void:
		if n == 0 or spin > 0.0: return
		if n == SdKey.TURNS:
			says = "That's it. That's the one. Listen."
			Sound.play("win", -4.0)
			end(clampf(1.0 - 0.12 * miss, 0.55, 1.0), 1.2)
			return
		Sound.play("bonk", -8.0)
		_missed(SAYS.early[miss % 2])

	func _missed(what: String) -> void:
		miss += 1
		says = what
		hush_ = 2.5
		if miss >= 2: shown = true

	func step(dt: float) -> void:
		hush_ -= dt
		if spin > 0.0:
			spin -= dt
			ang -= dt * 22.0
			if spin <= 0.0:
				n = 0
				ang = 0.0
				to = 0.0
		else: ang = move_toward(ang, to, dt * 9.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_next") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT: stop()
		elif pressed(e): turn()
		else: return
		get_viewport().set_input_as_handled()

	func _barrel(k: Solid) -> void:
		k.disc(Vector2.ZERO, 134, Color("2a241c"))
		for i in 24: k.draw_circle(Vector2.from_angle(i * TAU / 24.0) * 118, 6, Color("7a6440"))

	func _key(k: Solid) -> void:
		k.deep = 24.0
		k._n = 8
		for x: float in [-62.0, 62.0]: k.draw_arc(Vector2(x, 0), 31, 0, TAU, 24, Color("d0a848"), 19.0) # the two ears of it
		k.draw_line(Vector2(-40, 0), Vector2(40, 0), Color("d0a848"), 26)
		k.draw_circle(Vector2.ZERO, 30, Color("e0bc60"))
		k.draw_rect(Rect2(-11, -11, 22, 22), Color("4a3a1c"))

	func _draw() -> void:
		frame("TWELVE TURNS. NOT THIRTEEN.", "%s: a turn. %s: that's twelve. %s: leave it" % [Controls.key("use"), Controls.key("next"), Controls.key("back")])
		var c := area.position + Vector2(440, 246)
		Solid.table(self, Rect2(c - Vector2(158, 158), Vector2(316, 316)), Color("8a7030"), 0, Color("c0983e"), 14.0)
		Solid.turned(self, "barrel", c, ang * 0.25, 1.0, _barrel, Rect2(c - Vector2(150, 150), Vector2(300, 300)), {"size": Vector2(290, 290), "low": 140.0, "yaw": 0.0, "pitch": 0.0})
		Solid.turned(self, "key", c, ang, 1.0, _key, Rect2(c - Vector2(150, 150), Vector2(300, 300)), {"size": Vector2(250, 250), "low": 120.0, "yaw": 0.0, "pitch": 0.0})
		if shown:
			for i in mini(n, SdKey.TURNS):
				var a := area.position + Vector2(642 + (i % 5) * 20 + (i / 5) * 0, 190 + (i / 5) * 60)
				draw_line(a, a + Vector2(3, 40), UI.AMBER, 5)
			text(area.position + Vector2(640, 160), "On his cuff:", 19, UI.DIM)
		text(area.position + Vector2(60, 452), "Ansel", 20, Color("a8d8b0"), Kit.bold)
		text(area.position + Vector2(130, 452), says, mini(fit(Kit.hand, says, 27, 700), int(27.0 * 700.0 / maxf(700.0, Kit.hand.get_string_size(says, HORIZONTAL_ALIGNMENT_LEFT, -1, 27).x))), UI.TEXT, Kit.hand)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the key, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	if not can(g.place):
		if Streets.STAGE >= 3: bad.call("there's no City Hall, or no clock shop")
		print("ROBOT the key has to wait for City Hall")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	for k: String in ["sd_key"]:
		if g.place.path(g.norb.position, g.place.nearest_free(g.place.things[k].at)).is_empty(): bad.call("he can't get to " + k)
	if g.place.nearest_free(g.place.things.sd_key.at).distance_to(g.place.things.sd_key.at) > 1.6: bad.call("he can't reach into the fountain")
	await s.use("sd_key")
	if not Sides.on(SIDE.id) or not g.place.things.has("sd_peg") or g.place.things.has("sd_key"): bad.call("he hasn't got it")
	if g.place.nearest_free(g.place.things.sd_peg.at + Vector3(0, 0, 0.5)).distance_to(g.place.things.sd_peg.at) > 1.5: bad.call("he can't reach the peg")
	var l := g.place.things.keys().filter(func(k: String) -> bool: return k.begins_with("hs_k_") or g.place.things[k].has("closed"))
	for k: String in l.slice(0, enough() + 1): await s.use(k)
	if tries() != enough() or got().size() != 3: bad.call("he's tried it %d times" % tries())
	await s.use("sd_peg")
	if not sub().has("peg"): bad.call("it doesn't fit")
	await s.use("sd_peg")
	Sides.nip(g, g.place.spots.sh_ck_in)
	if not g.place.folk.has("Ansel"): return bad.call("Ansel isn't in at eleven")
	await s.use("@Ansel")
	if note().at != "sd_peg": bad.call("he isn't sent to City Hall")
	await s.use("@Ansel")
	await s.use("sd_peg")
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	if g.place.get_meta("sd_face", []).size() != 4: bad.call("the clock's got no hands")
	for q: Array in [[0.0, "twelve o'clock"], [11.667, "twenty to twelve"], [12.5, "twelve thirty"], [23.99, "twelve o'clock"], [14.75, "a quarter to three"]]: if said(q[0]) != q[1]: bad.call("%s isn't %s" % [q[0], said(q[0])])
	Shops._see_to(g.place, "ck", Vector3.INF)
	for id: String in ["cv_hall_out", "@Roberta", "@Ansel", "@Ansel", "@Ansel", "sd_peg"]: await s.use(id)
	var w := Winding.new() # twelve, and it's done. Thirteen, and it's from the top
	for i in 13:
		w.to = w.ang
		w.turn()
	if w.miss != 1: bad.call("thirteen's all right")
	w.free()
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT twelve turns, and it's %s" % said(G.hour))
	G.extra.erase("sides")
