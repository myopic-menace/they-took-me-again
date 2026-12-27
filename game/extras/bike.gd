class_name Bike
extends RefCounted
## His bicycle, from when he was nine. A small case finds it and puts it back together (the end's in docs/spoilers/bike-SPOILERS.md),
## and from then on it's parked wherever he left it. It only goes where he could walk, and never indoors, or in anything
## with a clock on it or somebody after him, so nothing in the game is any easier or harder for having it.
## Kept in Extras.box("bike"): built, place, x, z, turn (where it's parked), home (somebody's brought it back, and he hasn't
## noticed yet), m (how far he's ridden), c (its color), own {what he's bought for it}.
## The lines in other files: game.gd (_move, use, _reach, _lecture, _process and the buttons), person.gd (the "ride" pose),
## trouble.gd (nothing starts while he's on it), atlas.gd (it's on the map), pace.gd (when the case turns up).

const KEEPS := ["bike"]
const CASE := "bi_job"
const THING := "bi_bike"
const RIDES := ["pudding", "farm", "up_town", "bk_woods"] # where it can go. They join on to each other: it can't go on the bus
const TOP := 7.6 # metres a second. He walks at 2.5, and runs at 4
const FAST := 9.4 # stood up on the pedals, for as long as his breath lasts
const WHEEL := 0.27
## Where things are. A place can have a spot of the same name, and then it's there instead.
const SPOTS := {"bi_hedge": Vector3(24.5, 0, 32.6), "bi_wheel": Vector3(74.6, 0, 36.2), "bi_chain": Vector3(90.0, 0, 62.4), "bi_seat": Vector3(38.6, 0, 46.2), "bi_home": Vector3(13.6, 0, 36.6)}
const PAINT := [["red", "Factory red", "d23a2e"], ["blue", "Undercover blue", "2f6ac8"], ["green", "Vleem green", "5ab04a"], ["yellow", "Honey mustard", "e0a830"], ["purple", "Classified purple", "7a4ab0"], ["black", "Night black", "2a2a30"]]
const BITS := [["bi_stream", "Streamers", 8, "They come out of the handlebars. They're for measuring wind."], ["bi_horn", "A big horn", 14, "It says honk. The bell only ever said \"ding\". It wasn't being heard."],
	["bi_cards", "Cards for the spokes", 6, "It makes a noise like a motorcycle. A very SMALL motorcycle."], ["bi_lamp", "A headlight", 18, "So I can see them. And they can see that I've seen them."]]
const MEDALS := {"bi_far": ["Three Miles, Sitting Down", "It's the most exercise I've ever had on a chair.", "Ride the bicycle three miles."]}
const FACTS := ["A bicycle stays up by itself, as long as it's moving. Nobody's completely sure why. I've asked it.", "The first bicycle didn't have any pedals. It was just a man, RUNNING, with extra steps.",
	"A bicycle's the only thing on the road that runs on lunch.",
	"If you look at a pothole, you ride into it. So I look at everything EXCEPT the potholes.", "A doorway's three feet wide. A person's half that. Nobody will say who the other half is for.", ["pudding", "A hedge grows about a foot a year. You can't hear it. I've sat there."]]
const CASES := [
	{"id": CASE, "from": 2, "sticker": "locked", "tell": 3, "post": ["BICYCLE FOUND IN HEDGE", "Hedge will not be charged", "A bicycle reported stolen twenty five years ago has turned up next to the place it was left. \"We never stopped looking,\" said the Sheriff, who was then asked when he had started. The file has been closed. It was in crayon."],
		"title": "The Bicycle Job", "lead": "Somebody took my bicycle, twenty five years ago. The Sheriff's finally got to it. I was next in the pile.",
		"stops": [
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff's got to the bottom of his drawer. There's a file with my name on it, in crayon.", "got": "I left it by a hedge, and went in for a popsicle. When I came out, it was gone.", "talk": [
				["Sheriff Buckley", "Norbert. I've got to the bottom of my drawer."], ["Norb", "What was down there?"], ["Sheriff Buckley", "You were. \"STOLEN: ONE BICYCLE.\" It's in crayon. You drew me a suspect."],
				["Norb", "The FACT FINDER. Banana seat. A flag on the back. A crate, for evidence. I was nine, Dale."], ["Sheriff Buckley", "Says you left it by the hedge at home, and went in for a popsicle."],
				["Norb", "Cherry. And when I came out, it was gone. That was twenty five YEARS ago."], ["Sheriff Buckley", "Well. I've been busy, son."], ["Norb", "And what did you find, when you looked in the hedge?"], ["Sheriff Buckley", "In it?"], ["Norb", "..."], ["Sheriff Buckley", "..."]]},
			{"at": "bi_hedge", "place": "pudding", "hint": "The hedge at home. It's had twenty five years to think about what it's done.", "got": "It's IN the hedge. No wheel, no chain, no seat. And a note, for the thief.", "talk": [
				["Norb", "That's a handlebar."], ["Norb", "That's MY handlebar."], ["Norb", "It's been in here the whole time. The hedge just grew around it. Like a hug."], ["Norb", "Somebody's had the front wheel off. And the chain. And the seat."],
				["Norb", "There's a sandwich bag, tied to the frame. With a note in it."], ["Norb", "\"DEAR THIEF. HA HA. YOU CAN'T RIDE IT NOW. THE WHEEL IS HELPING SOME BEANS.\""], ["Norb", "He's TAUNTING me. In crayon. What sort of a maniac uses crayon?"]]},
			{"at": "bi_wheel", "place": "pudding", "hint": "\"THE WHEEL IS HELPING SOME BEANS.\" Somebody's growing beans up a wheel. I know of one bean patch. It's out west on Gravy Boulevard, across from the elementary school.", "got": "The wheel was helping some beans. Who hides a thing, and leaves directions?", "talk": [
				["Norb", "Beans. And they're growing up a bicycle wheel."], ["Norb", "Excuse me, beans. ...They let go. They were very nice about it."], ["Norb", "There's another bag. \"WRONG AGAIN, THIEF. THE CHAIN IS GUARDING A GATE.\""],
				["Norb", "Who hides something, and then leaves directions?"], ["Norb", "...I would. But I'm thorough."]]},
			{"at": "bi_chain", "place": "pudding", "hint": "\"THE CHAIN IS GUARDING A GATE.\" It'll be the best guarded gate in town. There's one by the little park, where Custard Street meets Whisk Lane. I've never seen it open.", "got": "He dots his I's. They're capitals. Nobody dots a capital. Nobody but me.", "talk": [
				["Norb", "One gate. No fence. Just a park, on both sides of it. And it's chained shut."], ["Norb", "Twenty five years, and nobody's got through it. They've all gone around."], ["Norb", "Bag number three. \"THE SEAT IS UNDER A SMALL MAN. HE SAID IT WAS FINE.\""],
				["Norb", "And he dots his I's. They're capitals. Nobody dots a capital."], ["Norb", "...I do."], ["Norb", "So he's been STUDYING me."]]},
			{"at": "bi_seat", "place": "pudding", "hint": "\"UNDER A SMALL MAN.\" He'll be very small. And very comfortable. The smallest man I know of sits on Custard Street, by the big spoon. Near Spoon Lane.", "got": "\"YOU ARE VERY SMART. NOW PUT IT BACK.\" That's a very supportive THIEF.", "talk": [
				["Norb", "Excuse me, sir. You're on my seat."], ["Norb", "He's not budging. He's a professional."], ["Norb", "I've given him a brick instead. He's higher up. He can see more crime."],
				["Norb", "The last bag. \"IF YOU FOUND THIS, YOU ARE VERY SMART. NOW PUT IT BACK.\""], ["Norb", "I AM very smart."], ["Norb", "...Why would a thief want me to put it back?"]]},
			{"at": "bi_hedge", "place": "pudding", "mini": "bike:fix", "hint": "One wheel, one chain, one seat. And there's a bicycle in the hedge, waiting.", "got": "It wasn't broken. It was taken apart, carefully. By somebody who liked it.", "talk": [
				["Norb", "Come on out. It's all right. It's only me."], ["Norb", "One wheel. One chain. One seat. And half a stick of butter, for the squeaks."]], "then": [
				["Norb", "There's one screw left over. There's ALWAYS one left over. It's a spare. It came with a bike."], ["Norb", "The FACT FINDER rides again."], ["Norb", "It's smaller than I remember. ...EVERYTHING was bigger, then."], ["Norb", "Now. Who took it?"]]},
		],
		"at": "@Mom", "place": "pudding", "hint": "Mom was home that day. Mom sees everything. She just doesn't say.", "talk": [
			["Norb", "Mother. The bicycle. I've got a suspect."], ["Mom", "You FOUND it! Oh, honey."], ["Norb", "Somebody took it apart, and hid it in a hedge, and left notes."], ["Mom", "Mm hm. And who do you think that was, hon?"]],
		"q": ["A raccoon", "ME", "The gnomes"], "right": 1,
		"wrong": ["With a sandwich bag, sweetie? He'd have eaten the sandwich.", "", "Oh, they were home all day, hon. They don't get out."],
		"after": [["Mom", "You'd read a book about bicycle thieves. So you hid it, where NOBODY could find it."], ["Norb", "And then I had a popsicle."], ["Mom", "And then you had a popsicle. And you came back out, and you screamed."],
			["Norb", "You knew? For twenty five years?"], ["Mom", "You made me sign something, sweetie."], ["Norb", "...That's good. That's what I'd have done."]],
		"truth": "I built the perfect defense against bicycle thieves. It's never been beaten. It beat ME, and I only turned my back for one popsicle.", "end": "Mom's still got what she signed. Clause four: \"IF I FORGET, DON'T TELL ME. IT MEANS IT'S WORKING.\" What ELSE have I hidden?"},
]
const BONK := ["It came out of nowhere.", "I meant to do that. I was testing the front.", "That's been there since 1974. It's never been in my WAY before.", "The brakes work. They're just very polite.", "Nobody saw that. ...The gnomes saw that.", "I've stopped. It wasn't my idea, but I've stopped.", "The bell didn't even get a chance.", "It's fine. It was already bent. It was bent the OTHER way.", "I looked at it, and I thought, 'Don't hit that.' And it heard me."]
const WHOA := ["On your LEFT, citizen!", "Coming THROUGH! It's official!", "Ding! I'm saying it AND ringing it!", "Pardon me! Momentum!", "Watch the coat! It STEERS!", "I can stop! I just can't stop HERE!", "Good day! Can't wave! Need both hands!"]
const EEK := ["Norbert! There are SIDEWALKS!", "Is that a flag?", "Oh! ...Oh, he's got a bicycle.", "Slow down! ...Is that butter?", "I'm walking here. Well. I was.", "He's got WHEELS now. Tell the others."]
const SKID := ["It's not skidding. It's drifting.", "Wet leaves. Nature's bananas."]
## What he says to whatever was going on in the street, when he'd rather go for a ride. By what it was (trouble.gd).
const LET_GO := {"goose": "Keep it, goose. I've got WHEELS now.", "roll": "It can roll. I'm going to roll, too.", "paper": "The wind can have the paper. It's read it by now.", "chicks": "The chickens know where they live.",
	"duchess": "She'll come home. I'll keep an ear out for panting.", "power": "The lights will come back. They always want to know who's watching.", "cow": "The cow's in no hurry. She's got four STOMACHS to get through.",
	"row": "They can finish the argument without me. I'd have WON it.", "tourist": "He'll find it. It's a town. It's all around him.", "parade": "I don't join parades. I overtake them. On the other street.", "balloon": "Goodbye, balloon. Say hello to them."}
