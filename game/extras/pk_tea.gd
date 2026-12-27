class_name ParkTea
extends RefCounted
## The big park's teapot, the second largest in the world, and everybody who's serious about it. Norb takes everything he
## hears there the wrong way. He can be let in, if he knows how she takes her tea, and nobody points at that: how it goes is
## in docs/spoilers/parks-SPOILERS.md. parks.gd puts it down, and calls what's here.
##
## It's kept in Extras.box("parks") with the rest: tea (he's in), due (the next cup), black (the next coffee), cups.

const HATS := [["teacozy", "The Cozy", "It was knitted for a teapot. There's a hole for the spout. I'm keeping my options open.", "won"]]
const MEDALS := {"tp_tea": ["Second Largest Society", "I'm a member. We meet in a pot.", "Be let in at the teapot in Custard Park."]}
const NAMES := {"The Tube": "ffd8a8"}
const FACES := {"The Tube": ["tp_tube", 1.25, 1.2]}
const FACTS := [
	"The first man who saw flying saucers never said they LOOKED like saucers. He said they flew like one would, if you skipped it. The paper did the rest.",
	"The tea bag was an accident. It was a sample. People put the whole BAG in. That's how all the big decisions get made.",
	["@Saucer Counter", "A saucer used to be for DRINKING out of. You'd pour it in to cool it. The cup was the spare."],
]
## How she takes it: [what's asked, what he can say, which of them it is]
const ORDER := [
	["Milk?", ["First", "After", "Never. It's an insult"], 1],
	["And how many sugars?", ["Two", "Four", "Fourteen", "None. I'm sweet enough"], 2],
	["And you'll give it a stir?", ["Once around", "Nobody STIRS it", "Till it's DIZZY"], 1],
]
const SPOUT := Vector3(-3.75, 4.55, 0)
const WHITE := Color("f0eadc")
const RED := Color("c8483a")
const WOOD := Color("8a6a4a")
const GREY := Color("8c9296")
const BRASS := Color("d0a040")
const CHINA := Color("f2eee6")
const ROSE := Color("d8607a")
const NAVY := Color("2a4a6a")

static var _puffs: Array = [] # steam
static var _rims: Array = [] # the lights round the big saucer, two lots of them
static var _t := 0.0
static var _whistle := 20.0


static func num(k: String) -> int: return Parks.num(k)
static func put(k: String, v: Variant) -> void: Parks.put(k, v)
static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)
static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
static func medal(id: String) -> bool: return id == "tp_tea" and num("tea") > 0


## The pot's middle is there, and the rest is in front of it.
static func build(p: Place, mid: Vector3) -> void:
	p.put("tp_pot", mid.x, mid.z, 40, {}, {"free": true})
	for q: Array in [[8.6, 3.4], [7.0, 6.4], [3.6, 8.6]]: p.block(mid, Vector3(q[0], 1, q[1]))
	p.put("tp_pottable", mid.x + 1.9, mid.z + 5.4, 0, {}, u("tp_plaque", "The plaque", ["\"WORLD'S SECOND LARGEST TEAPOT. ERECTED 1958.\" On a saucer. With LIGHTS on it. In my town.", "I've walked all the way AROUND it. There are no strings. There's a spout. That's exhaust.", "\"SOCIETY MEETS DAILY. INSIDE.\" Inside WHAT?"]))
	p.put("tp_tube", mid.x - 1.4, mid.z + 5.5, 0, {}, u("tp_tube", "A speaking tube", ""))
	p.put("tp_watch", mid.x - 6.6, mid.z + 5.0, 0, {}, u("tp_watch", "The sign", ["\"NEIGHBORHOOD SAUCER WATCH.\" ...", "\"THIS PARK LOOKS OUT FOR SAUCERS.\" I've been alone for TWENTY YEARS. They've had a sign.", "I saluted it. Then I remembered it's a sign. I'd already STARTED, so I finished."]))
	p.put("tp_party", mid.x - 6.2, mid.z + 14.6, 0, {}, u("tp_party", "A table, set for nine", ["Nine cups. Eight chairs. NOBODY. The tea's still hot. They didn't leave. They were collected.", "There's a name card at every place. They all say \"You\". I didn't sit down. That's just what I'd do.", "Somebody's taken a bite out of every sandwich. The same bite."]))
	p.put("tp_cups", mid.x + 0.4, mid.z + 14.8, 0, {}, u("tp_cups", "The flower bed", "They've planted cups. In a row. One of them's come up."))
	p.put("tp_sugar", mid.x - 6.4, mid.z - 1.0, 0, {}, u("tp_sugar", "Sugar cubes", ["They're three feet across. It's a delivery. It says \"FOR THE OLD GIRL\".", "There's a line of ants. There's an ant at the front, looking at it. He's waited his whole LIFE for this. He's got no plan."]))
	p.put("tp_rack", mid.x - 6.4, mid.z - 6.4, 0, {}, u("tp_rack", "The dish rack", ["Four dishes. Pointing at the sky. I've got one. I had to climb on the roof. They just left theirs out to dry.", "I tapped one. It went \"ting\". Something, a long way up, went \"ting\"."]))
	p.put("tp_stir", mid.x + 4.6, mid.z + 15.2, 0, {}, u("tp_stir", "A hole, with a spoon in it", ["There's a hole. There's a spoon in it. It's as tall as ME, and most of it's underground. What are they stirring?", "I gave it one turn. A drain gurgled. In a different street."]))
	for i in 2: p.put("tp_spoons", mid.x - 1.2 + i * 2.6, mid.z + 8.4, 0)


