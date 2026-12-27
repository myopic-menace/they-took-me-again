class_name Back
extends RefCounted
## The woods behind Maple Street. There's nothing on his map there: it's drawn as he walks, and thirteen things get written
## on it as he finds them. A traffic light for deer, a drive-through with no road to it, a living room with no house. Some of
## it can be seen before it can be got to, and there are two short cuts, which only open from the far side.
## The place is in bk_places.gd, and what's in it in bk_props.gd.
##
## Extras.box("back"): been, saw {id: 1}, trod {"x,z": 1} (where he's walked, for the map), toll, plank, gate, cone, toys,
## polite (crossings on green), jay (on red), order (what's coming), due, book (pages read), signed, n_<id> (times used).

const PLACES := {"bk_woods": {"door": "in", "out": "bk_out", "zoom": 13.0, "cases": true}}
const NEWS := {"back": {"when": ["trust", 3], "in": "pudding", "thing": "bk_way", "say": ["There's a gap in the trees", "At the top of Spoon Lane, by the library. It's not on the map."], "c": "9ad07a"}}
const HATS := [["blazefedora", "Blaze Fedora", "It's what you wear in the woods, so nobody takes you for a deer. The DEER gave it to me.", "won"]]
const MEDALS := {"bk_all": ["Off My Own Map", "Thirteen things. All behind my house. I've been facing the wrong way.", "Find everything there is to find behind Maple Street."],
	"bk_toys": ["Collect All Six", "I've got the set. I'm not going to PLAY with them. ...I'm going to play with them.", "Get all six toys from the second window."],
	"bk_deer": ["Pedestrian Of The Year", "I waited. There was no car. There was no road. I waited.", "Cross with the deer ten times, on green."]}
const FACTS := [
	"Every deer in this county knows what a red light means. I've SEEN it. Ask a deer.",
	"A map's only a drawing of where somebody's been. So most of the world's a rumor.",
	["bk_woods", "Moss grows on the north side of a tree. That's where it does its filing."],
	["bk_woods", "A tree makes about half a million leaves. It drops them all. It learns nothing."],
	["bk_woods", "Sound carries in the woods. So do raccoons. They carry it off."],
	["bk_woods", "Trees talk to each other through the roots. It's the only network I'd trust."],
	["alone", "The first drive-through had a rope on a bell. Now it's a box. We've lost the bell."],
]

## What there is to find: [id, x, z, from how far, what he writes on the map, what the notice says, a rubbed out line about it]
const SIGHTS := [
	["parks", 69.6, 55.6, 7.0, "Parks sign (LIES)", "There's a parks department. There's a park.", ""],
	["light", 54.5, 58.0, 9.5, "Traffic light. For deer", "There's a line of deer at it. It's red. They're waiting.", "WEST: \"MIND THE LIGHT\""],
	["room", 36.0, 60.0, 8.0, "Living room. No house", "There's a lamp on. There's a show on. There isn't a house.", "WEST, PAST THE LIGHT: \"MAKE YOURSELF AT HOME\""],
	["menu", 76.0, 35.4, 8.0, "Drive-through. No drive", "I'm out of the woods. No. No, I'm not. They've got a menu.", "NORTH: \"FOOD\""],
	["window", 95.4, 54.0, 6.5, "The SECOND window", "There isn't a first one. I've looked for a first one.", "EAST OF THE FOOD: \"PLEASE PULL FORWARD\""],
	["box", 92.0, 18.4, 5.5, "A mailbox. It's hidden", "Somebody gets mail out here. Or somebody SENDS it.", "NORTH EAST: \"YOU'LL HAVE TO LOOK FOR IT\""],
	["toll", 60.6, 19.0, 8.0, "TOLL. $1", "It's a bridge. It wants a dollar. There's nobody IN it.", "NORTH: \"BRIDGE. HAVE YOUR DOLLAR READY\""],
	["truck", 23.4, 39.4, 17.5, "ICE CREAM???", "Its lights are on. There's no road in. There's no road out.", "OVER THE CREEK: \"ONE LEFT\""],
	["soda", 40.0, 13.8, 7.0, "Soda. Plugged into a tree", "It's cold. It's humming. The cord goes into a tree.", "NORTH WEST: \"COLD DRINKS\""],
	["car", 13.4, 13.4, 8.0, "Parked since 1974", "There's a tree growing up through it. There's a ticket for that.", "THE FAR CORNER: \"NO PARKING\""],
	["lawn", 47.6, 33.0, 5.0, "Lifeguard (on break)", "Somebody's watching the creek. In shifts.", "BY THE WATER: \"NO DIVING\""],
	["hydrant", 58.2, 76.8, 5.0, "Fire hydrant. For nobody", "The street's gone. It stayed. That's loyalty.", "SOUTH OF THE LIGHT: \"DOGS WELCOME\""],
	["gate", 8.0, 82.6, 6.0, "MY SHED. The back of it", "That's my shed. That's the back of my own shed.", "THE SOUTH WEST: \"PRIVATE. NORBERT'S\""],
]
const CELL := 3.0
const STOPS := [16.0, 2.0, 11.0] # how long it's red, then amber, then green

static var deer: Array = [] # {n, x, z, small}
static var lamps := {} # red, amber, green: the three of them
static var clock := 0.0
static var side := 0 # which side of the street they're on: 0 the east
static var waited := 0.0
static var crossing := "" # what it was showing when he stepped out
static var _deer_in: Place
static var _tune := 0.0
static var _note := -1
static var _step := 0.0
const TUNE := [0, 4, 7, 12, 7, 9, 7, 4, 5, 2, 4, -1] # the last one never comes
const ROADSIDE := [58.6, 49.8]


