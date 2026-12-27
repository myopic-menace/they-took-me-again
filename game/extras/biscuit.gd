class_name Biscuit
extends RefCounted
## Biscuit Street and Custard Street: everything between the buildings. Back yards, a very large spoon, two people who go round and
## two who don't, and what can be heard through the doors that are shut. The streets and the lots are in streets.gd.
##
## The spoon tells the time. There are seven stones round it, and its shadow gets to each of them at one hour of the day, by the
## same sum that turns the sun (stage.gd). There's something under the five o'clock one. SPOILERS.
##
## Extras.box("biscuit"): box (he's found it), dug {hour: 1}, d_<lot> (how much he's heard there), t_<who> (how much they've said)

const OUT := Streets.STAGE > 0 # whether these two streets are in the game yet
const ROW_B := 94.0
const ROW_C := 122.0
const SPOON := Vector2(66.0, 116.6)
const TALL := 10.4
const STONES := [7, 9, 11, 13, 15, 17, 19]
const FIVE := 17
const FAR := 42.0 # past here nobody's drawn, or moves

const HATS := [["swingfedora", "The Swing Vote", "It's got a ballot in the band. It's not filled in. I'm keeping my OPTIONS open.", "won"]] if OUT else []
const NAMES := {"Welcome Basket Lady": "ffc890", "Census Man": "b8d0e8", "Biscuit Street Emmett": "e8b878", "Custard Street Pam": "ffe28a"}
const LOOKS := {
	"Welcome Basket Lady": {"skin": "e0ac8c", "hair": "a8a098", "hair_style": "updo", "top": "8c3230", "pat": 16, "legs": "6a5a6a", "belly": 0.4, "tall": 0.93},
	"Census Man": {"skin": "8a5c40", "hair": "2a2422", "hair_style": "short", "top": "e8e4d8", "tie": "3a5a7a", "legs": "4a4a52", "glasses": "2a2a2a", "tall": 1.03},
	"Biscuit Street Emmett": {"skin": "e8b898", "hair": "5a3422", "beard": "tache", "top": "c89a5a", "legs": "5a6a7a", "hat": "bucket", "hat_c": "8a7a4a", "belly": 0.6, "tall": 1.0},
	"Custard Street Pam": {"skin": "d8a080", "hair": "c89a44", "hair_style": "waves", "top": "f0d060", "legs": "4a6a5a", "tall": 0.97}}
const FACTS := [
	"A sundial's the only clock that's never wound up. It's also the only one that's no use in the dark. That's when I need it.",
	"There's a fork, a knife and a spoon. The spoon came first. It's a hand that got tired.",
	"A street's just a very long yard that nobody will admit is theirs.",
	["@Census Man", "The first census was to find out who owed money. So was the second. They're still at it."],
	["@Welcome Basket Lady", "The pineapple used to be so expensive that people RENTED them. For parties. Somebody had to give theirs back."],
]

## Who goes round, and where they stop: [x, z]. They keep to the sidewalk.
const ROUNDS := {
	"Welcome Basket Lady": {"speed": 1.15, "wait": 4.0, "at": [[10.4, 93.3], [26.4, 93.3], [42.0, 93.3], [48.9, 93.3], [48.9, 99.1], [30.0, 99.1], [7.0, 99.1], [7.0, 93.3]]},
	"Census Man": {"speed": 1.4, "wait": 2.6, "at": [[80.6, 121.3], [95.6, 121.3], [110.8, 121.3], [119.0, 121.3], [119.0, 127.1], [92.0, 127.1], [70.0, 127.1], [70.0, 121.3]]},
}
## Who's in the yard: [x, z, turn]
const STAY := {"Biscuit Street Emmett": [80.6, 99.2, 150.0], "Custard Street Pam": [71.2, 119.4, 235.0]}
const PASSING := {
	"Welcome Basket Lady": ["There's a pineapple in it, dear. It's getting heavy.", "They're not in. They're NEVER in. The curtains moved.", "I'll just try one more door.", "The jam's still good. I checked it in the spring.", "Yoo hoo! ...No. It was a cat."],
	"Census Man": ["Six. Seven. ...Did that one just close?", "How many of you are there? Just the one? Good.", "I had nine doors this morning.", "Is that a shed, or a small uncle?", "Do you live here, or are you only standing?"],
	"Biscuit Street Emmett": ["You've come from CUSTARD, haven't you. I can tell.", "This is a fine street. Straight. Not like some.", "We had the hydrant first.", "Look at that curb. That's a BISCUIT STREET curb.", "I'm not looking over there. I'm looking NEAR there."],
	"Custard Street Pam": ["Watch the grass, hon. It's Custard Street grass.", "Is Emmett looking? Don't look. Is he?", "Biggest spoon in three counties. They've got a hydrant.", "That's a Biscuit Street walk, hon. All heel.", "We don't need a hydrant. We've got a hose, and spirit."]}
