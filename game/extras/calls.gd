class_name PhoneIn
extends RefCounted
## SPOILERS. Messages on his answering machine (it lives in uptown.gd, by the basement stairs). Besides whoever's only ringing for a chat, there
## are people whose case he has closed (BACK), and now and then somebody with a new one: a case with "client": {..., "call": [what they
## say]}. That one isn't in The Files until he's played it. The light blinks when there's something on it.
##
## Nobody ever talks about a thing he hasn't done: BACK goes by closed cases, and the chat by who he's met or where he has been.
## Mom gives him her old machine once he's closed a few, if he hasn't bought one.
##
## Extras.box("calls"): "back" {case: 1} the ones who've called back, "next" when somebody may call about a new case.

const GIVEN := 6 # closed cases, and then the machine's his
const REST := 700.0
const NAMES := {"A Man's Voice": "c8b8a8", "A Recording": "a8b8c8"}
const NEWS := {"calls": {"when": ["card", GIVEN], "in": "basement", "thing": "up_machine", "say": ["Mom's old answering machine", "It's by the stairs, and the light's blinking. It's his now. She's never liked the way it says her name."], "c": "ff7060"}}

## Who calls back once a case is closed, and what they say. With "unless", another case that would make it untrue.
const BACK := [
	["pie", "Wanda", "It's Wanda, sugar. I left number forty-one out on the counter last night, with two forks. He used them both. I don't know if that's sweet, or if I should call somebody."],
	["loaf", "Mom", "Hi, hon. The frozen food man called again. I said it's only beef and an onion. He said, \"It's never only beef.\" So I gave him your aunt's recipe. That'll teach him."],
	["tenders", "Wanda", "Sugar, have you seen Dot's sign? \"One bag each.\" And then it says my name, in brackets. In brackets. I'm not upset. I'm parked across from it."],
	["fedora", "Kiran", "Hey, man. It's Kiran. A guy brought his fedora back. He said it falls down over his eyes. I told him that's how you know it's working."],
	["ducks", "Sheriff Buckley", "Norbert, it's Sheriff Buckley. I've had nine calls about the sky. They all say, \"I looked up, and there's a duck.\" What do you want me to do, son? It's up there legally."],
	["mayor", "Sheriff Buckley", "Norbert. The mayor blew over in the wind. We've leaned him on the flagpole. I'll be honest, he's never looked more patriotic.", {"unless": "vote"}],
	["birds", "Kiran", "It's Kiran. Gerald landed on my car, and then he ran out of battery. I've got him on a charger, man. He's looking at me."],
	["star", "Wanda", "Barb's been in, sugar. She read the star, and she read what it said. Then she ordered one of everything. She says that isn't \"all.\" She's got me there."],
	["numbers", "Mrs. Hendershot", "It's Ida, dear. There were six boxes of prunes out on Maple Street, and now there are five. I'm not accusing anybody. I'm only asking how you've been feeling."],
	["crunch", "Brad", "Bro. It's nobody you know. Tender 407. It was only crunchy on ONE side, bro. I had to tell somebody, and I can't tell my followers."],
	["ranch", "Gus", "It's Gus. ...She got the coat cleaned. ...Looks good on her. ...Yep."],
	["gator", "Duke", "It's Duke. Linda fixed a toilet on Butter Street last night, from underneath. The lady sent her a thank-you card. Linda's eaten it. She was touched."],
	["knock", "Mr. Underhill", "It's Mr. Underhill, from below. You were very quiet last night. I lay there waiting for it. ...I wonder if you'd mind dropping something."],
	["gasman", "Sheriff Buckley", "This isn't anybody, son. I'm only calling to say that it might not have been swamp gas. ...That's all. This isn't anybody."],
	["tenderwar", "Hank", "It's Hank. Tammy's sign says my nuggets are a crime. She's dotted the \"i\" with a heart. So now I've got to do something terrible to her sign."],
	["hoa", "Marjorie", "This is Marjorie, from below the street. Your roots are down to four inches. That's within the bylaws. ...I haven't got anything else to say. I'd like that noted."],
	["cl_dollar", "Marlene", "It's the bank, dear. A man's brought a pen back. He said he'd only wanted to borrow it. That was in 1988. I've let him off the interest."],
	["cl_sale", "Some Kid", "Hi! It's me! Boulder knows his NAME! I say, \"Boulder,\" and he doesn't do anything, but you can tell he KNOWS!"],
	["cl_street", "Roberta", "It's Roberta, hon. Number 16 would like a streetlight. I said he'd have to come in and sign for it. He says he's a bit shy. He sounds just like you used to."],
	["cl_polite", "Brad", "Bro, she's left another one. It just says, \"Page 40.\" I haven't put anything up yet, bro. I was only THINKING about it."],
]

