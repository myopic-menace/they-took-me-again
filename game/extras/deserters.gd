class_name Deserters
extends RefCounted
## There's a war on, on the East Side (east_side.gd), and ten of them have had enough. They've gone as far as Butter Street one way
## and Skillet Road the other, and each has found something nicer to do. When he's met them all, there's a postcard.
## Only looking: nobody needs them for anything.
##
## Extras.box("loose"): <id> (times looked), card (it's been read).

const MEDALS := {"dz_out": ["Leave Of Absence", "They didn't run away. They went OUT. There's a difference. I'm looking into it.", "Find everybody who's walked off from the lawns of the East Side."]}
const FACTS := [
	"A real flamingo's pink because of what it eats. A plastic one's pink because of a MEETING.",
	"Garden gnomes used to be hired. An actual man, with a beard, living in your garden. You'd have to be VERY sure about him.",
]
const COUNT := ["one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten"]

## [what, where: a lot and how far across it, or "" and a spot on the map (x, and how far south of a street), what it's called, the first time, after that]
const GONE := [
	["dz_fish", "U11", 3.0, "A gnome, on his own", "He's FISHING. In a bucket. He's miles from the others, and he's never looked so WELL.", ["He's had a bite. It was a leaf. He's keeping it.", "I asked if they were biting. He's concrete. That's a no."]],
	["dz_pool", "Y10", 11.0, "A flamingo, on her own", "She's got a wading pool. She's standing in ACTUAL WATER. It took her since 1986 to get here.", ["Both feet in. That's not leave. That's RETIREMENT.", "There's a rubber ring. It's a flamingo. That must be STRANGE for her."]],
	["dz_sun", "Y13", 3.0, "Somebody in a lawn chair", "It's a gnome. In SUNGLASSES. He's got a drink with an umbrella in it. He's not even hiding.", ["He's caught the sun. It's come off on the chair.", "I stood in his light. He didn't say anything. I MOVED."]],
	["dz_thumb", "W12", 11.0, "A gnome, by the curb", "He's got his thumb out. The sign says \"ANYWHERE\". That's the best thing I've ever seen on a SIGN.", ["Nobody's stopped. They can't see him. He's below the WINDOW.", "He's got a snack in a hanky. He's planned this."]],
	["dz_bag", "W10", 3.0, "A flamingo, with luggage", "She's got a suitcase. It's got a sticker on it from FLORIDA. She's not going. She's coming BACK.", ["It's locked. I didn't try it. I just looked at the lock for a while.", "There's one shoe in it, going by the RATTLE. I've thought about that a lot."]],
	["dz_hole", "me4", 3.0, "A hole", "It's a TUNNEL. There's a spoon. There's a little heap of dirt, and a hat coming up out of it. He's nearly on Gravy Boulevard.", ["I looked down it. He was looking up it. We both said NOTHING.", "It goes under the fence. The fence is four inches high. He could've stepped OVER it."]],
	["dz_wash", "ne4", 3.0, "A clothesline", "It's hats. Red ones, pinned up in a row. So somewhere there's a gnome with no HAT on. You wouldn't know him.", ["That's how you'd do it. You hang up the hat, and you walk out as a very short MAN.", "They're nearly dry. He'd better be quick."]],
	["dz_band", "l2", 11.5, "A gnome with an accordion", "He's got an accordion, and a cup, and thirty cents. He's gone into MUSIC.", ["He knows one song. It's the pause BEFORE a song.", "I put a nickel in. It's thirty five now. That's a CAREER."]],
	["dz_cross", "", 345.0, "A flamingo in a sash", "She's a crossing guard. She's got the sash, and the sign. She's outside a school, on one leg, and nobody's ever been late.", ["It says SLOW. I went slow. She's got a lot of AUTHORITY.", "A car waved her on. She stayed. She's a professional."], "l", 7.2],
	["dz_camp", "", 368.0, "A very small tent", "It's one gnome and one flamingo. They've got a tent. They've got ONE marshmallow, on ONE stick. Nobody's told them they're enemies.", ["There's two little chairs out. There's a view. They walked till there wasn't any more TOWN.", "I'd ask which side they're on. They're on the same side. It's the side with the FIRE."], "k", -3.4],
]


