class_name SdTicket
extends RefCounted
## Left Standing. Norb's got a parking ticket, and he hasn't got a car. Only a vehicle can contest one, so he has to become one, and it's a
## very good law, and it's his. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_ticket"): form (he's asked at City Hall), plate (what's on it, from 1), won (it's thrown out), how (the inspection, 0 to 1), k, t.

const SIDE := {"id": "sd_ticket", "n": 3.5, "title": "Left Standing", "sticker": "question",
	"lead": "It's a parking ticket. \"VEHICLE: LARGE. BLACK. MAKE: PLUNKETT.\" I haven't got a CAR.",
	"truth": "I've always wanted to meet whoever makes the rules around here. He's got very good HANDWRITING."}
const HIM := "Officer Tweed"
const CLERK := "Roberta"
const DOT := "Dot"
const NAMES := {HIM: "b8c0e8"}
const LOOKS := {HIM: {"skin": "a87a5a", "hair": "2e2a2a", "hair_style": "short", "beard": "tache", "top": "3a4a78", "legs": "2a3048", "hat": "cap", "hat_c": "2a3458", "badge": true, "tie": "1e2230", "tall": 1.12, "wide": 0.86}}
const FACTS := ["The first parking meter was in Oklahoma City, in 1935. It was a nickel. The first guy to get a ticket was a REVEREND. He said he'd gone to get change.",
	"A car's parked ninety-five percent of its life. So it isn't transportation. It's a very small ROOM.", "A stop sign's got eight sides so you can tell it from BEHIND. Somebody thought about the people behind it."]
const AT := [72.4, 36.7]
const PLATES := ["NOTACAR", "HAT 1", "TRUTH 88"]
const PLATED := [
	[["Norb", "\"NOT A CAR.\""], [DOT, "Won't fit. I can do you \"NOTACAR\"."], ["Norb", "That looks like a kind of CAR."], [DOT, "Italian."]],
	[["Norb", "\"HAT 1.\""], [DOT, "One. You sure?"], ["Norb", "Is there ANOTHER one?"], [DOT, "Somebody's got \"HAT 2\". They've been waiting."]],
	[["Norb", "\"TRUTH 88.\""], [DOT, "What's the eighty-eight for?"], ["Norb", "There were eighty-seven others."], [DOT, "Well, somebody's got to go last."]],
]
const SHEET := ["\"PULLS TO THE LEFT\"", "\"HORN WORKS\"", "\"IDLES A LITTLE HIGH\""]
const NO := [
	[[HIM, "That's a repair, sir. That's not a defense."]],
	[["Norb", "HONK."], [HIM, "Very nice. Clear tone. It's still twelve dollars."]],
]
const ROAD := ["A man waved me through. I've never been waved THROUGH before.", "Somebody honked at me. I honked BACK. It's a whole language.", "I signaled. Left arm. There was nobody there. That's when it COUNTS.",
	"I stopped at the corner. A squirrel went first. We both nodded.", "There's chalk on my shoe again. I only stopped to read a LEAF.", "A little kid said, \"Look, Mom, a TRUCK.\" I sat up straighter."]
