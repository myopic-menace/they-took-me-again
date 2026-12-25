class_name ShMusic
extends RefCounted
## Off Key. Inez can hear a wrong note from the street. People bring in things that have gone out of tune. There's a piano that Norb is
## allowed to play one note of. In the shops' box: mu_notes how many notes of the tune he's played.

const INFO := {"name": "Off Key", "sign": "OFF KEY", "wide": 4.6, "who": "Inez", "hours": [11, 20, "\"IF YOU PLAY THAT SONG, YOU BOUGHT IT.\""], "stands": [7.6, 2.0, 0],
	"wall": "a8483a", "trim": "26262c", "floor": "6a4a34", "paint": "c8a058", "paint_p": 8, "glow": "ffe8b0", "light": "ffe0b0", "roof": "3a2c2c",
	"shut": "Shut. Somebody's left one string humming. It's a G. It's lonely.", "poor": "That's $%d short, friend. I can't take it in applause.",
	"quiet": "Everybody's in tune. Listen to that. It won't last.", "wants": "You don't touch it, and it makes a noise like a ghost who's been told some NEWS. It's the only instrument that respects my space.",
	"verbs": {"sh_tune": "Tune something", "sh_piano": "Play one note", "sh_wail": "Wave at the theremin", "sh_guitars": "Look at the guitars", "lr_wail": "Play it"}}
const NAMES := {"Inez": "ffd078"}
const LOOKS := {"Inez": {"skin": "c08a60", "hair": "1e1a1c", "hair_style": "long", "top": "26262c", "legs": "6a2a3a", "glasses": "26262c", "tall": 1.02}}
const NEWS := {"sh_mu": {"when": ["card", 13], "in": "pudding", "thing": "sh_mu_door", "say": ["A music store", "Off Key. There's a machine in the window that sings when you go NEAR it. Nobody's plugged it in. That I can SEE."], "c": "ffd078"}}
const MEDALS := {"sh_tune": ["One Note At A Time", "It took me sixteen visits. That's a normal speed. That's how they built CATHEDRALS.", "Play the whole tune on the piano at Off Key, one note at a time."]}
const FACTS := ["A piano's got two hundred and thirty strings, and they're all pulling. If it ever lets go, that's a very bad day for the DUST.", "A theremin was invented by a man who was looking for something else. He found it. It SCREAMED.",
	"There's a hum in the key of A in most places. It's the electricity. We've all been listening to the same SONG.", ["@Inez", "She tuned the church organ by phone. She said, \"Hold it up to the pipe.\""], ["@Inez", "She's got perfect pitch. She says it's like having a dog that only she can hear, and it's always RIGHT."]]
const HELLO := [["Inez", "Don't touch the cymbals."], ["Norb", "I wasn't going to."], ["Inez", "You were looking at them. That's how it begins."], ["Norb", "What do you SELL?"], ["Inez", "Hope, mainly. And strings."], ["Norb", "I don't play anything."], ["Inez", "Everybody plays something. Some people haven't been introduced."]]
const TALK := [
	[["Inez", "A man bought a trumpet on Saturday. On Sunday, his neighbor bought a drum kit."], ["Norb", "And on Monday?"], ["Inez", "On Monday, their wives came in together. I sold them earplugs."]],
	[["Norb", "Is there a note so low that nobody can hear it?"], ["Inez", "There's plenty."], ["Norb", "Then how do you know they're THERE?"], ["Inez", "The dog leaves."]],
	[["Inez", "I had a band once. The Quiet Neighbors. We played one night."], ["Norb", "What happened?"], ["Inez", "We won."], ["Inez", "There was nowhere to go from there."]],
	[["Norb", "My father had a harmonica. He only knew the one song."], ["Inez", "Which one?"], ["Norb", "I don't know. He only knew the first half."], ["Inez", "Hum it."], ["Norb", "..."], ["Inez", "...That's a real one, friend. I know the rest. You come back when you want it."]],
	[["Inez", "Everybody who picks up a guitar in here plays the same nine notes."], ["Norb", "Maybe it's a MESSAGE."], ["Inez", "It is. It says, \"I am sixteen.\""]]]
