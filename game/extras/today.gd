class_name Today
extends RefCounted
## What Norb's doing today: three things on a pad by the desk, out of everything the game's already got. One's for money, one's at
## home, one's out in town, and only things he can do right now. They cross themselves off, wherever he does them. When all
## three are done there's supper, upstairs, with Mom (supper.gd). Then he turns the page. Nothing's timed, and nothing's lost.
##
## To add one: a line in ALL, how it's counted in count(), when it's on in can(), where it is in where(), and what he tells
## Mom about it in Supper.DID. It counts as done once count() has gone up.
##
## A file in extras/ can add one of its own instead, with `static func todo() -> Dictionary`: {"id": "xx", "kind": "town",
## "words": "Do the THING.", "at": "Where it is, in his words.", "n": how often he's done it, "can": whether he could go now,
## "to": [place, thing], "name": "what the arrow calls it", "mom": [[["Norb", ...], ["Mom", ...]], [the same, another way]]}
##
## Extras.box("today"): "list" [id], "was" [what it counted when it was written down], "ok" [0 or 1], "day" how many lists, "seen" he's looked at it,
## "good" how many suppers, "menu", "had" [ids lately], "swaps", "hide" 1 if it isn't to be in the corner

const NEWS := {"today": {"when": ["post", 4], "in": "basement", "thing": "td_pad", "say": ["I've made a list", "It's on the pad by the desk. Three things, for whenever I like. When they're crossed off, there's supper."], "c": "f0e2a0"}}
const KEEPS := ["today"]
const HATS := [["td_napkin", "The Napkin", "Mom folded it. It's a boat. It's also a HAT. It's the only thing we've both ever been right about.", "won"]]
const MEDALS := {"td_five": ["Home For Supper", "Five times. I sat on a CHAIR. I used the fork she wanted.", "Finish the day's list, and go up for supper, five times."],
	"td_fridge": ["It Was On The Fridge", "I read it from left to right. Then I read it again, sitting down.", "Read everything Mom's put on the fridge."]}
const FACTS := ["If you write down something you've already done, you get to cross it off. That isn't cheating. That's ACCOUNTING.",
	"The first to-do list had one thing on it. It said \"LIST\".", "A pencil can draw a line thirty five miles long. I've never needed one LONGER than that.",
	"Refrigerator magnets don't do anything to the food. I asked the FOOD.", "Supper and dinner are different meals. People have stopped talking over LESS.",
	["@Mom", "You've got the fork on the left, Mother. In the navy it's on the TABLE."], ["pudding", "Everybody on this street has supper at six. Nobody ORGANIZED it. Think about that."]]
const PAY := 4
const LATELY := 8 # how many he doesn't write down again so soon
const KINDS := ["work", "home", "town"]
## id: [kind, what he's written, where it is]
const ALL := {
	"odd": ["work", "Do an ODD JOB. For money.", "My card's up outside the Gulp 'n' Go."],
	"round": ["work", "Do the PAPER ROUND.", "The red wagon, on Maple Street."],
	"cross": ["work", "Mind the CROSSING. With the sign.", "Across from my house. It's a stop sign on a stick."],
	"lost": ["work", "Mind the LOST PROPERTY.", "The table outside the Sheriff's."],
	"night": ["work", "Work a NIGHT. A whole one.", "There's a board of cards, near the pond."],
	"stand": ["work", "Open the SNACK STAND.", "My own stand. On Maple Street."],
	"petty": ["work", "Solve one of Dale's SMALL CRIMES.", "The Sheriff's filing cabinet. He won't mind."],
	"cart": ["work", "Take a lost CART home.", "Upper Pudding. They're all over the place."],
	"chore": ["work", "Do a CHORE. Before I'm asked.", "Mom's chart, in the kitchen."],
	"tip": ["work", "Answer the RED PHONE, and sort it out.", "The Tip Line. By my bed."],
	"daily": ["home", "Do today's CONSPIRACY.", "The calendar, by the radio."],
	"snack": ["home", "Make a SNACK. In the interest of science.", "The Snack Laboratory. It's a table."],
	"tape": ["home", "Do the next KATANA TAPE.", "The TV at the top of the driveway."],
	"pinball": ["home", "Play one game of PINBALL. One.", "My OWN table. In my OWN lair."],
	"forum": ["home", "Be RIGHT about something, on the forum.", "The computer."],
	"radio": ["home", "Find a NEW radio station.", "The radio rig. Turn it SLOWLY."],
	"dream": ["home", "Have a NAP. Take notes.", "The bed."],
	"soap": ["home", "Watch MOM'S STORIES. With Mom.", "The television, upstairs."],
	"mile": ["home", "Go a TENTH OF A MILE.", "The treadmill. It's under the coats."],
	"comic": ["town", "Buy ONE thing at the comics truck.", "The Longbox, on Maple Street."],
	"tale": ["town", "Ask %s how it's GOING.", "And then let them finish."],
	"cat": ["town", "Pet a CAT.", "There's one near here. There's one near everywhere."],
	"debate": ["town", "Win a DEBATE.", "Anybody. Say \"well, ACTUALLY\"."],
	"goings": ["town", "Look into the thing that's turned up in town.", "Everybody's been to see it but me."],
	"arcade": ["town", "Play something at the ARCADE.", "Quarter Life, at Pudding Plaza."],
	"table": ["town", "%s", "The folding table, across from the Sheriff's."],
	"stakeout": ["town", "Sit in a lawn chair, and WATCH somebody.", "There's one out already. Facing them."]}

