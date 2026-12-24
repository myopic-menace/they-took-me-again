class_name NwLib
extends NwShift
## SPOILERS. The night in the library. Two people have been writing to each other in the margins for two years, a book
## at a time, and neither knows who the other is. He's block capitals, she's green ink. It's Gary, from the mall, and
## Big Lorraine, who drives a truck. All the while a floor polisher goes up and down, and it doesn't care for feet.

## the shelf, what's written there, where it sends him
const TRAIL := [
	["ships", [["Norb", "\"THE OLD MAN AND THE SEA (AND THE OTHER MAN)\". It's in pencil. Page four."], ["Norb", "\"I TRIED THE KNOT. IT HELD A VENDING MACHINE. DO YOU EVER READ AT NIGHT. I DO. I GET HUNGRY.\""], ["Norb", "And in green, underneath: \"Oh, honey. Look where the GRAVY is.\""]], "Something to do with gravy."],
	["cook", [["Norb", "\"ONE HUNDRED THINGS TO DO WITH BROTH.\" It's fallen open. It's been open here a LOT."], ["Norb", "\"I HAVE SOUP. I HAVE IT AT TWO, FOUR AND SIX. THERE IS A SKYLIGHT. I LOOK UP. WHAT DO YOU LOOK AT.\""], ["Norb", "Green: \"Same thing as you, I guess. Only mine goes by at sixty.\""]], "They're both looking UP at something."],
	["space", [["Norb", "Somebody's been in MY section."], ["Norb", "\"I've got the whole windshield for it, out past Nebraska. My daddy wanted me on the railroad. I said, what if I want to turn LEFT?\""], ["Norb", "And in pencil: \"HA.\" Just that. \"HA.\" You can see he meant it. It's gone through the page."]], "The railroad. It only goes one way."],
	["trains", [["Norb", "\"GREAT BRITISH PLATFORMS.\" It's never been borrowed. It's had forty CONVERSATIONS in it."], ["Norb", "\"PAGE 11. NO RUNNING ON THE PLATFORM. GOOD. I LIKE THIS BOOK. I CANNOT SLEEP IN THE DAY. CAN YOU.\""], ["Norb", "Green: \"Never could, hon. I've got a book for that. It doesn't work. It's just nice to hold.\""]], "A book for people who can't drop off."],
	["sleep", [["Norb", "\"COUNTING SHEEP: A WORKBOOK.\" They've both had a try. They've got the same number."], ["Norb", "\"Some nights I pull up outside that old mall. There's one light goes round and round in there. I don't know who he is. It helps.\""], ["Norb", "..."], ["Norb", "\"I wrote you something. It doesn't rhyme. Don't laugh.\""]], "It doesn't rhyme. It'll be in with the ones that DO."],
	["poems", [["Norb", "Page one. Green ink. \"Roses are red. I've got eighteen wheels. I'd stop all of them.\""], ["Norb", "And in pencil. He's rubbed it out four times. You can feel it with your thumb."], ["Norb", "\"MA'AM. I DO NOT KNOW WHO YOU ARE. NOBODY HAS BEEN IN MY BUILDING FOR A LONG TIME. BUT NOW WHEN I DO MY ROUNDS I STAND UP STRAIGHT.\""], ["Norb", "\"IN CASE.\""]], ""]]
