class_name SdLast
extends RefCounted
## The Last One. Somebody downtown takes the last of everything, and never the one before it. Merritt Crane works out who's been seen at every one of
## the shops, and it's Norb, who's been asking. SPOILERS: docs/spoilers/rival-SPOILERS.md
##
## Sides.sub("sd_last"): bu, ph, hw, fl (the shops he's asked), told (Merritt's said who it is), beige {shop: 1} (he's seen the man go by), k, and crane.gd's.

const SIDE := {"id": "sd_last", "n": 5.2, "title": "The Last One", "sticker": "question", "long": true,
	"lead": "There was one sandwich left, and somebody took it. That's a coincidence. There was one bucket left, too.",
	"truth": "Nobody in this town would ever take the last one. So he had to. And I still can't."}
const CRANE := {
	"on": ["(Somebody's behind me. When I stop, they read a menu.)", "(Crane's drawing her suspect. It's got a hat on. It's got MY hat on.)"],
	"note": "says she's got a suspect. She won't tell me who", "out": "\"ONE MAN SEEN AT EVERY EMPTY SHELF.\" There's a drawing. It's me.",
	"win": ["TOWN TOO POLITE FOR LAST ONE", "Shops will order before it comes to that", "Nobody in Pudding Falls has taken the last of anything since 2011, a salesman has revealed. He'd been buying them himself. Shops now order when there are two. Solved by N. Plunkett, who hasn't had lunch."],
	"scoop": ["ONE MAN SEEN AT EVERY EMPTY SHELF", "CASE CLOSED, by Merritt Crane", "He's large, and he wears a black coat. He asks about the last one, he writes something down, and he leaves. This writer followed him for an hour. He spoke to a mailbox. The mailbox has been cleared."],
	"fix": ["MAN WAS ONLY ASKING", "Correction", "The Post said that one man took the last of everything downtown. He didn't. He asked about it, in a way that looked very bad. The drawing was of N. Plunkett. We're told it was a good likeness, and that it's on a refrigerator."]}
const WADE := "Wade Bixby"
const BY := "Merritt, a few steps behind"
const NAMES := {WADE: "d8c8a8"}
const LOOKS := {WADE: {"skin": "e4c0a0", "hair": "b8a07a", "hair_style": "short", "coat": "cbb68e", "top": "e0d2b2", "tie": "b09a70", "legs": "b8a47c", "shoes": "a08a62", "tall": 1.0}}
const FACTS := ["Stores put the milk at the back and the gum at the front. Nobody's ever told me who decides about the middle.", "The last cookie on a plate has a name in Swedish. They've got a whole WORD for not taking it.", ["@" + WADE, "I've met him four times. I had to look it up."]]
const ENOUGH := 12 # cases closed

