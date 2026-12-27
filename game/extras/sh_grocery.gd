class_name ShGrocery
extends ShQuick.Small
## Spoon & Save, the grocery store downtown. It's got real aisles, and half of it is a stock room he'll never see. His mother calls her
## list in, and her notes are about people, not products: he goes around with it, picks something in each aisle, and keeps the change.
## In the shops' box: gr_list {which, cart: {aisle: what he took}}, gr_n lists done, gr_next, gr_horse rides.

const W := 26
const D := 14
const DOOR := 12 # how far along the door is
const BACK := 3 # how deep the stock room is

const INFO := {"name": "Spoon & Save", "sign": "SPOON & SAVE", "size": [W, D, DOOR], "who": "Geneva", "hours": [7, 22, "\"YES, WE'RE COLD.\""], "stands": [21.4, 7.6, 0],
	"wall": "d8d0b8", "trim": "3a7a4a", "floor": "d0d4cc", "floor_p": 5, "paint": "e8ecdc", "glow": "f0ffe8", "roof": "5a5a54", "light": "f4fff0",
	"shut": "Shut. All the food's in there, in the dark, with nobody WATCHING it.", "poor": "You're $%d short, hon. The horse takes singles, if that's any help.",
	"verbs": {"gr_till": "Ask about the list", "gr_ce": "Look at the cereal", "gr_ca": "Look at the cans", "gr_ba": "Look at the baking things", "gr_ho": "Look at the soap and paper", "gr_co": "Look in the coolers", "gr_pr": "Look at the fruit", "gr_tray": "Have a sample", "gr_horse": "Ride the horse ($1)"}}
const NAMES := {"Geneva": "90d8a0"}
const LOOKS := {"Geneva": {"skin": "ecc4a8", "hair": "b0441e", "hair_style": "updo", "top": "4a8a5a", "sleeves": "f0ece0", "legs": "4a4a50", "glasses": "c8a040", "tall": 0.94}}
const NEWS := {"sh_gr": {"when": ["card", 13], "in": "pudding", "thing": "sh_gr_door", "say": ["A grocery store", "Spoon & Save. My mother calls ahead, like it's a raid."], "c": "90d8a0"}}
const MEDALS := {"sh_gr": ["Keep The Change", "Six lists. She said, \"You got the right one.\" She said it like she'd BET somebody.", "Do all six of Mom's shopping lists at Spoon & Save."]}
const FACTS := ["The milk's at the back so that you walk past everything else. I go in looking at the floor.", "The eggs are never in the same aisle twice. In France they're not even cold. Somebody's wrong about eggs.",
	["@Geneva", "She can tell you the price of anything in the store with her eyes shut. She had them shut when I came in."]]

const HELLO := [["Geneva", "Lane two's open."], ["Norb", "There's only ONE lane."], ["Geneva", "It's lane two, hon."], ["Norb", "What happened to..."], ["Geneva", "We don't open lane one."]]
const TALK := [[["Norb", "How do they get the holes in the cheese?"], ["Geneva", "They don't. They get the cheese around the holes."], ["Norb", "Who's buying the holes?"]],
	[["Geneva", "Twenty six years on this register. You know what people buy the day after a wedding?"], ["Norb", "What?"], ["Geneva", "Two of everything. Then they come back with one of them."]],
	[["Norb", "The door opened before I TOUCHED it."], ["Geneva", "That's Kenny. He's holding it."], ["Norb", "...Hi, Kenny."]],
	[["Geneva", "Your mother gets the same thing every Saturday, and she reads the label every Saturday."], ["Norb", "She's checking whether they CHANGED it."], ["Geneva", "So that's where you get it."]],
	[["Norb", "Who picks the music in here?"], ["Geneva", "Nobody, hon. It came with the ceiling."]]]

