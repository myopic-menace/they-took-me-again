class_name Seasons
extends RefCounted
## The time of year, in every place with weather (Weather.PLACES). It only moves while he's free to walk about, and it takes YEAR
## seconds to go round, from late summer. The look is all in shaders/world.gdshaderinc: two numbers of four parts, set here for the
## whole game, so a town can be as big as it likes. A place with a snow of its own (p.snow) is left alone, and so is any other story.
##
## Extras.box("seasons"): "t" how long it's been, "did" {season: how far he's got with the thing in the yard}, "pick" {season: what
## he chose}, "next" when he can go on with it, "all" which he's finished, "told" which season he's remarked on, "said" {who: which season}

const YEAR := 24000.0 # a season's a hundred minutes
const START := 1.55 # nobody's save turns up in the snow
const NAMES_ := ["spring", "summer", "autumn", "winter"]
const KEEPS := ["seasons"]
const REST := 480.0 # before there's more to do in the yard
const YARD := Vector3(18.7, 0, 35.7)

## How much of each thing there is, by the time of year: [when, how much], in order, and round again.
const TURNED := [[0.0, 0.0], [2.05, 0.0], [2.65, 1.0], [3.9, 1.0], [3.95, 0.0]]
const FALLEN := [[0.0, 1.0], [0.08, 1.0], [0.55, 0.0], [2.5, 0.0], [3.05, 1.0]]
const FRESH := [[0.0, 0.0], [0.2, 0.0], [0.45, 1.0], [0.75, 1.0], [1.1, 0.0]]
const LITTER := [[0.0, 0.35], [0.3, 0.0], [2.3, 0.0], [2.85, 1.0], [3.3, 0.8]]
const STRAW := [[0.0, 0.6], [0.4, 0.0], [1.6, 0.0], [2.2, 0.35], [3.0, 0.7], [3.5, 0.8]]
const DAISIES := [[0.0, 0.0], [0.25, 0.0], [0.5, 1.0], [1.2, 0.6], [2.0, 0.0]]
const PETALS := [[0.0, 0.0], [0.2, 0.0], [0.5, 1.0], [2.35, 1.0], [2.75, 0.0]]
const SNOW := [[0.0, 0.3], [0.1, 0.0], [3.12, 0.0], [3.4, 0.9], [3.7, 0.9]]

## What he says when it's turned, one a year.
const SAID := {
	"spring": ["Everything's coming up. Nobody's asked it to.", "There's a flower. It wasn't there yesterday. I'd like to see its papers.", "The birds are back. I'll need to see where they've been."],
	"summer": ["It's warm. My coat and I are having a discussion.", "Summer. The sun's working late. On what?", "I've put the winter hat away. It's the same hat."],
	"autumn": ["The trees are changing color. They think nobody's noticed.", "A leaf just landed on me. It could have picked anybody.", "It's hat weather. It's officially HAT weather."],
	"winter": ["It's SNOWING on the town. It'll cover up everybody's tracks. Except mine. I'm making new ones.", "Everything's white. It's like the town's been corrected.", "Snow. It's very quiet, and it never explains itself. I like it."]}