const CASES := [
	{"id": "cl_noon", "from": 3, "turn": 10, "sticker": "donut", "tell": 1, "proves": [1, 2], "title": "The Usual Bench",
		"client": {"who": "Lyle", "rank": 2, "pay": 12, "for": "For listening, all that time", "after": "cl_dollar",
			"call": [["A Man's Voice", "...It's me. I've got the machine again. That's all right."], ["A Man's Voice", "I was on the bench at noon, outside the bank. I'd made two. I've eaten both of them every day this week."],
				["A Man's Voice", "If you'd rather I didn't, just say so, and I'll only make the one."], ["Norb", "I don't know who that is."], ["Norb", "And he doesn't know who I am. He's got the wrong number."], ["Norb", "There's a man sitting on a bench, and nobody's told him."]]},
		"lead": "A man's been leaving messages on my machine. They aren't for me. Every day at noon, he sits on a bench outside First Pudding Savings with two sandwiches, and nobody comes.",
		"stops": [
			{"at": "cl_seat", "place": "up_town", "hint": "Start with the bench. It's outside First Pudding Savings, in Upper Pudding.", "no": "That's crumbs, dear. I've got a brush for those.", "got": "Two sandwiches. One's had its crusts cut off. There's hair on the bench, all of it a quarter of an inch.",
				"talk": [["Norb", "There's wax paper in the trash. It's two sandwiches. One of them's had the crusts cut off."], ["Norb", "You don't do that for yourself. You do that for somebody who makes you nervous."], ["Norb", "And there's hair on the seat. It's brown, and gray, and red. It's all a quarter of an inch long."], ["Norb", "Either he's a very strange dog, or he cuts it for a living."]]},
			{"at": "up_mirror", "place": "up_town", "hint": "Somebody who goes to work covered in other people's hair. Lyle's barber shop is on the same street as the bank. Look by his mirrors.", "got": "It's Lyle. There's a phone number on his mirror, in shaving soap. It ends in a 1. His 1s look like 7s.",
				"talk": [["Norb", "There's a phone number on the mirror. It's in shaving soap. It's mine."], ["Norb", "No, it isn't. Mine ends in a 7. That's a 1. He puts a little hat on them."], ["Norb", "So he wrote it down right, and he's been reading it wrong ever since."], ["Norb", "There was a heart next to it. He's tried to wipe it off. You can't, with soap. It only gets bigger."], ["Norb", "I could tell him. He's right there, with a comb."], ["Norb", "But then he'd know who's been listening. A man can't sit under the scissors of a man who knows that."]]},
			{"at": "phone", "place": "pudding", "hint": "Whose number ends in a 1? There's a phone book by my mother's telephone, upstairs in the living room.", "got": "The number that Lyle wrote down is First Pudding Savings.",
				"talk": [["Norb", "Same as mine, but with a 1. Here it is. \"FIRST PUDDING SAVINGS.\""], ["Norb", "He hasn't been calling a person. He's been calling a bank."], ["Norb", "Nobody cuts the crusts off for a bank."]]}],
		"at": "@Marlene", "place": "up_town", "hint": "Somebody answers the phone at First Pudding Savings. There's only one person who works there. And it only matters at noon.", "hours": [12.0, 13.0], "wait": 12.0, "early": "He sits out there at noon. So that's when I've got to ask who's sitting in here.",
		"talk": [["Norb", "Do you get many calls, Marlene?"], ["Marlene", "No, dear. I sit by it at lunchtime. I don't like to go out, in case."], ["Norb", "In case of what?"], ["Marlene", "In case it rings, dear. That's all anybody wants from one."]],
		"q": ["Somebody's casing the bank, at lunch", "He has been calling you. He got me", "He's in love with the building"], "right": 1,
		"wrong": ["He'd be very welcome, dear. It'd be somebody to talk to.", "", "It's a handsome door. But I don't think he'd bring it a sandwich."],
		"after": [["Norb", "It's Lyle. His ones look like sevens. He's been telling it all to my machine."], ["Marlene", "Telling what, dear?"], ["Norb", "He's right outside, every day, at noon. He makes two. He cuts the crusts off yours."], ["Marlene", "..."],
			["Marlene", "I've sat by that telephone since March."], ["Norb", "He's been sitting by the door."], [null, "tick"], ["Marlene", "Do you have the time, Mr. Plunkett?"], ["Norb", "It's..."], ["Marlene", "It's time, dear. The bank's shut."]],
		"truth": "Lyle was on the bench, waiting for Marlene. Marlene was by the phone, waiting for Lyle. They were thirty feet apart. They were both being careful not to miss each other.",
		"end": "Lyle's written the number out again, very neatly. He still calls mine now and then. He says he'd gotten used to telling me things. There were twelve dollars under my door. \"FOR THE LISTENING.\"",
		"post": ["BANK SHUTS FOR LUNCH", "It's the first time since it opened", "First Pudding Savings will now close every day at noon, for an hour. The notice on the door gives the reason as \"egg salad.\""]},

	{"id": "cl_ring", "from": 3, "turn": 12, "sticker": "broadcast", "tell": 1, "title": "It Rings At Two",
		"client": {"who": "Dot", "rank": 3, "pay": 16, "after": "pump",
			"call": [["Dot", "It's Dot. You know there's no pump four. Well, it's ringing."], ["Dot", "It goes off every day at two. It goes for a minute, and it quits. People hear it, and they put the hot dog back."], ["Dot", "I'll pay you to make it stop. Or find out what it wants. I'm not proud."], ["Norb", "A gas pump's getting calls. I didn't get a call for nine years."]]},
		"lead": "Something's ringing out behind the Gulp 'n' Go, every day at two, right where there's no pump four. It's putting people off the hot dogs. Dot wants it to stop.",
		"stops": [
			{"at": "pump4", "place": "pudding", "hint": "Pump four's around the back of the Gulp 'n' Go, on Gravy Boulevard. Find out what's ringing in it.", "no": "I know there's a wire. I trip on it.", "got": "It isn't the pump. There's a wire that goes past it and along the wall, to something under a tarp.",
				"talk": [["Norb", "I've knocked on it. I've put my ear on it. It's a pump."], ["Norb", "But there's a wire. It goes right by, along the wall, and under that tarp."], ["Norb", "That tarp's the shape of a man standing very still."]]},
			{"at": "cl_booth", "place": "pudding", "hint": "It rings at two in the afternoon. I'll be next to that tarp at two, around the side of the Gulp 'n' Go, and I'll pick it up.", "hours": [14.0, 15.5], "wait": 14.0, "early": "Dot said two o'clock. I'd have to stand here until then.", "got": "There's an old pay phone under the tarp. At two, somebody calls it. It isn't a somebody.",
				"talk": [["Norb", "It's a pay phone. There's a nest in it. Nobody's home."], [null, "ring"], ["Norb", "...Plunkett."], ["A Recording", "Hello. This is the telephone company. Our records show that this phone was taken out in 1999."], ["A Recording", "If this phone has been taken out, please press one."], ["Norb", "..."], ["A Recording", "Thank you for holding."]]}],
		"at": "@Dot", "place": "pudding", "hint": "Tell Dot what it wants. If she isn't at the Gulp 'n' Go, on Gravy Boulevard, she'll be somewhere along Maple Street.",
		"talk": [["Dot", "Did you pick it up?"], ["Norb", "I did."], ["Dot", "What's it want?"]],
		"q": ["It's a ghost. He's out of dimes", "It wants to know if it's still there", "It's the gas. It's lonely"], "right": 1,
		"wrong": ["I'd have lent him one.", "", "So's the hot dog. It doesn't call people."],
		"after": [["Norb", "It's the phone company. They call it every day, to ask if it's been taken out."], ["Dot", "It was supposed to be. Fella came in '99. He had a slush, and he went home."], ["Norb", "If you'd ever picked up and pressed one, it would've stopped."], ["Dot", "Nineteen years?"], ["Norb", "It says please."], ["Dot", "..."],
			["Dot", "Did you press it?"], ["Norb", "It thanked me for holding. I couldn't."], ["Dot", "..."], ["Dot", "Well. Put the tarp back. It'll get cold."]],
		"truth": "The phone company's been calling a pay phone since 1999, to ask whether it's there. Nobody ever picked up, so they never found out. If they'd let it ring a bit longer, I think it would've said something.",
		"end": "Dot has her lunch out by the tarp now, at two. She doesn't pick it up. She says it's nice that somebody checks.",
		"post": ["PHONE STILL THERE", "It's been asked every day", "A pay phone beside the Gulp 'n' Go has been called daily for nineteen years by the telephone company, to confirm that it's gone. \"We thank customers for their patience,\" said a recording."]},
]

