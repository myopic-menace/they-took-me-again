class_name Standing
extends RefCounted
## What closing a case is worth: Good Boy Points, credibility, and one card that says so, in place of a string of notices.
## Credibility is G.cred, which nearly everything he does has always added to. It's never spent. A rank comes with every so many.
##
## Extras.box("standing"): "rank" the last one he was told about, "cards" how many have said what it's all for, "told" {"points",
## "cred", "cash": he's been told what that one's for}, "hush" when somebody in the street may next say something.

## [how much, what he's called, what comes with it, what he says]. Ranks only ever go on the end.
const RANKS := [
	[0, "A Man In A Basement", "", ""],
	[20, "A Man With A Folder", "There's a brass plate on his filing cabinet.", "I've got a plate. You can't argue with a plate. It's screwed on."],
	[60, "Heard Of, Locally", "People in town say hello, about his work.", "Somebody knew my name today. My REAL one. I stood up straighter."],
	[120, "Taken Half Seriously", "A press hat. It's on his shelf, with the others.", "It says PRESS on it. I've pressed it. It doesn't do anything. It's an honor."],
	[200, "Quoted In The Post", "There's a framed page over the cabinet.", "They quoted me. They got it right. I've read it six times, in case it changed."],
	[300, "The Local Expert", "People tire him out 10% less.", "It's easier, when they already know who you are. I don't have to do the beginning."],
	[420, "The Authority", "Every case he closes pays 1 more Good Boy Point.", "The Authority. On what? They didn't say. So: EVERYTHING."],
]
const GOLD := Color("ffd05a")
## What each thing he gets is for, wherever it's shown. The card has room for no more than this.
const FOR := {"points": "For rewards on Mom's chart", "cred": "Fills up to his next rank", "cash": "For the shops in town", "detect": "Each case earns more credibility"}
const CARDS := 2 # how many cards say so
const HATS := [["cr_press", "The Press Hat", "There's a card in the band. It says press. People tell you things. Mostly the time.", "won"]]
const HELLO := {
	2: ["Aren't you the one with the folder?", "Found anything good today?", "My cousin says you found something out. Good for you, dear.", "You're the detective. From Maple Street."],
	4: ["I read about you. I cut it out, and put it on the fridge.", "They spelled your name right, in the Post. They never spell mine right.", "You look taller in the paper.", "I had a mystery once. I should've called you."],
	6: ["Ask him. He'd know.", "If you say it was the wind, then it was the wind.", "We've started locking the door. And then we thought, well, he'd find out who.", "My boy wants to be you for Halloween. He's got the hat."],
}
## The same, from people who've known him for years: they don't need telling who he is.
const KNOWS := {
	"Mom, out": {2: ["There's my detective. Did you eat?", "I've told the whole aisle, hon. They were very nice about it."], 4: ["You were in the paper, sweetie! I bought six.", "They used the picture with your chin up. I sent them that one."], 6: ["A lady at the store asked me how I did it. I said, \"Did what, hon?\"", "People stop me now. They say, \"You're his mother.\" I say yes."]},
	"Mrs. Hendershot": {2: ["I've started a page for you, dear. You had a line before.", "I had you down as \"wandering.\" I've put \"working.\""], 4: ["I've saved the clipping, dear. There's a coupon on the back I wanted.", "They had you at five foot ten. I've written to them."], 6: ["People ask ME about YOU now, dear. I charge a cookie.", "I don't need the binoculars for you any more. You wave."]},
	"Wanda": {2: ["Folks at the counter are asking about you, hon. Good asking.", "There's a detective in town, I hear. He owes me for a coffee."], 4: ["I've taped you up by the register, sugar. Next to the health certificate.", "You're good for business, hon. They come in to look at your booth."], 6: ["I had a man drive in from Zanesville to sit near your seat, hon.", "You ever get too grand for the corner booth, sugar, I'll know."]},
	"Sheriff Buckley": {2: ["Somebody asked me for you today, son. I said I'd see if you were in.", "You're making me look busy, Norbert. I don't care for it."], 4: ["You beat me to page one, son. I was on page six. With a raccoon.", "I cut your write-up out. It's in the good drawer."], 6: ["They called my office, son, and asked for yours.", "I've had cards made. They've got my name on, and then \"or Norbert\"."]},
	"Gus": {2: ["Fella asked me about you. I said, \"Yep.\"", "Your name came up at the feed store. Nobody put it back."], 4: ["Read your write-up to the cows. Two of 'em stood up.", "You were in the paper. Good likeness of the hat."], 6: ["Named a calf after you. She's into everything.", "Had a man ask what you're like. I thought about it till Thursday. \"Thorough,\" I said."]},
	"Kiran": {2: ["People come in and ask what you bought. I've had to say nothing.", "So you're kind of a thing now. Huh."], 4: ["You're in the paper. You're wearing the same coat in the paper.", "I read it. They left out the part where you touch everything."], 6: ["Somebody asked for \"the camera he used.\" I sold two.", "I tell people I knew you when you had eleven dollars."]},
	"Ms. Quill": {2: ["You've been asked for at the desk, Mr. Plunkett. Quietly.", "I've made you a card, Mr. Plunkett. Under \"P\". Under \"Persistent\"."], 4: ["You're on microfilm, Mr. Plunkett. As of this morning.", "I've filed the article. It only needed one correction."], 6: ["You're a subject heading now, Mr. Plunkett. I had to order the little tab.", "Somebody shushed ME today. They were reading about you."]},
	"Dot": {2: ["Heard you're good at it. Don't look at my shelves.", "Guy came in asking for the detective. I sold him gum."], 4: ["You're in the paper. You're holding one of my hot dogs.", "I've got nine of you left. You go faster than the crossword."], 6: ["I put a sign up. \"HE SHOPS HERE.\" You could, you know.", "Truckers ask for you. I say you're out back. You usually are."]},
	"Regular Steve": {2: ["I HAVE HEARD YOUR NAME FROM A MOUTH THAT WAS NOT MINE.", "YOU ARE BECOMING KNOWN. I AM TRYING NOT TO."], 4: ["YOU ARE IN THE NEWSPAPER. I LOOKED INSIDE. YOU WERE FLAT.", "I HAVE PUT YOUR PICTURE ON MY COLD BOX, AS ONE DOES."], 6: ["I TOLD A STRANGER THAT I KNOW YOU. HE LET ME GO FIRST.", "WHEN PEOPLE ASK WHAT IS NORMAL, I POINT AT YOU."]},
	"Brad": {2: ["Bro. A guy asked me if I was you. ME.", "You're getting comments, bro. Good ones. It's weird."], 4: ["Page one? I've got forty thousand subscribers, and I've never had page one.", "Bro, they spelled \"debunked\" wrong. But they spelled YOU right."], 6: ["I put you in my intro, bro. For four seconds.", "People ask if we're friends. I say it's complicated. Then I say yes."]},
	"Some Kid": {2: ["I told my teacher I know you. She said, \"Who?\" I told her.", "Do you get a badge? Can I see it? Can I hold it?"], 4: ["I did my report on you! I got a B. She wanted more dates.", "You're on our fridge! You're under the magnet that's a pickle!"], 6: ["I'm being you for Halloween! My mom's already tired of it!", "There's four of you at recess now. I'm the REAL one."]},
	"One Peterson": {2: ["He says he taught you everything. He's never met a clue.", "Folks keep asking which side of the street you're on. Mine."], 4: ["I've framed your article. My brother framed his crooked.", "They quoted my brother. He said what I said."], 6: ["We've agreed on something, for once. It's you. Don't tell him.", "Ask Norbert, I say. Then he says it, louder."]},
	"The Other Peterson": {2: ["My brother's telling people he knows you. I know you better.", "I said you'd do it. He'll say he said it."], 4: ["Read about you. Twice. My brother only read it once.", "I'm the one in the back of your photo. He'll tell you it's him."], 6: ["If you say the rake was mine, then it's mine. People would listen.", "We've agreed on something, for once. It's you. Don't tell him I said."]},
}
## Who doesn't say hello: they don't talk, they aren't from here, or they're him.
const HUSHED := ["Mime", "oose", "Cow", "Norb", "Zib", "Plorb", "Blorb", "Vleem", "Gleeb"]
const FACTS := [
	"\"Clue\" used to mean a ball of string. You followed it out of a maze. I've got BOTH kinds.",
	"The first detective agency in France was run by a man who'd been in prison. He knew everybody already.",
	"Filing cabinets go back to the 1890s. Before that, people folded things. And LOST them.",
	"A manila folder's named after Manila. It was made out of rope. Old rope, off ships.",
	["basement", "I close a case, and the folder goes on the pile. The pile's the only thing down here that's ever finished."],
]


