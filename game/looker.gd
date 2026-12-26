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
static func white() -> bool: return hold or Game.me != null and Game.me.place != null and Seasons.white(Game.me.place)

static func dark() -> bool: return Game.me != null and Game.me.place != null and Game.me.place.sky and Hours.dark(Game.me.hour)

static func sky(c: Color) -> Color:
	if white(): c = c.lerp(Color("c6d0da"), 0.75)
	return c.lerp(Color("232c4a"), 0.8) if dark() else c

## Grass, or a road, or a roof. How much of it's under the snow.
static func ground(c: Color, under := 0.94) -> Color:
	if white(): c = c.lerp(Color("e6edf4"), under)
	return c.darkened(0.38) if dark() else c

## And a pond's frozen.
static func water(c: Color) -> Color: return ground(c, 0.62)


# ================================================================ where it is

## Behind a game: Mom's kitchen, the diner, and so on. They're all on the dark side, so that what matters stands out.
static func room(on: Mini, r: Rect2, which: String) -> void:
	var a := r.position
	match which:
		"kitchen":
			on.draw_rect(r, Color("3c4a48"))
			for y in int(r.size.y / 42.0) + 1: for x in int(r.size.x / 42.0) + 1:
				var q := Rect2(a + Vector2(x * 42, y * 42), Vector2(39, 39)).intersection(r)
				on.draw_rect(q, Color("435350") if (x + y) % 5 else Color("4b5c52"))
		"diner":
			on.draw_rect(r, Color("40211f"))
			for x in int(r.size.x / 56.0) + 1: on.draw_rect(Rect2(a + Vector2(x * 56, 0), Vector2(28, r.size.y)).intersection(r), Color("4a2725"))
			on.draw_rect(Rect2(a + Vector2(0, r.size.y * 0.72), Vector2(r.size.x, 8)), Color("8a7a68"))
		"studio":
			on.draw_rect(r, Color("2a2430"))
			for i in int(r.size.x / 29.0): on.draw_rect(Rect2(a + Vector2(4 + i * 29, 0), Vector2(12, r.size.y)), Color("302a38"))
		"shop":
			on.draw_rect(r, Color("4a3826"))
			for y in 5: on.draw_line(a + Vector2(0, r.size.y / 5.0 * y), a + Vector2(r.size.x, r.size.y / 5.0 * y), Color("3e2e1e"), 3)
		"plant":
			on.draw_rect(r, Color("2a302c"))
			for x in 5: for y in 3:
				var q := Rect2(a + Vector2(x * r.size.x / 5.0, y * r.size.y / 3.0), Vector2(r.size.x / 5.0, r.size.y / 3.0))
				on.draw_rect(q.grow(-2), Color("313834"))
				for c: Vector2 in [Vector2(10, 10), Vector2(q.size.x - 10, 10), Vector2(10, q.size.y - 10), q.size - Vector2(10, 10)]: on.draw_circle(q.position + c, 3, Color("4a524c"))
		"moon":
			on.draw_rect(r, Color("0e1020"))
			for i in 44: on.draw_circle(a + Vector2(fmod(i * 197.0, r.size.x), fmod(i * 83.0, r.size.y * 0.62)), 1.2 + i % 3 * 0.5, Color(1, 1, 1, 0.55))
			on.draw_rect(Rect2(a + Vector2(0, r.size.y * 0.72), Vector2(r.size.x, r.size.y * 0.28)), Color("5a5c66"))
			for i in 6: Net.Pic._oval(on, a + Vector2(60 + i * 146, r.size.y * (0.8 + 0.05 * (i % 3))), Vector2(34, 7), Color("4a4c56"))
