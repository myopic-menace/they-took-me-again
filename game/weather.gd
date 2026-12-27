class_name Weather
extends Node
## What it's doing outside: rain, storms, fog, and one other thing. It changes with the time he's played, only over the
## places with a sky, and never in the middle of a mission. Everybody has something to say about it, once.

const PLACES := ["pudding", "up_town", "bk_woods", "farm", "hill", "lake", "fair", "east"]
const SLOT := 420.0
const LASTS := {"rain": 170.0, "storm": 200.0, "fog": 260.0, "nuggets": 290.0, "snow": 230.0} # and then it clears up
## Hats a bread bag won't go over.
const NO_BAG := ["", "fishbowl", "cow", "santa", "nightcap", "wigfedora", "lampshade", "colander", "duckfedora", "cone", "cornfedora", "ladyfedora", "toque", "partyfedora", "rainfedora"]

## What he says when it starts. One each time, in order.
const SAID := {
	"rain": [["Norb", "NOT the hat. Not the hat. Where's my bread bag?"], ["Norb", "It's raining. On the one day I go outside. Somebody's got my schedule."], ["Norb", "Bag's on. Hat's dry. Everything else can fend for itself."], ["Norb", "The government can't do rain. It's too organized."], ["Norb", "I'm waterproof from the chin up. That's the part that matters."]],
	"storm": [["Norb", "That wasn't thunder. That was somebody moving a very big filing cabinet."], ["Norb", "I'm the tallest thing out here. I've never been the tallest thing anywhere."], ["Norb", "One Mississippi. Two Mississippi. ...I've lost count. It's close."], ["Norb", "The sky's taking photos of me. With the FLASH on."]],
	"fog": [["Norb", "Fog. It came in low and it didn't knock. It's had training."], ["Norb", "I can't see a thing. That means they can't see me. We're even."], ["Norb", "It's not fog. It's a cloud that's come down for something."], ["Norb", "Somebody's rubbed the town out."]],
	"snow": [["Norb", "It's snowing. It's landing on my hat, and it's not even asking."], ["Norb", "More of it. Somebody up there's shredding documents."], ["Norb", "I've caught one on my tongue. It tasted like the sky."], ["Norb", "It's coming down sideways. It's found the side door."]],
	"nuggets": [["Norb", "It's raining nuggets. Nobody panic. Nobody else look up."], ["Norb", "It's HAPPENING again. I've washed my hands for this."], ["Norb", "I've prayed for this. I didn't know who to. I just left it open."]],
}
## And when it stops.
const OVER := {
	"nuggets": [["Norb", "Batterby's does deliveries by AIR now. Somebody left the door open. I'm not going to tell them."], ["Norb", "It's over. There's pepper in my hat. I'm leaving it in there."]],
	"rain": [["Norb", "It's stopped. The bag comes off. The bag goes in the pocket."]],
}
## Something in the fog, and what it was.
const SHAPES := [
	["bin", [["Norb", "There's somebody there. Tall. Wide. In a hat. He's not moving."]], [["Norb", "It's a trash can. ...With a fedora on. It's wearing it better than BRAD does."]]],
	["gnome", [["Norb", "There's a very big man over there. In a pointed hood. Oh, no. It's a wizard."]], [["Norb", "It's a gnome. He was closer than I thought. And I was more scared than I'll ever admit."]]],
	["cow", [["Norb", "Four legs. Huge head. It's breathing. Tell my mother I was brave."]], [["Norb", "It's a cow. She's lost too. Neither of us is going to mention it."]]],
]
## What the town's got to say about it. Once each.
const TALK := {
	"rain": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "It's raining, Norbert. I've written it down."], ["Norb", "Everybody can SEE it's raining."], ["Mrs. Hendershot", "They can see it now. In ten years they'll be asking me."]],
		"Regular Steve": [["Regular Steve", "THE SKY IS LEAKING. IS THERE A NUMBER I SHOULD CALL."], ["Norb", "It's just RAIN, Steve. Your umbrella's upside down."], ["Regular Steve", "NO. IT IS NEARLY FULL."]],
		"Sheriff Buckley": [["Sheriff Buckley", "Just a bit of moisture, son. Nothing up there to look at."], ["Norb", "I wasn't looking at anything."], ["Sheriff Buckley", "Good. Keep not doing that."]],
		"Gus": [["Gus", "Good for the corn."], ["Norb", "You've got corn?"], ["Gus", "No."]],
		"Mom": [["Mom", "You'll catch your DEATH, Norbert. Where's your coat?"], ["Norb", "I'm wearing a coat, Mom. I'm always wearing a coat."], ["Mom", "Your OTHER coat."]],
		"Brad": [["Brad", "Rain's a myth. It's just wet air. I did a whole video."], ["Norb", "You're holding an umbrella."], ["Brad", "It's for the brand."]],
		"Kiran": [["Kiran", "We've sold nine umbrellas today."], ["Norb", "That's good, isn't it?"], ["Kiran", "They were antennas. Nobody's noticed yet."]],
		"Wanda": [["Wanda", "Wipe your feet, hon."], ["Norb", "I haven't come IN yet."], ["Wanda", "I'm getting ahead of it."]],
		"Agent Taupe": [["Agent Taupe", "Your feet are wet, sir. The Bureau is aware."], ["Norb", "What's the Bureau going to DO about it?"], ["Agent Taupe", "Remain aware."]],
		"Jogging Man": [["Jogging Man", "It's not wet if you go BETWEEN it!"]],
		"Dot": [["Dot", "The books don't like it. They swell. Then they won't let each other back in."]],
		"Kid": [["Some Kid", "There's worms OUT!"], ["Norb", "How many?"], ["Some Kid", "ALL of them!"]],
	},
	"storm": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "That one hit the water tower at 4:12."], ["Norb", "It's only just happened."], ["Mrs. Hendershot", "I like to be prompt."]],
		"Regular Steve": [["Regular Steve", "DO NOT WORRY. THAT IS NOT MY COUSIN PARKING."], ["Norb", "What isn't?"], ["Regular Steve", "WHAT IS NOT WHAT."]],
		"Sheriff Buckley": [["Sheriff Buckley", "That's swamp gas."], ["Norb", "That was lightning."], ["Sheriff Buckley", "Lightning's just swamp gas in a hurry."]],
		"Mom": [["Mom", "Unplug the computer, Norbert. You'll get a shock."], ["Norb", "I'll lose my UPTIME."], ["Mom", "You'll lose your eyebrows. Again."]],
		"Gus": [["Gus", "Cow got struck once."], ["Norb", "Was she all right?"], ["Gus", "She does MATH now."]],
		"Brad": [["Brad", "Statistically, you can't be hit by lightning twice."], ["Norb", "You've been hit by lightning?"], ["Brad", "No. So I've got both of them left."]],
	},
	"fog": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "I can't see a thing, Norbert. Thirty one years, and I can't see a thing."], ["Norb", "What are you going to write?"], ["Mrs. Hendershot", "\"Probably fine.\" I feel sick."]],
		"Regular Steve": [["Regular Steve", "I LIKE THE FOG. EVERYBODY LOOKS REGULAR IN IT."]],
		"Sheriff Buckley": [["Sheriff Buckley", "NOW it's swamp gas."], ["Norb", "...Is it?"], ["Sheriff Buckley", "Thirty years I've waited to be right about this, son. Let me have it."]],
		"Gus": [["Gus", "Lost a cow in this."], ["Norb", "Which one?"], ["Gus", "Can't see."]],
		"Brad": [["Brad", "I'm not lost. I'm debunking the street."]],
		"Mom": [["Mom", "Is that you, Norbert?"], ["Norb", "It's ME, Mom."], ["Mom", "That's what somebody else would say. What's your favorite?"], ["Norb", "TENDERS."], ["Mom", "Come here, you."]],
	},
	"snow": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "It's covering up my gnomes, Norbert."], ["Norb", "They've got HATS on."], ["Mrs. Hendershot", "That's how I'm counting them."]],
		"Regular Steve": [["Regular Steve", "EACH ONE IS DIFFERENT. I HAVE BEEN INTRODUCING MYSELF."]],
		"Gus": [["Gus", "Snowing."], ["Norb", "I can SEE that."], ["Gus", "Just saying."]],
		"Kid": [["Some Kid", "I'm building a FORT!"], ["Norb", "Who's it to keep out?"], ["Some Kid", "YOU!"], ["Norb", "...That's fair."]],
	},
	"nuggets": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "They're getting in the gutters, Norbert."], ["Norb", "I'll do your gutters. I'll do them now."]],
		"Regular Steve": [["Regular Steve", "IS THIS NOT USUAL. I WAS ABOUT TO SAY \"TYPICAL\"."]],
	},
}
## His own forecasts, once WPUD has given him the job.
const FORECAST := {"rain": ["Wet. I TOLD you.", "It's coming down. Everything does, in the end.", "Rain. Bag your hats."], "storm": ["Loud, with some very sharp light.", "Stay in. I'm not in. Do as I say.", "The sky's having an argument with itself."], "fog": ["I can't see it, so I can't say.", "Gray. All the way down.", "Fog. If you can read this, you're too close to the radio."], "snow": ["White. Quiet. Up to something.", "It's snowing. Walk like a penguin. I do anyway.", "Cold, with bits in."], "nuggets": ["Oh my God.", "Golden, with a light breading."]}

