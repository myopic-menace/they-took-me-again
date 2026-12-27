class_name Chores
## Mom's chart: chores for Good Boy Points, and what the points buy. A chore works like a case without a question.

const LIST := [
	{"id": "c_trash", "chore": 1, "from": 1, "title": "Take the trash out", "lead": "\"It's by the side of the house, hon. It's been asking for you.\"",
		"stops": [{"at": "normbin", "hint": "The trash cans are outside, on the left of the house.", "talk": [["Norb", "It's heavier than last week. And it's warm. Trash shouldn't be warm."], ["Norb", "Lid on. Don't look back. Don't let it learn your name."]]}]},
	{"id": "c_dishes", "chore": 2, "from": 1, "title": "Do the dishes", "lead": "\"There are only the four casserole dishes, sweetie. And the one from upstairs. The OTHER upstairs.\"",
		"stops": [{"at": "sink", "hint": "The kitchen sink. The kitchen's to the right of the front door.", "talk": [["Norb", "Okay, sink. It's just you, me, and whatever that is."]],
			"mini": "dishes",
			"then": [["Norb", "Done. My fingers are raisins. I've aged."]]}]},
	{"id": "c_lids", "chore": 2, "from": 1, "title": "Match the Tupperware lids", "lead": "\"Every lid has a home, Norbert. EVERY lid.\"",
		"stops": [{"at": "tupper", "hint": "The Tupperware's on the kitchen counter, next to the stove.", "talk": [["Norb", "Six lids. Six bowls. One ledger. The pressure's unbelievable."]], "mini": "pairs", "then": [["Norb", "They're all home. I feel... peace? Is that what that is?"]]}]},
	{"id": "c_lawn", "chore": 3, "from": 2, "title": "Mow the lawn", "lead": "\"The grass is up to the gnomes' eyes. Ida's written to me about it. Twice.\"",
		"stops": [{"at": "shed", "hint": "The mower's in the shed, behind the house on the left.", "talk": [["Norb", "Outside. On purpose. With a machine that throws knives at the ground."]], "mini": "mow", "then": [["Norb", "It's shorter. It's all... shorter. I did that."], [null, "go:Mrs. Hendershot:Norb"], ["Mrs. Hendershot", "Norbert Plunkett. Outdoors. DOING something. I'll need a new page."]]}]},
	{"id": "c_cat", "chore": 2, "from": 2, "title": "Brush Commander Biscuits", "lead": "\"He's a long haired cat, hon. He's not SUPPOSED to be round.\"",
		"stops": [{"at": "cat", "place": "basement", "hint": "He's on my bed. It's his bed.", "talk": [["Norb", "Commander. Permission to brush?"]],
			"mini": "handson:cat",
			"then": [["Norb", "There's enough here for a second cat. I'm keeping it. For science."]]}]},
	{"id": "c_book", "chore": 2, "from": 2, "title": "Return the library book", "lead": "\"It's called So You Want To Leave The House. I got it out for you in 1998.\"",
		"stops": [{"at": "@Ms. Quill", "hint": "Ms. Quill, at the library on Maple Street.", "talk": [["Norb", "I'm returning this. For my mother."], ["Ms. Quill", "This is twenty years overdue, Mr. Plunkett."], ["Norb", "I'm a slow reader."], ["Ms. Quill", "The fine's four hundred and eleven dollars."], ["Norb", "..."], ["Ms. Quill", "...Did it work?"], ["Norb", "I'm standing here, aren't I?"], ["Ms. Quill", "So you are. We'll call it even."]]}]},
	{"id": "c_fryer", "chore": 3, "from": 2, "title": "Help Wanda with the fryer", "lead": "\"Wanda's short handed on tender night. You like tenders. I'm told you've written about them.\"",
		"stops": [{"at": "@Wanda", "hint": "Wanda, at The Greasy Comet. Bring your own bib.", "talk": [["Wanda", "Fryer's spitting again, sugar. Grab a basket and catch what you can."], ["Norb", "Wanda. I've been training for this my entire life."]], "mini": "catch", "then": [["Wanda", "Not bad, hon. You only ate six."], ["Norb", "Those were QUALITY CONTROL."]]}]},
	{"id": "c_tuna", "chore": 1, "from": 3, "title": "Pick up the tuna", "lead": "\"Eight cans. The good tuna. Not the tuna with the drawing of a different fish.\"",
		"stops": [{"at": "@Dot", "hint": "Dot, at the Gulp 'n' Go on Gravy Boulevard.", "talk": [["Norb", "Eight cans of tuna. The good tuna."], ["Dot", "We've got Tuna, Tunish, and Sea Meat."], ["Norb", "What's in the Sea Meat?"], ["Dot", "Sea."]]}]},
	{"id": "c_dish", "chore": 1, "from": 3, "title": "Take Ida's dish back", "lead": "\"She'll say she didn't notice it was gone. She noticed.\"",
		"stops": [{"at": "@Mrs. Hendershot", "hint": "Mrs. Hendershot. Next door. She already knows I'm coming.", "talk": [["Mrs. Hendershot", "You're late. I had you down for ten past."], ["Norb", "Your dish, ma'am."], ["Mrs. Hendershot", "Thirty six days. There's a chip."], ["Norb", "That chip's from 1987. There's a PHOTO of that chip."], ["Mrs. Hendershot", "...You've been paying attention. Good boy."]]}]},
	{"id": "c_cables", "chore": 2, "from": 3, "title": "Help Kiran with a drawer", "lead": "\"That nice Kiran's got a drawer of cables. He sounded frightened.\"",
		"stops": [{"at": "@Kiran", "hint": "Kiran, at Circuit Barn, east on Maple Street, past the square.", "talk": [["Kiran", "I opened it this morning. It's... it's gotten bigger, man."], ["Norb", "Step back, Kiran. This is what I'm for."]], "mini": "cables", "then": [["Kiran", "It's a drawer again. How do you DO that?"], ["Norb", "You listen to the cables. The cables want to be straight."], ["Kiran", "I don't like that sentence."]]}]},
	{"id": "c_pillow", "chore": 2, "since": "busride", "title": "Buy Mom a pillow", "lead": "\"From the lady, not the man. She's having a hard year.\"",
		"stops": [{"at": "@The Mattress Queen", "place": "east", "hint": "Mattress Queen, on Route 9. The purple one.", "talk": [["Norb", "One pillow, please."], ["The Mattress Queen", "A... you want to BUY something?"], ["The Mattress Queen", "Thirty years. Thirty years. Hold on. I've got to find the register. I've got to find out if we have a register."], ["Norb", "Is it over there, under the cobweb?"], ["The Mattress Queen", "I'm going to walk past his window with this receipt."]]}]},
	{"id": "c_lanes", "chore": 3, "from": 4, "title": "Stack the tenders", "lead": "\"Wanda needs somebody with steady hands. I said you'd once held a soda for nine hours.\"",
		"stops": [{"at": "@Wanda", "hint": "Wanda, at The Greasy Comet.", "talk": [["Wanda", "I need these tenders stacked, hon. HIGH. And don't ask me what for."], ["Norb", "What f..."], ["Wanda", "Don't ask me what for."]], "mini": "stack", "then": [["Norb", "It's beautiful. It could support a small roof."], ["Wanda", "It might have to, sugar."]]}]},
	{"id": "c_photo", "chore": 2, "from": 4, "title": "Get a nice picture taken", "lead": "\"Just one, hon, where you're not pointing at the sky.\"",
		"stops": [{"at": "glamcam", "place": "mall", "hint": "Glamour Zone, at Pudding Plaza. Take the Number 9.", "talk": [["Norb", "Nine poses. Lasers. A feather thing. For Mother."]],
			"mini": "handson:glamour",
			"then": [["Norb", "I look like a wizard's divorce. She's going to LOVE it."]]}]},
	{"id": "c_wish", "chore": 1, "from": 4, "title": "Make a wish", "lead": "\"There's a dime on the counter, sweetie. It's for the fountain. Don't spend it on wire.\"",
		"stops": [{"at": "mallfountain", "place": "mall", "hint": "The fountain, in the middle of Pudding Plaza.", "talk": [["Norb", "Okay. A wish. A sensible one."], ["Norb", "..."], ["Norb", "I'm not saying it out loud. It was a dime. It covers one tender."]]}]},
	{"id": "c_bulb", "chore": 4, "from": 4, "title": "Change a light bulb", "lead": "\"It's only a little bulb, hon. It's just rather high up.\"",
		"stops": [{"at": "wpudbench", "place": "hill", "hint": "The bulb's in the transmitter room at WPUD, on the hill. The Number 9 goes there.", "talk": [["Norb", "\"FOR THE TOP. NOT ME. MY KNEES. LOU.\" The top of WHAT?"], ["Norb", "...Oh no."]]},
			{"at": "tower", "place": "hill", "hint": "The top of the WPUD tower. A hundred and forty feet. Don't look down.", "talk": [["Norb", "It's fine. It's just a ladder. It's a ladder to space."]], "mini": "climb", "then": [["Norb", "I did it. I'm the tallest I've ever been."], ["Norb", "...How do I get down?"]]}]},
	{"id": "c_casserole", "chore": 3, "from": 7, "title": "Run a casserole over to Glorna", "lead": "\"It's only four light years, and it's still warm.\"",
		"stops": [{"at": "@Glorna", "place": "home", "hint": "Through Lane 13, and up Mild Street. Glorna's kitchen.", "talk": [["Norb", "Delivery. Tuna. Heavy on the crumbs."], ["Glorna", "Oh, she's put the CRUNCHY bits on. That woman's a saint. Did you eat?"], ["Norb", "I'm fine."], ["Glorna", "You're all corners. Sit. Sit down."], ["Norb", "...I've got two of them now."]]}]},
	{"id": "c_zib", "chore": 3, "from": 7, "title": "Get Zib a haircut", "lead": "\"His mother asked me to ask you to ask him.\"",
		"stops": [{"at": "@Zib", "place": "basement", "hint": "Zib's in the basement, where I left him.", "talk": [["Norb", "Zib. Your mother says you need a haircut."], ["Zib", "I don't have hair. This is a beard. It's glued on. I admire you."], ["Norb", "..."], ["Norb", "I'm telling them you said no."]]}]},
]

