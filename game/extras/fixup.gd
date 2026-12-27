class_name FixUp
extends RefCounted
## SPOILERS. Six things around town that have been broken for years, with a jar on each. He can put money in, or something he's found that
## fits, a bit at a time, and when there's enough it gets repaired while he's away, for good. Nobody ever needs him to.
## They're worth nothing but the thing itself, and as much credibility as one case. He's asked first if the story's going to want that money.
## Kept in Extras.box("fixup"): "<id>" what's in the jar, "<id>_due" when it'll be repaired, "<id>_ok" it is, "<id>_saw" he's seen it,
## "<id>_n" times he's used it since.

const WAIT := 300.0 # seconds from the last dollar to the repair
const AWAY := 26.0 # and he can't be nearer than this
const NEAR := 4.5
const PART := 3 # what something out of his coat counts for
const CRED := 5
const ORDER := ["fountain", "signal", "lamp", "scope", "piano", "train"]

## ch: from which chapter. parts: finds that fit it. first: what he says the first time, look: the times after that. paid: when the jar's
## full. say: when he comes by and it works. plate: what's on it from then on. works: what he says when he uses it, one after the other.
const JOBS := {
	"fountain": {"name": "Drinking fountain", "in": "pudding", "at": [24.4, 43.6, 0], "ch": 1, "cost": 12, "parts": ["wingnut", "rubberband", "goowrench", "doorchain", "bottlecap"],
		"first": "\"OUT OF ORDER. SINCE 1997.\" I was twelve. I've been thirsty at it ever since.", "look": "I pushed the button anyway. It coughed.",
		"paid": "That's all of it. They'll fix it when nobody's looking. That's how they do everything.", "say": "It's running. I did that.",
		"plate": "\"REPAIRED BY AN ANONYMOUS FRIEND. THANKS, NORB.\"",
		"works": ["It tastes like a key. It's the best water in town.", "There's a pigeon behind me in line. He's being very good about it.", "It's cold, and it's free, and nobody's asked me to sign anything."]},
	"signal": {"name": "Crossing signal", "in": "pudding", "at": [56.6, 62.4, 0], "ch": 1, "cost": 18, "parts": ["glove", "batterydead", "button", "tape", "whistle"],
		"first": "It's said DON'T WALK since the spring. I've been going home the long way.", "look": "DON'T WALK. ...I wasn't going to. I was only asking.",
		"paid": "That's the whole eighteen. I'll cross when they tell me to, and not before.", "say": "It says walk. It's never said that to me.",
		"plate": "\"PAID FOR BY A PEDESTRIAN WHO'D RATHER NOT SAY. HE'S GOT A HAT.\"",
		"works": ["I pushed the button. It clicked. Somewhere, a man in a truck sighed.", "It says walk. It doesn't say where. That's a lot of trust.", "It goes back to DON'T after a bit. It's got moods. I can respect that."]},
	"lamp": {"name": "Broken streetlight", "in": "pudding", "at": [42.0, 91.6, 0], "ch": 2, "cost": 25, "parts": ["hatmirror", "magnet", "foilball", "candle", "trickcandle"],
		"first": "That's the one streetlight that never comes on. Nobody can see me here. ...I can't see me here either.", "look": "There's a nest in it. It's been empty for years. Even the birds want a light on.",
		"paid": "That'll do it. One more corner that I don't have to run past.", "say": "They've fixed the light on the corner.",
		"plate": "\"THE GIFT OF A MAN WHO ISN'T AFRAID OF THE DARK. HE ASKED US TO PUT THAT.\"",
		"works": ["I can see the whole corner now. There's nobody in it. I've never been so pleased about nobody.", "There's a moth. Just the one. He must have been waiting.", "I stood under it for a minute. If they want me, they know where I am. And so does everybody else."]},
	"scope": {"name": "Lookout telescope", "in": "east", "at": [84.6, 22.8, 20], "ch": 3, "cost": 35, "parts": ["lenscloth", "lenscap", "tripod", "ring", "eyedrops"],
		"first": "You put your eye to it, and you see an eye. It's your own. That's what's wrong with it.", "look": "Still me in there. I look tired.",
		"paid": "That's thirty five. For that, I want to see something looking back.", "say": "They've turned the telescope the right way out.",
		"plate": "\"IF YOU'D LIKE TO SEE WHO PAID FOR THIS, POINT IT AT MAPLE STREET AND LOOK DOWN.\"",
		"works": ["The falls. All four feet of them. Through this, they're nearly five.", "There's a man over there with binoculars. He's looking at a man with a telescope. We've both written it down.", "If you turn it all the way around, you get the back of a guy in a hat. He hasn't noticed me."]},
	"piano": {"name": "Street piano", "in": "pudding", "at": [167.6, 89.4, 0], "ch": 3, "cost": 50, "parts": ["comb", "felt", "bell", "spoon", "stapler", "cowbell"],
		"first": "\"PLAY ME.\" I tried. Two of the keys work. One's a C, and the other one's a wasp.", "look": "I pressed the C. It's still a C. I'm staying off the other one.",
		"paid": "Fifty dollars. That's about sixty cents a key. The wasp was free.", "say": "The piano's got all its teeth back.",
		"plate": "\"ANONYMOUS. PLEASE DON'T ASK HIM TO PLAY IT.\"",
		"works": ["That's the only song I know. It's about a star, and he admits he doesn't know what it is. I wish more people would.", "Same song. I slowed it down. Now it's jazz.", "I got the last note wrong. I got it wrong when I was seven. It's tradition now."]},
	"train": {"name": "The Custard Park Railway", "in": "pudding", "at": [173.0, 225.6, 0], "ch": 4, "cost": 75, "parts": ["whistle", "token", "padlock", "wingnut", "key", "transfer"],
		"first": "The Custard Park Railway. There's one engine, and sixty feet of track, and they're not speaking.", "look": "It's lying on its side in the grass. I know the feeling. Somebody ought to help it up.",
		"paid": "Seventy five dollars. I've bought a railway. My mother's going to say it's a phase.", "say": "It's running. It's going all the way around.",
		"plate": "\"ENGINE NO. 1, THE ANONYMOUS NORBERT.\"",
		"works": ["It takes you away, and then it brings you back to where you were standing. Why is that so hard for everybody else?", "I asked it what the next stop was. It's this one. It's always this one.", "\"ALL ABOARD.\" ...That was everybody."]},
}
const NEWS := {"fixup": {"when": ["card", 5], "in": "pudding", "thing": "fx_fountain", "say": ["Something's broken", "There's a jar on the old drinking fountain. If enough goes in, they'll fix it. Nobody HAS to."], "c": "9ad0c0"}}
const MEDALS := {"fx_all": ["Anonymous", "Six things work now that didn't. I didn't tell anybody it was me. They put it on the signs.", "Get all six broken things around town repaired."]}
const FACTS := ["Most of what's broken isn't broken. It's waiting for somebody to go first.", "The first coin telescope in America looked at Niagara Falls. People paid ten cents to see something that was right there. I understand that completely."]
const TUNE := [0, 0, 7, 7, 9, 9, 7, -1, 5, 5, 4, 4, 2, 2, 1] # and the last one's wrong


