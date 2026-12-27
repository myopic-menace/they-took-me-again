class_name Court
extends RefCounted
## SPOILERS. The People v. Commander Biscuits. A fish is missing, a cat was in the box, and he's only got one lawyer.
## It runs from the case of the same name (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd.

const CAT := "Commander Biscuits"
const DIG := [["jd_e_hook", "Look at where the fish was", "Over the judge's bench. There's a fish shaped piece of nothing.", "jd_plaque"], ["jd_e_box", "Look at the box he was found in", "The evidence room. It's the door on the right of the bench.", "jd_box"], ["jd_e_book", "Read the visitors' book", "The lobby. Everybody signs in. Even criminals.", "jd_book"], ["jd_e_lost", "Go through the lost and found", "The records room, back past the lobby. People lose things. I FIND them.", "jd_lost"]]
const LOOT := [["jd_robe_", "Look at the robe", "It's on the hook. It smells.", "jd_robe"], ["jd_tools_", "Look in the toolbox", "Why's a judge got a toolbox?", "jd_toolbox"], ["jd_note_", "Read what's on his desk", "The Commander's sitting on it. That's how you know it's important.", "jd_desk"]]

## What he's got: a name, and what's so good about it.
const EVIDENCE := {
	"screws": ["Four screws", "Undone with a screwdriver. And put in a neat little row."],
	"box": ["The fish's box", "Three feet long. One cat, asleep. There's a dent the exact SHAPE of him."],
	"book": ["Visitors' book", "2:14 AM. \"A. CAT.\" In fountain pen. With a period."],
	"glasses": ["A pair of glasses", "Mrs. Hendershot's. In the lost and found since noon the day before."],
	"receipt": ["A receipt", "Signed this morning. \"ONE BASS, LARGE. DROPPED OFF IN PERSON.\""],
}

## Who's in the chair: what they swear to, what's wrong with it, and what he says when he picks the wrong bit.
const SWORN := {
	"hendershot": {"who": "Mrs. Hendershot", "has": ["screws", "box", "book", "glasses"], "right": [[2, "glasses"]],
		"says": [["Mrs. Hendershot", "I was at my window. I'm always at my window."], ["Mrs. Hendershot", "It was fourteen minutes past two in the morning."], ["Mrs. Hendershot", "I saw that cat as clear as day. Every whisker."], ["Mrs. Hendershot", "And he had that fish tucked under one arm."]],
		"hint": "How clear is clear? What did she have on?"},
	"steve": {"who": "Regular Steve", "has": ["screws", "box", "book", "glasses"], "right": [[2, "screws"]],
		"says": [["Regular Steve", "I WAS STANDING IN THE SQUARE. IT IS A HOBBY."], ["Regular Steve", "THE CAT WENT IN BY THE DOOR. HE WIPED HIS FEET."], ["Regular Steve", "HE TOOK DOWN THE FISH. BY HIMSELF. WITH HIS HANDS."], ["Regular Steve", "HE WAS SIX FEET TALL AND HE HAD A LONG BLACK DRESS."]],
		"hint": "With his hands. What would he have needed? And what would he have needed to hold it with?"},
	"judge": {"who": "Judge Pike", "has": ["screws", "box", "book", "glasses", "receipt"], "right": [[2, "receipt"], [1, "screws"]],
		"says": [["Judge Pike", "I went home at five o'clock. I had soup."], ["Judge Pike", "I couldn't work a screwdriver if you paid me. I'm a man of letters."], ["Judge Pike", "I have not set eyes on Dennis since yesterday."], ["Judge Pike", "He was like a brother to me. A wet brother."]],
		"hint": "He signed something this morning. He dropped somebody off."},
}

const NOPE := [["Judge Pike", "I don't see it, Mr. Plunkett."], ["Judge Pike", "That's just a thing, and then another thing."], ["Judge Pike", "Is this going somewhere? I've got a sandwich."], ["Judge Pike", "The court is trying very hard."]]

## What he says to twelve cats.
const SPEECH := ["Ladies. Gentlemen. Cats.", "You've heard a lot of WORDS today.", "Some of them were mine. MOST of them were mine.", "But who here hasn't slept in a box?", "Who here hasn't sat on something important?", "He didn't run. He didn't hide. He didn't even wake up.", "Is that a criminal? Or is that a cat?", "If the box fits... you must... ACQUIT. The defense rests. So's the defendant."]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


## Only one of him's real at a time: 0 in the cell, 1 on the defense table, 2 on the judge's desk.
func _cat(where: int) -> void:
	for i in 3:
		g.place.things["jd_cat%d" % i]["node"].visible = i == where
		g.place.things["jd_cat%d" % i].reach = 2.0 if i == where and i < 2 else 0.0


func _gavel(n := 1) -> void:
	for i in n:
		Sound.play("slam", -4.0)
		g.stage.shake = 0.08
		await g.wait(0.16)


