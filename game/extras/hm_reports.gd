class_name HmReports
extends RefCounted
## SPOILERS. What there is to do on the Neighborhood Watch, once he's in it. Somebody's left a report at Number 7. There
## are four yellow markers out on Teaspoon Court, and when he's seen what's at all of them he goes back to the log and
## writes down who it was. The last report's about a man in a hat, and after that they have a street party.
##
## Extras.box("homes"): report (how many are closed), open_report, clue_<n>, wrong_report, reported (when the last closed).

const WHO := ["One Peterson", "Sheriff Buckley", "Ms. Quill", "Lady With A Leash", "Miles", "Some Kid", "Some Kid's Mom", "Dewey the parrot", "Duchess", "Regular Steve", "Brad", "ME"]
## clues: what's there (HmReports.look_like), x, z, what he makes of it.
## who: who it could be, and which it was. no: what's wrong with each of the others. end: how it's put right.
const REPORTS := [
	{"title": "THE MATS", "by": "A PETERSON", "report": "All the doormats have gone. Ours, too. Both of them. We've had to wipe our feet on EACH OTHER.",
		"clues": [["mat", 12.6, 17.4, "It's a corner of a mat. It's been chewed off. It's soggy. Whoever did this didn't use their HANDS."], ["dents", 22.0, 41.2, "Small round dents, in the grass. They come in fours. There's nothing in them. There's nothing ABOVE them, either."], ["mats", 14.4, 41.2, "Here they are. All seven. They've been laid out in a ring, and pushed down in the middle. That's not a crime. That's a BED."], ["squeak", 9.0, 37.4, "It squeaks. It's shaped like a mailman. It's been under a mat. It's been put somewhere SAFE."]],
		"who": ["Dewey the parrot", "Miles", "Duchess", "Some Kid"], "right": 2, "no": ["He's got a beak. He'd have taken them one THREAD at a time.", "He's never stopped for long enough to pick anything UP.", "", "He'd have left a clue on purpose. He'd have left a MAP."],
		"end": [["Norb", "It was Duchess. She's made a bed out of everybody."], ["Norb", "She's got a bed with a CANOPY. But it only smells like one person. This one's got the whole street in it."], ["Norb", "I've put the mats back. I've left her mine."]], "found": "She only wanted everybody in one place."},
	{"title": "THE YELLOW MAILBOX", "by": "Q.", "report": "Number 5's mailbox has been painted yellow in the night. It is an improvement. It is nevertheless a CRIME.",
		"clues": [["paint", 27.0, 37.4, "Yellow. It's still tacky. There's a palm print, and it's smeared sideways. He didn't stop to DO this. He did it going PAST."], ["drips", 38.6, 38.4, "Drips. There's one every four feet. All the way around the street. That's not walking. That's a really steady PACE."], ["drips", 53.0, 38.6, "They come around again. There's a second lot on top. He went around and gave it another COAT."], ["band", 6.4, 30.0, "It's a sweatband. It's got a paintbrush through it. So he had both hands free. For WAVING."]],
		"who": ["Some Kid", "Miles", "Ms. Quill", "One Peterson"], "right": 1, "no": ["He'd have done a face on it.", "", "She reported it. And she'd have filed it under \"Y\".", "Then there'd be TWO yellow mailboxes."],
		"end": [["Norb", "It's Miles. He's painted his OWN mailbox."], ["Norb", "He told me. \"I still go out for a run. And I get this feeling, about halfway. So I made it so I could see it from the CORNER.\""], ["Norb", "It's not vandalism. It's a lighthouse."]], "found": "He can see it from the corner."},
	{"title": "THE THREE O'CLOCK KNOCK", "by": "THE LADY AT 4", "report": "Somebody's knocking, hon. Every door. Three in the morning. You open it, and there's nobody. She barked. I didn't hear it, but she BARKED.",
		"clues": [["feet", 28.6, 17.6, "Bare feet. Big ones. They come out of Number 2, and they go all the way along. They don't hurry. They stop at every GATE."], ["star", 44.0, 18.4, "It's a tin star. It's made of kitchen foil. You'd only make that if you couldn't find the real one in the DARK."], ["pad", 44.8, 36.8, "It's a notebook. \"3:02. ALL WELL. 3:04. ALL WELL.\" Then it goes off the edge of the page. He's written it with his eyes SHUT."], ["pillow", 25.6, 21.4, "It's a pillow. It's still got the price on. It's brand new. Somebody's been walking about with it under his arm."]],
		"who": ["Sheriff Buckley", "Regular Steve", "Some Kid", "Miles"], "right": 0, "no": ["", "He'd have knocked with his FOREHEAD. He thinks that's how.", "He's got a bedtime. And he's a size three.", "He's a RUNNER. These feet aren't in any rush."],
		"end": [["Norb", "It's Dale. He's asleep. He's doing his ROUNDS in his sleep."], ["Norb", "He's not in the cell any more. He's trying out the big bed. And he gets up at three, and he goes and checks on everybody, and he doesn't KNOW."], ["Norb", "We've had a meeting. We're going to leave the lights on for him. And nobody's going to say."]], "found": "He's checking we're all right."},
	{"title": "WRITING ON THE GRASS", "by": "DALE", "report": "Somebody's been mowing the grass at the back of the street at night. Not all of it. Bits of it. I walked around it twice. It might be a WORD.",
		"clues": [["mown", 32.0, 41.4, "It's been cut. It's all cut to EXACTLY the same height. I got down and looked. Nobody's that careful unless somebody's going to MARK it."], ["mown", 43.0, 41.4, "It's a letter. It's thirty feet across. You can't read it from here. You could read it from a ROOF. You could read it from higher than a roof."], ["pile", 52.0, 41.4, "It's the clippings. He's sorted them. By LENGTH."], ["lamp", 24.0, 41.4, "It's a lamp. It's not plugged into anything. It's just been put here, for COMPANY."]],
		"who": ["One Peterson", "NOBODY", "Brad", "Regular Steve"], "right": 3, "no": ["It's one word. They'd have written it out twice.", "There's always a somebody. That's rule ONE.", "He'd have written \"BRAD\".", ""],
		"end": [["Norb", "It says \"HELLO MOTHER\". It's Steve."], ["Norb", "He said, \"IT IS A THING THAT MEN DO, ON LAWNS.\" I said yes. I said it IS."], ["Norb", "He asked if I thought she'd see it. I said if she's anything like mine, she's already SEEN it."]], "found": "It says HELLO MOTHER."},
	{"title": "THE VACUUM THAT WON'T STOP", "by": "THE KID'S MOM", "report": "I can hear my vacuum. At four in the morning. I'm in BED. It's downstairs, unplugged, with a chair on it. I can still HEAR it.",
		"clues": [["vac", 41.0, 37.2, "Here it is. She's put it out on the grass, and she's cut the PLUG off. It's stone cold. It didn't do it."], ["seeds", 41.6, 21.6, "Seed shells. There's a neat pile, on the fence. Somebody sat up here. Somebody had a SNACK, and did a bit of vacuuming."], ["feather", 45.6, 21.0, "It's green. It's a feather, or it's a very small tie."], ["note", 47.4, 17.6, "It's a librarian's notice. \"IF YOU MUST MAKE A NOISE, MAKE SOMEBODY ELSE'S.\" So somebody TOLD him to."]],
		"who": ["Dewey the parrot", "Some Kid", "Duchess", "Ms. Quill"], "right": 0, "no": ["", "He's scared of it. He's got it on the board. It's got its own STRING.", "She doesn't do noises. She doesn't do ANYTHING you can point at.", "On a Thursday? She only does noise on a WEDNESDAY."],
		"end": [["Norb", "It's Dewey. He does the vacuum. He does it PERFECTLY. He even does the bit where it eats a sock."], ["Norb", "He's not allowed to shout in there. So he goes out on the fence and does somebody else's noise, just for the feeling."], ["Norb", "I got him to do a tap dripping instead. ...Now EVERYBODY'S up."]], "found": "He does the bit with the sock."},
	{"title": "THE CASSEROLES", "by": "DALE", "report": "There's a hot dish on my step. There's one on everybody's step. No note. I've eaten it. I'm reporting it because I want to know who to THANK.",
		"clues": [["dish", 29.6, 17.2, "It's an empty dish. He's licked it. There's a bit of tape on the bottom. The name's been picked off, with a THUMBNAIL."], ["dish", 57.6, 17.4, "There's one at Number 7. So it's somebody who knows it isn't empty. It's burnt down one side. She was watching something ELSE."], ["mat", 27.8, 37.4, "The mat's been vacuumed. She left a dish, and she couldn't HELP herself."], ["card", 13.0, 37.6, "It's a card. It fell off. \"SORRY ABOUT THE YELLING. IT'S A BIG CARPET, AND I'M ON MY OWN.\""]],
		"who": ["My mom", "Lady With A Leash", "Some Kid's Mom", "Ms. Quill"], "right": 2, "no": ["Mine would've stayed to watch us EAT it.", "She'd have made one extra. For somebody nobody could see.", "", "There's no due date on it."],
		"end": [["Norb", "It's Some Kid's mom. She thinks everybody's mad at her."], ["Norb", "Nobody's cross. I had a look in the log. There's a whole page. \"SAT. SHE'S DOING HER BEST.\" It's in six people's handwriting."], ["Norb", "I've put it through her door. ...I took my SHOES off first."]], "found": "Nobody was ever cross."},
	{"title": "SOMEBODY'S WATCHING THE WATCH", "by": "Q.", "report": "On Wednesday I sat in the chair, and looked out of the window. Something flashed. Twice. We are being OBSERVED. I waved. I felt foolish. It waved back.",
		"clues": [["string", 57.0, 22.0, "String. It's tied to the fence at Number 7, and it goes all the way over there. There's a spoon on it. I KNOW that system."], ["crayon", 52.4, 22.0, "\"9:05. THE LIBARY LADY IS IN THE CHAIR. 9:10. STILL IN IT. SHE IS GOOD AT IT.\" It's in crayon. It's very THOROUGH."], ["box", 53.4, 26.6, "It's a box to stand on. It's four feet from the fence. So he's about four feet tall. Or he's a tall man with a PROBLEM."], ["torch", 45.8, 35.0, "It's a flashlight. It's got a sticker on it. \"TWO FLASHES MEANS I SEE YOU TOO.\""]],
		"who": ["Brad", "Some Kid", "Miles", "Regular Steve"], "right": 1, "no": ["Brad thinks it's all fake. He'd have watched it with his back turned.", "", "He can't sit. He's only just learned to STAND.", "He doesn't flash. He GLOWS. ...He's got a lot of lamps."],
		"end": [["Norb", "It's the kid. He's been watching the watchers. For MONTHS."], ["Norb", "He's never missed one. He's nine. He's got a better log than WE have. He's got a COLUMN for the weather."], ["Norb", "I took it to the others. There was a vote. He's on the schedule. Seven till half past eight, and then it's BED."]], "found": "He's on the schedule, till half past eight."},
	{"title": "THE MAN IN THE HAT", "by": "EVERYBODY", "report": "There's a man. He goes up and down our street. He looks at the ground. He looks at the grass. He picks things up, and he talks to them. We don't want him arrested. We only want to know if he's all RIGHT.",
		"clues": [["crumb", 21.0, 18.6, "It's a crumb. It's golden. It's been dropped by somebody who came back and looked for it."], ["feet", 35.4, 38.4, "Sandals. With SOCKS. You can see the weave. Who'd wear... it's a very practical shoe."], ["hatprint", 33.0, 41.4, "Somebody's lain down here, and looked at the grass. There's a dent from the hat. It's a TRILBY. I'd know that brim anywhere."], ["mirror", 57.6, 21.8, "It's a mirror. Somebody's propped it on the fence. There's a marker on it. It's marker number four."]],
		"who": ["Brad", "A Kyle", "Regular Steve", "ME"], "right": 3, "no": ["He doesn't PICK THINGS UP. He's got a \"guy\".", "That's a trilby. They'd rather DIE.", "He'd have looked at the grass with his mouth open.", ""],
		"end": [["Norb", "..."], ["Norb", "It's me."], ["Norb", "I'm the man in the hat. They've had me investigate MYSELF. I found me in four CLUES."], ["Norb", "There's something under the report. It's in everybody's writing. \"IS HE ALL RIGHT? YES / NO.\""], ["Norb", "..."], ["Norb", "I've ticked it. In pen."], ["Norb", "...Why's everybody standing in the ROAD?"]], "found": "He's all right."}]