static func start(p: Place, mid: Vector3) -> void:
	_rims = []
	_puffs = []
	for i in 2:
		var n := p.put("tp_rim", mid.x, mid.z, 0, {"n": i}, {"free": true})
		n.visible = false
		_rims.append(n)
	for i in 5:
		var b := SphereMesh.new()
		b.radius = 0.4
		b.height = 0.8
		b.radial_segments = 10
		b.rings = 5
		var n := MeshInstance3D.new()
		n.mesh = b
		n.material_override = _thin(Color(0.8, 0.84, 0.9, 0.1))
		n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		p.add_child(n)
		_puffs.append([n, i / 5.0, mid + SPOUT.rotated(Vector3.UP, deg_to_rad(40.0))])


static func step(g: Game, dt: float) -> void:
	_t += dt
	var dark := g.hour > 19.3 or g.hour < 6.3
	for i in _rims.size(): _rims[i].visible = dark and int(_t * 1.6) % 2 == i
	_steam(g, dt)


static func _thin(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_color = c
	m.vertex_color_use_as_albedo = c == Color.WHITE
	m.render_priority = 110
	return m


static func _steam(g: Game, dt: float) -> void:
	_whistle -= dt
	var blow := _whistle < 0.0
	if _whistle < -2.6: _whistle = randf_range(70.0, 130.0)
	for q: Array in _puffs:
		q[1] = fmod(q[1] + dt * (0.7 if blow else 0.22), 1.0)
		var n: MeshInstance3D = q[0]
		n.position = q[2] + Vector3(-q[1] * 0.7 + sin(_t + q[1] * 5.0) * 0.12, q[1] * 2.6, 0)
		n.scale = Vector3.ONE * (0.35 + q[1] * (1.8 if blow else 1.2))
		n.transparency = q[1]
	if blow and _whistle + dt >= 0.0 and _puffs.size() > 0:
		var far: float = g.norb.position.distance_to(_puffs[0][2])
		if far < 26.0 and g.busy == 0: Sound.from(_puffs[0][2], "squeak", -8.0 - far * 0.6, 1.7)


static func tube(s: Story, n: int) -> void:
	var g := s.g
	if num("tea"):
		if G.seconds < float(Parks.box().get("due", 0.0)):
			await g.talk([["The Tube", "It's still in the pot, dear. We ARE the pot. Give us a minute."]])
			return
		put("due", G.seconds + 240.0)
		Sound.play("ding")
		G.nerve = 0.0
		G.fizz = minf(1.0, G.fizz + 0.35)
		await g.talk([
			[["The Tube", "One sugar, dear, or nine?"], ["Norb", "I'm trying to cut down."], ["Norb", "...It's really good tea. I asked what's IN it. They said tea. They answered very fast."]],
			[["Norb", "Any word? From the FIRST one?"], ["The Tube", "Nothing yet, dear. Have a cookie."]],
			[["The Tube", "We've put your name on a cup, dear."], ["Norb", "It says \"NORMAN\"."], ["The Tube", "It was on sale."]],
			[["Norb", "Do you ever come out?"], ["The Tube", "What for, dear? The tea's in here."], ["Norb", "...I've been trying to explain that to people for years."]]][num("cups") % 4])
		put("cups", num("cups") + 1)
		return
	if n == 0:
		await g.talk([["Norb", "Hello? This is Norbert Plunkett. I come in peace."], ["The Tube", "How does she take it, dear?"], ["Norb", "How does WHO take it?"], ["The Tube", "...Not today, then."], ["Norb", "There's somebody IN there. There's somebody in there, and they've got standards."]])
		return
	var right := true
	g.lock()
	await g.talk([["The Tube", "How does she take it, dear?"]])
	for q: Array in ORDER:
		await g.say("The Tube", q[0])
		var i := await g.ask(q[1])
		g.hush()
		if i != q[2]: right = false
	g.loose()
	if not right:
		Sound.play("bad")
		await g.talk([["The Tube", "Oh, no. No, dear. She'd be up all night."], ["Norb", "The whole PARK knows how she takes it. They say so, walking past."]] if num("n_tp_tube") % 2 else [["The Tube", "That's how you'd take it, dear. That's not how she takes it."]])
		G.save()
		return
	await let_in(s)


static func let_in(s: Story) -> void:
	var g := s.g
	put("tea", 1)
	put("due", G.seconds + 240.0)
	Sound.play("creak")
	g.stage.shake = 0.3
	await g.talk([["The Tube", "...Oh, come IN, dear. What kept you?"], ["Norb", "There's a hatch. There's a light. There's nine of them in there. In a ring. They've got a cookie tin."], ["Norb", "\"World's Second Largest Teapot.\" So where's the first?"], ["The Tube", "..."], ["The Tube", "It left, dear."], ["Norb", "I KNEW IT."], ["The Tube", "That's why we keep the lights on. In case it's looking for a saucer."], ["Norb", "I've got SO many questions."], ["The Tube", "Drink your tea, dear. And put this on. You'll catch your death."]])
	await s._new_hat("teacozy")
	g.ui.toast("Member number ten", "The Second Largest Teapot Society. There's always a cup on.", Color("f0b8c8"))
	G.save()


static func cup(m: Kit.Mesher, at: Vector3, s: float, c: Color, tea := Color("a8642e")) -> void:
	m.cyl(at, 0.13 * s, 0.17 * s, 0.025 * s, c, 0, 0, 9).cyl(at + v(0, 0.025, 0) * s, 0.05 * s, 0.105 * s, 0.12 * s, c, 0, 0, 8).cyl(at + v(0, 0.138, 0) * s, 0.09 * s, 0.09 * s, 0.01 * s, tea, 0, 0, 7)
	m.bar(at + v(0.1, 0.12, 0) * s, at + v(0.155, 0.09, 0) * s, 0.012 * s, c, 0, 0, 3).bar(at + v(0.155, 0.09, 0) * s, at + v(0.08, 0.045, 0) * s, 0.012 * s, c, 0, 0, 3)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "teacozy": return false
	for i in 5: m.cyl(v(0, y - 0.03 + i * 0.045, 0), 0.178 - i * i * 0.006, 0.178 - (i + 1) * (i + 1) * 0.006, 0.046, [ROSE, WHITE, Color("8ac0b0")][i % 3], 15, 0, 16)
	m.ball(v(0, y + 0.23, 0), v(0.06, 0.055, 0.06), WHITE, 15)
	m.cyl(v(0.165, y + 0.03, 0.03), 0.045, 0.04, 0.02, Color("3a3036"), 0, 0, 10) # that's for the spout
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind not in ["tp_pot", "tp_rim", "tp_tube", "tp_pottable", "tp_watch", "tp_party", "tp_cups", "tp_sugar", "tp_rack", "tp_spoons", "tp_stir"]: return false
	match kind:
		"tp_pot": # five yards of it, on a saucer
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0.12, 0), 2.6, 4.3, 0.55, CHINA, 0, 0, 36).cyl(v(0, 0.67, 0), 4.3, 4.3, 0.06, Color("d8a848"), 0, 0.1, 36).cyl(v(0, 0.69, 0), 4.12, 3.0, 0.05, CHINA.darkened(0.06), 0, 0, 36)
			m.cyl(v(0, 0.7, 0), 1.6, 1.75, 0.3, Color("d8a848"), 0, 0.1, 20)
			m.ball(v(0, 2.9, 0), v(2.55, 2.1, 2.55), CHINA, 0, 0.03, 10, 20)
			m.cyl(v(0, 4.55, 0), 1.45, 1.3, 0.16, Color("d8a848"), 0, 0.1, 20).ball(v(0, 4.68, 0), v(1.28, 0.55, 1.28), CHINA, 0, 0.03, 5, 18).ball(v(0, 5.4, 0), v(0.32, 0.34, 0.32), ROSE, 0, 0.08)
			for q: Array in [[-2.1, 2.3, -3.0, 2.9, 0.62, 0.42], [-3.0, 2.9, -3.45, 3.9, 0.42, 0.3], [-3.45, 3.9, -3.8, 4.4, 0.3, 0.26]]: m.bar(v(q[0], q[1], 0), v(q[2], q[3], 0), q[4], CHINA, 0, 0.03, 10, q[5])
			m.ball(v(-3.0, 2.9, 0), v(0.44, 0.44, 0.44), CHINA, 0, 0.03, 5, 10).ball(v(-3.45, 3.9, 0), v(0.31, 0.31, 0.31), CHINA, 0, 0.03, 4, 9).bar(v(-3.76, 4.34, 0), v(-3.82, 4.43, 0), 0.29, Color("d8a848"), 0, 0.1, 14)
			var h: Array = [[2.2, 4.0], [3.0, 4.3], [3.65, 3.9], [3.8, 3.1], [3.4, 2.3], [2.4, 1.9]]
			for i in 5:
				m.bar(v(h[i][0], h[i][1], 0), v(h[i + 1][0], h[i + 1][1], 0), 0.24, CHINA, 0, 0.03, 8)
				m.ball(v(h[i][0], h[i][1], 0), v(0.24, 0.24, 0.24), CHINA, 0, 0.03, 4, 8)
			for i in 7: # roses, all round the front of her
				var a := -0.5 + i * 0.43
				var at := v(sin(a) * 2.42, 3.35 + sin(i * 2.4) * 0.22, cos(a) * 2.42)
				m.ball(at, v(0.27, 0.27, 0.27), ROSE, 0, 0.1, 4, 7).ball(at + v(sin(a), 0.1, cos(a)) * 0.16, v(0.15, 0.15, 0.15), Color("f0a0b0"), 0, 0.1, 3, 6).ball(at + v(0.28, -0.14, 0), v(0.17, 0.09, 0.14), Color("5a9a5a"), 0, 0, 3, 6)
			for x: float in [-1.0, 1.0]: # somebody's in
				m.ball(v(x * 1.05, 2.35, 2.2), v(0.34, 0.34, 0.16), Color("d8a848"), 0, 0.1, 5, 12).ball(v(x * 1.05, 2.35, 2.28), v(0.26, 0.26, 0.14), Color("ffd890"), 0, 1.1, 4, 12)
			m.ball(v(0, 1.85, 2.18), v(0.5, 0.6, 0.12), Color("d8a848"), 0, 0.1, 5, 12).ball(v(0, 1.85, 2.23), v(0.42, 0.52, 0.12), ROSE.darkened(0.25), 0, 0, 5, 12)
			m.ball(v(0.24, 1.85, 2.36), v(0.05, 0.05, 0.05), BRASS, 0, 0, 3, 6)
			for i in 4: m.box(v(0, 0.12 + i * 0.16, 4.75 - i * 0.55), v(1.15, 0.24 + i * 0.32, 0.55), WOOD.lightened(i * 0.05), 1)
			m.light(v(0, 2.2, 3.6), Color("ffd890"), 1.0, 6.0)
		"tp_rim":
			m.size = v(0, 0, 0)
			for i in 12:
				var a := (i * 2 + int(o.get("n", 0))) * TAU / 24
				m.ball(v(cos(a) * 4.3, 0.72, sin(a) * 4.3), v(0.17, 0.13, 0.17), [Color("ff6a7a"), Color("ffd05a"), Color("6affc0")][i % 3], 0, 2.4, 4, 8)
			m.light(v(3.0, 1.2, 3.4), Color("ffc0a0") if o.get("n", 0) else Color("a0ffd8"), 0.9, 6.0)
		"tp_tube":
			m.size = v(0.5, 1.3, 0.5)
			m.box(v(0, 0.08, 0), v(0.5, 0.16, 0.5), Color("a8a49a"), 13).bar(v(0, 0.1, 0), v(0, 1.05, 0), 0.06, BRASS, 0, 0, 10).bar(v(0, 1.05, 0), v(0, 1.2, 0.12), 0.06, BRASS, 0, 0, 10).bar(v(0, 1.2, 0.12), v(0, 1.28, 0.32), 0.07, BRASS, 0, 0, 14, 0.2)
			m.bar(v(0, 1.279, 0.31), v(0, 1.281, 0.325), 0.16, Color("3a2a1a"), 0, 0, 14).box(v(0, 0.6, 0.08), v(0.46, 0.24, 0.03), CHINA).say(v(0, 0.6, 0.1), v(0, 0, 0), "SPEAK\nNICELY", 0.09, ROSE.darkened(0.3))
		"tp_pottable":
			m.size = v(1.3, 1.0, 0.4)
			m.box(v(0, 0.4, 0), v(0.9, 0.8, 0.28), Color("a8a49a"), 13).at(v(0, 0.86, 0.06), v(-35, 0, 0)).box(v(0, 0, 0), v(1.25, 0.6, 0.06), BRASS).say(v(0, 0, 0.035), v(0, 0, 0), "WORLD'S\nSECOND LARGEST\nTEAPOT", 0.13, Color("3a2a1a")).at()
		"tp_watch":
			m.size = v(1.4, 1.9, 0.2)
			m.bar(v(0, 0, -0.04), v(0, 1.9, -0.04), 0.05, GREY).box(v(0, 1.35, 0.01), v(1.35, 1.0, 0.05), WHITE).box(v(0, 1.72, 0.04), v(1.35, 0.26, 0.02), Color("5a4a8a"))
			m.say(v(0, 1.72, 0.055), v(0, 0, 0), "NEIGHBORHOOD", 0.15, WHITE).say(v(0, 1.0, 0.045), v(0, 0, 0), "SAUCER WATCH", 0.17, Color("5a4a8a"))
			m.ball(v(0, 1.34, 0.045), v(0.34, 0.07, 0.02), Color("5a4a8a")).ball(v(0, 1.42, 0.045), v(0.16, 0.1, 0.02), Color("8a7ab8"))
		"tp_party":
			m.size = v(3.4, 0.9, 1.5)
			m.box(v(0, 0.72, 0), v(3.0, 0.06, 0.8), WHITE, 16).box(v(0, 0.6, 0.41), v(3.0, 0.24, 0.02), WHITE, 16).box(v(1.51, 0.6, 0), v(0.02, 0.24, 0.8), WHITE, 16)
			for x: float in [-1.35, 1.35]: for z: float in [-0.33, 0.33]: m.bar(v(x, 0, z), v(x, 0.7, z), 0.04, WOOD)
			for i in 4:
				cup(m, v(-1.1 + i * 0.74, 0.75, 0.24), 0.9, [CHINA, Color("f0c8d0"), Color("c8e0e8")][i % 3])
				cup(m, v(-1.1 + i * 0.74, 0.75, -0.24), 0.9, [Color("c8e0e8"), CHINA, Color("f0c8d0")][i % 3])
				for z: float in [-0.68, 0.68]: m.cyl(v(-1.1 + i * 0.74, 0.38, z), 0.16, 0.16, 0.05, ROSE, 0, 0, 12).bar(v(-1.1 + i * 0.74, 0, z), v(-1.1 + i * 0.74, 0.38, z), 0.03, WOOD)
			cup(m, v(1.36, 0.75, 0), 0.9, CHINA)
			m.ball(v(0, 0.88, 0), v(0.16, 0.13, 0.16), ROSE).bar(v(-0.12, 0.86, 0), v(-0.28, 0.96, 0), 0.03, ROSE).ball(v(0, 1.02, 0), v(0.03, 0.03, 0.03), WHITE)
		"tp_cups":
			m.size = v(2.6, 0.5, 0.6)
			m.box(v(0, 0.05, 0), v(2.6, 0.1, 0.6), Color("5a4432"), 12)
			for i in 5:
				var at := v(-1.0 + i * 0.5, 0.1, sin(i * 2.0) * 0.08)
				if i == 3: # that one's taken
					m.bar(at, at + v(0.02, 0.42, 0), 0.02, Color("4f7a43")).ball(at + v(0.12, 0.2, 0), v(0.1, 0.03, 0.05), Color("4f7a43"))
					cup(m, at + v(0.02, 0.42, 0), 1.0, Color("f0a8b8"))
				else: cup(m, at, 1.4, [CHINA, Color("c8e0e8"), Color("f0e0b0")][i % 3], Color("5a4432"))
		"tp_sugar":
			m.size = v(1.8, 1.5, 1.1)
			for q: Array in [[-0.42, 0.4, 0.0, 6.0], [0.44, 0.4, 0.05, -4.0], [0.02, 1.16, 0.0, 14.0]]: m.at(v(q[0], q[1], q[2]), v(0, q[3], 0)).soft(v(0, 0, 0), v(0.78, 0.76, 0.78), 0.07, Color("f8f4ec"), 13).at()
			for i in 9: m.ball(v(-0.85 + i * 0.19, 0.025, 0.72 + sin(i * 1.1) * 0.06), v(0.04, 0.025, 0.022), Color("2a2022"), 0, 0, 4, 6)
		"tp_rack":
			m.size = v(2.2, 1.4, 0.8)
			for z: float in [-0.3, 0.3]: m.bar(v(-1.05, 0.3, z), v(1.05, 0.3, z), 0.03, GREY)
			for x: float in [-1.05, 1.05]: for z: float in [-0.3, 0.3]: m.bar(v(x, 0, z), v(x, 0.6, z), 0.03, GREY)
			for i in 4: m.at(v(-0.84 + i * 0.56, 0.78, 0), v(58, 38, 0)).cyl(v(0, 0, 0), 0.24, 0.42, 0.09, [CHINA, Color("c8e0e8")][i % 2], 0, 0.02, 14).cyl(v(0, 0.092, 0), 0.33, 0.33, 0.004, ROSE if i % 2 else Color("5a8ab8"), 0, 0, 14).cyl(v(0, 0.098, 0), 0.28, 0.28, 0.004, CHINA, 0, 0.02, 14).at()
		"tp_spoons":
			m.size = v(2.4, 0.95, 0.15)
			for i in 8:
				var x := -1.05 + i * 0.3
				m.bar(v(x, 0, 0), v(x, 0.66, 0), 0.022, Color("b8c0c4"), 0, 0.02, 6).ball(v(x, 0.8, 0), v(0.085, 0.14, 0.03), Color("c8d0d4"), 0, 0.03, 4, 8)
			m.bar(v(-1.15, 0.45, -0.02), v(1.15, 0.45, -0.02), 0.02, ROSE)
		"tp_stir":
			m.size = v(0.9, 1.15, 0.9)
			for i in 12: m.ball(v(cos(i * TAU / 12) * 0.42, 0.05, sin(i * TAU / 12) * 0.42), v(0.13, 0.09, 0.1), Color("9a968c"), 13, 0, 3, 6)
			m.cyl(v(0, 0.01, 0), 0.38, 0.38, 0.03, Color("7a4a26"), 19, 0, 16).bar(v(0, 0, 0), v(0.22, 1.0, -0.1), 0.05, Color("b8c0c4"), 0, 0.02, 8).ball(v(0.24, 1.06, -0.11), v(0.09, 0.12, 0.05), Color("c8d0d4"), 0, 0.03)
	return true