const HOP := ["I'm not leaving it. I'm PARKING it.", "Stay.", "Kickstand. Down. PERFECT.", "Guard the street.", "We both need a minute.", "I've got my land legs back. I never liked them.", "There. If anybody asks, it's mine. ASK me."]
const BACK := ["That's the bicycle. I left that on the other side of town. There's a note. \"Found this, hon. Love, Mom.\"", "It's back. It's got a sticker on it. \"PROPERTY OF BARB'S SON.\""]

static var on := false
static var speed := 0.0
static var head := 0.0 # which way it's pointing
static var pushed := Vector2.ZERO # the robot's thumb
static var node: Node3D
static var _lead := Vector3.ZERO
static var _bump := 0.0 # till anybody says anything about it again
static var _held := 0.0 # how long something's been in the way
static var _by: Array = [] # see _around
static var _side := 0.0 # which side he's going round something on
static var _carry := "" # the place he was riding in, when he set off down the road to another
static var _carry_t := 0.0
static var _resume := false
static var _chip := false
static var _saved := 0.0
static var _hops := 0
static var _wet := 0.0
static var _laid: Array = []


static func box() -> Dictionary: return Extras.box("bike")
static func own() -> Dictionary:
	if not box().get("own") is Dictionary: box()["own"] = {}
	return box()["own"]
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
static func medal(id: String) -> bool: return id == "bi_far" and float(box().get("m", 0.0)) >= 4828.0


## How many of the stops he's done. All of them, once it's closed.
static func done() -> int:
	var n := int(G.cases.get(CASE, 0))
	return 99 if n < 0 else n


static func built() -> bool:
	if done() >= 6: box()["built"] = true
	return bool(box().get("built", false))


static func paint() -> Color:
	for q: Array in PAINT: if q[0] == box().get("c", "red"): return Color(q[2])
	return Color(PAINT[0][2])


static func _o() -> Dictionary:
	var o := {"c": paint().to_html(false)}
	for q: Array in BITS: if own().has(q[0]): o[q[0]] = true
	for k: String in Gearbox.SLOTS: if Gearbox.has(k): o[k] = Gearbox.on(k)
	if o.has("gb_lamp"): o.erase("bi_lamp") # they took the little one in part payment
	if o.has("gb_basket") and Parcels.carried() != "": o["load"] = Parcels.carried()
	return o


# ================================================================ where it is

static func _spot(p: Place, id: String) -> Vector3:
	if p.spots.has(id): return p.spots[id]
	return SPOTS[id]


## Everything of ours that's in this place, the way it is by now.
static func _lay(p: Place) -> void:
	var n := done()
	_laid = [p, n]
	if p.key != "pudding": return
	var look := {
		"bi_hedge": ["A hedge", "There's something shiny in there. It's probably more hedge."] if n < 6 and not built() else ["A hole in a hedge", "There's a hole in it, the shape of a bicycle. A bird's moved in. He's got a front door."],
		"bi_wheel": ["Beans", "Beans. They're climbing something. They've got ambitions."] if n < 3 else ["Beans", "They've got a coat hanger now. It's one of my GOOD ones. We're even."],
		"bi_chain": ["A gate", "It's chained shut. There's no fence. It's the THOUGHT that's locked."] if n < 4 else ["A gate", "It's wide open. Anybody could walk in. Or out. Whichever this side is."],
		"bi_seat": ["A gnome, sitting down", "He's got a very good seat. He doesn't want to talk about it."] if n < 5 else ["A gnome on a brick", "He's gone up in the world. By one brick."]}
	var gone := {"bi_hedge": n >= 6 or built(), "bi_wheel": n >= 3, "bi_chain": n >= 4, "bi_seat": n >= 5}
	for id: String in look:
		if p.things.has(id) and p.things[id].get("gone") == gone[id]: continue
		p.remove(id)
		var at := _spot(p, id)
		p.put(id, at.x, at.z, 90 if id == "bi_hedge" else 0, {"gone": true} if gone[id] else {}, u(id, look[id][0], look[id][1], {"free": true, "reach": 1.7}))
		p.things[id]["gone"] = gone[id]


static func _home(p: Place) -> Vector3:
	return p.nearest_free(_spot(p, "bi_home"))


static func people(p: Place) -> void:
	if G.hero != "Norb" or G.special != "" or Dreams.on != "":
		p.remove(THING)
		return
	_lay(p)
	if not built(): return
	var b := box()
	if on and (not is_instance_valid(node) or Game.me == null or node.get_parent() != Game.me.norb or Game.me.norb.get_parent() != p): _forget() # he's been put down somewhere else
	if not b.has("place"): b.merge({"place": "pudding", "home": false})
	if _carry != "" and p.key != _carry and p.key in RIDES and Game.me and Game.me.norb: # he rode here
		_carry = ""
		_resume = true
		_put_at(p, Game.me.norb.position, Game.me.norb.rotation.y)
	elif p.key == "basement" and not on: # he's gone in without it. Somebody always brings it back
		var there := _spot(Game.me.places["pudding"], "bi_home") if Game.me and Game.me.places.has("pudding") else Vector3(SPOTS.bi_home)
		if b.place != "pudding" or b.has("x") and Vector2(float(b.x) - there.x, float(b.z) - there.z).length() > 30.0:
			b.merge({"place": "pudding", "home": true}, true)
			b.erase("x")
	elif b.place not in RIDES:
		b["place"] = "pudding"
		b.erase("x")
	if not on: _show(p)


## Puts it where it's parked, if that's here.
static func _show(p: Place) -> void:
	p.remove(THING)
	var b := box()
	if b.get("place", "") != p.key: return
	var at := Vector3(float(b.x), 0, float(b.z)) if b.has("x") else _home(p)
	if at.x < 0.5 or at.z < 0.5 or at.x > p.w - 0.5 or at.z > p.d - 0.5 or p.room_of(at) >= 0 or p.hits(at, 0.2): # the town's not the way it was
		at = p.nearest_free(at)
		if p.room_of(at) >= 0: at = _home(p)
	b["x"] = at.x
	b["z"] = at.z
	var n := p.put(THING, at.x, at.z, rad_to_deg(float(b.get("turn", 0.6))), _o(), u(THING, "My bicycle", "", {"free": true, "reach": 1.35}))
	if Gearbox.on("gb_lamp") == "lantern": Gearbox.light(n, true)


static func _put_at(p: Place, at: Vector3, turn: float) -> void:
	box().merge({"place": p.key, "x": at.x, "z": at.z, "turn": turn}, true)


## For the map (atlas.gd): what's written where he left it.
static func notes(which: String) -> Array:
	var b := box()
	if on or not bool(b.get("built", false)) or b.get("place", "") != which or not b.has("x"): return []
	return [[float(b.x), float(b.z), "MY BIKE"]]


# ================================================================ on and off

## Why not, if he can't be on it just now. Nothing with a clock on it, or with anybody after him, was made for wheels.
static func why(g: Game) -> String:
	if G.hero != "Norb" or G.special != "" or g.place == null or g.norb == null: return "Not now."
	if g.place.key not in RIDES or g.place.room_of(g.norb.position) >= 0: return "Not indoors. It's got OPINIONS about carpet."
	if not g.guards.is_empty(): return "It squeaks. This is a job for socks."
	if Chase.on() and not Chase.bike(): return "They went over a hedge. This one's for feet."
	if Wind.scared(g) and not Chase.bike() or ["slow", "no_cases", "aside", "grounded"].any(func(k: String) -> bool: return g.story.now.has(k)): return "Not now. Some things you do on foot."
	return ""


static func get_on(g: Game) -> void:
	var p := g.place
	if on or not p.things.has(THING): return
	var n: Node3D = p.things[THING].node
	var at := Vector3(n.position.x, 0, n.position.z)
	head = n.rotation.y
	p.remove(THING)
	on = true
	speed = 0.0
	_held = 0.0
	_bump = 1.5
	_lead = Vector3.ZERO
	_side = 0.0
	g.near = ""
	g.route = PackedVector3Array()
	g.norb.sneaking = false
	if not p.hits(at, 0.24): g.norb.position = at
	g.norb.turn(head, true)
	g.norb.pose = "ride"
	node = make(_o())
	Gearbox.light(node)
	g.norb.add_child(node)
	box()["home"] = false
	if Cats._at == p and Cats.here.has("chip") and is_instance_valid(Cats.here.chip.node) and (Cats.here.chip.node as Node3D).position.distance_to(at) < 3.2: _hop_in(g)
	Sound.play("clunk", -14.0, 1.4)
	if not box().has("told"):
		box()["told"] = true
		g.ui.toast("The Fact Finder", "Hold %s to go faster. %s: the bell. %s: get off." % [Controls.key("run"), Controls.key("lecture"), Controls.key("use")], UI.AMBER)


## Whether there's anybody in the crate.
static func carries() -> bool: return on and _chip


static func _hop_in(g: Game) -> void:
	g.place.remove("cats_chip")
	Cats.here.erase("chip")
	var c := Kit.prop("cats_cat", {"who": "chip", "pose": "sit"})
	node.add_child(c)
	c.position = Vector3(0, 0.6, -0.68)
	if not _chip: g.bark(Fresh.of(["Chip's in the crate. She's got a better VIEW than me.", "She fell over, into the crate. I'm calling that a yes.", "Somebody's got to watch behind us. She's watching a leaf.", "She's in the crate. She's leaning into the corners.", "Chip's got the wind in her ears. I've got it in my coat.", "She barked at a mailbox. I rang the bell. We're a unit."]))
	_chip = true


