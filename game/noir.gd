class_name Noir
extends RefCounted
## SPOILERS. The Big Tender: somebody took the last tender on karaoke night, in the dark. He's on the case. He's narrating.
## It runs from the case "The Last Tender" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Everything is black and white until the power comes back. Steps work as in story.gd.

const ME := "Norb, narrating"
const FACTS := {"nr_brad": "It breathed through its nose.", "nr_mom": "It smelled like ranch, and meatloaf.", "nr_steve": "It wore a hat. A good one.", "nr_plate": "It was the height of a man, and the width of two."}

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


func folk() -> void:
	if G.place != "noir": return
	var id: String = s.now.id
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	g.stage.ink = 0.0 if id == "nr_song" else 1.0
	for q: Array in [["nr_d1", "nr_hired"], ["nr_d2", "nr_hired"]]:
		if G.did(q[1]): p.unlock(q[0])
	match id:
		"nr_office":
			_put("Wanda", 12.6, 16.4, 270)
			return
	_put("Wanda", 25.4, 11.2, 0)
	_put("Brad", 31.6, 15.0, 270)
	_put("Sheriff Buckley", 22.0, 13.4, 200)
	_put("Gus", 43.0, 11.0, 90, "type")
	_put("Mrs. Hendershot", 45.2, 18.6, 190)
	if id not in ["nr_lineup", "nr_song"]:
		_put("Mom, singing", 49.0, 9.6, 0)
		_put("Regular Steve", 57.6, 35.2, 300)
	else:
		if id == "nr_lineup" and not p.things.has("nr_sheet") and not G.did("nr_solved"):
			p.put("sheetlight", 47.0, 13.5, 0, {}, Places.u("nr_sheet", "The lineup", "", {"reach": 3.0}))
		_put("Mom, singing", 53.4, 15.6, 330)
		_put("Regular Steve", 43.0, 16.6, 30)
		p.folk["Brad"].position = Vector3(55.6, 0, 18.0)
		p.folk["Brad"].turn(deg_to_rad(320), true)
		p.folk["Wanda"].position = Vector3(41.4, 0, 19.0)
		p.folk["Wanda"].turn(deg_to_rad(60), true)
		p.folk["Sheriff Buckley"].position = Vector3(51.0, 0, 20.6)
		p.folk["Sheriff Buckley"].turn(PI, true)


# ================================================================ a Wednesday night. The kind that comes after Tuesday

func _next_fact() -> String:
	for k: String in ["nr_plate", "nr_brad", "nr_mom", "nr_steve"]:
		if not G.did(k): return {"nr_plate": "nr_plate", "nr_brad": "@Brad", "nr_mom": "@Mom, singing", "nr_steve": "@Regular Steve"}[k]
	return "@Wanda"


func _fact(k: String) -> void:
	G.flags[k] = true
	Sound.play("clue", -6.0)
	g.ui.toast("In the notebook", FACTS[k], UI.AMBER)
	await _all_four()


## Held from the first moment to the last: quitting in a pause here would leave him with four facts and nothing to do.
func _all_four() -> void:
	if G.did("nr_brad") and G.did("nr_mom") and G.did("nr_steve") and G.did("nr_plate"):
		g.lock()
		await g.wait(0.4)
		await talk([[ME, "Four facts. One hat. I laid them end to end. They pointed in every direction but one."], [ME, "And that's when I saw him. Through the glass. White coat. Orange shoes. Leaving."], [null, "honk"], ["Norb", "The mayor."]])
		s.done("nr_facts")
		g.loose()