## [id, name, cost, words, kind]
const REWARDS := [
	["tenders", "Basket of tenders", 1, "Hot, golden, and shaped like dinosaurs. Fills up fizz, and he isn't socially tired any more. Buy as many as you like.", "food"],
	["propeller", "Propeller beanie", 2, "Lift: none. Drag: considerable.", "hat"],
	["deerstalker", "Detective hat", 3, "Elementary. That's the school I got it from.", "hat"],
	["wizard", "Wizard hat", 3, "I cast LOCKED DOOR.", "hat"],
	["viking", "Viking helmet", 3, "Historically inaccurate. I've written to them about it.", "hat"],
	["tophat", "Top hat", 3, "For formal abductions.", "hat"],
	["lava", "Lava lamp", 2, "It moves like it's thinking. We have that in common.", "decor"],
	["beanbag", "Bean bag", 2, "Getting in: easy. Getting out: a two day event.", "decor"],
	["fish", "Roswell the fish", 3, "He's seen things. Three seconds ago.", "decor"],
	["neon", "Neon sign: TRUTH", 3, "It hums louder than the radio.", "decor"],
	["disco", "Mirror ball", 3, "For when a breakthrough needs a dance.", "decor"],
	["cabinet9", "Arcade cabinet", 4, "GNOME INVADERS. Somebody's already got the high score. It's \"MOM\".", "decor"],
]


