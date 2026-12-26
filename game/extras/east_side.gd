class_name EastSide
extends RefCounted
## The East Side: the far end of Maple, Gravy, Biscuit, Custard, Noodle and Pickle Street, past Grater Lane.
##
## It's been at war since 1986. North of Biscuit Street it's flamingos, south of Custard Street it's gnomes, and in between is an
## empty lot with the biggest of each on it, looking at one another. Nobody's ever been hurt. A mower was, once.
##
## There's one thing to find, and nothing points at it. How it goes is in docs/spoilers/east-side-SPOILERS.md.
## The roads and the lots are streets.gd's. Everything here finds its own room between them, and with no streets there's none of it.
##
## Extras.box("east"): n_<id> (times used), w_<name> (talks had), heard {line: 1}, l (how far through what's heard at doors),
## beak, beard (the notes he's read), truce.

const HATS := [["ew_truce", "The Armistice", "It's half of one and half of the other. It's the only NEUTRAL hat in town.", "won"]]
const MEDALS := {"ew_peace": ["Peace In Our Time", "I know who's behind it. I'm not saying.", "Find out what goes on at night on the East Side."]}
const PINK := "Rosemary"
const RED := "Sheldon"
const NAMES := {"Rosemary": "f0a0b8", "Sheldon": "e89080", "Lady With A Cart": "b8d890", "Man With A Tape Measure": "e8d080", "Woman With A White Flag": "e8e8f0", "Man With A Flashlight": "a8b8d8"}
const LOOKS := {
	"Rosemary": {"skin": "ecc4a8", "hair": "f0ece8", "hair_style": "curlers", "dress": "e07a94", "coat": "e8a0b0", "glasses": "c84a6a", "belly": 0.3, "tall": 0.92},
	"Sheldon": {"skin": "d8a080", "hair": "e0dcd4", "beard": "full", "top": "4a6a94", "legs": "4a4438", "hat": "cap", "hat_c": "b83a30", "belly": 0.5, "hair_style": "waves", "tall": 0.94},
	"Lady With A Cart": {"skin": "a87050", "hair": "3a2a26", "hair_style": "bun", "top": "5a8a4a", "legs": "5a4a3a", "belly": 0.4, "jowl": 0.6, "tall": 0.96},
	"Man With A Tape Measure": {"skin": "e0b090", "hair": "a86e34", "hair_style": "short", "beard": "tache", "top": "d8c060", "legs": "4a5a6a", "glasses": "26242a", "tall": 1.06},
	"Woman With A White Flag": {"skin": "c89878", "hair": "8a4028", "hair_style": "updo", "dress": "8aa0b0", "coat": "c8c8c0", "tall": 0.97},
	"Man With A Flashlight": {"skin": "8a5c40", "hair": "2a2624", "hair_style": "short", "top": "3a4a5a", "coat": "2e3a4a", "legs": "2a2a30", "tall": 1.02}}

const IDS := ["ew_welcome", "ew_big", "ew_daisy", "ew_beak", "ew_beard", "ew_board", "ew_ward", "ew_gate", "ew_duck", "ew_poster", "ew_nest", "ew_bags", "ew_pinks", "ew_gnomes"]

## Who's out on it. "goes" is [which street, how far along it from the first lot, and which side: 0 north, 1 south].
const OUT := {
	"Lady With A Cart": {"speed": 0.8, "day": true, "with": "cart", "goes": [["g", 20, 1], ["b", 8, 0], ["b", 40, 1], ["c", 24, 0], ["c", 52, 1], ["n", 30, 0]]},
	"Man With A Tape Measure": {"speed": 0.9, "day": true, "with": "tape", "goes": [["n", 10, 0], ["n", 46, 1], ["p", 20, 0], ["p", 50, 0], ["c", 44, 1]]},
	"Woman With A White Flag": {"speed": 1.1, "day": true, "with": "flag", "goes": [["m", 12, 0], ["g", 38, 0], ["b", 28, 0], ["c", 10, 0], ["m", 44, 1]]},
	"Man With A Flashlight": {"speed": 0.7, "night": true, "with": "light", "goes": [["n", 8, 0], ["n", 34, 0], ["c", 40, 1], ["p", 26, 0]]},
}

const FACTS := [
	["@Rosemary", "The first lawn flamingos came in PAIRS, Rosemary. One standing up, one eating. So one of them was always on watch."],
	["@Sheldon", "Garden gnomes were invented to guard BURIED TREASURE, Sheldon. Nobody ever asks them how it's going."],
	["@Lady With A Cart", "The longest war in history was three hundred years. Nobody got shot. They forgot they were HAVING it."],
	["@Man With A Tape Measure", "A foot was some king's foot. So was everybody just waiting for him to take his SHOE off?"],
]

