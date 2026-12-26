class_name Lint
extends RefCounted
## SPOILERS. The Small Hat: Mom washed the fedora. He went in after it. Now he's four inches tall, behind the washing machine.
## It runs from the case "The Small Hat" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd. "aside" means the main story stands still while it's on.

const CLUES := {"Tube": "lt_c1", "Nan Darn": "lt_c2", "Bootie": "lt_c3"}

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


# ================================================================ who's behind the washer

func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


func folk() -> void:
	if G.place != "lint": return
	var id: String = s.now.id
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	if G.did("lt_queen"): p.remove("lt_gate")
	if id in ["lt_town", "lt_clues", "lt_floor"]:
		var met := id != "lt_town"
		_put("Tube", 13.4, 25.6, 45)
		_put("Nan Darn", 8.4, 21.6, 60)
		_put("Bootie", 17.6, 19.4, 250)
		_put("King Argyle", 11.6 if met else 9.0, 16.4 if met else 13.4, 20)
		_put("Second Sock", 21.4, 24.2, 270)
		_put("Third Sock", 22.6, 25.8, 290)
		if G.did("lt_queen"): _put("Priscilla", 13.0, 16.4, 330)
	else: # the town hall has gone for a walk
		p.remove("lt_hall")
		if not p.things.has("lt_hall2"):
			p.put("t_hathall", 70.2, 33.2, 20, {"legs": 1}, Places.u("lt_hall2", "The hat", "It walked here. On forty feet. It's puffed OUT, the poor thing.", {"reach": 3.4}))
		if id in ["lt_bed", "lt_vac"]:
			_put("Tube", 67.0, 35.6, 90)
			_put("Bootie", 72.6, 36.4, 200)


func dress(bald: bool) -> void:
	if bald: G.flags["lt_bald"] = true
	else: G.flags.erase("lt_bald")
	g.norb.wear(Game.norb_look())


# ================================================================ four inches tall

func _next_clue() -> String:
	for who: String in CLUES:
		if not G.did(CLUES[who]): return "@" + who
	return "@King Argyle"


func _clue(who: String, lines: Array) -> void:
	await talk(lines)
	G.flags[CLUES[who]] = true
	folk_look()


## Three clues, and he looks down.
func folk_look() -> void:
	if not (G.did("lt_c1") and G.did("lt_c2") and G.did("lt_c3")) or G.did("lt_down"): return
	G.flags["lt_down"] = true
	g.lock()
	await g.wait(0.5)
	await say("Norb", "Diamonds. Worn at the heel. Always on the left. Last seen going up a leg.")
	await say("Norb", "Whose leg? Who'd wear the same sock for eleven years? What kind of an ANIMAL would...")
	g.stage.want_zoom = 6.0
	await g.wait(1.2)
	await say("Norb", "...")
	await say("Norb", "Oh, no.")
	g.stage.want_zoom = Game.ZOOM.lint
	g.hush()
	g.loose()