static var _wait := 0.0


## The ones other files have added.
static func more(id: String) -> Dictionary:
	for f: GDScript in Extras.having("todo"):
		var d: Dictionary = f.call("todo")
		if d.get("id", "") == id: return d
	return {}


static func ids() -> Array: return ALL.keys() + Extras.having("todo").map(func(f: GDScript) -> String: return f.call("todo").id)
static func kind(id: String) -> String: return ALL[id][0] if ALL.has(id) else str(more(id).get("kind", ""))
static func at(id: String) -> String: return ALL[id][2] if ALL.has(id) else str(more(id).get("at", ""))
static func called(id: String, thing: String) -> String: return NAMES.get(id, str(more(id).get("name", thing.trim_prefix("@"))))


static func box() -> Dictionary: return Extras.box("today")
static func num(k: String) -> int: return int(box().get(k, 0))
static func list() -> Array: return box().get("list", [])
static func ready() -> bool: return G.did("files") and G.special == "" and G.hero == "Norb" and Pace.open("today")
static func done() -> int: return (box().get("ok", []) as Array).reduce(func(n: int, v: Variant) -> int: return n + int(v), 0)
static func all_done() -> bool: return list().size() == 3 and done() == 3
static func knows() -> bool: return num("seen") == 1 or Pace.sub("told").has("today") # that there's a list at all
static func ok(i: int) -> bool: return int(box().ok[i]) == 1


# ================================================================ what there is to do

static func _sum(d: Variant) -> int: return (d as Dictionary).values().reduce(func(n: int, v: Variant) -> int: return n + int(v), 0) if d is Dictionary else 0


## How often he's done it, ever. It only has to go up.
static func count(id: String) -> int:
	match id:
		"odd": return OddJobs.at("jobs")
		"round", "cross", "lost": return StandIn.num(id, "runs")
		"night": return Nights.at("runs")
		"stand": return int(SnackStand.box().get("served", 0))
		"petty": return Petty.solved()
		"cart": return Uptown.num("carts")
		"chore": return Chores.LIST.filter(func(c: Dictionary) -> bool: return int(G.cases.get(c.id, 0)) < 0).size()
		"tip": return Tips.closed()
		"daily": return Daily.done()
		"snack": return _sum(Snacks.box().get("made")) + int(Snacks.box().get("browns", 0))
		"tape": return Blade.done()
		"pinball": return int(Pinball.box().get("games", 0))
		"forum": return Forum.nods()
		"radio": return OnAir.found()
		"dream": return Dreams.dreamed()
		"comic": return ComicBooks.sub("own").size() + ComicBooks.sub("figs").size()
		"tale": return Neighbors.TALES.keys().reduce(func(n: int, k: String) -> int: return n + Neighbors.at(k), 0)
		"cat": return _sum(Cats.box().get("met"))
		"debate": return _sum(Debate.box().get("won"))
		"goings": return Goings.ends().size() * 10 + Goings.part() * 2 + int(Goings.box().get("done", false))
		"arcade": return _sum(Quarters.box().get("plays"))
		"stakeout": return Stakeout.done()
		"soap": return Lance.num("n")
		"mile": return Mile.num("n")
		"table": return _sum(TableDays.box().get("seen"))
	return int(more(id).get("n", 0))


