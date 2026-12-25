class_name Study
extends RefCounted
## SPOILERS. The Tenth One's Free: there's a stamp card. Seven more experiments, and a mat on the lawn to stand on.
## It runs from the case of the same name (cases.gd), one experiment at a time, and puts him back on the mat.
## When the case is closed, the mat still works. Steps work as in story.gd.

## [step, what it's called, what they learned from it]
const LIST := [
	["ex_laugh", "Laughter", "Humans are funniest when they have stopped trying."],
	["ex_wrong", "Restraint", "A human would rather be right than warm, or fed, or invited."],
	["ex_door", "Manners", "Two humans can be stopped by one door. We suggest more doors."],
	["ex_fetch", "Memory", "It is the doors."],
	["ex_leave", "Leaving", "A human goodbye is not for leaving. It is one more go at staying."],
	["ex_hide", "Hide and Seek", "A human will look for you. It takes them a while. But they will look for you."],
	["ex_free", "The Tenth One", "Subject is all right."],
]
## Regular Steve reads everything they send home.
const HEARD := [
	[["Regular Steve", "I HAVE HEARD ABOUT LAUGHTER. HA. HA. HA. WHERE DO YOU PUT IT WHEN YOU ARE DONE."], ["Norb", "...Who TOLD you about that?"]],
	[["Regular Steve", "THAT IS A NICE FEDORA."], ["Norb", "It's a TRILBY."], ["Regular Steve", "ONE SECOND. I WILL TELL THEM ONE SECOND."]],
	[["Regular Steve", "AFTER YOU."], ["Norb", "We're OUTSIDE, Steve."], ["Regular Steve", "I HAVE THE WHOLE DAY FREE."]],
	[["Regular Steve", "I CAME TO THIS TOWN FOR A REASON. THEN I WENT THROUGH A DOOR."], ["Norb", "When was that?"], ["Regular Steve", "EIGHT YEARS AGO."]],
	[["Regular Steve", "WELP."], ["Norb", "You're off, then?"], ["Regular Steve", "NO. I JUST LIKE TO SAY IT."]],
	[["Regular Steve", "I AM HIDING."], ["Norb", "You're standing right in FRONT of me."], ["Regular Steve", "AND YET IT TOOK YOU ALL DAY."]],
	[["Regular Steve", "HOW WAS HE. DID HE LIKE THE TENDER."], ["Norb", "How do you know about the TENDER?"], ["Regular Steve", "WHAT TENDER. WELP."]],
]
const MAT := Vector3(7.4, 0, 32.4)

var s: Story
var g: Game:
	get: return s.g
var more := false # he said yes to another one
var found := 0
var trick := -1
var forgot := false
var trail: Array = []


func _init(story: Story) -> void:
	s = story


static func ready() -> bool:
	return G.chapter >= 3 and G.did("files")


static func known(k: int) -> bool:
	return G.looked.has("study_%d" % k)


static func learned() -> int:
	return range(LIST.size()).filter(func(k: int) -> bool: return known(k)).size()


## Somebody's put a mat out.
static func furnish(p: Place) -> void:
	if p.key != "pudding" or not ready() or p.things.has("exmat"): return
	p.put("exmat", MAT.x, MAT.z, 0, {}, {"id": "exmat", "name": "A mat", "free": true, "reach": 1.3})


## The mat, when there isn't a case about it.
static func stand(st: Story) -> void:
	var gg := st.g
	if int(G.cases.get("tenth", 0)) >= 0:
		gg.bark("It says \"WELCOME. PLEASE STAND STILL.\" I've never been WELCOME on a mat before.")
		return
	if st.now.has("no_cases") or not st.cases_open():
		gg.bark("Not NOW. I'm in the middle of something ENORMOUS.")
		return
	var at := 0
	while true: # three to a page
		var names: Array = LIST.slice(at, at + 3).map(func(q: Array) -> String: return "\"%s\"" % q[1])
		names.append("(What else is there?)")
		names.append("(Step off the mat.)")
		gg.lock()
		await st.say("Norb", "Same again, please.")
		var i := await gg.ask(names)
		gg.hush()
		gg.loose()
		if i == names.size() - 1: return
		if i < names.size() - 2:
			at += i
			break
		at = 0 if at + 3 >= LIST.size() else at + 3
	for k: String in G.flags.keys():
		if k.begins_with("ex_"): G.flags.erase(k)
	await gg.taken()
	G.flags["resume_spot"] = "exmat"
	await st.go_aside(LIST[at][0])


## Whether Regular Steve has something new to say about it.
static func gossip() -> int:
	for k in LIST.size():
		if known(k) and not G.looked.has("heard_%d" % k): return k
	return -1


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


func _all(pose: String) -> void:
	for n: String in g.place.folk: g.place.folk[n].pose = pose


## A question, and what they make of each answer. With `right`, it goes on until he gets there.
func pick(options: Array, replies: Array, right := -1) -> int:
	while true:
		s.right = right
		var i := await g.ask(options)
		s.right = -1
		if replies[i].size() > 1: await say(replies[i][0], replies[i][1])
		if right < 0 or i == right: return i
	return 0


func _roar(big := false) -> void:
	_all("cheer")
	Sound.play("aliens", 0.0 if big else -4.0)
	if big:
		Sound.play("cheer", -6.0)
		g.stage.shake = 0.12
	await g.wait(1.7 if big else 1.2)
	_all("sit")
	if g.place.folk.has("Plorb"): g.place.folk["Plorb"].pose = "stand"


func _stood(at: Vector3, turn: float, pose := "stand") -> void:
	g.norb.position = at
	g.norb.turn(deg_to_rad(turn), true)
	g.norb.pose = pose


