class_name Wayside
extends RefCounted
## One thing to stop for on each of the streets that had nothing but houses on them. Three visits each, and it moves on while he's away.
## What gives them away is drifting down the street: smoke, notes, a paper airplane, a balloon, a lid. The DETOUR signs do it themselves.
## Nobody's ever seen at any of them. There's a voice in a hedge, one in a tent and one in a garage, and the rest of them write.
## They open one at a time, near ones first, and there's never a notice. And two ways through, for whoever looks: a loose rail and a belt.
##
## Extras.box("wayside"): "open" [ids], "since" when the last one opened, "n" {id: visits}, "at" {id: when}, "c" {id: [what he picked]},
## "saw" {id: he's said something about what was drifting}, "rail" (it's off), "belt" (he's been through)

const BACK := 420.0 # seconds till there's something new, and he has to have gone away
const APART := 540.0 # and from one opening to the next
## id: chapter, closed cases, x, z (which side of the street), what it's called
const STOPS := {
	"wy_toast": [2, 3, -18.0, 17.2, "A hedge, smoking"],
	"wy_tent": [2, 5, 59.6, 173.2, "A little striped tent"],
	"wy_chimes": [3, 8, -52.0, 156.9, "Wind chimes"],
	"wy_planes": [4, 12, 275.0, -11.0, "Paper airplanes"],
	"wy_garage": [5, 16, 290.9, -52.8, "A garage with a ribbon on it"],
	"wy_lids": [6, 20, 99.0, 249.7, "A flap in the wall"]}
const SIGNS := [[58.7, 157.3, 1], [72.8, 157.4, 1], [73.4, 165.0, 0], [73.2, 172.9, -1]] # x, z, which way it points: 0 is toward him
const RAIL := Vector2(275, 175.2)
const BELT := Vector2(99, 230.6)
const TRAIL := {"wy_toast": "smoke", "wy_chimes": "note", "wy_planes": "plane", "wy_garage": "balloon", "wy_lids": "lid"}

const NAMES := {"The hedge": "9ac07a", "The tent": "f0b060", "The garage": "c8b8a0", "Across the street": "b0b8d8", "Two doors down": "d8b0b8"}
const MEDALS := {"wy_all": ["Good Reasons", "I only stopped to look. It was six times. It's never only looking.", "See all six things along the quiet streets through to the end."]}
const OVER := {
	"wy_toast": ["There's a hedge on Waffle Street that smokes. I said good morning to it. It said good morning.", ["", ""], 2],
	"wy_tent": ["They've got a detour up by Noodle Street. I took it. I couldn't tell you what I missed.", ["", ""], 2],
	"wy_chimes": ["Somebody's wind chimes on Noodle Street only know half a song. I've had it in my head since Tuesday.", ["", ""], 3],
	"wy_planes": ["It's raining paper airplanes on Syrup Street, over on the hill. One of them said please.", ["", ""], 4],
	"wy_garage": ["There's a garage on Butter Street with a ribbon on it. There's chairs out. Nobody's sitting in them.", ["", ""], 5],
	"wy_lids": ["I saw a lid go down Skillet Road by itself. It indicated.", ["", ""], 6]}
const FACTS := [
	"Toast's just bread that's been told something.",
	"A detour's longer on purpose. Somebody measured the short way first. Then they looked at you.",
	"Wind chimes were the first burglar alarm. They only work on wind.",
	"Every meeting's got one person in it who isn't sure what it's about. If you don't know who, go home.",
	"There are more lids than pots. Look in any kitchen. That gap's got to be somewhere.",
	"You don't cut a ribbon because it's in the way. You PUT it in the way. Nobody's ever explained that.",
]

## What he says when he sees one of those go by.
const SEEN := {
	"smoke": "That's smoke. It smells like breakfast, and it's going down the street on its own.",
	"note": "Hear that? Four notes. Then it stops, like it's forgotten what it came in for.",
	"plane": "A paper airplane. There's writing on the wing.",
	"balloon": "That's a balloon. It's left a party. There must be a party.",
	"lid": "That was a lid. It wasn't with anybody."}

## In between, and after. By how many visits he's had: the last row's for good.
const IDLE := {
	"wy_toast": [[], ["The hedge says it's fine. It's crunching.", "It coughed. I coughed back. That's all you need, really."], ["There's smoke over every roof on the street. I'm not even going to point.", "The hedge has gone quiet. It's counting chimneys."], ["White, wheat or rye. They've got a rye man back. He was only on Syrup Street.", "It's two slices to a person. Nobody's checking. That's how you know it's working.", "I've had one with jam. I've told nobody. I'm telling the hedge."]],
	"wy_tent": [[], ["He's got the kettle on. You can see the tent fogging up.", "I went around again. You notice different things."], ["Somebody's left him a pie. On the cone.", "He says it's been steady."], ["\"DETOUR CLOSED.\" So now you've got to go the way you were going.", "He's still in there. He's on his break. It started when the job finished."]],
	"wy_chimes": [[], ["It's playing my bit. I did that. ...I'm not going to clap. It's a street.", "It gets to the end now. You can feel it get there."], ["There's a mitten on it. It's a very polite sort of clonk.", "It's only wind. But it's wind with notes on."], ["It gets to the end. Then it waits. Then it changes its mind.", "One of them's asleep and one of them's awake. You'd never know which from the street."]],
	"wy_planes": [[], ["The window's open. I can hear somebody saying \"circle back\".", "It's all quiet. That's either lunch or slides."], ["There's a pointer in the flowerbed. Something happened in there.", "They've turned the lights down. It's a video now. He's going to need a minute."], ["There's a new one. \"IS THIS WHERE YOU WRITE TO? I'M AT A WEDDING. IT'S THE SPEECHES.\"", "\"DEAR WHOEVER. I'M FINE. I JUST LIKE THE FOLDING.\""]],
	"wy_garage": [[], ["It's still an inch. I can see a slipper.", "He's practicing his walk in there. It's four steps. Then you can hear him turn around."], ["It's up a foot. There's a sock, and it's tapping.", "Somebody's put a cushion on one of the chairs. Word's getting out."], ["It's open. It's just open, all the time now. He's got a sweater on.", "He waves at every car. He's got a lot of waving to catch up on."]],
	"wy_lids": [[], ["You can hear them in there. They're talking it over.", "The flap moved. I didn't say anything. I'm not the police."], ["Another one's gone. It didn't look back. They haven't got a back.", "There's a scratching noise, and then a clang. Then somebody says \"Leonard\"."], []]}

static var _t := 0.0
static var _by := 0.0 # when he can next say he's seen something


static func box() -> Dictionary: return Extras.box("wayside")
static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func n(id: String) -> int: return int(sub("n").get(id, 0))
static func open() -> Array: return box().get_or_add("open", [])
static func pick(id: String, i: int) -> int: return int((sub("c").get(id, []) as Array)[i]) if (sub("c").get(id, []) as Array).size() > i else 0
static func ripe(id: String) -> bool: return n(id) == 0 or n(id) < 3 and G.seconds - float(sub("at").get(id, 0.0)) > BACK
static func done() -> int: return STOPS.keys().filter(func(id: String) -> bool: return n(id) >= 3).size()
static func medal(id: String) -> bool: return id == "wy_all" and done() == STOPS.size()
static func on(g: Game) -> bool: return G.hero == "Norb" and G.special == "" and Dreams.on == "" and G.place == "pudding" and g.place != null and g.norb != null and g.story.cases_open()
## Whether what's there now has something new to say. It only changes while he isn't looking, so it goes by what's been put down.
static func fresh(p: Place, id: String) -> bool: return p.things.has(id) and p.things[id].get("wy", 0) > n(id)
static func wants(id: String) -> bool: return STOPS.has(id) and n(id) > 0 and Game.me != null and Game.me.place != null and fresh(Game.me.place, id)
static func left() -> Array: return [["Reasons to stop", done(), STOPS.size(), "Something's going on in a street that never had anything going on. If it drifts by you, see where it came from.", "Take a quiet street on the way to somewhere."]] if not open().is_empty() else []


