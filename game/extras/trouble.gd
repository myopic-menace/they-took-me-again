class_name Trouble
extends RefCounted
## Things that turn up while he's on his way somewhere else: a goose with somebody's pie, a cheese that's got away, a power cut.
## One at a time, minutes apart, only out of doors, and never on a mission. He can help, or he can walk on: it sorts itself out,
## and Mrs. Hendershot will have written it down.
## Whatever wants something of him has the yellow arrow over it, and for as long as it's there, a box in the corner says what
## (says(), below). A new kind needs both.

const NEWS := {"trouble": {"when": ["card", 2], "in": "pudding", "say": ["Watch your step", "People get in trouble in this town. I can help, or walk on."], "c": "ffb070"}}
const MEDALS := {"trouble": ["Neighborhood Watch", "I didn't go looking for it. It came down the road.", "Sort out ten bits of trouble in the street."]}

## A goose has got it: [whose, what, what they shout, what he says, what they say when it's back]
const GOOSE := [
	["Otis", "the black queen", "That goose has got the QUEEN!", "It's got the queen. It's three moves from winning.", "It played her on a bench. ...That's mate. That's mate in one. I never saw it."],
	["Gladys", "the fire bell", "It's got the BELL! That's the whole ALARM!", "It's ringing it. It's ringing it for itself.", "It rang it eleven times, son. I went to eleven fires. There was one duck, and he was fine."],
	["Wanda", "a pie", "SUGAR! That goose has got a PIE!", "It's got the pie by the rim. It's a professional.", "It's got a beak mark in it. I'll call it \"rustic\". That's another fifty cents."],
	["Sheriff Buckley", "the Sheriff's badge", "Officer down! Badge down! BADGE!", "It's got a badge. It's got more AUTHORITY than me.", "Thank you, son. It made two arrests. They're both good ones."],
	["Mrs. Hendershot", "the binoculars", "NORBERT! It's got my EYES!", "It's looking at me through them. It's looking at me CLOSE UP.", "It's been watching the street with them, Norbert. It's left them on a better setting."],
	["Kiran", "a remote control", "Dude! The goose has got the REMOTE!", "Every TV in the window's gone to channel nine. It LIKES channel nine.", "Aw, thanks, man. It taped something. I'm going to leave it on there."],
	["Ms. Quill", "a library book", "That is a REFERENCE copy!", "\"Birds Of The World.\" It's gone straight to the index.", "It's turned down a page, Mr. Plunkett. It's the page with itself on it."],
	["Dot", "the restroom key", "Hey! That's the only KEY!", "It's got the restroom key. It's got the hubcap too.", "Took you long enough. There's a man in there. He's been very calm."],
	["Mom", "a clean pair of underpants", "Sweetie! It's got your UNDERPANTS!", "Those are the rocket ones. EVERYBODY can see the rocket ones.", "I'll wash them again, hon. Wave to the people, they've been worried."],
	["Desmond", "the key to room six", "Not THAT key! Any key but that key!", "It\'s got the key to room six. It\'s checking in.", "It\'s had it copied. I can tell. There\'s a feather in the lock."],
	["Ranger Pip", "the ranger\'s hat", "My HAT! That\'s federal PROPERTY!", "It\'s wearing it. It looks more like a ranger than the ranger.", "It gave a tour while it had it. They tipped."],
	["The Mattress King", "the crown", "MY CROWN! SEIZE THAT BIRD!", "It\'s got the crown. By LAW, we may all have to do what it says.", "It has passed two decrees. I\'m keeping the one about naps."],
	["Ranger Peg", "a clipboard", "That\'s the goose COUNT! It\'s got the goose COUNT!", "It\'s got the list of all the geese. It\'s DESTROYING the evidence.", "It\'s crossed itself off. Well. I\'m not going to argue with it."],
	["Chuck", "a spoonful of the butter cow", "It\'s got an EAR! That took me a WEEK!", "That\'s an ear. That\'s an ear made of butter. It\'s running down its chin.", "I\'ll put it back on. She\'ll hear a bit like butter for a while."],
	["Nan", "a prize jar of jam", "That\'s my BLUE RIBBON! That\'s the JAM!", "It\'s got the jam. It\'s left the ribbon. It\'s only here for the jam.", "There\'s none left in it, dear. But the lid\'s all right. The lid was second place."]]
## It's rolling away: [whose, what, its shape, how big, colour, what they shout, what he says when he's stopped it, when he hasn't]
const ROLL := [
	["Odell", "a watermelon, on special", 0.4, 0.5, "4a8a3a", "Welcome to... STOP THAT MELON!", "I've got the melon. It said nothing. It's got a barcode.", "It went right down the hill, son. We've marked it down. It was already marked down."],
	["Noreen", "a drum out of a dryer", 0.5, 0.6, "a8b0b4", "That's number THREE! It's gone on SPIN!", "It's still warm. There's a sock in it. ...It's mine.", "It's gone to live on its own. They do, once they've had a taste of outside."],
	["Wanda", "a wheel of cheese", 0.42, 0.3, "e8b83a", "It's the CHEESE! Somebody stop the CHEESE!", "I've got it. It's got a pulse. No, that's mine.", "It went out past the town line. It's somebody else's cheese now."],
	["Dot", "a tire", 0.4, 0.24, "2a2a2e", "TIRE! That's a loose TIRE!", "Stopped it. With my stomach. It's a good stomach for it.", "It's gone. It was going faster than the car it came off."],
	["Kiran", "a very big speaker", 0.38, 0.4, "3a3a44", "The subwoofer! It's got AWAY from me, man!", "It's still playing. I can feel it in my teeth.", "It's still going. You can hear it. You can hear it in Indiana."],
	["Ms. Quill", "a globe", 0.42, 0.7, "4a8ab8", "Stop the WORLD, Mr. Plunkett!", "I've stopped the world. I'd like it WRITTEN DOWN that I stopped the world.", "The world got away from me. It happens to everybody."],
	["Sheriff Buckley", "a giant donut", 0.45, 0.28, "d88a9a", "That's EVIDENCE! That's delicious evidence!", "It's three feet across. It's from a SHOP WINDOW. I've measured the hole, for science.", "It went right through the middle of town. It had a hole for it."],
	["Mom", "a roast ham", 0.3, 0.44, "c87a6a", "NORBERT! It's the HAM! It's got LOOSE!", "I've got the ham, Mother. It put up a fight.", "Tell Mom the ham died doing what it loved. Leaving."],
	["Gus", "a hay bale", 0.6, 0.7, "d8b850", "Bale\'s off.", "It\'s like being hugged by a field.", "Bale\'s gone. It\'ll come back. They know where they live."],
	["The Mattress King", "a rolled up mattress", 0.5, 1.2, "e8e4f0", "A QUEEN SIZE IS FLEEING THE KINGDOM!", "It\'s SO SOFT. I\'ve been run over, and I feel rested.", "It got away. Somewhere out there, somebody\'s going to have a very good night."],
	["Desmond", "a barrel of pickles", 0.42, 0.7, "7a5a3a", "It\'s the breakfast! The breakfast\'s rolling OFF!", "I\'ve saved breakfast. It\'s eleven gallons. It\'s all brine.", "It\'s gone. There\'s no breakfast. There\'s a smell, where breakfast was."],
	["Ranger Peg", "a canoe barrel", 0.42, 0.7, "4a7a5a", "Loose barrel! It isn\'t meant to float on LAND!", "I\'ve caught a boat. On a path. I don\'t even fish.", "It rolled into the trees. A raccoon\'s got it. He\'s got plans for it."],
	["Chuck", "a tub of butter", 0.45, 0.6, "f0d870", "That\'s the cow\'s BACK END! Stop it!", "It\'s eighty pounds of butter. I\'ve never been so happy.", "It\'s gone. It left a trail. People are following it with toast."],
	["Nan", "a prize pumpkin", 0.46, 0.75, "e0782a", "The PUMPKIN! It\'s going for the GATE!", "It weighs more than me. It\'s got a better RIBBON than me.", "It went out through the gate. It didn\'t even stop for the photograph."]]