## Off it, wherever that is, and it's left standing just beside him. `back` is where to leave it, if he's walked in somewhere.
static func get_off(g: Game, back: Variant = null) -> void:
	if not on: return
	var n := g.norb
	var p := g.place
	var at: Vector3 = back if back is Vector3 else n.position
	_forget()
	if n == null or p == null or not is_instance_valid(n): return
	if n.pose == "ride": n.pose = "stand"
	n.rotation.z = 0.0
	n.position.y = 0.0
	n.speed = 0.0
	g._going = Vector3.ZERO
	at.y = 0.0
	var side := Vector3(cos(head), 0, -sin(head))
	var way := Vector3(sin(head), 0, cos(head))
	var best := at
	for q: Vector3 in [side * 0.82, -side * 0.82, side * 0.6, -side * 0.6, -way * 0.95, -way * 1.5, way * 0.95, Vector3.ZERO]:
		var to := at + q
		if not p.hits(to, 0.26) and p.room_of(to) < 0 and p.clear(at, to):
			best = to
			break
	_put_at(p, best, head)
	_show(p)
	if _chip:
		_chip = false
		if not Cats.here.has("chip") and Cats._at == p:
			Cats.add(p, "chip", p.nearest_free(best - way * 0.6))
			Cats.here.chip.merge({"mode": "roll", "t": 2.6}, true)
			Cats.pose(Cats.here.chip, "lie")
	Sound.play("tick", -8.0, 0.8)


static func _forget() -> void:
	on = false
	speed = 0.0
	_air = 0.0
	_kick = 0.0
	if is_instance_valid(node): node.queue_free()
	node = null


## He's going to do something with his hands. If it's a road out of here, it comes too.
static func leave(g: Game) -> void:
	if not on: return
	_carry = g.place.key
	_carry_t = 0.0
	get_off(g)


## Every frame, whatever else is going on.
static func watch(g: Game, dt: float) -> void:
	if not on:
		Gearbox.shine(g, dt) # the lantern stays lit
		if g.tied(): return
		if _resume:
			_resume = false
			if why(g) == "" and g.place.things.has(THING) and (g.place.things[THING].at as Vector3).distance_to(g.norb.position) < 2.5: get_on(g)
		elif _carry != "":
			_carry_t += dt
			if _carry_t > 0.5: _carry = ""
		return
	if not is_instance_valid(node) or node.get_parent() != g.norb:
		_forget()
		return
	if g.tied():
		speed = 0.0
		if not (g.ui.over.get_child_count() > 0 and g.ui.over.get_child(-1) is Mini and Game.is_page(g.ui.over.get_child(-1))): get_off(g) # he can look at a map without getting down
		return
	if why(g) != "":
		get_off(g)
		return
	if g.norb.pose != "ride": g.norb.pose = "ride"
	Gearbox.shine(g, dt)
	_saved -= dt
	if _saved <= 0.0: # it could be saved at any moment, and he won't be on it when it's loaded
		_saved = 0.5
		if g.place.room_of(g.norb.position) < 0: _put_at(g.place, g.norb.position, head)
		if Cats._at == g.place and Cats.here.has("chip") and _chip: # they all move on every few minutes, but she's busy
			g.place.remove("cats_chip")
			Cats.here.erase("chip")


## A button, while he's on it. True if that's all it was for.
static func pressed(g: Game, e: InputEvent) -> bool:
	if not on: return false
	if e.is_action_pressed("g_use") and speed > 3.0 and Gearbox.jumps():
		jump(g)
		return true
	if e.is_action_pressed("g_sneak") or e.is_action_pressed("g_use") and (g.near == "" or speed > 3.0):
		get_off(g)
		_hops += 1
		if _hops % 7 == 1: g.bark(Fresh.of(HOP))
		return true
	if e.is_action_pressed("g_photo"): get_off(g)
	return false


static func ring(g: Game) -> void:
	Chase.shout(g, false)
	var horn := own().has("bi_horn")
	Sound.play("horn" if horn else "bell", -6.0, 1.25 if horn else 1.5)
	if _bump <= 0.0:
		_bump = 4.0
		g.bark(Fresh.of(["HONK. That's the law.", "It's got range. I felt that in my hat."] if horn else ["Ding. DING. That's official.", "Ding! Bicycle business.", "That's one ring for \"hello\". Two's for \"I've got PROOF\"."]))


# ================================================================ riding

static func look(dt: float) -> Vector3:
	_lead = _lead.lerp(Vector3(sin(head), 0, cos(head)) * speed * 0.42, 1.0 - exp(-dt * 2.6))
	return _lead


static func _fwd(h: float) -> Vector3: return Vector3(sin(h), 0, cos(h))


## Whether there's room for all of it there, pointing that way.
static func _room(p: Place, at: Vector3, h: float) -> bool:
	return not p.hits(at, 0.3) and not p.hits(at + _fwd(h) * 0.6, 0.12)


## Which way to point it, for where he's pushing. If there's a lamp post or a parked car coming up, he leans a bit to the
## side it's quicker to go by on, and keeps to that side till he's past. A wall's a wall.
static func _steer(p: Place, at: Vector3, to: float) -> float:
	var see := 0.6 + speed * 0.32
	if _way_clear(p, at, to, see):
		_side = 0.0
		return to
	for a: float in [0.14, 0.28, 0.44, 0.62]:
		for s: float in [_side] if _side != 0.0 else [1.0, -1.0]:
			if _way_clear(p, at, to + a * s, see):
				_side = s
				return to + a * s
	_side = 0.0
	return to


static func _way_clear(p: Place, at: Vector3, h: float, far: float) -> bool:
	var n := ceili(far / 0.4)
	for i in n:
		var q := at + _fwd(h) * far * (i + 1) / n
		if p.hits(q, 0.32): return false
		for o: Array in _by:
			var a: Vector3 = o[0] - q
			if a.length_squared() < o[1] * o[1] and a.length_squared() < (o[0] - at).length_squared(): return false # nearer to it than he is now
	return true


## Whoever's close by, and the cars: [where, how far off to stay], and a car's three of those in a row.
static func _around(g: Game) -> void:
	_by.clear()
	var me := g.norb.position
	var all: Array = g.place.folk.values()
	for c: Dictionary in g.life.crew: if c.get("p") not in all: all.append(c.get("p"))
	for q: Variant in all:
		if is_instance_valid(q) and q is Person and q != g.norb and q.visible and q.position.distance_squared_to(me) < 25.0: _by.append([q.position * Vector3(1, 0, 1), 1.0])
	for c: Dictionary in g.life.cars:
		var m: Variant = c.get("n")
		if not is_instance_valid(m) or (m as Node3D).position.distance_squared_to(me) > 60.0: continue
		var at: Vector3 = (m as Node3D).position * Vector3(1, 0, 1)
		for k: float in [-1.4, 0.0, 1.4]: _by.append([at + (m as Node3D).basis.z * k, 1.45])


# ---------------------------------------------------------------- the jump, with the springs (gearbox.gd)

const AIR := 0.6 # seconds
const HIGH := 0.62 # metres, at the top of it
const LOW := 0.72 # it'll go over anything that's no taller than this: a hydrant, a crate, a flower bed. Not a wall, a fence or a hedge
static var _air := 0.0
static var _over := false # there's something under him, and room to land
static var _kick := 0.0 # the stick shift's
static var _rest := 0.0

static func jump(g: Game) -> void:
	if _air > 0.0: return
	_air = AIR
	_over = _clears(g.place, g.norb.position, head, speed * AIR)
	Sound.play("whoosh", -10.0, 1.3)


## Whether what's in the way is all low, with somewhere on the other side that he could've walked to. It's a quicker way around things, and never a way in.
static func _clears(p: Place, from: Vector3, h: float, far: float) -> bool:
	var to := from + _fwd(h) * far
	if not _room(p, to, h) or p.room_of(to) >= 0: return false
	var n := ceili(far / 0.2)
	for i in n: if not _low(p, from + _fwd(h) * far * (i + 1) / n): return false
	return not p.path(from, to).is_empty()


## Nothing there that's too tall to go over.
static func _low(p: Place, at: Vector3) -> bool:
	if not p.hits(at, 0.3): return true
	var found := false
	for j in range(floori(at.z - 0.3), floori(at.z + 0.3) + 1):
		for i in range(floori(at.x - 0.3), floori(at.x + 0.3) + 1):
			for b: Array in p.blocks.get(Vector2i(i, j), []):
				var q: Rect2 = b[0]
				if Vector2(clampf(at.x, q.position.x, q.end.x), clampf(at.z, q.position.y, q.end.y)).distance_to(Vector2(at.x, at.z)) >= 0.3: continue
				var tall: float = (b[1] as Node).get_meta("size", Vector3.ZERO).y if is_instance_valid(b[1]) else 0.0
				if tall <= 0.0 or tall > LOW: return false
				found = true
	return found