## And on the nights after: [who's writing, how it starts, where it sends him, [[shelf, what's there, where next], ...], how it ends]
const MORE := [
	["The Soup Feud", [["Norb", "There's a new one in the box. \"BROTH, AND WHY\". Two sets of handwriting. They're not in love, these two. They're FURIOUS."], ["Norb", "\"You don't put a bay leaf in it.\" \"You DO.\" \"See my notes under what's owed.\""]], "What's owed. To the government.",
		[["taxes", [["Norb", "\"FORM 9, AND YOU.\" There's a recipe on the back. \"ONE BAY LEAF. ONE. I've written it where nobody'd ever look.\""], ["Norb", "And under it: \"I looked. It tastes like a HEDGE. Ask anything with a beak.\""]], "Something with a beak."],
		["birds", [["Norb", "\"THE OWL, IN HER OWN WORDS.\" Page six. \"A chicken would WANT a bay leaf.\" \"A chicken wants to go HOME, Barbara.\""], ["Norb", "BARBARA? There's only one Barbara. There's only one woman who fights about LEAVES."], ["Norb", "That's my MOM."]], "\"It's a crime,\" she's put. She's underlined \"crime\"."],
		["crime", [["Norb", "\"FAMOUS POISONINGS.\" She's put a bay leaf in it. An actual LEAF. As a bookmark."], ["Norb", "And the other one's written: \"I've fed this town since 1988, hon. Lie down and think about it.\""]], "She's been told to have a lie down."],
		["sleep", [["Norb", "\"I had a lie down. You're still wrong. Come over Sunday, and I'll SHOW you.\""], ["Norb", "\"What time?\""], ["Norb", "\"Five. Bring the big pan.\""]], ""]],
		[["Norb", "It's Mom, and Wanda from the Greasy Comet. That's not a feud. That's a SUPPER, with footnotes."], ["Norb", "I've had that soup. Both of them. I've told each of them hers was best. I'll take that to my GRAVE."]]],
	["The Treasure Hunt", [["Norb", "It's a book about ropes, and there's a sticky note on it. It's in crayon. \"SECRIT. ONLY FOR SPYS.\""], ["Norb", "\"CLOO 1. IT GOES ON YORE HED.\""], ["Norb", "I'm a spy. I've got a HED."]], "It goes on your head.",
		[["hats", [["Norb", "\"HATS OF THE PLAINS.\" Crayon. \"GOOD. YOU ARE SMART. OR YOU ARE THE HAT MAN. IF YOU ARE THE HAT MAN, HI.\""], ["Norb", "...Hi."], ["Norb", "\"CLOO 2. CHOO CHOO.\""]], "\"CHOO CHOO.\" That's all it says."],
		["trains", [["Norb", "\"CLOO 3. THERE IS NO AIR THERE. MY MOM SAYS THAT IS WHY WE CANT GO.\""], ["Norb", "He's nine. He's nine, and he's thought about the AIR."]], "There's no air there."],
		["space", [["Norb", "\"CLOO 4. ITS WHERE WE LIVE.\" That's DEEP. Is it Earth? It's not Earth. There's no shelf for Earth."], ["Norb", "There's a shelf for where we LIVE, though."]], "\"ITS WHERE WE LIVE.\""],
		["ohio", [["Norb", "It's the big one. It's hollow. He's cut a HOLE in it. He's cut a hole in \"OHIO\"."], ["Norb", "There's a piece of gum in here. And a badge, made of a bottle top. It says \"PARTNER\"."]], ""]],
		[["Norb", "\"IF YOU FOUND THIS YOU ARE A GOOD DETECTIVE. YOU CAN HAVE THE GUM. IT IS A BIT USED.\""], ["Norb", "..."], ["Norb", "I'm not going to chew it. I'm going to have it FRAMED."]]],
	["Mr. Plunkett, Overdue", [["Norb", "This one's got my NAME on it. \"PLUNKETT, N.\" It's a card. It's in Ms. Quill's writing. It's in PEN."], ["Norb", "\"You will open this, because it says not to. You'll then look under 'boats', out of spite.\""], ["Norb", "I would NOT."]], "I'm going to look at the boats. Not because she SAID.",
		[["ships", [["Norb", "\"Good evening. You're humming.\""], ["Norb", "I'm not HUMMING."], ["Norb", "...I've stopped."], ["Norb", "\"Try something that rhymes. It would do you good.\""]], "Something that rhymes."],
		["poems", [["Norb", "\"There was a young man with a hat, / who thought that the library sat / on top of a base. / I've looked. It's a case / of MICE, Mr. Plunkett. That's that.\""], ["Norb", "She wrote me a LIMERICK. She RESEARCHED it."]], "\"P.S. You've missed supper. Again.\""],
		["cook", [["Norb", "\"Page 12 is a sandwich. You can make it with what's in your coat. I've seen what's in your coat.\""], ["Norb", "It's... it's a really good sandwich."], ["Norb", "\"Last one. You tied your first one of these at the corner table. You were seven. You cried. I helped.\""]], "Something I tied, when I was seven."],
		["knots", [["Norb", "It's the book. It's the SAME one. My name's on the card. \"1997. N. PLUNKETT, AGE 7.\" It's the first thing I ever took out."], ["Norb", "There's something tucked in the back. It's a slip. It's stamped \"FINES: NONE\"."]], ""]],
		[["Norb", "\"You're the only person who's read the whole of the science section. I notice who reads. Don't let it go to your hat. Q.\""], ["Norb", "..."], ["Norb", "It's gone to my hat."]]]]
