class_name Moon
extends RefCounted
## SPOILERS. The way home from Vleem: Glorna's saucer runs out of gas, and the Moon turns out to be a rest stop.
## Steps work as in story.gd.

const SPOTTED := ["MAN ON THE MOON. WE HAVE A MAN ON THE MOON. Somebody's going to write a SONG about this.", "Ohio just pointed at you. Back to the hut, please.", "You've been drawn, sir. By a child. With a hat. It's quite good.", "A dog in Belgium saw that. Again, please. Slower."]

var s: Story
var g: Game:
	get: return s.g
var phase := 0 # nobody looking, about to look, looking
var left := 4.0
var slip := 0.0
var lamp: OmniLight3D


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


func folk() -> void:
	if G.place == "moon":
		g.place.person("Zib", 10.2, 11.6, 60)
		if G.did("lostkey"):
			g.place.unlock("staffin")


## Somebody down there has a telescope. Move when nobody is looking.
func tick(dt: float) -> void:
	if G.place != "moon" or g.norb == null or g.norb.position.z < 34.0 or G.did("moon_off"):
		phase = 0
		g.hold = false
		g.ui.banner("", Color.WHITE)
		_glow(false)
		return
	if g.busy > 0:
		return
	s.tally_now()
	if s.let_by: # it's clouded over down there
		phase = 0
		g.hold = false
		_glow(false)
		g.ui.banner("CLOUDY OVER OHIO. NOBODY CAN SEE A THING.", UI.GREEN)
		return
	left -= dt
	if left <= 0.0:
		phase = (phase + 1) % 3
		left = [randf_range(3.6, 5.6) + (1.5 if Settings.easy else 0.0), 1.1, randf_range(1.7, 2.8)][phase]
		slip = 0.0
		Sound.play(["clue", "tick", "alert"][phase], -10.0)
	g.hold = phase > 0
	_glow(phase == 2)
	g.ui.banner(["NOBODY'S LOOKING", "SOMEBODY'S TURNING AROUND...", "EARTH IS LOOKING. BE A ROCK."][phase], [UI.GREEN, UI.AMBER, Color("ff6a5a")][phase])
	if phase == 2 and g.norb.speed > 0.2:
		slip += dt
		if slip > Settings.by(0.55, 0.32) + minf(s.tally * 0.08, 0.5): # kinder every time
			_spotted()


func _glow(on: bool) -> void:
	if on and (lamp == null or not is_instance_valid(lamp)):
		lamp = Kit.lamp(Vector3(0, 2.6, 0), Color("ff4a3a"), 2.6, 6.0)
		g.norb.add_child(lamp)
	elif not on and lamp != null:
		if is_instance_valid(lamp):
			lamp.queue_free()
		lamp = null


func _spotted() -> void:
	phase = 0
	left = 4.5
	slip = 0.0
	g.lock()
	_glow(false)
	g.ui.banner("", Color.WHITE)
	g.route = PackedVector3Array()
	Sound.play("alert")
	g.stage.shake = 0.3
	var n := int(G.looked.get("spotted", 0))
	G.looked["spotted"] = n + 1
	s.tally_now()
	s.tally += 1
	await say("Loudspeaker", SPOTTED[n % SPOTTED.size()])
	g.hush()
	await g.go("moon", "gate", 90.0)
	g.ui.fade(0.0, 0.4)
	g.loose()
	await _helped()


## The second time, how it's done. After five, a kindness.
func _helped() -> void:
	if s.tally == 2: g.ui.toast("Let go when it goes yellow", "That's somebody turning around. You've got a second to come to a stop. It's green for about four.", UI.AMBER)
	elif s.tally >= Story.LET_BY and (s.tally - Story.LET_BY) % 3 == 0:
		g.lock()
		await say("Loudspeaker", "That's %d times, sir. We could ask for some clouds. We don't like to make a fuss." % s.tally)
		s.right = 1 if g.robot else -1
		var i := await g.ask(["Once more. I've nearly got it.", "Some clouds would be lovely."])
		s.right = -1
		g.hush()
		g.loose()
		if i == 1: s.let_him_by()