const SEAT := Vector3(35.4, 0, 17.0)
const BOOTH := Vector3(38.35, 0, 56.0)


static func box() -> Dictionary: return Extras.box("calls")


static func back() -> Dictionary:
	if not box().get("back") is Dictionary: box()["back"] = {}
	return box()["back"]


static func every() -> Array: return CASES.map(func(c: Dictionary) -> Dictionary: return Cases.find(c.id))


## The next one with something for him to do, if he's heard of enough. One at a time, like the ones at the door.
static func job() -> Dictionary:
	if G.seconds < float(box().get("next", 0.0)): return {}
	var l := every()
	if l.any(func(c: Dictionary) -> bool: return Clients.sub("known").has(c.id) and not Clients.done(c.id)): return {}
	l = l.filter(func(c: Dictionary) -> bool: return not Clients.sub("known").has(c.id) and Clients.at(c.id) == 0 and Standing.rank() >= int(c.client.rank) and G.chapter >= int(c.from) and Clients.done(c.client.after))
	return {} if l.is_empty() else l[0]


## Somebody whose case is closed, and who hasn't called about it yet.
static func thanks() -> Array:
	for q: Array in BACK:
		if back().has(q[0]) or not Clients.done(q[0]) or G.follow == q[0]: continue
		if q.size() > 3 and Clients.done(q[3].unless): continue
		return q
	return []


