class_name SdDog
extends RefCounted
## The Dog Knows The Way. There's a dog out on his own, holding his own leash. He's got a route, and he keeps to it, to the minute. Norb follows
## him, and works out whose walk it is. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_dog"): leg (the stop he's at, or on his way to), there (he's got to it), knows (whose walk it is), k,
## holds (the dog's handed him the leash).

const SIDE := {"id": "sd_dog", "n": 6.2, "title": "The Dog Knows The Way", "sticker": "eye",
	"lead": "There's a dog out for a walk with NOBODY. He's holding the leash HIMSELF. He looked at his wrist. He doesn't have a WRIST.",
	"truth": "I thought there was nobody on the other end of that leash. It was just a very long LEASH."}
const HIM := "Harlan"
const DOG := "Colonel"
const NAMES := {HIM: "a8c8a0"}
const LOOKS := {HIM: {"skin": "d8b090", "hair": "e8e8e4", "hair_style": "short", "beard": "full", "top": "6a7a4a", "pat": 16, "legs": "4a4a50", "glasses": "3a3a44", "tall": 1.05}}
const FACTS := ["A dog can tell what time it is by how much you've faded. That's not a COMPLIMENT.", "A dog's nose print is as good as a fingerprint. Nobody's keeping a file. ...I'm not keeping a file."]
## Where he stops. The last one's under a window.
const STOPS := [[213.4, 37.0, "outside the pet shop, on Maple Street"], [195.0, 62.2, "outside the butcher's, on Gravy Boulevard"], [259.0, 92.9, "outside the fire house"], [271.4, 119.6, "by the bench at the bus station"], [256.6, 117.0, "under the window at Golden Hours"]]
const PACE := 2.7
const SAYS := [
	[],
	[["Bruno", "Ten after ten! You could set a watch by him!"], ["Norb", "Is he a regular?"], ["Bruno", "Fourteen years. One bone. He used to bring a fella. Now he brings himself."], ["Norb", "WHICH fella?"], ["Bruno", "Quiet fella. Had a hat on. I never got a name. The dog did all the talking."], ["Norb", "And who pays?"], ["Bruno", "There's a quarter in his collar. Every morning. I don't know who puts it there. I read three mysteries a week, chief, and I don't KNOW."], ["Norb", "A quarter. In the collar. That's a DEAD DROP. With a live DOG."]],
	[["Norb", "It's the fire hydrant. In front of the FIRE HOUSE. He's looking at it."], ["Norb", "He's looking at the firemen."], ["Norb", "He nodded. And he walked AROUND it."], ["Norb", "He looked both ways, and then he looked at ME. Somebody TRAINED him."]],
	[["Norb", "He's not getting up on the bench. He's sitting NEXT to it. Right at the one end."], ["Norb", "He's looking at the seat. There's nobody IN it."], ["Norb", "I sat down in it, to see. He got up, and he looked at me, and he moved over. He was very nice about it."], ["Norb", "It isn't MY seat."]],
	[],
]
const ON_THE_WAY := ["He looked back. He's checking that I'm KEEPING UP.", "He stopped at the curb. He looked both ways. He looked at ME till I did it.", "I said, \"Who do you work for?\" He's not a talker. GOOD."]
const HANDS := [["Norb", "He's put the leash down. He's put it down on my SHOE."], ["Norb", "He's looking at me. He's looking at the leash."], ["Norb", "No. I'm TAILING you. You can't just..."], ["Norb", "...I've got the leash."]]
const HELD := ["He gave it a little tug. I said SORRY.", "A lady went by. She said, \"Aren't you being GOOD?\" She was looking at ME.", "I stopped to read a license plate. He waited. Then he COUGHED."]
const WHOSE := ["A SPY'S. He's making the rounds.", "HIS. He just likes it.", "Somebody's who can't come."]
const AS := ["Family", "A visitor", "His doctor"]
const BOOK := [
	[["Norb", "\"NAME: COLONEL. RELATIONSHIP: FAMILY.\""], [HIM, "That's right. That's just what he is."], ["Norb", "He's signed it. It's a bit SMUDGED. So's everybody's."]],
	[["Norb", "\"NAME: COLONEL. RELATIONSHIP: VISITOR. TIME IN: TEN THIRTY.\""], [HIM, "He'll be on time. You can put that."], ["Norb", "He's signed it. He's got a better signature than ME."]],
	[["Norb", "\"NAME: DR. COLONEL.\""], [HIM, "He did do six weeks of school."], ["Norb", "That's more than some of them. He's signed it. You can't READ it. So that's going to hold up."]],
]
const AFTER := [
	[[HIM, "We did the whole route on Saturday. It took us till Sunday."], ["Norb", "Did you get to the butcher?"], [HIM, "He came out to meet us. He'd shut the shop."]],
	[["Norb", "Does he like it in here?"], [HIM, "He's got four laps. He only had the one, before."], [HIM, "Alma's been giving him her sandwich. He's playing her."]],
	[[HIM, "He still goes off on his own, now and then. I don't ask."], ["Norb", "Do you want me to tail him?"], [HIM, "I'd say he'd want his privacy."]],
]
const PATS := ["He's a very serious dog. He gave me one wag. I felt like I'd been PROMOTED.", "He's got a quarter in his collar. I didn't touch it. It's OPERATIONAL.", "He leaned on me. He's heavy. It's like being TRUSTED by a sofa."]

