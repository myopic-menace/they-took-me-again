class_name SdLodge
extends RefCounted
## Sixty-Four Years. The supper at the lodge began in 1968. The lodge began in 1904. So what were they doing in there? Three theories, in
## any order: the men in the pictures never get old, the town's laid out like a ladle, and the nine of them are everywhere. Each one
## nearly holds up. It comes after the ladles (sd_ladles.gd), and he goes on having theories when it's over.
## The room at the back is never opened, and nothing here says what's in it. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_lodge"): pics (he's seen what changes), book (he's read it), st {n: 1} (studs found), line (he knows what they're for),
## hats (he's looked in them), a {who: 1} (asked), k (theories since), t (when he last got anywhere).

const SIDE := {"id": "sd_lodge", "n": 4, "title": "Sixty-Four Years", "sticker": "pyramid",
	"lead": "The supper's from 1968. The LODGE is from 1904. It's on their own wall. So what were they doing for sixty-four years?",
	"truth": "Nine men kept a secret for sixty-four years, and the secret was that they didn't HAVE one. And then somebody was hungry, and they were ready."}
const PERCY := SdLadles.PERCY
const HATS := [["lodgehat", "The tenth hat", "There were nine hooks. Percy put up a nail. It's got a tassel. It's for thinking.", "won"]]
const MEDALS := {"sd_tenth": ["The Tenth Hook", "It isn't even a hook. It's a nail. It's the best NAIL I've ever had.", "Chase three theories at the lodge, all the way."]}
const FACTS := ["If you want to keep a secret, tell everybody there IS one. Then nobody'll look for the other one.", "A tassel's got no job. So why's it always on the people in charge?", "Every street in town's named for food. Every lane's named for what you SERVE it with. Somebody had a plan, and a kitchen.",
	["@Percy Ludlow", "He's been told never to open one door. He's told me all ABOUT it. That's a cry for help, or it's an invitation."]]

## From the lodge to Maple Street, as straight as it goes: [x, z, street, what's on it, what he makes of it]
const STUDS := [
	[144.0, 177.0, "Pickle Street", "MIND THE CURB", "\"MIND THE CURB.\" Why? What's the curb done?"],
	[115.4, 149.0, "Noodle Street", "NOT THAT WAY WALTER", "\"NOT THAT WAY, WALTER.\" There's a Walter. We've got a name. We've got somebody who goes the wrong way."],
	[92.5, 121.0, "Custard Street", "HALFWAY. SIT DOWN", "\"HALFWAY. SIT DOWN.\" It's an order. I sat down. There's a very good view of a hedge from here."],
	[66.6, 93.0, "Biscuit Street", "SING QUIETER", "\"SING QUIETER.\" It's chanting. They CHANT. I knew there'd be chanting."],
	[46.0, 71.0, "Gravy Boulevard", "NEARLY. KEYS", "\"NEARLY. KEYS.\" Keys to WHAT? What have they got at the end of this that needs keys?"],
]
const HOME := Vector2(15.0, 38.0) # and that's where it goes: the corner where he lives
const WHAT_FOR := ["Landing LIGHTS", "Getting home after the PUNCH", "Measuring the town, for LATER"]