## Whether it's something he could go and do now.
static func can(id: String) -> bool:
	match id:
		"odd": return OddJobs.ready()
		"round", "cross", "lost": return StandIn.ready()
		"night": return Workshop.ready(null)
		"stand": return SnackStand.open()
		"petty": return Petty.ready() and not Petty.on()
		"cart": return G.did("been_up_town")
		"chore": return Chores.left() > 0
		"tip": return Tips.ready() and not Tips.on()
		"daily": return Daily.fresh()
		"snack": return Snacks.ready()
		"tape": return Blade.ready() and Blade.box().has("got") and Blade.done() < Blade.TAPES.size() and Blade.has_tape(Blade.done())
		"pinball": return Lair.has("pinball") and Lair.sub("at").has("pinball")
		"forum": return G.chapter >= 2 and Forum.on()
		"radio": return OnAir.found() > 0 and OnAir.found() < OnAir.STATIONS.size()
		"dream": return Dreams.dreamed() < Dreams.LIST.size()
		"comic": return ComicBooks.ready() and Purse.cash() >= 12
		"tale": return _tale() != ""
		"cat": return true
		"debate": return G.chapter >= 2 and Pace.open("debate")
		"goings": return Goings.on() and Goings.now() != "" and not Goings.box().get("done", false)
		"arcade": return G.did("been_mall")
		"stakeout": return _chair() != []
		"soap": return Lance.on()
		"mile": return Mile.fresh()
		"table": return TableDays.on() != "" and TableDays.num("went") == 0
	return more(id).get("can", false)


## Where the arrow goes for it: [place, thing]. Empty if it's anywhere.
static func where(id: String) -> Array:
	match id:
		"odd": return ["pudding", "od_board"]
		"round", "cross", "lost": return ["pudding", StandIn.JOBS[id].id]
		"night": return ["pudding", "nw_board"]
		"stand": return ["pudding", "st_stand"]
		"petty": return ["pudding", "swampfile"]
		"chore": return ["pudding", "chart"]
		"tip": return ["basement", "redphone"]
		"daily": return ["basement", "daycal"]
		"snack": return ["basement", "sn_table"]
		"tape": return ["pudding", "bl_tv"]
		"pinball": return ["basement", "lr_pinball"]
		"forum": return ["basement", "pc"]
		"radio": return ["basement", "radio"]
		"dream": return ["basement", "bed"]
		"comic": return ["pudding", "cx_truck"]
		"tale": return ["pudding" if _tale() == "" else str(Neighbors.TALES[_tale()].get("in", "pudding")), "@" + _teller()]
		"debate": return ["pudding", "@Wanda"]
		"goings": return ["pudding", "go_it"]
		"arcade": return ["mall", "cab0"]
		"stakeout": return _chair()
		"soap": return ["pudding", "tv"]
		"mile": return ["basement", "treadmill"]
		"table": return ["pudding", "fd_table"]
		"cart":
			for k: String in Uptown.sub("strays"): return ["up_town", "up_cart" + k]
			return ["up_town", "up_cart0"]
		"cat":
			for p: String in [G.place, "basement", "pudding"]: # whoever's nearest, for these few minutes
				var l: Array = Cats.plan(int(G.seconds / Cats.TURN)).get(p, [])
				if not l.is_empty(): return [p, "cats_" + l[0]]
	return more(id).get("to", [])


static func _been(p: String) -> bool: return p in ["pudding", "basement"] or G.did("been_" + p)


## The neighbor's story that's got a next bit.
static func _tale() -> String:
	if G.chapter < 2 or Game.me == null: return ""
	for k: String in Neighbors.TALES:
		if not Neighbors.over(k) and Game.me.story.at_least(Neighbors.TALES[k].get("after", "wake")) and _been(Neighbors.TALES[k].get("in", "pudding")) and G.seconds >= float(Neighbors.box().get("t_" + k, 0.0)): return k
	return ""