static func box() -> Dictionary: return Extras.box("back")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: Variant) -> void: box()[k] = v


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## How many things he's found. It only goes up.
static func found() -> int: return sub("saw").size()
static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool: return BackProps.prop(kind, m, o)
static func hat(which: String, m: Kit.Mesher, y: float) -> bool: return BackProps.hat(which, m, y)
static func medal(id: String) -> bool: return id == "bk_all" and found() >= SIGHTS.size() or id == "bk_toys" and num("toys") >= 6 or id == "bk_deer" and num("polite") >= 10
static func left() -> Array: return [["Things out back", found(), SIGHTS.size(), "Read the old parks sign, where the trails meet.", "There's a gap in the trees by the library."]]


static func place(key: String, p: Place) -> void:
	if key == "bk_woods": BackPlaces.build(p)


static func people(p: Place) -> void:
	if G.hero != "Norb": return
	if p.key == "pudding":
		if not p.things.has("bk_way"): _gap(p)
		_swap(p, "bk_gate2", "bk_gateback", 1.95, 20.6, {"open": num("gate")}, {"name": "A gate, behind the shed", "reach": 1.9})
		if num("cone") > 0 and not p.things.has("bk_cone"): p.put("bk_cone", 6.2, 35.0, 0, {}, {"id": "bk_cone", "name": "MY ice cream cone", "reach": 1.8})
	if p.key != "bk_woods": return
	_swap(p, "bk_gate", "bk_gate", 8.0, 82.6, {"open": num("gate")}, {"name": "The back gate" if num("gate") else "A gate, bolted", "reach": 2.0})
	_swap(p, "bk_truck", "bk_truck", 23.4, 39.4, {"bare": num("cone")}, {"name": "An ice cream truck", "reach": 2.9}, 90)
	_swap(p, "bk_toys", "bk_toys", 98.0, 56.4, {"n": num("toys")}, {"name": "COLLECT ALL SIX", "reach": 1.5}, 90)
	_bag(p)
	if num("toll"): _raise(p)
	else: BackPlaces.shut(p, "arm")
	if num("plank"): _lay(p)
	else: BackPlaces.shut(p, "plank")
	p.remove("bk_guest")
	if num("been") % 3 == 0 and num("been") > 0: p.put("bk_deer", 36.0, 58.15, 90, {"lie": true}, {"id": "bk_guest", "name": "Somebody asleep on the couch", "reach": 1.8, "free": true, "y": 0.42})
	_herd(p)


## At the top of Spoon Lane, by the library: a bit of worn grass, and somewhere for it to go.
static func _gap(p: Place) -> void:
	for q: Array in [[55.5, 23.0, 5.0], [1.95, 20.6, 3.2]]: # whatever tree's standing in the way of it
		for i in range(p._trees.size() - 1, -1, -1):
			var n: Node3D = p._trees[i]
			if is_instance_valid(n) and Vector2(n.position.x - q[0], n.position.z - q[1]).length() < q[2]:
				p.unblock(n)
				p._trees.remove_at(i)
				n.queue_free()
	p.put("bk_way", 55.5, 22.4, 0, {}, {"id": "bk_way", "name": "A gap in the trees", "reach": 2.0, "free": true})
	for q: Array in [[52.4, 22.0, 1.0], [50.6, 20.4, 1.2], [52.9, 19.4, 1.15], [58.6, 22.0, 0.95], [60.3, 20.6, 1.15], [58.3, 19.2, 1.2], [48.6, 21.6, 0.9], [62.2, 21.8, 0.85], [55.4, 16.6, 1.2]]: p.put("pine", q[0], q[1], 0, {"n": 0, "s": q[2]})
	var m := Kit.Mesher.new()
	var wob := FastNoiseLite.new()
	BackPlaces._stroke(m, 0.006, BackPlaces.bend([56.4, 36.4, 56.0, 32, 55.0, 27, 55.6, 22.4, 55.4, 18.5], 0, 0.8, wob), 0.0, Color("8a7a4e"), 12)
	var n := Kit.show(m.done())
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	p.add_child(n)


## The same thing in the same place, looking different.
static func _swap(p: Place, id: String, kind: String, x: float, z: float, o: Dictionary, use_: Dictionary, turn := 0.0) -> void:
	if p.things.has(id):
		if p.things[id].get("as", {}) == o: return
		p.remove(id)
	p.put(kind, x, z, turn, o, use_.merged({"id": id}))
	p.things[id]["as"] = o


static func _bag(p: Place) -> void:
	_swap(p, "bk_window", "bk_window", 95.4, 53.6, {"bag": 1 if ready_() else 0}, {"name": "The second window", "reach": 2.0})


static func ready_() -> bool: return num("order") > 0 and G.seconds >= float(box().get("due", 0.0))


static func _raise(p: Place) -> void:
	_swap(p, "bk_arm", "bk_arm", 60.4, 19.0, {"up": 1}, {"name": "The arm", "reach": 0.0, "free": true})
	if p.has_node("arm"): p.unblock(p.get_node("arm"))


static func _lay(p: Place) -> void:
	_swap(p, "bk_plank", "bk_plank", BackPlaces.CREEK_AT[0], BackPlaces.CREEK_AT[1], {}, {"name": "The plank", "reach": 0.0, "free": true})
	if p.has_node("plank"): p.unblock(p.get_node("plank"))


# ---------------------------------------------------------------- what he can do

static func verb(id: String) -> String:
	match id:
		"bk_way": return "Go through the gap"
		"bk_out": return "Go back to Maple Street"
		"bk_gate2": return "Go through to the woods" if num("gate") else "Try the gate"
		"bk_gate": return "Go home the short way" if num("gate") else "Pull back the bolt"
		"bk_parks": return "Read the sign"
		"bk_button": return "Push the button"
		"bk_speaker": return "Order something"
		"bk_menu": return "Read the menu"
		"bk_window": return "Take the bag" if ready_() else "Knock on the window"
		"bk_toll": return "Pay the toll" if num("toll") == 0 else "Say hello to the booth"
		"bk_soda": return "Press the button"
		"bk_tv": return "Watch some television"
		"bk_couch", "bk_chair": return "Sit down"
		"bk_door": return "Ring the bell"
		"bk_truck": return "Ring the last note" if num("cone") == 0 else "Take one"
		"bk_plank": return "Push it across"
		"bk_box": return "Open the mailbox"
		"bk_treecar": return "Read the tickets"
		"bk_meter": return "Look at the meter"
		"bk_guest": return "Whisper"
		"bk_cone": return "Admire it"
	return ""