const AFTER := [
	[[HIM, "Move along, sir."], ["Norb", "I'm IDLING."], [HIM, "So you are."]],
	[["Norb", "Who paid for all that time on the meter?"], [HIM, "I do the chalk, sir. I don't do the dimes."], ["Norb", "Did you SEE anybody?"], [HIM, "It's always somebody who's just leaving."]],
	[[HIM, "I ticketed a van on Friday."], ["Norb", "A VAN? What color? Where IS it?"], [HIM, "It moved."], ["Norb", "...They always DO."]],
	[["Norb", "Do you ever let anybody off?"], [HIM, "My mother."], ["Norb", "Really?"], [HIM, "Half."]],
]
const METER := ["\"PAID TILL 2041.\" I've got a SPOT. I've never had a spot.", "I stood here for a while. Nobody asked me why. It's PAID for.", "I put in a dime. It gave it back. It's got enough of mine."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func plate() -> int: return int(sub().get("plate", 0))
static func can(p: Place) -> bool:
	return p.key == "pudding" and p.has_meta("civic") and p.get_meta("civic").has("hall") and p.nearest_free(Vector3(AT[0], 0, AT[1] + 0.8)).distance_to(Vector3(AT[0], 0, AT[1] + 0.8)) < 1.5


static func note() -> Dictionary:
	if has("won"): return {"hint": "I'm a free vehicle. I just want one more look at that meter. I never put anything IN it.", "at": "sd_ticket"}
	var hall := "@" + CLERK if Game.me == null or Game.me.place.key != "pudding" or Game.me.place.folk.has(CLERK) else SdStand.front(CLERK)
	if plate(): return {"hint": "I've got a plate. Now I can go back to City Hall, and prove I'm not a CAR. (8 to 5.)", "at": hall}
	if has("form"): return {"hint": "To prove I'm not a car, I've got to BE one. So I need an inspection. Dot does those, at the Gulp 'n' Go.", "at": "@" + DOT}
	return {"hint": "I'm contesting it. That's City Hall. It's open 8 to 5. I'll go on the SIDEWALK.", "at": hall}


static func got() -> Array:
	var l: Array = ["\"LEFT STANDING: TWO HOURS, TEN MINUTES.\" I was WATCHING something."]
	if has("form"): l.append("Only a vehicle can contest a parking ticket. It's airtight. Whoever wrote that knew what he was DOING.")
	if plate(): l.append("My plate's %s. Dot's sheet says: pulls to the left, horn works, idles a little high." % PLATES[plate() - 1])
	if has("won"): l.append("It's called the Plunkett Rule. It was about a VAN.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	if not p.things.has("sd_ticket"): p.put("sd_ticket_meter", AT[0], AT[1], 0, {"n": 1 if Sides.at(SIDE.id) == Sides.WAITING else 0}, {"id": "sd_ticket", "name": "A ticket, on a meter" if Sides.at(SIDE.id) == Sides.WAITING else "A parking meter", "reach": 1.4})
	if Sides.at(SIDE.id) != Sides.DONE: return
	var up := G.hour >= 9.0 and G.hour < 17.0
	if up and not p.folk.has(HIM): _him(p, Vector3(AT[0] + 2.6, 0, AT[1] + 0.2), 330)
	elif not up: p.drop(HIM)


static func _him(p: Place, to: Vector3, turn: float) -> Person:
	var q := p.nearest_free(to)
	return p.person(HIM, q.x, q.z, turn)


static var _said := 0.0

static func tick(g: Game, dt: float) -> void:
	if g.norb == null: return
	var on := Sides.on(SIDE.id) and plate() > 0 and not has("won") and G.hero == "Norb" and G.special == ""
	var n: Node3D = g.norb.get_node_or_null("sd_plate")
	if not on:
		if n: n.queue_free()
		return
	if n == null: _screw(g)
	if G.follow != SIDE.id or g.place.key != "pudding": return
	_said += dt
	if _said > 26.0 and g.norb.speed > 0.0:
		_said = 0.0
		g.bark(Fresh.of(ROAD))


## On the back of his coat.
static func _screw(g: Game) -> void:
	var n := Kit.prop("sd_ticket_plate", {"t": PLATES[plate() - 1]})
	n.name = "sd_plate"
	n.position = Vector3(0, 0.74, -0.44)
	g.norb.add_child(n)


static func verb(id: String) -> String: return "" if id != "sd_ticket" else "Read it" if Sides.at(SIDE.id) == Sides.WAITING else "Look at the meter"
static func wants(id: String) -> bool:
	if id == "sd_ticket": return Sides.at(SIDE.id) == Sides.WAITING or has("won") and Sides.on(SIDE.id)
	return Sides.on(SIDE.id) and not has("won") and (id == "@" + CLERK and (plate() > 0 or not has("form")) or id == "@" + DOT and has("form") and plate() == 0)


static func use(s: Story, id: String) -> bool:
	if id == "@" + HIM:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await s.g.talk(AFTER[k % AFTER.size()])
		return true
	if id != "sd_ticket": return false
	if Sides.at(SIDE.id) == Sides.DONE:
		s.g.bark(Fresh.of(METER))
	elif not Sides.on(SIDE.id): await _ticket(s)
	elif has("won"): await _paid(s)
	else: s.g.bark("I'm keeping MOVING. I'm walking on the spot. You can't chalk a man who's walking on the SPOT.")
	return true


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id) or has("won"): return false
	if id == "@" + DOT and has("form") and plate() == 0: await _inspect(s)
	elif id == "@" + CLERK and not has("form"): await _form(s)
	elif id == "@" + CLERK and plate() > 0: await _court(s)
	else: return false
	return true


# ================================================================ the scenes

static func _ticket(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	Sound.play("paper")
	await g.talk([["Norb", "There's a parking ticket on this meter."], ["Norb", "\"VEHICLE: LARGE. BLACK. MAKE: PLUNKETT. LEFT STANDING: TWO HOURS, TEN MINUTES.\""], ["Norb", "..."], ["Norb", "I haven't got a CAR."]])
	Sound.play("beep")
	var him := _him(p, g.norb.position + Vector3(1.7, 0, 0.3), 270)
	g.face(him, g.norb)
	g.face(g.norb, him)
	await g.talk([[HIM, "Is this your vehicle, sir?"], ["Norb", "WHERE?"], [HIM, "Under your hat."], ["Norb", "That's ME. I'm a PERSON."], [HIM, "That's for the city to decide. I only do the chalk."], ["Norb", "...There's chalk on my SHOE."],
		[HIM, "Two hours and ten minutes, right there on that spot. I went and had a sandwich. I came back. You'd blinked once."], ["Norb", "I was WATCHING something."], [HIM, "That's twelve dollars. Or you can contest it, at City Hall."], ["Norb", "I'm going to contest it so HARD."], [HIM, "Mind how you pull out."]])
	p.drop(HIM)
	p.remove("sd_ticket")
	Sides.begin(g, SIDE.id)
	people(p)
	g.loose()


static func _form(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "I'm here to contest a parking ticket. I'm not a car."], [CLERK, "Have you got proof?"], ["Norb", "LOOK at me."], [CLERK, "I see all sorts, hon. That's form 9. What's your plate number?"], ["Norb", "I haven't GOT a plate. That's the whole POINT."],
		[CLERK, "Then I can't open the file. Only a vehicle can contest a parking ticket."], ["Norb", "So, to prove I'm not a car..."], [CLERK, "You'd have to be one. It's four dollars. I can take that out of what we owe you if you win."], ["Norb", "..."],
		["Norb", "That's airtight. There isn't a gap in it ANYWHERE. Who WROTE this?"], [CLERK, "I'd have to look it up. You go and get your inspection. Dot does those, at the Gulp 'n' Go."]])
	sub()["form"] = 1
	Sides.found(g, SIDE.id, "To prove I'm not a car, I have to be one. I need an INSPECTION.")