static var trying := false # the robot, in its own test. Any other time nobody calls it


static func waiting() -> int: return 0 if Game.me.robot and not trying or Uptown.num("machine") == 0 else (0 if job().is_empty() else 1) + (0 if thanks().is_empty() else 1)


## Whether somebody who's only calling for a chat can say what they say: he's met them, or been there.
static func true_(q: Array) -> bool:
	match str(q[0]):
		"Kiran": return Clients.done("fedora") or G.did("been_mall")
		"Lonesome Lou": return Clients.done("squeeze") or Clients.done("forecast") or Clients.done("deadair")
		"Odell", "Marlene", "Gladys": return G.did("been_up_town")
		"Somebody At The Door": return Uptown.num("inn") > 0
		"The Navigator": return Uptown.num("van") > 0
		"Duke": return Clients.done("gator")
	return true


## What's on it, for uptown.gd to play: what's said, oldest first, and the new case if there is one.
static func take() -> Dictionary:
	var out := {"say": [], "job": {}}
	var q := thanks()
	if not q.is_empty():
		back()[q[0]] = 1
		out.say.append([[q[1], q[2]]])
	out.job = job()
	if not out.job.is_empty(): out.say.append(out.job.client.call)
	return out


## He's heard it, so it's his.
static func heard(g: Game, c: Dictionary) -> void:
	Clients.sub("known")[c.id] = 1
	Clients.sub("told")[c.id] = 1
	Pace.sub("off")[c.id] = 1
	box()["next"] = G.seconds + REST
	Track.pick(c.id)
	Sound.play("clue")
	g.ui.toast("Case opened: " + c.title, c.lead, UI.AMBER)
	Pace.look_round(g.story)
	G.save()