static func wants(id: String) -> bool: return id == "bk_window" and ready_()


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not id.begins_with("bk_"): return false
	var n := num("n_" + id)
	if id not in ["bk_way", "bk_out", "bk_gate", "bk_gate2"]: put("n_" + id, n + 1)
	match id:
		"bk_way", "bk_gate2":
			if id == "bk_gate2" and num("gate") == 0:
				Sound.play("locked")
				g.bark(["There's a gate behind my shed. It's bolted. It's bolted on the OTHER side.", "I've lived here thirty four years. I've never bolted it. So who's bolted me?", "It opens from the back. So I've got to get to the back of my own back."][n % 3])
				put("n_" + id, n + 1)
			elif not s.cases_open(): g.bark("Not now. I'm in the middle of something. It's trees. Trees are patient.")
			else: await _in(s, "in" if id == "bk_way" else "gate")
		"bk_out":
			g.get_place("pudding").spots["bk_way"] = Vector3(55.5, 0, 23.8)
			await s._travel("pudding", "bk_way")
		"bk_gate":
			if num("gate") == 0:
				put("gate", 1)
				Sound.play("clunk")
				people(g.place)
				await g.talk([["Norb", "It's rusted. It's... there."], ["Norb", "That's MY shed. That's my dish. That's the back of my mother's laundry."], ["Norb", "I've been around the whole world, and it came out at my house."]])
				g.ui.toast("A short cut", "This gate's open now, from both sides.", Color("9ad07a"))
				G.save()
			else:
				g.get_place("pudding").spots["bk_gate2"] = Vector3(1.95, 0, 22.0)
				await s._travel("pudding", "bk_gate2")
		"bk_parks": await _sign(g, n)
		"bk_button":
			Sound.play("clunk", -6.0)
			if clock < STOPS[0] - 3.0: clock = STOPS[0] - 3.0
			g.bark(["I pushed it. They all looked at me. I think I'm the first one with a thumb.", "It says wait. I'm waiting. We're ALL waiting.", "You only have to push it once. I know that. I've pushed it once eight times."][n % 3])
		"bk_speaker": await _order(g, n)
		"bk_menu": g.bark(["\"A BAG.\" \"THE OTHER BAG.\" Three dollars. It doesn't say what's IN them. It's the most honest menu I've ever read.", "\"SOUP. HOLD OUT YOUR HANDS.\" I've got follow up questions.", "There's no road. There's no sign of a road. It says \"DRIVE-THROUGH\". I drove through a bush."][n % 3])
		"bk_window": await _window(g, n)
		"bk_toys": g.bark("\"COLLECT ALL SIX.\" Not \"please\". Not \"if you like\". I've had LETTERS like this." if num("toys") == 0 else "All six. In a row. Nobody can take this away from me. It's nailed down." if num("toys") >= 6 else "That's %d of them. They've left the gaps empty. On purpose. It's working." % num("toys"))
		"bk_toll": await _toll(g, n)
		"bk_soda":
			if G.seconds < float(box().get("soda", 0.0)): g.bark(["\"SOLD OUT.\" It's had one customer since 1987. It wasn't ready.", "It's thinking. The tree's gone a bit limp. I'll give them a minute."][n % 2])
			else:
				put("soda", G.seconds + 240.0)
				Sound.play("fizz")
				G.fizz = 1.0
				await g.talk([[["Norb", "It's cold. It's really cold. It's got BARK in it."], ["Norb", "...It's root beer. It's the most root it's ever been."]], [["Norb", "It didn't ask for money. The tree's paying."], ["Norb", "I said thank you to the tree."]]][n % 2])
		"bk_tv":
			var l: Array = TV[n % TV.size()]
			Sound.play("static", -10.0)
			await g.talk(l)
		"bk_couch":
			if g.place.things.has("bk_guest"): g.bark("It's taken. I'm not waking her up. She's got a crossing in the morning.")
			else: await _sit(g, COUCH[n % COUCH.size()])
		"bk_guest": g.bark(["She's asleep. She's got her feet up. Somebody's told her she can't have her feet up. Not me.", "I whispered \"good night\". Her ear moved. That's a yes."][n % 2])
		"bk_coffee":
			g.bark(["Two coasters. One ring that ISN'T on a coaster. So there's been an argument out here.", "There's a TV guide. It's this week's. It's got one show circled. It's called \"TREES\".", "There's a bowl of mints. I took one. I left a button. That's how a society works."][n % 3])
		"bk_door": await _door(g, n)
		"bk_truck": await _ice(g, n)
		"bk_plank":
			if num("plank"): return true
			put("plank", 1)
			Sound.play("thud")
			_lay(g.place)
			g.stage.shake = 0.3
			await g.talk([["Norb", "One. Two."], ["Norb", "HEAVE."], ["Norb", "...It landed the right way around. I'm going to say I did the math."]])
			g.ui.toast("A short cut", "There's a way over the creek now.", Color("9ad07a"))
			G.save()
		"bk_box": await _book(g)
		"bk_treecar": await _car(g, n)
		"bk_meter": g.bark(["It's still got time on it. Nine minutes. It's had nine minutes since 1974. It's DARING somebody.", "I put a penny in. It gave me a nod. I'm good till Thursday."][n % 2])
		"bk_cone":
			g.bark(["It's nine feet tall. It's fiberglass. It's not melting. Mrs. Hendershot's written that down.", "People slow DOWN for it. A car stopped, and a man asked for two scoops. I said, \"It's an EXHIBIT.\"", "I found that. I walked, and I found it, and it's mine."][n % 3])
		_:
			if not UpPlaces.says.has(id): return false
			var l: Array = UpPlaces.says[id]
			g.bark(l[n % l.size()])
	return true


