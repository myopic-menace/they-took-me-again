class_name Disguise
extends RefCounted
## Outfits that fool people. He wears one whole set at a time, over nothing of his own, and gear works under it. In the right one, the
## people it's right for take him for one of them, until he gives himself away: running, sneaking, explaining, standing about, going
## through things in front of them, or a wrong answer. That fills a bar of its own, "doubt", and looking busy empties it. When it's full
## he's found out: it does nothing there till he's been away for a while, and he has a few seconds to walk off before anybody grabs him.
##
## Disguise.fits(place, who)   he's in the right thing, and nobody there's seen through it. For any mission with more than one way in
## Disguise.nosy(g)            he's going through something. True if somebody saw
## Disguise.busy(g, much)      he's looked busy
## Disguise.takeable()         what could be held on to for a while (Disguise.hold)
##
## The missions built around one are Sides' (sd_*.gd), each with a JOB, on top of undercover.gd. New clothes go in WEAR, WHAT, FOOLS and MOM.
## Extras.box("disguise"): own {id: 1}, on (what he's wearing), out {place: when}, held {id: 1}, met {who_id: 1}, taught

## What each one looks like, over Cast.NORB. An empty string takes something off.
const WEAR := {
	"hv": {"coat": "", "print": "", "top": "4a6a8a", "legs": "3a4458", "shorts": false, "sandals": "", "socks": "", "shoes": "8a5a30", "vest": "f07a28", "strips": "f0f0d8", "hat": "hardhat", "hat_c": "f4f0e4", "holds": "clipboard"},
	"st": {"coat": "", "print": "", "top": "f0ece0", "legs": "3a3a44", "shorts": false, "bib": "3a7a4a", "hat": "papercap"},
	"dl": {"coat": "", "print": "", "top": "a07040", "legs": "a07040", "hat": "cap", "hat_c": "7a4e28", "sandals": "", "shoes": "2a2220", "holds": "parcel", "badge": true},
	"tr": {"coat": "", "print": "", "top": "e0584a", "pat": 4, "legs": "d8c8a0", "camera": true, "hat": "bucket", "hat_c": "f0e8d0"},
	"gu": {"coat": "", "print": "", "top": "4a6498", "legs": "2c3450", "shorts": false, "sandals": "", "socks": "", "shoes": "1a1a1e", "tie": "14161e", "badge": true, "hat": "cap", "hat_c": "2c3c68", "holds": "flashlight"},
	"sc": {"coat": "f4f4f0", "print": "", "top": "4aa8a0", "legs": "4aa8a0", "shorts": false, "steth": true, "hat": ""},
	"bw": {"coat": "", "print": "", "top": "f4f0e0", "legs": "f4f0e0", "shorts": false, "sandals": "", "socks": "", "shoes": "e8e0c8", "gloves": "d8b060", "hat": "veil"},
	"tx": {"coat": "1a1a22", "print": "", "top": "f8f6f0", "legs": "1a1a22", "shorts": false, "sandals": "", "socks": "", "shoes": "101014", "bow": "14141a", "hat": "tophat"},
}


static func dressed(l: Dictionary, id: String) -> Dictionary:
	var w: Dictionary = WEAR[id]
	for k: String in w:
		if w[k] is String and w[k] == "" and k != "hat": l.erase(k)
		else: l[k] = w[k]
	l.outfit = id
	return l


## What it's called, what he says about it, and where it comes from: [name, his words, a hint if he hasn't got it].
const WHAT := {
	"hv": ["The orange vest", "It's a vest, a hard hat and a clipboard. I could walk into the White House. I'd be asked to look at a pipe.", "Somewhere they're always digging."],
	"st": ["The apron", "It's got two pockets and a paper hat. I've been asked where the rice is four times. I KNEW.", "Somewhere with a register."],
	"dl": ["The brown shorts", "It comes with a parcel. You can't go anywhere without the parcel. The parcel does all the talking.", "Somewhere with a lot of stamps."],
	"tr": ["The vacation shirt", "There's a pineapple on it. Nobody's ever been afraid of a man with a pineapple on him.", "Somebody who's only visiting."],
	"gu": ["The night guard's uniform", "It's got a badge that says \"BADGE\". Nobody reads it. That's all right. It isn't very good.", "Somewhere that sells old uniforms."],
	"sc": ["The doctor's coat", "I've got the coat, and I've got the thing for listening. I don't have the bill. That's how you'd know.", "Somebody who's listened to a lot of cats."],
	"bw": ["The bee suit", "Everybody takes four steps back. EVERYBODY. I should've had one of these in high school.", "Somebody who's never been stung twice."],
	"tx": ["Black tie", "I look like the man at the end of the movie who turns out to own the building.", "Somebody with pins in their mouth."]}
