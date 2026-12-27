class_name SdCord
extends RefCounted
## One Lit Window. The whole town's dark but for one window on Biscuit Street, and forty people want to know why. There's a cord coming
## out of it. He follows it, and it goes a long way, and he knows the house. SPOILERS: docs/spoilers/bigday-SPOILERS.md
##
## Only the blackout hands it out (bigday.gd), and it can be seen through after that. Sides.sub("sd_cord"): window (he's seen it), seen
## {which: 1} of what's plugged in on the way, sign (what he put up at the end, 1 or 2).

const SIDE := {"id": "sd_cord", "n": 44, "long": true, "title": "One Lit Window", "sticker": "eye",
	"lead": "Everybody's got candles, and one window on Biscuit Street's got a lamp. The Sheriff's had forty calls. Where's it getting the power?",
	"truth": "It was my emergency batteries. Mom gave them away for a snail that's afraid of the dark. It was an emergency. It just wasn't mine."}
const FACTS := ["An extension cord's the only thing in the garage that gets LONGER when you lend it out.",
	["night", "Snails can sleep for three years. Nobody knows what they're waiting for."]]
const POSY := "Posy, by the window"
const COP := "Sheriff Buckley"
const WINDOW := Vector3(116.0, 0, 84.0) # the one on the side, from the ground
const HOUSE := "b7"
const BOX := Vector3(9.4, 0, 33.2) # by the front window, at home
const PLUGS := [
	["Somebody's fish tank", "It's a fish tank, with a note. \"HE'S GERALD. HE NEEDS THE BUBBLES.\"", "A fish named Gerald. For the bubbles."],
	["Four alarm clocks", "Four alarm clocks. They're all blinking twelve. At least they agree.", "Four alarm clocks. They're blinking."],
	["A waffle iron", "It's still warm. There's syrup on the cord. Somebody's had waffles.", "A waffle iron. Recently."]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func seen() -> Dictionary:
	if not sub().has("seen"): sub()["seen"] = {}
	return sub().seen
static func can(_p: Place) -> bool: return Sides.at(SIDE.id) != Sides.NONE
static func out() -> bool: return BigDay.kind() == "dark"


static func note() -> Dictionary:
	if not sub().has("window"): return {"hint": "One window with a real lamp in it, on Biscuit Street. It's the last house before Fork Lane, around the side.", "at": "@" + POSY}
	return {"hint": "An orange cord comes out of the window, and goes off across everybody's lawns. Something's at the other END of it. Follow it."}


static func got() -> Array:
	var l: Array = ["Forty people called the Sheriff about one window."]
	if sub().has("window"): l.append("It's a night light. It's a snail. It's on a very long cord.")
	for i in PLUGS.size(): if seen().has(str(i)): l.append(PLUGS[i][2])
	return l


# ================================================================ what's out there

## The way the cord goes, from the window to the other end of it.
static func way(p: Place) -> PackedVector3Array:
	if p.has_meta("sd_co_way"): return p.get_meta("sd_co_way")
	var l := PackedVector3Array()
	var a := p.path(p.nearest_free(WINDOW + Vector3(0.6, 0, 0.5)), p.nearest_free(Vector3(9.5, 0, 34.7)))
	for i in a.size():
		if i > 0 and i < a.size() - 1 and (a[i] - a[i - 1]).normalized().dot((a[i + 1] - a[i]).normalized()) > 0.99 and i % 8 != 0: continue
		var j := absi(hash([i, "cord"]))
		l.append(a[i] + Vector3((j % 7 - 3) * 0.05, 0.03, (j / 7 % 7 - 3) * 0.05)) # nobody lays one straight
	p.set_meta("sd_co_way", l)
	return l


static func spot(p: Place, i: int) -> Vector3:
	var l := way(p)
	var from := int(l.size() * [0.24, 0.5, 0.76][i])
	for k in 14: # on somebody's lawn, and not in the road
		var at := p.nearest_free(l[clampi(from + (k / 2 if k % 2 else -k / 2), 0, l.size() - 1)] + Vector3(0.5, 0, 0.4))
		if p.underfoot(at) == 6: return at
	return p.nearest_free(l[clampi(from, 0, l.size() - 1)] + Vector3(0.5, 0, 0.4))


static func _cord(p: Place) -> void:
	var l := way(p)
	if l.size() < 4: return
	var m := Kit.Mesher.new()
	var c := Color("ff7a1a")
	m.bar(WINDOW + Vector3(0.14, 1.06, 0.5), WINDOW + Vector3(0.14, 0.03, 0.55), 0.03, c, 0, 0.5, 5).bar(WINDOW + Vector3(0.14, 0.03, 0.55), l[0], 0.03, c, 0, 0.5, 5)
	for i in l.size() - 1: m.bar(l[i], l[i + 1], 0.03, c, 0, 0.5, 4)
	var end := Vector3(9.5, 0.03, 34.2)
	m.bar(l[-1], end, 0.03, c, 0, 0.5, 4).bar(end, Vector3(9.5, 1.12, 34.05), 0.03, c, 0, 0.5, 4)
	var n := Kit.show(m.done())
	n.name = "sd_co_cord"
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	BigDay.plugged(n)
	p.add_child(n)
	p.set_meta("sd_co_line", n)


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Game.me == null or Game.me.norb == null or Sides.at(SIDE.id) == Sides.NONE: return
	var me := Game.me.norb.position
	var how := Sides.at(SIDE.id)
	var on := how in [Sides.WAITING, Sides.ON] or out()
	var line: Variant = p.get_meta("sd_co_line") if p.has_meta("sd_co_line") else null
	if on and not is_instance_valid(line): _cord(p)
	elif not on and is_instance_valid(line):
		(line as Node).queue_free()
		p.remove_meta("sd_co_line")
	if on and not p.things.has("sd_co_window"): BigDay.plugged(p.put("sd_co_snail", WINDOW.x, WINDOW.z + 0.5, 90, {}, {"id": "sd_co_window", "name": "The one lit window", "reach": 1.9, "free": true}))
	elif not on and p.things.has("sd_co_window"): p.remove("sd_co_window")
	for i in PLUGS.size():
		var id := "sd_co_%d" % i
		if on and not p.things.has(id) and way(p).size() > 4:
			var at := spot(p, i)
			BigDay.plugged(p.put("sd_co_plug", at.x, at.z, [20, -15, 40][i], {"n": i}, {"id": id, "name": PLUGS[i][0], "reach": 1.4, "free": true}))
		elif not on and p.things.has(id): p.remove(id)
	if on and not p.things.has("sd_co_box"): BigDay.plugged(p.put("sd_co_box", BOX.x, BOX.z, 60, {}, {"id": "sd_co_box", "name": "A box of batteries", "reach": 1.4, "free": true}))
	elif not on and p.things.has("sd_co_box"): p.remove("sd_co_box")
	if on and how == Sides.DONE and not p.things.has("sd_co_sign"): p.put("sd_co_sign", 9.0, 35.3, 10, {"n": int(sub().get("sign", 1))}, {"id": "sd_co_sign", "name": "My sign", "reach": 1.2, "free": true})
	elif not on and p.things.has("sd_co_sign"): p.remove("sd_co_sign")
	var out_here := how == Sides.ON and p.inside_house != HOUSE and me.distance_to(WINDOW) < 45.0
	if out_here and not p.folk.has(POSY):
		var a := p.nearest_free(WINDOW + Vector3(1.0, 0, 1.6))
		p.person("Posy", a.x, a.z, 60, "arms", POSY)
		p.things["@" + POSY].name = "Posy"
	elif p.folk.has(POSY) and not out_here and (p.inside_house == HOUSE or me.distance_to(WINDOW) > 25.0): p.drop(POSY)


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	_t = 0.5
	people(g.place)


static func verb(id: String) -> String: return {"sd_co_window": "Look in", "sd_co_box": "Look at the box", "sd_co_sign": "Read it"}.get(id, "See what it is" if id.begins_with("sd_co_") else "")


static func wants(id: String) -> bool:
	if id == "@" + COP: return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	if not sub().has("window"): return id in ["@" + POSY, "sd_co_window"]
	return id in ["@Mom", "sd_co_box"] or id in ["sd_co_0", "sd_co_1", "sd_co_2"] and not seen().has(id.right(1))


## Any time he talks to her at home, once he's on the end of it: it's sitting there next to her.
static func chat(s: Story, who: String) -> Array:
	if who == COP and Sides.at(SIDE.id) == Sides.WAITING: return [["What are the forty calls about?" if out() else "What were the forty calls about?", func() -> void: await _asked(s)]]
	if who == "Mom" and Sides.on(SIDE.id) and sub().has("window"): return [["\"There's a cord coming out of our house.\"", func() -> void: await _home(s)]]
	return []


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + POSY or id == "sd_co_window" and Sides.on(SIDE.id) and not sub().has("window"):
		if sub().has("window"): g.bark("(Shh. He's only just gone to sleep.)", g.place.folk.get(POSY))
		else: await _window(s)
		return true
	if not id.begins_with("sd_co_"): return false
	match id:
		"sd_co_window": g.bark("It's a snail. It's lit up. It looks very pleased about it.")
		"sd_co_sign": g.bark("\"NO WAFFLES.\" It's my best work." if int(sub().get("sign", 1)) == 1 else "\"FOUR SOCKETS LEFT.\" It's down to two. I'll need a new sign.")
		"sd_co_box":
			var mom: Person = g.place.folk.get("Mom")
			if Sides.on(SIDE.id) and mom != null and g.place.room_of(mom.position) >= 0 and g.place.inside_house == g.place.rooms[g.place.room_of(mom.position)].house and not WeeHours.abed(mom) and mom.visible: await _home(s)
			elif Sides.on(SIDE.id): g.bark("Those are my EMERGENCY batteries. I'd like a word with my mother.")
			else: g.bark("They're still going. I bought the good ones.")
		_:
			var i := int(id.right(1))
			var fresh := not seen().has(str(i)) and Sides.on(SIDE.id)
			g.bark(PLUGS[i][1])
			if fresh:
				seen()[str(i)] = 1
				G.save()
	return true


static func _asked(s: Story) -> void:
	if out(): await s.g.talk([[COP, "I've had forty calls tonight, son."], ["Norb", "About the blackout?"], [COP, "About the one house that isn't having it."], ["Norb", "Somebody's got a real LAMP on?"], [COP, "One window. Biscuit Street, the last house before Fork Lane. The whole street's looking at it."]])
	else: await s.g.talk([[COP, "I had forty calls that night, son."], ["Norb", "About the blackout?"], [COP, "About the one house that didn't have it. And it's still running off something."], ["Norb", "Which house?"], [COP, "Biscuit Street, the last one before Fork Lane. There's a window around the side."]])
	await s.g.talk([["Norb", "Did you knock?"], [COP, "A very small girl told me it was private."], ["Norb", "..."], [COP, "Folks get cross in the dark, son. I'd like to tell them where it's coming from, before one of them goes and pulls it out."]])
	Sides.begin(s.g, SIDE.id)
	people(s.g.place)


static func _window(s: Story) -> void:
	var g := s.g
	people(g.place)
	if g.place.folk.has(POSY): g.face(g.place.folk[POSY], g.norb)
	await g.talk([["Posy", "(You can't turn it off.)"], ["Norb", "(I'm not going to turn it off. What IS it?)"], ["Posy", "(It's Moe's snail. He can't sleep without the snail.)"], ["Norb", "(The whole TOWN'S out. Where's it getting the power?)"], ["Posy", "(Down there.)"],
		["Norb", "(That's a very long cord.)"], ["Posy", "(It's nineteen cords. Everybody had one.)"], ["Norb", "(Who's on the other end?)"], ["Posy", "(I'm not supposed to say. She said you'd make a fuss.)"], ["Norb", "(...I'D make a fuss?)"]])
	sub()["window"] = 1
	Sides.found(g, SIDE.id, "It's a night light, on nineteen cords. They go off across the lawns. I'm going to see where they stop.")


static func _home(s: Story) -> void:
	var g := s.g
	g.lock()
	if g.place.folk.has("Mom"):
		g.face(g.place.folk.Mom, g.norb)
		g.face(g.norb, g.place.folk.Mom)
	await g.talk([["Norb", "Mother. There's a cord coming out of our house."], ["Mom", "Is it in the way, hon?"], ["Norb", "It's in my EMERGENCY batteries."], ["Mom", "You said they were for when the lights went out."], ["Norb", "For when they went out for me."], ["Mom", "..."],
		["Mom", "Posy came to the door in her slippers. She asked if we had any light we weren't using."], ["Norb", "That's four blocks. In the dark."], ["Mom", "I know. So I walked her home, and we unrolled it on the way."],
		["Norb", "There's a fish on it. There's waffles."] if seen().size() > 1 else ["Norb", "It's not just the snail. There's a whole STREET on it."], ["Mom", "Well, once it was out there, people asked."], ["Norb", "How much is left?"], ["Mom", "It'll go till morning, if nobody makes any more waffles."]])
	g.lock()
	s.right = 0 if g.robot else -1
	var i := await g.ask(["Leave it on, and put up a sign: \"NO WAFFLES\"", "Leave it on, and put up a sign: \"FOUR SOCKETS LEFT\""])
	s.right = -1
	g.hush()
	g.loose()
	sub()["sign"] = i + 1
	Sound.play("paper")
	if i == 0: await g.talk([["Mom", "That's a very firm sign, sweetie."], ["Norb", "It's an emergency. There are rules."]])
	else: await g.talk([["Mom", "That's a very kind sign, sweetie."], ["Norb", "It's an inventory."]])
	await g.talk([["Norb", "I've got to call the Sheriff. He's got forty people waiting to hear whose it is."], ["Mom", "What are you going to tell them?"], ["Norb", "...To bring an adapter."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	people(g.place)
	Purse.earn(g, 15, "Forty people passed a hat around. It's for batteries. It says so on the hat.")


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_co_"): return false
	m.size = Vector3.ZERO
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var orange := Color("ff7a1a")
	match kind:
		"sd_co_snail": # on the window sill, against the glass
			for x: float in [-0.25, 0.25]: for y: float in [1.24, 1.75]: m.box(v.call(x, y, 0.12), Vector3(0.45, 0.47, 0.012), Color("ffe9a8"), 0, 0.85)
			for r: Array in [[0.24, "3a9a6a"], [0.17, "8ae8a8"], [0.1, "3a9a6a"], [0.05, "8ae8a8"]]: m.at(v.call(0.08, 1.38, 0.13 + (0.24 - r[0]) * 0.1), Vector3(90, 0, 0)).cyl(Vector3.ZERO, r[0], r[0], 0.012, Color(r[1]), 0, 0.6, 18).at()
			m.box(v.call(-0.02, 1.1, 0.14), Vector3(0.7, 0.1, 0.02), Color("e88a3a"), 0, 0.7).box(v.call(-0.32, 1.26, 0.14), Vector3(0.12, 0.34, 0.02), Color("e88a3a"), 0, 0.7)
			for x: float in [-0.36, -0.28]: m.box(v.call(x, 1.5, 0.14), Vector3(0.025, 0.16, 0.02), Color("e88a3a"), 0, 0.7).ball(v.call(x, 1.6, 0.14), Vector3(0.035, 0.035, 0.015), Color("2a2a34"), 0, 0, 5, 8)
			m.light(v.call(0, 1.4, 1.0), Color("ffe0a0"), 1.2, 6.5)
		"sd_co_plug":
			m.box(v.call(0, 0.04, 0.3), Vector3(0.5, 0.07, 0.1), orange).box(v.call(0, 0.08, 0.3), Vector3(0.42, 0.02, 0.06), Color("2a2a2e"))
			match int(o.get("n", 0)):
				0:
					m.box(v.call(0, 0.2, 0), Vector3(0.7, 0.4, 0.4), Color("8a6a4a"), 1).box(v.call(0, 0.6, 0), Vector3(0.62, 0.38, 0.32), Color("5ab8d8"), 0, 0.7).box(v.call(0, 0.8, 0), Vector3(0.64, 0.03, 0.34), Color("2a2a2e"))
					m.ball(v.call(0.06, 0.6, 0.17), Vector3(0.09, 0.055, 0.02), Color("ff8a3a"), 0, 0.8).cyl(v.call(-0.08, 0.56, 0.17), 0.0, 0.05, 0.08, Color("ff8a3a"), 0, 0.8, 3)
					for i in 4: m.ball(v.call(-0.2, 0.48 + i * 0.08, 0.165), Vector3(0.018, 0.018, 0.01), Color("e8fbff"), 0, 1.0, 4, 6)
					m.box(v.call(0.2, 0.26, 0.21), Vector3(0.2, 0.16, 0.01), Color("f4f0e0"))
				1:
					m.box(v.call(0, 0.17, 0), Vector3(0.8, 0.34, 0.36), Color("a87a4a"), 1)
					for i in 4: m.soft(v.call(-0.28 + (i % 2) * 0.4 + (i / 2) * 0.12, 0.43 + (i / 2) * 0.18, 0.02 * (i % 3)), Vector3(0.32, 0.16, 0.18), 0.03, [Color("3a2a22"), Color("d8d0c0"), Color("2a3a4a"), Color("8a3a3a")][i]).box(v.call(-0.28 + (i % 2) * 0.4 + (i / 2) * 0.12, 0.43 + (i / 2) * 0.18, 0.095 + 0.02 * (i % 3)), Vector3(0.22, 0.08, 0.01), Color("ff4030"), 0, 1.4)
				_:
					m.box(v.call(0, 0.24, 0), Vector3(0.6, 0.48, 0.4), Color("e8e4d8")).cyl(v.call(0, 0.48, 0), 0.2, 0.2, 0.07, Color("3a3a42"), 0, 0, 16).at(v.call(0, 0.58, -0.16), Vector3(-50, 0, 0)).cyl(v.call(0, 0, 0.18), 0.2, 0.2, 0.06, Color("4a4a54"), 0, 0, 16).at()
					m.cyl(v.call(0, 0.55, 0), 0.17, 0.17, 0.03, Color("d89a48"), 0, 0.15, 16).ball(v.call(0.24, 0.52, 0.12), Vector3(0.025, 0.025, 0.025), Color("ff4030"), 0, 1.5, 4, 6)
			m.light(v.call(0, 0.9, 0.5), Color("ffc080"), 0.9, 3.0)
		"sd_co_box":
			m.box(v.call(0, 0.17, 0), Vector3(0.62, 0.34, 0.44), Color("b08a5a"), 1).say(v.call(0, 0.18, 0.23), Vector3.ZERO, "EMERGENCY", 0.1, Color("a8302a"), "bold")
			for i in 12: m.cyl(v.call(-0.24 + (i % 6) * 0.096, 0.28, -0.1 + (i / 6) * 0.2), 0.036, 0.036, 0.16, Color("3a3a42") if i % 3 else Color("c89a3a"), 0, 0, 8)
			m.box(v.call(0.2, 0.42, 0), Vector3(0.12, 0.05, 0.3), orange, 0, 0.4)
			m.bar(v.call(0.2, 0.42, 0), v.call(0.4, 0.04, 0.2), 0.025, orange, 0, 0.4)
		"sd_co_sign":
			m.bar(Vector3.ZERO, v.call(0, 0.8, 0), 0.025, Color("8a6a44"), 1).box(v.call(0, 0.86, 0.03), Vector3(0.9, 0.4, 0.03), Color("e8d8b0"))
			var w: Array = ["NO", "WAFFLES"] if int(o.get("n", 1)) == 1 else ["4 SOCKETS", "LEFT"]
			m.say(v.call(0, 0.95, 0.05), Vector3.ZERO, w[0], 0.14, Color("2a2a34"), "hand").say(v.call(0, 0.78, 0.05), Vector3.ZERO, w[1], 0.15, Color("a8302a"), "hand")
		_: return false
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: one lit window, " + t)
	var s := g.story
	for late: bool in [false, true]:
		G.extra.erase("sides")
		G.extra.erase("bigday")
		await g.go("pudding", "porch")
		g.set_hour(21.5 if not late else 10.0, true)
		Sides.put(SIDE.id, Sides.WAITING)
		if not late: BigDay.box()["on"] = "dark"
		people(g.place)
		var l := way(g.place)
		var far := 0.0
		for i in l.size() - 1: far += l[i].distance_to(l[i + 1])
		print("ROBOT the cord's %d metres, in %d bits" % [far, l.size()])
		if l.size() < 20 or far > 220.0 or l[-1].distance_to(Vector3(9.5, 0, 34.7)) > 1.5: bad.call("the cord doesn't get there")
		if chat(s, COP).size() != 1: return bad.call("the Sheriff's had no calls")
		await chat(s, COP)[0][1].call()
		Sides.nip(g, WINDOW + Vector3(2, 0, 1))
		if not g.place.folk.has(POSY): return bad.call("she isn't there")
		if g.norb.position.distance_to(g.place.things.sd_co_window.at) > 2.6: bad.call("he can't get up to the window")
		await s.use("sd_co_window" if late else "@" + POSY)
		for i in 3:
			var at: Vector3 = g.place.things["sd_co_%d" % i].at
			if g.place.nearest_free(at).distance_to(at) > 1.3: bad.call("he can't get to number %d" % i)
			if not late: await s.use("sd_co_%d" % i)
		if chat(s, "Mom").size() != 1: return bad.call("Mom has nothing to say")
		await chat(s, "Mom")[0][1].call()
		if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
		if late and g.place.has_meta("sd_co_line"): bad.call("nobody's rolled it up")
		if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	G.extra.erase("bigday")