func folk() -> void:
	if G.place != "court": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	var id: String = s.now.id
	_cat(0 if id == "jd_cell" else 2 if id == "jd_recess" else 1)
	if id != "jd_cell": g.place.unlock("jd_door2")
	if id in ["jd_recess", "jd_judge", "jd_close"]: g.place.unlock("jd_door3")
	if id in ["jd_cell", "jd_dig"]:
		_put("Sheriff Buckley", 12.4, 17.6 if id == "jd_cell" else 22.6, 0, "hips")
		_put("Brad", 33.2, 21.4, 180)
		return
	_put("Sheriff Buckley", 36.6, 19.4, 270, "hips")
	_put("Ms. Quill", 27.0, 15.9, 0, "type")
	if id == "jd_recess":
		_put("Brad", 33.2, 21.4, 180, "asleep")
	else:
		_put("Brad", 33.2, 21.4, 180, "arms")
	if id != "jd_recess" and id != "jd_judge":
		_judge()
	for q: Array in [["Mrs. Hendershot", 25.6, 26.1, 180], ["Wanda", 27.2, 26.1, 180], ["Regular Steve", 33.0, 26.1, 180], ["Mom", 28.0, 28.1, 180], ["Kiran", 32.0, 28.1, 180]]:
		if not (id == "jd_one" and q[0] == "Mrs. Hendershot"): _put(q[0], q[1], q[2], q[3], "sit")
	if id == "jd_one": _witness("Mrs. Hendershot")
	if id == "jd_judge": _witness("Judge Pike")


func _judge() -> void:
	_put("Judge Pike", 30.0, 13.0, 0).position.y = 0.5


func _witness(who: String) -> void:
	if g.place.folk.has(who): g.place.drop(who)
	_put(who, 34.4, 14.6, 0, "stand").position.y = 0.3


## Puts him at the defense table, looking at the chair.
func _floor() -> void:
	g.norb.position = g.place.spots["floor"]
	g.norb.turn(2.6, true)


func _cross(which: String) -> void:
	var m := Cross.new()
	m.what = SWORN[which]
	await g.play(m)


# ================================================================ the trial