## The offer of another, and what he can say to it: yes, and no.
const MORE := [
	["There is another one ready. If you are not busy. Are you ever busy?", "\"I'm VERY busy. ...Go on, then.\"", "\"Take me home. I've left a soda open.\""],
	["I have a new one. I have also moved the chair. Those are not connected.", "\"I never said they WERE. ...Go on, then.\"", "\"Take me home. I liked the chair where it was.\""],
	["I practiced smiling for the next one. Tell me when it starts.", "\"It's STARTED. ...Go on, then.\"", "\"That's very good. Take me home.\""],
	["The next one does not need the towel. ...I should not have said towel.", "\"WHAT towel? ...Go on, then.\"", "\"Take me home. I've got my own towel.\""]]
const BYES := ["Please hold on to your hat. It is not attached. We checked.", "Mind the hat. We have grown fond of it.",
	"Thank you. You were ninety percent. I am not allowed to say of what.", "You may feel taller. That is only the floor."]


## What they've learned, a stamp, and the offer of another.
func _finish(k: int) -> void:
	G.looked["study_%d" % k] = 1
	Sound.play("stamp")
	g.stage.shake = 0.1
	g.ui.toast("Stamped: %d of 10" % (k + 4), "What we have learned: \"%s\"" % LIST[k][2], Color("c8a8ff"))
	more = false
	if k < LIST.size() - 1 and int(G.cases.get("tenth", 0)) >= 0:
		var o: Array = MORE[0] if k == 0 else Fresh.of(MORE)
		await say("Plorb", o[0])
		var i := await g.ask([o[1], o[2]])
		more = i == 0
	if not more: await say("Plorb", BYES[0] if k == 0 else Fresh.of(BYES))


func _step(k: int, spot: String, turn: float, cast: Callable, run: Callable, extra := {}) -> Dictionary:
	var id: String = LIST[k][0]
	var d := {"id": id, "aside": true, "no_cases": true, "place": "ship", "spot": spot, "turn": turn, "hour": 22.0, "title": ["LOW ORBIT. BY APPOINTMENT.", "Experiment %s: %s" % [["Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten"][k], LIST[k][1]]], "need": [id + "_done"],
		"cast": cast, "run": run,
		"after": func() -> void:
			G.flags["resume_spot"] = "exmat"
			if more:
				G.cases["tenth"] = int(G.cases.get("tenth", 0)) + 1
				G.flags.erase(LIST[k + 1][0] + "_done")
				await g.ui.fade(1.0, 0.4)
				return
			await g.ui.fade(1.0, 0.6, Color("d8ffe8"))
			Sound.play("abduct", -6.0)
			s.come_back()
			g.get_tree().create_timer(2.0, false).timeout.connect(func() -> void: if g.busy == 0 and G.place == "pudding": _back(k))}
	d.merge(extra)
	return d


## What he says when he's back on the lawn.
func _back(k: int) -> void:
	g.bark(["They LAUGHED. At the wrong BITS.", "I need to correct somebody. ANYBODY. What time is it? WRONG.", "After you. No. There's nobody here. AFTER ME.", "Why did I come out here?", "WELP.", "I'm still counting. I can't stop COUNTING.", "I've got a CLIPBOARD now. Nobody's safe."][k])


func _open(spot: Vector3, zoom: float) -> void:
	g.lock()
	g.cam(spot, zoom)
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)


## The end of one. He's been held still since _open, or since whoever he was talking to.
func _close(k: int) -> void:
	await _finish(k)
	g.hush()
	g.cam_back()
	s.done(LIST[k][0] + "_done")
	g.loose()


# ================================================================ the experiments

