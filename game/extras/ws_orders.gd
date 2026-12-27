class_name WsOrders
extends RefCounted
## Orders. Once he's built one thing on Dad's bench, word gets round, and people leave slips on the spike. Each one wants
## two sorts of junk, and says so in their own way, and the third thing is his to choose: something to eat, something
## shiny, or anything else. It works whichever he picks. It just works DIFFERENTLY.
##
## Extras.box("shop"): built_<order> (0 no, 1 to 3 what the third thing was), given_<order>, orders (he's seen the spike).

const SORTS := {
	"noise": ["whistle", "bell", "cowbell", "eggtimer", "mousetrap"],
	"stick": ["magnet", "cheese", "mildsauce", "goo", "lemonbar", "creamer", "rubberband"],
	"key": ["key", "housekey", "gatekey", "saucerkey", "padlock", "doorchain"],
	"long": ["yoyo", "redyarn", "tie", "doorchain", "tripod", "trophyarm", "goowrench", "ruler"],
	"see": ["lenscap", "hatmirror", "onecamera", "photo", "ring", "spoon"],
	"paper": ["receipt", "memo", "coupon", "manual", "flyer", "dogflyer", "carbon", "graphpaper", "phonebook", "instructions", "horoscope", "map", "townmap", "diary"],
	"light": ["candle", "trickcandle", "batterydead", "glitter", "dust", "foilball"],
	"soft": ["sock", "dresssock", "glove", "lint", "felt", "lenscloth", "redyarn"],
	"time": ["eggtimer", "compass", "horoscope", "tidetable", "transfer", "receipt", "phonebook"]}