static func box() -> Dictionary: return Extras.box("fixup")
static func jar(id: String) -> int: return int(box().get(id, 0))
static func left_in(id: String) -> int: return maxi(0, int(JOBS[id].cost) - jar(id))
static func fixed(id: String) -> bool: return box().has(id + "_ok")
static func many() -> int: return ORDER.filter(fixed).size()
static func medal(id: String) -> bool: return id == "fx_all" and many() == ORDER.size()
static func on(id: String) -> bool: return jar(id) > 0 or fixed(id) or G.chapter >= int(JOBS[id].ch) and Pace.open("fixup")
static func _his() -> bool: return G.special == "" and not G.hero in ["Barb", OneMore.KID]
static func spot(id: String) -> Vector3: return Vector3(JOBS[id].at[0], 0, JOBS[id].at[1])


static func left() -> Array:
	var next := ""
	for id: String in ORDER:
		if next == "" and on(id) and not fixed(id): next = "%s: $%d to go." % [JOBS[id].name, left_in(id)] if left_in(id) > 0 else "%s: it's paid for. They'll fix it while he's away." % JOBS[id].name
	return [["Town repairs", many(), ORDER.size(), next if next != "" else "There's more that's broken, farther out. It'll turn up.", "There's a jar on something broken, in the park on Maple Street."]]


# ================================================================ what's there

static func people(p: Place) -> void:
	if not _his(): return
	for id: String in ORDER: if JOBS[id]["in"] == p.key and on(id): _put(p, id)


static func _put(p: Place, id: String) -> void:
	var j: Dictionary = JOBS[id]
	var how := "ok" if fixed(id) else str(left_in(id))
	var k := "fx_" + id
	if p.things.has(k):
		if p.things[k].get("made", "") == how: return
		p.remove(k)
	var at := spot(id)
	p.put(k, at.x, at.z, j.at[2], {"ok": fixed(id), "left": left_in(id)}, Places.u(k, j.name, "", {"reach": 1.7}))
	p.things[k]["made"] = how
	if id == "train":
		if p.things.has("fx_engine"): p.remove("fx_engine")
		_along = 0.0
		if fixed(id): _move(p.put("fx_engine", at.x, at.z, 0, {}, {"id": "fx_engine", "name": "Engine No. 1", "free": true, "reach": 0.01}), _along)
	p.mark_new()


