class_name Heist
extends RefCounted
## SPOILERS. The Fedora Job: one museum, one hat, one night, and a crew who keep trying to tell him something.
## It runs from the case "The Fedora Job" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd.

const CREW := {"Ms. Quill": [7.4, 5.4, 300], "Gus": [6.8, 7.0, 330], "Dot": [4.2, 6.6, 30]}
const BEAMS := [[26.2, 1.0, 1.0], [23.9, 1.3, 1.4], [21.6, 1.5, 1.15], [19.4, 1.3, 1.9], [17.4, 0.9, 1.5]] # where, how far each way, how fast

var s: Story
var g: Game:
	get: return s.g
var t := 0.0
var hurt := 0.0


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


func _clear() -> void:
	for n: String in g.place.folk.keys(): g.place.drop(n)


# ================================================================ the plan

func _brief() -> void:
	if G.place != "basement": return
	_clear()
	var p := g.place
	if not p.things.has("fj_model"):
		p.put("fj_model", 5.4, 4.7, 0, {}, Places.u("fj_model", "The plan", "", {"reach": 1.9}))
		p.put("fj_easel", 7.2, 3.5, -30, {}, Places.u("fj_easel", "A drawing", "It's to SCALE. It's not a scale anybody else USES.", {"reach": 1.4}))
		p._mark_paths()
	for who: String in CREW: _put(who, CREW[who][0], CREW[who][1], CREW[who][2])
	if CREW.keys().all(func(q: String) -> bool: return G.did("fj_met_" + q)): _all_in() # he's come back to it


func _hired(who: String, lines: Array) -> void:
	await talk(lines)
	if G.did("fj_met_" + who): return
	G.flags["fj_met_" + who] = true
	Sound.play("item", -5.0)
	for q: String in CREW:
		if not G.did("fj_met_" + q): return
	_all_in()
	g.ui.goal(s.now.goal, s.now.sub)


func _all_in() -> void:
	s.now["goal"] = "Go over the plan"
	s.now["sub"] = "It's got nine steps. Six of them are ME."


# ================================================================ the museum

func folk() -> void:
	if G.place != "museum": return
	_clear()
	var id: String = s.now.id
	var p := g.place
	_put("Late Visitor", 54.4, 21.2, 270, "sit")
	if id == "fj_lawn":
		_put("Dot", 24.4, 36.2, 180, "arms")
	_put("Gus", 33.6, 34.4, 200)
	if G.did("fj_keyed"): p.unlock("fj_d5")
	if id in ["fj_vault", "fj_label"]:
		p.unlock("fj_d5")
		p.unlock("fj_d6")
	if id == "fj_vault" and G.did("fj_open"): _opened()


## The vault's open, and it still is when he comes back to it.
func _opened() -> void:
	if g.place.things.has("fj_safe"): g.place.remove("fj_safe")
	s.now["goal"] = "Take the First Fedora"
	s.now["sub"] = "It's on a pressure pad. I'll have to swap it for something that weighs the SAME."


func _watch() -> void:
	g.guard("Night Guard Phil", "Night Guard Phil", [Vector3(28.0, 0, 27.4), Vector3(39.4, 0, 27.4), Vector3(39.4, 0, 20.6), Vector3(28.0, 0, 20.6)], {"speed": 1.5})
	if not G.did("fj_keyed"): g.guard("Night Guard Bill", "Night Guard Bill", [Vector3(13.0, 0, 12.0), Vector3(20.0, 0, 9.6), Vector3(27.4, 0, 12.6), Vector3(20.0, 0, 15.6)], {"speed": 1.4})


func _caught() -> void:
	var lines := [["Night Guard Phil", "Evening, sir! Did you want a map?"], ["Night Guard Bill", "The bathrooms are on your left. You don't have to CRAWL."], ["Night Guard Phil", "Sir, there's no running. ...There's no rolling, either."], ["Night Guard Bill", "We do an audio tour. It's a dollar. It's me."]]
	var n := int(G.looked.get("caught", 0))
	G.looked["caught"] = n + 1
	await say(lines[n % 4][0], lines[n % 4][1])
	g.hush()
	await g.go(G.place, "rope", 180.0)
	g.ui.fade(0.0, 0.4)


