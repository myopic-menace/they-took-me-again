class_name Hair
extends RefCounted
## SPOILERS. They Go In. They Come Out: the airport has four gates, one captain, and has never once been late for a landing.
## It runs from the case "They Go In. They Come Out." (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd.

const PROOF := ["ap_board", "@Mr. Olmstead", "ap_sweep", "ap_engines"]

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
	if G.place != "airport": return
	var id: String = s.now.id
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	_put("Lorraine", 18.0, 16.0, 0)
	_put("Duane", 33.6, 17.4, 270, "arms")
	if G.did("ap_pass"): p.unlock("ap_d2")
	if G.did("ap_scanned"): p.unlock("ap_d3")
	if G.did("ap_enough"): p.unlock("ap_d5")
	if id in ["ap_front", "ap_scan", "ap_lounge", "ap_heads"]:
		_put("Mr. Olmstead", 40.2, 20.05, 0, "sit")
		_put("Mrs. Pell", 46.8, 24.2, 200)
	match id:
		"ap_front": _put("Different Lady", 24.6, 29.6, 40)
		"ap_chair": _put("Captain Marcel", 43.6, 8.2, 270)
		"ap_show":
			p.unlock("ap_d6")
			_put("Captain Marcel", 63.4, 9.0, 20, "point")
			_put("Swan Lady", 66.4, 8.2, 30)
			_put("Tall Paul", 69.6, 8.0, 330)
			_crowd()
		"ap_hedge":
			for k: String in ["ap_d2", "ap_d3", "ap_d6"]: p.unlock(k)
			_put("Captain Marcel", 61.8, 28.4, 60)


## Everybody who's come to see the show.
func _crowd() -> void:
	var who := ["Mrs. Pell", "Mr. Olmstead", "Lorraine", "Duane", "Different Lady", "Wanda", "Brad", "Dot", "Carl", "Reginald"]
	for i in who.size():
		var left := i % 2 == 0
		_put(who[i], 63.7 if left else 72.3, 13.2 + (i / 2) * 2.0, 90 if left else 270, "sit")


# ================================================================ a normal trip

func _next_proof() -> String:
	for k: String in PROOF:
		if not G.did("ap_" + k): return k
	return "ap_d5"


func _proof(k: String, lines: Array) -> void:
	await talk(lines)
	if G.did("ap_" + k): return
	G.flags["ap_" + k] = true
	Sound.play("item", -5.0)
	for q: String in PROOF:
		if not G.did("ap_" + q): return
	await talk([["Norb", "Let's review. They put them to sleep. They take their hair. They sit them under an engine. And they come out saying they feel lovely."], ["Norb", "There's one door left. It says \"STAFF ONLY\". It's always the one that says staff only."]])
	g.place.unlock("ap_d5")
	s.done("ap_enough")