## who it's for, what they've written, the two sorts and how they put it, what it's called, then what comes of it:
## something to eat in it, something shiny, anything else.
const ORDERS := [
	{"id": "gate", "who": "Mrs. Hendershot", "ask": "Somebody's been LEANING on my gate. I don't want it stopped. I want to be told.",
		"a": ["noise", "It ought to make a fuss"], "b": ["stick", "It can't fall off the gate"], "name": "The Gate Alarm",
		"out": [[["Mrs. Hendershot", "It smells like lunch. There's a squirrel leaning on it now. There's a line."], ["Norb", "Is it working?"], ["Mrs. Hendershot", "I haven't been so busy in years."]], [["Mrs. Hendershot", "It's very bright. I went out to see who it was, and it was me."], ["Norb", "Did you report it?"], ["Mrs. Hendershot", "I let myself off with a warning."]], [["Mrs. Hendershot", "It went off at six. It was the milk. It went off at seven. It was the sun."], ["Mrs. Hendershot", "It's the best thing I own."]]]},
	{"id": "keys", "who": "Sheriff Buckley", "ask": "I keep losing the keys to the truck. Yesterday I lost them while I was driving it.",
		"a": ["key", "It'd help if it LOOKED like keys"], "b": ["noise", "So they can shout, and I can come and get them"], "name": "Keys That Yell",
		"out": [[["Sheriff Buckley", "I put them down for a second. A dog's got them. He's driving better than me."], ["Norb", "I may have used a snack."]], [["Sheriff Buckley", "I can see them from across the street, Norbert. Aircraft can see them."], ["Norb", "GOOD. Let them look."]], [["Sheriff Buckley", "They went off in church."], ["Norb", "During the prayer?"], ["Sheriff Buckley", "They got the loudest \"amen\"."]]]},
	{"id": "line", "who": "Wanda", "ask": "Order slips keep blowing off my counter, hon. I made a man a pancake for a table that doesn't exist.",
		"a": ["long", "I want them all in a row, like washing"], "b": ["stick", "And I want them to STAY there"], "name": "The Order Line",
		"out": [[["Wanda", "Somebody ate table four's order. Not the food. The slip."], ["Norb", "Did they like it?"], ["Wanda", "They tipped."]], [["Wanda", "It's like Christmas in here. A trucker cried. He said it was the glare."]], [["Wanda", "I pulled it, and all of them came down the line at once. I felt like a CONDUCTOR, hon."], ["Wanda", "The pancake man's got a table now. I put his name on it."]]]},
	{"id": "scope", "who": "Dot", "ask": "I can't see pump four from the register. Something's going ON at pump four.",
		"a": ["see", "Something to look in, or out of"], "b": ["long", "It's got to get around a corner, hon"], "name": "The Pumpscope",
		"out": [[["Dot", "I looked down it, and there was a pickle looking back."], ["Norb", "That's a feature."]], [["Dot", "Well, I can see pump four. I can see pump four, and I can see Nebraska."]], [["Dot", "You'll never guess what's going on at pump four."], ["Norb", "WHAT? What is it?"], ["Dot", "Nothing, hon. All day. It's so restful."]]]},
	{"id": "shh", "who": "Ms. Quill", "ask": "I would like something that says \"shh\", so that I don't have to. My shh is tired, Mr. Plunkett.",
		"a": ["paper", "One should be able to read it"], "b": ["light", "Even with the lights off"], "name": "The Shh",
		"out": [[["Ms. Quill", "It's effective. They come in, they see it, and they get hungry, and they leave."], ["Ms. Quill", "It has never been so quiet. I'm conflicted."]], [["Ms. Quill", "It is the loudest silence I've ever seen."], ["Norb", "Thank you."], ["Ms. Quill", "It was an observation."]], [["Ms. Quill", "It shushed me. I was turning a page."], ["Norb", "What did you do?"], ["Ms. Quill", "I apologized to it. It had a point."]]]},
	{"id": "cow", "who": "Gus", "ask": "Got one cow the same color as the night. Keep walking into her. She's too polite to say.",
		"a": ["light", "She wants a bit of a glow"], "b": ["soft", "Nothing that'll scratch. She's sensitive"], "name": "The Cow Light",
		"out": [[["Gus", "She ate it."], ["Norb", "Oh. Sorry, Gus."], ["Gus", "No, it still works. You can see it going around."]], [["Gus", "Plane came down low last night. Had a look at her. Tipped its wing."], ["Norb", "That wasn't a PLANE, Gus."]], [["Gus", "The rest of them follow her about now. She's never had friends before. She's had a bell. It's not the same."]]]},
	{"id": "side", "who": "Brad", "ask": "Bro. I need a camera that only gets my GOOD side. And it's gotta go off when I'm not ready, so it looks natural.",
		"a": ["see", "It's gotta SEE me, bro"], "b": ["time", "And it's gotta know WHEN"], "name": "The Good Side",
		"out": [[["Brad", "It took one of my sandwich. It got two thousand likes. I've never got two thousand likes."], ["Norb", "It's got your good side."], ["Brad", "...Bro. It was a really good side."]], [["Brad", "It's all flash, bro. I'm just a hat and some teeth."], ["Norb", "That's how most people SEE you."]], [["Brad", "It went off when I was feeding a duck. I didn't even know. I look, like... nice."], ["Brad", "Don't tell anyone about the duck."]]]},
	{"id": "hat", "who": "Regular Steve", "ask": "I WOULD LIKE A HAT THAT IS ALSO COMPANY.",
		"a": ["soft", "IT SHOULD BE GENTLE WITH MY TOP"], "b": ["noise", "IT SHOULD JOIN IN"], "name": "A Hat That's Company",
		"out": [[["Regular Steve", "IT IS WARM AND IT SMELLS LIKE SUPPER. A CAT HAS MOVED IN. I DID NOT ASK HIM TO. I DID NOT ASK HIM TO LEAVE."]], [["Regular Steve", "I SAW MYSELF IN IT. I SAID \"HELLO\". I LOOKED PLEASED TO SEE ME."]], [["Regular Steve", "I TOLD IT A JOKE. IT WAITED. THEN IT WENT \"DING\"."], ["Norb", "What was the joke?"], ["Regular Steve", "IT WAS THE WORD \"KNEES\"."]]]},
	{"id": "soup", "who": "Gary", "ask": "MY SOUP GOES COLD BETWEEN ROUNDS. I'VE TRIED WALKING FASTER. I'M NOT ALLOWED TO RUN. IT'S MY OWN RULE.",
		"a": ["soft", "SOMETHING TO WRAP IT UP IN"], "b": ["light", "SOMETHING WITH A BIT OF FIRE IN IT"], "name": "The Soup Coat",
		"out": [[["Gary", "THERE WAS A SECOND SOUP IN IT."], ["Norb", "That's the sauce. It leaks."], ["Gary", "DON'T FIX IT."]], [["Gary", "I CAN SEE IT FROM THE OTHER END OF THE MALL. IT'S LIKE COMING HOME."]], [["Gary", "It was hot. At four. I sat down. I had it with a spoon, like a man in a house."], ["Norb", "You're not shouting."], ["Gary", "I'm full."]]]},
	{"id": "ate", "who": "Mom", "ask": "Sweetie, you left your clipboard open, so I'll put mine on here too. I'd like something that tells me you've eaten. When I'm at the lanes. That's all.",
		"a": ["time", "It should know when it's suppertime"], "b": ["stick", "It can go on the fridge"], "name": "The Supper Clock",
		"out": [[["Mom", "It rang at six, and there was a snack IN it."], ["Norb", "That's so it never goes off with nobody having eaten."], ["Mom", "You've made a clock that eats FOR you. ...It's still very sweet."]], [["Mom", "I looked at it from the lanes. I mean, I thought about it. I could see it shining."], ["Norb", "I ate, Mom. It was beans."], ["Mom", "I know, honey. It TOLD me."]], [["Mom", "It rang, and I thought, he's sitting down now. And I sat down, too. In the seventh frame."], ["Mom", "So we had supper."]]]}]
