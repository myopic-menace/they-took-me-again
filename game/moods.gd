class_name Moods
extends RefCounted
## What's up with him: the little squares in the top right corner, what each one does, and what gets rid of it.
## All of them are small but being out of fizz (needs.gd), and none of them can stop him getting anywhere. What it says is in WHAT, and how much is just under it.

const READ := 8.0 # seconds the small print stays, when one turns up
## id: [what it does, what clears it]. Short: it has to fit in the corner, too.
const WHAT := {
	"fizz": ["Soon he's slow and can't run.", "Buy food, or eat some."],
	"dry": ["Eat or drink something.", "Or stand still a while."],
	"tired": ["Yawns, and walks slower.", "Lie down, or find a bench."],
	"rested": ["Fizz lasts longer.", "Till this evening."],
	"heavy": ["Too many finds on him.", "Go home to the basement."],
	"fed": ["Fizz lasts longer.", ""],
	"sun": ["Running uses more fizz.", "Go indoors."],
	"damp": ["Fizz runs out faster.", "Dries off indoors."],
	"cold": ["Fizz runs out faster.", "Go in, or wrap up."],
	"ill": ["Sneezes when he sneaks.", "Mom's soup clears it."],
	"nerve": ["Explaining is slower.", "Rest at home, or eat."],
	"probed": ["Light gravity: he's a bit quicker.", ""],
	"pants": ["They stare. People tire him out faster.", ""],
	"beige": ["Just walk, and guards ignore him.", ""],
	"foil": ["People tire him out less.", ""],
	"cow": ["Guards have to be closer to notice him.", ""],
}


## The last room he has to talk his way out of. He can't rest or eat in there, so nothing's held against him, and the corner's empty.
static func held(g: Game) -> bool: return g != null and g.place != null and g.place.key == "audit"


static func on(id: String) -> bool:
	match id:
		"sun": return G.sun > 0.3
		"damp": return Game.me != null and Game.me._damp > 0.25
		"nerve": return G.nerve < 0.6 and not Moods.held(Game.me)
		"probed": return Game.me != null and Game.me.place != null and Game.me.place.inside >= 0 and Game.me.place.key == "ship"
		"pants": return G.looks.get("pants", "") == "wrong"
		"beige": return G.looks.get("coat", "") == "beige"
		"foil", "cow": return G.looks.get("hat", "") == id
	return false


## What to multiply things by, for whatever he's got.
static func running() -> float: return (1.15 if on("sun") else 1.0) * (1.15 if on("damp") else 1.0) # the fizz it takes
static func bores() -> float: return 0.88 if on("nerve") else 1.0
static func pace() -> float: return 1.05 if on("probed") else 1.0
static func people() -> float: return Standing.people_() * (1.25 if on("pants") else 1.0) * (0.8 if on("foil") else 1.0)
static func noticed() -> float: return 0.92 if on("cow") else 1.0


## The everyday ones, for the page: [id, name, colour, glyph]. The others aren't mentioned till they happen.
const DAILY := [["fizz", "Low on fizz", "6fbf5f", "F"], ["sun", "Sun exposure", "e8a040", "S"], ["damp", "Damp", "6a9ad8", "W"], ["nerve", "Socially tired", "c86ad0", "N"]]

static var _for := {} # how long each one's been up


static func small(id: String, between := " ") -> String:
	if id == "snack":
		var left := maxi(1, ceili((float(Snacks.box().get("until", 0.0)) - G.seconds) / 60.0))
		var q := Snacks.find(str(Snacks.box().get("on", "")))
		return "%s. Side effect: %s. %d min left." % [Snacks.POWERS[q[6]], Snacks.SIDES[q[7]], left]
	if id.begins_with("his_"): return Standing.WHERE[id.substr(4)] if id != "his_cred" or Standing.next() == "" else "Raises his rank. " + Standing.next()
	return between.join(PackedStringArray(WHAT[id])).strip_edges()


