class_name Suspect
extends Verity
## SPOILERS. More of the main story. Thursday, between The Board and the mail: he looks into his own mother (bp_*), all over the
## house, all round the town, and through a drinking glass. And on Vleem, he has to be an exhibit (exhibit). Story._all puts them in.

const GUIDE := "Museum Guide"
const DIG := [["bp_lids", "Go through the Tupperware", "In the kitchen. Right behind her. ACT NATURAL.", "tupper"],
	["bp_glove", "Search her dresser", "Her room. Hospital corners. Leave no trace.", "momdresser"],
	["bp_car", "Look over her car", "In the driveway. 214 miles. In TWENTY SEVEN years.", "momcar"]]
const ASK := [["bp_ida", "Ask Mrs. Hendershot about Mom", "Next door. She's got it in writing.", "@Mrs. Hendershot"],
	["bp_quill", "Ask Ms. Quill what Mom reads", "At the library, on Maple Street. You are what you borrow.", "@Ms. Quill"],
	["bp_dale", "Ask the Sheriff if she's got a record", "Next to the library. EVERYBODY'S got a record.", "@Sheriff Buckley"]]


static func next_of(list: Array) -> String:
	for q: Array in list:
		if not G.did(q[0]): return q[3]
	return ""


## After The Board.
func thursday() -> Array:
	return [
		{"id": "bp_home", "place": "pudding", "spot": "kitchen", "turn": 200.0, "hour": 11.4, "title": ["UPSTAIRS, WHERE SHE LIVES", "Person Of Interest"], "goal": DIG[0][1], "sub": DIG[0][2], "goals": DIG, "need": DIG.map(func(q: Array) -> String: return q[0]), "at": func() -> String: return next_of(DIG),
			"run": func() -> void:
				g.ui.fade(0.0, 0.8)
				await talk([["Mom", "You're up! It isn't even lunch. Are you sick?"], ["Norb", "I'm fine, Mother. I'm just going to stand here. And LOOK at things."], ["Mom", "That's nice, hon."], ["Norb", "She's covering for somebody. She's too nice. That's how they'd have gotten to her."]]),
			"on": {"tupper": _lids, "momdresser": _glove, "momcar": _car}},
		{"id": "bp_ask", "place": "pudding", "back": "porch", "goal": ASK[0][1], "sub": ASK[0][2], "goals": ASK, "need": ASK.map(func(q: Array) -> String: return q[0]), "at": func() -> String: return next_of(ASK),
			"on": {"@Mrs. Hendershot": _ida, "@Ms. Quill": _quill, "@Sheriff Buckley": _dale}},
		{"id": "bp_glass", "place": "basement", "hour": 13.0, "back": "stairs", "goal": "Listen in on Mom's phone call", "sub": "The basement. Every Thursday, one o'clock. There's a drinking glass, and there's a ceiling.", "at": "bp_cup", "need": ["bp_heard"],
			"cast": func() -> void:
				if G.place == "basement" and not g.place.things.has("bp_cup"):
					g.place.put("bp_cup", 6.6, 4.2, 0, {}, Places.u("bp_cup", "A glass, and a ceiling", "", {"reach": 1.5}))
					g.place._mark_paths(),
			"verbs": {"bp_cup": "Listen to the ceiling"},
			"on": {"bp_cup": _listen},
			"after": func() -> void: if g.place.things.has("bp_cup"): g.place.remove("bp_cup")}]


## After the portrait.
func museum() -> Array:
	return [{"id": "exhibit", "no_cases": true, "place": "home", "back": "museum", "goal": "Hide!", "sub": "They're checking everybody's elbows. I don't have enough.", "at": "bp_chair", "need": ["exhibited"], "cast": _hall, "run": _raid, "verbs": {"bp_chair": "Be an exhibit"}, "on": {"bp_chair": _exhibit},
		"after": func() -> void:
			for w: String in [GUIDE, "Guard", "Tourist", "Other Tourist", "Little Vleem"] + Story.CLASS:
				if g.place.folk.has(w): g.place.drop(w)}]


