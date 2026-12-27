class_name Landmarks
extends RefCounted
## What people give directions by: a church, a lodge hall, a trailer park, a field with circles in it, and the factories. Most of it's just
## there. The factories never open, and neither do the trailers, the back of the church or the inside of the lodge (closed.gd).
## Extras.box("landmarks"): t_<who> (how far through what they say), bell (how many times he's rung it), up (he's seen the field).

## Which of Streets.GROUNDS each is on, and how far in from its north west corner.
const ON := {"church": ["church", 3, 26], "lodge": ["lodge", 0, 4], "works": ["old_works", 1, 14], "lids": ["factory", 1, 16], "boxes": ["factory2", 1, 0], "park": ["trailers", 2, 4], "field": ["crops", 0, 0]}
const NAME := {"church": "Our Lady of Second Helpings", "lodge": "The Loyal Order of the Ladle", "works": "Old Pudding Works", "lids": "Consolidated Lid", "boxes": "Falls Box Co.", "park": "Shady Acres", "field": "THE CIRCLES"}

const PASTOR := "Pastor Faye"
const DARLENE := "Darlene"
const SLOT := "The Slot In The Door"
const HAND := "Somebody In There"
const LOOKS := {
	PASTOR: {"skin": "8a5a40", "hair": "a8a49e", "hair_style": "bun", "top": "5a4a7a", "legs": "3a3448", "glasses": "c8a040", "apron": "f0ece0", "tall": 0.94},
	DARLENE: {"skin": "e0ac88", "hair": "a83e1e", "hair_style": "curlers", "top": "e87a9a", "legs": "4aa09a", "glasses": "2a2a2a", "belly": 0.3, "jowl": 0.6, "tall": 0.95},
}
const NAMES := {PASTOR: "c8b0f0", DARLENE: "ff9ab8", SLOT: "e8d0a0", HAND: "a8c8d8"}
const TALK := {
	PASTOR: [
		[[PASTOR, "Norbert Plunkett! Sit anywhere. The front row's still got the plastic on."], ["Norb", "I'm only looking at the window."], [PASTOR, "Everybody's only looking at the window, dear. Have a roll."]],
		[["Norb", "Why's it called Second Helpings?"], [PASTOR, "The first church burned down in 1911. It was the potluck."], ["Norb", "What did they do?"], [PASTOR, "They built this one. And then they had the potluck."]],
		[[PASTOR, "Your mother brings the green bean one. We've got a shelf for it."], ["Norb", "In the fridge?"], [PASTOR, "...We've got a SHELF for it."]],
		[["Norb", "What's behind that door?"], [PASTOR, "Folding chairs."], ["Norb", "How many?"], [PASTOR, "Two hundred and six. We're a church of forty. We like to be ready."]],
		[[PASTOR, "You can ring the bell, if you like. Nobody ever does. They think you need a reason."], ["Norb", "What's the reason?"], [PASTOR, "It's a bell. It's for ringing."]]],
	DARLENE: [
		[[DARLENE, "You're Mom Plunkett's boy. With the radio."], ["Norb", "How do you know about the radio?"], [DARLENE, "Hon, I live in a tin box. I pick you up on my toaster."]],
		[["Norb", "It says Shady Acres. There isn't any shade."], [DARLENE, "There aren't any acres, either. It's the \"and\" that's holding it up."], ["Norb", "There isn't an \"and\"."], [DARLENE, "Well, THERE you go."]],
		[[DARLENE, "Thirteen homes. Every one of them's got wheels. You know how many have ever moved?"], ["Norb", "None?"], [DARLENE, "One. Four inches. We don't know who did it. We don't know which way."]],
		[["Norb", "Did you see the lights? Over the corn?"], [DARLENE, "That's Rudy, looking for his other boot."], ["Norb", "For three nights?"], [DARLENE, "It's a good boot, hon."]],
		[[DARLENE, "Number six is quiet. Number six has always been quiet. I like number six."], ["Norb", "Who lives there?"], [DARLENE, "I never like to ask. It might stop."]]],
}
const FACTS := ["Every town's got a factory where you know what they make, and you've never MET anybody who bought one.", "A crop circle's got no corners. So that's where I'd start.",
	"A mobile home's only been mobile once. It's like me with the high jump.", "They say a church bell can be heard for two miles. It must get an awful lot of cars.",
	"If you make lids, and somebody else makes jars, one of you has to go first. That's how wars start.", ["night", "There's a factory that's been shut since 1971. It's got a very clean doorstep."]]

## The trailers: [across, down, paint, trim, what's heard when he knocks].
const HOMES := [
	[3, 5, "d8d2c0", "4a8a90", ["Is it about the goat? We don't HAVE a goat!", "It's still not about the goat, is it?"]],
	[16, 5, "9ab8b0", "e8e0cc", ["We gave at the office! We don't have an office! We gave ANYWAY!"]],
	[29, 5, "c8a878", "7a3a30", ["Shhh! I just got him DOWN!", "...He's up. Are you happy? He's up."]],
	[42, 5, "b8c0c8", "3a5a8a", ["Rudy! Somebody's out here in a trench COAT!", "Rudy! He's still there! He BUTTONED it!"]],
	[55, 5, "e0c0b0", "8a4a5a", ["Leave it with number three! Whatever it is!"]],
	[68, 5, "8a8a84", "5a5a54", []],
	[81, 5, "a8b890", "4a5a3a", ["It's open! ...No, it isn't! I always say that!"]],
	[3, 18, "d0b8c8", "6a4a7a", ["If that's the cat, use the WINDOW!"]],
	[16, 18, "c0c8a8", "8a6a2a", []],
	[29, 18, "b0c4d0", "c86a4a", ["I can't come to the door! I'm ON something! ...It's a chair, on a table!"]],
	[55, 18, "e8d8a0", "a86a2a", ["Who is it? ...That's what I'd say, if I was in!"]],
	[68, 18, "c8b8a0", "3a6a4a", ["We don't want any! ...What have you got?"]],
	[81, 18, "9aa8b8", "e8c050", []],
]
const HUSH := ["Nobody. There's a light on, and a fan going, and nobody.", "I knocked in Morse. It didn't knock back. So it knows Morse, and it's being rude.", "I said it was only me. That usually works.", "There's a kettle going. Somebody's about to be in.", "A curtain moved. I moved my hat. We've got a dialogue.", "I tried the other hand. It's a different knock. Still nobody.", "There's a coat on the hook. So he's in, or he's cold.", "I left a pause at the end, in case they were shy."]
const ASKED := ["What's the word?", "That's not the word.", "That was the word in March.", "Say it like you mean it.", "...No. But that was nice.", "Is that you, Clifford?", "You're not Clifford.", "We're having punch. It's the good punch."]
const TRIED := ["Ladle.", "Punch?", "Spoon. No. BIG spoon.", "Is it \"please\"?", "I know things about you.", "...Yes. It's Clifford.", "Clifford's got a cold.", "What flavor?"]
const BOARD := ["\"ROLLS.\" Under it, it says \"AND A FEW WORDS\". So they know what they're doing.", "\"ROLLS.\" It said that last week. They're either the same rolls, or it's a very good plan."]


static func box() -> Dictionary: return Extras.box("landmarks")


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)


## All of them that are out. streets.gd calls it.
static func street(p: Place) -> void:
	for k: String in ON:
		if not Streets.out(ON[k][0]): continue
		var r: Rect2i = Streets.GROUNDS[ON[k][0]][0]
		put(p, k, r.position.x + int(ON[k][1]), r.position.y + int(ON[k][2]))