## id: [what it is, what he says with nothing on the list from here, and what there is. The labels are what the notes are about.]
const AISLES := {
	"ce": ["Cereal", ["The cartoon on that box is looking at the OTHER box. They know each other.", "\"PART OF A COMPLETE BREAKFAST.\" Which part? They won't say."], ["Sugar Comets (free whistle inside)", "Sensible Comets, no sugar (free whistle inside)", "Plain flakes (family size)", "Plain flakes (for one)", "Oat circles (they're square)"]],
	"ca": ["Cans", ["They've turned all the labels to face the front. Except one.", "Creamed corn. They took corn, which was already fine."], ["Peach halves", "Peach quarters", "Peaches, whole", "Beans, plain", "Beans, spicy"]],
	"ba": ["Baking", ["It's all powder, in this aisle. They only know which is which by the bags.", "Vanilla costs more than the cake. Somebody in vanilla is doing very well."], ["Flour, white", "Flour, brown", "Sugar", "Powdered sugar", "Birthday candles"]],
	"ho": ["Soap and paper", ["This paper's \"twice as strong\". As what?", "Mountain Fresh. I've smelled a mountain. It's mostly rock."], ["Paper towels, one roll", "Paper towels, twelve rolls", "Dish soap (lemon)", "Dish soap (no smell)", "A light bulb"]],
	"co": ["Coolers", ["There's somebody BEHIND the milk. I saw a hand. It gave me a milk.", "The light goes on when I open it. I've tried to catch it off."], ["Eggs, a dozen", "Eggs, half a dozen", "Milk, whole", "Milk, skim", "Cheese, orange"]],
	"pr": ["Fruit", ["They spray it so that it looks like it's been raining. In here. On the bananas.", "Every apple's got a sticker. They're all the same number. I've tried it on the ATM."], ["Bananas, green", "Bananas, yellow", "Apples, red and sweet", "Apples, green and sour", "One very large pumpkin"]]}

## [what it's for, {aisle: [what she wrote, which one she meant, what Geneva says if it's another one]}, how she takes it when it's all right]
const LISTS := [["SATURDAY", {"ce": ["Flakes. There are two of us, and you have seconds.", 2, "She wanted the big box of flakes, hon. She's met you."], "co": ["Eggs. I only need six. Don't let them talk you into more.", 1, "Half a dozen eggs. She was firm about it."], "ho": ["Dish soap. NOT the one that smells like a cough drop.", 3, "The soap with no smell. She says the lemon follows her around."]}, "She said, \"Well! Look at that.\" She's put it on the calendar."],
	["PIE", {"pr": ["Apples. The ones that make your face do that.", 3, "Sour apples, for a pie. The sweet ones go to mush."], "ba": ["Flour. The regular one. Pie isn't supposed to be good for you.", 0, "White flour. That's what's IN a pie, hon."], "co": ["Milk. The kind that tastes like milk.", 2, "Whole milk. She told me once what she thinks of skim. I had customers."]}, "There was pie. I got the first piece. That's never happened. There's an order."],
	["BIRTHDAY (NOT YOURS)", {"ba": ["Something for the top. He's turning six. It has to be on fire.", 4, "Candles, hon. Six of them, and one for luck."], "ca": ["Peaches. Cut in two. Not in four. We're not a restaurant.", 0, "Halves. A peach only needs cutting once."], "ce": ["He's allowed sugar today. And he'd like a whistle.", 0, "The Comets with the sugar in. It's the boy's birthday."]}, "She said he blew that whistle for four hours. She said it was worth it. She was speaking quite loudly."],
	["THINGS I CAN HEAR FROM UP HERE", {"ho": ["For the basement stairs. I can hear you missing the last one.", 4, "A light bulb. So that you can see the last step."], "ca": ["Beans. You got the exciting ones last time. I don't want an exciting bean.", 3, "Plain beans. She says you'd know why."], "pr": ["Bananas I can use today.", 1, "Yellow ones, hon. Green's for people with plans."]}, "I can SEE the last step. It's been there all along. It's got a face drawn on it. I think I did that."],
	["BAKE SALE", {"ba": ["Sugar. The one that looks like it snowed.", 3, "Powdered sugar. It goes on the top, and on everybody's sweater."], "co": ["Twelve eggs. Open the lid and look at them. Every one.", 0, "A full dozen. She'll be looking at them too."], "pr": ["Something for the table. Don't get carried away. All right, get a little carried away.", 4, "The pumpkin, hon. She said you'd be carried away."]}, "We came second. She says second's fine. She's asked me to find out what was in the first one."],
	["COMPANY'S COMING", {"ho": ["Paper towels. ONE. They're only here for lunch.", 0, "Just the one roll. It's lunch, not a flood."], "co": ["Cheese. They only have the one kind. It's fine. It's orange.", 4, "The orange cheese. It's the only one we've got."], "ce": ["Something sensible that's still a little bit of fun. They're from Ohio.", 1, "The sensible Comets. No sugar, and you still get a whistle."]}, "They said it was a lovely lunch. She said, \"My son did the shopping.\" Out loud. In front of Ohio."]]