const SAYS := {
	"Welcome Basket Lady": [
		[["Welcome Basket Lady", "New neighbors. Third door along. I made them up a basket."], ["Norb", "That's nice. When did they move in?"], ["Welcome Basket Lady", "1988."]],
		[["Norb", "Nobody's answered?"], ["Welcome Basket Lady", "I heard them turn the TV down, dear."], ["Norb", "I do that. It means we LIKE you. From a distance."]],
		[["Welcome Basket Lady", "Would you take it, dear?"], ["Norb", "What's in it?"], ["Welcome Basket Lady", "Jam. A map. A coupon for the bowling, from when it was a roller rink."], ["Norb", "I'd just be worried about the pineapple."]],
		[["Welcome Basket Lady", "If I ever put this down, I won't know where my hands go."], ["Norb", "...That's the most sensible thing anybody's said to me all day."]],
		[["Welcome Basket Lady", "I'll do one more lap, dear. Somebody has to be new here."]]],
	"Census Man": [
		[["Census Man", "Sir. How many people live at your address?"], ["Norb", "Who's asking?"], ["Census Man", "The county."], ["Norb", "Then it's between none and four."]],
		[["Census Man", "I count the doors going up, and I count them coming back. It's never the same."], ["Norb", "How far out?"], ["Census Man", "One. It's always one."], ["Norb", "I've got a chair by a radio. You should come and sit in it."]],
		[["Norb", "Have you tried counting the houses?"], ["Census Man", "I'm not in Houses. Houses is Linda."]],
		[["Census Man", "I've found it. It was me. I kept counting the door I'd come out of."], ["Norb", "So there's one LESS of you. That's good news."], ["Census Man", "I've got to do the whole county again."]],
		[["Census Man", "Four hundred and six. Don't talk to me. Four hundred and seven."]]],
	"Biscuit Street Emmett": [
		[["Biscuit Street Emmett", "Welcome to Biscuit Street. Best street in town."], ["Norb", "What's wrong with the others?"], ["Biscuit Street Emmett", "They're not THIS one."]],
		[["Biscuit Street Emmett", "They voted, you know. In '61. That street was going to be Second Biscuit."], ["Norb", "What happened?"], ["Biscuit Street Emmett", "Lost it by one. ONE. And not one person's owned up."]],
		[["Norb", "You could go over there. It's twenty steps."], ["Biscuit Street Emmett", "I went once. They had a spoon up. They were all so... PLEASED."]],
		[["Biscuit Street Emmett", "Pam's my sister. I don't talk about it."], ["Norb", "You just did."], ["Biscuit Street Emmett", "I said it to the hydrant. You were standing in the way."]],
		[["Biscuit Street Emmett", "Forty one to forty. Every night I count sheep, and there's always one extra."]]],
	"Custard Street Pam": [
		[["Custard Street Pam", "Isn't she lovely? Thirty four feet of solid spoon."], ["Norb", "What's it for?"], ["Custard Street Pam", "Hon. It's for looking at. And it's never been late."]],
		[["Norb", "Never been late for what?"], ["Custard Street Pam", "My grandpa put it up. He said, \"Pamela, that spoon knows what time it is, and it knows what we did.\""], ["Norb", "What did you do?"], ["Custard Street Pam", "He never said. He looked at his shoes, though."]],
		[["Custard Street Pam", "He used to come out here at five, and stand there. Every day. Not at the spoon. By where it points."], ["Norb", "Spoons don't point."], ["Custard Street Pam", "They do if there's sun, hon."]],
		[["Custard Street Pam", "Is my brother still telling people it was fixed?"], ["Norb", "He says one of you never owned up."], ["Custard Street Pam", "Forty one of us never owned up. We thought it was funny."]],
		[["Custard Street Pam", "Five o'clock, he'd say. Then he'd go in and have his dinner."]]]}
## What those two say once they've been told.
const AFTER := {
	"Biscuit Street Emmett": [
		[["Norb", "I found it. The extra vote. It was a dog."], ["Biscuit Street Emmett", "...A DOG?"], ["Norb", "There's a paw on it. He was called Biscuit."], ["Biscuit Street Emmett", "Biscuit voted for Custard?"], ["Norb", "He'd have known what was in it."]],
		[["Biscuit Street Emmett", "I called Pam. First time since the hydrant. She asked about my gutters. It was nice."]]],
	"Custard Street Pam": [
		[["Norb", "Your grandpa let the dog vote."], ["Custard Street Pam", "He never."], ["Norb", "It's got a paw print. It's very neat. He stayed inside the box."], ["Custard Street Pam", "...He was a very good dog, hon."]],
		[["Custard Street Pam", "Emmett called. He asked how the spoon was. I nearly fell over."]]]}