static func find(id: String) -> Dictionary:
	for c: Dictionary in LIST:
		if c.id == id:
			return now(c)
	return {}


## With snow on the ground there's another way to do some of them. Nobody mows that.
const WHITE := {
	"c_lawn": {"title": "Shovel the yard", "lead": "\"The snow's up to the gnomes' eyes. Ida's written to me about it. Twice.\"",
		"stops": [{"at": "shed", "hint": "The shovel's in the shed, behind the house on the left.", "talk": [["Norb", "Outside. On purpose. To move some of the sky somewhere else."]], "mini": "shovel", "then": [["Norb", "It's gone. It's all... over there. I did that."], [null, "go:Mrs. Hendershot:Norb"], ["Mrs. Hendershot", "Norbert Plunkett. Outdoors. DOING something. I'll need a new page."]]}]},
}

static func now(c: Dictionary) -> Dictionary: return c.merged(WHITE[c.id], true) if WHITE.has(c.id) and Seasons.snowed() else c


static func reward(id: String) -> Array:
	for r: Array in REWARDS:
		if r[0] == id:
			return r
	return []


static func open() -> Array:
	return LIST.filter(func(c: Dictionary) -> bool: return Cases.is_open(c.id)).map(now)


static func left() -> int:
	return open().filter(func(c: Dictionary) -> bool: return int(G.cases.get(c.id, 0)) >= 0).size()


