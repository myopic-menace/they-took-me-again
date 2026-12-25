class_name ConBook
## The autograph book. Everybody at ConCon will sign it, once he's done what they want: there are twenty two of them, and one page over.
## The signatures are in Extras.box("concon").book, in the order he got them.

const INK := Color("2a3a8a")
## who: [what they're waiting for, how they ask, how they sign, what's on the page]
## Waiting for: "" nothing, "ev:x" a red ribbon in x, "win:n" beating n on the weekend pass, "got:x" x's page first, "n:x" x pages, "blue:x" x blue ribbons, "ex" every sign read.
const PAGES := {
	"Deb": ["", [], [["Norb", "Would you sign my book?"], ["Deb", "Nobody asks the DESK."], ["Norb", "I'm asking the desk."], ["Deb", "...Give it here."]], "Received with thanks. Deb"],
	"Kiran": ["", [], [["Kiran", "I'm not famous, Norb."], ["Norb", "You've got a STALL."], ["Kiran", "That's true. I have got a stall."]], "1 x autograph. No refunds. K."],
	"An Elf": ["", [], [["An Elf", "I'll do it in Elvish. I don't know any Elvish."]], "~ ~ ' ~ ~ (it says NURSE)"],
	"Walt": ["ev:line", [["Walt", "I only sign for people who can stand in a line. Go and do it well, and I'll be here. I'll be sat down."]], [["Walt", "That was a lovely bit of standing."]], "See you next year. Walt"],
	"Swag Lady": ["ev:tote", [["Swag Lady", "Show me a well packed tote, and I'll sign anything. I'll sign the tote."]], [["Swag Lady", "Not a gap in it. I could CRY."]], "Take two! xx"],
	"Nacho Man": ["ev:nachos", [["Nacho Man", "Get one tray across that hall, man. One WHOLE tray. For the ones we lost."]], [["Nacho Man", "I don't have a pen."], ["Norb", "What's that, then?"], ["Nacho Man", "Pump."]], "NACHO MAN (it's cheese)"],
	"Hal Brandt": ["ev:comment", [["Hal Brandt", "Ask me something at the microphone, son. A good long one. I like to sit down for them."]], [["Hal Brandt", "Who shall I make it out to?"], ["Norb", "...Me."], ["Hal Brandt", "How are you spelling that?"]], "To Me. Not on MY shift. Hal"],
	"Some Kid": ["ev:quiz", [["Some Kid", "I only sign for people who KNOW stuff. There's a quiz."]], [["Some Kid", "I've practiced this. For when I'm in space."]], "SOME KID (PILOT)"],
	"A Knight": ["ev:costume", [["A Knight", "I'd love to. I can't get the glove off. If you could sew, you could let me out of it."]], [["A Knight", "You've got clever hands. Mine are hot. Look at them. I haven't seen them since Thursday."]], "X (his mark)"],
	"Photographer": ["ev:runway", [["Photographer", "Walk the runway. Give me shoulders. Then we'll talk."]], [["Photographer", "There. Signed it."], ["Norb", "It's BLANK."], ["Photographer", "It's got to develop."]], ""],
	"Ms. Quill": ["ex", [["Ms. Quill", "There are six exhibits in the next room, Mr. Plunkett, with a sign on each. When you've read them ALL, you may ask me again."]], [["Ms. Quill", "You read every word."], ["Norb", "I read the back of one."], ["Ms. Quill", "I've never been prouder. I'm going to stamp it too."]], "Due back THURSDAY. A. Quill"],
	"Wing Lady": ["got:A Knight", [["Wing Lady", "I can't reach around them. Ask the knight, he's got the reach. If he signs it, I'll see how he did it."]], [["Wing Lady", "Hold it there. No, there. No, I've turned around. THERE."]], "Sorry about your eye!"],
	"The Dinosaur": ["got:An Elf", [["The Dinosaur", "Arms. Look at them. Has the tall nurse signed yet? They could hold it down for me."]], [["The Dinosaur", "Rar. Is this the page? I'm going by smell."]], "rar"],
	"Lieutenant Colander": ["got:Hal Brandt", [["Lieutenant Colander", "Beep."], ["Norb", "He says the captain signs FIRST. It's PROTOCOL."]], [["Lieutenant Colander", "Beep."], ["Norb", "He's put a KISS on it."]], "Beep. x"],
	"Doug": ["got:Some Kid", [["Doug", "Emperor Doug signs LAST! After the smallest of his subjects. That one, with the laser."]], [["Doug", "BEHOLD, my seal."], ["Norb", "It's a potato print."], ["Doug", "We did them at home."]], "DOUG, R. (weekdays)"],
	"Regular Steve": ["n:8", [["Regular Steve", "I DO NOT KNOW WHAT A SIGNATURE LOOKS LIKE. BRING ME EIGHT, AND I WILL MAKE ONE."]], [["Regular Steve", "I HAVE STUDIED THEM. I HAVE TAKEN THE BEST PARTS."]], "Regular Debwaltkiran"],
	"Reginald": ["blue:3", [["Reginald", "I sign for gentlemen of distinction, Norbert. Three blue ribbons would be distinction."]], [["Reginald", "Three. I'll use the good pen. The good pen has its own hat."]], "Reginald, Esq. (brim up)"],
	"Kyle": ["win:1", [["Kyle", "I'd sign it, but people would say I was being nice to a rival. Beat me first. On the board, by the desk."]], [["Kyle", "Put that I'm the first one."]], "Kyle (the FIRST one)"],
	"Other Kyle": ["win:2", [["Other Kyle", "It'd be on the page after Kyle's, wouldn't it. Win a weekend off me, and I'll think about it."]], [["Other Kyle", "Can mine be bigger?"], ["Norb", "It can be HIGHER."], ["Other Kyle", "...That's better than bigger."]], "KYLE"],
	"Kyle With A Cane": ["win:3", [["Kyle With A Cane", "Best the cane."], ["Norb", "How do I..."], ["Kyle With A Cane", "The board. By the desk. Best it there."]], [["Kyle With A Cane", "There's a pen in it."], ["Norb", "In the PEN?"], ["Kyle With A Cane", "In the cane."]], "Kyle, With A Cane, With A Pen"],
	"Trent": ["win:4", [["Trent", "You want MY autograph. Say that again, for Kyle. He's not getting it either, until you've beaten me at something."]], [["Trent", "I've put the date on. It'll be worth something."], ["Norb", "Yours or MINE?"], ["Trent", "...Do you want to get some nachos?"]], "You were WRONG on Christmas. Trent"],
	"Linda": ["win:5", [["Linda", "I've got one rule, sweetheart. I sign for whoever's beaten me. It's a very clean pen."]], [["Linda", "Move up. I need to put my glasses on. I haven't had to do this before."]], "Well now. Love, Linda"]}