const MISS := {"birds": "\"BIRDS: ARE THEY?\" I've got my own copy. I've got my own ANSWER.", "crime": "Nobody's written in these. They've UNDERLINED things. That's worse.", "taxes": "Nobody's ever been in love in a tax book. I checked. It was quick.", "knots": "That's where the first one lived. I need the NEXT one.", "hats": "I'll be back for you. Not tonight. I'm WORKING.", "ohio": "It's one book. It's very thick. It's mostly the word \"Ohio\"."}

var n := -1 # how far along the notes he is
var polite := 0
var trail: Array = TRAIL
var first := "Somewhere it's always wet, and nobody goes in it."
var more: Array = []


## It hasn't got a face. It's got a light.
static func buffer(g: Game, second := false) -> void:
	var b := g.guard("The Other Buffer" if second else "The Buffer", "Some Kid", [Vector3(30.6, 0, 21.8), Vector3(26.6, 0, 14.8), Vector3(26.6, 0, 8.4), Vector3(17.0, 0, 8.4), Vector3(17.0, 0, 14.8), Vector3(17.0, 0, 21.8)] if second else [Vector3(12.4, 0, 8.4), Vector3(31.0, 0, 8.4), Vector3(31.0, 0, 14.8), Vector3(12.4, 0, 14.8), Vector3(12.4, 0, 21.6), Vector3(30.6, 0, 21.8), Vector3(22.0, 0, 14.8), Vector3(22.0, 0, 3.6)], {"reach": Settings.by(3.6, 4.8), "speed": Settings.by(1.4, 1.9)})
	for c in b.get_children():
		if c is Node3D: c.visible = false
	b.add_child(Kit.prop("nw_buffer", {}))


func began() -> void:
	if not g.place.folk.has("The Buffer"): buffer(g)
	if again:
		more = MORE[Workshop._next("nwtrail", MORE.size())]
		trail = more[3]
		first = more[2]
		if twist == "two": buffer(g, true)
		if twist == "dark": lights(false)
	await say([["Norb", "Returns, back on shelves. No humming. I can do that. I've been told to be quiet in here by an EXPERT."], ["Norb", "And there's a floor polisher going around. It's got one red eye. It's better at this job than me, and it KNOWS it."]] if not again else [["Norb", "Evening, books. Evening, Buffer. There's something in the returns box. There's always SOMETHING."]])


## The torch still works.
func lights(yes: bool) -> void:
	for l: Node3D in g.place.find_children("*", "OmniLight3D", true, false):
		if l.global_position.x > 11.0: l.visible = yes
	if not yes: G.flags["torch_on"] = true


func tidy() -> void:
	lights(true)


func word(id: String) -> String:
	if id == "nw_slot": return "Take the next book" if n < 0 else "Look in the box"
	if id.begins_with("nw_s_"): return "Look along: " + (g.place.things[id].name as String)
	return ""


func next(id: String) -> bool:
	return id == "nw_slot" and n < 0