func steps() -> Array:
	return [
	{"id": "fj_crew", "aside": true, "no_cases": true, "place": "basement", "spot": "room", "turn": 0.0, "hour": 21.0, "title": ["THE COMMAND CENTER, 9 PM.", "The Fedora Job"], "goal": "Put a crew together", "sub": "I need a brain, a driver, and somebody LARGE.", "at": func() -> String:
			for q: String in CREW:
				if not G.did("fj_met_" + q): return "@" + q
			return "fj_model",
		"need": ["fj_planned"],
		"cast": _brief,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			await say("Norb", "You're all wondering why I've brought you here.")
			await say("Dot", "You said there'd be pizza.")
			await say("Norb", "The Pudding County Museum. Behind these walls, for one night only: the First Fedora. The FIRST one. The one all the others came from.")
			await say("Norb", "They've had it for forty years. In a CRATE. And nobody's allowed to read the label. Why? What does it SAY?")
			await say("Norb", "We go in tonight. We read the label. We get out. Nobody gets hurt, unless it's Brad.")
			await say("Ms. Quill", "Mr. Plunkett, there's something you ought to know about the...")
			await say("Norb", "LATER.")
			g.hush()
			g.loose(),
		"on": {
			"@Ms. Quill": func() -> void: await _hired("Ms. Quill", [["Norb", "You're the BRAIN. I need blueprints. Guard rotations. Every way in and out."], ["Ms. Quill", "I've got the leaflet."], ["Norb", "Where did you get that?"], ["Ms. Quill", "The front desk. It's got a map on it. There's a word search."], ["Norb", "She's ALREADY been inside. She's TERRIFYING."]]),
			"@Dot": func() -> void: await _hired("Dot", [["Norb", "You're the wheels. You keep the engine running. When I come out, we GO."], ["Dot", "I'm not leaving it running. That's four dollars an hour."], ["Norb", "What do you drive?"], ["Dot", "A tow truck."], ["Norb", "How fast does it go?"], ["Dot", "Depends what's on the back."]]),
			"@Gus": func() -> void: await _hired("Gus", [["Norb", "Gus. You're the MUSCLE."], ["Gus", "I've got a bad shoulder."], ["Norb", "Then you're the DISTRACTION."], ["Gus", "I could bring a cow."], ["Norb", "..."], ["Norb", "What would the cow DO?"], ["Gus", "Same as she always does."], ["Norb", "It's PERFECT. They'll never see it coming. It'll be right THERE."]]),
			"fj_model": func() -> void:
				if G.did("fj_planned"): return
				for q: String in CREW:
					if not G.did("fj_met_" + q):
						g.bark("Not until everybody's got a JOB. There's a chart.")
						return
				await talk([["Norb", "This cereal box is the museum. This pepper shaker's a guard. This is me. I'm the good pepper shaker."], ["Norb", "I go up the wall. In through the skylight. Down a rope. Past the guards, past the lasers, into the vault. Two minutes."],
					["Gus", "What's the fork?"], ["Norb", "That's just a fork. I had LUNCH."], ["Ms. Quill", "Mr. Plunkett. About the front door..."], ["Norb", "It's got a CAMERA on it. Nobody goes near the front door."],
					[func() -> void:
						var m := _put("Mom", 9.0, 6.8, 270)
						Sound.play("steps")
						await g.wait(0.6)
						g.face(g.norb, m)],
					["Mom", "I made some sandwiches, for the burglary."], ["Norb", "MOTHER! Who TOLD you?"], ["Mom", "You've been shouting, hon. Is this the museum? Only I've got a..."], ["Norb", "We don't have TIME, Mother. Are those the ones with the crusts off?"], ["Mom", "...They are."], ["Norb", "We're bringing the sandwiches."]])
				s.done("fj_planned")},
		"after": func() -> void:
			await g.ui.fade(1.0, 0.4)
			for id: String in ["fj_model", "fj_easel"]:
				if g.place.things.has(id): g.place.remove(id)},

	{"id": "fj_lawn", "aside": true, "no_cases": true, "place": "museum", "spot": "lawn", "turn": 200.0, "hour": 23.3, "title": ["PUDDING COUNTY MUSEUM", "11:20 PM. Not A Soul."], "goal": "Get in", "sub": "There's a ladder around the side. NOT the front door.", "at": "fj_ladder", "need": ["fj_in"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(0.9)
			await say("Norb", "There she is. The toughest building in the county. Nobody's ever broken in. Nobody's ever even TRIED.")
			await say("Dot", "I've parked.")
			await say("Norb", "Where?")
			await say("Dot", "In the parking lot. There's a parking lot.")
			g.hush()
			g.loose(),
		"on": {
			"@Dot": func() -> void: await talk([["Dot", "You've got till midnight. Then I'm going to bed."], ["Norb", "What happens at midnight?"], ["Dot", "I go to bed."]]),
			"@Gus": func() -> void: await talk([["Gus", "She's in position."], ["Norb", "She's eating the lawn."], ["Gus", "That's the position."]]),
			"fj_front": func() -> void: await talk([["Norb", "The front door. There's a sign on it. \"WELCOME.\" ...That's a THREAT."], ["Norb", "And there's a light on. Somebody's left it on to make it look like somebody's IN. That's what WE do."]]),
			"fj_cow": func() -> void: await talk([[null, "moo"], ["Norb", "She's a PROFESSIONAL."]]),
			"fj_ladder": func() -> void:
				await talk([["Norb", "Up the wall. Over the roof. Down through the skylight. Like a CAT."], ["Norb", "...Like a big cat. That's had a sandwich."]])
				g.lock()
				await g.ui.fade(1.0, 0.5)
				g.loose()
				await g.play(Rope.new())
				s.done("fj_in")}},

	{"id": "fj_halls", "aside": true, "no_cases": true, "place": "museum", "spot": "rope", "turn": 0.0, "goal": "Find the key to the East Corridor", "sub": "", "at": "fj_key", "need": ["fj_keyed"],
		"cast": func() -> void:
			folk()
			_watch(),
		"caught": _caught,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.6)
			await g.wait(0.6)
			await say("Norb", "I'm in. The leaflet says there's an office, behind the Hall of Hats. That's where they keep the keys.")
			g.hush()
			g.loose()
			s.now["sub"] = "It's in the guards' office, past the Hall of Hats. Stay out of the yellow. {sneak} to sneak.",
		"on": {"@Late Visitor": _visitor, "fj_key": func() -> void:
				await talk([["Norb", "The key. On a hook. Under a sign that says \"KEY\". They're not even PRETENDING."], ["Norb", "And there's a log book. \"11:30. Man on roof. Said hello. No reply. Put kettle on.\""], ["Norb", "...Who ELSE is robbing this place TONIGHT?"]])
				Sound.play("key")
				g.place.unlock("fj_d5")
				s.done("fj_keyed")}},

	{"id": "fj_beams", "aside": true, "no_cases": true, "place": "museum", "back": "office", "goal": "Get past the lasers", "sub": "The East Corridor. Five beams. They MOVE, and they take turns BLINKING. I've trained for this, with a mop.", "at": func() -> String: return "fj_d6x", "need": ["fj_past"],
		"cast": func() -> void:
			folk()
			_watch(),
		"caught": _caught,
		"tick": _beams,
		"on": {"@Late Visitor": _visitor, "fj_d6x": func() -> void:
				await talk([["Norb", "I did it. I'm through. I went through five LASERS. And I only touched... most of them."], ["Norb", "There's a plaque. \"TRIP HAZARD, 1974. RED WOOL, ON A MOTOR. A GIFT FROM THE KNITTING CIRCLE.\""], ["Norb", "..."], ["Norb", "It could have been LASERS."]])
				g.place.unlock("fj_d6")
				s.done("fj_past")}},

	{"id": "fj_vault", "aside": true, "no_cases": true, "place": "museum", "back": "beams", "goal": "Open the vault", "sub": "It's a three number lock. There are a million combinations. I'm going to LISTEN to it.", "at": func() -> String: return "fj_first" if G.did("fj_open") else "fj_safe", "need": ["fj_swapped"], "tick": _beams,
		"cast": folk,
		"on": {"fj_safe": func() -> void:
				if not G.did("fj_open"):
					await g.play(Safe.new())
					G.flags["fj_open"] = true
					Sound.play("clunk")
					await talk([["Norb", "One. Two. Three."], ["Norb", "The combination's ONE, TWO, THREE. That's so stupid, nobody would ever... that's GENIUS."]])
					Sound.play("creak")
					_opened()
					g.ui.goal(s.now.goal, s.now.sub),
			"fj_first": func() -> void:
				if not G.did("fj_open"):
					g.bark("I can FEEL it, through the door. First I've got to get the vault open.")
					return
				await talk([["Norb", "There it is. The First Fedora. It's... it's so SMALL."], ["Norb", "If I lift it, the pad goes off. It needs something the same weight. It needs... six chicken tenders."], ["Norb", "I've got six chicken tenders. I've ALWAYS got six chicken tenders."]])
				await g.play(Mini.Timing.new({"title": "THE SWAP", "yes": "NOT A WHISPER.", "no": "IT WOBBLED.", "rounds": [["Weigh the tenders in your hand. Feel the crumb.", 0.22, 0.9], ["Slide them in. Slide the hat out. Breathe.", 0.16, 1.1], ["Now let GO of the tenders. You've got to let GO.", 0.12, 1.35]]}))
				await talk([["Norb", "..."], ["Norb", "Nothing. No alarm. Goodbye, tenders. You were the best of us."], ["Norb", "Now. The LABEL. Forty years of secrets. It's inside the band. It says..."]])
				s.done("fj_swapped")}},

	{"id": "fj_label", "aside": true, "no_cases": true, "place": "museum", "back": "vault", "goal": "Read the label", "sub": "", "at": "@Ms. Toque", "need": ["fj_read"],
		"cast": folk,
		"run": _label,
		"on": {},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot:
				await g.ui.title("THE PERFECT CRIME", "Admission Was Free.", 2.8)
			_clear()
			g.loose()
			s.come_back()}]


