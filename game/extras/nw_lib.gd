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
	["sleep", [["Norb", "\"COUNTING SHEEP: A WORKBOOK.\" They've both had a go. They've got the same number."], ["Norb", "\"Some nights I pull up outside that old mall. There's one light goes round and round in there. I don't know who he is. It helps.\""], ["Norb", "..."], ["Norb", "\"I wrote you something. It doesn't rhyme. Don't laugh.\""]], "It doesn't rhyme. It'll be in with the ones that DO."],
	["poems", [["Norb", "Page one. Green ink. \"Roses are red. I've got eighteen wheels. I'd stop all of them.\""], ["Norb", "And in pencil. He's rubbed it out four times. You can feel it with your thumb."], ["Norb", "\"MA'AM. I DO NOT KNOW WHO YOU ARE. NOBODY HAS BEEN IN MY BUILDING FOR A LONG TIME. BUT NOW WHEN I DO MY ROUNDS I STAND UP STRAIGHT.\""], ["Norb", "\"IN CASE.\""]], ""]]
const MISS := {"birds": "\"BIRDS: ARE THEY?\" I've got my own copy. I've got my own ANSWER.", "crime": "Nobody's written in these. They've UNDERLINED things. That's worse.", "taxes": "Nobody's ever been in love in a tax book. I checked. It was quick.", "knots": "That's where the first one lived. I need the NEXT one.", "hats": "I'll be back for you. Not tonight. I'm WORKING.", "ohio": "It's one book. It's very thick. It's mostly the word \"Ohio\"."}

var n := -1 # how far along the notes he is
var polite := 0


## It hasn't got a face. It's got a light.
static func buffer(g: Game) -> void:
	var b := g.guard("The Buffer", "Some Kid", [Vector3(12.4, 0, 8.4), Vector3(31.0, 0, 8.4), Vector3(31.0, 0, 14.8), Vector3(12.4, 0, 14.8), Vector3(12.4, 0, 21.6), Vector3(30.6, 0, 21.8), Vector3(22.0, 0, 14.8), Vector3(22.0, 0, 3.6)], {"reach": Settings.by(3.6, 4.8), "speed": Settings.by(1.4, 1.9)})
	for c in b.get_children():
		if c is Node3D: c.visible = false
	b.add_child(Kit.prop("nw_buffer", {}))


func began() -> void:
	if not g.place.folk.has("The Buffer"): buffer(g)
	await say([["Norb", "Returns, back on shelves. No humming. I can do that. I've been told to be quiet in here by an EXPERT."], ["Norb", "And there's a floor polisher going round. It's got one red eye. It's better at this job than me, and it KNOWS it."]] if not again else [["Norb", "They've started a new one. They could just TALK. They're on the same BENCH."]])


func word(id: String) -> String:
	if id == "nw_slot": return "Take the next book" if n < 0 else "Look in the box"
	if id.begins_with("nw_s_"): return "Look along: " + (g.place.things[id].name as String)
	return ""


func next(id: String) -> bool:
	return id == "nw_slot" and n < 0


func used(id: String) -> bool:
	if id == "nw_slot":
		if n >= 0:
			g.bark("I've done that one. \"%s\"" % ("Somewhere it's always wet, and nobody goes in it." if n == 0 else TRAIL[n - 1][2]))
			return true
		n = 0
		Sound.play("paper")
		await say([["Norb", "\"KNOTS FOR BOYS.\" It's two years overdue. Somebody's written in it. They've written in a LIBRARY book."], ["Norb", "\"THIS KNOT IS WRONG. PAGE 40. I HAVE TIED IT.\" That's in pencil. Block capitals. A man after my own heart."], ["Norb", "And there's green ink underneath. \"Well, aren't you something. I think so too. Come find me where they'd really NEED one. Mind you don't get wet.\""],
			["Norb", "That's not a note. That's a DEAD DROP. There's two agents in this library, and they're using the shelves."]])
		g.ui.toast("Follow the notes", "Where would you really need a knot? The signs are over the shelves.", UI.AMBER)
		return true
	if id.begins_with("nw_s_"):
		var k := id.substr(5)
		if n < 0:
			g.bark("I need to start with what's in the returns box. There's a SYSTEM. She's shown me it. With a pointer.")
			return true
		if k != TRAIL[n][0]:
			var old := TRAIL.slice(0, n).any(func(q: Array) -> bool: return q[0] == k)
			g.bark("I've read that one. It said: \"%s\"" % TRAIL[TRAIL.find_custom(func(q: Array) -> bool: return q[0] == k)][2] if old else MISS.get(k, "Nobody's written in these. I looked. Then I looked at the PICTURES."))
			return true
		var q: Array = TRAIL[n]
		n += 1
		Sound.play("clue")
		await say(q[1])
		hours(n / float(TRAIL.size()))
		if n == TRAIL.size(): await _over()
		else: g.ui.toast("%d of %d" % [n, TRAIL.size()], q[2], UI.AMBER)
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
		await say([["Norb", "That's the new one. \"SEE YOU AT EIGHT.\" \"You're sitting next to me, hon.\""]])
		await Nights.finish("lib", slips)
		return
	await say([["Norb", "They're not agents."], ["Norb", "They've never MET. It's two years of this. They don't even know each other's NAMES."], ["Norb", "But I do. I'm a detective. Block capitals. Soup at two, four and six. A skylight. \"No running\"."]])
	await Workshop.quiz(s, ["Sheriff Buckley", "Gary, from the mall", "Me"], [["Norb", "Dale doesn't do block capitals. He does little CIRCLES."], [], ["Norb", "No. I'd remember. I'd have remembered the SOUP."]], 1)
	await say([["Norb", "GARY. He's a man with a flashlight, and forty two empty stores. And she's got green ink, and eighteen wheels, and she calls everybody \"hon\"."]])
	await Workshop.quiz(s, ["Big Lorraine", "Ms. Quill", "My MOM"], [[], ["Norb", "She'd have fined herself."], ["Norb", "She can't drive a truck. She can't drive a CAR. She's got a THEORY about mirrors."]], 0)
	await say([["Norb", "She parks outside the mall to watch his light go round. He stands up straight, in case. And they're both going to do that till they DIE, unless somebody writes something down."], ["Norb", "There's a bit of room, at the bottom."]])
	var i := await choose(["Write: \"THE BENCH OUTSIDE. EIGHT O'CLOCK. BOTH OF YOU.\"", "Stamp it with a date. Tomorrow's."])
	Nights.put("end_lib", i + 1)
	await say([["Norb", "I've done it in crayon. So they'll know it's OFFICIAL."]] if i == 0 else [[null, "stamp"], ["Norb", "There. It's due back tomorrow. They'll both have to come IN."], ["Norb", "That's not meddling. That's FILING."]])
	await Nights.finish("lib", slips)


func mime() -> void:
	if n < 0: await s.use("nw_slot")
	else:
		if n == 2 and polite == 0: await nabbed()
		await s.use("nw_s_taxes")
		await s.use("nw_s_" + (TRAIL[n][0] as String))