func steps() -> Array:
	return [
	{"id": "moonpark", "no_cases": true, "place": "moon", "spot": "parking", "turn": 45.0, "hour": 12.0, "title": ["A QUARTER OF A MILLION MILES SHORT OF HOME", "The Moon"], "goal": "Ask about gas", "sub": "There's a rest stop. On the MOON.", "at": "@Kevin", "need": ["fuel_ask"], "wears": {"hat": "fishbowl"},
		"cast": folk,
		"run": func() -> void:
			G.looks["hat"] = "fishbowl"
			g.dress("hat", "fishbowl")
			g.lock()
			g.cam(Vector3(10.6, 0, 11.4), 9.0)
			g.ui.fade(0.0, 1.0)
			await g.wait(0.8)
			await say("Zib", "And... parked. Did you see that? I PARKED.")
			await say("Norb", "You hit the Moon, Zib.")
			await say("Zib", "Gently.")
			await say("Norb", "Why have I got a fishbowl on my head?")
			await say("Zib", "There's no air. It's Mother's best bowl. The fish is in a mug. He's furious.")
			await say("Norb", "Why have we stopped?")
			await say("Zib", "We're out of gas. She never fills it up. She says it's the next person's problem.")
			await say("Norb", "We've got until DAWN, and we're out of gas. On the MOON.")
			await say("Zib", "It's all right. There's a gas station.")
			await say("Norb", "...There's a what?")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": {"@Kevin": func() -> void:
			g.lock()
			await say("Kevin", "Welcome to Moonway. Last stop before humans. Would you like a tiny moon?")
			await say("Norb", "You're a PERSON.")
			await say("Kevin", "Used to be. Now I'm in customer service.")
			var i := await g.ask(["\"How long have you BEEN here?\"", "\"Is any of this REAL?\"", "\"Yes. I would like a tiny moon.\""])
			await say("Kevin", ["Since 1972. I was the spare. There's always a spare. I went to the restroom, and they left.", "The landing was real. The MOON'S a bit of a cheat. Front half's plywood.", "Nine dollars. Everybody says yes. Then they pat their pockets. It's a spacesuit. There's no POCKETS."][i])
			await say("Norb", "They left you here?")
			await say("Kevin", "They had a parade to get to.")
			await say("Norb", "Kevin, I need gas. I've got to save a town by sunrise.")
			await say("Kevin", "Pump's locked. And the key's lost.")
			await say("Norb", "So it's gone.")
			await say("Kevin", "No, no. It's LOST. It's next door. Everything that's lost is next door.")
			g.hush()
			g.loose()
			s.done("fuel_ask")}},

	{"id": "moonlost", "no_cases": true, "place": "moon", "back": "pumps", "goal": "Find the pump key", "sub": "Lost Property. The big building past the pumps.", "at": "sockpile", "need": ["lostkey"], "cast": folk, "verbs": {"sockpile": "Climb Mount Sock"},
		"on": {"sockpile": func() -> void:
			await g.talk([["Norb", "Mount Sock. Every sock that ever went into a dryer and never came out."], ["Norb", "They told me I was careless, Mother. I wasn't CARELESS. I was being HARVESTED."], ["Norb", "There's something shiny at the bottom. I'll have to go through them. In PAIRS."]])
			await g.play(Mini2.Pairs.new({"title": "MOUNT SOCK", "hint": "%s turns a sock over. Find the two that match. Tries: %d", "back": "SOCK", "things": ["Gym sock", "Mystery sock", "Dad sock", "Toe sock", "Lucky sock", "Damp sock"], "tints": ["e8e4d8", "8affc8", "a8906a", "e86a8a", "e8c040", "7aa0c8"]}))
			g.give("pumpkey")
			await g.talk([["Norb", "Got it. The pump key. And both of my LUCKY socks. I haven't seen the left one since prom."], ["Norb", "...I didn't go to prom. The sock went."]])
			s.done("lostkey"),
		"npcrate": func() -> void: g.bark("\"HOLD FOR N.P.\" Not now, Norbert. One conspiracy at a time.")}},

	{"id": "moonfuel", "no_cases": true, "place": "moon", "back": "lost", "goal": "Fill her up", "sub": "Pump one, in front of the shop.", "at": "moonpump", "need": ["fueled"], "takes": ["pumpkey"], "cast": folk, "verbs": {"moonpump": "Pump gas"},
		"on": {"moonpump": func() -> void:
			await g.talk([["Norb", "\"SWAMP GAS, UNLEADED.\" It's swamp gas. The ships run on SWAMP GAS."], ["Norb", ["So when Dale wrote \"swamp gas\"... I'm not telling him. He'd be unbearable.", "Swamp gas. The BLANK one, on Dale's chart. ...I'm not telling him. He'd be unbearable."][int(G.choices.get("gas", 0) == 2)]], ["Norb", "Nineteen dollars and eighty nine cents. That's all we've got. Exactly that. Steady, Norbert."]])
			var paid := await g.play(Mini2.Gauge.new())
			await g.talk([["Norb", "To the PENNY. On the MOON. And there's nobody here to see it."]] if paid > 0.9 else [["Norb", "That's not nineteen eighty nine. That's NEAR nineteen eighty nine. I'll have to wash some dishes. Do they have DISHES?"]])
			g.lock()
			var k: Person = g.place.person("Kevin", 41.0, 19.0, 200, "stand")
			await g.walk(k, Vector3(40.0, 0, 20.4), 2.4, 200)
			await say("Kevin", "That's Glorna's car. Her and her friend take it for a spin, some Thursdays. The friend leaves me a casserole on the counter.")
			await say("Norb", "...In CURLERS?")
			s.score("mom")
			await say("Kevin", "Hang on. The BEARD. You're NORBERT. She tells me about you the whole time I'm counting her change.")
			await say("Kevin", "She says you'd love it up here. She says you'd love it, and you'd never come.")
			g.hush()
			await g.wait(0.9)
			await say("Norb", "...Well. I'm HERE.")
			await say("Kevin", "Put your money away. She's paid up till 2040.")
			await say("Norb", "...In TUNA.")
			await say("Kevin", "That'll get you there. But you can't take off like this. They'll SEE you.")
			await say("Norb", "Who will?")
			await say("Kevin", "Everybody. It's a full moon. The whole planet's looking right at it.")
			await say("Kevin", ["It IS night. That's what's wrong with it.", "It's a good hat. It'd need to be about two thousand miles across.", "We tried that in '78. People wrote IN."][await g.ask(["\"Then we'll go at NIGHT.\"", "\"We'll hide it. I've got a HAT.\"", "\"We'll dress the car up as a COW.\""])])
			await say("Norb", "Then what do YOU do?")
			await say("Kevin", "What I do every month. Turn it off.")
			await say("Norb", "...Turn what off?")
			await say("Kevin", "The switch is around the front. Staff door's in the ridge. And when the red light's on, don't move. You're a rock.")
			await say("Norb", "Sir. I've been a rock my whole life.")
			g.place.unlock("staffin")
			g.hush()
			g.loose()
			s.done("fueled")}},

	{"id": "moonswitch", "no_cases": true, "place": "moon", "back": "pumps", "goal": "Turn off the Moon", "sub": "Through the staff hut, then east. If Earth looks, stand still.", "at": "bigswitch", "need": ["moon_off"], "cast": folk, "tick": tick, "verbs": {"bigswitch": "Turn off the Moon"},
		"arrive": func(_p: String) -> void: pass,
		"on": {"bigswitch": func() -> void:
			g.lock()
			g.hold = false
			g.ui.banner("", Color.WHITE)
			_glow(false)
			g.cam(Vector3(74.0, 0, 47.0), 8.5)
			await say("Norb", "\"FULL. HALF. CRESCENT. OFF.\"")
			await say("Norb", "Werewolves. Tides. POETRY. All of it. It's been a man called Kevin.")
			await say("Norb", "Sorry, everybody.")
			g.hush()
			Sound.play("slam")
			G.flags["moon_off"] = true
			g.stage.shake = 0.4
			g.stage.relight()
			await g.wait(1.3)
			await say("Loudspeaker", "The Moon is now closed. Please make your way to a different moon.")
			await say("Norb", "Somewhere, right now, a werewolf's standing in a field with no pants on, feeling very stupid.")
			g.hush()
			g.cam_back()
			g.loose()
			s._check()}},

	{"id": "moonhome", "no_cases": true, "wears": {"hat": "fedora"}, "place": "moon", "back": "switch", "goal": "Get back to Zib", "sub": "In the parking lot. It's dark now. Nobody can see me run.", "at": "@Zib", "need": ["moon_left"], "verbs": {"@Zib": "Take off"},
		"cast": func() -> void:
			folk()
			if G.place == "moon":
				g.place.person("Kevin", 7.9, 13.2, 100, "stand"),
		"on": {"@Zib": func() -> void:
			g.lock()
			g.cam(Vector3(10.4, 0, 12.0), 8.0)
			var shine := Kit.lamp(Vector3(10.6, 2.6, 13.4), Color("a8c8ff"), 2.4, 8.0) # the Earth, over his shoulder
			g.place.add_child(shine)
			await g.walk(g.norb, Vector3(9.4, 0, 12.7), 2.0, 60)
			await say("Zib", "You turned off the MOON.")
			await say("Norb", "I've had a busy week.")
			await say("Norb", "Kevin. There's a seat. You could come home.")
			await say("Kevin", "Is it still Monday down there?")
			await say("Norb", "One day out of seven.")
			await say("Kevin", "...I'll stay. Thursdays, up here. Every day.")
			await say("Kevin", "You can see your town from the front desk. There's one light on, all night long.")
			await say("Norb", "...That's ME.")
			await say("Kevin", "And there's somebody with both arms up. Every night, at nine. I think it's a scarecrow. I wave back, in case.")
			await say("Kevin", ["On a THURSDAY?", "Tell them the view's good. Tell them somebody's got the lights.", "Huh. That's the first one of those since 1972. It's a good one."][await g.ask(["\"Won't you get lonely?\"", "\"What do I tell them down there?\"", "(Shake his hand.)"])])
			await say("Kevin", "But take this. It's a postcard, for my mom. I've been meaning to send it since 1972.")
			await say("Norb", "What does it say?")
			await say("Kevin", "\"Running late.\"")
			g.hush()
			g.give("postcard")
			await g.wait(0.6)
			await say("Zib", "Seat belts. I don't know how to land.")
			await say("Norb", "You said you'd READ about it!")
			await say("Zib", "I haven't gotten to that chapter.")
			g.hush()
			await g.ui.fade(1.0, 0.6)
			shine.queue_free()
			G.looks["hat"] = "fedora"
			G.flags["moon_off"] = false
			g.loose()
			s.done("moon_left")}},
	]