const TALKS := {
	"Rosemary": [
		[["Rosemary", "State your lawn."], ["Norb", "I've got a driveway."], ["Rosemary", "A neutral. We had one of those. He put out a duck."]],
		[["Norb", "How long's this been going on?"], ["Rosemary", "Since 1986."], ["Norb", "Who's winning?"], ["Rosemary", "The lady with the cart."]],
		[["Rosemary", "They advance at night. Never while you look."], ["Norb", "That's what I say about the moon."]],
		[["Rosemary", "A flamingo stands on one leg so the other one's ready."], ["Norb", "Ready for what?"], ["Rosemary", "Now you're getting it."]],
		[["Norb", "What do you know about him? The gnome man?"], ["Rosemary", "I have nothing to say about that man."], ["Rosemary", "He takes three marshmallows."], ["Norb", "..."], ["Rosemary", "We've got files."]],
		[["Rosemary", "Eyes front, dear. They can smell slouching."]]],
	"Sheldon": [
		[["Sheldon", "Hm."], ["Norb", "Is that a password?"], ["Sheldon", "It's a hum."]],
		[["Norb", "How many have you got?"], ["Sheldon", "Two hundred and six. And Humphrey."], ["Norb", "Who's Humphrey?"], ["Sheldon", "He's away."]],
		[["Sheldon", "A gnome holds ground. That's all he does."], ["Norb", "I do that. In a basement."], ["Sheldon", "You've got the build for it."]],
		[["Norb", "What do you know about her?"], ["Sheldon", "Nothing."], ["Sheldon", "She waters hers. Every morning. They're plastic."], ["Norb", "Why?"], ["Sheldon", "I expect it's so they don't feel left out."]],
		[["Norb", "If you could say one thing to her."], ["Sheldon", "..."], ["Sheldon", "I'd put out another gnome."]],
		[["Sheldon", "Hm."], ["Norb", "...Hm."], ["Sheldon", "Good talk."]]],
	"Lady With A Cart": [
		[["Lady With A Cart", "Pink's four dollars. Pointy's four dollars."], ["Norb", "Whose side are you on?"], ["Lady With A Cart", "The side with the four dollars."]],
		[["Norb", "You're selling to BOTH of them!"], ["Lady With A Cart", "I put three kids through college on this street."], ["Norb", "That's... that's the whole thing. That's how all of it works."]],
		[["Lady With A Cart", "Sold a paper beak, once. And a cotton beard. Same afternoon."], ["Norb", "Who to?"], ["Lady With A Cart", "One each. They both said it was for a nephew."]],
		[["Lady With A Cart", "I had a cease fire in '94. Worst Christmas of my life."]]],
	"Man With A Tape Measure": [
		[["Man With A Tape Measure", "Twelve and a quarter. Regulation's twelve."], ["Norb", "He's a gnome."], ["Man With A Tape Measure", "It's mostly the hat."]],
		[["Norb", "Which side are you on?"], ["Man With A Tape Measure", "Vertical."]],
		[["Man With A Tape Measure", "This one's moved four inches."], ["Norb", "I KNEW they moved."], ["Man With A Tape Measure", "Or the street has. I've written to the street."]],
		[["Man With A Tape Measure", "Stand up straight a second. ...No, that's fine. That's within limits."]]],
	"Woman With A White Flag": [
		[["Woman With A White Flag", "Don't shoot. I'm only getting milk."], ["Norb", "With what? They're ornaments."], ["Woman With A White Flag", "That's how it starts."]],
		[["Woman With A White Flag", "I had one pot of pansies. ONE. By Friday I'd been annexed."], ["Norb", "By who?"], ["Woman With A White Flag", "They're very well meaning. They water in shifts."]],
		[["Norb", "Does the flag work?"], ["Woman With A White Flag", "Six years. I've only been pecked one time."], ["Norb", "They're plastic."], ["Woman With A White Flag", "I tripped. But it was the timing."]],
		[["Woman With A White Flag", "It's a pillowcase. Don't tell either of them."]]],
	"Man With A Flashlight": [
		[["Man With A Flashlight", "Two hundred and four. Two hundred and five. ..."], ["Norb", "Who's missing?"], ["Man With A Flashlight", "Humphrey."]],
		[["Norb", "Where does he go?"], ["Man With A Flashlight", "Couldn't tell you. But somebody comes back over that lawn at three in the morning, and there's cocoa on the grass."], ["Norb", "COCOA?"], ["Man With A Flashlight", "Gnomes don't drink cocoa. I looked it up."]],
		[["Man With A Flashlight", "You can't see the daisy from here. That bothers me."]],
		[["Man With A Flashlight", "All quiet. That's when I worry."], ["Norb", "I've got a whole wall about that."]]],
}
const PASSING := {
	"Rosemary": ["Wings in, ladies.", "Steady. Hold the hedge.", "Nobody slouches on my lawn.", "Beaks front. BEAKS front.", "If you hear a clink, that's theirs. Ours are quiet."],
	"Sheldon": ["Hm.", "As you were.", "At ease.", "I've got my eye on number forty."],
	"Lady With A Cart": ["Beaks! Beards! Buckets!", "Pink's four dollars!", "Three for ten, and I never saw you.", "Slightly chipped! Very proud!", "I don't take sides! I take cash!"],
	"Man With A Tape Measure": ["Twelve. Twelve. Twelve and a half.", "Who moved this one?", "It's moved. It's moved a thumb.", "I only came out here to hang a gate."],
	"Woman With A White Flag": ["Coming through! No opinions!", "Just the milk!", "Eggs! I'm only here for EGGS!", "It's a pillowcase! It's all I had!"],
	"Man With A Flashlight": ["Who goes there? ...Evening.", "A hundred and nine. A hundred and ten.", "One of them blinked. I've written it down.", "Halt! ...Oh, it's a mailbox."],
}

## Said behind doors nobody's going to open, and what he makes of it.
const MURMUR := [
	["\"There's a gnome on the step.\" \"Is he one of ours?\"", "They've got a way of telling. I need to know the way of telling."],
	["\"Your sister's coming for lunch.\" \"She's a flamingo.\" \"She's family.\"", "It's split them right down the middle."],
	["\"I only went out for the paper. I came back with nine of them.\"", "That's RECRUITMENT."],
	["\"Don't mow by the fence. That's the front.\"", "And they say nobody respects a fence."],
	["\"He looked at me.\" \"He's concrete, Hubert.\" \"He LOOKED at me.\"", "I believe Hubert."],
	["\"If anybody asks, it's a birdbath.\"", "What IS it?"],
	["\"We're not taking sides. We've got a duck.\"", "That's what they ALL say, till the duck gets involved."],
	["\"They've got a big one now.\" \"How big?\" \"You can see it from the bath.\"", "You don't look out of a BATH unless you've been told to."],
]
const LATE := [["\"Turn the light off. They'll see we're in.\"", "WHO will?"], ["\"I heard a thermos.\" \"Go to sleep.\"", "Who hears a thermos? ...I'd hear a thermos."], ["\"Zzz. ...Flank them. ...Zzz.\"", ""]]
## And when he knocks.
const HEARD := {
	"me1": ["Friend or feather? ...That's not one of the ANSWERS!", "We gave at the nest!"], "me3": ["If it's about the flamingos, there's only forty!"], "me4": ["You'll have to use the back door! ...There isn't a back door!"],
	"ge1": ["Slide your lawn under the door!"], "ge3": ["She's out front! She's ALWAYS out front!"],
	"be2": ["Is it still today? The board says it's still today!", "We're on the FRONT here, you know! Put your head down!"], "be3": ["Go away! I'm a civilian!"], "be4": ["What's the password? ...No, I've forgotten it too!"],
	"ce1": ["Hat on or hat off? Think before you answer!"], "ce4": ["He's resting! He's lost a nose!"],
	"ne1": ["Hm!", "He's taught us all to say it!"], "ne3": ["Humphrey? ...Oh. Sorry. You sounded short."], "ne4": ["We're under strength! Can you stand still?"],
	"pe1": ["Mind the little fella on the step!"], "pe2": ["Nobody under twelve inches!"], "pe3": ["We surrender! ...Oh, it's you! We don't, then!"]}

const HERS := Color("e87a98")
const WHITE := Color("f0eadc")
const COAT := Color("4a6a94")
const CONE := Color("c03a30")
const WOOD := Color("8a6a4a")
const GREY := Color("8c9296")
const NIGHT := [22.6, 3.0] # when there's somebody on the empty lot

static var _in: Place
static var _out: Strollers
static var _t := 0.0


static func box() -> Dictionary: return Extras.box("east")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v_: Variant) -> void: box()[k] = v_
static func medal(id: String) -> bool: return id == "ew_peace" and num("truce") > 0
static func out() -> bool: return Streets.out("ce2") and Streets.LOTS["ce2"] == "green"
static func late() -> bool: return G.hour > NIGHT[0] or G.hour < NIGHT[1]


static func left() -> Array:
	return [["The East Side", mini(num("truce"), 1), 1, "Look for anybody on the wrong lawn. Then see who's about at night.", "Maple Street, east, till there's no more of it."]] if out() else []


static func road(k: String) -> int: return int(Streets.ROWS[k][1])
## Somewhere in the yard of a lot, across from its west side and down from its back.
static func yard(id: String, x: float, z: float) -> Vector2: return Vector2(Streets.corner(id)) + Vector2(x, z)
static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


