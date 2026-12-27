class_name Parcels
extends RefCounted
## What the baskets are for (gearbox.gd). Once a day, or twice with the crate, there's a note in it: one of the stores has something to go to another, across town. He picks it
## up at the counter, it rides in the basket, and he hands it over at the other counter. Nothing's timed, and it can't be lost. A few of them are
## fragile, and every wall he rides into comes off the tip. If he walks it there, that's fine too.
##
## Extras.box("parcels"): "day" (of the last one), "today" (how many that day), "n" (how many he's delivered), "now" {"i": which, "got": he's picked it up, "bumps"}

## [from, to, what it is, how it looks in the basket, whether it's fragile, what's said when he gets it, and when he hands it over]
const LIST := [
	["fl", "mu", "A muffler, with a ribbon on it", "tube", false,
		[["Gunnar", "Is for Inez. Is muffler."], ["Norb", "She doesn't have a car."], ["Gunnar", "Is not for car. Is for tuba."]],
		[["Norb", "One muffler. For the tuba."], ["Inez", "Finally. The dentist next door has been sending me letters."], ["Norb", "Does it work?"], ["Inez", "It takes an inch off the bottom end. And now it smells of highway."]]],
	["do", "ck", "A dozen donuts", "box", true,
		[["Dutch", "A dozen for Ansel. Keep them flat, or the jelly gets ideas."], ["Norb", "He eats TWELVE?"], ["Dutch", "One an hour, on the hour. By closing he's never sure if he's full or it's five."]],
		[["Ansel", "Ah! What time is it?"], ["Norb", "You're asking ME?"], ["Ansel", "If it's half past, I'm allowed half."]]],
	["ph", "la", "Something private", "box", false,
		[["Mr. Fenn", "THIS IS FOR IRMA! IT'S PRIVATE! IT'S HER HAND CREAM!"], ["Norb", "..."], ["Mr. Fenn", "(I've put it in a plain bag.)"]],
		[["Norb", "I've got something for you. I can't say what."], ["Irma", "It's my hand cream, honey."], ["Norb", "Who TOLD you?"], ["Irma", "He did. I had the dryers off."]]],
	["bu", "pt", "Something long, in butcher paper", "tube", false,
		[["Bruno", "This goes to Marlow. Don't unwrap it in the street, chief."], ["Norb", "What is it?"], ["Bruno", "It's a bone. And you're a man in a long coat, with a bone."]],
		[["Marlow", "Oh, that's a good one. That's a whole weekend."], ["Norb", "Who's it for?"], ["Marlow", "The little one, in the window."], ["Norb", "It's bigger than HE is."], ["Marlow", "He knows. He asked for it."]]],
	["an", "pw", "A very old lamp", "lamp", true,
		[["Tilda", "This is going to Quincy. It's from 1890. Hold it like it's from 1890."], ["Norb", "How do you hold something from 1890?"], ["Tilda", "Like you're sorry."]],
		[["Quincy", "Well, look who's home. I sold her this lamp, my friend. On Monday."], ["Norb", "She says it's from 1890."], ["Quincy", "It was from 1970 on Monday. It's had some week."]]],
	["gr", "do", "Four dozen eggs", "box", true,
		[["Geneva", "Four dozen, for Dutch. You ever carried eggs on a bicycle, hon?"], ["Norb", "No."], ["Geneva", "Neither had the last fella."]],
		[["Dutch", "My eggs! How was the road?"], ["Norb", "It's got opinions, by the post office."], ["Dutch", "I crack them all anyhow. But I like to be the one who does it."]]],
	["ct", "mt", "A crown. It's still wet", "crown", true,
		[["Mabel", "It's a new crown for Roscoe! The glue's still wet! Don't let it touch anything!"], ["Norb", "It's in a BASKET."], ["Mabel", "Then don't let it touch the basket!"]],
		[["Roscoe", "At LAST. The old one had a coupon showing. How do I look?"], ["Norb", "Can you take it off?"], ["Roscoe", "..."], ["Roscoe", "A count doesn't take it off."]]],
	["vi", "cr", "A video, on hold for a month", "box", false,
		[["Rory", "It's for the lady with the cards. It finally came back. It's, like, a mystery."], ["Norb", "Who did it?"], ["Rory", "I haven't seen it."]],
		[["Ramona", "Is that my movie? Don't tell me how it ends."], ["Norb", "You're a PSYCHIC."], ["Ramona", "From ten to six. After that I'd like to be surprised."]]],
	["hw", "ar", "Forty feet of rope", "rope", false,
		[["Birdie", "Forty feet of rope, for Edith. She didn't say why."], ["Norb", "Did you ASK?"], ["Birdie", "She said it was need to know. Then she asked if it came in blue."]],
		[["Edith", "On time. Lay it down."], ["Norb", "What's it for? Is it a WALL? Are we going over a wall?"], ["Edith", "It's a clothesline."], ["Norb", "..."], ["Edith", "I've got two hundred pairs of socks, private. It's an operation."]]],
	["po", "vi", "A package from Nebraska", "box", false,
		[["Odessa", "This one's addressed to \"VIDEO, OHIO\"."], ["Norb", "And you worked it out?"], ["Odessa", "Baby, it rattles. And it says \"SORRY\" on the back."]],
		[["Rory", "Whoa. That's one of ours. It went out nineteen years ago."], ["Norb", "What's the LATE FEE on that?"], ["Rory", "It's, like, a house."], ["Rory", "...They rewound it, though. So I'm calling it even."]]],
	["mu", "gr", "A cymbal, probably", "round", false,
		[["Inez", "Somebody left this on my counter, so I've been playing it. It's not mine, kid. It's Geneva's."], ["Norb", "Geneva's got a CYMBAL?"], ["Inez", "She's got a big pot. Look at the handle."]],
		[["Geneva", "That's my lid. I've had foil on that chicken since the weekend."], ["Norb", "Inez has been playing it."], ["Geneva", "How'd it sound?"], ["Norb", "Like chicken was ready."]]],
	["th", "ta", "A gray jacket", "cloth", false,
		[["Bernadine", "Somebody dropped this off yesterday, sugar. Winona's label's in it. Run it by her."], ["Norb", "Is it evidence?"], ["Bernadine", "It's a forty-two long."]],
		[["Winona", "I finished this jacket on Friday."], ["Norb", "And he gave it AWAY?"], ["Winona", "He gave away the wrong one. So he is walking around in the old one, and he thinks he looks wonderful."], ["Norb", "Are you going to tell him?"], ["Winona", "On Monday. Let him have the weekend."]]],
]
## Once he's done them all, there's still something to carry.
const AGAIN := [["The usual, for the usual place.", "I like a man with a basket.", "Same again. They liked it, or they lost it."], ["Right on time. I hadn't set one.", "You again! Put it anywhere.", "It's here! And so are you."]]
const NOTE := ["There's a note in my basket. It's from %s. They've got a parcel.", "Somebody's left a note in the basket. %s. They need a COURIER.", "A note in the basket. %s wants something moved. No questions. I've got SOME questions."]
const SMOOTH := ["It's not even warm. I took the corners like a WAITER.", "Not a scratch. I talked to it the whole way.", "Perfect condition. It arrived calmer than I did."]
const ROUGH := ["There's a dent. It had that. ...It has it NOW.", "It got here. Most of it got here together.", "I met a wall on the way. We both leaned in."]
const BUMP := ["Shh. Shh. That was only a WALL.", "Something in the basket went \"tink\".", "That's coming out of my tip."]
const KEEPS := ["parcels"]
const PAY := 4
const METERS := 45.0 # across town, for each dollar on top
const CAREFUL := 2 # for a fragile one that never touched the sides
const MEDALS := {"pc_all": ["Neither Rain Nor Walls", "Twelve parcels. I know what's in ALL of them. I'd never say.", "Carry something for every store that asks."]}
const FACTS := ["The first package ever mailed was probably returned to sender. They hadn't invented the other end yet.", "A bubble in bubble wrap is mostly there for afterwards."]