func used(id: String) -> bool:
	if id == "nw_slot":
		if n >= 0:
			g.bark("I've done that one. \"%s\"" % (first if n == 0 else trail[n - 1][2]))
			return true
		n = 0
		Sound.play("paper")
		if again:
			await say(more[1])
			g.ui.toast(more[0], first, UI.AMBER)
			return true
		await say([["Norb", "\"KNOTS FOR BOYS.\" It's two years overdue. Somebody's written in it. They've written in a LIBRARY book."], ["Norb", "\"THIS KNOT IS WRONG. PAGE 40. I HAVE TIED IT.\" That's in pencil. Block capitals. A man after my own heart."], ["Norb", "And there's green ink underneath. \"Well, aren't you something. I think so too. Come find me where they'd really NEED one. Mind you don't get wet.\""],
			["Norb", "That's not a note. That's a DEAD DROP. There's two agents in this library, and they're using the shelves."]])
		g.ui.toast("Follow the notes", "Where would you really need a knot? The signs are over the shelves.", UI.AMBER)
		return true
	if id.begins_with("nw_s_"):
		var k := id.substr(5)
		if n < 0:
			g.bark("I need to start with what's in the returns box. There's a SYSTEM. She's shown me it. With a pointer.")
			return true
		if k != trail[n][0]:
			var old := trail.slice(0, n).any(func(q: Array) -> bool: return q[0] == k)
			g.bark("I've read that one. It said: \"%s\"" % trail[trail.find_custom(func(q: Array) -> bool: return q[0] == k)][2] if old else MISS.get(k, "Nobody's written in these. I looked. Then I looked at the PICTURES."))
			return true
		var q: Array = trail[n]
		n += 1
		Sound.play("clue")
		await say(q[1])
		hours(n / float(trail.size()))
		if n == trail.size(): await _over()
		else: g.ui.toast("%d of %d" % [n, trail.size()], q[2], UI.AMBER)
		return true
	return false


func nabbed() -> void:
	g.lock()
	slip("I've been POLISHED.")
	Sound.play("vacuum", -8.0)
	polite += 1
	await say([["The Buffer", "BEEP. FEET."], ["Norb", "They're MINE!"], ["The Buffer", "FEET. ON. FLOOR."], ["Norb", "Where else would I KEEP them?"]] if polite == 1 else [["The Buffer", "FEET."], ["Norb", "I'm GOING. I'm so SHINY."]])
	await shown_out(g)
	g.loose()


static func shown_out(g: Game) -> void:
	g.lock()
	await g.ui.fade(1.0, 0.3)
	g.norb.position = g.place.nearest_free(g.place.spots["in"])
	g.place.enter(g.norb.position)
	await g.ui.fade(0.0, 0.4)
	g.loose()


func _over() -> void:
	if again:
		tidy()
		await say(more[4])
		await Nights.finish("lib", slips)
		return
	await say([["Norb", "They're not agents."], ["Norb", "They've never MET. It's two years of this. They don't even know each other's NAMES."], ["Norb", "But I do. I'm a detective. Block capitals. Soup at two, four and six. A skylight. \"No running\"."]])
	await Workshop.quiz(s, ["Sheriff Buckley", "Gary, from the mall", "Me"], [["Norb", "Dale doesn't do block capitals. He does little CIRCLES."], [], ["Norb", "No. I'd remember. I'd have remembered the SOUP."]], 1)
	await say([["Norb", "GARY. He's a man with a flashlight, and forty two empty stores. And she's got green ink, and eighteen wheels, and she calls everybody \"hon\"."]])
	await Workshop.quiz(s, ["Big Lorraine", "Ms. Quill", "My MOM"], [[], ["Norb", "She'd have fined herself."], ["Norb", "She can't drive a truck. She can't drive a CAR. She's got a THEORY about mirrors."]], 0)
	await say([["Norb", "She parks outside the mall to watch his light go around. He stands up straight, in case. And they're both going to do that till they DIE, unless somebody writes something down."], ["Norb", "There's a bit of room, at the bottom."]])
	var i := await choose(["Write: \"THE BENCH OUTSIDE. EIGHT O'CLOCK. BOTH OF YOU.\"", "Stamp it with a date. Tomorrow's."])
	Nights.put("end_lib", i + 1)
	await say([["Norb", "I've done it in crayon. So they'll know it's OFFICIAL."]] if i == 0 else [[null, "stamp"], ["Norb", "There. It's due back tomorrow. They'll both have to come IN."], ["Norb", "That's not meddling. That's FILING."]])
	await Nights.finish("lib", slips)


func mime() -> void:
	if n < 0: await s.use("nw_slot")
	else:
		if n == 2 and polite == 0: await nabbed()
		await s.use("nw_s_" + ("taxes" if trail[n][0] != "taxes" else "hats"))
		await s.use("nw_s_" + (trail[n][0] as String))
