class_name SdDucks
extends RefCounted
## Six Ducks (Please Count). The county's coming to count the ducks in Pocket Park, and five of them are made of wood. For once there's a real
## cover-up, and Norb's in on it. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_ducks"): quack (who's doing it), asked (who he's tried), show (how well it went, 0 to 1), k (which line's next).

const SIDE := {"id": "sd_ducks", "n": 1.5, "title": "Six Ducks (Please Count)", "sticker": "eye",
	"lead": "There's a letter taped over the duck sign. The COUNTY's coming to count them. And the Park Keeper's gone the color of MILK.",
	"truth": "I've spent my life looking for the man behind the cover-up. He was up to his neck in a pond. He had a RING on."}
const KEEPER := "Park Keeper"
const HIM := "Inspector Crisp"
const NAMES := {HIM: "d8b878"}
const LOOKS := {HIM: {"skin": "e0b090", "hair": "6a5a48", "hair_style": "ring", "beard": "tache", "top": "e8e4d8", "coat": "4a5a50", "legs": "3a4440", "hat": "cap", "hat_c": "3e4e46", "badge": true, "glasses": "3a3a44", "tall": 1.1}}
const FACTS := ["A decoy's a wooden duck that tells the other ducks it's SAFE here. It's got one job, and it's PUBLIC RELATIONS.", "A duck can sleep with one eye open. The ones on the outside of the group do it. That's ME. I'm on the OUTSIDE of the group."]
const OUT := ", by the pond"
const SPOT := {"sign": Vector2(32.8, 28.8), "reeds": Vector2(30.3, 29.9), "in": Vector2(28.7, 27.1), "him": Vector2(32.0, 25.4), "keeper": Vector2(33.0, 27.0), "bush": Vector2(31.6, 30.8), "cap": Vector2(26.6, 26.4)}

