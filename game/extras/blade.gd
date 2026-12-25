class_name Blade
extends RefCounted
## The Way of the Blade: a sword from the mall, a television in the yard, seven tapes, and fruit that fears nothing.
## Kept in Extras.box("blade"): "got" the sword, "tapes" the ones he's found, "done" lessons finished, "best" for each drill.

const SPOT := Vector3(22.2, 0, 19.8)

const NAMES := {"Master Doug": "9ad8a8", "Carol, off camera": "e8b0c8", "Winston": "7ac87a"}
const LOOKS := {"Master Doug": {"skin": "e0b090", "hair": "b8b4ac", "hair_style": "long", "beard": "full", "top": "f0ece0", "coat": "e8e0c8", "legs": "8a7a5a", "belly": 0.5, "tall": 1.02}}
const HATS := [["bl_headband", "The Headband", "It's a towel. Doug says it always was.", "won"]]
const MEDALS := {"bl_way": ["The Way of the Blade", "I beat a melon. By not. It's hard to explain.", "Watch all of somebody's tapes."], "bl_rivals": ["Undefeated On This Street", "I bowed eight times. My back's gone. I'd do it AGAIN.", "Beat everybody who turns up with a pool noodle."], "bl_two": ["Two Car Garage", "There's nothing above it. There's a ROOF above it.", "Practice until the fruit writes to its family."]}

## [the drill, the name of the tape, where the next one is (place, x, z, turn), and what he's told about that]
const TAPES := [
	{"name": "Tape 1: Hello", "drill": "slice", "tape": "white string"},
	{"name": "Tape 2: Standing", "drill": "still", "tape": "masking tape", "place": "pudding", "at": [69.0, 36.2], "hint": "\"Tape 2 is available from your local library.\" That's on Maple Street."},
	{"name": "Tape 3: The Draw", "drill": "draw", "tape": "yellow tape", "place": "pudding", "at": [108.4, 36.2], "hint": "\"Tape 3 is available wherever cables are sold.\" Circuit Barn. East on Maple Street, past the square."},
	{"name": "Tape 4: The Forms", "drill": "forms", "tape": "green tape", "place": "pudding", "at": [35.6, 62.6], "hint": "\"Tape 4 is free with any gallon of milk.\" The Gulp 'n' Go, on Gravy Boulevard."},
	{"name": "Tape 5: More Fruit", "drill": "slice2", "tape": "blue tape", "place": "farm", "at": [20.0, 29.4], "hint": "\"Tape 5 is where the fruit comes from.\" Tillery Farm."},
	{"name": "Tape 6: The Second Draw", "drill": "draw2", "tape": "brown tape", "place": "pudding", "at": [58.6, 64.4], "hint": "\"Tape 6 was left on a bus.\" The Number 9 stops on Gravy Boulevard."},
	{"name": "Tape 7: Untitled", "drill": "gerald", "tape": "duct tape", "place": "pudding", "at": [11.9, 35.7], "hint": "\"Tape 7 isn't for sale.\" There's a package by our front path."},
]
## Who he draws against: [name, seconds he's got, what it says, how it's drawn]
const FOES := {
	"draw": [["The Cantaloupe", 0.85, "It's from the discount bin. It's got nothing to lose.", "cantaloupe"], ["The Lemon", 0.72, "It's been called bitter. It won't say by whom.", "lemon"], ["Two Bananas", 0.62, "They finish each other's sentences.", "banana"]],
	"draw2": [["The Pineapple", 0.6, "It came dressed for this.", "pineapple"], ["The Grape", 0.54, "It's small. So was the last man who said that.", "grape"], ["The Coconut", 0.5, "It's done time.", "coconut"]],
	"practice": [["The Cantaloupe", 0.8, "It's back. It brought a cousin.", "cantaloupe"], ["The Lemon", 0.68, "It's thought about last time.", "lemon"], ["The Pineapple", 0.58, "New haircut.", "pineapple"], ["The Grape", 0.52, "It asked for you.", "grape"], ["The Coconut", 0.46, "It's out on good behavior.", "coconut"]],
}
## Once he's seen every tape, they come to him. With pool noodles. Mom's rule.
## [who, how long they take, what it says, how they look (as in SnackStand.FOLK), how they fight, before, when they lose, when they win]
## How: "fakes" what they shout, "word" what it says when it's time, "late" the longest wait, "small", "side" (it isn't in the middle), "mute" (no sound), "busy" more fakes
const RIVALS := [
	["Kiran", 0.66, "He's filming it. Ironically.", ["", "a87850", "1c1a1e", "mop", "4a7ab8"], {"fakes": ["WAIT.", "HANG ON.", "NO WAY.", "DUDE."]}, "I'm only here because the store's dead.", "I dropped my phone. That's why. That's the ONLY why.", "Did I just win? At YOUR thing?"],
	["Wanda", 0.62, "She's carried nine plates in one hand.", ["", "e8b898", "c86a3a", "bun", "e87a9a"], {"fakes": ["ORDER UP!", "TABLE SIX!", "COFFEE?", "HOT, HOT!"], "busy": true}, "I've got twenty minutes, sugar. I'll give you two.", "Well, I'll be. You're quicker than you eat.", "Oh, hon. I've been dodging a fryer since '88."],
	["Gus", 0.6, "He doesn't hurry. The corn doesn't hurry.", ["", "c89070", "d8d4cc", "cap", "8a4a3a"], {"fakes": ["HM.", "RAIN.", "NOPE."], "late": 9.5}, "I'll wait.", "Hm. Didn't see that coming. Saw it going.", "You've got to let it ripen, son."],
	["Sheriff Buckley", 0.56, "Fastest hands in the county. It's a small county.", ["", "d8a888", "8a6a4a", "hat", "a88a58"], {"fakes": ["FREEZE!", "HANDS UP!", "AT EASE.", "SWAMP GAS."], "word": "GO AHEAD"}, "I'm off duty. The noodle's on duty. When I say 'go ahead', son, you go ahead.", "I'll have to write that up. I'll leave me out of it.", "That's the long arm of the noodle."],
	["Town Mime", 0.6, "He hasn't said a word. He's got a lot to say.", ["", "f4f0ec", "1c1a1e", "flat", "e8e8ec"], {"fakes": ["(A WALL.)", "(A ROPE.)", "(WIND.)"], "mute": true, "word": "!"}, "...", "(He's in a box. He's put himself in a box.)", "(He's leaning on nothing. He's leaning on it SMUGLY.)"],
	["Ms. Quill", 0.56, "Quiet, please.", ["", "e8d0b8", "b8b4ac", "bun", "6a5a7a"], {"fakes": ["shh.", "overdue.", "not yet, mr. plunkett."], "small": true, "word": "now, please"}, "I shall say it once, Mr. Plunkett. In my inside voice.", "I have never been outdrawn. I've been outshouted.", "You were listening for something louder. People do."],
	["Regular Steve", 0.52, "HE HAS READ ABOUT FIGHTING.", ["", "e8c8a8", "4a3a2a", "flat", "c8b48a"], {"fakes": ["NOW-ISH.", "N0T YET.", "KNOW.", "NOON.", "NEW."], "side": true, "busy": true}, "I WILL STRIKE YOU WITH THE FOAM OF FRIENDSHIP.", "MY FOAM IS BENT. IS MY FOAM ALL RIGHT.", "I HAVE DEFEATED THE HOST. IS THERE CAKE."],
	["Mom", 0.47, "She's got the laundry under one arm.", ["", "e8b898", "a8a09a", "curls", "c87a8a"], {"fakes": ["DINNER!", "SHOES!", "IS THAT CLEAN?", "NORBERT.", "SOCKS!"], "busy": true, "late": 7.0}, "Oh, is it my turn? Hold the pegs, hon.", "Well done, sweetie. Now wash that. It's been on the GROUND.", "I raised you, hon. I know when you're going to do things."],
]
const RANKS := [[0, "Person With Sword"], [8, "Fruit Acquaintance"], [14, "Junior Carport"], [20, "Carport"], [26, "Senior Carport"], [32, "Two Car Garage"]]


static func box() -> Dictionary:
	return Extras.box("blade")


## A number for how hard he likes it. The hobbies all ask here.
static func by(gentle: float, regular: float) -> float:
	return Settings.by(gentle, regular)


static func ready() -> bool:
	return G.did("files") and G.hero == "Norb" and G.special == "" and Pace.open("blade")


static func done() -> int:
	return int(box().get("done", 0))


static func beaten() -> int:
	return int(box().get("rivals", 0))


static func has_tape(k: int) -> bool:
	return k == 0 or box().get("tapes", {}).has(str(k))


static func best(drill: String) -> int:
	return int(box().get("best", {}).get(drill, 0))


## Everything he's ever been good at, added up.
static func rank() -> String:
	var n := best("slice2") / 4 + best("draw") + best("forms") + best("still") / 10
	var out: String = RANKS[0][1]
	for q: Array in RANKS:
		if n >= q[0]: out = q[1]
	return out