static func box() -> Dictionary: return Extras.box("standing")


static func rank() -> int:
	var n := 0
	for i in RANKS.size(): if G.cred >= int(RANKS[i][0]): n = i
	return n


static func name_of() -> String: return RANKS[rank()][1]


## How far along he is to the next one, from 0 to 1.
static func along(cred: int) -> float:
	var n := 0
	for i in RANKS.size(): if cred >= int(RANKS[i][0]): n = i
	return 1.0 if n + 1 >= RANKS.size() else inverse_lerp(float(RANKS[n][0]), float(RANKS[n + 1][0]), float(cred))


## How fast people tire him out.
static func people_() -> float: return 0.9 if rank() >= 5 else 1.0


## Good Boy Points for closing this one. A long one's worth more.
static func pays(id: String) -> int: return (1 if Cases.part(id) == 1 else 2) + (1 if rank() >= 6 else 0)


## If he's gone up, this is the one he's got to now, and he gets whatever comes with it. A save from before there were any goes
## straight to where it ought to be, and is only told once.
static func risen() -> int:
	var was := int(box().get("rank", 0))
	var n := rank()
	if n <= was: return 0
	box()["rank"] = n
	if n >= 3 and "cr_press" not in G.owned: G.owned.append("cr_press")
	return n


# ================================================================ closing a case