## Through the doors that are shut, by lot. One bit each time he goes by, and then round again.
const HEARD := {
	"b2": ["\"It's a puzzle of the SEA, Lowell. It's all blue.\"", "\"That's an edge.\" \"That's a cracker.\"", "\"There's one piece missing.\" \"...Is it the cracker?\"", "\"It's done. It's finally done.\" \"The dog's on it.\""],
	"b5": ["*one note on a trombone*", "*the same note on a trombone, but sadder*", "\"That was lovely, Denny.\" \"I was cleaning it.\"", "*a whole tune* \"...Did anybody HEAR that?\""],
	"c3": ["\"Left a bit. Up. No. Now it looks drunk.\"", "\"It's level. I used a level.\" \"Then the HOUSE is wrong.\"", "*hammering* \"That was the good wall.\"", "\"We could just stand it on the floor.\" \"...For twenty years, you've let me do this.\""],
	"c6": ["\"Good morning, Beatrice. Good morning, Clementine. You're looking LEAFY.\"", "\"Who's had too much water? Was it you? It was you.\"", "\"Don't listen to the radio, Clementine. It's only the news.\"", "\"I'm going out for ten minutes. Beatrice, you're in charge.\""],
	"b1": ["\"It was on the ARM of the couch, Lamar.\"", "\"Well, it's not on the arm NOW, is it.\"", "\"Stand up, Lamar.\" \"I've stood up.\" \"Stand up properly.\"", "\"...Were you sitting on it the whole time?\"", "\"There's nothing on.\""],
	"b4": ["\"Ladies and gentlemen. No. Friends. No.\"", "\"I've known the groom for... Warren, how long have I known you?\"", "\"And that's when the boat caught fire.\" ...\"Too much?\"", "\"To the happy couple.\" *clink* \"That was a mug.\""],
	"b6": ["\"Everybody hide. He's coming up the path.\"", "\"That's not him. It's the man in the hat.\"", "\"Shh. SHH. Who's got the cake?\" \"...I sat on it.\"", "\"Surprise!\" \"It's the ninth.\" \"It's the TENTH, Glen.\""],
	"c2": ["\"Who's a pretty boy?\" \"You are.\" \"No, YOU are.\"", "\"Did you do the dishes?\" \"Pretty boy.\" \"That's not an answer.\"", "\"Say 'hello'.\" \"Say 'hello'.\" \"No. You say it.\"", "\"Rent's due.\" \"Squawk.\" \"Don't you squawk at me, Horace.\""],
	"c5": ["\"Have you got any threes?\" \"Go fish.\"", "\"You've got a three. I can SEE it. It's in your glasses.\"", "\"Go fish.\" \"I've fished, Ethel. I've got the whole SEA in here.\"", "\"...Fine. It was a three.\" \"FORTY YEARS I've waited for that.\""],
	"c7": ["\"Where. Is. The. Library.\" \"DONDE. ESTA...\"", "\"My uncle is a pencil. Mi tio es... that can't be right.\"", "\"Two tickets, please. One way.\" \"Vernon? Who's the other one for?\"", "\"It was for YOU, Jean.\" \"...Oh, Vernon.\""]}
## What he makes of each of those, if anything.
const MINDS := {
	"b2": ["I've done that one. You start with the sky. The sky's ALSO blue.", "", "", "I felt that. Through the door."],
	"b5": ["That's a whale. No. That's a person.", "", "I'd have taken the compliment.", "I did. I won't tell him. It'd go to his head."],
	"c3": ["It's a picture. It's always a picture.", "I've said that about MY house.", "", "It's leaning on the floor. That's how I hang everything."],
	"c6": ["They're plants. I think they're plants.", "", "See, SHE gets it.", "Beatrice hasn't said a word. That's leadership."],
	"b1": ["", "They've lost the remote. It's a day one situation.", "", "He was. They always are.", "All that. For nothing."],
	"b4": ["Somebody's practicing a speech.", "", "Leave the boat in.", "I'd have cried. If I did that."],
	"b6": ["I'm not even going IN there.", "I've ruined a surprise party. From outside.", "", "It's Thursday. I'm not telling them."],
	"c2": ["One of those is a parrot. I can't tell which.", "", "That could go on for years.", "So Horace is NOT the parrot."],
	"c5": ["It's cards. It's always the quiet ones.", "Never play cards in glasses. I've got a whole PAGE on it.", "", "Justice. In a kitchen."],
	"c7": ["Somebody's learning a language. To get AWAY from here.", "I wouldn't rule it out.", "...I'm going to keep walking.", "I wasn't listening. My HAT was."]}
const NIGHTS := ["*snoring* ...*different snoring*", "\"Did you lock it?\" \"I locked it.\" \"Did you, though.\"", "\"There's a man outside. He's got a hat on.\" \"There's always a man outside, dear.\""]
const WRONG := {7: "Worms. I put it back. It's their roof.", 9: "There's a note. \"TOO EARLY.\" ...That's not even a clue. That's just rude.", 11: "Nothing. It's a stone, and then it's just planet.", 13: "A bottle cap. From 1961. No. From lunch. It's mine.",
	15: "There's a note. \"NEARLY.\" Somebody had a lovely time doing this.", 19: "There's a note. \"TOO LATE. HE'S HAVING HIS SUPPER.\" WHO is?"}

static var _doors := {} # lot: the door that's on the street
static var _in: Place
static var _rest := 0.0
static var _reply: Array = [] # [how long till, what]


static func box() -> Dictionary: return Extras.box("biscuit")
static func num(k: String) -> int: return int(box().get(k, 0))
static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)
static func left() -> Array: return [["Custard Street's secret", num("box"), 1, "Pam on Custard Street has got a story about her grandpa.", "South of the bowling there's Biscuit Street, and then there's Custard. One of them's got a spoon."]] if OUT else []


# ================================================================ the yards

## Whether there's room for something here: nothing in the way, and not in a house.
static func _free(p: Place, x: float, z: float, r := 0.45) -> bool:
	for dx: float in [-r, 0.0, r]:
		for dz: float in [-r, 0.0, r]:
			var at := Vector2(x + dx, z + dz)
			if p.room_of(Vector3(at.x, 0, at.y)) >= 0: return false
			for h: String in p.houses:
				if Rect2(p.houses[h].rect).grow(0.3).has_point(at): return false
			for b: Array in p.blocks.get(Vector2i(floori(at.x), floori(at.y)), []):
				if (b[0] as Rect2).has_point(at): return false
	return true


## Puts it down, if there is.
static func _put(p: Place, kind: String, x: float, z: float, turn := 0.0, o := {}, use_ := {}) -> void:
	var r: float = {"bsc_veg": 1.0, "bsc_pool": 1.2, "bsc_tramp": 1.5, "picnic": 1.0, "swing": 1.3}.get(kind, 0.45)
	for by: float in [0.0, 0.7, -0.7, 1.4, -1.4]: # or a bit along from there
		if _free(p, x + by, z, r):
			p.put(kind, x + by, z, turn, o, use_)
			return


static func street(p: Place) -> void:
	_square(p)
	_backs(p)
	_north(p)
	_south(p)