static func street(p: Place) -> void: # with the map, before it's finished
	if not out(): return
	var c := Streets.corner("ce2")
	Strollers.clear(p, Rect2(c.x, c.y - 6, 14, 20))
	p.put("ew_big", c.x + 7.0, c.y + 4.4, 0, {}, {"free": true})
	for x: float in [3.7, 10.5]: p.block(Vector3(c.x + x, 0, c.y + 4.4), Vector3(2.4, 1, 2.2))
	p.put("ew_plaque", c.x + 12.6, c.y + 12.7, 0, {}, u("ew_big", "The big ones", ["They're the size of a house. They've been looking at each other since 1986. Neither of them's blinked.", "\"NO MAN'S LAWN. KEEP OFF.\" It's signed by both sides. It's the only thing they've ever AGREED on.", "Hers went up on a Saturday. His went up on the Sunday. That's not a weekend. That's a doctrine."]))
	p.put("ew_grass", c.x + 6.2, c.y + 10.6, 0, {}, {"free": true})
	p.put("ew_pinks", c.x + 2.0, c.y + 10.8, 0, {"n": 1, "to": 90.0})
	p.put("ew_gnomes", c.x + 10.6, c.y + 10.8, 0, {"n": 1, "to": -90.0})
	var on: Array = [ # [what, whose yard, how far across it, how far down it, options, what it is]
		["ew_welcome", "me1", 1.4, 12.8, {}, u("ew_welcome", "The sign", ["\"WELCOME TO THE EAST SIDE. PICK ONE.\" Pick one WHAT?", "There's a flamingo painted on one end of it, and a gnome on the other. They're not FACING each other. That's a choice somebody made."])],
		["ew_nest", "be1", 2.4, 12.7, {}, u("ew_nest", "A nest", ["There's an egg in it. It's a light bulb. ...They're trying. You've got to give them that.", "It's sixty watts. It says so on the shell."])],
		["ew_poster", "ge4", 2.0, 12.9, {}, u("ew_poster", "A poster", ["\"YOUR LAWN NEEDS YOU.\" He's pointing right AT me. I moved. He's still pointing at me.", "Somebody's drawn a beak on him. That's a war crime."])],
		["ew_board", "be2", 11.8, 12.9, {}, u("ew_board", "The board", ["\"DAYS WITHOUT AN INCIDENT: 0.\" The zero's PAINTED on.", "There's a hook for a second number. It's never been used. It's still got the sticker on."])],
		["ew_gate", "be4", 2.0, 12.7, {}, u("ew_gate", "A checkpoint", ["It's a croquet hoop. There's a flamingo on it, checking papers. I showed him my library card. He didn't say anything. I'm in.", "You've got to be a foot tall to get under it. I went around it. NOBODY stopped me. That's a hole in their security."])],
		["ew_bags", "be3", 7.0, 24.4, {}, u("ew_bags", "The front line", ["They're sandbags. They're BIRDSEED bags. Both sides hide behind the same bags.", "There's a little hole to look out of. I looked out of it. Something with a beard was looking in."])],
		["ew_ward", "ce4", 2.2, 12.7, {}, u("ew_ward", "A field hospital", ["Three gnomes, lying down. One's lost his nose. One's got a chip. One's just tired.", "There's a chart. \"NOSE: STILL OFF. SPIRITS: PAINTED ON.\""])],
		["ew_duck", "pe4", 11.6, 12.7, {}, u("ew_duck", "One plastic duck", ["\"THIS LAWN IS NEUTRAL.\" There's a fence around it, four inches high. There's one duck. He's got a very hard job.", "He's looking straight ahead. He's got no opinions. You can see what it's COSTING him."])],
		["ew_beak", "me3", 2.2, 12.8, {}, {"id": "ew_beak", "name": "Another flamingo"}],
		["ew_beard", "pe2", 11.4, 12.8, {}, {"id": "ew_beard", "name": "Another gnome"}],
		["ew_pinks", "ge1", 2.4, 12.8, {"n": 0}, u("ew_pinks", "Flamingos", ["Six of them, in a V. That's FLYING formation. They can't fly. So what are they telling us?", "A group of them's called a flamboyance. I'm surrounded by a flamboyance.", "They've all got the same number on the leg. It's four ninety five."])],
		["ew_gnomes", "ne1", 11.4, 12.8, {"n": 0}, u("ew_gnomes", "Gnomes", ["Two rows. Tall ones at the back. They've had their PICTURE taken.", "None of them's fishing. Every gnome I've ever met was fishing. These ones have been called up.", "I saluted. It just happened."])],
	]
	for q: Array in on:
		for i in 4: # or next door, if they've got a car in the way
			var at := yard(q[1].left(2) + str((int(q[1].right(1)) - 1 + i) % 4 + 1), q[2], q[3])
			if Strollers.lay(p, q[0], at.x, at.y, q[4], q[5]) != null: break
	var rng := RandomNumberGenerator.new()
	rng.seed = 1986
	for k: String in ["m", "g", "b", "c", "n", "p"]: # and the rest of the troops, wherever there's lawn for them
		for i in 4:
			var at := yard("%se%d" % [k, i + 1], [2.2, 7.0, 11.6][rng.randi() % 3], 12.7)
			if k != "c" or i != 1: Strollers.lay(p, "ew_pinks" if k in ["m", "g", "b"] else "ew_gnomes", at.x, at.y, {"n": rng.randi() % 3})
	var x := Streets.corner("me1").x
	for q: Array in [["ew_pinks", "m", 8, 1], ["ew_pinks", "m", 52, 0], ["ew_pinks", "g", 24, 2], ["ew_pinks", "g", 60, 1], ["ew_pinks", "b", 12, 1], ["ew_pinks", "b", 56, 1], ["ew_gnomes", "c", 10, 1], ["ew_gnomes", "c", 34, 0], ["ew_gnomes", "c", 62, 1], ["ew_gnomes", "n", 20, 2], ["ew_gnomes", "n", 48, 0]]:
		Strollers.lay(p, q[0], x + q[2], road(q[1]) + 8.0, {"n": q[3], "to": 180.0 if q[1] == "c" else 0.0})


static func people(p: Place) -> void:
	if p.key != "pudding" or not out(): return
	if _in != p: _start(p)
	if G.hero != "Norb" or G.special != "": # it's somebody else's day, and none of them know him
		_out.gone(p)
		return
	var c := Streets.corner("ce2")
	if not p.things.has("ew_daisy"): p.put("ew_daisy", c.x + 6.2, c.y + 10.6, 0, {}, {"id": "ew_daisy", "name": "A daisy", "free": true, "reach": 1.3})
	_posts(p)
	_out.look(p)


static func _start(p: Place) -> void:
	_in = p
	_out = Strollers.new()
	_out.folk = OUT
	_out.spots = func(who: String) -> Array: return range(OUT[who].goes.size()).map(func(i: int) -> Vector3: return _spot(who, i))
	_out.carry = _carry
	_out.passing = PASSING
	_out.murmur = MURMUR
	_out.late = LATE
	_out.box = box()
	_out.listen_at(p, Streets.LOTS.keys().filter(func(id: String) -> bool: return id.length() == 3 and id[1] == "e" and Streets.out(id)))


static func _spot(who: String, i: int) -> Vector3:
	var q: Array = OUT[who].goes[i]
	return Vector3(Streets.corner("me1").x + q[1], 0, road(q[0]) + (-1.3 if q[2] == 0 else 5.3))