## Who takes him for one of them, and where. "*" is everybody there. Each mission's own place is in its JOB (undercover.gd).
const FOOLS := {"gu": {"museum": ["Night Guard Phil", "Night Guard Bill"]}}
## Nowhere he'd get to change, and nobody there who'd know what it was.
const NOT_HERE := ["ship", "home", "quest", "zib", "moon", "audit", "dream", "noir", "sim", "lint", "noel", "noelbase", "noelroof", "lanes89"]
const KEEPS := ["disguise"]

const CALM := 0.35 # how much of the bar looking busy takes off
const SEEN := 0.3 # and how much going through things in front of somebody puts on
const WRONG := 0.38
const AWAY := 60.0 # seconds till they've forgotten his face
const HEAD_START := 6.0 # to walk off in
## How fast each thing fills the bar, in bars a second, and what they say to it. Slower than a guard who's caught somebody creeping about.
const RATE := {"run": 0.30, "sneak": 0.36, "explain": 0.42, "idle": 0.07}
const WHY := {
	"run": ["Where's the fire?", "No running. It's on the sign.", "What's he running for? We're paid by the hour."],
	"sneak": ["Is he all right? Why's he walking like that?", "Have you got a stone in your shoe?", "You can use your whole foot in here."],
	"explain": ["He knows a lot, for his first day.", "Did anybody ask him?", "...Who IS this guy?"],
	"idle": ["You waiting for something?", "Haven't you got anything to do?", "Is he on break? He was just on break."],
	"nosy": ["Is that yours?", "Did you lose something in there?", "What are you looking for?"],
	"wrong": ["Huh.", "...That's not how we do it."]}
const FOUND := ["Hang on. Who IS that?", "Wait a minute. You don't work here.", "I've never seen that man before in my life."]
const TIPS := {"run": "He looks out of place when he runs.", "sneak": "He looks out of place when he sneaks.", "explain": "Nobody dressed like this explains things.", "idle": "Standing around gets noticed. Looking busy helps.", "nosy": "Somebody saw him going through things."}

## The ones that are in the game. The rest are only drawn: nothing that needs one of those turns up.
static var picked: Array = WEAR.keys()

static var doubt := 0.0 # how sure they're getting, 0 to 1
static var grace := 0.0
static var _where := ""
static var _still := 0.0
static var _hush := 0.0


# ================================================================ whose it is, and whether he's in it

static func box() -> Dictionary: return Extras.box("disguise")
static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]
static func has(id: String) -> bool: return box().get("own", {}).has(id)
static func owned() -> Array: return WEAR.keys().filter(has)
static func held(id: String) -> bool: return box().get("held", {}).has(id)
static func name_of(id: String) -> String: return WHAT[id][0]


## What he's got on this minute, or "". Off Earth, in a dream, or as somebody else, it stays in the bag.
static func wearing() -> String:
	var id := str(box().get("on", "")) if G.extra.has("disguise") else ""
	return "" if id == "" or G.hero != "Norb" or G.special != "" or Dreams.on != "" or G.place in NOT_HERE or not WEAR.has(id) or held(id) else id


## It's his.
static func give(g: Game, id: String, quiet := false) -> void:
	sub("own")[id] = 1
	if quiet: return
	Sound.play("win")
	g.ui.toast("New outfit: " + name_of(id), "Under Hats, in his coat. He can only change where nobody's looking.", Color("ffb070"))
	G.save()


static func hold(id: String, on: bool) -> void:
	if on: sub("held")[id] = 1
	else: sub("held").erase(id)
	if Game.me != null and Game.me.norb != null: _dress(Game.me)


## Never the one that what he's doing now needs.
static func takeable() -> Array: return owned().filter(func(id: String) -> bool: return not held(id) and id != Undercover.needed())


static func _dress(g: Game) -> void: g.dress("outfit", wearing())


static func put_on(g: Game, id: String) -> void:
	box()["on"] = id
	doubt = 0.0
	_dress(g)


## Somebody who'd see him do it: near enough, awake, and nothing in between. "" if there's nobody.
static func watched(g: Game) -> String:
	if g.place == null or g.norb == null or g.robot: return ""
	for who: String in g.place.folk:
		var p: Person = g.place.folk[who]
		if is_instance_valid(p) and p.visible and p.pose != "asleep" and p.position.distance_to(g.norb.position) < 9.0 and g.place.clear(g.norb.position, p.position): return who
	return ""