## Everything he gets for it, and then the card.
static func close(s: Story, c: Dictionary, first: bool) -> void:
	var o := {"c": c, "first": first, "points": pays(c.id) + (1 if first else 0), "loose": "LOOSE END"}
	var ends := s.ends().size()
	if Np.knew(c.end) != "": o.loose = "LOOSE END. I KNOW THIS ONE"
	elif s.ENDS.has(c.id) and not G.cases.has("last") and ends > 1: o.loose = "LOOSE END. THAT'S %d, UP ON THE BOARD" % ends
	var skill := Traits.level("detect")
	Traits.learn("detect", 10.0, false)
	o["cred"] = 5 + (2 if first else 0) + Traits.level("detect")
	o["level"] = Traits.level("detect") if Traits.level("detect") > skill else 0
	o["keep"] = bool(c.has("gift") and c.gift not in G.owned)
	if o.keep: G.owned.append(c.gift)
	o["paper"] = Cases.closed() == 1
	o["cash"] = Purse.fee(s.g, c, first)
	o["from"] = Fresh.of(Purse.FROM)
	var had := Purse.cash()
	Purse.earn(null, int(o.cash)) # it's on the card, so it doesn't need a notice too
	G.points += int(o.points)
	G.cred += int(o.cred)
	o["rank"] = risen()
	Said.note("Notice", "CASE CLOSED: %s. %s" % [c.title, c.truth], UI.AMBER)
	Said.note("Notice", "%s: %s" % [str(o.loose).capitalize(), c.end], Color("ff8a7a"))
	G.save()
	Sound.play("win")
	o["why"] = int(box().get("cards", 0)) < CARDS
	if o.why:
		box()["cards"] = int(box().get("cards", 0)) + 1
		for k: String in WHERE: told()[k] = 1
	await s.g.play(Card.new(o))
	Purse.enough(s.g, had)
	Purse.earn(s.g, Purse.late(), "The Post went back and counted. It's for all the other ones.")
	G.save()
	if o.rank > 0: s.g.bark(RANKS[o.rank][3])