## The shop, its keeper, and the words. Whichever order he goes in.
const SHOPS := {
	"bu": {"who": "Bruno", "shop": "the butcher", "on": "Gravy Boulevard", "where": "Bruno, at Prime Suspects, on Gravy Boulevard, downtown", "found": "Bruno doesn't order more until the last one's gone. The man in beige ASKED him that.",
		"talk": [["Norb", "Who bought my sandwich?"], ["Bruno", "Beige fella. Never seen him before. He looks at the one sandwich, and he gets a face on him like it's his wedding."], ["Norb", "Did he SAY anything?"], ["Bruno", "He says, \"When do you get more in?\" I says, \"When it's gone, chief. When it's gone, I make a call.\""], ["Norb", "And what did HE say?"], ["Bruno", "\"Well, then.\""]]},
	"ph": {"who": "Mr. Fenn", "shop": "the druggist", "on": "Gravy Boulevard", "where": "Mr. Fenn, at Pill Hill Drugs, a few doors west of him", "found": "There was one box of cough drops left since March. Everybody picked it up, and everybody put it back.",
		"talk": [["Norb", "Did somebody take the last of something?"], ["Mr. Fenn", "THE LAST OF THE COUGH DROPS! And about time! It's been up there since March!"], ["Norb", "Nobody WANTED it?"], ["Mr. Fenn", "They all wanted it! They'd pick it up. Then they'd see it was the last one, and they'd put it back!"], ["Norb", "Why?"], ["Mr. Fenn", "In case somebody needed it!"], ["Norb", "...They needed it."], ["Mr. Fenn", "YES! They were COUGHING!"]]},
	"hw": {"who": "Birdie", "shop": "the hardware store", "on": "Maple Street", "where": "Birdie, at Grommet & Daughter, on Maple Street", "found": "He bought Birdie's last bucket. On the way out, he smiled at the empty hook.",
		"talk": [["Norb", "Have you sold the last of anything?"], ["Birdie", "The bucket. That was a fixture, that bucket. I'd stopped dusting it. I was dusting AROUND it."], ["Norb", "What did he look like?"], ["Birdie", "I haven't got my glasses, hon. He was about the color of that door."], ["Norb", "That door's beige."], ["Birdie", "Is it?"], ["Birdie", "He had a lovely smile, though. It wasn't for me. It was for the hook."]]},
	"fl": {"who": "Gunnar", "shop": "the florist", "on": "Maple Street", "where": "Gunnar, at Petal To The Metal, on Maple Street, the east end", "found": "He took the last daisy. Five minutes later there were two hundred more. The truck was around the corner, with the engine on.",
		"talk": [["Norb", "Was it a daisy?"], ["Gunnar", "Yes. One daisy, nine days. Nobody will take it. It is hard, to take the last daisy. You feel it look."], ["Norb", "Until today."], ["Gunnar", "He takes it very gently. I call Greta. She calls the daisy people. In five minutes, there is a truck."], ["Norb", "Five minutes?"], ["Gunnar", "It was around the corner. The engine was on."], ["Norb", "How did it know?"], ["Gunnar", "This is what I say to Greta. She says, \"Water them.\""]]}}
const BAIT := "sd_lo_bait"


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func many() -> int: return SHOPS.keys().filter(func(k: String) -> bool: return has(k)).size()
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func front(p: Place, k: String) -> Vector3: return p.spots["sh_" + k]


static func can(p: Place) -> bool:
	if p.key != "pudding" or (Cases.closed() < ENOUGH or Sides.at("sd_manager") != Sides.DONE) and Sides.at(SIDE.id) == Sides.NONE: return false
	return SHOPS.keys().all(func(k: String) -> bool: return p.spots.has("sh_" + k) and p.spots.has("sh_%s_in" % k))


static func note() -> Dictionary:
	var late := "" if open() else " (They open at eight.)"
	if many() == 4:
		if not has("told"): return {"hint": "That's four shops, and nobody can tell me a thing about him. This man's a professional. ...Who's that behind me?" + Crane.note(SIDE.id), "at": "@" + BY if Game.me.place.folk.has(BY) else ""}
		return {"hint": "I need something that's the LAST one, and a piece of string. Bruno's putting out a crate for me, in front of Prime Suspects. That's Gravy Boulevard, downtown." + late + Crane.note(SIDE.id), "at": BAIT}
	var p: Place = Game.me.place
	var l: Array = SHOPS.keys().filter(func(k: String) -> bool: return not has(k))
	var near: String = l[0]
	if p.key == "pudding" and Game.me.norb != null:
		for k: String in l: if front(p, k).distance_to(Game.me.norb.position) < front(p, near).distance_to(Game.me.norb.position): near = k
	var on := []
	for w: String in ["Gravy Boulevard", "Maple Street"]:
		var here := l.filter(func(k: String) -> bool: return SHOPS[k].on == w).map(func(k: String) -> String: return SHOPS[k].shop)
		if not here.is_empty(): on.append("%s on %s" % [" and ".join(here), w])
	return {"hint": "Who's buying up the last of everything? I still have to ask %s, downtown.%s" % [", and ".join(on), late] + Crane.note(SIDE.id), "at": "@" + SHOPS[near].who}