const OVAL := Vector2(3.5, 2.7) # half as long and half as wide as the track, and it's behind the sign
const MID := Vector3(0, 0, -3.4)

## Where the engine is, that far round: [where, which way it's facing]. It starts and stops by the sign.
static func _on_track(a: float) -> Array:
	var c := spot("train") + MID
	return [c + Vector3(sin(a) * OVAL.x, 0, cos(a) * OVAL.y), atan2(cos(a) * OVAL.x, -sin(a) * OVAL.y)]


static func _move(n: Node3D, a: float) -> void:
	var q := _on_track(a)
	n.position = q[0]
	n.rotation.y = q[1]


static var _t := 0.0
static var _along := 0.0
static var _riding := false
static func tick(g: Game, dt: float) -> void:
	if g.norb == null or g.place == null: return
	if g.place.key == "pudding" and not _riding and g.place.things.has("fx_engine"):
		var n: Node3D = g.place.things.fx_engine.node
		if n.position.distance_squared_to(g.norb.position) < 1600.0: # it waits for anybody who's on the line
			var to: Vector3 = _on_track(_along + 0.4)[0]
			if Vector2(to.x - g.norb.position.x, to.z - g.norb.position.z).length() > 1.1:
				_along = fposmod(_along + dt * 0.36, TAU)
				_move(n, _along)
	_t += dt
	if _t < 0.7: return
	_t = 0.0
	if not _his(): return
	for id: String in ORDER:
		var j: Dictionary = JOBS[id]
		if j["in"] != g.place.key or not on(id): continue
		var far := Vector2(g.norb.position.x - float(j.at[0]), g.norb.position.z - float(j.at[1])).length()
		if not fixed(id) and box().has(id + "_due") and G.seconds >= float(box()[id + "_due"]) and far > AWAY: box()[id + "_ok"] = true
		if far > AWAY: _put(g.place, id)
		elif far < NEAR and fixed(id) and not box().has(id + "_saw") and G.hero == "Norb" and g.place.room_of(g.norb.position) < 0:
			box()[id + "_saw"] = true
			g.bark(j.say)
			return
	if g.place.key == "pudding" and fixed("signal") and g.place.things.has("fx_signal"): _change(g.place.things.fx_signal.node, int(G.seconds) % 24 < 12)


## WALK, or DON'T.
static func _change(n: Node3D, walk: bool) -> void:
	for l: Label3D in n.find_children("*", "Label3D", true, false):
		if not l.text in ["WALK", "DON'T\nWALK"]: continue
		l.text = "WALK" if walk else "DON'T\nWALK"
		l.modulate = Color("c8f0d8") if walk else Color("f0703a")


# ================================================================ putting something in, and using it

static func verb(id: String) -> String:
	var k := id.trim_prefix("fx_")
	if not id.begins_with("fx_") or not JOBS.has(k): return ""
	if not fixed(k): return "Look"
	return {"fountain": "Have a drink", "signal": "Push the button", "lamp": "Look", "scope": "Look through it", "piano": "Play it", "train": "Ride"}[k]


## What he's found that would fit, and that he hasn't got another use for: the one he's got most of comes first.
static func spare(id: String) -> String:
	var top := ""
	for k: String in JOBS[id].parts:
		var n := int(G.finds.get(k, 0))
		if n < 1 or n == 1 and Uses.of(k).kind in ["BUILD", "ORDER"]: continue
		if top == "" or n > int(G.finds[top]): top = k
	return top


static func use(s: Story, id: String) -> bool:
	var k := id.trim_prefix("fx_")
	if not id.begins_with("fx_") or not JOBS.has(k) or not _his(): return false
	if G.hero != "Norb": return false
	if fixed(k): await _works(s.g, k)
	elif left_in(k) <= 0: s.g.bark("It's all paid for. It won't happen while I'm watching. I've tried.")
	else: await _jar(s, k)
	return true