## Custard Street's square, with the spoon in it. There's a way in from both streets.
static func _square(p: Place) -> void:
	var c := Color("b8a888")
	p.ground(65, 100, 2, 13, c, 13)
	p.ground(62, 113, 8, 7, c, 13)
	p.put("bsc_spoon", SPOON.x, SPOON.y, 0, {}, u("bsc_spoon", "The Spoon", "\"THE CUSTARD STREET SPOON. PUT UP IN 1961, BY THE FORTY ONE. IT KEEPS GOOD TIME.\" ...It's a spoon.", {"reach": 2.2}))
	for h: int in STONES:
		var at := stone(h)
		p.put("bsc_stone", at.x, at.y, h * 37.0, {"n": h}, {"id": "bsc_stone%d" % h, "name": "A flat stone", "reach": 0.95, "free": true})
	for q: Array in [[60.6, 118.6, 180.0], [71.2, 114.2, 270.0]]: _put(p, "bench", q[0], q[1], q[2])
	for q: Array in [[60.6, 107.4], [71.4, 107.4]]: _put(p, "tree", q[0], q[1], 0, {"n": int(q[0]) % 7, "s": 0.9})
	for x: float in [62.4, 69.6]: p.put("flowerbed", x, 119.5, 0, {"w": 3.0})
	for x: float in [61.0, 71.0]: p.put("bsc_hedge", x, 105.6, 0, {"w": 3.4})
	_put(p, "bin", 63.0, 104.2)


## Where the shadow falls at this hour, as far out as the stones are.
static func stone(hour: float) -> Vector2: return SPOON + _shade(hour) * 4.3


static func _shade(hour: float) -> Vector2:
	var yaw := deg_to_rad(lerpf(100, -40, (hour - 6.0) / 13.5))
	return Vector2(-sin(yaw), -cos(yaw))


## Behind Custard Street's houses, and all of it seen from Biscuit Street, so none of it's tall.
static func _backs(p: Place) -> void:
	p.ground(3, 105, 46, 1, Color("8a7a4e"), 12) # the way along the back, which nobody's ever told anybody about
	p.ground(74, 105, 45, 1, Color("8a7a4e"), 12)
	for q: Array in [[3.4, 17.6, "e8e4d8"], [19.0, 33.4, "c8a878"], [35.0, 48.4, "e8e4d8"], [74.4, 88.0, "a8b8a0"], [89.6, 103.0, "c8a878"], [104.6, 117.4, "e8e4d8"]]:
		_yard(p, q[0], q[1], 101.0, 104.4, q[2])
	# c1: somebody's getting ready for something
	_put(p, "bsc_line", 8.0, 102.9, 0, {"n": 1}, u("bsc_wash", "Somebody's laundry", ["Six shirts. All the same. So he's either very organized, or there are SIX of him.", "It's still wet. It's been here since I moved in. I've lived here all my life."], {"reach": 1.6}))
	_put(p, "bsc_pool", 14.0, 102.8, 0, {}, u("bsc_duck", "A kiddie pool", "There's one duck in it. It's rubber. It's got the whole place to itself. Respect.", {"reach": 1.7}))
	# c2: vegetables
	for i in 3: _put(p, "bsc_veg", 21.4 + i * 2.5, 102.6, 0, {"n": i})
	p.put("sign", 29.2, 102.2, 0, {"t": "MR. TURNIP'S BED", "w": 1.7, "h": 0.36, "y": 0.6, "px": 0.17}, u("bsc_turnip", "A small sign", "\"MR. TURNIP'S BED.\" Is that his name? Or is he... in it?"))
	_put(p, "lawnchair", 31.6, 102.8, 200)
	# c3: somebody who's halfway through everything
	_put(p, "bsc_line", 38.2, 102.8, 0, {"n": 2})
	_put(p, "crate", 42.6, 103.4)
	_put(p, "lawnchair", 44.4, 102.6, 160)
	_put(p, "bsc_half", 46.4, 103.0, 0, {}, u("bsc_half", "Half a birdhouse", ["It's half a birdhouse. There's a bird waiting. He's got a little suitcase.", "It's been half done since last spring. The bird's started helping."]))
	# c5: the barbecue
	_put(p, "bbq", 77.4, 102.6)
	_put(p, "picnic", 81.4, 103.0, 0, {"n": 1})
	for q: Array in [[78.6, 103.8, 60], [84.6, 102.4, 250], [86.4, 103.4, 210]]: _put(p, "lawnchair", q[0], q[1], q[2])
	p.put("sign", 87.0, 102.0, 0, {"t": "NO. - THE GRASS", "w": 1.6, "h": 0.36, "y": 0.6, "px": 0.17}, u("bsc_grass", "A small sign", "\"NO. - THE GRASS.\" It didn't even let me ask."))
	# c6: somebody who's better with plants than with people
	for i in 4:
		for j in 2: p.put("flowerbed", 91.2 + i * 3.1, 101.8 + j * 1.6, 0, {"w": 2.4})
	# c7: a dog, or not
	_put(p, "doghouse", 107.6, 102.8, 0, {}, u("bsc_dog", "A doghouse", ["\"BEWARE OF THE\". That's all it says. He got the rest of the sign.", "There's nobody in. There's a note. \"BACK IN SEVEN YEARS (ONE).\""], {"reach": 1.5}))
	_put(p, "bsc_tramp", 115.2, 102.8, 0, {}, u("bsc_tramp", "A trampoline", "No. I know what you're thinking. The answer's no. ...It'd have to hold the HAT too.", {"reach": 1.9}))


