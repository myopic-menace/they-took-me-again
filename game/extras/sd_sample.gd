class_name SdSample
extends RefCounted
## The Example. John Sample's the name on every form in town, so that people can see where theirs goes. He isn't real. So how does he owe
## the library for a book? A long one: City Hall, then three places from one end of town to the other in any order, Custard Street, the
## senior center, and the bus. SPOILERS: docs/spoilers/long-SPOILERS.md
##
## Sides.sub("sd_sample"): how far he's got, a key each, see step(). seen {lib, vid, mot}: whose handwriting he's matched. k: talks since.

const SIDE := {"id": "sd_sample", "n": 5.35, "long": true, "title": "The Example", "sticker": "question",
	"lead": "John Sample's the name on every FORM in town. It shows you where to write yours. He isn't real. And he owes the library for a book.",
	"truth": "There was no such man, and everybody needed him. So we saw him off properly. And then he got off the next bus."}
const JOHN := "John Sample"
const NAMES := {JOHN: "d8d0b8"}
const LOOKS := {JOHN: {"skin": "ecc8ac", "hair": "8a7862", "beard": "tache", "top": "8a8a70", "coat": "6a5438", "legs": "3a3630", "glasses": "2a2a2a", "hat": "bowler", "hat_c": "2a2622", "hair_style": "curl", "tall": 1.0}}
const FACTS := ["Everybody who's ever filled in a form has copied a man who doesn't exist. He's the most influential person in the country.", "\"Any Street\" is the longest street in America. It's got a house on it in every town, and nobody's ever been BURGLED there."]
const ENOUGH := 9 # cases he's closed, before anybody trusts him with this

const NOTICE := [154.2, 89.6] # out in front of City Hall, clear of the columns
const IN := ", at Golden Hours"
const OFF := ", seeing somebody off"
const COUNT := "Census Man"
const FAR := 45.0
const BUS := Vector3(284.0, 0, 124.4) # where it waits, on Custard Street
const SIGNED := {
	"lib": {"who": "Ms. Quill", "at": ["@Ms. Quill", "libdoor"], "where": "the library, on Maple Street"},
	"vid": {"who": "Rory", "at": ["@Rory", "sh_vi_door"], "where": "the video store, on Maple Street, downtown"},
	"mot": {"who": "Cal", "at": ["@Cal", "et_mt_door"], "where": "the motel, on Last Street, the far east side (after 2 PM)"},
}
const GOT := {
	"lib": "The library: he's had \"How To Whisper\" for eight years. He's in every Thursday. In Regular Steve's writing.",
	"vid": "The video store: he's on volume four of \"So You Want To Tango\". In the SHERIFF'S writing.",
	"mot": "The motel: one night a year, with the curtain shut. In Mrs. HENDERSHOT'S writing. With the time on it.",
}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func seen(k: String) -> bool: return sub().get("seen", {}).has(k)
static func many() -> int: return sub().get("seen", {}).size()
static func on(k: String) -> bool: return Sides.on(SIDE.id) and step() == k
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func light() -> bool: return G.hour >= 7.0 and G.hour < 20.0

## Where he's got to.
static func step() -> String:
	if not has("hall"): return "hall"
	if many() < 3: return "three"
	if not has("told"): return "tell"
	return "bus" if has("read") else "read"


static func can(p: Place) -> bool:
	if p.key != "pudding" or Cases.closed() < ENOUGH and Sides.at(SIDE.id) == Sides.NONE: return false
	return ["cv_hall", "cv_old_in", "cv_bus", "sh_vi_in", "et_mt_in"].all(func(k: String) -> bool: return p.spots.has(k)) and p.things.has("libdoor") and p.things.has("cv_old_puzzle")


static func note() -> Dictionary:
	match step():
		"hall": return {"hint": "\"John Sample, 1 Any Street.\" Whoever hands out the forms must have MET him. Roberta, at City Hall. (By day.)", "at": SdInch.point(["@Roberta", "cv_hall_door14"])}
		"three":
			var p: Place = Game.me.place
			var l: Array = SIGNED.keys().filter(func(k: String) -> bool: return not seen(k))
			var near := ""
			for k: String in l:
				var id := SdInch.point(SIGNED[k].at)
				if p.things.has(id) and (near == "" or SdInch._far(id) < SdInch._far(near)): near = id
			return {"hint": "He's signed for things all over town. " + ". ".join(l.map(func(k: String) -> String: return SIGNED[k].where.left(1).to_upper() + SIGNED[k].where.substr(1))) + ".", "at": near}
		"tell": return {"hint": "There's a man whose whole JOB is counting people, and he's always out by one. He walks up and down Custard Street, south of Biscuit. (By day.)", "at": SdInch.point(["@" + COUNT, "sd_sa_doors"])}
		"read": return {"hint": "He's reading it all out loud, at Golden Hours. That's Custard Street, the far EAST end. (By day.) I've got to stop him.", "at": SdInch.point(["@" + COUNT + IN, "cv_old_door5"])}
	return {"hint": "John Sample's leaving town. The bus station's right next to Golden Hours. (By day.) Somebody ought to wave.", "at": SdInch.point(["@" + COUNT + OFF, "sd_sa_case"])}