static func at(k: String) -> int:
	return Homes.at(k)


static func current() -> Dictionary:
	return REPORTS[at("report")] if at("report") < REPORTS.size() else {}


## There's a new one waiting at Number 7.
static func due() -> bool:
	return at("done_sev") > 0 and at("open_report") == 0 and at("report") < REPORTS.size() and (at("report") == 0 or G.seconds - float(Extras.box("homes").get("reported", 0.0)) > 150.0)


static func clues() -> int:
	return range(4).filter(func(i: int) -> bool: return at("clue_%d" % i) > 0).size()


static func set_out(p: Place) -> void:
	for i in 4:
		if p.things.has("hm_r_%d" % i): p.remove("hm_r_%d" % i)
	if at("open_report") > 0:
		var c := current()
		for i in 4: p.put("hm_marker", c.clues[i][1], c.clues[i][2], 0, {"n": i + 1, "k": c.clues[i][0]}, {"id": "hm_r_%d" % i, "name": "Marker %d" % (i + 1), "reach": 1.6, "free": true})
	if at("report") == REPORTS.size(): _party(p)


## All eight are closed. Nobody's gone in since.
static func _party(p: Place) -> void:
	if not p.things.has("hm_party"):
		for i in 3: p.put("hm_lights", 27.0 + i * 8.0, 18.5, 0, {}, {"free": true})
		p.put("hm_spread", 35.0, 18.4, 0, {}, {"id": "hm_party", "name": "The street party", "reach": 2.0})
	for q: Array in [["Sheriff Buckley", 31.4, 17.6, 60], ["Ms. Quill", 33.2, 20.0, 160], ["Regular Steve", 38.8, 20.2, 220], ["Some Kid's Mom", 37.4, 17.0, 300]]: p.person(q[0], q[1], q[2], q[3])