const MANNER := ["", "food", "shiny", ""]


static func at(k: String) -> int:
	return Workshop.at(k)


static func open() -> bool:
	return Workshop.ready(null) and Workshop.ORDER.any(func(k: String) -> bool: return at("made_" + k) > 0)


static func given() -> int:
	return ORDERS.filter(func(q: Dictionary) -> bool: return at("given_" + q.id) > 0).size()


## The three slips that are on the spike.
static func slips() -> Array:
	return ORDERS.filter(func(q: Dictionary) -> bool: return at("built_" + q.id) == 0).slice(0, 3)


## What he's got that could go in a slot, the ones he has most of first.
static func bits() -> Array:
	var l: Array = G.finds.keys().filter(func(k: String) -> bool: return int(G.finds[k]) > 0 and Loot.FINDS.has(k))
	l.sort_custom(func(a: String, b: String) -> bool: return Loot.FINDS[a][0] < Loot.FINDS[b][0])
	return l


static func manner(find: String) -> int:
	return {"food": 1, "shiny": 2}.get(Loot.FINDS[find][2], 3)


## Something for the tin on the bench: whatever one of the slips is short of.
static func short_of() -> Array:
	var out: Array = []
	for q: Dictionary in slips():
		for w: String in ["a", "b"]:
			var l: Array = SORTS[q[w][0]].filter(func(k: String) -> bool: return Loot.FINDS.has(k))
			if not l.any(func(k: String) -> bool: return int(G.finds.get(k, 0)) > 0): out.append(l)
	return out


static func set_up(p: Place) -> void:
	if p.key == "basement" and open():
		if not p.things.has("ws_spike"): p.put("ws_spike", 11.4, 1.5, 0, {}, {"id": "ws_spike", "name": "Orders", "free": true, "y": 0.93, "reach": 1.5})
		if at("orders") == 0:
			Workshop.put("orders")
			Pace.later("There's a spike on Dad's bench", "There's slips on it. It's people. They want things built.", UI.AMBER)
		if given() == ORDERS.size() and not p.things.has("ws_sign"): p.put("ws_sign", 12.4, 1.06, 0, {}, {"id": "ws_sign", "name": "A sign", "free": true, "reach": 1.9})
	for i in ORDERS.size():
		var q: Dictionary = ORDERS[i]
		var id := "ws_o_" + (q.id as String)
		if p.things.has(id): p.remove(id)
		if at("given_" + q.id) > 0 and p.folk.has(q.who):
			var f: Person = p.folk[q.who]
			var spot := f.position + Vector3(0.75, 0, 0.1).rotated(Vector3.UP, f.rotation.y)
			if p.clear(f.position, spot): p.put("ws_made", spot.x, spot.z, rad_to_deg(f.rotation.y), {"n": i, "m": at("built_" + q.id)}, {"id": id, "name": q.name, "free": true, "reach": 1.0})


static func waiting(who: String) -> Dictionary:
	for q: Dictionary in ORDERS:
		if q.who == who and at("built_" + q.id) > 0 and at("given_" + q.id) == 0: return q
	return {}


