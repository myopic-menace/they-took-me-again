class_name Lining
extends Mini
## The inside of his coat: three pockets for proper equipment (gear.gd), and what's staying at home. Everett picked this look from three, on
## Dec 27 2026. It opens from the pause menu, from his coat, and by itself when he's bought a fourth. A thing a mission needs doesn't have to
## be in a pocket: Gear.has() is whether he owns it, and Gear.worn() is whether it's doing him any good.
##
## {"new": id} for what he's just bought, {"back": what shuts it} from the pause menu.

const FULL := Vector2(1280, 800)
const PLANK := 674.0 # where what's staying at home stands
const DOES := {"zinc": ["The sun takes twice", "as long to get to him"], "cards": ["People tire him out", "a lot less"], "lamp": ["Finds more in drawers,", "and sees in dark holes"], "felt": ["Sneaks faster, and", "he's harder to notice"],
	"flask": ["Fizz lasts", "a lot longer"], "loupe": ["Every case pays more", "and counts for more"], "point": ["People he explains to", "drop off sooner"]}
## Two lines for a pocket, if it doesn't go on one.
const SHORT := {"cards": "Cards that say \"BUSY\"", "point": "A telescoping pointer"}
## [how far down its feet are, how big, turned]
const SITS := {"zinc": [292, 1.9, 0], "cards": [286, 1.75, 0], "lamp": [315, 1.75, -18], "felt": [304, 1.75, 24], "flask": [348, 1.75, 20], "loupe": [312, 1.9, 24], "point": [312, 1.6, 0]}

var at_ := 0 # 0 to 2 are the pockets, and from 3 on is the plank
var hand := "" # what he's got in his hand, and it's got to go in one of them
var said := ""
var room: Scenery
var _put: Array = [] # what's in the picture now
var _was_like := ""
var _due := false


func _init(opts := {}) -> void:
	super(opts)
	page_only = true


func begin() -> void:
	corner = false
	var k: String = o.get("new", "")
	if k != "" and k in loose():
		hand = k
		said = "He's only got three pockets. What stays home?"


func auto() -> void: end()


static func loose() -> Array: return Gear.ORDER.filter(func(id: String) -> bool: return id not in Gear.on())
func in_(i: int) -> String: return Gear.on()[i] if i < Gear.on().size() else ""


func from() -> Vector2: return ((size - FULL) / 2.0).round()
func pocket(i: int) -> Rect2: return Rect2(from() + Vector2(205 + i * 310, 92), Vector2(250, 366))
func stand(i: int) -> Vector2:
	var n := loose().size()
	return from() + Vector2(640.0 + (i - (n - 1) / 2.0) * minf(230.0, 1010.0 / n), PLANK)
func shelf(i: int) -> Rect2: return Rect2(stand(i) - Vector2(84, 118), Vector2(168, 124))


func choose() -> void:
	said = ""
	var l := loose()
	if hand != "": # it goes in here, and whatever was in here goes on the plank
		if at_ > 2:
			hand = ""
			return
		var old := in_(at_)
		if old != "" and Gear.held(old):
			said = "Somebody's still got that. I'm keeping its place warm."
			Sound.play("bonk", -10.0)
			return
		Gear.swap(at_, hand)
		said = "In it goes."
		hand = ""
		Sound.play("item")
		return
	if at_ < 3:
		var k := in_(at_)
		if k == "":
			said = "It's got lint in it. It's good lint."
			return
		if Gear.held(k):
			said = "Somebody's still got that. I'm keeping its place warm."
			return
		Gear.leave(k)
		said = "That stays home."
		Sound.play("tick")
		return
	var id: String = l[at_ - 3]
	if not Gear.has(id):
		said = "I haven't got one of those. I can feel where it'd go."
		Sound.play("bonk", -10.0)
	elif Gear.on().size() < 3:
		Gear.swap(3, id)
		said = "In it goes."
		Sound.play("item")
		at_ = Gear.on().size() - 1
	else:
		hand = id
		at_ = 0
		said = "What stays home?"
		Sound.play("tick")


func shut() -> void:
	G.save()
	if o.has("back"): o.back.call()
	else: end()