static var force := "" # for tests and pictures
static var murk := Color.BLACK # the color of the fog
static var thick := 0.0 # and how much of it there is
var g: Game
var kind := "" # what it's doing, or "" for nothing much
var amount := 0.0
var _wet := 0.0
var _puddles := 0.0 # how much longer it stays wet, once he's waited for rain
var _drops: MultiMeshInstance3D
var _mat: ShaderMaterial
var _roofs := {} # by place: where there isn't one
var _where: Place
var _look := 0.0
var _bolt := 6.0
var _thunder := -1.0
var _flash := 0.0
var _cloud := 0.0
var _noise: AudioStreamPlayer
var _flakes: CPUParticles3D
var _falling: Array = []
var _next := 0.0
var _ate := 0
var _shape: Node3D
var _shape_at := 0
var _shape_said := 0 # 1 when he has noticed it, 2 when he knows what it is


func _init(game: Game) -> void:
	g = game


func _ready() -> void:
	_drops = _rain(1500)
	_mat = _drops.material_override
	var mm := _drops.multimesh
	var rng := RandomNumberGenerator.new()
	rng.seed = 9
	for i in mm.instance_count:
		mm.set_instance_transform(i, Transform3D())
		mm.set_instance_custom_data(i, Color(rng.randf(), rng.randf(), rng.randf(), rng.randf()))
	_drops.visible = false
	g.stage.view.add_child(_drops)
	_noise = AudioStreamPlayer.new()
	add_child(_noise)
	if not Sound.quiet:
		var s: AudioStreamOggVorbis = load("res://sounds/rain.ogg").duplicate() # or it'd go on for good wherever else it's played
		s.loop = true
		_noise.stream = s