# ================================================================ where it all is

static func people(p: Place) -> void:
	if not ready(): return
	if p.key == "pudding" and not p.things.has("bl_tv") and not p.things.has("bl_box"):
		if box().get("got", false): _dojo(p)
		else:
			p.put("bl_box", SPOT.x, SPOT.z, 20, {}, {"id": "bl_box", "name": "A long box", "reach": 1.7})
			p.spots["bl_box"] = SPOT + Vector3(0, 0, 1.0)
			p._mark_paths()
	var k := done()
	if box().get("got", false) and k > 0 and k < TAPES.size() and not has_tape(k) and TAPES[k].place == p.key and not p.things.has("bl_tape"):
		var at := p.nearest_free(Vector3(TAPES[k].at[0], 0, TAPES[k].at[1]))
		p.put("bl_tape", at.x, at.z, 30, {"n": k + 1}, {"id": "bl_tape", "name": "A video tape", "free": true, "reach": 1.3})


## Somebody tells him about the box.
const NEWS := {"blade": {"when": ["photos", 4], "in": "pudding", "thing": "bl_box", "say": ["Something came for Norb", "A long box, at the top of the driveway. Mom signed for it."], "c": "ffb070"}}


static func _dojo(p: Place) -> void:
	p.put("bl_tv", SPOT.x - 1.7, SPOT.z - 1.3, 25, {}, {"id": "bl_tv", "name": "The Way of the Blade", "reach": 1.6})
	p.put("bl_mat", SPOT.x, SPOT.z, 0, {}, {"free": true})
	p.put("bl_stand", SPOT.x + 0.9, SPOT.z - 1.6, 0, {}, {"id": "bl_stand", "name": "The fruit", "reach": 1.5})
	p.put("bl_dummy", SPOT.x - 2.5, SPOT.z + 0.9, 60, {}, {"id": "bl_dummy", "name": "Training dummy", "reach": 1.4})
	p.spots["bl_tv"] = SPOT + Vector3(-0.8, 0, 0.1)
	p._mark_paths()


static func verb(id: String) -> String:
	match id:
		"bl_box": return "Open the long box"
		"bl_tape": return "Pick up the tape"
		"bl_tv":
			if done() >= TAPES.size(): return "Practice the blade"
			return "Play " + TAPES[done()].name if has_tape(done()) else "Rewind the tape"
		"bl_stand": return "Look at the fruit"
		"bl_dummy": return "Bow to the dummy"
	return ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"bl_box": await _open(s)
		"bl_tape":
			var k := done()
			var had: Dictionary = box().get("tapes", {})
			had[str(k)] = true
			box()["tapes"] = had
			g.place.remove("bl_tape")
			g.near = ""
			Sound.play("item")
			g.ui.toast(TAPES[k].name, "It plays on the television in the yard, up past the car.", UI.AMBER)
			g.bark(["", "Somebody's written \"DO NOT TAPE OVER\" on it. And then taped over it. And then apologized.", "It was in the clearance bin. It WAS the clearance bin.", "The first half's somebody's wedding. He comes in on the CAKE.", "There's hay in it. That's probably the soundtrack.", "It's got a ticket on it. It paid its own FARE.", "It's addressed to me. In pen. How does he know my NAME?"][k])
			G.save()
		"bl_tv": await _television(s)
		"bl_stand":
			g.bark(Fresh.of(["That melon hasn't blinked since Tuesday.", "One of them's a tomato. He says he's a fruit. He's got a LETTER.", "I nodded at the pineapple. It didn't nod back. RESPECT.", "The grape's got a look about it.", "They're lined up smallest to tallest. It's like a school PHOTO.", "A banana's never beaten me. It's come close."]))
		"bl_dummy":
			Sound.play("squeak", -6.0)
			g.bark(Fresh.of(["Mom's old dressmaking dummy. She's undefeated.", "I bowed. She didn't. That's how you know who's the master.", "She's a size eight. In COMBAT.", "I've apologized to her twice. It's called honor.", "She's on a wheel. That's an unfair advantage. For somebody.", "We circled. Well, I circled. She let me TIRE myself."]))
		_: return false
	return true


static func wants(id: String) -> bool:
	return id == "bl_box" or id == "bl_tape" or (id == "bl_tv" and done() < TAPES.size() and has_tape(done()))


static func medal(id: String) -> bool:
	match id:
		"bl_way": return box().get("master", false)
		"bl_rivals": return beaten() >= RIVALS.size()
	return id == "bl_two" and rank() == RANKS[-1][1]


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "bl_headband": return false
	m.cyl(Vector3(0, y - 0.05, 0), 0.158, 0.156, 0.055, Color("f0ece0"), 15, 0, 16).ball(Vector3(0, y - 0.02, 0.155), Vector3(0.03, 0.03, 0.01), Color("c83a34"))
	m.ball(Vector3(0, y - 0.03, -0.17), Vector3(0.035, 0.03, 0.03), Color("e0dccc")).bar(Vector3(0.01, y - 0.03, -0.17), Vector3(0.07, y - 0.24, -0.2), 0.02, Color("f0ece0"), 15).bar(Vector3(-0.01, y - 0.03, -0.17), Vector3(-0.06, y - 0.19, -0.22), 0.02, Color("f0ece0"), 15)
	return true


static func _open(s: Story) -> void:
	var g := s.g
	await g.talk([
		["Norb", "It's come. It's finally COME."],
		["Norb", "\"The Midnight Whisper. Genuine style katana. Allow six to eight weeks.\" I ordered this in 2011."]])
	Sound.play("rustle")
	g.place.remove("bl_box")
	g.near = ""
	box()["got"] = true
	_dojo(g.place)
	await g.talk([
		["Norb", "It's so LIGHT. It's got a sticker on it. \"For display. Not for fruit.\""],
		["Norb", "There's a video tape. And a stand. And a coupon for a second katana."],
		["Mom", "Norbert? Is that a sword, hon?"],
		["Norb", "It's a DISCIPLINE, Mother!"],
		["Mom", "Well, do it out past the car, where it won't get on the laundry."]])
	Sound.play("clue")
	g.ui.toast("The Way of the Blade", "There's a television at the top of the driveway now. Seven tapes. One of them's in it.", UI.AMBER)
	G.save()


# ================================================================ the tapes

static func _television(s: Story) -> void:
	var g := s.g
	var k := done()
	if k >= TAPES.size():
		await _practice(s)
		return
	if not has_tape(k):
		Sound.play("whir", -6.0)
		await g.talk([["Norb", TAPES[k].hint]])
		if await g.ask(["Practice while I'm here", "(Leave it)"]) == 0:
			g.hush()
			await _practice(s)
		g.hush()
		return
	Sound.play("static", -10.0)
	await g.talk(_before(k))
	var how := await _drill(g, TAPES[k].drill)
	# Nobody fails a video. He can see it through on a bad day, and beat it on a good one.
	var tries := int(box().get("tries", 0)) + 1
	if how < 0.5 and tries < 3:
		box()["tries"] = tries
		await g.talk([["Master Doug", ["Good. Now rewind me, and we'll never mention it.", "I can't see you. It's a tape. But I've got a FEELING."][tries - 1]], ["Norb", "He's right. How's he RIGHT?"]])
		G.save()
		return
	box()["tries"] = 0
	box()["done"] = k + 1
	await g.talk(_after(k))
	Sound.play("win")
	g.ui.toast("He's earned the %s" % TAPES[k].tape, "Lesson %d of %d. He's wearing it around his bathrobe cord." % [k + 1, TAPES.size()] if k < 6 else "There's nothing after duct tape.", Color("ffd27a"))
	Traits.learn("cardio", 4.0)
	G.save()
	people(g.place) # the next one might be round the corner
	if k + 1 < TAPES.size():
		await g.talk([["Norb", TAPES[k + 1].hint]])
	else:
		box()["master"] = true
		G.points += 3
		g.ui.toast("Three Good Boy Points", "\"For the fruit salad, hon.\"", UI.GREEN)
		await s._new_hat("bl_headband")
		G.save()


