class_name Looker
extends RefCounted
## Somebody who's watching him do it, and says what they think. A small game that has room for one calls say("good") and so on when
## something happens, and draws it. LINES: who, and what they say when. Somebody without lines of their own only looks.
const LINES := {
	"dishes": {"who": "Mom", "start": ["Biggest on the bottom, hon."], "good": ["Oh, that's lovely.", "You've got a GIFT, Norbert.", "I'd put that in the window."], "ok": ["That'll dry.", "Close enough, sweetie.", "It's got character."],
		"fall": ["That's all right, hon. They bounce."], "last": ["That's the one from upstairs. It likes to be asked."], "done": ["Ten! ...It's still humming. That's just manners."]},
	"scrub": {"who": "Mom", "start": ["You wash, hon. I'll dry."], "good": ["Look at that. I can see my curlers.", "Oh, that's lovely.", "You've got a GIFT, Norbert."], "last": ["That's the last one. Be nice to it."], "done": ["All dry! ...That one's humming. That's just manners."]},
	"tower": {"who": "Wanda", "start": ["Nobody's ever finished one, sugar."], "good": ["Look at that.", "You've got the hands for it, hon.", "Steady. STEADY."], "ok": ["It's leaning, sugar.", "That's holding on by the breading.", "I've seen worse. It fell."],
		"fall": ["I'll get the broom."], "last": ["That's the golden one. Don't you dare."], "done": ["I'm not even going to charge you."]},
	"lids": {"who": "Mom", "start": ["Two of each, hon. Every lid has a friend."], "good": ["There they are.", "Oh, they've MISSED each other.", "I'll write that down."], "ok": ["Not those two. They had a falling out.", "Try to remember where that was, hon.", "Nope! Lids are private people."],
		"goo": ["Don't mind that one. It likes to stretch its legs.", "Off it goes again.", "It only does that when it's happy."], "done": ["All twelve. I'll put it in the ledger."]},
	"fryer": {"who": "Wanda", "start": ["Tenders in the basket, sugar!"], "good": ["That's it, hon!", "Keep 'em coming!", "Look at you go."], "ok": ["That's a VEGETABLE, sugar.", "Who ordered broccoli? NOBODY. Not ever."], "last": ["Here comes the bus from Dayton!"], "gold": ["GOLDEN one! Get under it!"], "done": ["Order up."]},
	"cables": {"who": "Kiran", "start": ["It hissed at me, man."], "good": ["Whoa. How'd you do that?", "It LIKES you.", "Something just lit up. Was that you?"], "ok": ["Wrong one. It's laughing at us.", "That one was load bearing, man.", "I think you made it sad."], "done": ["You're a wizard. I'm telling everybody."]},
	"bleep": {"who": "Mom", "start": ["Are we on? Hello, everybody!"], "good": ["What was that noise, hon?", "There's something wrong with this line.", "Is that a truck backing up?"], "ok": ["Everybody LOVES that bit.", "Oh, he was so sweet.", "Wait till you hear the next part."], "done": ["Anyway! That's my boy."]},
	"bowl": {"who": "Regular Steve", "start": ["I WILL NOW BOWL A NORMAL SEVEN."], "good": ["THAT IS MORE THAN SEVEN. IS THAT ALLOWED.", "PLEASE STOP. I AM SWEATING CORRECTLY.", "THE PINS ARE AFRAID OF YOU."], "ok": ["A FINE NUMBER. IT IS NOT SEVEN.", "I ALSO DISLIKE THE PINS.", "THAT IS HOW MY UNCLE BOWLS. HE IS A HUMAN."], "done": ["GOOD GAME, FELLOW BOWLER."]}}

var who := ""
var lines := {}
var line := ""
var shown := 0.0 # how long it's been up
var mood := 0.0 # up, or down, for a moment
var _pic: Texture2D = null


## No key: nobody's there. else_: it's somebody other than usual.
func _init(key: String, else_ := "") -> void:
	lines = LINES.get(key, {})
	who = else_ if else_ != "" else lines.get("who", "")
	if who != lines.get("who", ""): lines = {} # those were somebody else's
	if Art.FACES.has(who): _pic = Art.pic("face-" + Art.FACES[who])
	say("start")


func say(what: String) -> void:
	mood = 1.0 if what in ["good", "done", "gold"] else -1.0 if what in ["ok", "fall"] else 0.4
	if not lines.has(what): return
	if what in ["good", "ok"] and shown < 1.6: return # let them finish
	line = Fresh.of(lines[what])
	shown = 0.0