static func _jar(s: Story, id: String) -> void:
	var g := s.g
	var j: Dictionary = JOBS[id]
	var said: String = j.look if box().has(id + "_met") else j.first
	box()[id + "_met"] = true
	while left_in(id) > 0:
		var to_go := left_in(id)
		var part := spare(id)
		var l: Array = []
		var does: Array = []
		if Purse.cash() >= to_go:
			l.append("Put in all of it: $%d" % to_go)
			does.append(to_go)
		if Purse.cash() >= 5 and to_go > 5:
			l.append("Put in $5")
			does.append(5)
		elif Purse.cash() >= 1 and Purse.cash() < mini(5, to_go):
			l.append("Put in what he's got: $%d" % Purse.cash())
			does.append(Purse.cash())
		if part != "":
			l.append("Put in: %s (counts for $%d)" % [Loot.FINDS[part][0], mini(PART, to_go)])
			does.append(part)
		if l.is_empty():
			await g.talk([["Norb", said], ["Norb", "\"$%d TO GO.\" I've got nothing on me but opinions." % to_go]])
			return
		g.lock()
		await g.say("Norb", said)
		await g.say("Norb", "\"$%d TO GO.\" I've got $%d." % [to_go, Purse.cash()])
		var i := await g.ask(l + ["Not now"])
		g.hush()
		g.loose()
		if i < 0 or i >= does.size(): return
		var what: Variant = does[i]
		if what is int and not await _sure(s, what): return
		if left_in(id) != to_go: return
		if what is int:
			if not Purse.spend(what): return
			box()[id] = jar(id) + int(what)
		else:
			G.finds[what] = int(G.finds[what]) - 1
			box()[id] = jar(id) + PART
		Sound.play("ding", -8.0, 1.2)
		_put(g.place, id)
		if left_in(id) <= 0:
			box()[id + "_due"] = G.seconds + WAIT
			G.cred += CRED
			G.save()
			await g.talk([["Norb", j.paid]])
			g.ui.toast(j.name, "Paid for. It'll be fixed the next time he comes by.", Color("9ad0c0"))
			return
		G.save()
		said = "It went in." if what is int else "I didn't think they'd take that. It fits."


## The main story's going to want some of it. He isn't told what for: only that it will.
static func _sure(s: Story, n: int) -> bool:
	var need := Gear.owed(s)
	if need <= 0 or Purse.cash() - n >= need: return true
	var g := s.g
	g.lock()
	await g.say("Norb", "Hang on. That'd leave me $%d, and my investigation's going to need $%d." % [Purse.cash() - n, need])
	var i := await g.ask(["Keep it for now", "Put it in anyway"])
	g.hush()
	g.loose()
	return i == 1


static func _works(g: Game, id: String) -> void:
	var j: Dictionary = JOBS[id]
	var n := int(box().get(id + "_n", 0))
	box()[id + "_n"] = n + 1
	match id:
		"fountain": Sound.play("splash", -16.0, 1.6)
		"signal": Sound.play("tick", -4.0)
		"scope": Sound.play("clunk", -10.0, 1.4)
		"piano": await _play(g, n)
		"train": await _ride(g)
	if not is_instance_valid(g.norb): return
	if n == 0: await g.talk([["Norb", j.works[0]], ["Norb", "There's a plate on it now. " + j.plate]])
	else: g.bark(j.works[n % 3])


static func _play(g: Game, n: int) -> void:
	g.lock()
	g.norb.turn(PI, true)
	for k: int in TUNE:
		if k >= 0: Sound.play("chime", -9.0, pow(2.0, (k - 5) / 12.0))
		if not g.robot: await g.wait(0.5 if n % 3 == 1 else 0.33)
	if not g.robot: await g.wait(0.6)
	g.loose()


static func _ride(g: Game) -> void:
	if not g.place.things.has("fx_engine"): return
	var e: Node3D = g.place.things.fx_engine.node
	var n := g.norb
	var was := n.position
	_riding = true
	g.lock()
	n.speed = 0.0
	var t := 0.0
	const LONG := 11.0
	while is_instance_valid(n) and g.norb == n and is_instance_valid(e) and t < LONG:
		await g.get_tree().process_frame
		if g.get_tree().paused: continue
		Sound.layer("train", "wheels", -8.0, 0.7)
		t = minf(LONG, t + (g.get_process_delta_time() if not g.robot else 1.0))
		_along = smoothstep(0.0, LONG, t) * TAU
		if not is_instance_valid(e) or not is_instance_valid(n): break
		_move(e, _along)
		n.pose = "sit"
		n.position = e.position + Vector3(0, 0.12, -0.5).rotated(Vector3.UP, e.rotation.y)
		n.turn(e.rotation.y, true)
	_riding = false
	_along = 0.0
	g.loose()
	if not is_instance_valid(n) or g.norb != n: return
	n.pose = "stand"
	n.position = g.place.nearest_free(was)
	G.nerve = maxf(0.0, G.nerve - 0.25)
	Sound.play("bell", -14.0)