static func box() -> Dictionary: return Extras.box("loose")
static func num(k: String) -> int: return int(box().get(k, 0))
static func met() -> int: return GONE.filter(func(q: Array) -> bool: return num(q[0]) > 0).size()
static func medal(id: String) -> bool: return id == "dz_out" and num("card") > 0
static func wants(id: String) -> bool: return id == "dz_card" and num("card") == 0


static func left() -> Array:
	return [["Gone for a walk", met() + mini(num("card"), 1), GONE.size() + 1, "Somebody's written. Try the sign where the East Side starts." if met() == GONE.size() else "They went as far as Butter Street one way, and Skillet Road the other.", "The far east end of town. Look for anybody small, on their own."]] if EastSide.out() else []


static func street(p: Place) -> void: # with the map, before it's finished
	if not EastSide.out(): return
	for q: Array in GONE:
		var o := UpPlaces.u(q[0], q[3], q[4])
		if q[1] == "":
			Strollers.lay(p, q[0], q[2], EastSide.road(q[6]) + q[7], {}, o)
			continue
		var row: String = q[1].rstrip("0123456789")
		var n := int(q[1].trim_prefix(row))
		for i: int in [0, -1, 1, -2]: # or next door, if they've got a car in the way
			if not Streets.LOTS.has(row + str(n + i)): continue
			var c := Streets.corner(row + str(n + i))
			if Strollers.lay(p, q[0], c.x + q[2], c.y + 12.7, {}, o) != null: break


static func people(p: Place) -> void:
	if p.key != "pudding" or not EastSide.out() or met() < GONE.size() or p.things.has("dz_card") or not p.things.has("ew_welcome"): return
	var at: Vector3 = p.things.ew_welcome.at
	Strollers.lay(p, "dz_card", at.x + 2.0, at.z, {}, {"id": "dz_card", "name": "A postcard"})


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding" or not id.begins_with("dz_"): return false
	if id == "dz_card":
		await _card(g)
		return true
	for q: Array in GONE:
		if q[0] != id: continue
		var n := num(id)
		box()[id] = n + 1
		if n > 0:
			g.bark(q[5][(n - 1) % q[5].size()])
			return true
		var all := met()
		Sound.play("pop")
		await g.talk([["Norb", q[4]], ["Norb", "That's all TEN of them. Nobody's guarding ANYTHING." if all == GONE.size() else "Somebody's walked off the job. I respect that." if all == 1 else "That's %s who've walked off." % COUNT[all - 1]]])
		people(g.place)
		G.save()
		return true
	return false


static func _card(g: Game) -> void:
	if num("card"):
		g.bark(Fresh.of(["\"NOBODY'S IN A ROW.\" I think about that ONE a lot.", "Somebody's turned it around, so both sides can read it.", "Ten signatures. Four of them are BEAKS."]))
		return
	Sound.play("paper")
	await g.talk([["Norb", "It's a postcard. It's to EVERYBODY."], ["Norb", "\"DEAR ALL. THE WEATHER'S LOVELY. NOBODY'S IN A ROW. COME WHEN YOU LIKE.\""], ["Norb", "Ten signatures. ...They didn't run away. They just went OUT."],
		["Norb", "You can do that. You can just go out. And then you send a CARD."], ["Norb", "There's a price on the back. \"FOUR DOLLARS.\" I know somebody who charges four dollars. I'm not saying a WORD."]])
	box()["card"] = 1
	Sound.play("win")
	Purse.earn(g, 25, "Taped to the back. \"FOR WHOEVER WENT LOOKING.\"")
	G.save()


