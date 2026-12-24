class_name NwGulp
extends NwShift
## SPOILERS. The night at the Gulp 'n' Go. Eight customers, and none of them will say what they want straight out.
## Five of them are the same man. He's Merv, from the Pump & Pantry across the road, and he's had nobody in since the
## bypass opened. He only wanted to see what a customer looked like.

const GOODS := {"dog": "a hot dog", "slush": "a slush", "milk": "some milk", "battery": "batteries", "map": "a map", "candle": "a candle"}
const TILL := Vector3(8.6, 0, 10.9) # where they stand
const DOOR := Vector3(11.5, 0, 14.2)
## who, what they say, what they mean, what they say when it's right
const QUEUE := [
	["Big Lorraine", "Evening, sugar. Something hot, in a bun. I've got to be in Reno by lunch.", "dog", "That's the oldest thing I ever ate. God bless you."],
	["A Rancher", "Howdy. I'm looking for a drink that's for BABIES. But for a man.", "milk", "Much obliged. I'll drink it on my... on my ranch."],
	["A Builder", "Evening. My flashlight's gone to sleep. What do you give a flashlight?", "battery", "Lovely. I'll go and build a... an amount."],
	["Brad", "Bro. I want to be cold on the INSIDE.", "slush", "Aw, yeah. I can't feel my NAME."],
	["A Wealthy Man", "Good evening. I'm rich. I wish to know where I AM.", "map", "Ah. I'm there. How marvelous. I own that."],
	["A Schoolboy", "Hello. I'm nine. It's my birthday. I need something for the TOP of the cake.", "candle", "Thank you, mister. I'll be ten in... I'll be ten later."],
	["Lady With A Leash", "She doesn't want anything, hon. But if it HAD been in a bun...", "dog", "She says it's the best one yet. She says it's not a high bar."],
	["A Lady", "Good evening. I'm a lady. I've got company coming, and nothing blue to give them.", "slush", "How ladylike. I'll just carry it out. In my lady's hands."]]
## Everybody else who's up. Eight of them come in, on any night after the first.
const POOL := [
	["Mrs. Hendershot", "I need a light that you can blow OUT. Not that I'd blow it out. I'd WATCH it.", "candle", "I'll put it by the gnomes. They get nervous."],
	["Gus", "Something to go in the clicker. So I can count at NIGHT.", "battery", "There. One. ...That's just me."],
	["Sheriff Buckley", "I'm lost. Don't write that DOWN. What've you got that folds?", "map", "It's got my own street on it! Look at that. There's my truck."],
	["Regular Steve", "I REQUIRE THE WHITE WATER OF A LARGE ANIMAL.", "milk", "THANK YOU. I WILL PUT IT IN THE CORRECT END."],
	["Wanda", "The grill's down and I've got four truckers. What've you got that's already COOKED?", "dog", "I'll put a leaf on it. They'll never know. They've never seen a LEAF."],
	["Jogging Man", "Can't stop! Something cold! With a STRAW! I'll drink it on the MOVE!", "slush", "That's gone right to my EYES! Lovely!"],
	["One Peterson", "The TV clicker's dead. He says he didn't do it. I know he did it. What does it EAT?", "battery", "He'll say it was working all along. He'll be so happy."],
	["Ms. Quill", "The power's out at home. I'm on chapter eleven, Mr. Plunkett. Something with a FLAME.", "candle", "Quiet, warm, and it doesn't talk. You could learn from it."],
	["Bev", "I'm in the wrong state, hon. I've been in it since Tuesday.", "map", "Oh, Ohio's just the one I was IN. That's funny."],
	["Night driver", "I need my hands. So, something I can eat with my KNEE. Long. Warm.", "dog", "That's the right shape. For a knee."],
	["Mom", "Norbert? Is that YOU? ...I just came for something to put on your cereal, sweetie.", "milk", "Look at you, behind a counter. I'm not crying. It's the TUBES."],
	["Gary", "MY FLASHLIGHT WENT OUT AT FOUR. I DID THE SIX O'CLOCK ROUND BY FEEL.", "battery", "GOOD. IT'S GOOD. NOW I CAN SEE WHAT I TOUCHED."],
	["Kiran", "Dude. I've got a tongue. I want it to be a different COLOR.", "slush", "Is it blue? It FEELS blue."],
	["A Schoolboy", "Hello. I'm nine again. I've got a geography TEST. In the morning. At my school.", "map", "Thank you, mister. I'm going to pass \"where\"."],
	["A Rancher", "Howdy. The cows are asking what's in the BUN.", "dog", "I won't tell 'em. It'd only start something."],
	["A Wealthy Man", "My chandelier's gone out. Have you got a very SMALL one?", "candle", "It's perfect. I'll need four hundred."]]