# ================================================================ things

const STEEL := Color("9aa0a4")
const PAPER := Color("f4f0e6")
const RED := Color("8a2a20")

## The card and the jar, for as long as there's something to pay.
static func _jarred(m: Kit.Mesher, at: Vector3, left: int, words := "FIX IT?") -> void:
	m.bar(at, at + Vector3(0, 0.62, 0), 0.03, Color("7a5a38"))
	m.box(at + Vector3(0, 0.64, 0), Vector3(0.3, 0.03, 0.26), Color("7a5a38")).cyl(at + Vector3(0, 0.655, 0), 0.09, 0.09, 0.2, Color("c8e0e4"), 0, 0.12, 14).cyl(at + Vector3(0, 0.66, 0), 0.08, 0.08, 0.02 + 0.13 * clampf(1.0 - left / 75.0, 0.0, 1.0), Color("c8903a"), 0, 0.1, 12).cyl(at + Vector3(0, 0.855, 0), 0.095, 0.095, 0.03, STEEL, 0, 0, 14)
	m.at(at + Vector3(0, 1.12, 0.02), Vector3(-8, 0, 2)).box(Vector3.ZERO, Vector3(0.74, 0.42, 0.02), PAPER, 0, 0.1).say(Vector3(0, 0.08, 0.015), Vector3.ZERO, words, 0.14, Color("3a3050"), "hand").say(Vector3(0, -0.09, 0.015), Vector3.ZERO, "$%d TO GO" % left if left > 0 else "THANK YOU", 0.14, RED).at()