func _input(e: InputEvent) -> void:
	if ended or o.has("back") and get_index() != get_parent().get_child_count() - 1: return
	var n := loose().size()
	var was := at_
	if e.is_action_pressed("g_right"): at_ = (at_ + 1) % 3 if at_ < 3 else 3 + (at_ - 2) % n
	elif e.is_action_pressed("g_left"): at_ = (at_ + 2) % 3 if at_ < 3 else 3 + (at_ - 4 + n) % n
	elif (e.is_action_pressed("g_down") or e.is_action_pressed("g_up")) and hand == "" and n > 0: at_ = _across()
	elif e.is_action_pressed("g_use"): choose()
	elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or e.is_action_pressed("g_bag"):
		if hand != "" and not o.has("new"):
			hand = ""
			said = ""
		else:
			get_viewport().set_input_as_handled()
			Sound.play("pick", -10.0)
			shut()
			return
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		for i in 3 + n:
			if (pocket(i) if i < 3 else shelf(i - 3)).has_point(mouse_at(e)):
				if at_ == i or hand != "" and i < 3:
					at_ = i
					choose()
				at_ = i
				break
	else: return
	at_ = clampi(at_, 0, 2 + loose().size())
	if at_ != was and hand == "" and not e.is_action_pressed("g_use"): said = ""
	get_viewport().set_input_as_handled()


## The nearest one above, or below.
func _across() -> int:
	var x := pocket(at_).get_center().x if at_ < 3 else stand(at_ - 3).x
	var best := 0
	var far := 9999.0
	for i in (range(3, 3 + loose().size()) if at_ < 3 else range(3)):
		var d := absf((pocket(i).get_center().x if i < 3 else stand(i - 3).x) - x)
		if d < far:
			far = d
			best = i
	return best


# ================================================================ what it looks like

func _build() -> void:
	room = Scenery.new(self, FULL, 800, {"tilt": 0.0, "per": 300.0, "dim": 0.95})
	room.wall(Color("5a4438"), 8)
	var lining := Color("b0525c")
	room.panel(Rect2(120, -10, 1040, 790), lining, 8, 0.05)
	for i in 9: room.panel(Rect2(150 + i * 122, -10, 3, 790), lining.darkened(0.25), 0, 0.055)
	var cloth := Color("4a4a58")
	for q: Array in [[60.0, 1.0], [1220.0, -1.0]]: # held open
		room.panel(Rect2(q[0] - 75, -10, 150, 830), cloth, 8, 0.16)
		room.panel(Rect2(q[0] + q[1] * 78 - 8, -10, 16, 830), cloth.darkened(0.25), 8, 0.18)
		for i in 3: room.m.bar(room.wall_at(q[0] + q[1] * 30, 160 + i * 200, 0.17), room.wall_at(q[0] + q[1] * 30, 160 + i * 200, 0.21), 0.05, Color("c8a868"), 0, 0.0, 12)
	for i in 3:
		var x := 330.0 + i * 310.0
		room.panel(Rect2(x - 118, 280, 236, 170), Color("8e3a44"), 8, 0.5)
		room.panel(Rect2(x - 122, 274, 244, 22), Color("dc848c"), 8, 0.53)
		for k in 10: room.panel(Rect2(x - 108 + k * 22.5, 436, 12, 3), Color("e8c8a0"), 0, 0.51)
		for s: float in [-110.0, 107.0]: for k in 6: room.panel(Rect2(x + s, 306 + k * 22, 3, 12), Color("e8c8a0"), 0, 0.51)
	room.panel(Rect2(0, PLANK + 8, 1280, 130), Color("6a4a30"), 1, 0.7)
	room.panel(Rect2(0, PLANK, 1280, 14), Color("8a6440"), 1, 0.75)


func _one(id: String, at: Vector3, big: float, turned := 0.0, tint := Color.TRANSPARENT) -> void:
	var m := Kit.Mesher.new()
	Gear.thing(m, id)
	var n := Kit.show(m.done())
	if tint.a > 0.0:
		var p := StandardMaterial3D.new()
		p.albedo_color = tint
		p.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		for q: Node in [n] + n.get_children(): if q is GeometryInstance3D: q.material_override = p
	_put.append(room.put(n, at, turned, big))


## Whatever's moved, moved.
func _fill() -> void:
	var like := str([Gear.on(), hand, loose().map(Gear.has), Gear.on().map(Gear.held)])
	if like == _was_like: return
	_was_like = like
	for n: Node3D in _put: n.queue_free()
	_put.clear()
	for i in 3:
		var k := in_(i)
		if k != "": _one(k, room.wall_at(330.0 + i * 310.0, SITS[k][0], 0.26), SITS[k][1], SITS[k][2], Color("5a1e28") if Gear.held(k) else Color.TRANSPARENT)
	var l := loose()
	for i in l.size():
		if l[i] != hand: _one(l[i], room.wall_at(stand(i).x - from().x, PLANK, 0.4), (1.15 if l.size() < 6 else 0.85) * (0.85 if l[i] == "flask" else 1.0), 0.0, Color.TRANSPARENT if Gear.has(l[i]) else Color("4a1a20"))
	room.again()