const RIDES := ["It says \"FOR AGES 3 TO 7.\" It doesn't say how many times you can have BEEN seven.", "He goes up. He goes down. He doesn't go anywhere. And he looks so determined.", "A little girl's waiting. I've told her he's called Lieutenant. She says he's called Pretzel. ...He's called Pretzel.", "I waved to nobody in particular. Three people waved back.", "It played the song all the way to the end. There's a second verse. Nobody's ever stayed for it."]


static func medal(id: String) -> bool: return id == "sh_gr" and Shops.num("gr_n") >= LISTS.size()
static func left() -> Array: return [["Mom's lists done", mini(Shops.num("gr_n"), LISTS.size()), LISTS.size(), "Geneva, at the register in Spoon & Save.", "There's a grocery store in town."]]


# ================================================================ the building

static func street(p: Place) -> void:
	if not Streets.out("grocery"): return
	var r: Rect2i = Streets.GROUNDS["grocery"][0]
	var x := r.position.x + 11
	build(p, x, r.end.y - 3 - D)
	for q: Array in [[r.position.x + 1, 9], [x + W + 1, r.end.x - x - W - 2]]: # room to park, on both sides of it
		p.ground(q[0], r.position.y + 4, q[1], r.size.y - 4, Color("6a6a70"), 7)
		p.put("gr_lines", q[0] + q[1] / 2.0, r.position.y + 7.5, 0, {"n": q[1] / 3}, {"free": true})
	p.ground(x, r.end.y - 3, W, 3, Places.WALK, 13)
	p.put("car", r.position.x + 5.5, r.position.y + 7.6, 0, {"c": "7a4a5a"}, Shops.u("gr_car", "A parked car", "There's a list on the dashboard. \"EGGS. BREAD. TELL HIM.\" Tell him WHAT?"))


static func build(p: Place, x: int, z: int) -> void:
	p.house("sh_gr", x, z, W, D, {"c": INFO.wall, "p": 9, "rc": INFO.roof, "roof": "flat"})
	p.room("sh_gr", INFO.name, x, z + BACK, W, D - BACK, Color(INFO.floor), INFO.floor_p, Color(INFO.paint), 0)
	Closed.area(p, "sh_gr", Rect2i(x, z, W, BACK), {"name": "The stock room", "door": [x + 22, z + BACK, 0], "id": "gr_staff", "t": "STAFF", "says": ["\"EMPLOYEES ONLY.\" It's a swinging door. It isn't swinging for me.", "It opened a crack. It's all black in there. Somebody said, \"We're out of those.\" I hadn't asked.", "I pushed. It pushed back. Very politely."]})
	p.door(x + DOOR, z + D, 0, {"id": "sh_gr_door", "name": INFO.name, "c": INFO.trim})
	for i: int in [1, 6, 15, 20]: p.window(x + i, z + D, 0, 4)
	p.window(x + W, z + 7, 1, 4)
	p.put("board", x + DOOR + 0.5, z + D + 0.1, 0, {"t": INFO.sign, "w": 9.0, "h": 0.8, "c": INFO.trim, "tc": "fff4e0", "px": 0.56, "glow": INFO.glow}, {"free": true})
	p.put("gr_top", x + DOOR + 0.5, z + D - 0.25, 0, {}, {"free": true, "y": 3.0})
	for q: Array in [[4.0, 6.0], [13.0, 6.0], [21.5, 6.0], [4.0, 11.0], [13.0, 11.0], [21.5, 11.0]]: p.put("tube", x + q[0], z + q[1], 0, {"lc": INFO.light}, {"free": true})
	inside(p, x, z)
	p.put("gr_horse", x + 8.0, z + D + 0.9, 90, {}, Shops.u("gr_horse", "A horse"))
	p.put("gr_carts", x + 17.4, z + D + 0.8, 90, {}, Shops.u("gr_carts", "The carts", "They've all got one wheel that wants to go somewhere else. One day I'm going to let it choose."))
	p.spots["sh_gr"] = Vector3(x + DOOR + 0.5, 0, z + D + 1.6)
	p.spots["sh_gr_in"] = Vector3(x + DOOR + 0.5, 0, z + D - 1.4)
	var here: Dictionary = p.get_meta("shops", {})
	here["gr"] = Vector2i(x, z)
	p.set_meta("shops", here)