static var _t := 0.0


static func box() -> Dictionary: return Extras.box("parcels")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "pc_all" and num("n") >= LIST.size()
static func now() -> Dictionary: return box().get("now", {}) if G.hero == "Norb" and G.special == "" else {}
static func job() -> Array: return [] if now().is_empty() else LIST[int(now().i)]
static func has_it() -> bool: return bool(now().get("got", false))
static func carried() -> String: return job()[3] if has_it() else "" # what's in the basket
static func _who(id: String) -> String: return Shops.info(id).who
static func _next_stop() -> String: return "" if job().is_empty() else job()[1 if has_it() else 0]


## The next one there's time for: the first store's open, and the other will be for a couple of hours yet.
static func _pick() -> int:
	for k in LIST.size():
		var i := (num("n") + k) % LIST.size()
		var to: Array = Shops.info(LIST[i][1]).hours
		if Shops.open(LIST[i][0]) and G.hour + 0.5 >= to[0] and G.hour + 2.0 <= to[1]: return i
	return -1


static func can() -> bool: return Gearbox.has("gb_basket") and G.hero == "Norb" and G.special == "" and (not job().is_empty() or (num("day") != TownDays.day() + 1 or num("today") < Gearbox.a_day()) and G.seconds >= float(box().get("next", 0.0)) and _pick() >= 0)


## "Old News, on Custard Street"
static func _place(p: Place, id: String) -> String:
	var d := "sh_%s_door" % id
	var on: String = Roads.street_of(p, p.things[d].at).get("name", "") if p.things.has(d) else ""
	return Shops.info(id).name + (", on " + on if on != "" else "")


