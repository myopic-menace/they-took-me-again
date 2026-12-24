class_name Saves
## Several games side by side: the story, and each of the modes, with up to eight saves each.
## Save 1 has the file it always had. The rest have their number in the name.
## What isn't in the file itself, like a name or the best score, is on its card, kept with the settings.

const MOST := 8
const FILES := {"story": "user://save.json", "claus": Noel.PATH, "decaf": Decaf.PATH}


static func file(what: String, n: int) -> String:
	var p: String = FILES.get(what, "user://%s.save" % what)
	return p if n <= 1 else "%s-%d.%s" % [p.get_basename(), n, p.get_extension()]


## The one being played, or the one played last. If nobody wrote down which, the newest.
static func at(what: String) -> int:
	if not Settings.last_save.has(what):
		var best_ := 1
		for n in range(2, MOST + 1):
			if FileAccess.file_exists(file(what, n)) and when(what, n) > when(what, best_): best_ = n
		return best_
	return clampi(int(Settings.last_save.get(what, 1)), 1, MOST)


## The story's file is the open one, unless a mode is on: see Story.tell().
static func take(what: String, n: int) -> void:
	Settings.last_save[what] = n
	if what == "story":
		G.path = file(what, n)
		Photos.forget()
		Plus.forget()


static func card(what: String, n: int) -> Dictionary:
	return Settings.cards.get("%s-%d" % [what, n], {})


static func note(what: String, n: int, with: Dictionary) -> void:
	var k := "%s-%d" % [what, n]
	if not Settings.cards.has(k): Settings.cards[k] = {}
	Settings.cards[k].merge(with, true)
	Settings.save()


static func there(what: String, n: int) -> bool:
	return not card(what, n).is_empty() or not G.saved(file(what, n)).is_empty()


static func all(what: String) -> Array:
	return range(1, MOST + 1).filter(func(n: int) -> bool: return there(what, n))


## The first number nobody's using, or 0.
static func spare(what: String) -> int:
	for n in range(1, MOST + 1):
		if not there(what, n): return n
	return 0


## The story to carry on with: the last one played, or else the newest.
static func last() -> int:
	if not G.saved(file("story", at("story"))).is_empty(): return at("story")
	var best := 0
	for n: int in all("story"):
		if not G.saved(file("story", n)).is_empty() and (best == 0 or when("story", n) > when("story", best)): best = n
	return best


static func when(what: String, n: int) -> int:
	var p := file(what, n)
	return FileAccess.get_modified_time(p) if FileAccess.file_exists(p) else int(card(what, n).get("at", 0))


## The best he's done in this save, in a mode that keeps score.
static func best(what: String) -> int:
	return int(card(what, at(what)).get("best", 0))


static func scored(what: String, score: int) -> void:
	note(what, at(what), {"best": maxi(score, best(what)), "at": int(Time.get_unix_time_from_system())})


## Gone from the list. The file's kept under another name, in case it was a mistake, and so is the one before that.
## False if it couldn't be moved: then it's still in the list.
static func drop(what: String, n: int) -> bool:
	var p := file(what, n)
	var good := Disk.find(p, G.whole)
	if good != "": # moved, not written again, so it works on a full disk too
		if FileAccess.file_exists(p + ".gone"): DirAccess.rename_absolute(p + ".gone", p + ".gone2")
		if DirAccess.rename_absolute(good, p + ".gone") != OK: return false
	G.forget(p)
	Settings.cards.erase("%s-%d" % [what, n])
	Settings.save()
	if what == "story": Photos.forget()
	return true


static func copy(what: String, n: int) -> int:
	var to := spare(what)
	var d := G.saved(file(what, n))
	if to == 0 or d.is_empty(): return 0
	if not Disk.write(file(what, to), JSON.stringify(d), G.whole): return 0
	if what == "story": Photos.copy(n, to)
	var c := card(what, n).duplicate()
	if c.get("name", "") != "": c.name = (str(c.name) + " 2").right(NameIt.LONG)
	if not c.is_empty(): note(what, to, c)
	return to


## How hard it is, how fast people talk and how he runs belong to the save, so that two people can take turns on one machine.
const OWN := ["level", "reading", "run_on"]


static func playing(g: Game) -> String:
	return G.special if G.special != "" else "story"


## A save's just been opened: how it was, the last time. One that's new, or from before this, starts with how things are.
static func wear(g: Game) -> void:
	var what := playing(g)
	var own: Dictionary = card(what, at(what)).get("own", {})
	if own.is_empty():
		keep(g)
		return
	var level: int = Settings.level
	for k: String in OWN: if own.has(k): Settings.set(k, type_convert(own[k], typeof(Settings.get(k))))
	Settings.save()
	if Settings.level != level: g.ui.toast("Challenge: " + Settings.LEVELS[Settings.level][0], "The way it was left in this save. Change it in Settings.")