## Behind Biscuit Street's houses. The bowling and the gas station have their backs to it.
static func _north(p: Place) -> void:
	for q: Array in [[3.4, 17.6, "a8b8a0"], [35.0, 48.4, "e8e4d8"], [74.4, 88.0, "c8a878"], [104.6, 117.4, "a8b8a0"]]:
		_yard(p, q[0], q[1], 74.4, 78.4, q[2])
	_put(p, "swing", 8.0, 76.6, 0, {"bare": 1})
	_put(p, "birdbath", 13.4, 76.4, 0, {}, u("bsc_bath", "A bird bath", "There's a towel folded over the side. It's a very small towel."))
	_put(p, "bsc_line", 41.4, 76.6, 0, {"n": 4})
	_put(p, "mower", 46.4, 76.0, 40, {}, u("bsc_mower", "A lawn mower", "It's still warm. The grass isn't any shorter. So what's it been doing?"))
	_put(p, "bsc_veg", 77.0, 76.0, 0, {"n": 5})
	for i in 5: _put(p, "gnome", 80.4 + i * 1.1, 76.2 + sin(i * 1.3) * 0.7, 180, {"c": ["c83a3a", "3a6ac8", "e8b83a", "4a9a5a", "8a4aa8"][i]}, u("bsc_gnomes", "Five gnomes", "They're all facing the fence. There's a hole in it. They're WATCHING something.") if i == 2 else {})
	_put(p, "slide", 108.0, 76.2, 180)
	_put(p, "bsc_pool", 113.0, 76.4)


## Fences down both sides of a yard, and along the end of it, with a way in at both ends.
static func _yard(p: Place, x0: float, x1: float, z0: float, z1: float, c: String) -> void:
	for x: float in [x0, x1]:
		if _free(p, x, z0 + 0.6) and _free(p, x, z1 - 0.6): p.put("bsc_fence", x, (z0 + z1) / 2, 90, {"w": z1 - z0, "c": c})
	var gate := (x0 + x1) / 2
	for q: Array in [[x0, gate - 0.9], [gate + 0.9, x1]]:
		var ok := true
		for i in 5: ok = ok and _free(p, lerpf(q[0] + 0.5, q[1] - 0.5, i / 4.0), z0, 0.15)
		if ok: p.put("bsc_fence", (q[0] + q[1]) / 2, z0, 0, {"w": q[1] - q[0], "c": c})


## Over the road from Custard Street, where the town gives up.
static func _south(p: Place) -> void:
	_put(p, "picnic", 24.0, 130.4)
	p.put("sign", 40.0, 128.6, 0, {"t": "END OF TOWN (SO FAR)", "w": 2.4, "h": 0.4, "y": 0.7, "px": 0.19}, u("bsc_end", "A sign", ["\"END OF TOWN (SO FAR).\" It's the \"SO FAR\" that keeps me up.", "They've built the rest of the town BEHIND it. Nobody's told the sign."]))
	_put(p, "swing", 84.0, 130.8, 0, {"bare": 1})


# ================================================================ things, built