func _visitor() -> void:
	await talk([["Late Visitor", "The scones are very good."], ["Norb", "Who ARE you? How did you get in?"], ["Late Visitor", "Through the door?"], ["Norb", "..."], ["Norb", "There's ANOTHER crew. And they've stopped for SCONES. They're so much better than us."]])


## Five red lines, going up and down a corridor. He's quick, for his shape.
func _beams(dt: float) -> void:
	if g.place.key != "museum": return
	t += dt
	hurt = maxf(0.0, hurt - dt)
	for i in 5:
		if not g.place.things.has("fj_beam%d" % i): continue
		var z: float = BEAMS[i][0] + sin(t * BEAMS[i][2]) * BEAMS[i][1]
		var n: Node3D = g.place.things["fj_beam%d" % i]["node"]
		n.position.z = z
		if g.place.things.has("fj_posts%d" % i): g.place.things["fj_posts%d" % i]["node"].position.z = z
		var left := beam_off(i) # nobody can walk through one that's on, so each one goes out in turn
		n.visible = left <= 0.0 or (left < 0.35 and fmod(left, 0.14) > 0.07)
		var me := g.norb.position
		if hurt <= 0.0 and left <= 0.0 and me.x > 42.2 and me.x < 47.8 and absf(me.z - z) < 0.3 and not G.did("fj_past") and not g.robot:
			hurt = 1.6
			Sound.play("beepbeep")
			g.stage.shake = 0.25
			g.norb.position = g.place.nearest_free(Vector3(43.8, 0, 28.6))
			g.bark(Fresh.of(["It GOT me! ...It tickled.", "Right in the KNEE.", "That's not a burn. That's FLUFF. Is that FLUFF?", "Again. From the top. Like the MOP.", "My shin's been VAPORIZED. ...No. It's there."]))


