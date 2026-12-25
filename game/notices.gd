class_name Notices
## Four arguments carried on by note, around town and out at the farm. He reads one, goes away, and there's an answer up when he comes back.
## How far each has got is kept in G.looked, as "nt_" and the id.

## id: where it is, what it's called, and [the big letters on it, what he makes of it] one after the other
const LIST := {
	"rake": {"place": "pudding", "at": [39.4, 35.7, 0], "name": "Handmade sign", "c": "f0e8d0", "over": "The rake's gone to a good home. So have they.", "notes": [
		["LOST:\nONE RAKE", "\"Lost: one rake. 24 teeth.\" Twenty four. Somebody COUNTED."],
		["FOUND:\nONE RAKE", "\"Found: one rake. 23 teeth. Can't be yours.\" One TOOTH. That's how close they were."],
		["RE: RAKE", "\"It had 24 on Monday.\" And then, smaller: \"So did you, Harold.\" It's got PERSONAL."],
		["I HAVE\nTHE TOOTH", "\"I've got the 24th tooth. Leave a pie on the wall.\" It's a HOSTAGE situation."],
		["RE: PIE", "\"What kind of pie?\" Never negotiate. That's rule one. ...What kind of pie, though?"],
		["THANK YOU", "\"Rhubarb was fine. The tooth's in your mailbox. You make a good crust, Joan.\""],
		["FREE RAKE", "\"Free: one rake. 24 teeth. We only need the one now.\" ...It was a LOVE story. I was reading it for the RAKE."]]},
	"line": {"place": "pudding", "at": [5.0, 63.4, 0], "name": "Handmade sign", "c": "e8e0c8", "over": "Nobody's over the line. Nobody can remember where it was.", "notes": [
		["BLUE CAR", "\"To the blue car: you're eleven inches over the line.\" Inches. This is somebody who owns a TAPE."],
		["NINE", "\"I measured. It's nine.\" There's a diagram. The diagram's got a SCALE on it."],
		["RE: NINE", "\"Your tape starts at two. The end's snapped off.\" ...Check yours. Check ALL of them. How deep does this GO?"],
		["RE: TAPE", "\"I've had that tape since 1988. I built a DECK with it.\" Oh no."],
		["RE: DECK", "\"I've seen the deck.\" That's it. That's the whole note. That's MURDER."],
		["RE: DECK", "\"Deck came down Sunday. Nobody hurt. Can I borrow your tape?\""],
		["PARK\nANYWHERE", "\"It's up. It's level. There's two chairs on it. Park where you like.\" I've measured the car. It's exactly BETWEEN the lines."]]},
	"eggs": {"place": "farm", "at": [23.4, 39.4, 0], "name": "Egg stand sign", "c": "f0e8d0", "over": "Three dozen eggs, two shirts, and nobody's asked a name.", "notes": [
		["EGGS $2", "\"Eggs, two dollars. Honesty box.\" There's one dollar in it, and a button. A BUTTON. So somebody's walking around half OPEN."],
		["TO THE\nBUTTON", "\"To whoever left the button: that's short.\""],
		["RE:\nBUTTON", "\"It's a very good button.\" It's underlined. They've got NERVE."],
		["RE:\nBUTTON", "\"It is. I've sewn it on. But now it's better than the shirt.\""],
		["RE:\nSHIRT", "There's a shirt in the honesty box. It's been IRONED. There's a note in the pocket. \"Now it matches.\""],
		["IT FITS", "\"It fits. How did you know my SIZE?\" ...That's what I'd like to know. That's what we'd ALL like to know."],
		["NO CHARGE", "\"You hang it on the line on Tuesdays. I drive the bus.\" And there's three dozen eggs, with a bow on top. There's dust in my eye. It's a FARM. It's mostly dust."]]},
	"jigsaw": {"place": "pudding", "at": [63.05, 33.2, 0], "name": "Jigsaw", "c": "", "over": "They've started the thousand.", "notes": [
		["", "A jigsaw. 480 pieces, and a note. \"Please don't help.\" Who'd HELP? ...I've put one in."],
		["", "There's a second note. \"I only did the edges.\" The edges are DONE. All of them. It's the best PART."],
		["", "\"Fine. You do the sky. It's 211 pieces, and they're all the same blue.\" That's COLD."],
		["", "The sky's finished. \"They aren't the same blue.\" ...They AREN'T. I can see it now. I can't STOP seeing it."],
		["", "\"I left you the cow.\" There's a gap. Four pieces. It's cow SHAPED."],
		["", "\"One's missing. Middle of the barn. I've checked the floor twice.\" I've checked it a third time. It wasn't ME."],
		["", "It's finished. There's a note on the barn. \"It was in my coat. I didn't want it to be over.\" And next to it, there's a new box. A THOUSAND pieces."]]},
}


static var away := true # has he been out of the basement since the last tray came down?


static func read(id: String) -> int:
	return int(G.looked.get("nt_" + id, 0))


static func settled() -> int:
	return LIST.keys().filter(func(id: String) -> bool: return read(id) >= (LIST[id].notes as Array).size()).size()


## Whatever's up now. It only changes while he isn't there to see it.
static func furnish(p: Place, me := Vector3(-999, 0, -999)) -> void:
	if p.key == "basement": _tray(p)
	else: away = true
	for id: String in LIST:
		var q: Dictionary = LIST[id]
		if q.place != p.key:
			continue
		var n := mini(read(id), q.notes.size() - 1)
		var key := "nt_" + id
		var at := Vector3(q.at[0], 0, q.at[1])
		if p.things.has(key):
			if int(p.things[key].up) == n or me.distance_to(at) < 25.0:
				continue
			p.remove(key)
		if id == "jigsaw":
			var node := _jigsaw(n)
			node.position = at
			p.add_child(node)
			p.add_thing(key, node, q.name, "", 1.3)
		else:
			p.put("yardsign", at.x, at.z, q.at[2], {"t": q.notes[n][0], "c": q.c, "tc": "3a3226"}, {"id": key, "name": q.name, "free": true, "reach": 1.4})
		p.things[key]["up"] = n


