class_name WsBarb
extends RefCounted
## The box at the back of the clubhouse. SPOILERS: docs/spoilers/clubhouse-SPOILERS.md
## B., aged eight, had eight cases she never closed. Norb goes round with her ball of pink wool, sixty years late, and ties
## a bit of it on whatever's still there. Two things to look at, and somebody to ask. Each has words in it, and the words go
## in the gaps in what she wrote.
##
## Extras.box("barb"): open, box (he's got it), a_<id>, b_<id>, c_<id> (seen, seen, asked), done_<id>, tries_<id>,
## fill_<id>, guest (who's been to the clubhouse since).

const PINK := Color("e87aa8")
## what: her words, what's drawn, two things [place, x, z, turn, name, words he says, words to use], who to ask, a nudge
## towards them, what's said, their words, the sentence (a number's a gap) and what goes in it, and what he makes of it.
const FILES := [
	{"id": "bell", "ask": "WHO RINGS OUR BELL AND RUNS AWAY?", "note": "EVERY SUNDAY. THERE'S A PIE. MOM SAYS THE PIE IS \"A MYSTERY\". I'M ON IT.",
		"a": ["pudding", 7.9, 35.4, 0, "A pie tin", "It's a pie tin, with a geranium in it. On the bottom, it says \"RETURN TO H.\" Nobody has.", ["PIE", "GERANIUM"]],
		"b": ["pudding", 22.9, 36.6, 0, "A path in the grass", "There's a path worn in this grass, from her gate to our step and back. The way back's deeper. Somebody was running.", ["IN A HURRY", "GRASS"]],
		"who": "Mrs. Hendershot", "where": "Somebody next door had a lot of pie.",
		"talk": [["Norb", "Mrs. Hendershot. Sixty years ago. Sundays. Our bell."], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "I'd just moved in. I was twenty one. I didn't know a soul."], ["Mrs. Hendershot", "I only knew how to bake for eleven. There'd always been eleven of us. And then there was me."],
			["Norb", "So you rang the bell, and you ran?"], ["Mrs. Hendershot", "I was going to stay. Every week, I was going to stay. I got as far as the bell."]], "c": ["MRS. HENDERSHOT", "SHY", "ELEVEN"],
		"line": [0, " rang it, and ran. She'd made too much ", 1, ", and she was too ", 2, " to stay."], "fill": ["MRS. HENDERSHOT", "PIE", "SHY"],
		"end": [["Norb", "She watches our house through binoculars. I always thought that was SPYING."], ["Norb", "She's still working up to it."]]},
	{"id": "nose", "ask": "WHO ATE THE SNOWMAN'S NOSE?", "note": "HE WAS FINE AT BEDTIME. THERE WERE FOOTPRINTS. SOME OF THEM WERE ROUND.",
		"a": ["pudding", 94.4, 35.6, 0, "An old photo, in a frame", "\"THE BIG SNOW.\" There's a snowman, with no nose. He's still smiling. There's small boots, going off up the road. And next to them there's hooves.", ["BOOTS", "SNOW"]],
		"b": ["farm", 16.6, 14.6, 0, "A brass plate", "\"BUTTERCUP. BORN THE SECOND OF JANUARY. LIKED A CARROT.\" Somebody still POLISHES this.", ["BUTTERCUP", "CARROT", "BIRTHDAY"]],
		"who": "Gus", "where": "Somebody walked a cow into town.",
		"talk": [["Norb", "Gus. The Big Snow. There was a snowman."], ["Gus", "Yep."], ["Norb", "He had a nose."], ["Gus", "I was six. Walked her into town, so she could see it all white."], ["Gus", "It was her birthday. I hadn't gotten her anything."], ["Norb", "So you TOOK it."], ["Gus", "I asked him first. He didn't say no."]], "c": ["GUS", "SIX"],
		"line": [0, " took the ", 1, " for ", 2, ", because it was her ", 3, ". He asked first."], "fill": ["GUS", "CARROT", "BUTTERCUP", "BIRTHDAY"],
		"end": [["Norb", "He asked the SNOWMAN. That's the most polite crime in the history of the county."]]},
	{"id": "frog", "ask": "WHO'S GOT THE FROG BOOK?", "note": "IT'S BEEN OUT ALL SUMMER. THE LIBRARY LADY WON'T TELL. SHE SAYS IT'S \"A BOY\".",
		"a": ["pudding", 64.6, 31.8, 0, "\"Frogs: A Closer Look\"", "The slip's still in the back. The same two letters, eleven times, all down it. And at the bottom, in crayon: \"AT LAST. B.\"", ["ELEVEN TIMES", "IN CRAYON"]],
		"b": ["pudding", 81.9, 28.6, 0, "A china frog", "It's on the Sheriff's shelf, behind the coffee. It's got a tiny badge on, and it's facing the wall.", ["THE WALL", "A BADGE"]],
		"who": "Sheriff Buckley", "where": "D.B. It's somebody with a badge.",
		"talk": [["Norb", "Sheriff. What's your position on frogs?"], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Who's been talking?"], ["Norb", "A LIBRARY SLIP."], ["Sheriff Buckley", "That'd be my daddy. Dan Buckley. Same initials. There was one in his boot, when he was seven. He put his foot in, and it said something."], ["Sheriff Buckley", "He figured if he read up on them, he'd stop being scared."], ["Norb", "Did it work?"], ["Sheriff Buckley", "He knew a great deal about frogs, Norbert. That one on the shelf was his. He'd want it facing the wall."]], "c": ["DAN BUCKLEY", "SCARED", "HIS BOOT"],
		"line": [0, " had it out ", 1, ". There'd been one in ", 2, ", and he was ", 3, "."], "fill": ["DAN BUCKLEY", "ELEVEN TIMES", "HIS BOOT", "SCARED"],
		"end": [["Norb", "\"THINGS I AM NOT SCARED OF. NUMBER TWO. FROGS.\" She read it ONCE."]]},
	{"id": "sign", "ask": "WHO TOOK THE \"O\" OFF THE DINER?", "note": "IT SAID \"THE GREASY C MET\" FOR A WEEK. THEN IT CAME BACK. UPSIDE DOWN. (I THINK.)",
		"a": ["pudding", 17.4, 64.3, 0, "The old \"O\"", "They kept it, when they got the new sign. There's two worn patches on it, right where you'd put your hands. Like a STEERING WHEEL. Or a very big doughnut.", ["STEERING WHEEL", "DOUGHNUT"]],
		"b": ["pudding", 16.3, 58.0, 0, "A very old menu", "There's a road drawn on the back, in pencil. \"HERE. TREE. OTHER TREE. NEBRASKA.\" It's a better map than mine.", ["NEBRASKA", "OTHER TREE"]],
		"who": "Wanda", "where": "Somebody at the diner went on a drive.",
		"talk": [["Norb", "Wanda. Have you ever been to Nebraska?"], ["Wanda", "Once, hon. I was five. It took all week."], ["Wanda", "My daddy ran this place. He got a new refrigerator, and it came in a box."], ["Norb", "And you DROVE it."], ["Wanda", "Right out back. He'd bring my lunch to the window. He'd say, \"How's Nebraska?\" I'd say, \"Flat.\""]], "c": ["WANDA", "BOX", "REFRIGERATOR"],
		"line": [0, " needed a ", 1, ". She was driving a ", 2, " to ", 3, "."], "fill": ["WANDA", "STEERING WHEEL", "BOX", "NEBRASKA"],
		"end": [["Norb", "She went to Nebraska and back, and never left the PARKING LOT. That's how you do it."]]},
	{"id": "tub", "ask": "WHO'S IN THE BATHTUB?", "note": "IT'S DOWN THE PLUG HOLE. IT KNOWS ONE SONG. IT KNOWS IT WRONG.",
		"a": ["pudding", 22.6, 38.6, 0, "A drain", "If you get right down on the ground, you can hear our bathtub. I can hear a duck.", ["DRAIN", "DUCK"]],
		"b": ["hill", 36.0, 14.2, 0, "A small black case", "It's the shape of a squeezebox. A very SMALL squeezebox. There's a label on it, in a grown up's writing. \"LOUIS. OUTSIDE.\"", ["SQUEEZEBOX", "OUTSIDE"]],
		"who": "Lonesome Lou", "where": "Somebody on the hill still plays it.",
		"talk": [["Norb", "Lou. Did you ever play down a drain?"], ["Lonesome Lou", "..."], ["Lonesome Lou", "I was six. I wasn't allowed to do it in the house. So I walked till I found a hole nobody minded."], ["Lonesome Lou", "I only knew the one song. I'd get to the end, and I'd wait. And one night, way down there, somebody clapped."], ["Lonesome Lou", "I've been on the radio ever since, buddy. I'm still waiting on the second one."]], "c": ["LOU", "CLAPPED", "WAITED"],
		"line": [0, " had to play his ", 1, " ", 2, ". He played it down the ", 3, ". And somebody ", 4, "."], "fill": ["LOU", "SQUEEZEBOX", "OUTSIDE", "DRAIN", "CLAPPED"],
		"end": [["Norb", "It was HER. She was in the TUB."], ["Norb", "She's got his show on in the kitchen, all day. She claps at the end of every song. At a radio. I thought that was just a thing she did."]]},
	{"id": "girl", "ask": "WHY WON'T THE NEW GIRL TALK?", "note": "SHE'S GOT A BOOK IN FRONT OF HER FACE. IT'S BEEN THE SAME BOOK SINCE MONDAY. I WAVED.",
		"a": ["pudding", 94.1, 26.9, 0, "A scratch on a bench", "Under the arm, very small and very neat. \"E.Q. SAT HERE. M. T. W. T. F.\" All week.", ["ALL WEEK", "ONCE"]],
		"b": ["pudding", 72.0, 27.0, 0, "\"The Brave Little Horse\"", "It falls open at page twelve, all by itself. Page thirteen's never been touched.", ["PAGE TWELVE", "PAGE THIRTEEN"]],
		"who": "Ms. Quill", "where": "E.Q. knows her way around a book.",
		"talk": [["Norb", "Ms. Quill. \"The Brave Little Horse.\" What's it about?"], ["Ms. Quill", "..."], ["Ms. Quill", "Would you say that again, Mr. Plunkett?"], ["Norb", "What's it about?"], ["Ms. Quill", "I was new. I'd decided that if I held it up for long enough, somebody would ask. I kept to the one page, so that I'd be ready."], ["Ms. Quill", "It's about a horse who stands at a gate. You're the first."]], "c": ["MS. QUILL", "ASK", "GALLOP"],
		"line": [0, " stayed on ", 1, " ", 2, ". She was waiting for somebody to ", 3, "."], "fill": ["MS. QUILL", "PAGE TWELVE", "ALL WEEK", "ASK"],
		"end": [["Norb", "She's shushed me every day of my LIFE. And all I had to do was ask her about a horse."]]},
	{"id": "golf", "ask": "WHO THROWS GOLF BALLS IN MY CLUBHOUSE?", "note": "I'VE GOT 31. I SAY SOMETHING EVERY TIME. IT'S RUDE NOT TO.",
		"a": ["east", 19.4, 53.6, 0, "A small brass plate", "\"THE WORST ROUND EVER PLAYED HERE. THIRTY ONE BALLS, IN THE ROCKS, IN A ROW.\" Nobody's that bad by accident.", ["BY ACCIDENT", "THIRTY TWO"]],
		"b": ["ws_cave", 28.6, 15.0, 0, "Golf balls, with writing on", "It's pencil. \"HELLO.\" \"HELLO AGAIN.\" \"ARE YOU A GIRL OR A CAVE.\"", ["HELLO", "FORE"]],
		"who": "Carl", "where": "Somebody at the golf course has a terrible slice.",
		"talk": [["Norb", "Carl. Thirty one balls. In a row."], ["Carl", "I was seven. I hit ONE bad one. It went in the rocks, over by the falls. And the rocks said \"thank you\"."], ["Norb", "So you hit another."], ["Carl", "On purpose. I've never told anybody that. I let them put up the plaque."], ["Carl", "Best friend I had, that summer. I figured it was a cave."]], "c": ["CARL", "ON PURPOSE", "THANK YOU"],
		"line": [0, " hit them in ", 1, ". One of them said ", 2, ". And every time, a cave said ", 3, "."], "fill": ["CARL", "ON PURPOSE", "HELLO", "THANK YOU"],
		"end": [["Norb", "And now he runs a golf course, by a hole that never gives the ball back. He's still waiting for it to say something."]]},
	{"id": "pop", "ask": "WHO LEAVES THE POPSICLE?", "note": "RIGHT OUTSIDE. IT'S NEVER EVEN MELTED. BUT NOBODY KNOWS I'M IN HERE!!!",
		"a": ["ws_cave", 13.2, 5.3, 0, "Popsicle sticks", "She's written on every single one. FRIDAY. FRIDAY. FRIDAY. She never ate one without filing it.", ["FRIDAY", "SUNDAY"]],
		"b": ["east", 82.8, 20.6, 0, "A flat rock", "You can see the way in from here, and the way in can't see you. The rock's worn smooth. It's been sat on. For years.", ["A FLAT ROCK", "THE FALLS"]],
		"who": "Mom", "where": "There's only one person left to ask. She's in the kitchen.",
		"talk": [["Norb", "Mom? Did GRANDMA know about the clubhouse?"], ["Mom", "What clubhouse, honey?"], ["Norb", "MOM."], ["Mom", "...Oh. You've got my box."], ["Mom", "No. Nobody knew. That was the whole point of it."], ["Norb", "Where was she on Fridays?"], ["Mom", "Shopping. She always came home with her shoes wet. I used to say, \"Mom, where do you SHOP?\""], ["Mom", "..."], ["Mom", "Norbert. Where did she shop?"]], "c": ["GRANDMA", "WET SHOES", "SHOPPING"],
		"line": [0, " did. She sat on ", 1, " every ", 2, ". She came home with ", 3, ". She never said."], "fill": ["GRANDMA", "A FLAT ROCK", "FRIDAY", "WET SHOES"],
		"end": [["Mom", "She knew. The whole time."], ["Norb", "She must've thought you'd be embarrassed."], ["Mom", "I thought I was so clever."], ["Mom", "..."], ["Mom", "Honey, you know the stairs? There's one that creaks."], ["Norb", "The fourth one. It's my alarm."], ["Mom", "I sit on the fifth."], ["Norb", "..."], ["Norb", "How often?"], ["Mom", "Just Fridays."],
			["Norb", "There's always a sandwich on a Friday."], ["Mom", "Is there?"]]}]