static func looked(s: Story, id: String) -> void:
	var i := int(id.right(1))
	var c := current()
	var q: Array = c.clues[i]
	var new := at("clue_%d" % i) == 0
	Homes.put("clue_%d" % i)
	Sound.play("clue" if new else "paper")
	s.g.bark(q[3])
	if new: s.g.ui.toast("Marker %d (%d of 4)" % [i + 1, clues()], "That's all four. Back to the log at Number 7, to write down WHO." if clues() == 4 else "There's more of them. They're yellow.", UI.AMBER)


## At the log. True if there was something in it.
static func log_book(s: Story) -> bool:
	var g := s.g
	if due():
		Homes.put("open_report")
		Homes.put("wrong_report", 0)
		for i in 4: Homes.put("clue_%d" % i, 0)
		await g.play(Sheet.new({"page": true}))
		await Homes.say(s, [["Norb", ["It's a REPORT. It's got my name at the top. \"FOR NORBERT.\" It's my first official ANYTHING.", "Another one. They asked for me. They asked for me by NAME.", "They've put markers out. With NUMBERS. They've done it properly. I taught them that.", "There's one in here from Dale. The LAW'S come to ME.", "A new one. It's urgent. It's underlined.", "This one's got gravy on it.", "It's from Ms. Quill. She's put \"at your convenience\". I haven't GOT any convenience.", "This one's been signed by the whole street."][at("report")]]])
		set_out(g.place)
		return true
	if at("open_report") == 0: return false
	if clues() < 4:
		await g.play(Sheet.new({"page": true}))
		g.bark("There's four markers out there. I've seen %s. You can't name a man on %s." % [["none", "one", "two", "three"][clues()], ["nothing", "one", "two", "three"][clues()]])
		return true
	await _name(s)
	return true