func step(dt: float) -> void:
	shown += dt
	mood = move_toward(mood, 0.0, dt * 1.4)


## Their picture. It hops when it's going well, and sinks a bit when it isn't.
func face(on: Mini, r: Rect2) -> void:
	if who == "": return
	var up := absf(sin(mood * 9.0)) * 7.0 * mood if mood > 0.0 else -4.0 * mood
	r.position.y -= up if mood > 0.0 else -up
	on.draw_rect(r.grow(4), Color(0, 0, 0, 0.55))
	if _pic: on.draw_texture_rect(_pic, r, false)
	else: on.draw_rect(r, Color("3a3f4a"))
	on.draw_rect(r.grow(2), UI.GREEN if mood > 0.45 else Color("ff8a6a") if mood < -0.1 else UI.LINE, false, 3)


## What they said, on a piece of paper that's as tall as it has to be.
func words(on: Mini, at: Vector2, wide: float, most := 150.0) -> void:
	if line == "" or shown > 5.0: return
	var f := Kit.hand
	var px := 21
	while px > 14 and f.get_multiline_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, wide - 20, px).y > most - 14: px -= 1
	var size := f.get_multiline_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, wide - 20, px)
	on.draw_rect(Rect2(at, Vector2(minf(wide, size.x + 22), size.y + 14)), Color("f4ecd4"))
	on.draw_multiline_string(f, at + Vector2(10, 7 + f.get_ascent(px)), line, HORIZONTAL_ALIGNMENT_LEFT, wide - 20, px, -1, Color("2a2620"))


# ================================================================ what it's like out

## A game that's outdoors has the same snow lying about, and the same time of night, as it has when he steps out of it.
static var hold := false # for pictures: there is
## Somewhere from 0 to 1, across and down, for star number i. By multiplying they come out in rows.
static func speck(i: int) -> Vector2: return Vector2(absf(fmod(sin(i * 12.9898 + 4.1) * 43758.5453, 1.0)), absf(fmod(sin(i * 78.233 + 1.7) * 24634.6345, 1.0)))


static func white() -> bool: return hold or Game.me != null and Game.me.place != null and Seasons.white(Game.me.place)

static func dark() -> bool: return Game.me != null and Game.me.place != null and Game.me.place.sky and Hours.dark(Game.me.hour)

static func sky(c: Color) -> Color:
	if white(): c = c.lerp(Color("c6d0da"), 0.75)
	return c.lerp(Color("232c4a"), 0.8) if dark() else c

## Grass, or a road, or a roof. How much of it's under the snow.
static func ground(c: Color, under := 0.94) -> Color:
	if c.g > c.r and c.g > c.b: # grass goes to straw in the fall, as it does in shaders/world.gdshaderinc
		var straw := Seasons.straw(Game.me.place if Game.me != null else null)
		if straw > 0.0: c = c.lerp(Color(0.56, 0.50, 0.33) * ((c.r * 0.3 + c.g * 0.5 + c.b * 0.2) / 0.40), straw)
	if white(): c = c.lerp(Color("e6edf4"), under)
	return c.darkened(0.38) if dark() else c

## And a pond's cold, but it's open: there's always somebody rowing on it, or a duck. Any ice is along the shore (Scenery.ice).
static func water(c: Color) -> Color:
	if white(): c = c.lerp(Color("5f8296"), 0.45)
	return c.darkened(0.38) if dark() else c


# ================================================================ where it is

## Behind a game: Mom's kitchen, the diner, and so on. They're all on the dark side, so that what matters stands out.
static func room(on: Mini, r: Rect2, which: String) -> void:
	var key := "room_%s_%d_%d" % [which, r.size.x, r.size.y]
	if not on.has_meta(key): on.set_meta(key, _made(on, r.size, which))
	(on.get_meta(key) as Scenery).show(on, r.position)


