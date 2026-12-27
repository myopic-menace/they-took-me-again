class_name MomShelf
extends RefCounted
## The shelf in the front room. Whatever he brings home from a side mission goes through the wash in his coat, and Mom puts it out, with a card.
## One thing for each, in THINGS: what it is, what her card says, and what he says to that. The last card's blank, and it's his to write.
##
## Extras.box("momshelf"): met (he's found the shelf), seen (ids he's looked at), mine (which card he wrote, 1 to 3).

const ID := "ms_shelf"
const AT := [8.22, 32.85]
const THINGS := {
	"sd_duke": ["A Library Card", "It's his. It's got twelve dukes on it. I didn't say a word. I only asked if I could have it next.", "It's a WAITING list, Mother."],
	"sd_toaster": ["A Toaster Tag", "It came on the toaster he brought me. \"NERVOUS. DON'T HOVER.\" So I don't. It does beautiful toast.", "We've got two toasters now. They're not speaking."],
	"sd_gutter": ["A Bowling Pin", "One of the ten that went down on a Wednesday. I've never missed on purpose in my life, but I do understand it.", "She wins every week. She's never once said sorry."],
	"sd_owls": ["A Paper Bag", "It says \"FROM NOBODY\", in the baker's writing. He's kept every one of them. I found the folder.", "She denied it. She had icing on her sleeve."],
	"sd_pair": ["A Bit Of Red Rope", "He came home with grass in his hat. He'd lost to a coat. I said, \"Was it a nice coat?\"", "It was FOUR DOLLARS."],
	"sd_nightlog": ["A Second Pencil", "He sat up on her step till three. He'd written down a moth, and a man in a hat.", "I never found out who he was."],
	"sd_tomorrow": ["A Front Page, By Hand", "He's put two M's in it. I've had it framed. She sent him a letter about the M's, and he's framed that.", "It came true."],
	"sd_bells": ["A Doorbell Button", "He was picking leaves off his hat all evening. I asked who he'd been with. He said, \"Nobody.\"", "It's a term."],
	"sd_last": ["A Piece Of String", "There's one cookie left in the jar. It's been there since he told me about this. We both know it's there.", "It's hers. ...She says it's mine."],
	"sd_manager": ["A Ballpoint Pen", "Kenny at the store has a very nice mustache now. I told him so the first week. He must have thought I meant his tie.", "She knew?"],
	"sd_late": ["An Envelope", "It's empty. It says \"To Be Opened Standing Still\". He came home and ate two suppers.", "I ran a LONG way with that."],
	"sd_curb": ["A Strip Of Tape", "\"DO NOT.\" I've put it up here, so I'll see it. The box is by the stairs again. The trash man sent a bookmark.", "He's on year five. Don't tell him anything."],
	"sd_steps": ["A Pencil", "Tooth marks. They aren't his. I checked it against the other pencils.", "Then whose ARE they?"],
	"sd_left": ["One Clog", "It came to us by mistake, in a tiny car. I called everybody. Nobody's owned up to it.", "Somebody out there's got the right one."],
	"sd_dish": ["A Serving Spoon", "The dish went right back out. I kept the spoon, so they'd have to come and ask.", "She's running an operation."],
	"sd_radio": ["A Nine Volt Battery", "It was still going when I took it out of the wash. It was humming.", "I do NOT hum."],
	"sd_ducks": ["A Leg Ring", "Norbert's a duck now. It's every spring. I've put his scarf out.", "One, large. It's on the record."],
	"sd_echo": ["A Color Card", "\"Fog, Repeated.\" He came home hoarse. He wouldn't tell me what he'd been agreeing with.", "It was for work."],
	"sd_hydrants": ["A Paintbrush", "He told me the Department did it. He had paint on his ear.", "That could've been ANY department's paint."],
	"sd_knock": ["A Bit Of Pipe", "Two knocks means good night. I thought he knew.", "And the OTHER two?"],
	"sd_ticket": ["A Parking Ticket", "\"Vehicle: large.\" He isn't large. It's the coat.", "Thank you, Mother."],
	"sd_ladles": ["A Stub Of Chalk", "He told me twice that he didn't see anybody. So they must've been nice.", "I didn't see anybody."],
	"sd_spare": ["A Grape", "This is the old one. He asked me to keep it, so he can compare.", "It's the CONTROL grape."],
	"sd_rungs": ["A Rung", "It came off a ladder that wasn't using it. He's been up on the library, and he didn't think I'd mind.", "I had a hand on it the whole TIME, Mom."],
	"sd_fork": ["A Gray Wool Thread", "He's wearing socks over his sandals now. He says it's professional.", "It IS professional. You didn't hear me come in."],
	"sd_paper": ["A Wet Paint Sign", "That coat's been through the wash three times. You can still read it.", "Tew Tniap. He got AWAY with it."],
	"sd_lodge": ["An Onion", "He asked me not to cook this one. He asked me very seriously.", "It goes in first. That's all I can say."],
	"sd_sender": ["A Canceled Stamp", "He says it's been proved that he isn't him. I told him to eat something.", "I had to be sure."],
	"sd_stand": ["A Paper Cup", "He had four of these. He says it's supposed to taste like that.", "It's the taste of a permit."],
	"sd_boat": ["One Sock, Damp", "This isn't ours. I'm sure somebody will be back for it.", "WHO'LL be back for it?"],
	"sd_four": ["A Kicking Tee", "Seven to sixty-one. He came home like they'd won.", "It was the best seven I've ever seen."],
	"sd_slips": ["An Inspection Slip", "\"LEAN: FINE. WOBBLE: FINE. ATTITUDE:\" They'd left it blank, so I filled it in.", "What did you put?"],
	"sd_acre": ["A Cocktail Umbrella", "He came home with a tan on one side. He says he was standing in for somebody.", "I was standing in for me."],
	"sd_awake": ["A Rubber Band", "It was in his cuff. It goes twang. I've only done it the once, and somebody on Syrup Street did it back.", "It's STARTING again."],
	"sd_misprint": ["A Letter T", "I told him it's backward. He says it isn't, it's US.", "They didn't need it. It was in the way."],
	"sd_key": ["A Wet Penny", "The town clock's right now. It turns out I've been late since 1981.", "You weren't late. You were EARLY for the next one."],
	"sd_whoever": ["A Pressed Flower", "I asked him who it was for. He said, \"Whoever.\" So I'm having it.", "...That's how it works."],
	"sd_hour": ["A Detention Slip", "Let out of seventh grade at last. I told everybody at bingo.", "Twenty two years. With good behavior."],
	"sd_dog": ["A Visitor's Badge", "It says Colonel. He signed for a dog, with his full name.", "It was a FORMAL visit."],
	"sd_stood": ["A Tiny Yellow Umbrella", "I've got four hundred pictures of Norbert. He's blinking in every one.", "I wasn't blinking. I was being careful."],
	"sd_career": ["A Permission Slip", "He needed a parent or guardian. I'd signed it before he finished asking.", "She should've READ it. It could've been anything."],
	"sd_inch": ["The Good Yardstick", "This one's for best. The one for pants is in my sewing box, and it stays there.", "It's perfect. It's exactly as long as it is."],
	"sd_sample": ["A Fan Letter", "He asked me if I'd ever met a John Sample. I said, \"Eat your peas, hon.\"", "He's the only one who ever wrote. He knew it was cold."],
	"sd_noon": ["A Garden Spoon", "I've still got the note Miss Mott sent home. \"He was very good. He leaned.\"", "You knew? You've known since 1992?"],
	"sd_mine": ["A Lump Of Coal", "I tried to light it. It's the sports section.", "It's the finest fake coal I've ever seen. They used glue."],
	"sd_draw": ["Ticket Number 212", "He gave this back to the man who won it, and the man gave it to him.", "Nobody wants to be holding it. It's got a CANOE on it."],
	"sd_eyes": ["A Thermos Cup", "It's Morris's. He says Norbert was never there, and that he left it behind.", "I wasn't. I did."],
	"sd_desk": ["The Front Page", "I told that paper nine times how it's spelled.", "She did. They've kept the messages."],
	"sd_limit": ["A Long Spoon", "There were two of them. I put the other one in my purse. I don't know who that woman was.", "It's stealing. ...Which one's mine?"],
	"sd_him": ["A Folded Note", "I've never seen this before in my life.", "She's never seen it before in her life. ...She underlined it."],
	"sd_tour": ["A Camera Strap", "People pay to look at our street now. I've been doing it for free.", "Third stop. They slow down for it."],
	"sd_apron": ["A Big Price Tag", "\"OATMEAL.\" I can read it from the stairs. I've asked him for one that says \"NORBERT\".", "I'm not for SALE, Mother."],
	"sd_sign": ["A Rubber Stamp", "\"RECEIVED.\" He's stamped the toaster, and he's stamped me.", "You were. In person. I've got it in writing now."],
	"sd_swarm": ["A Honey Stick", "He says there was a queen, and everybody just went where she went. Then he did the dishes.", "I was passing the sink."],
	"sd_guard": ["A Whistle", "I blew it once, to see. He was up those stairs in four seconds.", "Five. I stopped to salute."],
	"sd_hole": ["A Small Cone", "He came home clean, from down a hole. I've never been so proud.", "I was SUPERVISING."],
	"sd_guest": ["A Place Card", "It says Mr. Pembroke. He tells me they've met.", "He's been called away."],
	"sd_ward": ["A Hospital Spoon", "He had something the matter with his knee, till I told him we had pudding here.", "It's cleared up. Mostly."],
	"sd_shovel": ["A Pie Box, Flat", "It was in his coat, and it was soaking wet. He says it's part of a wall.", "It's load bearing."],
	"sd_likeness": ["A Carrot", "I went to put it in the stew, and he said it was somebody's nose.", "It's EVIDENCE of a nose."],
	"sd_nine14": ["A Fuse", "He told the power company it was my popcorn. I've had a very nice letter.", "I told them it WASN'T your popcorn."],
	"sd_cord": ["A Night Light Bulb", "This is the spare one. Snails go through them.", "It was an emergency."],
	"sd_lent": ["A Leaf", "They each gave him one, to give to the other. They're the same leaf.", "I kept them separate."],
}
const MINE := ["MOTHER. Found upstairs. Do not move her. She's dusting.", "MOTHER. Genuine. There's only one.", "THE CURATOR. She knew what all of it was. She never said."]
const ASK := ["\"Found upstairs\"", "\"There's only ONE\"", "\"The Curator\""]