static func _name(s: Story) -> void:
	var g := s.g
	var c := current()
	await g.play(Sheet.new({"page": true}))
	await Homes.say(s, [["Norb", "Four clues. One street. It was..."]])
	while true:
		s.right = c.right
		g.lock()
		var i := await g.ask(c.who)
		g.hush()
		g.loose()
		s.right = -1
		if i == c.right: break
		Homes.put("wrong_report", at("wrong_report") + 1)
		await Homes.say(s, [["Norb", c.no[i]], ["Norb", "I'll rub that out."]])
	Sound.play("win")
	await Homes.say(s, c.end)
	var first := at("wrong_report") == 0
	if first: Homes.put("clean", at("clean") + 1)
	Homes.put("open_report", 0)
	Homes.put("report", at("report") + 1)
	Extras.box("homes")["reported"] = G.seconds
	G.points += 4 if first else 2
	G.nerve = 1.0
	g.ui.toast("CLOSED: " + (c.title as String), "%s%s (%d of %d)" % [c.found, " First guess." if first else "", at("report"), REPORTS.size()], UI.GREEN)
	set_out(g.place)
	G.save()


static func party(s: Story) -> void:
	await Homes.say(s, [[["Norb", "Potato salad. Seven kinds. One of them's just potatoes, and a note that says \"SORRY\"."], ["Norb", "I've lived around the corner from these people for thirty years. I'd only ever seen them through BINOCULARS."]], [["Norb", "There's a dish at the end with nothing in it. It's got a fork by it. It's going DOWN."]], [["Sheriff Buckley", "Quiet night."], ["Norb", "It's too quiet."], ["Sheriff Buckley", "It's just the right amount, Norbert."]], [["Ms. Quill", "They've asked me to play."], ["Norb", "Will you?"], ["Ms. Quill", "Softly."], [null, "boom"], ["Ms. Quill", "That WAS softly."]]][Workshop._next("hmparty", 4)])