static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place == null or g.place.key != "pudding": return
	_t = 1.0
	if not job().is_empty() and not has_it() and not Shops.open(job()[0]): box().erase("now") # they've gone home, so it goes some other day
	if Bike.on and job().is_empty() and can() and not g.tied() and not Chase.on() and g.ui.toasts.get_child_count() == 0: offer(g, _pick())


static func offer(g: Game, i: int) -> void:
	box()["now"] = {"i": i, "got": false, "bumps": 0}
	if num("day") != TownDays.day() + 1: box()["today"] = 0
	box()["day"] = TownDays.day() + 1
	box()["today"] = num("today") + 1
	var from: String = LIST[i][0]
	Sound.play("clue", -8.0)
	g.bark(Fresh.of(NOTE) % _who(from))
	g.ui.toast("A parcel, for whenever I like", "%s's got it, at %s. It's going to %s." % [_who(from), _place(g.place, from), _place(g.place, LIST[i][1])], UI.AMBER)


## He's ridden into something.
static func bump(g: Game) -> bool:
	if not has_it() or not job()[4] or Gearbox.lined(): return false
	now()["bumps"] = int(now().bumps) + 1
	g.bark(Fresh.of(BUMP))
	return true


static func pay(p: Place, q: Array, bumps: int) -> int:
	var a := "sh_%s_door" % q[0]
	var b := "sh_%s_door" % q[1]
	var far: float = p.things[a].at.distance_to(p.things[b].at) if p.things.has(a) and p.things.has(b) else 0.0
	return PAY + clampi(roundi(far / METERS), 1, 4) + (maxi(-2, CAREFUL - bumps) if q[4] else 0)


static func wants(id: String) -> bool: return not job().is_empty() and id == "@" + _who(_next_stop())


static func use(s: Story, id: String) -> bool:
	if not wants(id): return false
	var g := s.g
	var q := job()
	if not await Shops.meet(s, _next_stop()): g.face(g.place.folk[id.substr(1)], g.norb)
	var old := num("n") >= LIST.size()
	if not has_it():
		await g.talk([[_who(q[0]), Fresh.of(AGAIN[0])]] if old else q[5])
		now()["got"] = true
		Sound.play("item")
		g.ui.toast(q[2], "To %s, at %s.%s" % [_who(q[1]), _place(g.place, q[1]), " It's fragile, so no walls." if q[4] else ""], UI.AMBER)
		g.errand = ["pudding", "sh_%s_door" % q[1], Shops.info(q[1]).name]
	else:
		var bumps := int(now().bumps)
		await g.talk([[_who(q[1]), Fresh.of(AGAIN[1])]] if old else q[6])
		if q[4]: g.bark(Fresh.of(SMOOTH if bumps == 0 else ROUGH))
		box().erase("now")
		box()["n"] = num("n") + 1
		box()["next"] = G.seconds + 60.0
		if not g.errand.is_empty() and g.errand[1] == "sh_%s_door" % q[1]: g.errand = []
		Sound.play("win", -6.0)
		Purse.earn(g, pay(g.place, q, bumps), "for the delivery, from %s" % _who(q[1]))
	if not Bike.on: Bike._show(g.place) # it's in the basket now, or it isn't
	G.save()
	return true


static func todo() -> Dictionary:
	var at := _next_stop()
	return {"id": "pc", "kind": "work", "words": "Take a PARCEL across town.", "at": "There's a note in my basket." if at == "" else Shops.info(at).name + ".", "n": num("n"), "can": can(),
		"to": ["pudding", "sh_%s_door" % at if at != "" else Bike.THING], "name": Shops.info(at).name if at != "" else "My bicycle",
		"mom": [[["Norb", "I moved a package today. From one side of town to the other."], ["Mom", "What was in it, hon?"], ["Norb", "I can't TELL you that, Mother. ...It was nice, though."]],
			[["Norb", "I made a delivery."], ["Mom", "On your bicycle? With the basket? Oh, I wish I'd had the camera."]]]}