## Blown all over the road: [whose, what, what they shout, what he says, thanks]
const PAPER := [
	["Marlene", "the bank statement", "That's the STATEMENT! That's the only ONE!", "\"$1.12.\" \"$1.12.\" \"$1.12.\" It's nineteen years of $1.12. It's a good, STEADY number.", "Every penny. I counted them twice, dear. It took no time at all."],
	["Monty", "the script", "Sir! That's the SCRIPT! That's the only COPY!", "\"PAGE ONE. AAAAAAAAH.\" \"PAGE TWO. (More quietly.) AAAH.\"", "All ninety pages, sir. You've put them back in a different order. It's a comedy now."],
	["Mom", "coupons", "My COUPONS! That's forty cents a PIECE!", "They're expired. Some of them expired before I was born. Save them all.", "You're a good boy. That's nine dollars off a ham."],
	["Mrs. Hendershot", "the notes on everybody", "Don't read them, Norbert! Just pick them UP!", "\"Plunkett, N. Same robe.\" \"Plunkett, N. SAME ROBE.\" There's a lot of me.", "There were thirty. There are twenty nine. I'll know which, Norbert."],
	["Sheriff Buckley", "parking tickets", "Tickets! Those are LIVE tickets, son!", "This one's for a horse. This one's for a man, standing.", "Much obliged. You can keep one. It's yours. It's for the cape."],
	["Ms. Quill", "the card catalog", "That's \"M\" to \"P\"! That's most of HISTORY!", "\"Moon, see also Cheese.\" I KNEW it. It's on a card.", "They're in a new order. I rather like it. I'll never find anything again."],
	["Kiran", "flyers", "Dude, no! It's four hundred FLYERS!", "\"SALE. SOME THINGS. SOME MONEY.\" That's good writing.", "Thanks, man. It's fine. That's, like, how they're meant to work."],
	["Desmond", "the guest book", "The guest book! That\'s everybody who\'s ever PANICKED here!", "\"J. Smith.\" \"J. Smith.\" \"A Smith, J.\" It\'s one guy.", "There\'s one missing. It\'s the one I\'d have liked to be missing."],
	["Ranger Pip", "the maps", "The trail maps! People will be FOUND!", "It\'s a map of a rock. There\'s an arrow. \"ROCK.\"", "Thank you. Three people have come back already. They\'d been following an ad."],
	["Ranger Peg", "the fishing permits", "Permits! Nobody move! Especially the FISH!", "There\'s one made out to a fish.", "All there. The fish\'s permit has expired. I\'ll have to have a word."],
	["Nan", "the recipe cards", "My recipes! Don\'t let anybody READ them!", "\"Step one. Buy a pie.\" ...Nan. NAN.", "You didn\'t read any, did you, dear? You\'ve got a look on you."],
	["Gus", "a year\'s milk labels", "Labels.", "\"MILK.\" \"MILK.\" \"MILK.\" \"MILK?\" He wasn\'t SURE about that one.", "Obliged. I\'d have had to guess."]]
## What can happen where, and the open stretch that things roll along: [z, how far east it goes].
const LATE := ["goose", "roll", "power", "cow"] # nobody holds a parade at three in the morning
const KINDS := {"pudding": ["goose", "roll", "paper", "duchess", "power", "cow", "row", "tourist", "parade", "balloon"], "farm": ["roll", "chicks", "paper"], "east": ["goose", "roll", "paper"], "lake": ["goose", "roll", "paper", "balloon"], "fair": ["goose", "roll", "paper", "chicks", "parade", "balloon"], "up_town": ["goose", "roll", "paper", "parade"]}
const LINES := {"pudding": [[38.9, 118], [66.9, 118]], "farm": [[43.0, 66]], "east": [[30.5, 98]], "lake": [[48.0, 76]], "fair": [[24.0, 80]], "up_town": [[58.4, 112]]}
## Where there's a fuse box. It's the nearest.
const FUSES := [[63.0, 43.2], [22.4, 43.2], [89.0, 43.2], [43.0, 64.2], [84.0, 63.4]]
const COLD := ["Cold.", "Nothing here. Nothing that'll ADMIT to it.", "Cold. There's a cold spot. No, that's just a draft.",
	"Cold. I've been colder. I've been in the walk-in freezer.", "No dog. That's what they'd SAY, though, isn't it.", "Cold. I can feel her not being here.", "I called her. A trash can looked up. Cold.", "Cold as a Tuesday."]
const WARM := ["Warm. Something sniffed.", "Warmer. I can smell Biscuit.", "There's a pant. Not a pair. One pant.", "Warm. The air's got a wag in it.", "Warmer. A leaf just got SAT on.", "Warm. That's drool. That's floating drool."]
const HOT := ["HOT. She's right here.", "Something licked my ankle.", "Hot. HOT. There's a tail. I heard a tail.", "BOILING. Something leaned on me.", "Hot! There's a cold nose! That's how you KNOW it's hot!"]

const FACTS := ["A rolling stone gathers no moss. A rolling CHEESE gathers a crowd.", "There's a town in Spain where they throw tomatoes at each other for one hour a year. The rest of the year they just have to be neighbors.", "A goose can fly over the Himalayas. It's got a choice of the whole WORLD, and it comes here to look at me.",
	"You can lead a cow upstairs, but not down. That's how you end up with an upstairs cow.", "Paper cuts hurt because paper's MADE of tiny saws. It's the trees. They remember."]