static func got() -> Array:
	var l: Array = ["\"ONE SANDWICH LEFT.\" And then a man came out with it. It wasn't his fault. He was in beige. Nobody who's up to something wears beige."]
	for k: String in SHOPS: if has(k): l.append(SHOPS[k].found)
	if has("told"): l.append("Merritt Crane says one man was seen at every one of them. He's large, he's in a black coat, and it's me.")
	if over(): l.append("Wade Bixby, Tri-County Wholesale. The shops only call when it's all gone. And it's never all gone, because we've all got manners.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	var at := front(p, "bu")
	p.remove("sd_lo_board")
	p.put("sd_lo_board", at.x + 1.7, at.z - 0.5, 0, {"n": 1 if over() else 0}, {"id": "sd_lo_board", "name": "A sign", "reach": 1.4})
	p.remove(BAIT)
	if Sides.on(SIDE.id) and has("told"): p.put("sd_lo_crate", at.x - 2.4, at.z + 0.2, 0, {}, {"id": BAIT, "name": "A crate, and some string", "reach": 1.5})
	if p.folk.has(BY) and not _tails(): p.drop(BY)


static func _tails() -> bool: return Sides.on(SIDE.id) and many() > 0 and not has("told")
static func open() -> bool: return not Hours.whole() or G.hour >= 8.0 and G.hour < 18.0


static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	if not Sides.on(SIDE.id) or g.place == null or g.norb == null or g.place.key != "pudding" or G.hero != "Norb" or G.special != "" or not can(g.place): return
	var p := g.place
	if p.folk.has(BY) and g.busy == 0: Crane.tail(p, p.folk[BY], g.norb.position, dt, 14)
	_t += dt
	if _t < 0.4 or g.tied(): return
	_t = 0.0
	if p.inside >= 0:
		for k: String in SHOPS: # they're behind a counter
			var id := "@" + (SHOPS[k].who as String)
			if p.things.has(id) and not has(k): p.things[id].merge({"reach": 2.6, "near": 1.4}, true)
		return
	if _tails() and not p.folk.has(BY):
		Crane._trail = PackedVector3Array([g.norb.position])
		Crane.stand(p, g.norb.position + Vector3(-5.0, 0, 2.5), 0, BY)
	elif many() == 4 and not has("told") and p.folk.has(BY):
		_accuse(g)
		return
	for k: String in SHOPS: # there he goes again
		if k == "bu" or has(k) or sub().get("beige", {}).has(k) or front(p, k).distance_to(g.norb.position) > 15.0 or not open(): continue
		if not sub().has("beige"): sub()["beige"] = {}
		sub().beige[k] = 1
		_beige(g, front(p, k), k)
		return


## He comes out with his bag, and he goes. Anybody could see him.
static func _beige(g: Game, at: Vector3, k: String) -> void:
	var p := g.place
	var w := p.person(WADE, at.x, at.z, 0, "stand", WADE + ", with a bag")
	p.things["@" + WADE + ", with a bag"].name = WADE if over() else "A man in beige"
	g.bark({"ph": "(Beige coat, big smile. He's got a cough drop in.)", "hw": "(It's the man in beige. He's bought the last mop. It'll go with something.)", "fl": "(That man's got a daisy on. It goes with the beige. EVERYTHING goes with beige.)"}[k])
	var way := 1.0 if at.x > g.norb.position.x else -1.0
	await g.walk(w, p.nearest_free(at + Vector3(way * 15.0, 0, 1.2)), 2.4)
	await g.wait(1.0)
	if is_instance_valid(w) and p.folk.get(WADE + ", with a bag") == w: p.drop(WADE + ", with a bag")


static func verb(id: String) -> String: return {"sd_lo_board": "Read the sign", BAIT: "Put out the last one"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_lo_board": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	if id == BAIT or id == "@" + BY and many() == 4: return true
	return SHOPS.keys().any(func(k: String) -> bool: return not has(k) and id == "@" + SHOPS[k].who)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sd_lo_board": await _board(g)
		BAIT: await _bait(g)
		"@" + WADE + ", with a bag": g.bark("(He says excuse me. He's got lovely manners. He can't be anybody.)")
		"@" + BY:
			if many() == 4 and not has("told"): await _accuse(g)
			else:
				var k := int(sub().get("k", 0))
				sub()["k"] = k + 1
				await g.talk([[["Norb", "Are you FOLLOWING me?"], [Crane.WHO, "I'm walking. You keep being in front."]],
					[["Norb", "Who's your suspect?"], [Crane.WHO, "I never say until it's printed. How do you spell Plunkett?"], ["Norb", "Two T's. Why?"], [Crane.WHO, "No reason."]],
					[[Crane.WHO, "You stopped to argue with a bird."], ["Norb", "It started it."], [Crane.WHO, "\"It started it.\" ...Go on. Don't mind me."]]][k % 3])
		_: return false
	return true


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id): return false
	for k: String in SHOPS:
		if id != "@" + SHOPS[k].who or has(k): continue
		var g := s.g
		g.lock()
		await g.talk(SHOPS[k].talk)
		sub()[k] = true
		g.loose()
		Sides.found(g, SIDE.id, SHOPS[k].found)
		return true
	return false


# ================================================================ one left

## Till he's said what he's called.
static func _nobody(g: Game, lines: Array) -> void:
	for l: Array in lines: await g.say(l[0], l[1], "A man in beige" if l[0] == WADE else "")
	g.hush()


static func _board(g: Game) -> void:
	if over():
		g.bark(Fresh.of(["\"TWO LEFT. HELP YOURSELF.\" Everybody's helping themselves. It's like a different town.", "\"TWO LEFT.\" There's a man looking at it. He's worked out what happens next."]))
		return
	if Sides.on(SIDE.id):
		g.bark("Somebody's crossed out the \"ONE\".")
		return
	var p := g.place
	var at := front(p, "bu")
	g.lock()
	await g.talk([["Norb", "\"ONE MEATBALL SANDWICH LEFT.\""], ["Norb", "ONE. That's got my name on it."]])
	var w := p.person(WADE, at.x, at.z - 0.4, 0)
	Sound.play("door")
	g.face(w, g.norb)
	g.face(g.norb, w)
	await _nobody(g, [[WADE, "Excuse me."], ["Norb", "What's in the bag?"], [WADE, "Oh. It's a meatball sandwich."], ["Norb", "That was the LAST one."], [WADE, "Was it? Well, then."]])
	await g.walk(w, p.nearest_free(at + Vector3(-11, 0, 1.0)), 2.6)
	p.drop(WADE)
	var c := Crane.stand(p, at + Vector3(6.5, 0, 1.4), 270, BY)
	await g.walk(c, p.nearest_free(g.norb.position + Vector3(1.3, 0, 0.7)), 2.8)
	g.face(c, g.norb)
	g.face(g.norb, c)
	await g.talk([[Crane.WHO, "That's four. The last bucket, the last daisy, the last box of cough drops, and now lunch."], ["Norb", "Somebody's taking the last of everything?"], [Crane.WHO, "Only the last. There were two sandwiches at eleven o'clock, and nobody touched them."],
		["Norb", "It wasn't that man."], [Crane.WHO, "Which man?"], ["Norb", "The one who just left. He's in beige. Nobody who's up to something wears beige. It's too obvious."], [Crane.WHO, "I didn't see a man."], ["Norb", "Exactly."], [Crane.WHO, "I'll have a name by supper, Mr. Plunkett. You go ahead. Ask around. I'd like to see how you do it."]])
	p.drop(BY)
	g.loose()
	Sides.begin(g, SIDE.id)
	Crane.begin(SIDE.id)
	people(p)


static func _accuse(g: Game) -> void:
	var p := g.place
	var c: Person = p.folk[BY]
	g.lock()
	g.face(g.norb, c)
	await g.walk(c, p.nearest_free(g.norb.position + (c.position - g.norb.position).limit_length(1.4)), 3.0)
	g.face(c, g.norb)
	g.face(g.norb, c)
	await g.talk([[Crane.WHO, "Mr. Plunkett. The butcher, the druggist, the hardware store, the florist. One man's been seen at every one of them."], ["Norb", "WHO?"], [Crane.WHO, "He's large. He's in a black coat. He asks about the last one, he writes something down, and he goes."], ["Norb", "He sounds awful."], [Crane.WHO, "It's you."], ["Norb", "..."], ["Norb", "I was INVESTIGATING!"], [Crane.WHO, "It does say that. In your notebook. Which you read aloud."],
		["Norb", "How long have you been behind me?"], [Crane.WHO, "Since the first shop. You talked to a mailbox."], ["Norb", "It's been moved. I was asking if it was all right."], [Crane.WHO, "That's in there too."]])
	await g.talk([["Norb", "There's a real one, and I'm going to catch him. I need something that's the last one. And I need some string."], [Crane.WHO, "And then what happens?"], ["Norb", "And then I PULL it."], [Crane.WHO, "I'll hold the page."]])
	sub()["told"] = true
	g.loose()
	Sides.found(g, SIDE.id, "Merritt Crane thinks it's me. I'll set a trap. One sandwich, on a string, in front of Bruno's.")
	p.drop(BY)
	people(p)


static func _bait(g: Game) -> void:
	var p := g.place
	if not open():
		g.bark("Not in the dark. He'd never see it's the last one. It has to LOOK like the last one.")
		return
	var at := front(p, "bu")
	g.lock()
	await g.talk([["Norb", "One sandwich. One string. One man behind a mailbox."], ["Norb", "It's all right. I've introduced myself."]])
	if await g.play(Bait.new()) <= 0.0:
		g.loose()
		return
	var w := p.person(WADE, at.x - 1.2, at.z + 0.9, 90)
	g.norb.position = p.nearest_free(at + Vector3(0.6, 0, 1.0))
	var c := Crane.stand(p, at + Vector3(1.9, 0, 1.9), 270, BY)
	g.face(w, g.norb)
	g.face(g.norb, w)
	g.face(c, w)
	g.cam(at + Vector3(0.3, 0.5, 1.2), 6.4)
	await _nobody(g, [["Norb", "YOU!"], [WADE, "Hello again. You asked about my bag."], ["Norb", "You're in BEIGE!"], [WADE, "I find it restful."], [Crane.WHO, "I'm sorry. Has he been here the whole time?"]])
	await g.talk([[WADE, "Wade Bixby. Tri-County Wholesale. I supply the shops."], ["Norb", "You EMPTY the shops!"], [WADE, "I finish them. They only call me when it's all gone. And in this town, it's never all gone."], ["Norb", "Because...?"], [WADE, "Because you're all so nice. There's always one left, and nobody'll touch it. That bucket had been the last bucket since 2011. I've got forty buckets on a truck."],
		[Crane.WHO, "So you buy it yourself."], [WADE, "Full price. I've got a garage full of last ones. It's one of everything. It's like the ark, but nobody's got a date."]])
	g.face(g.norb, c)
	await g.talk([["Norb", "Did you ever ASK them to order sooner?"], [WADE, "..."], [WADE, "I didn't like to bring it up."], ["Norb", "You're as bad as WE are."]])
	var b: Person = p.person("Bruno", at.x, at.z - 0.3, 0, "stand", "Bruno, on the step") if not p.folk.has("Bruno, on the step") else p.folk["Bruno, on the step"]
	g.face(b, w)
	await g.talk([["Bruno", "Hold it. So I just gotta call when there's two?"], [WADE, "Would you mind?"], ["Bruno", "Chief, I thought you guys were busy."], ["Bruno", "That's settled. There's still a sandwich on that crate. Who wants it?"]])
	for q: Person in [g.norb, c, w, b]: q.face_to(p.things[BAIT].node.global_position)
	await g.wait(1.0)
	await g.talk([["Norb", "..."], [WADE, "..."], ["Norb", "After you."], [WADE, "Oh, no. I had the last one."], ["Bruno", "It's a sandwich! It ain't a kidney! Somebody EAT it!"], ["Norb", "I want it more than anything in the world."], ["Norb", "I can't."]])
	await g.wait(0.8)
	await g.walk(c, p.nearest_free(p.things[BAIT].at + Vector3(0.9, 0, 0.7)), 2.2)
	c.face_to(p.things[BAIT].node.global_position)
	await g.talk([[Crane.WHO, "Oh, good."]])
	Sound.play("munch")
	p.remove(BAIT)
	c.act = "one"
	for q: Person in [g.norb, w, b]: q.face_to(c.global_position)
	await g.wait(1.4)
	await g.talk([[Crane.WHO, "It's a bit cold."]])
	g.cam_back()
	g.loose()
	Crane.finish(g, SIDE.id, 20, "From the Post. There's gravy on it.")
	for n: String in [WADE, BY, "Bruno, on the step"]: p.drop(n)
	people(p)


# ================================================================ one sandwich, one string

class Bait extends Turns.Desk:
	## A sandwich on a crate, and him behind a mailbox with the string. They all want it. They look, they touch, they put it straight. Only one will pick it up.
	const WHO := [["Jogging Man", ["Ooh! Meatball! ...It's the last one.", "Can't! I'd feel it! For MILES!"], "poke"], ["Lady With A Leash", ["Is that for anybody, dear?", "I'll just put it straight. There."], "straight"], ["Man With A Ladder", ["That's lunch, that is.", "...No. Somebody'll be back for that."], "poke"],
		["Merritt Crane", ["\"One sandwich. Unattended.\"", "I can see your hat, Mr. Plunkett."], "look"], ["Paperboy", ["Free sandwich! Read all ABOUT it!", "Mom'd find out."], "straight"], ["Wade Bixby", ["Oh, look. There's just the one.", "Well, then."], "lift"]]
	const CRATE := Vector2(420, 306) # its top, in the picture
	var street: Scenery
	var on := 0
	var at := 0.0 # seconds since this one came
	var caught := 0.0
	var oops := 0.0
	var again := 0 # how many times he's got away with it
	var o_t := 0.0

	func begin() -> void: said = "Wait for it. It isn't stealing till it's in the air."
	func matters() -> int: return 2
	func teach() -> Array: return ["Everybody who goes by wants that sandwich.", "They'll look at it, touch it and put it straight. Leave them be.", "When somebody lifts it off the crate, pull the string."]
	func rolls() -> Array: return []

	const LOOK := 1.5 # when they get to it
	const HAND := 2.7 # and put a hand out
	func up_for() -> float: return Settings.by(1.9, 1.25)
	func lifted() -> bool: return WHO[on][2] == "lift" and at > HAND + 0.8 and at < HAND + 0.8 + up_for()

	func auto() -> void: if lifted(): pull()

	func pull() -> void:
		if ended or caught > 0.0 or oops > 0.0: return
		if lifted():
			caught = 0.01
			o_t = at
			say("GOT him!")
			return
		oops = 1.6
		slips += 1
		said = ["Too soon! It never left the crate.", "They only touched it. Touching isn't taking.", "That's an innocent person. More or less."][slips % 3] if at > LOOK else "There's nobody even THERE yet."
		good = false
		Sound.play("bonk", -4.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif Mini.pressed(e): pull()
		else: return
		get_viewport().set_input_as_handled()

	func step(dt: float) -> void:
		super(dt)
		if ended: return
		if caught > 0.0:
			caught += dt
			if caught > 2.2: end(clampf(1.0 - slips * 0.15 - again * 0.2, 0.35, 1.0))
			return
		if oops > 0.0:
			oops -= dt
			return
		at += dt
		if WHO[on][2] == "lift" and at > HAND + 0.8 + up_for(): # he puts it down again, because he's seen the string. He'll be back
			at = -0.6
			again += 1
			say("He saw the string. He's gone around the block. He'll be back.", false)
			slips -= 1
		elif at > 5.4:
			on = mini(on + 1, WHO.size() - 1)
			at = 0.0

	func _draw() -> void:
		frame("THE LAST ONE", "%s: pull the string, when somebody LIFTS it     %s leaves it" % [Controls.key("use"), Controls.key("back")])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if street == null:
			street = Scenery.new(self, r.size, 236)
			street.wall(Color("8a4a3a"), 2).ground(Color("a8a498"), 13).open()
			street.panel(Rect2(40, 40, 300, 150), Color("2a3a40"), 0, 0.05).panel(Rect2(48, 48, 284, 134), Color("6a8a90"), 0, 0.07)
			street.panel(Rect2(380, 60, 110, 176), Color("5a2a22"), 1, 0.05)
			street.prop("mailbox", 724, 306, {}, 0, 1.15)
		street.show(self, r.position)
		var o_ := r.position
		var c := o_ + CRATE
		draw_rect(Rect2(c + Vector2(-34, 2), Vector2(68, 50)), Color("9a6a3a"))
		for i in 3: draw_rect(Rect2(c + Vector2(-34, 4 + i * 16), Vector2(68, 13)), Color("b8844a"))
		draw_rect(Rect2(c + Vector2(-34, 2), Vector2(68, 50)), Color("5a3a1e"), false, 2)
		block(Rect2(c + Vector2(-32, 18), Vector2(64, 20)), "LAST ONE", 15, INK, Kit.bold, true)
		var bun := c + Vector2(0, -8)
		var q: Array = WHO[on]
		var x := lerpf(-60.0, CRATE.x - 62.0, clampf(at / LOOK, 0.0, 1.0)) if at < 4.2 else lerpf(CRATE.x - 62.0, -80.0, clampf((at - 4.2) / 1.1, 0.0, 1.0))
		var reach := clampf((at - HAND) / 0.5, 0.0, 1.0) * (1.0 if at < 3.9 or q[2] == "lift" else clampf(1.0 - (at - 3.9) / 0.3, 0.0, 1.0))
		if q[2] == "look": reach = 0.0
		if q[2] == "straight" and at > 3.0 and at < 3.9: bun += Vector2(sin(at * 9.0) * 3.0, 0)
		if q[2] == "lift" and at > HAND + 0.8 or caught > 0.0: bun += Vector2(-6, -44.0 * clampf((minf(at, o_t if caught > 0.0 else at) - HAND - 0.8) / 0.25, 0.0, 1.0))
		if caught > 0.0: bun = bun.lerp(o_ + Vector2(650, 262), clampf(caught * 1.4, 0.0, 1.0))
		if oops > 0.0: bun += Vector2(30.0 * sin(clampf(oops / 1.6, 0.0, 1.0) * PI), -10.0 * sin(clampf(oops / 1.6, 0.0, 1.0) * PI))
		var foot := o_ + Vector2(x + (34.0 * clampf(caught * 2.0, 0.0, 1.0) if caught > 0.0 else 0.0), 356)
		var opt := {"face": 1.0 if at < 4.2 else -1.0, "clip": r, "talk": at > LOOK and at < 4.0}
		if reach > 0.0: opt["right"] = (foot + Vector2(24, -70)).lerp(bun + Vector2(-20, 2), reach)
		if q[2] in ["straight", "lift"] and reach > 0.0: opt["left"] = (foot + Vector2(10, -66)).lerp(bun + Vector2(-16, 9), reach)
		if caught > 0.0: opt["pose"] = "panic"
		if oops > 0.0 and at > LOOK: opt["pose"] = "panic"
		Dolls.draw(self, q[0], foot, 1.05, opt)
		var hand := o_ + Vector2(676, 262)
		draw_polyline(PackedVector2Array([bun + Vector2(20, 4), bun.lerp(hand, 0.5) + Vector2(0, 26.0 * (1.0 if caught <= 0.0 and oops <= 0.0 else 0.1)), hand]), Color("efe6cc"), 2)
		draw_circle(bun + Vector2(0, 2), 15, Color("b87a34"))
		draw_rect(Rect2(bun + Vector2(-21, -7), Vector2(42, 16)), Color("d8a05a"))
		draw_rect(Rect2(bun + Vector2(-21, 0), Vector2(42, 5)), Color("8a3a22"))
		draw_rect(Rect2(bun + Vector2(-21, -7), Vector2(42, 16)), Color("4a2c14"), false, 1.5)
		Dolls.draw(self, "Norb", o_ + Vector2(706, 366), 1.05, {"face": -1.0, "crouch": 0.5 if caught <= 0.0 else 0.0, "left": hand, "clip": r})
		if at > LOOK and at < 4.6 and caught <= 0.0 and oops <= 0.0:
			var s: String = q[1][0 if at < HAND + 0.3 else 1]
			var b := Rect2(foot + Vector2(-10, -214), Vector2(270, 58))
			paper(b, Color("fbf8ee"))
			block(b.grow(-7), s, 19, INK, Kit.hand, true)
		speaks(436)


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_lo_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_lo_board":
			m.size = Vector3(0.7, 1.0, 0.5)
			var wood := Color("6a4426")
			for z: float in [-1.0, 1.0]: m.at(Vector3(0, 0.5, z * 0.13), Vector3(z * -13, 0, 0)).box(Vector3.ZERO, Vector3(0.66, 1.0, 0.03), wood).box(Vector3(0, 0.03, z * 0.018), Vector3(0.56, 0.78, 0.01), Color("2a3a34"))
			m.at(Vector3(0, 0.5, 0.155), Vector3(-13, 0, 0))
			var l := ["TWO", "LEFT.", "HELP", "YOURSELF."] if int(o.get("n", 0)) == 1 else ["ONE", "MEATBALL", "SANDWICH", "LEFT"]
			for i in 4: m.say(Vector3(0, 0.3 - i * 0.17, 0.01), Vector3.ZERO, l[i], 0.13 if i != 0 else 0.17, Color("fff4d8") if i > 0 else Color("ffd86a"))
			m.at()
		"sd_lo_crate":
			m.size = Vector3(0.7, 0.6, 0.5)
			for i in 3: m.box(Vector3(0, 0.1 + i * 0.18, 0), Vector3(0.7, 0.15, 0.48), Color("b8844a"), 1)
			m.box(Vector3(0, 0.55, 0), Vector3(0.74, 0.03, 0.52), Color("9a6a3a"), 1)
			m.soft(Vector3(0, 0.63, 0.02), Vector3(0.36, 0.13, 0.18), 0.05, Color("d8a05a")).box(Vector3(0, 0.625, 0.02), Vector3(0.37, 0.03, 0.19), Color("8a3a22"))
			m.bar(Vector3(0.18, 0.63, 0.02), Vector3(0.5, 0.02, 0.2), 0.008, Color("efe6cc")).bar(Vector3(0.5, 0.02, 0.2), Vector3(1.3, 0.02, 0.1), 0.008, Color("efe6cc"))
			m.say(Vector3(0, 0.29, 0.245), Vector3.ZERO, "LAST ONE", 0.11, Color("4a2c14"))
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the last one, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("crane")
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	Sides.put("sd_manager", Sides.DONE)
	Sides.put(SIDE.id, Sides.WAITING)
	if not can(p):
		if Streets.STAGE >= 3: bad.call("one of the shops isn't there")
		return
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_lo_board.at)).is_empty(): bad.call("he can't get to the sign")
	Sides.nip(g, p.things.sd_lo_board.at + Vector3(0, 0, 1.3))
	await s.use("sd_lo_board")
	if not Sides.on(SIDE.id) or p.folk.has(BY) or p.folk.has(WADE): bad.call("it doesn't begin")
	G.follow = SIDE.id
	for k: String in ["bu", "hw", "fl", "ph"]:
		if k != "bu": await _beige(g, front(p, k), k)
		if note().at.is_empty(): bad.call("he isn't sent anywhere")
		Sides.nip(g, p.spots["sh_%s_in" % k])
		for i in 90: if not p.folk.has(SHOPS[k].who): await g.get_tree().process_frame
		if not p.things.has("@" + SHOPS[k].who): return bad.call("%s isn't in" % SHOPS[k].who)
		await s.use("@" + SHOPS[k].who)
		if not has(k): bad.call("%s has nothing to say" % SHOPS[k].who)
	g.norb.position = p.nearest_free(front(p, "ph"))
	Crane.stand(p, g.norb.position + Vector3(-4, 0, 1), 0, BY)
	Crane._trail = PackedVector3Array()
	for i in 80:
		g.norb.position += Vector3(0.1, 0, 0)
		Crane.tail(p, p.folk[BY], g.norb.position, 0.05, 14)
	if p.folk[BY].position.distance_to(g.norb.position) > 6.0: bad.call("Merritt's lost him")
	if not has("told"): await _accuse(g)
	if not has("told") or not p.things.has(BAIT): bad.call("there's nothing to put out")
	g.norb.position = p.nearest_free(p.things[BAIT].at + Vector3(0, 0, 1.2))
	await s.use(BAIT)
	if not over() or p.folk.has(WADE) or p.folk.has(BY): bad.call("it isn't over")
	await s.use("sd_lo_board")
	var m := Bait.new() # by hand: nothing's worth pulling for until the last of them, and he comes back
	m.begin()
	var n := 0
	while m.on < 5 and n < 9000:
		m.step(0.02)
		if m.lifted(): bad.call("%s took it" % m.WHO[m.on][0])
		n += 1
	for i in 300: m.step(0.02)
	if m.again == 0: bad.call("he never comes back")
	while not m.lifted() and n < 9999:
		m.step(0.02)
		n += 1
	m.pull()
	if m.caught <= 0.0: bad.call("he can't be caught")
	m.free()
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT oh, good")
	G.extra.erase("sides")
	G.extra.erase("crane")