func steps() -> Array:
	return [
	{"id": "lt_town", "aside": true, "no_cases": true, "place": "lint", "spot": "drop", "turn": 180.0, "hour": 15.0, "title": ["BEHIND THE WASHING MACHINE, FOUR INCHES TALL", "The Small Hat"], "goal": "Follow the singing", "sub": "Past the lint. Somebody's got fairy lights up.", "at": "@Tube", "need": ["lt_met"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			dress(true)
			g.norb.pose = "lie"
			g.ui.fade(0.0, 1.2)
			Sound.play("thump")
			await g.wait(1.3)
			await say("Norb", "Ow.")
			g.norb.pose = "stand"
			await say("Norb", "...Everything's got big.")
			await say("Norb", "That's a battery. It's up to my chest. That's a sugar puff. It's the size of my head. That's my dream, but not like this.")
			await say("Norb", "Don't panic. There's an explanation. Either the whole world's grown, overnight, at once...")
			await say("Norb", "...Yes. It's that one.")
			Sound.play("chime")
			await say("Norb", "Somebody's singing. Behind the washer. I've lived here thirty four years, and there's a choir.")
			g.hush()
			g.loose(),
		"on": {"@Tube": _halt,
			"@Nan Darn": func() -> void: await talk([["Nan Darn", "Don't look at it, Bootie. It's got toes."]]),
			"@Bootie": func() -> void: await talk([["Bootie", "Nan! NAN! The foot's got a face on the other end!"]]),
			"@King Argyle": _halt}},

	{"id": "lt_clues", "aside": true, "no_cases": true, "place": "lint", "back": "square", "goal": "Find the King's other half", "sub": "Ask around Odd. Somebody must've seen her.", "at": _next_clue, "need": ["lt_queen"],
		"cast": folk,
		"on": {
			"@Tube": func() -> void: await _clue("Tube", [["Norb", "The Queen. When did you last see her?"], ["Tube", "Eleven years ago. Laundry day. Big hand came down. Took two of us, in the dark, no match, didn't even look."], ["Tube", "Last I saw, she was going up a leg. The left one."], ["Norb", "What kind of leg?"], ["Tube", "Long. Pale. Went up into a robe like a chimney. And way up top, somebody was explaining something. He never looked down once."]]),
			"@Nan Darn": func() -> void: await _clue("Nan Darn", [["Norb", "What did the Queen look like?"], ["Nan Darn", "Oh, she was lovely. Diamonds, all down one side. Wool, mind. None of your blends."], ["Nan Darn", "You'd know her by the heel, now, poor love. Eleven years on the same foot, up and down, up and down. He must do a lot of thinking."], ["Norb", "That's awful. Who'd do that?"], ["Nan Darn", "A monster, dear. In sandals."]]),
			"@Bootie": func() -> void: await _clue("Bootie", [["Bootie", "Are you a foot?"], ["Norb", "I'm a man. I've got feet. They come with it."], ["Bootie", "I had a foot once. It got too big. They always get too big."], ["Norb", "...Yeah. They do."], ["Bootie", "The King cries at night. He says she only ever goes on the left. Do YOU know any lefts?"], ["Norb", "I know one."]]),
			"@King Argyle": _reunion,
			"lt_book": func() -> void: await talk([["Norb", "The register of Odd. \"ARRIVED: RIGHT SOCK, NAVY. WAITING FOR: LEFT SOCK, NAVY.\" There's nine hundred pages."], ["Norb", "They're all RIGHT ones. Every one. ...What happened to the left ones?"]])}},

	{"id": "lt_floor", "aside": true, "no_cases": true, "place": "lint", "back": "square", "goal": "Cross the Great Floor", "sub": "East, through the gate. Deborah's under the bed. The hat's right behind me.", "at": "lt_cat", "need": ["lt_crossed"],
		"cast": folk,
		"on": {"lt_cat": _cross,
			"@Priscilla": func() -> void: await talk([["Priscilla", "I know everything about you, Norbert. I was there for ALL of it. I was there for the ice rink."], ["Norb", "We said we'd never talk about the ice rink."]]),
			"@King Argyle": func() -> void: await talk([["King Argyle", "Mind the beast. It's never been known to lose. Or to get up before four."]]),
			"@Bootie": func() -> void: await talk([["Bootie", "I'm on the hat! I'm a LEG!"]]),
			"@Tube": func() -> void: await talk([["Tube", "Forty volunteers, all up under the brim. On my whistle, she walks."]]),
			"lt_figure": func() -> void: await talk([["Norb", "Captain Quasar. Limited edition. 1998. I turned this room upside DOWN for you."], ["Norb", "...You're TALLER than me."], ["Norb", "You've got a removable hand. I never knew that. Because I never took you out of the box. ...Who took you out of the box?"]])}},

	{"id": "lt_bed", "aside": true, "no_cases": true, "place": "lint", "spot": "bed", "turn": 45.0, "goal": "Find Deborah", "sub": "Under the bed. She does hats.", "at": func() -> String: return "lt_monster" if not G.did("lt_maurice") else "lt_deborah", "need": ["lt_fitted"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await g.wait(0.7)
			await talk([["Norb", "Under the bed. MY bed. I haven't looked under here since I was seven."], ["Norb", "There was a reason I stopped looking under here."]]),
		"on": {"lt_monster": _maurice, "lt_deborah": _deborah,
			"lt_orders": func() -> void: await talk([["Norb", "Deborah's order book. \"ONE THIMBLE, RELINED. ONE VEIL, FOR A MOTH.\""], ["Norb", "\"ONE PARTY HAT. SIZE: ENORMOUS. FOR TUESDAY. HE'LL SAY IT DOESN'T FIT. IT WILL. N.P.\" ...Who's got a head that big?"]]),
			"@Tube": func() -> void: await talk([["Tube", "Forty out, forty in. Private Ankle got licked. He'll be all right. He's a wash and wear."]]),
			"@Bootie": func() -> void: await talk([["Bootie", "There's a monster. He's nice. He's got my old button."]])}},

	{"id": "lt_vac", "aside": true, "no_cases": true, "place": "lint", "back": "shop", "goal": "Get back to the washer", "sub": "With the hat. Before it's Thursday.", "at": "lt_hall2", "need": ["lt_home"],
		"cast": folk,
		"on": {"lt_hall2": _vacuum,
			"lt_deborah": func() -> void: await talk([["Deborah", "Go, go! And keep it off the damp, darling! It's felt, it's got FEELINGS!"]]),
			"lt_monster": func() -> void: await talk([["Maurice", "Will you look? Sometimes? You don't have to say anything. Just look."], ["Norb", "Every night, buddy."]])}},

	{"id": "lt_out", "aside": true, "no_cases": true, "place": "basement", "spot": "hatch", "turn": 200.0, "hour": 17.5, "goal": "Explain yourself", "sub": "Mom's got questions.", "at": "@Mom", "need": ["lt_told"],
		"cast": func() -> void: _put("Mom", 12.5, 2.2, 20),
		"run": func() -> void:
			g.lock()
			dress(false)
			G.looks["one_sock"] = true
			g.norb.wear(Game.norb_look())
			Sound.play("splash")
			g.ui.fade(0.0, 1.0)
			await g.wait(1.2)
			await say("Mom", "...Norbert.")
			await say("Norb", "Mother.")
			await say("Mom", "Were you in my washing machine?")
			await say("Norb", "...")
			await say("Norb", "Define \"in\".")
			g.hush()
			g.loose(),
		"on": {"@Mom": func() -> void:
			await talk([["Mom", "There's a sign on it, sweetheart. I made that sign in 1987. For you."], ["Norb", "It shrinks things, Mother! On HOT! It shrinks EVERYTHING!"], ["Mom", "Well, of course it does. Why do you think I only ever wash on warm?"], ["Norb", "You knew?"],
				["Mom", "How do you think your father fit in that little car?"], ["Norb", "..."], ["Mom", "Your hat came out nice."], ["Norb", "It fits. It never used to fit. There's a little bow inside."], ["Mom", "And you've only got one sock on."],
				["Norb", "She's gone home, Mother."], ["Mom", "...I'll put some coffee on."]])
			s.done("lt_told")},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.0)
			if not g.robot:
				await g.ui.title("THE SMALL HAT", "Every Sock Is Somebody's Other Half.", 2.8)
			g.loose()
			s.come_back()}]


func _halt() -> void:
	if G.did("lt_met"): return
	g.lock()
	var tu: Person = g.place.folk["Tube"]
	tu.pose = "panic"
	Sound.play("scream", -8.0, 1.5)
	await talk([["Tube", "HALT! Who goes... It's a FOOT! It's got a FOOT! It's got TWO!"], [func() -> void:
			for n: String in ["Nan Darn", "Bootie", "Second Sock", "Third Sock"]: g.place.folk[n].pose = "panic"
			await g.wait(0.8)],
		["Bootie", "Is it going to put us on?"], ["Norb", "What? No! I'm not going to put ANYBODY on!"], ["Norb", "You're socks. You're talking socks."], ["Tube", "You're a talking leg. Nobody's making a fuss about it."],
		[func() -> void:
			for n: String in ["Tube", "Nan Darn", "Bootie", "Second Sock", "Third Sock"]: g.place.folk[n].pose = "stand"
			var k: Person = g.place.folk["King Argyle"]
			await g.walk(k, Vector3(11.6, 0, 21.0), 3.0)
			k.face_to(g.norb.position)
			g.norb.face_to(k.position)],
		["King Argyle", "Peace, good people. Let it speak. I am Argyle, King of Odd. And this is the last town before the wall."], ["Norb", "I'm Norb. I'm four inches tall, and I've lost my hat. It's a trilby. It's black, it's got a band, it's..."],
		["King Argyle", "...Our town hall?"], [func() -> void:
			g.stage.want_zoom = 9.0
			g.cam(g.place.things["lt_hall"].node)
			await g.wait(2.2)], ["Norb", "You've put a DOOR in it."], ["King Argyle", "It fell from the sky on Monday. We took it as a sign. We've already had two weddings and a dance."],
		[func() -> void: g.cam_back()],
		["Norb", "I need it back. And I need to get BIG again. In that order."], ["King Argyle", "The big, I can help with. There's a way. It's cold. We don't speak of it."], ["King Argyle", "But a hat's a roof, Norb. And I've only one thing to trade a roof for."],
		["King Argyle", "My wife. Priscilla. We were a pair. She was the left."], ["Norb", "What happened to her?"], ["King Argyle", "She was picked."], [func() -> void:
			for n: String in ["Tube", "Nan Darn", "Bootie"]: g.place.folk[n].pose = "cower"
			await g.wait(0.8)
			for n: String in ["Tube", "Nan Darn", "Bootie"]: g.place.folk[n].pose = "stand"],
		["Norb", "I'm a detective. Sort of. I've got a filing cabinet. I'll FIND her."]])
	g.loose()
	s.done("lt_met")


func _reunion() -> void:
	if not G.did("lt_down"):
		await talk([["King Argyle", "Ask Tube. Ask Nan. Ask the little one. Somebody saw which way she went."]])
		return
	g.lock()
	var k: Person = g.place.folk["King Argyle"]
	await talk([["Norb", "Your Majesty. I've got good news and I've got bad news."], ["King Argyle", "Is she alive?"], ["Norb", "She's... very alive. She's been to the moon."], ["Norb", "The bad news is, I've been WALKING on her."], ["King Argyle", "..."],
		[func() -> void:
			g.norb.pose = "ground"
			Sound.play("rustle")
			await g.wait(1.2)
			Sound.play("pop")
			G.looks["one_sock"] = true
			g.norb.wear(Game.norb_look())
			g.norb.pose = "stand"
			var q := _put("Priscilla", k.position.x + 1.5, k.position.z + 0.2, 270)
			q.face_to(k.position)
			k.face_to(q.position)
			await g.wait(0.8)],
		["Priscilla", "..."], ["Priscilla", "Eleven years, Argie. I've been to a comic convention. I've been to nine."], ["King Argyle", "Priscilla. You've got a hole."], ["Priscilla", "So have you, hon."], [func() -> void:
			var q: Person = g.place.folk["Priscilla"]
			k.pose = "cheer"
			q.pose = "cheer"
			await g.walk(q, k.position + Vector3(0.72, 0, -0.35), 2.0)
			Sound.play("win")
			for n: String in ["Tube", "Nan Darn", "Bootie", "Second Sock", "Third Sock"]: g.place.folk[n].pose = "cheer"
			await g.wait(1.6)],
		["Norb", "There's something in my eye. It's lint. It's actually lint."], ["Norb", "What about the rest of them? They're all RIGHT socks. Where'd all the left ones go?"],
		["Nan Darn", "They got picked UP, dear. A light came, one night, very polite. It only took the lefts. They write to us."], ["Norb", "They write?"], ["Nan Darn", "Postcards. It's all gray, and there's no weather. They say it's lovely and dry."], ["Nan Darn", "They'll come back for the rights. They only had the one bag."],
		["Norb", "...I'm going to need a bigger file."], ["King Argyle", "A roof for a queen. The hat's yours, Norb. But she's shrunk. She won't go near that head of yours."], ["King Argyle", "You want Deborah. Under the bed. She'll let it out. Across the Great Floor."], ["Norb", "How do I carry a HAT the size of a house?"],
		["Tube", "You don't. FORTY VOLUNTEERS! UNDER THE BRIM! ...She'll walk."]])
	for n: String in g.place.folk: g.place.folk[n].pose = "stand"
	g.place.remove("lt_gate")
	g.loose()
	s.done("lt_queen")


func _cross() -> void:
	g.lock()
	await talk([["Norb", "Commander Biscuits. Asleep. He's the size of a bus. He's never looked so respected."], ["Norb", "He'd never hurt me. I raised him. I've seen him with a MOTH, though. He raised that too, for about a minute."], ["Tube", "When the ear twitches, nobody moves. You're a hat. Be a hat."]])
	await g.play(Creep.new())
	await g.ui.fade(1.0, 0.4)
	g.loose()
	s.done("lt_crossed")


func _maurice() -> void:
	if G.did("lt_maurice"):
		await talk([["Maurice", "Deborah's just there. By the lamp. She's lovely. She's got a lot of elbows."]])
		return
	g.lock()
	g.stage.want_zoom = 9.5
	g.norb.pose = "panic"
	Sound.play("scream", -6.0)
	await talk([["Norb", "It's the MONSTER! There's a monster under the BED! I was RIGHT! I was six, and I was RIGHT!"], [func() -> void:
			await g.wait(0.6)
			g.norb.pose = "stand"],
		["Maurice", "Hello, Norbert."], ["Norb", "...You know my name."], ["Maurice", "You used to say goodnight. You'd say it very fast, and then you'd jump."], ["Norb", "I thought you were going to grab my ankles."],
		["Maurice", "I was going to say goodnight back. I've got a quiet voice. You were always under the blanket by then."], ["Norb", "..."], ["Maurice", "Then one day you were eight, and you stopped checking. That's all right. They all do. It means it's going well."],
		["Norb", "You've been here the whole time? What do you do?"], ["Maurice", "I keep the bad dreams off, mostly. They come in along the floor. I sit on them."], ["Maurice", "There was a big one in 1994. When your dad went out. I sat on that one for a year."], ["Norb", "...What's your name?"], ["Maurice", "Maurice."],
		["Norb", "Goodnight, Maurice."], ["Maurice", "It's three thirty, Norbert."], ["Norb", "I owe you about nine thousand five hundred."]])
	g.stage.want_zoom = Game.ZOOM.lint
	G.flags["lt_maurice"] = true
	g.loose()


func _deborah() -> void:
	if not G.did("lt_maurice"):
		await talk([["Deborah", "With you in a moment, darling. Say hello to Maurice first. He's been combing."]])
		return
	g.lock()
	await talk([["Norb", "That's a spider. That's a spider with a tape measure."], ["Deborah", "And that's a man with no hat, so we've both had a shock. Turn around. Chin up. Oh, dear. Oh, that's a big one."], ["Norb", "It's mostly brain."], ["Deborah", "It's mostly SKULL, darling. I've done melons."],
		["Deborah", "Who washed this? On hot? I could weep. I've got eight eyes, it'd take all day."], ["Norb", "Can you let it out?"], ["Deborah", "WE can let it out. You pull, I'll pin. Not too little. Not too much. If it goes over the ears, you're a lampshade."]])
	await g.play(Fitting.new())
	await talk([["Deborah", "There. Look at that. That's a hat with its shoulders back."], ["Norb", "It's never sat like that. It's always been a bit loose. And then it was a bit tight."], ["Deborah", "I've put a little bow on the inside. Nobody'll know. You'll know."], ["Norb", "What do I owe you?"], ["Deborah", "Stop vacuuming under here."],
		["Norb", "I've never vacuumed under here in my life."], ["Deborah", "Somebody does. Thursdays, about four."], ["Norb", "What's today?"], ["Deborah", "..."], [null, "vacuum"], [func() -> void:
			g.stage.shake = 0.9
			await g.wait(1.2)],
		["Mom", "Laaa, la la, a nice clean floor for my nice clean boooy..."], ["Norb", "It's Thursday."]])
	g.loose()
	s.done("lt_fitted")


func _vacuum() -> void:
	g.lock()
	await talk([["Tube", "FORTY! ON THE DOUBLE! LEG IT!"], ["Norb", "Mother! It's ME! I'm by your SLIPPER!"], ["Mom", "...Is that a moth?"], ["Norb", "RUN!"]])
	await g.play(Sweep.new())
	await g.ui.fade(1.0, 0.4)
	G.flags["lt_back"] = true
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	p.remove("lt_hall2")
	g.norb.position = p.nearest_free(p.spots.dial)
	g.norb.turn(PI, true)
	p.enter(g.norb.position)
	var pile: Array[Person] = []
	var at: Vector3 = p.spots.tower
	var y := 0.0
	for q: Array in [["King Argyle", 2.62], ["Tube", 2.28], ["Nan Darn", 1.8], ["Bootie", 0.9]]:
		var who := _put(q[0], at.x, at.z, 200)
		who.position = at + Vector3(0, y, 0)
		y += q[1]
		pile.append(who)
	_put("Priscilla", at.x + 1.8, at.z + 1.0, 250)
	g.cam(at + Vector3(1.4, 3.3, 1.2), 13.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.6)
	await talk([["Norb", "The dial. It's right up there. So what's the secret?"], ["King Argyle", "Hot makes you small. So what do you suppose COLD does?"], ["Norb", "COLD. There's a cold? I thought that side was the clock."], ["Priscilla", "In this house? They think that side of the dial's for decoration."],
		["Bootie", "I can reach it! I CAN REACH IT!"], [func() -> void:
			pile[3].pose = "cheer"
			await g.wait(0.7)
			Sound.play("clunk")
			await g.wait(0.4)], ["Bootie", "I did it! I turned the WORLD!"],
		["Norb", "Thank you. All of you. I'll never lose another sock."], ["Nan Darn", "Oh, you will, dear. That's all right. We'll keep a light on."], ["Priscilla", "Norbert. Look DOWN, now and then."], ["Norb", "...Yes, Your Majesty."]])
	await g.ui.fade(1.0, 0.5)
	Sound.play("splash")
	await g.wait(0.7)
	g.cam_back()
	g.loose()
	s.done("lt_home")


# ================================================================ three small games

static func play(which: String) -> Mini:
	return {"creep": Creep, "fitting": Fitting, "sweep": Sweep}[which].new()


class Creep extends Mini:
	## Walk while he sleeps. When the ear goes, be a hat.
	const NAPS := ["He's dreaming. He's chasing something. It's going well.", "That's a snore. That's a snore with a WHISTLE in it.", "His paw's twitching. It's as big as my bed.", "Nice kitty. Nice, enormous, kitty."]
	const CAUGHT := ["He's put us back. Like a pen.", "He batted us. He's not even angry. He's bored.", "Three feet. One paw. No regrets."]
	var at := 0.0
	var state := 0 # asleep, stirring, looking
	var left := 2.2
	var went := false
	var hit := 0.0
	var tries := 0
	var line := "Hold to walk. Let go when the ear goes up."
	var walk := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		at = 1.0

	func go_on() -> bool:
		return Input.is_action_pressed("g_right") or Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if hit > 0.0:
			hit -= dt
			at = maxf(0.0, at - dt * 0.24)
			return
		left -= dt
		if left <= 0.0:
			state = (state + 1) % 3
			match state:
				0:
					left = randf_range(1.3, 2.9)
					line = Fresh.of(NAPS)
				1:
					left = Settings.by(0.95, 0.62)
					line = "The ear."
					Sound.play("purr", -4.0)
				2:
					left = randf_range(0.9, 1.7)
					line = "Be a hat. Be a hat. Be a hat."
		went = go_on()
		if went:
			if state == 2:
				hit = 0.9
				tries += 1
				state = 0
				left = 1.6
				line = CAUGHT[tries % 3]
				Sound.play("meow", 2.0, 0.55)
				Sound.play("whoosh", -4.0)
				return
			var before := walk
			walk += dt * 9.0
			at += dt * (0.085 + 0.02 * at)
			if floorf(before / PI) != floorf(walk / PI): Sound.play("step", -14.0, 1.6)
		if at >= 1.0:
			line = "We're through. Nobody speak."
			end(clampf(1.0 - tries * 0.12, 0.3, 1.0), 0.8)

	var room: Scenery
	var middle_: Node3D
	var nut: Node3D # his head
	var tail: Node3D
	var ears: Array[Node3D] = []
	var eyes: Array[Node3D] = [] # shut, one of them nearly, and not shut

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 420), 290, {"dim": 0.72})
		room.wall(Color("5a4e68"), 8).ground(Color("9a7250"), 1)
		room.m.box(room.wall_at(420, 262, 0.04), Vector3(11.8, 0.62, 0.08), Color("6e6080"), 1) # the skirting board, and it's enormous
		var fur := Color("d8863e")
		var dark := fur.darkened(0.3)
		var b := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(2.15, 1.25, 1.0), fur, 0, 0, 12, 24)
		for i in 5: # stripes, over the top
			var x := -0.95 + i * 0.5
			var up := sqrt(1.0 - x * x / 4.62)
			for q in 5: b.bar(Vector3(x, cos(q * 0.24) * 1.25 * up, sin(q * 0.24) * 1.0 * up), Vector3(x + 0.03, cos((q + 1) * 0.24) * 1.25 * up, sin((q + 1) * 0.24) * 1.0 * up), 0.085, dark, 0, 0, 6)
		b.ball(Vector3(1.35, -0.72, 0.5), Vector3(0.8, 0.52, 0.6), fur.darkened(0.06), 0, 0, 8, 14).ball(Vector3(-0.75, -1.02, 0.86), Vector3(0.56, 0.2, 0.3), fur.lightened(0.3))
		middle_ = room.put(Kit.show(b.done()), room.over(510, 212, 312))
		var l := Kit.Mesher.new()
		for i in 13: l.ball(Vector3(i * 0.17, -0.02 - sin(i * 0.35) * 0.16, 0.2 + sin(i * 0.35) * 0.45), Vector3.ONE * (0.24 - i * 0.008), fur.darkened(0.1 if i % 4 < 2 else 0.3))
		tail = room.put(Kit.show(l.done()), room.over(632, 288, 318))
		var h := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.95, 0.92, 0.72), fur, 0, 0, 12, 20)
		for x: float in [-1.0, 1.0]:
			h.ball(Vector3(x * 0.2, -0.34, 0.56), Vector3(0.33, 0.27, 0.24), fur.lightened(0.42))
			for j in 3: h.bar(Vector3(x * 0.42, -0.32 - j * 0.08, 0.7), Vector3(x * 1.2, -0.14 - j * 0.18, 0.76), 0.014, Color("f4e8d8"), 0, 0, 4)
		for q: float in [-0.24, 0.0, 0.24]: h.bar(Vector3(q, 0.86, 0.22), Vector3(q * 0.8, 0.52, 0.6), 0.06, dark, 0, 0, 5, 0.03)
		h.ball(Vector3(0, -0.15, 0.76), Vector3(0.13, 0.09, 0.08), Color("d86a6a"))
		nut = room.put(Kit.show(h.done()), Vector3.ZERO)
		for x: float in [-1.0, 1.0]:
			ears.append(Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(x * 0.12, 0.56, 0), 0.32, fur.darkened(0.12), 0, 0, 8, 0.03).bar(Vector3(0, 0.02, 0.17), Vector3(x * 0.1, 0.42, 0.06), 0.19, Color("e8a898"), 0, 0, 8, 0.02).done()))
			ears[-1].position = Vector3(x * 0.56, 0.58, 0)
			nut.add_child(ears[-1])
		for k in 3:
			var y := Kit.Mesher.new()
			for x: float in [-1.0, 1.0]:
				var at_ := Vector3(x * 0.38, 0.16, 0.64)
				if k == 2: y.ball(at_, Vector3(0.25, 0.25, 0.12), Color("b8e84a"), 0, 0.3).ball(at_ + Vector3(0, 0, 0.09), Vector3(0.08, 0.21, 0.06), Color("101010"))
				elif k == 1: y.ball(at_, Vector3(0.23, 0.1, 0.11), Color("b8e84a"), 0, 0.3).ball(at_ + Vector3(0, -0.01, 0.08), Vector3(0.06, 0.08, 0.05), Color("101010")).bar(at_ + Vector3(-0.24, 0.09, 0.05), at_ + Vector3(0.24, 0.09, 0.05), 0.035, Color("4a2a14"), 0, 0, 5)
				else: for j in 6: y.bar(at_ + Vector3(-0.21 + j * 0.07, -0.02 - sin(j / 6.0 * PI) * 0.11, 0.07), at_ + Vector3(-0.14 + j * 0.07, -0.02 - sin((j + 1) / 6.0 * PI) * 0.11, 0.07), 0.032, Color("4a2a14"), 0, 0, 5)
			eyes.append(Kit.show(y.done()))
			nut.add_child(eyes[-1])

	func _draw() -> void:
		frame("THE BEAST", "Hold %s to walk. Let GO when the ear goes up." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if room == null: _room()
		var c := r.position + Vector2(470, 290)
		var fur := Color("c87a3a")
		var br := sin(t * 1.7) * 6.0 if state == 0 else 0.0
		var head := c + Vector2(-118, -62 - (16.0 if state == 2 else 5.0 if state == 1 else 0.0) + br * 0.3)
		middle_.scale = Vector3(1.0 + br * 0.004, 1.0 + br * 0.008, 1.0)
		nut.position = room.over(head.x - r.position.x, head.y - r.position.y, 318) + Vector3(0, Scenery.HIGH, 0)
		for k in 2:
			ears[k].scale.y = 1.35 if state > 0 else 1.0
			ears[k].rotation.z = sin(t * 40.0) * 0.12 if state == 1 and k == 1 else 0.0
		for k in 3: eyes[k].visible = k == state
		tail.rotation.y = sin(t * 1.3) * 0.05
		room.again()
		room.show(self, r.position)
		if state == 0 and hit <= 0.0:
			for i in 3: text(head + Vector2(-88 - i * 24, -70 - i * 28 + sin(t * 2.0 + i) * 4), "Z", 24 + i * 10, Color("f4e8d8", 0.8), Kit.bold)
		var x := r.position.x + 124 + at * 620.0
		var y := r.position.y + 382
		if hit > 0.0: # a paw
			draw_line(c + Vector2(-60, -10), Vector2(x + 30, y - 34), fur, 54); draw_circle(Vector2(x + 30, y - 34), 36, fur.lightened(0.35))
		# the hat, on forty feet
		for i in 8:
			var f := sin(walk + i * 0.9) * 6.0 if went and hit <= 0.0 else 0.0
			draw_rect(Rect2(x - 84 + i * 15, y - 4 + minf(0.0, f), 10, 15), [Color("e8e4d8"), Color("c84a4a"), Color("4a7ac8"), Color("e8b83a")][i % 4])
		draw_set_transform(Vector2(x - 30, y - 8), 0, Vector2(1, 0.24)); draw_circle(Vector2.ZERO, 74, Color("1c1a20")); draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(x - 72, y - 58, 84, 48), Color("26242c")); draw_rect(Rect2(x - 72, y - 24, 84, 12), Color("8a2f36"))
		draw_set_transform(Vector2(x - 30, y - 58), 0, Vector2(1, 0.3)); draw_circle(Vector2.ZERO, 42, Color("302e36")); draw_set_transform(Vector2.ZERO)
		# and the man in front
		var px := x + 62
		Dolls.draw(self, Dolls.him_in({"hat": ""}), Vector2(px, y + 9), 0.42, {"face": 1.0, "walk": 1.4 if went else 0.0})
		bar(r.position + Vector2(20, 16), 800, at, UI.GREEN)
		draw_rect(Rect2(r.position + Vector2(130, 40), Vector2(580, 34)), Color(0, 0, 0, 0.7))
		middle(r.position + Vector2(420, 64), line, 22, Color("ff7a6a") if state == 2 or hit > 0.0 else UI.AMBER if state == 1 else UI.TEXT)