static func _in(s: Story, spot: String) -> void:
	await s._travel("bk_woods", spot)
	put("been", num("been") + 1)
	if num("been") == 1:
		await s.g.talk([["Norb", "I drew a map of this town. It took me nine winters. It stops at the library."], ["Norb", "I thought that was the edge. I'd put \"EDGE\"."], ["Norb", "This isn't on it. NONE of this is on it. ...I'm going to need more place mats."]])
		s.g.ui.toast("The map's blank here", "It fills in as he walks. Have a look at it: %s" % Controls.key("map"), Color("9ad07a"))


## The parks department's sign: what's still to be found, half rubbed out. One line of it at a time.
static func _sign(g: Game, n: int) -> void:
	var l := SIGHTS.filter(func(q: Array) -> bool: return not sub("saw").has(q[0]) and q[6] != "")
	if l.is_empty():
		g.bark("I've seen all of it. I've rubbed out \"YOU WERE HERE\", and I've put \"SO WAS NORB\".")
		return
	var open := [["Norb", "\"PUDDING FALLS PARKS. %d THINGS TO SEE.\" We've got a parks department?" % SIGHTS.size()], ["Norb", "The map's faded. All that's left is \"YOU WERE HERE\". Past tense. That's CONFIDENT."]] if n == 0 else []
	var q: Array = l[n % l.size()]
	await g.talk(open + [["Norb", "There's a bit you can still read. %s." % q[6]]] + ([["Norb", "And one more, underneath. %s." % l[(n + 1) % l.size()][6]]] if l.size() > 1 else []))


const TV := [
	[["Norb", "It's a man. He's in the woods. He's watching television."], ["Norb", "What's HE watching?"], ["Norb", "...It's a man. In the woods."], ["Norb", "He's got a very nice coat."]],
	[["Norb", "It's the weather. For here. \"Trees, with a chance of trees.\""], ["Norb", "They've never been wrong. That's what BOTHERS me."]],
	[["Norb", "It's a cooking show. The host's a hand. It comes in from the side."], ["Norb", "It made an omelet. It took a bow."]],
	[["Norb", "It's the credits. I've been watching for four minutes. It's still the credits."], ["Norb", "\"Third Tree.\" \"Fourth Tree.\" \"Best Boy.\" ...Good for him."]],
]
const COUCH := [
	[["Norb", "I'll just sit down for a second. To investigate."], ["Norb", "...There's birds. There's a breeze. There's a lamp on."], ["Norb", "This is the best basement I've ever been in. They've just left off the house."]],
	[["Norb", "It's got a blanket. It's folded. Somebody's coming back."], ["Norb", "I'll leave it nicer than I found it. That's what THEY won't expect."]],
	[["Norb", "Mom'd like it out here."], ["Norb", "She'd want to know where the walls are. And then she'd bring a casserole."]],
]


static func _sit(g: Game, l: Array) -> void:
	Sound.play("creak", -8.0)
	G.nerve = 0.0
	await g.talk(l)


static func _door(g: Game, n: int) -> void:
	Sound.play("ding")
	match n % 4:
		0: await g.talk([["Norb", "It's a front door. It's got a mat. The mat says \"NOT YET\"."], ["Norb", "..."], ["Norb", "I'll come back."]])
		1: await g.talk([["Norb", "I rang the bell. Then I walked around the back, to see who'd answer."], ["Norb", "...It was me. I looked busy."]])
		2: await g.talk([["Norb", "The mat says \"NOW\"."], ["Norb", "No. It says \"NOT YET\". I had my foot on it."]])
		3: g.bark("Number twelve. There's no eleven. There's no street. The mailman must be in pieces.")


# ---------------------------------------------------------------- the drive-through

const FOOD := [["A bag ($3)", "One bag."], ["The other bag ($3)", "The OTHER bag."], ["Soup ($3)", "Soup. I've got my hands out."], ["(Just looking)", ""]]
const HELLO_ := [
	[["The Speaker", "WELCOME TO THE DRIVE-THROUGH. CAN I TAKE YOUR ORDER."], ["Norb", "Where are you?"], ["The Speaker", "NEBRASKA, SIR."], ["Norb", "Can you see me?"], ["The Speaker", "I CAN HEAR LEAVES, SIR."]],
	[["The Speaker", "WELCOME BACK, SIR. THE USUAL?"], ["Norb", "I've got a usual?"], ["The Speaker", "YOU'RE THE ONLY ONE WHO COMES, SIR. IT'S ALL THE USUAL."]],
	[["The Speaker", "HOW'S THE WEATHER THERE, SIR?"], ["Norb", "Trees."], ["The Speaker", "OH, THAT'S NICE. WE'VE GOT A LOT OF SKY."]],
	[["The Speaker", "IT'S MY BIRTHDAY, SIR."], ["Norb", "Happy birthday."], ["The Speaker", "THANK YOU, SIR. PLEASE PULL FORWARD."], ["Norb", "...I'd have got you something."]],
	[["The Speaker", "CAN I ASK YOU SOMETHING, SIR? WHAT'S IT LOOK LIKE?"], ["Norb", "What does what look like?"], ["The Speaker", "THE DRIVE-THROUGH."], ["Norb", "...It's the nicest one I've ever been to."], ["The Speaker", "OH, GOOD. I'D WONDERED."]],
]


