class_name Manners
extends RefCounted
## People notice. If somebody's standing right there while he goes through their things, or walks into their house, they say so.
## Nobody minds enough to do anything about it: they've known him a long time.

## [whose house it is, what they say about their drawers, what they say when he walks in]
const OWN := {
	"norb": ["Mom", ["That's MY drawer, sweetie.", "If you're looking for a clean sock, that's not where I hide them.", "You could just ASK, hon.", "Put it back how you found it. I'll know."], []],
	"ida": ["Mrs. Hendershot", ["I can see you, Norbert. I'm standing right HERE.", "That one's alphabetical. Mind the Ds.", "Third drawer sticks. Lift, and then pull.", "I'll be putting this in the book."],
		["Most people knock, Norbert.", "You let yourself in. {clock}. Noted.", "Feet, dear.", "The gnomes said you were coming."]],
	"steve": ["Regular Steve", ["THAT IS WHERE I KEEP MY HUMAN THINGS.", "PLEASE LOOK. IT IS ALL NORMAL.", "YOU ARE SEARCHING. I ALSO ENJOY THIS."], ["WELCOME TO MY REGULAR HOUSE.", "YOU MAY ADMIRE THE LAMPS."]],
	"cops": ["Sheriff Buckley", ["Son. That's police property. It's mostly crumbs, but it's police property.", "I'm going to look out of this window for a minute, Norbert.", "You need a warrant for that. I'd have to find the form."], []],
	"library": ["Ms. Quill", ["There's a system, Mr. Plunkett. You're standing in it.", "Put it back where it lives, please.", "Shh. You rummage very LOUDLY."], []],
	"circuit": ["Kiran", ["That's stock, man. ...Whatever. It's not GOOD stock.", "Dude. I'm right here.", "If you find the price gun, it's been missing since March."], []],
	"diner": ["Wanda", ["Sugar. That's my side of the counter.", "You break it, you're washing dishes, hon.", "If you're hungry, there's a MENU."], []],
	"gulp": ["Dot", ["I'm charging you for looking.", "Hands where I can see them, hon.", "That's a nickel. For the drawer."], []]}
## And what he says back, now and then.
const BACK := ["It's an INSPECTION.", "I was never here.", "Routine.", "I'm checking it for BUGS.", "I'm nearly done."]

static var _hush := 0.0 # seconds till anybody says anything else
static var _in := "" # whose house he was in a moment ago


static func on(g: Game) -> bool: return G.hero == "Norb" and G.special == "" and G.place == "pudding" and g.story.cases_open() and g.guards.is_empty()


## Whoever's house this is, if they're here, awake, and can see him.
static func owner_(g: Game, house: String) -> Person:
	if not OWN.has(house): return null
	var p: Person = g.place.folk.get(OWN[house][0])
	if p == null or p.pose in ["lie", "asleep"] or p.position.distance_to(g.norb.position) > 9.0 or not g.place.clear(p.position, g.norb.position): return null
	var r := g.place.room_of(p.position)
	return p if r >= 0 and g.place.rooms[r].house == house else null


## What they say this time. They go through the list in order, and then start again.
static func line(house: String, i: int) -> String:
	var l: Array = OWN[house][i]
	var k := "%s%d" % [house, i]
	var b := Extras.box("manners")
	var n := int(b.get(k, 0))
	b[k] = n + 1
	return l[n % l.size()]


static func searched(s: Story, _id: String) -> void:
	var g := s.g
	if not on(g): return
	var house: String = g.place.inside_house
	var p := owner_(g, house)
	if p == null or _hush > 0.0: return
	_hush = 20.0
	g.face(p, g.norb)
	g.bark(line(house, 1), p)
	if g.robot or randf() > 0.5: return
	g.get_tree().create_timer(2.4).timeout.connect(func() -> void: if g.norb and g.busy == 0 and g.place.key == "pudding": g.bark(BACK.pick_random()))


static func tick(g: Game, dt: float) -> void:
	_hush = maxf(0.0, _hush - dt)
	var house: String = g.place.inside_house if g.place.inside >= 0 else ""
	if house == _in: return
	if house == "" or not OWN.has(house) or OWN[house][2].is_empty():
		_in = house
		return
	if not on(g) or _hush > 0.0 or g.robot: return
	var p := owner_(g, house)
	if p == null: return # they haven't seen him yet
	_in = house
	if G.follow != "" and g.story.case_id() == "@" + p.who or g.story.goal_id() == "@" + p.who: return # they're expecting him
	_hush = 45.0
	g.face(p, g.norb)
	g.bark(line(house, 2), p)


static func robot(g: Game) -> void:
	g.set_hour(15.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	for house: String in OWN:
		var who: String = OWN[house][0]
		if not p.houses.has(house): push_error("ROBOT FAILED: there's no house called %s" % house)
		if not p.folk.has(who): push_error("ROBOT FAILED: there's no %s" % who)
	var w: Person = p.folk["Mrs. Hendershot"]
	w.position = Vector3(30.4, 0, 32.0)
	g.norb.position = p.nearest_free(Vector3(31.4, 0, 31.4))
	if owner_(g, "ida") != w: push_error("ROBOT FAILED: she's looking right at him, and she hasn't noticed")
	w.pose = "lie"
	if owner_(g, "ida") != null: push_error("ROBOT FAILED: she's asleep, and she's still noticed")
	w.pose = "stand"
	g.norb.position = p.nearest_free(Vector3(34.4, 0, 30.4)) # in the kitchen, round the corner
	if p.clear(w.position, g.norb.position) != (owner_(g, "ida") != null): push_error("ROBOT FAILED: she can see through a wall")
	for i in 5:
		if line("ida", 1) == "": push_error("ROBOT FAILED: she's got nothing to say")
	await g.go("pudding", "porch")