func _draw() -> void:
	if room == null: _build()
	_fill()
	var a := from()
	draw_rect(Rect2(Vector2.ZERO, size), Color("1c1c24"))
	room.show(self, a)
	middle(a + Vector2(640, 48), "INSIDE HIS COAT", 34, UI.GREEN, Kit.bold)
	for i in 3:
		var x := a.x + 330 + i * 310
		var k := in_(i)
		if k == "": middle(Vector2(x, a.y + 380), "Empty", 22, Color("f4dcc8"), Kit.bold)
		else:
			middle(Vector2(x, a.y + 366), SHORT.get(k, Gear.name_of(k)), 22, UI.TEXT, Kit.bold)
			for j in 2: middle(Vector2(x, a.y + 394 + j * 24), DOES[k][j] if not Gear.held(k) else ["Somebody's holding on", "to it for now"][j], 19, Color("f4dcc8"))
	draw_rect(pocket(at_) if at_ < 3 else shelf(at_ - 3), UI.AMBER, false, 4.0)
	if hand != "" and at_ < 3: PocketPics.draw(self, pocket(at_).position + Vector2(226, 20), "gear:" + hand, 1.4)
	if said == "": middle(a + Vector2(640, 500), "STAYING HOME" if loose().any(Gear.has) else "NOT YET", 20, Color("ffe4d4"), Kit.bold)
	if said != "": captioned(a + Vector2(640 - Kit.ui.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x / 2.0, 494), said, 22, UI.TEXT)
	if at_ > 2 and hand == "": # what that is, on the front of the plank
		var k: String = loose()[at_ - 3]
		var t_ := "%s. %s" % [Gear.name_of(k), Gear.ALL[k][5]] if Gear.has(k) else "Something he hasn't got. $%d, at %s" % [Gear.price(k), Gear.shop(k)]
		middle(a + Vector2(640, 722), t_, 22, UI.TEXT, Kit.bold)
	draw_rect(Rect2(0, a.y + 748, size.x, size.y - a.y - 748), Color(0.05, 0.05, 0.06, 0.94))
	var b := "%s Look around     %s %s     %s %s" % [Controls.key("move") if Controls.pad else Controls.key("left") + Controls.key("right"), Controls.key("use"), "Put it here" if hand != "" else "Take it out" if at_ < 3 else "Put it in a pocket" if Gear.has(loose()[at_ - 3]) else "Feel for it", Controls.key("back"), "Never mind" if hand != "" else "Close"]
	middle(a + Vector2(640, 782), b, 21, UI.TEXT)


# ================================================================ a test

## The robot for gear.gd plays this. A small game can't have one: robot is something else in there.
static func check() -> void:
	var bad := func(t_: String) -> void: push_error("ROBOT FAILED: the lining, " + t_)
	G.extra.erase("gear")
	Extras.box("gear")["own"] = {"zinc": true, "lamp": true, "flask": true, "point": true, "felt": true} # a save from before there were pockets
	if Gear.on() != ["felt", "flask", "point"]: bad.call("an old save has %s on" % [Gear.on()])
	if Gear.worn("zinc") or not Gear.worn("point") or not Gear.has("zinc"): bad.call("it isn't clear what's doing him any good")
	Gear.give("cards")
	if Gear.on().size() != 3 or "cards" in Gear.on(): bad.call("a fourth one went in")
	var m := Lining.new({"new": "cards"})
	m.begin()
	m.at_ = 1
	m.choose()
	if Gear.on() != ["felt", "cards", "point"] or m.hand != "": bad.call("he can't swap one: %s" % [Gear.on()])
	m.at_ = 0
	m.choose()
	if Gear.on() != ["cards", "point"]: bad.call("he can't take one out")
	m.at_ = 3 + Lining.loose().find("zinc")
	m.choose()
	if Gear.on() != ["cards", "point", "zinc"]: bad.call("he can't put one in")
	m.at_ = 3 + Lining.loose().find("loupe")
	m.choose()
	if Gear.on().size() != 3 or m.hand != "": bad.call("he's got one he hasn't got")
	Gear.hold("point", true)
	if Gear.worn("point") or "point" in Gear.takeable(): bad.call("it's held, and it still works")
	m.at_ = 1
	m.choose()
	if "point" not in Gear.on(): bad.call("he took out what somebody's holding")
	Gear.hold("point", false)
	m.free()
	for k: String in Gear.ORDER: if not DOES.has(k) or not SITS.has(k): bad.call("no pocket for the " + k)
	G.extra.erase("gear")
	for k: String in ["zinc", "lamp"]: Gear.give(k)
	if Gear.on() != ["zinc", "lamp"]: bad.call("the first ones don't go in by themselves: %s" % [Gear.on()])
	G.extra.erase("gear")
	print("ROBOT three pockets")