## Where the two of them are at this hour. They only move when he's too far off to see it, unless he's only just turned up.
static func _posts(p: Place, first := false) -> void:
	var g := Game.me
	if not (_out.here or g and g.robot): return
	var sight := 0.0 if first else 26.0
	var me := g.norb.position if g and is_instance_valid(g.norb) and g.place == p else Vector3(-999, 0, -999)
	var c := Streets.corner("ce2")
	var mid := Vector3(c.x + 6.2, 0, c.y + 9.2)
	var day := G.hour > 7.0 and G.hour < 21.0
	for who: String in [PINK, RED]:
		var y := yard("ge3" if who == PINK else "ne3", 8.4, 13.4)
		var at := mid + Vector3(-1.0 if who == PINK else 1.0, 0, 0.1) if late() else p.nearest_free(Vector3(y.x, 0, y.y))
		var up := day or late()
		if p.folk.has(who):
			var q: Vector3 = p.folk[who].position
			if up and q.distance_to(at) < 1.5 or q.distance_to(me) < sight: continue
			p.drop(who)
			_out.walks.erase(who)
		if up and at.distance_to(me) >= sight: p.person(who, at.x, at.z, (90.0 if who == PINK else 270.0) if late() else 20.0)
	if mid.distance_to(me) < sight: return
	if late() and not p.things.has("ew_table"): p.put("ew_table", mid.x, mid.z, 0, {}, {"id": "ew_table", "name": "A little table", "look": "Two cups. One thermos. There's a tablecloth. It's been ironed."})
	elif not late() and p.things.has("ew_table"): p.remove("ew_table")


static func _carry(who: Person, what: String) -> void:
	var m := Kit.Mesher.new()
	match what:
		"cart":
			m.box(v(0, 0.55, 0.85), v(0.6, 0.35, 0.8), Color("5a8a4a"), 1).bar(v(-0.26, 0.72, 0.45), v(-0.22, 0.95, 0.22), 0.02, GREY).bar(v(0.26, 0.72, 0.45), v(0.22, 0.95, 0.22), 0.02, GREY)
			for x: float in [-0.34, 0.34]: m.at(v(x, 0.2, 0.95), v(0, 0, 90)).cyl(v(0, -0.03, 0), 0.2, 0.2, 0.06, Color("2a2a2c"), 0, 0, 12).at()
			for i in 2: _pink(m, v(-0.16, 0.35, 0.65 + i * 0.36), 90, 0.8)
			for i in 3: _gnome(m, v(0.15, 0.6, 0.6 + i * 0.25), 90, 0.7, [CONE, Color("4a8a5a"), Color("d8a840")][i])
		"tape": m.box(v(0.28, 0.95, 0.3), v(0.1, 0.12, 0.12), Color("e0b030")).bar(v(0.28, 0.92, 0.36), v(0.28, 0.02, 0.4), 0.018, Color("f0e060"), 0, 0, 4)
		"flag":
			m.bar(v(0.3, 0.8, 0.28), v(0.34, 2.15, 0.3), 0.02, WOOD).box(v(0.6, 1.88, 0.3), v(0.52, 0.42, 0.015), Color("f8f6f0"))
		"light": m.bar(v(0.28, 0.95, 0.25), v(0.28, 0.93, 0.48), 0.035, Color("3a3a40"), 0, 0, 8).ball(v(0.28, 0.93, 0.5), v(0.05, 0.05, 0.03), Color("fff0b0"), 0, 2.0)
	if not m.v.is_empty(): who.add_child(Kit.show(m.done()))


# ---------------------------------------------------------------- every frame

static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p.key != "pudding" or _in != p or G.hero != "Norb" or not out(): return
	var me := g.norb.position
	if me.x < Streets.corner("me1").x - 36 or me.z < road("m") - 50 or me.z > road("p") + 40: return
	var first := not _out.here
	_out.box = box()
	_out.tick(g, dt)
	if first: _t = 0.0
	_t -= dt
	if _t > 0.0 or g.robot: return
	_t = 4.0
	_posts(p, first)


# ---------------------------------------------------------------- what he can do

static func verb(id: String) -> String:
	match id:
		"ew_beak": return "Look closer"
		"ew_beard": return "Look closer"
		"ew_gate": return "Show your papers"
		"ew_daisy": return "Look at the daisy"
	return ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding" or id not in IDS: return false
	var n := num("n_" + id)
	put("n_" + id, n + 1)
	match id:
		"ew_beak": await _note(g, "beak", n)
		"ew_beard": await _note(g, "beard", n)
		"ew_daisy":
			if num("truce"): g.bark(["It's doing well. It gets a lot of cocoa.", "It's got a friend. There's TWO now."][n % 2])
			elif num("beak") and num("beard"): g.bark("This is it. \"BY THE DAISY.\" So it's here. And it's midnight. I'll be ready. I'm ALWAYS up at midnight.")
			else: g.bark(["One daisy. Nobody's set foot here since 1986. ...The grass around it's flat. That's two pairs of feet.", "It smells like chocolate. Daisies don't smell like chocolate. I've smelled a lot of things for the file."][n % 2])
		_:
			var l: Array = UpPlaces.says[id]
			g.bark(l[n % l.size()])
	return true


## There's somebody on each side who shouldn't be, and they've got something in the paperwork.
static func _note(g: Game, which: String, n: int) -> void:
	if num(which):
		g.bark((["That's Humphrey. In a paper beak. He's deep under. I didn't see you, Humphrey.", "He's still in there. He hasn't cracked. You've got to respect the training."] if which == "beak" else ["It's a flamingo in a cotton beard. She's holding up very well. She's a foot too tall.", "Every gnome on this lawn knows. Nobody wants to be the one to SAY it."])[n % 2])
		return
	put(which, 1)
	Sound.play("paper")
	var second := num("beak") + num("beard") == 2
	await g.talk([["Norb", "That's not a flamingo. That's a gnome. In a paper beak."], ["Norb", "There's a note tucked in his belt. \"MIDNIGHT. BY THE DAISY. BRING THE BIG THERMOS.\""]] if which == "beak" else [["Norb", "That's not a gnome. That's a flamingo. In a cotton beard."], ["Norb", "There's a note, under her wing. \"SAME TIME, SAME DAISY. HE'S ASLEEP BY TEN. THEY ALL ARE.\""]])
	await g.talk([["Norb", "One on each side. Same place. Same hour."], ["Norb", "There's a leak. And It goes all the way to the top."]] if second else [["Norb", "There's a spy. In the flower bed. So if one side's got one..."]])
	G.save()


static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	var g := s.g
	if g.place.key != "pudding" or not out() or not TALKS.has(who): return false
	if who in [PINK, RED] and g.place.things.has("ew_table") and late():
		await _truce(s)
		return true
	var n := num("w_" + who)
	put("w_" + who, n + 1)
	var p: Person = g.place.folk[who]
	p.speed = 0.0
	p.face_to(g.norb.position)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	Traits.learn("talk", 1.5)
	var l: Array = TALKS[who]
	if num("truce") and who in [PINK, RED]: l = [
		[["Rosemary", "I'll deny everything, dear. There's extra marshmallows in it for you."], ["Norb", "I never saw any marshmallows."], ["Rosemary", "You're a natural."]],
		[["Rosemary", "He's put another one out. With a little wheelbarrow."], ["Norb", "What does it mean?"], ["Rosemary", "It means he's had a nice day."]]] if who == PINK else [
		[["Sheldon", "Hm."], ["Norb", "...Hm."], ["Sheldon", "She says you're all right."]],
		[["Norb", "I see she's put out four more."], ["Sheldon", "I've read them twice."]]]
	await g.talk(l[n % l.size() if num("truce") and who in [PINK, RED] else mini(n, l.size() - 1)])
	_out.met(who)
	return true