## Whose hats they are, by what's in them.
const MEMBERS := {
	"Pastor Faye": ["flour", [["Norb", "What goes in first?"], ["Pastor Faye", "An onion, dear."], ["Pastor Faye", "..."], ["Pastor Faye", "Oh, that was good. That was very quick."], ["Norb", "There's FLOUR in your hat."], ["Pastor Faye", "It was my grandfather's. He told my grandmother it was for gardening. He didn't have a garden."]]],
	"Virgil": ["a bus ticket", [["Norb", "What goes in first?"], ["Virgil", "An onion. Why, who's... aw, shoot."], ["Norb", "There's a bus ticket in your hat."], ["Virgil", "That's my uncle's hat. He told my aunt it was choir practice. Thirty years. She'd heard him sing."], ["Norb", "What did she say?"], ["Virgil", "\"Have a nice time at choir.\""]]],
	"Gunnar": ["a petal", [["Norb", "What goes in first?"], ["Gunnar", "Onion."], ["Gunnar", "...This is trick question."], ["Norb", "There's a petal in your hat."], ["Gunnar", "Is Greta's hat. Before, is her father's. He says to her, \"One day you will know what it is for.\""], ["Norb", "And does she?"], ["Gunnar", "No. But she has kept it very nice."]]],
	"Alma": ["a playing card", [["Norb", "What goes in first?"], ["Alma", "An onion. ...Morty, he's got me."], ["Norb", "There's a card in your hat."], ["Alma", "So that's where that queen went."], ["Alma", "It was my mother's. I asked her what they did in there. She said, \"Very little, dear. But we did it in HATS.\""]]],
}
## And everybody else.
const OTHERS := {
	"Mom": "Your hands, Norbert. Washed.", "Mrs. Hendershot": "At what time, dear? I'd have to look it up.", "Ms. Quill": "The return date, Mr. Plunkett.", "Wanda": "Sugar, you do. Wipe your feet.", "Dot": "The money.", "Sheriff Buckley": "Usually it's the left foot, son. Then the rest of him.",
	"Regular Steve": "THE HEAD. NO. THAT IS HOW I DO IT. HOW DO YOU DO IT.", "Kiran": "The batteries, man. People always forget.", "Gus": "The small cow.", "Odell": "Anybody who'd like to, son. Welcome.", "Roberta": "The date, hon. Top right.", "Nurse Ginny": "The thermometer.", "Morty": "Don't answer him, Alma, it's a trick.", "Lucille": "Your toes! Then you'll know how cold it is.",
	"Ansel": "The little hand. Or is it the big one? Oh, dear.", "Darlene": "The cat, hon. Then you can shut the door.", "Gladys": "The nozzle.", "Some Kid": "Me! I'm first!",
}
const ANYBODY := ["In where?", "Is this a survey?", "Whatever's nearest.", "I'd have to ask my wife.", "Is there a prize?", "...Into what, though?"]
const NO := ["That's not one of them. That's somebody who's never stood in that kitchen.", "Nothing. Not a flicker. They're either innocent, or they're very HIGH up.", "No. I'm crossing them off. In pencil."]