## Who can quack. `can`: they'll come. `was`: how duck six sounded, to a man with a clipboard.
const QUACKS := {
	"Mom": {"can": true, "was": "Duck six: asked if I'd EATEN.", "says": [["Norb", "Mother. Can you quack?"], ["Mom", "Hungry, or cross?"], ["Norb", "There's KINDS?"], ["Mom", "QUACK. That's \"who's this, now?\""], ["Norb", "...Where did you LEARN that?"], ["Mom", "You wouldn't eat your lunch till the duck said so. You were three."],
		["Norb", "Pocket Park. Noon. Tell NOBODY."], ["Mom", "I'll bring sandwiches."]], "after": [["Mom", "Is he gone? Come out of there, hon. I've got a towel."], ["Norb", "You brought a TOWEL?"], ["Mom", "You said it was a secret, and it was by a pond."]]},
	"Wanda": {"can": true, "was": "Duck six: called me SUGAR.", "says": [["Norb", "Wanda. I need you to quack."], ["Wanda", "Is this for the kitchen, or for you?"], ["Norb", "It's for the COUNTY."], ["Wanda", "QUACK."], ["Norb", "A man at table four just DUCKED."], ["Wanda", "They always do. What time?"], ["Norb", "Noon. Pocket Park. Come as a BUSH."]],
		"after": [["Wanda", "That's my break over, sugar. How was I?"], ["Norb", "He wrote you DOWN."], ["Wanda", "Best review I've had all year."]]},
	"Some Kid": {"can": true, "was": "Duck six: rang like a BELL. Then it told me to go home.", "says": [["Norb", "Can you quack?"], ["Some Kid", "Is it a crime?"], ["Norb", "It's a very SMALL one."], ["Some Kid", "QUACK."], ["Norb", "That's UNCANNY."], ["Some Kid", "I do the school bell, too. Last week we all got out at ten past one."], ["Norb", "Pocket Park. At noon."], ["Some Kid", "I'll have to do the bell first."]],
		"after": [["Some Kid", "I got nervous, and I did the bell."], ["Norb", "He BELIEVED you. He wrote \"unusual range\"."], ["Some Kid", "Can I put that on my report card?"]]},
	"Sheriff Buckley": {"says": [["Norb", "Hypothetically, Sheriff. Can you quack?"], ["Sheriff Buckley", "Is this something I'd have to write down?"], ["Norb", "...Yes."], ["Sheriff Buckley", "Then no, I can't."], ["Sheriff Buckley", "(Quack.)"], ["Norb", "That was really GOOD."], ["Sheriff Buckley", "I don't know what you mean, son. Good luck at noon."]]},
	"Mrs. Hendershot": {"says": [["Norb", "Mrs. Hendershot. Can you do a duck?"], ["Mrs. Hendershot", "Hoo."], ["Norb", "That's an OWL."], ["Mrs. Hendershot", "Hoo-HOO."], ["Norb", "That's TWO owls."], ["Mrs. Hendershot", "It's the only bird I do, dear. I've had no complaints from the owls."]]},
}
const BE := ["Quack", "Be a REED", "Stare BACK at him"]
const IS := [
	[["Norb", "...Quack."], [HIM, "A baritone."], [HIM, "I've read about those."]],
	[["Norb", "(Swish.)"], [HIM, "It's swaying. It says \"swish\"."], [HIM, "That's not in the book. I'll have to START a book."]],
	[["Norb", "..."], [HIM, "It's looking right at me. It's got markings around the eyes. Like GLASSES."], [HIM, "It looks like it's about to CORRECT me."]],
]
const SIGN := ["\"DUCKS: SIX. AND ONE LARGE.\" I'm the large one. I'm OFFICIAL.", "I said good evening to number four. I waited. I'm not going to tell you what HAPPENED.",
	"The ring won't come off. It says \"IF FOUND, CALL THE COUNTY\". So at least somebody'd CALL.", "If I'm not here for the count in spring, I've MIGRATED. It's on the form."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func asked() -> Array:
	if not sub().get("asked") is Array: sub()["asked"] = []
	return sub()["asked"]
static func at(p: Place, k: String) -> Vector3: return Parks.at(p, "small", [SPOT[k].x, SPOT[k].y])
static func can(p: Place) -> bool: return p.key == "pudding" and Parks.has_(p, "small")


static func note() -> Dictionary:
	if has("quack"): return {"hint": "%s's on for noon. Get in the reeds at the duck pond, in Pocket Park." % sub().quack, "at": "sd_ducks_reeds"}
	if G.seconds - float(sub().get("t", 0.0)) > (60.0 if Settings.level == 0 else 150.0): return {"hint": "It's got to be somebody who can quack, and keep a SECRET. There's nothing Mom can't DO. I'll ask at HOME.", "at": "@Mom"}
	return {"hint": ["Find somebody who can quack, and keep a SECRET.", "Somebody ELSE must be able to quack.", "Nobody can quack. I haven't asked MOM. There's nothing Mom can't DO."][mini(asked().size(), 2)]}


static func got() -> Array:
	var l: Array = ["Under six ducks, it's a puddle. They send a man with a PLUG.", "One's real. That's Lambert. The other five are pine. Lambert doesn't know."]
	if "Sheriff Buckley" in asked(): l.append("The Sheriff can't quack. He was very clear. He can't do it really WELL.")
	if "Mrs. Hendershot" in asked(): l.append("Mrs. Hendershot does an owl.")
	if has("quack"): l.append("The quack: %s. Noon." % sub().quack)
	if has("show"): l.append("There's a seventh duck on the form. It's large.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	if Sides.at(SIDE.id) == Sides.WAITING and not p.things.has("sd_ducks_letter"):
		var q := at(p, "sign")
		p.put("sd_ducks_letter", q.x, q.z + 0.12, 0, {}, {"id": "sd_ducks_letter", "name": "A letter, on the duck sign", "reach": 1.6, "free": true})
	if Sides.on(SIDE.id) and has("quack") and not p.things.has("sd_ducks_reeds"):
		var q := at(p, "reeds")
		p.put("pk_reeds", q.x, q.z, 40, {}, {"id": "sd_ducks_reeds", "name": "The reeds", "reach": 1.7, "free": true})
	if Sides.at(SIDE.id) == Sides.DONE and not p.has_meta("sd_ducks_cap"):
		_new_sign(p)
		_cap(p, true, sub().get("k", 0) != 0)


static func _new_sign(p: Place) -> void:
	if p.has_meta("sd_ducks_sign"): return
	p.set_meta("sd_ducks_sign", true)
	var n := Kit.prop("sd_ducks_large")
	n.position = at(p, "sign") + Vector3(0, 0, 0.06)
	p.add_child(n)


static func _cap(p: Place, sat: bool, egg := false) -> void:
	if p.has_meta("sd_ducks_cap"): p.get_meta("sd_ducks_cap").queue_free()
	var n := Kit.prop("sd_ducks_cap", {"n": (2 if egg else 1) if sat else 0})
	n.position = at(p, "cap")
	n.rotation.y = 0.7
	p.add_child(n)
	p.set_meta("sd_ducks_cap", n)


## The ones on the pond, off parks.gd's list: five of wood, in order, and then the one that goes round.
static func ducks(p: Place) -> Array: return Parks._afloat.filter(func(q: Array) -> bool: return is_instance_valid(q[0]) and (q[1] as Vector3).distance_to(at(p, "cap")) < 9.0).map(func(q: Array) -> Node3D: return q[0])


static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	if Sides.at(SIDE.id) != Sides.DONE or g.place == null or not g.place.has_meta("sd_ducks_cap") or g.norb.position.distance_to(at(g.place, "cap")) > 25.0: return
	var l := ducks(g.place)
	if l.size() < 6: return
	(l[5] as Node3D).visible = false # she's in the hat
	_t += dt
	(l[3] as Node3D).rotation.x = sin(clampf(fposmod(_t, 47.0), 0.0, 1.0) * PI) * 0.6 # every so often, number four says hello


static func verb(id: String) -> String: return {"sd_ducks_letter": "Read it", "sd_ducks_reeds": "Get in"}.get(id, "")
static func wants(id: String) -> bool: return id == "sd_ducks_letter" or Sides.on(SIDE.id) and (id == "sd_ducks_reeds" or id == "@Mom" and not has("quack") and asked().size() > 1)


static func use(s: Story, id: String) -> bool:
	if id == "sd_ducks_letter": await _letter(s)
	elif id == "sd_ducks_reeds": await _noon(s)
	else: return false
	return true


static func first(s: Story, id: String) -> bool:
	if id == "pk_ducksign" and Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		if k == 0: # it's too good a thing to say all at once
			_cap(s.g.place, true, true)
			s.g.cam(at(s.g.place, "cap") + Vector3(0, 0.1, 0), 4.6)
			await s.g.talk([["Norb", "\"DUCKS: SIX. AND ONE LARGE.\" That's me. That's my first SIGN."], ["Norb", "Lambert won't get out of the hat. He's sitting on something."], ["Norb", "It's an EGG."], ["Norb", "..."], ["Norb", "That's EIGHT. I'm not telling the Park Keeper. He's only just started SLEEPING."]])
			s.g.cam_back()
		else: s.g.bark(SIGN[(k - 1) % SIGN.size()])
		return true
	if not Sides.on(SIDE.id) or has("quack") or not id.begins_with("@"): return false
	var who := id.substr(1)
	if not QUACKS.has(who) or who in asked(): return false
	await s.g.talk(QUACKS[who].says)
	asked().append(who)
	if QUACKS[who].has("can"):
		sub()["quack"] = who
		people(s.g.place)
		Sides.found(s.g, SIDE.id, "We've got a quack. Noon, in the reeds.")
	else: Sides.found(s.g, SIDE.id, "That's a no. It was a very GOOD no." if who == "Sheriff Buckley" else "That's an owl.")
	return true


# ================================================================ the scenes

## Whoever's out by the pond for this answers to their own name, and the one with the rake is out of the way.
static func _say(g: Game, lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		var n: Person = g.place.folk.get(l[0] + OUT)
		if n: n.talking = 0.3 + (l[1] as String).length() / 45.0
		await g.say(l[0], l[1])
		if n and is_instance_valid(n): n.talking = 0.0
	g.hush()
	g.loose()


static func _stand(p: Place, who: String, k: String, turn: float, pose := "stand") -> Person:
	var q := p.nearest_free(at(p, k))
	return p.person(who, q.x, q.z, turn, pose, who + OUT)


static func _rake(p: Place, seen: bool) -> void:
	if p.folk.has(KEEPER): p.folk[KEEPER].visible = seen


static func _letter(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([["Norb", "There's a letter, taped over the SIX."], ["Norb", "\"THE COUNTY WILL COUNT THE DUCKS. AT NOON. HAVE THEM READY.\""]])
	p.remove("sd_ducks_letter")
	Sound.play("rustle")
	_rake(p, false)
	var him := _stand(p, KEEPER, "keeper", 200)
	g.face(him, g.norb)
	g.face(g.norb, him)
	await _say(g, [[KEEPER, "Don't read it out LOUD! Lambert's right THERE!"], ["Norb", "Lambert's the real one?"], [KEEPER, "The other five are pine."], ["Norb", "I KNEW it. I've seen the grain. So why does it say SIX?"],
		[KEEPER, "Six ducks, and it's a Protected Wildfowl Area. Under six, it's a puddle. They send a man with a plug."], ["Norb", "He puts one IN?"], [KEEPER, "He takes one OUT."],
		["Norb", "How long have you been putting down six?"], [KEEPER, "Since 1998."], ["Norb", "On the RECORD."], [KEEPER, "In triplicate."], ["Norb", "..."], ["Norb", "That's a COVER-UP."], [KEEPER, "Are you going to turn me in?"],
		["Norb", "Turn you IN? I've been looking for one of these since high school. It's got FORMS. It's got a DUCK."], ["Norb", "...Can I be IN it?"],
		[KEEPER, "Can you keep still, up to the neck, in cold water?"], ["Norb", "I've TRAINED for it. I just didn't know what it was FOR."],
		[KEEPER, "I've got string. I can make them bob. What I haven't got is a quack. Lambert won't talk to strangers."], ["Norb", "Leave it with me. I know people who can keep a secret."], ["Norb", "...I know ONE. I'll ask around."]])
	p.drop(KEEPER + OUT)
	_rake(p, true)
	Sides.begin(g, SIDE.id)
	sub()["t"] = G.seconds
	g.loose()


static func _noon(s: Story) -> void:
	var g := s.g
	var p := g.place
	var who: String = sub().quack
	var i := await g.ask(["Get in the water, and wait for noon", "Not yet"])
	g.hush()
	if i == 1: return
	g.lock()
	await g.ui.fade(1.0, 0.6)
	g.set_hour(11.9, true)
	_rake(p, false)
	var was := g.norb.position
	_stand(p, KEEPER, "keeper", 250)
	_stand(p, who, "bush", 240, "cower")
	g.norb.position = at(p, "in") - Vector3(0, 1.32, 0)
	g.norb.turn(1.9, true)
	for m: MeshInstance3D in g.norb.find_children("*", "MeshInstance3D", true, false): m.material_overlay = null # or the rest of him shows through the water
	g.cam(at(p, "in") + Vector3(1.6, 0.3, -0.2), 7.4)
	Sound.play("splash")
	g.ui.fade(0.0, 0.8)
	await g.wait(0.9)
	await _say(g, [["Norb", "It's COLD. It's fine. It's what it COSTS."], [KEEPER, "Here's your strings. One. Two. Three. I'm just doing five."], ["Norb", "Four's already bobbing."], [KEEPER, "I haven't tied four yet."], ["Norb", "..."], [KEEPER, "That'll be the wind."], ["Norb", "There isn't any WIND."], [KEEPER, "Shh! He's HERE!"]])
	var him := _stand(p, HIM, "him", 250)
	g.face(p.folk[KEEPER + OUT], him)
	await _say(g, [[HIM, "Crisp. County. Wildfowl and Drains."], [KEEPER, "Seen many ducks, have you?"], [HIM, "I've read everything there is about them."], [KEEPER, "But have you SEEN one?"], [HIM, "I've read EVERYTHING there is."],
		["Norb", "(He's never seen a DUCK. We've got a CHANCE.)"], [HIM, "I'll take them one at a time. If one of them doesn't look alive, I've got the plug man in the car."]])
	var how := await g.play(Strings.new())
	if how <= 0.0:
		await _say(g, [["Norb", "(I've got a CRAMP. Tell him it's not noon yet. Tell him it's LUNCH.)"], [HIM, "I'll be in the car. With the plug man."]])
		await _out(g, was)
		g.loose()
		return
	sub()["show"] = how
	await _say(g, [[HIM, "Duck one: in good spirits. Duck two: the same. Duck three: a little stiff." if how > 0.6 else "Duck one: asleep. Duck two: asleep, or very religious. Duck three: a little stiff."], [KEEPER, "It's the damp."],
		[HIM, "Duck four: bowed. Lovely manners. Duck five: fine."], [who, "QUACK!"], [HIM, QUACKS[who].was], ["Norb", "(Six. SIX! We've DONE it!)"],
		[HIM, "And duck seven."], [KEEPER, "...Duck what?"], [HIM, "In the reeds. It's a big one. Dark, with a red band. It hasn't blinked since I got here."], ["Norb", "(Oh, no.)"], ["Norb", "(We practiced for UNDER. Nobody practiced for OVER.)"]])
	var j := await g.ask(BE)
	g.hush()
	sub()["be"] = j
	await _say(g, IS[j] + [[HIM, "It's a new one. It'll need a ring on its foot."], [KEEPER, "He BITES!"], [HIM, "So do I."]])
	Sound.play("splash")
	him.position = at(p, "in") + Vector3(0.95, -0.55, -0.5)
	g.face(him, g.norb)
	await g.wait(0.5)
	await _say(g, [["Norb", "(He's in the WATER. He wants a FOOT. I've got SHOES on.)"], ["Norb", "(I gave him a thumb.)"], [HIM, "It's very trusting."]])
	Sound.play("lock")
	await _say(g, [["Norb", "(It's a bit TIGHT.)"]])
	Sound.play("whoosh")
	him.wear(LOOKS[HIM].merged({"hat": ""}, true))
	_cap(p, false)
	g.cam((at(p, "in") + at(p, "cap")) * 0.5 + Vector3(0.6, 0.3, -0.2), 7.0)
	await g.wait(0.7)
	him.turn(atan2(at(p, "cap").x - him.position.x, at(p, "cap").z - him.position.z))
	await _say(g, [[HIM, "EIGHT!"], [KEEPER, "Eight?"], [HIM, "There's an eighth. It wasn't there a second ago. It's wearing a BADGE."], [HIM, "..."], [HIM, "That's a COUNTY badge. That's a senior one."], [HIM, "They've sent somebody to check on ME."],
		[KEEPER, "Sir, where's your hat?"], [HIM, "Not NOW. Stand up straight."]])
	him.pose = "hold"
	await _say(g, [["Norb", "(He's saluting his own HAT.)"], ["Norb", "(I want to tell him. I want to tell him so BADLY.)"]])
	Sound.play("splash", -8.0)
	_cap(p, true)
	var l := ducks(p)
	if l.size() > 5: l[5].visible = false
	await g.wait(0.6)
	await _say(g, [[KEEPER, "Lambert's got in it."], [HIM, "He's been PROMOTED."], [HIM, "I've got seven, and one from the office. It's all in order. It's the most in order I've ever SEEN."], [HIM, "I was never late, and I was never wet. Good day to you, SIR."]])
	await g.ui.fade(1.0, 0.5)
	p.drop(HIM + OUT)
	g.norb.position = p.nearest_free(at(p, "reeds") + Vector3(0.6, 0, 0.5))
	g.norb.show_through()
	g.norb.turn(0.6, true)
	var pal: Person = p.folk[who + OUT]
	pal.pose = "stand"
	g.face(pal, g.norb)
	g.face(p.folk[KEEPER + OUT], g.norb)
	g.cam(at(p, "reeds") + Vector3(1.4, 0.4, -0.6), 6.8)
	g.ui.fade(0.0, 0.6)
	await g.wait(0.6)
	await _say(g, QUACKS[who].after + [["Norb", "I've got a RING on. It says \"PROPERTY OF THE COUNTY. DUCK 7.\""], ["Norb", "I'm in the BOOK. I finally got in on a cover-up, and I'm not the man behind it."], ["Norb", "I'm the DUCK."],
		[KEEPER, "You'll have to be here every spring. For the count."], ["Norb", "What if I'm BUSY?"], [KEEPER, "Then you've migrated."]])
	await _say(g, [[KEEPER, "I'll reel in the strings. One. Two. Three. Five."], ["Norb", "And FOUR?"], [KEEPER, "I never did tie four. The string came up SHORT."], ["Norb", "Four BOWED. He wrote it DOWN. \"Lovely manners.\""], [KEEPER, "..."]])
	if l.size() > 5:
		g.cam(l[3].position + Vector3(0, 0.1, 0), 4.0)
		await g.wait(0.9)
		var tw := (l[3] as Node3D).create_tween()
		tw.tween_property(l[3], "rotation:x", 0.6, 0.35)
		tw.tween_property(l[3], "rotation:x", 0.0, 0.5)
		await g.wait(1.2)
	await _say(g, [["Norb", "..."], ["Norb", "I bowed BACK. I wasn't going to be the RUDE one."]])
	await _out(g, g.norb.position)
	_new_sign(p)
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 14, "From the county. It's a check. It's made out to \"DUCK 7\", for FEED.")


static func _out(g: Game, to: Vector3) -> void:
	var p := g.place
	await g.ui.fade(1.0, 0.4)
	for w: String in [KEEPER, HIM, sub().quack]: p.drop(w + OUT)
	_rake(p, true)
	g.norb.position = p.nearest_free(to)
	g.norb.show_through()
	g.cam_back()
	g.ui.fade(0.0, 0.5)


# ================================================================ five strings
class Strings extends Mini:
	## The inspector looks at one duck at a time, through binoculars, and it had better be doing something. When he's looking at the
	## hat in the reeds, nothing had better move.
	const HAT := 5
	const AT := [Vector2(120, 250), Vector2(268, 176), Vector2(400, 268), Vector2(536, 172), Vector2(664, 262), Vector2(782, 190)]
	const GOOD := ["It nodded. I nodded back.", "That one's got plans.", "Alert. Glossy. Very upright.", "It bowed. Well, now.", "It's looking at my shoes."]
	const STILL := ["That one's either dead, or thinking.", "Nothing. Is it on a break?", "It's very calm. It's TOO calm.", "Hm. I'll put \"shy\"."]
	const HATS := ["What's THAT? ...It's just standing there. Good.", "There's something in the reeds with a brim. It isn't moving."]
	const MOVED := "Did that REED just say something?"
	var pick := 0
	var list: Array = []
	var n := -1
	var left := 0.0 # till he looks at the next one
	var long := 1.0
	var done := false # this one's moved
	var good := 0
	var bob := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
	var look := Vector2(440, 60) # where the binoculars are
	var says := "One at a time, please."
	var slow := 1.0

	func rolls() -> Array: return ["left", "right"]
	func helped() -> void: slow = 1.5
	func begin() -> void:
		if Settings.easy: slow = 1.4
		var was := -1
		for i in 13:
			var k := HAT if i in [4, 9] else randi() % 5
			while k == was or k == 3 and i < 12 and randf() < 0.5: k = randi() % 5
			list.append(k if i < 12 else 3)
			was = k
		if list[11] == 3: list[11] = 1
		_next(2.2)

	func _next(secs: float) -> void:
		n += 1
		done = false
		long = secs * slow
		left = long

	func step(dt: float) -> void:
		for i in 6: bob[i] = maxf(0.0, bob[i] - dt * 2.4)
		if ended: return
		look = look.lerp(AT[list[n]], 1.0 - exp(-dt * 7.0))
		left -= dt
		if n == 12 and left < long * 0.45 and not done: # nobody's got hold of that one's string
			bob[3] = 1.0
			done = true
			good += 1
			says = "Lovely manners. That's the best of the lot."
			Sound.play("splash", -14.0)
		if left > 0.0: return
		var hat: bool = list[n] == HAT
		if hat and not done:
			good += 1
			says = HATS[0 if n < 6 else 1]
			Sound.play("good", -14.0)
		elif not hat and not done:
			says = STILL[n % STILL.size()]
			Sound.play("bonk", -10.0)
		if n >= 12:
			end(clampf(good / 13.0, 0.2, 1.0), 1.2)
			return
		_next([2.2, 1.9, 1.6][n / 5])

	func pull() -> void:
		if bob[pick] > 0.3: return
		if n == 12 and pick == 3: return # it isn't on a string
		bob[pick] = 1.0
		Sound.play("splash", -14.0)
		if done or look.distance_to(AT[list[n]]) > 70.0: return
		if list[n] == HAT:
			done = true
			says = MOVED
			Sound.play("bonk", -10.0)
		elif list[n] == pick:
			done = true
			good += 1
			says = GOOD[pick]
			Sound.play("good", -12.0)
			poof(area.position + AT[pick] - Vector2(0, 30), "", UI.GREEN, 6)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_left"): pick = posmod(pick - 1, 5)
		elif e.is_action_pressed("g_right"): pick = posmod(pick + 1, 5)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			var m := mouse_at(e) - area.position
			for i in 5: if m.distance_to(AT[i]) < 62.0 or absf(m.x - AT[i].x) < 50.0 and m.y > 330.0 and m.y < 420.0:
				pick = i
				pull()
		elif e.is_action_pressed("g_use"): pull()
		else: return
		get_viewport().set_input_as_handled()

	func _duck(c: Vector2, up: float, i: int) -> void:
		var wood := Color("b08a5c")
		var tip := up * 13.0
		draw_circle(c + Vector2(0, 12), 38, Color(1, 1, 1, 0.07 + up * 0.14))
		draw_colored_polygon(PackedVector2Array([c + Vector2(-40, -8), c + Vector2(-24, 8), c + Vector2(16, 10), c + Vector2(32, -4), c + Vector2(18, -12), c + Vector2(-20, -9)]), wood)
		for k in 3: draw_line(c + Vector2(-20 + k * 4, -3 + k * 4), c + Vector2(20 - k * 5, -4 + k * 4), wood.darkened(0.25), 1.5)
		var h := c + Vector2(26 + tip * 0.5, -30 + tip)
		draw_line(c + Vector2(20, -6), h, Color("3a6a4a"), 13)
		draw_circle(h, 13, Color("3a6a4a"))
		draw_rect(Rect2(h + Vector2(10, -2), Vector2(16, 6)), Color("d8a040"))
		draw_circle(h + Vector2(4, -4), 2.5, Color("1c1818"))
		text(c + Vector2(-12, 34), str(i + 1), 18, Color("dfeaec"), Kit.bold)

	func _draw() -> void:
		frame("LOOK ALIVE", "%s: which string. %s: pull it. When he looks at the hat, DON'T" % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		draw_rect(Rect2(a + Vector2(24, 92), Vector2(832, 250)), Color("4d7a8a"))
		for i in 7: draw_line(a + Vector2(60 + i * 112, 120 + (i % 3) * 78), a + Vector2(116 + i * 112, 120 + (i % 3) * 78), Color(1, 1, 1, 0.1), 2)
		for i in 5:
			var hand := a + Vector2(AT[i].x, 384)
			var end_: Vector2 = a + AT[i] + (Vector2(0, 8 + bob[i] * 6) if i != 3 else Vector2(-14, 128)) # it doesn't reach. Nobody says so
			if i == 3: draw_arc(end_ + Vector2(-9, 0), 9, 0, -PI * 1.4, 14, Color(0.9, 0.88, 0.8, 0.5), 2)
			draw_line(end_, hand, Color("e8e0c8") if i == pick else Color(0.9, 0.88, 0.8, 0.35), 3.0 if i == pick else 1.5)
			draw_circle(hand, 15, UI.AMBER if i == pick else Color("4a4438"))
			middle(hand + Vector2(0, 7), str(i + 1), 18, Color("1c1814") if i == pick else Color("e8e0c8"), Kit.bold)
			_duck(a + AT[i], bob[i], i)
		var h: Vector2 = a + AT[HAT] # and him
		draw_colored_polygon(PackedVector2Array([h + Vector2(-22, 0), h + Vector2(-16, -26), h + Vector2(16, -26), h + Vector2(22, 0)]), Color("2a2830"))
		draw_rect(Rect2(h + Vector2(-21, -8), Vector2(42, 8)), Color("a83a34"))
		draw_rect(Rect2(h + Vector2(-38, 0), Vector2(76, 7)), Color("2a2830"))
		for x: float in [-11.0, 11.0]:
			draw_circle(h + Vector2(x, 15), 9, Color("e8e4d8"))
			draw_circle(h + Vector2(x, 15), 3, Color("1c1818"))
		for i in 7: draw_line(h + Vector2(-44 + i * 15, 44), h + Vector2(-48 + i * 16, -14 - (i * 7) % 20), Color("6a8a4a"), 4)
		for x: float in [-34.0, 34.0]: draw_arc(a + look + Vector2(x, -4), 56, 0, TAU, 40, Color("14181a"), 9)
		var ring := UI.GREEN if done == (list[n] != HAT) else UI.AMBER if list[n] != HAT else Color("e0604a")
		draw_arc(a + look + Vector2(0, -4), 98, -PI / 2, -PI / 2 + TAU * clampf(left / long, 0.0, 1.0), 48, ring, 5)
		draw_rect(Rect2(a + Vector2(24, 418), Vector2(832, 60)), Color("1c1f20"))
		text(a + Vector2(44, 456), "Crisp", 20, Color("d8b878"), Kit.bold)
		text(a + Vector2(116, 456), says, fit(Kit.hand, says, 27, 720), UI.TEXT, Kit.hand)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ducks_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_ducks_letter":
			m.box(Vector3(0.08, 1.1, 0.0), Vector3(0.44, 0.56, 0.012), Color("f4f0e4"))
			m.box(Vector3(0.08, 1.39, 0.008), Vector3(0.2, 0.06, 0.012), Color("d8c88a"))
			for i in 4: m.box(Vector3(0.06, 1.24 - i * 0.09, 0.008), Vector3(0.3 - (i % 2) * 0.08, 0.022, 0.006), Color("4a4a50"))
		"sd_ducks_large": # nailed on, over the bottom line
			m.box(Vector3(0, 0.86, 0), Vector3(1.24, 0.3, 0.03), Color("e8dcc0"), 1)
			m.say(Vector3(0, 0.86, 0.022), Vector3.ZERO, "AND ONE LARGE", 0.15, Color("3a3028"))
		"sd_ducks_cap": # upside down, with a badge on, and whoever's in it
			var c := Color("3e4e46")
			m.cyl(Vector3(0, 0.0, 0), 0.24, 0.29, 0.14, c, 0, 0, 14).cyl(Vector3(0, 0.05, 0), 0.25, 0.25, 0.1, Color("8a7a5a"), 0, 0, 12)
			m.box(Vector3(0, 0.1, 0.3), Vector3(0.34, 0.03, 0.2), Color("22282a"))
			m.ball(Vector3(0.0, 0.07, 0.29), Vector3(0.05, 0.05, 0.02), Color("e8c050"), 0, 0.3, 5, 8)
			if int(o.get("n", 0)) > 0:
				var w := Color("f4efe2")
				m.ball(Vector3(0, 0.2, 0), Vector3(0.14, 0.1, 0.19), w, 0, 0, 7, 10).bar(Vector3(0, 0.22, 0.11), Vector3(0, 0.38, 0.14), 0.045, w, 0, 0, 7).ball(Vector3(0, 0.4, 0.15), Vector3(0.06, 0.057, 0.068), w, 0, 0, 5, 8)
				m.box(Vector3(0, 0.39, 0.235), Vector3(0.05, 0.02, 0.08), Color("e0a040"))
				for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.047, 0.42, 0.18), Vector3(0.011, 0.013, 0.011), Color("1c1818"), 0, 0, 4, 5)
				if int(o.n) == 2: m.ball(Vector3(0.17, 0.14, -0.06), Vector3(0.05, 0.06, 0.05), Color("cfe0d8"), 0, 0, 6, 8)
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: six ducks, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 10.0
	g.set_hour(10.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no pond")
		print("ROBOT the ducks have to wait for the park")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_ducks_letter.at)).is_empty(): bad.call("he can't get to the letter")
	g.norb.position = p.nearest_free(p.things.sd_ducks_letter.at)
	for i in 5: await g.get_tree().process_frame
	if ducks(p).size() != 6: bad.call("there's %d on the pond" % ducks(p).size())
	await s.use("sd_ducks_letter")
	if not Sides.on(SIDE.id) or p.things.has("sd_ducks_letter"): bad.call("it doesn't begin")
	G.follow = SIDE.id
	if note().hint == "" or p.things.has("sd_ducks_reeds"): bad.call("he's in the water already")
	for w: String in ["Sheriff Buckley", "Mrs. Hendershot"]: await s.use("@" + w)
	if has("quack") or asked().size() != 2: bad.call("somebody quacked who doesn't")
	await s.use("@Mom")
	if sub().get("quack") != "Mom" or not p.things.has("sd_ducks_reeds"): bad.call("Mom can't quack")
	if p.nearest_free(p.things.sd_ducks_reeds.at).distance_to(p.things.sd_ducks_reeds.at) > 1.6: bad.call("he can't reach the reeds")
	for i in 30:
		if Sides.at(SIDE.id) == Sides.DONE: break
		await s.use("sd_ducks_reeds")
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	if p.folk.keys().any(func(k: String) -> bool: return k.ends_with(OUT)): bad.call("somebody's still there")
	if g.norb.position.y < -0.1: bad.call("he's still in the pond")
	for i in SIGN.size() + 2: await s.use("pk_ducksign")
	var m := Strings.new() # every look can be met, and the hat's left alone
	m.size = Vector2(1280, 800)
	m.begin()
	var steps := 0
	while not (m.n == 12 and m.done) and steps < 5000:
		m.step(0.02)
		steps += 1
		if m.n == 12 or m.list[m.n] == Strings.HAT: continue
		m.pick = m.list[m.n]
		m.pull()
	if m.good != 13: bad.call("%d of 13 can be done" % m.good)
	m.free()
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT seven, and one from the office")
	G.extra.erase("sides")