## What people have got to say about it. Once each, each time it comes round.
const TALK := {
	"spring": {"Mom": [["Mom", "I opened a window, hon. The house said thank you."], ["Norb", "What did it SAY it with?"], ["Mom", "The curtains."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "The gnomes are out from under the frost, dear. All present."], ["Norb", "Did any of them move?"], ["Mrs. Hendershot", "One's facing the other way. He's allowed one."]],
		"Regular Steve": [["Regular Steve", "THE TREES HAVE PUT ON SMALL SHIRTS."], ["Norb", "They're leaves, Steve."], ["Regular Steve", "THEY SUIT THEM."]],
		"Gus": [["Gus", "Calves."], ["Norb", "How many?"], ["Gus", "Enough."]],
		"Wanda": [["Wanda", "It's rhubarb, sugar. That's how I know."], ["Norb", "How do you know it's rhubarb?"], ["Wanda", "It's spring."]],
		"Brad": [["Brad", "Pollen's not real, bro. *Sniff.* It's dust with a publicist."], ["Norb", "Your eyes are STREAMING."], ["Brad", "So am I. Thursdays at eight."]]},
	"summer": {"Mom": [["Mom", "You could take the coat off, sweetie."], ["Norb", "It's holding the robe up."], ["Mom", "Well, there's lemonade, either way."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "The sprinkler's on from six till seven, Norbert. You've been told."], ["Norb", "It turned and LOOKED at me."], ["Mrs. Hendershot", "It does that. It's a good sprinkler."]],
		"Regular Steve": [["Regular Steve", "I AM ENJOYING THE HEAT. I AM TURNING MYSELF OVER EVERY HOUR."], ["Norb", "That's for PANCAKES, Steve."], ["Regular Steve", "THE BOOK SAID \"GOLDEN\"."]],
		"Gus": [["Gus", "Dry."], ["Norb", "Is that bad?"], ["Gus", "Ask the corn."]],
		"Sheriff Buckley": [["Sheriff Buckley", "Hot one, son. I've let the cell door stand open, for the draft."], ["Norb", "What if you ARREST somebody?"], ["Sheriff Buckley", "Then he'll be nice and cool."]],
		"Kiran": [["Kiran", "The store's got air conditioning, man. We've never had so many customers. Nobody's bought anything."]]},
	"autumn": {"Mom": [["Mom", "I've got the good blanket down, hon. It's by the ladder."], ["Norb", "I'm not COLD, Mother."], ["Mom", "No, sweetie. It's for the chair. It looked chilly."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "Eleven thousand and four, Norbert."], ["Norb", "Leaves?"], ["Mrs. Hendershot", "So far. Don't talk to me. ...Eleven thousand and one."]],
		"Regular Steve": [["Regular Steve", "THE TREES ARE COMING APART. I HAVE BEEN PUTTING THEM BACK."], ["Norb", "With WHAT?"], ["Regular Steve", "TAPE."]],
		"Gus": [["Gus", "Nights are getting longer."], ["Norb", "Who's been STRETCHING them?"], ["Gus", "...Good question."]],
		"Wanda": [["Wanda", "I put pumpkin in everything this time of year, sugar."], ["Norb", "Everything?"], ["Wanda", "How's your water?"]],
		"Ms. Quill": [["Ms. Quill", "They used to press leaves in the encyclopedias, Mr. Plunkett. I've found an entire oak. It was under \"M\"."], ["Norb", "What's \"M\" for?"], ["Ms. Quill", "Misfiled."]]},
	"winter": {"Mom": [["Mom", "Have you got an undershirt on?"], ["Norb", "I've got an undershirt, a shirt, a robe, a coat and a plan."], ["Mom", "Two undershirts, then, hon. One for the plan."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "Your footprints go past my gate four times, dear."], ["Norb", "That could have been anybody."], ["Mrs. Hendershot", "In sandals, Norbert?"]],
		"Regular Steve": [["Regular Steve", "THE SKY IS FALLING, AND NOBODY IS RUNNING. I FIND THAT VERY BRAVE."], ["Norb", "It's snow. It's just water, with a shape."], ["Regular Steve", "SO AM I."]],
		"Gus": [["Gus", "Cows are in."], ["Norb", "In what?"], ["Gus", "The house."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I love snow, son. Anybody does anything, there's a line of prints right to his door."], ["Norb", "Has that ever worked?"], ["Sheriff Buckley", "Once. It was me. I'd gone home for lunch."]],
		"Brad": [["Brad", "Every snowflake's different? Who CHECKED, bro?"], ["Norb", "...That's actually a very good question."], ["Brad", "I know. I don't like it either."]]}}

## The thing in the front yard. It's something different every season, and it takes four goes. The first time he chooses, and it
## makes a difference to how it looks, and to how it comes out.
const THING := {
	"spring": {"name": "A patch of dirt", "verb": ["Plant something", "Water it", "Have a look at it", "See what's come up"], "wait": ["It's thinking. I don't like to CROWD it.", "It's dirt. It's good dirt. Give it time."],
		"todo": ["See to the garden. I've got one.", "The front yard. It's the bit with the string around it."],
		"ask": ["A chicken tender", "A nickel", "A seed, like a NORMAL person"],
		"hi": [["Mom", "Put something in, hon. Your father always did."], ["Norb", "What did HE put in?"], ["Mom", "A fence. It didn't take."]],
		"go": [[["Norb", "In you go. Think of the tree."]], [["Norb", "Five cents. If this works, I'm telling nobody."]], [["Norb", "It says \"MIXED\" on the package. Mixed what?"]]],
		"two": [["Norb", "Drink up. I've talked to it. It doesn't interrupt. It's mostly ear."]],
		"three": [["Norb", "There's a green bit! It's come UP! I did that! With DIRT!"], ["Mrs. Hendershot", "[Over the fence.] Eleven sixteen, Norbert. I've written it down."]],
		"end": [[["Norb", "It's a sunflower. It's round. It's golden. It's facing the deep fryer at the Comet."], ["Mom", "It takes after you, sweetie."]], [["Norb", "It's a dandelion. I blew on it, and the whole thing floated off."], ["Mom", "That's money for you, hon."]], [["Norb", "It's a flower. It's just a flower. It's orange."], ["Mom", "It's lovely."], ["Norb", "...It IS, isn't it. What's its game?"]]]},
	"summer": {"name": "A kiddie pool", "verb": ["Get in", "Get in", "Get in", "Get in"], "wait": ["I'm still pruney from last time.", "The water's getting its strength back."],
		"todo": ["Go in the pool. It's eleven inches deep.", "The front yard. It's got ducks on it."],
		"ask": ["Keep the coat ON", "Take one sandal off", "Hat first"],
		"hi": [["Mom", "It was yours when you were four, hon. I had it in the attic."], ["Norb", "I'm a grown MAN, Mother."], ["Mom", "It's got the ducks on it."], ["Norb", "...Which ducks?"]],
		"go": [[["Norb", "It's gone in at the pockets. I'm a reservoir."]], [["Norb", "One foot. It's a TEST foot. If it comes back, we'll talk."]], [["Norb", "It floats. The hat floats. I've always known it was a boat."]]],
		"two": [["Regular Steve", "HELLO NORB. IS THIS THE OCEAN."], ["Norb", "It's the DEEP end."], ["Regular Steve", "I HAVE READ ABOUT IT. I THOUGHT IT WOULD HAVE MORE WHALE."]],
		"three": [["Some Kid", "Can I put my boat in?"], ["Norb", "What's its business in these waters?"], ["Some Kid", "It's a boat."], ["Norb", "...Permission granted."]],
		"end": [[["Mom", "Scoot over, hon."], ["Norb", "You're getting in?"], ["Mom", "Just the feet. ...Oh, that's lovely. Your coat's keeping it warm."]], [["Mom", "Scoot over, hon."], ["Norb", "I'm up to BOTH sandals now."], ["Mom", "I can see that, sweetie. I'm very proud. Move your boat."]], [["Mom", "Scoot over, hon. ...Is that your hat?"], ["Norb", "It's on patrol."], ["Mom", "It's going around the other way from last year."]]]},
	"autumn": {"name": "A pile of leaves", "verb": ["Deal with the leaves", "Rake it up again", "There's something in there", "Jump in it"], "wait": ["It's a pile. I'm letting it settle.", "I've done my raking. There's a blister. I've named it."],
		"todo": ["See to the leaves. Before they organize.", "The front yard. It's the orange bit."],
		"ask": ["Rake them", "Count them", "Get IN them"],
		"hi": [["Mom", "You could do the leaves, hon. If you're not busy."], ["Norb", "I'm extremely busy."], ["Mom", "The rake's by the door."]],
		"go": [[["Norb", "In a heap. In ORDER of heap."]], [["Norb", "One. Two. Three. ...That one's a wrapper. One."]], [["Norb", "They can't see me. I can't see them. It's crunchy, and it's private. I'm never coming out."]]],
		"two": [["Norb", "Somebody's put them back. All over. While I was inside."], ["Mom", "It was the wind, sweetie."], ["Norb", "That's what the wind would want you to think."]],
		"three": [["Norb", "It's a glove. It's Mom's. It's got \"1994\" knitted in it."], ["Mom", "Oh! I wondered where he went."], ["Norb", "HE?"], ["Mom", "They come in pairs, hon. She's been in the drawer all this time."]],
		"end": [[["Mom", "Well, go on."], ["Norb", "I spent an AGE on that pile."], ["Mom", "I know, hon. That's what it's for."], ["Norb", "...GERONIMO!"]], [["Norb", "Four thousand, two hundred and six."], ["Mom", "Now jump in it, sweetie."], ["Norb", "That's not science."], ["Mom", "Go on."], ["Norb", "...GERONIMO!"]], [["Norb", "Move over, leaves. I'm coming home."], ["Mom", "Watch your glasses, hon!"], ["Norb", "...GERONIMO!"]]]},
	"winter": {"name": "A snowman", "verb": ["Build a snowman", "Give it a face", "There's another one", "Say hello to them"], "wait": ["He's setting. You can't rush a man.", "My fingers have resigned. I'll come back when they've cooled off. Warmed up."],
		"todo": ["See to the snowman. He's not finished.", "The front yard. He's the quiet one."],
		"ask": ["My second best hat", "A bucket", "Tinfoil. For safety"],
		"hi": [["Norb", "Two balls of snow. One of them's a head. It needs something on it."]],
		"go": [[["Norb", "It suits him. It suits him more than it suits me. I'm not going to look at him from the side."]], [["Norb", "A bucket. He looks like he's about to mop. He looks employed."]], [["Norb", "Now nobody can get into his head. It's solid. But still."]]],
		"two": [["Norb", "Two bottle caps, one carrot. He's looking RIGHT at me. ...I've turned him a bit."]],
		"three": [["Norb", "There's a second one. I didn't MAKE a second one. She's got curlers in."], ["Mom", "Has she? How about that."], ["Norb", "Mother, your gloves are wet."], ["Mom", "It's snowing, sweetie."]],
		"end": [[["Norb", "They're standing very close."], ["Mom", "It's cold out."], ["Norb", "She's fixed his hat."], ["Mom", "It was crooked, hon."]], [["Norb", "He's still got the bucket. She's got a tiny mop."], ["Mom", "It's so he won't feel silly."]], [["Norb", "They've BOTH got foil on."], ["Mom", "Well, he looked so sure about it, hon."]]]}}

const MEDALS := {"sn_year": ["All Four Of Them", "Spring, summer, fall and winter. I was OUTSIDE for all of it. Some of it was on purpose.", "Finish the thing in the front yard in every season."]}
const HATS := [["sn_wreath", "The Year Hat", "It's got a bit of each season in the band. The snow's cotton. I'm not a wizard.", "won"]]
const FACTS := ["Leaves don't turn orange. They were orange all along. The green goes, and there it is. It's the biggest cover-up in the woods.",
	["pudding", "The seasons aren't about how close the sun is. It's closest in January. It's all in the tilt. Everything's all in the tilt."],
	"One tree can drop two hundred thousand leaves. Nobody's ever charged it with anything.", "Snow isn't white. It's clear. It just won't let you see it that way.",
	["pudding", "A pond freezes from the top down. The fish are underneath the whole time, with a lid on them. They've got a ROOF, and they never paid for it."],
	"Tire tracks in the snow only tell you where the car was. That's still more than most people will tell you.",
	["@Mrs. Hendershot", "Crickets chirp faster when it's hot. You can count them and work out the temperature. She does."]]

static var hold := -1.0 # for tests and pictures: a time of year to stay at
static var _wait := 0.0
static var _air: Drift


static func box() -> Dictionary: return Extras.box("seasons")
static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]
static func num(k: String, of: String) -> int: return int(sub(k).get(of, 0))

## The time of year: 0 is when spring begins, 1 summer, 2 autumn, 3 winter, and it goes round at 4.
static func at() -> float: return hold if hold >= 0.0 else fposmod(START + float(box().get("t", 0.0)) / YEAR * 4.0, 4.0)
## Whether there's snow lying about.
static func white(p: Place) -> bool: return p.snow or here(p) and _of(SNOW, at()) >= 0.35
## How far the grass has gone to straw.
static func straw(p: Place) -> float: return _of(STRAW, at()) if hold >= 0.0 or p != null and here(p) else 0.0
## And whether there is out there, wherever he is himself.
static func snowed() -> bool: return _of(SNOW, at()) >= 0.35
## The sprinkler's off in the snow. She's got the snow blower out.
static func water(p: Place) -> void:
	if p.has_meta("water"): (p.get_meta("water") as Node3D).visible = not white(p)
static func now() -> String: return NAMES_[int(at()) % 4]
static func cold() -> bool: return at() > 3.1 or at() < 0.08
## When the sun comes up and goes down. The longest day's when the summer begins, and it's an ordinary one when the game does.
static func day() -> Array:
	var high := cos((at() - 1.0) / 4.0 * TAU)
	if hold < 0.0: high *= minf(1.0, float(box().get("t", 0.0)) / YEAR * 10.0)
	return [6.0 - 0.5 * high, 19.5 + high] if high > 0.0 else [6.0 - high, 19.5 + 1.5 * high]


static func _of(l: Array, t: float) -> float:
	for i in l.size():
		var a: Array = l[i]
		var b: Array = l[i + 1] if i + 1 < l.size() else [4.0, l[0][1]]
		if t <= float(b[0]): return lerpf(a[1], b[1], clampf((t - float(a[0])) / maxf(0.001, float(b[0]) - float(a[0])), 0.0, 1.0))
	return l[0][1]


## Whether there's a time of year here at all.
static func here(p: Place) -> bool:
	return p != null and p.sky and p.key in Weather.PLACES and not p.snow and G.special == "" and G.hero == "Norb" and Dreams.on == ""


## Every time he walks into a place, and now and then after that.
static func show(p: Place) -> void:
	var rs := RenderingServer
	if p != null: water(p)
	if not here(p):
		rs.global_shader_parameter_set("leaves", Vector4.ZERO)
		rs.global_shader_parameter_set("turf", Vector4(0, 0, 1, 0))
		rs.global_shader_parameter_set("snow", 1.0 if p != null and p.snow else 0.0)
		return
	var t := at()
	rs.global_shader_parameter_set("leaves", Vector4(_of(TURNED, t), _of(FALLEN, t), _of(FRESH, t), _of(LITTER, t)))
	rs.global_shader_parameter_set("turf", Vector4(_of(STRAW, t), _of(DAISIES, t), _of(PETALS, t), _glare()))
	rs.global_shader_parameter_set("snow", 1.0 + BigDay.deep(p) if BigDay.deep(p) > 0.0 else _of(SNOW, t))


## How hard the sun is on the snow, 0 to 1: in the middle of the day it has to be painted darker, or it's all one white.
static func _glare() -> float:
	var s := Game.me.stage if Game.me else null
	return smoothstep(0.35, 1.3, s.sun.light_energy) if s and s.sun and s.sun.visible else 0.0


static func tick(g: Game, dt: float) -> void:
	if not here(g.place): return
	if hold < 0.0: box()["t"] = float(box().get("t", 0.0)) + dt
	_wait -= dt
	if _wait > 0.0: return
	_wait = 0.5
	show(g.place)
	_blow(g)
	_again()
	if g.place.key == "pudding" and (str(g.place.get_meta("sn", now())) != now() or open() and enough() and not g.place.things.has("sn_yard")) and g.norb.position.distance_to(YARD) > 16.0: people(g.place) # not while he's looking
	if g.robot or g.busy > 0 or g.place.inside >= 0 or not g.story.cases_open(): return
	var turn := int((START + float(box().get("t", 0.0)) / YEAR * 4.0))
	if not box().has("told"): box()["told"] = turn
	if int(box().told) == turn or fmod(at(), 1.0) < 0.25: return # it's not all that different yet
	box()["told"] = turn
	@warning_ignore("integer_division")
	g.bark(SAID[now()][(turn / 4) % 3])


static func hello(s: Story, who: String) -> bool:
	var l: Dictionary = TALK[now()]
	if Extras.wants("@" + who) or not here(s.g.place) or not l.has(who) or fmod(at(), 1.0) < 0.25 or not s.cases_open() or not box().has("told"): return false
	var k := now() + str(int((START + float(box().get("t", 0.0)) / YEAR * 4.0) / 4.0))
	if str(sub("said").get(who, "")) == k: return false
	sub("said")[who] = k
	await Workshop.say(s, l[who])
	return true


# ================================================================ the thing in the yard

static func open() -> bool: return G.did("files")
static func rested() -> bool: return float(box().get("t", 0.0)) >= float(box().get("next", 0.0))
static func done(k: String) -> bool: return k in box().get("all", [])
static func medal(_id: String) -> bool: return (box().get("all", []) as Array).size() >= 4
static func left() -> Array: return [["Seasons in the front yard", (box().get("all", []) as Array).size(), 4, "There's something in Mom's front yard. It's different every season, and it takes a few visits.", "Have a look at Mom's front yard."]] if open() else []


## Whether there's anything to make it out of yet.
static func enough() -> bool: return not (now() == "winter" and _of(SNOW, at()) < 0.35 or now() == "spring" and at() < 0.12 or now() == "autumn" and _of(LITTER, at()) < 0.2)


static func people(p: Place) -> void:
	if p.key != "pudding" or not here(p): return
	p.remove("sn_yard")
	p.set_meta("sn", now())
	if not open(): return
	if not enough(): return
	var n := p.put("sn_yard", YARD.x, YARD.z, 0, {"of": now(), "n": num("did", now()), "pick": num("pick", now())}, Places.u("sn_yard", THING[now()].name, "", {"reach": 1.7}))
	n.set_meta("season", now())


static func verb(id: String) -> String:
	if id != "sn_yard": return ""
	var n := num("did", now())
	return THING[now()].verb[n] if n < 4 and rested() else "Look at it"


static func use(s: Story, id: String) -> bool:
	if id != "sn_yard": return false
	var g := s.g
	var k := now()
	var n := num("did", k)
	var q: Dictionary = THING[k]
	if n >= 4 or not rested() or not s.cases_open() or str(g.place.get_meta("sn", k)) != k:
		g.bark("That's done till next year. I come and look at it. It's allowed." if n >= 4 else q.wait[int(G.seconds) % 2])
		return true
	match n:
		0:
			await g.talk(q.hi)
			var i := clampi(await g.ask(q.ask), 0, 2)
			sub("pick")[k] = i
			await g.talk(q.go[i])
		1: await g.talk(q.two)
		2: await g.talk(q.three)
		3:
			if k == "autumn": Sound.play("rustle")
			await g.talk(q.end[num("pick", k)])
	sub("did")[k] = n + 1
	box()["goes"] = int(box().get("goes", 0)) + 1 # this one only goes up
	box()["next"] = float(box().get("t", 0.0)) + REST
	G.nerve = minf(1.0, G.nerve + 0.3)
	if n == 3:
		var all: Array = box().get("all", [])
		if k not in all: all.append(k)
		box()["all"] = all
		G.points += 1
		g.ui.toast("Finished", "Good Boy Points: %d. She saw it from the window." % G.points, UI.GREEN)
		if all.size() >= 4: await s._new_hat("sn_wreath")
	people(g.place)
	Medals.give(g)
	Today.look(g)
	G.save()
	return true


## Next time round there's a new one.
static func _again() -> void:
	for k: String in NAMES_:
		if k != now() and num("did", k) > 0 and int(at() - NAMES_.find(k) + 4.0) % 4 == 2: sub("did").erase(k)


static func todo() -> Dictionary:
	var q: Dictionary = THING[now()]
	return {"id": "sn", "kind": "home", "words": q.todo[0], "at": q.todo[1], "n": int(box().get("goes", 0)), "can": open() and rested() and num("did", now()) < 4 and at() - int(at()) > 0.5 and at() - int(at()) < 0.9,
		"to": ["pudding", "sn_yard"], "name": "the front yard",
		"mom": [[["Norb", "I did some GARDENING, Mother. In the wide sense."], ["Mom", "I saw, hon. I waved."]], [["Norb", "I was in the front yard. On purpose."], ["Mom", "I told your aunt."]]]}


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "sn_wreath": return false
	Props.build("fedora", m, {"c": "5a5038"})
	for i in 16:
		var a := i / 16.0 * TAU
		@warning_ignore("integer_division")
		var c := Color(["e8a8c0", "6a9a3a", "d8842a", "f4f6fa"][i / 4])
		m.ball(Vector3(cos(a) * 0.155, y + 0.06, sin(a) * 0.17), Vector3(0.036, 0.03, 0.036), c, 0, 0, 4, 6)
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "sn_yard": return false
	var n := int(o.get("n", 0))
	var pick := int(o.get("pick", 0))
	var rng := RandomNumberGenerator.new()
	rng.seed = 4
	match str(o.get("of", "spring")):
		"spring":
			m.size = Vector3(0, 0, 0)
			m.box(Vector3(0, 0.04, 0), Vector3(1.5, 0.08, 1.0), Color("5a4230"), 12)
			for x: float in [-0.8, 0.8]:
				for z: float in [-0.55, 0.55]: m.bar(Vector3(x, 0, z), Vector3(x, 0.34, z), 0.02, Color("b89a68"))
				m.bar(Vector3(x, 0.28, -0.55), Vector3(x, 0.28, 0.55), 0.008, Color("e8e0c8"))
			for z: float in [-0.55, 0.55]: m.bar(Vector3(-0.8, 0.28, z), Vector3(0.8, 0.28, z), 0.008, Color("e8e0c8"))
			if n >= 1: m.box(Vector3(0.45, 0.24, 0.3), Vector3(0.22, 0.16, 0.02), Color("f0e8d0")).bar(Vector3(0.45, 0.05, 0.29), Vector3(0.45, 0.2, 0.29), 0.012, Color("b89a68"))
			if n == 2 or n == 3: m.bar(Vector3(0, 0.08, 0), Vector3(0.02, 0.1 + 0.12 * (n - 1), 0), 0.016, Color("6a9a3a")).ball(Vector3(0.06, 0.12 + 0.12 * (n - 1), 0), Vector3(0.07, 0.02, 0.04), Color("7aaa44"), 0, 0, 4, 6).ball(Vector3(-0.05, 0.1 + 0.12 * (n - 1), 0), Vector3(0.06, 0.02, 0.04), Color("6a9a3a"), 0, 0, 4, 6)
			if n >= 4:
				var tall: float = [1.35, 0.5, 0.62][pick]
				m.bar(Vector3(0, 0.05, 0), Vector3(0.03, tall, 0), 0.025, Color("5a8a34")).ball(Vector3(0.14, tall * 0.5, 0), Vector3(0.15, 0.025, 0.08), Color("6a9a3a"), 0, 0, 4, 6).ball(Vector3(-0.12, tall * 0.36, 0), Vector3(0.14, 0.025, 0.08), Color("6a9a3a"), 0, 0, 4, 6)
				if pick == 1: m.ball(Vector3(0.03, tall + 0.06, 0), Vector3(0.1, 0.1, 0.1), Color("f4f2ea"), 0, 0, 5, 8)
				else:
					for i in 10: m.ball(Vector3(0.03 + cos(i * 0.628) * [0.2, 0, 0.1][pick], tall + sin(i * 0.628) * [0.2, 0, 0.1][pick], 0.05), Vector3(0.07, 0.07, 0.025) * (1.0 if pick == 0 else 0.7), Color("f0b830" if pick == 0 else "f08030"), 0, 0.05, 4, 6)
					m.ball(Vector3(0.03, tall, 0.07), Vector3(0.13, 0.13, 0.05) * (1.0 if pick == 0 else 0.45), Color("6a4526"), 0, 0, 5, 8)
		"summer":
			m.size = Vector3(0, 0, 0)
			for i in 20:
				var a := i / 20.0 * TAU
				var b := (i + 1) / 20.0 * TAU
				for r in 2: m.bar(Vector3(cos(a), 0.1 + r * 0.15, sin(a)) * Vector3(0.95, 1, 0.95), Vector3(cos(b), 0.1 + r * 0.15, sin(b)) * Vector3(0.95, 1, 0.95), 0.1, Color(["4aa0c8", "f0d060"][r]))
			m.cyl(Vector3(0, 0.02, 0), 0.92, 0.92, 0.2, Color("7ac0d8"), 19, 0, 18)
			m.ball(Vector3(0.4, 0.27, -0.2), Vector3(0.11, 0.08, 0.08), Color("f0c830"), 0, 0, 5, 8).ball(Vector3(0.48, 0.38, -0.2), Vector3(0.055, 0.055, 0.055), Color("f0c830"), 0, 0, 5, 8).ball(Vector3(0.54, 0.37, -0.2), Vector3(0.035, 0.015, 0.025), Color("e07a2a"), 0, 0, 4, 6)
			if n >= 3: m.box(Vector3(-0.35, 0.26, 0.3), Vector3(0.3, 0.07, 0.14), Color("c84a3a")).bar(Vector3(-0.35, 0.28, 0.3), Vector3(-0.35, 0.6, 0.3), 0.01, Color("b89a68")).tri(Vector3(-0.34, 0.33, 0.3), Vector3(-0.16, 0.36, 0.3), Vector3(-0.34, 0.58, 0.3), Vector3.BACK, Vector3.BACK, Vector3.BACK, Color("f4f0e4"), Vector2.ZERO, Vector2.RIGHT, Vector2.DOWN, Vector2.ZERO)
			if n >= 1 and pick == 2: m.at(Vector3(-0.1, 0.24, -0.45)).cyl(Vector3.ZERO, 0.2, 0.2, 0.02, Color("2a2a30")).cyl(Vector3(0, 0.02, 0), 0.12, 0.1, 0.12, Color("2a2a30")).at()
		"autumn":
			m.size = Vector3(0, 0, 0)
			var big := 0.55 if n == 0 else 0.85 if n == 1 else 0.6 if n == 4 else 1.0
			for i in 90:
				var a := rng.randf() * TAU
				var r := sqrt(rng.randf()) * (1.15 if n in [0, 4] else 0.85)
				var y := maxf(0.02, (1.0 - r) * 0.6 * big * (0.5 if n in [0, 4] else 1.0))
				m.at(Vector3(cos(a) * r, y, sin(a) * r), Vector3(rng.randf_range(-35, 35), rng.randf() * 360.0, rng.randf_range(-35, 35))).box(Vector3.ZERO, Vector3(0.2, 0.025, 0.15), Color(["d89a30", "c8662a", "a83c2a", "8a6a34", "e0b048"][i % 5]))
			m.at().ball(Vector3(0, 0, 0), Vector3(0.8, 0.5 * big * (0.5 if n in [0, 4] else 1.0), 0.8), Color("a8622a"), 6, 0, 5, 10)
			if n >= 1: m.bar(Vector3(1.0, 0.03, 0.5), Vector3(0.85, 1.25, 0.0), 0.02, Color("b08a50")).bar(Vector3(0.8, 0.04, 0.55), Vector3(1.2, 0.04, 0.45), 0.02, Color("6a7074"))
			if n == 2: m.box(Vector3(0.2, 0.56, 0.2), Vector3(0.1, 0.12, 0.05), Color("b84a6a"))
		"winter":
			var w := Color("e8eef8")
			m.size = Vector3(0.7, 1.2, 0.6)
			m.ball(Vector3(0, 0.36, 0), Vector3(0.45, 0.4, 0.45), w).ball(Vector3(0, 0.95, 0), Vector3(0.33, 0.31, 0.33), w)
			if n >= 1:
				m.ball(Vector3(0, 1.42, 0), Vector3(0.24, 0.23, 0.24), w)
				_top(m, Vector3(0, 1.6, 0), pick)
			if n >= 2:
				_face(m, Vector3(0, 1.42, 0))
				for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.28, 1.0, 0), Vector3(x * 0.7, 1.22, 0.1), 0.02, Color("4a3828"))
			if n >= 3: # she's a little shorter
				m.size = Vector3(1.6, 1.2, 0.6)
				var h := Vector3(1.05, 0, -0.1)
				m.ball(h + Vector3(0, 0.32, 0), Vector3(0.42, 0.36, 0.42), w).ball(h + Vector3(0, 0.84, 0), Vector3(0.31, 0.28, 0.31), w).ball(h + Vector3(0, 1.26, 0), Vector3(0.22, 0.21, 0.22), w)
				_face(m, h + Vector3(0, 1.26, 0))
				for i in 7: m.ball(h + Vector3(cos(i * 0.9) * 0.15, 1.44 + (i % 2) * 0.05, sin(i * 0.9) * 0.15), Vector3(0.07, 0.055, 0.055), Color("d87a9a"), 0, 0, 4, 6)
				if n >= 4 and pick == 1: m.bar(h + Vector3(0.4, 0.1, 0.25), h + Vector3(0.36, 0.9, 0.2), 0.015, Color("b08a50")).ball(h + Vector3(0.4, 0.08, 0.25), Vector3(0.1, 0.07, 0.1), Color("e8e0d0"), 15, 0, 4, 6)
				elif n >= 4 and pick == 2: m.ball(h + Vector3(0, 1.47, 0), Vector3(0.19, 0.12, 0.19), Color("c4ccd4"), 10, 0, 5, 8)
	return true