static func got() -> Array:
	var l: Array = ["\"FINAL NOTICE. JOHN SAMPLE, 1 ANY STREET.\" He's eight years late with a book.", "I've got a letter from him. It's the only fan letter I've ever had. \"Dear Norbert. I think you're very brave. P.S. It's cold out.\""]
	if has("hall"): l.append("Roberta: he's the example. He's been the example since there were forms. And he pays his water.")
	for k: String in SIGNED: if seen(k): l.append(GOT[k])
	if many() == 3: l.append("There's no John Sample. He's who you are when you'd rather it wasn't you.")
	if has("told"): l.append("I told the Census Man. It was a mistake. He's got to read out everything John ever signed, and ask whose it is.")
	if has("read"): l.append("Night watchman. Lives alone. Six foot. Six people in one room were all him. So he's got to leave town.")
	if over(): l.append("He's just moved here. He's never been here before in his life. He says he didn't write the letter. He's being careful.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	if not p.things.has("sd_sa_notice") and not over():
		p.put("sd_sa_notice", NOTICE[0], NOTICE[1], 0, {}, {"id": "sd_sa_notice", "name": "A notice", "reach": 1.2, "free": true})
	if Sides.on(SIDE.id):
		if not p.things.has("sd_sa_doors"): p.put("sd_sa_mark", 95.6, 121.1, 0, {}, {"id": "sd_sa_doors", "name": "Chalk marks", "reach": 1.2, "free": true})
		if step() == "bus": _pack(p)
	elif over():
		p.remove("sd_sa_doors")
		p.remove("sd_sa_bus")
	_out(p)


static func _pack(p: Place) -> void:
	if not p.things.has("sd_sa_case"): p.put("sd_sa_case", 276.0, 120.5, 20, {}, {"id": "sd_sa_case", "name": "An empty suitcase", "reach": 1.3, "free": true})
	if not p.things.has("sd_sa_bus"): p.put("bus", BUS.x, BUS.z, 90, {}, {"id": "sd_sa_bus", "name": "The Number 9", "reach": 0.1, "free": true})


## At the reading, and at the bus: who they are, where they stand and which way they're looking.
static func _who(p: Place) -> Array:
	var c: Vector3 = p.spots.cv_old_in
	var b: Vector3 = p.spots.cv_bus
	var l: Array = []
	for q: Array in [[COUNT, 1.0, -2.6, 0], ["Roberta", 3.4, -2.6, 300], ["Mrs. Hendershot", 2.4, -0.4, 210], ["Regular Steve", -1.7, -0.4, 150], ["Sheriff Buckley", -1.4, -4.4, 60]]:
		l.append([q[0] + IN, q[0], c + Vector3(q[1], 0, q[2]), float(q[3]), on("read")])
	for q: Array in [[COUNT, 3.0, 1.1, 60], ["Roberta", 8.4, 1.0, 30], ["Mrs. Hendershot", 7.2, 1.0, 20], ["Regular Steve", 1.6, 1.4, 60], ["Sheriff Buckley", 6.0, 1.2, 40], ["Virgil", 0.2, 1.0, 60]]:
		l.append([q[0] + OFF, q[0], b + Vector3(q[1], 0, q[2]), float(q[3]), on("bus")])
	l.append([JOHN, JOHN, b + Vector3(2.4, 0, 0.6), 0.0, over()])
	return l


static func _out(p: Place, now := false) -> void:
	if Game.me == null or Game.me.norb == null or Game.me.place != p: return
	if Sides.on(SIDE.id):
		for id: String in ["@Roberta", "@Ms. Quill", "@Rory", "@Cal"]: if p.things.has(id) and wants(id): p.things[id].merge({"reach": 2.6, "near": 1.4}, true) # they're all behind a counter
		if p.things.has("cv_hall_clerk"): p.things.cv_hall_clerk.reach = 0.1 if step() == "hall" else 1.3 # it's her he wants, and not the glass
	for q: Array in _who(p):
		var d: float = Game.me.norb.position.distance_to(q[2])
		if not p.folk.has(q[0]) and q[4] and (light() or now) and d < FAR:
			var a := p.nearest_free(q[2])
			p.person(q[1], a.x, a.z, q[3], "stand", q[0])
			p.things["@" + q[0]].name = q[1]
		elif p.folk.has(q[0]) and (d > FAR + 10.0 or not q[4] and d > 22.0): p.drop(q[0])


static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.5 or g.place == null or g.norb == null: return
	_t = 0.0
	if g.place.key == "pudding" and G.hero == "Norb" and G.special == "" and g.busy == 0 and Sides.at(SIDE.id) >= Sides.ON and can(g.place): _out(g.place)


static func verb(id: String) -> String: return {"sd_sa_notice": "Read the notice", "sd_sa_doors": "Look at the marks", "sd_sa_case": "Look in the suitcase"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_sa_notice": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	match step():
		"hall": return id == "@Roberta"
		"three": return SIGNED.keys().any(func(k: String) -> bool: return id == SIGNED[k].at[0] and not seen(k))
		"tell": return id == "@" + COUNT
		"read": return id == "@" + COUNT + IN
		"bus": return id == "@" + COUNT + OFF or id == "sd_sa_case"
	return false


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_sa_"): return false
	var g := s.g
	match id:
		"sd_sa_notice":
			if Sides.at(SIDE.id) == Sides.WAITING: await _begin(g)
			else: g.bark("\"FINAL NOTICE.\" It's the fourth one. They keep giving him another chance.")
		"sd_sa_doors": g.bark("Chalk marks, in fives. And then a big one, with a question mark. Somebody's been counting doors.")
		"sd_sa_case":
			if on("bus") and g.place.folk.has(COUNT + OFF): await _bus(g)
			else: g.bark("It's empty. He travels light.")
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if over():
		if id != "@" + JOHN: return false
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk([
			[[JOHN, "Everybody's very friendly here. A man I'd never met shook my hand, and said he was sorry I'd left."], ["Norb", "What did you say?"], [JOHN, "I said I was back."]],
			[[JOHN, "I got a letter this morning. It says I'm eight years late with a book."], ["Norb", "Are you going to PAY it?"], [JOHN, "I thought I'd read it first."]],
			[["Norb", "Have you found a place to live?"], [JOHN, "They keep asking for my address. I say, \"I haven't got one yet.\" And they say, \"We've got it here.\""]],
			[[JOHN, "Your sheriff showed me how to tango."], ["Norb", "Was he any good?"], [JOHN, "He leads."]]][k % 4])
		return true
	if on("hall") and id == "@Roberta": await _hall(g)
	elif on("three") and id.begins_with("@") and SIGNED.keys().any(func(k: String) -> bool: return id == SIGNED[k].at[0] and not seen(k)):
		for k: String in SIGNED:
			if id == SIGNED[k].at[0]:
				await _card(g, k)
				break
	elif on("tell") and id == "@" + COUNT: await _tell(g)
	elif on("read") and id.ends_with(IN):
		if id == "@" + COUNT + IN: await _read(g)
		else: await g.talk({"Roberta": [["Roberta", "He's got a folder, hon. It's got tabs."]], "Mrs. Hendershot": [["Mrs. Hendershot", "I'm only here for the chairs, dear."]], "Regular Steve": [["Regular Steve", "I HAVE COME TO SIT. IN A NORMAL WAY."]], "Sheriff Buckley": [["Sheriff Buckley", "Routine visit, son."], ["Norb", "You're sweating."], ["Sheriff Buckley", "Routinely."]]}[id.trim_prefix("@").trim_suffix(IN)])
	elif on("bus") and id.ends_with(OFF): await _bus(g)
	else: return false
	return true


# ================================================================ City Hall

static func _begin(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "\"FINAL NOTICE. JOHN SAMPLE, 1 ANY STREET. YOUR LIBRARY BOOK IS EIGHT YEARS LATE.\""], ["Norb", "I know that name. That's the man on the forms. It says \"John Sample\", so that you can see where YOURS goes."], ["Norb", "He's an example. He isn't real."], ["Norb", "..."],
		["Norb", "So how's he got a book?"], ["Norb", "And who wrote me my fan letter?"]])
	g.loose()
	Sides.begin(g, SIDE.id)
	people(g.place)