static func put(p: Place, k: String, x: int, z: int) -> void:
	p.set_meta("ld_" + k, Vector2i(x, z))
	match k:
		"church": _church(p, x, z)
		"lodge": _lodge(p, x, z)
		"works": _works(p, x, z)
		"lids": _lids(p, x, z)
		"boxes": _boxes(p, x, z)
		"park": _park(p, x, z)
		"field": _field(p, x, z)


## A mat and a lamp, by a door that he can go in at.
static func _welcome(p: Place, x: float, z: float, words: String) -> void:
	p.put("hs_mat", x, z + 0.5, 0, {"t": words}, {"free": true})
	p.put("hs_lamp", x + 0.78, z + 0.06, 0, {}, {"free": true})


# ================================================================ the church

static func _church(p: Place, x: int, z: int) -> void:
	p.ground(x + 6, z + 12, 2, 4, Places.WALK, 13)
	p.ground(x + 6, z + 16, 53, 2, Places.WALK, 13) # past the graveyard, to Whisk Lane
	p.house("ld_church", x, z, 14, 12, {"c": "e8e2d4", "p": 9, "rc": "4a5058"})
	p.room("ld_church", NAME.church, x, z + 3, 14, 9, Color("8a6a4a"), 1, Color("d8ccb4"), 8)
	Closed.area(p, "ld_church", Rect2i(x, z, 14, 3), {"door": [x + 11, z + 3, 0], "id": "ld_vestry", "name": "The door at the front", "c": "6a4a34",
		"says": ["It says \"CHAIRS\". It's a room for chairs. In a building that's ALREADY chairs.", "I listened at it. Folding. Very quiet folding."]})
	p.door(x + 6, z + 12, 0, {"id": "ld_d_church", "name": NAME.church, "c": "7a3a34"})
	for i: int in [x + 1, x + 10]: p.window(i, z + 12, 0, 3)
	_welcome(p, x + 6.5, z + 12, "SIT")
	p.put("ld_steeple", x + 7.0, z + 9.6, 0, {}, {"free": true, "y": 2.95})
	p.put("ld_glass", x + 7.0, z + 3.08, 0, {}, u("ld_glass", "The big window", "It's a covered dish. There's light coming off it. Everybody in the picture's got a plate. ...I've never seen myself in a window before.", {"free": true, "reach": 2.2})).set_meta("wall", true)
	p.put("ld_lectern", x + 7.0, z + 4.9, 0, {}, u("ld_lectern", "The lectern", "There's a card on it. \"1. WELCOME. 2. ROLLS. 3. IS THE OVEN OFF.\" Number three's been underlined since 1911."))
	p.put("piano", x + 1.6, z + 4.2, 0, {}, u("ld_piano", "The piano", "The middle key's gone. So they sing AROUND it. I've heard them. It's like a stair that isn't there."))
	p.put("ld_potluck", x + 3.0, z + 10.6, 0, {}, u("ld_potluck", "The table", "Fourteen dishes. Thirteen of them are beans. The last one's got a note on it. \"ALSO BEANS.\""))
	p.put("ld_rope", x + 13.3, z + 5.4, 0, {}, u("ld_rope", "The bell rope", "", {"free": true, "reach": 1.4}))
	for r in 3:
		for i: float in [2.4, 4.6, 9.4, 11.6]:
			if r < 2 or i > 5.0: p.put("pew", x + i, z + 6.6 + r * 1.35, 180)
	for i: float in [3.5, 10.5]: p.put("tube", x + i, z + 7.0, 0, {"lc": "ffdcae"}, {"free": true})
	p.put("sign", x + 2.4, z + 13.2, 0, {"t": "ROLLS", "w": 2.0, "h": 0.9, "y": 1.1, "px": 0.5, "c": "2e3a34", "tc": "fff4d8"}, u("ld_board", "The board outside", BOARD[0]))
	for i: float in [10.0, 12.6]: p.put("bush", x + i, z + 12.9, 0, {"flowers": "e8e4d8"})
	for q: Array in [["tree", 1.4, -6.0], ["tree", 12.4, -4.0], ["tree", 0.6, -19.0], ["tree", 13.0, -18.0], ["bench", 6.8, -14.6], ["bush", 5.0, -22.0]]: p.put(q[0], x + q[1], z + q[2])


# ================================================================ the lodge

static func _lodge(p: Place, x: int, z: int) -> void:
	p.ground(x + 5, z + 12, 2, 2, Places.WALK, 13)
	p.house("ld_lodge", x + 1, z + 1, 10, 11, {"c": "6a5a48", "p": 2, "rc": "3a3a34", "roof": "flat", "tall": 3.0})
	p.room("ld_lodge", NAME.lodge, x + 1, z + 7, 10, 5, Color("6a2a30"), 15, Color("6a4a34"), 17)
	Closed.area(p, "ld_lodge", Rect2i(x + 1, z + 1, 10, 6), {"door": [x + 5, z + 7, 0], "id": "ld_slot", "name": "The door with the slot", "wide": 2, "c": "3a2418", "t": "SHH", "tb": "c8a040", "tc": "2a1a10",
		"verb": "Knock", "who": SLOT, "answer": ASKED, "reply": TRIED, "says": ["There's a slot. There's an EYE in the slot. It's a very well read eye."]})
	p.door(x + 5, z + 12, 0, {"id": "ld_d_lodge", "name": NAME.lodge, "c": "4a3020"})
	for i: int in [x + 2, x + 8]: p.window(i, z + 12, 0, 2)
	_welcome(p, x + 5.5, z + 12, "WHO?")
	p.put("board", x + 6.0, z + 12.1, 0, {"t": "LADLE", "w": 4.0, "c": "2a2420", "tc": "e8c050", "px": 0.5, "glow": "ffe0a0"}, {"free": true})
	for i in 4:
		p.put("ld_grand", x + [2.2, 3.4, 8.7, 9.9][i], z + 7.07, 0, {"n": i}, u("ld_grand%d" % i, "A Grand Ladle", ["\"GRAND LADLE, 1904 TO 1911.\" He's holding it like a sword.", "\"GRAND LADLE, 1911 TO 1911.\" It doesn't say what happened. It says \"SEE BELOW\". There's no below.",
			"\"GRAND LADLE, 1912 TO 1968.\" He's the same age in all of it. It's one PICTURE, but still.", "\"GRAND LADLE, 1968.\" There's no end on it. Either he's still in there, or they ran out of brass."][i], {"free": true, "reach": 1.6})).set_meta("wall", true)
	p.put("ld_coats", x + 1.5, z + 9.4, 90, {}, u("ld_coats", "The hats", "Nine hooks. Nine hats, all the same. With a tassel. I tried to work out who's in there from the hats. They've THOUGHT of that."))
	p.put("guestbook", x + 9.8, z + 10.2, 0, {}, u("ld_book", "The visitors' book", "\"NAME. DATE. PUNCH.\" Under \"PUNCH\", everybody's put \"YES\"."))
	p.put("armchair", x + 3.2, z + 10.6, 180, {"c": "5a2a24"})
	p.put("tube", x + 6.0, z + 9.5, 0, {"lc": "ffcf90"}, {"free": true})


# ================================================================ the factories

static func _yard(p: Place, x: int, z: int, w: int, d: int) -> void: p.ground(x, z, w, d, Color("7c7a74"), 13)