## From his coat. What he says about it.
static func change(g: Game, id: String) -> String:
	if held(id): return "They've still got it. I'll get it back."
	if G.place in NOT_HERE: return "Not here. It'd only confuse them."
	if not g.guards.is_empty(): return "Not in here. It'd be the first thing they noticed."
	var who := watched(g)
	if who != "": return Fresh.of(["Not with somebody looking. That's the whole POINT of it.", "%s can see me. I need a corner." % who, "Somebody's watching. I'll go around the side of something."])
	var on := str(box().get("on", "")) == id
	put_on(g, "" if on else id)
	Sound.play("item")
	return Fresh.of(["And I'm me again. Nobody saw. I hardly saw it myself.", "Back to the coat. It knew I'd be back."]) if on else WHAT[id][1]


# ================================================================ who it fools

static func fools(id: String, place: String, who: String) -> bool:
	var l: Array = FOOLS.get(id, {}).get(place, [])
	if l.is_empty():
		var j := Undercover.job_at(place)
		if not j.is_empty() and j.fit == id: return who not in j.get("never", [])
	return "*" in l or who in l


static func out_of(place: String) -> bool:
	var l: Dictionary = box().get("out", {})
	if not l.has(place): return false
	if G.place != place and (G.seconds - float(l[place]) > AWAY or float(l[place]) > G.seconds): l.erase(place)
	return l.has(place)


static func fits(place: String, who := "") -> bool:
	var id := wearing()
	return id != "" and fools(id, place, who) and not out_of(place)


## A guard has him in plain view, and he's in the right thing. They think nothing of it, till he does something. Asked for by Game._guards().
static func eyed(g: Game, q: Dictionary, dt: float) -> void:
	if grace > 0.0: return
	var why := ""
	if g.norb.pose == "lecture": why = "explain"
	elif g.norb.sneaking: why = "sneak"
	elif g.norb.speed > 3.2: why = "run"
	elif _still > 9.0: why = "idle"
	if why == "": return
	if why == "run" and Settings.level == 0: # it only gets him a word
		_remark(g, q.p, why)
		return
	doubt = minf(1.0, doubt + dt * RATE[why] * Settings.by(0.6, 1.0) * g.story.easier())
	_remark(g, q.p, why)


static func _remark(g: Game, p: Person, why: String) -> void:
	if _hush > 0.0 or g.robot: return
	_hush = 5.0
	Sound.play("alert", -6.0)
	g.ui.bark(p, Fresh.of(WHY[why]), Color("ffd890"), 2.4)
	if TIPS.has(why) and not sub("taught").has(why):
		sub("taught")[why] = 1
		g.ui.toast("Acting the part", TIPS[why], Color("ffb070"))


## Once a frame, from Game._guards(), after it's asked everybody. How full the bar is.
static func bar(g: Game, dt: float) -> float:
	if _where != G.place:
		_where = G.place
		doubt = 0.0
		grace = 0.0
	_hush -= dt
	grace = maxf(0.0, grace - dt)
	_still = 0.0 if g.norb.speed > 0.3 or g.tied() else _still + dt
	if g.guards.is_empty(): doubt = 0.0
	doubt = maxf(0.0, doubt - dt * 0.012)
	if doubt >= 1.0 and not g.tied() and not g.robot: found(g)
	return doubt


## Going through things. If somebody's looking, it counts against him, and he still gets his look.
static func nosy(g: Game) -> bool:
	if fits(G.place):
		var p := onlooker(g)
		if p != null:
			_remark(g, p, "nosy")
			doubt = minf(1.0, doubt + SEEN * Settings.by(0.6, 1.0))
			return true
	return false


## Whoever's got their eyes on him.
static func onlooker(g: Game, reach := 5.5) -> Person:
	for q: Dictionary in g.guards:
		if not is_instance_valid(q.p) or q.sleep > 0.0 or q.bored > 0.0: continue
		var to: Vector3 = g.norb.position - q.p.position
		if to.length() < reach and (absf(angle_difference(q.p.rotation.y, atan2(to.x, to.z))) < 0.75 or to.length() < 0.9) and g.place.clear(q.p.position, g.norb.position): return q.p
	return null


static func busy(much := CALM) -> void:
	doubt = maxf(0.0, doubt - much)
	_still = 0.0


static func wrong() -> void: doubt = minf(1.0, doubt + WRONG * Settings.by(0.6, 1.0))