const TWIST_SWAP := {"dog": "candle", "candle": "slush", "slush": "map", "map": "milk", "milk": "battery", "battery": "dog"}
const WRONG := ["That's not it. That's not even NEAR it.", "I said what I said.", "Is that a joke? Is it a STORE joke?", "No. But you've got a nice way of being wrong."]

var i := -1
var who: Person = null
var way := PackedVector3Array()
var going := false
var left := 0.0
var gap := 1.5
var dark := false
var lamps: Array = []
var queue: Array = QUEUE


func began() -> void:
	await say([["Norb", "\"BE NICE. FIND OUT WHAT THEY WANT. PUT IT ON THE COUNTER.\""], ["Norb", "That's not a job. That's how you'd describe a CAT."]] if not again else [["Norb", "Night shift at the Gulp. The nod's coming back to me. You nod like THIS."]])
	if again:
		queue = POOL.duplicate()
		queue.shuffle()
		queue = queue.slice(0, 8)
	lamps = g.place.find_children("*", "OmniLight3D", true, false).filter(func(l: Node3D) -> bool: return Rect2(4, 3, 16, 12).has_point(Vector2(l.global_position.x, l.global_position.z)))


func every(dt: float) -> void:
	if who == null or not is_instance_valid(who):
		gap -= dt * (20.0 if fast else 1.0)
		if gap <= 0.0: _in()
		return
	if not way.is_empty():
		var d := way[0] - who.position
		var pace := 30.0 if fast else 2.4
		if d.length() < 0.12: way.remove_at(0)
		else:
			who.position += d.limit_length(pace * dt)
			who.speed = 2.0
			who.turn(atan2(d.x, d.z))
		if way.is_empty():
			who.speed = 0.0
			if going:
				g.place.drop(who.who)
				who = null
				Sound.play("ding", -8.0)
				gap = 0.7 if twist == "rush" else 1.6
				hours((i + 1.0) / queue.size())
				if i == queue.size() - 1: _over.call_deferred()
			else:
				who.turn(PI)
				left = by(70.0, 42.0) * (0.62 if twist == "rush" else 1.0)
				g.bark(queue[i][1], who)
				_sign()
		return
	if going: return
	var was := left
	left -= dt
	if int(was) != int(left): _sign()
	if was > 12.0 and left <= 12.0: g.bark("I haven't got all NIGHT. ...Well. I have.", who)
	if left <= 0.0:
		slip("%s went away without anything." % queue[i][0])
		g.bark("I'll try the other place.", who)
		_out()


func _sign() -> void:
	if who and not going and way.is_empty(): g.ui.banner("\"%s\"  (%d)%s" % [queue[i][1] if twist != "mumble" else "...", ceili(left), "\nI've got %s." % GOODS[hand] if hand != "" else ""], UI.AMBER if left > 12.0 else Color("ff8a6a"))
	else: g.ui.banner("I've got %s." % GOODS[hand] if hand != "" else "", UI.TEXT)


func _in() -> void:
	i += 1
	var q: Array = queue[i]
	Sound.play("ding")
	who = g.place.person(q[0], DOOR.x, DOOR.z + 2.4, 180, "stand", q[0])
	way = PackedVector3Array([DOOR + Vector3(0, 0, -0.4)])
	way.append_array(g.place.path(DOOR + Vector3(0, 0, -0.4), TILL))
	going = false
	if i == 4 and not again: _cut.call_deferred()


func _out() -> void:
	going = true
	way = g.place.path(who.position, DOOR + Vector3(0, 0, -0.4))
	way.append(DOOR + Vector3(0, 0, 2.4))
	_sign()


func _cut() -> void:
	dark = true
	for l: Node3D in lamps: l.visible = false
	Sound.play("thump")
	Sound.play("scream", -14.0)
	g.stage.shake = 0.1
	await say([["Norb", "WHO TURNED OFF THE WORLD?"], ["Norb", "It's the power. I heard the slush machine go. It said a WORD."], ["Norb", "There's a fuse box in the back. If I can FIND the back."]])


func word(id: String) -> String:
	if id.begins_with("nw_g_"): return "Take " + (GOODS[id.substr(5)] as String)
	if id == "nw_till" or id.begins_with("@") and who and id == "@" + who.who: return "Hand over %s" % GOODS[hand] if hand != "" else "Say good evening"
	if id == "nw_fuse": return "Fix the lights" if dark else "Leave it ALONE"
	return ""


func next(id: String) -> bool:
	return id == "nw_fuse" and dark