static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var w: float = o.get("w", 2.0)
	var n := int(o.get("n", 0))
	match kind:
		"bsc_spoon":
			m.size = v(3.0, TALL, 3.0)
			var steel := Color("c8ccd0")
			m.cyl(v(0, 0, 0), 1.75, 1.75, 0.16, Color("9a968a"), 13, 0, 28).cyl(v(0, 0.16, 0), 1.0, 1.5, 0.75, Color("f0ece0"), 0, 0, 26).cyl(v(0, 0.86, 0), 1.54, 1.54, 0.1, Color("6a8ab8"), 0, 0, 26)
			m.cyl(v(0, 0.88, 0), 1.4, 1.4, 0.06, Color("f0c84a"), 0, 0.12, 26).ball(v(0.5, 0.94, 0.4), v(0.4, 0.1, 0.3), Color("f6d668"), 0, 0.12)
			m.bar(v(0, 0.8, 0), v(0, 7.6, 0), 0.24, steel, 0, 0.04, 10, 0.17)
			m.ball(v(0, 8.8, 0), v(1.1, 1.6, 0.28), steel.lightened(0.12), 0, 0.05, 10, 20).ball(v(0, 8.83, 0.13), v(0.88, 1.34, 0.19), steel.darkened(0.22), 0, 0.02, 10, 20)
			m.box(v(0, 0.56, 1.34), v(1.0, 0.36, 0.05), Color("a8843a"), 0, 0.08).say(v(0, 0.56, 1.38), v(0, 0, 0), "THE SPOON", 0.17, Color("3a2a12"))
			m.light(v(0, 1.8, 1.2), Color("ffd880"), 0.9, 5.0)
		"bsc_stone":
			m.size = v(0, 0, 0)
			m.swept(v(0, 0.012, 0), 1.3, 1.3)
			m.cyl(v(0, 0, 0), 0.36, 0.31, 0.07, Color("a8a294").darkened((n % 3) * 0.06), 13, 0.02, 7)
		"bsc_fence":
			m.size = v(w, 0.9, 0.18) # any thinner, and Place.put lets him walk through it
			var c := Color(o.get("c", "e8e4d8"))
			var k := maxi(2, int(w / 0.3))
			for i in k: m.box(v(-w / 2 + (i + 0.5) * w / k, 0.4, 0), v(0.14, 0.8 - (i % 2) * 0.05, 0.03), c)
			for y: float in [0.24, 0.6]: m.box(v(0, y, -0.03), v(w, 0.07, 0.03), c.darkened(0.12))
		"bsc_hedge":
			m.size = v(w, 0.9, 0.6)
			m.soft(v(0, 0.45, 0), v(w, 0.9, 0.6), 0.14, Color("45613a"), 6)
		"bsc_line":
			m.size = v(4.4, 1.7, 0.3)
			for x: float in [-2.2, 2.2]: m.bar(v(x, 0, 0), v(x, 1.7, 0), 0.04, Color("8a8a84")).bar(v(x, 1.66, -0.3), v(x, 1.66, 0.3), 0.03, Color("8a8a84"))
			m.bar(v(-2.2, 1.64, 0), v(2.2, 1.64, 0), 0.01, Color("e8e4d8"), 0, 0, 3)
			for i in 6:
				var c := Color("d8dce0") if n == 1 else Color(["c86a5a", "6a8ab8", "e8d8a0", "8aa87a", "d8a0b8", "e8e4d8"][i])
				var x := -1.8 + i * 0.72
				if n == 1 or i % 2 == 0: m.box(v(x, 1.36, 0), v(0.44, 0.54, 0.03), c).box(v(x - 0.27, 1.5, 0), v(0.16, 0.22, 0.03), c).box(v(x + 0.27, 1.5, 0), v(0.16, 0.22, 0.03), c)
				else: m.box(v(x - 0.12, 1.32, 0), v(0.16, 0.62, 0.03), c).box(v(x + 0.12, 1.32, 0), v(0.16, 0.62, 0.03), c).box(v(x, 1.56, 0), v(0.4, 0.14, 0.035), c)
		"bsc_pool":
			m.size = v(2.2, 0.4, 2.2)
			m.cyl(v(0, 0, 0), 1.1, 1.14, 0.3, Color("4a9ad8"), 0, 0, 22).cyl(v(0, 0.29, 0), 1.02, 1.02, 0.03, Color("8ad0e8"), 19, 0.08, 22)
			m.ball(v(0.3, 0.42, 0.2), v(0.17, 0.11, 0.2), Color("f0c83a"), 0, 0.05).ball(v(0.3, 0.57, 0.32), v(0.09, 0.09, 0.09), Color("f0c83a"), 0, 0.05).ball(v(0.3, 0.55, 0.42), v(0.05, 0.02, 0.05), Color("e0803a"))
		"bsc_veg":
			m.size = v(2.0, 0.3, 1.4)
			m.box(v(0, 0.07, 0), v(2.0, 0.14, 1.4), Color("5a4432"), 12)
			for i in 12:
				var x := -0.8 + (i % 4) * 0.53
				var z := -0.45 + i / 4 * 0.45
				if n % 3 == 0: m.ball(v(x, 0.2, z), v(0.15, 0.13, 0.15), Color("7aa860"), 6, 0, 4, 6)
				elif n % 3 == 1: m.ball(v(x, 0.16, z), v(0.08, 0.07, 0.08), Color("e8dce8"), 0, 0, 4, 6).bar(v(x, 0.2, z), v(x + 0.05, 0.44, z), 0.04, Color("5a8a48"), 0, 0, 4)
				else: m.bar(v(x, 0.1, z), v(x, 0.5, z), 0.015, Color("8a7a4a"), 0, 0, 4).ball(v(x, 0.4, z), v(0.11, 0.14, 0.11), Color("5a8a48"), 6, 0, 4, 6).ball(v(x + 0.07, 0.34, z + 0.07), v(0.05, 0.05, 0.05), Color("d8483a"), 0, 0.05, 3, 5)
		"bsc_tramp":
			m.size = v(2.8, 0.7, 2.8)
			for i in 6: m.bar(v(cos(i * 1.047) * 1.25, 0, sin(i * 1.047) * 1.25), v(cos(i * 1.047) * 1.25, 0.6, sin(i * 1.047) * 1.25), 0.03, Color("8a8a84"))
			m.cyl(v(0, 0.58, 0), 1.4, 1.4, 0.06, Color("3a6ab8"), 0, 0, 24).cyl(v(0, 0.62, 0), 1.14, 1.14, 0.04, Color("26282c"), 0, 0, 24)
		"bsc_half":
			m.size = v(0.6, 1.4, 0.5)
			m.bar(v(0, 0, 0), v(0, 1.1, 0), 0.05, Color("8a6a42"), 1).box(v(0, 1.12, 0), v(0.5, 0.04, 0.44), Color("c8a878"), 1).box(v(0, 1.32, -0.2), v(0.5, 0.4, 0.03), Color("c8a878"), 1).box(v(-0.23, 1.26, 0), v(0.03, 0.28, 0.4), Color("c8a878"), 1)
			m.ball(v(0.1, 1.22, 0.05), v(0.07, 0.07, 0.09), Color("4a7ab8"), 0, 0, 5, 8).ball(v(0.1, 1.31, 0.1), v(0.05, 0.05, 0.05), Color("4a7ab8"), 0, 0, 5, 8).box(v(0.1, 1.31, 0.16), v(0.02, 0.02, 0.05), Color("e8a83a")).box(v(-0.06, 1.18, 0.12), v(0.1, 0.07, 0.05), Color("7a3b38"))
		"bsc_dish":
			m.size = v(0, 0, 0)
			var cane := Color("b88a4e")
			m.cyl(v(0, 0, 0), 0.16, 0.22, 0.16, cane, 15, 0, 14).cyl(v(0, 0.15, 0), 0.235, 0.235, 0.035, cane.darkened(0.15), 15, 0, 14)
			for i in 8: m.bar(v(cos(i * PI / 8) * 0.21, 0.15 + sin(i * PI / 8) * 0.34, 0), v(cos((i + 1) * PI / 8) * 0.21, 0.15 + sin((i + 1) * PI / 8) * 0.34, 0), 0.018, cane, 0, 0, 5)
			m.ball(v(0.05, 0.25, 0), v(0.085, 0.12, 0.085), Color("d8a03a"), 0, 0, 6, 9).cyl(v(0.05, 0.34, 0), 0.05, 0.09, 0.13, Color("4a7a3a"), 0, 0, 6)
			m.cyl(v(-0.1, 0.14, 0.05), 0.05, 0.05, 0.11, Color("b03a4a"), 0, 0.05, 8).box(v(-0.06, 0.2, -0.08), v(0.1, 0.13, 0.03), Color("f0ece0"))
		"bsc_board":
			m.size = v(0, 0, 0)
			m.box(v(0, 0, 0), v(0.26, 0.03, 0.34), Color("8a6a42"), 1).box(v(0, 0.02, 0.01), v(0.22, 0.01, 0.28), Color("f0ece0")).box(v(0, 0.03, -0.14), v(0.1, 0.02, 0.04), Color("b8bcc0"))
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "swingfedora": return false
	var straw := Color("e8d49a")
	m.cyl(v(0, y - 0.012, 0), 0.27, 0.27, 0.02, straw, 15, 0, 22).cyl(v(0, y, 0), 0.165, 0.16, 0.12, straw, 15, 0, 20).cyl(v(0, y + 0.005, 0), 0.17, 0.168, 0.045, Color("3a5a9a"), 0, 0, 20)
	m.at(v(0.1, y + 0.08, 0.145), v(-8, 34, 14)).box(v(0, 0, 0), v(0.1, 0.13, 0.008), Color("faf6ea")).box(v(0.0, -0.01, 0.006), v(0.035, 0.035, 0.004), Color("26242a")).box(v(0.0, -0.01, 0.008), v(0.025, 0.025, 0.004), Color("faf6ea")).at()
	return true