## A tray at the foot of the stairs, with a note on it.
static func _tray(p: Place) -> void:
	var n := mini(read("mom"), OpenLine.MOM.size() - 1)
	var home: bool = G.did("files") and G.hero == "Norb" and G.special == "" and not Game.me.story.now.get("mom_away", false)
	if p.things.has("nt_mom"):
		if home and (int(p.things.nt_mom.up) == n or not away): return
		p.remove("nt_mom")
	if not home: return
	away = false
	var m := Kit.Mesher.new()
	m.box(Vector3(0, 0.03, 0), Vector3(0.44, 0.03, 0.32), Color("a8683a"), 1).cyl(Vector3(-0.1, 0.05, 0.02), 0.085, 0.1, 0.02, Color("e8e4d8"))
	match n % 4:
		0: m.box(Vector3(-0.1, 0.09, 0.02), Vector3(0.1, 0.05, 0.1), Color("d8b070"))
		1: m.bar(Vector3(-0.14, 0.09, 0.0), Vector3(-0.05, 0.09, 0.04), 0.025, Color("c8883a")).bar(Vector3(-0.13, 0.09, 0.05), Vector3(-0.06, 0.09, -0.02), 0.022, Color("d8983a"))
		2: m.ball(Vector3(-0.1, 0.11, 0.02), Vector3(0.045, 0.045, 0.045), Color("c83a3a"))
		_: m.box(Vector3(-0.1, 0.085, 0.02), Vector3(0.12, 0.04, 0.07), Color("8a4a32"))
	m.at(Vector3(0.12, 0.052, 0.01), Vector3(0, -12, 0)).box(Vector3.ZERO, Vector3(0.15, 0.004, 0.2), Color("fff6c8")).at()
	m.size = Vector3(0.44, 0.1, 0.32)
	var node := Kit.show(m.done())
	node.position = Vector3(8.25, 0, 6.6)
	p.add_child(node)
	p.add_thing("nt_mom", node, "Note from Mom", "", 1.0)
	p.things.nt_mom["up"] = n


static func use(s: Story, id: String) -> void:
	var which := id.substr(3)
	if which == "mom":
		var at: int = s.g.place.things[id].up
		await s.g.talk([["Mom", OpenLine.MOM[at]]])
		if read(which) <= at:
			G.looked[id] = at + 1
			G.nerve = minf(1.0, G.nerve + 0.15)
			if at + 1 == OpenLine.MOM.size():
				Sound.play("good")
				s.g.ui.toast("That's the last of them", "He's kept every one. They're in the cabinet, under \"M\".", UI.AMBER)
			G.save()
		return
	var q: Dictionary = LIST[which]
	var n: int = s.g.place.things[id].up
	s.g.bark(q.notes[n][1])
	if read(which) > n:
		return
	G.looked[id] = n + 1
	if n + 1 == q.notes.size():
		Sound.play("good")
		s.g.ui.toast("Matter settled", q.over, UI.AMBER)
	elif n == 0:
		s.g.ui.toast("Somebody's going to answer that", "Come back another time. There'll be another one up.", UI.AMBER)
	G.save()


## On the library table, further along each time.
static func _jigsaw(n: int) -> Node3D:
	var m := Kit.Mesher.new()
	var y := 0.77
	var blue := Color("7ab0d8")
	var card := Color("b8a888")
	m.box(Vector3(0, y, 0), Vector3(0.84, 0.012, 0.6), Color("8a7a5e"))
	for j in 6:
		for i in 9:
			var edge := i in [0, 8] or j in [0, 5]
			var sky := j < 3
			var cow := i in [2, 3] and j == 4
			var gap := i == 6 and j == 3
			var there := (edge and n >= 1) or (sky and n >= 3) or (not sky and not cow and not gap and n >= 4) or (cow and n >= 5) or (gap and n >= 6) or (i + j * 3) % 11 == 0
			if not there: continue
			var c := blue.lightened(((i * 7 + j * 5) % 5) * 0.05) if sky else Color("6a9a4a").lightened(((i * 3 + j) % 4) * 0.05)
			if i in [5, 6, 7] and j in [2, 3]: c = Color("a8443a")
			if cow: c = Color("f0ece0") if i == 2 else Color("3a3430")
			m.box(Vector3(-0.36 + i * 0.09, y + 0.012, -0.225 + j * 0.09), Vector3(0.084, 0.01, 0.084), c)
	if n < 6: # the rest of them, in a heap
		for i in 14 - n * 2: m.box(Vector3(0.5 + (i % 4) * 0.06, y + 0.005, -0.2 + (i / 4) * 0.09), Vector3(0.05, 0.01, 0.05), card.lightened((i % 3) * 0.08))
	else:
		m.box(Vector3(0.66, y + 0.05, 0.0), Vector3(0.36, 0.1, 0.28), Color("3a6a9a")).box(Vector3(0.66, y + 0.102, 0.0), Vector3(0.28, 0.005, 0.2), Color("e8c87a"))
	m.at(Vector3(-0.68, y + 0.004, 0.1), Vector3(0, 14, 0)).box(Vector3.ZERO, Vector3(0.2, 0.006, 0.26), Color("f4f0dc")).at()
	m.size = Vector3(1.6, 0.9, 0.7)
	return Kit.show(m.done())