static var _way: PackedVector3Array = []
static var _at := 0
static var _sat := 0.0
static var _t := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func leg() -> int: return int(sub().get("leg", 0))
static func stop(p: Place, i: int) -> Vector3: return p.nearest_free(Vector3(STOPS[i][0], 0, STOPS[i][1]))
static func walking() -> bool: return Sides.on(SIDE.id) and leg() > 0 and not has("there")
static func home(p: Place) -> Vector2i: return p.get_meta("civic").old


static func can(p: Place) -> bool:
	if p.key != "pudding" or not p.has_meta("civic") or not p.get_meta("civic").has("old") or not p.get_meta("civic").has("bus") or not p.has_meta("shops") or not p.get_meta("shops").has("bu"): return false
	return STOPS.all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1])).distance_to(Vector3(q[0], 0, q[1])) < 2.0)


static func note() -> Dictionary:
	if has("knows"): return {"hint": "It's somebody in Golden Hours. Second window along. It's open 7 to 8.", "at": "@" + HIM if Game.me != null and Game.me.place.folk.has(HIM) else "cv_old_door5"}
	if walking(): return {"hint": "I'm being walked. I'll go where I'm TAKEN." if has("holds") else "Follow the dog. He waits, if I fall behind. He knows where he's going, and I DON'T.", "at": "sd_dog"}
	return {"hint": "He's stopped %s. See what he does there." % STOPS[leg()][2], "at": "sd_dog"}


static func got() -> Array:
	var l: Array = ["His name's Colonel. It's on the collar. He carries his own leash."]
	if leg() > 1 or leg() == 1 and has("seen"): l.append("The butcher: ten after ten. One bone. There's a quarter in his collar, and nobody knows who puts it there.")
	if leg() > 2 or leg() == 2 and has("seen"): l.append("The fire house: he's very polite to the hydrant.")
	if leg() > 3 or leg() == 3 and has("seen"): l.append("The bench: he sits at one end. He's leaving room for somebody.")
	if has("holds") and not has("knows"): l.append("I've got the leash. That doesn't mean I'm in CHARGE.")
	if has("knows"): l.append("Golden Hours: he sits under the window till somebody waves.")
	return l