static func ride(g: Game, dt: float, run: bool) -> void:
	var n := g.norb
	var p := g.place
	_bump = maxf(0.0, _bump - dt)
	var s := pushed if pushed != Vector2.ZERO else Controls.stick()
	var dir := Vector3.ZERO
	var amount := 0.0
	if s.length() > 0.1:
		g.route = PackedVector3Array()
		g.route_use = ""
		dir = (Vector3(1, 0, -1) * s.x + Vector3(1, 0, 1) * s.y).normalized()
		amount = minf(1.0, s.length())
	elif not g.route.is_empty():
		while not g.route.is_empty() and ((g.route[0] - n.position) * Vector3(1, 0, 1)).length() < (0.35 if g.route.size() == 1 else 0.55 + speed * 0.08): g.route.remove_at(0)
		if not g.route.is_empty():
			dir = ((g.route[0] - n.position) * Vector3(1, 0, 1)).normalized()
			amount = clampf(((g.route[-1] - n.position) * Vector3(1, 0, 1)).length() / 5.0, 0.2, 1.0)
			g._still_t = 0.0 if speed > 0.4 else g._still_t + dt
			if g._still_t > 1.5: g.route = PackedVector3Array()
	elif g.route_use != "":
		var id := g.route_use
		g.route_use = ""
		if p.things.has(id) and g._in_reach(id) < 90.0:
			g.use(id)
			return
	var wet := g.weather.soaked()
	var floor_ := p.underfoot(n.position)
	var soft := floor_ in [6, 12, 15, 11]
	var top := (FAST if run else TOP) * Gearbox.speed() * (Gearbox.soft() if soft else 1.0) * (Gearbox.wet() if wet else 1.0) * Needs.legs(g, true) * Flat.drag()
	_rest = maxf(0.0, _rest - dt)
	_kick = maxf(0.0, _kick - dt)
	if run and _rest <= 0.0 and Gearbox.off() > 1.0 and speed > 3.0 and speed < top * 0.97:
		_kick = 1.4
		_rest = 6.0
		Sound.play("clunk", -8.0, 0.7)
	if _kick > 0.0: top = minf(top * 1.18, FAST * Gearbox.MOST)
	if _air > 0.0: dir = _fwd(head) # there's no steering up there
	var turned := 0.0
	if dir != Vector3.ZERO:
		var to_ := atan2(dir.x, dir.z)
		if speed > 2.0 and absf(angle_difference(head, to_)) < 0.8:
			_around(g)
			to_ = _steer(p, n.position, to_)
		var off := angle_difference(head, to_)
		var rate := lerpf(9.0, 3.3, clampf(speed / TOP, 0.0, 1.0)) * (0.7 if wet else 1.0)
		var sharp := absf(off) > 1.9 and speed > 2.5 # round he goes: not till he's slowed down
		if sharp:
			rate *= 0.6
			if speed > 5.5 and _wet <= 0.0:
				_wet = 6.0
				Sound.play("squeak", -12.0, 0.8)
				if wet and _bump <= 0.0:
					_bump = 8.0
					g.bark(Fresh.of(SKID))
		turned = clampf(off, -rate * dt, rate * dt)
		head = wrapf(head + turned, -PI, PI)
		speed = move_toward(speed, 0.0 if sharp else top * amount * maxf(0.3, cos(clampf(off, -1.4, 1.4) * 0.75)), dt * ((6.0 if wet else 10.0) if sharp or speed > top else 6.5 * Gearbox.off() * (1.6 if _kick > 0.0 else 1.0)))
		n.crank = fmod(n.crank + dt * (1.6 + speed * 1.05), TAU)
	else:
		speed = move_toward(speed, 0.0, dt * (5.5 if wet else 9.0))
	_wet = maxf(0.0, _wet - dt)
	n.stood = move_toward(n.stood, 1.0 if _air > 0.0 or run and dir != Vector3.ZERO and speed > 3.0 else 0.0, dt * 4.0)
	if speed < 0.02 and dir == Vector3.ZERO: speed = 0.0
	_folk(g, dt)
	var was := n.position
	if speed > 0.0:
		var far := speed * dt
		var steps := maxi(1, ceili(far / 0.12))
		for i in steps:
			var ok := false
			for a: float in [0.0, 0.22, -0.22, 0.45, -0.45, 0.75, -0.75]: # along a wall, rather than into it
				var to := n.position + _fwd(head + a) * far / steps
				if _room(p, to, head + a) or _air > 0.0 and _over and a == 0.0 and _low(p, to):
					n.position = to
					if a != 0.0:
						head = wrapf(head + a * minf(1.0, dt * 9.0 + 0.1), -PI, PI)
						speed *= 1.0 - minf(0.5, absf(a) * dt * 1.6)
					ok = true
					break
			if ok:
				_held = 0.0
				continue
			if speed > 4.2: _bonk(g)
			speed = minf(speed, 0.4)
			_held += dt
			break
	if _air > 0.0:
		_air -= dt
		if _air <= 0.0 and _over and not _room(p, n.position, head) and speed > 0.5: _air = 0.02 # not till there's ground
		n.position.y = sin(clampf(_air / AIR, 0.0, 1.0) * PI) * HIGH
		if _air <= 0.0:
			n.position.y = 0.0
			Sound.play("clunk", -14.0, 1.2)
	elif Flat.on() and _air <= 0.0: n.position.y = absf(sin(n.crank * 1.7)) * 0.035 # it limps
	if _held > 0.25 and dir != Vector3.ZERO: # wheeled round by hand, till there's room again. He could always walk out of here, so it can too
		n.position = p.slide(n.position, dir * 1.7 * dt)
		if _room(p, n.position, head): _held = 0.0
	if p.room_of(n.position) >= 0: # it doesn't come in
		get_off(g, was)
		return
	n.speed = (n.position - was).length() / maxf(dt, 0.0001)
	n.turn(head, true)
	n.rotation.z = lerpf(n.rotation.z, clampf(-turned / maxf(dt, 0.001) * speed * 0.017, -0.32, 0.32), 1.0 - exp(-dt * 9.0))
	if is_instance_valid(node):
		var spin := n.speed * dt / WHEEL
		(node.get_node("front") as Node3D).rotation.y = lerpf((node.get_node("front") as Node3D).rotation.y, clampf(turned / maxf(dt, 0.001) * 0.16, -0.6, 0.6), 1.0 - exp(-dt * 10.0))
		(node.get_node("front/wheel") as Node3D).rotate_x(spin)
		(node.get_node("back") as Node3D).rotate_x(spin)
		(node.get_node("crank") as Node3D).rotation.x = n.crank
	g._idle = 0.0 if n.speed > 0.1 else g._idle + dt
	box()["m"] = float(box().get("m", 0.0)) + n.speed * dt
	if run and dir != Vector3.ZERO and n.speed > 3.0: # it's work, the same as running
		g._puffing = true
		G.fizz = maxf(0.0, G.fizz - dt * 0.006 * Traits.thirst() * Moods.running() * (1.0 - Traits.level("cardio") * 0.05))
		Traits.learn("cardio", dt * 0.25)


static func _bonk(g: Game) -> void:
	Sound.play("bonk", -8.0)
	g.stage.shake = 0.3
	speed = 0.0
	if _bump > 0.0: return
	_bump = 7.0
	if Parcels.bump(g): return
	g.bark(Fresh.of(BONK))


## Nobody gets run over. He goes round them, and slower, and they've got something to say about it.
static func _folk(g: Game, dt: float) -> void:
	var n := g.norb
	var all: Array = g.place.folk.values()
	for c: Dictionary in g.life.crew: if c.get("p") not in all: all.append(c.get("p"))
	for q: Variant in all:
		if not is_instance_valid(q) or not q is Person or not q.visible: continue
		var off: Vector3 = (q.position - n.position) * Vector3(1, 0, 1)
		var far := off.length()
		if far > 4.0 or far < 0.01 or speed < 1.0: continue
		var ahead := off.normalized().dot(_fwd(head)) > 0.75
		if far < 0.95:
			var by := _fwd(head).cross(Vector3.UP) # to the side he's on already, and not back the way he came
			if by.dot(off) > 0.0: by = -by
			n.position = g.place.slide(n.position, (by - off.normalized() * (0.3 if ahead else 1.0)) * dt * 3.0)
			speed = minf(speed, 3.0 if ahead else 5.0)
		if ahead and far < 2.8 and speed > 3.0 and _bump <= 0.0:
			_bump = 9.0
			ring_only()
			if randf() < 0.5: g.bark(Fresh.of(WHOA))
			else: g.bark(Fresh.of(EEK), q)
	for c: Dictionary in g.life.cars: # and nobody argues with a car
		var m: Variant = c.get("n")
		if not is_instance_valid(m): continue
		var off: Vector3 = ((m as Node3D).position - n.position) * Vector3(1, 0, 1)
		if off.length() < 3.4 and off.normalized().dot(_fwd(head)) > 0.6: speed = minf(speed, 1.2)


static func ring_only() -> void: Sound.play("horn" if own().has("bi_horn") else "bell", -9.0, 1.25 if own().has("bi_horn") else 1.5)


static func tick(g: Game, _dt: float) -> void:
	if _laid != [g.place, done()]: _lay(g.place) # what he's just taken isn't there any more
	if built() and not on and not g.place.things.has(THING) and (not box().has("place") or box().place == g.place.key and _carry == ""): # just put together
		if not box().has("place"):
			var by := _spot(g.place, "bi_hedge")
			box()["place"] = "pudding"
			if g.place.key == "pudding": _put_at(g.place, g.place.nearest_free(by + (g.norb.position - by).limit_length(1.0)), 0.6)
		_show(g.place)
	if bool(box().get("home", false)) and g.place.things.has(THING) and (g.place.things[THING].at as Vector3).distance_to(g.norb.position) < 4.0:
		box()["home"] = false
		g.bark(Fresh.of(BACK))


static func verb(id: String) -> String:
	match id:
		THING: return "Get on"
		"bi_counter": return "See what's for bicycles"
		"bi_hedge": return "Look in the hedge"
		"bi_wheel": return "Look at the beans"
		"bi_chain": return "Look at the gate"
		"bi_seat": return "Look at the gnome"
	return ""


static func use(s: Story, id: String) -> bool:
	if id == THING:
		var ev := Trouble.ev # some small thing in the street needn't keep him off it. He may not even have noticed it
		Trouble.ev = {}
		var no := why(s.g)
		Trouble.ev = ev
		if no != "": s.g.bark(no)
		else:
			if not ev.is_empty():
				Trouble._over()
				s.g.bark(LET_GO.get(ev.kind, "That can wait. I've got wheels."))
			get_on(s.g)
		return true
	if id == "bi_counter":
		await _shop(s)
		return true
	return false


# ================================================================ the shop

static func _shop(s: Story) -> void:
	var g := s.g
	if not built():
		g.bark("It's all for people with bicycles. I had one. It was stolen. It's an open case.")
		return
	var at := 0
	while true: # a few short pages, and not one long one
		var ways: Array = Gearbox.SLOTS.keys().filter(func(k: String) -> bool: return not Gearbox.of(k).is_empty()) + ["trim", "paint"]
		var i := await _page(s, ways.map(func(k: String) -> Array: return [Gearbox.SLOTS.get(k, "Trimmings" if k == "trim" else "Paint"), WAYS[k]]), at)
		if i < 0: return
		at = i
		if ways[i] == "trim": await _trim(s)
		elif ways[i] == "paint": await _paint(s)
		else: await _parts(s, ways[i])


const WAYS := {"gb_basket": "For taking things across town. For money.", "gb_lamp": "For the dark. It's been getting darker. I've noticed.", "gb_gears": "For going. And for some other things.",
	"trim": "They don't DO anything. They're very important.", "paint": "It dries on the way home."}