## The two of them, at night, with a thermos.
static func _truce(s: Story) -> void:
	var g := s.g
	if num("truce"):
		var n := num("w_night")
		put("w_night", n + 1)
		await g.talk([
			[["Rosemary", "Pull up a gnome, dear."], ["Norb", "I'm not here."], ["Sheldon", "That's the spirit."]],
			[["Sheldon", "Three marshmallows."], ["Rosemary", "I know, Sheldon."], ["Norb", "It's in the files."]],
			[["Norb", "Does Humphrey know?"], ["Sheldon", "Humphrey carries the cups."]]][n % 3])
		_out.hush = 8.0
		return
	await g.talk([["Norb", "That's the general. That's the OTHER general."], ["Rosemary", "Oh, fiddle."], ["Sheldon", "Stand down, Rosemary. He's seen the thermos."], ["Norb", "You're CONSPIRING."], ["Rosemary", "We're having cocoa."],
		["Norb", "You're at war. There's a board."], ["Sheldon", "I put one gnome out, in 1986. She put out one flamingo. So I put out two."], ["Rosemary", "He's not much of a talker, dear."], ["Norb", "That's four hundred ornaments."], ["Rosemary", "He had a lot to say."]])
	await g.talk([["Norb", "So why don't you just stop?"], ["Sheldon", "We did. One summer. Nobody came outside."], ["Rosemary", "They had nothing to argue about. Now they're out there every evening. They know each other's names."], ["Norb", "...It's a cover up. It's a cover up for being nice."]])
	g.lock()
	await g.say("Sheldon", "You'll be putting it in that notebook.")
	var i := await g.ask(["I never saw a THING", "I've got to write SOMETHING"])
	g.hush()
	g.loose()
	await g.talk([["Norb", "I never saw a thing. I'm not even up."], ["Sheldon", "Hm."], ["Rosemary", "That's him being very moved."]] if i == 0 else [["Norb", "\"LAWNS. INCONCLUSIVE.\""], ["Rosemary", "That's very good."], ["Norb", "It's the nicest thing I've ever covered up."]])
	put("truce", 1)
	Sound.play("win")
	await g.talk([["Rosemary", "We made something, for whoever caught us. It's been in the drawer since 1991."], ["Sheldon", "She did her half. I did mine."]])
	await s._new_hat("ew_truce")
	_out.hush = 8.0
	G.save()


## Walks to everything, finds both spies, and turns up at night.
static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: on the East Side, " + t)
	if not out():
		print("THE EAST SIDE isn't out yet")
		return
	box().clear()
	var hour := g.hour
	g.hour = 12.0
	G.hour = 12.0
	await g.go("pudding", "porch")
	var p := g.place
	people(p)
	var from := Vector3(Streets.corner("me1").x + 4.0, 0, road("m") - 1.0)
	for id: String in IDS + ["@Rosemary", "@Sheldon"]:
		if not p.things.has(id):
			bad.call("there's no " + id)
			continue
		var q := p.path(from, p.things[id].at)
		if q.is_empty() or q[-1].distance_to(p.things[id].at * Vector3(1, 0, 1)) > float(p.things[id].reach) + 0.3: bad.call("can't get to " + id)
	for who: String in OUT:
		if not p.folk.has(who) and Strollers.awake(OUT[who], G.hour): bad.call("%s isn't out" % who)
		for i in OUT[who].goes.size():
			if p.nearest_free(_spot(who, i)).distance_to(_spot(who, i)) > 1.0: bad.call("%s would walk into something at %d" % [who, i])
	for i in 3: for id: String in IDS: await s.use(id)
	if not num("beak") or not num("beard"): bad.call("he never found them")
	for i in 7: for who: String in [PINK, RED]: await s.use("@" + who)
	if num("truce"): bad.call("they've told him in broad daylight")
	if _out.doors.is_empty(): bad.call("nothing's heard through any door")
	for q: Array in _out.doors: for i in 11: _out.listen(g, q)
	G.extra["east"] = JSON.parse_string(JSON.stringify(box()))
	for h: float in [23.5, 1.0]:
		g.hour = h
		G.hour = h
		g.norb.position = p.spots["porch"]
		people(p)
		if not p.things.has("ew_table"): bad.call("there's nobody there at %.1f" % h)
		else: for i in 5: await s.use("@Rosemary" if i % 2 else "@Sheldon")
		await s.use("ew_table")
		for q: Array in _out.doors: for i in 5: _out.listen(g, q)
	if not medal("ew_peace") or "ew_truce" not in G.owned: bad.call("there's no peace")
	g.norb.position = p.nearest_free(from)
	for i in 300: tick(g, 0.05)
	g.hour = 12.0
	G.hour = 12.0
	g.norb.position = p.spots["porch"]
	people(p)
	if p.things.has("ew_table"): bad.call("they've left the table out")
	for who: String in TALKS: if p.folk.has(who): for i in TALKS[who].size() + 2: await s.use("@" + who)
	for id: String in IDS: await s.use(id)
	g.hour = hour
	G.hour = hour
	print("THE EAST SIDE all right")


# ---------------------------------------------------------------- what it's all made of

static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func _pink(m: Kit.Mesher, at: Vector3, turn: float, s := 1.0, eats := false) -> void:
	m.at(at, v(0, turn, 0), Vector3.ONE * s)
	for x: float in [-0.05, 0.05]: m.bar(v(x, 0, 0), v(x, 0.45, 0), 0.013, GREY, 0, 0, 3)
	m.ball(v(0, 0.56, 0), v(0.11, 0.13, 0.22), HERS, 0, 0.03, 5, 8)
	if eats: m.bar(v(0, 0.6, 0.16), v(0, 0.3, 0.36), 0.036, HERS, 0, 0.03, 5).ball(v(0, 0.27, 0.38), v(0.055, 0.06, 0.07), HERS, 0, 0.03, 4, 6).box(v(0, 0.2, 0.4), v(0.035, 0.08, 0.04), Color("2a2426"))
	else: m.bar(v(0, 0.62, 0.15), v(0, 0.9, 0.25), 0.036, HERS, 0, 0.03, 5).ball(v(0, 0.94, 0.27), v(0.055, 0.06, 0.075), HERS, 0, 0.03, 4, 6).box(v(0, 0.91, 0.36), v(0.035, 0.035, 0.07), Color("2a2426"))
	m.at()