static func _inspect(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "I need a vehicle inspection."], [DOT, "What are you driving?"], ["Norb", "...Me."], [DOT, "Huh. Pull up to the line. I'll call it out, and you do it."]])
	var how := await g.play(Inspection.new())
	if how <= 0.0:
		await g.talk([[DOT, "Stalled. It happens. Come back when you've warmed up."]])
		g.loose()
		return
	sub()["how"] = how
	await g.talk([[DOT, "You pull to the left."], ["Norb", "That's my good EAR."], [DOT, "Horn works. Wipers are a disgrace." if how < 0.95 else "Horn works. Best wipers I've seen on a man."], [DOT, "And you idle a little high."], ["Norb", "I do WHAT?"], [DOT, "When you're standing still. You hum."], ["Norb", "That's THINKING."], [DOT, "Well, it's on the sheet. I signed it. You pass."],
		[DOT, "What do you want on your plate?"]])
	var i := await g.ask(PLATES)
	g.hush()
	await g.talk(PLATED[i] + [[DOT, "Hold still. It's just the two screws."], ["Norb", "SCREWS?"], [DOT, "Into the COAT, hon."]])
	Sound.play("whir")
	sub()["plate"] = i + 1
	_screw(g)
	g.norb.turn(deg_to_rad(200))
	await g.wait(0.9)
	await g.talk([["Norb", "How do I LOOK?"], [DOT, "Street legal."]])
	g.loose()
	Sides.found(g, SIDE.id, "I passed. I'm %s. I've got to go and prove I'm not." % PLATES[i])