static func got() -> Array: return ConCon.box().get_or_add("book", [])
static func full() -> bool: return got().size() >= PAGES.size()


static func ready(who: String) -> bool:
	var w: String = PAGES[who][0]
	var x := w.get_slice(":", 1)
	match w.get_slice(":", 0):
		"ev": return ConCon.ribbon(ConCon.best(x)) >= 2
		"win": return int(ConCon.box().get("wins", 0)) >= int(x)
		"got": return x in got()
		"n": return got().size() >= int(x)
		"blue": return ConGames.LIST.filter(func(q: Array) -> bool: return ConCon.ribbon(ConCon.best(q[0])) == 3).size() >= int(x)
		"ex": return ConCon.known().size() >= ConCon.EXHIBITS.size() * 2
	return true


## What's needed, short enough for a page.
static func needs(who: String) -> String:
	var w: String = PAGES[who][0]
	var x := w.get_slice(":", 1)
	match w.get_slice(":", 0):
		"ev": return "Wants to see a red ribbon or better in %s." % ConGames.LIST.filter(func(q: Array) -> bool: return q[0] == x)[0][1]
		"win": return "Wants beating, on the weekend pass."
		"got": return "Not until %s has signed." % {"A Knight": "the knight", "An Elf": "the elf", "Some Kid": "the kid"}.get(x, x)
		"n": return "Needs %s other signatures to copy from." % {"8": "eight"}.get(x, x)
		"blue": return "Three blue ribbons. He's got STANDARDS."
		"ex": return "Read every sign in the Hall of Quasar."
	return "I only have to ASK."