static func inside(p: Place, x: int, z: int) -> void:
	var u := func(k: String, reach := 1.9) -> Dictionary: return Shops.u("gr_" + k, AISLES[k][0], "", reach)
	p.put("gr_cold", x + 5.2, z + BACK + 0.4, 0, {}, u.call("co", 2.6))
	p.put("gr_shelf", x + 5.0, z + 6.6, 0, {"n": 0}, u.call("ce", 2.4))
	p.put("gr_shelf", x + 14.0, z + 6.6, 0, {"n": 1}, u.call("ca", 2.4))
	p.put("gr_shelf", x + 5.0, z + 9.4, 0, {"n": 2}, u.call("ba", 2.4))
	p.put("gr_shelf", x + 14.0, z + 9.4, 0, {"n": 3}, u.call("ho", 2.4))
	p.put("gr_fruit", x + 4.0, z + 12.0, 0, {}, u.call("pr", 2.2))
	p.put("gr_till", x + 21.6, z + 8.8, 0, {}, Shops.u("gr_till", "The register", "", 1.9))
	p.put("gr_tray", x + 18.6, z + 12.0, 0, {}, Shops.u("gr_tray", "Free samples"))
	p.put("poster", x + 13.0, z + BACK + 0.1, 0, {"c": "f0e08a", "tc": "a83a34", "t": "IT'S\nFOOD\nWEEK", "px": 0.24}, Shops.u("gr_poster", "A sign", "\"IT'S FOOD WEEK.\" What was it LAST week?", 1.8).merged({"free": true}))


# ================================================================ Mom's lists

static func list() -> Dictionary: return Shops.sub("gr_list")


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	var k := id.trim_prefix("gr_")
	if AISLES.has(k):
		await _aisle(g, k)
		return true
	match id:
		"gr_till": await _till(s)
		"gr_tray":
			if Shops.rested("gr_tray", 420.0):
				Sound.play("item", -8.0)
				G.nerve = minf(1.0, G.nerve + 0.25)
				G.fizz = minf(1.0, G.fizz + Bites.fizz(0))
				g.bark(Fresh.of(["It's a cube of cheese, on a stick. For free. I ate it slowly, so that they'd get their money's worth.", "It's a cracker with something on it. The sign says \"SOMETHING NEW.\" That's all it says.", "One grape. It had its own little cup."]))
			else: g.bark(Fresh.of(["\"ONE EACH, PLEASE.\" I've had my one. I'm walking past it. I'm a man walking past.", "I could go out and come in with a different hat. Geneva says she'd know."]))
		"gr_horse":
			if await Shops.pick(g, ["Norb", "It's a horse. It's a dollar. (He's got $%d.)" % Purse.cash()], ["Get on the horse: $1"], "(Leave him be)") < 0: return true
			if await Shops.short(s, "gr", 1): return true
			Sound.play("win", -8.0)
			G.nerve = 1.0
			g.bark(RIDES[(Shops.add("gr_horse") - 1) % RIDES.size()])
			G.save()
		_: return false
	return true