static func _teller() -> String:
	var k := _tale()
	return Neighbors.TALES[k].parts[Neighbors.at(k)][0] if k != "" else "Wanda"


static func _chair() -> Array:
	for q: Dictionary in Stakeout.LIST:
		if Stakeout.there(q.id) and not G.looked.has("so_" + q.id) and _been(q.place): return [q.place, "so_" + q.id]
	return []


## What he's written, with whoever it is.
static func words(id: String) -> String:
	if id == "table": return str(TableDays.DAYS.get(TableDays.on(), {}).get("pad", "See who's got the TABLE."))
	if not ALL.has(id): return str(more(id).get("words", ""))
	var t: String = ALL[id][1]
	return t % (box().get("who", "somebody") as String) if "%s" in t else t


# ================================================================ the list

static func choices(of := "") -> Array:
	return ids().filter(func(id: String) -> bool: return (of == "" or kind(id) == of) and id not in list() and can(id))


## One he hasn't had lately, if there is one.
static func _pick(l: Array) -> String:
	if l.is_empty(): return ""
	var had: Array = box().get("had", [])
	var fresh := l.filter(func(id: String) -> bool: return id not in had)
	if not fresh.is_empty(): return fresh.pick_random()
	l.sort_custom(func(a: String, b: String) -> bool: return had.rfind(a) < had.rfind(b))
	return l[0]


static func _write(i: int, id: String) -> void:
	box().list[i] = id
	box().was[i] = count(id)
	if id == "tale": box()["who"] = _teller()
	var had: Array = box().get_or_add("had", [])
	had.append(id)
	while had.size() > LATELY: had.pop_front()


static func deal() -> bool:
	if choices().size() < 3 + int(not list().is_empty()): return false
	box().merge({"list": ["", "", ""], "was": [0, 0, 0], "ok": [0, 0, 0], "new": 1, "menu": Supper.next_menu()}, true)
	box()["day"] = num("day") + 1
	TableDays.deal()
	for i in 3:
		var id := _pick(choices(KINDS[i]))
		_write(i, id if id != "" else _pick(choices()))
	return true


## Something else instead. It needn't be the same kind of thing.
static func swap(i: int) -> bool:
	if ok(i): return false
	var l := choices(kind(list()[i]))
	if l.size() < 2: l = choices()
	if l.is_empty(): return false
	_write(i, _pick(l))
	return true


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0 or not ready() or not g.story.cases_open(): return
	_wait = 0.5
	look(g)


static func look(g: Game) -> void:
	if list().is_empty():
		deal()
		return
	for i in 3:
		if ok(i): continue
		var id: String = list()[i]
		if not knows(): box().was[i] = count(id)
		if id not in ids(): # from some other version
			swap(i)
			continue
		var n := count(id)
		if n > int(box().was[i]): cross(g, i)
		elif n < int(box().was[i]): box().was[i] = n # it's started over


static func cross(g: Game, i: int) -> void:
	box().ok[i] = 1
	Purse.earn(g, PAY)
	if all_done(): g.ui.toast("That's the whole list", "There's supper on the kitchen table. Tonight it's %s." % (Supper.MENU[num("menu")][0] as String).to_lower(), UI.AMBER)
	else: g.ui.toast("Crossed off: %d of 3" % done(), "%s  +$%d" % [words(list()[i]), PAY], Color("f0e2a0"))
	G.save()


## For the corner of the screen, when he isn't following anything: [the line, what's next]
static func corner() -> Array:
	if not ready() or list().is_empty() or not knows() or num("hide") == 1 or not Game.me.story.cases_open(): return ["", ""]
	if all_done(): return ["Supper's on", "It's %s. It's on the kitchen table." % (Supper.MENU[num("menu")][0] as String).to_lower()]
	return ["Today: %d of 3" % done(), words(next())]


static func next() -> String:
	for i in 3: if not ok(i): return list()[i]
	return ""


# ================================================================ the pad