static func _made(on: Mini, z: Vector2, which: String) -> Scenery:
	var low := z.y * 0.8 # where the floor begins
	var wide := z.x / 75.0 + 0.4
	var s := Scenery.new(on, z, low, {"dim": 0.42, "night": which == "moon", "sky": Color("0e1020")})
	on.set_meta("air", {"kitchen": "airhome", "diner": "airfood", "shop": "airshop", "plant": "airworks", "moon": ""}.get(which, "airroom"))
	match which:
		"kitchen":
			s.wall(Color("7e9a94"), 14, Color("4a5652")).ground(Color("8a7458"), 5)
			s.m.box(s.wall_at(z.x / 2.0, z.y * 0.2, 0.18), Vector3(wide, 0.08, 0.36), Color("8a6a4a"), 1)
			for i in int(z.x / 70.0): s.m.cyl(s.wall_at(50 + i * 70, z.y * 0.2, 0.18) + Vector3(0, 0.04, 0), 0.1, 0.11, [0.26, 0.34, 0.2][i % 3], [Color("b8604a"), Color("d8c8a0"), Color("5a8aa0"), Color("8a9a5a")][i % 4])
			for i in int(z.x / 92.0) + 1: s.prop("sink" if i == 6 else "counter", 34 + i * 92, low + 14, {"c": "8a6a4a"}, 0.0, 1.22)
		"diner":
			s.wall(Color("a4504a"), 8, Color("d8ccb8")).ground(Color("9a8a80"), 5)
			s.m.box(s.wall_at(z.x / 2.0, z.y * 0.5, 0.03), Vector3(wide, 0.14, 0.06), Color("d8ccb8"))
			for i in int(z.x / 210.0) + 1:
				s.panel(Rect2(60 + i * 210, z.y * 0.14, 120, z.y * 0.24), Color("c8c0b0"), 0, 0.05).panel(Rect2(66 + i * 210, z.y * 0.14 + 6, 108, z.y * 0.24 - 12), Color("2c3e54"), 0, 0.07, 0.3)
				s.m.soft(s.floor_at(120 + i * 210, low + 6) + Vector3(0, 0.62, 0), Vector3(1.9, 1.2, 0.34), 0.1, Color("b83a34"), 15)
		"studio":
			s.wall(Color("544a62"), 15, Color("2e2838")).ground(Color("5a4a48"), 4)
			for y in int(low / 60.0): for x in int(z.x / 60.0) + 1: # foam, against the echo
				if (x + y) % 2: s.m.soft(s.wall_at(30 + x * 60, 30 + y * 60, 0.06), Vector3(0.7, 0.74, 0.12), 0.05, Color("625674"))
		"shop":
			s.wall(Color("9a7a54"), 1, Color("5a4028")).ground(Color("6e5236"), 1)
			for y in 3:
				s.m.box(s.wall_at(z.x / 2.0, low * (0.3 + y * 0.26), 0.16), Vector3(wide, 0.06, 0.32), Color("6a4a2c"), 1)
				for i in int(z.x / 58.0):
					var at := s.wall_at(34 + i * 58, low * (0.3 + y * 0.26), 0.16) + Vector3(0, 0.03, 0)
					var c: Color = [Color("a8583c"), Color("c8a860"), Color("5a7a8a"), Color("6a8a5a"), Color("8a6a8a")][(i * 3 + y) % 5]
					if (i * 5 + y * 3) % 7 == 0: continue
					if (i + y) % 3: s.m.box(at + Vector3(0, 0.16, 0), Vector3(0.36, 0.32, 0.24), c)
					else: s.m.cyl(at, 0.13, 0.13, 0.34, c)
		"plant":
			s.wall(Color("66746a"), 10, Color("3a423c")).ground(Color("5e645e"), 13)
			for y: float in [0.16, 0.26]: s.m.bar(s.wall_at(-10, z.y * y, 0.16), s.wall_at(z.x + 10, z.y * y, 0.16), 0.09 if y < 0.2 else 0.055, Color("8a6a4a") if y < 0.2 else Color("7a8a90"))
			for i in 3: s.m.bar(s.wall_at(z.x * (0.2 + i * 0.3), z.y * 0.16, 0.16), s.wall_at(z.x * (0.2 + i * 0.3), low, 0.16), 0.07, Color("8a6a4a"))
			s.prop("boiler", z.x * 0.9, low + 10, {}, 0.0, 1.3)
		"moon":
			s.ground(Color("a4a8b4"), 12, 1.0)
			for i in 44: s.m.box(s.far_at(speck(i).x * z.x, speck(i).y * z.y * 0.62, 6.0), Vector3.ONE * (0.025 + i % 3 * 0.01), Color.WHITE, 0, 1.0)
			for i in 7:
				var q := s.floor_at(60 + i * 130, z.y * (0.84 + 0.05 * (i % 3)))
				s.m.cyl(q, 0.62, 0.5, 0.07, Color("b4b8c4"), 12, 0, 14).cyl(q + Vector3(0, 0.02, 0), 0.44, 0.44, 0.06, Color("6e727e"), 12, 0, 14)
	return s