static func _hall(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "John Sample. He's on your forms. Is he anybody?"], ["Roberta", "He's the example, hon. Without him, people put their birthday in \"Signature\"."], ["Norb", "How long's he been the example?"], ["Roberta", "Since there were forms."], ["Norb", "So you've never SEEN him."], ["Roberta", "No. But he's very good about his water."], ["Norb", "His WHAT?"],
		["Roberta", "First of the month. Cash, in an envelope. He's never been sent a bill. He just likes to be on time."], ["Norb", "He wrote to me, once. \"Dear Norbert, I think you're very brave. P.S. It's cold out.\" It's the only fan letter I've ever had."], ["Roberta", "That does sound like him."],
		["Norb", "Who else has he been signing things for?"], ["Roberta", "The library. The video store, on Maple, downtown. And the motel, way out on Last Street."], ["Roberta", "If you find him, tell him he's lovely handwriting. All of them."], ["Norb", "All of WHAT?"], ["Roberta", "Next."]])
	sub()["hall"] = true
	g.loose()
	Sides.found(g, SIDE.id, "He isn't real, and he pays his WATER BILL. He's signed for things at the library, the video store, and the motel.")


# ================================================================ three signatures

static func _card(g: Game, k: String) -> void:
	g.lock()
	var ask := {
		"lib": [["Norb", "I'm looking for John Sample."], ["Ms. Quill", "Shh. He'll be in on Thursday, Mr. Plunkett. He's had \"How To Whisper\" for eight years."], ["Norb", "He comes in?"], ["Ms. Quill", "Every week. He's the quietest reader I have."], ["Norb", "Let me see his card."]],
		"vid": [["Norb", "Do you know a John Sample?"], ["Rory", "Sure. Best customer I've got. \"So You Want To Tango\". He's on volume four."], ["Norb", "What does he LOOK like?"], ["Rory", "Hat. Sunglasses. If he's late, he writes himself a ticket."], ["Norb", "Has he SIGNED anything?"]],
		"mot": [["Norb", "Has a John Sample ever stayed here?"], ["Cal", "One night a year, man. Room 2. He shuts the curtain, and he doesn't look out of it once."], ["Norb", "What does he DO in there?"], ["Cal", "That's the thing, man. Nothing. He says it's wonderful."], ["Norb", "I'll need to see the book."]],
	}
	await g.talk(ask[k])
	if await g.play(Hands.new({"k": k})) <= 0.0:
		g.loose()
		return
	var then := {
		"lib": [["Norb", "This is Steve. It's all in capitals. It's leaning on the line."], ["Ms. Quill", "Not on Thursdays."], ["Norb", "Steve can't whisper! I've heard him read a MENU!"], ["Ms. Quill", "No, Mr. Plunkett. Steve can't."], ["Ms. Quill", "Mr. Sample can."]],
		"vid": [["Norb", "It's got a star over it. That's the Sheriff."], ["Rory", "No way, man. The Sheriff's got a badge."], ["Norb", "He's learning to tango?"], ["Rory", "John is. He asked if it comes with a second person."]],
		"mot": [["Norb", "\"9:04 PM.\" Who puts the TIME by their name?"], ["Norb", "...Mrs. HENDERSHOT does."], ["Cal", "Never heard of her."], ["Norb", "She's watched our street every night for thirty years!"], ["Cal", "Sounds tiring, man."], ["Cal", "John gets one off."]],
	}
	await g.talk(then[k])
	if not sub().has("seen"): sub()["seen"] = {}
	sub().seen[k] = 1
	Sides.found(g, SIDE.id, GOT[k])
	if many() == 3:
		await g.wait(0.8)
		await g.talk([["Norb", "There isn't a John Sample. There's THREE of him. At least."], ["Norb", "He's who you are, when you'd rather it wasn't you."], ["Norb", "..."], ["Norb", "I know somebody who's been looking for him. He's always out by one."]])
	g.loose()