func steps() -> Array:
	return [
	{"id": "jd_cell", "aside": true, "no_cases": true, "place": "court", "spot": "lobby", "turn": 180.0, "hour": 9.0, "title": ["PUDDING COUNTY COURTHOUSE", "The People v. Commander Biscuits"], "goal": "See your client", "sub": "The holding cell. Through the lobby, and through records. He's been in there all night.", "at": "jd_cat0", "need": ["jd_took"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "They've arrested my cat.")
			await say("Norb", "MY cat. He's nine. He's got a heart MURMUR.")
			g.hush()
			g.loose(),
		"on": {
			"jd_cat0": func() -> void:
				await talk([["Norb", "Commander! What have they done to you?"], [CAT, "..."], ["Norb", "He's not talking. GOOD. Don't say a word."], ["Sheriff Buckley", "He's charged with theft, Norbert. Big Dennis is gone."], ["Norb", "The fish?"], ["Sheriff Buckley", "Forty one pounds. Biggest bass this county ever caught. He's been over the judge's bench since 1961. And this morning there's no Dennis, and there's a cat asleep in his box."],
					["Norb", "That's not evidence. That's a box. If you put a box down, there's a cat in it. That's science."], ["Sheriff Buckley", "Trial's at ten. He's allowed a lawyer."], ["Norb", "I'll do it."], ["Sheriff Buckley", "You're not a lawyer."], ["Norb", "I've seen four hundred hours of courtroom television, Dale. Lying down."], [null, "meow"], ["Norb", "That's him accepting."]])
				s.done("jd_took"),
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "I read him his rights. He licked his foot."], ["Norb", "That's his right."]]),
			"@Brad": func() -> void: await talk([["Brad", "What's up, Debunkers! I'm the PROSECUTOR."], ["Norb", "You're not a lawyer either."], ["Brad", "They needed somebody with a blazer."]])}},

	{"id": "jd_dig", "aside": true, "no_cases": true, "place": "court", "back": "cell", "goal": "Find something that'll save him", "sub": "", "at": func() -> String:
			for q: Array in DIG:
				if not G.did(q[0]): return q[3]
			return "",
		"need": ["jd_e_hook", "jd_e_box", "jd_e_book", "jd_e_lost"], "goals": DIG, "keep": true,
		"cast": folk,
		"on": {
			"jd_plaque": func() -> void:
				await _find("jd_e_hook", "screws", [["Norb", "\"BIG DENNIS. 41 LBS. HE PUT UP A FIGHT.\" And nothing. Just a clean bit of wall. In the shape of a fish."], ["Norb", "Four screws. Undone. And somebody's laid them out in a row. On a hankie."], ["Norb", "He's never put anything in a row in his life."]]),
			"jd_box": func() -> void:
				await _find("jd_e_box", "box", [["Norb", "The scene of the crime. It's cardboard. It's fish scented. It's three feet long."], ["Norb", "...I'd have gotten in it."], ["Norb", "And there's a dent. That's him. I'd know that dent anywhere. He's slept ALL night. You don't get a dent like that from a quick one."]]),
			"jd_book": func() -> void:
				await _find("jd_e_book", "book", [["Norb", "\"5:02 PM. W. PIKE, OUT.\" \"2:14 AM...\""], ["Norb", "\"A. CAT.\" In fountain pen."], ["Norb", "That's lovely handwriting. That's the handwriting of a much older cat."]]),
			"jd_lost": func() -> void:
				await _find("jd_e_lost", "glasses", [["Norb", "One mitten. One mitten. A tooth. ...One mitten."], ["Norb", "Glasses. \"IF FOUND, RETURN TO I. HENDERSHOT. DO NOT LOOK THROUGH THEM. YOU'LL FALL OVER.\""], ["Norb", "Handed in at noon, yesterday. And nobody's come for them."], ["Norb", "I looked through them. I need somebody to hold my hat."]]),
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "Ten o'clock, Norbert. And tuck your shirt in."], ["Norb", "It's not a SHIRT, it's a robe."], ["Sheriff Buckley", "Then tuck your robe in."]]),
			"@Brad": func() -> void: await talk([["Norb", "What've you got, Brad?"], ["Brad", "Two eyewitnesses, and a chart."], ["Norb", "What's the chart of?"], ["Brad", "Cats. It goes up."]])},
		"after": func() -> void:
			await talk([["Norb", "Screws. A box. A book. And a pair of glasses. That's four things. That's a case."], ["Sheriff Buckley", "All rise!"]])
			await g.ui.fade(1.0, 0.7)},

	{"id": "jd_one", "aside": true, "no_cases": true, "place": "court", "spot": "floor", "turn": 150.0, "hour": 10.0, "title": ["COURTROOM ONE", "There's Only The One."], "goal": "Question the first witness", "sub": "Mrs. Hendershot. She sees everything. She's TOLD everybody.", "at": "@Mrs. Hendershot", "need": ["jd_w1"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await _gavel(3)
			await say("Judge Pike", "This court is in session. The Honorable Walter Pike. That's me. Sit down, everybody. Except him, he's only little.")
			await say("Judge Pike", "How does the cat plead?")
			await say(CAT, "...")
			await say("Norb", "He pleads the FIFTH, your honor. And he'd like it noted that there's no radiator in his cell.")
			await say("Judge Pike", "Noted. The defendant's entitled to a jury of his peers. Sheriff?")
			await say("Sheriff Buckley", "Got twelve, your honor. Took me all morning. I had to use tuna.")
			g.cam(Vector3(23.0, 0, 18.4), 8.5)
			Sound.play("meow")
			await g.wait(0.5)
			await say("Norb", "That's twelve cats.")
			await say("Judge Pike", "It's the law, Mr. Plunkett.")
			await say("Norb", "...It's a GREAT law.")
			g.cam_back()
			await say("Brad", "Your honor, the People call Mrs. Ida Hendershot. She saw the whole thing. It's gonna be SO good.")
			g.hush()
			g.loose(),
		"on": {"@Mrs. Hendershot": func() -> void:
				_floor()
				await talk([["Mrs. Hendershot", "I know what I saw, Norbert Plunkett. I wrote it down. I write it ALL down."], ["Norb", "We'll see what you SAW, Ida."]])
				await _cross("hendershot")
				g.lock()
				await say("Norb", "\"Every whisker.\" Mrs. Hendershot, how many fingers am I holding up?")
				await say("Mrs. Hendershot", "That's a lamp.")
				await say("Norb", "I'm holding up your GLASSES! They've been in the lost and found since NOON! You couldn't see a whisker! You couldn't see a WALRUS!")
				Sound.play("alert", -6.0)
				await say("Mrs. Hendershot", "...I saw something. It was tall. It was walking like it had a bad hip.")
				await say("Norb", "Does that look like it's got a hip?")
				await say(CAT, "...")
				await _gavel(2)
				await say("Judge Pike", "He's got a point. Give the lady her glasses back.")
				await say("Mrs. Hendershot", "Oh! ...Norbert. Is that what you've been wearing?")
				g.hush()
				g.loose()
				s.done("jd_w1"),
			"@Judge Pike": _bench, "@Brad": _brad}},

	{"id": "jd_two", "aside": true, "no_cases": true, "place": "court", "back": "floor", "goal": "Question the second witness", "sub": "Regular Steve. He was in the square all night. NOBODY asked him why.", "at": "@Regular Steve", "need": ["jd_w2"],
		"cast": func() -> void:
			folk()
			if G.place == "court": _witness("Regular Steve"),
		"run": func() -> void: await talk([["Brad", "Okay! Okay. She was the warm up. The People call Regular Steve!"], ["Judge Pike", "Do you swear to tell the truth?"], ["Regular Steve", "I DO NOT SWEAR. MY MOTHER IS LISTENING."], ["Judge Pike", "...I'll allow it."]]),
		"on": {"@Regular Steve": func() -> void:
				_floor()
				await talk([["Regular Steve", "HELLO NORBERT. I AM IN A SPECIAL CHAIR."], ["Norb", "You're under OATH, Steve."], ["Regular Steve", "I THOUGHT IT WAS A LAMP."]])
				await _cross("steve")
				g.lock()
				await say("Norb", "Four screws, Steve. Undone. With a screwdriver. Commander, show the court your hands.")
				await say(CAT, "...")
				await say("Norb", "He doesn't have any! He's got BEANS! He can't open a DOOR! He can't open a bag that's already OPEN!")
				await say("Regular Steve", "THEN IT WAS A DIFFERENT CAT. SIX FEET. BLACK DRESS. GRAY FUR ON HIS CHIN.")
				await say("Norb", "Steve. That's not a cat. That's a man. That's a man in a...")
				await say("Judge Pike", "RECESS!")
				await _gavel(3)
				await say("Norb", "I hadn't finished.")
				await say("Judge Pike", "Twenty minutes! The court needs... a sandwich! Nobody go in my office!")
				g.hush()
				g.loose()
				s.done("jd_w2"),
			"@Judge Pike": _bench, "@Brad": _brad},
		"after": func() -> void: await g.ui.fade(1.0, 0.6)},

	{"id": "jd_recess", "aside": true, "no_cases": true, "place": "court", "spot": "floor", "turn": 180.0, "hour": 11.0, "goal": "Follow the Commander", "sub": "", "at": func() -> String:
			for q: Array in LOOT:
				if not G.did(q[0]): return q[3]
			return "",
		"need": ["jd_robe_", "jd_tools_", "jd_note_"], "goals": LOOT, "keep": true,
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.6)
			await say("Norb", "Commander? He was RIGHT here. He was on the table. He was my client.")
			Sound.play("meow", -8.0)
			Sound.play("door", -6.0)
			await say("Norb", "He's gone into the judge's office. He's gone STRAIGHT in. Nobody's ever told him he can't go somewhere.")
			g.hush()
			g.loose(),
		"on": {
			"jd_robe": func() -> void:
				if G.did("jd_robe_"):
					g.bark("It's a robe. I've got one. Mine's got BUTTER on it.")
					return
				await talk([["Norb", "Long. Black. It's a DRESS, if you're Steve."], ["Norb", "And there's something on the sleeve. It's shiny. It's..."], ["Norb", "That's a scale. That's not a justice scale. That's a FISH scale."]])
				s.done("jd_robe_"),
			"jd_toolbox": func() -> void:
				if G.did("jd_tools_"):
					g.bark("One screwdriver. Slightly used.")
					return
				await talk([["Norb", "A hammer. That's just a gavel that's been to work."], ["Norb", "And a screwdriver. With an initial on it. \"W\"."], ["Norb", "W. That could be anybody. That could be Wanda. That could be the letter M, if he was upside down."]])
				s.done("jd_tools_"),
			"jd_desk": func() -> void:
				if G.did("jd_note_"):
					g.bark("He's sitting on it again. He's not GIVING it back.")
					return
				await talk([["Norb", "What are you sitting on? Commander. Up. UP. You're obstructing justice."], [CAT, "..."], [null, "rustle"], ["Norb", "\"ONE BASS, LARGE. DROPPED OFF IN PERSON, 8 AM. ONE MOTOR. ONE SPEAKER. SIGNED, W. PIKE.\""], ["Norb", "...Commander. You didn't come in here for a nap. You came in here for the truth."], [CAT, "..."], ["Norb", "And a nap."]])
				s.done("jd_note_"),
			"@Brad": func() -> void: await talk([["Norb", "Brad. The trial's in ten minutes."], ["Brad", "...objection, mom..."]]),
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "You didn't see me not see you go in there."], ["Norb", "...What?"], ["Sheriff Buckley", "Exactly."]])},
		"after": func() -> void: await g.ui.fade(1.0, 0.6)},

	{"id": "jd_judge", "aside": true, "no_cases": true, "place": "court", "spot": "floor", "turn": 150.0, "hour": 11.4, "goal": "Question the judge", "sub": "Can you DO that? I'm doing it.", "at": "@Judge Pike", "need": ["jd_w3"],
		"cast": folk,
		"run": _myself,
		"on": {"@Judge Pike": _pike, "@Brad": _brad}},

	{"id": "jd_close", "aside": true, "no_cases": true, "place": "court", "spot": "jury", "turn": 270.0, "hour": 12.0, "goal": "Talk to the jury", "sub": "Twelve cats. Eight minutes of speech. One flashlight.", "at": "jd_jury", "need": ["jd_free"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await talk([["Judge Pike", "Closing arguments. The People first."], ["Brad", "So, uh. We've got a chart."], ["Judge Pike", "The judge did it, son. I did it. I've just said."], ["Brad", "...The chart still goes UP, though."], ["Judge Pike", "Mr. Plunkett. The law says the jury decides. And the jury isn't listening."], ["Norb", "They will be."]]),
		"on": {"jd_jury": _closing, "@Judge Pike": _bench, "@Brad": _brad},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot: await g.ui.title("THE PEOPLE V. COMMANDER BISCUITS", "Not Guilty. Not Listening.", 2.8)
			for n: String in g.place.folk.keys(): g.place.drop(n)
			g.loose()
			s.come_back()}]