func steps() -> Array:
	return [
	{"id": "nr_office", "aside": true, "no_cases": true, "place": "noir", "spot": "chair", "turn": 20.0, "hour": 20.2, "title": ["THE CITY. 8:14 PM. NO LIGHTS.", "The Big Tender"], "goal": "Talk to the dame", "sub": "She came in without knocking. They always do. There's no door.", "at": "@Wanda", "need": ["nr_hired"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 2.0)
			await g.wait(1.6)
			await say(ME, "It was a Wednesday night. The kind that comes after Tuesday.")
			await say(ME, "The lights were out all over town. It was raining. It was raining INDOORS, a bit, by the window.")
			await say(ME, "The name's Plunkett. I'm a private eye. I've got two of them. They're both private.")
			var w: Person = g.place.folk["Wanda"]
			w.face_to(g.norb.position)
			await say(ME, "Then SHE walked in. She had legs. I counted them. Two. I counted again, to be polite.")
			await say("Wanda", "Norb, hon? What're you doing in the coat closet?")
			await say(ME, "She called me \"hon\". I'd been called worse. By better. In capitals.")
			g.hush()
			g.loose(),
		"on": {"@Wanda": func() -> void:
			await talk([["Wanda", "The lights went out. Nine seconds. And when I got a candle lit, the last tender was gone."], [ME, "A missing tender. The LAST tender. I'd seen men cry over less. I'd been the men."],
				["Wanda", "It was on the plate, on the counter. It had a little flag in it and everything."], [ME, "I lit a match. I don't smoke. I just like to see what I'm sighing at."], ["Wanda", "Norb. You know you're saying all of this out loud?"], ["Norb", "All of what?"], ["Wanda", "\"She had legs. I counted them.\""],
				["Norb", "..."], [ME, "She was good. She could read a man like a menu."], ["Wanda", "I'm right HERE, hon."],
				["Norb", "I'll take the case. Two hundred a day, plus ranch."], ["Wanda", "I'll give you a coffee."], [ME, "She drove a hard bargain. I respected that. I hate coffee."], [null, "lock"]])
			s.done("nr_hired"),
			"nr_desk": func() -> void: await talk([[ME, "My desk. It had seen a lot of paper. Tonight, it had a mop on it."]])}},

	{"id": "nr_ask", "aside": true, "no_cases": true, "place": "noir", "back": "bar", "goal": "Find four facts", "sub": "The plate. The weasel. The singer. The muscle, down at the docks.", "at": _next_fact, "need": ["nr_facts"],
		"cast": folk,
		"on": {
			"nr_plate": func() -> void:
				if G.did("nr_plate"):
					g.bark("One plate. Empty. We had that in common.")
					return
				await talk([[ME, "The scene of the crime. One plate. One smear of ranch. The smear was still warm. The plate was a stranger to me."], ["Norb", "The flag's gone. He took the flag. That's a trophy hunter."], ["Norb", "And there's a belly print in the pie dust. Counter height. That's a man. That's about a man and three quarters."]])
				await _fact("nr_plate"),
			"@Brad": _brad, "@Mom, singing": _mom, "@Regular Steve": _steve,
			"@Wanda": func() -> void: await _all_four() if _next_fact() == "@Wanda" else await talk([["Wanda", "You're doing great, hon. Do you want a candle?"], [ME, "I told her no. I do my best work in the dark. That's what the electric company tells me."]]),
			"@Sheriff Buckley": func() -> void: await talk([[ME, "Buckley. Dirtiest cop in the city. He'd been on the take for years. Mostly he took pie."], ["Sheriff Buckley", "I paid for this pie, Norbert."], [ME, "That's what they all say. He had a receipt. The good ones always do."]]),
			"@Gus": func() -> void: await talk([[ME, "The piano man knew one note. He played it like it owed him money."], ["Gus", "...Is this on?"]]),
			"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "I saw the whole thing, young man."], ["Norb", "What did you see?"], ["Mrs. Hendershot", "Nothing. It was dark. I saw ALL of it."]]),
			"nr_don": func() -> void: await talk([[ME, "The Don. He ran the alley. Nothing went in a trash can in this town without him hearing about it."], ["Norb", "I'll be back, Don. When I've got something shiny."]])}},

	{"id": "nr_tail", "aside": true, "no_cases": true, "place": "noir", "back": "street", "goal": "Tail the big man", "sub": "White coat. Orange shoes. He's out in the rain, by the lamppost.", "at": "nr_boss", "need": ["nr_flag"],
		"cast": folk,
		"on": {"nr_boss": _tail,
			"@Wanda": func() -> void: await talk([["Wanda", "It's raining out there, Norb. Take a menu."], [ME, "She gave me a menu to put on my head. It was the kindest thing anybody'd done for me since the coffee."]])}},

	{"id": "nr_wrong", "aside": true, "no_cases": true, "place": "noir", "back": "alley", "goal": "Lean on the piano man", "sub": "The Blue Casserole. He's got a hat. He's got a nose. It all fits.", "at": "@Gus", "need": ["nr_wrong"], "cast": folk, "verbs": {"@Gus": "Accuse him"},
		"on": {"@Gus": _wrong,
			"@Wanda": func() -> void: await talk([["Wanda", "Any luck, hon?"], [ME, "I told her it was nearly over. It was. For somebody."]])}},

	{"id": "nr_quiet", "aside": true, "no_cases": true, "place": "noir", "back": "club", "goal": "Go and think, in the rain", "sub": "The alley, out past the club. He's in a trash can.", "at": "nr_don", "need": ["nr_told"], "cast": folk, "verbs": {"nr_don": "Talk to the Don"},
		"on": {"nr_don": _quiet}},

	{"id": "nr_lineup", "aside": true, "no_cases": true, "place": "noir", "spot": "club", "turn": 180.0, "goal": "Name the thief", "sub": "They're all here. There's a line of shapes behind the sheet.", "at": "nr_sheet", "need": ["nr_solved"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await g.wait(0.8)
			await talk([[ME, "I got them all in one room. It's what you do. It was that, or go home."], ["Norb", "One of you is a thief."], ["Brad", "Can we do this faster? I've got a two drink minimum, and I've had nine."], ["Sheriff Buckley", "I put a sheet up, like you asked. And a lamp. I don't know who's behind it. I just told folks to stand somewhere."]]),
		"on": {"nr_sheet": _lineup}},

	{"id": "nr_song", "aside": true, "no_cases": true, "place": "noir", "back": "club", "goal": "Sing one", "sub": "\"NEXT UP: NORB.\" The microphone's on the little stage. They're all looking.", "at": "nr_stand", "need": ["nr_sung"], "cast": folk, "verbs": {"nr_stand": "Take the microphone"},
		"on": {"nr_stand": _song,
			"@Gus": func() -> void: await talk([["Gus", ["Go on, Norb. I'm after you. I'm ON the list.", "Go on, Norb. I'm doing the one about my mother. After.", "Go on, Norb. Show me how you do it badly."][int(G.choices.get("nr_gus", 0))]]]),
			"@Wanda": func() -> void: await talk([["Wanda", "It's only us, hon."]]),
			"@Brad": func() -> void: await talk([["Brad", "I'm not going to film it. ...I'm not going to film ALL of it."]])},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.0)
			g.stage.ink = 0.0
			if not g.robot:
				await g.ui.title("THE BIG TENDER", "It Was An Inside Job. It Was Inside Me.", 2.8)
			g.loose()
			s.come_back()}]


func _brad() -> void:
	if G.did("nr_brad"):
		await talk([["Brad", "I told you everything. I've got nothing left. Can you move the lamp?"]])
		return
	g.lock()
	await talk([[ME, "They called him the Weasel. His name was Brad. I don't know which was worse."], ["Brad", "It was a blown FUSE, Norb. The power's out. It's just weather."], [ME, "He was sweating. I turned the lamp on him. It's battery operated. So am I."]])
	await g.play(Lamp.new())
	await talk([["Brad", "OKAY! Okay! I heard something! In the dark! It was right next to me!"], ["Norb", "What did you hear?"], ["Brad", "BREATHING! Through the NOSE! Like a kettle that's given UP! And then a sort of... \"mmf\"!"], [ME, "\"Mmf.\" I wrote it down. I'd heard that sound before. I couldn't place it."]])
	g.loose()
	await _fact("nr_brad")


func _mom() -> void:
	if G.did("nr_mom"):
		await talk([["Mom, singing", "Any requests, sweetheart?"], ["Norb", "...The one about the casserole."], ["Mom, singing", "They're ALL about the casserole."]])
		return
	g.lock()
	await talk([[ME, "She was on stage. Red dress. A voice like warm gravy. There was something familiar about her. She looked like a woman who knew my middle name."], ["Mom, singing", "It's Eugene, honey. Do you want to play the bass? Gary's gone to move his car."], [ME, "I didn't play. But my FINGERS did."]])
	await g.play(Bass.new())
	await talk([["Mom, singing", "Oh, that was lovely. Your father used to play that. Badly."], ["Norb", "Where were you when the lights went out, ma'am?"], ["Mom, singing", "Right here, Norbert. I'm your mother."], [ME, "That's what she WANTED me to think."],
		["Mom, singing", "Somebody went by me in the dark, though. Smelled like ranch. And MY meatloaf. I'd know it anywhere."], ["Norb", "Who's had your meatloaf?"], ["Mom, singing", "...Well, hon. Only the one person."], [ME, "She clammed up. She was protecting somebody. I almost envied the guy."]])
	g.loose()
	await _fact("nr_mom")


func _steve() -> void:
	if G.did("nr_steve"):
		await talk([["Regular Steve", "I AM LIFTING THE BOX. NOW I AM NOT. THIS IS A JOB."]])
		return
	await talk([[ME, "The docks. Fog. Brushes the size of trees. A sign said \"WAX, $4\". Everybody's got a price."], ["Regular Steve", "I AM THE MUSCLE. I HAVE SEVERAL."], ["Norb", "You were in there, when it went dark. What did you see?"], ["Regular Steve", "MY EYES ARE VERY GOOD IN THE DARK. THEY ARE REGULAR EYES."],
		["Regular Steve", "I SAW A HAT. IT WAS A GOOD HAT. IT WENT TO THE TENDER. THERE WAS A MEETING. ONLY THE HAT LEFT."], ["Norb", "Did you see a face?"], ["Regular Steve", "YES."], ["Norb", "Whose?"], ["Regular Steve", "IS THIS A TRICK."],
		[ME, "He wouldn't talk. He just looked at me. Right at me. For a long, long time."], ["Regular Steve", "I AM pointing."], [ME, "He was pointing at me. I looked behind me. There was nobody there. Clever."]])
	await _fact("nr_steve")