static func _tell(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "I've found your one."], [COUNT, "Four hundred and... My what?"], ["Norb", "You count the doors going up, and you count them coming back, and you're out by one."], ["Norb", "It's JOHN SAMPLE! 1 Any Street! He's got a library card and a water bill, and there's nobody in him!"], [COUNT, "..."], [COUNT, "Nine years."], ["Norb", "You're welcome."],
		[COUNT, "Then I'll have to open the file."], ["Norb", "What file?"], [COUNT, "If he's nobody, then everything he's signed for belongs to somebody else. I read it out, in public, one item at a time, and I ask whose it is. County rules."], ["Norb", "...ALL of it?"], [COUNT, "Books. Tapes. Room 2. There's a tab for each."], ["Norb", "In front of everybody?"], [COUNT, "Golden Hours has the most chairs."], ["Norb", "..."], ["Norb", "(What have I done?)"]])
	sub()["told"] = true
	people(g.place)
	g.loose()
	Sides.found(g, SIDE.id, "I told him. And now he's going to read it all out, at Golden Hours, and ask whose it is. The whispering. The tango. I've got to stop him.")


# ================================================================ Golden Hours

static func _read(g: Game) -> void:
	var p := g.place
	g.lock()
	_out(p, true)
	g.cam(p.spots.cv_old_in + Vector3(0.4, 0.6, -2.2), 8.0)
	await g.talk([[COUNT, "Item one. A library book. \"How To Whisper.\" Would whoever had it please stand up?"], ["Regular Steve", "..."], ["Norb", "(I've never heard him not say anything before.)"], [COUNT, "Item two. \"So You Want To Tango.\" Volumes one to four."], ["Norb", "(The Sheriff's looking at his boots. They're very shiny. They're DANCING boots.)"],
		[COUNT, "If nobody owns up, it goes in the Post. With a drawing."], ["Morty", "What page?"], ["Norb", "..."], ["Norb", "He's REAL!"], [COUNT, "Who is?"], ["Norb", "John Sample! I've met him! He's a very private PERSON!"], [COUNT, "Then you can help me fill this in."]])
	if await g.play(Form.new()) <= 0.0:
		g.cam_back()
		g.loose()
		return
	await g.talk([[COUNT, "Night watchman. Lives alone. Six foot."], [COUNT, "He sounds nice."], ["Norb", "He is."], [COUNT, "Then I only need him to sign it. In person."], ["Norb", "..."], ["Regular Steve", "I AM JOHN SAMPLE."], ["Sheriff Buckley", "Sit down, Steve. I'm John Sample."], ["Mrs. Hendershot", "Don't be silly, Dale. I'm John Sample."], ["Roberta", "I'm him on the first of the month."], ["Alma", "I'm John Sample at the hairdresser's, dear."], ["Morty", "I'm John Sample! What do I win?"],
		[COUNT, "..."], [COUNT, "That's six."], ["Norb", "He's very popular."], [COUNT, "I was out by one. Now I'm out by five."], ["Norb", "He's LEAVING!"], ["Sheriff Buckley", "He is?"], ["Norb", "He's leaving town. Today, on the bus. All of him. And then you're not out by anything."], [COUNT, "It'd come out even?"], ["Norb", "It'd come out even."], [COUNT, "..."], [COUNT, "I'd have to see him go."]])
	sub()["read"] = true
	g.cam_back()
	people(p)
	g.loose()
	Sides.found(g, SIDE.id, "He's leaving town. I only said it to help. The bus station's next door. Alma's lending him a suitcase.")


# ================================================================ the Number 9