static var ev := {} # what's going on now. It isn't saved: it's over by the time he's back


static func box() -> Dictionary: return Extras.box("trouble")
static func num(k: String) -> int: return int(box().get(k, 0))


static func people(_p: Place) -> void: _over()


const COW := "tb_cow"
const HOME := Vector3(2.0, 0, 40.0) # where the farm road goes off, by the sign for it


## What's going on, and what to do about it, for the box in the corner: [what, how], or nothing.
static func says() -> Array:
	var g: Game = ev.get("g")
	if ev.is_empty() or not is_instance_valid(g) or ev.at != g.place or G.hero != "Norb" or G.special != "": return SmallGuest.says()
	match ev.kind:
		"goose":
			if ev.has("friend"): return ["The goose is here", "Stand still. It's coming to you."]
			return ["A goose has got %s" % ev.q[1], "It's out of breath. Grab it now!" if ev.has("rest") else "Chase it until it's tired, then grab it."]
		"roll": return ["Runaway: %s" % ev.q[1], "Get in front of it, and it'll stop."]
		"paper": return ["It's windy: %s" % ev.q[1], "Walk over the sheets to pick them up. %d of 10." % ev.got]
		"chicks": return ["The hens are out", "Walk right into them to catch them. %d of 5." % ev.got]
		"duchess": return ["Duchess has slipped her leash", "She's invisible. Walk to where the paw prints are."]
		"power": return ["The power's out", "Open the town's fuse box, under the yellow arrow."]
		"cow": return ["There's a cow in the road", "Lead her west on Maple Street, to the farm sign by our house. Don't run." if ev.with else "She's one of Gus's. Walk up to her, and lead her home."]
		"row": return ["%s and %s are shouting" % [ev.q.a, ev.q.b], "Talk to %s, and hear what it's about." % ev.q.a]
		"tourist": return ["A lost tourist", "Talk to him. He wants to know the way."]
		"parade": return ["A parade", "Get in behind the last one, and keep up."]
		"balloon": return ["A loose balloon", "Stand under it. Every so often it dips."]
	return ["", ""]


## Where on the map that is, and what's written by it. [] for what's on its way somewhere else.
static func spot() -> Array:
	if ev.is_empty() or says()[0] == "": return []
	match ev.kind:
		"cow": return [HOME, "COW GOES HERE"] if ev.with else [ev.n.position, "COW"]
		"power": return [ev.at.things["tb_fuse"].at, "FUSE BOX"] if ev.at.things.has("tb_fuse") else []
		"tourist": return [ev.p.position, "TOURIST"] if is_instance_valid(ev.p) else []
		"row": return [ev.at.folk[ev.q.a].position, "SHOUTING"] if ev.at.folk.has(ev.q.a) else []
	return []


## She's something he can use until she's on her way.
static func _tie(on: bool) -> void:
	var p: Place = ev.at
	ev.with = on
	if on: p.things.erase(COW)
	elif not p.things.has(COW): p.add_thing(COW, ev.n, "One of Gus's cows", "", 2.0)
	(ev.n.get_node("mark") as Node3D).visible = not on # and then it's over where she's going
	(ev.home as Node3D).visible = on


static func _over() -> void:
	for n: Variant in ev.get("nodes", []):
		if is_instance_valid(n): n.queue_free()
	var g: Game = ev.get("g")
	if is_instance_valid(g) and is_instance_valid(ev.at) and g.place:
		for id: String in ["tb_fuse", COW]: # he may be somewhere else by now, and that street's still there when he's back
			if ev.at.things.has(id): ev.at.remove(id)
		if ev.kind == "tourist" and g.place.folk.has("The Tourist"): g.place.drop("The Tourist")
		if ev.kind == "power": g.stage.relight()
		if ev.kind == "row": Astir.box()["furnished"] = -1
	ev = {}


static func free_(g: Game) -> bool:
	return g.life.place != null and not Bike.on and not Chase.on() and G.hero == "Norb" and G.special == "" and Pace.open("trouble") and KINDS.has(g.place.key) and g.story.cases_open() and g.place.inside < 0 \
		and g.guards.is_empty() and not g.story.now.get("no_cases", false) and not g.story.now.has("tick") and not g.story.now.has("horde")


static func tick(g: Game, dt: float) -> void:
	if not ev.is_empty():
		if ev.g != g or ev.at != g.place: return _over()
		_go(g, dt)
		return
	if g.robot or not free_(g) or Pace.hush(g.story) or G.seconds - g.story.since < 20.0: return # not on top of the next bit of story
	if not box().has("next"): box()["next"] = G.seconds + 70.0
	if G.seconds < float(box().next) or g.ui.toasts.get_child_count() > 0: return
	box()["next"] = G.seconds + randf_range(250.0, 420.0)
	var had: Array = box().get("had", [])
	var late := Hours.dark(G.hour) and Hours.whole()
	var all: Array = KINDS[g.place.key].filter(func(k: String) -> bool: return k in LATE or not late)
	if all.is_empty(): return
	var l: Array = all.filter(func(k: String) -> bool: return k not in had and (k != "row" or not Astir._list("rows").is_empty()) and (k != "cow" or g.norb.position.x > 14.0 and g.norb.position.x < 126.0)) # it's no fun to lead her right across town
	if l.is_empty():
		l = all.filter(func(k: String) -> bool: return k not in ["row", "cow"])
		for k: String in all: if k != "row": had.erase(k)
	var k: String = l.pick_random()
	had.append(k)
	box()["had"] = had
	start(g, k)


static func _whose(g: Game, l: Array) -> Array:
	var used: Array = box().get("used", [])
	var here := l.filter(func(q: Array) -> bool: return g.place.folk.has(q[0]))
	var new := here.filter(func(q: Array) -> bool: return q[1] not in used)
	if new.is_empty():
		for q: Array in here: used.erase(q[1])
		new = here
	if new.is_empty(): return []
	var q: Array = new.pick_random()
	used.append(q[1])
	box()["used"] = used
	return q