## Shut since 1971. He can walk round the yard, and that's all he'll ever get.
static func _works(p: Place, x: int, z: int) -> void:
	var f := z + 19 # where the front is
	_yard(p, x, f, 48, 11)
	for r: Array in [[3, 2, 7, 3], [20, 5, 11, 2], [36, 1, 5, 6]]: p.ground(x + r[0], f + r[1], r[2], r[3], Color("6a7048"), 6) # it's growing back
	Closed.building(p, "ld_works", Rect2i(x + 1, z + 1, 46, 18), {"c": "8a5a48", "p": 2, "rc": "4a4440", "roof": "flat", "tall": 4.8, "doors": [
		[x + 21, f, 0, "ld_w_main", {"name": "The big doors", "style": "shutter", "wide": 4, "c": "7a6a58", "says": ["Welded. Somebody welded it. You don't weld a door because you're finished with it. You weld it because IT'S not.", "I shook it. It's not a door anymore. It's a wall that remembers."]}],
		[x + 34, f, 0, "ld_w_side", {"name": "Where there was a door", "bricked": true, "says": ["There was a door here. They bricked it up. They used NICER bricks.", "It's bricked. I said hello to it. You never know who's leaning on the other side."]}]]})
	p.put("ld_boards", x, f + 0.07, 0, {}, {"free": true})
	p.put("ld_faded", x + 23.0, f + 0.08, 0, {"t": "PUDDING"}, {"free": true})
	p.put("ld_stack", x + 40.0, z + 13.0, 0, {}, {"free": true})
	p.put("ld_stack", x + 8.0, z + 14.0, 0, {"tall": 4.0}, {"free": true})
	p.put("ld_vents", x + 28.0, z + 9.0, 0, {}, {"free": true, "y": 4.8})
	p.put("ld_lit", x + 12.0, f + 0.1, 0, {}, u("ld_window", "A window", "Boards. There's a gap in them. It's dark in there. It's a very TIDY dark.", {"free": true, "reach": 1.7}))
	p.put("ld_vat", x + 17.4, f + 4.0, 20, {}, u("ld_vat", "A vat, on its side", "It says \"BUTTERSCOTCH\". You could park a car in it. Somebody has. There's a mirror."))
	p.put("ld_spoon", x + 41.0, f + 4.2, 0, {}, u("ld_spoon", "A very big spoon", "It's nine feet long. It's bent. It stirred something that didn't want stirring."))
	p.put("ld_drums", x + 4.0, f + 6.6, 0, {}, u("ld_w_drums", "Old drums", "They're empty. I knocked on all five. The fourth one's empty a bit too quickly."))
	for q: Array in [[0, 21], [25, 23]]: p.put("ld_fence", x + q[0] + q[1] / 2.0, f + 10.6, 0, {"w": q[1]})
	p.put("sign", x + 20.0, f + 10.0, 0, {"t": "OUT", "w": 1.2, "h": 0.8, "y": 1.2, "px": 0.5, "c": "c8a040", "tc": "2a2420"}, u("ld_keepout", "Sign", "It said \"KEEP OUT\". The \"KEEP\"'s fallen off. So now it's just advice.", {"reach": 1.3}))
	for q: Array in [[2.0, 3.6], [28.6, 2.0], [46.0, 8.4], [33.0, 7.6]]: p.put("bush", x + q[0], f + q[1])


static func _lids(p: Place, x: int, z: int) -> void:
	var f := z + 17
	_yard(p, x, f, 56, 11)
	Closed.building(p, "ld_lids", Rect2i(x + 1, z + 1, 54, 16), {"c": "8a98a0", "p": 9, "rc": "5a6068", "roof": "flat", "tall": 4.2, "windows": [[x + 2, f, 0, 5], [x + 44, f, 0, 9]], "doors": [
		[x + 9, f, 0, "ld_l_door", {"name": "The staff door", "style": "steel", "c": "4a5a6a", "t": "STAFF", "verb": "Knock", "who": HAND, "answer": ["WHAT?", "I CAN'T HEAR YOU! IT'S THE LIDS!", "COME BACK WHEN IT'S QUIET! IT'S NEVER QUIET!"]}],
		[x + 20, f, 0, "ld_l_dock", {"name": "The loading door", "style": "shutter", "wide": 4, "c": "9aa4a8", "says": ["Forty trucks a week go in there. They come out full. I've never seen anybody buy a lid.", "Lids. They only do lids. So somebody, somewhere, is sitting on all the jars."]}],
		[x + 27, f, 0, "ld_l_dock2", {"name": "The other loading door", "style": "shutter", "wide": 4, "c": "9aa4a8", "says": ["It's the same as the other one. That's how you can tell it's important."]}]]})
	p.put("board", x + 14.6, f + 0.1, 0, {"t": "LIDS", "w": 5.0, "y": 3.2, "c": "2a4a6a", "tc": "f0f4f0", "px": 0.8}, {"free": true})
	for q: Array in [[12.0, 6.0], [32.0, 5.0], [47.0, 7.0]]: p.put("ld_vents", x + q[0], z + q[1], 0, {}, {"free": true, "y": 4.2})
	p.put("ld_truck", x + 22.0, f + 3.4, 0, {"c": "2a4a6a", "t": "LIDS"}, u("ld_l_truck", "A truck", "It says \"LIDS\". The back's open a crack. It's lids. ...I had my whole face ready."))
	p.put("ld_truck", x + 36.0, f + 6.0, 90, {"c": "2a4a6a", "t": "LIDS"})
	p.put("ld_drums", x + 41.4, f + 2.0, 0, {}, u("ld_l_drums", "Drums", "\"THIS WAY UP.\" They're drums. They're the same BOTH ways. Somebody's hiding something, or somebody's very careful."))
	p.put("bench", x + 5.0, f + 1.0, 0)
	for i: float in [14.0, 40.0]: p.put("lamppost", x + i, f + 9.0)


static func _boxes(p: Place, x: int, z: int) -> void:
	var f := z + 10
	_yard(p, x, f, 58, 6)
	p.ground(x + 57, z - 2, 2, 12, Color("7c7a74"), 13) # round from Skillet Road, which is behind it
	Closed.building(p, "ld_boxes", Rect2i(x + 1, z + 3, 56, 7), {"c": "b89a6a", "p": 13, "rc": "6a5a48", "roof": "flat", "tall": 3.4, "windows": [[x + 24, f, 0, 7], [x + 46, f, 0, 8]], "doors": [
		[x + 3, f, 0, "ld_b_dock", {"name": "The loading door", "style": "shutter", "wide": 4, "c": "a8744a", "says": ["They make boxes. The boxes go out in a bigger box. I followed one once. It went to a box shop.", "I asked what goes in them. They said \"whatever you like\". That's a lot of pressure."]}],
		[x + 20, f, 0, "ld_b_door", {"name": "The office door", "c": "6a4a30", "says": ["There's a bell. It says \"RING FOR BOXES\". I don't need boxes. I walked away. It was hard."]}]]})
	p.put("board", x + 13.6, f + 0.1, 0, {"t": "BOXES", "w": 6.0, "y": 2.7, "c": "7a4a2a", "tc": "ffe8c0", "px": 0.8}, {"free": true})
	for q: float in [10.0, 40.0]: p.put("ld_vents", x + q, z + 7.0, 0, {}, {"free": true, "y": 3.4})
	p.put("ld_flat", x + 12.4, f + 1.6, 0, {}, u("ld_b_flat", "Flat boxes", "A thousand boxes, and not one of them's a box yet. They're just waiting to be told."))
	p.put("ld_truck", x + 5.0, f + 3.2, 0, {"c": "7a4a2a", "t": "BOXES"}, u("ld_b_truck", "A truck", "It's a box. With wheels. Full of boxes. Who's shipping the boxes to the boxes?"))
	p.put("ld_bigbox", x + 37.6, f + 2.4, 0, {}, u("ld_b_big", "A very big box", "It's the first one they ever made. \"DO NOT OPEN.\" It's been here since 1922. Everybody walks past it. EVERYBODY."))