## They've seen through it. A few seconds to walk off, and then it's as if he'd never had it on.
static func found(g: Game) -> void:
	doubt = 0.0
	grace = HEAD_START
	sub("out")[G.place] = G.seconds
	for q: Dictionary in g.guards: q.saw = 0.0
	Sound.play("caught", -4.0)
	var p := onlooker(g, 12.0)
	if p != null: g.ui.bark(p, Fresh.of(FOUND), Color("ff9a70"), 2.6)
	g.ui.toast("They're on to him", "Walk out, before anybody has a proper look. They'll have forgotten in a minute.", Color("ff9a70"))


# ================================================================ what people make of it

## Somebody he's never met, as they go by. It's who they take him for.
const HAIL := {
	"hv": ["Is the water off again?", "How much longer with that hole?", "I'll move my car! I'm moving it!", "You missed a bit. On Butter Street.", "Is it safe? Should I walk around?"],
	"st": ["Do you have these in a bigger size?", "Where's the rice?", "You're out of the good mustard.", "Is it true you throw away the bent cans?", "Excuse me. Do you work... oh. Of course you do."],
	"dl": ["Is that for me? No? All right.", "You leave it with the neighbor, and she reads it.", "Just throw it over the hedge.", "I've been in ALL DAY. You didn't knock.", "Is it fragile? It sounds fragile."],
	"tr": ["The statue's that way, hon.", "First time in Ohio?", "Do you want me to take one with you in it?", "You're standing in the good part.", "Try the pie. Tell them we sent you."],
	"gu": ["Evening, officer. Sort of.", "I'm just walking. Is that allowed?", "What are you guarding?", "Somebody should. Good for you.", "Everything all right? Should I have locked it?"],
	"sc": ["Doctor. It's my knee. It's always my knee.", "Is it bad? You can tell me.", "Say, while you're here.", "I've stopped eating salt. Just so you know.", "You look tired. You should see somebody."],
	"bw": ["Are they on you NOW?", "I'll just cross over.", "Don't make any sudden moves, Harold.", "How many have you got in there?", "Is he getting them, or bringing them?"],
	"tx": ["Who died?", "Ooh. Who got married?", "Is there something on tonight? Nobody said.", "The limo's around the corner, sir. I expect.", "Don't sit down in that. It's paid for by the hour."]}
## And somebody who's known him since he was four. Once for each, and it never fools her for a second.
const MOM := {
	"hv": [["Mom", "Oh, good. The gutter's coming off at the back."], ["Norb", "It's a DISGUISE, Mother."], ["Mom", "It's got a clipboard, sweetheart. Put it on the list."]],
	"st": [["Mom", "Well, look at you. Is it full time?"], ["Norb", "It's undercover."], ["Mom", "Do they do dental?"]],
	"dl": [["Mom", "Is that parcel for me?"], ["Norb", "There's nothing IN it. It's a prop."], ["Mom", "I'll take the box, hon. I've got Christmas to think of."]],
	"tr": [["Mom", "That was your uncle's shirt."], ["Norb", "Which uncle?"], ["Mom", "The one in the pictures, sweetie. Waving."]],
	"gu": [["Mom", "Will you be warm enough in that?"], ["Norb", "I'm GUARDING, Mother."], ["Mom", "You can guard with a scarf on."]],
	"sc": [["Mom", "Doctor. My son spends a lot of time in the basement."], ["Norb", "It's ME."], ["Mom", "I know, hon. I just wanted to hear what you'd say."]],
	"bw": [["Mom", "Take that off in the house. You'll have something in there."], ["Norb", "There's no BEES, Mother."], ["Mom", "I meant crumbs."]],
	"tx": [["Mom", "Stand still. Let me look."], ["Norb", "It's for a CASE."], ["Mom", "I'm sure it is. I'm getting the camera anyway."]]}


## For whoever goes by (lf_walk.gd).
static func hail() -> String:
	var id := wearing()
	return Fresh.of(HAIL[id]) if id != "" and randf() < 0.4 else ""


static func hello(s: Story, who: String) -> bool:
	var id := wearing()
	if id == "" or who != "Mom" or not s.cases_open() or sub("met").has(who + "_" + id): return false
	sub("met")[who + "_" + id] = 1
	s.g.face(s.g.place.folk[who], s.g.norb)
	await s._case_talk(MOM[id])
	return true


## Seen by a guard where nobody else has anything to say about it.
static func caught(s: Story) -> bool: return await Undercover.thrown_out(s)


static func tick(g: Game, dt: float) -> void: Undercover.step(g, dt)