static func start(g: Game, kind: String) -> void:
	ev = {"kind": kind, "g": g, "at": g.place, "t": 0.0, "limit": 80.0, "nodes": [], "say": 0.0, "won": false}
	var me := g.norb.position
	var p := g.place
	match kind:
		"goose":
			ev.q = _whose(g, GOOSE)
			if ev.q.is_empty(): return _over()
			var b := g.life._beast("goose", g.life._near(6.0))
			var m := Kit.Mesher.new()
			m.ball(Vector3(0, 0.84, 0.5), Vector3(0.13, 0.07, 0.13), Color("e8c070")).ball(Vector3(0, 0.89, 0.5), Vector3(0.1, 0.04, 0.1), Color("c85a5a"))
			b.n.add_child(Kit.show(m.done()))
			ev.b = b
			_mark(b.n, 1.45)
			ev.breath = 2.4
			ev.nodes.append(b.n)
			if Grapevine.num("goose") >= 5 and not Grapevine.box().has("friend"): # it's come to see him
				ev.friend = true
				Sound.play("honk")
				announce("The goose is here", "It isn't running. It's looking for somebody.")
				g.bark("It's seen me. It's coming over. It's got something in its beak.")
				return
			Sound.play("honk")
			_shout(g, ev.q[2], "A goose has got %s" % ev.q[1], "Run it down. It's fast, but it's got no stamina.")
		"roll":
			ev.q = _whose(g, ROLL)
			if ev.q.is_empty(): return _over()
			var line: Array = LINES[p.key][0]
			for q: Array in LINES[p.key]:
				if absf(q[0] - me.z) < absf(line[0] - me.z): line = q
			ev.end = float(line[1]) - 2.5
			ev.way = 1.0 if me.x < line[1] / 2.0 else -1.0
			var n := Node3D.new()
			var m := Kit.Mesher.new()
			var r: float = ev.q[2]
			var c := Color(ev.q[4] as String)
			if ev.q[1] == "a globe": m.ball(Vector3.ZERO, Vector3(r, r, r), c).ball(Vector3(0.1, 0.12, 0.08), Vector3(r * 0.86, r * 0.7, r * 0.86), Color("6aa05a"))
			else:
				m.cyl(Vector3(0, -ev.q[3] / 2, 0), r, r, ev.q[3], c, 0, 0, 20)
				m.cyl(Vector3(0, -ev.q[3] / 2 - 0.01, 0), r * 0.45, r * 0.45, ev.q[3] + 0.02, c.darkened(0.45), 0, 0, 14)
				m.box(Vector3(r * 0.7, 0, 0), Vector3(r * 0.3, ev.q[3] + 0.03, 0.09), c.lightened(0.3))
			var inner := Kit.show(m.done())
			inner.rotation.x = PI / 2
			var turner := Node3D.new()
			turner.name = "turner"
			turner.add_child(inner)
			n.add_child(turner)
			p.add_child(n)
			n.position = Vector3(clampf(me.x - ev.way * 13.0, 3.0, ev.end - 0.5), r, line[0])
			ev.n = n
			_mark(n, 1.1)
			ev.nodes.append(n)
			Sound.play("roll")
			_shout(g, ev.q[5], "Runaway: %s" % ev.q[1], "It's on the road, and it's coming this way. Get in FRONT of it.")
		"paper":
			ev.q = _whose(g, PAPER)
			if ev.q.is_empty(): return _over()
			ev.limit = Settings.by(50.0, 40.0)
			ev.got = 0
			ev.wind = Vector3(1, 0, 0).rotated(Vector3.UP, randf() * TAU)
			ev.sheets = []
			for i in 10:
				var m := Kit.Mesher.new()
				m.box(Vector3(0, 0.03, 0), Vector3(0.36, 0.015, 0.46), Color("fff6dc"), 0, 0.5).box(Vector3(0, 0.042, -0.07), Vector3(0.26, 0.004, 0.06), Color("d84a3a"), 0, 0.4)
				var n := Node3D.new()
				n.add_child(Kit.show(m.done()))
				p.add_child(n)
				n.position = g.life._near(randf_range(2.5, 8.5))
				ev.sheets.append(n)
				ev.nodes.append(n)
			Sound.play("flutter")
			_shout(g, ev.q[2], "It's windy: %s" % ev.q[1], "They're all over the road. Walk over them to pick them up.")
		"chicks":
			ev.limit = Settings.by(75.0, 60.0)
			ev.got = 0
			ev.birds = []
			for i in 5:
				var b := g.life._beast("chicken", g.life._near(randf_range(4.0, 9.0)))
				_mark(b.n, 1.0)
				ev.birds.append(b)
				ev.nodes.append(b.n)
			Sound.play("cluck")
			_shout(g, "", "The hens are out", "Five of them. They're quicker than they look, and they don't look quick. Get close, and grab.")
			g.bark("It's a JAILBREAK. One of them had a spoon.")
		"duchess":
			ev.limit = 100.0
			ev.dog = g.life._near(9.0)
			ev.hop = 11.0
			ev.print = 0.0
			Sound.play("ding")
			_shout(g, "", "Duchess has slipped her leash", "She's a very good dog, and nobody can see her. Follow the paw prints. I'll say if it's warm.")
			g.bark("There's a leash. With nobody on it. Even LESS than usual.")
		"power":
			ev.limit = 170.0
			var f: Array = FUSES.duplicate()
			f.sort_custom(func(a: Array, b: Array) -> bool: return Vector2(a[0] - me.x, a[1] - me.z).length() < Vector2(b[0] - me.x, b[1] - me.z).length())
			var at := p.nearest_free(Vector3(f[0][0], 0, f[0][1]))
			_mark(p.put("tb_fuse", at.x, at.z, 0, {}, {"id": "tb_fuse", "name": "The town's fuse box", "look": "", "reach": 1.7, "free": true}), 2.0)
			Sound.play("clunk")
			Sound.play("groan")
			_shout(g, "", "The power's out", "All of it. The whole town. There's a fuse box on the street, and it's humming.")
			g.bark("It wasn't me. I only plugged in the ONE thing.")
		"cow":
			ev.limit = 150.0
			var n: Node3D = Kit.prop("cow", {"t": "46"})
			p.add_child(n)
			n.position = g.life._near(6.0)
			ev.n = n
			_mark(n, 2.1)
			ev.nodes.append(n)
			ev.way = []
			ev.home = Node3D.new()
			p.add_child(ev.home)
			ev.home.position = HOME
			_mark(ev.home, 2.4)
			ev.nodes.append(ev.home)
			_tie(false)
			Sound.play("moo")
			_shout(g, "", "There's a cow in the road", "She's one of Gus's. She'd like to go home.")
			g.bark("That's a cow. That's a cow, on a street. She's not even using the crosswalk.")
		"row":
			var l: Array = Astir._list("rows").filter(func(r: Dictionary) -> bool: return p.folk.has(r.a) and p.folk.has(r.b) and not WeeHours.away(p.folk[r.a]) and not WeeHours.away(p.folk[r.b]))
			if l.is_empty(): return _over()
			ev.q = l.pick_random()
			ev.limit = 120.0
			var x := clampf(me.x + (17.0 if me.x < 59.0 else -17.0), 6.0, 112.0)
			var z := 37.0 if me.z < 54.0 else 64.6
			for i in 2:
				var w: Person = p.folk[ev.q.a if i == 0 else ev.q.b]
				if not w.has_meta("home"): w.set_meta("home", [w.position, w.rotation.y, w.pose])
				w.position = p.nearest_free(Vector3(x + i * 1.9, 0, z))
				w.pose = "point"
				w.turn(PI / 2 if i == 0 else -PI / 2, true)
				if i == 0: ev.nodes.append(_mark(w, 2.35))
			_shout(g, "", "There's shouting", "%s and %s, in the street. The whole street's got its curtains open." % [ev.q.a, ev.q.b])
			g.bark("Somebody's shouting. It isn't even about me.")
		_: if not Grapevine.start(g, ev): _over()