func _bench() -> void:
	await talk([["Norb", "Permission to approach the bench?"], ["Judge Pike", "You're already here."], ["Norb", "Permission to have been approaching it?"], ["Judge Pike", "Granted."]])


func _brad() -> void:
	await talk([["Brad", "This is going great."], ["Norb", "For who?"], ["Brad", "For my channel."]])


func _find(flag: String, what: String, lines: Array) -> void:
	if G.did(flag):
		g.bark("I've got that. It's in my evidence bag. It's a bread bag.")
		return
	await talk(lines)
	Sound.play("clue")
	g.ui.toast("Evidence: " + EVIDENCE[what][0], EVIDENCE[what][1], UI.AMBER)
	s.done(flag)


## He's the only one who knows where the cat was. So he'll have to ask himself.
func _myself() -> void:
	g.lock()
	_judge()
	g.place.drop("Judge Pike")
	_judge()
	g.ui.fade(0.0, 0.7)
	await g.wait(0.7)
	await _gavel(2)
	await say("Judge Pike", "We're back. Does the defense have any witnesses of its own?")
	await say("Norb", "One, your honor. The defense calls... Norbert Plunkett.")
	await say("Judge Pike", "That's you.")
	await say("Norb", "He's the BEST one.")
	for i in 3:
		await _swap(true)
		await _swap(false)
		if i == 0:
			await say("Norb", "Mr. Plunkett. Is it true you live in a basement?")
			await _swap(true)
			await say("Norb", "It's a garden level suite.")
			await _swap(false)
			await say("Norb", "He's very good, your honor.")
		elif i == 1:
			await say("Norb", "And where were you, at fourteen minutes past two in the morning?")
			await _swap(true)
			var k := await g.ask(["\"Asleep.\"", "\"On the radio.\"", "\"...Do I have to say?\""])
			await say("Norb", ["Asleep. In bed. Like a normal person.", "On the radio. Listening. Like always.", "...Do I have to say? In front of Brad?"][k])
			await _swap(false)
			await say("Norb", "May I remind you that you're under oath?")
		else:
			await _swap(true)
			await say("Norb", "...I was reading him my forum posts.")
			await say("Norb", "All of them. From the start. I do the voices.")
			break
	await _swap(false)
	await say("Norb", "And did he listen, Mr. Plunkett?")
	await _swap(true)
	await say("Norb", "He's the only one who ever has.")
	await g.wait(0.6)
	await say("Norb", "He stayed till three. Then he went out, and he found a box. He's nine. He's allowed a box.")
	await say("Mom", "He does do lovely voices.")
	await _swap(false)
	await say("Norb", "No further questions. ...I'm going to need a minute.")
	await g.wait(0.5)
	await say("Norb", "So it wasn't him. It was somebody tall. With a bad hip. In a long black dress.")
	await say("Norb", "Your honor. The defense calls... YOUR HONOR.")
	Sound.play("alert", -4.0)
	await say("Judge Pike", "Objection!")
	await say("Judge Pike", "...Overruled. Darn it.")
	g.place.drop("Judge Pike")
	_witness("Judge Pike")
	g.hush()
	g.cam_back()
	g.loose()