static func play(which: String) -> Mini:
	if ":" in which: return load("res://extras/%s.gd" % which.get_slice(":", 0)).call("play", which.get_slice(":", 1))
	match which:
		"snipe": return Net.play("snipe")
		"mow": return Mini2.Mow.new()
		"shovel": return Mini2.Mow.new({"title": "SHOVEL THE YARD", "snow": true})
		"pairs": return Mini2.Pairs.new({"by": "lids"})
		"catch": return Mini2.Catch.new()
		"stack": return Mini2.Stack.new({"title": "THE TENDER TOWER", "yes": "CRISP.", "no": "TIMBER.", "done": "LOAD BEARING.", "layers": 8, "by": "tower", "room": "diner", "last": "golden"})
		"dishes": return HandsOn.play("dishes")
		"invaders": return Mini2.Invaders.new()
		"bleep": return OnAir.Bleep.new()
		"hunt": return OnAir.Hunt.new()
		"tiptoe": return Under.Tiptoe.new()
		"train": return Under.Train.new()
		"row": return Camp.Row.new()
		"tip": return Camp.Tip.new()
		"cups": return Camp.Cups.new()
		"marsh": return Camp.Marsh.new()
		"hands": return Fair.Hands.new()
		"toss": return Fair.Toss.new()
		"eat": return Fair.Eat.new()
		"race": return Fair.Race.new()
		"dip": return Kitchen.Dip.new()
		"mustard": return Kitchen.Dip.new({"title": "THE LAST TENDER", "want": 3, "sauce": "HONEY MUSTARD", "color": "e0a830", "foods": ["tender", "bitten", "end"],
			"words": ["Honey mustard. Don't rush her.", "Double dip. Nobody's looking.", "Now the crispy bit at the end."]})
		"line": return Kitchen.Line.new()
		"climb": return OnAir.Climb.new()
		"claw": return Mini2.Claw.new()
		"cables": return HandsOn.play("cables")
	return Mini.new()


## What he has bought, where it goes in the basement.
static func furnish(p: Place) -> void:
	for q: Array in [["lava", "lavalamp", 4.45, 1.3, 0, "Lava lamp", "The red bit's winning."], ["beanbag", "beanbag", 7.3, 6.9, 0, "Bean bag", "I'm not sitting in that. I've got plans this week."],
			["fish", "fishtank", 1.5, 5.6, 90, "Roswell", "He crashed here in '47. He's a goldfish. He's very old."], ["neon", "neontruth", 5.3, 1.08, 0, "Neon sign", "\"TRUTH.\" The T flickers. So it mostly says \"RUTH\". Who's RUTH?"],
			["disco", "mirrorball", 5.2, 4.9, 0, "Mirror ball", "I had one party. It was me. I left early."], ["cabinet9", "arcade", 9.2, 7.9, 270, "Gnome Invaders", "High score: MOM. Second: MOM. Third: a cat, I think."], ["plushcow", "plushcow", 1.2, 6.5, 60, "Plush cow", "Cow 48. I won her. With my hands."],
			["qsl", "qslmap", 1.08, 5.9, 90, "Station map", "Sixteen stations. Sixteen pins. And one string, going back to here."], ["basementman", "basementman", 1.08, 3.0, 90, "Poster: THE BASEMENT MAN", "\"I want to believe in elbows.\" It's signed. By me. He made me."], ["quietrug", "quietrug", 5.2, 6.9, 0, "A thick rug", "For the man downstairs. I jumped on it, to check. He knocked once. That means thank you."], ["ninedollars", "ninedollars", 7.0, 1.08, 0, "Nine dollars", "My first paycheck. Framed. If anyone asks, I found it."], ["traintoken", "traintoken", 4.0, 1.5, -20, "A return ticket", "Pudding Falls Metro. To the end of the street, and back. It never expires."], ["goosebeak", "goosebeak", 13.3, 1.06, 0, "The beak of Dessie", "Peg gave me the spare. \"In case the monster ever needs a nose job.\""], ["brimrobe", "brimrobe", 10.25, 3.6, 90, "The robe of the Brim", "Honorary Brother, by mail. It came in a tube. It smells like ranch."], ["goldmic", "goldmic", 2.4, 1.5, 20, "The WPUD microphone", "Lou's microphone. It's got a dent in it, from the polka years."]]:
		if q[0] in G.owned and not p.things.has("own_" + q[0]):
			p.put(q[1], q[2], q[3], q[4], {}, Places.u("own_" + q[0], q[5], q[6], {"y": 0.78 if q[0] in ["goldmic", "traintoken"] else 0.0, "free": q[0] in ["disco", "ninedollars", "neon", "qsl", "goldmic", "basementman", "goosebeak", "brimrobe", "quietrug", "traintoken"], "reach": 1.5}))
			p._mark_paths()