## The end of a chapter. He never sees who does it.
static func chapter() -> void:
	if G.special != "": return
	G.points += 2
	Pace.later("+2 Good Boy Points", "They're on Mom's chart, in the kitchen.", UI.AMBER)


class Card extends Mini:
	## One sheet of paper: what it was, what's left over, and what he got for it.
	var wide_ := 840.0 if Settings.large else 640.0
	const INK := Color("2a2420")
	const RED := Color("a83028")
	const GREEN := Color("2f6a38")
	var tall := 0.0
	var stickers: Texture2D = Art.pic("stickers")

	func _init(o_ := {}) -> void:
		super(o_)
		page_only = true

	func begin() -> void:
		tall = lay(false)

	func auto() -> void: end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			Sound.play("item")
			end()

	func step(_dt: float) -> void: queue_redraw()

	func top() -> Vector2: return area.get_center() - Vector2(wide_, tall) / 2.0

	func _say(y: float, f: Font, s: String, px: int, c: Color, wide: float, draws: bool, x := 26.0) -> float:
		if draws: draw_multiline_string(f, top() + Vector2(x, y + f.get_ascent(px)), s, HORIZONTAL_ALIGNMENT_LEFT, wide, px, -1, c)
		return y + f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, wide, px).y

	## What he got, on one line, and anything that doesn't come with every case under it.
	func got() -> Array:
		var l: Array = ["+%d Good Boy Point%s" % [o.points, "" if o.points == 1 else "s"], "+%d credibility" % o.cred]
		if o.get("why", false):
			l[0] += ": " + FOR.points.to_lower().replace("mom", "Mom")
			l[1] += ": " + FOR.cred.to_lower()
		else: l = ["     ".join(l)]
		if int(o.get("cash", 0)) > 0: l.append("+$%d %s" % [o.cash, FOR.cash.to_lower() if o.get("why", false) else "%s (%s)" % [o.get("from", Purse.FROM[0]), Purse.so_far()]])
		if o.keep: l.append("Something new in his pockets")
		if o.level > 0: l.append("Detecting: level %d%s" % [o.level, ". " + FOR.detect if o.get("why", false) else ""])
		if o.paper: l.append("He's in the paper! The box is on Maple Street.")
		if o.rank > 0: l.append("New rank: %s" % Standing.RANKS[o.rank][1])
		return l

	## Works out how tall it is, or draws it.
	func lay(draws: bool) -> float:
		var c: Dictionary = o.c
		var y := 22.0
		y = _say(y, Kit.bold, "CASE CLOSED", 20, RED, wide_ - 200, draws)
		y = maxf(_say(y, Kit.bold, c.title, 30, INK, wide_ - 200, draws) + 10, 132.0)
		y = _say(y, Kit.hand, c.truth, 23, INK, wide_ - 52, draws) + 10
		y = _say(y, Kit.bold, "LOOSE END", 19, RED, wide_ - 52, draws)
		y = _say(y, Kit.hand, c.end, 22, RED, wide_ - 52, draws) + 10
		if Np.knew(c.end) != "": y = _say(y, Kit.hand, Np.knew(c.end), 24, GREEN, wide_ - 52, draws) + 10
		if draws: draw_line(top() + Vector2(26, y), top() + Vector2(wide_ - 26, y), Color(INK, 0.25), 2.0)
		y += 8
		for s: String in got(): y = _say(y, Kit.bold, s, 21, GREEN, wide_ - 52, draws) + 2
		return y + 18

	func _draw() -> void:
		grow(maxf(600.0, tall + 90.0))
		draw_rect(Rect2(-size, size * 3), Color(0, 0, 0, 0.55 * clampf(t * 5.0, 0.0, 1.0)))
		var r := Rect2(top(), Vector2(wide_, tall))
		draw_rect(Rect2(r.position + Vector2(-8, -16), Vector2(150, 24)), Color("d8bf8a").darkened(0.12)) # the folder it goes in
		draw_rect(r.grow(8), Color("d8bf8a"))
		draw_rect(r, Color("efe8d2"))
		lay(true)
		draw_set_transform(top() + Vector2(wide_ - 84, 78), 0.06)
		draw_texture_rect_region(stickers, Rect2(-54, -54, 108, 108), Art.sticker(o.c.id))
		var hit := clampf((t - 0.15) / 0.18, 0.0, 1.0) # the stamp comes down on it
		if hit > 0.0 and o.first:
			draw_set_transform(top() + Vector2(wide_ - 104, 104), -0.14, Vector2.ONE * lerpf(2.2, 1.0, hit))
			draw_rect(Rect2(-78, -20, 156, 38), Color("efe8d2", 0.85 * hit))
			draw_rect(Rect2(-78, -20, 156, 38), Color(RED, hit), false, 3)
			middle(Vector2(0, 9), "FIRST TRY", 24, Color(RED, hit), Kit.bold)
		draw_set_transform(Vector2.ZERO)
		middle(Vector2(area.get_center().x, r.end.y + 36), "%s: file it" % Controls.key("use"), 21, UI.TEXT)