func used(id: String) -> bool:
	if id.begins_with("nw_g_"):
		if dark:
			g.bark("I've got something. It's either a candle, or it's somebody's FINGER. I need the lights on.")
			return true
		hand = id.substr(5)
		if twist == "moved":
			hand = TWIST_SWAP[hand]
			g.bark("It says %s. It's %s." % [(g.place.things[id].name as String).to_lower(), GOODS[hand]])
		Sound.play("item")
		_sign()
		return true
	if id == "nw_fuse":
		if not dark:
			g.bark("It says \"DON'T\". I'm not. I'm just standing HERE.")
			return true
		await say([["Norb", "Three switches. They've been labeled. Then they've been labeled AGAIN."], ["Norb", "\"LIGHTS IS THE SLUSH. SLUSH IS DON'T. DON'T IS THE LIGHTS. LOVE, DOT.\""]])
		await Workshop.quiz(s, ["LIGHTS", "SLUSH", "DON'T"], [["Norb", "That was the slush machine. It's started HUMMING. It's humming a TUNE."], ["Norb", "I don't know what that did. A dog's started barking, in Ohio."], []], 2)
		dark = false
		for l: Node3D in lamps: l.visible = true
		Sound.play("clunk")
		g.bark("Let there be TUBES.")
		return true
	if id == "nw_till" or who != null and id == "@" + who.who:
		if who == null or going or not way.is_empty():
			g.bark("There's nobody there. I practiced my nod.")
			return true
		var q: Array = queue[i]
		if hand == "":
			g.bark(q[1] if twist != "mumble" else ["...", "(they're looking at the shelf)", "I said it ONCE."][randi() % 3], who)
			return true
		if hand != q[2]:
			left = maxf(1.0, left - by(4.0, 8.0))
			g.bark(WRONG[randi() % WRONG.size()], who)
			Sound.play("bonk", -6.0)
			hand = ""
			_sign()
			return true
		hand = ""
		Sound.play("good")
		g.bark(q[3], who)
		_out()
		return true
	return false


func _over() -> void:
	g.ui.banner("", Color.WHITE)
	if not again: await _merv()
	else: await say([["Norb", ["That's everybody. My feet have gone FLAT. They've gone flat in the shape of a store.", "Six o'clock. Nobody's coming in. It's just me and the hot dogs. We've got an understanding.", "That's the lot. I said \"have a good one\" eight times. I meant about FIVE of them."][Workshop._next("nwgulpend", 3)]]])
	await Nights.finish("gulp", slips)


func _merv() -> void:
	g.lock()
	var p := g.place
	await say([["Norb", "That's eight customers. I've been adding it up."], ["Norb", "A rancher. A builder. A rich man. A nine year old. A lady."], ["Norb", "They've all got the same MUSTACHE."], ["Norb", "And they've all got the same shirt. And it says \"PUMP & PANTRY\"."]])
	who = p.person("Merv", DOOR.x, DOOR.z - 0.6, 200)
	Sound.play("ding")
	g.face(g.norb, who)
	await say([["Merv", "Hello. I'm a... I'm a pilot."], ["Norb", "You're MERV. From across the road. You're the COMPETITION."], ["Merv", "..."], ["Norb", "You're a SPY. You've been counting our hot dogs!"], ["Merv", "I'm not a spy, Norbert."],
		["Merv", "They opened the bypass. In March. Nobody's been in since. Not one. I open up, and I wipe the counter, and I do my \"good evening\". To the milk."], ["Merv", "I got to forgetting how it goes. What they say. What they do with their HANDS."], ["Merv", "So I thought, I'll go and see one. And there wasn't one. So I thought, well. I'll BE one."], ["Norb", "...You did five."], ["Merv", "It was a busy night. It was lovely."]])
	var n := await choose(["\"Tell Dot. She'd come in Thursdays. If you'd ask.\"", "\"I'll come to yours. I've got a lot of hats, too.\""])
	Nights.put("end_gulp", n + 1)
	await say([["Merv", "She's the competition."], ["Norb", "She sells one kind of milk. You sell one kind of milk. You're not competing. You're just STANDING near each other."], ["Merv", "...What would I wear?"], ["Norb", "I'd go with the propeller."]] if n == 0 else [["Merv", "You'd do that?"], ["Norb", "I'm a rancher Tuesdays. I'm whoever you need on a weekend."], ["Merv", "I'll do my \"good evening\". I've been working on it."], ["Merv", "Good EVENING."], ["Norb", "...That's a really good one, Merv."]])
	p.drop("Merv")
	who = null
	g.loose()


func tidy() -> void:
	for l: Node3D in lamps: l.visible = true


func mime() -> void:
	if dark: await s.use("nw_fuse")
	elif who and not going and way.is_empty():
		if i == 2 and slips == 0: left = 0.01 # he's too slow, once
		elif i == 3 and not again and hand == "": # and wrong, once
			await s.use("nw_g_map")
			await s.use("nw_till")
			await s.use("nw_g_slush")
			await s.use("nw_till")
		else:
			var want: String = queue[i][2]
			await s.use("nw_g_" + (want if twist != "moved" else TWIST_SWAP.find_key(want) as String))
			await s.use("nw_till")