## Into the chair, or out of it.
func _swap(chair: bool) -> void:
	Sound.play("whoosh", -10.0)
	g.norb.position = Vector3(34.4, 0.3, 14.6) if chair else g.place.spots["floor"]
	g.norb.turn(0.0 if chair else 2.6, true)
	g.place.look_round(g.norb.position)
	g.cam(Vector3(31.4, 0, 17.4), 8.0)
	await g.wait(0.18)


func _pike() -> void:
	if G.did("jd_w3"): return
	_floor()
	g.cam_back()
	await talk([["Judge Pike", "I'd like it on the record that I'm a very busy man."], ["Norb", "Where's the fish, Walter?"]])
	await _cross("judge")
	g.lock()
	await say("Norb", "\"ONE BASS, LARGE. DROPPED OFF IN PERSON.\" At eight o'clock this MORNING! There's fish on your sleeve! There's a screwdriver in your OFFICE!")
	await say("Judge Pike", "That could be anybody's bass!")
	await say("Norb", "You signed in as A. CAT!")
	await g.wait(0.5)
	await say("Judge Pike", "...I panicked. I had the pen in my hand.")
	await say("Judge Pike", "Yes. I took him down. It's only a loan. A... a person asked me. They want to have him fitted.")
	await say("Norb", "Fitted with what?")
	await say("Judge Pike", "He's going to sing.")
	await say("Norb", "...")
	await say("Norb", "Sing what?")
	await say("Judge Pike", "I'm under oath not to say.")
	await say("Norb", "Who to? You're the judge.")
	await say("Judge Pike", "I swore myself in. I was very stern about it.")
	await say("Norb", "So you let a CAT take the blame!")
	await say("Judge Pike", "He didn't SAY anything! I kept waiting for him to say something!")
	await say(CAT, "...")
	Sound.play("purr", -4.0)
	await say("Sheriff Buckley", "Well, that's that, then. We can all go to lunch.")
	await say("Judge Pike", "We can't. It's gone to the jury. That's the law.")
	g.hush()
	await g.ui.fade(1.0, 0.7)
	g.loose()
	s.done("jd_w3")