func _found(flag: String) -> void:
	Sound.play("clue")
	s.done(flag)


func _lids() -> void:
	if G.did("bp_lids"):
		g.bark("She's watching me not look at it.")
		return
	var m: Person = g.place.folk.get("Mom")
	if m: # she's at that counter, and he'd stand right in front of her
		g.lock()
		await g.walk(m, g.place.nearest_free(Vector3(17.3, 0, 30.4)), 2.2)
		g.face(m, g.norb)
		g.loose()
	await talk([["Mom", "Are you after something, hon?"], ["Norb", "No. ...A LID. I'm after a lid."], ["Mom", "Second shelf. Sign for it."], ["Norb", "There's a ledger. \"IDA: ONE LID, BLUE. DALE: TWO LIDS. RETURNED ONE. DISAPPOINTED.\""],
		["Norb", "And then there's one that's just a letter. \"G.\" It goes on for pages. \"TUNA. TUNA. HAM. TUNA.\" Every Thursday. Since 1989."], ["Norb", "Who's G? Who eats that much tuna?"], ["Norb", "The government. They've got her FEEDING them."], ["Mom", "Did you find the blue one?"], ["Norb", "I've found MORE than that, Mother."], ["Mom", "Well, put them all back when you're done."]])
	_found("bp_lids")


func _glove() -> void:
	if G.did("bp_glove"):
		g.bark("I'm not opening that drawer again. It's just CARDIGANS. They go all the way down.")
		return
	await talk([["Norb", "Jewelry. Coupons. And there's that bowling glove again. With three fingers."], ["Norb", "Mother's got five. I've counted. So it's not hers."], ["Norb", "And a photo. It's face down. There's a note stuck to the back."], ["Norb", "\"NORBERT. PUT IT DOWN, HON.\""], ["Norb", "...I'm putting it down. How did she know?"], [null, "steps"], ["Mom", "Are you in my room, hon?"], ["Norb", "NO."], ["Mom", "All right, sweetheart."]])
	_found("bp_glove")


func _car() -> void:
	if G.did("bp_car"):
		g.bark("It smells like tuna, and pine, and somewhere else.")
		return
	await talk([["Norb", "Two hundred and fourteen miles. Since 1991. And they're all to the hairdresser."], ["Norb", "So how's she getting to bowling? It's every week."], ["Norb", "There's something under the visor. It's a parking permit. It's round. It's purple."], ["Norb", "\"MILD STREET. GUEST. NO HOVERING.\""], ["Norb", "There's no Mild Street in Pudding Falls. I've got every street on a map. ALL of them."]])
	_found("bp_car")


func _ida() -> void:
	if G.did("bp_ida"):
		g.bark("She's already gone back to her page. I'm ON it.")
		return
	await talk([["Norb", "Mrs. Hendershot. I need everything you've got on Barbara Plunkett."], ["Mrs. Hendershot", "That's your mother, dear."], ["Norb", "I KNOW that. That's why I'm worried."], ["Mrs. Hendershot", "Thursdays. Twenty four minutes past seven, she goes out, with a casserole. Twenty past ten, she's back. No casserole."], ["Norb", "And where does it go?"], ["Mrs. Hendershot", "I've always assumed somebody eats it."]])
	var i := await pick("bp_ida", ["\"For THIRTY YEARS?\"", "\"Why did nobody TELL me?\"", "\"Does she ever look back?\""])
	await talk([[["Mrs. Hendershot", "She's a very good cook."]], [["Mrs. Hendershot", "You'd have had to come outside, dear."]], [["Mrs. Hendershot", "Every time. At your window. Then she goes."], ["Norb", "...Checking she's not being followed."], ["Mrs. Hendershot", "I expect that's it, dear."]]][i])
	await talk([["Mrs. Hendershot", "There's four left in the tin, dear."], ["Norb", "Four what?"], ["Mrs. Hendershot", "...It doesn't matter. You're busy. Go on."]])
	_found("bp_ida")