static func _gnome(m: Kit.Mesher, at: Vector3, turn: float, s := 1.0, hat_ := CONE) -> void:
	m.at(at, v(0, turn, 0), Vector3.ONE * s)
	m.cyl(v(0, 0, 0), 0.15, 0.11, 0.3, COAT, 0, 0, 8).ball(v(0, 0.35, 0.01), v(0.11, 0.1, 0.1), Color("e0ae90"), 0, 0, 5, 7).cyl(v(0, 0.13, 0.08), 0.02, 0.1, 0.19, WHITE, 0, 0, 6).cyl(v(0, 0.4, -0.01), 0.13, 0.0, 0.34, hat_, 0, 0, 8).ball(v(0, 0.36, 0.11), v(0.03, 0.03, 0.03), Color("d88a70"), 0, 0, 3, 5)
	m.at()


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "ew_truce": return false
	m.cyl(v(0, y - 0.03, 0), 0.185, 0.175, 0.07, WHITE, 15, 0, 16)
	for i in 5: m.cyl(v(sin(i * 0.5) * 0.02, y + 0.04 + i * 0.075, 0), 0.17 - i * 0.034, 0.136 - i * 0.034, 0.076, [CONE, HERS][i % 2], 15, 0, 14)
	m.ball(v(0.05, y + 0.42, 0), v(0.045, 0.045, 0.045), WHITE, 15)
	for x: float in [-1.0, 1.0]: m.at(v(x * 0.18, y + 0.05, 0), v(0, 0, x * -28)).ball(v(0, 0.03, 0), v(0.03, 0.1, 0.075), HERS).at() # those are the wings
	return true