## A marker over it, so it can be seen from across the street.
static func _mark(n: Node3D, y: float) -> Node3D:
	var m := Kit.Mesher.new()
	m.cyl(Vector3.ZERO, 0.02, 0.17, 0.3, Color("ffb040"), 0, 2.2, 8)
	var k := Kit.show(m.done())
	k.position.y = y
	k.name = "mark"
	n.add_child(k)
	return k


static func _shout(g: Game, words: String, title: String, small: String) -> void:
	if words != "" and typeof(ev.get("q")) == TYPE_ARRAY: words = Grapevine.shout(ev.q[0], ev.kind, words)
	Sound.play("alert", -8.0)
	var w: Person = g.place.folk.get(ev.q[0]) if words != "" else null
	if w != null and w.position.distance_to(g.norb.position) < 9.0: g.bark(words, w) # from any farther off he can't hear it, and the box in the corner has the news
	announce(title, small)


## The box in the corner has the news, so this only goes in the notebook.
static func announce(title: String, small: String) -> void: Said.note("Notice", "%s: %s" % [title, small], Color("ffb070"))


## He's done it.
static func won(g: Game, who: String, title: String, small: String) -> void:
	Grapevine.note(ev, true)
	box()["n"] = num("n") + 1
	if num("n") <= 12: G.cred += 1
	G.nerve = minf(1.0, G.nerve + 0.12)
	if who != "": Astir.nudge(who, 1)
	Sound.play("win")
	g.ui.toast(title, small, UI.GREEN)
	_over()
	Medals.give(g)


## It's too late, or he walked on. No harm done, but it's in the book.
static func missed(g: Game, words: String, bark := "") -> void:
	Grapevine.note(ev, false)
	Astir.note(words)
	if bark != "": g.bark(bark)
	_over()


static func _go(g: Game, dt: float) -> void:
	ev.t += dt
	ev.say = maxf(0.0, ev.say - dt)
	var me := g.norb.position
	for n: Variant in ev.nodes:
		if not is_instance_valid(n): continue
		var k: Node3D = n if n.name == "mark" else n.get_node_or_null("mark")
		if k: k.scale = Vector3.ONE * (1.0 + sin(ev.t * 6.0) * 0.15)
	match ev.kind:
		"goose": _goose(g, dt, me)
		"roll":
			var n: Node3D = ev.n
			n.position.x += ev.way * Settings.by(2.9, 3.4) * dt
			(n.get_node("turner") as Node3D).rotation.z -= ev.way * 3.4 * dt / float(ev.q[2])
			n.position.y = float(ev.q[2]) + absf(sin(ev.t * 5.0)) * 0.05
			if fmod(ev.t, 1.4) < dt: Sound.play("roll", -10.0)
			if Vector2(n.position.x - me.x, n.position.z - me.z).length() < 1.05:
				g.stage.shake = 0.4
				Sound.play("thud")
				g.bark(ev.q[6])
				won(g, ev.q[0], "Stopped: %s" % ev.q[1], "%s saw the whole thing. So did the street." % ev.q[0])
			elif n.position.x < 2.5 or n.position.x > ev.end: missed(g, "%s got away, down the road. %s waved it off." % [(ev.q[1] as String).capitalize(), ev.q[0]], ev.q[7])
		"paper":
			for n: Node3D in (ev.sheets as Array).duplicate():
				var i: int = ev.nodes.find(n)
				var gust: float = 0.35 + maxf(0.0, sin(ev.t * 1.3 + i)) * 1.5
				n.position = g.place.slide(n.position * Vector3(1, 0, 1), (ev.wind as Vector3).rotated(Vector3.UP, sin(ev.t * 0.7 + i * 2.0)) * gust * dt, 0.12) + Vector3(0, maxf(0.0, sin(ev.t * 1.3 + i)) * 0.25, 0)
				n.rotation.y += gust * dt * 2.0
				if Vector2(n.position.x - me.x, n.position.z - me.z).length() < 0.75:
					ev.sheets.erase(n)
					n.visible = false
					ev.got += 1
					Sound.play("paper", -4.0, 0.9 + ev.got * 0.04)
					if ev.got == 3: g.bark(ev.q[3])
			if ev.sheets.is_empty() or ev.t > ev.limit:
				if ev.got >= 6:
					g.bark(ev.q[4] if g.place.folk.has(ev.q[0]) and g.place.folk[ev.q[0]].position.distance_to(me) < 9.0 else "That's %d. I'll put them through the mail slot." % ev.got)
					won(g, ev.q[0], "%d of 10" % ev.got, "%s: \"%s\"" % [ev.q[0], ev.q[4]])
				else: missed(g, "It was windy. %s lost %s. They're in the pond. The frogs have been going through them." % [ev.q[0], ev.q[1]], "They've gone. The wind's got them. The wind's got EVERYTHING on us now." if ev.got > 0 else "")
		"chicks":
			for b: Dictionary in (ev.birds as Array).duplicate():
				var n: Node3D = b.n
				var far := Vector2(n.position.x - me.x, n.position.z - me.z).length()
				if far < 0.9:
					ev.birds.erase(b)
					n.visible = false
					ev.got += 1
					Sound.play("cluck", -2.0, 0.9 + ev.got * 0.08)
					g.bark(["One. She BIT me. With her face.", "Two. I've got one under each arm.", "Three. I've put one under the hat.", "Four. I'm mostly CHICKEN now.", "Five. We're all going to walk back, and nobody's going to say anything."][ev.got - 1])
					continue
				b.dash = float(b.get("dash", 0.0)) - dt
				if far < 2.8 and b.dash <= 0.0: # a burst, and then a think
					b.dash = Settings.by(1.9, 1.5)
					b.to = n.position + ((n.position - me) * Vector3(1, 0, 1)).normalized().rotated(Vector3.UP, randf_range(-1.1, 1.1)) * 3.0
				g.life._go(b, b.to, 3.7 if b.dash > 0.9 else 0.0 if b.dash > 0.0 else 0.5, dt)
			if ev.birds.is_empty(): won(g, "Gus", "All five hens", "They've been put back. The one with the spoon's been put back separately.")
			elif ev.t > ev.limit: missed(g, "Five hens got out. They walked around the block, and went back in. One of them held the gate.", "They're going home. In a line. They only wanted to see if they could.")
		"duchess": _dog(g, dt, me)
		"power":
			if fmod(ev.t, 0.3) < dt: g.stage._lamps(0.0 if randf() > 0.06 else 0.5)
			if ev.say <= 0.0:
				ev.say = 14.0
				for w: String in g.place.folk:
					if w in Astir.FOLK and g.place.folk[w].position.distance_to(me) < 7.0 and g.place.folk[w].pose != "lie":
						g.bark(Fresh.of(["Who turned that off?", "I was in the middle of something.", "I can hear the fridge NOT humming.", "It's gone dark. This is EXACTLY what the pamphlet said.", "Nobody move. I know where everything is. ...That was my shin."]), g.place.folk[w])
						break
			if ev.t > ev.limit: missed(g, "The power went out. The Sheriff hit the box with a shoe, and it came back on. He's kept the shoe.", "It's back on. I did that. With my mind.")
		"cow": _cow(g, dt, me)
		"tourist", "parade", "balloon": Grapevine.go(g, ev, dt)
		"row":
			if ev.q not in Astir._list("rows"): return won(g, "", "That's the shouting over", "The curtains have closed. All of them, at once.")
			if ev.say <= 0.0 and g.norb.talking <= 0.0:
				ev.say = 4.5
				ev.turn = not ev.get("turn", false)
				var w: Person = g.place.folk.get(ev.q.a if ev.turn else ev.q.b)
				if w and w.position.distance_to(me) < 14.0: g.bark(Fresh.of(["And ANOTHER thing!", "Oh, that's RICH!", "I'm not shouting! THIS is shouting!", "Everybody KNOWS!", "Ask ANYBODY!", "Well, I NEVER!", "You always DO this!"]), w)
			if ev.t > ev.limit: missed(g, "%s and %s had it out, in the street. I had to get a second pen." % [ev.q.a, ev.q.b])