# ================================================================ the trailer park

static func _park(p: Place, x: int, z: int) -> void:
	for r: Array in [[0, 10, 104, 5], [0, 24, 104, 5], [0, 10, 3, 19], [94, 10, 4, 30]]: p.ground(x + r[0], z + r[1], r[2], r[3], Color("8a8272"), 13)
	var lit_up: Array = []
	p.set_meta("ld_lit_up", lit_up)
	for i in HOMES.size():
		var q: Array = HOMES[i]
		var tx: float = x + q[0] + 4.5
		var tz: float = z + q[1] + 1.5
		p.put("ld_trailer", tx, tz, 0, {"c": q[2], "trim": q[3], "n": i})
		var lamps := p.put("ld_lamps", tx, tz, 0, {}, {"free": true})
		lamps.visible = false
		lit_up.append(lamps)
		p.put("ld_spot", tx + 1.5, tz + 2.0, 0, {}, u("ld_t%d" % i, "Number %d" % (i + 1), HUSH[0], {"free": true, "reach": 1.4}))
		var o := {"verb": "Knock", "says": HUSH, "who": "Number %d" % (i + 1)}
		if not q[4].is_empty(): o.answer = q[4]
		p.things["ld_t%d" % i].closed = o
	for q: Array in [["lawnchair", 9.4, 9.2, 0], ["bbq", 13.2, 9.2, 0], ["ld_flamingo", 3.6, 9.4, 20], ["ld_flamingo", 4.5, 9.0, -30], ["doghouse", 27.0, 8.4, 0], ["ld_tire", 29.6, 9.2, 0], ["ld_line", 40.0, 8.4, 0], ["birdbath", 53.4, 8.6, 0], ["mower", 65.6, 8.6, 30],
		["ld_tire", 79.0, 9.0, 0], ["lawnchair", 87.4, 9.2, 0], ["lawnchair", 88.4, 9.3, -20], ["gnome", 16.8, 22.4, 0], ["ld_tire", 3.4, 22.6, 0], ["ld_line", 45.6, 20.6, 0], ["ld_flamingo", 55.4, 22.4, 0], ["ld_flamingo", 82.0, 22.4, 200], ["bin", 14.0, 22.2, 0], ["bin", 66.6, 22.2, 0],
		["dish", 27.2, 20.4, 200], ["bbq", 50.0, 21.0, 0], ["lamppost", 14.4, 16.0, 0], ["lamppost", 40.4, 16.0, 0], ["lamppost", 66.4, 16.0, 0], ["lamppost", 27.4, 30.2, 0], ["lamppost", 79.4, 30.2, 0], ["tree", 26.8, 3.0, 0], ["tree", 53.0, 3.4, 0], ["tree", 48.0, 34.0, 0], ["tree", 12.0, 35.0, 0],
		["tree", 100.6, 18.4, 0], ["bench", 45.0, 32.6, 180], ["tree", 70.0, 35.0, 0], ["bush", 30.0, 36.0, 0], ["bush", 84.0, 35.4, 0]]:
		p.put(q[0], x + q[1], z + q[2], q[3])
	for q: Array in [[34.0, 12.0, 90, "7a8a6a"], [60.0, 12.0, 270, "8a94a4"], [21.0, 26.6, 270, "a86a4a"], [75.0, 26.6, 90, "c8b070"]]: p.put("car", x + q[0], z + q[1], q[2], {"c": q[3]})
	p.put("ld_mailbox", x + 91.4, z + 31.0, 0, {}, u("ld_mail", "The mailboxes", "Thirteen mailboxes. Number six is full. Number six is always full. It's all from number six."))
	p.put("sign", x + 101.0, z + 37.4, 0, {"t": "SHADY", "w": 3.4, "h": 1.0, "y": 1.3, "px": 0.62, "c": "3a6a4a", "tc": "fff0c0"}, u("ld_shady", "Sign", "\"SHADY ACRES.\" They put it on a sign. You'd think they'd whisper."))


# ================================================================ the field

const FIELD := Vector2i(39, 28)


## Which of its tiles are trodden flat: a big round, a ring round that, a long straight handle, and the little round at the end of it. And
## the way in, which is somebody's boots.
static func flat(i: int, j: int) -> bool:
	var a := Vector2(i + 0.5, j + 0.5)
	var far := a.distance_to(Vector2(11, 12))
	return far < 5.0 or far > 7.2 and far < 9.0 or j in [11, 12] and i >= 15 and i < 32 or a.distance_to(Vector2(33, 12)) < 2.6 or i in [32, 33] and j > 12


static func _field(p: Place, x: int, z: int) -> void:
	var s := FIELD
	p.ground(x, z, s.x, s.y, Color("7a6a40"), 6)
	var up: Array = []
	for j in range(1, s.y - 3):
		var from := -1
		for i in range(1, s.x):
			var here := i < s.x - 1 and not flat(i, j)
			if flat(i, j): p.ground(x + i, z + j, 1, 1, Color("c0a860"), 15)
			if here:
				up.append(Vector2(i + 0.5, j + 0.5))
				if from < 0: from = i
			elif from >= 0: # a row at a time
				p.block(Vector3(x + (from + i) / 2.0, 0, z + j + 0.5), Vector3(i - from, 1, 1))
				from = -1
	for cx in range(0, s.x, 16):
		for cz in range(0, s.y, 16):
			var l := up.filter(func(q: Vector2) -> bool: return int(q.x) / 16 == cx / 16 and int(q.y) / 16 == cz / 16)
			if not l.is_empty(): p.add_child(_corn(l, Vector3(x, 0, z)))
	p.put("ld_tower", x + 28.0, z + 26.2, 0, {}, u("ld_tower", "A lookout", "", {"reach": 1.6}))
	p.put("ld_plank", x + 35.4, z + 26.0, 0, {}, u("ld_plank", "A plank, and some rope", "A plank and a rope. Somebody left them here, so we'd think it was done with a plank and a rope."))
	p.put("sign", x + 30.6, z + 26.2, 0, {"t": "NO", "w": 1.0, "h": 0.8, "y": 1.1, "px": 0.5, "c": "d8c8a0", "tc": "7a2a20"}, u("ld_no", "Sign", "\"NO.\" That's all it says. The farmer's had a LOT of people ask."))