## In the basket (see Gearbox.front): the middle of the bottom of it's at `at`.
static func draw(m: Kit.Mesher, kind: String, at: Vector3) -> void:
	var v := func(x: float, y: float, z: float) -> Vector3: return at + Vector3(x, y, z)
	var paper := Color("c8a06a")
	match kind:
		"box": m.box(v.call(0, 0.11, 0), Vector3(0.27, 0.2, 0.19), paper).box(v.call(0, 0.11, 0), Vector3(0.035, 0.206, 0.196), Color("d8483a")).box(v.call(0, 0.11, 0), Vector3(0.276, 0.206, 0.03), Color("d8483a"))
		"tube": m.bar(v.call(-0.06, 0.02, 0), v.call(0.09, 0.44, -0.01), 0.055, paper, 0, 0, 10).bar(v.call(0.005, 0.2, 0), v.call(0.02, 0.24, 0), 0.061, Color("d8483a"), 0, 0, 10)
		"lamp": m.bar(v.call(0, 0.02, 0), v.call(0, 0.24, 0), 0.03, Color("b08a3a"), 0, 0, 8).ball(v.call(0, 0.1, 0), Vector3(0.07, 0.07, 0.07), Color("b08a3a")).cyl(v.call(0, 0.24, 0), 0.13, 0.07, 0.16, Color("e8dcb0"), 0, 0.3)
		"crown":
			m.cyl(v.call(0, 0.14, 0), 0.1, 0.11, 0.08, Color("e8b83a"), 0, 0.15)
			for i in 6: m.ball(v.call(cos(i * TAU / 6) * 0.11, 0.25, sin(i * TAU / 6) * 0.11), Vector3(0.022, 0.03, 0.022), Color(["d8483a", "4a8ad8", "5ab86a"][i % 3]), 0, 0.2)
		"rope":
			for y: float in [0.05, 0.11, 0.17]: for i in 10: m.bar(v.call(cos(i * TAU / 10) * 0.09, y, sin(i * TAU / 10) * 0.08), v.call(cos((i + 1) * TAU / 10) * 0.09, y, sin((i + 1) * TAU / 10) * 0.08), 0.03, Color("d8c088").darkened(y * 0.6), 0, 0, 6)
		"round": m.bar(v.call(0, 0.2, 0.0), v.call(0, 0.2, 0.02), 0.17, Color("c4c8d0"), 0, 0.1, 18).ball(v.call(0, 0.2, 0.035), Vector3(0.03, 0.03, 0.03), Color("2a2a30"))
		"cloth": m.soft(v.call(0, 0.1, 0), Vector3(0.28, 0.16, 0.2), 0.05, Color("7a7e88")).soft(v.call(0, 0.19, 0), Vector3(0.24, 0.05, 0.17), 0.02, Color("686c78"))


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: parcels, " + t)
	var s := g.story
	await g.go("pudding", "porch")
	var p := g.place
	G.extra.erase("parcels")
	Bike.box()["built"] = true
	var was := Bike.own().duplicate()
	Bike.own().erase("gb_basket")
	if can(): bad.call("he hasn't got a basket")
	Bike.own()["gb_basket"] = "wire"
	for i in LIST.size() + 1:
		var q: Array = LIST[i % LIST.size()]
		var a: Array = Shops.info(q[0]).hours
		var b: Array = Shops.info(q[1]).hours
		var h := maxf(a[0], b[0]) + 0.1
		if h + 0.5 > minf(a[1], b[1]): bad.call("%s and %s are never open at the same time" % [q[0], q[1]])
		for l: Array in [q[5], q[6]]: for w: Array in l: if w[0] not in ["Norb", _who(q[0 if l == q[5] else 1])]: bad.call("%s isn't there to say that" % w[0])
		g.set_hour(h, true)
		G.hour = h
		box().erase("day")
		box().erase("next")
		if not can() or _pick() != i % LIST.size(): bad.call("number %d isn't offered at %.1f" % [i, h])
		offer(g, i % LIST.size())
		if can() != true or todo().at == "" or has_it(): bad.call("it isn't on the list")
		for k in 2:
			var to: String = q[k]
			var door := "sh_%s_door" % to
			if not p.things.has(door): bad.call("no way in to " + to); break
			if _place(p, to).find(", on ") < 0: bad.call("%s isn't on any street" % to)
			Sides.nip(g, p.things[door].at)
			var who := "@" + _who(to)
			if not p.folk.has(_who(to)): bad.call("%s isn't in" % who); continue
			if not wants(who): bad.call("%s has nothing for him" % who)
			if k == 1 and i % 2 == 0: for n in 2: bump(g)
			var had := Purse.cash()
			await s.use(who)
			if k == 0 and (not has_it() or carried() == "" or g.errand.is_empty()): bad.call("he hasn't got it")
			if k == 1 and (Purse.cash() - had < PAY - 1 or Purse.cash() - had > PAY + 6 or not job().is_empty()): bad.call("he was paid $%d" % (Purse.cash() - had))
	if num("n") != LIST.size() + 1 or not medal("pc_all"): bad.call("he's only done %d" % num("n"))
	box().erase("next")
	if can(): bad.call("two in a day")
	Bike.own()["gb_basket"] = "crate"
	if num("today") != 1 or not Gearbox.of("gb_basket").is_empty() and _pick() >= 0 and not can(): bad.call("only one in the crate")
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("parcels")
	Bike.box()["own"] = was
	print("ROBOT signed for")
