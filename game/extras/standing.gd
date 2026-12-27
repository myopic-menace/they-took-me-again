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
	[700, "Quoted Back At Himself", "The Post pays $3 more for every case.", "A man at the bus stop told me a fact today. It was one of mine. He got it nearly right."],
	[1100, "Asked For By Name", "People tire him out 20% less.", "They don't ask for a detective any more. They ask for Norb. There's only one of those. I've checked."],
	[1600, "The Man In The Basement", "He can run a quarter longer.", "I started out as A man in a basement. Now I'm THE man in the basement. It's one word. It took me the whole town."],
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
static func people_() -> float: return 0.8 if rank() >= 8 else 0.9 if rank() >= 5 else 1.0
static func fee() -> int: return 3 if rank() >= 7 else 0
static func breath() -> float: return 1.25 if rank() >= 9 else 1.0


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
static func close(s: Story, c: Dictionary, first: bool, proof := false) -> void:
	var o := {"c": c, "first": first, "points": pays(c.id) + (1 if first else 0), "loose": "LOOSE END"}
	var ends := s.ends().size()
	if Np.knew(c.end) != "": o.loose = "LOOSE END. I KNOW THIS ONE"
	elif s.ENDS.has(c.id) and not G.cases.has("last") and ends > 1: o.loose = "LOOSE END. THAT'S %d, UP ON THE BOARD" % ends
	var skill := Traits.level("detect")
	Traits.learn("detect", 10.0, false)
	o["cred"] = 5 + (2 if first else 0) + (Proof.FIRST_TIME if proof else 0) + Traits.level("detect") + Gear.cred() + Perks.more("cred")
	o["level"] = Traits.level("detect") if Traits.level("detect") > skill else 0
	o["keep"] = bool(c.has("gift") and c.gift not in G.owned)
	if o.keep: G.owned.append(c.gift)
	o["paper"] = Cases.closed() == 1
	o["clean"] = Clean.shut(c.id, first)
	o["cash"] = Purse.fee(s.g, c, o.clean)
	o["client"] = Clients.pays(c, o.clean)
	o["from"] = Fresh.of(Purse.FROM)
	var had := Purse.cash()
	Purse.earn(null, int(o.cash) + int(o.client)) # it's on the card, so it doesn't need a notice too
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
	## His own folder, open: what it was and what's left over on one page, and what he got for it on the other.
	const WIDE := 1180.0
	const SHEET := 536.0
	const IN := 484.0 # how wide the writing is
	var tall := 0.0 # all of it, with the tab and the line underneath
	var page := 600.0 # one page
	var px := 29 # his handwriting
	var row := 98.0 # how tall one thing he got is
	var across := false # the loose end is on the other page, when there's a lot to say about what it was
	var him: Texture2D = null
	var stickers: Texture2D = Art.pic("stickers")
	var who := ""
	var pic: Texture2D = null
	var rows: Array = [] # [sticker, how much, of what, what it's for]
	var was := 0.0
	var now := 0.0

	func _init(o_ := {}) -> void:
		super(o_)
		page_only = true

	func begin() -> void:
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		who = Card.about(o.c)
		pic = Art.face(who, {}) if who != "" else null
		rows = got()
		now = Standing.along(G.cred)
		was = 0.0 if o.rank > 0 else minf(now, Standing.along(G.cred - int(o.cred)))
		if o.paper: him = Art.face("Norb", {})
		var least := 78.0 if Kit.large <= 1.0 else 88.0
		var more := 102.0 if o.paper else 0.0
		var best := 0.0
		var writes := px
		for side: bool in [false, true]: # whichever leaves the writing biggest
			for i in range(29, 19, -1):
				px = i
				var high := maxf(560.0, maxf(_left(not side), 100.0 + rows.size() * least + more + (_note() + 40.0 if side else 0.0)))
				var k := (minf(px, 24.0) + px * 0.1) * _fits_at(high) * (0.94 if side else 1.0) # what he got has to be read too
				if k > best + 0.01:
					best = k
					page = high
					across = side
					writes = i
		px = writes
		row = clampf((page - 100.0 - more - (_note() + 40.0 if across else 0.0)) / rows.size(), least, 118.0)
		tall = page + 152.0

	## Whoever he told, or else the last one he asked. Nobody, now and then.
	static func about(c: Dictionary) -> String:
		var l: Array = [c] + c.get("stops", []).duplicate()
		for i in l.size():
			var at_: String = str(l[0 if i == 0 else -i].get("at", ""))
			if at_.begins_with("@"): return at_.substr(1).get_slice(",", 0)
		return ""

	func auto() -> void: end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			Sound.play("item")
			end()

	func step(_dt: float) -> void: queue_redraw()

	## As big as it can be with all of it on the screen.
	func grow(_tall := 0.0) -> void:
		var k := _fits_at(page)
		pivot_offset = size / 2.0
		if not is_equal_approx(scale.x, k):
			scale = Vector2(k, k)
			self_modulate.a = 0.0

	func _fits_at(high: float) -> float: return minf(1.1, minf(size.x / (WIDE + 40.0), size.y / (high + 152.0)))

	func got() -> Array:
		var why: bool = o.get("why", false)
		var l: Array = [["points", "+%d" % o.points, "Good Boy Point%s" % ("" if o.points == 1 else "s"), FOR.points]]
		l.append(["cred", "+%d" % o.cred, "Credibility", "New rank: %s" % RANKS[o.rank][1] if o.rank > 0 else "The top rank there is" if Standing.along(G.cred) >= 1.0 else FOR.cred])
		var told: bool = o.get("clean", false) and Cases.closed() >= Clean.FROM # clean work's a part of what each of them pays
		if int(o.get("client", 0)) > 0: l.append(["cash", "+$%d" % o.client, "from %s" % o.c.client.who, "$%d of it is for clean work" % Clients.tip(o.c) if told else o.c.client.get("for", "For taking it on")])
		if int(o.get("cash", 0)) > 0: l.append(["cash", "+$%d" % o.cash, "from the Post", FOR.cash if why else "$%d of it is for clean work" % Clean.worth(o.c) if told else Purse.so_far().left(1).to_upper() + Purse.so_far().substr(1)])
		if o.level > 0: l.append(["detect", "Level %d" % o.level, "Detecting", FOR.detect])
		if o.keep: l.append(["gift", "New", "in his pockets", "It's in his coat"])
		return l

	func _high(f: Font, s: String, size_: int, wide: float) -> float: return f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, wide, size_).y

	func _say(at: Vector2, f: Font, s: String, size_: int, c: Color, wide := -1.0) -> void:
		draw_multiline_string(f, at + Vector2(0, f.get_ascent(size_)), s, HORIZONTAL_ALIGNMENT_LEFT, wide, size_, -1, c)

	## The note that's taped on, by itself.
	func _note() -> float:
		var y := 48.0 * Kit.large + _high(Kit.hand, o.c.end, px, 400)
		if Np.knew(o.c.end) != "": y += 4.0 + _high(Kit.hand, Np.knew(o.c.end), px, 400)
		return y + 12.0

	## How long the page about what happened has to be.
	func _left(note: bool) -> float: return 272.0 + _high(Kit.hand, o.c.truth, px, IN) + (34.0 + _note() if note else 0.0) + 26.0

	func _draw() -> void:
		grow()
		draw_rect(Rect2(-size, size * 3), Color(0, 0, 0, 0.6 * clampf(t * 5.0, 0.0, 1.0)))
		var r := Rect2(size / 2.0 - Vector2(WIDE / 2.0, tall / 2.0 - 48.0), Vector2(WIDE, page + 50.0))
		var tab := r.position
		draw_colored_polygon(PackedVector2Array([tab + Vector2(28, 2), tab + Vector2(50, -46), tab + Vector2(478, -46), tab + Vector2(500, 2)]), Filing.TAN.darkened(0.1))
		Filing.soft(self, r, Vector2(6, 10), 0.1, 7)
		draw_rect(r, Filing.TAN)
		draw_texture_rect(Filing.grain(), r, true)
		draw_rect(r, Color("8a6a34"), false, 2.0)
		Filing.mid(self, tab + Vector2(264, -21), o.c.title, Filing.fits(Kit.bold, o.c.title, 32, 400), Filing.INK, Kit.bold)
		for i in 2: # the fold down the middle
			var x := r.get_center().x
			var l := PackedVector2Array([Vector2(x, r.position.y + 1), Vector2(x, r.end.y - 1), Vector2(x - 26 + i * 52, r.end.y - 1), Vector2(x - 26 + i * 52, r.position.y + 1)])
			draw_polygon(l, PackedColorArray([Color(0.25, 0.15, 0, 0.4), Color(0.25, 0.15, 0, 0.4), Color(0.25, 0.15, 0, 0), Color(0.25, 0.15, 0, 0)]))
		_what(r.position + Vector2(26, 25))
		_paid(r.position + Vector2(618, 25))
		middle(Vector2(size.x / 2.0, r.end.y + 38), "%s: file it" % Controls.key("use"), 23, UI.TEXT)

	func _what(a: Vector2) -> void:
		var high := page
		Filing.sheet(self, Rect2(a + Vector2(6, 6), Vector2(SHEET, high)), Filing.PAPER.darkened(0.07), -0.006)
		Filing.sheet(self, Rect2(a, Vector2(SHEET, high)))
		var y := a.y + 272.0
		var gap := _high(Kit.hand, "A", px, -1)
		var line := y + Kit.hand.get_ascent(px) + 7.0
		Filing.ruled(self, Vector2(a.x + 24, line), IN + 4, gap, int((a.y + high - 12.0 - line) / gap) + 1)
		if pic: Filing.photo(self, a + Vector2(128, 122), 164, pic, who, -0.05)
		var at_ := a + (Vector2(376, 196) if pic else Vector2(128, 140))
		draw_set_transform(at_, 0.1)
		draw_texture_rect_region(stickers, Rect2(-56, -56, 112, 112) if pic else Rect2(-84, -84, 168, 168), Art.sticker(o.c.id))
		draw_set_transform(Vector2.ZERO)
		Filing.clip(self, a + Vector2(98, 18))
		_say(Vector2(a.x + 26, y), Kit.hand, o.c.truth, px, Filing.INK, IN)
		if not across:
			y += _high(Kit.hand, o.c.truth, px, IN) + 34.0
			_loose(Vector2(a.x + 46, maxf(y, minf(a.y + 440.0, a.y + high - 26.0 - _note()))))
		Filing.stamp(self, a + Vector2(376, 82), "CASE CLOSED", 40, Filing.RED, -0.09, clampf((t - 0.15) / 0.18, 0.0, 1.0))

	## What nobody's explained yet, on a note of its own.
	func _loose(at: Vector2) -> void:
		var note := Rect2(at, Vector2(444, _note()))
		Filing.sheet(self, note, Filing.NOTE)
		Filing.tape(self, Vector2(note.get_center().x, note.position.y))
		_say(at + Vector2(22, 10), Kit.bold, o.loose, Filing.fits(Kit.bold, o.loose, 22, 400), Filing.RED)
		var y := at.y + 46.0 * Kit.large
		_say(Vector2(at.x + 22, y), Kit.hand, o.c.end, px, Filing.RED, 400)
		if Np.knew(o.c.end) != "": _say(Vector2(at.x + 22, y + 4 + _high(Kit.hand, o.c.end, px, 400)), Kit.hand, Np.knew(o.c.end), px, Filing.GREEN, 400)

	func _paid(b: Vector2) -> void:
		Filing.sheet(self, Rect2(b, Vector2(SHEET, page)))
		_say(b + Vector2(28, 22), Kit.bold, "WHAT HE GOT", 30, Filing.INK)
		if o.first: Filing.stamp(self, b + Vector2(430, 44), "FIRST TRY", 26, Filing.BLUE, 0.06, clampf((t - 0.45) / 0.18, 0.0, 1.0), Kit.bold)
		var y := b.y + 86.0
		for q: Array in rows:
			draw_line(Vector2(b.x + 26, y), Vector2(b.x + SHEET - 26, y), Color(Filing.INK, 0.18), 2.0)
			var m := y + row / 2.0 # the middle of it
			Filing.icon(self, q[0], Vector2(b.x + 68, m), minf(1.05, row / 94.0))
			var x := b.x + 122.0
			var w := Kit.bold.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 36).x
			_line(Vector2(x, m - 5), Kit.bold, q[1], 36, Filing.GREEN)
			_line(Vector2(x + w + 12, m - 5), Kit.bold, q[2], Filing.fits(Kit.bold, q[2], 25, SHEET - 160.0 - w), Filing.INK)
			var room := SHEET - 150.0 - (134.0 if q[0] == "cred" else 0.0)
			_line(Vector2(x, m + 29), Kit.ui, q[3], Filing.fits(Kit.ui, q[3], 22, room), Color("5f5244"))
			if q[0] == "cred": Filing.meter(self, Rect2(b.x + SHEET - 142, m + 15, 116, 13), was, lerpf(was, now, clampf((t - 0.7) / 0.6, 0.0, 1.0)))
			y += row
		if o.paper: # a piece out of it, the first time
			var r := Rect2(b.x + 34, y + 6, 468, 88)
			Filing.sheet(self, r, Color("ddd8c8"), 0.008)
			draw_texture_rect(him, Rect2(r.position + Vector2(12, 12), Vector2(64, 64)), false, Color(0.92, 0.88, 0.8))
			draw_rect(Rect2(r.position + Vector2(12, 12), Vector2(64, 64)), Filing.INK, false, 1.5)
			_line(r.position + Vector2(92, 40), Kit.black, "He's in the paper!", 31, Filing.INK)
			_line(r.position + Vector2(92, 69), Kit.ui, "The box is on Maple Street.", 21, Color("4a4238"))
			y += 102.0
		if across: _loose(Vector2(b.x + 46, minf(y + 40.0, b.y + page - 24.0 - _note())))

	func _line(at: Vector2, f: Font, s: String, size_: int, c: Color) -> void: draw_string(f, at, s, HORIZONTAL_ALIGNMENT_LEFT, -1, size_, c)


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
const WHERE := {"points": "Spend them at Mom's chart, in the kitchen.", "cred": "More of it raises his rank. Ranks come with perks.", "cash": "For the shops in town. Every case pays."}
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
		g.bark(Fresh.of(KNOWS.get(whose, HELLO)[mini(rank() / 2 * 2, 6)]), who)
		return