## The tune on the piano, one note a visit: how far up from the lowest.
const TUNE := [0, 0, 7, 7, 9, 9, 7, 5, 5, 4, 4, 2, 2, 7, 4, 0]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_guitars", x + 2.6, z + 0.14, 0, {}, Shops.u("sh_guitars", "Guitars", "", 3.4).merged({"free": true}))
	p.put("sh_piano", x + 1.0, z + 4.2, 90, {}, Shops.u("sh_piano", "The piano"))
	p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "3a2c2c", "till": 1, "wood": 1})
	p.put("sh_tune", x + 4.4, z + 3.8, 0, {}, Shops.u("sh_tune", "Things to tune"))
	p.put("sh_wail", x + 2.8, z + 6.0, 0, {}, Shops.u("sh_wail", "The theremin"))
	p.put("sh_drums", x + 8.6, z + 6.6, 200, {}, Shops.u("sh_drums", "The drums", "\"DO NOT.\" It doesn't say do not WHAT. It doesn't need to. We both KNOW."))


static func job() -> ShJob: return Tune.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_tune": await Shops.work(s, "mu", Tune.new(), ["They're all a little off. If they play together, it might cancel.", "That's not bad. There's a ukulele crying, but they do that.", "Every one. You've got an EAR, friend. Now you'll never enjoy a parade again."])
		"sh_wail": await Shops.buy(s, "wail")
		"sh_guitars": g.bark(Fresh.of(["They're on the wall so people can't TOUCH them. It's a museum of not yet.", "That one's got twelve strings. That's six for him, and six for his LAWYER.", "I plucked one. Inez said, \"E.\" She was in the BACK."]))
		"sh_piano":
			var n := Shops.num("mu_notes")
			var next := int(Shops.box().get("mu_next", 0))
			if n < TUNE.size() and next > int(G.seconds) and next < int(G.seconds) + 91:
				g.bark(Fresh.of(["One note a visit. That's the DEAL. She was very clear.", "I've had my note. It was a good one. I'm not going to be GREEDY."]))
				return true
			if n >= TUNE.size():
				for k: int in TUNE:
					Sound.play("ding", -6.0, pow(2.0, (k - 5) / 12.0))
					if not Sound.quiet: await g.get_tree().create_timer(0.24).timeout
				g.bark(Fresh.of(["I played the whole THING. Inez didn't say anything. She turned the radio down.", "That's a TUNE. I'm a man who plays a TUNE."]))
				return true
			Shops.box()["mu_next"] = int(G.seconds) + 90
			Shops.add("mu_notes")
			Sound.play("ding", -4.0, pow(2.0, (TUNE[n] - 5) / 12.0))
			if n == 0: await g.talk([["Inez", "One."], ["Norb", "One what?"], ["Inez", "One note. Everybody gets one note a visit. If I let them have two, it's always the same two."]])
			elif n == TUNE.size() - 1: await g.talk([["Inez", "That was the last one."], ["Norb", "The last one of WHAT?"], ["Inez", "You've been playing the same song for sixteen visits, friend."], ["Norb", "...I was just pressing the one that was NEXT."], ["Inez", "That's all anybody's doing. Go on. You can play the whole thing now."]])
			else: g.bark(Fresh.of(["That's my note. That's a GOOD one.", "It goes with the last one. They KNOW each other.", "Ding. I meant that.", "It's still going. It's still going. ...There it goes.", "Inez nodded. She didn't look up. But she NODDED."]))
			G.save()
		"lr_wail":
			for k in 5: Sound.play("hum", -8.0, 0.8 + randf() * 1.1)
			g.bark(Fresh.of(["I waved at it. It WAILED. We understand each other.", "I played it a sad thing. It was sadder than me. That's what it's FOR.", "Mother shouted down, \"Is that you?\" I don't know. I don't KNOW any more."]))
		_: return false
	return true


static func medal(id: String) -> bool: return id == "sh_tune" and Shops.num("mu_notes") >= TUNE.size()
static func left() -> Array: return [["Notes on the piano", Shops.num("mu_notes"), TUNE.size(), "The piano at Off Key. One note a visit.", "There's a music store in town."]]


static func test(s: Story, bad: Callable) -> void:
	for i in TUNE.size() + 1:
		Shops.box()["mu_next"] = 0
		await uses(s, "sh_piano")
	if not medal("sh_tune"): bad.call("the whole tune, and no medal")