static func people(p: Place) -> void:
	if not ready(): return
	if p.key == "basement" and not p.things.has("td_pad"): p.put("td_pad", 1.09, 2.35, 90, {}, {"id": "td_pad", "name": "Today's list", "reach": 1.35, "free": true})
	if p.key == "pudding": Supper.fridge(p)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "td_pad": # yellow, with a pencil on a string
		m.box(Vector3(0, 1.32, 0.02), Vector3(0.36, 0.5, 0.03), Color("f0dc82")).box(Vector3(0, 1.55, 0.04), Vector3(0.38, 0.07, 0.04), Color("8a3a34"))
		m.say(Vector3(0, 1.47, 0.04), Vector3.ZERO, "TODAY", 0.085, Color("2a3a6a"))
		for i in 3:
			m.box(Vector3(-0.12, 1.37 - i * 0.09, 0.037), Vector3(0.035, 0.035, 0.004), Color("2a3a6a")).box(Vector3(0.03, 1.37 - i * 0.09, 0.037), Vector3(0.2 - i * 0.03, 0.01, 0.004), Color("2a3a6a"))
		m.bar(Vector3(0.19, 1.55, 0.04), Vector3(0.23, 1.2, 0.05), 0.004, Color("e8e4d8")).bar(Vector3(0.23, 1.2, 0.05), Vector3(0.24, 1.04, 0.05), 0.012, Color("d8a03a"))
		return true
	return Supper.build(kind, m, o)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool: return Supper.hat_(which, m, y)


static func verb(id: String) -> String:
	if id == "td_pad": return "Look at today's list"
	return Supper.verb_(id) if ready() else ""


static func wants(id: String) -> bool:
	if id == "td_pad": return num("new") == 1 and num("good") < 3
	return id == "table" and ready() and all_done() and G.place == "pudding" and Game.me.story.cases_open()


static func use(s: Story, id: String) -> bool:
	if id == "td_pad":
		if list().is_empty() and not deal():
			s.g.bark("It's a blank page. I haven't got three things to do. YET.")
			return true
		look(s.g)
		var m := Page.new()
		await s.g.play(m)
		if not m.way.is_empty(): s.g.lead(m.way)
		return true
	return await Supper.use_(s, id)


static func medal(id: String) -> bool: return num("good") >= (5 if id == "td_five" else Supper.WORDS.length())
static func left() -> Array: return [["Suppers, upstairs", mini(num("good"), Supper.WORDS.length()), Supper.WORDS.length(), "Do the three things on the pad. Then go up to the kitchen table.", "There's a pad on the wall, by the desk."]] if ready() else []