func _closing() -> void:
	if G.did("jd_free"): return
	var k := await g.play(Dot.new())
	g.lock()
	g.cam(Vector3(24.0, 0, 18.4), 8.5)
	await say("Norb", "They watched. All of them. That one's crying." if k > 0.7 else "Most of them watched. One of them watched the wall. He's my HOLDOUT.")
	await say("Judge Pike", "Has the jury reached a verdict?")
	Sound.play("meow")
	await g.wait(0.7)
	await say("Judge Pike", "Then you know how it goes. There's two cups on the ledge. One's guilty, and one's NOT GUILTY. Take your time.")
	await g.wait(1.2)
	await say("Norb", "He's looking at them. He's got his paw out. He's looking right at me...")
	await g.wait(0.7)
	g.place.things["jd_cup"]["node"].hide()
	Sound.play("bonk")
	g.stage.shake = 0.1
	await g.wait(0.5)
	await say("Sheriff Buckley", "He's knocked GUILTY on the floor, your honor.")
	await say("Judge Pike", "Is that a yes, or a no?")
	await say("Norb", "That's a NO! If they push it off, they don't want it! That's a NO!")
	Sound.play("cheer")
	await _gavel(3)
	await say("Judge Pike", "Not guilty! The cat's free to go!")
	await say(CAT, "...")
	await say("Norb", "He's not going anywhere. He's found the law books.")
	Sound.play("purr", -4.0)
	await say("Brad", "Aw, man. I've never won one of these.")
	await say("Norb", "How many have you done?")
	await say("Brad", "Just this one.")
	await say("Judge Pike", "Mr. Plunkett. You've got no training, you shouted at an old lady, and you called yourself as a witness and then told yourself off.")
	await say("Judge Pike", "That's the best lawyering we've had in here since 1961.")
	await say("Norb", "I'd like to thank my client. He never interrupted once.")
	g.cam_back()
	g.hush()
	g.loose()
	s.done("jd_free")


# ================================================================ two small games

static func play(which: String) -> Mini:
	if which == "dot": return Dot.new()
	var m := Cross.new()
	m.what = SWORN[which]
	return m


class Cross extends Mini:
	## Four things they swear to. One of them isn't so, and he's got something in the bag that says it.
	var what: Dictionary = {}
	var row := 0
	var col := 0
	var low := false # choosing from the bag, not from what they said
	var wrong := 0
	var said := ""
	var red := 0.0
	var won := false

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		red = maxf(0.0, red - dt)

	func rolls() -> Array: return ["up", "down", "left", "right"]

	var moused := false # it was the mouse he touched last

	func _input(e: InputEvent) -> void:
		if e is InputEventMouse: moused = true
		elif e is InputEventKey or e is InputEventJoypadButton: moused = false
		if ended or t < 0.4 or won: return
		if e.is_action_pressed("g_up") or e.is_action_pressed("g_down"):
			row = wrapi(row + (1 if e.is_action_pressed("g_down") else -1), 0, 4)
			Sound.play("tick", -6.0)
		elif e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			col = wrapi(col + (1 if e.is_action_pressed("g_right") else -1), 0, what.has.size())
			Sound.play("tick", -6.0)
		elif e is InputEventMouseMotion:
			for i in what.has.size(): if proof(i).has_point(mouse_at(e)): col = i
			return
		elif Mini.pressed(e):
			if e is InputEventMouseButton: # one of the things they said, and then what's wrong with it
				for i in 4: if claim(i).has_point(mouse_at(e)): row = i
				if not range(what.has.size()).any(func(i: int) -> bool: return proof(i).has_point(mouse_at(e))):
					Sound.play("tick", -6.0)
					get_viewport().set_input_as_handled()
					return
			if [row, what.has[col]] in what.right:
				won = true
				said = "OBJECTION!"
				red = 1.2
				Sound.play("slam")
				end(clampf(1.0 - wrong * 0.15, 0.3, 1.0), 1.3)
			else:
				wrong += 1
				red = 0.5
				var no: Array = NOPE[(wrong - 1) % NOPE.size()]
				said = no[1]
				Sound.play("bonk", -8.0)
		else: return
		get_viewport().set_input_as_handled()

	func claim(i: int) -> Rect2: return Rect2(area.position + Vector2(24, 58 + i * 52), Vector2(832, 46))

	func proof(i: int) -> Rect2:
		var w: float = (832.0 - (what.has.size() - 1) * 10) / what.has.size()
		return Rect2(area.position + Vector2(24 + i * (w + 10), 280), Vector2(w, 112))

	func _draw() -> void:
		frame("CROSS EXAMINATION: " + str(what.who).to_upper(), "Click what they said, then the proof that says it's a lie." if moused else "Up and down: what they said. Left and right: your proof. %s: that's a lie." % Controls.key("use"))
		var a := area.position + Vector2(24, 58)
		for i in 4:
			var r := claim(i)
			var told: bool = wrong >= 2 and i == what.right[0][0]
			draw_rect(r, Color("2a3038") if i != row else Color("3e4a3c"))
			draw_rect(r, UI.GREEN if i == row else UI.LINE, false, 3.0 if i == row else 1.0)
			text(r.position + Vector2(16, 31), "\"%s\"" % what.says[i][1], 23, UI.AMBER if told else UI.TEXT)
		var w: float = (832.0 - (what.has.size() - 1) * 10.0) / what.has.size()
		for i in what.has.size():
			var q: Array = EVIDENCE[what.has[i]]
			var r := proof(i)
			draw_rect(r, Color("d8c898") if i == col else Color("8a7f64"))
			if i == col: draw_rect(r.grow(2), UI.GREEN, false, 4)
			_draw_it(what.has[i], r.get_center() - Vector2(0, 14))
			middle(r.position + Vector2(w / 2, 102), q[0], 19, Color("2a2018"), Kit.bold)
		middle(a + Vector2(416, 366), EVIDENCE[what.has[col]][1], 22, UI.DIM)
		if said != "" and not won: middle(a + Vector2(416, 398), said, 23, Color("ff9a6a"))
		if wrong >= 2 and not won: middle(a + Vector2(416, 424), what.hint, 21, UI.AMBER)
		if won:
			var c := area.get_center() + Vector2(randf_range(-4, 4), randf_range(-4, 4)) * minf(1.0, red)
			var pts := PackedVector2Array()
			for i in 28: pts.append(c + Vector2.from_angle(i * TAU / 28.0) * Vector2(1.9, 0.8) * (210.0 if i % 2 == 0 else 160.0))
			draw_colored_polygon(pts, Color("c8322a"))
			middle(c + Vector2(0, 28), "OBJECTION!", 86, Color.WHITE, Kit.title)

	func _draw_it(k: String, c: Vector2) -> void:
		var ink := Color("2a2018")
		match k:
			"screws":
				for i in 4:
					var p := c + Vector2(-42 + i * 28, 0)
					draw_rect(Rect2(p - Vector2(3, 14), Vector2(6, 30)), Color("70747a")); draw_circle(p - Vector2(0, 16), 9, Color("9aa0a8")); draw_line(p - Vector2(6, 16), p + Vector2(6, -16), ink, 2)
			"box":
				draw_rect(Rect2(c - Vector2(56, 16), Vector2(112, 38)), Color("a9824f")); draw_colored_polygon(PackedVector2Array([c + Vector2(-56, -16), c + Vector2(-40, -30), c + Vector2(40, -30), c + Vector2(56, -16)]), Color("7a5a30")); draw_circle(c + Vector2(4, -18), 14, Color("c58a4a"))
			"book":
				draw_rect(Rect2(c - Vector2(40, 26), Vector2(80, 52)), Color("6a2a2a")); draw_rect(Rect2(c - Vector2(36, 24), Vector2(34, 46)), Color("f0e8d0")); draw_rect(Rect2(c + Vector2(2, -24), Vector2(34, 46)), Color("f0e8d0"))
				for i in 4: draw_line(c + Vector2(6, -14 + i * 9), c + Vector2(30, -14 + i * 9), Color("3a4a8a"), 2)
			"glasses":
				for x: float in [-22.0, 22.0]: draw_circle(c + Vector2(x, 0), 19, Color("c8e0e8")); draw_arc(c + Vector2(x, 0), 19, 0, TAU, 24, Color("8a3a6a"), 5)
				draw_line(c + Vector2(-4, 0), c + Vector2(4, 0), Color("8a3a6a"), 5)
			"receipt":
				draw_rect(Rect2(c - Vector2(24, 32), Vector2(48, 62)), Color("fbf8ec"))
				for i in 5: draw_line(c + Vector2(-16, -20 + i * 9), c + Vector2(16 - i % 2 * 10, -20 + i * 9), ink, 2)
				draw_line(c + Vector2(-14, 24), c + Vector2(16, 20), Color("3a4a8a"), 3)