static func _court(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([[CLERK, "Plate?"], ["Norb", "It's on my BACK."], [CLERK, "\"%s.\" There you are. You're in the system. And what grounds are you contesting on?" % PLATES[plate() - 1]], ["Norb", "I'm not a CAR."], [CLERK, "You've got a plate, hon."], ["Norb", "You TOLD me to get a plate!"], [CLERK, "And an inspection. You passed."], ["Norb", "..."],
		["Norb", "I want to know who wrote this LAW."], [CLERK, "I looked it up for you. It's called the Plunkett Rule."], ["Norb", "The WHAT?"],
		[CLERK, "\"Nothing's to be left standing on a public street for over two hours, if nobody can say what it's DOING there.\" You wrote in about it. Nineteen times."], ["Norb", "That was about a VAN!"], [CLERK, "They never did find a van. But they all said it was a beautiful letter."], ["Norb", "..."],
		["Norb", "It IS good. I used a RULER."]])
	Sound.play("beep")
	var him := _him(p, g.norb.position + Vector3(-1.4, 0, 0.5), 90)
	g.face(him, g.norb)
	g.face(g.norb, him)
	await g.talk([[HIM, "Is this your vehicle, sir?"], ["Norb", "I'm INDOORS!"], [HIM, "It's a public lobby. I'm afraid you've been here since \"plate\"."]])
	Sound.play("lock")
	var boot := Kit.prop("sd_ticket_boot")
	boot.position = Vector3(0.13, 0.0, 0.05)
	g.norb.add_child(boot)
	g.cam(g.norb.position, 5.0)
	await g.talk([["Norb", "He's put a BOOT on me! It's YELLOW!"], [HIM, "You'll need to move it."], ["Norb", "I can't move it! You've put a BOOT on!"], [HIM, "People do say that."],
		["Norb", "There's a way out. There's got to be. I ALWAYS leave myself a way out."], [CLERK, "There's a line at the bottom, in smaller writing. \"Unless its engine's running. Then it's only passing through.\""], ["Norb", "..."], ["Norb", "I need Dot's SHEET."]])
	for n in 8:
		var i := await g.ask(SHEET)
		if g.robot and n > 1: i = 2
		g.hush()
		if i == 2: break
		await g.talk(NO[i])
	await g.talk([["Norb", "\"IDLES A LITTLE HIGH.\" It's SIGNED. There's a thumbprint on it. I HUM."], ["Norb", "I was never PARKED! I was RUNNING! The whole two hours and ten minutes!"], [HIM, "..."], [HIM, "Hum something."], ["Norb", "Hmm hmm hm-hmmm."], [HIM, "..."], [HIM, "That's an engine."]])
	boot.queue_free()
	Sound.play("clunk")
	g.norb.pose = "cheer"
	await g.talk([[HIM, "I never saw anybody beat the Plunkett Rule."], ["Norb", "Nobody knows it like I DO."], [HIM, "Drive safely, sir."]])
	g.norb.pose = "stand"
	p.drop(HIM)
	g.face(g.norb, p.folk.get(CLERK))
	await g.talk([[CLERK, "That's your ticket thrown out. I can take you off the books, too, and you'd be a person again. It's four dollars."], ["Norb", "What do I get if I stay a CAR?"], [CLERK, "You can use the drive-thru."], ["Norb", "..."], ["Norb", "Leave it how it IS."]])
	sub()["won"] = true
	g.cam_back()
	g.loose()
	Sides.found(g, SIDE.id, "Thrown out. I beat the best law in town, and it was MINE.")


## The one thing nobody's explained.
static func _paid(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "The plate's in my pocket. It's for EMERGENCIES."], ["Norb", "I never put a dime in this. So how come it isn't flashing?"], ["Norb", "..."], ["Norb", "There's time on it. That's not minutes. That isn't HOURS."], ["Norb", "\"PAID TILL 2041.\""]])
	Sound.play("ding", -8.0)
	await g.talk([["Norb", "It's all in dimes. You can see them through the little window. They go all the way DOWN."], ["Norb", "Somebody's been paying for me to stand here."], ["Norb", "..."], ["Norb", "Well, I'm not going to WASTE it."]])
	g.norb.turn(0.0)
	g.cam(g.norb.position + Vector3(0, 0.3, 0), 13.0)
	await g.wait(2.6)
	g.cam_back()
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 10, "From the city. \"REFUND. SORRY ABOUT THE BOOT.\"")
	people(g.place)