func _quill() -> void:
	if G.did("bp_quill"):
		g.bark("She's put a finger to her lips. It's her whole answer.")
		return
	await talk([["Norb", "Ms. Quill. My mother. What does she read?"], ["Ms. Quill", "That's private, Mr. Plunkett."], ["Norb", "I'm her next of kin."], ["Ms. Quill", "She's had the same book out since 1989. She renews it every three weeks. She brings it in to show me it's clean."], ["Norb", "What book?"], ["Ms. Quill", "\"So You're Having Company.\""], ["Norb", "The COMPANY, Ms. Quill. That's what they call the CIA."], ["Ms. Quill", "It's mostly about napkins."], ["Norb", "That's how DEEP it goes."]])
	_found("bp_quill")


func _dale() -> void:
	if G.did("bp_dale"):
		g.bark("He's ironing the folder again. He says it's how she'd want it.")
		return
	await talk([["Norb", "Sheriff. Has my mother got a record?"], ["Sheriff Buckley", "Barb? It's the cleanest one I've got. I lent it to her. She sent it back ironed."], ["Norb", "There's got to be something."], ["Sheriff Buckley", "There's one call. 1989. She reported her old car missing. Then she called back, and said not to worry. They'd only wanted to look at it."], ["Norb", "Who'd only wanted to look at it?"], ["Sheriff Buckley", "I wrote down \"friends\"."]])
	if not G.looked.has("sketch"):
		await talk([["Sheriff Buckley", "I did ask her what they looked like. She went on for two pages. I never got around to the drawing."], ["Norb", "Give me the pencil."]])
		await g.play(FirstGames.play("likeness"))
		G.looked["sketch"] = true
		await talk([["Norb", "Dale. That's an alien."], ["Sheriff Buckley", "I put \"out of towner\"."], ["Norb", "And this isn't a description. It's two pages of compliments."], ["Sheriff Buckley", "She does that. You should see what she wrote about the fella who backed into her."]])
	if int(G.looked.get("framed", 0)) > 1: await talk([["Sheriff Buckley", "And I've been looking at those photographs of yours. In the GOOD drawer."], ["Norb", "FINALLY. The gnomes? The mailbox?"], ["Sheriff Buckley", "Your mother's in every one, son. Behind it. Holding a dish."], ["Norb", "...I took those myself. I was looking right AT them."]])
	var i := await pick("bp_dale", ["\"And you never DREW it?\"", "\"And you BELIEVED her?\"", "\"What if they've gotten to HER?\""])
	await talk([[["Sheriff Buckley", "She'd brought a pie, Norbert."]], [["Sheriff Buckley", "Son, if your mother told me I was a teapot, I'd find somewhere to pour."]], [["Sheriff Buckley", "Then they're lucky to have her."], ["Norb", "...That isn't the POINT, Dale."]]][i])
	_found("bp_dale")


func _listen() -> void:
	await talk([[null, "ring"], ["Norb", "One o'clock. There it goes. She lets it ring five times. She ALWAYS lets it ring five times."], ["Norb", "I've got a glass. I've got a stepladder. It's got one step."]])
	s.score("clues")
	var sc := await g.play(Eaves.new())
	await talk([["Norb", "\"He doesn't suspect a thing.\" \"Same as always. The staff door.\""] if sc > 0.45 else ["Norb", "\"He doesn't inspect a swing.\" \"Tame as hallways. The giraffe door.\" ...It's in code."], ["Norb", "And she's bringing the tuna."], ["Norb", "You don't bring tuna to a hostage situation. You bring tuna to a meeting."], ["Norb", "My own mother. She's not in trouble. Nobody's MAKING her."], ["Norb", "...She's the HOSTESS."],
		["Mom", "NORBERT! Why's there a ring on my floor?"], ["Norb", "...The mail comes at two. The phone company writes everything down."]])
	s.done("bp_heard")


# ================================================================ the museum