## Walks to all ten, and reads the card.
static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: with whoever's walked off, " + t)
	if not EastSide.out():
		print("THE DESERTERS aren't out yet")
		return
	Extras.box("loose").clear()
	await g.go("pudding", "porch")
	var p := g.place
	for q: Array in GONE:
		if not p.things.has(q[0]):
			bad.call("there's no " + q[0])
			continue
		if p.things.has("dz_card"): bad.call("they've written too soon")
		var at: Vector3 = p.things[q[0]].at
		var way := p.path(p.nearest_free(Vector3(at.x, 0, roundf((at.z + 6.0) / 28.0) * 28.0 - 1.0)), at)
		if way.is_empty() or way[-1].distance_to(at * Vector3(1, 0, 1)) > float(p.things[q[0]].reach) + 0.3: bad.call("can't get to " + q[0])
		for i in 3: await s.use(q[0])
	G.extra["loose"] = JSON.parse_string(JSON.stringify(box()))
	if not wants("dz_card") or not p.things.has("dz_card"): bad.call("nobody's written")
	else: for i in 4: await s.use("dz_card")
	if not medal("dz_out") or wants("dz_card") or left()[0][1] != left()[0][2]: bad.call("that isn't all of them")
	print("THE DESERTERS all right")


# ---------------------------------------------------------------- how they look