static func _order(g: Game, n: int) -> void:
	if num("order") > 0:
		await g.talk([["The Speaker", "PLEASE PULL FORWARD TO THE SECOND WINDOW, SIR."], ["Norb", "Where is it?"], ["The Speaker", "AFTER THE FIRST ONE, SIR."]] if n % 2 else [["Norb", "Is it ready?"], ["The Speaker", "IT'S BEEN READY SINCE BEFORE YOU ASKED, SIR. THAT'S OUR PROMISE." if ready_() else "NEARLY, SIR. HE'S WASHING IT."]])
		return
	await g.talk(HELLO_[mini(num("orders"), HELLO_.size() - 1)] if n == 0 or num("orders") < HELLO_.size() else [["The Speaker", "GO AHEAD WHEN YOU'RE READY, SIR."]])
	g.lock()
	var i := await g.ask(FOOD.map(func(q: Array) -> String: return q[0]))
	g.hush()
	g.loose()
	if i == FOOD.size() - 1:
		await g.talk([["The Speaker", "TAKE YOUR TIME, SIR. I'M HERE TILL FIVE."]])
		return
	if not Purse.spend(3):
		await g.talk([["Norb", "I've got $%d. It's $3." % Purse.cash()], ["The Speaker", "THAT'S ALL RIGHT, SIR. HE'LL PUT IT ON YOUR TAB."], ["Norb", "Who will?"], ["The Speaker", "SECOND WINDOW, SIR."]])
	else: await g.talk([["Norb", FOOD[i][1]], ["The Speaker", "THAT'S A GOOD ONE, SIR. SECOND WINDOW."], ["Norb", "Where's the first window?"], ["The Speaker", "WE DON'T TALK ABOUT IT, SIR."]] if num("orders") == 0 else [["Norb", FOOD[i][1]], ["The Speaker", "SECOND WINDOW, SIR. MIND THE ROOTS."]])
	put("order", i + 1)
	put("orders", num("orders") + 1)
	put("due", G.seconds + 25.0)


const TOYS := ["a tiny truck", "a tiny him, in a visor", "a tiny saucer. It lights up", "a tiny traffic light", "a tiny bag, with a tinier bag in it", "a tiny me. In a tiny hat"]
const BITES := [["It's hot. It's crunchy. It's shaped like a leaf. I'm not asking.", "It's a sandwich. The bread's a sandwich, too."], ["It's fries. Somebody's cut every one of them the same length. With their hands.", "It's another bag. It's empty. ...He's got a sense of humor."], ["I held out my hands. It's in a cup. He just wanted to see if I'd DO it.", "It's soup. It's really good soup. There's an acorn in it. That's the garnish."]]


static func _window(g: Game, n: int) -> void:
	if num("order") == 0:
		g.bark(["There's a raccoon. He's got a visor. He pointed at a sign. \"PLEASE ORDER AT THE SPEAKER.\"", "He's looking at me. He's looking at my hands. I don't HAVE a receipt.", "He's washing a spoon. He's been washing it since I got here. That's a five star kitchen."][n % 3])
		return
	if not ready_():
		g.bark("He held up one finger. I think it's a finger. He's not done.")
		return
	var i := num("order") - 1
	put("order", 0)
	Sound.play("item")
	_bag(g.place)
	G.fizz = minf(1.0, G.fizz + 0.6)
	G.nerve = 0.0
	var l: Array = [["Norb", "He slid it across. He patted it. TWICE."], ["Norb", BITES[i][num("orders") % 2]]]
	if num("toys") < 6:
		put("toys", num("toys") + 1)
		l.append(["Norb", "And there's a toy. It's %s." % TOYS[num("toys") - 1]])
	await g.talk(l)
	if num("toys") <= 6 and num("got6") == 0:
		people(g.place)
		g.ui.toast("Toy %d of 6" % num("toys"), "It's on the shelf, by the second window." if num("toys") < 6 else "That's the set. He's put it on the shelf, in order.", Color("ffb070"))
		if num("toys") == 6:
			put("got6", 1)
			Purse.earn(g, 25, "There was an envelope behind the last one. \"TO OUR CUSTOMER.\"")
	G.save()


# ---------------------------------------------------------------- the bridge

static func _toll(g: Game, n: int) -> void:
	if num("toll"):
		g.bark(["\"GOOD FOREVER.\" I showed it my ticket. It's a booth. I like to be polite.", "Nobody's in there. The stool's still turning.", "There's a dollar in the tray. I put it there. Now somebody ELSE can be let through."][n % 3])
		return
	await g.talk([["Norb", "\"TOLL. ONE DOLLAR. EXACT CHANGE.\" There's nobody IN it."], ["Norb", "There's a tray. \"NEED A DOLLAR, TAKE A DOLLAR.\" There's a dollar in it. There's exactly one."]] if n == 0 else [["Norb", "One dollar. Or somebody else's."]])
	g.lock()
	var i := await g.ask(["Pay $1", "Use the dollar in the tray", "(Not yet)"])
	g.hush()
	g.loose()
	if i == 2: return
	if i == 0 and not Purse.spend(1):
		await g.talk([["Norb", "I don't HAVE a dollar. I've got a button, and a very good reason."], ["Norb", "...That's what the tray's for."]])
		i = 1
	put("toll", 1)
	Sound.play("ding")
	await g.talk([["Norb", "It went in the slot, and it said thank you. It said it in a bell."]] if i == 0 else [["Norb", "I took the dollar out of the tray. I put it in the slot. It came out of the bottom."], ["Norb", "...It landed in the tray."], ["Norb", "I think I've just seen how money works."]])
	Sound.play("creak")
	_raise(g.place)
	g.ui.toast("A ticket", "\"GOOD BOTH WAYS. GOOD FOREVER. PLEASE COME BACK.\"", Color("ffd24a"))
	G.save()


# ---------------------------------------------------------------- the truck