## Which row he picked, or -1. `rows` is [[what's written, a few words about it], ...]
static func _page(s: Story, rows: Array, at: int) -> int:
	var l: Array = rows.map(func(q: Array) -> Array: return [q[0], func() -> void: pass, 0, q[1]])
	var m := Shelf.new({"head": "FOR THE FACT FINDER", "sub": "I've got $%d." % Purse.cash(), "rows": l, "at": at, "wide": 520})
	m.page_only = true
	for i in l.size(): m.o.rows[i][1] = m.end.bind(float(i))
	m.o["back"] = m.end.bind(-1.0)
	return int(await s.g.play(m))


## Baskets, lamps or gears. He keeps what he's paid for, and one of them's on it.
static func _parts(s: Story, slot: String) -> void:
	var g := s.g
	var at := 0
	while true:
		var l := Gearbox.of(slot)
		at = await _page(s, l.map(func(q: Array) -> Array: return ["%s   %s" % [q[2], "on it" if Gearbox.on(slot) == q[0] else "put it on" if Gearbox.mine(q[0]) else "$%d%s" % [Gearbox.cost(q[0]), Purse.short(Gearbox.cost(q[0]))]], q[4]]), at)
		if at < 0: return
		var q: Array = l[at]
		if Gearbox.on(slot) == q[0]: g.bark("I've got that one. It's ON it.")
		elif Gearbox.mine(q[0]) or Purse.spend(Gearbox.cost(q[0]), q[2]):
			Gearbox.fit(q[0])
			Sound.play("item")
		else: g.bark("I don't have $%d. I've got a very good button." % Gearbox.cost(q[0]))
		_show(g.place)
		G.save()


static func _trim(s: Story) -> void:
	var g := s.g
	var at := 0
	while true:
		var l := BITS.filter(func(q: Array) -> bool: return q[0] != "bi_lamp" or not Gearbox.has("gb_lamp"))
		at = await _page(s, l.map(func(q: Array) -> Array: return ["%s   %s" % [q[1], "on it" if own().has(q[0]) else "$%d%s" % [q[2], Purse.short(q[2])]], q[3]]), at)
		if at < 0: return
		var q: Array = l[at]
		if own().has(q[0]): g.bark("I've got that one. It's ON it.")
		elif not Purse.spend(q[2], q[1]): g.bark("I don't have $%d. I've got a very good button." % q[2])
		else:
			own()[q[0]] = true
			Sound.play("item")
		_show(g.place)
		G.save()


static func _paint(s: Story) -> void:
	var g := s.g
	var at := 0
	while true:
		at = await _page(s, PAINT.map(func(q: Array) -> Array: return ["%s   %s" % [q[1], "that's the one" if box().get("c", "red") == q[0] else "$5"], "Paint. For all of it. It'll dry on the way home."]), at)
		if at < 0: return
		var q: Array = PAINT[at]
		if box().get("c", "red") == q[0]: g.bark("It's that color now. That's how good it is.")
		elif not Purse.spend(5): g.bark("Five dollars. For a color. I've got colors at home.")
		else:
			box()["c"] = q[0]
			Sound.play("shake")
		_show(g.place)
		G.save()


class Shelf extends Mini.Menu:
	func auto() -> void: end(at_ + 1.0 if at_ + 1 < rows.size() else -1.0) # one of everything


# ================================================================ what it looks like

## The one he's sitting on, in bits that turn.
static func make(o: Dictionary) -> Node3D:
	var n := Node3D.new()
	n.name = "bike"
	n.add_child(Kit.prop("bi_frame", o))
	var front := Node3D.new()
	front.name = "front"
	front.position = Vector3(0, 0.66, 0.3)
	front.add_child(Kit.prop("bi_front", o))
	n.add_child(front)
	for q: Array in [["wheel", front, Vector3(0, WHEEL - 0.66, 0.2)], ["back", n, Vector3(0, WHEEL, -0.42)]]:
		var w := Kit.prop("bi_tire", o)
		w.name = q[0]
		w.position = q[2]
		(q[1] as Node3D).add_child(w)
	var c := Kit.prop("bi_crank", o)
	c.name = "crank"
	c.position = Vector3(0, WHEEL, 0)
	n.add_child(c)
	return n


static func _tire(m: Kit.Mesher, at: Vector3, o: Dictionary) -> void:
	for i in 14:
		var a := i * TAU / 14; var b := (i + 1) * TAU / 14
		m.bar(at + Vector3(0, cos(a), sin(a)) * (WHEEL - 0.03), at + Vector3(0, cos(b), sin(b)) * (WHEEL - 0.03), 0.03, Color("26262a"), 0, 0, 6)
		if i % 2 == 0: m.bar(at, at + Vector3(0, cos(a), sin(a)) * (WHEEL - 0.05), 0.006, Color("c8ccd2"), 0, 0, 4)
	m.ball(at, Vector3(0.05, 0.035, 0.035), Color("a8acb4"))
	if o.has("bi_cards"): m.box(at + Vector3(0.025, 0.12, 0.05), Vector3(0.008, 0.11, 0.08), Color("f6f0e4")).box(at + Vector3(0.031, 0.12, 0.05), Vector3(0.004, 0.04, 0.03), Color("d23a2e"))


static func _frame(m: Kit.Mesher, o: Dictionary) -> void:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var c := Color(o.get("c", "d23a2e"))
	var chrome := Color("c4c8d0")
	var hub: Vector3 = v.call(0, WHEEL, -0.42)
	var post: Vector3 = v.call(0, 0.6, -0.14)
	var neck: Vector3 = v.call(0, 0.62, 0.29)
	m.bar(v.call(0, WHEEL, 0), post, 0.028, c, 0, 0, 8).bar(post - v.call(0, 0.06, 0), neck, 0.03, c, 0, 0, 8).bar(v.call(0, WHEEL, 0), neck - v.call(0, 0.05, 0), 0.032, c, 0, 0, 8)
	for x: float in [-0.06, 0.06]:
		m.bar(hub + v.call(x, 0, 0), v.call(x * 0.5, WHEEL, 0), 0.016, c).bar(hub + v.call(x, 0, 0), post + v.call(x * 0.5, -0.04, 0), 0.016, c)
		m.bar(hub + v.call(x, 0, 0), v.call(x * 1.3, 0.98, -0.5), 0.012, chrome) # what he leans on
	m.bar(v.call(-0.078, 0.98, -0.5), v.call(0.078, 0.98, -0.5), 0.012, chrome)
	m.soft(v.call(0, 0.665, -0.23), v.call(0.18, 0.08, 0.5), 0.04, Color("f0e8d8")).soft(v.call(0, 0.71, -0.45), v.call(0.18, 0.1, 0.1), 0.04, Color("f0e8d8")) # a banana, more or less
	m.box(v.call(0.05, WHEEL, -0.2), v.call(0.02, 0.09, 0.4), c.darkened(0.25)) # over the chain
	Gearbox.frame(m, o)
	var blue := Color("3a78b8") # the evidence crate
	m.box(v.call(0, 0.57, -0.68), v.call(0.36, 0.03, 0.32), blue.darkened(0.2))
	for y: float in [0.63, 0.7, 0.77]:
		for x: float in [-0.175, 0.175]: m.box(v.call(x, y, -0.68), v.call(0.02, 0.035, 0.32), blue)
		for z: float in [-0.835, -0.525]: m.box(v.call(0, y, z), v.call(0.36, 0.035, 0.02), blue)
	for x: float in [-0.17, 0.17]:
		for z: float in [-0.83, -0.53]: m.box(v.call(x, 0.68, z), v.call(0.035, 0.24, 0.035), blue)
	m.say(v.call(0, 0.7, -0.848), v.call(0, 180, 0), "EVIDENCE", 0.055, Color.WHITE)
	m.bar(v.call(0.15, 0.34, -0.45), v.call(0.2, 1.72, -0.62), 0.008, Color("f4f4ee")) # so that he can be seen over a hedge
	m.quad(v.call(0.2, 1.72, -0.62), v.call(0.2, 1.5, -0.6), v.call(0.2, 1.56, -0.86), v.call(0.2, 1.62, -0.88), Color("ff8a2a"), 0, 0.25)
	m.quad(v.call(0.202, 1.62, -0.88), v.call(0.202, 1.56, -0.86), v.call(0.202, 1.5, -0.6), v.call(0.202, 1.72, -0.62), Color("ff8a2a"), 0, 0.25)


static func _front(m: Kit.Mesher, o: Dictionary, no_wheel := false) -> void:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var chrome := Color("c4c8d0")
	var c := Color(o.get("c", "d23a2e"))
	m.bar(v.call(0, -0.08, 0.02), v.call(0, 0.12, -0.02), 0.026, chrome, 0, 0, 8)
	for x: float in [-1.0, 1.0]:
		m.bar(v.call(x * 0.055, -0.05, 0.02), v.call(x * 0.055, WHEEL - 0.66, 0.2), 0.016, c)
		m.bar(v.call(0, 0.1, -0.01), v.call(x * 0.17, 0.14, 0.0), 0.014, chrome).bar(v.call(x * 0.17, 0.14, 0.0), v.call(x * 0.25, 0.36, -0.05), 0.014, chrome).bar(v.call(x * 0.25, 0.36, -0.05), v.call(x * 0.29, 0.38, -0.12), 0.014, chrome)
		m.bar(v.call(x * 0.285, 0.38, -0.1), v.call(x * 0.31, 0.375, -0.24), 0.024, Color("2a2a30"), 0, 0, 8)
		if o.has("bi_stream"):
			for i in 5: m.bar(v.call(x * 0.31, 0.375, -0.24), v.call(x * (0.33 + i * 0.022), 0.23 - (i % 2) * 0.05, -0.34 - (i % 3) * 0.03), 0.006, Color(["ff5a8a", "f6f6f2", "5ab8ff", "ffd03a", "8ae05a"][i]), 0, 0.2, 4)
	if not o.has("gb_basket"): Gearbox.plate(m, v.call(0, 0.24, 0.045))
	Gearbox.front(m, o)
	if o.has("bi_horn"): m.ball(v.call(0.16, 0.24, -0.06), v.call(0.05, 0.05, 0.06), Color("2a2a30")).cyl(v.call(0.16, 0.27, 0.0), 0.02, 0.02, 0.02, chrome).bar(v.call(0.16, 0.25, -0.01), v.call(0.16, 0.25, 0.15), 0.014, Color("e0b84a"), 0, 0, 8, 0.055)
	else: m.ball(v.call(0.17, 0.2, 0.0), v.call(0.032, 0.026, 0.032), Color("e0b84a"), 0, 0.2)
	if o.has("bi_lamp"): m.bar(v.call(0, 0.08, 0.03), v.call(0, 0.08, 0.11), 0.045, chrome, 0, 0, 10, 0.06).ball(v.call(0, 0.08, 0.112), v.call(0.05, 0.05, 0.014), Color("fff2b8"), 0, 1.6)
	if no_wheel: return