class Fitting extends Mini:
	## Hold to stretch. Let go when it fits. She's got eight eyes on you.
	const JOBS := [["The BRIM first. Wide as a dinner plate. A small one.", 0.5, 0.085, 0.42], ["Now the crown. For the brain. Such as it is.", 0.68, 0.065, 0.55], ["And the band. This is the bit that says: I'm somebody.", 0.8, 0.045, 0.7]]
	const SMALL := ["That's a hat for an egg, darling.", "It's a thimble with ambition.", "That'd fit a very confident grape."]
	const BIG := ["That's a tent. I could rent that out.", "Now it's a lampshade. Hello, lampshade.", "You could keep a dog in that."]
	var job := 0
	var pull := 0.0
	var held := false
	var wait := 0.0
	var fits := false
	var tries := 0
	var line := "Hold to stretch. Let go when it fits."
	var done_: Array = [0.0, 0.0, 0.0]

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func down() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended or t < 0.7: return
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				pull = 0.0
				held = false
				if fits:
					job += 1
					if job >= JOBS.size():
						job = 2
						wait = 99.0
						end(clampf(1.0 - tries * 0.1, 0.3, 1.0), 0.4)
			return
		var d := down()
		if d:
			if not held: Sound.play("creak", -8.0)
			held = true
			pull += dt * JOBS[job][3] * Settings.by(0.7, 1.0)
		elif held or pull > 0.02: judge()
		if pull >= 1.0: judge()

	func judge() -> void:
		if pull < 0.06:
			pull = 0.0
			held = false
			return
		var off: float = pull - JOBS[job][1]
		fits = absf(off) <= JOBS[job][2] * Settings.by(1.5, 1.0)
		wait = 1.7
		if fits:
			done_[job] = JOBS[job][1]
			line = ["Lovely. Hold still. I'm pinning. I'm pinning you a bit.", "Look at that. Room for two thoughts.", "Oh, that's a FACE under there. Who knew?"][job]
			Sound.play("good", -4.0)
		else:
			tries += 1
			line = (SMALL if off < 0.0 else BIG)[tries % 3]
			Sound.play("bonk", -5.0)

	var shop: Scenery

	func _shop() -> void:
		shop = Scenery.new(self, Vector2(840, 420), 420, {"dim": 0.5})
		shop.wall(Color("6a527c"), 12)
		for y in 2: # what she's made already, on what she's got for shelves
			for x: float in [110.0, 730.0]:
				var at_ := shop.wall_at(x, 176 + y * 130, 0.2)
				shop.m.box(at_, Vector3(2.4, 0.08, 0.4), Color("8a6a50"), 1)
				for i in 3: shop.m.cyl(at_ + Vector3(-0.75 + i * 0.75, 0.04, 0.02), 0.3, 0.29, 0.03, Color("3a3444")).cyl(at_ + Vector3(-0.75 + i * 0.75, 0.05, 0.02), 0.17, 0.15, 0.26 + 0.06 * ((i + y) % 2), Color("4a4256")).cyl(at_ + Vector3(-0.75 + i * 0.75, 0.07, 0.02), 0.175, 0.17, 0.07, [Color("a83a42"), Color("4a7a9a"), Color("c8a040")][(i + y) % 3])

	func _draw() -> void:
		frame("DEBORAH'S HATS", "Hold %s to pull. Let go when it reaches the pins." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if shop == null: _shop()
		shop.show(self, r.position)
		for i in 9: # a shop, made of web
			draw_line(r.position, r.position + Vector2(cos(i * 0.196) * 320, sin(i * 0.196) * 320), Color("e8e4f0", 0.22), 1.5)
			if i < 6: draw_arc(r.position, 45 + i * 48, 0, PI / 2, 14, Color("e8e4f0", 0.2), 1.5)
		var c := r.position + Vector2(420, 250)
		# the head
		Dolls.bust(self, Dolls.him_in({"hat": ""}), c + Vector2(0, 66), 66.0, {"lids": 1.0, "gaze": Vector2(clampf((pull - 0.5) * 0.4, -0.2, 0.2), -0.08), "gape": 0.5 if wait > 0.0 and not fits else 0.0, "clip": r})
		# the hat, as far as it's got
		var part := func(i: int) -> float: return (pull if i == job else done_[i]) if i <= job else 0.0
		var brim: float = 62 + (part.call(0) as float) * 130.0
		var crown: float = 40 + (part.call(1) as float) * 52.0
		var tall: float = 44 + (part.call(1) as float) * 58.0
		var shake := randf_range(-2, 2) if held and wait <= 0.0 else 0.0
		var h := c + Vector2(shake, 14)
		draw_set_transform(h, 0, Vector2(1, 0.2)); draw_circle(Vector2.ZERO, brim, Color("1c1a20")); draw_set_transform(Vector2.ZERO)
		draw_colored_polygon(PackedVector2Array([h + Vector2(-crown, 0), h + Vector2(crown, 0), h + Vector2(crown * 0.86, -tall), h + Vector2(crown * 0.2, -tall + 12), h + Vector2(-crown * 0.2, -tall + 12), h + Vector2(-crown * 0.86, -tall)]), Color("2c2a32"))
		draw_rect(Rect2(h + Vector2(-crown, -16 - (part.call(2) as float) * 12), Vector2(crown * 2, 12 + (part.call(2) as float) * 14)), Color("8a2f36"))
		# her hands, all eight
		for i in 8:
			var k := -1.0 if i < 4 else 1.0
			var a := r.position + Vector2(420 + k * 420, 60 + (i % 4) * 92)
			var b := h + Vector2(k * (brim * 0.96 - (i % 4) * 9), -10 + (i % 4) * 5)
			var m := (a + b) / 2 + Vector2(0, -62 + sin(t * 2.0 + i) * 5)
			draw_line(a, m, Color("4a3a5a"), 9); draw_line(m, b, Color("4a3a5a"), 6); draw_circle(b, 5, Color("8a7a9a"))
		# the tape measure
		var m0 := r.position + Vector2(120, 392)
		draw_rect(Rect2(m0 + Vector2(0, -24), Vector2(600, 28)), Color("e8c83a"))
		for i in 31: draw_line(m0 + Vector2(i * 20, -24), m0 + Vector2(i * 20, -24 + (15 if i % 5 == 0 else 8)), Color("3a2a10"), 2)
		var w: float = JOBS[job][2] * Settings.by(1.5, 1.0)
		draw_rect(Rect2(m0 + Vector2((JOBS[job][1] - w) * 600, -24), Vector2(w * 1200, 28)), Color("4ac87a", 0.75))
		draw_line(m0 + Vector2(minf(pull, 1.0) * 600, -36), m0 + Vector2(minf(pull, 1.0) * 600, 10), Color("c8322a"), 5)
		draw_rect(Rect2(r.position + Vector2(100, 14), Vector2(640, 62)), Color(0, 0, 0, 0.6))
		middle(r.position + Vector2(420, 38), JOBS[job][0], 21, Color("d8c0f0"))
		middle(r.position + Vector2(420, 66), line, 21, UI.GREEN if wait > 0.0 and fits else UI.TEXT)


class Sweep extends Mini:
	## It's four o'clock on a Thursday. Run.
	const LONG := 34.0
	const WHAT := ["domino", "die", "peg", "crumb"]
	var gone := 0.0
	var gap := 0.62 # how far behind the vacuum is
	var y := 0.0
	var vy := 0.0
	var things: Array = [] # [kind, x, hit]
	var next := 1.4
	var hits := 0
	var said := "RUN!"
	var said_t := 2.0
	var roar := 0.0
	var trip := 0.0
	var swallowed := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func pace() -> float:
		return (300.0 + gone * 5.0) * Settings.by(0.78, 1.0)

	func say_(w: String) -> void:
		said = w
		said_t = 1.8

	func step(dt: float) -> void:
		said_t -= dt
		if ended or t < 0.6: return
		roar -= dt
		if roar <= 0.0:
			roar = 2.1
			Sound.play("vacuum", -10.0 + (1.0 - gap) * 8.0)
		if swallowed > 0.0:
			swallowed -= dt
			if swallowed <= 0.0:
				gap = 0.6
				things.clear()
				next = 1.0
				say_("She changed the bag. She threw us back.")
				Sound.play("pop")
			return
		gone += dt
		trip = maxf(0.0, trip - dt)
		gap = minf(0.75, gap + dt * 0.02)
		vy -= dt * (2300.0 if vy < 0.0 or not (Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) else 1350.0)
		y = maxf(0.0, y + vy * dt)
		if y <= 0.0 and vy < 0.0: vy = 0.0
		next -= dt
		if next <= 0.0 and gone < LONG - 2.5:
			things.append([WHAT.pick_random(), 900.0, false])
			next = randf_range(1.05, 1.9) * 300.0 / pace()
		for q: Array in things:
			q[1] -= dt * pace()
			if not q[2] and absf(q[1] - 420.0) < 26.0 and y < 40.0:
				q[2] = true
				hits += 1
				trip = 0.4
				gap -= 0.22
				Sound.play("bonk", -4.0)
				say_({"domino": "Double six! Right in the SHIN!", "die": "I rolled a one. I rolled a one with my face.", "peg": "Who left a peg there? ...Me. In 2009.", "crumb": "I tripped on my own tender."}[q[0]])
				if gap <= 0.06:
					swallowed = 1.6
					hits += 2
					say_("It's got US! It's all hair in here! It's all MINE!")
					Sound.play("whoosh")
					return
		things = things.filter(func(q: Array) -> bool: return q[1] > -60.0)
		if gone >= LONG:
			say_("She's stopped! She's found a DIME!")
			end(clampf(1.0 - hits * 0.08, 0.25, 1.0), 1.4)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or swallowed > 0.0: return
		if (Mini.pressed(e) or e.is_action_pressed("g_up")) and y <= 2.0:
			vy = 640.0
			Sound.play("whoosh", -14.0, 1.5)

	var under: Scenery
	var legs: Array[Node3D] = []

	func _under() -> void:
		under = Scenery.new(self, Vector2(840, 420), 284, {"dim": 0.62})
		under.wall(Color("6a5866"), 8).ground(Color("a87a54"))
		under.m.box(under.wall_at(420, 258, 0.04), Vector3(11.8, 0.6, 0.08), Color("7e6a78"))
		for i in 6: legs.append(under.put(Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0, 5, 0), 0.24 if i % 2 else 0.3, Color("8a6448") if i % 2 == 0 else Color("7a7a8a"), 0, 0, 10, 0.36).cyl(Vector3.ZERO, 0.36, 0.3, 0.12, Color("4a3a30")).done()), Vector3.ZERO))

	func _draw() -> void:
		frame("THURSDAY, FOUR O'CLOCK", "%s to jump. Hold it to jump further." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		var j := Vector2(randf_range(-2, 2), randf_range(-2, 2)) * (1.0 - gap)
		var run := gone * pace()
		if under == null: _under()
		for i in 6: # legs of things
			var x := fposmod(i * 230.0 - run * 0.35, 1380.0) - 200.0
			legs[i].position = under.floor_at(x + 23, 296) + Vector3(0, Scenery.HIGH, 0)
		under.again()
		under.show(self, r.position)
		for i in 11:
			var x := fposmod(i * 90.0 - run, 990.0) - 60.0
			if x > 8 and x < 836: draw_line(r.position + Vector2(x, 300), r.position + Vector2(maxf(0.0, x - 40), 420), Color("4a3422"), 4)
		var floor_ := r.position + Vector2(0, 372)
		for q: Array in things:
			var c := floor_ + Vector2(q[1], 0)
			if q[1] < 20 or q[1] > 812: continue
			match q[0]:
				"domino":
					draw_rect(Rect2(c + Vector2(-13, -48), Vector2(26, 48)), Color("f0ece0")); draw_line(c + Vector2(-11, -24), c + Vector2(11, -24), Color("20202a"), 2)
					for k in 6: draw_circle(c + Vector2(-6 + (k % 2) * 12, -42 + (k / 2) * 6), 2.4, Color("20202a"))
				"die":
					draw_colored_polygon(PackedVector2Array([c + Vector2(-24, -14), c + Vector2(0, -44), c + Vector2(24, -14), c + Vector2(12, 0), c + Vector2(-12, 0)]), Color("7a3ac8")); middle(c + Vector2(0, -12), "1", 20, Color.WHITE, Kit.bold)
				"peg":
					draw_line(c + Vector2(-26, -4), c + Vector2(24, -30), Color("d8b078"), 11); draw_line(c + Vector2(-26, -18), c + Vector2(24, -14), Color("c89a60"), 11); draw_circle(c + Vector2(0, -15), 6, Color("a8b0b8"))
				"crumb": draw_circle(c + Vector2(-8, -14), 18, Color("d8983a")); draw_circle(c + Vector2(10, -11), 15, Color("c8842e"))
		var me := floor_ + Vector2(420, -y)
		if swallowed <= 0.0:
			# the hat keeps up
			var hx := me.x - 104
			var hy := floor_.y - maxf(0.0, y - 14.0) * 0.8
			for i in 7: draw_rect(Rect2(hx - 46 + i * 14, hy - 12 + minf(0.0, sin(t * 22.0 + i) * 6), 9, 13), [Color("e8e4d8"), Color("c84a4a"), Color("4a7ac8"), Color("e8b83a")][i % 4])
			draw_set_transform(Vector2(hx, hy - 14), 0, Vector2(1, 0.24)); draw_circle(Vector2.ZERO, 64, Color("1c1a20")); draw_set_transform(Vector2.ZERO)
			draw_rect(Rect2(hx - 36, hy - 60, 72, 44), Color("26242c")); draw_rect(Rect2(hx - 36, hy - 28, 72, 11), Color("8a2f36"))
			var lean := -10.0 if trip > 0.0 else 6.0
			Dolls.draw(self, Dolls.him_in({"hat": ""}), me, 0.56, {"face": 1.0, "walk": 3.4 if y <= 0.0 else 0.0, "pose": "panic" if y > 0.0 or trip > 0.0 else "stand", "bend": Vector3(-0.3 if trip > 0.0 else 0.12, 0, 0)})
		# the vacuum
		var vx := r.position.x + 20 + (1.0 - gap) * 230.0 - 140.0
		var head := Vector2(maxf(vx, r.position.x), floor_.y - 96) + j
		var wide := vx + 190.0 - head.x
		if wide > 10.0:
			draw_rect(Rect2(head, Vector2(wide, 96)), Color("a83238")); draw_rect(Rect2(head + Vector2(0, 74), Vector2(wide, 24)), Color("1a1416"))
			draw_rect(Rect2(head + Vector2(wide - 34, 20), Vector2(22, 22)), Color("fff4c0")); draw_colored_polygon(PackedVector2Array([head + Vector2(wide - 12, 24), head + Vector2(wide + 150, 0), head + Vector2(wide + 150, 96), head + Vector2(wide - 12, 40)]), Color("fff4c0", 0.16))
			for i in 7:
				var q := fposmod(t * 1.8 + i * 0.143, 1.0)
				draw_circle(head + Vector2(wide + (1.0 - q) * 170.0, 88 - sin(i * 2.0) * 50.0 * (1.0 - q)), 4.0, Color("c8c0d0", q))
		bar(r.position + Vector2(20, 16), 800, gone / LONG, UI.GREEN)
		if said_t > 0.0:
			draw_rect(Rect2(r.position + Vector2(130, 44), Vector2(580, 36)), Color(0, 0, 0, 0.75))
			middle(r.position + Vector2(420, 69), said, 22, UI.AMBER)