## He's got it with him.
static func deliver(s: Story, who: String) -> bool:
	var q := waiting(who)
	if q.is_empty() or not Workshop.ready(s): return false
	var m := at("built_" + q.id)
	await Workshop.say(s, [["Norb", "Delivery. It's %s. Sign here." % q.name], ["Norb", ["", "There's a snack in it. That's structural.", "It's shiny. That's so it knows it's special.", "It runs on something I found in a drawer. Don't ask whose."][m]]] + q.out[m - 1])
	Workshop.put("given_" + q.id)
	G.points += 4
	G.cred += 1
	Sound.play("win")
	s.g.ui.toast("Delivered: " + (q.name as String), "%d of %d orders." % [given(), ORDERS.size()] if given() < ORDERS.size() else "That's every order there is. There's something new over the bench.", UI.GREEN)
	set_up(s.g.place)
	G.save()
	return true


static func spike(s: Story) -> void:
	var g := s.g
	if slips().is_empty():
		var left := ORDERS.filter(func(q: Dictionary) -> bool: return at("given_" + q.id) == 0)
		g.bark("There's nothing on the spike. I'm all caught up." if left.is_empty() else "They're all built. I've still got to take %s to %s." % [left[0].name, left[0].who])
		return
	if at("spiked") == 0:
		Workshop.put("spiked")
		await Workshop.say(s, [["Norb", "It's orders. Actual orders. For me. From people who've MET me."], ["Norb", "They say what they need two of the parts to do. The third one's mine to pick. Dad always put one thing in that was just for him."]])
	var m := Bench.new({"slips": slips()})
	await g.play(m)
	if m.made.is_empty(): return
	var q: Dictionary = m.order
	var made: Array = m.made # the page is gone once the next one opens
	for k: String in made: G.finds[k] = maxi(0, int(G.finds.get(k, 0)) - 1)
	await g.play(Workshop.Solder.new({"title": (q.name as String).to_upper(), "bits": made.map(func(k: String) -> String: return Loot.FINDS[k][0])}))
	Workshop.put("built_" + q.id, manner(made[2]))
	Traits.learn("rummage", 1.0)
	Sound.play("win")
	g.ui.toast("Built: " + (q.name as String), "It's in my coat. Take it to %s, and say hello." % q.who, UI.GREEN)
	G.save()