# ================================================================ the page

class Page extends Mini:
	var shop := false
	const SHOWN := 13
	var at_ := 0
	var top := 0
	var said := ""
	var after := "" # what he and Mom do once it's shut

	func step(_dt: float) -> void:
		top = clampi(top, maxi(0, at_ - SHOWN + 1), at_)

	func on_page(i: int) -> bool:
		return i >= top and i < top + SHOWN

	func auto() -> void:
		end()

	func rows() -> Array:
		return Chores.REWARDS + Treats.offers() if shop else Chores.open()

	func row(i: int) -> Rect2:
		return Rect2(area.position + Vector2(20, 100 + (i - top) * 29), Vector2(400, 27))

	func _input(e: InputEvent) -> void:
		if ended:
			return
		var n := maxi(1, rows().size())
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_up"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_prev") or e.is_action_pressed("g_right") or e.is_action_pressed("g_left"):
			get_viewport().set_input_as_handled()
			flip_page()
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			choose()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_board"):
			get_viewport().set_input_as_handled()
			end()
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP]:
			at_ = clampi(at_ + (1 if e.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1), 0, n - 1)
		elif e is InputEventMouseMotion:
			for i in n:
				if on_page(i) and row(i).has_point(mouse_at(e)): at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for k in 2:
				if tab(k).has_point(mouse_at(e)) and shop != (k == 1): flip_page()
			for i in n:
				if on_page(i) and row(i).has_point(mouse_at(e)):
					at_ = i
					choose()

	func tab(k: int) -> Rect2:
		return Rect2(area.position + Vector2(20 + k * 204, 58), Vector2(196, 34))

	func flip_page() -> void:
		shop = not shop
		at_ = 0
		top = 0
		said = ""
		Sound.play("tick")

	func choose() -> void:
		if at_ >= rows().size():
			return
		if not shop:
			var c: Dictionary = rows()[at_]
			if int(G.cases.get(c.id, 0)) < 0:
				return
			if G.follow != c.id or not Game.me.errand.is_empty():
				Track.pick(c.id)
				Sound.play("item")
			elif Track.can_stop():
				Track.stop()
				Sound.play("tick")
			return
		var r: Array = rows()[at_]
		if r[4] == "hat" and r[0] in G.owned:
			G.looks["pick"] = "" if G.looks.get("pick", "") == r[0] else r[0]
			Sound.play("item")
			Game.me.dress("pick", G.looks["pick"])
			return
		if r[0] in G.owned:
			said = "\"You've got one, hon. It's in the basement.\""
			return
		if G.points < Treats.cost(r):
			said = "\"Not yet, sweetie. Do a chore.\""
			Sound.play("bonk", -8.0)
			return
		if not Treats.find(r[0]).is_empty():
			said = Treats.take(r[0])
			if said == "":
				after = r[0]
				end()
			G.save()
			return
		G.points -= NewTown.price(r[0])
		Sound.play("win")
		if r[4] == "food":
			G.fizz = 1.0
			G.nerve = 1.0
			said = "Four out of four chicken. I'm whole again."
		else:
			G.owned.append(r[0])
			said = "\"It's on your head, hon.\"" if r[4] == "hat" else "\"I put it downstairs for you.\""
			if r[4] == "hat":
				Game.me.dress("pick", r[0])
			elif G.place == "basement":
				Chores.furnish(Game.me.place)
		G.save()

	func _draw() -> void:
		grow(640)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.62))
		draw_rect(area.grow(6), Color("8a6a4a"))
		draw_rect(area, Color("f0ead6"))
		var ink := Color("2a2420")
		var blue := Color("23407a")
		text(area.position + Vector2(22, 42), "NORBERT'S GOOD BOY POINTS", 32, Color("a83028"), Kit.title)
		text(area.position + Vector2(640, 42), "%d point%s" % [G.points, "" if G.points == 1 else "s"], 32, blue, Kit.title)
		for k in 2:
			var on := shop == (k == 1)
			draw_rect(tab(k), Color("c8b48a") if on else Color("ded4b8"))
			middle(tab(k).position + Vector2(98, 25), ["Chores", "Rewards"][k], 24, ink if on else ink.lightened(0.35), Kit.bold)
		out_at("%s%s Turn over     %s Close" % [Controls.key("prev"), Controls.key("next"), Controls.key("back")], area.end - Vector2(20, 16), ink)
		var l := rows()
		at_ = mini(at_, maxi(0, l.size() - 1))
		if top + SHOWN < l.size():
			draw_colored_polygon(PackedVector2Array([area.position + Vector2(210, 482), area.position + Vector2(230, 482), area.position + Vector2(220, 494)]), Color("a83028"))
		for i in range(top, mini(l.size(), top + SHOWN)):
			var r := row(i)
			var name_: String = l[i][1] if shop else l[i].title
			var done: bool = (l[i][0] in G.owned) if shop else int(G.cases.get(l[i].id, 0)) < 0
			if i == at_:
				draw_rect(r, Color("ffe89a"))
				draw_rect(r, Color("a83028"), false, 2)
			text(r.position + Vector2(8, 21), name_, 23, ink.lightened(0.45) if done and not (shop and l[i][4] == "hat") else ink, Kit.hand)
			var cost: int = Treats.cost(l[i]) if shop else int(l[i].chore)
			if done:
				text(r.position + Vector2(300, 21), ("wearing" if G.looks.get("pick", "") == l[i][0] else "had it" if Treats.SCENES.has(l[i][0]) else "owned") if shop else "done!", 21, Color("3a7a3a"), Kit.hand)
			else:
				for j in (cost if cost <= 5 else 1):
					_star(r.position + Vector2(384 - j * 22, 13), 10, Color("e0a820"))
				if cost > 5: text(r.position + Vector2(366 - Kit.bold.get_string_size(str(cost), HORIZONTAL_ALIGNMENT_LEFT, -1, 23).x, 21), str(cost), 23, Color("a87808"), Kit.bold)
			if not shop and G.follow == l[i].id:
				draw_circle(r.position + Vector2(-8, 14), 6, Color("d8322a"))
		var x := area.position + Vector2(450, 100)
		draw_rect(Rect2(x, Vector2(410, 330)), Color("fffdf2"))
		draw_rect(Rect2(x, Vector2(410, 330)), Color("c8b48a"), false, 2)
		if l.is_empty():
			return
		var it: Variant = l[at_]
		draw_multiline_string(Kit.bold, x + Vector2(18, 36), it[1] if shop else it.title, HORIZONTAL_ALIGNMENT_LEFT, 374, 28, 2, ink)
		draw_multiline_string(Kit.hand, x + Vector2(18, 108), it[3] if shop else it.lead, HORIZONTAL_ALIGNMENT_LEFT, 374, 24, 5, blue)
		if not shop:
			var n := Cases.next(it.id)
			draw_multiline_string(Kit.ui, x + Vector2(18, 240), n.get("hint", "Thank you, sweetheart. Love, Mom."), HORIZONTAL_ALIGNMENT_LEFT, 374, 22, 4, ink)
		elif said != "":
			draw_multiline_string(Kit.hand, x + Vector2(18, 262), said, HORIZONTAL_ALIGNMENT_LEFT, 374, 24, 3, Color("a83028"))
		var use_ := ""
		if not shop: use_ = _on_it() if G.follow == it.id else "Track this one" if int(G.cases.get(it.id, 0)) >= 0 else ""
		elif it[0] not in G.owned: use_ = "Get it" if G.points >= Treats.cost(it) else "%s to go" % Kit.count(Treats.cost(it) - G.points, "more point")
		elif it[4] == "hat": use_ = "Take it off" if G.looks.get("pick", "") == it[0] else "Put it on"
		if use_ != "":
			var short: bool = use_.ends_with(" to go")
			draw_rect(Rect2(x + Vector2(0, 338), Vector2(410, 34)), Color("8a8272") if short else Color("3a6a3a"))
			text(x + Vector2(12, 362), use_ if short or use_ == "Tracking this one" else "%s %s" % [Controls.key("use"), use_], 21, Color("f4efdc"), Kit.bold)

	## What the button does to the one he's tracking, if it does anything.
	func _on_it() -> String:
		if not Game.me.errand.is_empty(): return "Back to tracking this one"
		return "Stop tracking it" if Track.can_stop() else "Tracking this one"

	func _star(p: Vector2, r: float, c: Color) -> void:
		var pts := PackedVector2Array()
		for i in 10:
			var a := -PI / 2 + i * PI / 5
			pts.append(p + Vector2(cos(a), sin(a)) * (r if i % 2 == 0 else r * 0.45))
		draw_colored_polygon(pts, c)