## What he's got to say about it from then on, and what he's told.
const THEORIES := [
	[["Norb", "Forty trucks a week come out of that lid factory. I've never seen a lid in a shop. So who's KEEPING them?"], [PERCY, "You are, son. You're Keeper of the Lid."], ["Norb", "..."], ["Norb", "How far up does this go?"]],
	[["Norb", "The church has two hundred and six folding chairs. It's a church of forty. And you've got a full table every night, and you've never bought a chair."], [PERCY, "We borrow them."], ["Norb", "So there's a tunnel."], [PERCY, "There's a hand truck."], ["Norb", "That's exactly what you'd need, for a tunnel."]],
	[["Norb", "This is Last Street. But there's another one AFTER it. Skillet Road. So who decided this was the last one, and what did they know about skillet?"], [PERCY, "I believe they'd already painted the sign."], ["Norb", "They always have, Percy. They've always already painted the sign."]],
	[["Norb", "There's a spoon in the corn. A hundred feet long. You can only see it from up. And you're the ladle. So who are THEY?"], [PERCY, "We don't talk about the Spoons."], ["Norb", "..."], [PERCY, "I'm pulling your leg, son."], ["Norb", "That's what a SPOON would say."]],
	[["Norb", "The door at the back hums. At two in the morning."], [PERCY, "That's the freezer."], ["Norb", "The freezer's on the OTHER wall."], [PERCY, "..."], [PERCY, "So it is."]],
	[["Norb", "Every street's named for food. Every lane's named for what you serve it with. You never had to hide. You put it on the signs."], [PERCY, "That was the town council, I think."], ["Norb", "And where did the town council have lunch?"], [PERCY, "...You know, I've got a picture of that somewhere."]],
	[["Norb", "It's been the same punch since 1904. What's in it?"], [PERCY, "Cherries. Ginger ale. And one more. It's just written down as \"the usual\"."], ["Norb", "What's the usual?"], [PERCY, "I don't know. There's always been a jar of it."], ["Norb", "Who fills the jar?"], [PERCY, "..."]],
	[["Norb", "There's a box at the box factory. It's from 1922. It says \"DO NOT OPEN\". And there's a door in here that you don't open. It's the same handwriting."], [PERCY, "It's a stencil."], ["Norb", "Whose stencil?"]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func many(k: String) -> int: return sub().get(k, {}).size()
static func stud(i: int) -> bool: return sub().get("st", {}).has(str(i))
static func members() -> int: return MEMBERS.keys().filter(func(w: String) -> bool: return sub().get("a", {}).has(w)).size()
static func proved() -> int: return int(has("pics")) + int(has("line")) + int(members() == MEMBERS.size())
static func medal(id: String) -> bool: return id == "sd_tenth" and Sides.at(SIDE.id) == Sides.DONE


static func can(p: Place) -> bool:
	return p.key == "pudding" and Sides.at("sd_ladles") == Sides.DONE and p.has_meta("ld_lodge") and ["ld_book", "ld_coats", "ld_grand0", "ld_grand3", "ld_slot"].all(func(k: String) -> bool: return p.things.has(k)) \
			and p.has_meta("ld_church") and p.has_meta("civic") and p.has_meta("shops") and p.get_meta("shops").has("fl") \
			and STUDS.all(func(q: Array) -> bool: return Vector3(q[0], 0, q[1]).distance_to(p.nearest_free(Vector3(q[0], 0, q[1]))) < 1.2)


static func note() -> Dictionary:
	if proved() == 3: return {"hint": "Three theories. Not one of them's what I thought. Tell Percy, at the lodge.", "at": "@" + PERCY}
	var g: Game = Game.me
	var slow := G.seconds - float(sub().get("t", 0.0)) > (60.0 if Settings.level == 0 else 150.0)
	if many("st") == STUDS.size() and not has("line"): return {"hint": "That's all five studs. I ought to stand on one, and join them up."}
	if has("book") and not has("line"):
		var hint := "Brass studs: %d of 5. There's one to a street, in a straight line from the lodge to Maple Street. Look on the sidewalks." % many("st")
		if g.place.key == "pudding" and g.norb and slow:
			var i := _nearest(g)
			if i >= 0: hint += " The next one's on %s, %s." % [STUDS[i][2], Sides.bearing(g.norb.position, Vector3(STUDS[i][0], 0, STUDS[i][1]))]
		return {"hint": hint}
	if has("hats") and members() < MEMBERS.size():
		var l := MEMBERS.keys().filter(func(w: String) -> bool: return not sub().get("a", {}).has(w)).map(func(w: String) -> String: return MEMBERS[w][0])
		var hint := "Somebody's got a hat with %s in it. Go and talk to people. \"What goes in FIRST?\" Whoever says an onion is one of them." % " and somebody's got one with ".join(l.slice(0, 2))
		if slow: hint += " I'd start with %s." % {"flour": "the church. They've got rolls", "a bus ticket": "the bus station", "a petal": "the flower shop", "a playing card": "Golden Hours. They play cards all day"}[l[0]]
		return {"hint": hint}
	if not has("pics"): return {"hint": "Theory one: they don't get old. There's four pictures on the wall at the lodge, and it's the same man.", "at": "ld_grand0"}
	if not has("book"): return {"hint": "Theory two: they built the town. There's a visitors' book at the lodge. I want to see the first page.", "at": "ld_book"}
	return {"hint": "Theory three: they're everywhere. There's nine hats on the wall at the lodge. Somebody WEARS those.", "at": "ld_coats"}


static func got() -> Array:
	var l: Array = []
	l.append("Theory one, they don't get old: " + ("no. It isn't the man that's the Grand Ladle. It's the ladle." if has("pics") else "it's four pictures of the same man."))
	l.append("Theory two, they built the town: " + ("no. It's how to get home after the punch." if has("line") else "%d of 5 brass studs." % many("st") if has("book") else "there's a visitors' book."))
	for i in STUDS.size(): if stud(i) and not has("line"): l.append("%s: \"%s\"" % [STUDS[i][2], STUDS[i][3]])
	l.append("Theory three, they're everywhere: " + ("yes. They do the supper in the hats. None of them knows what they were for before." if members() == MEMBERS.size() else "%d of 4 hats have somebody's things in them, and I know whose." % members() if has("hats") else "there's nine hats."))
	return l


static func _nearest(g: Game) -> int:
	var best := -1
	var least := INF
	for i in STUDS.size():
		var far := Vector2(STUDS[i][0] - g.norb.position.x, STUDS[i][1] - g.norb.position.z).length()
		if not stud(i) and far < least:
			least = far
			best = i
	return best


# ================================================================ where things are

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.has_meta("ld_lodge"): return
	var a: Vector2i = p.get_meta("ld_lodge")
	if not p.folk.has(PERCY): p.person(PERCY, a.x + 8.0, a.y + 9.2, 20)
	if has("book") or Sides.at(SIDE.id) == Sides.DONE: _lay(p)


static func _lay(p: Place) -> void:
	for i in STUDS.size():
		if not p.things.has("sd_st%d" % i): p.put("sd_stud", STUDS[i][0], STUDS[i][1], 45, {}, {"id": "sd_st%d" % i, "name": "A brass stud", "reach": 1.4, "free": true, "y": 0.015})


## Only its own five: "sd_stand" and "sd_st_pencil" are somebody else's, and they'd never get to them.
static func _stud(id: String) -> bool: return id.begins_with("sd_st") and id.trim_prefix("sd_st").is_valid_int()
static func verb(id: String) -> String: return "Read it" if _stud(id) else ""
static func wants(id: String) -> bool: return id == "@" + PERCY and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	if id == "@" + PERCY:
		await _percy(s)
		return true
	if not _stud(id): return false
	var i := int(id.trim_prefix("sd_st"))
	if Sides.on(SIDE.id) and many("st") == STUDS.size() and not has("line"): # he quit in the middle of it, before 0.58.2
		await _line(s)
		return true
	if stud(i) or not Sides.on(SIDE.id):
		s.g.bark("\"%s.\" %s" % [STUDS[i][3], Fresh.of(["It's good advice. It's held up.", "They did that with a hammer, in 1904, in the dark."])])
		return true
	if not sub().has("st"): sub()["st"] = {}
	sub().st[str(i)] = 1
	sub()["t"] = G.seconds
	await s.g.talk([["Norb", STUDS[i][4]]])
	Sides.found(s.g, SIDE.id, "%s: \"%s\". %d of 5." % [STUDS[i][2], STUDS[i][3], many("st")])
	if many("st") == STUDS.size(): await _line(s)
	return true


## What's in the lobby is somebody else's (landmarks.gd), but for as long as there's a theory about it.
static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id): return false
	if id.begins_with("ld_grand") and not has("pics"): await _pictures(s)
	elif id == "ld_book" and not has("book"): await _read(s)
	elif id == "ld_coats" and not has("hats"): await _hats(s)
	elif id.begins_with("@") and has("hats") and members() < MEMBERS.size() and id != "@" + PERCY and not sub().get("a", {}).has(id.substr(1)): return await _ask(s, id.substr(1))
	else: return false
	return true


# ================================================================ Percy

static func _percy(s: Story) -> void:
	var g := s.g
	if g.place.folk.has(PERCY): g.face(g.place.folk[PERCY], g.norb)
	if Sides.at(SIDE.id) < Sides.ON:
		await g.talk([["Norb", "I've been doing some MATH, Percy."], [PERCY, "Oh, yes?"], ["Norb", "The supper started in 1968. That was your father."], [PERCY, "That's right."], ["Norb", "And the lodge started in 1904. It's on your own wall."], [PERCY, "Right again."],
			["Norb", "So what were they doing for sixty-four years?"], [PERCY, "..."], [PERCY, "Well, now."], [PERCY, "Do you know, I never thought to ask."], ["Norb", "What did your father say?"], [PERCY, "He said there's a door, back past the kitchen, and not to open it. So I never have."], ["Norb", "And you've never wondered?"], [PERCY, "Every night. While I do the pots."],
			["Norb", "I've got three theories. One's on that wall, one's in that book, and one's hanging on those hooks."], [PERCY, "I'll put some coffee on."]])
		Sides.begin(g, SIDE.id)
		sub()["t"] = G.seconds
	elif Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(THEORIES[k % THEORIES.size()])
		if k == THEORIES.size() - 1: await g.talk([[PERCY, "I do look forward to these."]])
	elif proved() == 3: await _end(s)
	else: await g.talk([[[PERCY, "How's it coming?"], ["Norb", "%s. And they're all getting worse." % ["I've got three theories", "I've got two theories left", "There's one left"][proved()]]], [["Norb", "Did they ever say what they did in here?"], [PERCY, "My father said it was mostly hats."]]][int(G.seconds / 20.0) % 2])


# ---------------------------------------------------------------- one: they don't get old

static func _pictures(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "1904. 1911. 1912. 1968. Look at him. Same hat. Same mustache. Same man."], ["Norb", "He'd be a hundred and fifty."], ["Norb", "Theory one. They don't get old. But nobody's perfect. There's always one thing that changes."]])
	if await g.play(Same.new()) <= 0.0: return
	await g.talk([["Norb", "It's the ladle. Everything in all four of them's the same, but the ladle's different every time."], ["Norb", "\"GRAND LADLE, 1904 TO 1911.\" That's not who HE is. That's not a title. That's a label."], ["Norb", "It's how long they had the ladle."],
		["Norb", "And the one from 1911 to 1911's all bent and black. The church burned down in 1911. It was the potluck."], ["Norb", "And 1968's got no end on it, because they're still USING it."]] + ([["Norb", "Then who's the man?"], [PERCY, "Four different fellas, I believe. There was only the one robe."], ["Norb", "And the mustache?"], [PERCY, "It's on a string."]] if g.place.folk.has(PERCY) else []))
	sub()["pics"] = true
	_got(g, "Theory one's a no. The Grand Ladle isn't a man. It's a ladle.")