func steps() -> Array:
	return [
	_step(0, "lunch", 0.0, func() -> void:
			s._ship_doors(["cafe_door"])
			_put("Blurna", 29.5, 21.6, 180, "sit")
			_put("Vleem", 33.9, 21.6, 180, "sit")
			_put("Vleem 2", 34.9, 21.6, 180, "sit")
			_put("Guard", 37.9, 21.6, 180, "sit")
			_put("Plorb", 36.6, 17.6, 240),
		func() -> void:
			_stood(Vector3(33.4, 0, 18.0), 0.0)
			await _open(Vector3(33.6, 0, 19.6), 9.5)
			await say("Plorb", "Experiment Four. Laughter. We can hear it from orbit. For years, we thought it was a warning.")
			await say("Norb", "You want COMEDY? You've come to the right man. I'm the funniest person on four forums.")
			await say("Plorb", "This is your audience. They have never laughed. Please be gentle.")
			await say("Norb", "Okay. OKAY. Good evening, low orbit! Why did the chicken cross the road?")
			await pick(["\"To get to the other SIDE!\"", "\"It was BREADED, and it RAN!\"", "\"I don't know. I haven't crossed one since April.\""],
				[["Vleem", "And did it? ...Is it all right?"], ["Blurna", "THAT IS NOT A JOKE. THAT IS A RECIPE."], [""]])
			await say("Norb", "I don't KNOW if it's all right. I haven't crossed a road since APRIL.")
			await _roar()
			await say("Norb", "...That wasn't the joke.")
			await say("Plorb", "Subject... does not... go outside. Audience... delighted. Please continue.")
			await say("Norb", "So I went to the doctor. He says, you've got to get out more.")
			await pick(["\"So I went OUT. Of his OFFICE!\"", "\"I said, doc, I've been to SPACE!\"", "\"He was right. It's on the fridge.\""],
				[["Guard", "That is the normal way to leave an office, sir."], ["Vleem 2", "Which space? This one? This one's only all right."], [""]])
			await say("Norb", "It isn't FUNNY! He wrote it DOWN! My mom's got it on the FRIDGE! Under a magnet shaped like a HAM!")
			await _roar()
			await say("Norb", "Stop it. Stop LAUGHING. I haven't gotten to the funny part!")
			await say("Vleem", "There's a funny part?")
			await say("Norb", "What's the deal with MATTRESS STORES?")
			await pick(["\"There's FOUR of them! Who's BUYING?\"", "\"They never CLOSE! What are they HIDING?\"", "\"I watched one for eight months. On my own.\""],
				[["Blurna", "FOUR IS NOT MANY."], ["Vleem", "...Beds, I would have thought."], [""]])
			await say("Norb", "I sat across the street in a lawn chair. For eight MONTHS. I brought two sandwiches. One for the other guy.")
			await say("Norb", "There WAS no other guy.")
			await _roar(true)
			await say("Guard", "Sir. I have dropped my belt.")
			await say("Norb", "I was being SERIOUS!")
			await say("Blurna", "THAT IS THE BEST ONE.")
			await say("Plorb", "Finding. Humans are funniest when they have stopped trying.")
			await say("Norb", "...Can I do Thursdays?")
			await _close(0)),

	_step(1, "labin", 180.0, func() -> void:
			s._ship_doors(["lab_door"])
			_put("Plorb", 54.6, 6.6, 60),
		func() -> void:
			_stood(Vector3(57.0, 0, 5.6), 180.0)
			await _open(Vector3(55.8, 0, 6.6), 8.5)
			await say("Plorb", "Experiment Five. Restraint. There is a screen. On the screen, somebody will be wrong.")
			await say("Norb", "Wrong about WHAT?")
			await say("Plorb", "Everything. And you will not correct them.")
			await say("Norb", "For how LONG?")
			await say("Plorb", "One minute.")
			await say("Norb", "...I'd like to speak to my MOTHER.")
			g.hush()
			var k := await g.play(Reply.new())
			if k > 0.9:
				await say("Plorb", "Nothing. You sent NOTHING. The last subject corrected the chair.")
				await say("Norb", "It HURTS. It hurts right behind the HAT.")
			else:
				await say("Plorb", "That was some corrections. You also fixed my spelling. Thank you.")
				await say("Norb", "They said it was a FEDORA, Plorb. What was I supposed to do? LIVE like that?")
			await say("Plorb", "And the last message? The one that was true?")
			await say("Norb", "I didn't know what to do with my hands.")
			await say("Plorb", "I wrote that one.")
			await say("Norb", "...")
			await say("Plorb", "Finding. A human would rather be right than warm, or fed, or invited.")
			await say("Norb", "Well, ACTUALLY...")
			await say("Plorb", "Yes?")
			await say("Norb", "...No. That's fair.")
			await _close(1)),

	_step(2, "corridor", 90.0, func() -> void:
			s._ship_doors(["cafe_door"])
			_put("Guard", 33.5, 17.0, 180)
			_put("Plorb", 36.0, 13.4, 270),
		func() -> void:
			_stood(Vector3(33.5, 0, 13.3), 0.0)
			await _open(Vector3(33.8, 0, 14.4), 8.5)
			await say("Plorb", "Experiment Six. Manners. Two of you would like to go through one door.")
			await say("Norb", "I might need to bring a cushion.")
			await say("Guard", "I have been practicing, sir. I have a wife. She will not walk down a hall with me now.")
			await say("Plorb", "Begin.")
			await say("Norb", "After you.")
			await say("Guard", "After YOU, sir.")
			g.hush()
			var k := await g.play(After.new())
			g.place.folk["Guard"].position = Vector3(35.0, 0, 12.9)
			g.norb.position = Vector3(33.5, 0, 16.4)
			g.norb.turn(PI, true)
			await say("Guard", "You stood still, sir. So I went around you. It was like a DANCE.")
			if k > 0.9: await say("Norb", "Not moving's my best sport. I've been in training since school.")
			else: await say("Norb", "We hit each other. A LOT. Is your eye all right? You've only got ONE.")
			await say("Plorb", "And who was meant to go first?")
			await say("Norb", "Nobody KNOWS. Nobody's EVER known. People have DIED out there, Plorb. Of old AGE. In BANKS.")
			await say("Plorb", "Finding. Two humans can be stopped by one door. We suggest more doors.")
			await _close(2)),

	_step(3, "labin", 180.0, func() -> void:
			s._ship_doors(["lab_door", "locker_door"])
			_put("Plorb", 49.6, 9.4, 0),
		func() -> void:
			trick = -1
			forgot = false
			_stood(Vector3(50.6, 0, 10.6), 180.0)
			g.face(g.norb, g.place.folk["Plorb"])
			await _open(Vector3(50.2, 0, 9.8), 8.5)
			await say("Plorb", "Experiment Seven. Memory. Next door, in the lockers, there is a small umbrella. Please bring it to me.")
			await say("Norb", "That's IT? An umbrella? From next DOOR?")
			await say("Plorb", "That is it.")
			await say("Norb", "I remember the serial number of a radio I had when I was NINE. I think I can manage an UMBRELLA.")
			g.hush()
			g.cam_back()
			g.loose(),
		{"goal": "Fetch the umbrella", "sub": "Next door, in the staff lockers. It's the first one. This is INSULTING.", "at": func() -> String: return "@Plorb" if G.did("ex_umb") or (trick < 0 and (forgot or G.did("ex_lost"))) else "locker0",
		"tick": _doors,
		"on": {
			"locker0": func() -> void:
				if trick < 0:
					await talk([["Norb", "A tiny umbrella. I'm INDOORS. It can't have been that."], ["Norb", "I'll go back to where I was. It'll come to me. It LIVES there."]])
					G.flags["ex_lost"] = true
				elif not G.did("ex_umb"):
					await talk([[null, "item"], ["Norb", "I don't know what this is FOR. I don't know who I AM. But I'm TAKING it."]])
					G.flags["ex_umb"] = true
					g.ui.goal("Go back to... somewhere", "There was a man. He had a LANYARD.")
				else: g.bark("I've already got one. I THINK it was one."),
			"locker1": func() -> void: g.bark("A photo. No. I'd remember if I wanted a PHOTO."),
			"locker2": func() -> void: g.bark("Somebody's lunch. ...No. It wasn't lunch. It's ALWAYS lunch. But it wasn't."),
			"locker3": func() -> void: g.bark("\"HANG IN THERE.\" I'm TRYING."),
			"locker4": func() -> void: g.bark("An empty hook. That's exactly what my HEAD feels like."),
			"locker5": func() -> void: g.bark("A comb. ...No. I've got a HAT."),
			"@Plorb": func() -> void:
				if not G.did("ex_umb"):
					if trick >= 0: await talk([["Plorb", "The umbrella. It is in the first one. You are doing so well."]])
					elif G.did("ex_lost"): await _remind()
					else: await talk([["Plorb", "It is just next door. I will wait. I am very calm."]])
					return
				g.lock()
				await say("Norb", "HERE. Here it is. I did it. I went through a door TWICE.")
				await say("Plorb", "Oh, lovely. ...What is it for?")
				await say("Norb", "What's it FOR? You ASKED me for it!")
				await say("Plorb", "Did I? I went out for a yogurt. I came back in. And then I was just... standing here.")
				await say("Norb", "...")
				await say("Norb", "It's not US. It isn't ME. It's the DOORS!")
				await say("Plorb", "...It is the doors.")
				await say("Norb", "They TAKE it! You walk through, and they TAKE it! Who MAKES them, Plorb? Who makes ALL the DOORS?")
				await say("Plorb", "I am going to need a bigger clipboard.")
				await _close(3)}}),

	_step(4, "habitat", 0.0, func() -> void:
			s._ship_doors(["habitat_door"])
			_put("Vleem", 23.0, 18.8, 200, "sit")
			_put("Blurna", 24.4, 18.8, 200, "sit")
			_put("Vleem 2", 20.2, 20.6, 90)
			_put("Plorb", 25.6, 21.4, 250),
		func() -> void:
			_stood(Vector3(22.4, 0, 20.6), 180.0)
			await _open(Vector3(22.4, 0, 19.2), 9.0)
			await say("Plorb", "Experiment Eight. Leaving. We know how humans arrive. But we have never seen one manage to GO.")
			await say("Plorb", "We sent a team to a barbecue in Dayton. In 1998. They are still in the driveway.")
			await say("Norb", "You came to the right STATE. I've been leaving my aunt's house since I was ELEVEN. Everybody up! No. DON'T get up. That's how you LOSE.")
			await say("Vleem", "How do we begin?")
			await pick(["Slap both knees", "Stand up, and go", "Out of the bathroom window"],
				[["Norb", "Both hands. Flat. On the knees. And you say... WELP."], ["Norb", "Just stand up and GO? What is this, NEW YORK?"], ["Norb", "The window's only for WEDDINGS."]], 0)
			for w: Array in [["Vleem", "Welp."], ["Blurna", "WELP."], ["Vleem 2", "Whelk."]]:
				Sound.play("thump", -4.0)
				await say(w[0], w[1])
			await say("Blurna", "NOW WE GO.")
			await pick(["Put your coat on", "Start a whole new story", "Say goodbye"],
				[["Norb", "A COAT? A coat means you MEAN it! It's far too soon!"], ["Norb", "Now somebody remembers something. It's got to be LONG. And it can't have an ENDING."], ["Norb", "Don't say it out LOUD! They'll think you're LEAVING!"]], 1)
			await say("Vleem", "That reminds me. My cousin is a liquid.")
			await say("Norb", "PERFECT. How long have you got?")
			await say("Vleem", "He's in a jar. No. He's in TWO jars.")
			for q: Array in [["Vleem", 20.4, 17.4, 320], ["Blurna", 22.4, 17.2, 340], ["Vleem 2", 19.4, 18.6, 40]]:
				if g.place.folk.has(q[0]):
					var p: Person = g.place.folk[q[0]]
					p.pose = "stand"
					p.position = Vector3(q[1], 0, q[2])
					p.turn(deg_to_rad(q[3]), true)
			_stood(Vector3(21.2, 0, 18.8), 180.0)
			await say("Norb", "Good. We're up. We've moved four feet. And now, she's going to offer you the LEFTOVERS.")
			await pick(["Say thank you, and take them", "Ask for the recipe", "Say no. Three times. Take them"],
				[["Norb", "Just TAKE them? Without a FIGHT? She'll never RESPECT you!"], ["Norb", "That's another twenty minutes. That's not wrong. That's ADVANCED."], ["Norb", "You've got to say no. It's the LAW."]], 2)
			await say("Blurna", "TAKE THE GREEN.")
			await say("Vleem", "Oh, no. I couldn't.")
			await say("Blurna", "TAKE. THE GREEN.")
			await say("Vleem", "I really couldn't. ...Is there a lid?")
			await say("Norb", "Oh, that's BEAUTIFUL. Now, the doorway. This is where most people DIE.")
			await pick(["Go through it", "Stand in it, for forty minutes", "Wave"],
				[["Norb", "You can go THROUGH it? I thought it was a place you STOOD!"], ["Norb", "One foot in, one foot out. You're letting the heat out, and nobody's allowed to SAY so."], ["Norb", "The wave's for the CAR! You'll use it all UP!"]], 1)
			await say("Vleem 2", "So. How is your knee?")
			await say("Norb", "Which one?")
			await say("Vleem 2", "Start with the left.")
			await g.ui.fade(1.0, 0.5)
			if not g.robot: await g.ui.title("FORTY MINUTES LATER", "Still on the left one", 1.6)
			await g.ui.fade(0.0, 0.5)
			await say("Norb", "...and THAT'S why I can't kneel on a Tuesday. All right. You're in the car. The window's down. What's LAST?")
			await pick(["Two little honks", "One long honk", "No honk"],
				[["Norb", "Two. Little. HONKS."], ["Norb", "One LONG one? That's a DIVORCE!"], ["Norb", "No HONK? They'd send somebody to LOOK for you!"]], 0)
			Sound.play("honk")
			await g.wait(0.8)
			await say("Plorb", "That was fifty one minutes. And... nobody has left.")
			await say("Norb", "No. Nobody ever does. That's how you know it was a good one.")
			await say("Vleem", "I had a lovely time. Can I come back?")
			await say("Norb", "...You're still HERE, Vleem.")
			await say("Vleem", "I know. I'm asking early.")
			await say("Plorb", "Finding. A human goodbye is not for leaving. It is one more go at staying.")
			await _close(4)),

	_step(5, "corridor", 90.0, func() -> void:
			s._ship_doors(["exam_door", "exam_wait", "wait_door", "cafe_door", "habitat_door", "lab_door", "cow_door", "locker_door", "cell_door"])
			_put("Plorb", 8.4, 13.9, 90)
			_hiders(),
		func() -> void:
			found = 0
			trail = []
			for k: String in ["ex_h0", "ex_h1", "ex_h2", "ex_h3", "ex_h4"]: G.flags.erase(k)
			_stood(Vector3(10.2, 0, 13.5), 270.0)
			await _open(Vector3(9.6, 0, 13.4), 8.5)
			await say("Plorb", "Experiment Nine. Hide and Seek. You will close your eyes, and count to twenty. And we will not be here.")
			await say("Norb", "This is a trap. You all go HOME, and I'm left standing in a closet until it's dark.")
			await say("Plorb", "...Is that how it is played?")
			await say("Norb", "That's how it was played at MY school.")
			await say("Plorb", "We will be here. We will just be harder to see.")
			g.norb.pose = "cower"
			await say("Norb", "One. Two. Skip a few. NINETEEN. TWENTY. Ready or not, here comes the TRUTH!")
			g.norb.pose = "stand"
			g.norb.turn(PI / 2, true)
			g.hush()
			g.cam_back()
			g.loose(),
		{"goal": "Find all five of them", "sub": "They could be ANYWHERE. They could be right behind me.", "tick": _shadow, "at": _where,
		"on": {
			"@Vleem": func() -> void:
				if await _got(0, [["Vleem", "I am a plant."], ["Norb", "You're PINK."], ["Vleem", "I am a happy plant."]]): g.place.folk["Vleem"].pose = "cheer",
			"@Vleem 2": func() -> void: await _got(1, [["Norb", "Found you! You didn't even HIDE! You're in your own SEAT!"], ["Vleem 2", "I hid in the line. Nobody has ever looked at me in the line."], ["Norb", "..."], ["Norb", "I'm sorry. That was a GOOD one."]]),
			"@Blurna": func() -> void: await _got(2, [["Blurna", "TODAY'S SPECIAL IS NOBODY."], ["Norb", "I can see you, Blurna. You're ON the COUNTER."], ["Blurna", "NOBODY COMES WITH A SIDE OF CORN."]]),
			"@Guard": func() -> void: await _got(3, [["Norb", "You're standing in the middle of the ROOM."], ["Guard", "I have my eye shut, sir. I can't see you. So."], ["Norb", "That's not how it WORKS."], ["Guard", "It has worked on every shift so far."]]),
			"@Gus": func() -> void: await talk([["Gus", "Howdy, Norb."], ["Norb", "GUS? Are you PLAYING?"], ["Gus", "Nope. I just come up for the mints."]]),
			"@Plorb": func() -> void:
				if found < 4:
					await talk([[["Norb", "Not NOW, Plorb. I'm looking for you."], ["Norb", "Have you seen Plorb? About your height. LANYARD."], ["Norb", "Shh. If we're quiet, we might hear him."], ["Norb", "He's GOOD. I'll give him that. You could learn from him."]][found]])
					return
				g.lock()
				await say("Norb", "Four. That's four. There's only Plorb left. And he's VANISHED. He's a MASTER.")
				await say("Plorb", "Sir.")
				await say("Norb", "Not NOW, Plorb, I'm...")
				g.face(g.norb, g.place.folk["Plorb"])
				await g.wait(0.7)
				await say("Norb", "...")
				await say("Norb", "How long have you been THERE?")
				await say("Plorb", "Since twenty. I was taking notes. You talk to yourself. It is mostly about snacks.")
				await say("Norb", "Behind me. The WHOLE TIME. I've been saying that about you people for ELEVEN YEARS.")
				await say("Plorb", "May I ask something? You could have stopped. When you had four. Four is a lot.")
				await say("Norb", "You can't just LEAVE somebody, Plorb. They'd still be in there.")
				await say("Plorb", "...Finding. A human will look for you. It takes them a while. But they will look for you.")
				await _close(5)}}),

	_step(6, "exam", 0.0, func() -> void:
			s._ship_doors(["exam_wait"])
			_put("Vleem", 9.6, 10.4, 250)
			var p := _put("Plorb", 7.0, 8.2, 0, "lie")
			p.position.y = 0.92,
		func() -> void:
			_stood(Vector3(5.5, 0, 8.6), 90.0)
			await _open(Vector3(7.0, 0, 8.4), 8.5)
			await say("Vleem", "Ten stamps. Congratulations. The tenth one's free.")
			await say("Norb", "Free HOW? They were ALL free. You TOOK me.")
			await say("Vleem", "The tenth one's YOURS. You do it. Here's the clipboard.")
			await say("Norb", "...I get to experiment on YOU?")
			await say("Plorb", "I have moved the duck, so that you can reach it.")
			await say("Norb", "Eleven years I've waited for this. All right, space man. No more GAMES. I ask the questions.")
			await pick(["\"What do you do when you're NOT doing this?\"", "\"Do you ever get anything RIGHT?\"", "\"What's the DUCK for?\""],
				[["Plorb", "I have a small boat. I have never been in it. I like knowing that it's there."], ["Plorb", "Once. In April. I had it framed. It turned out to be wrong."], ["Plorb", "The duck was always for me."]])
			await say("Norb", "...Interesting. I'm writing that down. I'm drawing a little BOAT.")
			await say("Norb", "Next. Reflexes. Which one of these is your KNEE?")
			await say("Plorb", "That is a very personal question.")
			g.hush()
			await g.play(Mini.Timing.new({"title": "EXPERIMENT 10: REFLEXES", "yes": "BOING.", "no": "THAT WAS HIS LUNCH.", "rounds": [["That's a knee. Probably.", 0.24, 0.85], ["That's ALSO a knee. How many has he GOT?", 0.2, 1.0], ["That one isn't a knee. Apologize to it.", 0.17, 1.15]]}))
			await say("Plorb", "Was that good? I have never been asked to do it back.")
			await say("Norb", "One more. It's the big one. Open your mouth, and close your eyes.")
			Sound.play("rustle")
			await g.wait(0.6)
			await say("Plorb", "It is warm. It is... crunchy. Is it... on my side?")
			await say("Norb", "It's a chicken tender, Plorb. It's on EVERYBODY'S side.")
			Sound.play("munch")
			await g.wait(0.8)
			await say("Plorb", "...")
			await say("Plorb", "We have been to four hundred planets. Why did nobody write this down?")
			await say("Norb", "I DID. It's a forty page thread. It's got one reply.")
			await say("Plorb", "What will you put? In the box, at the end?")
			await pick(["\"Subject is all right.\"", "\"Needs more testing. A LOT more.\"", "\"Friend. UNCONFIRMED.\""],
				[["Plorb", "All right. ...ALL right. Can I have that framed?"], ["Plorb", "Oh, good. I was worried it was over."], ["Plorb", "Unconfirmed is the best one we have. That is how we file the Moon."]])
			await say("Vleem", "I'm meant to give you a gift now. It's a tote bag. We've run out of tote bags.")
			await say("Norb", "Then what's THAT?")
			await say("Vleem", "That's the duck.")
			await say("Norb", "...I'll need it on a HAT.")
			await _close(6)),
	]