class Bench extends Workshop.Paper:
	## A slip on the left, his pockets on the right. Three holes to fill.
	const ROWS := 9
	var order := {}
	var made: Array = []
	var n := 0 # which slip
	var hole := 0
	var row := 0
	var put_in: Array = ["", "", ""]
	var said := ""
	var no := 0.0
	var l: Array = []

	func begin() -> void:
		l = WsOrders.bits()

	func left_of(k: String) -> int:
		return int(G.finds.get(k, 0)) - put_in.count(k)

	func fits(i: int, k: String) -> bool:
		if k == "": return false
		var q: Dictionary = o.slips[n]
		return i == 2 or k in WsOrders.SORTS[q["a" if i == 0 else "b"][0]]

	func auto() -> void:
		for k in o.slips.size():
			n = k
			put_in = ["", "", ""]
			for i in 3:
				for f: String in l:
					if left_of(f) > 0 and fits(i, f):
						put_in[i] = f
						break
			if "" not in put_in:
				_build()
				return
		end(0.0)

	func step(dt: float) -> void:
		no -= dt

	func _build() -> void:
		var q: Dictionary = o.slips[n]
		for i in 2:
			if not fits(i, put_in[i]):
				said = "%s won't do it. \"%s,\" it says." % [Loot.FINDS[put_in[i]][0], q["a" if i == 0 else "b"][1]]
				put_in[i] = ""
				hole = i
				no = 0.5
				Sound.play("bonk", -6.0)
				return
		order = q
		made = put_in.duplicate()
		Sound.play("good")
		end(1.0)

	func _turn(way: int) -> void:
		n = posmod(n + way, o.slips.size())
		put_in = ["", "", ""]
		hole = 0
		said = ""
		Sound.play("paper")

	func _put() -> void:
		if l.is_empty(): return
		var k: String = l[row]
		if left_of(k) < 1:
			no = 0.4
			return
		put_in[hole] = k
		said = ""
		Sound.play("item", -6.0)
		var gap := put_in.find("")
		if gap >= 0: hole = gap
		else: _build()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_right"): _turn(1)
		elif e.is_action_pressed("g_left"): _turn(-1)
		elif e.is_action_pressed("g_down", true): row = posmod(row + 1, maxi(1, l.size()))
		elif e.is_action_pressed("g_up", true): row = posmod(row - 1, maxi(1, l.size()))
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"):
			if put_in == ["", "", ""]: end(0.0)
			else:
				put_in = ["", "", ""]
				hole = 0
				Sound.play("clunk", -8.0)
		elif e is InputEventMouseMotion:
			var i := _row_at(mouse_at(e))
			if i >= 0: row = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_WHEEL_DOWN: row = mini(row + 1, maxi(0, l.size() - 1))
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_WHEEL_UP: row = maxi(row - 1, 0)
		elif Mini.pressed(e):
			if e is InputEventMouseButton and _row_at(mouse_at(e)) < 0:
				if mouse_at(e).x < area.position.x or mouse_at(e).x > area.end.x: _turn(1 if mouse_at(e).x > area.end.x else -1)
				return
			_put()
		else: return
		get_viewport().set_input_as_handled()

	func _top() -> int:
		return clampi(row - ROWS / 2, 0, maxi(0, l.size() - ROWS))

	func _row_at(p: Vector2) -> int:
		var r := Rect2(area.position + Vector2(462, 66), Vector2(394, ROWS * 46))
		if not r.has_point(p): return -1
		var i := _top() + int((p.y - r.position.y) / 46.0)
		return i if i < l.size() else -1

	func _draw() -> void:
		grow(640)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var q: Dictionary = o.slips[n]
		var L := Rect2(area.position, Vector2(430, 520))
		sheet(L, Color("f6f0dc"))
		draw_circle(L.position + Vector2(215, 14), 6.0, Color("4a4a54"))
		hand(L.position + Vector2(24, 52), "ORDER. " + (q.who as String), 28, Color("8a2a2a"), 390)
		hand(L.position + Vector2(24, 92), "\"%s\"" % q.ask, 22, INK, 390)
		for i in 3:
			var r := Rect2(L.position + Vector2(24, 252 + i * 76), Vector2(382, 62))
			if i == hole: r.position.x += sin(t * 60.0) * 5.0 * maxf(0.0, no)
			draw_rect(r, Color(0.55, 0.42, 0.25, 0.16))
			draw_rect(r, Color("c8842a") if i == hole else Color(0.4, 0.3, 0.2, 0.4), false, 3.0 if i == hole else 1.5)
			hand(r.position + Vector2(12, 24), [q.a[1], q.b[1], "And one thing that's just for me"][i], 19, Color("6a5a4a"), 364, 52)
			if put_in[i] != "": hand(r.position + Vector2(12, 52), Loot.FINDS[put_in[i]][0], 24, Color("2a6a3a"), 364)
		hand(L.position + Vector2(24, 502), said if said != "" else "Slip %d of %d" % [n + 1, o.slips.size()], 18, Color("8a2a2a") if said != "" else Color("6a5a4a"), 392)
		var R := Rect2(area.position + Vector2(450, 0), Vector2(430, 520))
		draw_rect(R, Color("121416"))
		draw_rect(R, UI.LINE, false, 2.0)
		text(R.position + Vector2(18, 40), "MY POCKETS", 25, UI.GREEN, Kit.bold)
		if l.is_empty(): draw_multiline_string(Kit.ui, R.position + Vector2(18, 90), "Nothing. Not even lint. Try drawers, bins and boxes, or the tin.", HORIZONTAL_ALIGNMENT_LEFT, 390, 22, -1, UI.DIM)
		var from := _top()
		for i in range(from, mini(l.size(), from + ROWS)):
			var r := Rect2(R.position + Vector2(12, 66 + (i - from) * 46), Vector2(394, 42))
			var k: String = l[i]
			if i == row:
				draw_rect(r, Color("20382e"))
				draw_rect(r, UI.GREEN, false, 2.0)
			var c := UI.TEXT if left_of(k) > 0 else UI.LINE
			text(r.position + Vector2(12, 29), Loot.FINDS[k][0], 21, c)
			text(r.position + Vector2(300, 29), {"food": "food", "shiny": "shiny"}.get(Loot.FINDS[k][2], ""), 17, UI.AMBER if left_of(k) > 0 else UI.LINE)
			text(r.position + Vector2(358, 29), "x%d" % left_of(k), 19, c)
		if l.size() > ROWS: draw_rect(Rect2(R.position + Vector2(414, 66 + float(from) / l.size() * ROWS * 46), Vector2(6, float(ROWS) / l.size() * ROWS * 46)), UI.LINE)
		middle(Vector2(area.get_center().x, area.position.y + 556), "%s: put it in     left, right: another slip     %s: %s" % [Controls.key("use"), Controls.key("back"), "leave it" if put_in == ["", "", ""] else "take it all out"], 21, UI.DIM)