static func _aisle(g: Game, k: String) -> void:
	var l := list()
	var q: Dictionary = LISTS[int(l.which)][1] if l.has("which") else {}
	if not q.has(k):
		g.bark(Fresh.of(AISLES[k][1]))
		return
	var i := await Shops.pick(g, ["Mom's list", q[k][0]], AISLES[k][2], "(Think about it)")
	if i < 0: return
	l.cart[k] = i
	Sound.play("item", -6.0)
	var more: int = q.size() - l.cart.size()
	g.bark("%s. In the cart. %s" % [(AISLES[k][2][i] as String).get_slice(" (", 0), "That's everything. Geneva's at the register." if more == 0 else "%s: that's still to get." % _still(q, l.cart)])
	G.save()


static func _still(q: Dictionary, cart: Dictionary) -> String: return " and ".join(q.keys().filter(func(k: String) -> bool: return not cart.has(k)).map(func(k: String) -> String: return AISLES[k][0]))


static func _till(s: Story) -> void:
	if await Sides.first(s, "@Geneva"): return # it's her he wants, and this is where she stands
	var g := s.g
	var l := list()
	if not l.has("which"):
		if G.seconds < float(Shops.box().get("gr_next", 0.0)) and float(Shops.box().get("gr_next", 0.0)) < G.seconds + 601.0:
			await g.talk([["Geneva", Fresh.of(["Your mother hasn't called, hon. She does it when she's got the lid off something.", "No list yet. Have a cracker."])]])
			return
		var n := Shops.num("gr_n") % LISTS.size()
		l.merge({"which": n, "cart": {}}, true)
		await g.talk([["Geneva", "Your mother called. She gave me the money and she gave me the list. It's headed \"%s\"." % LISTS[n][0]], ["Geneva", "You find it, you keep the change. It's from: %s." % _still(LISTS[n][1], {}).to_lower()]])
		G.save()
		return
	var q: Array = LISTS[int(l.which)]
	if l.cart.size() < q[1].size():
		await g.talk([["Geneva", "\"%s.\" You still need something from: %s." % [q[0], _still(q[1], l.cart).to_lower()]]])
		return
	var wrong: Array = q[1].keys().filter(func(k: String) -> bool: return int(l.cart[k]) != q[1][k][1])
	Sound.play("win" if wrong.is_empty() else "item", -6.0)
	for k: String in wrong: await g.talk([["Geneva", q[1][k][2]]])
	if wrong.is_empty(): await g.talk([["Geneva", "That's all of it. That's exactly it."], ["Norb", q[2]]])
	else: await g.talk([["Geneva", "I'll swap %s for you. It comes out of the change." % ("that" if wrong.size() == 1 else "those")]])
	Purse.earn(g, 5 - wrong.size(), "The change from Mom's shopping.")
	Shops.add("gr_n")
	l.clear()
	Shops.box()["gr_next"] = G.seconds + 420.0
	G.save()


static func test(s: Story, bad: Callable) -> void:
	list().clear()
	Shops.box()["gr_n"] = 0
	for n in LISTS.size():
		Shops.box()["gr_next"] = 0
		var had := Purse.cash()
		await uses(s, "gr_till")
		for k: String in AISLES:
			s.right = LISTS[n][1][k][1] if LISTS[n][1].has(k) else 0
			if n == 1 and k == "co": s.right = 0
			await uses(s, "gr_" + k)
		await uses(s, "gr_till")
		if Purse.cash() - had != (4 if n == 1 else 5): bad.call("list %d came to $%d" % [n, Purse.cash() - had])
	if not medal("sh_gr"): bad.call("six lists, and no medal")
	for i in RIDES.size(): await uses(s, "gr_horse")


# ================================================================ what's in it

const PACKS := [["e8503a", "f0c040", "e87a30", "5ab0e0"], ["c84a3a", "4a8a5a", "d8b050", "e8e0d0"], ["f0ece0", "e8d8b0", "d8a0b0", "a8c8e0"], ["6ab0d8", "f4f4f8", "8ad0a0", "f0d850"]]