# ---------------------------------------------------------------- experiment seven

## Out of one room, and into another. It goes on the way.
func _doors(_dt: float) -> void:
	if s.now.id != "ex_fetch" or G.did("ex_umb") or g.norb == null: return
	var at := g.norb.position
	if at.z > 11.6: return
	if at.x > 36.0 and at.x < 44.0 and not forgot:
		forgot = true
		Sound.play("bonk", -10.0)
		if trick < 0:
			G.flags["ex_lost"] = true
			g.ui.goal("What did I come in here for?", "I was in the lab. I had a PURPOSE. I had a FACE on.")
			g.bark("...What did I come in here for?")
		else:
			g.ui.goal(["Get the... brumella. The bumbershoe?", "My hand says \"UM\". Um WHAT?", "There's string on my finger. WHY?"][trick], "It's one of these. It's the FIRST one. I don't know how I know that.")
			g.bark(["Umbrella umbrella umbrella brumella bramble... BANANA?", "It says \"UM\". I've SWEATED on it. It just says \"UM\".", "Who tied this on? Is it a CLUE?"][trick])
	elif at.x > 44.0 and forgot:
		forgot = false
		if trick < 0: _remind()
		else: g.ui.goal("Fetch the umbrella", "UMBRELLA. It's an UMBRELLA. It was an umbrella ALL ALONG.")