# ================================================================ who's about

static func _out(g: Game) -> bool: return G.hero == "Norb" and G.special == "" and g.story != null and not g.story.now.get("no_cases", false)


static func people(p: Place) -> void:
	if p.key != "pudding" or not OUT: return
	if not _out(Game.me):
		for who: String in LOOKS: p.drop(who)
		return
	for who: String in STAY:
		if not p.folk.has(who): p.person(who, STAY[who][0], STAY[who][1], STAY[who][2])
	for who: String in ROUNDS:
		if p.folk.has(who): continue
		var from: Array = ROUNDS[who].at[0]
		var q := p.person(who, from[0], from[1], 90.0)
		var held := Kit.prop("bsc_dish" if who == "Welcome Basket Lady" else "bsc_board", {})
		held.position = v(0, 0.92, 0.36)
		held.rotation.x = 0.0 if who == "Welcome Basket Lady" else 0.5
		q.add_child(held)
		var a := Amble.new()
		a.p = q
		a.round = ROUNDS[who]
		q.add_child(a)


## Goes round and round, on the sidewalk, and stops at the corners and the doors. Out of sight, it all waits.
class Amble extends Node:
	var p: Person
	var round: Dictionary
	var to := 1
	var wait := 0.0

	func _process(dt: float) -> void:
		var g := Game.me
		if g == null or g.norb == null or g.place == null or g.place.key != "pudding" or p.has_meta("away"): return # home for the night (turning_in.gd)
		var far := p.position.distance_to(g.norb.position)
		var near := far < Biscuit.FAR
		if p.visible != near:
			p.visible = near
			p.set_process(near)
		if not near: return
		if g.busy > 0 or far < 1.5 or wait > 0.0:
			p.speed = 0.0
			if g.busy == 0:
				wait -= dt
				if far < 1.5: p.face_to(g.norb.position)
			return
		var d := (Vector3(round.at[to][0], 0, round.at[to][1]) - p.position) * Vector3(1, 0, 1)
		if d.length() < 0.12:
			to = (to + 1) % round.at.size()
			wait = round.wait
			return
		p.position += d.limit_length(minf(d.length(), round.speed * dt))
		p.speed = round.speed
		p.set_meta("out", true)
		p.turn(atan2(d.x, d.z))


static func hello(s: Story, who: String) -> bool:
	if not SAYS.has(who): return false
	var g := s.g
	var p: Person = g.place.folk.get(who)
	if p:
		p.speed = 0.0
		p.face_to(g.norb.position)
	var told: bool = num("box") > 0 and AFTER.has(who)
	var l: Array = AFTER[who] if told else SAYS[who]
	var k := ("a_" if told else "t_") + who
	var n := num(k)
	box()[k] = mini(n + 1, l.size() - 1)
	await g.talk(l[mini(n, l.size() - 1)])
	return true


# ================================================================ through the doors

## The shut ones. hs_lots.gd puts them there, and it's what answers when he knocks: this is what gets out by itself.
static func _find(p: Place) -> void:
	_in = p
	_doors = {}
	for id: String in HEARD:
		if p.things.has("hs_k_" + id): _doors[id] = p.things["hs_k_" + id]