## One thing on a shelf. Only the three sides that can be seen.
static func pack(m: Kit.Mesher, p: Vector3, s: Vector3, c: Color) -> void:
	var a := p + Vector3(-s.x / 2, 0, s.z / 2)
	var b := p + Vector3(s.x / 2, 0, s.z / 2)
	var up := Vector3(0, s.y, 0)
	var in_ := Vector3(0, 0, -s.z)
	m.quad(a, b, b + up, a + up, c).quad(a + up, b + up, b + up + in_, a + up + in_, c.lightened(0.12)).quad(b, b + in_, b + in_ + up, b + up, c.darkened(0.12))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"gr_top": # a spoon, and it's a big one
			m.size = Vector3.ZERO
			m.at(v.call(0, 0.7, 0), v.call(0, 0, -62)).ball(v.call(0, 1.5, 0), v.call(0.62, 0.86, 0.16), ShProps.STEEL.lightened(0.2), 0, 0.12, 6, 14).ball(v.call(0, 1.52, 0.07), v.call(0.46, 0.66, 0.12), ShProps.STEEL.darkened(0.12), 0, 0.05, 5, 12).bar(v.call(0, 0.8, 0), v.call(0, -1.9, 0), 0.09, ShProps.STEEL.lightened(0.2), 0, 0.1, 6, 0.15).at()
			m.bar(v.call(-0.7, 0, -0.1), v.call(-0.7, 0.36, -0.05), 0.05, ShProps.DARK).bar(v.call(0.8, 0, -0.1), v.call(0.8, 1.1, -0.05), 0.05, ShProps.DARK).light(v.call(0.4, 1.3, 1.3), Color("f0ffe8"), 0.9, 4.5)
		"gr_shelf":
			var n := int(o.get("n", 0))
			m.size = v.call(6.8, 1.35, 0.7)
			m.box(v.call(0, 0.67, 0), v.call(6.8, 1.34, 0.08), Color("8a9088")).box(v.call(0, 0.07, 0), v.call(6.8, 0.14, 0.7), Color("a8aca4"))
			for x: float in [-3.38, 3.38]: m.box(v.call(x, 0.67, 0), v.call(0.05, 1.36, 0.7), Color("3a7a4a"))
			for y in 3:
				if y: m.box(v.call(0, 0.12 + y * 0.42, 0.18), v.call(6.7, 0.03, 0.34), Color("c8ccc4"))
				var i := 0
				var x := -3.24
				while x < 3.1:
					var c := Color(PACKS[n][(i / 4 + y) % 4])
					var w: float = [0.21, 0.14, 0.26, 0.24][n]
					if (i * 7 + y * 5 + n) % 19: pack(m, v.call(x + w / 2, 0.14 + y * 0.42, 0.2), v.call(w * 0.9, [0.33, 0.2, 0.24, 0.27][n] + 0.03 * int(i % 4 == 0 and n != 1), 0.24), c)
					i += 1
					x += w
			m.box(v.call(0, 1.5, 0), v.call(2.4, 0.42, 0.05), Color("3a7a4a")).say(v.call(0, 1.5, 0.04), Vector3.ZERO, ["CEREAL", "CANS", "BAKING", "SOAP"][n], 0.36, Color.WHITE, "bold")
		"gr_cold":
			m.size = v.call(9.6, 2.0, 0.8)
			m.box(v.call(0, 1.0, -0.2), v.call(9.6, 2.0, 0.4), Color("e8eef0")).box(v.call(0, 0.15, 0.1), v.call(9.6, 0.3, 0.6), Color("5a6a70")).box(v.call(0, 1.92, 0.1), v.call(9.6, 0.18, 0.6), Color("3a7a4a"))
			for y in 3:
				m.box(v.call(0, 0.42 + y * 0.48, 0.14), v.call(9.5, 0.03, 0.4), Color("b8d0d8"))
				for i in 26:
					var c := Color(["f4f4f8", "f4f4f8", "f0a030", "f8f0d8", "a8d0f0"][(i / 4 + y * 2) % 5])
					if (i * 5 + y * 3) % 17: pack(m, v.call(-4.55 + i * 0.364, 0.44 + y * 0.48, 0.18), v.call(0.26, 0.2 + 0.12 * int((i / 4 + y * 2) % 5 < 2), 0.2), c)
			for i in 7: m.box(v.call(-4.77 + i * 1.59, 1.05, 0.36), v.call(0.05, 1.6, 0.05), ShProps.STEEL)
			m.light(v.call(-2.4, 1.5, 0.9), Color("d8f0ff"), 0.8, 3.4).light(v.call(2.4, 1.5, 0.9), Color("d8f0ff"), 0.8, 3.4)
		"gr_fruit":
			m.size = v.call(4.6, 1.0, 1.2)
			m.box(v.call(0, 0.32, 0), v.call(4.6, 0.64, 1.2), ShProps.WOOD, 1)
			for i in 4:
				var x := -1.71 + i * 1.14
				m.at(v.call(x, 0.74, 0), v.call(14, 0, 0)).box(Vector3.ZERO, v.call(1.06, 0.16, 1.1), ShProps.WOOD.lightened(0.15), 1).at()
				for k in 15:
					var at: Vector3 = v.call(x - 0.4 + (k % 5) * 0.2, 0.94 - (k / 5) * 0.07, -0.32 + (k / 5) * 0.3)
					if i == 0: m.bar(at + v.call(-0.07, 0, 0.1), at + v.call(0.05, 0.03, -0.12), 0.035, Color("f0d040") if k % 5 > 1 else Color("a8c040"), 0, 0.0, 4, 0.02)
					elif i < 3: m.ball(at, v.call(0.09, 0.09, 0.09), Color("c8302a") if i == 1 else Color("80b840"), 0, 0.05, 4, 6)
				if i == 3: m.ball(v.call(x, 1.06, 0), v.call(0.44, 0.32, 0.42), Color("e8802a"), 0, 0.05, 6, 10).cyl(v.call(x, 1.34, 0), 0.05, 0.03, 0.14, Color("5a7a3a"), 0, 0.0, 5)
			m.light(v.call(0, 1.7, 0.6), Color("fffbe8"), 0.8, 3.0)
		"gr_till": # and the belt
			m.size = v.call(3.6, 1.0, 0.9)
			m.box(v.call(0, 0.42, 0), v.call(3.6, 0.84, 0.9), Color("3a7a4a"), 9).box(v.call(-0.7, 0.86, 0.05), v.call(2.1, 0.04, 0.6), Color("2a2c30")).box(v.call(1.1, 0.86, 0), v.call(1.3, 0.05, 0.86), Color("c8ccc4"))
			m.box(v.call(0.75, 1.03, -0.1), v.call(0.4, 0.3, 0.36), ShProps.DARK).box(v.call(0.75, 1.24, -0.2), v.call(0.34, 0.14, 0.05), Color("8affa0"), 0, 0.5)
			for i in 4: pack(m, v.call(-1.5 + i * 0.36, 0.88, 0.05), v.call(0.2, 0.16 + (i % 3) * 0.07, 0.2), Color(PACKS[i][i]))
			m.bar(v.call(1.65, 0.85, -0.3), v.call(1.65, 2.0, -0.3), 0.03, ShProps.STEEL).box(v.call(1.65, 2.12, -0.3), v.call(0.44, 0.44, 0.1), Color("f0e08a"), 0, 0.5).say(v.call(1.65, 2.12, -0.24), Vector3.ZERO, "2", 0.36, ShProps.DARK, "bold")
		"gr_tray":
			m.size = v.call(0.9, 0.9, 0.6)
			m.box(v.call(0, 0.42, 0), v.call(0.9, 0.84, 0.6), Color("a83a34"), 14).cyl(v.call(0, 0.84, 0), 0.26, 0.28, 0.03, ShProps.STEEL, 0, 0.1, 10)
			for i in 7: m.box(v.call(cos(i * 0.9) * 0.16, 0.9, sin(i * 0.9) * 0.14), v.call(0.05, 0.05, 0.05), Color("f0a030")).box(v.call(cos(i * 0.9) * 0.16, 0.96, sin(i * 0.9) * 0.14), v.call(0.008, 0.09, 0.008), ShProps.CREAM)
			m.box(v.call(0, 0.56, 0.305), v.call(0.66, 0.24, 0.01), ShProps.CREAM).say(v.call(0, 0.56, 0.315), Vector3.ZERO, "FREE", 0.2, Color("a83a34"), "bold")
		"gr_horse":
			var c := Color("c87838")
			m.size = v.call(1.2, 1.4, 0.6)
			m.box(v.call(0, 0.12, 0), v.call(1.3, 0.24, 0.6), Color("a83a34")).cyl(v.call(0, 0.24, 0), 0.1, 0.06, 0.3, ShProps.STEEL, 0, 0.0, 8)
			m.soft(v.call(0, 0.8, 0), v.call(0.86, 0.36, 0.34), 0.12, c, 0, 0.0, 3, 8).bar(v.call(0.34, 0.88, 0), v.call(0.5, 1.16, 0), 0.16, c, 0, 0.0, 7, 0.13).soft(v.call(0.64, 1.18, 0), v.call(0.46, 0.24, 0.22), 0.06, c, 0, 0.0, 3, 8)
			for q: Array in [[0.3, 0.62, 0.42], [-0.3, -0.62, 0.36]]: for z: float in [-0.12, 0.12]: m.bar(v.call(q[0], 0.7, z), v.call(q[1], q[2], z), 0.06, c.darkened(0.1), 0, 0.0, 5, 0.04)
			m.box(v.call(0.34, 1.12, 0), v.call(0.12, 0.42, 0.06), ShProps.CREAM).cyl(v.call(0.5, 1.28, 0.06), 0.03, 0.01, 0.1, c, 0, 0.0, 4).cyl(v.call(0.5, 1.28, -0.06), 0.03, 0.01, 0.1, c, 0, 0.0, 4).bar(v.call(-0.42, 0.88, 0), v.call(-0.62, 0.5, 0), 0.06, ShProps.CREAM, 0, 0.0, 5, 0.02).box(v.call(-0.02, 1.0, 0), v.call(0.36, 0.08, 0.38), Color("3a6ab0"))
			m.box(v.call(0.78, 0.55, 0.42), v.call(0.2, 0.66, 0.16), Color("e8c040")).box(v.call(0.78, 0.7, 0.505), v.call(0.12, 0.05, 0.01), ShProps.DARK)
		"gr_lines": # where they park
			m.size = Vector3.ZERO
			var n := int(o.get("n", 3))
			for i in n + 1: m.box(v.call((i - n / 2.0) * 3.0, 0.012, 0), v.call(0.1, 0.01, 5.0), ShProps.CREAM)
		"gr_carts":
			m.size = v.call(2.6, 1.0, 0.7)
			for i in 5:
				var x := -0.95 + i * 0.4
				for q: Array in [[-0.3, 0.95, 0.34, 0.86], [0.34, 0.86, 0.3, 0.5], [-0.3, 0.95, -0.2, 0.5], [-0.2, 0.5, 0.3, 0.5], [-0.24, 0.2, 0.32, 0.2], [-0.2, 0.5, -0.24, 0.2]]:
					for z: float in [-0.26, 0.26]: m.bar(v.call(x + q[0], q[1], z), v.call(x + q[2], q[3], z), 0.018, ShProps.STEEL, 0, 0.05, 3)
				m.bar(v.call(x - 0.32, 1.0, -0.28), v.call(x - 0.32, 1.0, 0.28), 0.03, Color("3a7a4a"), 0, 0.0, 5)
				for z: float in [-0.22, 0.22]: m.box(v.call(x + 0.28, 0.08, z), v.call(0.12, 0.14, 0.05), ShProps.DARK).box(v.call(x - 0.22, 0.08, z), v.call(0.12, 0.14, 0.05), ShProps.DARK)
		_: return false
	return true