func _remind() -> void:
	if trick >= 0: return
	g.lock()
	await say("Norb", "UMBRELLA! It was an UMBRELLA! It was in here the whole TIME!")
	await say("Plorb", "You came back without it.")
	await say("Norb", "It got TAKEN from me. Out of my HEAD. I'm not falling for it twice.")
	trick = await g.ask(["Say it all the way there", "Write it on your hand", "Tie some string on your finger"])
	await say("Norb", ["Umbrella. Umbrella. Umbrella. Umbrella.", "I'm writing it on my HAND. My hand goes where I go.", "String. On the finger. Nobody's ever forgotten STRING."][trick])
	g.hush()
	forgot = false
	g.ui.goal("Fetch the umbrella", "Next door. First locker. I'm READY for it this time.")
	g.loose()


# ---------------------------------------------------------------- experiment nine

func _hiders() -> void:
	_put("Vleem", 43.3, 12.9, 200, "arms")
	_put("Vleem 2", 14.2, 5.2, 0, "sit")
	_put("Blurna", 31.0, 16.6, 0, "lie").position.y = 1.0
	_put("Guard", 21.6, 20.6, 180, "stand")
	_put("Gus", 13.4, 19.4, 200, "stand")


func _got(k: int, lines: Array) -> bool:
	if G.did("ex_h%d" % k):
		g.bark("Found. FOUND. Stay found.")
		return false
	G.flags["ex_h%d" % k] = true
	found += 1
	Sound.play("ding")
	await talk(lines)
	if found < 4: g.ui.goal("Find all five of them", "That's %d. %s" % [found, ["", "I can SMELL the rest of them.", "This ship's got a lot of corners.", "Two left. And one of them's Plorb. He could be ANYWHERE."][found]])
	else: g.ui.goal("Find Plorb", "He's not in any of the rooms. He's GOOD. Has anybody ASKED somebody?")
	return true