static func _face(m: Kit.Mesher, p: Vector3) -> void:
	for x: float in [-0.08, 0.08]: m.ball(p + Vector3(x, 0.05, 0.21), Vector3(0.03, 0.03, 0.02), Color("26262c"), 0, 0, 4, 6)
	m.bar(p + Vector3(0, -0.01, 0.2), p + Vector3(0.02, -0.03, 0.42), 0.035, Color("f08a2a"), 0, 0, 6, 0.004)
	for i in 5: m.ball(p + Vector3(-0.08 + i * 0.04, -0.09 - sin(i / 4.0 * PI) * 0.025, 0.2), Vector3(0.014, 0.014, 0.014), Color("26262c"), 0, 0, 3, 5)


static func _top(m: Kit.Mesher, p: Vector3, pick: int) -> void:
	match pick:
		0: m.cyl(p, 0.3, 0.3, 0.025, Color("4a3a30")).cyl(p + Vector3(0, 0.02, 0), 0.19, 0.15, 0.18, Color("4a3a30")).cyl(p + Vector3(0, 0.03, 0), 0.195, 0.19, 0.04, Color("a83a3a"))
		1: m.cyl(p + Vector3(0, -0.03, 0), 0.23, 0.17, 0.27, Color("8a98a4"))
		2: m.cyl(p + Vector3(0, -0.06, 0), 0.23, 0.03, 0.27, Color("c4ccd4"), 10, 0, 7)