static func people(p: Place) -> void:
	if p.key == "basement" and Uptown.num("machine") == 0 and G.hero == "Norb" and G.special == "" and Cases.closed() >= GIVEN and Pace.open("calls"):
		Uptown.put("machine", 1)
		Uptown.put("since", G.seconds - 390.0)
		Uptown._machine(p)
	if p.key == "up_town": Clients._keep(p, "cl_seat", (Clients.on("cl_noon") or Clients.at("cl_noon") < 0) and not p.things.has("cl_bench"), SEAT, "A bench", "Somebody's worn a dip in it. There's room for one more.", "bench")
	if p.key == "up_town": _noon(p)
	if p.key == "pudding":
		var there := Clients.on("cl_ring") or Clients.at("cl_ring") < 0
		var open_ := Clients.at("cl_ring") > 1 or Clients.at("cl_ring") < 0 # he's had the tarp up
		if p.things.has("cl_booth") and p.get_meta("cl_open", false) != open_: p.remove("cl_booth")
		p.set_meta("cl_open", open_)
		if there and not p.things.has("cl_booth"): p.put("cl_booth", BOOTH.x, BOOTH.z, 90, {"open": open_}, {"id": "cl_booth", "name": "Something under a tarp", "look": "It's a pay phone. It's been asked if it's here. It's said nothing." if open_ else "It's holding very still. So am I. One of us is better at it."})
		elif not there and p.things.has("cl_booth"): p.remove("cl_booth")


## From noon till one, he's on the bench, as soon as Norb's had a look at it by himself. Once somebody's told her, so is she.
const BENCHED := {"Lyle": -0.45, "Marlene": 0.45}

static func benched(w: String) -> bool:
	return G.hour >= 12.0 and G.hour < 13.0 and (Clients.at("cl_noon") < 0 or w == "Lyle" and Clients.on("cl_noon") and Clients.at("cl_noon") > 0)


static func _noon(p: Place, seen := false) -> void:
	for w: String in BENCHED:
		if not p.things.has("cl_seat") or not is_instance_valid(p.folk.get(w)): continue
		var q: Person = p.folk[w]
		if benched(w) == q.has_meta("noon"): continue
		var home: Array = Uptown.STAND[w]
		var to := SEAT + Vector3(BENCHED[w], 0, 0.05) if benched(w) else Vector3(home[0], 0, home[1])
		if seen and not (Traffic.out_of_sight(Game.me, q.position, 60.0) and Traffic.out_of_sight(Game.me, to, 60.0)): continue
		q.position = to
		p.things["@" + w].at = to
		q.turn(0.0 if benched(w) else deg_to_rad(home[2]), true)
		q.pose = "sit" if benched(w) else "stand"
		if benched(w): q.set_meta("noon", true)
		else: q.remove_meta("noon")


## The first time, he gets to see it.
static func _both(g: Game) -> void:
	box()["both"] = 1
	g.lock()
	await g.ui.fade(1.0, 0.6)
	_noon(g.place)
	g.cam(SEAT + Vector3(0, 0.8, 0), 6.0)
	await g.ui.fade(0.0, 0.8)
	await g.talk([["Lyle", "I made two."], ["Marlene", "I know, dear. I've been told."], ["Lyle", "I cut the crusts off."], ["Marlene", "..."], ["Marlene", "I like the crusts."]])
	await g.ui.fade(1.0, 0.6)
	g.cam_back()
	await g.ui.fade(0.0, 0.6)
	g.loose()