static func _bus(g: Game) -> void:
	var p := g.place
	g.lock()
	_pack(p)
	_out(p, true)
	var b: Vector3 = p.spots.cv_bus
	g.norb.position = p.nearest_free(b + Vector3(4.5, 0, 1.6))
	g.norb.turn(deg_to_rad(50))
	g.cam(b + Vector3(6.0, 0.6, 2.4), 10.0)
	await g.talk([["Virgil", "Number 9, for anywhere else. One passenger. No luggage?"], ["Norb", "He's got a suitcase. There's nothing in it."], ["Mrs. Hendershot", "Well, that's no way to send a man off."]])
	await g.wait(0.4)
	await g.talk([["Roberta", "There's his water money. For wherever it is."], ["Sheriff Buckley", "Volume five. He never did get to it."], ["Norb", "YOU could, Dale. As you."], ["Sheriff Buckley", "I don't know the steps, son."], ["Mrs. Hendershot", "Yes, you do, dear. I can see your kitchen."], ["Sheriff Buckley", "..."],
		["Mrs. Hendershot", "It was only one night a year. Somebody has to watch the street."], ["Norb", "I could do it, Ida. One night. I've got the EYES for it."], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "I'll leave you the thermos."], ["Regular Steve", "thank you, john."], ["Norb", "..."], ["Norb", "Nobody say anything. He did it as himself."],
		["Norb", "I've got his letter here. I was going to put it in. \"I think you're very brave. P.S. It's cold out. Wear the blue one.\""], ["Norb", "...I'm KEEPING it."]])
	var i := await g.ask(["Goodbye, John", "Don't look back", "Send us a postcard"])
	g.hush()
	await g.talk([["Norb", ["Goodbye, John! You were a very good EXAMPLE!", "Don't look back! You haven't got a FACE!", "Send us a postcard! You know how to fill it IN!"][i]]])
	p.remove("sd_sa_case")
	if not p.things.has("sd_sa_bus"): _pack(p)
	Sound.play("horn", -8.0)
	Sound.play("roll", -4.0, 0.6)
	var bus: Node3D = p.things.sd_sa_bus.node
	for q: String in p.folk: if q.ends_with(OFF): p.folk[q].act = "one"
	await _drive(g, bus, bus.position + Vector3(46, 0, 0), 4.5)
	p.remove("sd_sa_bus")
	await g.talk([["Mrs. Hendershot", "He didn't wave."], ["Norb", "He's shy."]])
	await g.wait(0.8)
	await g.talk([[COUNT, "Four hundred and six. ...Four hundred and six."], [COUNT, "It's even. It's the same going up as it is coming back."], ["Norb", "How does it feel?"], [COUNT, "Nine years, I've gone to bed thinking there was somebody out there I'd missed."], [COUNT, "..."], [COUNT, "It's very quiet, isn't it?"]])
	await g.wait(1.2)
	Sound.play("roll", -6.0, 0.6)
	p.put("bus", BUS.x - 60.0, BUS.z, 90, {}, {"id": "sd_sa_bus", "name": "The Number 9", "reach": 0.1, "free": true})
	bus = p.things.sd_sa_bus.node
	await _drive(g, bus, BUS, 3.6)
	await g.wait(0.5)
	var a := p.nearest_free(Vector3(b.x + 9.6, 0, b.z + 1.6))
	var him := p.person(JOHN, a.x, a.z, 270)
	g.cam(a + Vector3(-1.6, 0.4, 0), 7.0)
	for q: String in p.folk: if q.ends_with(OFF): g.face(p.folk[q], him)
	g.face(g.norb, him)
	await g.wait(0.6)
	await g.talk([[JOHN, "Hello. Is this Pudding Falls? I've just moved here."], ["Norb", "What's your name?"], [JOHN, "John."], [JOHN, "John Sample."]])
	await g.wait(1.4)
	await g.talk([[COUNT, "Four hundred and seven."], ["Sheriff Buckley", "Son, you owe the library for a book."], [JOHN, "I only just got here."], ["Norb", "Where do you live?"], [JOHN, "I haven't found anywhere yet. The form said I could put any street."], ["Norb", "..."], ["Norb", "Did you ever write me a letter?"], [JOHN, "No?"], ["Norb", "(He's being careful.)"]])
	g.cam_back()
	g.loose()
	Sides.finish(g, SIDE.id)
	p.drop(JOHN)
	people(p)
	Purse.earn(g, 25, "It was on the seat of the bus. An envelope. \"For the water.\"")


static func _drive(g: Game, bus: Node3D, to: Vector3, secs: float) -> void:
	var from := bus.position
	var t := 0.0
	while t < 1.0 and is_instance_valid(bus) and not bus.is_queued_for_deletion():
		t = minf(1.0, t + g.get_process_delta_time() / secs * (20.0 if g.robot else 1.0))
		bus.position = from.lerp(to, t * t if to.x > BUS.x else 1.0 - (1.0 - t) * (1.0 - t)) # pulling out, or pulling in
		await g.get_tree().process_frame


# ================================================================ whose writing is it?