class Page extends Workshop.Paper:
	## Three things, and what's for supper. `way` is where the arrow goes afterward.
	const LINE := 104.0
	var at_ := 0
	var way: Array = []
	var back := Callable()
	var go := Callable()
	var no := 0.0
	var said := ""

	func begin() -> void:
		back = o.get("back", Callable())
		go = o.get("go", Callable())
		Today.box().merge({"new": 0, "seen": 1}, true)
		for i in range(2, -1, -1): if not Today.ok(i): at_ = i

	func auto() -> void:
		if not back.is_valid(): end()

	func step(dt: float) -> void: no -= dt

	func _shut() -> void:
		if back.is_valid():
			ended = true
			if go.is_valid() and not way.is_empty(): go.call(way)
			else: back.call()
		else: end()

	func _say(t_: String) -> void:
		said = t_
		no = 3.0
		Sound.play("bonk", -10.0)

	func _go() -> void:
		if at_ == 3:
			Today.box()["hide"] = 1 - Today.num("hide")
			Sound.play("tick")
			return
		if Today.all_done(): way = ["pudding", "table", "the kitchen table"]
		elif Today.ok(at_): return _say("That's DONE. I'm not doing it twice.")
		else:
			var to := Today.where(Today.list()[at_])
			var g: Game = Game.me
			if to.is_empty() or not g.leads(to): return _say("I'm standing on it. Or as near as makes no difference." if not to.is_empty() and to[0] == G.place else "The arrow can't get there from here. I'll have to KNOW the way.")
			way = to + [Today.called(Today.list()[at_], to[1])]
		Sound.play("good")
		_shut()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or get_index() != get_parent().get_child_count() - 1: return
		var view := get_viewport() # it's gone by the time he's put it down
		if e.is_action_pressed("g_down"): _to(at_ + 1)
		elif e.is_action_pressed("g_up"): _to(at_ - 1)
		elif e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			if at_ == 3: _go()
			elif Today.swap(at_):
				Sound.play("paper")
				no = 0.0
			else: _say("That's DONE. It stays done." if Today.ok(at_) else "There's nothing to swap it FOR.")
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): _shut()
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			var i := _row(mouse_at(e))
			if i >= 0:
				at_ = i
				_go()
		elif e is InputEventMouseMotion:
			var i := _row(mouse_at(e))
			if i >= 0: at_ = i
			return
		elif Mini.pressed(e): _go()
		else: return
		view.set_input_as_handled()

	func _to(i: int) -> void:
		at_ = posmod(i, 4)
		Sound.play("tick", -8.0)

	func _pad() -> Rect2: return Rect2(area.get_center().x - 330, area.position.y - 6, 660, 566)

	func _row(p: Vector2) -> int:
		var r := _pad()
		for i in 3: if Rect2(r.position + Vector2(14, 78 + i * LINE), Vector2(632, LINE - 8)).has_point(p): return i
		return 3 if Rect2(r.position + Vector2(14, 504), Vector2(632, 46)).has_point(p) else -1

	func _draw() -> void:
		grow(700)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var r := _pad()
		sheet(r, Color("f4e6a0"))
		draw_rect(Rect2(r.position, Vector2(r.size.x, 16)), Color("8a3a34"))
		for i in 16: draw_line(r.position + Vector2(14, 84 + i * 29), r.position + Vector2(646, 84 + i * 29), Color(0.4, 0.55, 0.8, 0.2), 1.0)
		draw_line(r.position + Vector2(76, 16), r.position + Vector2(76, 566), Color(0.8, 0.3, 0.3, 0.35), 1.5)
		hand(r.position + Vector2(92, 62), "TODAY", 38, Color("8a2a2a"))
		var what: String = TableDays.DAYS[TableDays.on()].name if TableDays.on() not in ["", "none"] else ""
		hand(r.position + Vector2(200, 60), "" if what == "" else "(%s)" % what, 24)
		if Today.num("good") > 0: hand(r.position + Vector2(472, 60), "Good days: %d" % Today.num("good"), 25)
		var green := Color("2a6a3a")
		for i in 3:
			var id: String = Today.list()[i]
			var y := r.position.y + 78 + i * LINE
			var did := Today.ok(i)
			if i == at_: draw_rect(Rect2(r.position.x + 14, y, 632, LINE - 8), Color(0.85, 0.55, 0.1, 0.22))
			draw_rect(Rect2(r.position.x + 32, y + 18, 26, 26), green if did else INK, false, 2.5)
			if did: draw_polyline(PackedVector2Array([Vector2(r.position.x + 36, y + 30), Vector2(r.position.x + 44, y + 40), Vector2(r.position.x + 64, y + 10)]), green, 4.5)
			var px := 30
			while px > 22 and Kit.hand.get_string_size(Today.words(id), HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 540.0: px -= 1
			hand(Vector2(r.position.x + 92, y + 40), Today.words(id), px, green if did else INK)
			if did: draw_line(Vector2(r.position.x + 90, y + 32), Vector2(r.position.x + 96 + Kit.hand.get_string_size(Today.words(id), HORIZONTAL_ALIGNMENT_LEFT, -1, px).x, y + 29), green, 2.5)
			else: hand(Vector2(r.position.x + 92, y + 74), Today.at(id), 23, Color("5a5a6a"))
		var menu: String = Supper.MENU[Today.num("menu")][0]
		hand(r.position + Vector2(92, 424), "Then SUPPER. Upstairs. At the table." if not Today.all_done() else "SUPPER'S ON. Upstairs. At the table.", 28, Color("8a2a2a"))
		hand(r.position + Vector2(92, 458), "Tonight: %s." % menu, 24)
		if no > 0.0: hand(r.position + Vector2(92, 492), said, 24, Color("a8443a"), 550)
		if at_ == 3: draw_rect(Rect2(r.position + Vector2(14, 504), Vector2(632, 46)), Color(0.85, 0.55, 0.1, 0.22))
		hand(r.position + Vector2(92, 536), "Keep it in the corner of my eye:  %s" % ("no" if Today.num("hide") == 1 else "yes"), 25)
		var how := ""
		if at_ == 3: how = "%s: change it" % Controls.key("use")
		elif Today.all_done(): how = "%s: show me the way" % Controls.key("use")
		elif not Today.ok(at_): how = "%s: show me the way      %s left or right: something else" % [Controls.key("use"), Controls.key("move")]
		middle(Vector2(area.get_center().x, r.end.y + 36), Controls.tidy(how + "      %s: put it down" % Controls.key("back")), 22, UI.TEXT)


## What the arrow calls it.
const NAMES := {"odd": "Norb's card", "round": "the wagon", "cross": "the crossing", "lost": "the lost property", "night": "the night work board", "stand": "the snack stand", "petty": "the filing cabinet",
	"cart": "a lost cart", "chore": "Mom's chart", "tip": "the red phone", "daily": "the calendar", "snack": "the laboratory", "tape": "the TV on the driveway", "pinball": "the pinball table", "forum": "the computer",
	"radio": "the radio", "dream": "the bed", "comic": "the comics truck", "cat": "a cat", "goings": "whatever that is", "arcade": "the arcade", "stakeout": "a lawn chair", "table": "the folding table", "soap": "the television", "mile": "the treadmill"}


# ================================================================ the test

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED today: " + w)
	var s := g.story
	await g.go("basement", "stairs")
	g.ui.fade(0.0, 0.0)
	if not g.place.things.has("td_pad"): bad.call("there's no pad")
	for id: String in ids():
		if id != "table" and Supper.did(id).size() < 2: bad.call("he's got nothing to tell her about " + id)
		if kind(id) not in KINDS: bad.call("what sort of thing is " + id)
		if can(id) and where(id).is_empty(): bad.call("nowhere to go for " + id)
	var seen := {}
	for n in 60: # sixty lists
		box().erase("list")
		if not deal(): bad.call("couldn't fill a page")
		if list().size() != 3 or list()[0] == list()[1] or list()[1] == list()[2] or list()[0] == list()[2]: bad.call("the same thing twice: %s" % [list()])
		for id: String in list(): seen[id] = int(seen.get(id, 0)) + 1
	print("TODAY what turned up: ", seen, " and couldn't: ", ids().filter(func(id: String) -> bool: return not can(id)))
	for id: String in ids(): # and the thing's there, where it says it is
		if not can(id): continue
		var to := where(id)
		if G.place != to[0]: await g.go(to[0], Vector3(5, 0, 5), 45.0, true)
		to = where(id)
		if to[0] == G.place and s.target(to[1]) == null: bad.call("%s isn't at %s" % [id, to])
	box()["seen"] = 1
	for id: String in ["cat", "cross", "daily"]: # each of these crosses itself off, once
		box().merge({"list": [id, "odd", "tale"], "ok": [0, 1, 1], "was": [count(id), 0, 0]}, true)
		var had := Purse.cash()
		look(g)
		if ok(0): bad.call("%s was crossed off before he'd done it" % id)
		match id:
			"cat": Cats.met()["ash"] = int(Cats.met().get("ash", 0)) + 1
			"cross": StandIn.sub("cross")["runs"] = StandIn.num("cross", "runs") + 1
			"daily": G.daily["done"] = Daily.done() + 1
		look(g)
		look(g)
		if not all_done() or Purse.cash() != had + PAY: bad.call("%s should have been crossed off, and paid once" % id)
	await Supper.robot_(g)


static func play(w: String) -> Mini: # for the pictures: page, done, fridge4, fridge17
	if w.begins_with("fridge"): return Supper.Door.new({"n": int(w.trim_prefix("fridge"))})
	box().merge({"list": ["petty", "goings", "tale"], "was": [0, 0, 0], "ok": [1, 0, 0] if w == "page" else [1, 1, 1], "who": "Mrs. Hendershot", "menu": 1, "good": 6}, true)
	return Page.new()