static func _before(k: int) -> Array:
	return [
	[["Master Doug", "Is it on? The light's on. Hello. I'm Master Doug, and this is my carport."],
		["Master Doug", "Many people will tell you that a sword is a weapon. Those people have not paid for a video."],
		["Master Doug", "Today: fruit. It'll come at you. When it's in the ring, cut it the way the arrow goes."],
		["Norb", "He's so CALM. He's standing next to a RAKE, and he's calm."]],
	[["Master Doug", "Welcome back. You came back. My brother in law said nobody would come back."],
		["Master Doug", "Today we stand on one leg on a cinder block. If you wobble, wobble the other way."],
		["Carol, off camera", "Doug? Do you want your sandwich?"],
		["Master Doug", "...I do not want my sandwich. That was the first lesson."],
		["Norb", "He didn't even LOOK at it."]],
	[["Master Doug", "The Draw. You stand. The fruit stands. Then somebody goes first."],
		["Master Doug", "Don't go when a car honks. Don't go when Carol shouts. Go when it's TIME. It'll say so. It's a very clear tape."],
		["Norb", "I've been training for this. I once beat a microwave to the beep."]],
	[["Master Doug", "The Forms. Nobody knows who invented them. It was me, on a Sunday."],
		["Master Doug", "Watch what I do. Then do it back. If you get lost, end with a bow, and people will clap."],
		["Norb", "I've got a bad knee, and a worse knee."]],
	[["Master Doug", "More fruit. The camera's shorter today, because Carol took the tripod."],
		["Master Doug", "Some of what comes at you won't have an arrow. Leave it alone. A master knows what NOT to cut."],
		["Master Doug", "I didn't, once. It was a nice lamp."],
		["Norb", "He's by himself. There's only one chair in the carport now."]],
	[["Master Doug", "The Second Draw. It's the same as the first draw, and the fruit's had a worse life."],
		["Master Doug", "I'll be honest with you. I've never been in a fight. I've been in a carport."],
		["Norb", "...That's the bravest thing anybody's ever said on a VIDEO."]],
	[["Master Doug", "This is the last tape. I only made one. I thought, if somebody gets this far, I'd like to know who it is."],
		["Master Doug", "There's a melon in the box. His name's Winston. I've had him in front of me for eleven weeks. I couldn't do it."],
		["Master Doug", "He isn't afraid of me. Maybe he'll be afraid of you."],
		["Norb", "He's on the stand. He's been on the stand the whole TIME."],
		["Winston", "..."],
		["Norb", "He's not even SWEATING."]],
	][k]


static func _after(k: int) -> Array:
	return [
	[["Master Doug", "If any of the fruit is now in two pieces, congratulations. You've had lunch."],
		["Norb", "I'm sticky up to the ELBOW. I'm a WARRIOR."]],
	[["Master Doug", "Get down now. Slowly. It's only a block, but it's further than you think."],
		["Norb", "I can't feel my leg. I think that's ENLIGHTENMENT."]],
	[["Master Doug", "You'll notice the fruit didn't draw at all. It never does. That's why it's so frightening."],
		["Norb", "I'm faster than a LEMON. Put that on my stone."]],
	[["Master Doug", "Beautiful. That last one's called Heron Returns A Sweater. Carol named it."],
		["Mrs. Hendershot", "4:15 PM. He's dancing. I've put it under \"dancing\"."],
		["Norb", "It's a FORM, Ida!"]],
	[["Master Doug", "That was too much fruit for one man. I've been leaving it on people's porches."],
		["Master Doug", "They wave now. They never used to wave."],
		["Norb", "...Huh."]],
	[["Master Doug", "You don't need me for this any more. I'd like it if you watched the last one, though."],
		["Norb", "He looked right at the camera. He looked right at ME."]],
	[["Norb", "He just... fell off. He rolled off the stand, and he OPENED."],
		["Master Doug", "If you're seeing this bit, you didn't swing. Good. I hoped you wouldn't. I've never cut anything that didn't want to be lunch."],
		["Master Doug", "That's the whole Way. You get very good at it. And then you make somebody a fruit salad."],
		["Mom", "Norbert! What's all this? Is this for ME?"],
		["Norb", "It's Winston. He was very brave."],
		["Mom", "Well, he's delicious. I'll take a bowl over to Ida."],
		["Norb", "...Take her the pineapple. Tell her it had a haircut."]],
	][k]


## Once he knows it all, or while he waits for the next tape. One that he's learned, again, for the number.
static func _practice(s: Story) -> void:
	var g := s.g
	var all := [["slice2", "Fruit", 1, "%d cut"], ["still", "Standing on a block", 2, "%d seconds"], ["draw", "The Draw", 3, "%d beaten"], ["forms", "The Forms", 4, "%d moves"]]
	var l := all.filter(func(q: Array) -> bool: return done() >= q[2])
	while true:
		var names: Array = l.map(func(q: Array) -> String: return "%s (%s)" % [q[1], ("best: " + q[3] % best(q[0])) if best(q[0]) > 0 else "never scored"])
		var rival := done() >= TAPES.size()
		if rival: names.append("Take on %s" % RIVALS[beaten()][0] if beaten() < RIVALS.size() else "Take on all eight, one after the other%s" % ("" if best("gauntlet") == 0 else " (best: %d)" % best("gauntlet")))
		names.append("(Bow, and leave)")
		g.lock()
		await g.say("Norb", "Rank: %s. What does the blade want today?" % rank())
		var i := await g.ask(names)
		g.hush()
		g.loose()
		if rival and i == l.size():
			await _rival(s)
			return
		if i >= l.size() or i < 0: return
		var was := best(l[i][0])
		var old := rank()
		await _drill(g, {"draw": "practice"}.get(l[i][0], l[i][0]) if l[i][0] != "still" and l[i][0] != "forms" else l[i][0] + "+")
		if best(l[i][0]) > was:
			g.bark("%d! That's a RECORD. It's not a big sport, but I'm winning it." % best(l[i][0]))
		else:
			g.bark(Fresh.of(["The fruit had the sun behind it.", "I LET it win. That's called hospitality.", "Again. Tomorrow. When my arm's back.", "That was a draw. The melon would tell you the same.", "I pulled that last one. It had a family."]))
		if rank() != old:
			Sound.play("win")
			g.ui.toast("New rank: " + rank(), "There's no certificate. He's making one.", Color("ffd27a"))
		G.save()
		if g.robot: return


## The next one along. Or, when he's beaten them all, the lot of them, till he's lost three.
static func _rival(s: Story) -> void:
	var g := s.g
	var k := beaten()
	if k >= RIVALS.size():
		var l: Array = RIVALS.duplicate()
		l.shuffle()
		var m := Duel.new({"foes": l, "title": "THE WHOLE STREET"})
		await g.play(m)
		var was := best("gauntlet")
		_keep("gauntlet", m.won)
		if m.won == l.size(): g.bark("ALL of them. In a ROW. I'm going to need a chair, and a statue.")
		else: g.bark("%d of eight%s. They brought SNACKS. It's hard to focus." % [m.won, ", and that's my best" if m.won > was else ""])
		G.save()
		return
	var q: Array = RIVALS[k]
	await g.talk([[q[0], q[5]], ["Norb", "Three rounds. Only the NOODLE gets hurt. My mother's WATCHING." if q[0] != "Mom" else "Three rounds. Only the NOODLE gets hurt. It's YOUR rule."]])
	var m := Duel.new({"foes": [q, q, q], "title": "%s, WITH A NOODLE" % (q[0] as String).to_upper(), "once": true})
	await g.play(m)
	if m.won < 2:
		await g.talk([[q[0], q[7]], ["Norb", "Best of five. ...Best of FIFTY."]])
		return
	box()["rivals"] = k + 1
	Sound.play("win")
	Traits.learn("cardio", 3.0)
	await g.talk([[q[0], q[6]]])
	g.ui.toast("Beat %s" % q[0], "%d of %d on the street." % [k + 1, RIVALS.size()] if k + 1 < RIVALS.size() else "That's everybody. There's a rack of bent noodles for the lair.", Color("ffd27a"))
	if k + 1 == RIVALS.size(): G.points += 3
	G.save()


static func _keep(drill: String, n: int) -> void:
	var b: Dictionary = box().get("best", {})
	b[drill] = maxi(int(b.get(drill, 0)), n)
	box()["best"] = b


## Plays one, writes the score down, and says how well it went from 0 to 1.
static func _drill(g: Game, which: String) -> float:
	match which:
		"slice", "slice2":
			var m := play(which)
			var k := await g.play(m)
			if which == "slice2": _keep("slice2", m.cut)
			return k
		"still", "still+":
			var m := play(which)
			var k := await g.play(m)
			_keep("still", int(m.stood))
			return k
		"draw", "draw2", "practice":
			var m := play(which)
			var k := await g.play(m)
			if which == "practice": _keep("draw", m.won)
			return k
		"forms", "forms+":
			var m := play(which)
			var k := await g.play(m)
			_keep("forms", m.longest)
			return k
		"gerald":
			await g.play(play("gerald1"))
			await g.talk([["Winston", "..."], ["Norb", "He took that like it was WEATHER. Fine. The Forms. ALL the Forms."]])
			await g.play(play("gerald2"))
			await g.talk([["Winston", "..."], ["Norb", "He's seen it before. He's seen EVERYTHING before. He's a MELON."], ["Norb", "Okay. One cut. Him and me. When it's time."]])
			await g.play(play("gerald3"))
			return 1.0
	return 1.0