## What the two of them have to say about it: how many there are on it by then, and the words. Each once.
const TALK := [
	[1, [["Norb", "You went through my pockets."], ["Mom", "I go through everybody's pockets, hon. It's only you."]]],
	[5, [["Mom", "I dust that shelf every morning."], ["Norb", "You'll smudge the prints."], ["Mom", "They're all yours, sweetie."]]],
	[10, [["Mom", "Barb came by to see it."], ["Norb", "It's CLASSIFIED, Mother."], ["Mom", "She stayed two hours. She'd like to know what the onion's for."], ["Norb", "...So would everybody."]]],
	[16, [["Norb", "Why's there a SOCK on it?"], ["Mom", "I thought that was yours."], ["Norb", "I thought it was yours."], ["Mom", "..."], ["Mom", "Well, it's dry now."]]],
	[99, [["Mom", "I read my card."], ["Norb", "It's only for the record."], ["Mom", "I know, hon. I've had it laminated."]]]]


static func box() -> Dictionary: return Extras.box("momshelf")
static func mine() -> int: return int(box().get("mine", 0))
static func have() -> Array: return Sides._sorted().map(func(f: GDScript) -> String: return f.SIDE.id).filter(func(id: String) -> bool: return Sides.at(id) == Sides.DONE and THINGS.has(id))
static func seen(id: String) -> bool: return id in box().get("seen", [])
static func fresh() -> int: return have().filter(func(id: String) -> bool: return not seen(id)).size()
static func full() -> bool: return have().size() >= THINGS.size()


