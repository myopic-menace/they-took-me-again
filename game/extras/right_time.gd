class_name RightTime
extends RefCounted
## SPOILERS: docs/spoilers/right-time-SPOILERS.md. Four cases with a clue that's only there at the right time: a coffee that's for somebody who only
## turns up at eight in the morning, tracks that want mud or snow, a name that's ninety feet up, and a sign that says something else at night.
## How the waiting works is in waits.gd, and the lens for the third one is in lens.gd.

const CASES := [
	{"id": "cupcase", "turn": 22, "from": 2, "sticker": "question", "tell": 2, "title": "One Regular, To Go", "lead": "There's a cup of coffee on the ground in the square. It's full. It's hot. It's there every morning, and nobody's ever drunk it.",
		"stops": [
			{"at": "rt_cup", "place": "pudding", "hint": "It's on Maple Street, in the square, by the statue. Somebody's put it down very carefully, on nothing.", "got": "It says EASY KEEL on the cup. There's a row of old rings beside it, and they're all in a line.", "no": "THAT IS HOW IT IS SPELLED. IT DOES NOT SAY WHO IS THIRSTY.",
				"talk": [["Norb", "A coffee. Lid on. Nobody near it."], ["Norb", "There's a name on the cup. \"EASY KEEL.\" That isn't a person. That's advice for a boat."], ["Norb", "And there's rings. Old ones. He puts it down every day, and every day it's an inch to the left."], ["Norb", "It's one of Wanda's cups."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "Wanda sold somebody that coffee. She's at the Greasy Comet, on Gravy Boulevard.", "got": "It's for a friend. He's out there first thing every morning, and he can't get up.", "no": "YES. HE IS MY FRIEND. YOU HAVE NOT SAID WHICH ONE.",
				"talk": [["Norb", "Who's Easy Keel?"], ["Wanda", "That's just how I heard it, sugar. One coffee, to go, every morning. It isn't for him. It's for a friend."], ["Norb", "Who isn't it for?"], ["Wanda", "He's a regular."], ["Norb", "And what does he have?"], ["Wanda", "A regular."], ["Norb", "What's he like?"], ["Wanda", "..."], ["Wanda", "Regular, hon."],
					["Norb", "And the friend?"], ["Wanda", "Poor thing. He's out there first thing every morning, flat on his back, and he can't get up."]]},
			{"at": "rt_cup", "place": "pudding", "hours": [7.6, 8.5], "wait": 8.0, "hint": "Be in the square at eight in the MORNING, by the cup, and see who comes for it.", "early": "The friend's here first thing, Wanda says. That's eight in the morning. It isn't eight.", "got": "At eight in the morning nobody came for it. There was only Ezekiel, and the sun, coming up behind him.",
				"talk": [["Norb", "Eight o'clock. The coffee's here. It's steaming."], ["Norb", "Nobody's picking it up. There's me. There's Ezekiel. There's the sun, coming up behind him."], ["Norb", "..."], ["Norb", "Oh."]]}],
		"at": "@Regular Steve", "place": "pudding", "hint": "Wanda said it three times. He's a regular. He lives on Maple Street, in the house with all the lamps.", "talk": [["Norb", "It's you. You're the regular."], ["Regular Steve", "THANK YOU. I HAVE WORKED VERY HARD AT IT."], ["Norb", "I know who the coffee's for, Steve."], ["Regular Steve", "GOOD. I HAVE NEVER CAUGHT HIS FACE."]],
		"q": ["It's for Ezekiel. The STATUE", "It's for the pigeons", "It's for Ezekiel's SHADOW"], "right": 2,
		"wrong": ["NO. THAT ONE IS STANDING UP. HE IS FINE.", "THEY HAVE HAD THEIRS. THEY DO NOT TIP.", ""],
		"after": [["Regular Steve", "EVERY MORNING A TALL MAN LIES DOWN IN THE SQUARE. EVERYBODY WALKS ON HIM."], ["Norb", "Steve. It's a shadow."], ["Regular Steve", "HE NEVER SAID."], ["Norb", "Has he ever drunk any of it?"], ["Regular Steve", "NO. BUT HE STAYS UNTIL IT IS COLD."], ["Norb", "..."], ["Norb", "How does he take it?"], ["Regular Steve", "LYING DOWN."]],
		"truth": "At eight every morning the founder of Pudding Falls lies down in the square, and one man in town has noticed. He brings him a coffee. I've walked across Ezekiel my whole life. I go around now.",
		"end": "There were two cups in the square this morning. The second one says \"GNARB\".",
		"post": ["FOUNDER TAKES IT LYING DOWN", "\"He has never complained,\" says regular man", "A coffee that turns up in the square each morning has been traced to a resident who would like to be described as regular. The founder could not be reached for comment. He can be reached at eight, the resident explained, and he gets longer again after four."]},

	{"id": "threefeet", "turn": 52, "from": 4, "sticker": "footprint", "tell": 3, "proves": [3, 0, 2], "title": "Three Feet", "lead": "Something goes past my gate in the night. It's got THREE feet. Left, right, and one in the middle that's doing most of the work.",
		"stops": [
			{"at": "rt_gate", "place": "pudding", "wet": true, "hint": "It starts right outside, on Maple Street, by my own gate. It only leaves tracks in snow or mud.", "early": "It's bone dry. It comes by every night, and I can't see where it's been till there's some mud.", "got": "A small foot, a big foot, and a very wide one in the middle. They start at my own gate.", "no": "That says it lives around here, sweetie. So does everybody.",
				"talk": [["Norb", "There. A small foot. A big foot. And in between, one that's twice as wide as it should be."], ["Norb", "It doesn't walk. It lurches."], ["Norb", "It didn't come past my gate. It started at my gate."]]},
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot, next door. She's been at that window for thirty years. Whatever it was, she saw it.", "got": "Mrs. Hendershot didn't see anything. In thirty years, she's never not seen anything.", "no": "That says she's being quiet, hon. I'd enjoy it while it lasts.",
				"talk": [["Norb", "Something with three feet went by your window last night. What was it?"], ["Mrs. Hendershot", "I didn't see anything, dear."], ["Norb", "..."], ["Norb", "You logged a leaf once. You gave it a name."], ["Mrs. Hendershot", "It was a very quiet night, Norbert. Mind my clogs. They're drying."]]},
			{"at": "rt_fall", "place": "pudding", "wet": true, "hint": "Follow the tracks. They go west on Maple Street, and south on Farm Lane, nearly to Gravy Boulevard.", "early": "It's dried up. There's nothing to follow till there's some more mud.", "got": "It fell over, and left two dents: a long one and a short one. There's a pink curler in the short one.", "no": "That's a curler, sweetie. Half of Maple Street has curlers.",
				"talk": [["Norb", "It fell over. There's a long dent, and there's a short dent, side by side."], ["Norb", "And there's a tally, done with a finger. That's seven. It's fallen over seven times, and it's keeping score."], ["Norb", "There's something in the mud. It's pink. It's a hair curler."]]},
			{"at": "rt_tape", "place": "pudding", "hint": "They go on south, across the road, and into the little park.", "got": "A washing line, tied across the park at chest height. And our own egg timer, set to forty seconds.",
				"talk": [["Norb", "That's a washing line. It's tied across the grass, chest high. You couldn't dry a sock on that."], ["Norb", "There's an egg timer on the stump. It's set to forty seconds. Nobody's ever eaten a forty second egg."], ["Norb", "...That's our egg timer."]]}],
		"at": "@Mom", "place": "pudding", "hint": "That's our egg timer. Ask Mom who's been borrowing it.", "talk": [["Norb", "Mother. Sit down. Something with three feet has got our egg timer."], ["Mom", "Oh, hon. Did you see what it said?"], ["Norb", "Forty seconds."], ["Mom", "(She's very pleased about something.)"]],
		"q": ["It's one man, with a very wide CANE", "It's two people, tied together at the ANKLE", "It's a stool. It's gotten LOOSE"], "right": 1,
		"wrong": ["He'd go a lot straighter than that, sweetie.", "", "We counted them, hon. They're all in."],
		"after": [["Mom", "It's Ida's leg and my leg. The other two are our own."], ["Norb", "WHY?"], ["Mom", "It's the three-legged race, hon. At the church picnic. We've come last for twenty-six years."], ["Norb", "I ran in one of those. I came last as well.", "side:sd_pair"], ["Mom", "I know, hon. I was so proud.", "side:sd_pair"], ["Norb", "Who wins?"], ["Mom", "The Fennimores."], ["Norb", "The Fennimores are ninety."], ["Mom", "They're very close."], ["Norb", "..."], ["Norb", "Which foot do you start on?"], ["Mom", "Well, that's what we argue about."],
			["Norb", "It's the middle one, Mother. It's been the middle one the whole way down Farm Lane."], ["Mom", "(She's writing it on her hand.)"]],
		"truth": "It's my mother and Mrs. Hendershot, tied together with a dish towel, at five in the morning. I told them to start on the middle foot. They haven't fallen over since.",
		"end": "There's new tracks by the gate. They've got FOUR feet now. They've let Wanda in.",
		"post": ["PAIR FINISHES RACE", "\"So that's what's down there,\" say neighbors", "Two Maple Street women have reached the far end of the little park for the first time in twenty-six years. They put it down to coaching. The coach, who would not give his name, or stand up, said it was a matter of evidence."]},

	{"id": "occupant", "turn": 62, "from": 5, "sticker": "eye", "tell": 2, "title": "Dear Occupant", "lead": "Nobody in this town's had a tender coupon in four months. Somebody's got ALL of them, and he's not even using them.",
		"stops": [
			{"at": "mailbox", "place": "pudding", "hint": "Start with my own mailbox, on Maple Street. It used to be a job, getting that door shut.", "got": "Everything that came \"TO THE OCCUPANT\" has stopped. I still get the bills.", "no": "That's what you haven't got, baby. It doesn't say who has.",
				"talk": [["Norb", "One bill. It's got a window in it, so it can see me."], ["Norb", "No flyers. No catalogs. No Batterby's, two for one."], ["Norb", "All of that used to say \"TO THE OCCUPANT\". I haven't had an Occupant in months. So who has?"]]},
			{"at": "@Odessa", "place": "pudding", "hint": "Ask Odessa, at the post office, on Gravy Boulevard, downtown.", "got": "Odessa says it's all been delivered, to the Occupant's own address. It's got a lovely view.", "no": "That's just me, telling you I did my job.",
				"talk": [["Norb", "Where's my junk?"], ["Odessa", "Delivered."], ["Norb", "Not to me."], ["Odessa", "Is your name Occupant?"], ["Norb", "...No."], ["Odessa", "Then you're asking me for another man's mail, baby. That's federal."], ["Norb", "There's an actual man?"], ["Odessa", "There's an address."], ["Norb", "What is it?"], ["Odessa", "I can't give out an address. It's got a lovely view, though."]]},
			{"at": "watertower", "place": "pudding", "snap": true, "zoom": [0.75, 6.62, 1.98], "small": "There's something up there, on the edge. It's a dot. It's a dot with a FLAG on it.", "hint": "What's got the best view in town? The old water tower, on Gravy Boulevard. There's something up on the edge of it.", "got": "There's a mailbox on top of the water tower. The name on it is THE OCCUPANT.",
				"talk": [["Norb", "It's a mailbox. It's ninety feet up. It's got a little flag."], ["Norb", "\"THE OCCUPANT. 1 WATER TOWER.\""], ["Norb", "There's a letter sticking out of it. There's hundreds of letters sticking out of it."]]}],
		"at": "@Odessa", "place": "pudding", "hint": "Take the picture back to Odessa, at the post office, on Gravy Boulevard, downtown. There's only one person who could have put that there.", "talk": [["Norb", "I've found him. One Water Tower."], ["Odessa", "(She turns the picture around. She turns it back.)"], ["Odessa", "That's a nice shot. So who is he?"]],
		"q": ["He LIVES in the tower. He's got our coupons", "He's nobody. It's where the JUNK goes", "He's a duck"], "right": 1,
		"wrong": ["Then he's never once bought a stamp.", "", "Ducks have got a P.O. box, baby."],
		"after": [["Norb", "You made him up."], ["Odessa", "People write to him. I get four hundred a day. The rule says I've got to deliver it."], ["Norb", "To me."], ["Odessa", "It never says to you. Read the envelope."], ["Norb", "..."], ["Norb", "How do you get it up there?"], ["Odessa", "Neither snow nor rain, baby. It doesn't say one thing about up."], ["Norb", "There's coupons in there. Batterby's. Two for one."],
			["Odessa", "..."], ["Odessa", "How many?"], ["Norb", "Four months."], ["Odessa", "Well. He's never going to use them."]],
		"truth": "The Occupant of Pudding Falls doesn't exist. He gets four hundred letters a day, he's been approved for nine credit cards, and he may already have won. I've got my coupons. I left him one.",
		"end": "The flag's UP on that mailbox. That means there's something going out.",
		"post": ["NOBODY GETS MOST MAIL", "\"He's very popular,\" says post office", "The town's junk mail has been going to a resident who doesn't live here, or anywhere. The post office says that it has broken no rules, and that it has read them all, twice. Anybody who misses their catalogs may apply to be Occupant. There's a climb."]},

	{"id": "theend", "turn": 88, "from": 7, "far": true, "sticker": "television", "tell": 2, "title": "The End", "lead": "The motel's sign says THE END. Not in the daytime. In the daytime it's a motel.",
		"stops": [
			{"at": "rt_sign", "place": "pudding", "hours": [22.0, 28.0], "wait": 22.5, "hint": "The Second Wind, on Last Street, at the east end of downtown. It's only the end after ten at night.", "early": "\"THE SECOND WIND.\" That's all of it. It's a perfectly good sign. They say it changes after ten at night.", "got": "Seven letters go out at night. What's left says THE END.", "no": "That's what it says, man. It doesn't say who's reading it.",
				"talk": [["Norb", "I took this sign's picture, for the paper. That was meant to be the end of it.", "shot:motel"], ["Norb", "It's gone. Seven letters, all at once, and they were exactly the right seven."], ["Norb", "\"THE END.\""], ["Norb", "Of what? You can't just put that on a motel."]]},
			{"at": "@Cal", "place": "pudding", "hint": "Ask Cal, in the motel's office, on Last Street. If it's the end, he'll have been told what time.", "got": "It ends every night. Cal says it's really peaceful afterward.", "no": "That's just me. I say that about most things.",
				"talk": [["Norb", "What's ending, Cal?"], ["Cal", "Oh. You saw that, huh?"], ["Norb", "WHEN?"], ["Cal", "Tonight, man. Around ten."], ["Norb", "That's not very long."], ["Cal", "It's every night. Around ten."], ["Norb", "And then what happens?"], ["Cal", "(He looks at the wall. It's the wall with the rooms behind it.)"], ["Cal", "It's really peaceful."]]},
			{"at": "et_room3", "place": "pudding", "hours": [21.0, 28.0], "wait": 21.5, "hint": "Cal looked at the wall. There's something going on in Room 3 at night. I'll listen at the door.", "early": "It's quiet in there. It's too early. Whatever it is, it's on at night.", "got": "The man in Room 3 plays till he looks out the window. Then he says goodnight to everybody.",
				"find": {"kind": "listen", "title": "ROOM 3, THE SECOND WIND", "sign": "3", "lines": [["ROOM 3", "This next one's for the lady in Number Two."], ["ROOM 3", "(Trombone. It's a lot of trombone.)"], ["ROOM 3", "Has anybody seen my other shoe?", false], ["ROOM 3", "Thank you. You're too kind. Please, sit down."], ["ROOM 3", "(It stops. A curtain's pulled back.)"], ["ROOM 3", "Ah. There it is. Goodnight, everybody!"]]},
				"talk": [["Norb", "He's thanking people. There's nobody in there. There's one chair."], ["Norb", "And he didn't finish. He looked out of the window, and he stopped in the middle of a note."]]}],
		"at": "@Cal", "place": "pudding", "hint": "Go back to Cal, in the motel's office, on Last Street. I know what you can see from Room 3.", "talk": [["Norb", "I know what the sign's for, Cal."], ["Cal", "...You're not going to tell him, are you, man?"]],
		"q": ["It's the end of the WORLD", "You're closing the motel", "It's to make Room 3 STOP"], "right": 2,
		"wrong": ["I'd have put some chairs out.", "We've got four guests, man. We're packed.", ""],
		"after": [["Cal", "He checked in for one night. That was last year. He asked me if it was too loud, and I'm not good at, you know. No."], ["Norb", "You've got a \"NO\" on the sign."], ["Cal", "Yeah. It's the only one I've got."], ["Cal", "Then one night some of the bulbs went, and he stopped. He bowed, man. I could hear him bow."], ["Norb", "So you never fixed it."], ["Cal", "I put it on a switch."], ["Norb", "He thinks it's a theater."], ["Cal", "He thinks he's been held over."],
			["Norb", "..."], ["Norb", "Is he any good?"], ["Cal", "He's getting good. That's the problem. I've never heard how it ends."]],
		"truth": "Every night a man plays the trombone to a parking lot, and a motel sign tells him when to stop. Tonight Cal's going to leave the lights alone, and find out how it ends.",
		"end": "Paulette turned up, in Room 2. She's brought a tuba. Cal says that's the second wind.",
		"post": ["MOTEL GUEST FINISHES", "Standing ovation \"mostly the ice machine\"", "A trombone recital that began at a motel on Last Street last year came to an end on Thursday. The audience of one asked for another. The performer has checked out, and checked back in, and would like it known that he is now on tour."]}]

const PINS := {"watertower": ["The Occupant's mailbox", "One Water Tower. It's got the best view in town, and no doorbell."]}
const FACTS := ["Every shadow in the world points at midnight. They're all just taking the long way.", "A detective can tell your height from one footprint. From three, he can tell you've got company.",
	"In 1913 you could mail a baby. It was cheaper than the train. Somebody read the rules, and nobody'd written \"baby\".", "Neon's in the air you're breathing right now. You just haven't been plugged in."]

const STATUE := Vector3(96.5, 0, 29.5)
const HEAD := 3.05 # how high up his face is


static func at(id: String) -> int: return int(G.cases.get(id, 0)) if G.hero == "Norb" else 0
static func closed(id: String) -> bool: return at(id) < 0
## Whether there's anything to see of it: he's on it, he could be, or it's all over.
static func out(id: String) -> bool: return G.hero == "Norb" and G.special == "" and (closed(id) or Cases.is_open(id) and Cases.could(id))


## Where Ezekiel's face lands at eight in the morning. It moves a little with the time of year, and so do the rings.
static func mouth() -> Vector3:
	var day: Array = Hours.sun()
	var gone: float = (8.0 - day[0]) / (day[1] - day[0])
	var turn := deg_to_rad(lerpf(100, -40, gone))
	var tilt := deg_to_rad(22.0 + sin(gone * PI) * 34.0)
	return STATUE - Vector3(sin(turn), 0, cos(turn)) * HEAD / tan(tilt)


# ================================================================ what's out there

## Along Maple Street, down Farm Lane, over Gravy Boulevard, and into the little park.
const TRAIL := [[20.8, 37.2], [0.8, 37.2], [-1.0, 39.0], [-1.0, 57.6], [-1.0, 71.2], [-14.0, 71.4], [-16.0, 76.0], [-18.5, 82.0]]
const FALL := [-1.0, 57.6]
const TAPE := [-18.5, 82.8]


static func people(p: Place) -> void:
	if p.key != "pudding": return
	if out("cupcase") and not p.things.has("rt_cup"):
		var q := mouth()
		p.put("rt_cup", q.x, q.z, 0, {"n": 2 if closed("cupcase") else 1}, {"id": "rt_cup", "name": "A cup of coffee", "look": "\"EASY KEEL.\" It's still warm. I'm not going to be the one who wakes him.", "reach": 1.5, "free": true})
	if out("threefeet") and not p.things.has("rt_gate"):
		var n := 4 if closed("threefeet") else 3
		p.put("rt_trail", 0, 0, 0, {"n": n, "k": 0}, {"free": true, "id": "rt_trail", "reach": 0.0})
		p.put("rt_trail", 0, 0, 0, {"n": n, "k": 1}, {"free": true, "id": "rt_trail2", "reach": 0.0})
		p.put("rt_spot", TRAIL[0][0], TRAIL[0][1], 0, {}, {"id": "rt_gate", "name": "The ground, by my gate", "look": "It starts right here. At MY gate.", "reach": 1.6, "free": true})
		if n == 3:
			p.put("rt_fall", FALL[0], FALL[1], 0, {}, {"id": "rt_fall", "name": "A flat patch", "look": "Something fell over here. More than once.", "reach": 1.7, "free": true})
			p.put("rt_tape", TAPE[0], TAPE[1], 0, {}, {"id": "rt_tape", "name": "A washing line", "look": "It's tied across the grass, chest high. There's nothing on it.", "reach": 2.0, "free": true})
	if out("occupant") and p.things.has("watertower") and not p.things.has("rt_box"):
		var t: Vector3 = p.things.watertower.at
		p.put("rt_box", t.x, t.z, 0, {"n": 1 if closed("occupant") else 0}, {"id": "rt_box", "free": true, "reach": 0.0})
	if out("theend") and p.get_meta("eats", {}).has("mt") and not p.things.has("rt_sign"):
		var c: Vector2i = p.get_meta("eats").mt
		p.put("rt_ending", c.x + 20, c.y + Eats.size("mt").y - 0.25, 0, {}, {"id": "rt_ending", "free": true, "y": 3.0, "reach": 0.0})
		p.put("rt_spot", c.x + 22.4, c.y + Eats.size("mt").y + 1.3, 0, {}, {"id": "rt_sign", "name": "The motel's sign", "look": "\"THE SECOND WIND. VACANCY.\"", "reach": 2.0, "free": true})
	_show(p)


## What's there at this hour, and on this ground.
static func _show(p: Place) -> void:
	var see := func(id: String, on: bool) -> void: if p.things.has(id) and is_instance_valid(p.things[id].node): p.things[id].node.visible = on
	see.call("rt_cup", not closed("cupcase") or G.hour > 7.5 and G.hour < 10.0)
	var soft: bool = Game.me != null and Game.me.place == p and Waits.soft(Game.me)
	for id: String in ["rt_trail", "rt_trail2"]: see.call(id, soft)
	see.call("rt_fall", soft)
	see.call("rt_ending", Waits.within([22.0, 28.0]))


static var _wait := 0.0
static var _was := ""
static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0 or g.place == null or g.place.key != "pudding" or G.hero != "Norb": return
	_wait = 0.4
	var is_ := str([out("cupcase"), out("threefeet"), out("occupant"), out("theend"), closed("cupcase"), closed("threefeet"), closed("occupant")])
	if is_ != _was and g.busy == 0:
		if _was != "": for id: String in ["rt_cup", "rt_trail", "rt_trail2", "rt_gate", "rt_fall", "rt_tape", "rt_box"]: g.place.remove(id)
		_was = is_
		people(g.place)
	_show(g.place)


static func verb(id: String) -> String: return {"rt_cup": "Look at the cup", "rt_gate": "Look at the ground", "rt_fall": "Look at the ground", "rt_tape": "Look at the washing line", "rt_sign": "Read the sign"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"rt_sign": g.bark("\"THE END.\" I clapped. Somebody has to." if Waits.within([22.0, 28.0]) else g.place.things[id].look)
		"rt_cup":
			if not g.place.things[id].node.visible: g.bark("There's a row of coffee rings on the ground. He isn't up yet. Or he isn't DOWN yet.")
			elif closed("cupcase"): g.bark(Fresh.of(["\"EASY KEEL\", and \"GNARB\". I had mine standing up. I felt rude.", "Morning, Ezekiel."]))
			else: return false
		"rt_gate":
			if not Waits.soft(g): g.bark("It's dry. Nothing's leaving any tracks today.")
			elif closed("threefeet"): g.bark("Four feet. They started on the middle ones. Good.")
			else: return false
		_: return false
	return true


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"rt_spot": m.size = Vector3.ZERO
		"rt_cup": _cup(m, int(o.get("n", 1)))
		"rt_trail": _trail(m, int(o.get("n", 3)), int(o.get("k", 0)))
		"rt_fall": _fall(m)
		"rt_tape": _tape(m)
		"rt_box": _box(m, int(o.get("n", 0)) == 1)
		"rt_ending": _ending(m)
		_: return false
	return true


static func _cup(m: Kit.Mesher, n: int) -> void:
	m.size = Vector3.ZERO
	m.swept(Vector3(0.7, 0, 0), 2.4, 0.9)
	for i in 7: # every day's, back along the line
		for k in 12: m.bar(Vector3(0.36 + i * 0.2 + cos(k * TAU / 12) * 0.075, 0.016, sin(k * TAU / 12) * 0.075), Vector3(0.36 + i * 0.2 + cos((k + 1) * TAU / 12) * 0.075, 0.016, sin((k + 1) * TAU / 12) * 0.075), 0.011, Color("5a3a22").lerp(Color("8a7a64"), i / 8.0), 0, 0.02, 4)
	for i in n:
		m.at(Vector3(0, 0, i * 0.34))
		m.cyl(Vector3.ZERO, 0.085, 0.12, 0.27, Color("f4efe2"), 0, 0.05, 14).cyl(Vector3(0, 0.27, 0), 0.128, 0.12, 0.035, Color("6a3a2a"), 0, 0.02, 14).cyl(Vector3(0, 0.08, 0), 0.105, 0.114, 0.1, Color("a8443a"), 0, 0.03, 14)
	m.at()


## The way it goes: [where, which way it's heading], a step at a time.
static func _steps() -> Array:
	var l: Array = []
	for i in TRAIL.size() - 1:
		var a := Vector2(TRAIL[i][0], TRAIL[i][1])
		var b := Vector2(TRAIL[i + 1][0], TRAIL[i + 1][1])
		var n := maxi(1, roundi(a.distance_to(b) / 0.8))
		for k in n: l.append([a.lerp(b, float(k) / n), (b - a).normalized()])
	return l


static func _trail(m: Kit.Mesher, feet: int, half: int) -> void:
	m.size = Vector3.ZERO
	var l := _steps()
	var mud := Color("3a2a1e")
	@warning_ignore("integer_division")
	var mid := l.size() / 2
	for i in range(0 if half == 0 else mid, mid if half == 0 else l.size()):
		var d: Vector2 = l[i][1]
		var side := Vector2(-d.y, d.x)
		var q: Vector2 = l[i][0] + side * (sin(i * 0.9) * 0.16 + sin(i * 0.37) * 0.1) # it lurches
		var turn := rad_to_deg(atan2(d.x, d.y)) + sin(i * 1.7) * 9.0
		var both: Array = [[-0.34, 0.11, 0.26], [0.34, 0.15, 0.37]] if i % 2 == 0 else [[0.0, 0.27, 0.34]] if feet == 3 else [[-0.14, 0.2, 0.33], [0.2, 0.2, 0.33]] # the outside ones, and then what's tied together
		for f: Array in both:
			var at_ := q + side * float(f[0])
			m.at(Vector3(at_.x, 0.014, at_.y), Vector3(0, turn, 0))
			m.box(Vector3(0, 0, f[2] * 0.22), Vector3(f[1], 0.008, f[2] * 0.56), mud, 0, 0.022).box(Vector3(0, 0, -f[2] * 0.34), Vector3(f[1] * 0.8, 0.008, f[2] * 0.3), mud, 0, 0.022)
	m.at()


static func _fall(m: Kit.Mesher) -> void:
	m.size = Vector3.ZERO
	var mud := Color("3a2a1e")
	m.at(Vector3(-0.34, 0.012, 0), Vector3(0, 12, 0)).soft(Vector3.ZERO, Vector3(0.5, 0.012, 1.7), 0.005, mud, 0, 0.022)
	m.at(Vector3(0.36, 0.012, 0.1), Vector3(0, -9, 0)).soft(Vector3.ZERO, Vector3(0.52, 0.012, 1.25), 0.005, mud, 0, 0.022)
	for i in 7: m.at(Vector3(1.0 + i % 5 * 0.09 + (0.62 if i > 4 else 0.0), 0.016, 0.35), Vector3(0, 0, 0)).box(Vector3.ZERO, Vector3(0.025, 0.01, 0.3), mud, 0, 0.022)
	m.at(Vector3(1.2, 0.02, 0.35), Vector3(0, 58, 0)).box(Vector3.ZERO, Vector3(0.025, 0.01, 0.62), mud, 0, 0.022)
	m.at().bar(Vector3(0.28, 0.07, -0.2), Vector3(0.44, 0.07, -0.12), 0.055, Color("f08ab0"), 0, 0.08, 10)


static func _tape(m: Kit.Mesher) -> void:
	m.size = Vector3(0.3, 1.2, 0.3)
	for x: float in [-1.7, 1.7]: m.bar(Vector3(x, 0, 0), Vector3(x, 1.35, 0), 0.05, Color("6a4a30"), 1)
	for i in 8: # it hangs a bit
		var a := -1.7 + i * 0.425
		m.bar(Vector3(a, 1.2 - 0.14 * (1.0 - pow(a / 1.7, 2)), 0), Vector3(a + 0.425, 1.2 - 0.14 * (1.0 - pow((a + 0.425) / 1.7, 2)), 0), 0.014, Color("f4f0e4"), 0, 0.05)
	for x: float in [-0.9, -0.5, 1.1]: m.box(Vector3(x, 1.08, 0), Vector3(0.03, 0.12, 0.03), Color("d8b070"))
	m.cyl(Vector3(2.4, 0, 0.3), 0.26, 0.23, 0.44, Color("7a5a3a"), 1)
	m.cyl(Vector3(2.4, 0.44, 0.3), 0.1, 0.1, 0.05, Color("f4efe2"), 0, 0.04, 14).ball(Vector3(2.4, 0.53, 0.3), Vector3(0.1, 0.08, 0.1), Color("e84a3a"), 0, 0.05)


## On the walkway around the tank, on the side he sees it from.
static func _box(m: Kit.Mesher, up: bool) -> void:
	m.size = Vector3.ZERO
	m.at(Vector3(0.75, 6.02, 1.98), Vector3(0, 20, 0))
	m.bar(Vector3.ZERO, Vector3(0, 0.42, 0), 0.05, Color("6a4a30"))
	m.box(Vector3(0, 0.56, 0), Vector3(0.62, 0.3, 0.36), Color("3a5a8a")).bar(Vector3(-0.31, 0.7, 0), Vector3(0.31, 0.7, 0), 0.18, Color("3a5a8a"), 0, 0.0, 14)
	m.box(Vector3(0, 0.62, 0.185), Vector3(0.58, 0.24, 0.01), Color("f4efe2"), 0, 0.05)
	m.say(Vector3(0, 0.67, 0.2), Vector3.ZERO, "THE OCCUPANT", 0.086, Color("2a2420")).say(Vector3(0, 0.56, 0.2), Vector3.ZERO, "1 WATER TOWER", 0.07, Color("2a2420"))
	for i in 5: m.at(Vector3(0.75, 6.02, 1.98), Vector3(0, 20, 0)).box(Vector3(-0.38 - i * 0.02, 0.5 + i * 0.06, -0.04 + i % 2 * 0.06), Vector3(0.24, 0.02, 0.2), [Color("f8f4e6"), Color("f0d8a0"), Color("e8e4f0")][i % 3], 0, 0.04)
	for i in 6: m.box(Vector3(-0.6 + sin(i * 2.1) * 0.12, 0.02 + i * 0.022, 0.05 + cos(i * 1.3) * 0.08), Vector3(0.26, 0.02, 0.18), [Color("f8f4e6"), Color("f0b0a0"), Color("d8e8f0")][i % 3], 0, 0.04)
	m.bar(Vector3(0.36, 0.5, 0.0), Vector3(0.36, 0.92, 0.0) if up else Vector3(0.36, 0.5, 0.4), 0.02, Color("d8322a")).box(Vector3(0.36, 0.88, 0.07) if up else Vector3(0.36, 0.57, 0.34), Vector3(0.02, 0.12, 0.14), Color("d8322a"), 0, 0.1)
	m.at()


## The same board as in et_props.gd, a hair in front of it, with seven letters gone.
static func _ending(m: Kit.Mesher) -> void:
	m.size = Vector3.ZERO
	m.box(Vector3(0, 1.36, 0.115), Vector3(4.36, 0.62, 0.02), Color("1e4a48"))
	const WORDS := "THE SECOND WIND"
	const LIT := [0, 1, 2, 5, 8, 9]
	var px := 0.4
	var f := Kit.title
	var wide := f.get_string_size(WORDS, HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x / 100.0 * px
	for i in WORDS.length():
		if WORDS[i] == " ": continue
		var from := f.get_string_size(WORDS.left(i), HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x / 100.0 * px
		var w := f.get_string_size(WORDS[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x / 100.0 * px
		m.say(Vector3(from + w / 2 - wide / 2, 1.38, 0.135), Vector3.ZERO, WORDS[i], px, Color("ffe8b8") if i in LIT else Color("2c5a56"), "title")


# ================================================================ a test
static func robot(g: Game) -> void:
	var s := g.story
	var need_ := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: right time, " + what)
	# after midnight
	g.set_hour(1.0, true)
	need_.call(Waits.within([22.0, 28.0]) and not Waits.within([7.6, 8.5]), "one in the morning")
	g.set_hour(12.0, true)
	need_.call(not Waits.within([22.0, 28.0]), "noon")
	await g.go("pudding", "busstop")
	for c: Dictionary in CASES:
		G.cases[c.id] = 0
		G.follow = c.id
		people(g.place)
		for q: Dictionary in c.stops + [c]:
			if q.at.begins_with("@") or not g.place.things.has(q.at):
				need_.call(q.at.begins_with("@"), "%s isn't there" % q.at)
				continue
			var to: Vector3 = g.place.things[q.at].at
			var way := g.place.path(g.place.spots.busstop, to)
			need_.call(not way.is_empty() and way[-1].distance_to(to) < maxf(1.6, float(g.place.things[q.at].reach)) + 0.3, "he can't get to %s" % q.at)
			if q.has("hours"):
				g.set_hour(fposmod(float(q.hours[1]) + 1.0, 24.0), true)
				need_.call(Waits.early(g, q) and s.case_hint(c.id) != "", "%s is there at any hour" % q.at)
				need_.call(Waits.within(q.hours) == false, "hours")
				g.set_hour(float(q.wait), true)
				need_.call(not Waits.early(g, q), "%s: he waits, and it's still not time" % q.at)
	# he can wait for the rain, and come back later
	Seasons.hold = 1.2
	G.follow = "threefeet"
	var stop: Dictionary = CASES[1].stops[0]
	need_.call(Waits.early(g, stop) and "wait" in s.case_hint("threefeet"), "it's dry, and he isn't told")
	need_.call(await Waits.stop(s, stop) == false and Waits.soft(g), "he waited, and it's dry")
	Seasons.hold = 3.6
	need_.call(Waits.soft(g), "no tracks in the snow")
	Seasons.hold = -1.0
	# whoever he's come for isn't in yet, so he can wait on the mat
	if Hours.whole():
		G.follow = "occupant"
		G.cases["occupant"] = 1
		g.set_hour(20.0, true)
		g.norb.position = g.place.nearest_free(g.place.things.sh_po_door.at + Vector3(0, 0, 1.0))
		Extras.people(g.place)
		need_.call(not g.place.folk.has("Odessa") and s.case_id() == "sh_po_door", "nothing leads to the post office at night")
		s.right = 1
		await s.use("sh_po_door")
		need_.call(not g.place.folk.has("Odessa"), "it opened while he was gone")
		s.right = -1
		await s.use("sh_po_door")
		need_.call(g.place.folk.has("Odessa") and G.hour < 9.0 and s.case_id() == "@Odessa", "he waited all night, and it's still shut")
	need_.call(g.busy == 0, "he's still waiting")
	print("RIGHT TIME ok")