static func use(s: Story, id: String) -> bool:
	var w := id.trim_prefix("@")
	if not BENCHED.has(w) or s.g.place.key != "up_town" or not s.g.place.folk.has(w) or not s.g.place.folk[w].has_meta("noon") or s.case_at(id) != "": return false
	var open_ := Clients.on("cl_noon")
	var k := "said_%s_%s" % [w, int(G.cases.get("cl_noon", 0)) if open_ else "after"]
	if box().has(k) and not open_: return false
	box()[k] = 1
	if open_ and int(G.cases.get("cl_noon", 0)) < 2: await s.g.talk([["Norb", "Is this seat taken?"], ["Lyle", "It's for somebody."], ["Norb", "Who?"], ["Lyle", "She's running late."], ["Norb", "How late?"], ["Lyle", "...March."]])
	elif open_: await s.g.talk([["Norb", "Lyle. If somebody'd gotten a number wrong. Would he want to know?"], ["Lyle", "Is he happy?"], ["Norb", "He's got two sandwiches."], ["Lyle", "Then I'd let him finish, friend."], ["Norb", "(I'd better tell the OTHER one.)"]])
	elif w == "Lyle": await s.g.talk([["Lyle", "She likes the crusts."], ["Norb", "You've been cutting them off since March."], ["Lyle", "I kept them. I've got a bag."]])
	else: await s.g.talk([["Norb", "Who's watching the money?"], ["Marlene", "It's a dollar twelve, dear. It's yours. We can see it from here."]])
	return true


## He's had the tarp up, so now it's only half on.
static func moved(s: Story, id: String) -> void: if id == "cl_ring" and s.g.place != null and s.g.place.key == "pudding": people(s.g.place)


## The light on it goes on and off.
static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	if g.place.key == "up_town" and G.hero == "Norb" and g.busy == 0:
		_t -= dt
		if _t <= 0.0:
			_t = 1.0
			if Clients.at("cl_noon") < 0 and not box().has("both") and benched("Marlene") and g.place.things.has("cl_seat") and not g.tied() and g.ui.over.get_child_count() == 0 and not g.robot: await _both(g)
			else: _noon(g.place, true)
			if Clients.on("cl_noon") and Clients.at("cl_noon") == 0 and int(G.hour) == 12 and not box().has("napkin") and g.place.inside < 0 and g.norb.position.distance_to(SEAT) < 5.0:
				box()["napkin"] = 1
				g.bark("It's noon, and there's nobody. There's a napkin on the seat. \"Back in five minutes. Please don't go.\"")
	if g.place.key != "basement" or not g.place.things.has("up_machine"): return
	var n: Node3D = g.place.things["up_machine"].node
	if not is_instance_valid(n) or not n.has_node("blink"): return
	(n.get_node("blink") as Node3D).visible = Uptown.waiting() > 0 and fposmod(Time.get_ticks_msec() / 1000.0, 1.3) < 0.7