class Sheet extends Workshop.Paper:
	## The report, and whatever he's found so far.
	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if Mini.pressed(e) or e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"):
			get_viewport().set_input_as_handled()
			end(1.0)

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var c := HmReports.current()
		var r := Rect2(area.position + Vector2(70, -10), Vector2(740, 540))
		draw_rect(r.grow(14), Color("2a3a30"))
		sheet(r)
		for i in 15: draw_line(r.position + Vector2(20, 84 + i * 30), r.position + Vector2(720, 84 + i * 30), Color(0.4, 0.55, 0.8, 0.22), 1.0)
		hand(r.position + Vector2(30, 50), "REPORT %d. %s" % [HmReports.at("report") + 1, c.title], fit(Kit.hand, "REPORT 9. " + c.title, 30, 690), Color("8a2a2a"))
		hand(r.position + Vector2(30, 92), c.report, 21, INK, 690, 116)
		hand(r.position + Vector2(480, 222), c.by, 21, Color("6a3a7a"), 240)
		for i in 4:
			var y := 256.0 + i * 70.0
			var got := HmReports.at("clue_%d" % i) > 0
			draw_rect(Rect2(r.position + Vector2(30, y - 22), Vector2(30, 30)), Color("e8c040"))
			middle(r.position + Vector2(45, y + 2), str(i + 1), 22, Color("2a2020"), Kit.bold)
			hand(r.position + Vector2(76, y - 4), c.clues[i][3] if got else "(I haven't looked yet)", 19, Color("4a4a5a") if got else Color("6e6654"), 640, 60)
		middle(Vector2(area.get_center().x, r.end.y + 40), "%s: put it back" % Controls.key("use"), 21, UI.DIM)