static func _rain(drops: int) -> MultiMeshInstance3D:
	var mat := ShaderMaterial.new()
	mat.shader = load("res://shaders/rain.gdshader")
	mat.render_priority = 110 # after the outlines
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_custom_data = true
	mm.mesh = QuadMesh.new()
	mm.instance_count = drops
	mm.custom_aabb = AABB(Vector3(-500, -50, -500), Vector3(1000, 100, 1000))
	var n := MultiMeshInstance3D.new()
	n.multimesh = mm
	n.material_override = mat
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return n


## Rain, snow and leaves that nobody sees, for Stage._draw_ahead().
static func in_the_air() -> Array[GeometryInstance3D]:
	var l: Array[GeometryInstance3D] = [_rain(1)] # there's none of it, till somebody says how much
	for n: CPUParticles3D in [Places11.Flakes.new(), Seasons.Drift.new()]:
		n.ready.connect(n.set_process.bind(false)) # they stay where they're put
		n.preprocess = 0.1
		l.append(n)
	return l


## What it ought to be doing now.
func due() -> String:
	if force != "": return force
	if G.special != "" or G.hero != "Norb" or Dreams.on != "" or not G.did("files") or g.place == null or g.place.snow: return ""
	if BigDay.kind() != "" and G.place == "pudding": return "snow" if BigDay.deep(g.place) > 0.0 else ""
	if g.story.now.get("no_cases", false) or g.story.now.has("tick") or not g.guards.is_empty(): return ""
	var k := drawn(int(G.seconds / SLOT))
	if k != "" and not G.looked.has("wx_rain"): k = "rain" # it always starts with that
	if k in ["rain", "storm"] and Seasons.here(g.place) and Seasons.cold(): k = "snow"
	return "" if k == "" or fmod(G.seconds, SLOT) > LASTS[k] else k