## How long this beam stays out, or 0 while it's on. The gaps run up the corridor at a walk.
func beam_off(i: int) -> float:
	return maxf(0.0, Settings.by(2.4, 1.9) - fposmod(t - i, 4.0))


func _label() -> void:
	g.lock()
	await g.wait(0.4)
	await say("Norb", "\"FEDORA. NEW YORK, 1889. Named after a play. The star wore one on the stage, and everybody wanted it. Her name was...\"")
	await say("Norb", "...HER name?")
	Sound.play("clunk")
	g.set_hour(23.9)
	g.place.things["fj_lights"]["node"].show()
	var c := _put("Ms. Toque", 51.4, 11.4, 90)
	_put("Night Guard Phil", 50.2, 8.6, 70)
	_put("Night Guard Bill", 48.6, 11.8, 90)
	await g.wait(0.5)
	g.face(g.norb, c)
	await say("Ms. Toque", "Princess Fedora. It was a ladies' hat, for thirty years. The men copied it.")
	await say("Norb", "It's a TRAP!")
	await say("Ms. Toque", "It's a museum, dear. We're open till midnight. It's Late Night Thursday.")
	await say("Norb", "...What about the guards?")
	await say("Night Guard Phil", "We've been trying to give you a map.")
	await say("Night Guard Bill", "You were doing so well with the crawling. We didn't like to say.")
	await say("Norb", "The First Fedora was for a LADY.")
	await say("Ms. Toque", "All of them were. Is that a problem?")
	await g.wait(0.9)
	await say("Norb", "...")
	await say("Norb", "She had TASTE.")
	await say("Ms. Toque", "Yes. I think so too.")
	await say("Ms. Toque", "Yours is a trilby, of course.")
	await say("Norb", "I KNOW it's a trilby. The brim's NARROW.")
	await say("Ms. Toque", "That's from a play too. She was called Trilby. She couldn't sing a note, unless she was hypnotized.")
	await say("Norb", "My hat's named after a woman who could only sing in a TRANCE?")
	await say("Ms. Toque", "I'm afraid so.")
	await say("Norb", "That's the most ME thing I've ever HEARD.")
	var m := _put("Mom", 47.0, 10.4, 90)
	Sound.play("door")
	await g.wait(0.4)
	await say("Mom", "There you are! I brought your jacket.")
	await say("Norb", "How did you get IN here? Did you come through the SKYLIGHT?")
	await say("Mom", "I've got a key, hon. I do Tuesdays. I was TRYING to tell you.")
	await say("Norb", "...")
	g.face(m, g.norb)
	await say("Ms. Toque", "Forty years that hat's been here. Nobody's ever wanted to read the label. You came in through the ROOF for it.")
	await say("Ms. Toque", "Would you like to try it on?")
	await g.wait(0.6)
	await say("Norb", "...Me?")
	await say("Night Guard Bill", "We won't look.")
	g.hush()
	await g.ui.fade(1.0, 0.7)
	g.place.things["fj_first"]["node"].get_node("Hat").hide()
	g.norb.wear(Game.norb_look().merged({"hat": "firstfedora"}, true))
	g.norb.turn(PI * 0.25, true)
	g.norb.pose = "hips"
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.7)
	await say("Norb", "...How do I look?")
	await say("Mom", "Like a princess, hon.")
	await say("Norb", "...")
	await say("Norb", "THANK you.")
	Sound.play("camera")
	g.snap_flash()
	await g.wait(0.8)
	await say("Ms. Toque", "Now. Whose are the tenders?")
	g.norb.pose = "stand"
	g.hush()
	g.norb.wear(Game.norb_look())
	g.loose()
	s.done.call_deferred("fj_read")