## Who's come to see the clubhouse, once it's all closed.
const GUESTS := [
	["Mrs. Hendershot", [["Mrs. Hendershot", "I brought a pie."], ["Mom", "You STAYED!"], ["Mrs. Hendershot", "I looked for the bell. There isn't one. I didn't know what to do, so I sat down."]]],
	["Gus", [["Gus", "Brought a cow."], ["Mom", "Where is she?"], ["Gus", "Didn't fit. She's got her head in the front. She can hear us."], [null, "moo"]]],
	["Sheriff Buckley", [["Mom", "Dale, don't move. There's one on your hat."], ["Sheriff Buckley", "There is not."], ["Mom", "No. There isn't."], [null, "ribbit"], ["Sheriff Buckley", "...You haven't changed one bit, Barb."]]],
	["Wanda", [["Wanda", "This is a nice box you've got, hon."], ["Mom", "How's Nebraska?"], ["Wanda", "Flat."]]],
	["Lonesome Lou", [["Lonesome Lou", "I only know the one song. I know it wrong."], ["Mom", "That's how it goes."], [null, "honk"], [null, "honk"], ["Mom", "..."], ["Norb", "She's clapping. He's got to the end, and she's clapping."], ["Lonesome Lou", "That's two."]]],
	["Ms. Quill", [["Ms. Quill", "Chapter three. The horse considers the gate."], ["Mom", "Does it open?"], ["Ms. Quill", "Barbara. There's a hand for that. One puts it up."], ["Norb", "I've put mine up. I want to know, too."]]],
	["Carl", [["Carl", "Thank you."], ["Mom", "You're welcome."], ["Carl", "...I just wanted to say it back."]]]]