static func verb(id: String) -> String:
	match id:
		"wy_toast", "wy_tent", "wy_garage": return "Talk to it"
		"wy_rail": return "Try the rail" if not box().has("rail") else ""
		"wy_lids": return "Ride the belt" if n(id) >= 3 else ""
		"wy_belt": return "Ride the belt"
	return ""


# ================================================================ putting them out

## The next one, if it's time.
static func _due() -> String:
	if G.seconds - float(box().get("since", -INF)) < APART: return ""
	for id: String in STOPS:
		if id not in open() and G.chapter >= STOPS[id][0] and Cases.closed() >= STOPS[id][1]: return id
	return ""


static func people(p: Place) -> void:
	if p.key != "pudding": return
	if not p.things.has("wy_rail"): _rail(p)
	if G.hero != "Norb" or G.special != "" or Dreams.on != "": return
	var id := _due()
	if id != "":
		open().append(id)
		box()["since"] = G.seconds
	for k: String in open(): if not p.things.has(k): _put(p, k)
	if not p.has_node("Trail") and not open().is_empty():
		var t := Trail.new()
		t.name = "Trail"
		p.add_child(t)


static func _rail(p: Place) -> void:
	p.remove("wy_rail")
	var off := box().has("rail")
	p.put("wy_rail", RAIL.x, RAIL.y, 0, {"off": off}, {"id": "wy_rail", "name": "The rail that's off" if off else "A loose rail", "reach": 1.3})


static func _put(p: Place, id: String) -> void:
	var q: Array = STOPS[id]
	var at := Vector2(q[2], q[3])
	var was: bool = p.things.has(id)
	if was: at = Vector2(p.things[id].at.x, p.things[id].at.z)
	p.remove(id)
	var up := n(id) + (1 if ripe(id) else 0) # the visit it's ready for
	var o := {"n": n(id), "up": up, "a": pick(id, 0), "b": pick(id, 1)}
	var use_ := UpPlaces.u(id, q[4])
	if was or id == "wy_lids": p.put(id, at.x, at.y, 0, o, use_)
	elif Strollers.lay(p, id, at.x, at.y, o, use_) == null: return
	p.things[id].wy = up
	if id == "wy_tent":
		for i in SIGNS.size():
			var s := "wy_sign%d" % i
			p.remove(s)
			var shut := n(id) >= 3
			var dir: int = [SIGNS[i][2], [1, 9, 2][o.a] if i == 3 and n(id) > 0 else SIGNS[i][2]][1]
			p.put("wy_sign", SIGNS[i][0], SIGNS[i][1], 0, {"to": dir, "shut": shut}, UpPlaces.u(s, "A sign", "\"DETOUR CLOSED.\" You can't even go around it. You've got to go straight there." if shut else ["\"DETOUR.\" The street's right there. It looks fine. That's what they want you to think.", "\"DETOUR.\" It goes around this house. It's a nice house.", "\"DETOUR.\" It's between two houses now. I'm in somebody's laundry.", "\"DETOUR.\" It goes back to where I was. I can see where I was."][i], {"reach": 1.1}))
	if id == "wy_lids" and n(id) >= 3 and not p.things.has("wy_belt"): p.put("wy_belt", BELT.x, BELT.y, 0, {}, {"id": "wy_belt", "name": "A conveyor belt", "reach": 1.5})


static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.5: return
	_t = 0.0
	if not on(g): return
	var p := g.place
	var me := g.norb.position
	if _due() != "" and Vector2(STOPS[_due()][2] - me.x, STOPS[_due()][3] - me.z).length() > 45.0: people(p)
	for id: String in open():
		if p.things.has(id) and ripe(id) and not fresh(p, id) and n(id) < 3 and Vector2(p.things[id].at.x - me.x, p.things[id].at.z - me.z).length() > 38.0: _put(p, id)


# ================================================================ what happens