static func _got(g: Game, words: String) -> void:
	sub()["t"] = G.seconds
	Sides.found(g, SIDE.id, words)


# ---------------------------------------------------------------- two: they built the town

static func _read(s: Story) -> void:
	await s.g.talk([["Norb", "It's all \"PUNCH: YES\". But here's the first page. It's from 1904. It's a drawing."], ["Norb", "\"LAID FIVE STUDS TODAY. BRASS. ONE TO A STREET, FROM OUR DOOR TO MAPLE, STRAIGHT AS WE COULD.\""], ["Norb", "That's a survey. Before there was hardly any town."], ["Norb", "Theory two. They didn't move here. They laid the place out. And I live on Maple."]])
	sub()["book"] = true
	_lay(s.g.place)
	_got(s.g, "Five brass studs, one to a street, from the lodge to Maple Street. Pickle Street's the nearest.")


static func _line(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "That's all five. Hold on. If I join them up..."]])
	g.lock()
	await g.play(Atlas.new())
	await g.talk([["Norb", "It's a ladle. The whole TOWN'S a ladle. That's the handle, and that's the bowl, and we're in it."], ["Norb", "We're the soup."], ["Norb", "..."], ["Norb", "No. Do it properly. Read them in order, from the lodge."],
		["Norb", "Mind the curb. Not that way, Walter. Halfway, sit down. Sing quieter. Nearly, keys."], ["Norb", "So what are they for?"]])
	for n in 6:
		var i := await g.ask(WHAT_FOR)
		if g.robot and n > 1: i = 1
		g.hush()
		if i == 1: break
		await g.talk([["Norb", ["For WHAT? It'd have to land on Walter.", "", "You don't measure a thing and tell it to sit down."][i]]])
	await g.talk([["Norb", "\"PUNCH: YES.\" All nine of them. Every week."], ["Norb", "It's how to get home."], ["Norb", "They put it in the sidewalk in brass, so nobody'd get lost. They did it for Walter."]])
	g.loose()
	sub()["line"] = true
	_got(g, "Theory two's a no. It's the way home from the lodge, for anybody who's had the punch.")