func _where() -> String:
	for q: Array in [[1, "@Vleem 2"], [3, "@Guard"], [2, "@Blurna"], [0, "@Vleem"]]:
		if not G.did("ex_h%d" % q[0]): return q[1]
	return "@Plorb"


## Plorb, two steps behind him, with a clipboard.
func _shadow(dt: float) -> void:
	if not g.place.folk.has("Plorb") or g.norb == null: return
	var me := g.norb.position
	if trail.is_empty() or trail[-1].distance_to(me) > 0.3:
		trail.append(me)
		if trail.size() > 40: trail.pop_front()
	var p: Person = g.place.folk["Plorb"]
	var d: Vector3 = trail[maxi(0, trail.size() - 5)] - p.position
	d.y = 0.0
	var v := clampf((d.length() - 0.2) * 3.0, 0.0, 6.0)
	if p.position.distance_to(me) < 1.0: v = 0.0
	p.position += d.normalized() * v * dt
	p.speed = v
	p.face_to(me)
	g.place.things["@Plorb"]["at"] = p.position


# ================================================================ small games

class Reply extends Mini:
	## Somebody's wrong. His hands have already started. Use takes a letter back, before he's sent it.
	const POSTS := [
		["HatFan_12", "A trilby and a fedora are the same hat.", "Well, actually, the brim on a", 7.0],
		["MoonDad", "The Moon is closer in the summer. That's why it's hot.", "Oh, my sweet summer child. The", 8.5],
		["Gary", "A tender is just a long nugget.", "GARY. Sit DOWN, Gary. I am going", 10.0],
		["TownBoard", "Nothing has ever happened in Ohio.", "Here is a list of 412 things, in", 11.5],
		["Brad_Debunks", "norb is probably just making it up lol", "Oh, am I, BRADLEY? Because I have", 13.0],
		["Somebody", "I think TruthHound_88 was right, you know.", "", 0.0],
	]
	const LONG := 8.0
	var n := 0
	var typed := 0.0
	var left := LONG
	var sent := 0
	var flash := 0.0
	var tap := 0.0
	var gone := false # that one's been sent

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func fast() -> float: return POSTS[n][3] * Settings.by(0.62, 1.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		flash = maxf(0.0, flash - dt)
		tap = maxf(0.0, tap - dt)
		if flash > 0.0: return
		if gone:
			gone = false
			_next()
			if ended: return
		left -= dt
		var was := int(typed)
		if n < 5:
			typed = maxf(0.0, typed + fast() * dt - (8.0 * dt if Input.is_action_pressed("g_use") else 0.0))
			if int(typed) > was: Sound.play("key", -12.0, randf_range(0.9, 1.15))
			if typed >= POSTS[n][2].length():
				sent += 1
				flash = 0.9
				typed = 0.0
				Sound.play("bad")
				gone = true
				return
		if left <= 0.0: _next()

	func _next() -> void:
		if n >= 5:
			Sound.play("win")
			end(1.0 if sent == 0 else maxf(0.2, 0.8 - sent * 0.12), 0.5)
			return
		n += 1
		left = LONG if n < 5 else 4.5
		typed = 0.0

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e): return
		get_viewport().set_input_as_handled()
		if e is InputEventKey and e.echo: return
		typed = maxf(0.0, typed - 2.6)
		tap = 0.12

	func _draw() -> void:
		frame("EXPERIMENT 5: DO NOT REPLY", "%s takes a letter back. Tap it, or hold it. Don't let him finish." % Controls.key("use") if n < 5 else "He's got nothing to take back.")
		var o := area.position + Vector2(40, 66)
		draw_rect(Rect2(o, Vector2(800, 150)), Color("d6cfb8")); draw_rect(Rect2(o, Vector2(800, 30)), Color("1c2c6a"))
		text(o + Vector2(12, 22), "DoYourOwn: somebody is typing, and he is wrong" if n < 5 else "DoYourOwn: somebody is typing", 18, Color.WHITE, Kit.bold)
		text(o + Vector2(24, 68), POSTS[n][0], 21, Color("1c2c8a"), Kit.bold)
		text(o + Vector2(24, 108), POSTS[n][1], 28, Color("1a1a1a"), Kit.bold)
		var q := o + Vector2(0, 170)
		var full: String = POSTS[n][2]
		var k := typed / maxf(1.0, full.length())
		draw_rect(Rect2(q, Vector2(800, 74)), Color("fbf8ec")); draw_rect(Rect2(q, Vector2(800, 74)), Color("8a3a2a") if k > 0.7 else Color("6a6a6a"), false, 3)
		var words := full.left(int(typed))
		text(q + Vector2(18, 46), words + ("|" if fmod(t, 0.8) < 0.4 else ""), 27, Color("a02a1a") if k > 0.7 else Color("1a1a1a"))
		text(q + Vector2(526, 96), "Sent: %d" % sent, 20, UI.DIM if sent == 0 else Color("ff8a6a"), Kit.bold)
		text(q + Vector2(0, 96), "THE URGE", 18, UI.DIM)
		bar(q + Vector2(92, 82), 420, k, Color("ff6a4a") if k > 0.7 else UI.AMBER)
		# the send key, and the finger
		var e := area.position + Vector2(620, 452)
		draw_rect(Rect2(e + Vector2(-90, 0), Vector2(180, 40)), Color("6a665c")); draw_rect(Rect2(e + Vector2(-84, -12), Vector2(168, 40)), Color("c8c2b0")); middle(e + Vector2(0, 16), "SEND", 22, Color("3a3630"), Kit.bold)
		var up := lerpf(74.0, 6.0, k) + sin(t * 23.0) * 3.0 * k + tap * 90.0
		if n >= 5: up = 80.0 + sin(t * 2.0) * 3.0
		var tip := e + Vector2(0, -20 - up)
		draw_line(tip + Vector2(70, -33), tip + Vector2(190, -89), Color("26262e"), 74); draw_circle(tip + Vector2(74, -35), 37, Photos.SKIN); draw_line(tip, tip + Vector2(75, -35), Photos.SKIN, 34); draw_circle(tip, 17, Photos.SKIN); draw_circle(tip + Vector2(-3, 3), 8, Color("f0c4b0"))
		for i in 6: draw_circle(area.position + Vector2(70 + i * 30, 470), 8, UI.GREEN if i < n else UI.AMBER if i == n else Color("2a2e30"))
		draw_rect(Rect2(area.position + Vector2(56, 440), Vector2(180 * clampf(left / LONG, 0, 1), 5)), UI.DIM)
		if flash > 0.0:
			draw_rect(Rect2(o, Vector2(800, 244)), Color(0.5, 0.08, 0.04, minf(1.0, flash * 3.0))); middle(o + Vector2(400, 136), "SENT.", 60, Color.WHITE, Kit.title)