static func people(p: Place) -> void:
	if p.key != "pudding" or have().is_empty(): return
	if p.things.has(ID): p.remove(ID)
	p.put("ms_shelf", AT[0], AT[1], 90, {"has": have(), "mine": mine() > 0, "blank": full()}, {"id": ID, "name": "Mom's shelf", "reach": 1.5})
	p._mark_paths()


static var _out := 0 # how many of them are on it
static var _t := 0.0

## It fills up while he's out. Never while he's looking.
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place.key != "pudding": return
	_t = 1.0
	var n := have().size()
	if n == _out and (n == 0 or g.place.things.has(ID)): return
	if g.norb.position.distance_to(Vector3(AT[0], 0, AT[1])) < 16.0: return
	_out = n
	people(g.place)


static func verb(id: String) -> String:
	if id != ID: return ""
	return "Look at Mom's shelf" + (" (%d new)" % fresh() if box().has("met") and fresh() > 0 else "")


static func wants(id: String) -> bool: return id == ID and not box().has("met") and G.hero == "Norb"


static func _next() -> int:
	for i in TALK.size():
		if i in box().get("said", []).map(func(k: Variant) -> int: return int(k)): continue
		if TALK[i][0] <= (99 if mine() > 0 else have().size()) and (i != 3 or "sd_boat" in have()) and (i != 2 or "sd_lodge" in have()): return i
	return -1


static func chat(s: Story, who: String) -> Array:
	if who != "Mom" or not box().has("met") or _next() < 0: return []
	return [["About that shelf", func() -> void:
		var i := _next()
		if not box().has("said"): box()["said"] = []
		box().said.append(i)
		await s.g.talk(TALK[i][1])]]


static func use(s: Story, id: String) -> bool:
	if id != ID: return false
	var g := s.g
	if G.hero != "Norb":
		g.bark("Somebody's written a card for every single one.")
		return true
	if not box().has("met"):
		g.lock()
		await g.talk([["Norb", "That's my evidence. That was in my coat."],
			["Norb", "There's a card. \"This was going through the WASH, hon.\""],
			["Norb", "You can't just move EVIDENCE, Mother. There's a chain of custody."],
			["Norb", "...There's something on the back of the card."],
			["Norb", "\"And now there's a shelf.\""]])
		g.loose()
		box()["met"] = true
	if full() and mine() == 0 and fresh() == 0: await _mine(s)
	await g.play(Look.new({"have": have() + (["mine"] if mine() > 0 else [])}))
	G.save()
	return true


## She's left him one.
static func _mine(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "It's full. There's one of everything."], ["Norb", "There's a card left over. It's blank. She's put a pen by it."], ["Norb", "She wants ME to do one. What haven't we got? What's missing?"], ["Norb", "...Oh."]])
	var i: int = 0 if g.robot else await g.ask(ASK)
	box()["mine"] = i + 1
	Sound.play("paper")
	await g.talk([["Norb", "\"%s\"" % MINE[i]], ["Norb", "There. Now it's a collection."]])
	g.loose()
	people(g.place)