static func play(which: String) -> Mini:
	match which:
		"slice": return Slice.new({"n": 10, "gap": 1.5})
		"slice2": return Slice.new({"n": 26, "gap": 1.12, "odd": true, "hurry": true})
		"still": return Still.new({"long": 24.0})
		"still+": return Still.new({"long": 0.0})
		"draw", "draw2", "practice": return Duel.new({"foes": FOES[which]})
		"forms": return Forms.new({"from": 3, "to": 6})
		"forms+": return Forms.new({"from": 3, "to": 99})
		"gerald1": return Slice.new({"n": 12, "gap": 0.95, "gerald": true, "title": "WINSTON, PART ONE"})
		"gerald2": return Forms.new({"from": 5, "to": 6, "title": "WINSTON, PART TWO", "gerald": true})
		"gerald3": return Duel.new({"foes": [["Winston", 1.0, "...", "melon"]], "never": true})
	return null


## Opens the box, finds every tape, watches them all, and then has a go at each drill.
static func _street(g: Game) -> void:
	for i in RIVALS.size(): await _rival(g.story)
	await _rival(g.story)
	if not medal("bl_rivals") or best("gauntlet") < 3: push_error("ROBOT FAILED the street's still standing")


static func robot(g: Game) -> void:
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	if not g.place.things.has("bl_box"): push_error("ROBOT FAILED no long box in the yard")
	await use(g.story, "bl_box")
	for k in TAPES.size():
		if not has_tape(k):
			await g.go(TAPES[k].place, g.get_place(TAPES[k].place).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			if not g.place.things.has("bl_tape"):
				push_error("ROBOT FAILED no tape %d" % (k + 1))
				return
			if g.place.path(g.norb.position, g.place.things.bl_tape.at).is_empty(): push_error("ROBOT FAILED can't walk to tape %d" % (k + 1))
			await use(g.story, "bl_tape")
			await g.go("pudding", "porch")
			g.ui.fade(0.0, 0.0)
		await use(g.story, "bl_tv")
		if done() != k + 1: push_error("ROBOT FAILED lesson %d didn't end" % (k + 1))
	for i in 4:
		g.story.right = i
		await use(g.story, "bl_tv")
	g.story.right = -1
	if not medal("bl_way") or best("draw") == 0: push_error("ROBOT FAILED the Way has no end")
	await _street(g)


# ================================================================ drawing fruit

const SKIN := {"apple": "c83a34", "orange": "e88a2a", "banana": "f0d048", "melon": "4a8a4a", "cantaloupe": "d8b070", "lemon": "f0e060", "pineapple": "d89a30", "grape": "7a4a9a", "coconut": "6a4a34", "tomato": "d8442e", "pear": "a8b848"}
const MEAT := {"apple": "f4ecc8", "orange": "f8b860", "banana": "f8f0c8", "melon": "e85a5a", "cantaloupe": "f0a060", "lemon": "f8f4b8", "pineapple": "f8e070", "grape": "b890c8", "coconut": "f8f8f0", "tomato": "f08060", "pear": "f4f0d0"}


## A fruit with a face, `r` across the middle. `half` is 0 for a whole one, or -1 and 1 for its sides, cut along `ang`.
static func fruit(m: Mini, at: Vector2, r: float, kind: String, half := 0, ang := 0.0, spin := 0.0, mood := 0) -> void:
	var skin := Color(SKIN[kind])
	var shape := PackedVector2Array()
	var inner := PackedVector2Array()
	var stretch: Vector2 = {"banana": Vector2(1.35, 0.5), "lemon": Vector2(1.2, 0.85), "pineapple": Vector2(0.8, 1.15), "melon": Vector2(1.2, 0.95), "pear": Vector2(0.85, 1.1)}.get(kind, Vector2.ONE)
	for i in 33:
		var a := ang + PI * i / 32.0 * (1.0 if half >= 0 else -1.0) if half != 0 else TAU * i / 32.0
		var q := Vector2.from_angle(a) * stretch * r
		if kind == "banana": q.y -= (q.x / r) * (q.x / r) * r * 0.35 - r * 0.2
		shape.append(at + q.rotated(spin))
		inner.append(at + (q * 0.84).rotated(spin))
	if half == 0: shape.remove_at(32)
	if r < 1.0: return
	if Geometry2D.triangulate_polygon(shape).is_empty(): shape = Geometry2D.convex_hull(shape) # half a banana crosses itself
	if Geometry2D.triangulate_polygon(inner).is_empty(): inner = Geometry2D.convex_hull(inner)
	m.draw_colored_polygon(shape, skin)
	if half != 0:
		m.draw_colored_polygon(inner, Color(MEAT[kind]))
		return
	m.draw_circle(at + Vector2(-r * 0.35, -r * 0.4).rotated(spin), r * 0.16, skin.lightened(0.35))
	match kind:
		"apple", "pear", "orange", "tomato": m.draw_line(at + Vector2(0, -r * stretch.y).rotated(spin), at + Vector2(r * 0.12, -r * stretch.y - r * 0.3).rotated(spin), Color("4a3420") if kind != "tomato" else Color("4a8a3a"), r * 0.12)
		"melon":
			for i in 5:
				var line := PackedVector2Array()
				for j in 9: line.append(at + Vector2((i - 2) * r * 0.46 * cos((j - 4) * 0.3), sin((j - 4) * 0.36) * r * 0.9 * (1.0 - absf(i - 2) * 0.12)).rotated(spin))
				m.draw_polyline(line, skin.darkened(0.35), r * 0.1)
		"pineapple":
			for i in 5: m.draw_line(at + Vector2(0, -r * 1.05).rotated(spin), at + Vector2((i - 2) * r * 0.28, -r * 1.75 + absf(i - 2) * r * 0.16).rotated(spin), Color("4a8a3a"), r * 0.16)
			for i in 9: m.draw_circle(at + Vector2((i % 3 - 1) * r * 0.42, (i / 3 - 1) * r * 0.55).rotated(spin), r * 0.07, skin.darkened(0.3))
		"cantaloupe":
			for i in 7: m.draw_line(at + (Vector2.from_angle(i * 2.4) * r * 0.85).rotated(spin), at + (Vector2.from_angle(i * 2.4 + 1.9) * r * 0.7).rotated(spin), skin.lightened(0.2), r * 0.05)
	# the face. It isn't worried
	var e := r * 0.3
	for x: float in [-1.0, 1.0]:
		var w := at + Vector2(x * e, -r * 0.02).rotated(spin)
		m.draw_circle(w, r * 0.17, Color.WHITE)
		m.draw_circle(w + Vector2(0, r * 0.03), r * 0.085, Color("1a1a1c"))
		if mood != 2: m.draw_line(w + Vector2(-r * 0.2, -r * (0.16 if x > 0 else 0.26)).rotated(spin), w + Vector2(r * 0.2, -r * (0.26 if x > 0 else 0.16)).rotated(spin), Color("1a1a1c"), r * 0.07)
	m.draw_line(at + Vector2(-r * 0.2, r * 0.42).rotated(spin), at + Vector2(r * 0.2, r * 0.42).rotated(spin), Color("1a1a1c"), r * 0.07)


## The yard at about teatime, with the shed, the washing, and the fence.
static func yard(m: Mini, r: Rect2) -> void:
	m.draw_rect(r, Color("d88a5a"))
	for i in 6: m.draw_rect(Rect2(r.position + Vector2(0, i * r.size.y * 0.09), Vector2(r.size.x, r.size.y * 0.09 + 1)), Color("5a4a7a").lerp(Color("e8a868"), i / 6.0))
	m.draw_circle(r.position + Vector2(r.size.x * 0.78, r.size.y * 0.44), 34, Color("ffe0a0"))
	var base := r.position.y + r.size.y * 0.55
	for i in int(r.size.x / 24.0) + 1:
		if i * 24.0 < r.size.x: m.draw_rect(Rect2(r.position.x + i * 24.0, base - 52, minf(20.0, r.size.x - i * 24.0), 60), Color("5a4436"))
	m.draw_rect(Rect2(r.position.x, base, r.size.x, r.end.y - base), Color("4a5a36"))
	m.draw_line(Vector2(r.position.x + 60, base - 96), Vector2(r.position.x + 330, base - 90), Color("e8e4d8"), 2)
	for q: Array in [[90, "d8d2c2", 34], [140, "a87a80", 26], [190, "e8e4d8", 40], [250, "7a8a9a", 30]]:
		m.draw_rect(Rect2(r.position.x + q[0], base - 95 + sin(m.t * 1.3 + q[0]) * 1.5, 34, q[2]), Color(q[1]))


## Norb, from behind, with his arms where they need to be.
static func him(m: Mini, at: Vector2, tilt: float, blade: float, leg := false, k := 1.0) -> void:
	var up := Vector2(0, -1).rotated(tilt) * k
	var side := Vector2(1, 0).rotated(tilt) * k
	var coat := Color("26262c")
	m.draw_line(at, at + up * 46 - side * 9, Color("4a4a56"), 13 * k)
	if leg: m.draw_polyline(PackedVector2Array([at + up * 46 + side * 9, at + up * 34 + side * 34, at + up * 18 + side * 14]), Color("4a4a56"), 12 * k)
	else: m.draw_line(at + side * 24, at + up * 46 + side * 9, Color("4a4a56"), 13 * k)
	m.draw_colored_polygon(PackedVector2Array([at + up * 34 - side * 34, at + up * 34 + side * 34, at + up * 104 + side * 25, at + up * 104 - side * 25]), coat)
	m.draw_circle(at + up * 60, 32 * k, coat)
	var hand := at + up * 82 + Vector2.from_angle(blade) * 40 * k
	m.draw_line(at + up * 96 - side * 20, hand, coat.lightened(0.08), 14 * k)
	m.draw_line(at + up * 96 + side * 20, hand, coat.lightened(0.08), 14 * k)
	m.draw_circle(hand, 8 * k, Color("e0b090"))
	m.draw_line(hand, hand + Vector2.from_angle(blade) * 96 * k, Color("e8eef4"), 5 * k)
	m.draw_line(hand - Vector2.from_angle(blade) * 12 * k, hand + Vector2.from_angle(blade) * 8 * k, Color("8a2f36"), 8 * k)
	m.draw_circle(at + up * 122, 19 * k, Color("6a4a34"))
	m.draw_set_transform(at + up * 130, tilt, Vector2(k, k))
	var his := Worn.on(m, Vector2(0, 4), 68)
	m.draw_set_transform(Vector2.ZERO)
	if his: return
	m.draw_line(at + up * 130 - side * 34, at + up * 130 + side * 34, Color("1c1a20"), 8 * k)
	m.draw_colored_polygon(PackedVector2Array([at + up * 130 - side * 20, at + up * 130 + side * 20, at + up * 154 + side * 15, at + up * 154 - side * 15]), Color("1c1a20"))
	m.draw_line(at + up * 134 - side * 19, at + up * 134 + side * 19, Color("e8e4d8"), 5 * k)


## One press for each push of the stick, however many times the pad says so.
static func pushed() -> int:
	for i in 4:
		if Input.is_action_just_pressed(["g_right", "g_down", "g_left", "g_up"][i]): return i
	return -1


# ================================================================ fruit
class Slice extends Mini:
	## Fruit goes through the ring. Push the way its arrow points while it's in there. If it hasn't got one, leave it be.
	const FRUIT := ["apple", "orange", "banana", "lemon", "pear", "cantaloupe", "tomato", "grape"]
	const ODD := [["Mom's lamp", "e8d8a0"], ["Commander Biscuits", "e09040"], ["a library book", "7a3b34"], ["the good vase", "8ab0d0"]]
	const YES := ["CLEAN.", "TWO OF IT.", "LUNCH.", "SORRY, FRUIT.", "WHISPERED.", "JUICE."]
	const NO := ["IT BOUNCED.", "WRONG WAY.", "THE FRUIT WINS.", "THAT'S A BRUISE."]
	var list: Array = [] # {at, kind, dir, side, state}
	var clock := -1.6
	var cut := 0
	var row := 0 # in a row
	var most := 0
	var hurt := 0 # things he should have left alone
	var said := ""
	var said_t := 0.0
	var good := true
	var bits: Array = []
	var arm := -0.7
	var swing := 0.0
	var ring := Vector2.ZERO

	func matters() -> int: return 1

	func begin() -> void:
		var at := 0.6
		for i in int(o.n):
			var odd: bool = o.get("odd", false) and i > 3 and i % 5 == 4
			list.append({"at": at, "kind": "melon" if o.get("gerald", false) else FRUIT[randi() % FRUIT.size()], "dir": -1 if odd else randi() % 4, "side": 1.0 if randf() < 0.5 else -1.0, "state": 0, "odd": randi() % ODD.size()})
			at += float(o.gap) * Blade.by(1.25, 1.0) * (1.0 - 0.35 * i / float(o.n) if o.get("hurry", false) else 1.0)

	func window() -> float:
		return 0.2 * Blade.by(1.4, 1.0)

	func auto() -> void:
		cut = 5
		end(1.0)

	func where(q: Dictionary) -> Vector2:
		var u: float = (clock - q.at) / 1.05
		return ring + Vector2(u * 330.0 * q.side, u * u * 250.0 - 4.0)

	func step(dt: float) -> void:
		if ended: return
		clock += dt
		said_t = maxf(0.0, said_t - dt)
		swing = maxf(0.0, swing - dt * 4.0)
		for b: Dictionary in bits:
			b.v.y += 900.0 * dt
			b.p += b.v * dt
			b.r += b.w * dt
		bits = bits.filter(func(b: Dictionary) -> bool: return b.p.y < area.end.y - 60)
		for q: Dictionary in list:
			if q.state == 0 and clock - q.at > window():
				q.state = 2
				if q.dir >= 0:
					row = 0
					_say("IT GOT PAST." if not o.get("gerald", false) else "HE DIDN'T NOTICE.", false)
		var w := Blade.pushed()
		if w >= 0: strike(w)
		if clock > list[-1].at + 1.3:
			var fruits := list.filter(func(q: Dictionary) -> bool: return q.dir >= 0).size()
			end(clampf(float(cut - hurt) / fruits + 0.1, 0.0, 1.0))

	func strike(w: int) -> void:
		arm = w * PI / 2
		swing = 1.0
		var hit := {}
		for q: Dictionary in list:
			if q.state == 0 and absf(clock - q.at) <= window() and (hit.is_empty() or absf(clock - q.at) < absf(clock - hit.at)): hit = q
		if hit.is_empty():
			Sound.play("whoosh", -8.0)
			return
		hit.state = 1
		if hit.dir < 0:
			hurt += 1
			row = 0
			Sound.play("bad")
			_say("THAT WAS %s." % ODD[hit.odd][0].to_upper(), false)
			return
		if hit.dir != w:
			row = 0
			Sound.play("bonk")
			_say(Fresh.of(NO), false)
			bits.append({"p": where(hit), "v": Vector2(randf_range(-300, 300), -420), "r": 0.0, "w": 9.0, "half": 0, "kind": hit.kind, "ang": 0.0})
			return
		cut += 1
		row += 1
		most = maxi(most, row)
		Sound.play("snip", 0.0, 1.0 + minf(row, 10) * 0.04)
		for h in [-1, 1]:
			bits.append({"p": where(hit), "v": Vector2.from_angle(arm + h * PI / 2) * 210.0 + Vector2(0, -190), "r": 0.0, "w": 5.0 * h, "half": h, "kind": hit.kind, "ang": arm})
		_say(Fresh.of(YES) if absf(clock - hit.at) < window() * 0.45 or row < 5 else "%d IN A ROW." % row, true)

	func _say(w: String, ok: bool) -> void:
		said = w
		good = ok
		said_t = 0.8

	func _draw() -> void:
		var tips := "%s: cut the way the arrow points, when it's in the ring." % Controls.key("move")
		if o.get("odd", false): tips += " No arrow? Leave it be."
		frame(o.get("title", "FRUIT"), tips)
		var r := Rect2(area.position + Vector2(24, 56), Vector2(832, 430))
		Blade.yard(self, r)
		ring = r.position + Vector2(r.size.x / 2, 150)
		Blade.him(self, r.position + Vector2(r.size.x / 2, 376), 0.0, arm if swing > 0.0 else -0.9 + sin(t * 2.0) * 0.05)
		draw_arc(ring, 58, 0, TAU, 40, Color(0, 0, 0, 0.45), 9)
		draw_arc(ring, 58, 0, TAU, 40, Color("ffe8b0"), 4)
		for b: Dictionary in bits: Blade.fruit(self, b.p, 30, b.kind, b.half, b.ang, b.r)
		for q: Dictionary in list:
			if q.state == 1 or absf(clock - q.at) > 1.25: continue
			var p := where(q)
			if not r.grow(-30).has_point(p): continue
			if q.dir < 0:
				draw_rect(Rect2(p - Vector2(24, 28), Vector2(48, 56)), Color(ODD[q.odd][1]))
				middle(p + Vector2(0, 48), ODD[q.odd][0], 18, Color.WHITE, Kit.hand)
				continue
			Blade.fruit(self, p, 36 if q.kind != "melon" else 42, q.kind, 0, 0.0, sin(q.at * 9.0) * 0.2)
			var d := Vector2.from_angle(q.dir * PI / 2)
			for edge: Array in [[Color(0, 0, 0, 0.75), 15.0, 3.0], [Color("8affc8") if absf(clock - q.at) <= window() else Color.WHITE, 8.0, 0.0]]:
				draw_line(p - d * 48, p + d * 48, edge[0], edge[1])
				draw_colored_polygon(PackedVector2Array([p + d * (72 + edge[2]), p + d * 44 + d.orthogonal() * (19 + edge[2]), p + d * 44 - d.orthogonal() * (19 + edge[2])]), edge[0])
		if swing > 0.0: draw_line(ring - Vector2.from_angle(arm) * 130 * swing, ring + Vector2.from_angle(arm) * 130, Color(1, 1, 1, swing), 6)
		text(r.position + Vector2(16, 30), "Cut: %d" % cut, 26, Color.WHITE, Kit.bold)
		if row > 2: text(r.position + Vector2(16, 58), "%d in a row" % row, 22, UI.AMBER)
		if said_t > 0.0: shout(ring + Vector2(0, 104), said, 32, UI.GREEN if good else Color("ff8a7a"), Kit.title)


# ================================================================ standing still
class Still extends Mini:
	## One leg, one cinder block. Lean against the lean. The world has other ideas.
	const NOISE := [["A fly. It's chosen you.", 1.0], ["Mom's at the window. She's waving.", -1.0], ["An ice cream truck. Three streets away.", 1.4], ["Your nose itches.", -0.8], ["Mrs. Hendershot's writing something down.", 0.9], ["You remember a thing you said in 2006.", -1.5], ["A leaf. Right on the hat.", 1.1], ["Commander Biscuits wants in. Or out.", -1.2], ["Your other leg has a question.", 1.3], ["A distant tender.", 1.6]]
	var lean := 0.05
	var vel := 0.0
	var stood := 0.0
	var falls := 0
	var noise := -1
	var push := 0.0
	var next := 3.0
	var down := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		stood = 24.0
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if down > 0.0:
			down -= dt
			if down <= 0.0:
				lean = 0.0
				vel = 0.0
				if falls >= 3 or float(o.long) == 0.0: end(clampf(stood / 24.0, 0.0, 1.0))
			return
		stood += dt
		var hard := 1.0 + stood * (0.012 if float(o.long) > 0.0 else 0.03)
		next -= dt
		if next <= 0.0:
			if push == 0.0:
				noise = (noise + 1 + randi() % 4) % NOISE.size()
				push = NOISE[noise][1]
				next = 1.9
				Sound.play("tick", -8.0)
			else:
				push = 0.0
				next = randf_range(1.2, 2.4) / hard
		vel += (lean * 2.6 + push * 0.55 + sin(t * 1.7) * 0.14) * hard * Blade.by(0.72, 1.0) * dt
		vel += Controls.stick().x * 3.1 * dt
		vel *= exp(-dt * 0.7)
		lean += vel * dt
		if absf(lean) > 0.62:
			falls += 1
			down = 1.4
			push = 0.0
			next = 2.0
			Sound.play("thud")
		if float(o.long) > 0.0 and stood >= float(o.long):
			Sound.play("win")
			end(1.0 if falls < 3 else 0.6, 0.6)

	func _draw() -> void:
		frame("STANDING", "%s: lean against the lean." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(24, 56), Vector2(832, 430))
		Blade.yard(self, r)
		var foot := r.position + Vector2(r.size.x / 2, 366)
		draw_rect(Rect2(foot + Vector2(-34, 0), Vector2(68, 40)), Color("9a968c"))
		for x in [-18, 4]: draw_rect(Rect2(foot + Vector2(x, 10), Vector2(14, 20)), Color("5a5850"))
		if down > 0.0:
			Blade.him(self, foot + Vector2(signf(lean) * 90, 44), signf(lean) * 1.45, signf(lean) * 0.3 + (PI if lean < 0 else 0.0))
			shout(foot + Vector2(0, -210), ["DOWN.", "DOWN AGAIN.", "THE BLOCK WINS."][clampi(falls - 1, 0, 2)], 40, Color("ff8a7a"), Kit.title)
		else:
			Blade.him(self, foot, lean, -PI / 2 + lean * 2.0, true, 1.2)
			draw_arc(foot, 250, -PI / 2 - 0.62, -PI / 2 + 0.62, 24, Color(0, 0, 0, 0.35), 10)
			var a := -PI / 2 + lean
			draw_circle(foot + Vector2.from_angle(a) * 250, 12, UI.GREEN if absf(lean) < 0.3 else (UI.AMBER if absf(lean) < 0.48 else Color("ff6a5a")))
		if push != 0.0:
			middle(r.position + Vector2(r.size.x / 2, 34), NOISE[noise][0], 27, Color.WHITE, Kit.hand)
			var x := signf(push)
			for i in 3: draw_line(foot + Vector2(-x * (190 - i * 26), -130 + i * 12), foot + Vector2(-x * (140 - i * 26), -130 + i * 12), Color(1, 1, 1, 0.6), 4)
		if float(o.long) > 0.0: bar(r.position + Vector2(24, 396), 300, stood / float(o.long), UI.GREEN)
		text(r.position + Vector2(24, 412 if float(o.long) == 0.0 else 386), "%.1f seconds" % stood, 24, Color.WHITE, Kit.bold)


# ================================================================ the draw
class Duel extends Mini:
	## Nobody moves. Then it's time, and somebody has to. With `never`, it's never time, and that's the lesson.
	const FAKES := ["HONK.", "NORBERT?", "A BIRD.", "LUNCH!", "TUESDAY.", "TOMATO.", "STEVE."]
	var n := 0
	var state := 0 # 0 standing, 1 now, 2 it's over
	var clock := 0.0
	var at := 3.0
	var fakes: Array = []
	var fake := ""
	var fake_t := 0.0
	var won := 0
	var lost := 0
	var early := false # he's already had one false start against this one
	var took := 0.0
	var said := ""
	var ok := false
	var split := 0.0

	func begin() -> void: stand()

	func how(k: String, else_: Variant) -> Variant:
		return o.foes[n][4].get(k, else_) if o.foes[n].size() > 4 else else_

	func stand() -> void:
		state = 0
		clock = -0.9
		at = randf_range(2.2, how("late", 5.5))
		fakes = []
		if o.get("never", false):
			at = 1.0e9
			for i in 7: fakes.append(1.2 + i * 1.5)
		else:
			var f := randf_range(0.8, 1.6)
			while f < at - 0.75:
				if n > 0 or o.foes.size() > 3 or o.foes[n].size() > 4: fakes.append(f)
				f += randf_range(1.0, 1.7) * (0.65 if how("busy", false) else 1.0)
		fake = ""
		fake_t = 0.0

	func limit() -> float:
		return float(o.foes[n][1]) * Blade.by(1.45, 1.0)

	func auto() -> void:
		won = 3
		end(1.0)

	func step(dt: float) -> void:
		if ended: return
		clock += dt
		fake_t = maxf(0.0, fake_t - dt)
		if state == 2:
			split += dt
			if split > 1.9:
				split = 0.0
				if o.get("never", false):
					end(1.0)
				elif ok:
					n += 1
					early = false
					if n >= o.foes.size():
						n -= 1
						end(1.0)
					else: stand()
				elif lost >= 3: end(float(won) / o.foes.size())
				elif o.has("once"): # three rounds, and that's that
					n += 1
					early = false
					if n >= o.foes.size() or lost >= 2:
						n = mini(n, o.foes.size() - 1)
						end(float(won) / o.foes.size())
					else: stand()
				else: stand()
			return
		if state == 0:
			if not fakes.is_empty() and clock > fakes[0]:
				fakes.pop_front()
				fake = "NOW? NO." if o.get("never", false) and fakes.size() == 0 else (how("fakes", FAKES) as Array).pick_random()
				fake_t = 0.7
				if not how("mute", false): Sound.play({"HONK.": "honk", "A BIRD.": "hoot"}.get(fake, "pop"), -6.0)
			if clock >= at:
				state = 1
				took = 0.0
				if not how("mute", false): Sound.play("alert", -10.0 if how("small", false) else 0.0)
			elif o.get("never", false) and clock > 12.5: # he's outwaited a melon
				state = 2
				ok = true
				said = "..."
				Sound.play("roll")
		elif state == 1:
			took += dt
			if took > limit():
				lost += 1
				ok = false
				said = ["IT DIDN'T EVEN BLINK.", "THE FRUIT WAS READY.", "YOU'VE BEEN OUTDRAWN BY PRODUCE."][mini(lost - 1, 2)] if o.foes[n].size() <= 4 else ["BONKED.", "BONKED AGAIN.", "FOAM. RIGHT ON THE NOSE."][mini(lost - 1, 2)]
				state = 2
				Sound.play("bonk")

	func _input(e: InputEvent) -> void:
		if ended or state == 2 or clock < 0.0 or not pressed(e): return
		get_viewport().set_input_as_handled()
		if state == 1:
			ok = true
			won += 1
			said = "%.2f SECONDS." % took
			Sound.play("snip")
			state = 2
			return
		Sound.play("whoosh")
		if o.get("never", false):
			said = "HE LET YOU MISS."
			fake = said
			fake_t = 1.2
			clock = minf(clock, 5.0)
			fakes = fakes.filter(func(f: float) -> bool: return f > clock)
			return
		if early:
			lost += 1
			ok = false
			said = "TOO SOON. AGAIN."
			state = 2
		else:
			early = true
			fake = "TOO SOON. IT'S ALLOWED ONCE."
			fake_t = 1.2
			at = maxf(at, clock + 1.6)

	func _draw() -> void:
		frame(o.get("title", "THE DRAW"), "%s: draw. But only when it says NOW." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(24, 56), Vector2(832, 430))
		Blade.yard(self, r)
		var foe: Array = o.foes[n]
		var cutting := state == 2 and ok
		var never: bool = o.get("never", false)
		Blade.him(self, r.position + Vector2(200 if not cutting or never else 560, 400), 0.06, 0.0 if cutting and not never else 2.5, false, 1.15)
		var f := r.position + Vector2(640, 300)
		var them := foe.size() > 4
		if not them: draw_rect(Rect2(f + Vector2(-46, 52), Vector2(92, 60)), Color("7a5a3a"))
		if not them: draw_rect(Rect2(f + Vector2(-56, 46), Vector2(112, 12)), Color("9a7448"))
		var big := 24.0 if not them and foe[3] == "grape" else 54.0
		if not them and foe[3] == "melon": big = 66.0
		var y := 46.0 - big * 0.92
		if them: _rival(f, foe, cutting)
		elif cutting:
			var k := minf(split, 0.9)
			if never:
				if split < 0.8: Blade.fruit(self, f + Vector2(split * 110, y + split * split * 60), big, foe[3], 0, 0.0, split * 2.4, 2)
				else: for h in [-1, 1]: Blade.fruit(self, f + Vector2(96 + h * 30, 92), big, foe[3], h, PI / 2, 0.0)
			else:
				for h in [-1, 1]: Blade.fruit(self, f + Vector2(h * k * 34, y + k * k * 60 * (1.0 if h > 0 else 0.2)), big, foe[3], h, -0.5, h * k * 0.6)
			if split < 0.15: draw_line(f + Vector2(-240, 90), f + Vector2(180, -130), Color.WHITE, 7)
		elif foe[3] == "banana":
			for h in [-1, 1]: Blade.fruit(self, f + Vector2(h * 34, y + 14), 36, "banana", 0, 0.0, h * 0.3)
		else: Blade.fruit(self, f + Vector2(0, y), big, foe[3])
		draw_rect(Rect2(r.position + Vector2(0, 0), Vector2(r.size.x, 46)), Color(0, 0, 0, 0.55))
		text(r.position + Vector2(16, 32), foe[0], 28, UI.AMBER, Kit.title)
		text(r.position + Vector2(330, 31), foe[2], 21, Color.WHITE, Kit.hand)
		for i in 3: draw_circle(r.position + Vector2(24 + i * 26, 72), 8, Color(0.1, 0.1, 0.1, 0.8) if i < lost else Color("ff8a7a"))
		var c := r.position + Vector2(r.size.x / 2, 130)
		if state == 1:
			var word: String = how("word", "NOW")
			var where := c + Vector2(sin(at * 7.0) * 250.0 if how("side", false) else 0.0, 12)
			if how("small", false):
				draw_rect(Rect2(where + Vector2(-90, -26), Vector2(180, 38)), Color("8affc8"))
				middle(where, word, 26, Color("10201a"), Kit.hand)
			else:
				draw_rect(Rect2(r.position + Vector2(0, 74), Vector2(r.size.x, 84)) if not how("side", false) else Rect2(where + Vector2(-110, -56), Vector2(220, 74)), Color("8affc8"))
				middle(where, word, 70, Color("10201a"), Kit.title)
		elif state == 2: middle(c, said, 40, UI.GREEN if ok else Color("ff8a7a"), Kit.title)
		elif clock < 0.0: middle(c, ("Round %d. Bow." % (n + 1)) if o.has("once") else "%d of %d. Bow." % [n + 1, o.foes.size()], 36, Color.WHITE, Kit.title)
		elif fake_t > 0.0: middle(c + Vector2(sin(n + at) * 90, 0), fake, 38, Color("e8e4d8"), Kit.title)

	## Somebody from down the street, with a pool noodle.
	func _rival(f: Vector2, foe: Array, cutting: bool) -> void:
		var top := Color(foe[3][4])
		var hit := state == 2 and not ok
		var lean := Vector2(-60 if hit else 0, 0) + Vector2(minf(split, 0.5) * 40, 0) * float(cutting)
		for x: float in [-13.0, 13.0]: draw_line(f + lean + Vector2(x, 48), f + Vector2(x * 1.5, 112), Color("3a4458"), 17)
		draw_rect(Rect2(f + lean + Vector2(-31, -20), Vector2(62, 76)), top)
		SnackStand.bust(self, f + lean + Vector2(0, -42), 1.15, foe[3], -0.6 if cutting else (0.6 if hit else 0.0))
		var c := [Color("ff7ac8"), Color("5ad8d0"), Color("ffd040"), Color("8ae05a")][absi(hash(foe[0])) % 4] as Color
		var h := f + lean + Vector2(-34, 6)
		draw_line(f + lean + Vector2(-24, -8), h, top.darkened(0.2), 13)
		if cutting:
			var k := minf(split, 0.9)
			draw_line(h, h + Vector2(-22, -52), c, 15)
			draw_line(h + Vector2(-60 - k * 90, -70 + k * k * 210), h + Vector2(-20 - k * 90, -130 + k * k * 250), c, 15)
			if split < 0.15: draw_line(f + Vector2(-240, 90), f + Vector2(180, -130), Color.WHITE, 7)
		elif hit: draw_line(h, h + Vector2(-170, 20), c, 15)
		else: draw_line(h, h + Vector2(-46, -124 + sin(t * 2.0) * 4), c, 15)


# ================================================================ the forms
class Forms extends Mini:
	## He shows you. You do it back. It gets longer. Every one of them has a name.
	const NAMES := [
		["Heron Asks For Directions", "The Long Receipt", "Door To Door", "Pointing At A Boat"],
		["Mole Finds A Quarter", "Tying The Other Shoe", "The Low Shelf", "Soup, Dropped"],
		["Crane Returns A Sweater", "Wrong Bathroom", "The Backward Uncle", "Man Hears His Name"],
		["Changing A Bulb", "Cat On A Fridge", "Hailing The Number 9", "The Tall Neighbor"]]
	var list: Array = []
	var tune: Array = []
	var showing := true
	var clock := -0.8
	var at := 0
	var pose := -1
	var hold := 0.0
	var lives := 3
	var longest := 0
	var said := ""
	var left := 0.0

	func matters() -> int: return 1

	func begin() -> void:
		for i in int(o.from): _add()

	func _add() -> void:
		var d := randi() % 4
		if list.size() > 1 and list[-1] == d and list[-2] == d: d = (d + 1 + randi() % 3) % 4
		list.append(d)
		tune.append(NAMES[d].pick_random())

	func auto() -> void:
		longest = maxi(longest, 6)
		end(1.0)

	func beat() -> float:
		return 0.78 * Blade.by(1.3, 1.0)

	func step(dt: float) -> void:
		if ended: return
		hold = maxf(0.0, hold - dt)
		if hold <= 0.0 and not showing: pose = -1
		clock += dt
		if showing:
			var i := floori(clock / beat())
			if clock < 0.0: pose = -1
			elif i >= list.size():
				showing = false
				pose = -1
				at = 0
				left = 4.0 * Blade.by(1.5, 1.0)
			else:
				var now_: int = list[i] if fmod(clock, beat()) < beat() * 0.78 else -1
				if now_ != pose and now_ >= 0: Sound.play("pick", -4.0, 0.8 + now_ * 0.15)
				pose = now_
				at = i
			return
		if clock < 0.0: return
		left -= dt
		var w := Blade.pushed()
		if w < 0 and left > 0.0: return
		if w == list[at]:
			pose = w
			hold = 0.4
			said = tune[at]
			Sound.play("pick", -2.0, 0.8 + w * 0.15)
			left = 4.0 * Blade.by(1.5, 1.0)
			at += 1
			if at >= list.size():
				longest = maxi(longest, list.size())
				Sound.play("ding")
				if list.size() >= int(o.to):
					end(1.0, 0.9)
					return
				said = "GOOD. LONGER."
				_add()
				again()
			return
		lives -= 1
		Sound.play("bonk")
		said = "THAT'S A DIFFERENT DANCE." if w >= 0 else "THE FORM DIED OF WAITING."
		if lives <= 0: end(clampf(float(longest) / minf(6.0, float(o.to)), 0.0, 1.0), 1.0)
		else: again()

	func again() -> void:
		showing = true
		clock = -1.3
		at = 0

	func _draw() -> void:
		frame(o.get("title", "THE FORMS"), "Watch him. Then %s: do it back." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(24, 56), Vector2(832, 430))
		Blade.yard(self, r)
		var c := r.position + Vector2(r.size.x / 2, 404)
		if o.get("gerald", false): Blade.fruit(self, r.position + Vector2(706, 330), 60, "melon")
		var a := -PI / 2 + 0.4 if pose < 0 else pose * PI / 2
		Blade.him(self, c, [0.12, 0.0, -0.12, 0.0][pose] if pose >= 0 else 0.0, a, pose == 3 or pose == 0, 1.25 if pose != 1 else 1.05)
		if showing and clock >= -0.6: # the television's doing it
			draw_rect(Rect2(r.position + Vector2(40, 200), Vector2(150, 120)), Color("3a3834"))
			draw_rect(Rect2(r.position + Vector2(52, 212), Vector2(112, 92)), Color("a8c8c0"))
			var d := r.position + Vector2(108, 300)
			draw_line(d, d + Vector2(0, -44), Color("4a4a56"), 16)
			draw_circle(d + Vector2(0, -56), 11, Color("d8a888"))
			if pose >= 0: draw_line(d + Vector2(0, -32), d + Vector2(0, -32) + Vector2.from_angle(a) * 42, Color.WHITE, 5)
		for i in 4: # four ways to go
			var q := r.position + Vector2(676, 176) + Vector2.from_angle(i * PI / 2) * 68
			var on := i == pose
			var v := Vector2.from_angle(i * PI / 2)
			draw_circle(q, 34, Color(0, 0, 0, 0.5) if not on else (UI.AMBER if showing else UI.GREEN))
			draw_colored_polygon(PackedVector2Array([q + v * 19, q - v * 12 + v.orthogonal() * 16, q - v * 12 - v.orthogonal() * 16]), Color.WHITE if not on else Color("10201a"))
		var words: String = "WATCH." if showing and pose < 0 else (tune[at] if showing else said)
		draw_rect(Rect2(r.position, Vector2(r.size.x, 46)), Color(0, 0, 0, 0.55))
		middle(r.position + Vector2(r.size.x / 2, 33), words if words != "" else "YOUR TURN.", 28, UI.AMBER if showing else Color.WHITE, Kit.title)
		for i in 3: draw_circle(r.position + Vector2(24 + i * 26, 70), 8, Color(0.1, 0.1, 0.1, 0.8) if i >= lives else Color("ff8a7a"))
		for i in list.size(): draw_circle(r.position + Vector2(r.size.x - 24 - (list.size() - 1 - i) * 22, 70), 7, (UI.GREEN if i < at else Color(0, 0, 0, 0.6)) if not showing else (UI.AMBER if i <= at and clock >= 0.0 else Color(0, 0, 0, 0.6)))


# ================================================================ what it's all made of

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"bl_box":
			m.size = Vector3(1.7, 0.3, 0.4)
			m.box(Vector3(0, 0.15, 0), Vector3(1.7, 0.28, 0.36), Color("b48d5c")).box(Vector3(0, 0.295, 0), Vector3(1.72, 0.012, 0.09), Color("d8c8a0")).box(Vector3(0.5, 0.3, 0.02), Vector3(0.3, 0.01, 0.2), Props.WHITE)
			m.say(Vector3(-0.2, 0.16, 0.19), Vector3.ZERO, "THIS WAY UP (EITHER)", 0.11, Color("3a2a1c"))
		"bl_tape":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.12, 0), Vector3(0.62, 0.12, 0.36), Color("1c1c20")).box(Vector3(0, 0.185, -0.02), Vector3(0.46, 0.012, 0.2), Color("f0e8d0"))
			for x: float in [-0.12, 0.12]: m.cyl(Vector3(x, 0.186, 0.12), 0.05, 0.05, 0.01, Color("e8e4d8"), 0, 0.3, 10)
			m.say(Vector3(0, 0.2, -0.02), Vector3(-90, 0, 0), "DOUG %d" % int(o.get("n", 1)), 0.16, Color("a83a32"), "hand")
			m.light(Vector3(0, 0.6, 0), Color("ffe0a0"), 0.5, 1.6)
		"bl_tv":
			m.size = Vector3(0.8, 1.2, 0.6)
			m.box(Vector3(0, 0.22, 0), Vector3(0.78, 0.44, 0.52), Color("3a6a9a")) # a milk crate
			for i in 4: m.box(Vector3(-0.27 + i * 0.18, 0.24, 0.262), Vector3(0.1, 0.26, 0.01), Color("24466a"))
			m.box(Vector3(0, 0.5, 0), Vector3(0.62, 0.11, 0.42), Color("2a2a2e")).box(Vector3(-0.08, 0.51, 0.213), Vector3(0.3, 0.03, 0.01), Color("0c0c0e")).box(Vector3(0.22, 0.51, 0.213), Vector3(0.08, 0.03, 0.01), Color("8affc8"), 0, 1.4)
			m.soft(Vector3(0, 0.86, 0), Vector3(0.68, 0.58, 0.5), 0.05, Color("6a5a48"), 1).box(Vector3(-0.07, 0.87, 0.25), Vector3(0.46, 0.4, 0.02), Color("8ab8c8"), 0, 1.1)
			m.box(Vector3(-0.07, 0.8, 0.263), Vector3(0.12, 0.22, 0.005), Color("3a3a48"), 0, 0.4).ball(Vector3(-0.07, 0.95, 0.263), Vector3(0.045, 0.05, 0.01), Color("e0b090"), 0, 0.8).box(Vector3(0.06, 0.9, 0.264), Vector3(0.18, 0.014, 0.004), Color.WHITE, 0, 1.4)
			for y: float in [0.98, 0.86]: m.cyl(Vector3(0.25, y, 0.25), 0.03, 0.03, 0.02, Color("c8c0a8"), 0, 0, 8)
			m.bar(Vector3(-0.05, 1.14, -0.05), Vector3(-0.3, 1.5, -0.1), 0.008, Props.STEEL).bar(Vector3(0.05, 1.14, -0.05), Vector3(0.28, 1.46, -0.1), 0.008, Props.STEEL)
			m.light(Vector3(-0.07, 0.9, 0.7), Color("a8d8e8"), 0.7, 2.6)
		"bl_mat":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.02, 0), Vector3(2.2, 0.035, 1.6), Color("6a8a5a"), 15).box(Vector3(0, 0.04, 0), Vector3(1.9, 0.01, 1.3), Color("c8b888"), 15)
			m.say(Vector3(0, 0.05, 0.3), Vector3(-90, 0, 0), "WIPE YOUR FEET", 0.22, Color("5a4a2a"))
		"bl_stand":
			m.size = Vector3(1.0, 1.0, 0.5)
			m.box(Vector3(0, 0.62, 0), Vector3(1.0, 0.07, 0.5), Props.WOOD, 1)
			Props.legs(m, 0.96, 0.46, 0.6, Props.WOOD.darkened(0.2))
			for q: Array in [[-0.32, 0.17, "4a8a4a"], [0.03, 0.12, "d8b070"], [0.31, 0.1, "e88a2a"]]:
				m.ball(Vector3(q[0], 0.65 + q[1], 0), Vector3(q[1], q[1], q[1]), Color(q[2]))
				for x: float in [-0.35, 0.35]:
					m.ball(Vector3(q[0] + x * q[1], 0.68 + q[1], q[1] * 0.88), Vector3(q[1] * 0.2, q[1] * 0.2, q[1] * 0.12), Color.WHITE).ball(Vector3(q[0] + x * q[1], 0.68 + q[1], q[1] * 0.98), Vector3(q[1] * 0.09, q[1] * 0.09, q[1] * 0.08), Color("16161a"))
		"bl_dummy":
			m.size = Vector3(0.5, 1.7, 0.5)
			m.cyl(Vector3(0, 0.02, 0), 0.26, 0.05, 0.1, Props.DARK).cyl(Vector3(0, 0.1, 0), 0.03, 0.03, 0.7, Props.DARK)
			m.cyl(Vector3(0, 0.78, 0), 0.2, 0.13, 0.22, Color("d8c0a0"), 15).cyl(Vector3(0, 1.0, 0), 0.13, 0.21, 0.24, Color("d8c0a0"), 15).ball(Vector3(0, 1.26, 0), Vector3(0.22, 0.12, 0.15), Color("d8c0a0"), 15).cyl(Vector3(0, 1.34, 0), 0.05, 0.05, 0.1, Props.DARK)
			m.box(Vector3(0, 1.0, 0), Vector3(0.29, 0.05, 0.28), Color("1c1c20")).ball(Vector3(0, 1.62, 0), Vector3(0.15, 0.17, 0.15), Color("e8e0c8"))
			m.say(Vector3(0, 1.6, 0.152), Vector3.ZERO, "O_O", 0.12, Color("1c1c20"), "hand").box(Vector3(0, 1.7, 0), Vector3(0.31, 0.04, 0.31), Color("c83a34"))
		"bl_sword": # on its stand, for the lair
			m.size = Vector3(0.9, 0.5, 0.3)
			for x: float in [-0.28, 0.28]: m.box(Vector3(x, 0.2, 0), Vector3(0.05, 0.4, 0.2), Props.DARK, 1)
			m.box(Vector3(0, 0.02, 0), Vector3(0.75, 0.04, 0.24), Props.DARK, 1).bar(Vector3(-0.55, 0.38, 0), Vector3(0.22, 0.4, 0), 0.022, Color("1c1c24")).bar(Vector3(0.22, 0.4, 0), Vector3(0.55, 0.38, 0), 0.024, Color("8a2f36"), 16)
		_: return false
	return true