static func _shift(m: Kit.Mesher, base: Transform3D, by: Vector3, turn := 0.0) -> void: m.xf = base * Transform3D(Basis(Vector3.UP, turn), by)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("bi_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var gone := o.has("gone")
	m.size = v.call(0.5, 1.0, 0.5)
	match kind:
		"bi_frame": _frame(m, o)
		"bi_front": _front(m, o)
		"bi_tire": _tire(m, Vector3.ZERO, o)
		"bi_crank":
			m.cyl(v.call(0.05, 0, 0), 0.0, 0.0, 0.0, Color("a8acb4"))
			for x: float in [-1.0, 1.0]: # one up, one down
				m.bar(v.call(x * 0.05, 0, 0), v.call(x * 0.07, -x * 0.12, 0), 0.012, Color("a8acb4")).box(v.call(x * 0.12, -x * 0.12, 0), v.call(0.1, 0.025, 0.07), Color("2a2a30"))
		THING: # stood on its kickstand
			var base := Transform3D(Basis(Vector3.BACK, 0.13), Vector3(-0.03, 0.0, 0))
			_shift(m, base, Vector3.ZERO)
			_frame(m, o)
			_tire(m, v.call(0, WHEEL, -0.42), o)
			m.bar(v.call(-0.03, WHEEL, -0.1), v.call(-0.2, 0.02, -0.16), 0.012, Color("a8acb4"))
			m.bar(v.call(0.05, WHEEL, 0), v.call(0.07, WHEEL - 0.12, 0), 0.012, Color("a8acb4")).box(v.call(0.12, WHEEL - 0.12, 0), v.call(0.1, 0.025, 0.07), Color("2a2a30"))
			m.bar(v.call(-0.05, WHEEL, 0), v.call(-0.07, WHEEL + 0.12, 0), 0.012, Color("a8acb4")).box(v.call(-0.12, WHEEL + 0.12, 0), v.call(0.1, 0.025, 0.07), Color("2a2a30"))
			_shift(m, base, v.call(0, 0.66, 0.3), 0.45)
			_front(m, o)
			_tire(m, v.call(0, WHEEL - 0.66, 0.2), o)
			m.xf = Transform3D()
		"bi_hedge":
			var green := Color("45613a")
			if not gone: # what's sticking out of it
				m.soft(v.call(0, 0.55, 0), v.call(1.5, 1.1, 0.72), 0.2, green, 6)
				for x: float in [-1.0, 1.0]: m.bar(v.call(0.3, 1.0, x * 0.1), v.call(0.36, 1.3, x * 0.24), 0.016, Color("a8acb4")).bar(v.call(0.36, 1.3, x * 0.24), v.call(0.2, 1.33, x * 0.3), 0.026, Color("2a2a30"), 0, 0, 8)
				m.bar(v.call(-0.62, 0.9, 0.1), v.call(-0.76, 1.8, 0.14), 0.01, Color("d8d8d0"))
				m.quad(v.call(-0.76, 1.8, 0.14), v.call(-0.74, 1.62, 0.14), v.call(-0.96, 1.64, 0.18), v.call(-0.98, 1.74, 0.18), Color("c8824a")).quad(v.call(-0.98, 1.74, 0.178), v.call(-0.96, 1.64, 0.178), v.call(-0.74, 1.62, 0.138), v.call(-0.76, 1.8, 0.138), Color("c8824a"))
				m.box(v.call(0.1, 0.62, 0.37), v.call(0.3, 0.05, 0.02), Color("a8483a"))
			else:
				m.soft(v.call(-0.64, 0.55, 0), v.call(0.3, 1.1, 0.72), 0.14, green, 6).soft(v.call(0.64, 0.55, 0), v.call(0.3, 1.1, 0.72), 0.14, green, 6).soft(v.call(0, 0.98, 0), v.call(1.4, 0.26, 0.7), 0.12, green, 6).soft(v.call(0, 0.09, 0), v.call(1.4, 0.18, 0.6), 0.08, green, 6)
				m.ball(v.call(0.2, 0.25, 0.1), v.call(0.12, 0.07, 0.12), Color("8a6a42")).ball(v.call(0.2, 0.33, 0.1), v.call(0.06, 0.06, 0.08), Color("b85a3a"))
		"bi_wheel":
			m.soft(v.call(0, 0.1, 0), v.call(1.1, 0.2, 0.5), 0.06, Color("5a4030"), 12)
			for x: float in [-0.4, 0.4]: m.bar(v.call(x, 0.1, 0), v.call(x * 0.8, 1.0, 0), 0.02, Color("a88a5a"))
			if gone: m.bar(v.call(-0.28, 0.8, 0), v.call(0.28, 0.8, 0), 0.01, Color("c4c8d0")).bar(v.call(-0.28, 0.8, 0), v.call(0, 0.98, 0), 0.01, Color("c4c8d0")).bar(v.call(0.28, 0.8, 0), v.call(0, 0.98, 0), 0.01, Color("c4c8d0"))
			else:
				m.at(v.call(0, 0.66, 0), v.call(0, 90, 0), Vector3.ONE * 1.35)
				_tire(m, Vector3.ZERO, {})
				m.xf = Transform3D()
			for i in 13:
				var a := i * 1.1
				m.ball(v.call(cos(a) * 0.34, 0.24 + i * 0.065, sin(a) * 0.09 + 0.05), v.call(0.075, 0.05, 0.06), Color("5a8a3e").lightened((i % 3) * 0.06), 6, 0, 5, 7)
				if i % 3 == 0: m.bar(v.call(cos(a) * 0.3, 0.26 + i * 0.065, 0.12), v.call(cos(a) * 0.3 + 0.02, 0.12 + i * 0.065, 0.14), 0.016, Color("8ac05a"))
		"bi_chain":
			var wood := Color("d8d0bc")
			for x: float in [-0.6, 0.6]: m.box(v.call(x, 0.55, 0), v.call(0.12, 1.1, 0.12), wood.darkened(0.1), 1).ball(v.call(x, 1.13, 0), v.call(0.08, 0.08, 0.08), wood)
			if gone: m.at(v.call(-0.54, 0, 0), v.call(0, -70, 0))
			else: m.at(v.call(-0.54, 0, 0))
			for i in 5: m.box(v.call(0.1 + i * 0.22, 0.52, 0), v.call(0.13, 0.8, 0.03), wood, 1)
			for y: float in [0.3, 0.74]: m.box(v.call(0.54, y, -0.03), v.call(1.05, 0.08, 0.03), wood.darkened(0.1), 1)
			m.xf = Transform3D()
			if not gone:
				for i in 12: # round and round
					var a := i * TAU / 12
					m.ball(v.call(0.52 + cos(a) * 0.14, 0.62 + sin(a) * 0.05, 0.0 + sin(a) * 0.1), v.call(0.035, 0.022, 0.022), Color("8a7a6a" if i % 2 else "b0a08a"))
				m.box(v.call(0.5, 0.52, 0.12), v.call(0.13, 0.15, 0.04), Color("d8a83a"))
		"bi_seat":
			if gone: m.box(v.call(0, 0.16, 0), v.call(0.4, 0.32, 0.3), Color("a8543e"), 2)
			else:
				m.bar(v.call(0, 0.0, 0), v.call(0, 0.28, 0), 0.024, Color("c4c8d0"), 0, 0, 8)
				m.soft(v.call(0, 0.32, 0.04), v.call(0.22, 0.09, 0.56), 0.045, Color("f0e8d8")).soft(v.call(0, 0.37, -0.2), v.call(0.22, 0.12, 0.1), 0.045, Color("f0e8d8"))
			var y := 0.32 if gone else 0.36
			m.soft(v.call(0, y + 0.13, -0.02), v.call(0.26, 0.28, 0.22), 0.1, Color("3a6aa6"))
			for x: float in [-0.07, 0.07]: m.bar(v.call(x, y + 0.05, 0.05), v.call(x, y + 0.04, 0.2), 0.045, Color("6a5a3a"), 0, 0, 8).ball(v.call(x, y + 0.05, 0.23), v.call(0.05, 0.07, 0.05), Color("3a2a22"))
			m.ball(v.call(0, y + 0.36, 0), v.call(0.11, 0.11, 0.11), Color("e8b898")).ball(v.call(0, y + 0.29, 0.06), v.call(0.11, 0.13, 0.08), Color("f4f0e8")).ball(v.call(0, y + 0.36, 0.11), v.call(0.028, 0.026, 0.03), Color("d8806a"))
			for x: float in [-0.04, 0.04]: m.ball(v.call(x, y + 0.4, 0.095), v.call(0.014, 0.018, 0.01), Color("1a1618"))
			m.cyl(v.call(0, y + 0.42, -0.01), 0.125, 0.0, 0.32, Color("a63a32"))
		_: return false
	return true


# ================================================================ putting it back together

static func play(_which: String) -> Mini: return Fix.new()


class Fix extends Mini:
	## Three parts, a chain to wind on, and a tire to pump up. There's no wrong way for it to end, and no clock.
	const PARTS := {"wheel": ["The wheel", Vector2(-120, 74)], "chain": ["The chain", Vector2(61, 74)], "seat": ["The seat", Vector2(70, -86)]}
	const WRONG := {"wheel": "It's a wheel. It goes where the ROUND bit isn't.", "chain": "Not there. It goes in the middle. Like a belt.", "seat": "Not there. I'd have to ride it lying down."}
	var hand := Vector2(300, 60) # from the middle
	var at := {"wheel": Vector2(270, -120), "chain": Vector2(294, 20), "seat": Vector2(270, 130)}
	var fitted := {}
	var holding := ""
	var stage_ := 0 # the parts, the chain, the tire
	var wound := 0.0
	var air := 0.0
	var up := false
	var press := 0.0
	var said := "Three parts. Three gaps. And I've seen the box."
	var _ang := 0.0

	func auto() -> void:
		if stage_ == 0:
			for k: String in PARTS: if not fitted.has(k): slot(k); return
		elif stage_ == 1: wind(1.0)
		elif air < 1.0: air = minf(1.0, air + 0.2)

	func slot(k: String) -> void:
		fitted[k] = true
		holding = ""
		Sound.play("clunk", -6.0)
		said = {"wheel": "It fits. It's remembered.", "chain": "That's on. It's only RESTING there, though.", "seat": "Banana seat. For concentration."}[k]
		if fitted.size() == PARTS.size():
			stage_ = 1
			said = "Now wind it on. And BUTTER it."

	func wind(by: float) -> void:
		var was := int(wound * 2.0)
		wound += by
		if int(wound * 2.0) != was: Sound.play("tick", -8.0, 0.8 + wound * 0.05)
		if wound >= 4.0 and stage_ == 1:
			stage_ = 2
			Sound.play("good")
			said = "It goes around. Now for the tire. It's flat."

	func pump(down: bool) -> void:
		if down == up or stage_ != 2 or air >= 1.0: return
		up = down
		if not down: return
		air = minf(1.0, air + 0.1)
		Sound.play("whoosh", -14.0, 0.8 + air * 0.6)
		if air > 0.45 and air < 0.56: said = "It's half full. I'm an OPTIMIST, about tires."

	func act() -> void:
		if stage_ == 2:
			up = false
			pump(true)
		if stage_ != 0: return
		if holding == "":
			for k: String in PARTS:
				if not fitted.has(k) and hand.distance_to(at[k]) < 62.0:
					holding = k
					Sound.play("pick", -8.0)
					return
			return
		var k := holding
		if hand.distance_to(PARTS[k][1]) < 58.0:
			slot(k)
			return
		holding = ""
		at[k] = hand.clamp(Vector2(-400, -170), Vector2(330, 190))
		if hand.x < 160.0:
			said = WRONG[k]
			Sound.play("thud", -10.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouseMotion:
			var to := mouse_at(e) - area.get_center()
			if stage_ == 1:
				turn_to(to - Vector2(6, 74))
			elif stage_ == 2: pump(to.y > hand.y + 14.0 if absf(to.y - hand.y) > 14.0 else up)
			if stage_ != 2 or absf(to.y - hand.y) > 14.0: hand = to
			return
		var use_ := pressed(e)
		if e is InputEventKey and e.echo: return
		if not use_: return
		if stage_ == 1: wind(0.2) # or just keep at it
		else: act()
		get_viewport().set_input_as_handled()

	func turn_to(q: Vector2) -> void:
		if q.length() < 0.5: return
		var a := q.angle()
		var by := absf(angle_difference(_ang, a))
		_ang = a
		if by < 1.6: wind(by / TAU)

	func step(dt: float) -> void:
		var s := Controls.stick()
		if stage_ == 0: hand = (hand + s * dt * 460.0).clamp(Vector2(-420, -190), Vector2(420, 200))
		elif stage_ == 1 and s.length() > 0.6: turn_to(s)
		elif stage_ == 2 and absf(s.y) > 0.6: pump(s.y > 0.0)
		press = move_toward(press, 1.0 if up else 0.0, dt * 8.0)
		if holding != "": at[holding] = hand.clamp(Vector2(-322, -170), Vector2(322, 190)) # all of it stays in the picture
		if stage_ == 2 and air >= 1.0 and not ended:
			said = "Firm. FIRM. Like a handshake."
			Sound.play("win")
			end(1.0, 1.3)

	func part(k: String, c: Vector2, faint := false) -> void:
		if faint:
			var q := Color(UI.AMBER, 0.35 + 0.15 * sin(t * 4.0))
			match k:
				"wheel": draw_arc(c, 62, 0, TAU, 40, q, 3.0, true)
				"chain": draw_rect(Rect2(c - Vector2(75, 26), Vector2(150, 52)), q, false, 3.0)
				"seat": draw_rect(Rect2(c - Vector2(60, 16), Vector2(120, 30)), q, false, 3.0)
			return
		match k:
			"chain":
				for i in 26:
					var a := i / 26.0
					var x := 0.0; var y := 0.0
					var run_ := fposmod(a + wound * 0.12, 1.0) * 4.0
					if run_ < 1.5: x = run_ / 1.5 * 110.0; y = -20.0
					elif run_ < 2.0: x = 110.0 + sin((run_ - 1.5) * TAU) * 16.0; y = -20.0 + (run_ - 1.5) * 80.0
					elif run_ < 3.5: x = 110.0 - (run_ - 2.0) / 1.5 * 110.0; y = 20.0
					else: x = -sin((run_ - 3.5) * TAU) * 16.0; y = 20.0 - (run_ - 3.5) * 80.0
					draw_circle(c + Vector2(x - 55, y), 5.0, Color("d8b858") if stage_ > 0 else Color("a08a70"))
					draw_circle(c + Vector2(x - 55, y), 2.0, Color("3a3028"))

	var shed: Scenery
	var bits := {}

	func _shed() -> void:
		shed = Scenery.new(self, Vector2(832, 412), 330, {"tilt": 9.0})
		shed.wall(Color("6a7a5c"), 1, Color("4a4034")).ground(Color("8a8478"), 13)
		shed.panel(Rect2(60, 40, 190, 110), Color("b8925e"), 0, 0.04)
		for i in 4: shed.m.bar(shed.wall_at(90 + i * 44, 60, 0.1), shed.wall_at(90 + i * 44, 116 + (i % 2) * 16, 0.1), 0.035, [Color("c84a3a"), Color("8a9298"), Color("d8a83a"), Color("5a7a9a")][i])
		shed.panel(Rect2(606, 8, 210, 384), Color("a07c4c"), 0, 0.3).panel(Rect2(614, 16, 194, 368), Color("d8b888"), 0, 0.32) # the lid of a box
		var o := area.get_center() - area.position - Vector2(24, 62)
		var p := func(x: float, y: float, out := 0.3) -> Vector3: return shed.wall_at(o.x + x, o.y + y, out)
		var red := Color("d23a2e")
		var steel := Color("c4c8d0")
		for q: Array in [[6, 74, 62, -52], [62, -52, -78, -56], [6, 74, -78, -56], [6, 74, 116, 74], [116, 74, 62, -52]]: shed.m.bar(p.call(q[0], q[1]), p.call(q[2], q[3]), 0.08, red, 0, 0, 9).ball(p.call(q[2], q[3]), Vector3.ONE * 0.085, red)
		shed.m.bar(p.call(-78, -56), p.call(-120, 74), 0.065, red, 0, 0, 8).bar(p.call(-78, -56), p.call(-70, -86), 0.05, steel).bar(p.call(-70, -86), p.call(-76, -134), 0.045, steel).bar(p.call(-76, -134), p.call(-44, -148), 0.045, steel).bar(p.call(-48, -148, 0.32), p.call(-20, -144, 0.32), 0.075, Color("2a2a30"))
		shed.m.bar(p.call(-50, 128, 0.2), p.call(30, 92, 0.2), 0.035, Color("4a4a50"))
		for i in 4: shed.m.box(p.call(147, -112 + i * 13, 0.35), Vector3(1.0, 0.12, 0.6), Color("3a78b8") if i % 2 else Color("4a8ac8"))
		var wheel := func() -> Node3D:
			var b := Kit.Mesher.new().cyl(Vector3(0, 0, -0.06), 0.1, 0.1, 0.02, steel).ball(Vector3.ZERO, Vector3(0.11, 0.11, 0.1), steel)
			for i in 28:
				var d := Vector3(cos(i * TAU / 28.0), sin(i * TAU / 28.0), 0)
				var e := Vector3(cos((i + 1) * TAU / 28.0), sin((i + 1) * TAU / 28.0), 0)
				b.bar(d * 0.83, e * 0.83, 0.088, Color("33333a"), 0, 0, 7).bar(d * 0.72, e * 0.72, 0.025, steel, 0, 0, 5)
				if i % 3 == 0: b.bar(Vector3.ZERO, d * 0.74, 0.012, Color("a8acb4"))
			return Kit.show(b.done())
		bits.back = shed.put(wheel.call(), p.call(116, 74, 0.2))
		bits.wheel = shed.put(wheel.call(), Vector3.ZERO)
		var b := Kit.Mesher.new().at(Vector3.ZERO, Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.32, 0.32, 0.06, steel, 0, 0, 20).at()
		b.bar(Vector3(-0.45, 0, 0.12), Vector3(0.45, 0, 0.12), 0.045, Color("a8acb4"))
		for x: float in [-0.45, 0.45]: b.soft(Vector3(x, 0, 0.2), Vector3(0.24, 0.12, 0.2), 0.03, Color("2a2a30"))
		bits.crank = shed.put(Kit.show(b.done()), p.call(6, 74, 0.42))
		b = Kit.Mesher.new().bar(Vector3(0, -0.02, 0), Vector3(-0.1, -0.46, 0), 0.05, steel).soft(Vector3(-0.2, 0.0, 0), Vector3(1.1, 0.2, 0.34), 0.09, Color("f0e8d8"), 15).bar(Vector3(0.2, 0.04, 0), Vector3(0.76, 0.2, 0), 0.1, Color("f0e8d8"), 15, 0, 8, 0.07)
		bits.seat = shed.put(Kit.show(b.done()), Vector3.ZERO)

	func _draw() -> void:
		var hint: String = ["%s picks a part up, and puts it down" % Controls.key("use"), "Round and round, or %s, to wind it on" % Controls.key("use"), "Up and down, or %s, to pump" % Controls.key("use")][stage_]
		frame("THE FACT FINDER, SOME ASSEMBLY REQUIRED", hint)
		var c := area.get_center()
		if shed == null: _shed()
		var mid := c - area.position - Vector2(24, 62)
		for k: String in PARTS:
			if k == "chain": continue
			var q: Vector2 = mid + (PARTS[k][1] if fitted.has(k) else at[k])
			bits[k].position = shed.wall_at(q.x, q.y, 0.35 if fitted.has(k) else 0.8) + Vector3(0, Scenery.HIGH, 0)
		for k: String in ["wheel", "back"]: bits[k].rotation.z = -wound * 1.5
		for k: String in ["wheel", "back"]: bits[k].scale.y = 1.0 if stage_ < 2 or k == "back" else 0.86 + 0.14 * air
		bits.crank.rotation.z = -wound * TAU / 2.0 - 0.5
		shed.again()
		shed.show(self, area.position + Vector2(24, 62))
		for k: String in PARTS:
			if fitted.has(k):
				if k != "wheel": part(k, c + PARTS[k][1])
				continue
			if holding == k or holding == "": part(k, c + PARTS[k][1], true)
			if holding != k: part(k, c + at[k])
		if stage_ == 0:
			if holding != "": part(holding, c + at[holding])
			draw_circle(c + hand, 13, Color(1, 1, 1, 0.9 if holding == "" else 0.4)); draw_arc(c + hand, 13, 0, TAU, 24, Color("20201c"), 3.0, true)
		if stage_ == 2:
			var p := c + Vector2(-290, 60)
			draw_polyline(PackedVector2Array([p + Vector2(14, 100), p + Vector2(70, 116), c + Vector2(-140, 128)]), Color("26262a"), 6.0, true)
			draw_line(p + Vector2(0, -50 + press * 50), p + Vector2(0, 20), Color("c4c8d0"), 8.0, true)
			draw_line(p + Vector2(-34, -52 + press * 50), p + Vector2(34, -52 + press * 50), Color("2a2a30"), 14.0, true)
			draw_rect(Rect2(p + Vector2(-14, 10), Vector2(28, 98)), Color("e0a830"))
			draw_rect(Rect2(p + Vector2(-34, 104), Vector2(68, 9)), Color("2a2a30"))
		if stage_ > 0: middle(c + Vector2(294, -20), "WOUND ON" if stage_ == 2 else "WIND IT ON", 24, Color("5a3c26"), Kit.bold)
		if stage_ > 0:
			var v := clampf(wound / 4.0, 0.0, 1.0) if stage_ == 1 else air
			draw_rect(Rect2(c + Vector2(214, 6), Vector2(162, 20)), Color("8a6a42")); draw_rect(Rect2(c + Vector2(216, 8), Vector2(158 * v, 16)), Color("5a9a3a"))
			if stage_ == 2: middle(c + Vector2(294, 56), "AIR", 22, Color("5a3c26"), Kit.bold)
		middle(area.position + Vector2(326, 94), said, 22, UI.TEXT)


# ================================================================ the robot's turn

## Straight at everything in town that's low enough to go over, from all four sides, and at a good many things that aren't.
static func _robot_jump(g: Game, bad: Callable) -> void:
	var p := g.place
	var was := own().duplicate()
	for q: Array in Gearbox.LIST: # each of them goes on, and does what it says
		Gearbox.fit(q[0])
		if Gearbox.on(q[1]) != q[0] or not Gearbox.mine(q[0]): bad.call("%s won't go on" % q[0])
	if not Gearbox.jumps() or Gearbox.speed() > Gearbox.MOST or Gearbox.a_day() != 2: bad.call("the parts don't do what they should")
	if on: get_off(g)
	var over := 0
	var tried := 0
	for n: Node3D in p._still.get_children():
		var size: Vector3 = n.get_meta("size", Vector3.ZERO)
		if size.y <= 0.0 or size.y > 1.4 or tried > 900: continue
		for i in 4:
			var h := i * PI / 2.0
			var from := n.position * Vector3(1, 0, 1) - _fwd(h) * (maxf(size.x, size.z) / 2.0 + 1.0)
			if p.room_of(from) >= 0 or not _room(p, from, h): continue
			tried += 1
			_put_at(p, from, h)
			_show(p)
			g.norb.position = from
			get_on(g)
			head = h
			speed = 9.0
			jump(g)
			var could := _over
			for k in 40: ride(g, 1.0 / 30.0, false)
			var at := g.norb.position
			if not on: continue
			if at.y != 0.0 or _air > 0.0: bad.call("he's still up there, after %s" % n.get_meta("kind", "?")); return
			if p.hits(at, 0.24) or p.room_of(at) >= 0: bad.call("he landed in something at %s" % at); return
			if could and size.y <= LOW and (at - n.position).dot(_fwd(h)) > 0.0: over += 1
			get_off(g)
	print("BIKE: %d jumps, and %d went over something" % [tried, over])
	if tried > 100 and over < 10: bad.call("it hardly ever jumps over anything")
	box()["own"] = was
	box().erase("parts")
	get_on(g)


static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED: bike: " + what)
	var s := g.story
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	g.set_hour(11.0, true)
	var p := g.place
	Pace.sub("off")[CASE] = 1
	for id: String in SPOTS:
		if id == "bi_home": continue
		if not p.things.has(id):
			bad.call("no " + id)
			continue
		var way := p.path(p.spots.porch, p.things[id].at)
		if way.is_empty() or Vector2(way[-1].x - p.things[id].at.x, way[-1].z - p.things[id].at.z).length() > 1.5: bad.call("can't get to " + id)
	G.cases[CASE] = 0
	G.follow = CASE
	for q: Dictionary in CASES[0].stops + [CASES[0]]:
		if s.case_at(q.at) != CASE: bad.call("%s doesn't want him for it" % q.at)
		g.free_for = 1000.0
		s._doing = ""
		if (q.at as String).begins_with("bi_"): g.norb.position = p.nearest_free(p.things[q.at].at)
		await s.use(q.at)
		_lay(p)
		tick(g, 0.0)
		if built() != (done() >= 6): bad.call("built at the wrong time")
	if int(G.cases[CASE]) != -1: bad.call("it won't close: %s" % G.cases[CASE])
	if not p.things.has(THING): bad.call("no bicycle"); return
	# everywhere outdoors in town, as if somebody had hold of the stick who wasn't looking
	Settings.level = 1
	var free_at_ := func(at: Vector3) -> void:
		g.norb.position = p.nearest_free(at)
		_put_at(p, g.norb.position, 0.0)
		_show(p)
	free_at_.call(p.spots.porch)
	g.free_for = 1000.0
	await s.use(THING)
	if not on: bad.call("he can't get on: " + why(g)); return
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	var far := 0.0
	var top := 0.0
	var dt := 1.0 / 30.0
	var stuck := 0.0
	var worst := 0.0
	for i in 30 * 60 * 6:
		if i % 25 == 0: pushed = Vector2.from_angle(rng.randf() * TAU)
		if i % 900 == 0: free_at_.call(p.spots.values()[rng.randi() % p.spots.size()])
		if not on: # it went indoors, or there's somebody about
			if p.room_of(g.norb.position) >= 0 or not p.things.has(THING): free_at_.call(p.spots.porch)
			else: g.norb.position = p.nearest_free(p.things[THING].at)
			if p.room_of(p.things[THING].at) >= 0: bad.call("parked indoors")
			get_on(g)
		var was := g.norb.position
		ride(g, dt, i % 400 > 200)
		var by := g.norb.position.distance_to(was)
		far += by
		top = maxf(top, by / dt)
		stuck = 0.0 if by > 0.01 else stuck + dt
		worst = maxf(worst, stuck)
		if p.hits(g.norb.position, 0.2): bad.call("he's in something at %s" % g.norb.position); break
	pushed = Vector2.ZERO
	var stops := [] # how far it rolls, dry and wet
	for k: String in ["", "rain"]:
		g.weather.kind = k
		g.weather.amount = 1.0 if k != "" else 0.0
		free_at_.call(Vector3(30.0, 0, 40.0))
		p.inside = -1 # out in the street. The ride before may have ended in somebody's kitchen, where it doesn't rain
		get_on(g)
		head = PI / 2
		speed = TOP
		var from := g.norb.position
		for i in 120: ride(g, dt, false)
		stops.append(g.norb.position.distance_to(from))
		get_off(g)
	g.weather.kind = ""
	g.weather.amount = 0.0
	if stops[0] < 1.5 or stops[0] > 4.5 or stops[1] < stops[0] * 1.3 or stops[1] > 7.0: bad.call("it doesn't stop as it should: %s" % [stops])
	var us := Time.get_ticks_usec()
	free_at_.call(Vector3(30.0, 0, 40.0))
	get_on(g)
	pushed = Vector2(0.707, 0.707)
	for i in 300:
		watch(g, 0.0)
		ride(g, 0.001, false)
	pushed = Vector2.ZERO
	us = (Time.get_ticks_usec() - us) / 300
	if us > 1500: bad.call("too slow for a Steam Deck: %d us" % us)
	_robot_jump(g, bad)
	print("BIKE: stops in %.1f m, or %.1f in the rain, and takes %d us a frame" % (stops + [us]))
	print("BIKE: %.0f m, top speed %.1f, longest held up %.1f s" % [far, top, worst])
	if far < 900.0: bad.call("he hardly got anywhere: %.0f m" % far)
	if top > FAST + 4.5: bad.call("too fast: %.1f" % top)
	if worst > 5.0: bad.call("held up for %.1f s" % worst)
	for k: String in Trouble.KINDS.pudding: # a goose is no reason to go on foot, but a clock is
		get_off(g)
		free_at_.call(p.spots.porch)
		Trouble.start(g, k)
		if Trouble.ev.is_empty(): continue
		if not LET_GO.has(k): bad.call("nothing to say about " + k)
		s.now["tick"] = func(_dt: float) -> void: pass
		await use(s, THING)
		if on or Trouble.ev.is_empty(): bad.call("he got on with a clock running")
		s.now.erase("tick")
		await use(s, THING)
		watch(g, 0.1)
		if not on or not Trouble.ev.is_empty(): bad.call("%s kept him off it" % k)
	# off, saved, home without it, and it's come back
	get_off(g)
	if on or g.norb.pose == "ride" or not p.things.has(THING): bad.call("he can't get off")
	var at := Vector3(p.w - 6.0, 0, p.d - 12.0)
	_put_at(p, p.nearest_free(at), 0.0)
	_show(p)
	G.save(true)
	G.restore()
	if not built() or absf(float(box().x) - p.nearest_free(at).x) > 0.1: bad.call("it isn't where he left it")
	await g.go("basement", "room")
	if box().has("x") or not box().home: bad.call("nobody brought it home")
	await g.go("pudding", "porch")
	if not g.place.things.has(THING) or (g.place.things[THING].at as Vector3).distance_to(g.place.spots.porch) > 40.0: bad.call("it isn't at home")
	g.ui.fade(0.0, 0.0)
	# down the road to the farm, and back
	g.free_for = 1000.0
	get_on(g)
	leave(g)
	await s._travel("farm", g.get_place("farm").spots.keys()[0])
	watch(g, 0.1)
	if not on or box().place != "farm": bad.call("it didn't come along")
	# and there it stays, if he goes home
	get_off(g)
	if not g.place.things.has(THING): bad.call("it isn't at the farm")
	await g.go("pudding", "porch")
	if g.place.things.has(THING): bad.call("there are two of them")
	for k in 2: # a page of paint
		Purse.earn(g, 60)
		await _shop(s)
	print("BIKE: ", box())