# ================================================================ flat, sharp
class Tune extends ShJob:
	## Two notes: the right one, and theirs. He turns the peg till they're the same. The line wobbles less the closer it is, so it can be
	## done with the sound off.
	const THINGS := [["A ukulele", "It's been in a car. In JULY."], ["A guitar", "It's my ex-husband's. I'd like it to sound better than he did."], ["A banjo", "People leave the room. I'd like to know if it's the banjo."], ["A violin", "It's for a recital. It's tonight. It's in ten minutes."], ["A cello", "He fell down some stairs. The cello, I mean. I'm fine."], ["A mandolin", "My grandfather made it. He'd never seen one."], ["A bass", "I don't think anybody'll notice. I'D notice."], ["A harp", "Just the one string. I haven't told it about the others."]]
	var them: Array = []
	var off := 0 # quarter tones out
	var base := 1.0
	var turns := 0
	var since := 9.0

	func rolls() -> Array: return ["left", "right"]
	func cheer() -> String: return "%d of %d went home in tune."

	func deal() -> void:
		if them.is_empty():
			them = THINGS.duplicate()
			them.shuffle()
		said = ""
		turns = 0
		base = randf_range(0.75, 1.25)
		off = randi_range(4, 9) * (1 if randf() < 0.5 else -1)
		since = 9.0

	func right() -> void: Sound.play("ding", -7.0, base)
	func theirs() -> void: Sound.play("ding", -7.0, base * pow(2.0, off / 24.0))

	func step(dt: float) -> void:
		super(dt)
		since += dt

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if wait <= 0.0:
			var way := int(e.is_action_pressed("g_right")) - int(e.is_action_pressed("g_left"))
			if e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]: way = 1 if e.button_index == MOUSE_BUTTON_WHEEL_UP else -1
			if way != 0:
				off = clampi(off + way, -12, 12)
				turns += 1
				since = 0.0
				theirs()
				get_viewport().set_input_as_handled()
				return
			if e.is_action_pressed("g_up") or e.is_action_pressed("g_down"): return
		super(e)

	func choose() -> void:
		var pay: int = 3 if off == 0 else 1 if absi(off) == 1 else 0
		right()
		served(pay, ("\"That's IT! That's how it used to go.\" $3." if off == 0 else "\"It's nearly there. It's got CHARACTER.\" $1." if pay == 1 else "\"It's still %s. The dog's left.\"" % ("sharp" if off > 0 else "flat")), off == 0)

	func other() -> void:
		right()
		since = 0.0

	func box_(_i: int) -> Rect2: return Rect2(300, 300, 280, 120)

	func _draw() -> void:
		if them.is_empty(): return
		frame("TUNE IT: %d of %d" % [mini(n + 1, many()), many()], "%s: turn the peg. [%s]: hear the right note. %s: that's it! %s: stop" % ["Left and right" if Controls.pad else "%s / %s" % [Controls.key("left"), Controls.key("right")], Controls.key("next"), Controls.key("use"), Controls.key("back")])
		var a := area.position
		var q: Array = them[n % them.size()]
		text(a + Vector2(40, 88), q[0], 22, UI.AMBER, Kit.bold)
		words(Rect2(40, 96, 640, 60), "\"%s\"" % q[1], 24, UI.TEXT, Kit.hand)
		till(Vector2(720, 88))
		var r := Rect2(a + Vector2(40, 166), Vector2(800, 130)) # the two notes on top of each other
		draw_rect(r, Color("142420"))
		draw_line(r.position + Vector2(0, 65), r.position + Vector2(800, 65), Color("2a4a40"), 1)
		var l := PackedVector2Array()
		var l2 := PackedVector2Array()
		for i in 161:
			var x := i * 5.0
			l2.append(r.position + Vector2(x, 65 + sin(x * 0.09 - t * 5.0) * 38))
			l.append(r.position + Vector2(x, 65 + sin(x * 0.09 * pow(2.0, off / 24.0) - t * 5.0) * 38 * (1.0 - 0.02 * absi(off))))
		draw_polyline(l2, Color(UI.GREEN, 0.75), 4)
		draw_polyline(l, UI.AMBER, 3)
		var c := a + Vector2(440, 362) # the peg
		draw_circle(c, 46, Color("2a2a30"))
		draw_circle(c, 38, Color("c8b070"))
		var d := Vector2.from_angle(off * 0.21 - PI / 2)
		draw_line(c - d * 34, c + d * 34, Color("5a4a2a"), 9)
		middle(a + Vector2(300, 370), "flatter", 22, UI.DIM)
		middle(a + Vector2(580, 370), "sharper", 22, UI.DIM)
		if said != "": words(Rect2(120, 424, 640, 56), said, 25, OK if fine else NO, Kit.hand)
		else: middle(a + Vector2(440, 450), "The green line's right. Theirs is the other one.", 20, UI.DIM)