## Most of the time it's nothing much. Out of every ten slots, one's a shower and one's fog, and one's a storm, or now and then
## the other thing. They're dealt, not rolled: there's always a dry slot in between, and none of them can stay away for long.
static func drawn(n: int) -> String:
	@warning_ignore("integer_division")
	var ten := n / 10
	var r := RandomNumberGenerator.new()
	r.seed = hash([ten, "weather", NewTown.drawer("weather")])
	var three := ["rain", "fog", "nuggets" if ten % 3 == 2 else "storm"]
	if r.randf() < 0.5: three.reverse()
	three.append(three.pop_at(r.randi() % 3))
	for i in 3:
		if n % 10 == 1 + i * 3 + r.randi() % 2 + (1 if ten == 0 else 0): return three[i] # and a quarter of an hour's peace to begin with
	return ""


func outside() -> bool:
	return g.place != null and g.place.sky and g.place.key in PLACES


## Whether the ground takes a footprint.
func wet() -> bool: return _wet > 0.15 and outside()


## It rained while he waited, and it's stopped again. It stays wet for ten minutes, so there's time to follow something.
func soak() -> void:
	_puddles = 600.0
	_wet = 1.0


func soaked() -> bool:
	return kind in ["rain", "storm"] and amount > 0.4 and outside() and g.place.inside < 0


## Something about the weather, if they've not said it yet.
func small_talk(who: String) -> Array:
	if kind == "" or amount < 0.4 or not outside(): return []
	var l: Array = (TALK[kind] as Dictionary).get("Kid" if who == "Some Kid" else who, [])
	if l.is_empty() or G.looked.has("wx_%s_%s" % [kind, who]): return []
	G.looked["wx_%s_%s" % [kind, who]] = 1
	return l


func _process(dt: float) -> void:
	if g.stage == null: return
	if g.place != _where: _moved()
	if g.place and g.place.snow and force == "" and (kind != "" or _wet > 0.0): _clear()
	var want := due() if g.playing and g.place else ""
	if want != kind and amount > 0.0:
		amount = maxf(0.0, amount - dt / 7.0)
		if amount == 0.0: _end()
	elif want != kind:
		kind = want
		if kind != "": _begin()
	elif kind != "":
		amount = minf(1.0, amount + dt / 9.0)
	var out := outside()
	var raining := amount if kind in ["rain", "storm"] else 0.0
	_wet = move_toward(_wet, 1.0 if raining > 0.2 else 0.0, dt / (12.0 if raining > 0.2 else 60.0 if _wet > 0.65 else 420.0)) # it's soon dry, all but the puddles
	_puddles = maxf(0.0, _puddles - dt)
	if _puddles > 0.0: _wet = maxf(_wet, 0.7)
	var rs := RenderingServer
	rs.global_shader_parameter_set("wet", _wet if out else 0.0)
	rs.global_shader_parameter_set("mist", (amount if kind == "fog" else amount * 0.22 if kind == "storm" else amount * 0.16 * BigDay.blizzard(g.place) if kind == "snow" else 0.0) if out else 0.0)
	if _wet > 0.0 or kind == "fog" or kind == "snow" and BigDay.blizzard(g.place) > 0.0:
		var day := clampf(g.stage.sun.light_energy / 1.2 / (1.0 - 0.86 * _cloud), 0.0, 1.0) if g.stage.sun.visible and Hours.light(g.hour) else 0.0
		var f := Color("1a2234").lerp(Color("8f9cab"), day)
		if kind == "storm": f = f.darkened(0.45 * amount)
		rs.global_shader_parameter_set("fog_colour", Vector4(f.r, f.g, f.b, 1.0))
		murk = f
	thick = amount if out and kind == "fog" else 0.0
	_drops.visible = out and raining > 0.02
	if _drops.visible:
		_mat.set_shader_parameter("middle", g.stage.focus)
		_mat.set_shader_parameter("amount", raining * (1.0 if kind == "storm" else 0.62))
		_mat.set_shader_parameter("wind", Vector2(2.6, 0.9) if kind == "storm" else Vector2(0.7, 0.2))
	var c := amount * {"rain": 0.75, "storm": 1.0, "fog": 0.6, "snow": 0.55 + 0.3 * BigDay.blizzard(g.place)}.get(kind, 0.0) as float
	if absf(c - _cloud) > 0.02 or (c != _cloud and c in [0.0, 1.0]):
		_cloud = c
		g.stage.cloud = c
		if out: g.stage.relight()
	if kind == "snow" and amount > 0.3 and out and not is_instance_valid(_flakes):
		_flakes = Places11.Flakes.new()
		if BigDay.blizzard(g.place) > 0.0: _flakes.amount *= 3
		if amount < 0.6: _flakes.preprocess = 0.0 # it's only now begun, so there's nothing in the air yet, and working out where it'd all be stops the picture
		g.place.add_child(_flakes)
	elif is_instance_valid(_flakes) and (kind != "snow" or amount < 0.1): _flakes.queue_free()
	_sounds(out, raining)
	_lightning(dt, out)
	if out and g.norb and g.playing:
		_look -= dt
		if _look <= 0.0:
			_look = 0.4
			_dress(raining > 0.35)
		if kind == "nuggets" or not _falling.is_empty(): _nuggets(dt)
		if kind == "fog": _in_the_fog()