func _tail() -> void:
	g.lock()
	await talk([[ME, "The Big Man. He ran this city. Nobody crossed him. You couldn't. He'd bite you on the leg."], [null, "honk"], [ME, "I turned my collar up. It was already up. I turned it up more."]])
	await g.play(Tail.new())
	await g.ui.fade(1.0, 0.4)
	g.place.remove("nr_boss")
	g.norb.position = g.place.nearest_free(g.place.spots.alley)
	g.norb.turn(PI, true)
	g.place.enter(g.norb.position)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.4)
	await talk([[ME, "He led me into an alley. Then he went to sleep in a puddle. He's a professional. Or he's a goose."], [null, "chitter"], [ME, "But somebody else was awake. The Don."], ["Norb", "I'm looking for a tender, Don. And a flag."], [null, "chitter"], [ME, "He wanted a nickel. I gave him a nickel. He washed it. Then he slid something across the lid."],
		["Norb", "It's the flag. It's the little FLAG, off the tender. It was on the floor. Somebody dropped it."], ["Norb", "There's writing on it. \"RESERVED. N.P.\""], [ME, "N.P. Those letters. They'd been following me all over town."], ["Norb", "They're not initials. It's a job. NOTE. PLAYER."], [ME, "I looked back at the bar. Somebody in there was playing a note. He only had the one."]])
	g.loose()
	s.done("nr_flag")


## A real suspect, with a real secret. It isn't that one.
func _wrong() -> void:
	g.lock()
	var gus: Person = g.place.folk["Gus"]
	await talk([[null, "slam"], ["Norb", "The game's UP, piano man."], [func() -> void:
			gus.pose = "panic"
			await g.wait(0.5)],
		["Gus", "Oh no."], ["Norb", "You wear a hat. You breathe through your nose. You're a man and three quarters, if you count the stool."], ["Gus", "Oh no."], ["Norb", "And when the lights went out, the note stopped. What did you TAKE, Gus?"],
		["Gus", "..."], ["Gus", "All right. I took it. I take it every week."], [ME, "There it was. They always talk. You just have to stand there, and be large."], ["Norb", "Where's the tender?"], ["Gus", "What tender? I took the microphone."], [func() -> void:
			gus.pose = "sit"
			Sound.play("item")
			await g.wait(0.5)],
		[ME, "He lifted the lid of the piano stool. There were eleven of them in there. Eleven microphones. Eleven Wednesdays."],
		["Gus", "I put my name on the list. Every week. And then I think, what if they CALL it? So I hide the mic. And Wanda finds another one."], ["Gus", "I've never sung in front of anybody. I drive a cab. I sing to the back seat."], [ME, "I'd come for a thief. I'd found a man who was scared of a Wednesday."]])
	var i := await g.ask(["\"Put your name back on the list.\"", "\"What would you sing?\"", "\"I do everything badly in public. It's fine.\""])
	G.choices["nr_gus"] = i
	await talk([[["Gus", "Now?"], ["Norb", "I'll go first. Then whatever you do, it's better."], ["Gus", "...That's the nicest thing anybody's ever said to me."]], [["Gus", "It's one about my mother. It's got four verses. She's in three of them."], ["Norb", "I'd listen to that."], ["Gus", "Would you?"], ["Norb", "I'm SITTING DOWN, aren't I?"]], [["Gus", "And nobody minds?"], ["Norb", "They ALL mind. You just carry on. After about twenty years, they save you a chair."]]][i])
	await talk([["Gus", "So... am I under arrest?"], ["Norb", "What did you have for dinner?"], ["Gus", "The soup."], [ME, "The soup. Nobody'd make that up. I had the wrong man."], [ME, "I'd been wrong before. I'd read about it. It was my first time doing it in person."]])
	gus.pose = "type"
	g.loose()
	s.done("nr_wrong")


## The one part he doesn't say for effect.
func _quiet() -> void:
	g.lock()
	g.norb.pose = "sit"
	g.stage.want_zoom = 7.0
	await talk([[null, "chitter"], [ME, "The rain came down. The Don was eating a napkin. I sat on a crate. We'd both had a long night."], ["Norb", "I got the wrong guy, Don."], [null, "chitter"], ["Norb", "...Can I tell you something?"],
		["Norb", "When I say it like THAT, all low, with the rain and everything... people lean in. Wanda laughed. At the thing about the legs."], ["Norb", "When I say it the other way, they look for their coat."], [null, "chitter"],
		["Norb", "I know it's the coat closet, Don."], ["Norb", "I know it's the CAR WASH. I'm not stupid."], ["Norb", "It's just nice in here. Somebody walks in, and they need something, and it's ME they need."], ["Norb", "Don't tell Wanda. She held a candle for me and everything."],
		[null, "item"], [ME, "He slid the nickel back."], [ME, "In this town, that's a love letter."], ["Norb", "Yeah. All right. Somebody in there still did it. And I've got a list, and a hat."], ["Norb", "I'm calling everybody in."]])
	g.norb.pose = "stand"
	g.stage.want_zoom = Game.ZOOM.noir
	g.loose()
	s.done("nr_told")


func _song() -> void:
	g.lock()
	g.norb.position = Vector3(49.0, 0, 11.4)
	g.norb.turn(0.0, true)
	g.place.enter(g.norb.position)
	g.stage.want_zoom = 8.0
	await talk([["Norb", "Is this... on? This one's called \"The Last Tender\". It's about a tender."], ["Mom, singing", "That's my boy."]])
	await g.play(Song.new())
	for n: String in ["Wanda", "Brad", "Sheriff Buckley", "Mrs. Hendershot", "Gus", "Regular Steve", "Mom, singing"]:
		if g.place.folk.has(n): g.place.folk[n].pose = "cheer"
	Sound.play("cheer")
	await g.wait(1.4)
	for n: String in g.place.folk: g.place.folk[n].pose = "stand"
	await talk([["Wanda", "Here, hon. Fresh out. I did a new flag."], ["Norb", "\"RESERVED. N.P.\""], ["Norb", "...Not Pork."], ["Wanda", "Not Pork."], ["Norb", "It's the last one, though. Isn't it? Somebody else might..."], [ME, "I broke it in half. I'd never done that before. It made a sound like a small door."], ["Norb", "Gus. You're up next. You'll want something in your stomach."], ["Gus", "...Thanks, Norb."],
		["Gus", "This one's for my mother. She's not in. She's got a thing on Wednesdays."], [ME, "The city never sleeps. But it had work in the morning. So I heard four verses, and I went home."], ["Wanda", "Still out loud, hon."]])
	g.loose()
	s.done("nr_sung")