func _hall() -> void:
	if G.place != "home": return
	var p := g.place
	if not p.things.has("bp_chair"):
		p.put("armchair", 17.6, 17.6, 0, {"c": "8a5a3a"}, Places.u("bp_chair", "Exhibit: Human At Rest", "\"HUMAN AT REST. THE HUMAN HAS GONE TO LUNCH.\"", {"reach": 1.7}))
		p.put("bulblamp", 18.9, 17.2, 0, {}, {"id": "bp_lamp", "free": true})
		p.put("rug", 17.7, 18.2, 0, {"w": 2.8, "d": 1.9, "c": "7a4a3a"}, {"id": "bp_rug", "free": true})
		p._mark_paths()
	if G.did("exhibited"): return
	_put("Guard", 14.6, 19.8, 180, "arms")


func _raid() -> void:
	if g.place.folk.has("Guard"): g.cam((g.norb.position + g.place.folk["Guard"].position) / 2.0 + Vector3(1.6, 0, 1.6), 9.0) # him in the doorway, and nobody under the words
	await talk([[null, "alert"], ["Guard", "ATTENTION. ROUTINE ELBOW INSPECTION. EVERYBODY PLEASE HAVE ALL FOUR ELBOWS READY."], ["Norb", "I've got two. I've got two, and one of them clicks."], ["Guard", "WE WILL NOT BE INSPECTING THE EXHIBITS. THEY HAVE BEEN THROUGH ENOUGH."], [func() -> void: g.cam(Vector3(17.6, 0, 18.4), 9.0)], ["Norb", "There's an armchair over there. \"HUMAN AT REST.\" And it's empty."], ["Norb", "I've done ELEVEN YEARS of this. For nothing. I'd have done it for a frame."]])
	g.cam_back() # he walks over to the armchair by himself


func _exhibit() -> void:
	g.lock()
	await g.ui.fade(1.0, 0.5)
	for w: String in ["Guard"] + Story.CLASS: if g.place.folk.has(w): g.place.drop(w)
	g.norb.position = Vector3(17.6, 0, 17.75)
	g.norb.turn(0.0, true)
	g.norb.pose = "sit"
	_put(GUIDE, 16.0, 19.4, 150, "point")
	_put("Tourist", 17.4, 20.0, 180)
	_put("Other Tourist", 18.4, 20.1, 190)
	_put("Little Vleem", 19.4, 19.4, 220)
	await g.ui.fade(0.0, 0.6)
	g.loose()
	await talk([[GUIDE, "AND THIS WAY, PLEASE. DO NOT LEAN ON THE PAST."], [GUIDE, "HERE WE HAVE THE HUMAN AT REST. PLEASE NOTE THAT IT IS NOT REAL. YOU CAN TELL FROM THE HAT."], ["Norb", "(I'm not going to move. I'm not going to speak. How hard can that be?)"], [GUIDE, "I WILL NOW EXPLAIN IT."], ["Norb", "(...Oh, no.)"]])
	var sc := await g.play(Tongue.new())
	await talk([["Tourist", "IT IS VERY LIFELIKE. IT HAS CRUMBS."], ["Other Tourist", "IT SPOKE." if sc < 0.7 else "ITS EYE IS TWITCHING. WHAT WORKMANSHIP."], [GUIDE, "THAT IS THE AUDIO GUIDE. IT IS VERY RUDE. WE HAVE ASKED FOR A NEW ONE." if sc < 0.7 else "THAT IS THE HEATING."], [GUIDE, "ON TO THE PARKING LOT, PLEASE. IT IS THE LARGEST ROOM IN THE MUSEUM."]])
	g.lock()
	for w: String in [GUIDE, "Tourist", "Other Tourist"]: # off to the parking lot, in single file
		var p: Person = g.place.folk[w]
		p.pose = "stand"
		p.speed = 1.6
		p.face_to(p.position + Vector3(-3, 0, 0))
		p.create_tween().tween_property(p, "position", p.position + Vector3(-3.2, 0, 0), 2.0)
	await g.wait(2.0)
	for w: String in [GUIDE, "Tourist", "Other Tourist"]: g.place.folk[w].speed = 0.0
	g.loose()
	await talk([["Little Vleem", "YOU BLINKED."], ["Norb", "..."], ["Little Vleem", "ARE YOU REAL?"]])
	var i := await pick("exhibit", ["\"No.\"", "\"Are YOU?\"", "\"It's a trilby.\""])
	await talk([[["Little Vleem", "OKAY."], ["Little Vleem", "I AM NOT SUPPOSED TO TALK TO REAL ONES. SO THAT IS GOOD."]], [["Little Vleem", "I THINK SO. I HAVE A LUNCHBOX."], ["Norb", "That's better proof than I'VE got."]], [["Little Vleem", "I KNOW. THE BRIM IS NARROW."], ["Norb", "...You're going to go FAR, kid."]]][i])
	await talk([["Little Vleem", "THERE IS A SLOT. IT SAYS \"PLEASE GIVE\"."], [null, "item"], ["Little Vleem", "THAT IS FOR YOUR LUNCH."], ["Norb", "...I did a whole shift for Wanda, for eleven dollars. This one, I did SITTING DOWN."], ["Norb", "Right. Mild Street. There WAS a Mild Street. It just wasn't on my map."]])
	Purse.earn(g, 5, "For my lunch. From somebody with a lunchbox.")
	g.norb.pose = "stand"
	g.norb.position = Vector3(17.6, 0, 19.0)
	g.cam_back()
	s.done("exhibited")