## A new place, or the same one again: which bits of it have a roof on, and nobody's holding anything yet.
func _moved() -> void:
	_where = g.place
	_look = 0.0
	for q: Dictionary in _falling:
		if is_instance_valid(q.n): q.n.queue_free()
	_falling.clear()
	_drop_shape()
	if not outside() or _where.snow: return
	if not _roofs.has(_where.key):
		_roofs[_where.key] = _where.open_air()
	RenderingServer.global_shader_parameter_set("snow_mask", _roofs[_where.key])


func _begin() -> void:
	_ate = 0
	_shape_said = 0
	var n := int(G.looked.get("wx_" + kind, 0))
	G.looked["wx_" + kind] = n + 1
	_bolt = 5.0
	if kind == "fog" and outside(): _make_shape(n)
	if force != "": return
	_say.call_deferred(SAID[kind], n)
	if int(G.cases.get("forecast", 0)) < 0 and outside():
		var f: Array = FORECAST[kind]
		g.ui.toast("WPUD weather, with Norb", "\"%s\"" % f[n % f.size()], UI.AMBER)


## It's snowing instead: no rain coming down through it, no puddles on top of it, and the umbrellas go away.
func _clear() -> void:
	kind = ""
	amount = 0.0
	_wet = 0.0
	_puddles = 0.0
	_drop_shape()
	if outside() and g.norb: _dress(false)


func _end() -> void:
	var was := kind
	kind = ""
	_drop_shape()
	if force != "": return
	if was == "nuggets" and _ate > 0:
		G.looked["manna"] = int(G.looked.get("manna", 0)) + _ate
		g.ui.toast("Caught: %d" % _ate, "Dropped: none. Regrets: none.", UI.AMBER)
	if OVER.has(was): _say(OVER[was], int(G.looked.get("wx_" + was, 1)) - 1)


## Out loud, if he's outside with nothing else on.
func _say(l: Array, n: int) -> void:
	if g.busy > 0 or g.norb == null or not outside() or g.place.inside >= 0 or g.robot: return
	g.bark(l[n % l.size()][1])


# ---------------------------------------------------------------- what's up there

func _sounds(out: bool, raining: float) -> void:
	if Sound.quiet: return
	var under: bool = g.place != null and (not out or g.place.inside >= 0)
	var loud := raining * (1.0 if kind == "storm" else 0.7) * (0.3 if under else 1.0) * Settings.sound
	if g.place and not out and g.place.key != "basement" or not g.playing: loud = 0.0
	if loud > 0.005:
		if not _noise.playing: _noise.play()
		_noise.volume_db = lerpf(_noise.volume_db, linear_to_db(loud * loud * 0.5), 0.08)
		_noise.pitch_scale = 0.62 if under else 1.0
	elif _noise.playing:
		_noise.stop()
		_noise.volume_db = -50.0