func _lineup() -> void:
	g.lock()
	await talk([["Norb", "Four facts. It breathes through its nose. It smells like ranch. It wears a hat. And it's a man and three quarters. Whoever's still standing when I'm done: that's him."]])
	await g.play(Lineup.new())
	await talk([["Norb", "NUMBER THREE! I've got you! Drop the sheet!"], [func() -> void:
			g.place.remove("nr_sheet")
			Sound.play("whoosh")
			g.stage.want_zoom = 6.5
			g.norb.position = g.place.nearest_free(Vector3(47.2, 0, 15.0))
			g.norb.turn(PI, true)
			var me := _put(ME, 47.2, 13.06, 0) # who's that?
			g.place.things["@" + ME].reach = 0.0
			me.scale.z *= 0.03
			await g.wait(1.6)],
		["Norb", "Look at him. LOOK at him. Shifty. Narrow brim. He's taking notes. He's got crumbs in his..."], ["Norb", "...He's doing everything I'm doing."], ["Sheriff Buckley", "That's the mirror, Norbert."], ["Norb", "..."],
		[ME, "And then it hit me. Like a tender, in the dark."], ["Norb", "It was me. It was me the WHOLE TIME. I ate it. In the dark. I didn't even taste it. I've been following myself around in the rain."],
		[func() -> void:
			g.norb.pose = "cower"
			g.place.folk[ME].pose = "cower"
			await g.wait(1.2)],
		["Wanda", "We know, hon."], ["Norb", "You knew?"], ["Brad", "Everybody knew! You went \"mmf\"!"], ["Mrs. Hendershot", "You said \"I'll just have the one\". Out loud."], ["Norb", "Then why'd you hire me?"], ["Wanda", "Well, you'd put the hat on, and gone in the closet. You seemed to be having such a nice time."],
		[null, "clunk"], [func() -> void:
			g.norb.pose = "stand"
			g.place.folk[ME].pose = "stand"
			Sound.play("ding")
			var tw := g.create_tween()
			tw.tween_property(g.stage, "ink", 0.0, 1.8)
			g.stage.want_zoom = Game.ZOOM.noir
			await tw.finished
			await g.wait(0.5)],
		["Mom, singing", "Oh, good! The lights are back! Whose turn is it?"], ["Norb", "...It's a karaoke night."], ["Wanda", "It's always been a karaoke night, Norb."], ["Norb", "And the docks?"], ["Sheriff Buckley", "That's the car wash."], ["Norb", "And the rain?"], ["Regular Steve", "ALSO THE CAR WASH. I PRESSED THE BUTTON. IT WAS A GOOD BUTTON."],
		["Norb", "But the flag. \"RESERVED, N.P.\" If I ate it, then whose tender WAS it? Who's N.P.?"], [func() -> void:
			for n: String in ["Wanda", "Brad", "Sheriff Buckley", "Mrs. Hendershot"]: (g.place.folk[n] as Person).face_to(g.place.folk["Mom, singing"].position)
			await g.wait(1.4)],
		["Wanda", "It's... \"Not Pork\"."], ["Norb", "Oh. That makes sense. That's a relief."], ["Mom, singing", "Norbert, hon? The little screen says it's you."]])
	g.loose()
	s.done("nr_solved")


# ================================================================ five small games

static func play(which: String) -> Mini:
	return {"lamp": Lamp, "bass": Bass, "tail": Tail, "lineup": Lineup, "song": Song}[which].new()


## A brick wall, and the light through some blinds.
static func dark(m: Mini, r: Rect2) -> void:
	m.draw_rect(r, Color("15151a"))
	for i in 9:
		var y := r.position.y + 14 + i * 24
		m.draw_colored_polygon(PackedVector2Array([Vector2(r.position.x + 500, y), Vector2(r.position.x + 760, y + 34), Vector2(r.position.x + 760, y + 44), Vector2(r.position.x + 500, y + 10)]), Color(1, 1, 1, 0.055))


static func man(m: Mini, at: Vector2, k: float, c: Color, stride := 0.0) -> void:
	for x: float in [-1.0, 1.0]: m.draw_line(at + Vector2(x * 6, -34) * k, at + Vector2(x * 6 + stride * x, 0) * k, c, 9 * k)
	m.draw_colored_polygon(PackedVector2Array([at + Vector2(-20, -26) * k, at + Vector2(20, -26) * k, at + Vector2(15, -88) * k, at + Vector2(-15, -88) * k]), c)
	m.draw_circle(at + Vector2(0, -100) * k, 13 * k, c)
	m.draw_line(at + Vector2(-23, -108) * k, at + Vector2(23, -108) * k, c, 6 * k)
	m.draw_rect(Rect2(at + Vector2(-13, -126) * k, Vector2(26, 18) * k), c)