static func _goose(g: Game, dt: float, me: Vector3) -> void:
	var b: Dictionary = ev.b
	var n: Node3D = b.n
	var far := Vector2(n.position.x - me.x, n.position.z - me.z).length()
	if ev.has("friend"):
		g.life._go(b, me, 1.7, dt)
		if far > 1.25 and ev.t < ev.limit: return
		Grapevine.box()["friend"] = true
		Sound.play("honk", -4.0, 1.3)
		g.bark("It's seven dollars. In nickels. It's put them on my shoe. ...We've got an understanding.")
		Purse.earn(g, 7, "From the goose. It didn't want a receipt.")
		return won(g, "", "The goose respects him", "It'll still take things. But it'll look sorry. No, it won't.")
	if far < 0.95:
		Sound.play("honk", 0.0, 0.8)
		g.bark("Give it. GIVE it. That's not yours. ...Thank you.")
		g.ui.toast(ev.q[0], "\"%s\"" % ev.q[4], UI.AMBER)
		return won(g, ev.q[0], "Got it back: %s" % ev.q[1], "The goose isn't sorry. It's never been sorry.")
	if ev.t > ev.limit or far > 30.0: return missed(g, "The goose had %s. It's been seen on the pond, with it on." % ev.q[1], "It's gone. It looked BACK at me.")
	if ev.has("rest"):
		ev.rest -= dt
		n.position.y = 0.0
		if ev.rest <= 0.0:
			ev.erase("rest")
			ev.breath = 2.6
		return
	if far < 6.5:
		ev.breath -= dt
		if ev.breath <= 0.0:
			ev.rest = Settings.by(2.4, 1.7)
			Sound.play("honk", -6.0, 1.2)
			if ev.say <= 0.0:
				ev.say = 9.0
				g.bark([ev.q[3], "It's out of breath. So am I. It's a FAIR FIGHT.", "Now. Now. NOW."].pick_random())
			return
		var away := (n.position - me) * Vector3(1, 0, 1)
		b.to = n.position + away.normalized().rotated(Vector3.UP, sin(ev.t * 1.7) * 0.8) * 4.0
		var was := n.position
		g.life._go(b, b.to, Settings.by(3.3, 4.0), dt)
		if (n.position - was).length() < dt: # a wall. It thinks of something else
			b.to = n.position + away.normalized().rotated(Vector3.UP, PI * 0.5 * (1.0 if randf() < 0.5 else -1.0)) * 3.0
			g.life._go(b, b.to, 4.0, dt)
	else: g.life._go(b, b.home, 0.6, dt)


static func _dog(g: Game, dt: float, me: Vector3) -> void:
	var far := Vector2(ev.dog.x - me.x, ev.dog.z - me.z).length()
	ev.hop -= dt
	ev.print -= dt
	if ev.print <= 0.0: # she leaves prints, going round and round where she is
		ev.print = 0.55
		var m := Kit.Mesher.new()
		for q: Array in [[0, 0, 0.09], [-0.09, 0.12, 0.04], [0, 0.16, 0.04], [0.09, 0.12, 0.04]]: m.ball(Vector3(q[0], 0.015, q[1]), Vector3(q[2], 0.01, q[2]), Color("ffd890"), 0, 1.2)
		var n := Kit.show(m.done())
		g.place.add_child(n)
		n.position = ev.dog + Vector3(0.7, 0, 0).rotated(Vector3.UP, ev.t * 1.6)
		n.rotation.y = ev.t * 1.6 + PI
		ev.nodes.append(n)
		if ev.nodes.size() > 14:
			var old: Node3D = ev.nodes.pop_front()
			if is_instance_valid(old): old.queue_free()
	if far < 1.1:
		Sound.play("ding")
		g.bark("GOT her. She's on my foot. She's a lot of dog, for no dog.")
		return won(g, "", "Duchess is found", "She was never lost, says the lady with the leash. She was just being private.")
	if ev.hop <= 0.0:
		ev.hop = randf_range(9.0, 13.0)
		ev.dog = g.life._near(randf_range(5.0, 9.0))
		Sound.play("rustle", -6.0)
	if ev.say <= 0.0 and g.norb.talking <= 0.0:
		var l: Array = HOT if far < 2.6 else WARM if far < 5.5 else COLD
		ev.say = 3.4 if not is_same(l, COLD) else 6.0 # there's less to say about nothing
		if not ev.has("lines"): ev["lines"] = {}
		if (ev.lines.get(l, []) as Array).is_empty(): # all of them, before any comes round again
			ev.lines[l] = l.duplicate()
			ev.lines[l].shuffle()
		g.bark(ev.lines[l].pop_back())
	if ev.t > ev.limit: missed(g, "Duchess was out by herself all afternoon. She came home when she was ready. I heard the bowl move.", "She's gone home. The leash went by. By itself.")