static func _ice(g: Game, n: int) -> void:
	if num("cone"):
		Sound.play("pop")
		G.fizz = minf(1.0, G.fizz + 0.3)
		G.nerve = 0.0
		g.bark(["\"TAKE ONE.\" I took one. It's mint. The freezer's plugged into nothing. I've stopped asking. I'm on mint.", "There's one left. There was one left LAST time. I'm not going to do the math.", "I said \"thank you\" into the hatch. It said it back. A bit later."][n % 3])
		return
	await g.talk([["Norb", "Its lights are on. The keys are in it. The moss is up to the hubcaps."], ["Norb", "It keeps playing the tune. It stops one note before the end. Every time. For years."], ["Norb", "There's a bell, on a string."]])
	g.lock()
	Sound.play("cn_pin", 0.0, pow(2.0, 12 / 12.0))
	if not g.robot: await g.get_tree().create_timer(0.7).timeout
	Sound.play("cn_pin", 0.0, pow(2.0, 0 / 12.0))
	if not g.robot: await g.get_tree().create_timer(0.5).timeout
	Sound.play("bell")
	put("cone", 1)
	people(g.place)
	g.stage.shake = 0.5
	Sound.play("thud")
	g.loose()
	await g.talk([["Norb", "...That's what it was WAITING for."], ["Norb", "And the cone came off. The big one. Off the roof."], ["Norb", "There's a tag on it. \"FOR WHOEVER FINISHES THE SONG.\""], ["Norb", "I'm going to need a bigger yard."]])
	g.ui.toast("The Big Cone", "It's nine feet tall. It's going on his front lawn.", Color("ffb0c0"))
	G.save()


# ---------------------------------------------------------------- the rest of it

const TICKETS := [
	[["Norb", "\"JUNE 4, 1974. PARKED FACING THE WRONG WAY.\" There's no road."], ["Norb", "\"JUNE 5. SAME.\" \"JUNE 6. SAME. ARE YOU ALL RIGHT?\""], ["Norb", "...That's a nice officer."]],
	[["Norb", "\"SPRING, 1981. THERE'S A TREE COMING UP. THOUGHT YOU SHOULD KNOW.\""], ["Norb", "\"FALL, 1990. YOU'VE GOT ACORNS. CONGRATULATIONS.\""]],
	[["Norb", "The last one's from last week. \"STILL HERE? ME TOO.\""], ["Norb", "It's signed. It's a B, and then it's rained on."], ["Norb", "I wrote underneath. \"ME AS WELL.\""]],
]


static func _car(g: Game, n: int) -> void:
	await g.talk(TICKETS[n % TICKETS.size()])
	if num("glove"): return
	put("glove", 1)
	await g.talk([["Norb", "The glove box is open. There's a glove in it. ONE. And there's an envelope. \"FOR THE METER.\""]])
	Purse.earn(g, 20, "It's all in dimes. From 1974. They're heavier.")


## The book in the mailbox. A page each time, and then his.
const PAGES := [
	[["Norb", "It's a guest book. In the woods. It goes back to 1961."], ["Norb", "\"LOVELY SPOT. DIDN'T SEE ANYBODY. WILL TELL NO ONE.\" That's Ms. Quill. She's drawn a little finger on a little lip."]],
	[["Norb", "\"7:14, a bird. 7:15, the same bird. 7:16, I had a sandwich.\" That's Mrs. Hendershot. She's on her day off."]],
	[["Norb", "\"NICE TREES. VERY REGULAR.\" ...I wonder who THAT is."]],
	[["Norb", "\"Good place to not talk. -- Gus.\" Under it, \"Yep. -- Gus.\" A YEAR later."]],
	[["Norb", "\"I was never here. -- Sheriff B.\" He's put the date. He's put the time."]],
	[["Norb", "\"Norbert would like it out here. I don't think he'd come. I'll bring a chair out, in case.\""], ["Norb", "..."], ["Norb", "That's Mom's handwriting."], ["Norb", "It got me in the eye. It's a pinecone. The forest's started THROWING things."]],
	[["Norb", "The next line's empty. There's a pen, on a string."], ["Norb", "\"I came. It's a good chair. -- N. Plunkett.\""], ["Norb", "\"P.S. There's a LOT wrong out here. I've started a list.\""]],
]


static func _book(g: Game) -> void:
	var n := num("book")
	if n >= PAGES.size():
		g.bark("There's one under mine. \"Glad you found it.\" It's not signed. The ink's different.")
		return
	put("book", n + 1)
	Sound.play("paper")
	await g.talk(PAGES[n])
	if n == PAGES.size() - 1:
		g.ui.toast("Signed", "He's in the book now, with everybody else.", Color("c8a0e8"))
		Purse.earn(g, 15, "Tucked in the back cover. \"FOR A SANDWICH ON THE WAY HOME.\"")
	G.save()


# ---------------------------------------------------------------- the light, and who's waiting at it

static func lit() -> String: return "red" if clock < STOPS[0] else "amber" if clock < STOPS[0] + STOPS[1] else "green"


static func _herd(p: Place) -> void:
	if _deer_in == p and not deer.is_empty() and is_instance_valid(deer[0].n): return
	_deer_in = p
	deer = []
	side = 0
	clock = 0.0
	crossing = ""
	lamps = {}
	for k: String in ["red", "amber", "green"]:
		lamps[k] = p.put("bk_signal", 57.7, 55.4, 0, {"on": k}, {"free": true})
		lamps[k].visible = k == "red"
	for i in 5:
		var n := Kit.prop("bk_deer", {"c": ["a87a50", "9a6a44", "b0845c", "a07048", "b88a60"][i], "horns": i == 2})
		n.scale = Vector3.ONE * [1.05, 0.95, 1.12, 0.98, 0.66][i]
		p.add_child(n)
		n.position = Vector3(ROADSIDE[0] + i * 1.65, 0, 57.0 + (i % 2) * 0.25)
		n.rotation.y = -PI / 2
		deer.append({"n": n, "i": i})