const MEDALS := {"wb_closed": ["B. Was Here", "Sixty years late. She kept the box.", "Close every case in the box at the back of the clubhouse."]}
const NEWS := {"barb": {"in": "basement", "thing": "ws_book", "after": ["barb", "open"], "say": ["Behind the falls", "There was a box, at the back of the clubhouse. I didn't open it."], "c": "e87aa8"}}


static func at(k: String) -> int:
	return int(Extras.box("barb").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("barb")[k] = n


static func done() -> int:
	return FILES.filter(func(q: Dictionary) -> bool: return at("done_" + q.id) > 0).size()


static func medal(id: String) -> bool:
	return id == "wb_closed" and done() == FILES.size()


## He's been in the clubhouse, and he knows who B. is.
static func ready() -> bool:
	return Workshop.ready(Game.me.story) and Workshop.at("part_goggles") > 0 and ("portrait" in G.clues or Game.me.story.at_least("after"))


## The ones he can work on: three at a time, and the last on its own.
static func active() -> Array:
	if at("box") == 0: return []
	if done() == FILES.size() - 1: return [FILES[-1]]
	return FILES.slice(0, -1).filter(func(q: Dictionary) -> bool: return at("done_" + q.id) == 0).slice(0, 3)


static func of(id: String) -> Dictionary:
	for q: Dictionary in FILES:
		if q.id == id: return q
	return {}


## Everything that's been said or seen so far in one of them.
static func words(q: Dictionary) -> Array:
	var l: Array = []
	for k: String in ["a", "b"]:
		if at(k + "_" + q.id) > 0: l.append_array(q[k][6])
	if at("c_" + q.id) > 0: l.append_array(q.c)
	l.sort()
	return l


static func people(p: Place) -> void:
	if G.special != "" or G.hero != "Norb" or not ready(): return
	put("open")
	match p.key:
		"ws_cave":
			if at("box") == 0 and not p.things.has("wb_box"): p.put("wb_box", 18.6, 4.9, 20, {}, {"id": "wb_box", "name": "A shoe box", "reach": 1.6, "free": true})
			if done() == FILES.size():
				p.person("Mom", 13.6, 4.7, 60)
				p.person(GUESTS[at("guest") % GUESTS.size()][0], 17.9, 4.7, 300)
		"basement":
			if at("box") > 0 and not p.things.has("wb_box"): p.put("wb_box", 6.78, 1.4, 8, {}, {"id": "wb_box", "name": "B.'s box", "reach": 1.5, "free": true})
	set_out(p)


## A bit of pink wool on everything that's worth a look.
static func set_out(p: Place) -> void:
	for id: String in p.things.keys():
		if id.begins_with("wb_t_"): p.remove(id)
	for q: Dictionary in active():
		for k: String in ["a", "b"]:
			var t: Array = q[k]
			if t[0] == p.key: p.put("wb_thing", t[1], t[2], t[3], {"what": q.id + "_" + k}, {"id": "wb_t_%s_%s" % [k, q.id], "name": t[4], "reach": 1.6, "free": true})


static func wants(id: String) -> bool:
	if id == "wb_box": return at("box") == 0 or not asked().is_empty()
	return id.begins_with("@") and G.special == "" and G.hero == "Norb" and not _to_ask(id.substr(1)).is_empty()


static func verb(id: String) -> String:
	if id == "wb_box": return "Open the box" if at("box") == 0 else "Go through B.'s cases"
	return "Look at: " + str(Game.me.place.things[id].name) if id.begins_with("wb_t_") else ""


static func _to_ask(who: String) -> Dictionary:
	for q: Dictionary in active():
		if q.who == who and at("a_" + q.id) > 0 and at("b_" + q.id) > 0 and at("c_" + q.id) == 0: return q
	return {}


## The ones he's heard everything about.
static func asked() -> Array:
	return active().filter(func(q: Dictionary) -> bool: return at("c_" + q.id) > 0)


static func hello(s: Story, who: String) -> bool:
	var q := _to_ask(who)
	if q.is_empty() or not Workshop.ready(s): return false
	await Workshop.say(s, q.talk)
	put("c_" + q.id)
	Sound.play("clue")
	G.save()
	await fill(s, q)
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@Mom" and G.place == "ws_cave" or G.place == "ws_cave" and done() == FILES.size() and id == "@" + str(GUESTS[at("guest") % GUESTS.size()][0]):
		await Workshop.say(s, GUESTS[at("guest") % GUESTS.size()][1])
		if at("said") == 0:
			put("said")
			g.ui.toast("The clubhouse", "Somebody different comes by every time. Mom's keeping a list.", PINK)
		put("next")
		return true
	if not id.begins_with("wb_"): return false
	if id == "wb_box":
		if at("box") == 0: await _find(s)
		else: await _box(s)
	else: await _look(s, id)
	G.save()
	return true


static func _find(s: Story) -> void:
	var g := s.g
	await Workshop.say(s, [["Norb", "It's a shoe box. It's right at the back. \"OPEN FILES. PROPERTY OF B. SHE HAD TO GO HOME FOR SUPPER.\""], ["Norb", "There's eight of them. She's done the question, and what she saw, and then there's a gap. She never got to the end."],
		["Norb", "It's Mom's. It's Mom, when she was eight."], ["Norb", "..."], ["Norb", "You don't leave a case open. I don't care if it's been sixty years."], ["Norb", "And there's a ball of wool. Pink. \"TIE ON EVIDENCE.\" Well. I'm not going to argue with procedure."]])
	put("box")
	g.place.remove("wb_box")
	Sound.play("item")
	g.ui.toast("B.'s box", "Look for pink wool. The box is by his Board.", PINK)
	set_out(g.place)


static func _box(s: Story) -> void:
	var g := s.g
	var l := active()
	if l.is_empty():
		g.bark(Fresh.of(["Eight cases. All closed. It's the only box in this basement with NOTHING in it to worry about.", "I put my name under hers. \"AND N.\" She'd left room."]))
		return
	var names: Array = l.map(func(q: Dictionary) -> String: return q.ask)
	var i := await Workshop.choose(s, names + ["Put the lid back on."])
	if i < 0 or i >= l.size(): return
	await fill(s, l[i])


static func _look(s: Story, id: String) -> void:
	var g := s.g
	var k := id.substr(5, 1)
	var q := of(id.substr(7))
	var new := at(k + "_" + q.id) == 0
	put(k + "_" + q.id)
	Sound.play("clue" if new else "paper")
	g.bark(q[k][5])
	if not new: return
	var both := at("a_" + q.id) > 0 and at("b_" + q.id) > 0
	g.ui.toast(q.ask, q.where if both else "There's one more thing with wool on it. %s." % {"pudding": "In town", "east": "Out on Route 9", "farm": "At the farm", "hill": "Up on WPUD Hill", "ws_cave": "Back in the clubhouse"}[q["b" if k == "a" else "a"][0]], PINK)


## What she wrote, with the gaps in. True if it's closed.
static func fill(s: Story, q: Dictionary) -> bool:
	var g := s.g
	if await g.play(Blank.new({"id": q.id})) < 1.0: return false
	put("done_" + q.id)
	Sound.play("win")
	await Workshop.say(s, q.end)
	G.points += 4
	G.nerve = 1.0
	var n := done()
	if n == FILES.size():
		G.cred += 1
		g.ui.toast("All eight, closed", "Mom's gone to see if the clubhouse is still there.", UI.GREEN)
	elif n == FILES.size() - 1: g.ui.toast("CLOSED (%d of %d)" % [n, FILES.size()], "There's one left. It was at the bottom, folded up small.", UI.GREEN)
	else: g.ui.toast("CLOSED (%d of %d)" % [n, FILES.size()], q.ask, UI.GREEN)
	set_out(g.place)
	G.save()
	return true


## Somebody else comes by, once he's gone out again.
static func tick(_g: Game, _dt: float) -> void:
	if at("next") > 0 and G.place != "ws_cave":
		put("next", 0)
		put("guest", at("guest") + 1)


class Blank extends Workshop.Paper:
	## Her page. The gaps are his.
	const CRAYON := Color("c83a78")
	var q: Dictionary
	var have: Array = []
	var gaps: Array = [] # what's in each
	var n := 0
	var says := ""
	var known: Array = [] # the ones he's sure of
	var spots: Array = []
	var chips: Array = []

	func begin() -> void:
		q = WsBarb.of(o.id)
		have = o.get("words", WsBarb.words(q))
		var was: Array = Extras.box("barb").get("fill_" + q.id, [])
		for i in q.fill.size(): gaps.append(str(was[i]) if i < was.size() else "")
		for w: Array in o.get("set", []): gaps[w[0]] = w[1]
		if WsBarb.at("tries_" + q.id) >= 3: _sure()

	func auto() -> void:
		var all := WsBarb.at("c_" + q.id) > 0
		end(1.0 if all else 0.0)

	func _sure() -> void:
		known.clear()
		for i in gaps.size():
			if gaps[i] == q.fill[i]: known.append(i)

	func turn(way: int) -> void:
		if have.is_empty(): return
		var i := have.find(gaps[n])
		gaps[n] = have[posmod((i if i >= 0 else (-1 if way > 0 else 0)) + way, have.size())]
		_changed()

	func _changed() -> void:
		Sound.play("tick", -6.0)
		known.erase(n)
		says = ""
		Extras.box("barb")["fill_" + q.id] = gaps.duplicate()

	func check() -> void:
		var bad := range(gaps.size()).filter(func(i: int) -> bool: return gaps[i] != q.fill[i]).size()
		if bad == 0:
			Sound.play("good")
			end(1.0)
			return
		Sound.play("bonk", -8.0)
		if "" in gaps:
			says = "There's a gap in it. She'd never have let that go." if have.size() > 6 else "I don't have all the words yet. I'll look for more wool."
			return
		WsBarb.put("tries_" + q.id, WsBarb.at("tries_" + q.id) + 1)
		says = "One of these is wrong. Just one." if bad == 1 else "That's not it. There's more than one thing wrong."
		if Settings.easy or WsBarb.at("tries_" + q.id) >= 3:
			_sure()
			if not known.is_empty(): says += " I'm sure about the green."

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseButton:
			if not e.pressed or e.button_index != MOUSE_BUTTON_LEFT: return
			for i in spots.size():
				if spots[i].grow(6).has_point(mouse_at(e)):
					n = i
					Sound.play("tick", -8.0)
			for c: Array in chips:
				if c[0].grow(3).has_point(mouse_at(e)):
					gaps[n] = c[1]
					_changed()
					if "" in gaps: n = gaps.find("")
			if done_at().has_point(mouse_at(e)): check()
		elif e.is_action_pressed("g_right"): n = posmod(n + 1, gaps.size())
		elif e.is_action_pressed("g_left"): n = posmod(n - 1, gaps.size())
		elif e.is_action_pressed("g_down"): turn(1)
		elif e.is_action_pressed("g_up"): turn(-1)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif Mini.pressed(e): check()
		else: return
		get_viewport().set_input_as_handled()

	func done_at() -> Rect2:
		return Rect2(area.position + Vector2(640, 474), Vector2(200, 40))

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var a := area.position
		sheet(Rect2(a + Vector2(20, -20), Vector2(840, 550)), Color("f6ecc6"))
		for i in 17: draw_line(a + Vector2(34, 26 + i * 30), a + Vector2(846, 26 + i * 30), Color(0.4, 0.6, 0.9, 0.22), 1.0)
		hand(a + Vector2(48, 30), q.ask, fit(Kit.hand, q.ask, 31, 776), CRAYON, 780)
		_drawing(a + Vector2(130, 138))
		hand(a + Vector2(256, 86), q.note, 24, Color("3a5ab0"), 570, 100)
		var i := 0
		for k: String in ["a", "b", "c"]: # what there is to go on
			var got: bool = WsBarb.at(k + "_" + q.id) > 0 or o.has("words")
			hand(a + Vector2(256, 186 + i * 26), "%s  %s" % ["X" if got else "?", (q[k][4] if k != "c" else "Asked " + str(q.who)) if got else ("Something with wool on it" if k != "c" else "Somebody who was there")], 20, Color("4a4a5a") if got else Color("a89c78"), 560)
			i += 1
		# the sentence
		spots.clear()
		spots.resize(gaps.size())
		var x := 50.0
		var y := 294.0
		for part: Variant in q.line:
			if part is String:
				for w: String in _bits(part):
					var wide := Kit.hand.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
					if x + wide > 830 and w.strip_edges() != "":
						x = 50.0
						y += 48.0
						w = w.strip_edges(true, false)
					draw_string(Kit.hand, a + Vector2(x, y), w, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, CRAYON)
					x += Kit.hand.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
			else:
				var j := int(part)
				var wide := maxf(110.0, Kit.hand.get_string_size(gaps[j], HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x + 20)
				if x + wide > 834:
					x = 50.0
					y += 48.0
				var r := Rect2(a + Vector2(x, y - 29), Vector2(wide, 38))
				spots[j] = r
				draw_rect(r, Color("fffbe8") if j != n else Color("ffe6f0"))
				draw_rect(r, Color("2a8a4a") if j in known else CRAYON if j == n else Color("b8a878"), false, 3.0 if j == n or j in known else 1.5)
				middle(Vector2(r.get_center().x, r.position.y + 28), gaps[j], 26, Color("2a6a3a") if j in known else INK)
				x += wide + 2
		# the words he's got
		chips.clear()
		x = 50.0
		y = 414.0
		for w: String in have:
			var wide := Kit.ui.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x + 18
			if x + wide > 834:
				x = 50.0
				y += 34.0
			var r := Rect2(a + Vector2(x, y), Vector2(wide, 28))
			chips.append([r, w])
			draw_rect(r, Color("e8d8a4") if gaps[n] != w else Color("f0a8c4"))
			text(r.position + Vector2(9, 21), w, 19, Color("4a3a2a") if w not in gaps else Color("9a8a68"))
			x += wide + 8
		if says != "":
			var long := Kit.hand.get_string_size(says, HORIZONTAL_ALIGNMENT_LEFT, -1, 23).x > 570 # over two lines
			hand(a + Vector2(50, 474 if long else 504), says, 23, Color("a8443a"), 570)
		draw_rect(done_at(), Color("d8f0d0") if "" not in gaps else Color("e8dcb4"))
		draw_rect(done_at(), Color("2a6a3a") if "" not in gaps else Color("b8a878"), false, 2.0)
		middle(done_at().get_center() + Vector2(0, 8), "CASE CLOSED?", 23, Color("2a6a3a") if "" not in gaps else Color("a89c78"), Kit.hand)
		middle(a + Vector2(440, 562), "left, right: a gap     up, down: a word     %s: CASE CLOSED?     %s: not yet" % [Controls.key("use"), Controls.key("back")], 20, UI.TEXT)

	func _bits(s: String) -> Array:
		var out: Array = []
		var w := ""
		for c in s:
			if c == " " and w.strip_edges() != "":
				out.append(w)
				w = ""
			w += c
		out.append(w)
		return out

	## She drew what she saw.
	func _drawing(c: Vector2) -> void:
		var l := func(pts: Array, col: Color, w := 5.0) -> void:
			var p := PackedVector2Array()
			for i in pts.size(): p.append(c + pts[i] + Vector2(sin(i * 7.0) * 1.6, cos(i * 5.0) * 1.6))
			draw_polyline(p, col, w, true)
		var ring := func(at_: Vector2, r: float, col: Color, w := 5.0) -> void:
			var p := PackedVector2Array()
			for i in 23: p.append(c + at_ + Vector2.from_angle(TAU * i / 21.0) * (r + sin(i * 2.3) * r * 0.05))
			draw_polyline(p, col, w, true)
		var blue := Color("4a7ad8")
		var red := Color("d84a3a")
		var green := Color("4aa84a")
		var brown := Color("8a5a34")
		var black := Color("3a3440")
		var gold := Color("e8a82a")
		l.call([Vector2(-84, 78), Vector2(-30, 74), Vector2(30, 79), Vector2(90, 75)], green, 6.0)
		match q.id:
			"bell":
				l.call([Vector2(-60, 74), Vector2(-60, -40), Vector2(0, -40), Vector2(0, 74)], red)
				ring.call(Vector2(-12, 20), 4, gold, 4.0)
				ring.call(Vector2(20, 0), 9, gold)
				l.call([Vector2(40, 60), Vector2(48, 40), Vector2(82, 40), Vector2(88, 60), Vector2(40, 60)], brown)
				for i in 3: l.call([Vector2(54 + i * 10, 34), Vector2(51 + i * 10, 22), Vector2(57 + i * 10, 12)], black, 3.0)
			"nose":
				for r: Array in [[44, 30.0], [-6, 22.0], [-42, 16.0]]: ring.call(Vector2(0, r[0]), r[1], blue)
				for x: float in [-6, 6]: draw_circle(c + Vector2(x, -47), 2.6, black)
				l.call([Vector2(-8, -35), Vector2(0, -31), Vector2(8, -35)], black, 3.0)
				l.call([Vector2(30, -42), Vector2(44, -54), Vector2(56, -44), Vector2(46, -34), Vector2(46, -26)], red)
				l.call([Vector2(-22, -10), Vector2(-54, -30)], brown)
				l.call([Vector2(22, -10), Vector2(56, 0)], brown)
			"frog":
				ring.call(Vector2(0, 40), 32, green, 7.0)
				for x: float in [-18, 18]:
					ring.call(Vector2(x, 4), 11, green)
					draw_circle(c + Vector2(x, 4), 4, black)
				l.call([Vector2(-16, 44), Vector2(0, 54), Vector2(16, 44)], black, 4.0)
				l.call([Vector2(-60, -60), Vector2(-20, -52), Vector2(20, -60), Vector2(20, -24), Vector2(-20, -16), Vector2(-60, -24), Vector2(-60, -60)], blue)
			"sign":
				l.call([Vector2(-80, -30), Vector2(84, -30), Vector2(84, 10), Vector2(-80, 10), Vector2(-80, -30)], red)
				for i in 5: if i != 1: draw_string(Kit.hand, c + Vector2(-70 + i * 32, 2), "C MET"[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 34, gold)
				ring.call(Vector2(-26, 52), 17, gold, 6.0)
			"tub":
				l.call([Vector2(-76, 0), Vector2(-64, 56), Vector2(60, 56), Vector2(76, 0), Vector2(-76, 0)], blue)
				for i in 3:
					var p := Vector2(-40 + i * 36, -30 - (i % 2) * 18)
					ring.call(p, 5, black, 6.0)
					l.call([p + Vector2(5, 0), p + Vector2(5, -26), p + Vector2(15, -20)], black, 4.0)
				ring.call(Vector2(0, 40), 7, black, 4.0)
			"girl":
				ring.call(Vector2(0, -14), 26, brown)
				l.call([Vector2(-34, -4), Vector2(0, 4), Vector2(34, -4), Vector2(34, 40), Vector2(0, 48), Vector2(-34, 40), Vector2(-34, -4)], red, 6.0)
				l.call([Vector2(0, 4), Vector2(0, 48)], red, 4.0)
				for x: float in [-8, 8]: draw_circle(c + Vector2(x, -18), 3, black)
				l.call([Vector2(-14, 50), Vector2(-14, 74)], black)
				l.call([Vector2(14, 50), Vector2(14, 74)], black)
			"golf":
				l.call([Vector2(-10, 74), Vector2(0, 20), Vector2(36, 0), Vector2(70, 22), Vector2(80, 74)], black, 6.0)
				for p: Vector2 in [Vector2(30, 62), Vector2(48, 64), Vector2(40, 48), Vector2(-46, -20), Vector2(-70, 14)]: ring.call(p, 7, blue, 4.0)
				l.call([Vector2(-84, 40), Vector2(-60, -10), Vector2(-20, -22), Vector2(14, 14)], Color(0.3, 0.3, 0.4, 0.4), 2.0)
			"pop":
				l.call([Vector2(-24, 30), Vector2(-24, -34), Vector2(-12, -56), Vector2(12, -56), Vector2(24, -34), Vector2(24, 30), Vector2(-24, 30)], red, 7.0)
				l.call([Vector2(-10, 22), Vector2(-10, -34)], Color("f0a0b0"), 5.0)
				l.call([Vector2(0, 32), Vector2(0, 68)], brown, 9.0)
				for i in 5: l.call([Vector2.from_angle(-2.6 + i * 0.52) * 66, Vector2.from_angle(-2.6 + i * 0.52) * 82], gold, 4.0)


static func play(w: String) -> Mini:
	match w:
		"wb0": return Blank.new({"id": "bell", "words": FILES[0].a[6] + FILES[0].b[6] + FILES[0].c, "set": [[0, "MRS. HENDERSHOT"]]})
		"wb1": return Blank.new({"id": "tub", "words": FILES[4].a[6] + FILES[4].b[6] + FILES[4].c, "set": [[0, "LOU"], [1, "SQUEEZEBOX"], [2, "OUTSIDE"], [3, "DUCK"], [4, "CLAPPED"]]})
		"wb2": return Blank.new({"id": "golf", "words": FILES[6].a[6] + FILES[6].b[6] + FILES[6].c, "set": [[0, "CARL"], [1, "ON PURPOSE"], [2, "THANK YOU"], [3, "HELLO"]]})
	return null


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("wb_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var brass := Color("d8a840")
	var wood := Color("8a6440")
	m.size = Vector3.ZERO
	if kind == "wb_box":
		m.box(v.call(0, 0.13, 0), v.call(0.5, 0.26, 0.32), Color("d8c8a8")).box(v.call(0.04, 0.29, 0.02), v.call(0.54, 0.07, 0.36), Color("c86a8a")).say(v.call(0, 0.14, 0.165), Vector3.ZERO, "OPEN FILES", 0.07, Color("a83a6a"))
		m.ball(v.call(0.34, 0.09, 0.16), v.call(0.18, 0.18, 0.18), PINK, 8)
		return true
	var tied: Vector3 = v.call(0.0, 0.5, 0.0) # where the wool goes
	match str(o.get("what", "")):
		"bell_a":
			m.cyl(v.call(0, 0.06, 0), 0.16, 0.22, 0.12, Color("b0b8c0"), 0, 0, 14).cyl(v.call(0, 0.12, 0), 0.19, 0.19, 0.02, Color("4a3426"), 0, 0, 12)
			for i in 5: m.bar(v.call(0, 0.12, 0), v.call(cos(i * 1.3) * 0.12, 0.34 + (i % 2) * 0.08, sin(i * 1.3) * 0.12), 0.012, Color("4a8a3a")).ball(v.call(cos(i * 1.3) * 0.12, 0.36 + (i % 2) * 0.08, sin(i * 1.3) * 0.12), v.call(0.11, 0.09, 0.11), Color("d8443a") if i % 2 else Color("4a8a3a"), 6)
			tied = v.call(0.0, 0.1, 0.23)
		"bell_b":
			for i in 5: m.box(v.call(-0.7 + i * 0.35, 0.012, (i % 2) * 0.12), v.call(0.22, 0.02, 0.1), Color("6a5434"))
			m.box(v.call(0.5, 0.22, -0.2), v.call(0.05, 0.44, 0.05), wood)
			tied = v.call(0.5, 0.36, -0.17)
		"nose_a", "sign_b":
			m.box(v.call(0, 0.45, 0), v.call(0.06, 0.9, 0.06), wood).box(v.call(0, 1.05, 0.0), v.call(0.72, 0.54, 0.05), wood).box(v.call(0, 1.05, 0.028), v.call(0.62, 0.44, 0.01), Color("d8dce0") if o.what == "nose_a" else Color("e8dcb8"))
			if o.what == "nose_a":
				m.box(v.call(0, 0.91, 0.036), v.call(0.6, 0.14, 0.006), Color("f8f8fc")).ball(v.call(-0.08, 0.98, 0.04), v.call(0.16, 0.16, 0.02), Color("a8b4c4"), 10).ball(v.call(-0.08, 1.1, 0.04), v.call(0.11, 0.11, 0.02), Color("a8b4c4"), 10)
			else:
				for i in 4: m.box(v.call(-0.2 + i * 0.13, 1.0 + (i % 2) * 0.07, 0.036), v.call(0.11, 0.015, 0.006), Color("5a5a66"))
				m.say(v.call(0, 1.18, 0.036), Vector3.ZERO, "PIE, 10c", 0.07, Color("a83a2a"))
			tied = v.call(0.0, 0.76, 0.05)
		"nose_b", "golf_a":
			m.box(v.call(0, 0.4, 0), v.call(0.08, 0.8, 0.08), wood).at(v.call(0, 0.84, 0.03), v.call(-30, 0, 0)).box(Vector3.ZERO, v.call(0.56, 0.34, 0.03), brass).say(v.call(0, 0, 0.017), Vector3.ZERO, "BUTTERCUP" if o.what == "nose_b" else "31 BALLS", 0.1, Color("4a3410")).at()
			tied = v.call(0.0, 0.58, 0.05)
		"frog_a", "girl_b":
			m.box(v.call(0, 0.4, 0), v.call(0.44, 0.8, 0.36), wood, 1).at(v.call(0, 0.84, 0), v.call(0, 12, 0)).box(Vector3.ZERO, v.call(0.36, 0.06, 0.28), Color("4a8a4a") if o.what == "frog_a" else Color("a84a3a")).box(v.call(0.01, 0, 0.005), v.call(0.35, 0.045, 0.28), Color("f0e8d0")).at()
			if o.what == "frog_a": m.ball(v.call(0, 0.88, 0), v.call(0.12, 0.04, 0.1), Color("8ad06a"), 8)
			else: m.box(v.call(0, 0.875, 0), v.call(0.08, 0.02, 0.12), Color("e8c890"))
			tied = v.call(0.0, 0.66, 0.2)
		"frog_b":
			m.box(v.call(0, 0.42, 0), v.call(0.4, 0.84, 0.3), Color("7a7a74")).ball(v.call(0, 0.94, 0), v.call(0.22, 0.18, 0.2), Color("5ab04a"), 10)
			for x: float in [-0.06, 0.06]: m.ball(v.call(x, 1.03, -0.03), v.call(0.07, 0.07, 0.07), Color("5ab04a"), 8)
			m.box(v.call(0, 0.94, 0.1), v.call(0.05, 0.05, 0.01), brass)
			tied = v.call(0.0, 0.7, 0.17)
		"sign_a":
			m.at(v.call(0, 0.44, 0), v.call(78, 0, 0)).cyl(Vector3.ZERO, 0.42, 0.42, 0.1, Color("ffd070"), 0, 0.27, 20).at().bar(v.call(-0.2, 0, -0.2), v.call(0, 0.5, -0.06), 0.02, wood).bar(v.call(0.2, 0, -0.2), v.call(0, 0.5, -0.06), 0.02, wood)
			tied = v.call(0.0, 0.8, 0.12)
		"tub_a":
			m.box(v.call(0, 0.02, 0), v.call(0.8, 0.04, 0.5), Color("4a4e54"))
			for i in 6: m.box(v.call(-0.3 + i * 0.12, 0.045, 0), v.call(0.05, 0.012, 0.4), Color("101014"))
			tied = v.call(0.36, 0.08, 0.2)
		"tub_b":
			m.box(v.call(0, 0.19, 0), v.call(0.5, 0.36, 0.3), Color("24222a")).box(v.call(0, 0.4, 0), v.call(0.16, 0.05, 0.04), Color("5a4434"))
			for x: float in [-0.23, 0.23]: m.box(v.call(x, 0.34, 0.14), v.call(0.05, 0.08, 0.04), brass)
			m.box(v.call(0, 0.22, 0.155), v.call(0.3, 0.12, 0.01), Color("f0e8d0")).say(v.call(0, 0.22, 0.163), Vector3.ZERO, "LOUIS", 0.08, Color("2a2a3a"))
			tied = v.call(0.0, 0.42, 0.05)
		"girl_a":
			m.box(v.call(0, 0.02, 0), v.call(0.3, 0.04, 0.3), Color("6a665e")).box(v.call(0, 0.3, 0), v.call(0.05, 0.6, 0.05), wood)
			tied = v.call(0.0, 0.52, 0.03)
		"golf_b":
			for i in 11: m.ball(v.call(cos(i * 2.4) * 0.05 * (i % 6), 0.05 + (0.07 if i < 3 else 0.0), sin(i * 2.4) * 0.05 * (i % 6)), v.call(0.09, 0.09, 0.09), Color("f0f0ea"), 7)
			m.box(v.call(0.34, 0.2, 0), v.call(0.04, 0.4, 0.04), wood)
			tied = v.call(0.34, 0.34, 0.03)
		"pop_a":
			m.cyl(v.call(0, 0.14, 0), 0.12, 0.1, 0.28, Color("a8c8d8"), 0, 0, 12)
			for i in 7: m.bar(v.call(cos(i * 0.9) * 0.05, 0.1, sin(i * 0.9) * 0.05), v.call(cos(i * 0.9) * 0.12, 0.44 + (i % 3) * 0.03, sin(i * 0.9) * 0.12), 0.018, Color("d8b078"))
			tied = v.call(0.0, 0.18, 0.12)
		"pop_b":
			m.ball(v.call(0, 0.14, 0), v.call(1.1, 0.3, 0.7), Color("8a8678"), 9).box(v.call(0, 0.27, 0), v.call(0.7, 0.06, 0.44), Color("a8a494"))
			tied = v.call(0.4, 0.3, 0.2)
	for s: float in [-1.0, 1.0]:
		m.ball(tied + v.call(s * 0.07, 0.02, 0.02), v.call(0.12, 0.08, 0.05), PINK, 7).bar(tied, tied + v.call(s * 0.09, -0.13, 0.02), 0.014, PINK)
	m.ball(tied + v.call(0, 0.01, 0.03), v.call(0.05, 0.05, 0.05), PINK.darkened(0.2), 6)
	return true


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the clubhouse: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	Extras.box("barb").clear()
	Extras.box("shop")["part_goggles"] = 1
	if G.finds.is_empty(): G.finds = {"lint": 1}
	for q: Dictionary in FILES: # the words are there to be had, and there's only one place for each
		var l: Array = q.a[6] + q.b[6] + q.c
		for w: String in q.fill:
			if not need.call(l.count(w) == 1, "no word for " + w): return
		if not need.call(q.line.filter(func(e: Variant) -> bool: return not e is String).size() == q.fill.size(), "the gaps in " + q.id): return
	await g.go("ws_cave", "den")
	g.ui.fade(0.0, 0.0)
	if not need.call(g.place.things.has("wb_box"), "no box"): return
	await s.use("wb_box")
	if not need.call(at("box") == 1 and active().size() == 3, "nothing in the box"): return
	var homes := {"Mrs. Hendershot": "pudding", "Gus": "farm", "Sheriff Buckley": "pudding", "Wanda": "pudding", "Lonesome Lou": "hill", "Ms. Quill": "pudding", "Carl": "east", "Mom": "pudding"}
	for q: Dictionary in FILES:
		for k: String in ["b", "a"]:
			await g.go(q[k][0], g.get_place(q[k][0]).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			var id := "wb_t_%s_%s" % [k, q.id]
			if not need.call(g.place.things.has(id), "no " + id): return
			var spot: Vector3 = g.place.things[id].at
			var from := g.place.nearest_free(g.place.spots.values()[0])
			var way := g.place.path(from, spot)
			if not need.call(not way.is_empty() and way[-1].distance_to(spot) < 1.7, "can't walk to " + id): return
			if g._robot.film != "":
				g.norb.position = g.place.nearest_free(spot + Vector3(0.7, 0, 0.9))
				g.place.enter(g.norb.position)
				await g._robot.snap(id)
			await s.use(id)
		if not need.call(wants("@" + q.who) and not wants("@Nobody"), "nobody to ask about " + q.id): return
		if g.place.key != homes[q.who]:
			await g.go(homes[q.who], g.get_place(homes[q.who]).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
		await hello(s, q.who)
		if not need.call(at("done_" + q.id) == 1 and g.busy == 0, "never closed " + q.id): return
		if done() == FILES.size() - 1 and not need.call(active().size() == 1, "the last one isn't out"): return
	if not need.call(medal("wb_closed"), "no medal"): return
	for i in GUESTS.size() + 1:
		await g.go("ws_cave", "den")
		g.ui.fade(0.0, 0.0)
		if not need.call(g.place.folk.has("Mom") and g.place.folk.has(GUESTS[at("guest") % GUESTS.size()][0]), "nobody came"): return
		if g._robot.film != "": await g._robot.snap("guest-%d" % i)
		await s.use("@Mom")
		await g.go("basement", "room")
		g.ui.fade(0.0, 0.0)
		for j in 5: await g.get_tree().process_frame
		if not need.call(at("guest") == i + 1, "the same one again"): return
	await s.use("wb_box")
	print("CLUBHOUSE closed ", done())