# ================================================================ the dog

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.has_meta("civic") or not p.get_meta("civic").has("old"): return
	var c := home(p)
	if not p.folk.has(HIM) and Sides.at(SIDE.id) >= Sides.ON: p.person(HIM, c.x + 8.6, c.y + 8.0, 0, "sit")
	if not p.has_meta("sd_bench"):
		p.set_meta("sd_bench", true)
		p.put("bench", STOPS[3][0] + 1.5, STOPS[3][1] - 0.5, 0)
		p.put("chair", c.x + 8.6, c.y + 8.0, 0)
	if not p.things.has("sd_dog"):
		var n := Kit.prop("sd_dog", {"leash": 0 if Sides.at(SIDE.id) == Sides.DONE or has("holds") else 1})
		n.position = Vector3(c.x + 9.9, 0, c.y + 8.0) if Sides.at(SIDE.id) == Sides.DONE else stop(p, leg() if has("there") or leg() == 0 else leg() - 1)
		n.rotation.y = PI
		p.add_child(n)
		p.add_thing("sd_dog", n, "A dog" if Sides.at(SIDE.id) == Sides.WAITING else DOG, "", 1.4)
		_way = []


## He walks when Norb's near enough to be following, and he waits when he isn't.
static func tick(g: Game, dt: float) -> void:
	if has("holds") and Sides.on(SIDE.id) and g.place != null and g.place.things.has("sd_dog"): _lead(g, g.place.things.sd_dog.node)
	if not walking() or g.place == null or not g.place.things.has("sd_dog") or g.busy > 0: return
	var p := g.place
	var n: Node3D = p.things.sd_dog.node
	var far := (g.norb.position - n.position).length()
	if _way.is_empty():
		_way = p.path(p.nearest_free(n.position), stop(p, leg()))
		_at = 0
		if _way.is_empty(): _way = PackedVector3Array([stop(p, leg())])
	_t += dt
	if far > 10.0 and _sat <= 0.0: _sat = 1.0
	if _sat > 0.0:
		if far < 5.0: _sat = 0.0
		n.position.y = 0.0
		n.rotation.y = lerp_angle(n.rotation.y, atan2(g.norb.position.x - n.position.x, g.norb.position.z - n.position.z), 1.0 - exp(-dt * 6.0)) # he looks back
		return
	var to := _way[mini(_at, _way.size() - 1)]
	var d := (to - n.position) * Vector3(1, 0, 1)
	if d.length() < 0.3:
		_at += 1
		if _at >= _way.size():
			n.position.y = 0.0
			n.rotation.y = PI if leg() == 4 else 0.0
			p.things.sd_dog.at = n.position
			sub()["there"] = true
			sub().erase("seen")
			_way = []
			Sound.play("good", -14.0)
			G.save()
			return
	else:
		n.position += d.normalized() * minf(d.length(), PACE * dt)
		n.position.y = absf(sin(_t * 9.0)) * 0.06
		n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 10.0))
	p.things.sd_dog.at = Vector3(n.position.x, 0, n.position.z)


## The leash, from him to the dog, while they're both on their feet.
static func _lead(g: Game, n: Node3D) -> void:
	var p := g.place
	if not p.has_meta("sd_lead"):
		var bar := Kit.prop("sd_lead")
		p.add_child(bar)
		p.set_meta("sd_lead", bar)
	var l: Node3D = p.get_meta("sd_lead")
	var a := g.norb.position + Vector3(0, 0.85, 0)
	var b := n.position + Vector3(0, 0.5, 0)
	l.visible = a.distance_to(b) < 6.0 and a.distance_to(b) > 0.2
	if not l.visible: return
	l.look_at_from_position(a, b, Vector3.UP, true)
	l.scale = Vector3(1, 1, a.distance_to(b))


static func verb(id: String) -> String: return "" if id != "sd_dog" else "Pat" if Sides.at(SIDE.id) == Sides.DONE or walking() or has("knows") else "Look closer"
static func wants(id: String) -> bool: return id == "sd_dog" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("there") and not has("knows"))


static func use(s: Story, id: String) -> bool:
	if id == "sd_dog": await _look(s)
	elif id == "@" + HIM: await _him(s)
	else: return false
	return true