static func tick(g: Game, dt: float) -> void:
	if g.place.key != "bk_woods": return
	_step -= dt
	if _step <= 0.0:
		_step = 0.25
		_walked(g)
	_light(g, dt)
	_jingle(g, dt)
	if num("order") > 0 and ready_() and not g.place.things.bk_window.get("as", {}).get("bag", 0): _bag(g.place)


static func _walked(g: Game) -> void:
	var at := g.norb.position
	sub("trod")["%d,%d" % [floori(at.x / CELL), floori(at.z / CELL)]] = 1
	for q: Array in SIGHTS:
		if sub("saw").has(q[0]): continue
		var to := Vector3(q[1], 0, q[2])
		if at.distance_to(to) > q[3] or q[0] in ["truck"] and not g.place.clear(at, to): continue
		sub("saw")[q[0]] = 1
		Sound.play("clue")
		g.ui.toast("%d of %d: %s" % [found(), SIGHTS.size(), q[4]], q[5], Color("9ad07a"))
		if found() == SIGHTS.size(): Purse.earn(g, 50, "He's mapped the whole of it. The parks department owes him. They've paid.")
		return


static func _light(g: Game, dt: float) -> void:
	if _deer_in != g.place or deer.is_empty(): return
	var was := lit()
	clock = fmod(clock + dt, STOPS[0] + STOPS[1] + STOPS[2])
	var now := lit()
	var me := g.norb.position
	var near := me.distance_to(Vector3(54.5, 0, 58.0)) < 14.0
	if was != now:
		for k: String in lamps: lamps[k].visible = k == now
		if near: Sound.play("beep" if now == "green" else "tick", -8.0)
		if now == "green": side = 1 - side
	# they go over in single file, and turn round to wait again
	for d: Dictionary in deer:
		var n: Node3D = d.n
		var i: int = d.i
		var to := Vector3(ROADSIDE[0] + i * 1.65 if side == 0 else ROADSIDE[1] - i * 1.5, 0, 57.0 + (i % 2) * 0.25)
		var go := to - n.position
		var face := -PI / 2 if side == 0 else PI / 2
		if go.length() > 0.08 and not (now == "green" and clock - STOPS[0] - STOPS[1] < i * 0.55):
			n.position += go.normalized() * minf(go.length(), dt * 2.3)
			n.position.y = absf(sin(n.position.x * 3.2)) * 0.05
			face = atan2(go.x, go.z)
		elif crossing == "red": face = atan2(me.x - n.position.x, me.z - n.position.z) # they all look
		n.rotation.y = lerp_angle(n.rotation.y, face, minf(1.0, dt * 6.0))
		var by := me - n.position
		by.y = 0.0
		if by.length() < 0.62 and by.length() > 0.01: g.norb.position = g.place.slide(me, by.normalized() * dt * 2.4)
	var street := BackPlaces.STREET
	var on := me.x > street.position.x + 0.2 and me.x < street.end.x - 0.2 and me.z > street.position.y and me.z < street.end.y
	if near and not on and absf(me.x - 54.5) < 8.0 and now != "green": waited += dt
	if on and crossing == "":
		crossing = now
		if now == "red" and waited < 60.0:
			put("jay", num("jay") + 1)
			g.bark(["They're all LOOKING at me.", "It's red. I know it's red. There's no car. ...They're still looking.", "The little one shook its head. I'm setting an example."][(num("jay") - 1) % 3])
	elif not on and crossing != "":
		if crossing == "green" and waited > 1.5: _crossed(g)
		crossing = ""
		waited = 0.0


static func _crossed(g: Game) -> void:
	put("polite", num("polite") + 1)
	var n := num("polite")
	if n < 3: g.bark(["Green. We all went. Nobody pushed. That's the best line I've ever been in.", "The one with the antlers nodded at me. I nodded back. We're colleagues."][n - 1])
	elif n == 3:
		if "blazefedora" not in G.owned:
			g.story._new_hat("blazefedora")
			g.bark("It was on the antlers. She held it OUT to me. I think I've been deputized.")
	elif n % 4 == 0: g.bark(["Six of us. One light. No cars. It's civilization.", "I looked both ways. They looked both ways. We've all had the same teacher."][n % 8 / 4])


const CONE := Vector3(23.4, 0, 39.4)
## It plays by itself, over there, with the end missing.
static func _jingle(g: Game, dt: float) -> void:
	if num("cone") > 0: return
	var far := g.norb.position.distance_to(CONE)
	if far < 24.0: Sound.aside(1.2 - far / 24.0)
	_tune -= dt
	if _tune > 0.0: return
	if far > 24.0:
		_tune = 1.0
		return
	_note += 1
	if _note >= TUNE.size() or TUNE[_note] < 0:
		_note = -1
		_tune = 7.0
		return
	_tune = 0.3
	Sound.from(CONE, "cn_pin", -10.0 - far * 0.7, pow(2.0, TUNE[_note] / 12.0))


# ---------------------------------------------------------------- the map

static func notes() -> Array:
	var l: Array = []
	for q: Array in SIGHTS:
		if sub("saw").has(q[0]): l.append([q[1], q[2] - 1.0, q[4]])
	return l


## Where he's walked, and the water he's seen. Nothing else is on it.
static func sketch(a: Atlas) -> void:
	var trod := sub("trod")
	var at := func(k: String) -> Vector2: return Vector2(int(k.get_slice(",", 0)) + 0.5, int(k.get_slice(",", 1)) + 0.5) * CELL
	var c: Array = BackPlaces.CREEK
	for i in range(0, c.size() - 3, 2):
		var from := Vector2(c[i], c[i + 1])
		var to := Vector2(c[i + 2], c[i + 3])
		for j in 4:
			var p := from.lerp(to, j / 4.0)
			var q := from.lerp(to, (j + 1) / 4.0)
			if trod.keys().any(func(k: String) -> bool: return at.call(k).distance_to(p) < 9.0): a.sheet.draw_line(a.spot(p.x, p.y), a.spot(q.x, q.y), Color("9ab8c8"), a.k * 3.6)
	for k: String in trod:
		var me: Vector2 = at.call(k)
		a.sheet.draw_circle(a.spot(me.x, me.y), a.k * 1.3, Color("c8b48c"))
		for d: Vector2i in [Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, -1)]:
			if trod.has("%d,%d" % [int(k.get_slice(",", 0)) + d.x, int(k.get_slice(",", 1)) + d.y]): a.sheet.draw_line(a.spot(me.x, me.y), a.spot(me.x + d.x * CELL, me.y + d.y * CELL), Color("c8b48c"), a.k * 2.4)