static func _cow(g: Game, dt: float, me: Vector3) -> void:
	var n: Node3D = ev.n
	var d := (me - n.position) * Vector3(1, 0, 1)
	if g.place.things.has(COW): g.place.things[COW].at = n.position * Vector3(1, 0, 1)
	if ev.with and d.length() > 8.0:
		_tie(false)
		ev.way.clear()
		g.bark("She's stopped. She's looking at a hedge. I've lost her to a hedge.")
	if ev.with: # she goes where he went, so she doesn't get stuck behind a lamppost
		var way: Array = ev.way
		if way.is_empty() or (way[-1] as Vector3).distance_to(me) > 0.4: way.append(me)
	if ev.with and d.length() > 2.1:
		var way: Array = ev.way
		while way.size() > 1 and ((way[0] - n.position) * Vector3(1, 0, 1)).length() < 0.3: way.pop_front()
		var to: Vector3 = (way[0] - n.position) * Vector3(1, 0, 1)
		n.position += to.limit_length(clampf(2.2 + (d.length() - 2.5) * 0.4, 2.2, 3.4) * dt) # she hurries a bit, to keep up
		if to.length() > 0.05: n.rotation.y = lerp_angle(n.rotation.y, atan2(to.x, to.z), 1.0 - exp(-dt * 5.0))
		n.position.y = absf(sin(ev.t * 6.0)) * 0.03
	if ev.with and ev.say <= 0.0 and ev.t > 6.0:
		ev.say = 13.0
		g.bark(Fresh.of(["She says it's nice to get out. I'm PARAPHRASING.", "Slow down. She's reading a sign.", "People are looking. Let them look. We look good.", "She's telling me about the barn. It's all politics."]))
	if ev.with and absf(n.position.x - HOME.x) < 4.5 and absf(n.position.z - HOME.z) < 5.0:
		Sound.play("moo")
		return won(g, "", "She knows the way from here", "Gus says she does it for the walk. He says they ALL do it for the walk.")
	if ev.t > ev.limit and not ev.with: missed(g, "There was a cow on the street until four. She looked in every window. She was very fair about it.", "She's gone home. By herself. She had a look at the bus times first.")
	elif ev.t > ev.limit * 3.0: missed(g, "Norbert took a cow for a walk. I don't know which of them enjoyed it more.", "We've seen the whole town. She'll find her own way from here.")


# ================================================================ the fuse box

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "tb_fuse": return false
	m.box(Vector3(0, 0.55, 0), Vector3(0.7, 1.1, 0.4), Color("6a7a72")).box(Vector3(0, 1.13, 0), Vector3(0.78, 0.06, 0.48), Color("4a5a52"))
	m.box(Vector3(0, 0.7, 0.21), Vector3(0.5, 0.6, 0.02), Color("55655d")).box(Vector3(0, 0.78, 0.225), Vector3(0.2, 0.18, 0.01), Color("e8c83a"))
	m.ball(Vector3(0.22, 1.2, 0), Vector3(0.05, 0.05, 0.05), Color("ff4a3a"), 0, 2.5)
	return true


static func wants(id: String) -> bool: return id in ["tb_fuse", COW] or ev.get("kind", "") == "row" and id == "@" + str(ev.q.a)


static func verb(id: String) -> String: return "Open it" if id == "tb_fuse" else "Lead her home" if id == COW else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == COW and ev.get("kind", "") == "cow":
		_tie(true)
		Sound.play("moo", -4.0)
		g.bark("Come along. This way. I'm GOOD with cows. They've got nobody to tell.")
		return true
	if id != "tb_fuse": return false
	await g.talk([["Norb", "\"TOWN OF PUDDING FALLS. TWO FUSES. DON'T.\""], ["Norb", "Two fuses. For a town. It's all on ONE, and it's blown."]])
	var k := await g.play(Fuses.new({}))
	if ev.get("kind", "") != "power": return true
	if k < 0.2:
		g.bark("It's still humming. It's humming AT me.")
		return true
	Sound.play("whir")
	await g.talk([["Norb", "And there was light."], ["Norb", "I did that. I should be on a coin."]])
	won(g, "Kiran", "The power's back", "Every microwave in Circuit Barn has gone \"ding\". It's four minutes past whatever it is.")
	return true


static func medal(id: String) -> bool: return id == "trouble" and num("n") >= 10


static func left() -> Array:
	return [["Trouble in town", mini(num("n"), 10), 10, "It finds you. You only have to be outside", "Be in the street, and be on your way somewhere else"]] if Pace.open("trouble") else []


static func play(_what: String) -> Mini: return Fuses.new({})