class Hands extends Mini:
	## His signature, off whatever he's signed, and three notes from the book on the counter. Everybody writes their own way, whoever they say they are.
	## size, slant, how far each letter jumps, how wide apart, whether it's all capitals, and whatever they always add.
	const STYLE := {
		"steve": [38, 0.34, 0.0, 1.05, true, ""], "gus": [25, 0.0, 0.0, 0.95, false, "."], "wanda": [30, 0.24, 2.0, 1.0, false, "heart"],
		"dale": [31, -0.3, 0.0, 1.0, false, "star"], "brad": [34, 0.1, 6.0, 1.15, false, "!!"], "kiran": [23, 0.0, 3.0, 1.4, false, "..."],
		"ida": [20, 0.0, 0.0, 0.92, false, "time"], "quill": [24, 0.2, 0.0, 1.0, false, "line"], "barb": [30, -0.12, 3.5, 1.1, false, "heart"]}
	const ROUND := {
		"lib": {"head": "HIS LIBRARY CARD", "right": "steve", "notes": [["gus", "Gus", "Need more books on eggs"], ["steve", "Regular Steve", "I liked the quiet part"], ["wanda", "Wanda", "Ask Ms. Quill about pie"]]},
		"vid": {"head": "HIS VIDEO CARD", "right": "dale", "notes": [["brad", "Brad", "More dog films bro"], ["kiran", "Kiran", "It was all right"], ["dale", "Sheriff Buckley", "Rewound it. Twice"]]},
		"mot": {"head": "THE MOTEL BOOK", "right": "ida", "notes": [["ida", "Mrs. Hendershot", "Nice towels"], ["barb", "Barb", "Lovely soaps"], ["quill", "Ms. Quill", "Quiet. Thank you"]]}}
	const WRONG := {"gus": "No. Gus writes like he talks. With a period.", "wanda": "No. She'd have put a HEART on it.", "brad": "No. His letters won't sit still.", "kiran": "No. There'd be more of a gap.", "barb": "No. That leans, but there's a heart on it.", "quill": "No. She'd have underlined it."}
	var k := "lib"
	var pick := 1
	var says := "Look at the letters, and not at the name."
	var slips := 0
	var gone := 0.0

	func begin() -> void: k = o.get("k", "lib")

	func step(dt: float) -> void:
		if ended or gone <= 0.0: return
		gone += dt
		if gone > 1.8: end(clampf(1.0 - slips * 0.2, 0.4, 1.0))

	func press() -> void:
		if ended or gone > 0.0: return
		var who: String = ROUND[k].notes[pick][0]
		if who == ROUND[k].right:
			gone = 0.01
			says = "It's the same hand."
			Sound.play("clue")
			return
		slips += 1
		says = WRONG[who]
		Sound.play("tick", -6.0)

	func auto() -> void:
		if gone > 0.0: return
		for i in 3: if ROUND[k].notes[i][0] == ROUND[k].right: pick = i
		press()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 281, 244), Vector2(270, 156))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action_pressed("g_left"): pick = maxi(0, pick - 1)
		elif e.is_action_pressed("g_right"): pick = mini(2, pick + 1)
		elif e is InputEventMouse:
			for i in 3: if spot(i).has_point(mouse_at(e)):
				if gone <= 0.0: pick = i
				if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: press()
		elif Mini.pressed(e): press()
		else: return
		get_viewport().set_input_as_handled()

	## A line of it, in somebody's own hand, no wider than there's room for.
	func write(at: Vector2, s: String, who: String, room: float, big := 1.0) -> void:
		var q: Array = STYLE[who]
		var words := s.to_upper() if q[4] else s
		var px := int(q[0] * big)
		var wide := 0.0
		for c in words: wide += Kit.hand.get_string_size(c, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x * float(q[3])
		if wide > room: px = int(px * room / wide)
		var x := at.x
		var ink := Color("24304e")
		for i in words.length():
			var jump := sin(i * 2.6 + words.length()) * float(q[2])
			draw_set_transform_matrix(Transform2D(Vector2(1, 0), Vector2(-float(q[1]), 1), Vector2(x, at.y + jump)))
			draw_string(Kit.hand, Vector2.ZERO, words[i], HORIZONTAL_ALIGNMENT_LEFT, -1, px, ink)
			x += Kit.hand.get_string_size(words[i], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x * float(q[3])
		draw_set_transform(Vector2.ZERO)
		match str(q[5]):
			"heart":
				for d: float in [-4.0, 4.0]: draw_circle(Vector2(x + 14 + d, at.y - 12), 5, ink)
				draw_colored_polygon(PackedVector2Array([Vector2(x + 5, at.y - 10), Vector2(x + 23, at.y - 10), Vector2(x + 14, at.y + 1)]), ink)
			"star": for i in 5: draw_line(Vector2(x + 14, at.y - 12) + Vector2.from_angle(i * TAU * 0.4 - PI / 2) * 11, Vector2(x + 14, at.y - 12) + Vector2.from_angle((i + 1) * TAU * 0.4 - PI / 2) * 11, ink, 2)
			"time": draw_string(Kit.hand, Vector2(x + 10, at.y), "9:04 PM" if big > 1.2 else "8:52 AM", HORIZONTAL_ALIGNMENT_LEFT, -1, px, ink)
			"line": draw_line(Vector2(at.x, at.y + 9), Vector2(x, at.y + 6), ink, 2)
			_: draw_string(Kit.hand, Vector2(x, at.y), q[5], HORIZONTAL_ALIGNMENT_LEFT, -1, px, ink)

	func _draw() -> void:
		var q: Dictionary = ROUND[k]
		frame(q.head, "Whose writing is it? %s to say" % Controls.key("use") if gone <= 0.0 else "")
		var a := area.position + Vector2(24, 62)
		Solid.table(self, Rect2(a, Vector2(832, 340)), Color("6a5038"))
		Solid.sheet(self, Rect2(a + Vector2(156, 16), Vector2(520, 132)), Color("f2ead2"))
		draw_rect(Rect2(a + Vector2(156, 16), Vector2(520, 30)), Color("a83a34"))
		text(a + Vector2(170, 38), "1 ANY STREET, PUDDING FALLS", 19, Color("f2ead2"), Kit.bold)
		draw_line(a + Vector2(180, 122), a + Vector2(652, 122), Color("8a8474"), 1.5)
		text(a + Vector2(180, 142), "SIGNED", 14, Color("6a6458"), Kit.bold)
		write(a + Vector2(190, 114), "John Sample", q.right, 340.0, 1.5)
		for i in 3:
			var r := spot(i)
			var n: Array = q.notes[i]
			Solid.sheet(self, r, Color("f6f0de") if i == pick else Color("d8d2c0"))
			if i == pick: draw_rect(r.grow(3), UI.GREEN if gone > 0.0 else UI.AMBER, false, 4)
			draw_line(r.position + Vector2(18, 74), r.position + Vector2(252, 74), Color("a8b8c8"), 1.5)
			write(r.position + Vector2(20, 68), n[2], n[0], 190.0)
			middle(r.position + Vector2(135, 136), n[1], 21, Color("5a5448"), Kit.bold)
		draw_rect(Rect2(area.position + Vector2(24, 412), Vector2(832, 54)), Color("1c1f20"))
		middle(area.position + Vector2(440, 447), says, 24, UI.GREEN if gone > 0.0 else UI.TEXT, Kit.hand)


class Form extends Mini:
	## Four things the county knows about him, and four things it doesn't. Whatever he says has to fit all of it.
	const KNOWN := ["Has only ever whispered", "Practices the tango. Asked for \"a second person\"", "Shuts the curtain, and won't look out", "Has never once been seen"]
	const ASKS := [
		["What does he do?", ["Sings opera", "Night watchman", "Cleans windows"], 1, ["\"He whispers. It says so here.\"", "", "\"With the curtain shut?\""]],
		["Who does he live with?", ["A tango teacher", "A brass band", "Nobody"], 2, ["\"Then why'd he ask for a second person?\"", "\"And nobody's heard them?\"", ""]],
		["Why haven't I seen him?", ["You work days", "He's invisible", "He's in the window"], 0, ["", "\"There's no box for that.\"", "\"He won't go NEAR the window.\""]],
		["And how tall is he?", ["Nobody's asked", "Six foot", "It varies"], 1, ["\"I'm asking.\"", "", "\"It's a small box, sir.\""]]]
	var n := 0
	var pick := 0
	var says := "It's got to fit everything he's already got."
	var slips := 0
	var gone := 0.0

	func step(dt: float) -> void:
		if ended or gone <= 0.0: return
		gone += dt
		if gone > 1.8: end(clampf(1.0 - slips * 0.12, 0.4, 1.0))

	func press() -> void:
		if ended or gone > 0.0: return
		if pick != ASKS[n][2]:
			says = ASKS[n][3][pick]
			slips += 1
			Sound.play("tick", -6.0)
			return
		Sound.play("paper", -8.0)
		n += 1
		pick = 0
		says = "He's writing it down." if n < 4 else "That's a whole person."
		if n == 4:
			gone = 0.01
			Sound.play("good", -4.0)

	func auto() -> void:
		if gone > 0.0: return
		pick = ASKS[n][2]
		press()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(494, 132 + i * 62), Vector2(338, 52))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action_pressed("g_up"): pick = posmod(pick - 1, 3)
		elif e.is_action_pressed("g_down"): pick = posmod(pick + 1, 3)
		elif e is InputEventMouse:
			for i in 3: if spot(i).has_point(mouse_at(e)) and gone <= 0.0:
				pick = i
				if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
					press()
					break
		elif Mini.pressed(e): press()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("COUNTY FORM 1. PERSON.", "It has to fit what they've got on him. %s: answer" % Controls.key("use") if gone <= 0.0 else "")
		var a := area.position + Vector2(24, 62)
		Solid.table(self, Rect2(a, Vector2(832, 346)), Color("6a5038"))
		Solid.sheet(self, Rect2(a + Vector2(16, 12), Vector2(430, 322)), Color("f2ead2"))
		var ink := Color("2a2622")
		text(a + Vector2(32, 42), "SAMPLE, JOHN", 25, ink, Kit.bold)
		text(a + Vector2(32, 72), "WHAT WE KNOW", 17, Color("a83a34"), Kit.bold)
		for i in 4: text(a + Vector2(32, 96 + i * 23), KNOWN[i], 17, ink)
		text(a + Vector2(32, 204), "WHAT WE DON'T", 17, Color("a83a34"), Kit.bold)
		for i in 4:
			text(a + Vector2(32, 230 + i * 25), ["Job", "Lives with", "Hours", "Height"][i], 17, Color("6a6458"), Kit.bold)
			draw_line(a + Vector2(130, 234 + i * 25), a + Vector2(424, 234 + i * 25), Color("a8a294"), 1.5)
			if i < n: text(a + Vector2(136, 230 + i * 25), ["Night watchman", "Nobody", "Nights", "Six foot"][i], 21, Color("24304e"), Kit.hand)
		if n < 4:
			middle(a + Vector2(639, 48), "\"%s\"" % ASKS[n][0], 24, UI.AMBER, Kit.bold)
			for i in 3:
				draw_rect(spot(i), Color("2c2622") if i != pick else Color("5a4838"))
				if i == pick: draw_rect(spot(i), UI.AMBER, false, 3)
				middle(spot(i).get_center() + Vector2(0, 8), ASKS[n][1][i], 23, UI.TEXT, Kit.bold)
		draw_rect(Rect2(a + Vector2(0, 352), Vector2(832, 50)), Color("1c1f20"))
		middle(a + Vector2(416, 385), says, 24, UI.GREEN if gone > 0.0 else UI.TEXT, Kit.hand)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_sa_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_sa_notice":
			m.box(Vector3(0, 0.62, 0), Vector3(0.08, 1.24, 0.08), Color("7a5a3c"))
			m.box(Vector3(0, 1.42, 0.02), Vector3(0.66, 0.84, 0.04), Color("6a4a30"))
			m.box(Vector3(0, 1.42, 0.05), Vector3(0.56, 0.74, 0.01), Color("f6f0de"), 0, 0.05)
			m.box(Vector3(0, 1.68, 0.057), Vector3(0.56, 0.17, 0.01), Color("c8402e"), 0, 0.05).say(Vector3(0, 1.68, 0.066), Vector3.ZERO, "FINAL", 0.13, Color("f6f0de"))
			for i in 5: m.box(Vector3(-0.03 if i % 2 == 0 else 0.0, 1.5 - i * 0.075, 0.058), Vector3(0.4 if i % 2 == 0 else 0.46, 0.018, 0.004), Color("5a5650"))
		"sd_sa_mark": # on the ground, by the curb
			m.swept(Vector3(0, 0, 0), 1.3, 0.6)
			for i in 4: m.box(Vector3(-0.4 + i * 0.12, 0.012, 0), Vector3(0.03, 0.01, 0.34), Color("f4f4ee"), 0, 0.05)
			m.at(Vector3(-0.22, 0.014, 0), Vector3(0, 55, 0))
			m.box(Vector3.ZERO, Vector3(0.03, 0.01, 0.6), Color("f4f4ee"), 0, 0.05)
			m.at()
			m.say(Vector3(0.36, 0.02, 0), Vector3(-90, 0, 0), "1?", 0.34, Color("f4f4ee"))
		"sd_sa_case":
			m.soft(Vector3(0, 0.3, 0), Vector3(0.78, 0.54, 0.24), 0.05, Color("8a5a34"))
			for x: float in [-0.24, 0.24]: m.box(Vector3(x, 0.3, 0), Vector3(0.06, 0.56, 0.26), Color("5a3a22"))
			m.bar(Vector3(-0.1, 0.62, 0), Vector3(0.1, 0.62, 0), 0.02, Color("3a2a1c"))
			for x: float in [-0.1, 0.1]: m.bar(Vector3(x, 0.56, 0), Vector3(x, 0.62, 0), 0.016, Color("3a2a1c"))
			m.box(Vector3(0.0, 0.3, 0.125), Vector3(0.26, 0.15, 0.01), Color("f2ead2"), 0, 0.03).say(Vector3(0, 0.3, 0.134), Vector3.ZERO, "J.S.", 0.1, Color("2a2622"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the example, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 15.0
	g.set_hour(15.0, true)
	await g.go("pudding", "porch")
	g.ui.black.color.a = 0.0
	g.ui.fade(0.0, 0.01)
	var p := g.place
	var had := G.cases.duplicate(true)
	G.cases = {}
	if can(p): bad.call("it comes before anybody trusts him")
	G.cases = had
	Sides.put(SIDE.id, Sides.WAITING)
	if not can(p):
		if Streets.STAGE >= 3: bad.call("something it needs isn't there")
		print("ROBOT no such man")
		return
	people(p)
	var there := func(id: String, at: Vector3) -> void:
		var a := p.nearest_free(at)
		if p.path(p.nearest_free(p.spots.porch), a).is_empty(): bad.call("he can't get to %s" % id)
		Sides.nip(g, a)
		_t = 9.0
		tick(g, 0.6)
		if not p.things.has(id): return bad.call("there's no %s" % id)
		if id in ["@Cal", "@Rory", "@Ms. Quill"]: # up to the counter, from his own side of it
			var face: Vector3 = p.things[id].at + Vector3(0, 0, 2.0).rotated(Vector3.UP, p.folk[id.substr(1)].rotation.y)
			Sides.nip(g, p.nearest_free(face))
			tick(g, 0.6)
			_t = 9.0
			tick(g, 0.6)
		if not wants(id): return
		for i in 90: if g.tied(): await g.get_tree().process_frame
		g.norb.rotation.y = atan2(p.things[id].at.x - g.norb.position.x, p.things[id].at.z - g.norb.position.z)
		g.set("_about_for" if "_about_for" in g else "_about_was", 0 if "_about_for" in g else []) # look again, he was just put here
		g._reach()
		if g.near != id: bad.call("the button's for '%s', not %s, %.1f off" % [g.near, id, p.things[id].at.distance_to(g.norb.position)])
	await there.call("sd_sa_notice", Vector3(NOTICE[0], 0, NOTICE[1] + 0.8))
	await s.use("sd_sa_notice")
	if not on("hall"): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	var go := func(k: String, id: String, at: Vector3) -> void:
		if step() != k: return bad.call("it's %s, not %s" % [step(), k])
		g.norb.position = p.nearest_free(p.spots.porch) # what he's told from the other end of town
		if note().hint == "" or not p.things.has(note().at): bad.call("no arrow at %s: %s" % [k, note()])
		await there.call(id, at)
		if not p.things.has(note().at): bad.call("no arrow when he's there, %s" % k)
		await s.use(id)
		if g.busy != 0: bad.call("he's stuck after %s" % k)
	await go.call("hall", "@Roberta", Vector3(152.0, 0, 81.9))
	await go.call("three", "@Cal", p.spots.et_mt_in)
	await go.call("three", "@Ms. Quill", p.things["@Ms. Quill"].at + Vector3(0, 0, 1.4))
	await go.call("three", "@Rory", p.spots.sh_vi_in)
	if many() != 3: return bad.call("he's got %d signatures" % many())
	await go.call("tell", "@" + COUNT, p.things["@" + COUNT].at + Vector3(0, 0, 1.0))
	Sides.nip(g, p.spots.cv_old_in)
	for w: String in ["Roberta", "Mrs. Hendershot", "Regular Steve", "Sheriff Buckley"]:
		if p.folk.has(w + IN): await s.use("@" + w + IN)
		else: bad.call("%s didn't come" % w)
	await go.call("read", "@" + COUNT + IN, p.spots.cv_old_in + Vector3(1.0, 0, -1.4))
	await go.call("bus", "@" + COUNT + OFF, p.spots.cv_bus + Vector3(3.0, 0, 2.2))
	if not over(): return bad.call("he never got away")
	if p.things.has("sd_sa_case") or p.things.has("sd_sa_bus"): bad.call("he left his things")
	await there.call("@" + JOHN, p.spots.cv_bus + Vector3(2.4, 0, 1.6))
	for i in 5: await s.use("@" + JOHN)
	if got().size() != 10: bad.call("his page has %d lines" % got().size())
	for k: String in SIGNED: # by hand: every wrong one, and then the right one
		var m := Hands.new({"k": k})
		m.begin()
		for i in 3:
			m.pick = i
			if m.ROUND[k].notes[i][0] != m.ROUND[k].right: m.press()
		if m.slips != 2 or m.gone > 0.0: bad.call("anybody's writing will do, at %s" % k)
		m.auto()
		if m.gone <= 0.0: bad.call("the right one doesn't count, at %s" % k)
		m.free()
	var f := Form.new()
	for q: Array in f.ASKS:
		for i in 3:
			f.pick = i
			if i != q[2]: f.press()
		f.pick = q[2]
		f.press()
	if f.slips != 8 or f.gone <= 0.0: bad.call("the form's no good")
	f.free()
	print("ROBOT 1 Any Street")
	G.extra.erase("sides")