## After they've said their bit. Says whether they'd anything to say about the book.
static func ask(c: ConCon, who: String) -> void:
	if not PAGES.has(who) or who in got(): return
	var b := ConCon.box()
	if not b.has("book"):
		b["book"] = []
		c.g.ui.toast("The autograph book", "It was in the tote, inside the tote. Twenty two people in here, and every one's FAMOUS. To me.", UI.GREEN)
	if not ready(who):
		await c.talk(PAGES[who][1])
		return
	Sound.play("paper")
	await c.talk(PAGES[who][2])
	if who in got(): return
	got().append(who)
	c.g.ui.toast("Signed: %s" % who, "%d of %d, in the autograph book. It's on the board, by the desk." % [got().size(), PAGES.size()], UI.GREEN)
	if full():
		await c.talk([["Norb", "That's everybody. That's EVERYBODY."], ["Norb", "There's one page over."], ["Norb", "..."], ["Norb", "I'll put \"Norm\". They'll know who it was."]])
		G.cred += 3
	G.save()


class Book extends Mini:
	## Six to a page. Left and right turn it.
	var at_ := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)
	func pages() -> int: return ceili((ConBook.PAGES.size() + 1) / 6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_right") or e.is_action_pressed("g_down") or (pressed(e) and at_ < pages() - 1): at_ = mini(at_ + 1, pages() - 1)
		elif e.is_action_pressed("g_left") or e.is_action_pressed("g_up"): at_ = maxi(at_ - 1, 0)
		elif e.is_action_pressed("g_back") or pressed(e): end(1.0)
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		corner = false # there's something there already
		frame("THE AUTOGRAPH BOOK", "%s turns the page   %s to leave" % [Controls.key("move"), Controls.key("back")])
		draw_string(Kit.bold, area.position + Vector2(400, 40), "%d of %d" % [ConBook.got().size(), ConBook.PAGES.size()], HORIZONTAL_ALIGNMENT_RIGHT, 456, 23, UI.AMBER)
		var paper := Rect2(area.position + Vector2(24, 60), Vector2(832, 436))
		draw_rect(paper.grow(5), Color("5a2a6a"))
		draw_rect(paper, Color("f2ead4"))
		draw_rect(Rect2(paper.position + Vector2(412, 0), Vector2(8, 436)), Color(0, 0, 0, 0.12))
		var who_all := ConBook.PAGES.keys()
		for i in 6:
			var n := at_ * 6 + i
			if n > who_all.size(): break
			var r := Rect2(paper.position + Vector2(14 + (i / 3) * 420, 10 + (i % 3) * 141), Vector2(384, 134))
			draw_line(Vector2(r.position.x, r.end.y), r.end, Color(0.2, 0.2, 0.5, 0.2), 2)
			if n == who_all.size():
				if ConBook.full(): _sign(r, "Norm", 46)
				middle(r.position + Vector2(192, 124), "One page over" if not ConBook.full() else "Me", 18, Color("6e5f48"))
				continue
			var who: String = who_all[n]
			text(r.position + Vector2(6, 22), who, 20, Color("4a3a2a"), Kit.bold)
			if who not in ConBook.got():
				middle(r.position + Vector2(192, 82), ConBook.needs(who), 18, Color("6e5f48"))
				continue
			var words: String = ConBook.PAGES[who][3]
			if words == "": middle(r.position + Vector2(192, 82), "(still developing)", 18, Color(0.5, 0.45, 0.4, 0.75))
			else: _sign(r, words, 32, Color("a0600a") if who == "Nacho Man" else [INK, Color("26242c"), Color("8a2a3a"), Color("2a6a4a")][n % 4], fmod(n * 2.3, 7.0) - 3.5)
			if who == "Ms. Quill":
				draw_set_transform(r.position + Vector2(300, 36), -0.12)
				draw_rect(Rect2(-60, -18, 120, 32), Color("c83a32"), false, 3)
				middle(Vector2(0, 6), "THURSDAY", 20, Color("c83a32"), Kit.bold)
				draw_set_transform(Vector2.ZERO)

	func _sign(r: Rect2, words: String, px: int, c := INK, lean := -2.0) -> void:
		var f := Kit.hand
		var w := f.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
		while w > 360 and px > 16:
			px -= 1
			w = f.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
		draw_set_transform(r.position + Vector2(192, 84), deg_to_rad(lean))
		draw_string(f, Vector2(-w / 2, 0), words, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)
		draw_set_transform(Vector2.ZERO)