## All the corn in a corner of the field, in one go. Pattern 23 goes to straw in the fall.
static func _corn(l: Array, at: Vector3) -> MultiMeshInstance3D:
	var m := Kit.Mesher.new()
	for i in 3:
		var a := Vector3([-0.28, 0.26, 0.02][i], 0, [-0.2, 0.05, 0.3][i])
		m.bar(a, a + Vector3(0.03, 1.75, 0), 0.025, Color("7a9a4a"), 23, 0, 3)
		for j in 4:
			m.at(a + Vector3(0, 0.35 + j * 0.34, 0), Vector3(0, j * 137 + i * 50, 0)).quad(Vector3(0, 0, -0.05), Vector3(0, 0, 0.05), Vector3(0.42, 0.22, 0.02), Vector3(0.42, 0.22, -0.02), Color("6a8c3c").lightened(j * 0.04), 23)
			m.quad(Vector3(0, 0, 0.05), Vector3(0, 0, -0.05), Vector3(0.42, 0.22, -0.02), Vector3(0.42, 0.22, 0.02), Color("5c7c34").lightened(j * 0.04), 23).at()
		m.box(a + Vector3(0.03, 1.8, 0), Vector3(0.07, 0.2, 0.07), Color("d8c070"))
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = m.done()
	mm.instance_count = l.size()
	for i in l.size():
		var n := absi(hash(l[i]))
		mm.set_instance_transform(i, Transform3D(Basis(Vector3.UP, n % 4 * PI / 2.0).scaled(Vector3(1, 0.9 + n % 7 * 0.035, 1)), at + Vector3(l[i].x, 0, l[i].y)))
	var out_ := MultiMeshInstance3D.new()
	out_.multimesh = mm
	out_.material_override = Kit.solid
	return out_


# ================================================================ who's there, and what's on

static func people(p: Place) -> void:
	if p.has_meta("ld_church") and not p.folk.has(PASTOR):
		var a: Vector2i = p.get_meta("ld_church")
		p.person(PASTOR, a.x + 4.6, a.y + 9.8, 160)
	if p.has_meta("ld_park") and not p.folk.has(DARLENE):
		var a: Vector2i = p.get_meta("ld_park")
		p.person(DARLENE, a.x + 10.8, a.y + 9.4, 20)
	_lights(p)


static func _lights(p: Place) -> void:
	if p.has_meta("ld_park"):
		var l: Array = p.get_meta("ld_lit_up")
		for i in l.size(): # number six never goes to bed
			(l[i] as Node3D).visible = G.hour >= 17.5 + i % 3 * 0.4 and G.hour < 21.8 + i * 0.15 or i == 5 and (G.hour >= 17.5 or G.hour < 7.0)
	if p.has_meta("ld_works"): p.things.ld_window.node.visible = lit()


## The window at the old works. A little past two, and only for a while.
static func lit() -> bool: return G.hour >= 2.0 and G.hour < 2.8


static var _wait := 0.0

static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.5
	_lights(g.place)


static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	if not TALK.has(who) or Neighbors.ready(who) != "": return false
	s.g.face(s.g.place.folk[who], s.g.norb)
	var i := int(box().get("t_" + who, 0))
	box()["t_" + who] = i + 1
	await s.g.talk(Regulars.says(who, TALK[who], i + 1))
	return true