static func _look(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE or has("knows"):
		g.bark(Fresh.of(PATS))
		return
	if walking():
		g.bark(Fresh.of(HELD if has("holds") else ON_THE_WAY))
		return
	if Sides.at(SIDE.id) != Sides.ON:
		await g.talk([["Norb", "Hello. Who are you with?"], ["Norb", "You've got your own leash. You're HOLDING it. In your mouth."], ["Norb", "There's a tag. \"COLONEL. IF FOUND, HE ISN'T LOST.\""], ["Norb", "He's looking at the clock across the street. Now he's looking at ME."], ["Norb", "He's going to be LATE for something."]])
		Sides.begin(g, SIDE.id)
		if absf(G.hour - 10.0) > 0.3: # everybody on his way can tell the time by him
			g.lock()
			await g.talk([["Norb", "...He's sat down again. He won't go till it's TIME. Fine. I can WAIT."]])
			g.ui.fade(1.0, 0.5)
			await g.wait(0.7)
			g.set_hour(10.0, true)
			g.ui.fade(0.0, 0.7)
			await g.wait(0.8)
			await g.talk([["Norb", "Ten o'clock. He's UP."]])
			g.loose()
		_on(g)
		people(g.place)
		return
	var i := leg()
	if i < 4:
		await g.talk(SAYS[i] + (HANDS if i == 2 else []))
		if i == 2: sub()["holds"] = true
		Sides.found(g, SIDE.id, ["", "Ten after ten, at the butcher's. There's a quarter in his collar.", "He's polite to fire hydrants. Somebody taught him that.", "He's leaving room on the bench for somebody."][i])
		_on(g)
		return
	g.lock()
	await g.talk([["Norb", "He's stopped. He's sitting down. He's looking up at that window."], ["Norb", "A bone at ten after ten. Around the hydrant. Both ways at the curb. Four minutes on the bench, on the LEFT."], ["Norb", "A dog doesn't make that up. That's somebody's WALK. So whose?"]])
	for n in 6:
		var j := await g.ask(WHOSE)
		if g.robot and n > 0: j = 2
		g.hush()
		if j == 2: break
		await g.talk([["Norb", ["Then who's he REPORTING to? He's only got one quarter.", "Then why does he keep looking at the empty SEAT?"][j]]])
	await g.talk([["Norb", "There's a man, in the window. He's got a hat on. INDOORS. He's got a watch in his hand."], ["Norb", "He waved."], ["Norb", "...The dog stood up STRAIGHTER."]])
	sub()["knows"] = true
	g.loose()
	Sides.found(g, SIDE.id, "There's a man in the window at Golden Hours. He's timing it.")


static func _on(g: Game) -> void:
	if has("holds") and leg() == 2: # it isn't in his mouth any more
		var was: Vector3 = g.place.things.sd_dog.at
		g.place.remove("sd_dog")
		people(g.place)
		g.place.things.sd_dog.node.position = was
		g.place.things.sd_dog.at = was
	sub()["leg"] = leg() + 1
	sub().erase("there")
	_way = []
	_sat = 0.0
	G.save()


# ================================================================ Harlan

static func _him(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
		return
	if not has("knows"):
		await g.talk([[HIM, "Not in front of the window, son. I'm expecting somebody."]])
		return
	g.lock()
	await g.talk([["Norb", "Is that your dog?"], [HIM, "Colonel. How was he? I had him at ten twenty-nine. He's usually ten thirty."], ["Norb", "I think I made him hurry."], [HIM, "Did he do the bench?"], ["Norb", "Four minutes. On the left."], [HIM, "..."], [HIM, "That's my boy."]] + ([] if not has("holds") else [["Norb", "He gave me the LEASH. At the fire house. I didn't ask for it."], [HIM, "Did he, now? He doesn't do that for just anybody."], [HIM, "He did it to me, the first day. I'd thought I was the one getting a dog."]]) + [
		[HIM, "Fourteen years, we did that walk. Then the hip went. They don't take dogs in here, so he's with my sister, on Maple. First morning, he went to the door at ten, same as ever, and picked the leash up himself."], [HIM, "She called me up. She said, \"He's gone without you.\" I said, \"No. He hasn't.\""], ["Norb", "..."],
		["Norb", "And the quarter?"], [HIM, "I let it down on a string, when he goes by. That's the next day's. Don't tell the butcher. He's enjoying it."],
		["Norb", "Where does it say no dogs?"], [HIM, "On the door. \"NO PETS. VISITORS WELCOME. PLEASE SIGN THE BOOK.\""], ["Norb", "Well, he isn't a PET. He's got a schedule. He's got an ACCOUNT at the butcher's."], ["Norb", "He's a VISITOR. All he's got to do is sign the book. What'll I put him down as?"]])
	var i := await g.ask(AS)
	g.hush()
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	var p := g.place
	p.remove("sd_dog")
	if p.has_meta("sd_lead"): p.get_meta("sd_lead").visible = false
	var n := Kit.prop("sd_dog", {"leash": 0})
	var c := home(p)
	n.position = Vector3(c.x + 9.9, 0, c.y + 8.0)
	n.rotation.y = -PI / 2
	p.add_child(n)
	p.add_thing("sd_dog", n, DOG, "", 1.4)
	g.ui.fade(0.0, 0.7)
	Sound.play("stamp")
	await g.talk(BOOK[i] + [[HIM, "Hello, old man."], ["Norb", "I held out the leash. The dog took it off me, and he gave it to HIM." if has("holds") else "He's put the leash down. It's the first time he's let GO of it."], [HIM, "..."], [HIM, "He always did find his own way. I only went along for the company."], [HIM, "I can do as far as the bench, I think. If somebody'd carry the hat."], ["Norb", "I'm VERY good with hats."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 12, "Forty-eight quarters. He's got a whole jar of them, for the string.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_lead":
		m.size = Vector3.ZERO
		m.bar(Vector3.ZERO, Vector3(0, 0, 1), 0.022, Color("a83a34"), 0, 0, 5)
		return true
	if kind != "sd_dog": return false
	m.size = Vector3.ZERO
	ParkProps.dog(m, DOG, ["b48a56", "efe2cc", 1.35, 1.1, false, false])
	if int(o.get("leash", 0)) == 1:
		var c := Color("a83a34")
		var way := [Vector3(0.0, 0.7, 0.72), Vector3(0.13, 0.5, 0.7), Vector3(0.26, 0.2, 0.5), Vector3(0.3, 0.05, 0.1), Vector3(0.27, 0.03, -0.35)]
		for i in way.size() - 1: m.bar(way[i], way[i + 1], 0.028, c, 0, 0, 5)
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the dog, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3:
			for i in STOPS.size(): print("  stop ", STOPS[i], " free at ", stop(p, i))
			bad.call("somewhere he goes isn't on the map")
		print("ROBOT the dog has to wait for the town")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for i in STOPS.size(): if p.path(g.norb.position, stop(p, i)).is_empty(): bad.call("he can't walk to where it stops, " + STOPS[i][2])
	await s.use("sd_dog")
	if not Sides.on(SIDE.id) or not walking(): bad.call("it doesn't set off")
	for i in range(1, 5):
		var n: Node3D = p.things.sd_dog.node
		g.norb.position = n.position + Vector3(14, 0, 0) # he waits
		for k in 20: tick(g, 0.1)
		var was := n.position
		for k in 20: tick(g, 0.1)
		if was.distance_to(n.position) > 0.1: bad.call("he doesn't wait")
		await s.use("sd_dog")
		var steps := 0
		while walking() and steps < 1500:
			g.norb.position = n.position + Vector3(1, 0, 0)
			tick(g, 0.1)
			steps += 1
		if not has("there") or leg() != i or n.position.distance_to(stop(p, i)) > 1.0: return bad.call("he never gets to stop %d" % i)
		print("  stop %d, after %d seconds" % [i, steps / 10])
		if note().hint == "": bad.call("no hint")
		await s.use("sd_dog")
	if not has("knows"): bad.call("he doesn't know whose it is")
	if not has("holds") or not p.has_meta("sd_lead"): bad.call("he never got the leash")
	Sides.nip(g, p.spots.cv_old_in)
	if not p.folk.has(HIM): return bad.call("there's nobody at the window")
	await s.use("@" + HIM)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for i in AFTER.size() + 1: await s.use("@" + HIM)
	await s.use("sd_dog")
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT he knew the way")
	G.extra.erase("sides")
