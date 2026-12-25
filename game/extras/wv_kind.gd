class_name WvKind
extends RefCounted
## Seven people he knows have a home he can go in (folk_homes.gd). In each there's one small kind thing to do, once he's had a look at it,
## and he'd rather nobody knew it was him. The next time he sees them, they've noticed. hs_homes.gd and extras.gd ask this file first.
## What they say: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_kind"): the home: 1 when he's done it, 2 once they've told him about it.

const MEDALS := {"wv_kind": ["Nobody Saw Me", "I've been in seven houses, and I left every one of them BETTER. There are no witnesses.", "Do one small kind thing in the home of everybody you know."]}
const FACTS := ["It isn't breaking in if you leave something. That's just very quiet MAIL."]
## Whose, what it's done to, what the button says, what it costs, how it sounds, what he says, and what they say later.
const KIND := {
	"kiran": ["Kiran", "hs_kiran_mw0", "Set them to the right time", 0, "tick", "I've set them both. One of them was still on 1997. I let it finish the MINUTE.",
		[["Kiran", "Dude. Somebody set my microwaves."], ["Norb", "Was anything TAKEN?"], ["Kiran", "Just, like, the confusion. I got to work on time, man. There's a morning guy. He's great."]]],
	"wanda": ["Wanda", "hs_wanda_booth", "Leave a tip: $1", 1, "coin", "I've left it under the salt. At the diner, she'd chase me down the STREET.",
		[["Wanda", "Somebody left me a tip, hon. At my own table."], ["Norb", "How much?"], ["Wanda", "A dollar. On one egg. I've been carrying plates for twenty two years, and that's my best night."]]],
	"dot": ["Dot", "hs_dot_plant", "Water it", 0, "splash", "I've watered it. That's LABOR. I left a bill. It says \"NO CHARGE.\"",
		[["Dot", "My plant's got a flower on it."], ["Norb", "Is that a PROBLEM?"], ["Dot", "I had to take the sign off."], ["Norb", "What's it cost now?"], ["Dot", "It's not for sale."]]],
	"brad": ["Brad", "hs_brad_cam", "Say something to the camera", 0, "tick", "I said, \"Good job.\" Then I ran. He's right. There's no way to do it WITHOUT running.",
		[["Brad", "Bro. There's somebody on my tape."], ["Norb", "Could you see his FACE?"], ["Brad", "It's just a hat going by, and it goes \"good job\". I've watched it, like, forty times."], ["Norb", "Is it a ghost?"], ["Brad", "If it is, bro, he's a subscriber."]]],
	"marlene": ["Marlene", "hs_marlene_pig", "Put in a penny", 0, "coin", "He took it. A little green light came on. It says \"THANK YOU\". The bulb's brand NEW.",
		[["Marlene", "Mr. Plunkett. The pig is over. By one cent."], ["Norb", "Is that BAD?"], ["Marlene", "I ran it four times. There has been a deposit."], ["Norb", "..."], ["Marlene", "I've made him a passbook. It has a line in it."]]],
	"odell": ["Odell", "hs_odell_chair2", "Leave a note on it", 0, "paper", "I wrote, \"GOOD CHAIR. WILL COME AGAIN.\" I didn't sign it. I put, \"NOT NORB.\"",
		[["Odell", "I had a visitor, son! I was out, and I missed 'em."], ["Norb", "Did they leave a NAME?"], ["Odell", "They left who it wasn't. I've put out a second cup, for next time."]]],
	"noreen": ["Noreen", "hs_noreen_socks", "Look for a match", 0, "paper", "I had one in my coat. A blue RIGHT. And there's a blue left. I've been carrying half of something, and I never KNEW.",
		[["Noreen", "There's a pair in my basket, hon."], ["Norb", "They were all LEFTS."], ["Noreen", "They were. I've gotten those two a basket of their own. I put a cloth over it."]]]}


static func box() -> Dictionary: return Extras.box("wv_kind")
static func at(k: String) -> int: return int(box().get(k, 0))
static func many(n := 1) -> int: return KIND.keys().filter(func(k: String) -> bool: return at(k) >= n).size()
static func medal(id: String) -> bool: return id == "wv_kind" and many(2) == KIND.size()
static func left() -> Array: return [["Small kind things, in homes", many(2), KIND.size(), "Seven people I know leave the door open. Look twice at what's in there, and then go and see them.", "There's something I could do for somebody."]] if many() > 0 else []


static func _whose(id: String) -> String:
	for k: String in KIND: if KIND[k][1] == id or "@" + KIND[k][0] == id: return k
	return ""


## Whether he could do it now: he's looked at it before, and whoever lives there isn't up and about in the same room.
static func open_(id: String) -> bool:
	var g := Game.me
	var k := _whose(id)
	if k == "" or id.begins_with("@") or g == null or g.place == null or G.hero != "Norb" or at(k) > 0: return false
	if not G.looked.has(id) and not g.place.things.get(id, {}).has("again"): return false
	var w: Person = g.place.folk.get(KIND[k][0])
	return w == null or w.pose == "lie" or WeeHours.away(w) or HsHomes.home_now(g) != k or not Rect2(g.place.houses[g.place.inside_house].rect).has_point(Vector2(w.position.x, w.position.z))


static func verb(id: String) -> String: return KIND[_whose(id)][2] if open_(id) else ""


## Somebody's noticed, and he's standing in front of them, somewhere that isn't their house.
static func wants(id: String) -> bool:
	if not id.begins_with("@"): return false
	var k := _whose(id)
	return k != "" and at(k) == 1 and G.hero == "Norb" and G.special == "" and Game.me != null and Game.me.place != null and HsHomes.home_now(Game.me) != k


static func leave(s: Story, id: String) -> bool:
	if not open_(id): return false
	var g := s.g
	var q: Array = KIND[_whose(id)]
	if q[3] > 0 and not Purse.spend(q[3]):
		g.bark("I'd leave her a tip. I've got a button and a BUS TICKET.")
		return true
	box()[_whose(id)] = 1
	Sound.play(q[4], -8.0)
	g.bark(q[5])
	G.save()
	return true


static func thanks(s: Story, id: String) -> bool:
	if not wants(id) or not s.g.place.folk.has(id.substr(1)): return false
	var k := _whose(id)
	s.g.face(s.g.place.folk[id.substr(1)], s.g.norb)
	await s.g.talk(KIND[k][6])
	box()[k] = 2
	G.fizz = minf(1.0, G.fizz + 0.1)
	if many(2) == KIND.size(): s.g.bark("Seven. That's all of them, and nobody SUSPECTS.")
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	Purse.earn(g, 5)
	g.set_hour(13.0, true)
	await g.go("pudding", "diner")
	for k: String in KIND:
		var id: String = KIND[k][1]
		if HsHomes.where(g.place, k).is_empty(): continue
		if not g.place.things.has(id):
			push_error("ROBOT FAILED: there's no %s" % id)
			continue
		if verb(id) != "": push_error("ROBOT FAILED: he's kind to %s before he's looked at it" % id)
		G.looked[id] = 1
		if not await leave(s, id) or at(k) != 1: push_error("ROBOT FAILED: nothing to be done with %s" % id)
		if await leave(s, id): push_error("ROBOT FAILED: %s, twice" % id)
		if not g.place.folk.has(KIND[k][0]): g.place.person(KIND[k][0], g.norb.position.x + 1.0, g.norb.position.z)
		if not await thanks(s, "@" + KIND[k][0]) or at(k) != 2: push_error("ROBOT FAILED: %s hasn't noticed" % k)
	if not medal("wv_kind"): push_error("ROBOT FAILED: only %d of them" % many(2))