static func sketch(a: Atlas) -> void:
	if Sides.at(SIDE.id) < Sides.ON: return
	var gold := Color("c8902a", 0.85)
	if many("st") == STUDS.size():
		var bowl := PackedVector2Array()
		for i in 33: bowl.append(a.spot(HOME.x + cos(TAU * i / 32.0) * 27.0, HOME.y + sin(TAU * i / 32.0) * 27.0))
		a.sheet.draw_polyline(bowl, gold, 8.0, true)
		a.sheet.draw_line(a.spot(HOME.x + 18.0, HOME.y + 20.0), a.spot(170.0, 203.0), gold, 8.0, true)
	for i in STUDS.size():
		if stud(i):
			a.sheet.draw_circle(a.spot(STUDS[i][0], STUDS[i][1]), 9, Color("3a2a14"))
			a.sheet.draw_circle(a.spot(STUDS[i][0], STUDS[i][1]), 6, Color("f0c050"))


static func frame() -> Vector3: return Vector3(79.0, 108.0, 1.6) if many("st") == STUDS.size() and not has("line") else Vector3.ZERO


# ---------------------------------------------------------------- three: they're everywhere

static func _hats(s: Story) -> void:
	await s.g.talk([["Norb", "Nine hats. All the same on the outside. So I looked on the inside."], ["Norb", "This one's got flour in it. This one's got a bus ticket. There's a petal in that one. And that's the queen of hearts."], ["Norb", "The other five are clean. They're TOO clean. That's five professionals."],
		["Norb", "Theory three. They're everywhere. They've got jobs. They say good MORNING to me."], ["Norb", "But anybody who's ever stood in that kitchen knows what goes in first. So I'll just ask. Quick, before they can stop themselves."]])
	sub()["hats"] = true
	_got(s.g, "Flour, a bus ticket, a petal and a playing card. Ask people what goes in first.")