## He's been in the settings. From the title, that's for the one that Continue goes on with.
static func keep(g: Game) -> void:
	var what := playing(g) if g.playing else "story"
	if not there(what, at(what)): return
	var own := {}
	for k: String in OWN: own[k] = Settings.get(k)
	note(what, at(what), {"own": own})


## Once, for whoever had a game before there were several: the one he'd put to one side gets a number, and the best scores a card.
static func move_in() -> void:
	if Settings.moved_in: return
	Settings.moved_in = true
	var old := FILES.story + ".old" as String
	if not G.saved(old).is_empty():
		var n := maxi(2, spare("story"))
		if DirAccess.rename_absolute(old, file("story", n)) == OK: note("story", n, {"name": "OLD GAME"})
	if Settings.decaf > 0: note("decaf", 1, {"best": Settings.decaf})
	if Settings.claus: note("claus", 1, {"done": true})
	Settings.save()


# ================================================================ in words

static func time(secs: float) -> String:
	var m := int(secs / 60.0)
	return "%d h %d min" % [m / 60, m % 60] if m >= 60 else "%d min" % m


static func called(what: String, n: int) -> String:
	var nm: String = card(what, n).get("name", "")
	return nm if nm != "" else "Save %d" % n


static func where(g: Game, d: Dictionary) -> String:
	for s: Dictionary in g.story.steps:
		if s.id == d.get("step_id", ""):
			return "out and about" if s.id == "after" else "on a mission" if s.get("aside", false) else "chapter %d" % int(s.ch)
	return ""


## A save, in one line for the list, and one for under it.
static func words(g: Game, what: String, n: int) -> Array:
	var d := G.saved(file(what, n))
	var c := card(what, n)
	var bits := PackedStringArray()
	if what == "story":
		bits.append(where(g, d))
		if int(d.get("extra", {}).get("plus", {}).get("n", 1)) > 1: bits.append(["second", "third", "fourth", "fifth"][mini(int(d.extra.plus.n) - 2, 3)] + " time round" if int(d.extra.plus.n) < 6 else "round %d" % int(d.extra.plus.n))
	elif what == "claus": bits.append("in the middle" if not d.is_empty() else "finished" if c.get("done", false) else "not started")
	if what == "story" and not d.is_empty(): bits.append(time(float(d.get("seconds", 0.0))))
	if int(c.get("best", 0)) > 0: bits.append("best: %d points" % int(c.best))
	var at_ := when(what, n)
	return ["%s:  %s" % [called(what, n), ", ".join(bits)] if not bits.is_empty() else called(what, n), "" if at_ == 0 else "Last played " + date(at_)]


static func date(unix: int) -> String:
	var d := Time.get_datetime_dict_from_unix_time(unix + int(Time.get_time_zone_from_system().bias) * 60)
	return "%s %d, %d:%02d %s" % [["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"][d.month - 1], d.day, 12 if d.hour % 12 == 0 else d.hour % 12, d.minute, "AM" if d.hour < 12 else "PM"]


# ================================================================ the pages

## The list of saves. `play` starts the one that's been taken, `fresh` a new one.
static func open(g: Game, what: String, head: String, play: Callable, fresh: Callable, at_ := 0) -> void:
	var rows: Array = []
	for n: int in all(what):
		var w := words(g, what, n)
		rows.append([w[0], func() -> void: _one(g, what, n, head, play, fresh), 0, w[1]])
	if spare(what) > 0: rows.append(["Start a new one", func() -> void: g._shut(); fresh.call(), 0, "The others stay as they are."])
	rows.append(["Back", g._shut])
	g.ui.over.add_child(Mini.Menu.new({"head": head, "sub": "Everybody can have their own.", "back": g._shut, "rows": rows, "at": mini(at_, rows.size() - 1), "wide": 620, "shade": 0.85}))


static func _sorry(g: Game, why: String) -> void:
	g.ui.over.add_child(Mini.Menu.new({"head": "THAT DIDN'T WORK", "sub": why, "back": g._shut, "rows": [["All right", g._shut]], "shade": 0.85}))