class Look extends Mini:
	## One card at a time.
	var pick := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true
		for i in o.have.size():
			if o.have[i] != "mine" and not MomShelf.seen(o.have[i]):
				pick = i
				break
		_seen()

	func _seen() -> void:
		var b := MomShelf.box()
		if not b.has("seen"): b["seen"] = []
		if o.have[pick] not in b.seen: b.seen.append(o.have[pick])

	func auto() -> void: end(1.0)

	func turn(by: int) -> void:
		pick = posmod(pick + by, o.have.size())
		_seen()
		Sound.play("paper", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_left"): turn(-1)
		elif e.is_action_pressed("g_right"): turn(1)
		elif e.is_action_pressed("g_back"): end(1.0)
		elif pressed(e): turn(1)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("MOM'S SHELF", "%s or %s: the next one. %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		var a := area.position
		var id: String = o.have[pick]
		var own := id == "mine"
		var q: Array = ["The Last Card", MomShelf.MINE[MomShelf.mine() - 1], "She's had it laminated."] if own else MomShelf.THINGS[id]
		var ink := Color("2a3a6a") if not own else Color("22201c")
		middle(a + Vector2(440, 104), String(q[0]).to_upper(), 34, UI.AMBER, Kit.title)
		var r := Rect2(a + Vector2(130, 136), Vector2(620, 216))
		draw_rect(Rect2(r.position + Vector2(6, 8), r.size), Color(0, 0, 0, 0.4)); draw_rect(r, Color("f6f0de"))
		draw_line(r.position + Vector2(0, 40), r.position + Vector2(620, 40), Color("d86a6a"), 2.0)
		for i in 4: draw_line(r.position + Vector2(0, 80 + i * 38), r.position + Vector2(620, 80 + i * 38), Color("a8c0d8"), 1.5)
		text(r.position + Vector2(24, 29), "Around town" if own else Sides.file(id).SIDE.title, 20, Color("6a6458"), Kit.bold)
		draw_multiline_string(Kit.hand, r.position + Vector2(24, 74), q[1], HORIZONTAL_ALIGNMENT_LEFT, 572, 31, 4, ink)
		middle(a + Vector2(440, 402), "\"%s\"" % q[2], 25, UI.TEXT)
		middle(a + Vector2(440, 446), "%d of %d on the shelf" % [pick + 1, o.have.size()], 19, UI.DIM)


# ================================================================ what's on it

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "ms_shelf": return false
	var wood := Color("7a5236")
	m.size = Vector3(1.8, 1.5, 0.36)
	for x: float in [-0.87, 0.87]: m.box(Vector3(x, 0.72, 0), Vector3(0.05, 1.44, 0.32), wood)
	m.box(Vector3(0, 0.72, -0.15), Vector3(1.74, 1.4, 0.03), wood.darkened(0.25))
	for y: float in [0.1, 0.55, 1.0, 1.45]: m.box(Vector3(0, y, 0), Vector3(1.82 if y > 1.4 else 1.72, 0.045, 0.34 if y > 1.4 else 0.31), wood.lightened(0.08))
	var i := 0
	var row := maxi(14, ceili(THINGS.size() / 3.0)) # fourteen on each, or closer together and smaller once there are more than 42
	for id: String in o.get("has", []): # from the top, as they come
		if not THINGS.has(id): continue
		m.at(Vector3(-0.78 + (i % row) * 1.56 / (row - 1), 1.025 - (i / row) * 0.45, 0.02 if i % 2 else -0.04), Vector3.ZERO, Vector3.ONE * minf(0.74, 10.4 / row))
		_thing(m, id)
		m.box(Vector3(0, 0.03, 0.125), Vector3(0.13, 0.055, 0.008), Color("f6f0de"))
		i += 1
	m.at()
	if o.get("blank", false): m.box(Vector3(0, 1.54, 0.04), Vector3(0.24, 0.14, 0.012), Color("ffffff") if o.get("mine", false) else Color("f6f0de"))
	if o.get("mine", false): m.box(Vector3(0, 1.55, 0.048), Vector3(0.16, 0.015, 0.004), Color("22201c")).box(Vector3(-0.02, 1.52, 0.048), Vector3(0.12, 0.015, 0.004), Color("22201c"))
	return true


static func _thing(m: Kit.Mesher, id: String) -> void:
	var paper := Color("f0ead8")
	var steel := Color("b8bcc4")
	match id:
		"sd_late": m.box(Vector3(0, 0.08, -0.02), Vector3(0.22, 0.15, 0.008), paper).bar(Vector3(-0.11, 0.155, -0.014), Vector3(0, 0.08, -0.012), 0.004, Color("c8bca0")).bar(Vector3(0.11, 0.155, -0.014), Vector3(0, 0.08, -0.012), 0.004, Color("c8bca0")).ball(Vector3(0, 0.08, -0.01), Vector3(0.018, 0.018, 0.008), Color("a83a34"))
		"sd_duke": m.box(Vector3(0, 0.07, -0.01), Vector3(0.2, 0.13, 0.006), Color("e8d4a8")).box(Vector3(0, 0.115, -0.006), Vector3(0.2, 0.03, 0.004), Color("7a4ab0")).say(Vector3(0, 0.06, -0.006), Vector3.ZERO, "N.P.", 0.05, Color("3a2a2a"))
		"sd_toaster": m.box(Vector3(0, 0.06, -0.01), Vector3(0.11, 0.1, 0.006), Color("fff4d8")).cyl(Vector3(0, 0.1, -0.012), 0.008, 0.008, 0.01, Color("a83a30"), 0, 0, 6).bar(Vector3(0, 0.105, -0.008), Vector3(0.07, 0.15, -0.01), 0.004, Color("8a7a6a")).say(Vector3(0, 0.05, -0.006), Vector3.ZERO, "NERVOUS", 0.022, Color("3a3a4a"))
		"sd_gutter": m.soft(Vector3(0, 0.07, 0), Vector3(0.09, 0.14, 0.09), 0.04, Color("f4f0e4")).soft(Vector3(0, 0.19, 0), Vector3(0.055, 0.11, 0.055), 0.025, Color("f4f0e4")).cyl(Vector3(0, 0.145, 0), 0.03, 0.03, 0.018, Color("c03a30"), 0, 0, 10)
		"sd_owls": m.box(Vector3(0, 0.1, 0), Vector3(0.14, 0.2, 0.09), Color("b88a56")).box(Vector3(0, 0.195, 0), Vector3(0.15, 0.03, 0.1), Color("a07644")).box(Vector3(0, 0.1, 0.047), Vector3(0.09, 0.05, 0.004), paper)
		"sd_curb": m.box(Vector3(0, 0.1, -0.02), Vector3(0.24, 0.08, 0.008), Color("e8dca8")).say(Vector3(0, 0.1, -0.012), Vector3.ZERO, "DO NOT", 0.05, Color("26222a"))
		"sd_steps": m.bar(Vector3(-0.09, 0.02, 0), Vector3(0.08, 0.02, 0.02), 0.014, Color("f0b83a")).bar(Vector3(0.08, 0.02, 0.02), Vector3(0.12, 0.02, 0.025), 0.009, Color("e8cfa0")).bar(Vector3(-0.12, 0.02, -0.004), Vector3(-0.09, 0.02, 0), 0.015, Color("e88a9a"))
		"sd_left": m.soft(Vector3(0, 0.02, 0), Vector3(0.09, 0.04, 0.22), 0.015, Color("7a4a26")).soft(Vector3(0, 0.065, 0.05), Vector3(0.09, 0.08, 0.13), 0.035, Color("3a6a3a"))
		"sd_dish", "sd_four":
			if id == "sd_dish": m.bar(Vector3(0, 0, 0), Vector3(0, 0.22, -0.05), 0.012, steel).ball(Vector3(0, 0.27, -0.06), Vector3(0.05, 0.07, 0.02), steel)
			else: m.cyl(Vector3.ZERO, 0.07, 0.03, 0.09, Color("e0762a")).ball(Vector3(0, 0.19, 0), Vector3(0.07, 0.11, 0.07), Color("7a4226")).box(Vector3(0, 0.2, 0.066), Vector3(0.012, 0.08, 0.012), paper)
		"sd_radio": m.box(Vector3(0, 0.1, 0), Vector3(0.11, 0.2, 0.07), Color("2a2a30")).box(Vector3(0, 0.165, 0), Vector3(0.115, 0.07, 0.075), Color("d8963a")).cyl(Vector3(-0.025, 0.2, 0), 0.015, 0.015, 0.02, steel).cyl(Vector3(0.025, 0.2, 0), 0.015, 0.015, 0.02, steel)
		"sd_ducks": m.ball(Vector3(0, 0.08, 0), Vector3(0.075, 0.065, 0.06), Color("e8c83a")).ball(Vector3(0.05, 0.17, 0), Vector3(0.045, 0.045, 0.045), Color("e8c83a")).box(Vector3(0.1, 0.165, 0), Vector3(0.05, 0.015, 0.035), Color("e0762a")).cyl(Vector3(0.05, 0.1, 0), 0.045, 0.045, 0.02, steel)
		"sd_echo": m.box(Vector3(0, 0.12, -0.02), Vector3(0.12, 0.22, 0.012), paper).box(Vector3(0, 0.19, -0.012), Vector3(0.1, 0.05, 0.006), Color("c4c8c8")).box(Vector3(0, 0.13, -0.012), Vector3(0.1, 0.05, 0.006), Color("b4b8b8")).box(Vector3(0, 0.07, -0.012), Vector3(0.1, 0.05, 0.006), Color("a4a8a8"))
		"sd_hydrants": m.cyl(Vector3.ZERO, 0.05, 0.05, 0.12, steel).bar(Vector3(0.01, 0.06, 0), Vector3(0.05, 0.26, 0), 0.012, Color("c8a06a")).box(Vector3(0.056, 0.28, 0), Vector3(0.05, 0.06, 0.02), Color("d83a3a"))
		"sd_spare": m.cyl(Vector3.ZERO, 0.03, 0.055, 0.05, Color("ffffff")).ball(Vector3(0, 0.075, 0), Vector3(0.036, 0.034, 0.036), Color("7a3a8a"))
		"sd_knock": m.cyl(Vector3.ZERO, 0.035, 0.035, 0.24, Color("b87a4a")).cyl(Vector3(0, 0.09, 0), 0.05, 0.05, 0.05, Color("d89a5a"))
		"sd_ticket", "sd_hour", "sd_career", "sd_slips":
			m.box(Vector3(0, 0.13, -0.03), Vector3(0.15, 0.24, 0.01), Color("f4e08a") if id == "sd_ticket" else Color("f0a8b8") if id == "sd_hour" else Color("f4c04a") if id == "sd_slips" else Color("a8d8a0"))
			for k in 3: m.box(Vector3(0, 0.19 - k * 0.04, -0.023), Vector3(0.1, 0.012, 0.004), Color("4a4a50"))
		"sd_ladles": m.bar(Vector3(-0.05, 0.025, 0), Vector3(0.06, 0.025, 0.02), 0.022, Color("ffffff"))
		"sd_paper": m.box(Vector3(0, 0.13, -0.02), Vector3(0.2, 0.18, 0.012), paper).say(Vector3(0, 0.13, -0.012), Vector3.ZERO, "TEW", 0.07, Color("3a8a4a"))
		"sd_lodge": m.ball(Vector3(0, 0.07, 0), Vector3(0.075, 0.065, 0.075), Color("c88a3a")).cyl(Vector3(0, 0.12, 0), 0.02, 0.004, 0.06, Color("d8b06a"))
		"sd_sender": m.box(Vector3(0, 0.11, -0.03), Vector3(0.14, 0.16, 0.01), Color("ffffff")).box(Vector3(0, 0.11, -0.023), Vector3(0.11, 0.13, 0.004), Color("5a7ab8")).bar(Vector3(-0.07, 0.07, -0.018), Vector3(0.07, 0.15, -0.018), 0.005, Color("22201c"))
		"sd_stand": m.cyl(Vector3.ZERO, 0.045, 0.06, 0.15, Color("ffffff")).cyl(Vector3(0, 0.05, 0), 0.052, 0.056, 0.05, Color("f0d03a"))
		"sd_boat": m.soft(Vector3(0, 0.11, 0), Vector3(0.07, 0.2, 0.06), 0.02, Color("5a6a7a")).soft(Vector3(0.04, 0.035, 0), Vector3(0.14, 0.06, 0.06), 0.02, Color("5a6a7a")).box(Vector3(0, 0.18, 0), Vector3(0.075, 0.03, 0.065), Color("c8d0d8"))
		"sd_awake": for k in 12: m.bar(Vector3(cos(TAU * k / 12.0) * 0.07, 0.09 + sin(TAU * k / 12.0) * 0.075, 0), Vector3(cos(TAU * (k + 1) / 12.0) * 0.07, 0.09 + sin(TAU * (k + 1) / 12.0) * 0.075, 0), 0.013, Color("d8803a"))
		"sd_misprint": m.box(Vector3(0, 0.08, 0), Vector3(0.12, 0.16, 0.08), Color("6a6a72")).box(Vector3(0, 0.12, 0.045), Vector3(0.08, 0.02, 0.012), Color("d8d8e0")).box(Vector3(0, 0.08, 0.045), Vector3(0.02, 0.09, 0.012), Color("d8d8e0"))
		"sd_key": m.cyl(Vector3.ZERO, 0.06, 0.03, 0.03, wood_(), 0, 0, 10).ball(Vector3(0, 0.09, 0), Vector3(0.06, 0.06, 0.01), Color("c8703a"))
		"sd_whoever": m.box(Vector3(0, 0.13, -0.03), Vector3(0.17, 0.22, 0.012), Color("8a6a42")).box(Vector3(0, 0.13, -0.022), Vector3(0.14, 0.19, 0.006), paper).bar(Vector3(0, 0.06, -0.016), Vector3(0, 0.15, -0.016), 0.006, Color("5a8a4a")).ball(Vector3(0, 0.17, -0.014), Vector3(0.035, 0.035, 0.008), Color("e88ab0"))
		"sd_dog": m.box(Vector3(0, 0.1, -0.02), Vector3(0.18, 0.12, 0.012), Color("ffffff")).box(Vector3(0, 0.14, -0.012), Vector3(0.18, 0.04, 0.006), Color("3a6ab8")).bar(Vector3(0, 0.16, -0.02), Vector3(0, 0.24, -0.04), 0.006, Color("3a6ab8"))
		"sd_acre": m.cyl(Vector3(0, 0.16, 0), 0.09, 0.0, 0.06, Color("e0762a"), 0, 0, 8).bar(Vector3(0.03, 0, 0), Vector3(0, 0.2, 0), 0.006, Color("d8c090"))
		"sd_stood": m.cyl(Vector3(0, 0.17, 0), 0.1, 0.0, 0.08, Color("f0d03a"), 0, 0, 8).bar(Vector3(0, 0, 0), Vector3(0, 0.2, 0), 0.008, Color("5a4030"))
		"sd_sample": m.box(Vector3(0, 0.1, 0), Vector3(0.13, 0.2, 0.01), paper).box(Vector3(0, 0.03, 0.02), Vector3(0.15, 0.1, 0.01), Color("a8c0d8"))
		"sd_inch": m.box(Vector3(0, 0.2, 0), Vector3(0.045, 0.4, 0.015), Color("e0b868")).box(Vector3(0.008, 0.1, 0.009), Vector3(0.028, 0.006, 0.004), Color("4a3018")).box(Vector3(0.008, 0.2, 0.009), Vector3(0.028, 0.006, 0.004), Color("4a3018")).box(Vector3(0.008, 0.3, 0.009), Vector3(0.028, 0.006, 0.004), Color("4a3018"))
		"sd_tour": m.bar(Vector3(-0.08, 0.16, 0), Vector3(0, 0.03, 0.03), 0.012, Color("c83c34")).bar(Vector3(0, 0.03, 0.03), Vector3(0.08, 0.16, 0), 0.012, Color("c83c34")).box(Vector3(0, 0.03, 0.03), Vector3(0.05, 0.04, 0.02), Color("d8d8e0"))
		"sd_apron": m.box(Vector3(0, 0.11, -0.02), Vector3(0.24, 0.2, 0.01), Color("f8f0b0")).say(Vector3(0, 0.12, -0.012), Vector3.ZERO, "OATMEAL", 0.045, Color("c83a2a"))
		"sd_sign": m.cyl(Vector3.ZERO, 0.045, 0.045, 0.035, Color("3a2a26")).cyl(Vector3(0, 0.035, 0), 0.02, 0.016, 0.08, Color("a86a3a")).ball(Vector3(0, 0.13, 0), Vector3(0.032, 0.026, 0.032), Color("a86a3a"))
		"sd_swarm": m.bar(Vector3(-0.07, 0.02, 0), Vector3(0.05, 0.17, -0.02), 0.013, Color("f0a820"), 0, 0.2)
		"sd_guard": m.cyl(Vector3(0, 0.02, 0), 0.05, 0.05, 0.06, Color("d8d8e0"), 0, 0.3).box(Vector3(0.07, 0.06, 0), Vector3(0.09, 0.03, 0.05), Color("d8d8e0"), 0, 0.3)
		"sd_hole": m.cyl(Vector3.ZERO, 0.055, 0.012, 0.17, Color("f07a28")).cyl(Vector3(0, 0.06, 0), 0.042, 0.03, 0.045, Color("f8f4e8")).box(Vector3(0, 0.008, 0), Vector3(0.14, 0.016, 0.14), Color("e86a20"))
		"sd_guest": m.box(Vector3(0, 0.05, 0.02), Vector3(0.18, 0.1, 0.008), paper).say(Vector3(0, 0.055, 0.026), Vector3.ZERO, "PEMBROKE", 0.03, Color("3a3a40"))
		"sd_ward": m.bar(Vector3(-0.07, 0.012, 0), Vector3(0.04, 0.012, 0), 0.009, Color("d0d4dc"), 0, 0.2).ball(Vector3(0.065, 0.014, 0), Vector3(0.034, 0.01, 0.024), Color("d0d4dc"), 0, 0.2)
		"sd_rungs": m.bar(Vector3(-0.13, 0.03, 0), Vector3(0.13, 0.03, 0), 0.026, Color("f0b428")).box(Vector3(-0.14, 0.035, 0), Vector3(0.02, 0.07, 0.07), Color("4a4a50")).box(Vector3(0.14, 0.035, 0), Vector3(0.02, 0.07, 0.07), Color("4a4a50"))
		"sd_fork": for k in 14: m.bar(Vector3(sin(k * 1.1) * 0.05, 0.02 + k * 0.011, cos(k * 1.1) * 0.05), Vector3(sin(k * 1.1 + 1.1) * 0.05, 0.031 + k * 0.011, cos(k * 1.1 + 1.1) * 0.05), 0.012, Color("9a9ca4"))
		"sd_shovel": m.box(Vector3(0, 0.12, 0), Vector3(0.24, 0.24, 0.012), Color("f0ece0")).box(Vector3(0, 0.12, 0.009), Vector3(0.13, 0.13, 0.006), Color("c8483a"))
		"sd_likeness": m.at(Vector3(-0.09, 0.03, 0), Vector3(0, 0, -86)).cyl(Vector3.ZERO, 0.035, 0.004, 0.2, Color("f08a2a"), 0, 0, 10).at().bar(Vector3(-0.09, 0.03, 0), Vector3(-0.14, 0.07, 0), 0.008, Color("5a9a4a"))
		"sd_nine14": m.cyl(Vector3(0, 0, 0), 0.03, 0.03, 0.05, Color("b8bcc0"), 0, 0, 10).cyl(Vector3(0, 0.05, 0), 0.028, 0.028, 0.07, Color("d8f0f0"), 0, 0.15, 10).cyl(Vector3(0, 0.12, 0), 0.03, 0.03, 0.05, Color("b8bcc0"), 0, 0, 10)
		"sd_cord": m.cyl(Vector3.ZERO, 0.02, 0.02, 0.05, Color("b8bcc0"), 0, 0, 8).ball(Vector3(0, 0.1, 0), Vector3(0.045, 0.06, 0.045), Color("ffe9a8"), 0, 0.7, 6, 10)
		"sd_lent": m.at(Vector3(0, 0.07, 0), Vector3(70, 0, 12)).ball(Vector3.ZERO, Vector3(0.05, 0.075, 0.006), Color("6a8a42"), 0, 0, 5, 9).bar(Vector3(0, -0.06, 0.006), Vector3(0, -0.11, 0.0), 0.004, Color("5a4030")).at()
		"sd_noon": m.bar(Vector3(0.03, 0.02, 0), Vector3(-0.02, 0.2, 0), 0.01, steel).ball(Vector3(-0.034, 0.25, 0), Vector3(0.036, 0.055, 0.015), steel).ball(Vector3(0.03, 0.02, 0), Vector3(0.05, 0.03, 0.05), Color("6a9450"))
		"sd_mine": m.ball(Vector3(0, 0.07, 0), Vector3(0.085, 0.07, 0.075), Color("1c1c22"), 13, 0, 4, 6).box(Vector3(0.02, 0.09, 0.066), Vector3(0.06, 0.035, 0.012), Color("d8d0b8"))
		"sd_draw": m.box(Vector3(0, 0.05, 0), Vector3(0.2, 0.1, 0.012), Color("f0c84a")).say(Vector3(0, 0.05, 0.008), Vector3.ZERO, "212", 0.07, Color("8a2a24"))
		"sd_eyes": m.cyl(Vector3.ZERO, 0.05, 0.062, 0.11, Color("c83a2a"), 0, 0, 12).cyl(Vector3(0, 0.1, 0), 0.052, 0.052, 0.012, Color("3a2418"), 0, 0, 12)
		"sd_manager": m.bar(Vector3(-0.05, 0.02, 0), Vector3(0.03, 0.2, -0.04), 0.012, Color("3a5aa8")).bar(Vector3(0.03, 0.2, -0.04), Vector3(0.037, 0.215, -0.044), 0.014, Color("2a2a30"))
		"sd_last": m.cyl(Vector3.ZERO, 0.055, 0.055, 0.05, Color("e8dcc0"), 0, 0, 14).bar(Vector3(0.05, 0.01, 0.02), Vector3(0.09, 0.01, 0.06), 0.006, Color("e8dcc0"))
		"sd_bells": m.box(Vector3(0, 0.1, -0.02), Vector3(0.09, 0.18, 0.02), Color("c8a03a")).ball(Vector3(0, 0.1, -0.005), Vector3(0.028, 0.028, 0.016), Color("fbf6e4"))
		"sd_tomorrow": m.box(Vector3(0, 0.12, -0.03), Vector3(0.17, 0.23, 0.014), Color("5a3a26")).box(Vector3(0, 0.12, -0.021), Vector3(0.14, 0.2, 0.006), paper).box(Vector3(0, 0.19, -0.016), Vector3(0.12, 0.025, 0.004), Color("2a2622"))
		"sd_pair": for k in 10: m.bar(Vector3(cos(TAU * k / 10.0) * 0.055, 0.02, sin(TAU * k / 10.0) * 0.045), Vector3(cos(TAU * (k + 1) / 10.0) * 0.055, 0.02, sin(TAU * (k + 1) / 10.0) * 0.045), 0.012, Color("c83028"))
		"sd_nightlog": m.cyl(Vector3.ZERO, 0.035, 0.035, 0.09, Color("6a8ab0")).bar(Vector3(0, 0.05, 0), Vector3(0.03, 0.22, 0), 0.01, Color("e8b838"))
		"sd_desk":
			m.box(Vector3(0, 0.13, 0), Vector3(0.21, 0.26, 0.012), Color("e4dcc6")).box(Vector3(0, 0.225, 0.008), Vector3(0.17, 0.025, 0.004), Color("241f1a")).box(Vector3(-0.035, 0.13, 0.008), Vector3(0.1, 0.11, 0.004), Color("6a8aa0"))
			m.box(Vector3(-0.035, 0.115, 0.011), Vector3(0.03, 0.07, 0.003), Color("6a4a34")).box(Vector3(-0.035, 0.155, 0.012), Vector3(0.05, 0.012, 0.003), Color("4a3224"))
			for i in 4: m.box(Vector3(0.058, 0.17 - i * 0.03, 0.008), Vector3(0.05, 0.007, 0.004), Color("6a5f4e"))
		"sd_limit": m.bar(Vector3(-0.12, 0.03, 0.02), Vector3(0.06, 0.03, 0), 0.01, steel).ball(Vector3(0.1, 0.03, 0), Vector3(0.05, 0.016, 0.034), steel)
		"sd_him": m.box(Vector3(0, 0.07, 0.02), Vector3(0.16, 0.13, 0.01), paper).box(Vector3(0, 0.07, -0.02), Vector3(0.16, 0.13, 0.01), paper.darkened(0.12))


static func wood_() -> Color: return Color("5a3a26")


# ================================================================ the robot

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED: Mom's shelf: " + w)
	for f: GDScript in Sides._sorted():
		if not THINGS.has(f.SIDE.id): bad.call("nothing for " + f.SIDE.id)
	Extras.box("sides")["at"] = {}
	await g.go("pudding", "square")
	if g.place.things.has(ID): bad.call("it's there before there's anything on it")
	Sides.put("sd_dish", Sides.DONE)
	tick(g, 2.0)
	if not g.place.things.has(ID): bad.call("it isn't there")
	g.norb.position = g.place.nearest_free(Vector3(AT[0] + 1.0, 0, AT[1]))
	if g._in_reach(ID) > 90.0: bad.call("he can't reach it")
	if not wants(ID): bad.call("no marker")
	await g.story.use(ID)
	if fresh() != 0 or wants(ID) or mine() != 0: bad.call("he's looked at it, and it doesn't know")
	Sides.put("sd_ducks", Sides.DONE)
	tick(g, 2.0)
	if _out != 1: bad.call("it filled up while he was looking")
	for id: String in THINGS: Sides.put(id, Sides.DONE)
	if fresh() != THINGS.size() - 1: bad.call("%d new" % fresh())
	var l := Look.new({"have": have(), "robot": false})
	for i in THINGS.size(): l.turn(1)
	l.free()
	if fresh() != 0: bad.call("some can't be looked at")
	await g.story.use(ID)
	if mine() != 1 or have().size() != THINGS.size(): bad.call("no last card")
	await g.story.use(ID)
	for i in TALK.size():
		var c := chat(g.story, "Mom")
		if c.is_empty(): return bad.call("Mom's run out after %d" % i)
		await (c[0][1] as Callable).call()
	if not chat(g.story, "Mom").is_empty(): bad.call("Mom won't stop")
	print("ROBOT: Mom's shelf holds %d" % have().size())