func steps() -> Array:
	return [
	{"id": "ap_front", "aside": true, "no_cases": true, "place": "airport", "spot": "curb", "turn": 200.0, "hour": 13.0, "title": ["PUDDING FALLS AIRPORT, 1 PM.", "They Go In. They Come Out."], "goal": "Get a ticket", "sub": "The desk's just inside. Act like somebody who LEAVES places.", "at": "@Lorraine", "need": ["ap_pass"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			await say("Norb", "The airport. I've lived here thirty four years. I've never seen a plane. Not one. Not in, not out.")
			await say("Norb", "But the parking lot's full. Every day. So where are they all going?")
			g.hush()
			g.loose(),
		"on": {
			"@Different Lady": func() -> void: await talk([["Norb", "Excuse me. Have you just come out of there?"], ["Different Lady", "I have! Don't I look different?"], ["Norb", "...Different from what?"], ["Different Lady", "My own husband won't know me!"], ["Norb", "..."], ["Norb", "They don't even HIDE it."]]),
			"ap_sign": func() -> void: await talk([["Norb", "\"AIRPORT\". It's a bit over to the right. There's a pale patch next to it. Like there used to be something there."], ["Norb", "They've REMOVED something. Probably a warning."]]),
			"ap_bush": func() -> void: await talk([["Norb", "There's something big in that hedge. It's got leaves on it. It's been there for years. ...It's not my hedge."]]),
			"@Lorraine": func() -> void:
				await talk([["Lorraine", "Hi, hon! Have you been in with us before?"], ["Norb", "Would I remember, if I had?"], ["Lorraine", "Some don't! They nod right off. So. Are we thinking about taking off today?"], ["Norb", "...Taking off WHAT?"], ["Lorraine", "Just a little. Or we can take it ALL off."], ["Norb", "I'm keeping my coat on."],
					["Lorraine", "Most people do, for the first part. Any layers?"], ["Norb", "Two sweaters."], ["Lorraine", "And how long's it been since your last one?"], ["Norb", "I've never flown. I've been to space. I've never flown."], ["Lorraine", "Never?"], ["Lorraine", "...No. No, I can see that."], ["Lorraine", "I'll put you with the Captain. He's wonderful. Nobody's ever felt a thing."], ["Norb", "That's what worries me."], [null, "stamp"],
					["Lorraine", "Go on through to Duane. He'll want your pockets empty. We had a man lean back on a fork."]])
				g.place.unlock("ap_d2")
				s.done("ap_pass")}},

	{"id": "ap_scan", "aside": true, "no_cases": true, "place": "airport", "back": "desk", "goal": "Get through security", "sub": "I've got nothing to hide. I've got a LOT of it.", "at": "@Duane", "need": ["ap_scanned"],
		"cast": folk,
		"on": {"@Duane": func() -> void:
				await talk([["Duane", "Shoes on. Hat off."], ["Norb", "The hat stays."], ["Duane", "Everybody's hat comes off, sir. It's sort of the whole thing."], ["Norb", "Is that a threat?"], ["Duane", "Pockets on the belt. I'll call it out, you show it to me."]])
				await g.play(Scan.new())
				await talk([["Duane", "...That's a gnome."], ["Norb", "He's with me."], ["Duane", "And no liquids. The Captain likes to use his own."], ["Norb", "His own WHAT?"], ["Duane", "It's sort of a foam."], [null, "clunk"]])
				g.place.unlock("ap_d3")
				s.done("ap_scanned"),
			"@Lorraine": func() -> void: await talk([["Lorraine", "Straight ahead, hon. Watch the hose."]])}},

	{"id": "ap_lounge", "aside": true, "no_cases": true, "place": "airport", "back": "desk", "goal": "Find out what happens to them", "sub": "The departure lounge. Look at everything. Sit on nothing.", "at": _next_proof, "need": ["ap_enough"],
		"cast": folk,
		"on": {"ap_board": func() -> void: await _proof("ap_board", [["Norb", "\"2:15. TRIM. NOW BOARDING.\" Trim? Is that in Wales?"], ["Norb", "\"2:40. PERM. DELAYED.\" That's in Russia. I know that one."], ["Norb", "\"3:00. BANGS. CANCELED. SHE'D ONLY REGRET IT.\" ...That's a very HONEST airline."]]),
			"@Mr. Olmstead": func() -> void: await _proof("@Mr. Olmstead", [["Norb", "Where are you headed?"], ["Mr. Olmstead", "Denver! Any minute now."], ["Norb", "When does it leave?"], ["Mr. Olmstead", "I got here in 1996."], ["Norb", "..."], ["Mr. Olmstead", "They do call me in. I sit down. A man asks about my vacation. I have a little nap. And when I wake up, I'm still here."], ["Mr. Olmstead", "But I feel TERRIFIC."], ["Norb", "How many times has this happened?"], ["Mr. Olmstead", "Every six weeks."]]),
			"ap_sweep": func() -> void: await _proof("ap_sweep", [["Norb", "It's hair. It's a whole heap. There's brown. There's gray. There's a bit that's blue."], ["Norb", "That's nine people. That's at LEAST nine people. And somebody's swept them into a corner."]]),
			"ap_engines": func() -> void: await _proof("ap_engines", [["Norb", "Engines. Four of them. In a row. There's no plane. It's just the engines."], ["Norb", "And there's a chair under each one. They make you sit UNDER it. With a magazine."], ["Norb", "This one's still warm."]]),
			"@Mrs. Pell": func() -> void: await talk([["Mrs. Pell", "It's my daughter's wedding. I've told them, I want the works. I want to walk out of here a new woman."], ["Norb", "What'll they do with the old one?"], ["Mrs. Pell", "Oh, good riddance to her."], ["Norb", "She knows. She's PAID for it."]]),
			"@Duane": func() -> void: await talk([["Duane", "I tried it once. On my lunch hour. I came out a redhead."], ["Norb", "..."]])}},

	{"id": "ap_heads", "aside": true, "no_cases": true, "place": "airport", "back": "lounge", "goal": "Look behind \"STAFF ONLY\"", "sub": "Gate two. Nobody comes out of gate two.", "at": "ap_heads", "need": ["ap_caught"],
		"cast": folk,
		"on": {"ap_heads": func() -> void:
			g.lock()
			g.norb.pose = "panic"
			g.stage.shake = 0.5
			Sound.play("scream")
			await g.wait(0.9)
			await say("Norb", "HEADS! It's HEADS! There's forty HEADS!")
			g.norb.pose = "stand"
			await say("Norb", "They're labeled. \"LINDA.\" \"LINDA, SUMMER.\" \"THE BARBARA.\" \"DISCONTINUED.\"")
			await say("Norb", "They take your head. They put it on a shelf. And they send you home with a NEWER one.")
			await say("Norb", "That's why Mrs. Hendershot looked ten years younger. She is. She was made on Tuesday.")
			Sound.play("creak")
			var c := _put("Captain Marcel", 50.4, 11.0, 160)
			g.norb.face_to(c.position)
			await g.wait(0.7)
			await say("Captain Marcel", "Good afternoon, sir. This is your captain speaking.")
			await say("Norb", "I can SEE you. You're right there.")
			await say("Captain Marcel", "I believe you're my two o'clock.")
			g.hush()
			await g.ui.fade(1.0, 0.5)
			g.loose()
			s.done("ap_caught")}},

	{"id": "ap_chair", "aside": true, "no_cases": true, "place": "airport", "spot": "chair", "turn": 180.0, "goal": "Survive", "sub": "He's got a sheet around my neck. That's so there's no evidence.", "at": "@Captain Marcel", "need": ["ap_landed"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(41.6, 0.12, 7.6)
			g.norb.turn(0.0, true)
			g.norb.pose = "sit"
			g.cam(Vector3(41.8, 0, 7.8), 8.0)
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			await say("Captain Marcel", "We'll be going in at about two inches. The weather's fine. There may be a little turbulence, around the ears.")
			await say("Norb", "I don't want to GO anywhere!")
			await say("Captain Marcel", "And have you been anywhere nice this year?")
			await say("Norb", "The MOON!")
			await say("Captain Marcel", "Lovely. Did you go with the family?")
			await say("Norb", "...A bit.")
			await say("Captain Marcel", "Now. What are we doing with THIS?")
			await say("Norb", "That's my ponytail. We're LEAVING it.")
			await say("Captain Marcel", "Sir. I've been doing this for thirty years. I've brought down a perm in a thunderstorm. Let me bring this one home.")
			g.hush()
			g.loose()
			await g.play(Level.new())
			g.lock()
			await say("Captain Marcel", "...")
			await say("Captain Marcel", "I can't. It's load-bearing. If I take the back, the front goes.")
			await say("Norb", "It's a system.")
			await say("Captain Marcel", "I've never seen one in the wild. The curve of it. The neglect. You can't TEACH that.")
			await say("Captain Marcel", "Sir, I need you on the runway. Tonight.")
			await say("Norb", "The runway. This is it. They're shipping me out.")
			g.hush()
			g.cam_back()
			g.norb.pose = "stand"
			g.norb.position = g.place.spots["chair"]
			g.loose()
			s.done.call_deferred("ap_landed"),
		"on": {}},

	{"id": "ap_show", "aside": true, "no_cases": true, "place": "airport", "spot": "runway", "turn": 0.0, "hour": 21.0, "goal": "Escape down the runway", "sub": "There's got to be a plane at the end of it.", "at": "ap_strip", "need": ["ap_strutted"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await g.wait(0.9)
			await talk([["Captain Marcel", "Ladies and gentlemen. We've shown you a swan. We've shown you a tower. We've shown you Lorraine's nephew."], ["Captain Marcel", "Now. Something nobody's touched. Not us. Not anybody. All natural. No product. Possibly no soap."], ["Norb", "He's DISTRACTING them. This is my chance."]]),
		"on": {"ap_strip": func() -> void:
				await g.play(Strut.new())
				await _strut(),
			"@Swan Lady": func() -> void: await talk([["Norb", "There's a SWAN on your head."], ["Swan Lady", "Thank you!"], ["Norb", "Is it okay?"]]),
			"@Tall Paul": func() -> void: await talk([["Tall Paul", "It took nine hours. I can't get in my car."]])}},

	{"id": "ap_hedge", "aside": true, "no_cases": true, "place": "airport", "spot": "hedge", "turn": 230.0, "hour": 22.0, "goal": "See what's in the hedge", "sub": "I ran until there wasn't any more runway. Then there was a hedge.", "at": "ap_bush", "need": ["ap_known"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(66.6, 0, 29.4)
			g.norb.pose = "lie"
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			g.norb.pose = "stand"
			await say("Norb", "There wasn't a plane. It's just a BIT that sticks out. I went off the end and straight into the shrubs.")
			await say("Norb", "...I landed on something. Something big.")
			g.hush()
			g.loose(),
		"on": {"ap_bush": _letter,
			"@Captain Marcel": func() -> void: await talk([["Captain Marcel", "Are you hurt, sir? Did it get in the leaves?"]])},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.3)
			if not g.robot:
				await g.ui.title("HAIRPORT", "Please Remain Seated Until The Captain Has Finished.", 2.8)
			g.loose()
			s.come_back()}]


func _strut() -> void:
	g.lock()
	g.ui.fade(0.0, 0.3)
	g.cam(Vector3(68.0, 0, 18.0), 12.0)
	await g.walk(g.norb, Vector3(68.0, 0, 21.4), 1.9)
	for who: String in g.place.folk: g.place.folk[who].pose = "cheer"
	Sound.play("cheer")
	g.norb.pose = "hips"
	await g.wait(1.0)
	await say("Norb", "They're clapping. Why are they clapping? What do they know?")
	await say("Captain Marcel", "Look at him! He's not even TRYING!")
	await say("Norb", "I'm trying VERY HARD!")
	await say("Lorraine", "It's like a sad HORSE! It's BEAUTIFUL!")
	g.norb.pose = "stand"
	await say("Norb", "Now or never. Goodbye, Pudding Falls. Goodbye, Mom. Tell Zib he can have the accordion.")
	g.hush()
	Sound.play("whoosh")
	await g.walk(g.norb, Vector3(68.0, 0, 25.0), 5.0)
	await g.ui.fade(1.0, 0.15)
	Sound.play("rustle")
	Sound.play("thud")
	await g.wait(0.7)
	g.cam_back()
	g.loose()
	s.done("ap_strutted")


func _letter() -> void:
	g.lock()
	await say("Norb", "It's a letter. It's a big blue letter. It's been in a hedge since about 1996.")
	await say("Norb", "It's an H.")
	g.cam(Vector3(37.0, 0, 28.0), 13.0)
	await g.wait(1.6)
	await say("Norb", "\"AIRPORT.\"")
	await say("Norb", "H.")
	await g.wait(0.6)
	await say("Norb", "...")
	g.place.things["ap_sign"]["node"].get_node("H").show()
	Sound.play("ding")
	g.stage.shake = 0.3
	await g.wait(1.6)
	await say("Norb", "Oh, no.")
	g.cam_back()
	var c: Person = g.place.folk["Captain Marcel"]
	g.face(g.norb, c)
	await say("Captain Marcel", "It blew off in a storm. We kept meaning to put it back. Then people started turning up with suitcases.")
	await say("Norb", "And you didn't tell them?")
	await say("Captain Marcel", "We gave them a wash and a magazine. They seemed so happy to sit down. One of them tipped. In a coin we can't lift.")
	await say("Norb", "The engines.")
	await say("Captain Marcel", "Dryers.")
	await say("Norb", "The heads.")
	await say("Captain Marcel", "Wigs.")
	await say("Norb", "There's a CONTROL TOWER.")
	await say("Captain Marcel", "That's the big dryer. For weddings.")
	await say("Norb", "What about the man from Denver?")
	await say("Captain Marcel", "Mr. Olmstead. He's got lovely layers. We tried to tell him, in '98. He said he'd wait.")
	await say("Norb", "...")
	await say("Norb", "I've still never been on a plane.")
	await say("Captain Marcel", "Would you like a turn in the chair, sir? It goes up AND down.")
	await g.ui.fade(1.0, 0.8)
	g.norb.position = Vector3(41.6, 0.12, 7.6)
	g.norb.turn(0.0, true)
	g.norb.pose = "sit"
	c.position = Vector3(43.6, 0, 8.2)
	c.turn(-PI / 2, true)
	g.cam(Vector3(41.8, 0, 7.8), 8.0)
	g.stage.focus = Vector3(41.8, 0, 7.8)
	await g.wait(0.3)
	g.ui.fade(0.0, 0.8)
	var ch: Node3D = g.place.things["ap_seat"]["node"]
	var tw := g.create_tween()
	tw.tween_property(g.norb, "position:y", 1.0, 3.0).set_trans(Tween.TRANS_SINE)
	tw.parallel().tween_property(ch, "position:y", 0.88, 3.0).set_trans(Tween.TRANS_SINE)
	Sound.play("whir")
	await say("Captain Marcel", "Ladies and gentlemen, we've reached our cruising height. It's about three feet.")
	await say("Norb", "...I can see my house.")
	await say("Captain Marcel", "That's a poster, sir.")
	await say("Norb", "Don't RUIN it.")
	g.hush()
	await g.ui.fade(1.0, 1.0)
	ch.position.y = 0.0
	g.norb.pose = "stand"
	g.norb.position = Vector3(41.6, 0, 10.4)
	g.cam_back()
	g.loose()
	s.done("ap_known")


# ================================================================ three small games

static func play(which: String) -> Mini:
	return {"scan": Scan, "level": Level, "strut": Strut}[which].new()


class Scan extends Mini:
	## What's in his pockets, in orange and green. Stop the belt when it's the right one.
	const WHAT := ["FORK", "DUCK", "GNOME", "SODA", "RADIO", "HAT", "GARLIC", "TENDER"]
	const ASK := [["FORK", "\"Anything sharp?\""], ["SODA", "\"Any liquids?\""], ["RADIO", "\"Any electronics?\""], ["TENDER", "\"Any fresh meat?\""], ["GNOME", "\"Are you traveling with anyone?\""]]
	const YES := ["\"...Why's it bent?\"", "\"That expired in 2014.\"", "\"It's talking.\"", "\"It's still warm.\"", "\"He's got his own ticket?\""]
	var row: Array[int] = []
	var off := 0.0
	var n := 0
	var miss := 0
	var said := ""
	var wait := 0.0
	var flash := 0.0

	func matters() -> int: return 2

	func begin() -> void:
		for i in 60: row.append((i * 5 + i / 8) % 8)
		off = randi() % 40 # it's never the same bag first

	func auto() -> void:
		end()

	func here() -> int:
		return int(round(off))

	func step(dt: float) -> void:
		flash = maxf(0.0, flash - dt)
		if ended or t < 0.7: return
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				said = ""
				if n >= ASK.size(): end(clampf(1.0 - miss * 0.1, 0.3, 1.0), 0.3)
			return
		off = fmod(off + dt * (Settings.by(0.85, 1.15) + (0.0 if Settings.easy else n * 0.12)), 52.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7 or wait > 0.0 or not Mini.pressed(e): return
		if WHAT[row[here()]] == ASK[n][0] and absf(off - here()) < 0.42:
			said = YES[n]
			n += 1
			wait = 1.5
			Sound.play("good", -4.0)
			poof(area.position + Vector2(440, 275), "", UI.AMBER, 14)
		else:
			miss += 1
			wait = 0.7
			flash = 0.4
			said = "\"That's not it. That's... what IS that?\""
			Sound.play("bad", -6.0)

	func thing(w: String, c: Vector2, a: float) -> void:
		var o := Color("ffa030", a); var b := Color("4ad890", a); var d := Color("3a78e8", a)
		match w:
			"FORK":
				draw_line(c + Vector2(0, 62), c + Vector2(6, -10), d, 9)
				for i in 4: draw_line(c + Vector2(-12 + i * 9, -18), c + Vector2(-16 + i * 10, -58), d, 5)
				draw_line(c + Vector2(-14, -16), c + Vector2(18, -16), d, 7)
			"DUCK":
				draw_circle(c + Vector2(0, 18), 40, o); draw_circle(c + Vector2(22, -26), 25, o); draw_rect(Rect2(c + Vector2(42, -28), Vector2(24, 10)), b); draw_circle(c + Vector2(28, -32), 4, d)
			"GNOME":
				draw_colored_polygon(PackedVector2Array([c + Vector2(-26, -16), c + Vector2(26, -16), c + Vector2(4, -70)]), o); draw_circle(c + Vector2(0, -6), 20, b); draw_rect(Rect2(c + Vector2(-26, 10), Vector2(52, 46)), o); draw_colored_polygon(PackedVector2Array([c + Vector2(-18, 2), c + Vector2(18, 2), c + Vector2(0, 40)]), b)
			"SODA":
				draw_rect(Rect2(c + Vector2(-24, -48), Vector2(48, 96)), b); draw_rect(Rect2(c + Vector2(-20, -10), Vector2(40, 54)), o); draw_rect(Rect2(c + Vector2(-18, -54), Vector2(36, 8)), d)
			"RADIO":
				draw_rect(Rect2(c + Vector2(-50, -28), Vector2(100, 62)), b); draw_circle(c + Vector2(-20, 4), 20, d); draw_circle(c + Vector2(26, 8), 9, o); draw_line(c + Vector2(36, -28), c + Vector2(56, -70), d, 4)
				for i in 4: draw_line(c + Vector2(8, -18 + i * 5), c + Vector2(42, -18 + i * 5), d, 2)
			"HAT":
				draw_rect(Rect2(c + Vector2(-58, 18), Vector2(116, 12)), o); draw_rect(Rect2(c + Vector2(-32, -28), Vector2(64, 48)), o); draw_rect(Rect2(c + Vector2(-32, 6), Vector2(64, 10)), b)
			"GARLIC":
				for x: float in [-18.0, 0.0, 18.0]: draw_circle(c + Vector2(x, 14), 24, o)
				draw_line(c + Vector2(0, -6), c + Vector2(4, -48), b, 9)
			"TENDER":
				for i in 5: draw_circle(c + Vector2(-40 + i * 20, sin(i * 1.4) * 8), 20 - absf(i - 2) * 3, o)
				draw_line(c + Vector2(-34, 0), c + Vector2(34, 4), b, 5)

	var gate: Scenery

	func _gate() -> void:
		gate = Scenery.new(self, Vector2(840, 420), 392, {"tilt": 10.0, "dim": 0.85})
		gate.wall(Color("8a98a4"), 10, Color("4a5560")).ground(Color("6a6670"), 4)
		gate.panel(Rect2(-10, 104, 860, 210), Color("3a444e"), 0, 0.3).panel(Rect2(-10, 120, 860, 186), Color("e8f0ea"), 0, 0.32, 0.9) # what the machine can see
		gate.m.box(gate.wall_at(420, 317, 0.6), Vector3(12, 0.3, 0.7), Color("2a2a30"))
		for i in 15: gate.m.at(gate.wall_at(28 + i * 56, 336, 0.75), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.13, 0.13, 0.1, Color("8a9298"), 0, 0, 12).at()
		for i in 5: gate.m.box(gate.wall_at(40 + i * 190, 372, 0.6), Vector3(0.16, 0.7, 0.5), Color("5a646e"))

	func _draw() -> void:
		frame("SECURITY", "%s when it's in the window." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if gate == null: _gate()
		gate.show(self, r.position)
		var belt := Rect2(r.position + Vector2(0, 120), Vector2(840, 190))
		for i in 5:
			var k := here() - 2 + i
			var x := r.position.x + 420 + (k - off) * 190.0
			if k < 0 or x < r.position.x + 40 or x > r.end.x - 40: continue
			thing(WHAT[row[k]], Vector2(x, belt.get_center().y), clampf(1.4 - absf(x - r.position.x - 420) / 340.0, 0.25, 0.85))
		for i in 30: draw_line(r.position + Vector2(fposmod(i * 30.0 - off * 190.0, 840.0), 306), r.position + Vector2(fposmod(i * 30.0 - off * 190.0, 840.0), 328), Color("4a4a54"), 3)
		var w := Rect2(r.position + Vector2(330, 112), Vector2(180, 206))
		draw_rect(w, Color("ff5a4a") if flash > 0.0 else UI.GREEN if wait > 0.0 else UI.AMBER, false, 7)
		draw_rect(Rect2(r.position + Vector2(120, 22), Vector2(600, 62)), Color("0c1014")); draw_rect(Rect2(r.position + Vector2(120, 22), Vector2(600, 62)), UI.LINE, false, 2)
		middle(r.position + Vector2(420, 62), said if said != "" else ASK[mini(n, 4)][1], 28, UI.AMBER if said != "" else UI.TEXT, Kit.bold)
		dots(r.position + Vector2(340, 372), 5, func(i: int) -> Color: return UI.GREEN if i < n else Color("4a5660"), 40.0, 13.0)
		edges(r)


class Level extends Mini:
	## Keep your head level, and he can't get a line on it.
	const SAYS := ["\"If you'll look to your left, you'll see your ear.\"", "\"We're experiencing some COWLICK.\"", "\"Please return your chin to its upright position.\"", "\"Any plans for the weekend?\"", "\"We're beginning our descent. Toward the neck.\""]
	var tilt := 0.0
	var v := 0.0
	var push := 0.0
	var safe := 0.0
	var hurt := 0.0
	var snips := 0
	var cool := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		cool = maxf(0.0, cool - dt)
		if ended or t < 1.0: return
		push = sin(t * 1.3) * 0.9 + sin(t * 2.7 + 1.0) * 0.8 + sin(t * 0.6) * 0.5
		var i := Input.get_axis("g_left", "g_right")
		v += (push * Settings.by(0.75, 1.15) * (1.0 + safe * 0.05) + i * 3.4) * dt
		v *= exp(-dt * 1.5)
		tilt = clampf(tilt + v * dt, -1.0, 1.0)
		if absf(tilt) >= 1.0: v = 0.0
		if absf(tilt) < 0.42: safe += dt
		else:
			hurt += dt
			if hurt > 0.9 and cool <= 0.0:
				hurt = 0.0
				cool = 1.0
				snips += 1
				Sound.play("snip" if ResourceLoader.exists("res://sounds/snip.ogg") else "tick")
		if safe >= 13.0: end(clampf(1.0 - snips * 0.1, 0.3, 1.0), 0.4)

	var salon: Scenery
	var sheet: Scenery

	func _salon() -> void:
		salon = Scenery.new(self, Vector2(840, 420), 372, {"tilt": 6.0})
		salon.wall(Color("d4c2ca"), 8, Color("8a6a78")).ground(Color("a89aa0"), 5)
		var c := salon.wall_at(420, 215, 0.02)
		salon.m.at(c, Vector3(90, 0, 0)).cyl(Vector3.ZERO, 2.56, 2.5, 0.1, Color("e8d8a0"), 0, 0, 40).cyl(Vector3.ZERO, 2.35, 2.35, 0.12, Color("5aa8e0"), 0, 0.5, 40).at()
		for i in 16: salon.m.ball(c + Vector3(cos(i * TAU / 16.0), sin(i * TAU / 16.0), 0.05) * Vector3(2.44, 2.44, 1), Vector3.ONE * 0.11, Color("fffbe0"), 0, 1.0)
		for x: float in [92.0, 748.0]:
			salon.m.box(salon.wall_at(x, 236, 0.2), Vector3(1.9, 0.08, 0.4), Color("b88a6a"), 1)
			for i in 4: salon.m.cyl(salon.wall_at(x - 54 + i * 36, 233, 0.2), 0.12, 0.1, [0.42, 0.3, 0.5, 0.34][i], [Color("d86a8a"), Color("6ab0a8"), Color("e8d8b0"), Color("8a7ac0")][(i + int(x)) % 4]).ball(salon.wall_at(x - 54 + i * 36, 233, 0.2) + Vector3(0, [0.45, 0.33, 0.53, 0.37][i], 0), Vector3.ONE * 0.06, Color("3a3a44"))
		sheet = Scenery.alone(self, Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 2.55, 0.75, 1.75, Color("f0ece4"), 15, 0, 24).cyl(Vector3(0, 1.72, 0), 0.74, 0.7, 0.12, Color("d8d0c8"), 15, 0, 24).done()), Vector2(400, 160), {"tilt": 8.0})

	func _draw() -> void:
		frame("PLEASE REMAIN LEVEL", "Left and right. Keep your head straight.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if salon == null: _salon()
		salon.show(self, r.position)
		# the horizon, on a mirror with bulbs round it
		var c := r.position + Vector2(420, 215)
		var a := -tilt * 0.6
		var pts := PackedVector2Array()
		for i in 25:
			var q := a + PI * i / 24.0
			pts.append(c + Vector2(cos(q), sin(q)) * 176)
		draw_colored_polygon(pts, Color("a87848"))
		draw_line(c + Vector2.from_angle(a) * 176, c - Vector2.from_angle(a) * 176, Color.WHITE, 4)
		for i in 16:
			var p := c + Vector2.from_angle(i * TAU / 16) * 183
			if (i + int(t * 3.0)) % 5 == 0: draw_circle(p, 9, Color("c8a050"))
		# him, from behind, in a sheet
		var head := c + Vector2(0, 118) + Vector2(0, -98).rotated(tilt * 0.42)
		Dolls.bust(self, Dolls.him_without(["hat"]), head, 54.0, {"turn": 180.0, "tip": tilt * 0.42, "clip": r})
		sheet.stand(self, c + Vector2(0, 224), r)
		draw_set_transform(c + Vector2(0, 118), tilt * 0.42)
		draw_colored_polygon(PackedVector2Array([Vector2(-11, -52), Vector2(11, -52), Vector2(7 - tilt * 30, 40), Vector2(-3 - tilt * 30, 40)]), Color("6a4a2c"))
		draw_set_transform(Vector2.ZERO)
		var bad := clampf(hurt / 0.9, 0.0, 1.0)
		var sc := c + Vector2(230 - bad * 160 + (30 if cool > 0.6 else 0), 90)
		var op := 0.35 + sin(t * 9.0) * 0.2
		for y: float in [-1.0, 1.0]:
			draw_line(sc, sc + Vector2(-74, y * 74 * op), Color("e0e8f0"), 8); draw_line(sc, sc + Vector2(50, y * 40 * op), Color("3a3a44"), 7); draw_arc(sc + Vector2(64, y * 50 * op), 17, 0, TAU, 16, Color("d83a4a"), 6)
		# how level is level
		var b := r.position + Vector2(220, 14)
		draw_rect(Rect2(b, Vector2(400, 16)), Color("8a4a4a")); draw_rect(Rect2(b + Vector2(116, 0), Vector2(168, 16)), Color("4a9a6a")); draw_rect(Rect2(b + Vector2(196 + tilt * 196, -5), Vector2(8, 26)), Color.WHITE)
		bar(r.position + Vector2(20, 398), 800, safe / 13.0, UI.GREEN)
		draw_rect(Rect2(r.position + Vector2(110, 356), Vector2(620, 34)), Color(0, 0, 0, 0.78))
		middle(r.position + Vector2(420, 380), "\"Snip. ...That was the sheet.\"" if cool > 0.0 else SAYS[mini(int(safe / 2.7), 4)], 22, UI.TEXT)


class Strut extends Mini:
	## Hit it, hold it, look at nobody.
	const WAY := ["g_left", "g_right", "g_up", "g_down"]
	const NAME := ["HAND ON HIP", "OTHER HIP", "THE HAT", "DROP SOMETHING, SLOWLY"]
	const CUES := [0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 2, 1, 3, 2]
	const EVERY := 1.15
	var i := 0
	var good_ := 0
	var pose := -1
	var hold := 0.0
	var said := ""
	var cheer := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func at(k: int) -> float:
		return 2.4 + k * EVERY

	func step(dt: float) -> void:
		hold = maxf(0.0, hold - dt)
		cheer = maxf(0.0, cheer - dt)
		if ended: return
		if i < CUES.size() and t > at(i) + Settings.by(0.45, 0.34):
			i += 1
			said = "...That's a stumble. They LOVED it."
		if i >= CUES.size() and t > at(CUES.size()): end(clampf(0.4 + 0.6 * good_ / CUES.size(), 0.3, 1.0), 0.3)

	func _input(e: InputEvent) -> void:
		if ended or i >= CUES.size() or t < 0.6: return
		for k in 4:
			if e.is_action_pressed(WAY[k]):
				var off := absf(t - at(i))
				if off > 0.6: return
				pose = k
				hold = 0.8
				if k == CUES[i] and off < Settings.by(0.42, 0.3):
					good_ += 1
					cheer = 0.7
					said = ["Somebody's weeping.", "A camera went off. I didn't DO anything.", "They're standing up.", "A lady's fainted. She's fine.", "Lorraine said \"stunning\". It's a code."][good_ % 5]
					Sound.play("tick", 0.0, 1.0 + good_ * 0.03)
				else:
					said = "Wrong hip. It's a BOLD choice."
					Sound.play("bonk", -10.0)
				i += 1
				return

	var hall: Scenery

	func _hall() -> void:
		hall = Scenery.new(self, Vector2(840, 420), 116, {"dim": 0.55})
		hall.wall(Color("3a2a52")).ground(Color("2a2238"), 4)
		for i in 29: hall.m.cyl(hall.wall_at(i * 30.0, 122, 0.12 + 0.1 * (i % 2)), 0.24, 0.2, 2.2, Color("5a3a78").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
		hall.panel(Rect2(376, 20, 88, 102), Color("0c0a12"), 0, 0.5)
		var up := Vector3(0, 0.3, 0)
		var q := [hall.floor_at(370, 148) + up, hall.floor_at(470, 148) + up, hall.floor_at(636, 460) + up, hall.floor_at(204, 460) + up]
		hall.m.quad(q[3], q[2], q[1], q[0], Color("fbf8ff"), 1)
		hall.m.quad(q[3] - up, q[3], q[0], q[0] - up, Color("8a80a0")).quad(q[2], q[2] - up, q[1] - up, q[1], Color("8a80a0"))

	func _draw() -> void:
		frame("THE RUNWAY", "Press the way it points, when it lands in the ring.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if hall == null: _hall()
		hall.show(self, r.position)
		for k in 5: draw_colored_polygon(PackedVector2Array([r.position + Vector2(100 + k * 160, 0), r.position + Vector2(130 + k * 160, 0), r.position + Vector2(420 + (k - 2) * 60 + 90, 330), r.position + Vector2(420 + (k - 2) * 60 - 90, 330)]), Color("fff0c8", 0.05 + 0.03 * sin(t * 2.0 + k)))
		var f := r.position + Vector2(420, 0)
		for k in 8: # lights down both sides
			var z := pow(fposmod(k / 8.0 + t * 0.12, 1.0), 2.0)
			for x: float in [-1.0, 1.0]: draw_circle(f + Vector2(x * (50 + 160 * z), 120 + 300 * z), 3 + 7 * z, Color("fff4a0"))
		for k in 12: # everybody
			var x := -400.0 + k * 44.0 if k < 6 else 180.0 + (k - 6) * 44.0
			var y := 318.0 + (k * 37 % 5) * 12 - (absf(sin(t * 9.0 + k)) * 16 if cheer > 0.0 else 0.0)
			draw_circle(f + Vector2(x, y), 17, Color("0f0b16")); draw_circle(f + Vector2(x, y - 14), 16 + k % 3 * 4, Color("16111f")); draw_rect(Rect2(f + Vector2(x - 24, y + 12), Vector2(48, maxf(4.0, 408.0 - y))), Color("0f0b16"))
			if cheer > 0.0: draw_line(f + Vector2(x + 18, y + 20), f + Vector2(x + 26, y - 30), Color("0f0b16"), 9)
		var c := f + Vector2(sin(t * 5.4) * 9, 250)
		draw_set_transform(c, sin(t * 5.4) * 0.05, Vector2.ONE * (0.78 + 0.35 * clampf(t / at(CUES.size()), 0, 1)))
		var p := pose if hold > 0.0 else -1
		var hands := [{"left": Vector2(-34, 34)}, {"right": Vector2(34, 34)}, {"right": Vector2(38, -76)}, {"left": Vector2(-72, 2), "right": Vector2(72, 2)}]
		Dolls.draw(self, "Norb", Vector2(0, 107), 1.25, ({"walk": 1.5, "nod": -0.12} as Dictionary).merged(hands[p] if p >= 0 else {}))
		draw_set_transform(Vector2.ZERO)
		var lane := r.position + Vector2(0, 52)
		draw_rect(Rect2(r.position + Vector2(0, 16), Vector2(840, 72)), Color(0, 0, 0, 0.55))
		draw_arc(lane + Vector2(150, 0), 31, 0, TAU, 28, UI.AMBER, 5)
		for k in range(i, CUES.size()):
			var x := 150 + (at(k) - t) * 210.0
			if x > 830: break
			if x < 60: continue
			var m := lane + Vector2(x, 0)
			draw_circle(m, 25, Color("2a4a3e"))
			var d: Vector2 = [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN][CUES[k]]
			var o := d.orthogonal()
			draw_colored_polygon(PackedVector2Array([m + d * 17, m - d * 9 + o * 14, m - d * 9 - o * 14]), UI.GREEN)
		edges(r)
		if p >= 0: middle(f + Vector2(0, 116), NAME[p], 24, UI.AMBER, Kit.bold)
		if said != "":
			draw_rect(Rect2(r.position + Vector2(130, 380), Vector2(580, 34)), Color(0, 0, 0, 0.78))
			middle(r.position + Vector2(420, 404), said, 22, UI.TEXT)