# ================================================================ the inspection
class Inspection extends Mini:
	## Dot calls it out, and he does it. It gets quicker.
	const CALLS := ["HORN!", "BRAKES!", "LEFT SIGNAL!", "RIGHT SIGNAL!", "WIPERS!"]
	const KEYS := ["g_up", "g_down", "g_left", "g_right", "g_use"]
	const RIGHT := ["Huh. That's a horn.", "They work. I'd get them looked at.", "Good. I can see that from here.", "Good. Other cars should do that.", "That's the wipers. I've seen worse on a bus."]
	const WRONG := ["Nope. That's your %s.", "That was a %s, hon.", "I said one thing. I got a %s."]
	const IS := ["horn", "brake", "left signal", "right signal", "wiper"]
	const MANY := 14
	const LATE := "Slow off the line. Next."
	var n := 0
	var call_ := 0
	var left := 1.0
	var long := 1.0
	var gap := 1.0 # till the next one
	var did := -1 # what he's doing
	var show := 0.0
	var good := 0
	var says := "Whatever I call. When I call it."
	var slow := 1.0

	func rolls() -> Array: return ["up", "down", "left", "right"]
	func helped() -> void: slow = 1.6
	func begin() -> void:
		if Settings.easy: slow = 1.5

	func _call() -> void:
		var was := call_
		while call_ == was: call_ = randi() % 5
		if n < 5: call_ = [2, 0, 3, 1, 4][n] # one of each to begin with
		long = lerpf(2.4, 1.05, float(n) / MANY) * slow
		left = long
		n += 1

	func step(dt: float) -> void:
		show = maxf(0.0, show - dt)
		if ended: return
		if gap > 0.0:
			gap -= dt
			if gap > 0.0: return
			if n >= MANY:
				end(clampf(good / float(MANY), 0.2, 1.0), 0.6)
				return
			_call()
			return
		left -= dt
		if left <= 0.0:
			says = LATE
			Sound.play("bonk", -10.0)
			gap = 0.5

	func act(i: int) -> void:
		if gap > 0.0: return
		did = i
		show = 0.55
		if i == call_:
			good += 1
			says = RIGHT[i]
			Sound.play(["honk", "squeak", "tick", "tick", "whir"][i], -8.0)
			poof(area.position + Vector2(300, 130), "", UI.GREEN, 6)
		else:
			says = WRONG[n % 3] % IS[i]
			Sound.play("bonk", -10.0)
		gap = 0.55

	func _spot(i: int) -> Rect2: return Rect2(area.position + [Vector2(600, 118), Vector2(600, 298), Vector2(510, 208), Vector2(690, 208), Vector2(600, 208)][i], Vector2(86, 82))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 5: if _spot(i).has_point(mouse_at(e)): act(i)
		else:
			var hit := KEYS.map(func(k: String) -> bool: return e.is_action_pressed(k)).find(true)
			if hit < 0: return
			act(hit)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("ANNUAL INSPECTION", "Do what Dot calls. The way for each is on the right")
		var a := area.position
		var now := did if show > 0.0 else -1
		draw_rect(Rect2(a + Vector2(24, 58), Vector2(440, 350)), Color("3a3f44"))
		draw_rect(Rect2(a + Vector2(24, 360), Vector2(440, 48)), Color("5a5e60"))
		draw_rect(Rect2(a + Vector2(110, 372), Vector2(268, 9)), Color("e8c83a")) # the line
		var c := a + Vector2(244, 230 + (6 if now == 1 else 0))
		var coat := Color("22222a")
		var skin := Color("e8b898")
		for x: float in [-26.0, 26.0]: # feet, and brake lights
			draw_rect(Rect2(c + Vector2(x - 13, 104), Vector2(26, 34)), Color("c8c4ba"))
			draw_rect(Rect2(c + Vector2(x - 19, 134 - (6 if now == 1 else 0)), Vector2(38, 12)), Color("8a5a3a"))
			if now == 1: draw_circle(c + Vector2(x * 2.2, 92), 11, Color("ff4a3a"))
		for q: Array in [[-1.0, 2], [1.0, 3]]: # an arm goes out, and it blinks
			var out: bool = now == q[1]
			var hand: Vector2 = c + (Vector2(q[0] * 138, -6) if out else Vector2(q[0] * 70, 78))
			draw_line(c + Vector2(q[0] * 42, 0), hand, coat, 27)
			draw_circle(hand, 13, skin)
			if out and fmod(show, 0.24) > 0.1: draw_circle(hand + Vector2(q[0] * 22, 0), 13, UI.AMBER)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-52, -26), c + Vector2(52, -26), c + Vector2(74, 110), c + Vector2(-74, 110)]), coat)
		draw_circle(c + Vector2(0, -56), 40, skin)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-37, -46), c + Vector2(37, -46), c + Vector2(22, -14), c + Vector2(-22, -14)]), Color("a8623a"))
		if now == 0: draw_circle(c + Vector2(0, -38), 13, Color("5a2020"))
		else: draw_line(c + Vector2(-9, -37), c + Vector2(9, -37), Color("5a2020"), 3)
		for x: float in [-17.0, 17.0]:
			draw_circle(c + Vector2(x, -64), 15, Color("1c1c20"))
			draw_circle(c + Vector2(x, -64), 12, Color("dff0ec"))
			draw_circle(c + Vector2(x, -64), 4, Color("1c1c20"))
			var w := sin(show * 24.0) * 0.9 if now == 4 else -1.35
			draw_line(c + Vector2(x, -52), c + Vector2(x, -52) + Vector2(sin(w), -cos(w)) * 22, Color("6a7078"), 3)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-34, -86), c + Vector2(-26, -122), c + Vector2(26, -122), c + Vector2(34, -86)]), Color("34323c"))
		draw_rect(Rect2(c + Vector2(-34, -98), Vector2(68, 11)), Color("a83a34"))
		draw_rect(Rect2(c + Vector2(-56, -88), Vector2(112, 9)), Color("34323c"))
		if now == 0: text(c + Vector2(56, -58), "HONK", 30, UI.AMBER, Kit.bold)
		for i in 5:
			var r := _spot(i)
			var hot := gap <= 0.0 and i == call_ and slow > 1.0 # on Gentle, or if he's asked for help
			draw_rect(r, UI.AMBER.darkened(0.5) if hot else Color("24282a"))
			middle(r.get_center() + Vector2(0, -8), ["Up", "Down", "Left", "Right", Controls.key("use")][i], 17, UI.DIM)
			middle(r.get_center() + Vector2(0, 18), ["Horn", "Brakes", "Signal", "Signal", "Wipers"][i], 20, UI.TEXT, Kit.bold)
		middle(a + Vector2(643, 92), CALLS[call_] if gap <= 0.0 and n > 0 else "...", 40, UI.AMBER, Kit.bold)
		if gap <= 0.0 and n > 0: bar(a + Vector2(520, 392), 246, clampf(left / long, 0.0, 1.0), UI.AMBER)
		draw_rect(Rect2(a + Vector2(24, 418), Vector2(832, 60)), Color("1c1f20"))
		text(a + Vector2(44, 456), "Dot", 20, Color("d8b878"), Kit.bold)
		text(a + Vector2(100, 456), says, fit(Kit.hand, says, 27, 640), UI.TEXT, Kit.hand)
		out_at("%d of %d" % [mini(n, MANY), MANY], a + Vector2(838, 456))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ticket_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_ticket_meter":
			m.size = Vector3(0.24, 1.4, 0.24)
			var c := Color("8a929a")
			m.bar(Vector3.ZERO, Vector3(0, 1.05, 0), 0.04, c).soft(Vector3(0, 1.2, 0), Vector3(0.24, 0.34, 0.18), 0.08, c).ball(Vector3(0, 1.36, 0), Vector3(0.11, 0.09, 0.08), c)
			m.box(Vector3(0, 1.29, 0.09), Vector3(0.15, 0.09, 0.02), Color("d8f0c0"), 0, 0.5)
			m.box(Vector3(0, 1.13, 0.092), Vector3(0.07, 0.12, 0.012), Color("c8ccd0")) # the dimes
			if int(o.get("n", 0)) == 1: m.box(Vector3(0.05, 1.02, 0.12), Vector3(0.2, 0.3, 0.012), Color("f4f0e4")).box(Vector3(0.05, 1.12, 0.128), Vector3(0.2, 0.06, 0.006), Color("c84a3a"))
		"sd_ticket_plate":
			m.box(Vector3.ZERO, Vector3(0.46, 0.2, 0.02), Color("f0ecd8")).box(Vector3(0, 0.085, -0.003), Vector3(0.46, 0.03, 0.02), Color("3a6a9a"))
			m.say(Vector3(0, -0.015, -0.013), Vector3(0, 180, 0), o.get("t", ""), 0.12, Color("24304a"))
		"sd_ticket_boot":
			var y := Color("f0c020")
			m.soft(Vector3(0, 0.12, 0.05), Vector3(0.3, 0.22, 0.42), 0.04, y).cyl(Vector3(0.17, 0.12, 0.05), 0.1, 0.1, 0.03, Color("2a2a2a"), 0, 0, 10)
			m.bar(Vector3(-0.12, 0.2, -0.14), Vector3(-0.12, 0.34, -0.14), 0.02, y.darkened(0.3))
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the ticket, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no City Hall, or nowhere to stand")
		print("ROBOT the ticket has to wait for City Hall")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_ticket.at)).is_empty(): bad.call("he can't get to the meter")
	g.norb.position = p.nearest_free(p.things.sd_ticket.at + Vector3(0, 0, 0.9))
	await s.use("sd_ticket")
	if not Sides.on(SIDE.id) or p.folk.has(HIM) or not p.things.has("sd_ticket"): bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use("sd_ticket")
	Sides.nip(g, p.spots.cv_hall_in)
	if not p.folk.has(CLERK): return bad.call("nobody's at the window")
	if note().at != "@" + CLERK: bad.call("he isn't sent to the clerk")
	await s.use("@" + CLERK)
	if not has("form") or note().at != "@" + DOT: bad.call("he isn't sent to Dot")
	for turn in 3:
		sub().erase("plate")
		await s.use("@" + DOT)
		if plate() == 0: return bad.call("he's got no plate")
		await g.talk(PLATED[turn])
	tick(g, 0.1)
	if g.norb.get_node_or_null("sd_plate") == null: bad.call("it isn't on his coat")
	Sides.nip(g, p.spots.cv_hall_in)
	await s.use("@" + CLERK)
	if not has("won") or p.folk.has(HIM) or note().at != "sd_ticket": bad.call("he hasn't beaten it")
	tick(g, 0.1)
	await g.get_tree().process_frame
	if g.norb.get_node_or_null("sd_plate") != null: bad.call("it's still on his coat")
	g.norb.position = p.nearest_free(p.things.sd_ticket.at + Vector3(0, 0, 0.9))
	await s.use("sd_ticket")
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	if not p.folk.has(HIM): bad.call("he isn't on his round")
	for i in AFTER.size() + 1: await s.use("@" + HIM)
	await s.use("sd_ticket")
	var m := Inspection.new() # it can all be done
	m.begin()
	var steps := 0
	while m.n < Inspection.MANY and steps < 5000:
		m.step(0.02)
		steps += 1
		if m.gap <= 0.0: m.act(m.call_)
	if m.good < Inspection.MANY - 1: bad.call("%d of them can be done" % m.good)
	m.free()
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT street legal")
	G.extra.erase("sides")