static func _ask(s: Story, who: String) -> bool:
	if not NAMES_OF_TOWN.call(who): return false
	var g := s.g
	if not sub().has("a"): sub()["a"] = {}
	sub().a[who] = 1
	if MEMBERS.has(who):
		await g.talk(MEMBERS[who][1])
		_got(g, "The one with %s in it is %s. %d of 4." % [MEMBERS[who][0], who, members()])
		if members() == MEMBERS.size(): await g.talk([["Norb", "That's four. They all got the hat off somebody else, and they do the supper in it. And not one of them knows what it was for BEFORE the supper."], ["Norb", "I should tell Percy."]])
		return true
	var n := many("a")
	await g.talk([["Norb", "What goes in first?"], [who, OTHERS.get(who, ANYBODY[n % ANYBODY.size()])]] + ([["Norb", NO[n / 3 % NO.size()]]] if n % 3 == 1 else []))
	return false # and then it's whatever they were going to say


## Anybody with a name of their own. Not a voice, or one of a crowd.
static var NAMES_OF_TOWN := func(who: String) -> bool: return MEMBERS.has(who) or Cast.LOOKS.has(who) or Extras.table("LOOKS").has(who)


# ================================================================ what they were doing

static func _end(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "They got old. They didn't build the town. And they ARE everywhere, and they don't know why."], [PERCY, "I've got something for you. I went looking, while you were out. It was on top of the punch bowl cabinet."], [PERCY, "It's the minutes. All sixty-four years."], ["Norb", "...Can I?"],
		["Norb", "\"MAY 1904. ALL NINE PRESENT. AGREED IT IS A SECRET. PUNCH.\""], ["Norb", "\"JUNE 1904. WALTER ASKED WHAT THE SECRET IS. PUT OFF TILL JULY.\""], ["Norb", "\"JULY. PUT OFF.\" \"AUGUST. PUT OFF.\" There's... it's ALL that. \"1929. WALTER ASKED AGAIN.\""], [PERCY, "They never had one."],
		["Norb", "They had a hall. They had hats, and an oath, and a handshake. And they didn't know what it was for, so they just... kept meeting."], [PERCY, "Go to the last page."],
		["Norb", "\"NOVEMBER 1968. YOUNG LUDLOW SAYS THERE ARE FOLKS ON PICKLE STREET WITH NO SUPPER, AND WOULD WE MIND.\""], ["Norb", "\"WALTER SAID, IS THAT IT, THEN? IS THAT WHAT IT'S FOR?\""], ["Norb", "\"ALL IN FAVOR. NINE.\""], ["Norb", "..."], [PERCY, "Walter would've been about ninety."], ["Norb", "He waited sixty-four years."],
		[PERCY, "They kept the lights on, that's all. In case it turned out to be for something."], ["Norb", "..."], ["Norb", "I've got a forum like that."],
		[PERCY, "There's a bit more. In pencil."], ["Norb", "\"P.S. LEAVE THE BACK DOOR SHUT. IT LIKES IT SHUT.\""], ["Norb", "..."], [PERCY, "Now, that one I can't help you with."], ["Norb", "GOOD."], [PERCY, "There's only the nine hooks. So I put up a nail."]])
	g.loose()
	if "lodgehat" not in G.owned: await s._new_hat("lodgehat")
	Purse.earn(g, 10, "Dues. He says they go the other way now.")
	Sides.finish(g, SIDE.id)


# ================================================================ what it looks like

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "lodgehat": return false
	m.cyl(Vector3(0, y, 0), 0.15, 0.115, 0.2, Color("8a2a34"), 0, 0.03, 14)
	m.cyl(Vector3(0, y + 0.2, 0), 0.02, 0.02, 0.02, Color("d8a83a"))
	m.bar(Vector3(0, y + 0.215, 0), Vector3(0.12, y + 0.205, 0.05), 0.01, Color("d8a83a")).bar(Vector3(0.12, y + 0.205, 0.05), Vector3(0.155, y + 0.08, 0.065), 0.01, Color("d8a83a"))
	m.cyl(Vector3(0.157, y + 0.01, 0.066), 0.028, 0.012, 0.08, Color("d8a83a"))
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sd_stud": return false
	m.size = Vector3(0.5, 0.03, 0.5)
	m.swept(Vector3(0, 0.002, 0), 1.3, 1.3)
	m.cyl(Vector3.ZERO, 0.24, 0.22, 0.03, Color("d8a83a"), 0, 0.3, 14)
	m.cyl(Vector3(-0.07, 0.03, 0), 0.075, 0.075, 0.006, Color("6a4a18"), 0, 0, 9)
	m.box(Vector3(0.07, 0.033, 0), Vector3(0.18, 0.006, 0.03), Color("6a4a18"))
	return true