static func _plate(m: Kit.Mesher, at: Vector3) -> void:
	m.box(at, Vector3(0.26, 0.13, 0.015), Color("c8a04a"), 0, 0.15)
	for y: float in [0.025, -0.02]: m.box(at + Vector3(0, y, 0.009), Vector3(0.19, 0.014, 0.004), Color("6a4a20"))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("fx_"): return false
	var ok: bool = o.get("ok", false)
	var left := int(o.get("left", 0))
	match kind:
		"fx_fountain":
			m.size = Vector3(0.7, 1.0, 0.6)
			var c := Color("7ab0b0") if ok else Color("7a8a84")
			m.cyl(Vector3.ZERO, 0.24, 0.2, 0.08, c.darkened(0.2), 0, 0, 16).cyl(Vector3(0, 0.08, 0), 0.14, 0.12, 0.66, c, 0, 0, 16).cyl(Vector3(0, 0.74, 0), 0.16, 0.3, 0.12, c, 0, 0, 18).cyl(Vector3(0, 0.855, 0), 0.25, 0.25, 0.012, STEEL if ok else Color("5a4a38"), 0, 0.1, 18)
			m.bar(Vector3(-0.17, 0.84, 0), Vector3(-0.17, 0.96, 0), 0.03, STEEL).ball(Vector3(-0.14, 0.97, 0), Vector3(0.05, 0.035, 0.035), STEEL)
			if ok:
				var last := Vector3(-0.12, 0.98, 0)
				for i in range(1, 9):
					var x := i / 8.0
					var to := Vector3(-0.12 + x * 0.28, 0.98 + sin(x * PI) * 0.17 - x * 0.11, 0)
					m.bar(last, to, 0.018, Color("c0ecf8"), 0, 0.5)
					last = to
				m.cyl(Vector3(0.14, 0.868, 0), 0.07, 0.07, 0.008, Color("d8f4fc"), 0, 0.4, 10)
				_plate(m, Vector3(0, 0.5, 0.14))
			else:
				m.bar(Vector3(0.1, 0.87, 0.05), Vector3(-0.08, 0.875, -0.06), 0.025, Color("9a6a30")).ball(Vector3(0.05, 0.875, -0.08), Vector3(0.07, 0.012, 0.05), Color("b8803a"))
				m.at(Vector3(0, 0.55, 0.16), Vector3(-4, 0, -5)).box(Vector3.ZERO, Vector3(0.42, 0.3, 0.012), Color("e8d890"), 0, 0.08).say(Vector3(0, 0, 0.01), Vector3.ZERO, "OUT OF\nORDER", 0.1, RED).at()
				_jarred(m, Vector3(0.58, 0, 0.1), left)
		"fx_signal":
			m.size = Vector3(0.4, 2.6, 0.4)
			m.cyl(Vector3.ZERO, 0.11, 0.08, 0.2, Color("4a5054")).bar(Vector3(0, 0.1, 0), Vector3(0, 2.5, 0), 0.045, Color("4a5054"))
			m.box(Vector3(0, 2.22, 0.12), Vector3(0.72, 0.62, 0.2), Color("d8a838")).box(Vector3(0, 2.22, 0.225), Vector3(0.6, 0.5, 0.015), Color("14181c")).box(Vector3(0, 2.55, 0.26), Vector3(0.72, 0.03, 0.3), Color("b88828"))
			m.say(Vector3(0, 2.22, 0.24), Vector3.ZERO, "DON'T\nWALK", 0.22, Color("f0703a"))
			m.box(Vector3(0, 1.1, 0.07), Vector3(0.16, 0.24, 0.08), Color("d8a838")).cyl(Vector3(0, 1.1, 0.1), 0.03, 0.03, 0.03, STEEL)
			if ok: _plate(m, Vector3(0, 1.42, 0.06))
			else: _jarred(m, Vector3(0.66, 0, 0.06), left)
		"fx_lamp":
			m.size = Vector3(0.3, 4.2, 0.3)
			var c := Color("4a5054") if ok else Color("5c5a50")
			m.cyl(Vector3.ZERO, 0.12, 0.09, 0.4, c).bar(Vector3(0, 0.3, 0), Vector3(0, 4.0, 0), 0.055, c)
			if ok:
				m.bar(Vector3(0, 4.0, 0), Vector3(0, 4.2, 0.9), 0.045, c).box(Vector3(0, 4.16, 1.0), Vector3(0.2, 0.1, 0.5), c).box(Vector3(0, 4.1, 1.0), Vector3(0.15, 0.04, 0.42), Color("ffd89a"), 0, 1.5).light(Vector3(0, 3.6, 1.1), Color("ffbf70"), 2.6, 8.5)
				_plate(m, Vector3(0, 1.3, 0.06))
			else:
				m.bar(Vector3(0, 4.0, 0), Vector3(0.1, 4.05, 0.7), 0.045, c).at(Vector3(0.14, 3.72, 0.86), Vector3(62, 0, 12)).box(Vector3.ZERO, Vector3(0.2, 0.1, 0.5), c).box(Vector3(0, -0.06, 0), Vector3(0.15, 0.04, 0.42), Color("2a2c2e")).at()
				m.bar(Vector3(0.1, 4.05, 0.7), Vector3(0.12, 3.9, 0.8), 0.012, Color("b83a3a"))
				for i in 9: m.bar(Vector3(cos(i * 0.7) * 0.14, 4.06, 0.1 + sin(i * 0.7) * 0.14), Vector3(cos(i * 0.7 + 1.4) * 0.17, 4.13, 0.1 + sin(i * 0.7 + 1.4) * 0.17), 0.025, Color("8a6a40"))
				_jarred(m, Vector3(0.62, 0, 0.1), left)
		"fx_scope":
			m.size = Vector3(0.6, 1.5, 0.6)
			var c := Color("5a7a9a") if ok else Color("76786e")
			m.cyl(Vector3.ZERO, 0.28, 0.24, 0.1, c.darkened(0.25), 0, 0, 16).cyl(Vector3(0, 0.1, 0), 0.09, 0.07, 1.0, c, 0, 0, 14)
			m.at(Vector3(0, 1.28, 0), Vector3(8 if ok else -24, 0, 0)).soft(Vector3.ZERO, Vector3(0.42, 0.36, 0.5), 0.13, c)
			for x: float in [-0.1, 0.1]: m.bar(Vector3(x, 0.02, -0.2), Vector3(x, 0.02, -0.46), 0.085, c.lightened(0.12)).ball(Vector3(x, 0.02, -0.47), Vector3(0.07, 0.07, 0.02), Color("bce4f4") if ok else Color("3a3c38"), 0, 0.5 if ok else 0.0).bar(Vector3(x, 0.02, 0.22), Vector3(x, 0.02, 0.34), 0.045, Color("24282c"))
			m.at()
			if ok: _plate(m, Vector3(0, 0.8, 0.09))
			else:
				m.at(Vector3(0.02, 1.33, 0.02), Vector3(-24, 0, 8)).box(Vector3(0, 0.02, 0), Vector3(0.09, 0.4, 0.56), Color("d8d0a8")).at()
				_jarred(m, Vector3(0.74, 0, 0.0), left)
		"fx_piano":
			m.size = Vector3(1.6, 1.3, 0.8)
			var c := Color("4a7a9a") if ok else Color("7a6a58")
			m.box(Vector3(0, 0.66, -0.16), Vector3(1.56, 1.2, 0.42), c).box(Vector3(0, 1.28, -0.16), Vector3(1.64, 0.05, 0.5), c.darkened(0.2)).box(Vector3(0, 0.68, 0.18), Vector3(1.56, 0.09, 0.34), c.darkened(0.12))
			for x: float in [-0.72, 0.72]: m.box(Vector3(x, 0.34, 0.27), Vector3(0.09, 0.62, 0.1), c.darkened(0.2)).box(Vector3(x, 0.78, 0.18), Vector3(0.1, 0.12, 0.34), c.darkened(0.12))
			for i in 24:
				if not ok and i % 5 in [1, 3, 4] and i != 13: continue
				m.box(Vector3(-0.64 + i * 0.0556, 0.735, 0.21), Vector3(0.05, 0.03, 0.22), Color("f8f4e8"), 0, 0.1)
				if i % 7 not in [2, 6]: m.box(Vector3(-0.612 + i * 0.0556, 0.758, 0.165), Vector3(0.028, 0.03, 0.13), Color("1c1a1e"))
			m.say(Vector3(0, 1.02, 0.065), Vector3.ZERO, "PLAY ME", 0.24, Color("f8e8a8"), "hand")
			m.box(Vector3(0, 0.44, 0.74), Vector3(0.76, 0.06, 0.3), c.darkened(0.25))
			for q: Array in [[-0.32, 0.63], [0.32, 0.63], [-0.32, 0.85], [0.32, 0.85]]: m.box(Vector3(q[0], 0.21, q[1]), Vector3(0.05, 0.42, 0.05), c.darkened(0.3))
			if ok:
				for i in 5: m.ball(Vector3(-0.6 + i * 0.3, 0.42 + (i % 2) * 0.12, 0.06), Vector3(0.06, 0.06, 0.01), [Color("f0c040"), Color("e87a5a"), Color("f4f0e6")][i % 3])
				_plate(m, Vector3(0.6, 1.1, 0.06))
			else:
				m.at(Vector3(0.5, 1.33, -0.1), Vector3(0, 30, 0)).box(Vector3.ZERO, Vector3(0.4, 0.05, 0.28), Color("5a4a3a")).at()
				_jarred(m, Vector3(1.24, 0, 0.1), left)
		"fx_train":
			m.size = Vector3(1.0, 1.4, 0.3)
			for x: float in [-0.62, 0.62]: m.bar(Vector3(x, 0, 0), Vector3(x, 1.5, 0), 0.045, Color("7a5a38"))
			m.box(Vector3(0, 1.3, 0.03), Vector3(1.6, 0.56, 0.05), Color("7a2a2a") if ok else Color("6a4a42")).say(Vector3(0, 1.3, 0.065), Vector3.ZERO, "CUSTARD PARK\nRAILWAY", 0.2, Color("f8e8a8"), "title")
			var steps := 40
			for i in steps:
				var a := i * TAU / steps
				var b := (i + 1) * TAU / steps
				for r: float in [-0.24, 0.24]:
					m.bar(MID + Vector3(sin(a) * (OVAL.x + r), 0.05, cos(a) * (OVAL.y + r)), MID + Vector3(sin(b) * (OVAL.x + r), 0.05, cos(b) * (OVAL.y + r)), 0.022, STEEL if ok or i % 9 else Color("8a5a38"))
				m.at(MID + Vector3(sin(a) * OVAL.x, 0.015, cos(a) * OVAL.y), Vector3(0, rad_to_deg(atan2(cos(a) * OVAL.x, -sin(a) * OVAL.y)), 0)).box(Vector3.ZERO, Vector3(0.68, 0.03, 0.12), Color("6a5038"), 1).at()
			if ok: _plate(m, Vector3(0, 0.88, 0.05))
			else:
				_jarred(m, Vector3(1.15, 0, 0.0), left)
				m.at(MID + Vector3(0.6, 0.34, 0.5), Vector3(0, 60, 82))
				_engine(m, false)
				m.at()
		"fx_engine":
			m.size = Vector3(0.6, 1.0, 1.4)
			_engine(m, true)
		_: return false
	return true