# ================================================================ where it shows

## The filing cabinet: a folder on top for every case that's closed, a plate on the front, and what's in the frame over it.
static func people(p: Place) -> void:
	if p.key != "basement" or not p.things.has("cabinet"): return
	var want := "%d %d" % [Cases.closed(), rank()]
	if str(p.get_meta("cr_shows", "")) == want: return
	p.set_meta("cr_shows", want)
	var was: Variant = p.get_meta("cr_node") if p.has_meta("cr_node") else null
	if is_instance_valid(was): was.queue_free()
	var at: Vector3 = p.things.cabinet.node.position
	p.set_meta("cr_node", p.put("cr_files", at.x, at.z, 0, {"n": Cases.closed(), "rank": rank()}, {"free": true}))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "cr_files": return false
	m.size = Vector3(0.5, 1.7, 0.6)
	var n := int(o.get("n", 0))
	for i in mini(n, 48):
		var pile := i % 2
		var y := 1.35 + (i / 2) * 0.016
		m.at(Vector3(-0.115 + pile * 0.23 + sin(i * 5.1) * 0.012, y, sin(i * 3.7) * 0.03), Vector3(0, sin(i * 9.3) * 9.0, 0))
		m.box(Vector3.ZERO, Vector3(0.2, 0.013, 0.3), [Color("d8bf8a"), Color("cdb078"), Color("e2cc9c"), Color("c8a868")][(i * 7) % 4])
		if i % 3 == 0: m.box(Vector3(0.0, 0.0, 0.155), Vector3(0.07, 0.012, 0.02), Color("a83028"))
	m.at()
	if int(o.get("rank", 0)) >= 1:
		m.box(Vector3(0, 1.0, 0.325), Vector3(0.36, 0.13, 0.015), Color("d8a840"), 0, 0.15)
		m.say(Vector3(0, 1.0, 0.336), Vector3.ZERO, "N.P.", 0.11, Color("3a2810"))
	if int(o.get("rank", 0)) >= 4:
		m.box(Vector3(0, 2.02, -0.35), Vector3(0.44, 0.54, 0.03), Color("4a3020"))
		m.box(Vector3(0, 2.02, -0.332), Vector3(0.36, 0.46, 0.01), Color("ece4cc"))
		m.box(Vector3(-0.07, 1.98, -0.326), Vector3(0.16, 0.2, 0.006), Color("8a8478"))
		m.say(Vector3(0, 2.18, -0.324), Vector3.ZERO, "LOCAL MAN\nKNOWS", 0.05, Color("1c1814"))
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "cr_press": return false
	var c := Color("8a7a62")
	m.at(Vector3(0, y, -0.01), Vector3(-6, 0, 3)).cyl(Vector3.ZERO, 0.225, 0.215, 0.02, c, 15, 0, 18).cyl(Vector3(0, 0.015, 0), 0.155, 0.125, 0.14, c, 15, 0, 14)
	m.cyl(Vector3(0, 0.02, 0), 0.158, 0.153, 0.035, Color("2c2622"), 0, 0, 14).box(Vector3(0, 0.155, 0), Vector3(0.04, 0.02, 0.2), c.darkened(0.4))
	m.box(Vector3(0.06, 0.075, 0.15), Vector3(0.11, 0.075, 0.012), Color("f4efdc"))
	m.say(Vector3(0.06, 0.075, 0.158), Vector3.ZERO, "PRESS", 0.03, Color("a83028")).at()
	return true