static func use(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding": return false
	match id:
		"wy_rail":
			await _loose(g)
			return true
		"wy_belt":
			await _ride(g)
			return true
	if not STOPS.has(id): return false
	if n(id) >= 3 or not fresh(g.place, id):
		if id == "wy_lids" and n(id) >= 3: await _ride(g)
		else: g.bark(Fresh.of(IDLE[id][n(id)]))
		return true
	match id:
		"wy_toast": await _toast(g, n(id))
		"wy_tent": await _tent(g, n(id))
		"wy_chimes": await _chimes(g, n(id))
		"wy_planes": await _planes(g, n(id))
		"wy_garage": await _garage(g, n(id))
		"wy_lids": await _lids(g, n(id))
	sub("n")[id] = n(id) + 1
	sub("at")[id] = G.seconds
	_put(g.place, id)
	G.save()
	return true


static func _chose(g: Game, id: String, words: Array) -> int:
	var i := await g.ask(words)
	var l: Array = sub("c").get_or_add(id, [])
	l.append(i)
	return i


const H := "The hedge"
const T := "The tent"
const D := "The garage"


static func _toast(g: Game, v_: int) -> void:
	match v_:
		0:
			await g.talk([["Norb", "There's smoke coming out of that hedge."], [H, "No there isn't."], ["Norb", "It smells like toast."], [H, "Keep your voice down. Do you know what street this is?"], ["Norb", "It's Waffle Street."],
				[H, "They give you the iron when you move in. There's a form."], ["Norb", "And you signed it."], [H, "I panicked. A man at the block party once said he liked rye."], ["Norb", "What happened to him?"], [H, "He's on Syrup Street now. He's got nothing to put it on."],
				[H, "If anybody asks, what's the smoke?"]])
			match await _chose(g, "wy_toast", ["It's a barbecue", "It's fog", "The hedge is on fire"]):
				0: await g.talk([["Norb", "It's a barbecue."], [H, "Good. What am I grilling?"], ["Norb", "Bread."], [H, "...We'll work on it."]])
				1: await g.talk([["Norb", "It's fog."], [H, "In one spot?"], ["Norb", "It's shy."], [H, "I'll take it."]])
				2: await g.talk([["Norb", "The hedge is on fire. It's being handled."], [H, "Who's handling it?"], ["Norb", "The hedge."], [H, "That's the first time anybody's stuck up for me."]])
			Purse.earn(g, 3, "Out of the hedge, on a plate. \"FOR YOUR SILENCE.\"")
		1:
			await g.talk([[H, "It didn't work. The lady from across the street came over."], ["Norb", "About the smoke?"], [H, "She wanted to know how dark I do it."], ["Norb", "That's how they get you."], [H, "She said it was for a friend."],
				["Norb", "Did she have crumbs on her?"], [H, "...She had a lot of crumbs on her."], ["Norb", "I'm going to have a look at these chimneys. Don't move."], [H, "I'm a hedge."]])
		2:
			await g.talk([["Norb", "I counted. Every roof on this street's got smoke over it, and it's all breakfast."], [H, "All of them?"], ["Norb", "You've all got a toaster. You're all waiting for somebody else to say it."], [H, "...What do I do?"]])
			match await _chose(g, "wy_toast", ["Say it out loud", "Say nothing, happily"]):
				0:
					await g.talk([[H, "I can't just SAY it."], ["Norb", "Say it to me. I'll be standing in the street."], [H, "...I LIKE TOAST."]])
					Sound.play("creak")
					await g.talk([["Across the street", "...White or wheat?"], ["Two doors down", "Who said that?"], ["Across the street", "I've got jam."], ["Norb", "And that's how it starts."]])
				1: await g.talk([["Norb", "Nothing. It's a whole street with one secret. That's the safest place I've ever stood."], [H, "So I just carry on?"], ["Norb", "You all do. And you nod at each other."], ["Across the street", "*nods, audibly*"], [H, "...Oh, that's lovely."]])
			Purse.earn(g, 6, "In the toaster. It popped up.")


static func _tent(g: Game, v_: int) -> void:
	match v_:
		0:
			await g.talk([["Norb", "Hello? I followed your detour."], [T, "Did you? How was it?"], ["Norb", "It goes around a house."], [T, "It's a nice house."], ["Norb", "What's closed?"], [T, "Nothing's closed."], ["Norb", "Then what's it a detour from?"], [T, "Going straight there."],
				["Norb", "..."], [T, "The county had four signs left over. They said find somewhere. I've been here since March. I've got a kettle."], [T, "You're the first who's gone all the way around. Where would YOU send them?"]])
			match await _chose(g, "wy_tent", ["Around again", "Straight ahead", "Home"]):
				0: await g.talk([["Norb", "Around again. You miss things the first time."], [T, "Twice around the house. That's a tour."], ["Norb", "You can charge for that."]])
				1: await g.talk([["Norb", "Straight ahead. Nobody'll be expecting it."], [T, "A detour that doesn't turn."], ["Norb", "It's the only kind they can't follow."], [T, "I wish you worked for the county."]])
				2: await g.talk([["Norb", "Home. It's where I'm usually trying to go."], [T, "Whose?"], ["Norb", "They'll know when they get there."], [T, "...I'm going to put that on the form."]])
		1:
			await g.talk([[T, "Eleven people today. One of them waved."], ["Norb", "How do you know? You're in a tent."], [T, "I heard the sleeve."], [T, "The man in the house has never had so many people go by. He's painted the back of it."], ["Norb", "The back?"], [T, "It's the side they see now. He's put a chair out. He's put a lamp in the window."],
				["Norb", "So it goes somewhere."], [T, "It does now."]])
			Purse.earn(g, 3, "Under the tent flap. \"CONSULTANT.\"")
		2:
			await g.talk([[T, "The county rang. They want the signs back. The detour's closed."], ["Norb", "So how do people get around it?"], [T, "They can't. They'll have to go straight there."], ["Norb", "..."], [T, "I know."], ["Norb", "What'll you do?"], [T, "There's a road on the other side of town with nothing wrong with it. They want me to have a look."],
				["Norb", "They're lucky to have you."], [T, "I might stay a bit. I've just put the kettle on."]])
			Purse.earn(g, 6, "Half a day's pay. He says that's who did it.")


## It never got to the end of that. Whatever he hangs on it is the last note.
static func _chimes(g: Game, v_: int) -> void:
	match v_:
		0:
			_play(-1)
			await g.talk([["Norb", "It's wind chimes. It's mostly spoons."], ["Norb", "There's a note. \"IT PLAYS THE SAME FOUR EVERY NIGHT, AND THEN IT STOPS. I LIE THERE WAITING FOR THE REST. PLEASE HELP. M.\""], ["Norb", "There's one hook left, and a box of things to hang on it. People have been trying."]])
			var i := await _chose(g, "wy_chimes", ["Hang up a fork", "Hang up a little bell", "Hang up a flowerpot"])
			_play(i)
			match i:
				0: await g.talk([["Norb", "Ting. It's like somebody's about to make a speech."], ["Norb", "But they've sat down again. That's the best kind."]])
				1: await g.talk([["Norb", "That's a shop. Somebody's come in, and they're only looking."], ["Norb", "It's an ending, though. You know where you are with a shop."]])
				2: await g.talk([["Norb", "Thud."], ["Norb", "That's the most finished thing I've ever heard."]])
		1:
			await g.talk([["Norb", ["\"BETTER. BUT NOW IT SOUNDS LIKE SOMEBODY'S LAYING A TABLE. I GOT UP AND ATE. M.\"", "\"BETTER. BUT NOW I GET UP TO SEE WHO IT IS. M.\"", "\"BETTER. BUT THE MAN NEXT DOOR THINKS I KEEP FALLING OVER. HE'S BROUGHT SOUP. M.\""][pick("wy_chimes", 0)]], ["Norb", "It's too much for the middle of the night. It wants to be the same thing, but asleep."]])
			if await _chose(g, "wy_chimes", ["Put a mitten on it", "Hang it lower"]) == 0: await g.talk([["Norb", "There. It's got its hand over its mouth."]])
			else: await g.talk([["Norb", "There. Now it only goes off if the wind's really got something to say."]])
			_play(pick("wy_chimes", 0))
		2:
			await g.talk([["Norb", "There's a new note. \"I SLEPT. ELEVEN HOURS. I MISSED THE DENTIST. THANK YOU, WHOEVER YOU ARE. M.\""], ["Norb", "That's nice. I did that. With a box of old cutlery."], ["Norb", "...There's another one under it. It's different writing."],
				["Norb", "\"IT USED TO STOP, AND I'D MAKE UP THE REST. I'D GOT TO CHAPTER NINE. NOW IT JUST ENDS. I'M WIDE AWAKE. N.\""], ["Norb", "You can't help everybody. Not on the same street."]])
			Purse.earn(g, 7, "In an envelope, from M. There's a dollar off it, from N.")


static func _planes(g: Game, v_: int) -> void:
	match v_:
		0:
			await g.talk([["Norb", "They're all out of that window. \"HELP. I'M IN A MEETING.\""], ["Norb", "\"IT STARTED AT NINE.\" That's not so bad."], ["Norb", "\"ON TUESDAY.\""], ["Norb", "\"EVERY TIME IT'S OVER, SOMEBODY SAYS 'ONE LAST THING'.\" There's a clean one here, and a pencil. He's thought of everything."]])
			var i := await _chose(g, "wy_planes", ["\"SAY THERE'S A FIRE DRILL\"", "\"ASK WHAT IT'S ABOUT\"", "\"SAY YOU'VE GOT THE DENTIST\""])
			Sound.play("whoosh")
			await g.talk([["Norb", "Straight in the window. That's the best throw of my life."], ["Norb", "And nobody saw. That's always how it is." if i != 1 else "Somebody in there just said \"good question\"."]])
		1:
			await g.talk([["Norb", ["\"WE HAD THE FIRE DRILL. WE ALL WENT OUT ON THE LAWN. THEY HAD THE MEETING ON THE LAWN.\"", "\"I ASKED WHAT IT'S ABOUT. NOBODY KNEW. NOW THERE'S A SECOND MEETING, ABOUT THAT.\"", "\"I SAID I HAD THE DENTIST. THEY'VE INVITED HIM. HE'S GOT SLIDES.\""][pick("wy_planes", 0)]],
				["Norb", "He's in deeper than I thought."], ["Norb", "\"WHAT NOW?\" He's pressed quite hard."]])
			await _chose(g, "wy_planes", ["\"YOU SAY 'ONE LAST THING'\"", "\"GO OUT OF THE WINDOW\""])
			Sound.play("whoosh")
			await g.talk([["Norb", "In it goes. I've got an arm. Nobody ever told me I'd got an arm."]])
		2:
			if pick("wy_planes", 1) == 0: await g.talk([["Norb", "It's from him. \"I SAID 'ONE LAST THING', AND THEN I DIDN'T SAY ANYTHING.\""], ["Norb", "\"IT WENT QUIET. THEN THEY ALL STOOD UP. I'M HOME. I'VE GOT A DOG. I'D FORGOTTEN.\""], ["Norb", "There's a pawprint on it. He's signed as well."]])
			else: await g.talk([["Norb", "It's from him. \"I WENT OUT OF THE WINDOW. IT TOOK ME AN HOUR TO GET MY NERVE UP.\""], ["Norb", "\"IT'S THE GROUND FLOOR. IT'S ALWAYS BEEN THE GROUND FLOOR.\""], ["Norb", "...I'm going to go home and think about that."]])
			Purse.earn(g, 9, "The last plane's made of money. It flies terribly.")


static func _garage(g: Game, v_: int) -> void:
	match v_:
		0:
			await g.talk([["Norb", "There's a ribbon. There are chairs. Is it a shop?"], [D, "Is somebody there? Have they come?"], ["Norb", "There's me."], [D, "How many's that?"], ["Norb", "One."], [D, "That's up on last year."], ["Norb", "What are you opening?"], [D, "The door. It's been stuck eleven years."],
				["Norb", "With you in there?"], [D, "There's a side door. I go home for supper. But I told everybody I'd come out of this one."], ["Norb", "..."], ["Norb", "I'd do exactly the same."]])
			match await _chose(g, "wy_garage", ["Push it", "Have a word with it", "Sit down and watch"]):
				0:
					Sound.play("groan")
					await g.talk([["Norb", "Nnngh."], [D, "It's moved. It's up an inch!"], [D, "I can see sandals."]])
				1:
					Sound.play("creak")
					await g.talk([["Norb", "Listen. Nobody's making you. You take as long as you want."], [D, "...It's gone up an inch."], ["Norb", "They only ever get shouted at."]])
				2:
					Sound.play("creak")
					await g.talk([["Norb", "I'll sit. You've got to have somebody sitting."], [D, "...It's gone up an inch."], ["Norb", "It likes a crowd. It was shy, that's all."]])
			Purse.earn(g, 3, "Slid out under the door. \"FRONT ROW REFUND.\"")
		1:
			await g.talk([[D, "It's up a foot! I had MY foot out. Nine people came."], ["Norb", "To see a foot?"], [D, "They clapped."], [D, "I'll need something to say, when it goes. I've written forty pages."], ["Norb", "How many of them are about the door?"], [D, "All of them."]])
			match await _chose(g, "wy_garage", ["\"Just say good morning\"", "\"Thank the door\"", "\"Don't say anything\""]):
				0: await g.talk([[D, "Good morning."], ["Norb", "See? I was listening."]])
				1: await g.talk([[D, "Thank it? It's had eleven years off me."], ["Norb", "That's why it's got to be you."]])
				2: await g.talk([[D, "Nothing at all?"], ["Norb", "You'll be standing in a door that's open. That's the whole speech."]])
		2:
			await g.talk([["Norb", "It's open."], [D, "It went up at four this morning. By itself. There wasn't anybody here."], ["Norb", "Oh."], [D, ["I said \"good morning\" anyway. A cat looked at me.", "I thanked it anyway. It went back down a bit. I think it was moved.", "So I just stood in it. You were right. I stood there till it got light."][pick("wy_garage", 1)]],
				["Norb", "So that's it. You're out."], [D, "I'm out. It's wonderful."], [D, "...I can't get it to shut."], ["Norb", "I'll sit down."]])
			Purse.earn(g, 9, "He's cut the ribbon into tickets. He's buying yours back.")


static func _lids(g: Game, v_: int) -> void:
	match v_:
		0:
			Sound.play("roll")
			await g.talk([["Norb", "It's the lid factory. They're getting out."], ["Norb", "Somebody's keeping count, in chalk. \"GONE: 41.\" There's a note as well."], ["Norb", "\"IF YOU SEE ONE, SEND IT BACK. THEY DON'T FIT ANYTHING. WE'VE CHECKED.\""], ["Norb", "...Here's one now."]])
			if await _chose(g, "wy_lids", ["Send it back in", "Let it go"]) == 0:
				Sound.play("clunk")
				await g.talk([["Norb", "In you go."], ["Norb", "There was a clang. ...There was another clang."], ["Norb", "It's come back out. It's got a friend with it."]])
			else: await g.talk([["Norb", "I didn't see a thing. Keep to the right."], ["Norb", "It's gone up the road. There are pots in this town that've been waiting years."]])
		1:
			await g.talk([["Norb", "\"GONE: 63.\" It's underlined."], ["Norb", "\"WHOEVER'S HELPING THEM: THEY'LL BE SORRY. IT'S ALL SAUCEPANS OUT THERE.\""], ["Norb", "Nobody fits anything if they stay in a factory. I read that. On a napkin. I wrote the napkin."]])
			if await _chose(g, "wy_lids", ["Put up a sign for the lids", "Put out a pot"]) == 0: await g.talk([["Norb", "\"POTS, THIS WAY.\" I've put an arrow on it."], ["Norb", "I don't know if they can read. I don't know if they can't."]])
			else: await g.talk([["Norb", "It's one of Mom's. It lost its lid in the move. She's never got over it."], ["Norb", "I'll just leave it here. No pressure."]])
		2:
			await g.talk([["Norb", "\"GONE: 64.\" And then it stops."], ["Norb", "There's a pot on the sidewalk, and there's a lid on it. It's a perfect fit." if pick("wy_lids", 1) == 1 else "There's a pot under my sign, and there's a lid on it. It's a perfect fit. Somebody read it."],
				["Norb", "There's a new note. \"WE TAKE IT BACK. ALL OF US WENT OUT TO LOOK. IT'S VERY QUIET IN HERE NOW.\""], ["Norb", "\"THE BELT'S STILL RUNNING. IT GOES RIGHT THROUGH TO THE BACK. HELP YOURSELF.\""], ["Norb", "I'm not a lid. ...I'm about the right width for one, though."]])
			Purse.earn(g, 8, "In the pot. \"LOST PROPERTY REWARD.\"")


## The garden's got one gate, on Noodle Street. Now it's got a rail that isn't one.
static func _loose(g: Game) -> void:
	if box().has("rail"):
		g.bark(Fresh.of(["You step over it. You don't say anything. That's the arrangement.", "It's only a rail. Somebody was TIRED of going around."]))
		return
	Sound.play("creak")
	box()["rail"] = 1
	_rail(g.place)
	await g.talk([["Norb", "This one's not nailed on. It never was. It's just leaning there, looking like the others."], ["Norb", "You can go straight through the garden, then. Noodle Street to Pickle Street, and nobody waves a trowel at you."]])
	G.save()


## In at one end of the lid factory, and out at the other.
static func _ride(g: Game) -> void:
	var north := g.norb.position.z < 240.0
	var p := g.place
	g.lock()
	Sound.play("roll")
	await g.ui.fade(1.0, 0.35)
	await g.wait(0.9)
	g.norb.position = p.nearest_free(Vector3(STOPS.wy_lids[2] - 0.4, 0, STOPS.wy_lids[3] + 1.6) if north else Vector3(BELT.x, 0, BELT.y - 2.4))
	g.stage.focus = g.norb.position
	Sound.play("clunk")
	await g.ui.fade(0.0, 0.35)
	g.loose()
	if box().has("belt"): g.bark(Fresh.of(["Straight through. I kept my elbows in.", "It's dark, it's warm, and somebody stamps you. I've got \"9 INCH\" on my sleeve.", "I've been inspected. I passed."]))
	else: await g.talk([["Norb", "I'm on the other side of the factory."], ["Norb", "I went through a stamp. It says I'm a \"9 INCH, WITH KNOB\". I'm choosing to be flattered."]])
	box()["belt"] = 1


## On his map: the ways through that he's found.
static func sketch(a: Atlas) -> void:
	if a.place.key != "pudding": return
	for q: Array in [["rail", RAIL + Vector2(-2, -15), RAIL + Vector2(0, 2)], ["belt", BELT + Vector2(0, -3), Vector2(STOPS.wy_lids[2], STOPS.wy_lids[3] + 4)]]:
		if box().has(q[0]): a.sheet.draw_dashed_line(a.spot(q[1].x, q[1].y), a.spot(q[2].x, q[2].y), Color("a83a2c"), 5.0, 11.0, true)


## The four notes, and what he's hung up for the fifth. -1 is nothing yet.
static func _play(last: int, db := 0.0, at := Vector3.INF) -> void:
	for i in 5:
		if i == 4 and last < 0: return
		var what: Array = ["ding", db - 3.0, [1.0, 1.19, 0.89, 1.33][i]] if i < 4 else [["cn_pin", db, 1.5], ["bell", db - 6.0, 1.2], ["thud", db, 1.0]][last]
		Game.me.get_tree().create_timer(i * 0.34).timeout.connect(func() -> void: Sound.play(what[0], what[1], what[2], Sound.side(at) if at != Vector3.INF else 0.0))


# ================================================================ what drifts by

## Comes down the street from whatever there is to find, till he's found it. After that only now and then, and only if he's near.
class Trail extends Node3D:
	var next := 3.0
	var sent := {} # how many of each since he got here: after a few, he's either seen it or he isn't interested
	var going: Array = [] # [what, which way, how old, its kind, which one it's from]

	func _process(dt: float) -> void:
		var g := Game.me
		if g == null or g.place != get_parent() or g.norb == null: return
		for q: Array in going.duplicate():
			q[2] += dt
			var m: Node3D = q[0]
			m.position += q[1] * dt
			match q[3]:
				"smoke": m.scale = Vector3.ONE * (0.5 + q[2] * 0.14) * clampf((11.0 - q[2]) / 2.5, 0.01, 1.0)
				"note", "balloon":
					m.position.y += (0.05 + sin(q[2] * 2.2) * 0.22) * dt
					m.rotation.z = sin(q[2] * 1.7) * 0.16
				"plane":
					m.position.y = maxf(0.06, 2.1 - q[2] * 0.19 + sin(q[2] * 1.4) * 0.25)
					m.rotation.x = cos(q[2] * 1.4) * 0.16
					if m.position.y < 0.1: q[1] = Vector3.ZERO
				"lid": (m.get_child(0) as Node3D).rotation.z -= signf(q[1].x) * q[1].length() / 0.42 * dt
			if q[3] != "smoke": m.scale = Vector3.ONE * clampf(minf(q[2] * 3.0, (13.0 - q[2]) * 2.0), 0.01, 1.0)
			if q[2] > (11.0 if q[3] == "smoke" else 13.0):
				m.queue_free()
				going.erase(q)
		next -= dt
		if next > 0.0: return
		next = 1.0
		if not Wayside.on(g) or g.place.inside >= 0: return
		var me := g.norb.position
		for id: String in Wayside.TRAIL:
			if not g.place.things.has(id) or Wayside.n(id) >= 3: continue
			var at: Vector3 = g.place.things[id].at
			var way := Vector3(me.x - at.x, 0, me.z - at.z)
			if absf(way.x) > 62.0 or absf(way.z) > (10.0 if id != "wy_lids" else 16.0) or way.length() < 5.0: continue
			send(id, at, me)
			sent[id] = int(sent.get(id, 0)) + 1
			next = 40.0 if Wayside.n(id) > 0 or sent[id] > 8 else 11.0 if id == "wy_chimes" else randf_range(5.0, 7.5)
			if id == "wy_chimes": Wayside._play(Wayside.pick(id, 0) if Wayside.n(id) else -1, -9.0 - way.length() * 0.28, at)
			if Wayside.n(id) == 0 and not Wayside.sub("saw").has(id) and g.busy == 0 and g.guards.is_empty() and g.norb.talking <= 0.0 and not g.robot:
				Wayside.sub("saw")[id] = 1
				if not Pointed.sub("told").has(id): Pointed.sub("told")[id] = [1, G.seconds] # and that's a question mark on the map
				get_tree().create_timer(2.2).timeout.connect(func() -> void: if is_instance_valid(g) and g.busy == 0: g.bark(Wayside.SEEN[Wayside.TRAIL[id]]))
			return

	## One of them, from that end of the street, or from the edge of what he can see if it's farther than that.
	func send(id: String, at: Vector3, me: Vector3) -> void:
		var kind: String = Wayside.TRAIL[id]
		var to := 1.0 if me.x > at.x else -1.0
		var z := at.z + (-2.6 if id in ["wy_toast", "wy_chimes", "wy_planes"] else 4.2 if id == "wy_garage" else 11.0) # over the sidewalk
		var from := at.x if absf(me.x - at.x) < 10.0 else me.x - to * 10.0
		var m := Kit.prop("wy_c_" + kind)
		if kind == "lid": # it turns, and what it's in goes along
			var holder := Node3D.new()
			holder.add_child(m)
			m.position.y = 0.42
			m = holder
		m.position = Vector3(from, {"smoke": 1.7, "note": 1.5, "plane": 2.1, "balloon": 2.0, "lid": 0.0}[kind], z + randf_range(-0.7, 0.7))
		m.scale = Vector3.ONE * 0.01
		if kind == "plane": m.rotation.y = PI / 2 * to
		add_child(m)
		going.append([m, Vector3(to * {"smoke": 1.0, "note": 1.3, "plane": 2.6, "balloon": 1.1, "lid": 2.4}[kind], 0.06 if kind == "smoke" else 0.0, 0), 0.0, kind, id])


# ================================================================ how they look

const WOOD := Color("8a6a48")
const WHITE := Color("f0ece0")
const DARK := Color("2c2a30")
const RED := Color("c8483a")
const STEEL := Color("a8b0b8")
const LEAF := Color("4f7a42")
const ORANGE := Color("e8842c")


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("wy_"): return false
	var had := int(o.get("n", 0))
	var up := int(o.get("up", 1))
	match kind:
		"wy_c_smoke":
			m.size = Vector3.ZERO
			for q: Array in [[0, 0, 0, 0.26], [0.24, 0.08, 0.04, 0.2], [-0.22, 0.03, 0.02, 0.18], [0.05, 0.2, -0.02, 0.19]]: m.ball(v(q[0], q[1], q[2]), Vector3.ONE * float(q[3]), Color("d0ccc6"), 0, 0.25, 5, 8)
		"wy_c_note":
			m.size = Vector3.ZERO
			for x: float in [-0.14, 0.14]: m.ball(v(x, 0, 0), v(0.1, 0.075, 0.05), Color("f0c050"), 0, 0.5, 5, 8).bar(v(x + 0.085, 0, 0), v(x + 0.085, 0.42, 0), 0.03, Color("f0c050"), 0, 0.5, 5)
			m.bar(v(-0.055, 0.42, 0), v(0.225, 0.42, 0), 0.045, Color("f0c050"), 0, 0.5, 5)
		"wy_c_plane": _plane(m, Vector3.ZERO, 0, 0, 1.5)
		"wy_c_balloon":
			m.size = Vector3.ZERO
			m.ball(v(0, 0.5, 0), v(0.24, 0.29, 0.24), RED, 0, 0.12, 7, 10).bar(v(0, 0.22, 0), v(0.05, -0.45, 0), 0.01, WHITE, 0, 0, 3)
		"wy_c_lid":
			m.size = Vector3.ZERO
			_lid(m, Vector3.ZERO, v(90, 0, 0), 0.42)
		"wy_toast":
			m.size = v(3.0, 1.2, 1.2)
			for i in 5: m.soft(v(-1.2 + i * 0.6, 0.58, 0.3 + (0.04 if i % 2 else -0.02)), v(0.78, 1.16 + (i * 7 % 3) * 0.06, 0.66), 0.2, LEAF.darkened((i * 3 % 4) * 0.04), 6)
			var out_: bool = had >= 3 and int(o.get("b", 0)) == 0
			if out_: # it's all out in the open
				m.box(v(0.1, 0.98, -0.4), v(2.4, 0.06, 0.7), WOOD, 1)
				for s: float in [-1.0, 1.2]: m.bar(v(s, 0, -0.4), v(s, 0.95, -0.4), 0.04, WOOD, 1, 0, 5)
				for i in 3: _toaster(m, v(-0.75 + i * 0.78, 1.01, -0.4), [Color("c0c8d0"), Color("d86a5a"), Color("7ab0a8")][i])
			else: _toaster(m, v(0.3, 1.06, -0.12), Color("c0c8d0"))
			for q: Array in [[0.3, 1.75, 0.13], [0.42, 1.98, 0.17], [0.3, 2.26, 0.2]]: m.ball(v(q[0], q[1] + (0.3 if out_ else 0.0), -0.25), Vector3.ONE * float(q[2]), Color("d0ccc6"), 0, 0.2, 5, 8)
			if had > 0: HsYards.sign_(m, -0.8, 0.72, 0.68, 1.15, ("TOAST" if out_ else "NOTHING\nTO SEE") if had >= 3 else ["BARBECUE", "FOG", "HEDGE FIRE\n(HANDLED)"][int(o.get("a", 0))], 0.2)
		"wy_sign":
			m.size = v(0.5, 1.0, 0.4)
			for s: float in [-0.42, 0.42]: m.bar(v(s, 0, 0.16), v(s, 0.86, 0), 0.03, STEEL, 0, 0, 5).bar(v(s, 0, -0.18), v(s, 0.86, 0), 0.03, STEEL, 0, 0, 5)
			m.box(v(0, 0.78, 0.05), v(1.25, 0.62, 0.04), ORANGE)
			if o.get("shut", false): m.say(v(0, 0.78, 0.075), Vector3.ZERO, "DETOUR\nCLOSED", 0.22, DARK)
			elif int(o.get("to", 1)) == 9: m.say(v(0, 0.78, 0.075), Vector3.ZERO, "STRAIGHT\nAHEAD", 0.2, DARK)
			elif int(o.get("to", 1)) == 2: m.say(v(0, 0.78, 0.075), Vector3.ZERO, "HOME", 0.3, DARK)
			else:
				m.say(v(0, 0.93, 0.075), Vector3.ZERO, "DETOUR", 0.22, DARK)
				var t := int(o.get("to", 1))
				if t == 0: m.box(v(0, 0.68, 0.08), v(0.05, 0.2, 0.01), DARK).at(v(0, 0.58, 0.08), v(0, 0, 45)).box(v(0, 0, 0), v(0.12, 0.12, 0.01), DARK).at()
				else: m.box(v(-t * 0.05, 0.63, 0.08), v(0.5, 0.055, 0.01), DARK).at(v(t * 0.24, 0.63, 0.08), v(0, 0, 45)).box(v(0, 0, 0), v(0.13, 0.13, 0.01), DARK).at()
		"wy_tent":
			m.size = v(1.8, 1.7, 1.5)
			for i in 6: # stripes, all the way around
				var c := RED if i % 2 else WHITE
				var x := -0.75 + i * 0.3
				m.box(v(x, 0.6, 0.7), v(0.3, 1.2, 0.04), c).box(v(x, 0.6, -0.7), v(0.3, 1.2, 0.04), c)
				for s: float in [-1.0, 1.0]: m.at(v(x, 1.44, s * 0.36), v(s * 34, 0, 0)).box(Vector3.ZERO, v(0.3, 0.04, 0.9), c).at()
			for s: float in [-0.88, 0.88]: m.box(v(s, 0.6, 0), v(0.04, 1.2, 1.4), WHITE).at(v(s, 1.2, 0), v(0, 0, 0)).gable(v(0, 0, 0), v(0.04, 0.5, 1.4), WHITE).at()
			m.box(v(0.05, 0.5, 0.725), v(0.5, 1.0, 0.02), DARK).ball(v(-0.45, 0.1, 1.0), v(0.13, 0.11, 0.13), STEEL, 0, 0, 5, 8)
			m.cyl(v(0.95, 0, 0.85), 0.2, 0.2, 0.04, ORANGE, 0, 0, 10).cyl(v(0.95, 0.04, 0.85), 0.14, 0.03, 0.5, ORANGE, 0, 0, 10).cyl(v(0.95, 0.2, 0.85), 0.108, 0.075, 0.13, WHITE, 0, 0, 10)
			if up >= 2 or had >= 2: m.box(v(-1.3, 0.42, 0.5), v(0.44, 0.05, 0.44), Color("5a8ab0")).box(v(-1.3, 0.7, 0.28), v(0.44, 0.5, 0.05), Color("5a8ab0")).box(v(-1.3, 0.2, 0.5), v(0.36, 0.4, 0.36), STEEL)
			if had >= 3: m.box(v(0.05, 0.75, 0.75), v(0.62, 0.26, 0.02), WHITE).say(v(0.05, 0.75, 0.765), Vector3.ZERO, "ON BREAK", 0.13, DARK, "hand")
		"wy_chimes":
			m.size = v(2.2, 1.9, 0.5)
			for s: float in [-1.0, 1.0]: m.bar(v(s, 0, 0), v(s, 1.95, 0), 0.055, WOOD, 1, 0, 6)
			m.bar(v(-1.15, 1.95, 0), v(1.15, 1.95, 0), 0.05, WOOD, 1, 0, 6)
			for i in 4: # spoons
				var x := -0.75 + i * 0.36
				var y: float = [1.2, 1.1, 1.28, 1.02][i]
				m.bar(v(x, 1.95, 0), v(x, y + 0.42, 0), 0.008, WHITE, 0, 0, 3).bar(v(x, y + 0.42, 0), v(x, y, 0), 0.022, STEEL, 0, 0.1, 5).ball(v(x, y - 0.08, 0), v(0.075, 0.12, 0.03), STEEL, 0, 0.1, 5, 8)
			if had > 0:
				var y := 1.16 if had == 1 or int(o.get("b", 0)) == 0 else 0.72
				m.bar(v(0.72, 1.95, 0), v(0.72, y + 0.2, 0), 0.01, WHITE, 0, 0, 3)
				match int(o.get("a", 0)):
					0:
						m.bar(v(0.72, y + 0.25, 0), v(0.72, y - 0.1, 0), 0.025, STEEL, 0, 0.1, 5).box(v(0.72, y - 0.12, 0), v(0.16, 0.05, 0.03), STEEL, 0, 0.1)
						for i in 3: m.bar(v(0.66 + i * 0.06, y - 0.12, 0), v(0.66 + i * 0.06, y - 0.3, 0), 0.014, STEEL, 0, 0.1, 4)
					1: m.cyl(v(0.72, y - 0.12, 0), 0.17, 0.07, 0.26, Color("e0b040"), 0, 0.1, 10).ball(v(0.72, y - 0.13, 0), v(0.05, 0.05, 0.05), DARK, 0, 0, 4, 6)
					2: m.cyl(v(0.72, y - 0.14, 0), 0.12, 0.19, 0.3, Color("c06a40"), 0, 0, 10).cyl(v(0.72, y + 0.12, 0), 0.21, 0.21, 0.06, Color("c06a40"), 0, 0, 10)
				if had > 1 and int(o.get("b", 0)) == 0: m.soft(v(0.72, y - 0.2, 0.03), v(0.3, 0.34, 0.26), 0.12, RED, 0, 0, 5, 8).ball(v(0.89, y - 0.12, 0.05), v(0.07, 0.1, 0.07), RED, 0, 0, 4, 6)
			m.box(v(-1.0, 1.1, 0.08), v(0.4, 0.46, 0.02), WHITE, 13).say(v(-1.0, 1.12, 0.095), Vector3.ZERO, "PLEASE\nHELP" if had == 0 else "BETTER" if had < 2 or up < 3 else "THANK\nYOU", 0.11, DARK, "hand")
			m.box(v(-0.3, 0.16, 0.05), v(0.6, 0.32, 0.4), Color("b8935e"), 13)
		"wy_planes":
			m.size = v(2.6, 0.3, 1.2)
			for i in ([9, 13, 18, 3][clampi(had if up > had or had >= 3 else had - 1, 0, 3)] as int): _plane(m, v(sin(i * 2.4) * (0.4 + i * 0.075), 0.07 + (i % 4) * 0.075, cos(i * 2.4) * (0.25 + i * 0.05)), i * 77.0, (i % 3) * 7.0 - 5.0, 1.25, i)
			m.bar(v(1.3, 0, -0.5), v(1.3, 0.85, -0.5), 0.03, WOOD, 1, 0, 5).box(v(1.3, 0.92, -0.42), v(0.4, 0.3, 0.12), Color("5a7a9a")).box(v(1.3, 0.99, -0.35), v(0.24, 0.03, 0.02), DARK)
			if had >= 3: m.say(v(1.3, 0.88, -0.35), Vector3.ZERO, "MAIL", 0.12, WHITE)
		"wy_garage":
			m.size = v(3.6, 2.4, 2.2)
			var gap: float = [0.0, 0.1, 0.5, 2.0][clampi(maxi(had, up - 1), 0, 3)]
			var wall := Color("d8c8a8")
			m.box(v(-1.55, 1.15, 0), v(0.5, 2.3, 2.2), wall, 9).box(v(1.55, 1.15, 0), v(0.5, 2.3, 2.2), wall, 9).box(v(0, 1.15, -1.0), v(2.7, 2.3, 0.2), wall.darkened(0.55), 9).box(v(0, 2.2, 0.5), v(2.7, 0.24, 1.2), wall, 9)
			m.box(v(0, 0.01, 0.1), v(2.6, 0.02, 2.0), DARK).at(v(0, 2.32, 0)).gable(Vector3.ZERO, v(3.9, 0.7, 2.5), Color("7a4a3a"), 3).at()
			if gap < 1.9:
				m.box(v(0, gap + (2.1 - gap) / 2, 0.95), v(2.6, 2.1 - gap, 0.08), Color("8ab0b8"))
				for i in 3: m.box(v(0, gap + 0.4 + i * 0.5, 1.0), v(2.5, 0.03, 0.02), Color("6a909a"))
			else:
				m.box(v(0, 1.98, 0.95), v(2.6, 0.2, 0.08), Color("8ab0b8")).box(v(-0.5, 0.42, 0.1), v(0.5, 0.06, 0.5), WOOD, 1).box(v(-0.5, 0.75, -0.14), v(0.5, 0.6, 0.06), WOOD, 1).box(v(-0.5, 0.2, 0.1), v(0.4, 0.4, 0.4), WOOD.darkened(0.2), 1)
				m.bar(v(0.6, 0, -0.3), v(0.6, 1.2, -0.3), 0.03, DARK, 0, 0, 5).cyl(v(0.6, 1.15, -0.3), 0.28, 0.16, 0.28, Color("f4d890"), 0, 0.6, 10).light(v(0.5, 1.2, 0.3), Color("ffd890"), 0.9, 3.5)
			if had < 3 and up < 3: # the ribbon, and a bow in the middle
				m.box(v(0, 1.0, 1.06), v(2.8, 0.13, 0.02), RED)
				for s: float in [-1.0, 1.0]: m.at(v(s * 0.16, 1.02, 1.1), v(0, 0, s * 24)).ball(Vector3.ZERO, v(0.17, 0.1, 0.05), RED, 0, 0, 5, 8).at()
			else: for s: float in [-1.0, 1.0]: m.box(v(s * 1.32, 0.72, 1.12), v(0.12, 0.7, 0.02), RED)
			for q: Array in [[-1.75, Color("e8b83a")], [-1.5, RED], [1.6, Color("5a8ac0")], [1.82, Color("e8b83a")]]: m.ball(v(q[0], 2.75 + absf(q[0]) * 0.12, 1.15), v(0.19, 0.23, 0.19), q[1], 0, 0.1, 6, 9).bar(v(q[0], 2.5, 1.15), v(signf(q[0]) * 1.6, 2.0, 1.12), 0.008, WHITE, 0, 0, 3)
			for i in 4: _chair(m, v(-1.25 + i * 0.82, 0, 2.35), had > 0 and i == 1)
		"wy_lids":
			m.size = v(1.6, 0.6, 1.0)
			m.box(v(-0.4, 0.55, -0.55), v(1.1, 1.1, 0.06), DARK).box(v(-0.4, 1.14, -0.52), v(1.24, 0.1, 0.14), STEEL)
			for s: float in [-1.0, 0.2]: m.box(v(s, 0.55, -0.52), v(0.08, 1.1, 0.14), STEEL)
			m.at(v(-0.4, 0.95, -0.36), v(-38, 0, 0)).box(v(0, 0, 0), v(1.04, 0.46, 0.04), Color("c8a83a")).at() # the flap
			m.at(v(-0.4, 0.2, 0.02), v(17, 0, 0)).box(Vector3.ZERO, v(0.95, 0.06, 1.15), Color("4a4a50"), 4).at()
			m.box(v(0.85, 1.12, -0.5), v(0.9, 0.7, 0.05), WOOD, 1).box(v(0.85, 1.12, -0.47), v(0.8, 0.6, 0.02), Color("33453c")).say(v(0.85, 1.12, -0.455), Vector3.ZERO, "GONE:\n" + ("41" if up < 2 else "63" if up < 3 else "64"), 0.22, WHITE, "hand")
			for q: Array in ([[0.6, 0.0, 0.14], [0.75, 0.05, 0.1]] if had < 3 and up < 3 else []): _lid(m, v(q[0], 0.1 + q[1], q[2]), v(8, 0, 6), 0.3)
			if had == 1 and up == 1: pass
			elif had >= 2 or up >= 3:
				if int(o.get("b", 0)) == 0: HsYards.sign_(m, -1.9, 0.62, 0.0, 1.0, "POTS,\nTHIS WAY", 0.17)
				var x := -1.55
				m.cyl(v(x, 0, 0.55), 0.3, 0.32, 0.36, Color("b8483a"), 0, 0.05, 14)
				for s: float in [-0.36, 0.36]: m.box(v(x + s, 0.27, 0.55), v(0.12, 0.05, 0.16), DARK)
				if up >= 3 or had >= 3: _lid(m, v(x, 0.39, 0.55), Vector3.ZERO, 0.33)
		"wy_belt":
			m.size = v(1.2, 0.6, 1.6)
			m.box(v(0, 0.42, 0), v(1.0, 0.1, 2.2), Color("3a3a40"), 4)
			for z: float in [-0.95, 0.0, 0.9]: m.bar(v(-0.52, 0.42, z), v(0.52, 0.42, z), 0.09, STEEL, 0, 0, 8)
			for x: float in [-0.5, 0.5]: for z: float in [-0.85, 0.7]: m.bar(v(x, 0, z), v(x, 0.42, z), 0.04, Color("c8a83a"), 0, 0, 5)
			_lid(m, v(0.05, 0.5, -0.5), Vector3.ZERO, 0.3)
		"wy_rail":
			var c := Color("b08a5a")
			if o.get("off", false):
				m.size = Vector3.ZERO
				for x: float in [-0.94, 0.94]: m.box(v(x, 0.32, 0), v(0.12, 0.64, 0.12), WOOD, 1)
				m.at(v(-0.8, 0.03, 0.42), v(0, 62, 0)).box(v(0, 0, 0), v(1.7, 0.05, 0.09), c, 1).at().at(v(-0.62, 0.04, 0.5), v(0, 74, 0)).box(v(0, 0.02, 0), v(1.7, 0.05, 0.09), c, 1).at()
			else:
				m.size = v(2.0, 0.6, 0.16)
				for x: float in [-0.94, 0.94]: m.box(v(x, 0.32, 0), v(0.12, 0.64, 0.12), WOOD, 1)
				m.at(v(0, 0.24, 0), v(0, 0, 4)).box(Vector3.ZERO, v(2.0, 0.09, 0.05), c, 1).at().at(v(0.04, 0.46, 0.05), v(0, 0, -7)).box(Vector3.ZERO, v(2.0, 0.09, 0.05), c, 1).at()
		_: return false
	return true


static func _plane(m: Kit.Mesher, at: Vector3, turn: float, tip: float, s := 1.0, i := 0) -> void:
	if at == Vector3.ZERO: m.size = Vector3.ZERO
	var c: Color = [Color("f4f0e4"), Color("e4ecf4"), Color("f4e8c0")][i % 3]
	m.at(at, v(tip, turn, 0), Vector3.ONE * s)
	for k: float in [-1.0, 1.0]:
		m.at(at, v(tip, turn, k * 12.0), Vector3.ONE * s)
		var a := v(0, 0, 0.24)
		var b := v(k * 0.25, 0.03, -0.17)
		var d := v(0, 0, -0.16)
		m.quad(a, b, d, d, c, 0, 0.16).quad(a, d, b, b, c.darkened(0.06), 0, 0.12) # paper's got two sides
	m.at(at, v(tip, turn, 0), Vector3.ONE * s).box(v(0, -0.035, -0.02), v(0.012, 0.06, 0.3), c.darkened(0.16)).at()


static func _toaster(m: Kit.Mesher, at: Vector3, c: Color) -> void:
	m.soft(at + v(0, 0.15, 0), v(0.42, 0.3, 0.26), 0.07, c, 0, 0.05, 5, 8)
	for x: float in [-0.09, 0.09]: m.soft(at + v(x, 0.35, 0), v(0.05, 0.2, 0.19), 0.03, Color("c88a48"), 0, 0.05, 4, 8)


static func _lid(m: Kit.Mesher, at: Vector3, turn: Vector3, r: float) -> void:
	m.at(at, turn).cyl(v(0, -0.02, 0), r, r, 0.035, STEEL, 0, 0.05, 16).cyl(v(0, 0.015, 0), r * 0.93, r * 0.4, 0.09, STEEL.lightened(0.12), 0, 0.05, 16).ball(v(0, 0.14, 0), v(0.06, 0.05, 0.06), DARK, 0, 0, 5, 8).at()


static func _chair(m: Kit.Mesher, at: Vector3, cushion: bool) -> void:
	var c := Color("8a929a")
	m.box(at + v(0, 0.42, 0), v(0.42, 0.04, 0.4), c).box(at + v(0, 0.72, 0.21), v(0.42, 0.26, 0.04), c)
	for x: float in [-0.18, 0.18]: m.bar(at + v(x, 0, -0.18), at + v(x, 0.85, 0.22), 0.016, DARK, 0, 0, 4).bar(at + v(x, 0, 0.2), at + v(x, 0.42, -0.16), 0.016, DARK, 0, 0, 4)
	if cushion: m.soft(at + v(0, 0.48, 0), v(0.38, 0.1, 0.36), 0.05, RED, 0, 0, 4, 8)


# ================================================================ the robot

## Goes back to each three times, with something new every time, by every way of answering. Then through the rail and the factory.
static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: along the streets, " + t)
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	var was := [G.cases.duplicate(), G.chapter]
	G.chapter = 7
	for i in 20: G.cases[Cases.LIST[i].id] = -1
	for i in STOPS.size():
		people(p)
		if open().size() != i + 1: bad.call("%d are open, and it ought to be %d" % [open().size(), i + 1])
		people(p)
		if open().size() != i + 1: bad.call("two opened at once")
		box()["since"] = -INF
	people(p)
	var way := p.path(p.nearest_free(Vector3(271, 0, 156)), p.nearest_free(Vector3(275, 0, 178)))
	var long := way.size()
	for id: String in STOPS:
		if not p.things.has(id):
			bad.call("there's no room for " + id)
			continue
		var at: Vector3 = p.things[id].at
		var to := p.path(p.nearest_free(Vector3(14, 0, 40)), at)
		if to.is_empty() or to[-1].distance_to(at * Vector3(1, 0, 1)) > float(p.things[id].reach) + 0.3: bad.call("can't get to " + id)
		g.norb.position = p.nearest_free(at + Vector3(0, 0, 2.0))
		for i in 3:
			if not fresh(p, id): bad.call("%s has nothing new, the %dth time" % [id, i + 1])
			await s.use(id)
			if n(id) != i + 1: bad.call("%s didn't move on" % id)
			if i < 2: await s.use(id) # too soon
			if n(id) != i + 1: bad.call("%s doesn't wait" % id)
			sub("at")[id] = -INF
			_t = 9.0
			g.norb.position = p.nearest_free(Vector3(14, 0, 40))
			tick(g, 0.0)
			g.norb.position = p.nearest_free(at + Vector3(0, 0, 2.0))
	G.extra["wayside"] = JSON.parse_string(JSON.stringify(box()))
	if not medal("wy_all") or left()[0][1] != 6: bad.call("that isn't all of them")
	await s.use("wy_rail")
	await s.use("wy_rail")
	way = p.path(p.nearest_free(Vector3(271, 0, 156)), p.nearest_free(Vector3(275, 0, 178)))
	if way.size() > long * 0.6: bad.call("the rail's no quicker: %d steps, and it was %d" % [way.size(), long])
	if not p.things.has("wy_belt"): bad.call("there's no belt")
	else:
		g.norb.position = p.nearest_free(p.things.wy_belt.at)
		await s.use("wy_belt")
		if g.norb.position.z < 245.0: bad.call("the belt doesn't go through")
		await s.use("wy_lids")
		if g.norb.position.z > 235.0: bad.call("the belt doesn't come back")
	G.cases = was[0]
	G.chapter = was[1]
	print("THE STREETS: %d stops, the garden's %d steps and was %d" % [done(), way.size(), long])
	box().clear()