# ================================================================ two small games

static func play(which: String) -> Mini:
	return Safe.new() if which == "safe" else Rope.new()


class Rope extends Mini:
	## Hold to go down. Let go when the light comes round.
	var y := 0.0
	var v := 0.0
	var seen := 0
	var said := ""
	var talk := 0.0
	var beam := 2.6 # till the next sweep
	var on := 0.0 # it's on him
	var warned := false

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		talk = maxf(0.0, talk - dt)
		if ended or t < 0.8: return
		var held := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		v = move_toward(v, 0.115 if held else 0.0, dt * (0.5 if held else 0.9))
		if on > 0.0:
			on -= dt
			if v > 0.012 and on < Settings.by(0.9, 1.15):
				seen += 1
				on = 0.0
				beam = 2.2
				y = maxf(0.0, y - 0.16)
				v = 0.0
				said = ["\"Hello? ...Is that a big SPIDER?\"", "\"Evening!\"", "\"Mind the lampshade!\""][seen % 3]
				talk = 2.2
				Sound.play("alert", -6.0)
			elif on <= 0.0:
				beam = randf_range(1.5, 3.2)
				warned = false
		else:
			beam -= dt
			if beam < 0.55 and not warned:
				warned = true
				Sound.play("tick")
			if beam <= 0.0: on = 1.5
		y = minf(1.0, y + v * dt)
		if y >= 1.0:
			Sound.play("thud", -4.0)
			end(clampf(1.0 - seen * 0.12, 0.3, 1.0), 0.6)

	func _draw() -> void:
		frame("THE SKYLIGHT", "Hold %s to go down. Let go when the light comes around." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("141a26"))
		for i in 4: # what they've got on the walls
			draw_rect(Rect2(r.position + Vector2(50 + i * 212, 120), Vector2(100, 130)), Color("3a3020")); draw_rect(Rect2(r.position + Vector2(58 + i * 212, 128), Vector2(84, 114)), [Color("2a3a4a"), Color("3a2a34"), Color("2a3a2c"), Color("3a3426")][i])
			var c := r.position + Vector2(100 + i * 212, 190)
			draw_circle(c, 18, Color("5a4a40")); draw_rect(Rect2(c + Vector2(-26, -20), Vector2(52, 5)), Color("1a1a20")); draw_rect(Rect2(c + Vector2(-14, -36), Vector2(28, 17)), Color("1a1a20"))
		draw_rect(Rect2(r.position + Vector2(0, 372), Vector2(840, 48)), Color("2a2430"))
		for i in range(1, 14): draw_line(r.position + Vector2(i * 62, 372), r.position + Vector2(i * 62 - 30, 420), Color("201c26"), 3)
		draw_colored_polygon(PackedVector2Array([r.position + Vector2(340, 0), r.position + Vector2(500, 0), r.position + Vector2(620, 372), r.position + Vector2(220, 372)]), Color("8ab0e0", 0.07))
		draw_rect(Rect2(r.position + Vector2(330, 0), Vector2(180, 14)), Color("4a5a6a"))
		var x := r.position.x + 420 + sin(t * 1.4) * (6 + v * 90)
		var top := r.position.y + 14
		var p := Vector2(x, r.position.y + 70 + y * 250)
		if on > 0.0: # him, with the flashlight
			var a := clampf((1.5 - on) * 4.0, 0, 1) * clampf(on * 5.0, 0, 1)
			draw_colored_polygon(PackedVector2Array([r.position + Vector2(786, 330), p + Vector2(-20, -90), p + Vector2(-60, 90)]), Color("fff0a0", 0.34 * a))
			draw_circle(p, 86, Color("fff0a0", 0.16 * a))
		elif warned: draw_circle(r.position + Vector2(786, 330), 12 + sin(t * 30) * 3, Color("fff0a0", 0.7))
		var gd := r.position + Vector2(800, 330)
		draw_rect(Rect2(gd + Vector2(-16, -10), Vector2(34, 54)), Color("3a4a6a")); draw_circle(gd + Vector2(0, -24), 14, Color("d8a88a")); draw_rect(Rect2(gd + Vector2(-18, -40), Vector2(36, 9)), Color("26344e")); draw_rect(Rect2(gd + Vector2(-22, -4), Vector2(18, 9)), Color("1a1a20"))
		draw_line(Vector2(r.position.x + 420, top), p + Vector2(0, -20), Color("c8b088"), 4)
		# upside down's how they do it. He's gone the other way
		var skin := Color("ecc4aa"); var coat := Color("1c1c22")
		draw_circle(p + Vector2(0, 14), 32, coat); draw_circle(p + Vector2(0, -28), 17, skin); draw_rect(Rect2(p + Vector2(-26, -42), Vector2(52, 5)), Color("2a2830")); draw_rect(Rect2(p + Vector2(-14, -58), Vector2(28, 17)), Color("2a2830"))
		for sx: float in [-1.0, 1.0]:
			draw_line(p + Vector2(sx * 24, 6), p + Vector2(sx * 58, -10 + sin(t * 5 + sx) * (3 + v * 60)), coat, 12); draw_circle(p + Vector2(sx * 60, -11 + sin(t * 5 + sx) * (3 + v * 60)), 6, skin)
			draw_line(p + Vector2(sx * 12, 38), p + Vector2(sx * 34, 66 + sin(t * 4 + sx * 2) * 4), skin, 11); draw_rect(Rect2(p + Vector2(sx * 34 - 9, 64 + sin(t * 4 + sx * 2) * 4), Vector2(18, 7)), Color("5a3c26"))
			draw_circle(p + Vector2(sx * 7, -28), 5, Color.WHITE); draw_circle(p + Vector2(sx * 7, -26), 2.4, Color.BLACK)
		bar(r.position + Vector2(20, 398), 800, y, UI.GREEN)
		if on > 0.0 or talk > 0.0:
			draw_rect(Rect2(r.position + Vector2(16, 284), Vector2(350, 40)), Color(0, 0, 0, 0.8)) # beside him, however far down he's got
			middle(r.position + Vector2(191, 311), said if talk > 0.0 else "DON'T. MOVE.", 24, UI.AMBER, Kit.bold)