## What he's got just now: [id, name, colour, glyph].
static func now(g: Game) -> Array:
	var l: Array = []
	if Needs.dry or G.fizz <= Needs.EMPTY: l.append(["dry", "Out of fizz: slow, can't run", "6fbf5f", "F"])
	elif G.fizz < 0.45: l.append(["fizz", "Low on fizz" if G.fizz > 0.2 else "Nearly out of fizz", "6fbf5f", "F"])
	if Needs.has("tired"): l.append(["tired", "Tired: slow", "8a9ae8", "Z"])
	elif Needs.rested(): l.append(["rested", "Slept well", "8a9ae8", "Z"])
	if Heavy.on(): l.append(["heavy", "Heavy pockets: slow", "c8a878", "H"])
	if Needs.fed(): l.append(["fed", "Proper meal", "e0a860", "M"])
	if on("sun"): l.append(["sun", "Mild sun exposure" if G.sun < 0.65 else ("Sun exposure" if G.sun < 0.95 else "Medium rare"), "e8a040", "S"])
	if on("damp"): l.append(["damp", "Damp" if g._damp < 0.6 else ("Moist" if g._damp < 0.95 else "Soggy, below the hat"), "6a9ad8", "W"])
	if not Chill.freezing(g).is_empty(): l.append(["cold", "Cold", "a8d8f0", "*"])
	if Chill.ill(): l.append(["ill", "He's got a cold", "8ac8a0", "+"])
	if on("nerve"): l.append(["nerve", "Socially tired" if G.nerve > 0.3 else "Peopled out", "c86ad0", "N"])
	if Snacks.power() != "" and g.story.cases_open(): l.append(["snack", "Snack power", "ffb070", "!"])
	if on("probed"): l.append(["probed", "Abducted", "8affc8", "A"])
	if on("pants"): l.append(["pants", "Someone else's pants", "e86ab0", "P"])
	if on("beige"): l.append(["beige", "Beige: walk past guards", "c8b48a", "B"])
	if on("foil"): l.append(["foil", "Thoughts: shielded", "c8d2d8", "T"])
	if on("cow"): l.append(["cow", "Partly cow", "e8e4d8", "C"])
	return l


## The same, for the corner, every `dt` seconds. The small print's there while one's new, the first few times, and again
## whenever he stands about, like the buttons along the bottom.
static func corner(g: Game, dt: float) -> Array:
	var l := now(g)
	for id: String in _for.keys():
		if not l.any(func(m: Array) -> bool: return m[0] == id): _for.erase(id)
	for m: Array in l:
		var id: String = m[0]
		var was: float = _for.get(id, 0.0)
		_for[id] = was + dt
		if was < READ and _for[id] >= READ: Hints.used("mood_" + id)
		var new: bool = was < READ and not Hints.knows("mood_" + id)
		m.append(small(id, "\n") if new or Settings.hints == 1 or Settings.hints == 0 and Hints.helping() else "")
	return l


class Page extends Mini:
	## The pause menu's page about it.
	var back := Callable()
	var l: Array = []

	func begin() -> void:
		back = o.back
		l = Moods.now(Game.me)
		var have := l.map(func(m: Array) -> String: return "fizz" if m[0] == "dry" else m[0])
		for q: Array in Moods.DAILY:
			if q[0] not in have: l.append(q + [true])
		for k: String in Standing.WHERE: # and what he's collecting
			if Standing.has(k) > 0: l.append(["his_" + k, Standing.called(k), {"points": "e0a820", "cred": "ffd05a", "cash": "9ad07a"}[k], {"points": "*", "cred": "C", "cash": "$"}[k]])

	func auto() -> void:
		pass

	func _input(e: InputEvent) -> void:
		if ended or get_index() != get_parent().get_child_count() - 1: return
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			Sound.play("pick", -10.0)
			ended = true
			back.call()

	func _draw() -> void:
		frame("HOW HE'S DOING", "%s: close" % Controls.key("back"))
		var tall := minf(62.0, (area.size.y - 90.0) / l.size())
		for i in l.size():
			var m: Array = l[i]
			var off: bool = m.size() > 4
			var at := area.position + Vector2(28, 72 + i * tall)
			var c := Color(m[2]) if not off else UI.DIM
			draw_rect(Rect2(at, Vector2(38, 38)), c.darkened(0.45) if not off else Color("1b1e20"))
			draw_rect(Rect2(at, Vector2(38, 38)), c, false, 2)
			middle(at + Vector2(19, 27), m[3], 24, UI.TEXT if not off else UI.DIM, Kit.bold)
			text(at + Vector2(54, 16), m[1], 21, UI.TEXT if not off else UI.DIM, Kit.bold)
			text(at + Vector2(54, 39), Moods.small(m[0]), 19, Color("d2d8cf") if not off else UI.DIM)