class Fuses extends Mini:
	## Two fuses, and everything in town on one of them. Share it out so neither goes.
	const THINGS := [["The Comet's fryer", 31], ["Kiran's TVs", 27], ["Mom's hot rollers", 24], ["The Gulp's freezer", 22], ["The bingo machine", 18], ["Steve's lamps", 17], ["The library lamp", 6], ["Ida's floodlight", 14], ["The Sheriff's coffee pot", 11], ["My fan", 5], ["The streetlights", 20], ["Somebody's train set", 9], ["The pie display", 13], ["The \"OPEN\" sign", 7]]
	var l: Array = [] # [name, load, which side]
	var cap := 60
	var at_ := 0
	var tries := 0
	var zap := 0.0
	var done_ := false
	var quip := ""

	func matters() -> int: return 1

	func begin() -> void:
		var all := THINGS.duplicate()
		all.shuffle()
		var sum := [0, 0]
		for q: Array in all.slice(0, 7 if Settings.easy else 8):
			var i := 0 if sum[0] <= sum[1] else 1
			sum[i] += q[1]
			l.append([q[0], q[1], 0])
		cap = maxi(sum[0], sum[1]) + int(Settings.by(6, 2)) # there's always at least the one way
		l.shuffle()

	func auto() -> void:
		var best := 0
		for k in 1 << l.size():
			var a := 0
			for i in l.size(): a += l[i][1] if k >> i & 1 else 0
			if a <= cap and total() - a <= cap: best = k
		for i in l.size(): l[i][2] = best >> i & 1
		_pull()

	func total() -> int: return load_(0) + load_(1)

	func load_(side: int) -> int:
		var n := 0
		for q: Array in l: n += int(q[1]) if q[2] == side else 0
		return n

	func helped() -> void: cap += 6

	func step(dt: float) -> void: zap = maxf(0.0, zap - dt)

	func _pull() -> void:
		if done_: return
		if load_(0) <= cap and load_(1) <= cap:
			done_ = true
			Sound.play("whir")
			quip = "It's holding. Nobody turn on a toaster."
			end(1.0 if tries < 2 else 0.6, 1.3)
			return
		tries += 1
		zap = 0.7
		Sound.play("boom", -8.0)
		quip = ["That was my hair.", "I can taste blue.", "I've seen my grandmother. She says hello.", "It's fine. It's only the town."][tries % 4]

	func _flip(i: int) -> void:
		at_ = i
		l[i][2] = 1 - int(l[i][2])
		Sound.play("tick")

	func rolls() -> Array: return ["up", "down"]

	func _input(e: InputEvent) -> void:
		if ended or done_ or t < 0.3: return
		if e.is_action_pressed("g_up"): at_ = posmod(at_ - 1, l.size())
		elif e.is_action_pressed("g_down"): at_ = posmod(at_ + 1, l.size())
		elif e.is_action_pressed("g_left") and l[at_][2] == 1 or e.is_action_pressed("g_right") and l[at_][2] == 0: _flip(at_)
		elif e.is_action_pressed("g_use"): _pull()

	func _gui_input(e: InputEvent) -> void:
		if ended or done_ or not (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT): return
		for i in l.size():
			if spot(i).has_point(mouse_at(e)): return _flip(i)
		if lever().has_point(mouse_at(e)): _pull()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(40 if l[i][2] == 0 else 470, 100 + i * 41), Vector2(370, 37))

	func lever() -> Rect2: return Rect2(area.position + Vector2(340, 440), Vector2(200, 46))

	func _draw() -> void:
		frame("TWO FUSES", "Keep both sides under the limit. Left and right: move it. %s: the lever." % Controls.key("use"))
		for side in 2:
			var a := area.position + Vector2(40 + side * 430, 62)
			var n := load_(side)
			bar(a + Vector2(130, 6), 240, float(n) / cap, Color("7ddc78") if n <= cap else Color("ff5a4a"))
			text(a + Vector2(0, 21), "%d of %d" % [n, cap], 22, Color("7ddc78") if n <= cap else Color("ff8a7a"), Kit.bold)
			draw_rect(Rect2(area.position + Vector2(30 + side * 430, 94), Vector2(390, 336)), Color(1, 1, 1, 0.03))
		for i in l.size():
			var r := spot(i)
			draw_rect(r, Color("2c3a34") if i == at_ else Color("20262a"))
			if i == at_: draw_rect(r, UI.GREEN, false, 2.0)
			text(r.position + Vector2(12, 26), l[i][0], 21, UI.TEXT)
			text(r.position + Vector2(324, 26), str(l[i][1]), 21, UI.AMBER, Kit.bold)
		draw_rect(lever(), Color("8a3a32"))
		middle(lever().get_center() + Vector2(0, 8), "PULL", 24, Color.WHITE, Kit.bold)
		if quip != "": draw_multiline_string(Kit.hand, area.position + Vector2(560, 470 if quip.length() < 34 else 458), quip, HORIZONTAL_ALIGNMENT_LEFT, 306, fit(Kit.hand, quip, 20, 306, 52), 2, Color("fff0c0"))
		if zap > 0.0:
			for k in 5:
				var a := area.position + Vector2(randf() * 880, 60)
				for j in 6:
					var b := a + Vector2(randf_range(-40, 40), 66)
					draw_line(a, b, Color(0.7, 0.9, 1.0, zap), 3.0)
					a = b


static func robot(g: Game) -> void:
	Pace.sub("on")["trouble"] = 1
	Pace.sub("on")["astir"] = 1
	await g.go("pudding", "porch")
	g.norb.position = Vector3(40, 0, 37.2)
	for q: Array in GOOSE + ROLL + PAPER:
		if not Cast.LOOKS.has(q[0]) and not Extras.table("LOOKS").has(q[0]): push_error("ROBOT FAILED: who's %s?" % q[0])
	for key: String in KINDS: # everywhere else, once
		if key == "pudding": continue
		await g.go(key, Places.make(key).spots.keys()[0], 45.0, true)
		for kind: String in KINDS[key]:
			start(g, kind)
			if ev.is_empty(): push_error("ROBOT FAILED: %s doesn't start at the %s" % [kind, key])
			for i in 9000:
				if ev.is_empty(): break
				_go(g, 0.05)
			if not ev.is_empty(): push_error("ROBOT FAILED: %s never ends at the %s" % [kind, key])
	await g.go("pudding", "porch")
	for kind: String in ["goose", "roll", "paper", "duchess", "cow", "power", "row", "chicks"]:
		for way in 2: # once he helps, and once he walks on
			if kind == "row":
				Astir._list("rows").clear()
				Astir._list("rows").append({"id": "dish", "a": "Wanda", "b": "Dot", "why": "n", "age": 0, "at": 0, "heard": true, "clue": true, "in_a": true, "in_b": true})
			g.norb.position = Vector3(40, 0, 37.2)
			start(g, kind)
			if ev.is_empty():
				push_error("ROBOT FAILED: %s doesn't start" % kind)
				continue
			if says()[0] == "" or says()[1] == "": push_error("ROBOT FAILED: nothing says what to do about %s" % kind)
			var was := num("n")
			var road := g.place.path(g.norb.position, Vector3(4, 0, 40))
			for i in 9000:
				if ev.is_empty(): break
				if way == 0:
					match kind: # he's quick
						"goose": if ev.has("rest"): g.norb.position = ev.b.n.position
						"roll": g.norb.position = ev.n.position * Vector3(1, 0, 1)
						"paper": if not ev.sheets.is_empty(): g.norb.position = ev.sheets[0].position * Vector3(1, 0, 1)
						"duchess": g.norb.position = ev.dog
						"chicks": if not ev.birds.is_empty(): g.norb.position = ev.birds[0].n.position * Vector3(1, 0, 1)
						"cow":
							if not ev.with and i < 5:
								g.norb.position = ev.n.position
								await use(g.story, COW)
							elif i == 5: road = g.place.path(ev.n.position, Vector3(4, 0, 40))
							elif not road.is_empty() and g.norb.position.distance_to(ev.n.position) < 4.0:
								g.norb.position = g.norb.position.move_toward(road[0], 0.12)
								if g.norb.position.distance_to(road[0]) < 0.1: road.remove_at(0)
						"power": await use(g.story, "tb_fuse")
						"row": await Astir.tell(g.story, ev.q, "Wanda")
				_go(g, 0.05) if not ev.is_empty() else null
			if not ev.is_empty():
				push_error("ROBOT FAILED: %s never ends" % kind)
				_over()
			if g.place.things.has(COW) or g.place.things.has("tb_fuse"): push_error("ROBOT FAILED: %s left something behind" % kind)
			if way == 0 and num("n") == was: push_error("ROBOT FAILED: %s can't be won" % kind)
			if way == 1 and num("n") != was and kind != "goose": push_error("ROBOT FAILED: %s wins itself" % kind)
	for i in 60: # there's always a way to share it out
		var m := Fuses.new({})
		g.ui.over.add_child(m)
		m.auto()
		if not m.done_: push_error("ROBOT FAILED: the fuses can't be done")
		m.queue_free()