static func verb(id: String) -> String: return {"ld_rope": "Ring the bell", "ld_tower": "Climb up"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"ld_rope":
			var n := int(box().get("bell", 0))
			box()["bell"] = n + 1
			Sound.play("bell", 0.0, 0.5)
			g.bark(["DONG. That's me. That's all of town that heard me.", "DONG. Somebody out there just looked at their watch.", "DONG. I could stop. I'm not going to.", "DONG. A pigeon left. It'll be back. It knows me."][n % 4])
			return true
		"ld_tower":
			await g.play(View.new())
			if not box().get("up", false):
				box()["up"] = true
				await g.talk([["Norb", "It's a circle. With a ring around it. And a long, straight..."], ["Norb", "It's a spoon."], ["Norb", "They came four hundred light years, and they want dessert."]])
				G.save()
			else: g.bark("Still a spoon. I waved. You've got to be polite.")
			return true
		"ld_board":
			g.bark(BOARD[int(G.seconds / 600.0) % BOARD.size()])
			return true
		"ld_window":
			if lit():
				g.bark("There's a LIGHT on. In there. ...Somebody's reading. You can tell. It's a reading light.")
				return true
	return false


## What the field looks like from up there.
class View extends Mini:
	var corn: Scenery

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		if not e.is_action_pressed("g_back") and not pressed(e): return
		end(1.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("FROM UP HERE", "%s to climb down." % Controls.key("use"))
		var s: Vector2i = Landmarks.FIELD
		var k := minf((area.size.x - 80.0) / s.x, (area.size.y - 110.0) / s.y)
		var o := area.position + Vector2((area.size.x - k * s.x) / 2.0, 66)
		if corn == null:
			corn = Scenery.new(self, Vector2(s) * k, 0, {"tilt": 80.0})
			var snow := Looker.white() # it lies in the circle. Corn (23) goes to straw, and doesn't fall like leaves (20)
			var straw := maxf(Seasons._of(Seasons.STRAW, Seasons.at()), Seasons._of(Seasons.TURNED, Seasons.at()))
			corn.sheltered().ground(Color("dce4ec") if snow else Color("d8c078"), 0 if snow else 12)
			var w := k / 75.0
			for j in s.y:
				for i in s.x:
					if Landmarks.flat(i, j): continue
					var edge := i == 0 or j == 0 or i == s.x - 1 or j >= s.y - 3
					var n := absi(hash(Vector2i(i, j))) % 5
					var at := corn.floor_at((i + 0.5) * k, (j + 0.5) * k)
					if edge: corn.m.box(at + Vector3(0, 0.03, 0), Vector3(w, 0.06, w * 1.02), Color("c4ced8") if snow else Color("8a7a4c"), 0 if snow else 6)
					else: corn.m.box(at + Vector3(0, 0.1, 0), Vector3(w, 0.2, w * 1.02), Color("5a7a38").lerp(Color("7a6238"), straw).darkened(n * 0.05), 23).ball(at + Vector3(0, 0.2, 0), Vector3(w * 0.5, 0.05 + 0.02 * n, w * 0.5), Color("6e9044").lerp(Color("a08450"), straw).darkened(n * 0.05), 23, 0, 4, 7)
		corn.show(self, o)


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: landmarks, " + t)
	if not Streets.out("church"): return print("landmarks: they aren't out yet")
	var s := g.story
	await g.go("pudding", "porch")
	for q: Array in [["church", "ld_d_church"], ["lodge", "ld_d_lodge"], ["works", "ld_vat"], ["lids", "ld_l_truck"], ["boxes", "ld_b_flat"], ["park", "ld_t5"], ["field", "ld_tower"]]:
		if not g.place.has_meta("ld_" + q[0]) or not g.place.things.has(q[1]): bad.call("there's no " + q[0])
		elif g.place.path(Vector3(56, 0, 62), g.place.nearest_free(g.place.things[q[1]].at)).is_empty(): bad.call("he can't walk to the " + q[0])
	for w: String in TALK:
		if not g.place.folk.has(w): bad.call("no " + w)
		else:
			for i in Regulars.turns(w, TALK[w]): await s.use("@" + w)
	for id: String in g.place.things.keys():
		if id.begins_with("ld_") and not id.begins_with("ld_d_"):
			for i in 2: await s.use(id)
	if not box().get("up", false) or int(box().get("bell", 0)) != 2: bad.call("the lookout or the bell doesn't work")
	g.set_hour(2.4, true)
	_lights(g.place)
	if not g.place.things.ld_window.node.visible: bad.call("nobody's reading at the old works")
	g.set_hour(12.0, true)
	_lights(g.place)
	if g.place.things.ld_window.node.visible: bad.call("they're reading at noon")


# ================================================================ what it's made of

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ld_"): return false
	const WOOD := Color("7a5636")
	const DARK := Color("4a3424")
	const TIN := Color("a8acb0")
	const GOLD := Color("d8a83a")
	const RUST := Color("8a5236")
	match kind:
		"ld_steeple":
			m.size = v(2.0, 4.6, 2.0)
			m.box(v(0, 1.3, 0), v(1.9, 2.8, 1.9), Color("e8e2d4"), 9)
			for q: Array in [[0, 0.96, 0], [0.96, 0, 90]]: # where the bell is
				m.box(v(q[0], 1.9, q[1]), v(1.0 if q[2] == 0 else 0.04, 1.1, 0.04 if q[2] == 0 else 1.0), Color("2a2c34"))
				m.at(v(q[0] * 1.02, 1.62, q[1] * 1.02)).cyl(Vector3.ZERO, 0.3, 0.14, 0.44, GOLD).at()
			m.box(v(0, 2.74, 0), v(2.2, 0.14, 2.2), Color("d8d0bc"))
			m.at(v(0, 2.8, 0), v(0, 45, 0)).cyl(Vector3.ZERO, 1.5, 0.04, 2.5, Color("4a5058"), 0, 0, 4).at()
			m.bar(v(0, 5.2, 0), v(0, 5.9, 0), 0.035, GOLD).ball(v(0, 6.0, 0), v(0.15, 0.2, 0.06), GOLD)
		"ld_glass":
			m.size = Vector3.ZERO
			m.box(v(0, 1.5, 0), v(3.0, 1.9, 0.05), DARK)
			var cs := ["4a7ac8", "6a9ad8", "e8c050", "e8864a", "c84a5a", "5aa86a"]
			for i in 12: # rays, from the dish out
				var a := deg_to_rad(8 + i * 15.0)
				var b := deg_to_rad(21 + i * 15.0)
				m.quad(v(cos(b) * 0.4, 1.2 + sin(b) * 0.3, 0.035), v(cos(a) * 0.4, 1.2 + sin(a) * 0.3, 0.035), v(cos(a) * 1.35, 1.2 + sin(a) * 1.12, 0.035), v(cos(b) * 1.35, 1.2 + sin(b) * 1.12, 0.035), Color(cs[i % 3]), 0, 0.45)
			m.box(v(0, 1.08, 0.04), v(0.9, 0.34, 0.03), Color(cs[4]), 0, 0.4).box(v(0, 1.27, 0.045), v(1.02, 0.07, 0.03), Color(cs[2]), 0, 0.5)
			for i in 6: m.box(v(-1.2 + i * 0.48, 0.72, 0.04), v(0.36, 0.24, 0.03), Color(cs[(i + 3) % 6]), 0, 0.35)
			m.light(v(0, 1.5, 0.9), Color("ffd8a0"), 0.5, 4.0)
		"ld_lectern":
			m.size = v(0.7, 1.2, 0.5)
			m.box(v(0, 0.5, 0), v(0.5, 1.0, 0.34), WOOD, 1).box(v(0, 0.04, 0), v(0.7, 0.08, 0.5), DARK, 1)
			m.at(v(0, 1.08, 0), v(18, 0, 0)).box(Vector3.ZERO, v(0.72, 0.06, 0.5), WOOD, 1).box(v(0, 0.04, 0), v(0.3, 0.02, 0.36), Color("f4ecd8")).at()
		"ld_potluck":
			m.size = v(3.4, 0.9, 0.9)
			m.box(v(0, 0.74, 0), v(3.4, 0.05, 0.9), Color("e8e4dc")).box(v(0, 0.6, 0.44), v(3.4, 0.26, 0.02), Color("c8505a"), 15)
			for x: float in [-1.55, 1.55]: m.box(v(x, 0.36, 0), v(0.06, 0.72, 0.7), TIN)
			var beans := ["7a4a2a", "6a7a3a", "8a3a2a", "a86a3a", "5a3a2a", "7a8a4a", "e8d088", "8a4a2a", "6a4a2a", "7a5a2a", "e8a0a8"]
			for i in 11:
				var at: Vector3 = v(-1.48 + i * 0.296, 0.77, 0.2 if i % 2 else -0.18)
				m.cyl(at, 0.13, 0.16, 0.12, Color(["d8d8e0", "5a7ab0", "c89a5a"][i % 3])).cyl(at + Vector3(0, 0.1, 0), 0.14, 0.12, 0.05, Color(beans[i]))
		"ld_rope":
			m.size = v(0.2, 2.4, 0.2)
			m.bar(v(0, 0.5, 0), v(0, 2.55, 0), 0.03, Color("d8c8a0"))
			for i in 3: m.cyl(v(0, 0.62 + i * 0.22, 0), 0.055, 0.055, 0.12, Color("b83a3a"))
			m.ball(v(0, 0.48, 0), v(0.07, 0.09, 0.07), Color("d8c8a0"))
		"ld_grand":
			m.size = Vector3.ZERO
			var n: int = o.get("n", 0)
			m.box(v(0, 1.55, 0), v(0.78, 0.98, 0.05), GOLD).box(v(0, 1.55, 0.02), v(0.64, 0.84, 0.03), Color(["3a4a3a", "3a3a4a", "4a3a3a", "2a2a30"][n]))
			m.box(v(0, 1.3, 0.04), v(0.42, 0.34, 0.02), Color("2a2430")).ball(v(0, 1.58, 0.04), v(0.12, 0.15, 0.03), Color(["e0b090", "c89070", "e8c0a0", "a87858"][n]))
			m.box(v(0, 1.72, 0.05), v(0.26, 0.1, 0.03), Color("8a2a34")) # the hat
			if n != 1: m.box(v(0, 1.49, 0.065), v([0.2, 0.0, 0.14, 0.24][n], 0.05, 0.02), Color("d8d0c0"))
			m.bar(v(0.2, 1.24, 0.06), v(0.2, 1.62, 0.06), 0.015, TIN).ball(v(0.2, 1.65, 0.06), v(0.05, 0.05, 0.02), TIN)
			m.box(v(0, 0.98, 0.01), v(0.4, 0.09, 0.03), GOLD)
		"ld_coats":
			m.size = v(3.0, 1.8, 0.4)
			m.box(v(0, 1.5, -0.12), v(3.0, 0.16, 0.05), WOOD, 1)
			for x: float in [-1.45, 1.45]: m.box(v(x, 0.75, -0.12), v(0.08, 1.5, 0.08), WOOD, 1)
			m.box(v(0, 0.3, 0), v(3.0, 0.08, 0.36), WOOD, 1)
			for i in 9:
				var x := -1.32 + i * 0.33
				m.cyl(v(x, 1.4, 0.02), 0.13, 0.1, 0.2, Color("8a2a34")).bar(v(x, 1.61, 0.02), v(x + 0.13, 1.42, 0.08), 0.014, GOLD)
		"ld_boards": # every window it's got
			m.size = Vector3.ZERO
			for x: float in [3.0, 6.0, 9.0, 12.0, 15.0, 31.0, 38.6, 41.6, 44.6]:
				m.box(v(x, 1.7, 0), v(1.7, 1.9, 0.03), Color("26221f"))
				for i in 5: m.at(v(x, 0.98 + i * 0.37, 0.04), v(0, 0, ((int(x) * 7 + i * 5) % 9 - 4) * 1.6)).box(Vector3.ZERO, v(1.86, 0.27, 0.04), Color("8a7458").darkened((int(x) + i) % 3 * 0.09), 1).at()
		"ld_lit": # somebody's in, or something is
			m.size = Vector3.ZERO
			m.box(v(0, 1.53, 0), v(1.5, 0.09, 0.03), Color("ffd890"), 0, 1.6).light(v(0, 1.5, 0.6), Color("ffcf80"), 0.7, 3.0)
		"ld_faded":
			m.size = Vector3.ZERO
			m.box(v(0, 3.6, 0), v(9.6, 1.4, 0.03), Color("c8b48a"), 2)
			m.say(v(0, 3.6, 0.03), Vector3.ZERO, o.get("t", "PUDDING"), 1.25, Color("7a4a34"))
		"ld_stack":
			m.size = Vector3.ZERO
			var h: float = 5.0 + o.get("tall", 5.5)
			m.cyl(Vector3.ZERO, 1.0, 0.72, h, Color("8a5444"), 2, 0, 16)
			for y: float in [h * 0.75, h - 0.3]: m.cyl(v(0, y, 0), 0.86, 0.86, 0.26, Color("d8d0c0"), 0, 0, 16)
			m.cyl(v(0, h + 0.01, 0), 0.6, 0.6, 0.02, Color("181614"))
		"ld_fence":
			var w: float = o.get("w", 10)
			m.size = v(w, 1.6, 0.2)
			for i in int(w) + 1: m.bar(v(i - w / 2, 0, 0), v(i - w / 2, 1.6, 0), 0.03, TIN)
			m.bar(v(-w / 2, 1.58, 0), v(w / 2, 1.58, 0), 0.02, TIN)
			for i in int(w * 3):
				var x := -w / 2 + i / 3.0
				for e: float in [0.0, 0.33]: m.bar(v(x + e, 0.05, 0), v(x + 0.33 - e, 1.55, 0), 0.007, TIN, 0, 0, 3)
		"ld_vat":
			m.size = v(3.2, 2.0, 2.2)
			m.at(v(1.5, 1.0, 0), v(0, 0, 90)).cyl(Vector3.ZERO, 1.0, 1.0, 3.0, Color("b89a6a"), 0, 0, 18)
			for y: float in [0.3, 1.5, 2.6]: m.cyl(v(0, y, 0), 1.04, 1.04, 0.12, RUST, 0, 0, 18)
			m.at()
			m.at(v(-1.52, 1.0, 0), v(0, 0, 90)).cyl(Vector3.ZERO, 0.88, 0.88, 0.02, Color("2a2018"), 0, 0, 18).at()
			for x: float in [-1.0, 1.0]: m.box(v(x, 0.1, 0.8), v(0.3, 0.2, 0.4), DARK, 1)
		"ld_spoon":
			m.size = v(2.8, 0.5, 0.8)
			m.bar(v(-1.4, 0.12, 0.1), v(0.1, 0.5, 0), 0.07, TIN).bar(v(0.1, 0.5, 0), v(0.95, 0.22, 0), 0.07, TIN)
			m.ball(v(1.25, 0.2, 0), v(0.46, 0.14, 0.34), TIN).ball(v(1.25, 0.28, 0), v(0.36, 0.08, 0.25), Color("5a4a34"))
		"ld_vents":
			m.size = v(3.0, 1.4, 1.2)
			for i in 3: m.cyl(v(-1.2 + i * 1.2, 0, 0), 0.26, 0.26, 0.9, TIN).cyl(v(-1.2 + i * 1.2, 0.95, 0), 0.4, 0.1, 0.26, TIN.darkened(0.15))
		"ld_truck":
			m.size = v(2.0, 2.4, 4.8)
			var c := Color(o.get("c", "2a4a6a"))
			m.box(v(0, 1.42, -0.7), v(1.96, 1.9, 3.3), Color("e4e0d4")).box(v(0, 0.42, -0.2), v(1.7, 0.2, 4.4), Color("2a2a2c"))
			m.soft(v(0, 1.02, 1.6), v(1.84, 1.3, 1.2), 0.14, c).box(v(0, 1.38, 2.18), v(1.5, 0.46, 0.08), Color("2a3a48"))
			for x: float in [-0.93, 0.93]:
				m.box(v(x, 1.36, 1.66), v(0.04, 0.42, 0.6), Color("2a3a48"))
				for z: float in [-1.7, 1.5]: m.at(v(x, 0.36, z), v(0, 0, 90)).cyl(v(0, -0.12, 0), 0.36, 0.36, 0.24, Color("1c1c1e"), 0, 0, 14).cyl(v(0, -0.13, 0), 0.16, 0.16, 0.26, TIN).at()
				m.box(v(x * 0.7, 0.7, 2.2), v(0.26, 0.18, 0.05), Color("f8f0c8"), 0, 0.2)
			m.box(v(0.99, 1.5, -0.7), v(0.02, 0.7, 2.6), c).say(v(1.01, 1.5, -0.7), v(0, 90, 0), o.get("t", "LIDS"), 0.6, Color("fff4e0"))
			m.say(v(0, 2.1, 0.96), Vector3.ZERO, o.get("t", "LIDS"), 0.34, c)
		"ld_drums":
			m.size = v(1.9, 1.7, 1.2)
			for q: Array in [[-0.6, 0, -0.25], [0, 0, 0.2], [0.6, 0, -0.2], [-0.3, 0.86, 0], [0.32, 0.86, 0]]:
				m.cyl(v(q[0], q[1], q[2]), 0.29, 0.29, 0.84, Color("3a6a9a") if q[1] == 0 else Color("c8803a"), 0, 0, 14)
				for y: float in [0.27, 0.55]: m.cyl(v(q[0], q[1] + y, q[2]), 0.305, 0.305, 0.04, Color("2a4a6a"), 0, 0, 14)
		"ld_flat":
			m.size = v(1.7, 1.3, 1.1)
			for x: float in [-0.6, 0, 0.6]: m.box(v(x, 0.07, 0), v(0.14, 0.14, 1.1), WOOD, 1)
			for i in 12: m.box(v((i * 7 % 3 - 1) * 0.02, 0.2 + i * 0.09, (i * 5 % 3 - 1) * 0.02), v(1.6, 0.08, 1.0), Color("c89a62").darkened(i % 2 * 0.1))
			for x: float in [-0.4, 0.4]: m.box(v(x, 0.7, 0), v(0.05, 1.14, 1.07), Color("e8e0c8"))
		"ld_bigbox":
			m.size = v(2.3, 2.1, 2.0)
			m.box(v(0, 1.0, 0), v(2.3, 2.0, 2.0), Color("c0905a")).box(v(0, 2.005, 0), v(0.3, 0.02, 2.02), Color("e0c898")).box(v(0, 1.75, 1.005), v(0.3, 0.5, 0.02), Color("e0c898"))
			m.say(v(0, 0.95, 1.02), Vector3.ZERO, "1922", 0.7, Color("5a3a22"))
		"ld_trailer":
			m.size = v(9.0, 2.6, 3.0)
			var c := Color(o.get("c", "d8d2c0"))
			var t := Color(o.get("trim", "4a8a90"))
			var n: int = o.get("n", 0)
			m.box(v(0, 0.24, 0), v(8.7, 0.48, 2.7), Color("6a665e"), 8)
			m.soft(v(0, 1.44, 0), v(9.0, 2.0, 3.0), 0.16, c, 9)
			m.box(v(0, 2.46, 0), v(9.1, 0.12, 3.1), Color("c8c8c4")).box(v(0, 0.98, 1.505), v(8.8, 0.26, 0.02), t)
			m.box(v(1.5, 1.32, 1.51), v(0.86, 1.72, 0.05), t.darkened(0.15)).box(v(1.5, 1.72, 1.54), v(0.4, 0.4, 0.02), Color("2a343c")).ball(v(1.82, 1.24, 1.56), v(0.05, 0.05, 0.05), GOLD)
			for x: float in [-3.3, -1.1, 3.4]:
				m.box(v(x, 1.62, 1.51), v(1.3, 0.74, 0.04), Color("f0ece0")).box(v(x, 1.62, 1.53), v(1.16, 0.6, 0.03), Color("2e3a44"))
				for e: float in [-0.44, 0.44]: m.box(v(x + e, 1.62, 1.55), v(0.24, 0.58, 0.02), t.lightened(0.35))
			for i in 2: m.box(v(1.5, 0.14 + i * 0.17, 1.95 - i * 0.24), v(1.1, 0.28 + i * 0.3 if i == 0 else 0.34, 0.32), Color("8a8478"), 13)
			m.loose = true
			if n % 3 == 0: # an awning
				for i in 7: m.box(v(-3.4 + i * 0.36, 2.12, 1.86), v(0.36, 0.05, 0.8), Color("f4f0e4") if i % 2 else t)
			if n % 3 == 1: m.bar(v(-3.0, 2.5, -0.4), v(-3.0, 3.6, -0.4), 0.02, TIN).bar(v(-3.4, 3.4, -0.4), v(-2.6, 3.4, -0.4), 0.016, TIN).bar(v(-3.3, 3.15, -0.4), v(-2.7, 3.15, -0.4), 0.016, TIN)
			if n % 3 == 2: m.box(v(3.0, 2.7, -0.5), v(0.9, 0.42, 0.8), TIN)
			m.loose = false
			m.at(v(-4.5, 0.4, 0), v(0, 0, 0)).bar(Vector3.ZERO, v(-0.6, 0, 0), 0.05, Color("3a3a3c")).at()
		"ld_lamps": # its windows, with somebody in
			m.size = Vector3.ZERO
			for x: float in [-3.3, -1.1]: m.box(v(x, 1.62, 1.565), v(0.62, 0.58, 0.015), Color("ffd890"), 0, 1.1)
			m.light(v(-2.2, 1.5, 2.6), Color("ffcf88"), 0.6, 4.0)
		"ld_spot": m.size = Vector3.ZERO
		"ld_flamingo":
			m.size = v(0.2, 0.9, 0.5)
			for x: float in [-0.04, 0.05]: m.bar(v(x, 0, 0), v(x, 0.46, 0), 0.012, Color("4a4a4c"))
			m.ball(v(0, 0.56, 0), v(0.12, 0.13, 0.22), Color("f07a9a")).bar(v(0, 0.6, 0.18), v(0, 0.86, 0.26), 0.035, Color("f07a9a")).bar(v(0, 0.86, 0.26), v(0, 0.82, 0.38), 0.035, Color("f07a9a")).bar(v(0, 0.82, 0.38), v(0, 0.74, 0.43), 0.025, Color("2a2424"))
		"ld_tire":
			m.size = v(0.9, 0.4, 0.9)
			for i in 14:
				var a := i * TAU / 14.0
				m.at(v(cos(a) * 0.36, 0.15, sin(a) * 0.36), v(0, -rad_to_deg(a), 0)).box(Vector3.ZERO, v(0.18, 0.28, 0.18), Color("f0ece4")).at()
			m.cyl(v(0, 0.02, 0), 0.3, 0.3, 0.2, Color("5a4030"), 0, 0, 12)
			for i in 5: m.bar(v(cos(i * 1.26) * 0.16, 0.2, sin(i * 1.26) * 0.16), v(cos(i * 1.26) * 0.2, 0.42, sin(i * 1.26) * 0.2), 0.012, Color("4a7a3a")).ball(v(cos(i * 1.26) * 0.2, 0.44, sin(i * 1.26) * 0.2), v(0.06, 0.05, 0.06), Color(["e85a5a", "f0c040", "f0ece4"][i % 3]))
		"ld_line":
			m.size = v(3.6, 1.8, 0.2)
			for x: float in [-1.8, 1.8]: m.bar(v(x, 0, 0), v(x, 1.8, 0), 0.04, WOOD)
			m.bar(v(-1.8, 1.72, 0), v(1.8, 1.72, 0), 0.01, Color("e8e4d8"))
			for i in 6: m.box(v(-1.4 + i * 0.56, 1.42 - i % 2 * 0.1, 0), v(0.42, 0.56 + i % 2 * 0.22, 0.02), Color(["e8e4dc", "8ab0c8", "e87a9a", "d8c080", "5a7a5a", "e8e4dc"][i]), 4 if i == 2 else 0)
		"ld_mailbox":
			m.size = v(4.3, 1.3, 0.4)
			for x: float in [-1.8, 0, 1.8]: m.box(v(x, 0.45, 0), v(0.09, 0.9, 0.09), WOOD, 1)
			m.box(v(0, 0.9, 0), v(4.3, 0.06, 0.4), WOOD, 1)
			for i in 13:
				var x := -1.93 + i * 0.322
				m.soft(v(x, 1.06, 0), v(0.26, 0.26, 0.4), 0.08, Color(HOMES[i][2]).darkened(0.1), 0, 0.0, 2, 8).box(v(x + 0.14, 1.12, 0.02), v(0.015, 0.16 if i in [1, 5] else 0.05, 0.05), Color("c83a30"))
				if i == 5:
					for j in 4: m.at(v(x - 0.05 + j * 0.03, 1.08, 0.24), v(10 - j * 9, 0, j * 14 - 20)).box(Vector3.ZERO, v(0.2, 0.02 + j * 0.01, 0.16), Color("f4f0e4")).at()
		"ld_tower":
			m.size = v(1.5, 2.6, 1.4)
			for x: float in [-0.65, 0.65]:
				for z: float in [-0.55, 0.55]: m.box(v(x, 1.2, z), v(0.1, 2.4, 0.1), WOOD, 1)
				m.bar(v(x, 0.2, -0.5), v(x, 1.5, 0.5), 0.035, WOOD)
			m.box(v(0, 1.6, 0), v(1.5, 0.08, 1.3), WOOD, 1)
			for z: float in [-0.58, 0.58]: m.box(v(0, 2.3, z), v(1.5, 0.1, 0.05), WOOD, 1)
			for x: float in [-0.25, 0.25]: m.box(v(x, 0.82, 0.66), v(0.05, 1.64, 0.05), DARK, 1)
			for i in 5: m.box(v(0, 0.28 + i * 0.3, 0.67), v(0.5, 0.05, 0.05), DARK, 1)
		"ld_plank":
			m.size = v(1.8, 0.1, 0.4)
			m.at(v(0, 0.05, 0), v(0, 8, 0)).box(Vector3.ZERO, v(1.8, 0.06, 0.28), WOOD, 1).at()
			for x: float in [-0.8, 0.8]: m.bar(v(x, 0.09, 0), v(x * 0.3, 0.1, 0.34), 0.02, Color("d8c8a0"))
		_: return false
	return true


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