class Safe extends Mini:
	## Turn it and listen. The louder the click, the closer it is.
	const NUMS := [1.0, 2.0, 3.0]
	const WAY := ["Left, slowly.", "It's a CLOSE one.", "...No. It CAN'T be."]
	var a := 47.0
	var n := 0
	var tick_ := 47
	var said := "Forty years of nobody getting in. Let's hear you TALK."
	var flash := 0.0
	var bad := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func off() -> float:
		return absf(wrapf(a - NUMS[n], -20.0, 20.0)) if n < 3 else 0.0

	func step(dt: float) -> void:
		flash = maxf(0.0, flash - dt)
		bad = maxf(0.0, bad - dt)
		if ended or t < 0.6 or n >= 3: return
		var i := Input.get_axis("g_left", "g_right")
		a = fposmod(a + i * dt * (5.0 if off() > 2.5 else 2.2), 40.0)
		if int(a) != tick_:
			tick_ = int(a)
			Sound.play("tick", lerpf(-2.0, -26.0, clampf(off() / 12.0, 0, 1)), lerpf(1.5, 0.8, clampf(off() / 12.0, 0, 1)))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or n >= 3 or not Mini.pressed(e): return
		if off() < Settings.by(0.75, 0.55):
			said = ["\"ONE. The first number's ONE.\"", "\"TWO. ...Huh.\"", "\"THREE.\""][n]
			n += 1
			flash = 0.6
			Sound.play("clunk")
			if n >= 3: end(1.0, 1.1)
		else:
			bad = 0.5
			said = Fresh.of(["\"Nothing. It's ignoring me. I know how that FEELS.\"", "\"No. Louder. It should be LOUDER.\""])
			Sound.play("bad", -8.0)

	func _draw() -> void:
		frame("THE VAULT", "Left and right to turn. %s when the click's as loud as it gets." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("5a6470"))
		for i in 6:
			for k in 2: draw_circle(r.position + Vector2(30 + i * 156, 30 + k * 360), 10, Color("3a424c"))
		var c := r.position + Vector2(330, 206)
		draw_circle(c, 186, Color("39414b")); draw_circle(c, 172, Color("8a96a4")); draw_circle(c, 160, Color("1c2026"))
		for i in 40:
			var ang := (i - a) / 40.0 * TAU - PI / 2
			var d := Vector2.from_angle(ang)
			draw_line(c + d * 154, c + d * (132 if i % 5 == 0 else 142), Color.WHITE, 3 if i % 5 == 0 else 2)
			if i % 5 == 0: middle(c + d * 112 + Vector2(0, 9), str(i), 25, Color.WHITE, Kit.bold)
		draw_circle(c, 70, Color("a8b2be")); draw_circle(c, 58, Color("6a7480"))
		for i in 3: draw_line(c, c + Vector2.from_angle(-a / 40.0 * TAU + i * TAU / 3) * 86, Color("c8d0d8"), 15)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-13, -190), c + Vector2(13, -190), c + Vector2(0, -160)]), Color("ff5a4a"))
		# his ear, on the door
		var e := r.position + Vector2(640, 210)
		draw_circle(e + Vector2(90, 0), 112, Color("ecc4aa")); draw_circle(e, 40, Color("e0b498")); draw_circle(e + Vector2(4, 0), 25, Color("c89478")); draw_rect(Rect2(e + Vector2(-30, -124), Vector2(230, 16)), Color("2a2830")); draw_rect(Rect2(e + Vector2(20, -170), Vector2(150, 48)), Color("2a2830"))
		var loud := clampf(1.0 - off() / 9.0, 0.0, 1.0)
		for i in 4:
			if loud > i * 0.24 + 0.03: draw_arc(e + Vector2(-46, 0), 16 + i * 17, PI * 0.72, PI * 1.28, 16, Color("ffe08a", 0.35 + 0.65 * absf(sin(t * 9 - i))), 5)
		for i in 3:
			draw_circle(r.position + Vector2(600 + i * 60, 372), 22, UI.GREEN if i < n else Color("2a3038"))
			if i < n: middle(r.position + Vector2(600 + i * 60, 382), str(int(NUMS[i])), 27, Color("10221a"), Kit.bold)
		draw_rect(Rect2(r.position + Vector2(8, 386), Vector2(530, 30)), Color(0, 0, 0, 0.75))
		text(r.position + Vector2(18, 408), said, 20, Color("ff9a8a") if bad > 0.0 else UI.TEXT)