## Goes in, finds the lot, uses everything twice, and goes home the short way.
static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: out back, " + t)
	box().clear()
	Purse.earn(g, 60)
	await g.go("pudding", "porch")
	for id: String in ["bk_way", "bk_gate2"]:
		if not g.place.things.has(id): return bad.call("no %s" % id)
		if g.place.path(g.norb.position, g.place.things[id].at).is_empty(): bad.call("can't walk to %s" % id)
	await s.use("bk_gate2")
	if G.place != "pudding": bad.call("the gate wasn't bolted")
	await s.use("bk_way")
	if G.place != "bk_woods": return bad.call("he didn't get there")
	var p := g.place
	var can := func(id: String) -> bool:
		var q := p.path(p.spots["in"], p.things[id].at)
		return not q.is_empty() and q[-1].distance_to(p.things[id].at) <= float(p.things[id].reach)
	for id: String in ["bk_parks", "bk_button", "bk_tv", "bk_couch", "bk_door", "bk_speaker", "bk_window", "bk_toll", "bk_box", "bk_gate", "bk_lawn"]:
		if id != "bk_lawn" and not can.call(id): bad.call("can't get to %s at first" % id)
	if can.call("bk_truck"): bad.call("he can get to the truck for nothing")
	await s.use("bk_toll")
	if num("toll") == 0: # it's the third answer, sometimes
		put("toll", 1)
		_raise(p)
	for id: String in ["bk_truck", "bk_soda", "bk_treecar", "bk_plank", "bk_lawn"]:
		if not can.call(id): bad.call("can't get to %s after the bridge" % id)
	var long := p.path(p.spots["truck"], p.spots["bank"]).size()
	await s.use("bk_plank")
	if p.path(p.spots["truck"], p.spots["bank"]).size() > long / 3: bad.call("the plank's no shorter")
	for round_ in 4:
		for id: String in p.things.keys():
			if id.begins_with("bk_") and id not in ["bk_out", "bk_gate", "bk_speaker", "bk_arm", "bk_plank"] and p.things.has(id): await s.use(id)
	if num("cone") == 0: bad.call("the truck kept its cone")
	for i in 7:
		put("order", 1 + i % 3)
		put("due", 0.0)
		put("orders", i)
		_bag(p)
		if not wants("bk_window"): bad.call("nobody says the bag's ready")
		await s.use("bk_window")
	if not medal("bk_toys"): bad.call("%d toys" % num("toys"))
	for i in HELLO_.size() + 1:
		put("orders", i)
		put("order", 0)
		await s.use("bk_speaker")
	for q: Array in SIGHTS:
		g.norb.position = p.nearest_free(Vector3(q[1], 0, q[2] + 2.0))
		_walked(g)
	if not medal("bk_all"): bad.call("found %d of %d" % [found(), SIGHTS.size()])
	for q: Array in SIGHTS: if notes().filter(func(o: Array) -> bool: return o[2] == q[4]).is_empty(): bad.call("nothing on the map for " + q[0])
	# over with the deer, ten times, and once when he shouldn't
	for i in 10:
		clock = 1.0
		g.norb.position = Vector3(59.5, 0, 60.0)
		for k in 30: _light(g, 0.1)
		clock = STOPS[0] + STOPS[1] + 0.1
		for x: float in [56.0, 54.0, 50.0]:
			g.norb.position = Vector3(x, 0, 60.0)
			_light(g, 0.05)
	if not medal("bk_deer") or "blazefedora" not in G.owned: bad.call("crossed %d times" % num("polite"))
	clock = 0.0
	g.norb.position = Vector3(54.0, 0, 60.0)
	_light(g, 0.05)
	if num("jay") != 1: bad.call("nobody minded")
	await s.use("bk_gate")
	await s.use("bk_gate")
	if G.place != "pudding": bad.call("the gate doesn't go home")
	if not g.place.things.has("bk_cone"): bad.call("there's no cone on the lawn")
	await s.use("bk_cone")
	await s.use("bk_gate2")
	if G.place != "bk_woods": bad.call("the short cut only works once")
	await s.use("bk_out")
	if G.place != "pudding": bad.call("no way out")
	# after a save, it's all as he left it
	G.extra["back"] = JSON.parse_string(JSON.stringify(box()))
	var again: Place = Places.make("bk_woods")
	people(again)
	again._mark_paths()
	if again.path(again.spots["truck"], again.spots["bank"]).size() > long / 3: bad.call("the plank's gone back up after a save")
	again.free()
	print("OUT BACK all right")


## For the list of what there is to do today.
static func todo() -> Dictionary:
	return {"id": "bk", "kind": "town", "words": "Find something NEW past the edge of town.", "at": "Past the last house. Bring a pencil.", "n": found(), "can": Pace.open("back") and found() < SIGHTS.size(),
		"to": ["bk_woods", "bk_parks"] if G.place == "bk_woods" else ["pudding", "bk_way"], "name": "the way out of town",
		"mom": [[["Norb", "I went past the last house today."], ["Mom", "Did you have your coat on?"], ["Norb", "I had two."]], [["Norb", "There's more of it, Mother. Out there."], ["Mom", "There always was, hon."]]]}