# ================================================================ four pictures of the same man
class Same extends Mini:
	## Everything's alike in all four, but for one thing.
	const PARTS := [["The hat", Rect2(56, 14, 76, 46)], ["The mustache", Rect2(66, 92, 56, 22)], ["The medals", Rect2(98, 146, 46, 30)], ["The sash", Rect2(44, 176, 66, 44)], ["The ladle", Rect2(2, 60, 42, 190)], ["The chair", Rect2(34, 236, 122, 40)]]
	const SAYS := ["It's the same hat. It's got the same THREAD hanging off it. Four times.", "Same mustache. It's a bit crooked in all of them. That's a man with a style.", "Three medals. Three, three, three, and three. What did he win?", "The sash is the same. It's got the same soup on it.", "", "Same chair. I've SAT in that chair. It's that one there."]
	const WHEN := ["1904 TO 1911", "1911 TO 1911", "1912 TO 1968", "1968"]
	var pick := 0
	var said := ""
	var miss := 0

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func at(i: int) -> Vector2: return area.position + Vector2(30 + i * 208, 66)

	func choose() -> void:
		if pick == 4:
			said = "It's a different one. EVERY time."
			Sound.play("win", -4.0)
			end(clampf(1.0 - miss * 0.1, 0.6, 1.0), 1.3)
			return
		miss += 1
		said = SAYS[pick]
		Sound.play("bonk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion:
			for i in 4: for k in PARTS.size(): if Rect2(at(i) + PARTS[k][1].position, PARTS[k][1].size).has_point(mouse_at(e)): pick = k
			return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_up") or e.is_action_pressed("g_left"): pick = posmod(pick - 1, PARTS.size())
		elif e.is_action_pressed("g_down") or e.is_action_pressed("g_right"): pick = posmod(pick + 1, PARTS.size())
		elif pressed(e): choose()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("WHAT CHANGES?", "%s: look at something else. %s: it's that. %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		for i in 4: _man(i)
		for i in 4: draw_rect(Rect2(at(i) + PARTS[pick][1].position, PARTS[pick][1].size), UI.GREEN, false, 3.0)
		middle(Vector2(area.get_center().x, area.position.y + 416), PARTS[pick][0], 25, UI.GREEN, Kit.bold)
		if said != "": middle(Vector2(area.get_center().x, area.position.y + 456), said, 26, UI.TEXT, Kit.hand)

	func _man(i: int) -> void:
		var a := at(i)
		draw_rect(Rect2(a - Vector2(4, 4), Vector2(196, 292)), Color("8a6a2c"))
		draw_rect(Rect2(a + Vector2(4, 4), Vector2(180, 276)), Color("b8a888"))
		draw_rect(Rect2(a + Vector2(36, 120), Vector2(118, 160)), Color("5a4030")) # the chair
		draw_rect(Rect2(a + Vector2(28, 240), Vector2(134, 34)), Color("4a3224"))
		draw_colored_polygon(PackedVector2Array([a + Vector2(70, 122), a + Vector2(118, 122), a + Vector2(150, 160), a + Vector2(154, 274), a + Vector2(36, 274), a + Vector2(40, 160)]), Color("6a5a50")) # the robe
		draw_line(a + Vector2(60, 134), a + Vector2(130, 254), Color("d8c8a0"), 18)
		for k in 3: draw_circle(a + Vector2(107 + k * 13, 160), 5.5, Color("e8d8a8"))
		draw_circle(a + Vector2(94, 86), 34, Color("d8c0a0"))
		for x: float in [82, 106]: draw_circle(a + Vector2(x, 80), 3.5, Color("3a2c24"))
		draw_line(a + Vector2(72, 104), a + Vector2(94, 98), Color("3a2c24"), 8) # a bit crooked
		draw_line(a + Vector2(94, 98), a + Vector2(117, 107), Color("3a2c24"), 8)
		draw_colored_polygon(PackedVector2Array([a + Vector2(66, 58), a + Vector2(72, 20), a + Vector2(116, 20), a + Vector2(122, 58)]), Color("5a3a34"))
		draw_line(a + Vector2(94, 20), a + Vector2(126, 24), Color("e8d8a8"), 3)
		draw_line(a + Vector2(126, 24), a + Vector2(127, 46), Color("e8d8a8"), 5)
		var hand := a + Vector2(30, 176)
		draw_line(a + Vector2(52, 160), hand, Color("6a5a50"), 20)
		var steel := Color("e0dcd0")
		match i: # and what's in his hand
			0:
				draw_line(a + Vector2(22, 246), a + Vector2(22, 86), steel, 5)
				draw_circle(a + Vector2(22, 78), 14, steel)
			1:
				draw_polyline(PackedVector2Array([a + Vector2(22, 246), a + Vector2(22, 190), a + Vector2(36, 150), a + Vector2(18, 112)]), Color("2a2624"), 6)
				draw_arc(a + Vector2(20, 98), 13, -0.4, PI + 0.8, 12, Color("2a2624"), 8)
			2:
				draw_line(a + Vector2(22, 226), a + Vector2(22, 126), steel, 9)
				draw_colored_polygon(PackedVector2Array([a + Vector2(4, 98), a + Vector2(42, 98), a + Vector2(34, 128), a + Vector2(12, 128)]), steel)
			3:
				draw_line(a + Vector2(22, 246), a + Vector2(22, 104), Color("8a5a34"), 8)
				draw_circle(a + Vector2(22, 90), 18, Color("c88a4a"))
				draw_circle(a + Vector2(22, 90), 11, Color("9a6a34"))
		draw_circle(hand, 10, Color("d8c0a0"))
		draw_rect(Rect2(a + Vector2(14, 294), Vector2(160, 28)), Color("c8a040"))
		middle(a + Vector2(94, 315), WHEN[i], 19, Color("2a2014"), Kit.bold)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the lodge, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.owned.erase("lodgehat")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	if can(g.place): bad.call("it begins before he's been let in")
	Sides.put("sd_ladles", Sides.DONE)
	if not can(g.place):
		if Streets.STAGE >= 3: bad.call("something it needs isn't on the map")
		print("ROBOT the lodge has to wait for the town")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	if not g.place.folk.has(PERCY) or g.place.path(g.norb.position, g.place.nearest_free(g.place.folk[PERCY].position)).is_empty(): return bad.call("he can't get to Percy")
	await s.use("@" + PERCY)
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	for i in 2: await s.use("@" + PERCY)
	await s.use("ld_grand2")
	await s.use("ld_book")
	await s.use("ld_coats")
	if not has("pics") or not has("book") or not has("hats") or note().hint == "": bad.call("he's got no theories")
	for id: String in ["ld_grand2", "ld_book", "ld_coats"]: await s.use(id) # and then they're what they always were
	for i in STUDS.size():
		if g.place.path(g.norb.position, Vector3(STUDS[i][0], 0, STUDS[i][1])).is_empty(): bad.call("he can't walk to the stud on " + STUDS[i][2])
		await s.use("sd_st%d" % i)
	if not has("line"): bad.call("five studs, and he doesn't know what they're for")
	var where := {"Roberta": g.place.spots.cv_hall_in, "Virgil": g.place.spots.cv_bus_in, "Alma": g.place.spots.cv_old_in, "Gunnar": g.place.spots.sh_fl_in, "Pastor Faye": g.place.things.ld_glass.at + Vector3(0, 0, 3), "Darlene": Vector3(-46, 0, 230)}
	for w: String in where:
		Sides.nip(g, where[w])
		if not g.place.folk.has(w): bad.call("%s isn't in at eleven" % w)
		await s.use("@" + w)
	if members() != 4 or note().at != "@" + PERCY: bad.call("he's found %d of them" % members())
	for w: String in OTHERS: await g.say(w, OTHERS[w])
	g.hush()
	await s.use("@" + PERCY)
	if Sides.at(SIDE.id) != Sides.DONE or "lodgehat" not in G.owned: bad.call("it isn't over")
	for i in THEORIES.size() + 1: await s.use("@" + PERCY)
	await s.use("sd_st1")
	await s.use("ld_slot")
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT three theories, and a nail")
	G.extra.erase("sides")