static func _one(g: Game, what: String, n: int, head: String, play: Callable, fresh: Callable) -> void:
	var again := func() -> void: # the list, as it is now
		for i in 2: g._shut_now()
		if all(what).is_empty(): return
		open(g, what, head, play, fresh, all(what).find(n) if n in all(what) else 0)
	var w := words(g, what, n)
	var rows: Array = [["Play", func() -> void:
		for i in 2: g._shut_now()
		take(what, n)
		Settings.save()
		play.call()]]
	rows.append(["Name it", func() -> void:
		g.ui.over.add_child(NameIt.new({"was": card(what, n).get("name", ""), "done": func(s: String) -> void:
			g._shut_now()
			note(what, n, {"name": s})
			again.call(), "back": g._shut})), 0, "So you know whose it is."])
	if not G.saved(file(what, n)).is_empty() and spare(what) > 0:
		rows.append(["Make a copy", func() -> void:
			var to := copy(what, n)
			again.call()
			if to == 0: _sorry(g, "It couldn't be copied. The disk may be full."), 0, "To try something, and still have this one."])
	rows.append(["Delete it", func() -> void:
		g.ui.over.add_child(Mini.Menu.new({"head": "DELETE IT?", "sub": (w[0] as String) + ".  There's no getting it back from here.", "back": g._shut, "shade": 0.85, "rows": [["Keep it", g._shut], ["Delete it", func() -> void:
			g._shut_now()
			var gone := drop(what, n)
			again.call()
			if not gone: _sorry(g, "It couldn't be deleted, so it's still here.")]]}))])
	rows.append(["Back", g._shut])
	g.ui.over.add_child(Mini.Menu.new({"head": called(what, n).to_upper(), "sub": (w[0] as String).trim_prefix(called(what, n) + ":").strip_edges() + (".  " + w[1] if w[1] != "" else ""), "back": g._shut, "rows": rows, "shade": 0.85}))


class NameIt extends Mini:
	## A name, one letter at a time, as on an arcade machine. Or typed.
	const LONG := 10
	const LETTERS := " ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!?&-'"
	var name_ := ""
	var at_ := 0

	func begin() -> void:
		page_only = true
		name_ = str(o.was)
		at_ = mini(name_.length(), LONG - 1)

	func auto() -> void:
		pass

	func letter(i: int) -> String:
		return name_[i] if i < name_.length() else " "

	func put(c: String) -> void:
		name_ = name_.rpad(at_ + 1)
		name_[at_] = c
		Sound.play("tick", -12.0)

	func done() -> void:
		ended = true
		Sound.play("lock", -6.0)
		(o.done as Callable).call(name_.strip_edges())

	func box(i: int) -> Rect2:
		return Rect2(area.get_center() + Vector2((i - LONG / 2.0) * 74, -60), Vector2(66, 92))

	func _input(e: InputEvent) -> void:
		if ended or get_index() != get_parent().get_child_count() - 1: return
		if e is InputEventKey and e.pressed and e.unicode > 32 and String.chr(e.unicode).to_upper() in LETTERS: # typed. So W is a letter here, not up
			put(String.chr(e.unicode).to_upper())
			at_ = mini(at_ + 1, LONG - 1)
		elif e is InputEventKey and e.pressed and e.physical_keycode == KEY_SPACE:
			put(" ")
			at_ = mini(at_ + 1, LONG - 1)
		elif e is InputEventKey and e.pressed and e.physical_keycode == KEY_BACKSPACE:
			if letter(at_) == " ": at_ = maxi(at_ - 1, 0)
			put(" ")
		elif e.is_action_pressed("g_up", true): put(LETTERS[posmod(LETTERS.find(letter(at_)) + 1, LETTERS.length())])
		elif e.is_action_pressed("g_down", true): put(LETTERS[posmod(LETTERS.find(letter(at_)) - 1, LETTERS.length())])
		elif e.is_action_pressed("g_right", true): at_ = mini(at_ + 1, LONG - 1)
		elif e.is_action_pressed("g_left", true): at_ = maxi(at_ - 1, 0)
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			done()
		elif e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			(o.back as Callable).call()
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			for i in LONG:
				if not box(i).has_point(mouse_at(e)): continue
				at_ = i
				if e.button_index != MOUSE_BUTTON_LEFT: put(LETTERS[posmod(LETTERS.find(letter(i)) + (1 if e.button_index == MOUSE_BUTTON_WHEEL_UP else -1), LETTERS.length())])
		else: return
		if is_inside_tree(): get_viewport().set_input_as_handled() # done, and it's gone

	func _draw() -> void:
		frame("WHOSE IS IT?", "Up and down: a letter. Left and right: the next one. %s: done. %s: %s" % [Controls.key("use"), Controls.key("back"), o.get("no", "back")] if Controls.pad else "Type it. %s: done. %s: %s" % [OS.get_keycode_string(KEY_ENTER), Controls.key("back"), o.get("no", "back")])
		for i in LONG:
			var r := box(i)
			draw_rect(r, Color("24352d") if i == at_ else Color("1b1e20"))
			draw_rect(r, UI.GREEN if i == at_ else UI.LINE, false, 2.0 if i == at_ else 1.0)
			middle(r.get_center() + Vector2(0, 20), letter(i), 54, UI.TEXT, Kit.title)
			if i == at_:
				for s: float in [-1.0, 1.0]:
					var p := r.get_center() + Vector2(0, s * 66)
					draw_colored_polygon([p + Vector2(-10, 0), p + Vector2(10, 0), p + Vector2(0, s * 12)], UI.GREEN)