func _lightning(dt: float, out: bool) -> void:
	if _thunder > 0.0:
		_thunder -= dt
		if _thunder <= 0.0: Sound.play("thunder", -4.0 if out else -14.0, randf_range(0.85, 1.1))
	if _flash > 0.0:
		_flash = maxf(0.0, _flash - dt * 2.2)
		if out:
			g.stage.relight()
			g.stage.env.ambient_light_energy += _flash * _flash * 0.9 * (1.0 - 0.6 * g.stage.indoors)
	if kind != "storm" or amount < 0.7 or not g.playing or (not out and g.place.key != "basement"): return
	_bolt -= dt
	if _bolt <= 0.0:
		_bolt = randf_range(9.0, 24.0)
		_flash = 1.0
		_thunder = randf_range(0.5, 2.6)


# ---------------------------------------------------------------- what people do about it

func _dress(raining: bool) -> void:
	for who: String in g.place.folk:
		var p: Person = g.place.folk[who]
		if not is_instance_valid(p) or p == g.norb or p.look.has("goose") or p.look.has("sock") or p.look.has("cube") or who == "Some Kid": continue
		var up := p.get_node_or_null("brolly")
		var needs := raining and g.place.room_of(p.position) < 0 and p.pose in ["stand", "point", "hold", "cheer", "bored", "carry", "sit"]
		if needs and up == null: _umbrella(p)
		elif not needs and up != null: up.free()
	var bag: Node = g.norb._head.get_node_or_null("bag") if g.norb._head else null
	var bagged: bool = raining and g.place.inside < 0 and G.hero == "Norb" and g.norb.look.get("hat", "") not in NO_BAG
	if bagged and bag == null: _bag()
	elif not bagged and bag != null:
		bag.free()
		Sound.play("rustle", -14.0)


func _umbrella(p: Person) -> void:
	var h := absi(p.who.hash())
	var c: Color = [Color("a8322e"), Color("2e5a8a"), Color("3a7a4a"), Color("c8a030"), Color("6a4a8a"), Color("2a2a30"), Color("d87aa0")][h % 7]
	var m := Kit.Mesher.new()
	var up: bool = p.who != "Regular Steve" and not (kind == "storm" and h % 3 == 0) # the wind's had some of them
	m.bar(Vector3(0.3, 0.92, 0.2), Vector3(0.16, 2.12, 0.05), 0.014, Color("4a3a2a"))
	m.at(Vector3(0.16, 1.98, 0.05), Vector3(0, 0, 7))
	if up:
		m.cyl(Vector3.ZERO, 0.66, 0.36, 0.13, c, 15, 0, 8).cyl(Vector3(0, 0.13, 0), 0.36, 0.02, 0.1, c.lightened(0.12), 15, 0, 8)
	else:
		m.cyl(Vector3.ZERO, 0.04, 0.34, 0.12, c.darkened(0.15), 15, 0, 8).cyl(Vector3(0, 0.12, 0), 0.34, 0.62, 0.17, c, 15, 0, 8)
		if p.who == "Regular Steve": m.cyl(Vector3(0, 0.26, 0), 0.57, 0.57, 0.01, Color("8ac0e0"), 19, 0.1, 8)
	var n := Kit.show(m.at().done())
	n.name = "brolly"
	if p.pose == "sit": n.position.y = -0.35
	p.add_child(n)


static func film_() -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(0.86, 0.93, 1.0, 0.18)
	m.render_priority = 110 # after the outlines
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.shading_mode = BaseMaterial3D.SHADING_MODE_PER_VERTEX
	return m


## A bread bag, over the hat. It's see-through, so nobody takes it for a hat of its own, and there's a twist tie on top.
func _bag() -> void:
	var tall := 0.42 if g.norb.look.hat == "doublefedora" else 0.27
	var tilt := Vector3(-6, 0, 3)
	var film := Kit.Mesher.new()
	film.at(Vector3(0, 0.235, -0.01), tilt).cyl(Vector3.ZERO, 0.265, 0.25, 0.07, Color.WHITE, 0, 0, 14).cyl(Vector3(0, 0.07, 0), 0.25, 0.19, tall - 0.12, Color.WHITE, 0, 0, 14)
	film.cyl(Vector3(0, tall - 0.05, 0), 0.19, 0.035, 0.07, Color.WHITE, 0, 0, 14)
	var n := Kit.show(film.at().done())
	n.material_override = film_()
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	n.name = "bag"
	var knot := Kit.Mesher.new()
	knot.at(Vector3(0, 0.235, -0.01), tilt).cyl(Vector3(0, tall, 0), 0.045, 0.045, 0.045, Color("f0c030"), 0, 0, 8) # the tie
	knot.cyl(Vector3(0, tall + 0.045, 0), 0.03, 0.12, 0.1, Color("f2f5f8"), 15, 0, 7) # and the end of the bag, sticking up
	var k := Kit.show(knot.at().done())
	k.set_instance_shader_parameter("dry", 0.94)
	n.add_child(k)
	g.norb._head.add_child(n)
	if g.busy == 0 and not g.robot and not G.looked.has("wx_bag"): # it may have begun while he was indoors, where he'd nothing to say about it
		G.looked["wx_bag"] = 1
		g.bark("Bread bag's on. It's not a new hat. It's my hat, in a bag.")
	Sound.play("rustle", -14.0)