static func verb(id: String) -> String: return {"cl_seat": "Look over the bench", "cl_booth": "Look under the tarp"}.get(id, "")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "cl_booth": return false
	m.size = Vector3(0.7, 1.9, 0.6)
	if not o.get("open", false): # it could be anything. It could be a man standing very still
		m.soft(Vector3(0, 1.72, 0), Vector3(0.5, 0.3, 0.44), 0.13, Color("4a7a9a")).soft(Vector3(0, 1.1, 0), Vector3(0.68, 1.2, 0.58), 0.12, Color("44708e")).soft(Vector3(0.03, 0.3, 0), Vector3(0.82, 0.62, 0.7), 0.1, Color("4a7a9a"))
		for k in 4: m.bar(Vector3(-0.26 + k * 0.17, 1.55, 0.27), Vector3(-0.32 + k * 0.21, 0.08, 0.36), 0.02, Color("3a6280"))
		m.bar(Vector3(-0.35, 1.18, 0.3), Vector3(0.35, 1.12, 0.3), 0.014, Color("e8d8a0"))
		return true
	m.box(Vector3(0, 0.62, 0), Vector3(0.12, 1.24, 0.12), Color("8a9094"))
	m.box(Vector3(0, 1.32, 0.02), Vector3(0.42, 0.62, 0.3), Color("3a5a8a"), 0, 0.02).box(Vector3(-0.1, 1.36, 0.18), Vector3(0.09, 0.4, 0.05), Color("1c1c20")).box(Vector3(0.09, 1.4, 0.175), Vector3(0.17, 0.2, 0.02), Color("c8ccd0"))
	m.soft(Vector3(0, 1.62, -0.02), Vector3(0.66, 0.2, 0.52), 0.08, Color("4a7a9a")).soft(Vector3(-0.27, 0.98, -0.02), Vector3(0.16, 1.4, 0.5), 0.06, Color("44708e")).soft(Vector3(0.1, 1.2, -0.22), Vector3(0.62, 0.9, 0.1), 0.05, Color("44708e"))
	m.bar(Vector3(0.28, 1.6, 0.2), Vector3(0.3, 0.9, 0.24), 0.012, Color("e8d8a0"))
	return true


static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED: calls, %s" % what)
	var was := [box().duplicate(true), G.cases.duplicate(), Extras.box("clients").duplicate(true), Extras.box("uptown").duplicate(true), G.cred, G.follow, G.chapter]
	for q: Array in BACK:
		if Cases.find(q[0]).is_empty(): bad.call("no case %s" % q[0])
	trying = true
	box().clear()
	Extras.box("clients").clear()
	G.cases.clear()
	G.cred = 500
	G.chapter = 7
	G.follow = ""
	g.robot = false
	if not thanks().is_empty() or not job().is_empty(): bad.call("somebody's calling about something that never happened")
	Uptown.put("machine", 1)
	G.cases["pie"] = -1
	var t := take()
	if t.say.size() != 1 or t.say[0][0][0] != "Wanda" or not thanks().is_empty(): bad.call("Wanda doesn't call back once")
	for c: Dictionary in every():
		if job().get("id", "") == c.id: bad.call("%s calls before its time" % c.id)
		G.cases[c.client.after] = -1
		box()["next"] = 0.0
		if job().get("id", "") != c.id: bad.call("%s never calls" % c.id)
		if Clients.known(c.id): bad.call("%s is in The Files, and he hasn't played it" % c.id)
		await g.go("basement", "stairs", 0.0, true)
		g.ui.fade(0.0, 0.01)
		g.robot = true
		await g.story.use("up_machine")
		g.robot = false
		if not Clients.sub("known").has(c.id) or G.follow != c.id: bad.call("%s was played, and isn't open" % c.id)
		G.cases[c.id] = -1
	g.robot = true
	G.cases["cl_noon"] = -1
	await g.go("up_town", "in", 0.0, true)
	g.ui.fade(0.0, 0.01)
	for h: float in [12.3, 14.0]:
		g.set_hour(h, true)
		Extras.people(g.place)
		for w: String in BENCHED: if (g.place.folk[w].position.distance_to(SEAT) < 1.0) != (h < 13.0): bad.call("%s is in the wrong place at %.1f" % [w, h])
		if h < 13.0:
			await _both(g)
			for w: String in BENCHED: if not await use(g.story, "@" + w): bad.call("%s has nothing to say on the bench" % w)
	for q: Array in BACK: G.cases[q[0]] = -1
	for i in BACK.size() + 2: take()
	if back().size() < BACK.size() - 1: bad.call("only %d of %d ever call back" % [back().size(), BACK.size()])
	trying = false
	g.robot = true
	G.extra["calls"] = was[0]
	G.cases = was[1]
	G.extra["clients"] = was[2]
	G.extra["uptown"] = was[3]
	G.cred = was[4]
	G.follow = was[5]
	G.chapter = was[6]
	await g.go("basement", "room", 0.0, true)
	g.ui.fade(0.0, 0.01)