# ================================================================ small games

class Eaves extends Mini:
	## She walks about while she talks. The glass has to be right under her, or he writes down something else.
	const SAID := [["No, he's asleep. He's always asleep.", "No, he's a sheep. He's always a sheep."], ["They gave him the pickle.", "They gave him a nickel."], ["He doesn't suspect a thing.", "He doesn't inspect a swing."], ["I'll bring the tuna. You do the table.", "I'll sing the tuna. You do the cable."],
		["Same as always. The staff door.", "Tame as hallways. The giraffe door."], ["I haven't told him. He'd want to bring his hat.", "I haven't sold him. He'd want to ring his cat."], ["I've got to go. The floor's breathing.", "I've got a goat. The door's leaving."]]
	var x := 0.5
	var mom := 0.5
	var aim := 0.3
	var rest := 0.0
	var n := 0
	var at := 0.0
	var near := 0.0
	var good := 0
	var notes: Array = []
	var foot := 0.0
	var dust: Array = []
	var gap := 1.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		var push := Input.get_axis("g_left", "g_right")
		if absf(push) > 0.15: x = clampf(x + push * dt * 0.62, 0.0, 1.0)
		elif Input.get_last_mouse_velocity().length() > 4.0: x = move_toward(x, clampf((get_local_mouse_position().x - area.position.x - 70.0) / 740.0, 0.0, 1.0), dt * 0.95)
		if rest > 0.0: rest -= dt
		else:
			mom = move_toward(mom, aim, dt * Settings.by(0.15, 0.21))
			foot += dt
			if foot > 0.34:
				foot = 0.0
				Sound.play("step", -12.0)
				dust.append([mom, 0.0])
			if absf(mom - aim) < 0.01:
				rest = randf_range(0.3, 1.1)
				aim = fmod(mom + randf_range(0.25, 0.7), 1.0)
		for d: Array in dust: d[1] += dt
		dust = dust.filter(func(d: Array) -> bool: return d[1] < 1.3)
		if gap > 0.0:
			gap -= dt
			return
		at += dt / 4.2
		near += dt / 4.2 * float(absf(x - mom) < Settings.by(0.17, 0.125))
		if at >= 1.0:
			var got := near > 0.5
			good += int(got)
			notes.append(SAID[n][0 if got else 1])
			Sound.play("clue" if got else "tick", -8.0)
			n += 1
			at = 0.0
			near = 0.0
			gap = 0.7
			if n >= SAID.size():
				n = SAID.size() - 1
				at = 1.0
				end(maxf(0.2, good / float(SAID.size())), 1.4)

	var up_: Scenery
	var down_: Scenery
	var last_ := 0.5
	var way_ := 1.0

	func _house() -> void:
		up_ = Scenery.new(self, Vector2(840, 84), 46) # the kitchen, from the ankles down
		up_.wall(Color("7e9a94"), 14, Color("4a5652")).ground(Color("a88a68"), 5)
		for i in 3: up_.prop("counter", 40 + i * 92, 54, {"c": "8a6a4a"}, 0.0, 1.22)
		up_.prop("fridge", 640, 54)
		up_.prop("stove", 738, 54)
		up_.prop("chair", 440, 60, {}, 30)
		down_ = Scenery.new(self, Vector2(840, 166), 200, {"tilt": 6.0, "dim": 0.5}) # and the basement, under the boards
		down_.wall(Color("6a625c"), 13)
		down_.m.box(down_.wall_at(420, 12, 0.6), Vector3(11.6, 0.34, 1.2), Color("7a5638"), 1)
		for i in 13: down_.m.box(down_.wall_at(30 + i * 65, 30, 0.9), Vector3(0.12, 0.26, 0.6), Color("5e4028"), 1)
		down_.m.bar(down_.wall_at(-10, 58, 0.2), down_.wall_at(850, 58, 0.2), 0.07, Color("a8683a")).bar(down_.wall_at(640, 58, 0.2), down_.wall_at(640, 190, 0.2), 0.07, Color("a8683a"))
		down_.panel(Rect2(90, 84, 120, 66), Color("b8925e"), 0, 0.04)
		for i in 5: down_.panel(Rect2(98 + (i % 3) * 36, 90 + i / 3 * 28, 28, 22), [Color("e8e0cc"), Color("d8c8a0"), Color("c8d8e0")][i % 3], 0, 0.06)

	func _draw() -> void:
		frame("THROUGH THE CEILING", "Left and right. Keep the glass right under her. She wanders.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 250))
		if up_ == null: _house()
		down_.show(self, r.position + Vector2(0, 84))
		up_.show(self, r.position)
		var hx := r.position.x + 50 + mom * 740
		var went := mom - last_
		if rest <= 0.0 and absf(went) > 0.0001: way_ = signf(went)
		last_ = mom
		Dolls.draw(self, "Mom", Vector2(hx, r.position.y + 72), 1.5, {"face": way_ * (0.4 if rest > 0.0 else 1.0), "walk": 1.2 if rest <= 0.0 else 0.0, "clip": Rect2(r.position, Vector2(840, 84))})
		for d: Array in dust: for k in 3: draw_circle(Vector2(r.position.x + 50 + float(d[0]) * 740 + (k - 1) * 9, r.position.y + 114 + float(d[1]) * (60 + k * 26)), 2.6, Color("e8dcc0", 0.8 - float(d[1]) * 0.6))
		var gx := r.position.x + 50 + x * 740
		var close := clampf(1.0 - absf(x - mom) * 5.0, 0.0, 1.0)
		draw_colored_polygon(PackedVector2Array([Vector2(gx - 24, r.position.y + 111), Vector2(gx + 24, r.position.y + 111), Vector2(gx + 17, r.position.y + 164), Vector2(gx - 17, r.position.y + 164)]), Color("bfe8f0", 0.55))
		for k in 3: if close > 0.25 + k * 0.25: draw_arc(Vector2(gx, r.position.y + 111), 36 + k * 13, PI * 0.12, PI * 0.88, 20, Color(UI.GREEN, 0.9 - k * 0.2), 3)
		Dolls.bust(self, "Norb", Vector2(gx, r.position.y + 210), 25.0, {"nod": -0.45, "gaze": Vector2(0, 1), "clip": r})
		edges(r)
		var pad := Rect2(area.position + Vector2(20, 318), Vector2(840, 148))
		draw_rect(pad, Color("f4eec8"))
		for i in mini(4, notes.size()): text(pad.position + Vector2(18, 30 + i * 28), "\"%s\"" % notes[notes.size() - mini(4, notes.size()) + i], 22, Color("2a3a6a"), Kit.hand)
		if gap <= 0.0 and not ended:
			var line: String = SAID[n][0 if absf(x - mom) < Settings.by(0.17, 0.125) else 1]
			text(pad.position + Vector2(18, 142), line.substr(0, int(line.length() * at)) + "_", 22, Color("1a1a20") if close > 0.35 else Color("9a907a"), Kit.hand)


class Tongue extends Mini:
	## Everything the guide says is wrong. Hold to bite his tongue. Nobody can hold their breath for ever: let go when nobody's looking.
	const SAYS := ["THE HUMAN SITS IN FRONT OF A SMALL WINDOW. THE WINDOW SHOUTS AT IT.", "THIS IS A FORK. IT IS FOR COMBING THE MOUTH.", "HUMANS SHAKE HANDS, TO CHECK THEY ARE STILL ATTACHED.", "A DOG IS A SMALL HORSE THAT HAS GIVEN UP.", "THEY HAVE A SPARE EARTH. IT IS CALLED THE MOON.", "THEY SLEEP FOR EIGHT HOURS, AS NOBODY HAS TOLD THEM TO STOP.", "AND ON ITS HEAD, OF COURSE, IT IS WEARING A FEDORA."]
	const ITCH := ["It's a television.", "It's a fork. It's for food.", "It's a greeting.", "It's a WOLF that LIKES us.", "It's not a spare.", "It's more like eleven.", "It's a trilby. It's a TRILBY. IT'S A..."]
	var n := 0
	var at := 0.0
	var urge := 0.15
	var air := 1.0
	var look := false # is anybody looking at him?
	var turn := 1.6
	var out := 0
	var cry := 0.0
	var word := ""
	var held := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.4: return
		cry = maxf(0.0, cry - dt)
		if cry > 0.0: return
		var hold := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		turn -= dt
		if turn <= 0.0:
			look = not look
			turn = randf_range(1.6, 2.6) if look else randf_range(1.2, 2.0)
		at += dt / 4.4
		urge += dt * ((-0.42 if air > 0.0 else 0.1) if hold else Settings.by(0.2, 0.3) + n * 0.03)
		if held and not hold: urge += 0.07 # it nearly gets out, every time he lets go
		held = hold
		air = clampf(air + dt * (-0.26 if hold else 0.62), 0.0, 1.0)
		urge = maxf(0.0, urge)
		if urge >= 1.0: _burst("Well, actually...")
		elif air <= 0.0 and hold: _burst("*GASP*")
		elif not hold and look and air < 0.55: _burst("*WHEEZE*") # that's a very loud breath
		if at >= 1.0:
			at = 0.0
			n += 1
			urge = minf(0.75, urge + 0.12)
			if n >= SAYS.size():
				n = SAYS.size() - 1
				at = 1.0
				end(clampf(1.0 - out * 0.17, 0.2, 1.0), 1.2)

	func _burst(w: String) -> void:
		out += 1
		word = w
		cry = 1.3
		urge = 0.1
		air = 1.0
		look = false
		turn = 1.6
		Sound.play("slam", -4.0)

	var museum: Scenery

	func _draw() -> void:
		frame("DON'T CORRECT THEM", "Hold %s to bite his tongue. Breathe when they're NOT looking." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 300))
		if museum == null:
			museum = Scenery.new(self, r.size, 206, {"dim": 0.8})
			museum.wall(Color("8a7aa0"), 10, Color("4a4058")).ground(Color("6a6080"), 11)
			museum.m.box(museum.floor_at(420, 250) + Vector3(0, 0.1, 0), Vector3(3.5, 0.2, 1.6), Color("5a4a70"))
			museum.panel(Rect2(300, 40, 240, 166), Color("c4b8d4"), 8, 0.04)
			for x: float in [300.0, 540.0]: museum.m.box(museum.wall_at(x, 122, 0.12), Vector3(0.1, 2.5, 0.2), Color("d8b050"))
			museum.m.box(museum.wall_at(420, 40, 0.14), Vector3(3.3, 0.1, 0.24), Color("d8b050"))
			for x: float in [230.0, 610.0]: # so nobody touches him
				museum.m.bar(museum.floor_at(x, 262), museum.floor_at(x, 262) + Vector3(0, 0.9, 0), 0.04, Color("d8b050")).ball(museum.floor_at(x, 262) + Vector3(0, 0.95, 0), Vector3.ONE * 0.09, Color("d8b050")).cyl(museum.floor_at(x, 262), 0.2, 0.16, 0.06, Color("d8b050"))
		museum.show(self, r.position)
		var c := r.position + Vector2(420, 150) + Vector2(sin(t * 41.0), cos(t * 37.0)) * maxf(0.0, urge - 0.5) * 9.0
		var red := Color.WHITE.lerp(Color("ff8a8a"), clampf(urge * 0.8, 0, 1)).lerp(Color("9aa8f0"), (1.0 - air) * 0.6)
		Dolls.bust(self, "Norb", c + Vector2(0, 6), 52.0, {"tint": red, "lids": 1.0, "gape": 1.0 if cry > 0.0 else 0.0, "gaze": Vector2(sin(t * 30.0) * 0.06 if urge > 0.7 else 0.001, 0.0), "clip": Rect2(r.position + Vector2(303, 43), Vector2(234, 254))})
		for k in 3: # the visitors: eyes this way, or that way
			var v := r.position + Vector2(100 + k * 60 if k < 2 else 726, 190 + (k % 2) * 22)
			Dolls.bust(self, ["Tourist", "Other Tourist", "Little Vleem"][k], v, 24.0, {"face": 1.0 if k < 2 else -1.0, "turn": 40.0 if look or cry > 0.0 else 150.0, "clip": r})
		draw_rect(Rect2(r.position, Vector2(840, 37)) if Settings.large else Rect2(r.position + Vector2(6, 4), Vector2(290, 30)), Color(0.05, 0.05, 0.06, 0.86))
		text(r.position + Vector2(16, 26), "THEY'RE LOOKING." if look else "They're looking at the sign.", 20, Color("e8604a") if look else UI.GREEN, Kit.bold)
		var line: String = SAYS[n]
		var shown := line.substr(0, int(line.length() * minf(1.0, at * 1.8)))
		draw_rect(Rect2(area.position + Vector2(20, 366), Vector2(840, 44)), Color("14181c")); middle(area.position + Vector2(440, 396), shown, 21, Color("b8f0a0"), Kit.bold)
		if urge > 0.35 or cry > 0.0:
			var w: String = word if cry > 0.0 else ITCH[n]
			var seen := 1.0 if cry > 0.0 else clampf(urge * 1.4 - 0.3, 0.0, 1.0)
			var wide := Kit.hand.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 24
			draw_rect(Rect2(r.position + Vector2(568 - wide / 2, 4), Vector2(wide, 32)), Color(0.05, 0.05, 0.06, 0.86 * seen))
			middle(r.position + Vector2(568, 28), w, 24, Color("fff0a0", seen), Kit.hand)
		for q: Array in [["THE URGE", urge, Color("e8604a") if urge > 0.7 else UI.AMBER, 20], ["AIR", air, Color("8ac8f0") if air > 0.3 else Color("e8604a"), 450]]:
			var b := Rect2(area.position + Vector2(q[3] + 96, 424), Vector2(314, 22))
			text(area.position + Vector2(q[3], 442), q[0], 19, UI.TEXT, Kit.bold); draw_rect(b, Color("22262a")); draw_rect(Rect2(b.position, Vector2(b.size.x * clampf(q[1], 0, 1), 22)), q[2])