static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("dz_"): return false
	var wood := EastSide.WOOD
	var white := EastSide.WHITE
	var red := EastSide.CONE
	var pink := EastSide.HERS
	match kind:
		"dz_fish":
			m.size = v(1.7, 0.9, 0.9)
			EastSide._gnome(m, v(-0.5, 0, 0), 80, 1.4)
			m.cyl(v(0.5, 0, 0), 0.24, 0.3, 0.38, EastSide.GREY, 0, 0, 10).cyl(v(0.5, 0.35, 0), 0.27, 0.27, 0.02, Color("5a9ab8"), 0, 0.1, 10)
			m.bar(v(-0.32, 0.35, 0.1), v(0.5, 0.98, 0.05), 0.018, wood, 1, 0, 4).bar(v(0.5, 0.98, 0.05), v(0.5, 0.38, 0.03), 0.006, white, 0, 0, 3).ball(v(0.5, 0.39, 0.03), v(0.04, 0.05, 0.04), red, 0, 0, 4, 6)
		"dz_pool":
			m.size = v(1.8, 0.9, 1.4)
			m.cyl(v(0, 0, 0), 0.8, 0.82, 0.2, Color("5aa8d0"), 0, 0, 16).cyl(v(0, 0.19, 0), 0.74, 0.74, 0.02, Color("a8dcf0"), 0, 0.15, 16)
			EastSide._pink(m, v(-0.15, 0.05, 0), 20, 1.25)
			m.ball(v(0.42, 0.24, 0.25), v(0.2, 0.06, 0.2), pink, 0, 0, 4, 8).bar(v(0.42, 0.26, 0.42), v(0.42, 0.44, 0.48), 0.03, pink, 0, 0, 5)
		"dz_sun":
			m.size = v(1.7, 1.1, 1.0)
			for x: float in [-0.52, 0.12]: m.bar(v(x, 0, 0.35), v(x, 0.62, -0.38), 0.025, wood, 1, 0, 4).bar(v(x, 0, -0.3), v(x, 0.3, 0.3), 0.025, wood, 1, 0, 4)
			for i in 5: m.at(v(-0.46 + i * 0.13, 0.36, 0), v(40, 0, 0)).box(v(0, 0, 0), v(0.13, 0.02, 0.85), white if i % 2 else Color("e8a840")).at()
			EastSide._gnome(m, v(-0.2, 0.22, 0.05), 0, 1.25)
			m.box(v(-0.2, 0.7, 0.2), v(0.24, 0.07, 0.03), Color("1a1a1c"))
			m.cyl(v(0.6, 0, 0.1), 0.16, 0.16, 0.3, wood, 1, 0, 8).cyl(v(0.6, 0.3, 0.1), 0.04, 0.06, 0.14, Color("f0a040"), 0, 0.2, 7).bar(v(0.6, 0.4, 0.1), v(0.65, 0.56, 0.1), 0.006, wood, 0, 0, 3).cyl(v(0.65, 0.53, 0.1), 0.1, 0.0, 0.05, pink, 0, 0, 8)
		"dz_thumb":
			m.size = v(1.4, 1.0, 0.7)
			EastSide._gnome(m, v(-0.3, 0, 0.05), 0, 1.4)
			m.bar(v(-0.14, 0.4, 0.1), v(0.08, 0.5, 0.18), 0.045, EastSide.COAT, 0, 0, 5).ball(v(0.1, 0.53, 0.19), v(0.05, 0.08, 0.05), Color("e0ae90"), 0, 0, 4, 6)
			m.bar(v(0.45, 0, 0), v(0.45, 0.4, 0), 0.02, wood, 1, 0, 4).box(v(0.42, 0.5, 0.01), v(0.72, 0.24, 0.03), Color("c8a878"), 13).say(v(0.42, 0.5, 0.03), v(0, 0, 0), "ANYWHERE", 0.13, Color("2a2426"))
			m.bar(v(-0.62, 0.05, -0.1), v(-0.46, 0.75, -0.12), 0.015, wood, 1, 0, 4).ball(v(-0.46, 0.75, -0.12), v(0.12, 0.11, 0.1), red, 0, 0, 5, 7)
		"dz_bag":
			m.size = v(1.4, 1.0, 0.7)
			EastSide._pink(m, v(-0.3, 0, 0), 30, 1.3)
			m.soft(v(0.36, 0.24, 0.05), v(0.62, 0.44, 0.22), 0.05, Color("8a5a3a"), 1).bar(v(0.26, 0.5, 0.05), v(0.46, 0.5, 0.05), 0.02, Color("4a3426"), 0, 0, 4)
			for x: float in [0.18, 0.54]: m.box(v(x, 0.24, 0.165), v(0.04, 0.42, 0.01), Color("4a3426"))
			m.box(v(0.37, 0.26, 0.17), v(0.22, 0.14, 0.01), Color("f0d060")).say(v(0.37, 0.26, 0.18), v(0, 0, 0), "FLORIDA", 0.055, Color("c04a30"))
		"dz_hole":
			m.size = v(1.6, 0.5, 0.9)
			m.ball(v(0.45, 0, 0), v(0.42, 0.26, 0.34), Color("6a4a32"), 12, 0, 5, 9).ball(v(0.72, 0, 0.18), v(0.2, 0.13, 0.2), Color("7a563a"), 12, 0, 4, 7)
			m.cyl(v(-0.4, 0, 0), 0.38, 0.34, 0.05, Color("7a563a"), 12, 0, 12).cyl(v(-0.4, 0.05, 0), 0.29, 0.29, 0.005, Color("1e1612"), 0, 0, 12).cyl(v(-0.4, 0.03, 0), 0.15, 0.0, 0.36, red, 0, 0, 8)
			m.bar(v(0.38, 0.2, 0.05), v(0.5, 0.52, 0.1), 0.015, EastSide.GREY, 0, 0, 4).ball(v(0.51, 0.55, 0.1), v(0.04, 0.06, 0.02), EastSide.GREY, 0, 0, 4, 6)
		"dz_wash":
			m.size = v(2.0, 1.0, 0.3)
			for x: float in [-0.95, 0.95]: m.bar(v(x, 0, 0), v(x, 0.95, 0), 0.03, wood, 1, 0, 5)
			m.bar(v(-0.95, 0.9, 0), v(0.95, 0.9, 0), 0.008, white, 0, 0, 3)
			for i in 5:
				var x := -0.68 + i * 0.34
				m.at(v(x, 0.88, 0), v(180, 0, (i % 3 - 1) * 7.0)).cyl(v(0, 0, 0), 0.12, 0.0, 0.36, [red, red, Color("4a8a5a"), red, Color("d8a840")][i], 15, 0, 7).at()
				m.box(v(x, 0.92, 0.02), v(0.03, 0.08, 0.03), wood)
		"dz_band":
			m.size = v(1.3, 0.9, 0.7)
			EastSide._gnome(m, v(-0.25, 0, 0), 0, 1.4)
			for i in 6: m.box(v(-0.4 + i * 0.06, 0.35, 0.26), v(0.05, 0.2 if i % 2 else 0.17, 0.12), Color("2a2426") if i % 2 else red)
			for x: float in [-0.46, -0.03]: m.box(v(x, 0.35, 0.26), v(0.06, 0.23, 0.15), white)
			m.cyl(v(0.4, 0, 0.12), 0.09, 0.12, 0.2, EastSide.GREY, 0, 0, 8).cyl(v(0.4, 0.17, 0.12), 0.1, 0.1, 0.01, Color("d8a840"), 0, 0.1, 8)
		"dz_cross":
			m.size = v(1.2, 1.1, 0.7)
			EastSide._pink(m, v(-0.2, 0, 0), 20, 1.4)
			m.at(v(-0.2, 0.74, 0.02), v(0, 20, 38)).cyl(v(0, -0.04, 0), 0.24, 0.24, 0.07, Color("f08a28"), 0, 0.2, 10).at()
			m.bar(v(0.35, 0, 0.05), v(0.35, 0.95, 0.05), 0.02, white, 0, 0, 5).at(v(0.35, 0.92, 0.07), v(90, 0, 0)).cyl(v(0, 0, 0), 0.2, 0.2, 0.03, Color("f0c030"), 0, 0.1, 8).at().say(v(0.35, 0.92, 0.11), v(0, 0, 0), "SLOW", 0.12, Color("2a2426"))
		"dz_camp":
			m.size = v(2.4, 0.9, 1.4)
			var c := Color("5a8a6a")
			for x: float in [-1.0, 1.0]:
				var a := v(-0.6, 0.75, -0.45)
				var b := v(-0.6, 0.75, 0.35)
				var out_ := v(x, 0.6, 0).normalized()
				m.tri(v(-0.6 + x * 0.5, 0, 0.35), b, a, out_, out_, out_, c, Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
				m.tri(v(-0.6 + x * 0.5, 0, 0.35), a, b, out_, out_, out_, c, Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
				m.tri(v(-0.6 + x * 0.5, 0, 0.35), a, v(-0.6 + x * 0.5, 0, -0.45), out_, out_, out_, c, Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
				m.tri(v(-0.6 + x * 0.5, 0, 0.35), v(-0.6 + x * 0.5, 0, -0.45), a, out_, out_, out_, c, Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
			for q: Array in [[0.5, 0.75, 0.35, c.lightened(0.12)], [0.2, 0.5, 0.36, Color("26342c")]]: # the end of it, and the way in
				m.tri(v(-0.6 - q[0], 0, q[2]), v(-0.6 + q[0], 0, q[2]), v(-0.6, q[1], q[2]), v(0, 0, 1), v(0, 0, 1), v(0, 0, 1), q[3], Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
				m.tri(v(-0.6 + q[0], 0, q[2]), v(-0.6 - q[0], 0, q[2]), v(-0.6, q[1], q[2]), v(0, 0, 1), v(0, 0, 1), v(0, 0, 1), q[3], Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO)
			EastSide._gnome(m, v(0.2, 0, -0.1), 60, 1.25)
			EastSide._pink(m, v(1.05, 0, -0.1), -60, 1.25)
			for i in 5: m.bar(v(0.62 + cos(i * 1.257) * 0.16, 0.02, 0.35 + sin(i * 1.257) * 0.16), v(0.62, 0.14, 0.35), 0.03, wood, 1, 0, 4)
			m.ball(v(0.62, 0.17, 0.35), v(0.08, 0.14, 0.08), Color("ffb040"), 0, 2.2, 4, 6)
			m.bar(v(0.32, 0.36, 0.05), v(0.58, 0.42, 0.3), 0.01, wood, 0, 0, 3).ball(v(0.58, 0.43, 0.3), v(0.05, 0.045, 0.045), white, 0, 0.2, 4, 6)
		"dz_card":
			m.size = v(0.8, 1.0, 0.2)
			m.bar(v(0, 0, -0.02), v(0, 0.95, -0.02), 0.025, wood, 1, 0, 5).box(v(0, 0.8, 0), v(0.72, 0.48, 0.02), white, 13).box(v(0, 0.8, 0.012), v(0.64, 0.4, 0.005), Color("7ac0e0"))
			m.box(v(0, 0.67, 0.016), v(0.64, 0.14, 0.004), Color("e8d090")).ball(v(0.2, 0.89, 0.016), v(0.07, 0.07, 0.006), Color("f8d040"), 0, 0.3, 4, 8).say(v(-0.04, 0.8, 0.022), v(0, 0, 0), "WISH YOU\nWERE OUT", 0.11, white)
		_: return false
	return true