## Where they stand, in fives and sixes: a V, two rows, or a line.
const DRAWN := [[[0.0, 0.45], [-0.45, 0.1], [0.45, 0.1], [-0.9, -0.25], [0.9, -0.25], [0.0, -0.2]], [[-0.7, 0.3], [0.0, 0.3], [0.7, 0.3], [-0.35, -0.25], [0.35, -0.25], [1.05, -0.25]], [[-1.2, 0.0], [-0.72, 0.05], [-0.24, 0.0], [0.24, 0.05], [0.72, 0.0], [1.2, 0.05]]]


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ew_"): return false
	var n := int(o.get("n", 0))
	var to: float = o.get("to", 0.0)
	match kind:
		"ew_pinks":
			m.size = v(2.6, 0.9, 1.2)
			for i in 6: _pink(m, v(DRAWN[n][i][0], 0, DRAWN[n][i][1]), to + sin(i * 2.7) * 14.0, 1.0 + (i % 3) * 0.05, i == 4)
		"ew_gnomes":
			m.size = v(2.6, 0.9, 1.2)
			for i in 6: _gnome(m, v(DRAWN[n][i][0], 0, DRAWN[n][i][1]), to + sin(i * 2.1) * 10.0, 1.0 + (0.18 if DRAWN[n][i][1] < 0 else 0.0), [CONE, CONE, Color("4a8a5a"), CONE, Color("d8a840"), CONE][i])
		"ew_beak":
			m.size = v(2.0, 0.9, 0.9)
			for q: Array in [[-0.75, 0.1], [0.75, 0.15], [0.35, -0.3], [-0.35, -0.25]]: _pink(m, v(q[0], 0, q[1]), sin(q[0] * 9.0) * 14.0)
			_gnome(m, v(0, 0, 0.2), 0, 1.25, HERS)
			m.at(v(0, 0.45, 0.14), v(75, 0, 0)).cyl(v(0, 0, 0), 0.075, 0.0, 0.26, Color("f0b030"), 0, 0.1, 4).at()
			m.box(v(0.1, 0.2, 0.17), v(0.1, 0.07, 0.02), Color("fbf6e4"), 0, 0.1)
		"ew_beard":
			m.size = v(2.0, 1.0, 0.9)
			for q: Array in [[-0.75, 0.1], [0.75, 0.15], [0.35, -0.3], [-0.35, -0.25]]: _gnome(m, v(q[0], 0, q[1]), sin(q[0] * 9.0) * 12.0)
			_pink(m, v(0, 0, 0.15), 0, 1.1)
			m.ball(v(0, 0.92, 0.5), v(0.12, 0.17, 0.05), Color("fcfaf4"), 15).cyl(v(0, 1.07, 0.44), 0.09, 0.0, 0.24, CONE, 0, 0, 8)
			m.box(v(0.13, 0.6, 0.2), v(0.02, 0.07, 0.1), Color("fbf6e4"), 0, 0.1)
		"ew_big":
			m.size = v(0, 0, 0)
			_big_pink(m, v(-3.3, 0, 0))
			_big_gnome(m, v(3.5, 0, 0))
		"ew_plaque":
			m.size = v(1.3, 1.1, 0.25)
			for x: float in [-0.5, 0.5]: m.bar(v(x, 0, -0.03), v(x, 1.1, -0.03), 0.04, WOOD, 1)
			m.box(v(0, 0.78, 0.02), v(1.3, 0.62, 0.05), WHITE, 1).say(v(0, 0.9, 0.05), v(0, 0, 0), "NO MAN'S LAWN", 0.16, Color("3a3436")).say(v(0, 0.66, 0.05), v(0, 0, 0), "KEEP OFF", 0.17, CONE)
		"ew_grass": # nobody's mowed it since
			m.size = v(0, 0, 0)
			for i in 170:
				var a := i * 2.4
				var far := 0.55 + sqrt(i / 170.0) * 2.0
				var at := v(cos(a) * far * 0.9, 0, sin(a) * far * 0.62)
				var h := 0.3 + (i * 7 % 5) * 0.06
				var c := Color("7f9c4a").lightened((i * 3 % 4) * 0.05)
				var tip := at + v(sin(i * 1.7) * 0.1, h, 0.05)
				m.tri(at + v(-0.05, 0, 0.03), at + v(0.05, 0, -0.03), tip, Vector3.UP, Vector3.UP, Vector3.UP, c, Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
				m.tri(at + v(0.05, 0, -0.03), at + v(-0.05, 0, 0.03), tip, Vector3.UP, Vector3.UP, Vector3.UP, c, Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
		"ew_daisy":
			m.size = v(0, 0, 0)
			m.bar(v(0, 0, 0), v(0.03, 0.6, 0.03), 0.025, Color("4f8a43"), 0, 0, 5).ball(v(0.12, 0.22, 0.03), v(0.13, 0.025, 0.06), Color("4f8a43")).ball(v(-0.1, 0.3, 0.05), v(0.11, 0.025, 0.05), Color("4f8a43"))
			m.at(v(0.03, 0.63, 0.04), v(40, 40, 0))
			for i in 10: m.ball(v(cos(i * TAU / 10) * 0.15, 0, sin(i * TAU / 10) * 0.15), v(0.07, 0.02, 0.07), Color("fcfaf4"), 0, 0.15, 3, 7)
			m.ball(v(0, 0.03, 0), v(0.08, 0.045, 0.08), Color("f0c030"), 0, 0.2).at()
		"ew_table":
			m.size = v(0.8, 0.8, 0.8)
			m.cyl(v(0, 0, 0), 0.22, 0.05, 0.08, GREY).bar(v(0, 0.05, 0), v(0, 0.68, 0), 0.04, GREY).cyl(v(0, 0.68, 0), 0.44, 0.44, 0.03, WHITE, 16, 0, 18).cyl(v(0, 0.5, 0), 0.46, 0.44, 0.19, WHITE, 16, 0, 18)
			for x: float in [-0.22, 0.22]: m.cyl(v(x, 0.71, 0.1), 0.05, 0.06, 0.1, HERS if x < 0 else CONE, 0, 0, 10).cyl(v(x, 0.812, 0.1), 0.05, 0.05, 0.005, Color("5a3422"), 0, 0, 8)
			m.cyl(v(0.02, 0.71, -0.14), 0.07, 0.07, 0.26, Color("4a7a6a"), 16, 0, 12).cyl(v(0.02, 0.97, -0.14), 0.075, 0.06, 0.08, WHITE)
			m.cyl(v(-0.1, 0.71, -0.02), 0.035, 0.035, 0.12, Color("fff0c0"), 0, 0.9, 8).ball(v(-0.1, 0.87, -0.02), v(0.025, 0.05, 0.025), Color("ffc050"), 0, 2.5, 4, 6)
			m.light(v(0, 1.3, 0.3), Color("ffc878"), 1.1, 5.0)
		"ew_welcome":
			m.size = v(2.0, 1.4, 0.3)
			for x: float in [-0.85, 0.85]: m.bar(v(x, 0, -0.03), v(x, 1.4, -0.03), 0.05, WOOD, 1)
			m.box(v(0, 0.98, 0.02), v(2.0, 0.8, 0.06), WHITE, 1).box(v(-0.94, 0.98, 0.055), v(0.12, 0.8, 0.01), HERS).box(v(0.94, 0.98, 0.055), v(0.12, 0.8, 0.01), CONE)
			m.say(v(0, 1.13, 0.055), v(0, 0, 0), "EAST SIDE", 0.3, Color("3a3436")).say(v(0, 0.78, 0.055), v(0, 0, 0), "PICK ONE", 0.22, CONE)
		"ew_nest":
			m.size = v(1.2, 0.9, 0.9)
			for i in 16: m.bar(v(cos(i * TAU / 16) * 0.42, 0.05 + (i % 3) * 0.07, sin(i * TAU / 16) * 0.42), v(cos((i + 2.4) * TAU / 16) * 0.46, 0.12 + (i % 2) * 0.08, sin((i + 2.4) * TAU / 16) * 0.46), 0.045, WOOD.lightened((i % 3) * 0.08), 1, 0, 4)
			m.cyl(v(0, 0.01, 0), 0.4, 0.4, 0.05, WOOD.darkened(0.3), 0, 0, 12).ball(v(0, 0.2, 0.05), v(0.13, 0.16, 0.13), Color("fff4d0"), 0, 0.5).cyl(v(0, 0.0, 0.05), 0.06, 0.07, 0.09, GREY)
			_pink(m, v(-0.05, 0.05, -0.38), 10, 1.05)
		"ew_poster":
			m.size = v(1.1, 1.5, 0.2)
			m.bar(v(0, 0, -0.05), v(0, 1.4, -0.05), 0.05, WOOD, 1).box(v(0, 0.98, 0), v(1.0, 1.1, 0.04), Color("f0e2b8"), 13)
			m.ball(v(0, 1.0, 0.02), v(0.2, 0.2, 0.04), Color("e0ae90")).at(v(0, 1.13, 0.03)).cyl(v(0, 0, 0), 0.22, 0.0, 0.3, CONE, 0, 0, 10).at().ball(v(0, 0.88, 0.03), v(0.17, 0.17, 0.04), WHITE).ball(v(0, 0.92, 0.08), v(0.06, 0.06, 0.06), Color("e0ae90")).bar(v(0, 0.92, 0.09), v(0.02, 0.92, 0.2), 0.03, Color("e0ae90"))
			m.at(v(0.0, 1.0, 0.06), v(90, 0, 0)).cyl(v(0, 0, 0), 0.05, 0.0, 0.1, Color("2a2426"), 0, 0, 4).at()
			m.say(v(0, 0.55, 0.03), v(0, 0, 0), "YOUR LAWN\nNEEDS YOU", 0.14, Color("3a3436"))
		"ew_board":
			m.size = v(1.5, 1.4, 0.2)
			for x: float in [-0.6, 0.6]: m.bar(v(x, 0, -0.03), v(x, 1.3, -0.03), 0.045, GREY)
			m.box(v(0, 0.95, 0.01), v(1.5, 0.85, 0.05), Color("2f5a44"), 1).say(v(-0.18, 1.0, 0.045), v(0, 0, 0), "DAYS\nWITHOUT AN\nINCIDENT", 0.16, WHITE)
			m.box(v(0.5, 0.95, 0.04), v(0.36, 0.5, 0.02), WHITE).say(v(0.5, 0.95, 0.055), v(0, 0, 0), "0", 0.5, CONE)
		"ew_gate":
			m.size = v(1.8, 0.9, 0.9)
			for x: float in [-0.35, 0.35]: m.bar(v(x, 0, 0.2), v(x, 0.42, 0.2), 0.025, WHITE)
			m.bar(v(-0.35, 0.42, 0.2), v(0.35, 0.42, 0.2), 0.025, WHITE).box(v(0.75, 0.32, 0.2), v(0.5, 0.18, 0.03), WHITE).say(v(0.75, 0.32, 0.22), v(0, 0, 0), "HALT", 0.15, CONE).bar(v(0.75, 0, 0.18), v(0.75, 0.3, 0.18), 0.025, WOOD)
			_pink(m, v(-0.7, 0, 0.15), 60, 1.1)
			_pink(m, v(0.1, 0, -0.25), -20)
		"ew_bags":
			m.size = v(4.4, 0.75, 1.4)
			for r in 3: for i in 7 - r: m.soft(v(-1.95 + r * 0.32 + i * 0.65, 0.13 + r * 0.23, sin(i * 1.9 + r) * 0.05), v(0.66, 0.25, 0.4), 0.09, Color("c8b080").lightened((i * 5 + r) % 3 * 0.05), 15, 0, 3, 7)
			for i in 3: _pink(m, v(-1.4 + i * 1.3, 0, -0.5), 0)
			for i in 3: _gnome(m, v(-1.0 + i * 1.2, 0, 0.5), 180, 1.1)
		"ew_ward":
			m.size = v(2.0, 0.6, 1.0)
			for i in 3:
				var x := -0.65 + i * 0.65
				m.box(v(x, 0.16, 0), v(0.46, 0.08, 0.85), WHITE).box(v(x, 0.08, 0), v(0.4, 0.1, 0.8), WOOD, 1)
				m.at(v(x, 0.29, 0.3), v(-90, 0, 0), Vector3.ONE * 0.95).cyl(v(0, 0, 0), 0.13, 0.1, 0.3, COAT, 0, 0, 8).ball(v(0, 0.35, 0.01), v(0.11, 0.1, 0.1), Color("e0ae90"), 0, 0, 5, 7).cyl(v(0, 0.4, 0), 0.13, 0.0, 0.3, CONE, 0, 0, 8).at()
				m.box(v(x, 0.38 if i != 2 else 0.27, -0.02), v(0.24, 0.02, 0.06) if i != 2 else v(0.4, 0.16, 0.4), Color("fbf8f0"))
			m.bar(v(1.05, 0, -0.3), v(1.05, 0.8, -0.3), 0.02, WOOD).box(v(1.05, 0.72, -0.28), v(0.3, 0.3, 0.02), WHITE).box(v(1.05, 0.72, -0.265), v(0.2, 0.06, 0.01), CONE).box(v(1.05, 0.72, -0.265), v(0.06, 0.2, 0.01), CONE)
		"ew_duck":
			m.size = v(1.5, 0.5, 1.0)
			for i in 11:
				m.box(v(-0.7 + i * 0.14, 0.07, 0.45), v(0.05, 0.14, 0.02), WHITE)
				m.box(v(-0.7 + i * 0.14, 0.07, -0.45), v(0.05, 0.14, 0.02), WHITE)
			for x: float in [-0.72, 0.72]: m.box(v(x, 0.08, 0), v(0.02, 0.03, 0.9), WHITE)
			m.ball(v(0, 0.17, 0), v(0.16, 0.14, 0.23), Color("f0c830")).ball(v(0, 0.37, 0.14), v(0.1, 0.1, 0.1), Color("f0c830")).box(v(0, 0.35, 0.26), v(0.09, 0.03, 0.09), Color("e07a2a"))
			for x: float in [-0.05, 0.05]: m.ball(v(x, 0.4, 0.22), v(0.015, 0.015, 0.015), Color("1a1a1c"), 0, 0, 3, 5)
			m.bar(v(0.48, 0, 0.1), v(0.48, 0.5, 0.1), 0.02, WOOD).box(v(0.48, 0.55, 0.12), v(0.55, 0.2, 0.02), WHITE).say(v(0.48, 0.55, 0.135), v(0, 0, 0), "NEUTRAL", 0.12, Color("3a5a8a"))
		_: return false
	return true


## Six and a half yards of flamingo, looking east.
static func _big_pink(m: Kit.Mesher, at: Vector3) -> void:
	var dark := HERS.darkened(0.12)
	m.at(at, v(0, 90, 0))
	m.cyl(v(0, 0, 0), 1.1, 1.0, 0.2, Color("a8a49a"), 13, 0, 18)
	m.bar(v(0, 0.2, 0), v(0, 1.6, 0.06), 0.1, Color("e8a0a8"), 0, 0, 8).ball(v(0, 1.6, 0.06), v(0.15, 0.15, 0.15), Color("e8a0a8")).bar(v(0, 1.6, 0.06), v(0, 3.0, -0.1), 0.1, Color("e8a0a8"), 0, 0, 8)
	m.bar(v(0.3, 2.9, 0), v(0.34, 1.9, 0.5), 0.09, Color("e8a0a8"), 0, 0, 8).bar(v(0.34, 1.9, 0.5), v(0.3, 1.75, -0.35), 0.08, Color("e8a0a8"), 0, 0, 8) # the other one's ready
	m.ball(v(0, 3.35, -0.1), v(0.85, 0.85, 1.35), HERS, 0, 0.03, 9, 18).ball(v(0, 3.55, -1.25), v(0.4, 0.4, 0.7), dark, 0, 0.03, 6, 10)
	for x: float in [-1.0, 1.0]: for i in 3: m.ball(v(x * (0.72 - i * 0.03), 3.45 - i * 0.16, -0.25 - i * 0.3), v(0.22, 0.42, 0.8 - i * 0.1), HERS.lightened(0.08 - i * 0.05), 0, 0.03, 6, 10)
	var neck: Array = [v(0, 3.6, 0.95), v(0, 4.05, 1.4), v(0, 4.7, 1.35), v(0, 5.25, 1.0), v(0, 5.85, 1.05), v(0, 6.15, 1.4)]
	for i in 5: m.bar(neck[i], neck[i + 1], 0.33 - i * 0.03, HERS, 0, 0.03, 10, 0.3 - i * 0.03).ball(neck[i + 1], Vector3.ONE * (0.31 - i * 0.03), HERS, 0, 0.03, 6, 10)
	m.ball(v(0, 6.2, 1.5), v(0.34, 0.34, 0.44), HERS, 0, 0.03, 7, 12).bar(v(0, 6.1, 1.85), v(0, 5.95, 2.2), 0.17, Color("f4e8d8"), 0, 0, 8, 0.14).bar(v(0, 5.95, 2.2), v(0, 5.65, 2.35), 0.14, Color("2a2426"), 0, 0, 8, 0.04)
	for x: float in [-1.0, 1.0]: m.ball(v(x * 0.29, 6.28, 1.68), v(0.07, 0.09, 0.09), Color("fff4d0"), 0, 0.2, 4, 7).ball(v(x * 0.34, 6.28, 1.72), v(0.035, 0.05, 0.05), Color("1a1a1c"), 0, 0, 4, 6)
	m.at()


## And as much gnome, looking west.
static func _big_gnome(m: Kit.Mesher, at: Vector3) -> void:
	var skin := Color("e0ae90")
	m.at(at, v(0, -52, 0))
	m.cyl(v(0, 0, 0), 1.25, 1.15, 0.2, Color("a8a49a"), 13, 0, 18)
	for x: float in [-0.42, 0.42]: m.soft(v(x, 0.42, 0.25), v(0.7, 0.46, 1.1), 0.18, Color("4a3426"))
	m.cyl(v(0, 0.55, 0), 1.0, 1.12, 0.6, COAT, 0, 0, 20).cyl(v(0, 1.15, 0), 1.12, 0.72, 1.55, COAT, 0, 0, 20).cyl(v(0, 1.12, 0), 1.15, 1.14, 0.24, Color("4a3426"), 0, 0, 20).box(v(0, 1.24, 1.12), v(0.4, 0.34, 0.1), Color("d8a840"), 0, 0.1)
	for x: float in [-1.0, 1.0]: # arms folded
		m.bar(v(x * 0.75, 2.45, 0.1), v(x * 1.08, 1.8, 0.45), 0.27, COAT.darkened(0.08), 0, 0, 10).ball(v(x * 1.08, 1.8, 0.45), v(0.28, 0.28, 0.28), COAT.darkened(0.08)).bar(v(x * 1.08, 1.8, 0.45), v(x * -0.1, 1.85 + x * 0.12, 1.12), 0.23, COAT.darkened(0.08), 0, 0, 10).ball(v(x * -0.25, 1.85 + x * 0.12, 1.16), v(0.24, 0.2, 0.2), skin)
	m.ball(v(0, 3.05, 0.05), v(0.72, 0.66, 0.66), skin, 0, 0, 8, 16)
	m.ball(v(0, 2.72, 0.42), v(0.62, 0.72, 0.38), WHITE, 15, 0, 8, 14).ball(v(0, 2.2, 0.72), v(0.34, 0.5, 0.24), WHITE, 15, 0, 6, 12)
	m.ball(v(0, 3.08, 0.78), v(0.19, 0.18, 0.2), Color("d88a70"), 0, 0, 6, 10)
	for x: float in [-1.0, 1.0]:
		m.ball(v(x * 0.27, 3.25, 0.62), v(0.09, 0.1, 0.06), Color("1a1a1c"), 0, 0, 5, 8).ball(v(x * 0.29, 3.42, 0.6), v(0.2, 0.07, 0.1), WHITE, 15, 0, 4, 8).ball(v(x * 0.2, 2.92, 0.78), v(0.26, 0.1, 0.12), WHITE, 15, 0, 5, 8)
	m.cyl(v(0, 3.45, 0), 0.82, 0.55, 0.95, CONE, 15, 0, 18).at(at + v(0, 4.4, 0), v(0, -52, 9)).cyl(v(0, -0.06, 0), 0.57, 0.0, 1.6, CONE, 15, 0, 16).at()