static func tick(g: Game, dt: float) -> void:
	if not OUT or g.place == null or g.place.key != "pudding" or g.norb.position.z < 74.0: return
	if not _reply.is_empty():
		_reply[0] -= dt
		if _reply[0] <= 0.0:
			g.bark(_reply[1])
			_reply = []
	_rest -= dt
	if _rest > 0.0 or g.busy > 0 or g.robot or g.norb.talking > 0.0 or not g.guards.is_empty() or not _out(g): return
	_rest = 0.25
	if _in != g.place: _find(g.place)
	for who: String in PASSING:
		var q: Person = g.place.folk.get(who)
		if q != null and q.position.distance_to(g.norb.position) < 3.2:
			g.bark(Fresh.of(PASSING[who]), q)
			_rest = randf_range(14.0, 24.0)
			return
	for id: String in _doors:
		if (_doors[id].at as Vector3).distance_to(g.norb.position) < 3.4 and hear(g, id):
			_rest = randf_range(9.0, 15.0)
			return


static func hear(g: Game, id: String) -> bool:
	var dd: Dictionary = _doors[id]
	if not is_instance_valid(dd.node): return false
	if Hours.dark(g.hour):
		g.bark(Fresh.of(NIGHTS), dd.node)
		return true
	var l: Array = HEARD[id]
	var n := num("d_" + id)
	box()["d_" + id] = (n + 1) % l.size()
	g.bark(l[n % l.size()], dd.node)
	if MINDS[id][n % l.size()] != "": _reply = [3.4, MINDS[id][n % l.size()]]
	return true


# ================================================================ what's under it

static func verb(id: String) -> String: return "Look under it" if id.begins_with("bsc_stone") else ""


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("bsc_stone"): return false
	var g := s.g
	var h := int(id.trim_prefix("bsc_stone"))
	var dug: Dictionary = box().get_or_add("dug", {})
	Sound.play("step", -6.0, 0.7)
	if h != FIVE:
		dug[str(h)] = 1
		g.bark(WRONG[h])
		return true
	if num("box") > 0:
		g.bark("It's just a stone now. It's had its moment.")
		return true
	box()["box"] = 1
	Sound.play("item")
	await g.talk([["Norb", "There's a tin. \"THE FORTY ONE. OPEN AT FIVE.\" It's been open at five since 1961. Nobody looked."],
		["Norb", "It's ballots. Forty for Second Biscuit Street. Forty for Custard. And one more for Custard, on its own, in an envelope."],
		["Norb", "There's no signature. There's a paw."],
		["Norb", "\"BISCUIT. AGE 6. GOOD BOY.\" ...They let the dog vote. The dog was called Biscuit. And he voted Custard."],
		["Norb", "I've cracked it. The biggest scandal on two streets. I'm going to have to tell people gently."]])
	await s._new_hat("swingfedora")
	G.save()
	return true


# ================================================================ the test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: Biscuit Street, " + t)
	if not OUT:
		print("ROBOT BISCUIT the street isn't there yet")
		return
	var s := g.story
	await g.go("pudding", Vector3(66.0, 0, 110.0))
	var p := g.place
	_find(p)
	for id: String in HEARD:
		if not _doors.has(id): bad.call("%s doesn't have a door" % id)
	if _doors.has("b1"):
		for i in HEARD.b1.size():
			if not hear(g, "b1"): bad.call("nothing's heard through a door")
	_reply = []
	for who: String in LOOKS:
		if not p.folk.has(who): bad.call("no " + who)
		else:
			for i in SAYS[who].size() + 1: await s.use("@" + who)
	for n: Node in p._still.get_children():
		if n.get_meta("kind", "") == "bsc_fence" and not p.hits(n.position, 0.1): bad.call("he can walk through the fence at %.1f, %.1f" % [n.position.x, n.position.z])
	var from := p.cell(p.nearest_free(Vector3(66.0, 0, 99.0)))
	for id: String in p.things:
		if not id.begins_with("bsc_"): continue
		var near := false
		for dx in range(-5, 6):
			for dz in range(-5, 6):
				var at: Vector3 = p.things[id].at + Vector3(dx * 0.5, 0, dz * 0.5)
				var c := p.cell(at)
				if not near and at.distance_to(p.things[id].at) < p.things[id].reach + 0.3 and p.grid.is_in_boundsv(c) and not p.grid.is_point_solid(c): near = not p.grid.get_id_path(from, c).is_empty()
		if not near: bad.call("he can't get to " + id)
	for who: String in ROUNDS: # nothing in their way
		var l: Array = ROUNDS[who].at
		for i in l.size():
			var a := Vector2(l[i][0], l[i][1])
			var b := Vector2(l[(i + 1) % l.size()][0], l[(i + 1) % l.size()][1])
			for k in int(a.distance_to(b) * 4.0):
				var at := a.lerp(b, k / (a.distance_to(b) * 4.0))
				if p.hits(Vector3(at.x, 0, at.y), 0.2): bad.call("%s walks into something at %.1f, %.1f" % [who, at.x, at.y]); break
	for h: int in STONES: # the shadow gets there, and it's long enough
		var up := sin((h - 6.0) / 13.5 * PI)
		if TALL / tan(deg_to_rad(22 + up * 34)) < 4.3: bad.call("the shadow's too short at %d" % h)
		if h != FIVE: await s.use("bsc_stone%d" % h)
	if num("box"): bad.call("he found it under the wrong stone")
	await s.use("bsc_stone%d" % FIVE)
	if num("box") != 1 or "swingfedora" not in G.owned: bad.call("there was nothing under the right one")
	await s.use("bsc_stone%d" % FIVE)
	for who: String in AFTER:
		for i in 3: await s.use("@" + who)
	for id: String in p.things.keys():
		if id.begins_with("bsc_") and not id.begins_with("bsc_stone"): await s.use(id)
	print("ROBOT BISCUIT done, %d things to look at" % p.things.keys().filter(func(id: String) -> bool: return id.begins_with("bsc_")).size())