# ================================================================ what's in the air

static func _blow(g: Game) -> void:
	var t := at()
	var dark := g.hour >= 20.3 or g.hour < 2.0
	var want := "leaves" if t > 2.35 and t < 3.05 else "petals" if t > 0.5 and t < 0.85 else "flies" if t > 0.9 and t < 2.1 and dark else ""
	if g.weather and g.weather.kind != "": want = ""
	if is_instance_valid(_air) and _air.what == want and _air.get_parent() == g.place: return
	if is_instance_valid(_air): _air.queue_free()
	_air = null
	if want == "": return
	_air = Drift.new(want)
	g.place.add_child(_air)


## A leaf or two, a few petals, or the fireflies. Never many.
class Drift extends CPUParticles3D:
	var what := ""

	func _init(kind := "leaves") -> void:
		what = kind
		amount = {"leaves": 22, "petals": 26, "flies": 14}[kind]
		lifetime = {"leaves": 7.0, "petals": 8.0, "flies": 5.0}[kind]
		preprocess = lifetime
		local_coords = false
		emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
		emission_box_extents = Vector3(14, 0.5, 14) if kind != "flies" else Vector3(12, 0.5, 12)
		direction = Vector3(0.7, -1, 0.3) if kind != "flies" else Vector3(0, 1, 0)
		spread = 24.0 if kind != "flies" else 180.0
		gravity = Vector3.ZERO
		initial_velocity_min = 0.7 if kind != "flies" else 0.08
		initial_velocity_max = 1.2 if kind != "flies" else 0.35
		angle_min = 0.0
		angle_max = 360.0
		angular_velocity_min = -120.0 if kind != "flies" else 0.0
		angular_velocity_max = 120.0 if kind != "flies" else 0.0
		scale_amount_min = 0.7
		scale_amount_max = 1.2
		var tones := Gradient.new()
		tones.colors = PackedColorArray({"leaves": [Color("d89a30"), Color("c8662a"), Color("9a3c2a")], "petals": [Color("f4c8d8"), Color("fbf0ee"), Color("f0b0c8")], "flies": [Color("e8f07a"), Color("d8f060"), Color("f0e888")]}[kind])
		tones.offsets = PackedFloat32Array([0.0, 0.5, 1.0])
		color_initial_ramp = tones
		var fade := Gradient.new() # in and out, so that nothing pops
		fade.offsets = PackedFloat32Array([0.0, 0.12, 0.88, 1.0])
		fade.colors = PackedColorArray([Color(1, 1, 1, 0), Color.WHITE, Color.WHITE, Color(1, 1, 1, 0)])
		color_ramp = fade
		var q := QuadMesh.new()
		q.size = Vector2(0.15, 0.1) if kind == "leaves" else Vector2(0.075, 0.075)
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
		m.vertex_color_use_as_albedo = true
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.render_priority = 110
		q.material = m
		mesh = q
		cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

	func _process(_dt: float) -> void:
		var g := Game.me
		if g == null or g.stage == null: return
		var to := g.stage.focus + (Vector3(-3.0, 6.5, -1.2) if what != "flies" else Vector3(0, 1.0, 0))
		var far := to.distance_to(global_position) > 14.0
		global_position = to
		if far: restart()
		visible = (get_parent() as Place).inside_house == ""