## Everything's round where it stands now, so it can lie on its side.
static func _engine(m: Kit.Mesher, ok: bool) -> void:
	var c := Color("b83a34") if ok else Color("8a4a3e")
	var dark := Color("2a2c30")
	var gold := Color("e0b040") if ok else Color("8a7a50")
	m.box(Vector3(0, 0.2, 0), Vector3(0.44, 0.1, 1.4), dark).bar(Vector3(0, 0.46, 0.0), Vector3(0, 0.46, 0.64), 0.21, c, 0, 0, 14).bar(Vector3(0, 0.46, 0.64), Vector3(0, 0.46, 0.67), 0.18, dark, 0, 0, 14).bar(Vector3(0, 0.46, 0.3), Vector3(0, 0.46, 0.34), 0.22, gold, 0, 0, 14)
	m.bar(Vector3(0, 0.62, 0.48), Vector3(0, 0.92, 0.48), 0.06, dark, 0, 0, 10).bar(Vector3(0, 0.92, 0.48), Vector3(0, 0.98, 0.48), 0.1, gold, 0, 0, 10).ball(Vector3(0, 0.68, 0.18), Vector3(0.08, 0.07, 0.08), gold)
	m.box(Vector3(0, 0.36, -0.5), Vector3(0.5, 0.22, 0.42), c).box(Vector3(0, 0.62, -0.7), Vector3(0.5, 0.34, 0.05), c)
	m.ball(Vector3(0, 0.62, 0.66), Vector3(0.06, 0.06, 0.04), Color("fff0c0"), 0, 0.9 if ok else 0.0)
	for z: float in [-0.48, 0.0, 0.42]:
		for x: float in [-0.24, 0.24]: m.bar(Vector3(x - 0.02, 0.14, z), Vector3(x + 0.02, 0.14, z), 0.14, dark, 0, 0, 12).bar(Vector3(x - 0.026, 0.14, z), Vector3(x + 0.026, 0.14, z), 0.06, gold, 0, 0, 10)
	m.say(Vector3(0, 0.38, -0.728), Vector3(0, 180, 0), "1", 0.2, gold)


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(w: String) -> void: push_error("ROBOT FAILED " + w)
	var was := [G.chapter, Purse.cash(), G.finds.duplicate(), G.cred]
	G.extra.erase("fixup")
	G.hero = "Norb"
	G.chapter = 7
	Pace.sub("on")["fixup"] = true
	for id: String in ORDER:
		var j: Dictionary = JOBS[id]
		for w: String in [j.first, j.look, j.paid, j.say, "There's a plate on it now. " + j.plate] + j.works: if w.length() > 175: bad.call("too long: " + w)
		for k: String in j.parts: if not Loot.FINDS.has(k): bad.call("no such find: " + k)
		var at := spot(id)
		await g.go(j["in"], at + Vector3(0, 0, 1.4))
		if not g.place.things.has("fx_" + id):
			bad.call("it isn't there: " + id)
			continue
		if g.norb.position.distance_to(at) > 4.0: bad.call("he can't get near the %s: he's at %s" % [id, g.norb.position])
		# with nothing on him, nothing happens
		G.finds.clear()
		Extras.box("purse")["cash"] = 0
		await use(s, "fx_" + id)
		if jar(id) != 0: bad.call("it took something he hasn't got")
		# one part, and the rest in money
		G.finds[j.parts[0]] = 2
		s.right = 0
		await use(s, "fx_" + id) # the only thing on the list is the part, till they're gone
		if jar(id) < PART: bad.call("it won't take a part for the " + id)
		Extras.box("purse")["cash"] = 200
		var to_go := left_in(id)
		if to_go > 0: await use(s, "fx_" + id)
		if Purse.cash() != 200 - to_go or left_in(id) != 0: bad.call("the money doesn't add up for the %s: %d left, $%d in his pocket" % [id, left_in(id), Purse.cash()])
		_t = 1.0
		tick(g, 0.1)
		if fixed(id): bad.call("it's fixed while he's standing there: " + id)
		G.seconds += WAIT + 1.0
		_t = 1.0
		tick(g, 0.1)
		if fixed(id): bad.call("it's fixed under his nose: " + id)
		g.norb.position = at + Vector3(40, 0, 0)
		_t = 1.0
		tick(g, 0.1)
		if not fixed(id) or g.place.things["fx_" + id].made != "ok": bad.call("it never got fixed: " + id)
		g.norb.position = at + Vector3(0, 0, 1.4)
		_t = 1.0
		tick(g, 0.1)
		if not box().has(id + "_saw"): bad.call("he hasn't noticed the " + id)
		for i in 3: await use(s, "fx_" + id)
		if int(box().get(id + "_n", 0)) != 3: bad.call("it can't be used: " + id)
	if not medal("fx_all"): bad.call("all six, and no medal")
	if G.cred - int(was[3]) != CRED * ORDER.size(): bad.call("they're worth %d credibility" % (G.cred - int(was[3])))
	s.right = -1
	G.chapter = was[0]
	Extras.box("purse")["cash"] = was[1]
	G.finds = was[2]
	G.cred = was[3]
	G.extra.erase("fixup")