## The three things he collects, where each one goes, and what's worth having it for: for the notices, and for the page in the
## pause menu. Somebody who's had them for hours is told as well, once.
const WHERE := {"points": "Spend them at Mom's chart, in the kitchen.", "cred": "More of it raises his rank. Ranks come with perks.", "cash": "For the shops in town. Cases and odd jobs pay."}
const EVERY := 45.0 # seconds between them
static var _calm := 0.0


static func told() -> Dictionary: return box().get_or_add("told", {})


static func has(k: String) -> int: return G.points if k == "points" else G.cred if k == "cred" else Purse.cash()


static func called(k: String) -> String:
	if k == "points": return "%d Good Boy Point%s" % [G.points, "" if G.points == 1 else "s"]
	return "Credibility: %d" % G.cred if k == "cred" else "$%d" % Purse.cash()


## What the next rank brings, and when.
static func next() -> String:
	return "" if rank() + 1 >= RANKS.size() else "At %d: %s" % [RANKS[rank() + 1][0], RANKS[rank() + 1][2]]


static func _explain(g: Game, dt: float) -> void:
	if told().size() >= WHERE.size() or G.special != "" or G.hero != "Norb": return
	_calm = 0.0 if g.tied() or g.ui.toasts.get_child_count() > 0 or Pace.hush(g.story) else _calm + dt
	if _calm < 6.0 or G.seconds < float(box().get("next", 0.0)): return
	for k: String in WHERE:
		if told().has(k) or has(k) <= 0: continue
		told()[k] = 1
		box()["next"] = G.seconds + EVERY
		g.ui.toast(called(k), WHERE[k], {"points": UI.AMBER, "cred": GOLD, "cash": Purse.GREEN}[k])
		return


static func tick(g: Game, dt: float) -> void:
	if not g.story.cases_open(): return
	_explain(g, dt)
	if not box().has("rank") and rank() > 0 and G.cred > 25: # he'd earned it before anybody was counting
		var n := risen()
		g.ui.toast("Word's got around: \"%s\"" % RANKS[n][1], "There's a hat with it." if n >= 3 else RANKS[n][2], GOLD)
	var up := risen()
	if up > 0:
		Sound.play("win")
		g.ui.toast("New rank: %s" % RANKS[up][1], RANKS[up][2], GOLD)
		g.bark(RANKS[up][3])
	if g.place.key == "basement": people(g.place)
	_hello(g, dt)


## Somebody he passes in the street, once in a while.
static func _hello(g: Game, _dt: float) -> void:
	if rank() < 2 or g.place.key not in ["pudding", "up_town"] or G.seconds < float(box().get("hush", 0.0)) or g.norb.talking > 0.0: return
	for w: String in g.place.folk:
		var who: Person = g.place.folk[w]
		if who == g.norb or w == "Mom" or not who.visible or who.pose == "asleep" or who.talking > 0.0 or who.position.distance_to(g.norb.position) > 3.4: continue
		if HUSHED.any(func(h: String) -> bool: return h in w): continue
		var whose := w if KNOWS.has(w) else w.get_slice(",", 0) # "Some Kid, busy" is still Some Kid
		box()["hush"] = G.seconds + 150.0
		g.bark(Fresh.of(KNOWS.get(whose, HELLO)[rank() / 2 * 2]), who)
		return