class After extends Mini:
	## They both go left. They both go right. Somebody's got to stop.
	const SORRY := [["Sorry!", "Sorry, sir!"], ["You go.", "YOU go, sir."], ["I'm going left.", "I am also left."], ["RIGHT. Going right.", "Right. Right!"], ["We live here now.", "I'll get us a lamp."], ["This is my whole LIFE.", "It is a nice hall, sir."]]
	var x := 0.0
	var gx := 0.0
	var side := 0.0 # which way they've both gone
	var bumps := 0
	var calm := 0.0
	var said := 0.0
	var gone := 0.0
	var next := 1.2

	func matters() -> int: return 2

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.7: return
		said = maxf(0.0, said - dt)
		if gone > 0.0:
			gone += dt
			if gone > 1.7: end(1.0 if bumps < 8 else 0.5)
			return
		var c := Controls.stick().x
		if absf(c) > 0.3:
			calm = 0.0
			x = move_toward(x, signf(c) * 1.0, dt * 3.4)
			if absf(x) > 0.85 and signf(x) != side:
				side = signf(x)
				bumps += 1
				said = 1.5
				Sound.play("squeak", -6.0)
		else:
			calm += dt
			x = move_toward(x, 0.0, dt * 1.2)
			if absf(x) < 0.4: side = 0.0
		next -= dt
		var to := x if absf(c) > 0.3 else 0.0
		if absf(c) <= 0.3 and calm < 2.6: to = sin(t * 5.2) * 0.35
		gx = lerpf(gx, to, 1.0 - exp(-dt * 11.0))
		if calm > 3.6:
			gone = 0.01
			Sound.play("win")

	func _draw() -> void:
		var tip := "%s: go around him." % Controls.key("move")
		if gone > 0.0: tip = "So THAT'S how it's done."
		elif calm > 0.8: tip = "...Wait. He's thinking about it."
		elif bumps > 3: tip = "What if somebody just... stopped?"
		frame("EXPERIMENT 6: ONE DOOR", tip)
		var c := area.position + Vector2(440, 0)
		draw_rect(Rect2(area.position + Vector2(40, 62), Vector2(800, 410)), Color("6d6788"))
		for i in 9: draw_line(c + Vector2((i - 4) * 60, 300), c + Vector2((i - 4) * 98, 472), Color("5a5474"), 2)
		draw_rect(Rect2(area.position + Vector2(40, 62), Vector2(800, 238)), Color("8a84a8"))
		draw_rect(Rect2(c + Vector2(-170, 74), Vector2(340, 228)), Color("3c3850")); draw_rect(Rect2(c + Vector2(-156, 88), Vector2(312, 214)), Color("c8c0e0"))
		middle(c + Vector2(0, 84), "", 18, Color.WHITE)
		var past := smoothstep(0.0, 1.2, gone)
		_guard(c + Vector2(gx * 92 + past * 270, 300 + past * 130), 1.0 + past * 0.5)
		_norb(c + Vector2(x * 118, 470))
		if said > 0.0 and bumps > 0:
			var w: Array = SORRY[(bumps - 1) % SORRY.size()]
			_bubble(c + Vector2(x * 118 - 190, 330), w[0], UI.GREEN)
			_bubble(c + Vector2(gx * 92 + 180, 130), w[1], Color("a0e0a8"))
		elif gone > 0.0: _bubble(c + Vector2(240, 130), "Excuse me, sir.", Color("a0e0a8"))
		bar(area.position + Vector2(60, 480), 200, calm / 3.6, UI.GREEN)
		text(area.position + Vector2(270, 494), "AWKWARD SILENCE", 17, UI.DIM)
		text(area.position + Vector2(700, 494), "Bumps: %d" % bumps, 20, UI.DIM, Kit.bold)

	func _bubble(at: Vector2, w: String, c: Color) -> void:
		var wide := Kit.bold.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 23).x + 28
		draw_rect(Rect2(at - Vector2(wide / 2, 24), Vector2(wide, 36)), Color(0.04, 0.04, 0.05, 0.9)); draw_rect(Rect2(at - Vector2(wide / 2, 24), Vector2(wide, 36)), c, false, 2)
		middle(at + Vector2(0, 2), w, 23, UI.TEXT, Kit.bold)

	func _guard(at: Vector2, k: float) -> void:
		var skin := Color("7aa88c")
		draw_set_transform(at, 0.0, Vector2(k, k))
		for z: float in [-1.0, 1.0]: draw_line(Vector2(z * 18, -4), Vector2(z * 16, -46), skin.darkened(0.3), 20)
		draw_circle(Vector2(0, -78), 46, skin.darkened(0.08)); draw_rect(Rect2(-46, -66, 92, 14), Color("3a3430")); draw_rect(Rect2(-9, -68, 18, 18), Color("d8b040"))
		for z: float in [-1.0, 1.0]: draw_line(Vector2(z * 42, -96), Vector2(z * 62, -56 + sin(t * 6.0) * 4), skin, 13)
		draw_circle(Vector2(0, -146), 40, skin); draw_circle(Vector2(0, -150), 22, Color("f4f0e0")); draw_circle(Vector2(-gx * 7.0 if calm < 0.3 else 0.0, -148), 10, Color("201820"))
		draw_arc(Vector2(0, -128), 12, 0.2, PI - 0.2, 12, Color("2a3a30"), 4)
		draw_set_transform(Vector2.ZERO)

	func _norb(at: Vector2) -> void:
		var coat := Color("26262e")
		draw_colored_polygon(PackedVector2Array([at + Vector2(-78, 0), at + Vector2(-56, -110), at + Vector2(56, -110), at + Vector2(78, 0)]), coat)
		draw_line(at + Vector2(0, -100), at + Vector2(0, 0), Color("1a1a20"), 3)
		draw_circle(at + Vector2(0, -124), 34, Color("6a3e22")); draw_line(at + Vector2(0, -112), at + Vector2(3, -66), Color("6a3e22"), 15)
		if not Worn.on(self, at + Vector2(0, -138), 120): draw_colored_polygon(PackedVector2Array([at + Vector2(-60, -138), at + Vector2(60, -138), at + Vector2(48, -148), at + Vector2(-48, -148)]), Color("16161a")); draw_rect(Rect2(at + Vector2(-34, -182), Vector2(68, 38)), Color("1e1e24")); draw_rect(Rect2(at + Vector2(-34, -156), Vector2(68, 10)), Color("4a2a5a"))


static func play(which: String) -> Mini:
	return {"reply": Reply, "after": After}[which].new()