# ---------------------------------------------------------------- nuggets

func _nuggets(dt: float) -> void:
	_next -= dt * amount
	if kind == "nuggets" and _next <= 0.0 and _falling.size() < 60 and amount > 0.2:
		_next = 0.12
		var a := randf() * TAU
		var at := g.norb.position + Vector3(cos(a), 0, sin(a)) * sqrt(randf()) * 9.0
		if g.place.room_of(at) < 0:
			var m := Kit.Mesher.new()
			m.ball(Vector3.ZERO, Vector3(0.12, 0.075, 0.1), Color("d8963a"), 14, 0.12, 5, 7).ball(Vector3(0.05, 0.02, 0.02), Vector3(0.07, 0.06, 0.07), Color("e8aa48"), 14, 0.12, 4, 6)
			var n := Kit.show(m.done())
			g.place.add_child(n)
			n.position = Vector3(at.x, 10.0, at.z)
			n.visible = g.stage.indoors < 0.5
			_falling.append({"n": n, "t": 0.0})
	for i in range(_falling.size() - 1, -1, -1):
		var q: Dictionary = _falling[i]
		var n: Node3D = q.n
		n.visible = g.stage.indoors < 0.5 # they'd come down in front of the ceiling
		if n.position.y > 0.08:
			n.position.y = maxf(0.08, n.position.y - dt * 3.4)
			n.rotation += Vector3(3.0, 2.0, 1.0) * dt
		else:
			q.t += dt
		var d := Vector2(n.position.x - g.norb.position.x, n.position.z - g.norb.position.z).length()
		if d < 0.62 and n.position.y < 1.8 and g.busy == 0:
			_ate += 1
			Sound.play("munch", -8.0, randf_range(0.95, 1.15))
		elif q.t < 6.0:
			continue
		n.queue_free()
		_falling.remove_at(i)


# ---------------------------------------------------------------- something in the fog

func _make_shape(n: int) -> void:
	_shape_at = n % SHAPES.size()
	var what: String = SHAPES[_shape_at][0]
	for i in 20:
		var a := randf() * TAU
		var at := g.place.nearest_free(g.norb.position + Vector3(cos(a), 0, sin(a)) * 11.0)
		var far := at.distance_to(g.norb.position)
		if g.place.room_of(at) >= 0 or far < 8.0 or far > 14.0 or not g.place.clear(at, g.norb.position): continue
		_shape = Node3D.new()
		var p := Kit.prop(what, {})
		_shape.add_child(p)
		if what == "bin":
			var h := Kit.prop("fedora", {})
			h.position.y = 0.92
			_shape.add_child(h)
		g.place.add_child(_shape)
		_shape.position = at
		_shape.rotation.y = randf() * TAU
		return


func _in_the_fog() -> void:
	if _shape == null or not is_instance_valid(_shape) or g.busy > 0 or amount < 0.6: return
	var far := _shape.position.distance_to(g.norb.position)
	if _shape_said == 0 and far < 9.0:
		_shape_said = 1
		g.bark(SHAPES[_shape_at][1][0][1])
		Sound.play("creak", -12.0, 0.7)
	elif _shape_said == 1 and far < 2.6:
		_shape_said = 2
		g.bark(SHAPES[_shape_at][2][0][1])
		G.looked["wx_shape_%d" % _shape_at] = 1


func _drop_shape() -> void:
	if _shape and is_instance_valid(_shape): _shape.queue_free()
	_shape = null