class Lamp extends Mini:
	## Keep it on his face. He'll crack. He's got the bones for it.
	const CRACKS := ["\"I've got RIGHTS! I've got a CHANNEL!\"", "\"It's so BRIGHT! Is that an LED?\"", "\"I once clapped when a plane landed!\"", "\"I don't read the terms! NOBODY reads them!\"", "\"FINE! I like your HAT!\""]
	var x := 420.0
	var him := 420.0
	var to := 560.0
	var next := 1.2
	var heat := 0.0
	var said := "\"You've got nothing on me, Plunkett.\""
	var level := 0

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		var mouse := get_local_mouse_position().x - area.position.x - 20
		var d := Input.get_axis("g_left", "g_right")
		if d != 0.0: x += d * dt * 520.0
		elif Input.get_last_mouse_velocity().length() > 5.0: x = lerpf(x, mouse, 1.0 - exp(-dt * 14.0))
		x = clampf(x, 90, 750)
		next -= dt
		if next <= 0.0:
			next = randf_range(0.5, 1.5) * Settings.by(1.25, 1.0)
			to = clampf(him + randf_range(120, 330) * (1 if randf() > 0.5 else -1), 130, 710)
		him = move_toward(him, to, dt * (250.0 + heat * 190.0) * Settings.by(0.75, 1.0))
		var on := absf(x - him) < 62.0
		heat = clampf(heat + (dt * 0.115 if on else -dt * 0.03), 0.0, 1.0)
		if int(heat * 5.0) > level:
			level = int(heat * 5.0)
			said = CRACKS[mini(level - 1, 4)]
			Sound.play("good" if level == 5 else "clue", -8.0)
		if heat >= 1.0: end(clampf(1.25 - t / 60.0, 0.35, 1.0), 1.0)

	func _draw() -> void:
		frame("THE THIRD DEGREE", "Left and right swing the lamp. Keep it on his face.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		Noir.dark(self, r)
		var on := absf(x - him) < 62.0
		var c := r.position + Vector2(him, 230 + sin(t * 3.0) * 4)
		var top := r.position + Vector2(420, 0)
		var spot := r.position + Vector2(x, 226)
		draw_colored_polygon(PackedVector2Array([top + Vector2(-10, 0), top + Vector2(10, 0), spot + Vector2(92, 20), spot + Vector2(-92, 20)]), Color(1, 1, 0.92, 0.1))
		draw_circle(spot, 94, Color(1, 1, 0.92, 0.2))
		var lit := 1.0 if on else 0.3
		draw_rect(Rect2(c + Vector2(-62, 74), Vector2(124, 76)), Color(0.75, 0.75, 0.78) * Color(lit, lit, lit, 1)); draw_circle(c, 56, Color(0.86, 0.86, 0.86) * Color(lit, lit, lit, 1))
		for i in 7: draw_colored_polygon(PackedVector2Array([c + Vector2(-50 + i * 16, -32), c + Vector2(-34 + i * 16, -36), c + Vector2(-44 + i * 17, -76 - (i % 2) * 12)]), Color(0.95, 0.95, 0.9) * Color(lit, lit, lit, 1))
		for k: float in [-1.0, 1.0]: draw_circle(c + Vector2(k * 21, -6), 13, Color(lit, lit, lit)); draw_circle(c + Vector2(k * 21 + clampf((x - him) * 0.05, -6, 6), -6), 5, Color.BLACK)
		draw_arc(c + Vector2(0, 36), 14 + heat * 8, PI * 1.1, PI * 1.9, 12, Color(0.1, 0.1, 0.1), 5)
		for i in int(heat * 9.0): # sweat
			var q := fposmod(t * 0.9 + i * 0.37, 1.0)
			draw_circle(c + Vector2(-48 + (i * 29) % 96, -30 + q * 100), 4.5, Color(0.8, 0.9, 1.0, 1.0 - q))
		draw_line(top, top + Vector2((x - 420) * 0.1, 40), Color("5a5a62"), 6)
		draw_colored_polygon(PackedVector2Array([top + Vector2(-16 + (x - 420) * 0.1, 34), top + Vector2(16 + (x - 420) * 0.1, 34), top + Vector2(38 + (x - 420) * 0.13, 62), top + Vector2(-38 + (x - 420) * 0.13, 62)]), Color("8a8a92"))
		draw_rect(Rect2(r.position + Vector2(0, 372), Vector2(840, 48)), Color("0a0a0c"))
		text(r.position + Vector2(20, 28), "SWEAT", 18, UI.DIM, Kit.bold)
		bar(r.position + Vector2(80, 14), 270, heat, Color("ff4a3a"))
		middle(r.position + Vector2(420, 403), said, 23, Color("f4f0e0"))


class Song extends Mini:
	## Up and down, along with the tune. Nobody minds if it isn't. The better it goes, the more of them join in.
	const WORDS := ["It was dark. It was late. There was ONE on the plate.", "And I swore that I'd leave it alone.", "But the lights, they went out, and there wasn't a doubt", "that the tender was calling me home.", "So forgive me, the town. I have let you all down.", "It was crisp. It was golden. Like dawn.", "And I'd do it again! I'd do ALL of it again!", "...With some ranch. And the little flag."]
	const TUNE := [[4, 4, 5, 7, 7, 5, 4, 2], [2, 2, 4, 5, 5, 4, 2, 0], [4, 4, 5, 7, 7, 9, 7, 5], [5, 5, 7, 9, 7, 5, 4, 4], [9, 9, 7, 5, 9, 9, 7, 5], [7, 7, 5, 4, 5, 4, 2, 2], [4, 5, 7, 9, 11, 11, 12, 12], [7, 7, 5, 4, 4, 2, 0, 0]]
	const BEAT := 0.5
	const SINGS := [["Mom", "d890a8"], ["Wanda", "f0b0c0"], ["Mrs. Hendershot", "c8d0e8"], ["Sheriff", "c8a870"], ["Steve", "a48cc4"], ["Brad", "ffe08a"], ["Gus", "8ab0c8"]]
	var y := 5.0
	var good := 0.0
	var sung := 0.0
	var row := 0.0
	var n := -1
	var crowd := 0
	var beat := -1
	var trail: Array = []

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func at_beat() -> float: return (t - 2.0) / BEAT

	func step(dt: float) -> void:
		var d := Input.get_axis("g_down", "g_up")
		if absf(d) > 0.15: y += d * dt * 15.0
		elif Input.get_last_mouse_velocity().length() > 5.0: y = lerpf(y, (area.position.y + 322.0 - get_local_mouse_position().y) / 17.0, 1.0 - exp(-dt * 12.0))
		y = clampf(y, -1.5, 13.5)
		trail.append(y)
		if trail.size() > 40: trail.pop_front()
		if ended: return
		var b := at_beat()
		if b < 0.0: return
		var i := int(b)
		if i >= 64:
			end(clampf(good / maxf(1.0, sung) * 1.2, 0.3, 1.0), 0.8)
			return
		var want: int = TUNE[i / 8][i % 8]
		if i != beat:
			beat = i
			Sound.play("bassnote", -4.0, pow(2.0, want / 12.0))
			if crowd > 3 and i % 2 == 0: Sound.play("step", -16.0, 1.4)
			if i / 8 != n: # another line, another voice
				if n >= 0 and (row > 0.35 or n % 2 == 1): crowd = mini(crowd + 1, SINGS.size())
				n = i / 8
				row = 0.0
		sung += dt
		if absf(y - want) < Settings.by(2.3, 1.6):
			good += dt
			row += dt / (BEAT * 8.0)

	func _draw() -> void:
		frame("THE LAST TENDER", "Up and down. Follow the tune. Roughly.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("2a1420"))
		for i in 3: draw_colored_polygon(PackedVector2Array([r.position + Vector2(200 + i * 220, 0), r.position + Vector2(220 + i * 220, 0), r.position + Vector2(300 + i * 220 + sin(t + i) * 60, 420), r.position + Vector2(120 + i * 220 + sin(t + i) * 60, 420)]), Color([Color("ff6a8a"), Color("ffd04a"), Color("6ac8ff")][i], 0.07))
		var b := at_beat()
		var base := r.position + Vector2(230, 262)
		for i in 64: # the tune
			var x := (i - b) * 74.0
			if x < -200 or x > 560: continue
			var w: int = TUNE[i / 8][i % 8]
			var on := b >= i and b < i + 1
			draw_rect(Rect2(base + Vector2(x, -w * 17.0 - 8), Vector2(70, 16)), Color("ffd04a") if on else Color("d8a0b8", 0.35 if b > i else 0.8))
		draw_line(base + Vector2(0, -236), base + Vector2(0, 30), Color(1, 1, 1, 0.3), 2)
		var close := b >= 0.0 and b < 64.0 and absf(y - TUNE[int(b) / 8][int(b) % 8]) < Settings.by(2.3, 1.6)
		for i in range(1, trail.size()): draw_line(base + Vector2((i - trail.size()) * 5.0, -float(trail[i - 1]) * 17.0), base + Vector2((i + 1 - trail.size()) * 5.0, -float(trail[i]) * 17.0), Color(UI.GREEN if close else Color("ff8a6a"), i / 40.0), 5)
		draw_circle(base + Vector2(0, -y * 17.0), 11, UI.GREEN if close else Color("ff8a6a"))
		var line := clampi(int(b / 8.0), 0, 7)
		draw_rect(Rect2(r.position + Vector2(0, 298), Vector2(840, 44)), Color(0, 0, 0, 0.55))
		middle(r.position + Vector2(420, 328), WORDS[line], 26, Color("fff0c0"), Kit.bold)
		if line < 7: middle(r.position + Vector2(420, 20), "next: " + WORDS[line + 1], 16, UI.DIM)
		for i in SINGS.size(): # whoever's joined in
			var c := r.position + Vector2(90 + i * 110, 370 + (3.0 if i >= crowd else sin(t * 6.3 + i) * 3.0 - 3.0))
			var on := i < crowd
			draw_circle(c + Vector2(0, 25), 21, Color(SINGS[i][1]).darkened(0.5) if on else Color("1c0e16")); draw_circle(c, 16, Color(SINGS[i][1]) if on else Color("1c0e16"))
			if on:
				draw_circle(c + Vector2(0, 7), 3.0 + absf(sin(t * 7.0 + i)) * 4.0, Color("3a1018"))
				for k: float in [-7.0, 7.0]: draw_circle(c + Vector2(k, -4), 2.4, Color("1a1014"))


class Bass extends Mini:
	## Walk it. Four to the bar. She'll do the rest.
	const WALK := [0, 4, 7, 9, 10, 9, 7, 4, 5, 9, 12, 14, 15, 14, 12, 9, 0, 4, 7, 9, 7, 5, 4, 2, 7, 11, 14, 11, 5, 9, 4, 2, 0]
	const SONG := ["Oh, the oven's on low...", "...and the night's moving slow...", "...there's a plate with your name on it, dear...", "...so come home from the war...", "...wipe your feet at the door...", "...it's been warm for a year.", "Mmmm. Meatloaf.", "...Goodnight."]
	const BEAT := 0.52
	var hit := []
	var good := 0
	var stray := 0 # presses with nothing to press them for
	var running := 0
	var wob := 0.0
	var said := "Hit it when it hits the line."

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func begin() -> void:
		for i in WALK.size(): hit.append(0)

	func when(i: int) -> float:
		return 2.4 + i * BEAT * Settings.by(1.2, 1.0)

	func step(dt: float) -> void:
		wob = maxf(0.0, wob - dt * 4.0)
		if ended: return
		for i in WALK.size():
			if hit[i] == 0 and t > when(i) + 0.17:
				hit[i] = -1
				running = 0
				said = ["That was a rest. I was resting.", "Jazz is the notes you DON'T play.", "I'm behind the beat. On purpose."][i % 3]
		if t > when(WALK.size() - 1) + 0.9: end(clampf(float(good) / WALK.size() * 1.15 - maxf(0.0, stray - 4.0) * 0.03, 0.2, 1.0)) # anybody can hit them all by never stopping

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or not Mini.pressed(e): return
		for i in WALK.size():
			if hit[i] == 0 and absf(t - when(i)) < 0.17:
				hit[i] = 1
				good += 1
				wob = 1.0
				running += 1
				poof(area.position + Vector2(290, 200 - WALK[i] * 3.0), "%d IN A ROW" % running if running % 8 == 0 else "", UI.GREEN, 5 if running % 8 else 16)
				Sound.play("bassnote", -2.0, pow(2.0, WALK[i] / 12.0))
				if good % 8 == 0: said = ["Smooth. Like a buttered banister.", "They're swaying. Mrs. Hendershot's swaying.", "I'm so cool, I need a second coat.", "My fingers hurt. So do the ears of everybody in the room."][good / 8 % 4]
				return
		stray += 1
		Sound.play("bonk", -14.0)

	func _draw() -> void:
		frame("THE BLUE CASSEROLE", "%s on every beat. Four to the bar." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		Noir.dark(self, r)
		draw_circle(r.position + Vector2(640, 210), 150, Color(1, 1, 0.92, 0.07))
		var c := r.position + Vector2(640, 330) # her
		draw_colored_polygon(PackedVector2Array([c + Vector2(-46, 40), c + Vector2(46, 40), c + Vector2(20, -70), c + Vector2(-20, -70)]), Color("c81e2a"))
		draw_circle(c + Vector2(0, -92), 24, Color("c8c8c8")); draw_circle(c + Vector2(0, -114), 19, Color("9a9a9a"))
		for k: float in [-1.0, 1.0]: draw_arc(c + Vector2(k * 10, -93), 8, 0, TAU, 12, Color("303030"), 2.5)
		draw_circle(c + Vector2(0, -79), 4 + absf(sin(t * 6.0)) * 3, Color("5a1018"))
		draw_line(c + Vector2(-34, 40), c + Vector2(-26, -76), Color("8a8a8a"), 4); draw_circle(c + Vector2(-25, -82), 8, Color("d8d8d8"))
		var b := r.position + Vector2(150, 250) # the bass
		draw_circle(b + Vector2(0, 60), 66, Color("4a4a4e")); draw_circle(b + Vector2(0, -20), 46, Color("4a4a4e")); draw_rect(Rect2(b + Vector2(-9, -190), Vector2(18, 200)), Color("2a2a2e"))
		for i in 4:
			var y := sin(t * 60.0) * 5.0 * wob if i == int(t / BEAT) % 4 else 0.0
			draw_polyline(PackedVector2Array([b + Vector2(-6 + i * 4, -186), b + Vector2(-6 + i * 4 + y, -40), b + Vector2(-6 + i * 4, 92)]), Color("d8d8d0"), 1.5)
		Noir.man(self, b + Vector2(-62, 134), 1.55, Color("0a0a0c"))
		var y0 := r.position.y + 96
		draw_line(Vector2(r.position.x + 230, y0 + 60), Vector2(r.position.x + 840, y0 + 60), Color("5a5a5e"), 1)
		for i in 4: draw_line(Vector2(r.position.x + 230, y0 + i * 14), Vector2(r.position.x + 840, y0 + i * 14), Color("5a5a5e"), 1)
		draw_line(Vector2(r.position.x + 270, y0 - 22), Vector2(r.position.x + 270, y0 + 72), Color("ff4a3a"), 4)
		for i in WALK.size():
			var x: float = r.position.x + 270 + (when(i) - t) * 210.0
			if x < r.position.x + 236 or x > r.position.x + 826: continue
			var col := Color("f4f0e0") if hit[i] == 0 else UI.GREEN if hit[i] == 1 else Color("5a3a3a")
			var y: float = y0 + 56 - WALK[i] * 4.6
			draw_circle(Vector2(x, y), 10, col); draw_line(Vector2(x + 8, y), Vector2(x + 8, y - 32), col, 3)
		var verse := clampi(int((t - 2.4) / (BEAT * 4.2)), 0, SONG.size() - 1)
		draw_rect(Rect2(r.position + Vector2(300, 382), Vector2(520, 34)), Color(0, 0, 0, 0.7))
		middle(r.position + Vector2(560, 406), "\"%s\"" % SONG[verse], 21, Color("ff9a8a"))
		middle(r.position + Vector2(420, 36), said, 22, UI.TEXT)


class Tail extends Mini:
	## Not too close. Not too far. When he turns round, be a lamppost.
	const LONG := 2600.0
	const HIDE := ["lamppost", "bin", "mailbox", "door"]
	var me := 60.0
	var him := 330.0
	var turned := 0 # walking, about to, looking
	var left := 2.6
	var spots: Array[float] = []
	var seen := 0
	var said := "Hold to walk. Stop BEHIND something when he turns around."
	var said_t := 4.0
	var walk := 0.0
	var stung := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func begin() -> void:
		var x := 230.0
		while x < LONG + 600.0:
			spots.append(x)
			x += randf_range(150, 235)

	func behind() -> bool:
		for x in spots:
			if absf(x - me) < 34.0: return true
		return false

	func say_(w: String) -> void:
		said = w
		said_t = 2.2

	func step(dt: float) -> void:
		said_t -= dt
		stung = maxf(0.0, stung - dt)
		if ended or t < 0.8: return
		var go := Input.is_action_pressed("g_right") or Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if go and stung <= 0.0:
			var before := walk
			walk += dt * 9.0
			me += dt * 172.0
			if floorf(before / PI) != floorf(walk / PI): Sound.play("step", -12.0, 0.8)
		if turned != 2: him += dt * 118.0 * (1.0 if turned == 0 else 0.3)
		me = minf(me, him - 70.0)
		left -= dt
		if left <= 0.0:
			turned = (turned + 1) % 3
			match turned:
				0: left = randf_range(1.9, 3.3)
				1:
					left = Settings.by(1.05, 0.8)
					Sound.play("honk", -14.0, 0.7)
				2:
					left = 1.1
		if turned == 2 and stung <= 0.0 and (go or not behind()):
			seen += 1
			stung = 1.3
			me = maxf(20.0, me - 60.0)
			turned = 0
			left = 2.4
			Sound.play("honk", -2.0)
			say_(["\"I'm just a guy! In the RAIN! With no PLANS!\"", "He's looking right at me. I pretended to be a poem.", "\"I'm waiting for a BUS!\" There's no bus. There's never been a bus."][seen % 3])
		if him - me > 560.0:
			him -= dt * 90.0
			if said_t <= 0.0: say_("I'm losing him. In the fog. There's a lot of ME to move.")
		if him >= LONG:
			say_("He's gone into the alley. They ALWAYS go into the alley.")
			end(clampf(1.0 - seen * 0.13, 0.25, 1.0), 1.2)

	func _draw() -> void:
		frame("THE TAIL", "Hold %s to walk. When he stops, stand behind something." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("101014"))
		var cam := clampf((me + him) / 2.0 - 420.0, 0.0, LONG)
		for i in 26: # the city
			var x := i * 150.0 - cam * 0.5
			var h := 130.0 + fposmod(i * 73.0, 120.0)
			var a := maxf(x, 0.0)
			var b := minf(x + 138.0, 840.0)
			if b <= a: continue
			draw_rect(Rect2(r.position + Vector2(a, 330 - h), Vector2(b - a, h)), Color("1e1e24"))
			for j in 8:
				var wx := x + 16 + (j % 4) * 30
				if wx > 2 and wx < 826 and (i * 7 + j * 3) % 4 == 0: draw_rect(Rect2(r.position + Vector2(wx, 346 - h + (j / 4) * 40), Vector2(13, 20)), Color("d8d4b8", 0.7))
		draw_rect(Rect2(r.position + Vector2(0, 330), Vector2(840, 90)), Color("2a2a30"))
		draw_rect(Rect2(r.position + Vector2(0, 330), Vector2(840, 5)), Color("44444c"))
		var fl := r.position + Vector2(-cam, 384)
		Noir.man(self, fl + Vector2(me, 0), 0.95, Color("08080a") if not behind() else Color("000000"), sin(walk) * 11)
		for i in spots.size():
			var x := spots[i] - cam
			if x < 24 or x > 816: continue
			var c := fl + Vector2(spots[i], 8)
			match HIDE[i % 4]:
				"lamppost":
					draw_colored_polygon(PackedVector2Array([c + Vector2(-8, -228), c + Vector2(8, -228), c + Vector2(66, 0), c + Vector2(-66, 0)]) if x > 70 and x < 770 else PackedVector2Array([c + Vector2(-8, -228), c + Vector2(8, -228), c + Vector2(20, 0), c + Vector2(-20, 0)]), Color(1, 1, 0.85, 0.1))
					draw_rect(Rect2(c + Vector2(-6, -230), Vector2(12, 230)), Color("4a4a52")); draw_circle(c + Vector2(0, -236), 13, Color("fff8d8"))
				"bin": draw_rect(Rect2(c + Vector2(-24, -62), Vector2(48, 62)), Color("55555e")); draw_rect(Rect2(c + Vector2(-27, -70), Vector2(54, 10)), Color("6a6a74"))
				"mailbox": draw_rect(Rect2(c + Vector2(-20, -70), Vector2(40, 58)), Color("5e5e68")); draw_circle(c + Vector2(0, -70), 20, Color("5e5e68")); draw_rect(Rect2(c + Vector2(-13, -66), Vector2(26, 5)), Color("1a1a1e"))
				"door": draw_rect(Rect2(c + Vector2(-22, -96), Vector2(44, 96)), Color("4a4a54")); draw_circle(c + Vector2(14, -46), 4, Color("a8a8a8"))
		var g := fl + Vector2(him, 0)
		var f := -1.0 if turned == 2 else 1.0
		var wd := sin(t * 9.0) * 3.0 if turned == 0 else 0.0
		draw_set_transform(g + Vector2(0, -34 + wd * 0.4), 0, Vector2(1.45, 1)); draw_circle(Vector2.ZERO, 21, Color("e8e8ea")); draw_set_transform(Vector2.ZERO)
		var neck := g + Vector2(f * 24, -78)
		draw_line(g + Vector2(f * 19, -40), neck, Color("e8e8ea"), 12); draw_circle(neck, 11, Color("e8e8ea"))
		draw_line(neck + Vector2(f * 6, 1), neck + Vector2(f * 25, 4), Color("e8861a"), 7); draw_circle(neck + Vector2(f * 3, -3), 2.5, Color.BLACK)
		draw_rect(Rect2(neck + Vector2(-9, -28), Vector2(18, 18)), Color("0a0a0c")); draw_line(neck + Vector2(-15, -10), neck + Vector2(15, -10), Color("0a0a0c"), 4)
		for k: float in [-1.0, 1.0]: draw_line(g + Vector2(k * 8, -16), g + Vector2(k * 8 + wd * k, 0), Color("e8861a"), 5)
		if turned > 0: middle(neck + Vector2(0, -44), "!" if turned == 2 else "?", 40, Color("ff4a3a") if turned == 2 else UI.AMBER, Kit.bold)
		for i in 60: # rain
			var x := fposmod(i * 97.0 - t * 160.0, 830.0)
			var y := fposmod(i * 61.0 + t * 700.0, 390.0)
			draw_line(r.position + Vector2(x + 7, y), r.position + Vector2(x, y + 24), Color(1, 1, 1, 0.13), 1.5)
		bar(r.position + Vector2(20, 14), 800, him / LONG, Color("c8c8c0"))
		if said_t > 0.0:
			draw_rect(Rect2(r.position + Vector2(110, 40), Vector2(620, 34)), Color(0, 0, 0, 0.75))
			middle(r.position + Vector2(420, 64), said, 21, UI.AMBER if stung <= 0.0 else Color("ff8a7a"))


class Lineup extends Mini:
	## Five shapes. Four facts. Send home whoever it can't be.
	const WHO := [[1, 1, 0, 1], [1, 1, 1, 0], [1, 1, 1, 1], [0, 1, 1, 1], [1, 0, 1, 1]] # breath, ranch, hat, width
	const ASK := ["It breathes through its nose. Who doesn't?", "It smells like ranch. Who doesn't?", "It wears a hat. Who doesn't?", "It's a man and three quarters. Who isn't?"]
	const SHOW := ["Number four's breathing through a straw. ...It's a lamp.", "Number five smells like lavender. That's a coat rack with a wife.", "Number one's got no hat. He's got a PLANT on his head. He is a plant.", "Number two's as thin as a rake. It's a rake."]
	const NO := ["That one matches. I'm not letting him go. LOOK at him.", "No. That one fits. My gut says so. My gut's been RIGHT before. In 2014.", "Not him. ...There's something about number three. I LIKE him."]
	var pick := 0
	var gone := [false, false, false, false, false]
	var fact := 0
	var tries := 0
	var said := ""
	var wait := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				said = ""
				if fact >= 4 and not ended: end(clampf(1.0 - tries * 0.12, 0.3, 1.0), 0.3)

	func out(i: int) -> void:
		if wait > 0.0 or gone[i] or fact >= 4: return
		if WHO[i][fact] == 0:
			gone[i] = true
			said = SHOW[fact]
			fact += 1
			wait = 2.6
			Sound.play("good", -5.0)
		else:
			tries += 1
			said = NO[2] if i == 2 else NO[tries % 2]
			wait = 1.7
			Sound.play("bonk", -6.0)

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if e.is_action_pressed("g_left"): pick = (pick + 4) % 5
		elif e.is_action_pressed("g_right"): pick = (pick + 1) % 5
		elif e.is_action_pressed("g_use"): out(pick)
		elif e is InputEventMouse:
			var i := int((mouse_at(e).x - area.position.x - 60) / 152.0)
			if i >= 0 and i < 5 and mouse_at(e).y > area.position.y + 130 and mouse_at(e).y < area.position.y + 460:
				pick = i
				if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: out(i)

	func _draw() -> void:
		frame("THE LINEUP", "Send home whoever doesn't match. %s: that one." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("1a1a1e"))
		draw_rect(Rect2(r.position + Vector2(20, 78), Vector2(800, 300)), Color("d8d6cc"))
		for i in 9: draw_line(r.position + Vector2(20, 100 + i * 32), r.position + Vector2(820, 100 + i * 32), Color("b8b6ac"), 1)
		for i in 5:
			var c := r.position + Vector2(116 + i * 152, 372)
			if i == pick and fact < 4: draw_rect(Rect2(c + Vector2(-70, -290), Vector2(140, 290)), Color(1, 1, 1, 0.4))
			middle(c + Vector2(0, 32), str(i + 1), 30, UI.DIM if gone[i] else UI.TEXT, Kit.bold)
			if gone[i]: continue
			var k := Color("121216")
			match i:
				0: # it's a plant
					draw_rect(Rect2(c + Vector2(-34, -60), Vector2(68, 60)), k); draw_rect(Rect2(c + Vector2(-44, -150), Vector2(88, 100)), k)
					for j in 9: draw_line(c + Vector2(0, -140), c + Vector2(cos(j * 0.39 + PI) * 62, -160 + sin(j * 0.39 + PI) * 62), k, 11)
				1: # it's a rake
					draw_line(c, c + Vector2(0, -190), k, 9); draw_line(c + Vector2(-36, -190), c + Vector2(36, -190), k, 10)
					draw_line(c + Vector2(-42, -200), c + Vector2(42, -200), k, 8); draw_rect(Rect2(c + Vector2(-24, -236), Vector2(48, 36)), k)
				2: # it's
					Noir.man(self, c, 1.9, k)
					draw_circle(c + Vector2(0, -92), 44, k); draw_circle(c + Vector2(sin(t * 1.5) * 4, -92), 40, k)
				3: # it's a lamp
					draw_line(c, c + Vector2(0, -160), k, 12); draw_rect(Rect2(c + Vector2(-46, -170), Vector2(92, 120)), k); draw_circle(c + Vector2(0, -180), 24, k)
					draw_line(c + Vector2(-46, -198), c + Vector2(46, -198), k, 9); draw_rect(Rect2(c + Vector2(-26, -236), Vector2(52, 40)), k)
				4: # it's a coat rack
					draw_line(c, c + Vector2(0, -210), k, 10); draw_colored_polygon(PackedVector2Array([c + Vector2(-54, -40), c + Vector2(54, -40), c + Vector2(34, -180), c + Vector2(-34, -180)]), k)
					draw_line(c + Vector2(-44, -212), c + Vector2(44, -212), k, 8); draw_rect(Rect2(c + Vector2(-26, -248), Vector2(52, 38)), k)
			if fact >= 4: draw_arc(c + Vector2(0, -120), 130 + sin(t * 8.0) * 6, 0, TAU, 40, Color("ff4a3a"), 6)
		middle(r.position + Vector2(420, 50), said if said != "" else ("NUMBER THREE. It was always number three." if fact >= 4 else ASK[fact]), 23, UI.AMBER if said == "" else UI.TEXT)