# ================================================================ the test

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED the seasons: " + w)
	var s := g.story
	await g.go("pudding", "porch", 45.0, true)
	g.ui.fade(0.0, 0.0)
	if now() != "summer": bad.call("it starts in the " + now())
	for l: Array in [TURNED, FALLEN, FRESH, LITTER, STRAW, DAISIES, PETALS, SNOW]:
		for i in 400:
			var a := _of(l, i * 0.01)
			if a < 0.0 or a > 1.0: bad.call("too much of something at %.2f" % (i * 0.01))
	if _of(SNOW, 1.5) > 0.0 or _of(FALLEN, 1.5) > 0.0 or _of(SNOW, 3.5) < 0.8: bad.call("the snow's in the wrong place")
	for q in 4:
		var k: String = NAMES_[(q + 1) % 4]
		box()["t"] = fposmod((q + 1) % 4 + 0.55 - START, 4.0) * YEAR / 4.0 + YEAR
		if now() != k: bad.call("%s, not %s" % [now(), k])
		people(g.place)
		if not g.place.things.has("sn_yard"): bad.call("nothing in the yard in " + k)
		g.weather._process(0.1)
		if g.weather.due() in ["rain", "storm"] and k == "winter": bad.call("rain in the winter")
		var said := false
		for who: String in TALK[k]: if g.place.folk.has(who): said = await hello(s, who) or said
		for i in 4:
			box()["t"] = float(box().t) + REST + 1.0
			if not todo().can: bad.call("it's not for the list in " + k)
			if Extras.verb("sn_yard") != THING[k].verb[i]: bad.call("the button says " + Extras.verb("sn_yard"))
			await s.use("sn_yard")
			if num("did", k) != i + 1: bad.call("%s, time %d didn't count" % [k, i + 1])
			await s.use("sn_yard")
			if num("did", k) != i + 1: bad.call("twice at once")
		if not done(k): bad.call(k + " isn't finished")
	if not medal("sn_year") or "sn_wreath" not in G.owned: bad.call("nothing for a whole year")
	_again()
	g.place.snow = true
	show(g.place)
	if here(g.place): bad.call("it's got a season on a day with its own snow")
	g.place.snow = false
	hold = -1.0