class Dot extends Mini:
	## Twelve cats, one red dot, and a speech. It only counts while they're looking.
	const FUR := [Color("c58a4a"), Color("6a6a70"), Color("e8e0d0"), Color("2e2c30"), Color("a87a50"), Color("8a8a92"), Color("d8a868"), Color("3a3438"), Color("e8d8c0"), Color("7a6050"), Color("c8c8cc"), Color("9a5a30")]
	var dot := Vector2(416, 200)
	var care: Array = []
	var far := 0.0 # how much of the speech is done
	var spent := 0.0
	var meow := 3.0

	func matters() -> int: return 2

	func begin() -> void:
		for i in 12: care.append(0.35)

	func auto() -> void:
		end(1.0)

	func seat(i: int) -> Vector2:
		return Vector2(96 + (i % 6) * 128, 150 + (i / 6) * 138)

	func awake() -> int:
		return care.filter(func(k: float) -> bool: return k > 0.3).size()

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		spent += dt
		dot += Controls.stick() * dt * 620.0
		dot = dot.clamp(Vector2(20, 60), Vector2(812, 330))
		for i in 12:
			var near := dot.distance_to(seat(i)) < 120.0
			care[i] = clampf(care[i] + dt * (1.7 if near else Settings.by(-0.10, -0.14) * (1.0 + (i * 7 % 5) * 0.12)), 0.0, 1.0)
		var was := int(far * SPEECH.size())
		if awake() >= 8: far += dt / 20.0
		elif awake() >= 5: far += dt / 34.0
		if int(far * SPEECH.size()) != was: Sound.play("tick", -4.0)
		meow -= dt
		if meow <= 0.0:
			meow = randf_range(4.0, 8.0)
			Sound.play("purr" if awake() >= 8 else "meow", -12.0)
		if far >= 1.0:
			Sound.play("win")
			end(clampf(1.35 - spent / 60.0, 0.3, 1.0), 0.6)

	var room: Scenery
	var cats: Array[Node3D] = []

	func _jury() -> void:
		room = Scenery.new(self, Vector2(832, 420), 340, {"tilt": 5.0, "dim": 0.6})
		room.wall(Color("8a5a3c"), 1, Color("4a2e20")).ground(Color("6a4a38"), 4)
		for i in 5: room.panel(Rect2(24 + i * 164, 14, 128, 84), Color("744a30"), 1, 0.04)
		for i in 12:
			var low: bool = i > 5
			var at := room.wall_at(seat(i).x, seat(i).y + 78, 1.5 if low else 0.4)
			var one := _cat(i)
			one.set_meta("y", at.y)
			cats.append(room.put(one, at))
		for i in 2:
			var z := 2.1 if i else 1.0
			room.m.box(room.wall_at(416, 178 + i * 138 + 60, z), Vector3(11.4, 1.6, 0.1), Color("7a4e30"), 1).box(room.wall_at(416, 180 + i * 138, z), Vector3(11.4, 0.12, 0.26), Color("b07a50"), 1)
			for k in 7: room.m.box(room.wall_at(32 + k * 128, 178 + i * 138 + 60, z + 0.07), Vector3(0.1, 1.6, 0.06), Color("8e5e3c"), 1)

	func _cat(i: int) -> Node3D:
		var c: Color = FUR[i]
		var pale := c.lerp(Color("f4ecdc"), 0.45)
		var all := Node3D.new()
		all.add_child(Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.12, -0.04), Vector3(0.42, 0.62, 0.34), c, 15).ball(Vector3(0, 0.24, 0.16), Vector3(0.24, 0.3, 0.2), pale, 15).done()))
		var head := Node3D.new()
		head.name = "head"
		head.position = Vector3(0, 0.98, 0.06)
		var b := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.42, 0.37, 0.34), c, 15, 0, 10, 16)
		for x: float in [-1.0, 1.0]:
			b.bar(Vector3(x * 0.25, 0.2, 0), Vector3(x * 0.33, 0.56, 0), 0.15, c, 15, 0, 6, 0.02).bar(Vector3(x * 0.25, 0.22, 0.07), Vector3(x * 0.32, 0.48, 0.05), 0.09, Color("d89a9a"), 0, 0, 5, 0.01)
			b.ball(Vector3(x * 0.09, -0.13, 0.3), Vector3(0.12, 0.09, 0.09), pale, 15)
			for y: float in [-0.1, -0.16]: b.bar(Vector3(x * 0.14, y, 0.34), Vector3(x * 0.52, y * 1.6 + 0.08, 0.3), 0.011, Color("f0ece4"), 0, 0, 4)
		b.ball(Vector3(0, -0.06, 0.36), Vector3(0.05, 0.035, 0.04), Color("d8788a"))
		if i == 6: b.at(Vector3(-0.16, 0.06, 0.3), Vector3(80, 0, 0)).cyl(Vector3.ZERO, 0.12, 0.12, 0.04, Color("1a1a1e")).at().bar(Vector3(-0.4, 0.2, 0.14), Vector3(0.36, 0.2, 0.24), 0.02, Color("1a1a1e")) # the foreman's seen things
		head.add_child(Kit.show(b.done()))
		var up := Kit.Mesher.new()
		var down := Kit.Mesher.new()
		for x: float in [-1.0, 1.0]:
			if i == 6 and x < 0.0: continue
			up.ball(Vector3(x * 0.16, 0.05, 0.285), Vector3(0.105, 0.105, 0.05), Color("d8e86a"), 0, 0.25).ball(Vector3(x * 0.16, 0.05, 0.325), Vector3(0.05, 0.075, 0.03), Color("101012"))
			down.bar(Vector3(x * 0.07, 0.04, 0.33), Vector3(x * 0.25, 0.04, 0.3), 0.018, Color("1a1a1e") if c.get_luminance() > 0.25 else Color("b0b0b0"), 0, 0, 5)
		for q: Array in [["open", up], ["shut", down]]:
			var e := Kit.show(q[1].done())
			e.name = q[0]
			head.add_child(e)
		all.add_child(head)
		return all

	func _draw() -> void:
		frame("THE CLOSING ARGUMENT", "Move the dot. Keep eight of them looking, and he'll keep talking.")
		var o := area.position + Vector2(24, 60)
		if room == null: _jury()
		for i in 12:
			var k: float = care[i]
			var to := (dot - seat(i)).limit_length(300.0) / 300.0
			var head: Node3D = cats[i].get_node("head")
			cats[i].position.y = Scenery.HIGH + cats[i].get_meta("y") - 0.32 * (1.0 - smoothstep(0.1, 0.45, k))
			head.rotation = Vector3(to.y * 0.75 * k + 0.35 * (1.0 - k), to.x * 1.0 * k, 0.0)
			head.get_node("open").visible = k >= 0.3
			head.get_node("shut").visible = k < 0.3
		room.again()
		room.show(self, o)
		for i in 12: if care[i] < 0.3: text(o + seat(i) + Vector2(26, -8 - fmod(t * 14.0 + i * 5, 18.0)), "z", 24, UI.TEXT, Kit.bold)
		draw_circle(o + dot, 22, Color(1, 0.1, 0.1, 0.25)); draw_circle(o + dot, 9, Color("ff2a2a")); draw_circle(o + dot, 4, Color("ffd0d0"))
		draw_rect(Rect2(o + Vector2(0, 346), Vector2(832, 74)), Color("14181c"))
		middle(o + Vector2(416, 378), "\"%s\"" % SPEECH[mini(SPEECH.size() - 1, int(far * SPEECH.size()))], 24, UI.TEXT if awake() >= 5 else UI.DIM)
		bar(o + Vector2(20, 394), 640, far, UI.GREEN if awake() >= 8 else UI.AMBER)
		text(o + Vector2(676, 408), "%d of 12 care" % awake(), 22, UI.GREEN if awake() >= 8 else Color("ff9a6a"), Kit.bold)

