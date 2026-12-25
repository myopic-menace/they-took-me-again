class_name Homes
extends RefCounted
## SPOILERS. Teaspoon Court. Seven houses, and he's going to look in every one, because he's the Neighborhood Watch.
## Everybody's out. Some of them come back. There's a secret in each, and a card with a night of the week on it, and
## the six cards open Number 7, where nobody lives. It's the real Neighborhood Watch, and it's been watching him:
## six neighbors, taking turns, since the week his dad didn't come home. And he's on the rota himself. He never knew.
##
## The map is hm_places.gd, the props hm_props.gd, the small games hm_minis.gd, and what
## there is to do there afterwards hm_reports.gd. It remembers things in Extras.box("homes"):
## open_<home>, done_<home>, seen_<thing>, swap, jail, tick, home (the jogger's), log, treats.

const FACTS := [["hm_court", "Seven houses. I know what day every one of them puts its trash out. That's not SPYING. That's Thursday."], "It takes a parrot about a month to learn a word. It takes it one DAY if it's a bad one."]
const HOMES := {
	"pet": {"n": 1, "who": "The Petersons", "front": Vector3(12.0, 0, 16.0), "door": Vector3(10.5, 0, 14), "night": "TUE", "no": 8,
		"how": "Two brothers. Two front doors. Two mats. They're never both IN.", "found": "They've each got a card from their mom. It's the same card."},
	"cop": {"n": 2, "who": "Sheriff Buckley", "front": Vector3(28.5, 0, 16.0), "door": Vector3(28.5, 0, 14), "night": "MON", "no": 3,
		"how": "He's at work till late. He'll have an ALARM. I've got to watch my feet.", "found": "He's only ever arrested one man. It's HIM."},
	"qui": {"n": 3, "who": "Ms. Quill", "front": Vector3(44.5, 0, 16.0), "door": Vector3(44.5, 0, 14), "night": "WED", "no": 1,
		"how": "She's at the library. She's got a parrot. No RUNNING.", "found": "She's in a band. She's the LOUD one."},
	"led": {"n": 4, "who": "Lady With A Leash", "front": Vector3(11.5, 0, 36.0), "door": Vector3(11.5, 0, 34), "night": "THU", "no": 6,
		"how": "She's out. The dog isn't. There's no dog. Mind the DOG.", "found": "There was a dog. Then there wasn't. Then there was."},
	"jog": {"n": 5, "who": "???", "front": Vector3(27.6, 0, 36.0), "door": Vector3(27.5, 0, 34), "night": "FRI", "no": 2,
		"how": "Nobody's been in since 2015. The door's open. It can't SHUT.", "found": "It's the Jogging Man's. He's forgotten which one's his."},
	"kid": {"n": 6, "who": "Some Kid (and his mom)", "front": Vector3(42.5, 0, 36.0), "door": Vector3(42.5, 0, 34), "night": "SAT", "no": 5,
		"how": "He's out. His mom's IN. She's vacuuming. She can't hear. She can SEE.", "found": "He's got a board. It's about ME."},
	"sev": {"n": 7, "who": "NOBODY", "front": Vector3(58.5, 0, 16.0), "door": Vector3(58.5, 0, 14), "night": "SUN", "no": 0,
		"how": "Nobody lives there. I've ALWAYS said so. It wants six numbers.", "found": "It was never empty."},
}
const ORDER := ["pet", "cop", "qui", "led", "jog", "kid"]
const WEEK := ["MON", "TUE", "WED", "THU", "FRI", "SAT"]
const PLACES := {"hm_court": {"door": "in", "out": "hm_out", "zoom": 11.5, "notes": [[12, 10, "1. BOTH Petersons"], [29, 10, "2. The LAW"], [44.5, 10, "3. Shh"], [59, 10, "7. NOBODY"], [12, 30, "4. (dog)"], [28.5, 30, "5. ???"], [45.5, 30, "6. The kid"]]}}
const HATS := [["watchfedora", "The Night Watchman", "There's a flashlight on the front, and a badge on the band. It says \"SUNDAYS\".", "won"]]
const MEDALS := {"hm_watch": ["Good Neighbor", "Seven doors. I only got stuck in ONE.", "See inside every house on Teaspoon Court."],
	"hm_street": ["The Man In The Hat", "Eight reports. I solved EVERY one. One of them was me.", "Close all eight Neighborhood Watch reports."],
	"hm_keys7": ["Seven Keys", "I minded SIX houses. Somebody's been minding mine.", "Mind all six houses for the Watch, with two stars or more."]}
const NAMES := {"Dewey": "a8e08a", "Some Kid's Mom": "f0b8c8"}
const FACES := {"Dewey": ["hm_parrot", 1.45, 0.62]}
const LOOKS := {"Some Kid's Mom": {"skin": "e8b898", "hair": "a85a2a", "hair_style": "bun", "top": "d88aa0", "legs": "4a5a7a", "apron": "f0ece0", "tall": 0.98}}
const LANE := Vector3(54.0, 0, 35.2) # in town, by the sign
const TIMED := ["pet", "cop"] # whoever lives there comes back
const CANS := [Vector3(28.5, 0, 12.3), Vector3(26.5, 0, 10.2), Vector3(30.4, 0, 10.8)]
## What's the same on both sides of No. 1, and what isn't.
const PAIRS := {
	"couch": ["A gray couch. Two cushions. One dent.", "The same couch. The same DENT. How do you get the same DENT?", ""],
	"tv": ["It's on. Channel six. Somebody's cooking.", "It's on. Channel six. They watch the same show, at the same time, through a WALL.", ""],
	"clock": ["Ten past three.", "Seven minutes past three.", "One's three minutes ahead. They've LEFT it. So one of them was born first. By three minutes. And he's never said."],
	"plant": ["A plant. It's thirsty.", "It's plastic. The soil's wet. He WATERS it.", "One of them's real, and one of them's plastic. He couldn't keep his alive. So he's been watering a plastic one, so his brother won't worry."],
	"bed": ["A bed. Hospital corners. There's a dent in the pillow. A small one. With EARS.", "A bed. There's a bear in it. He's got a tie on.", "There's only one BEAR. It goes back and forth. They SHARE him."],
}

static var _in := "" # which house he's in
static var _left := 0.0 # till somebody's back
static var _owner := "" # who came back
static var _stay := 0.0
static var _noise := 0.0
static var _rattle := 0.0
static var _feed := 0.0
static var _hum := 0.0
static var _lap := 0


static func at(k: String) -> int:
	return int(Extras.box("homes").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("homes")[k] = n


static func by(gentle: float, regular: float) -> float:
	return Workshop.by(gentle, regular)


static func cards() -> int:
	return ORDER.filter(func(k: String) -> bool: return at("done_" + k) > 0).size()


static func medal(id: String) -> bool:
	return id == "hm_keys7" and at("seventh") > 0 or id == "hm_watch" and at("done_sev") > 0 or id == "hm_street" and at("report") == HmReports.REPORTS.size()


static func say(s: Story, lines: Array) -> void:
	await Workshop.say(s, lines)


static func place(key: String, p: Place) -> void:
	if key == "hm_court": HmPlaces.court(p)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	return HmProps.prop(kind, m, o)


## For the pictures. (tests/minis.gd)
static func play(which: String) -> Mini:
	match which:
		"dial": return HmMinis.Dial.new({"title": "NUMBER 7", "code": [3, 8, 1, 6, 2, 5], "under": WEEK, "notes": ORDER.map(func(q: String) -> String: return "%s: %d" % [HOMES[q].night, HOMES[q].no]), "hint": "The week starts on a Monday. It says so on the lock."})
		"mail": return HmMinis.Mail.new()
		"rack":
			put("sit_pet", 3)
			put("sit_cop", 2)
			put("eve_pet_sides")
			return HmSits.Rack.new()
		"drums": return HmMinis.Drums.new()
		"crayon": return HmMinis.Crayon.new()
		"list":
			for k: String in ["pet", "cop", "jog"]: put("done_" + k)
			return HmMinis.List.new()
	var m: HmMinis.Pages = HmMinis.Log.new() if which.begins_with("log") else HmMinis.Album.new()
	m.n = int(which.right(1))
	return m


# ================================================================ who's about

const NEWS := {"homes": {"when": ["card", 6], "in": "pudding", "thing": "hm_lane", "after": ["shop", "book"], "say": ["Teaspoon Court", "There's a street behind the bus stop. Seven houses. I'm its Neighborhood Watch. I've never been ASKED."]}}

static func people(p: Place) -> void:
	if p.key == "pudding" and Workshop.ready(Game.me.story):
		if not p.things.has("hm_lane"): p.put("hm_lane", 54.0, 33.6, 0, {}, {"id": "hm_lane", "name": "Teaspoon Court", "reach": 2.0})
	if p.key != "hm_court": return
	_in = ""
	_owner = ""
	_noise = 0.0
	_feed = 0.0
	for k: String in HOMES:
		if at("open_" + k) > 0:
			p.unlock("hm_d_" + k)
			if k == "pet": p.unlock("hm_d_pet2")
	for q: Array in [["cell", "hm_cell"], ["padded", "hm_q_door"], ["hq", "hm_k_door"]]:
		if at(q[0]) > 0: p.unlock(q[1])
	if at("done_pet") > 0 and at("swap") == 1:
		p.person("One Peterson", 11.2, 15.3, 30)
		p.person("The Other Peterson", 12.8, 15.3, 330)
	if at("done_kid") > 0: p.person("Some Kid", 45.4, 35.4, 0)
	if at("done_led") > 0: p.person("Lady With A Leash", 8.4, 35.5, 20)
	if at("home") == 2: p.person("Jogging Man", 25.0, 35.6, 40)
	else:
		p.person("Jogging Man", 50.0, 36.6, 270)
		_lap = 0
	_duchess(p)
	HmReports.set_out(p)
	HmSits.set_out(p)
	if HmReports.due(): Game.me.ui.toast("There's a report at Number 7", "It's in the log. I'm in there more than the WEATHER.", UI.AMBER)
	if at("done_kid") == 0:
		var mom := Game.me.guard("Some Kid's Mom", "Some Kid's Mom", [Vector3(41.6, 0, 31.8), Vector3(45.6, 0, 32.6), Vector3(48.2, 0, 30.4), Vector3(48.4, 0, 33.0), Vector3(45.4, 0, 30.6), Vector3(41.6, 0, 27.6)], {"reach": by(3.6, 4.6), "speed": by(1.0, 1.35)})
		mom.add_child(Kit.prop("hm_vac", {}))


## There's a collar. There's a leash. That's all there is.
static func _duchess(p: Place) -> void:
	var d: Person
	if at("done_led") > 0: d = p.person("Some Kid", 12.0, 31.8, 20, "stand", "Duchess")
	else: d = Game.me.guard("Duchess", "Some Kid", [Vector3(8.4, 0, 31.6), Vector3(13.8, 0, 32.4), Vector3(16.4, 0, 31.0), Vector3(15.4, 0, 27.6), Vector3(13.0, 0, 30.9), Vector3(8.6, 0, 27.4)], {"reach": by(3.4, 4.4), "speed": by(1.2, 1.6)})
	_unseen(d, {})


## Another one like her.
static func ghost(p: Place, who: String, at_: Vector3, c: String) -> void:
	_unseen(p.person("Some Kid", at_.x, at_.z, 200, "stand", who), {"c": c})


static func _unseen(d: Person, o: Dictionary) -> void:
	for c in d.get_children():
		if c is Node3D: c.visible = false
	d.add_child(Kit.prop("hm_collar", o))


static func _guard_of(g: Game, who: String) -> Dictionary:
	for q in g.guards:
		if is_instance_valid(q.p) and q.p.who == who: return q
	return {}


# ================================================================ every frame

static func tick(g: Game, dt: float) -> void:
	if g.place.key != "hm_court" or g.norb == null: return
	if HmSits.on:
		HmSits.on.every(dt)
		return
	var p := g.place
	_jog(p, dt)
	var k := p.inside_house
	if k != _in:
		_in = k
		_left = by(210.0, 130.0)
		if _owner == "" and k in TIMED and at("done_" + k) == 0:
			g.ui.toast("Nobody's in", "I've got about %d minutes. I'll hear the car." % [2 if _left < 180.0 else 3], UI.AMBER)
	if _owner != "":
		_stay -= dt
		if _stay <= 0.0: _goes(g)
	elif k in TIMED and at("done_" + k) == 0:
		if _left > 20.0 and _left - dt <= 20.0:
			Sound.play("clunk")
			g.ui.toast("That's a car door", "Get in a closet. Or get OUT.", UI.AMBER)
		_left -= dt
		if _left <= 0.0: _home(g, {"pet": "One Peterson", "cop": "Sheriff Buckley"}[k])
	_rattle -= dt
	if k == "cop" and _rattle <= 0.0 and not g.norb.sneaking and at("done_cop") == 0 and _owner == "" and CANS.any(func(c: Vector3) -> bool: return c.distance_to(g.norb.position) < 0.5):
		_rattle = 4.0
		Sound.play("clunk")
		Sound.play("bonk")
		g.stage.shake = 0.1
		_left = minf(_left, 20.5) if at("cans") == 0 else minf(_left, 6.0)
		put("cans")
		g.bark("CANS! They're on a STRING! He'll have heard that at the OFFICE!")
	if k == "qui" and _owner == "" and at("done_qui") == 0: _hush(g, dt)
	if k == "led" and at("done_led") == 0: _sniff(g, dt)
	if k == "kid" and at("done_kid") == 0:
		_hum -= dt
		if _hum <= 0.0:
			_hum = 7.0
			Sound.play("vacuum", -16.0)


static func _home(g: Game, who: String) -> void:
	var k := _in
	_owner = who
	_stay = by(26.0, 38.0)
	Sound.play("door")
	var pts: Array = {"pet": [Vector3(13.5, 0, 12.4), Vector3(9.6, 0, 11.4), Vector3(8.5, 0, 7.6), Vector3(9.8, 0, 11.4), Vector3(14.6, 0, 11.4), Vector3(15.5, 0, 7.6)],
		"cop": [Vector3(28.5, 0, 12.6), Vector3(26.6, 0, 10.9), Vector3(26.6, 0, 7.8), Vector3(30.2, 0, 12.0)],
		"qui": [Vector3(44.5, 0, 12.6), Vector3(47.5, 0, 10.4), Vector3(47.4, 0, 8.0), Vector3(42.0, 0, 11.4), Vector3(41.8, 0, 7.6)]}[k]
	g.guard(who, who, pts, {"reach": by(4.0, 5.2), "speed": by(1.2, 1.5)})
	g.ui.bark(g.place.folk[who], {"pet": "Peterson? It's Peterson.", "cop": "Forgot my sandwich. ...Hello?", "qui": "Dewey? Has somebody been DRUMMING?"}[k], UI.AMBER, 2.0)


static func _goes(g: Game) -> void:
	var who := _owner
	_owner = ""
	_left = by(210.0, 130.0)
	g.guards = g.guards.filter(func(q: Dictionary) -> bool: return is_instance_valid(q.p) and q.p.who != who)
	g.place.drop(who)
	Sound.play("door")
	if _in != "": g.ui.toast("They've gone again", "I didn't breathe. I might not START again.", UI.GREEN)


## The parrot doesn't like running.
static func _hush(g: Game, dt: float) -> void:
	var was := _noise
	_noise = clampf(_noise + (dt * by(0.34, 0.6) if g.norb.speed > 3.2 else -dt * 0.25), 0.0, 1.0)
	if was < 0.35 and _noise >= 0.35: g.ui.bark(g.place.things["hm_dewey"].node, "WHO'S RUNNING?", Color("a8e08a"), 2.1)
	if _noise >= 1.0:
		_noise = 0.0
		Sound.play("chitter")
		g.story.caught()


## She'll leave him alone for a treat.
static func _sniff(g: Game, dt: float) -> void:
	var q := _guard_of(g, "Duchess")
	if q.is_empty(): return
	if _feed > 0.0:
		_feed -= dt
		if q.path.is_empty(): q.wait = 0.5
		q.reach = 0.0
		if _feed <= 0.0:
			q.reach = by(3.4, 4.4)
			if g.place.things.has("hm_l_bowl"): g.ui.bark(q.p, "(she's done)", UI.DIM, 1.2)
	_hum -= dt
	if _hum <= 0.0 and q.p.speed > 0.1:
		_hum = 2.4
		Sound.play("ding", -26.0, 1.9)


## Round and round, past his own front door.
static func _jog(p: Place, dt: float) -> void:
	if at("home") == 2 or not p.folk.has("Jogging Man"): return
	var way := [Vector3(8.0, 0, 36.6), Vector3(8.0, 0, 40.4), Vector3(54.0, 0, 40.4), Vector3(54.0, 0, 36.6)]
	var j: Person = p.folk["Jogging Man"]
	var d: Vector3 = way[_lap] - j.position
	if d.length() < 0.2:
		_lap = (_lap + 1) % way.size()
		return
	j.pose = "stand"
	j.position += d.limit_length(3.1 * dt)
	j.speed = 3.1
	j.turn(atan2(d.x, d.z))


## Somebody saw him. He goes out the way he came in.
static func caught(s: Story) -> bool:
	if G.place != "hm_court": return false
	if HmSits.on: return true
	var g := s.g
	var k := _in
	if k == "": # through a window, or from the step. Nobody minds that
		return true
	var who: String = _owner if _owner != "" else {"led": "Duchess", "kid": "Some Kid's Mom", "qui": "Dewey"}.get(k, "")
	g.lock()
	await g.wait(0.3)
	var n := at("caught_" + k)
	put("caught_" + k, n + 1)
	match who:
		"One Peterson": await say(s, [["One Peterson", "Oh. Wrong house?"], ["Norb", "...Yes."], ["One Peterson", "Happens to us, too. It's that way."]] if n == 0 else [["One Peterson", "Peterson! It's the fella with the hat again!"], ["Norb", "He's not HERE."], ["One Peterson", "No. He never is."]])
		"Sheriff Buckley": await say(s, [["Sheriff Buckley", "Evening, Norbert."], ["Norb", "I'm the Neighborhood WATCH."], ["Sheriff Buckley", "And what are you watching?"], ["Norb", "...Your TOASTER."], ["Sheriff Buckley", "Well. Shut the door on your way out. It sticks."]] if n == 0 else [["Sheriff Buckley", "Toaster all right?"], ["Norb", "It's FINE, Dale."]])
		"Ms. Quill": await say(s, [["Ms. Quill", "Mr. Plunkett."], ["Norb", "..."], ["Ms. Quill", "You rushed the fill."], ["Norb", "I was NERVOUS."], ["Ms. Quill", "Tell nobody. Or I'll tell them about Interlibrary Loan."]])
		"Dewey": await say(s, [["Dewey", "RUNNING! RUNNING! IN THE HOUSE!"], ["Norb", "I'm GOING! I'm walking! Look! WALKING!"], ["Dewey", "FINE! TEN CENTS!"]] if n == 0 else [["Dewey", "TWENTY CENTS!"], ["Norb", "It's going UP?"]])
		"Duchess": await say(s, [[null, "ding"], ["Norb", "Something's got my robe."], ["Norb", "Something's got my robe, and it's PULLING, and there's NOTHING THERE!"], [null, "squeak"], ["Norb", "All right! All RIGHT! Good girl! I'm LEAVING!"]] if n == 0 else [[null, "ding"], ["Norb", "I know. I KNOW. I need something to give you. ...There's a jar in the kitchen."]])
		"Some Kid's Mom": await say(s, [["Some Kid's Mom", "HEY! SHOES!"], ["Norb", "They're SANDALS!"], ["Some Kid's Mom", "ON MY CARPET? OUT!"]] if n == 0 else [["Some Kid's Mom", "You again. Is this about the drip?"], ["Norb", "It's always been about the drip, ma'am."], ["Some Kid's Mom", "OUT."]])
	await g.go("hm_court", k, 0.0)
	Sound.play("slam")
	await g.ui.fade(0.0, 0.4)
	g.loose()
	G.save()
	return true


# ================================================================ using it all

static func verb(id: String) -> String:
	if HmSits.on and HmSits.on.word(id) != "": return HmSits.on.word(id)
	if id.begins_with("hide_hm"): return "Get in the closet"
	if not id.begins_with("hm_"): return ""
	var p := Game.me.place
	if id.begins_with("hm_r_"): return "Look at marker " + str(int(id.right(1)) + 1)
	if id.begins_with("hm_d_"): return "Knock on: " + p.things[id].name
	match id:
		"hm_lane": return "Walk up Teaspoon Court"
		"hm_out": return "Walk back to Maple Street"
		"hm_list": return "Read my list"
		"hm_cell", "hm_7_door": return "Try the lock"
		"hm_q_door", "hm_k_door": return "Try the door"
		"hm_dewey": return "Talk to the parrot"
		"hm_q_drums": return "Hit it. Just ONCE"
		"hm_j_mail": return "Go through the mail"
		"hm_7_log": return "Read the log" if at("log") == 0 else "Read the new report" if HmReports.due() else "Write down who it was" if at("open_report") > 0 and HmReports.clues() == 4 else "Look at the report" if at("open_report") > 0 else "Write in the log"
		"hm_party": return "Have some potato salad"
		"hm_l_treats": return "Take a treat"
		"hm_l_bowl": return "Fill the bowl" if at("treats") > 0 else "Look at: " + p.things[id].name
		"hm_7_chair": return "Sit down"
		"hm_keys": return "See who's out"
	return "Look at: " + p.things[id].name


static func wants(id: String) -> bool:
	if HmSits.on and G.place == "hm_court": return HmSits.on.next(id)
	if id == "hm_keys" and (at("sits") == 0 or HmSits.good() == 6 and at("seventh") == 0): return true
	return id == "hm_list" and at("list") == 0 or id == "hm_d_sev" and at("open_sev") == 0 and cards() == 6 or id == "hm_7_log" and (at("log") == 0 or HmReports.due() or at("open_report") > 0 and HmReports.clues() == 4) or id.begins_with("hm_r_") and at("clue_" + id.right(1)) == 0 or id == "@Jogging Man" and G.place == "hm_court" and at("home") == 1


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if G.place == "hm_court" and HmSits.on: return await HmSits.on.used(id)
	if G.place == "hm_court" and id.begins_with("@"):
		return await _chat(s, id.substr(1))
	if not id.begins_with("hm_"): return false
	var key := id.get_slice("_", 1)
	if id == "hm_lane":
		if not s.cases_open():
			g.bark("Not NOW. I'm in the middle of something. Teaspoon Court's not going ANYWHERE. It says \"NO OUTLET\".")
			return true
		await s._travel("hm_court", "in")
		if at("been") == 0:
			put("been")
			await say(s, [["Norb", "Teaspoon Court. Seven houses. One street. No way out."], ["Norb", "I put a sign up here. Neighborhood Watch. I made myself Captain. I've been meaning to come and do some WATCHING."]])
	elif id == "hm_out":
		g.get_place("pudding").spots["hm_lane"] = LANE
		await s._travel("pudding", "hm_lane")
	elif id == "hm_list":
		if at("list") == 0:
			put("list")
			await say(s, [["Norb", "It's my own list. I wrote it from a bush."], ["Norb", "They all go OUT. Every day. All at once, more or less. Nobody's ever asked where they go. Nobody's ever asked what they LEAVE."], ["Norb", "I won't take anything. I'll only LOOK. It's not burglary, if you've got a clipboard."]])
		await g.play(HmMinis.List.new({"page": true}))
	elif id.begins_with("hm_d_"): await _door(s, id)
	else:
		match key:
			"p": await _pet(s, id.substr(5))
			"c", "cell": await _cop(s, id)
			"q", "dewey": await _qui(s, id)
			"l": await _led(s, id)
			"j": await _jogs(s, id)
			"k": await _kid(s, id)
			"7": await _sev(s, id)
			"r": HmReports.looked(s, id)
			"party": await HmReports.party(s)
			"keys": await HmSits.rack(s)
	G.save()
	return true


## Whatever was in there, and the card that goes with it.
static func _card(s: Story, k: String) -> void:
	put("done_" + k)
	var h: Dictionary = HOMES[k]
	Sound.play("win")
	if cards() == 1:
		await say(s, [["Norb", "And there's something else. It's a little card. It's laminated."], ["Norb", "\"%s. No. 7.\" And a number. It's a %d." % [{"MON": "MONDAY", "TUE": "TUESDAY", "WED": "WEDNESDAY", "THU": "THURSDAY", "FRI": "FRIDAY", "SAT": "SATURDAY"}[h.night], h.no]], ["Norb", "Number 7's EMPTY. I've always said that house was too empty. What's anybody doing there on a %s?" % (h.night as String).capitalize().replace("Mon", "Monday").replace("Tue", "Tuesday").replace("Wed", "Wednesday").replace("Thu", "Thursday").replace("Fri", "Friday").replace("Sat", "Saturday")]])
	else: await say(s, [["Norb", ["", "", "There's another one of those cards. \"%s. No. 7.\" It's a %d.", "And another card. They're ALL in on it. \"%s.\" It's a %d.", "A card. \"%s.\" It's a %d. That's four people with a key to an empty HOUSE.", "\"%s.\" It's a %d. That's five. I'm going to need a bigger POCKET.", "\"%s.\" It's a %d. And that's the whole week."][cards()] % [h.night, h.no]]])
	g_toast(s.g, "No. %d: %s" % [h.n, h.who if k != "jog" else "Miles, the Jogging Man"], "%s (%d of 6)" % [h.found, cards()] if cards() < 6 else "That's six cards. Number 7's got a lock with six numbers.")
	G.points += 5
	G.cred += 1
	G.save()


static func g_toast(g: Game, a: String, b: String) -> void:
	g.ui.toast(a, b, UI.GREEN)


static func _door(s: Story, id: String) -> void:
	var g := s.g
	var k := id.substr(5).trim_suffix("2")
	if k == "sev":
		if cards() < 6:
			Sound.play("locked")
			await say(s, [["Norb", "There's a lock on it. It's got six little wheels. For an EMPTY house."], ["Norb", "Somebody in this street knows the number. I've got %s." % ["nothing", "one card", "two cards", "three cards", "four cards", "five cards"][cards()]]])
			return
		var d := HmMinis.Dial.new({"title": "NUMBER 7", "code": WEEK.map(func(n: String) -> int: return _of(n).no), "under": WEEK, "notes": ORDER.map(func(q: String) -> String: return "%s: %d" % [HOMES[q].night, HOMES[q].no]), "hint": "The week starts on a Monday. It says so on the lock."})
		if await g.play(d) < 0.5: return
		put("open_sev")
		g.place.unlock(id)
		Sound.play("lock")
		await say(s, [["Norb", "It's open."], ["Norb", "Six people. One empty house. A different night each. I've got a really GOOD theory about this."], ["Norb", "It's a cult. Or a book club. It's a cult with a BOOK."]])
		return
	await say(s, {"pet": [["Norb", "I'll look under the mat. There's a key. It's got a label on. \"SPARE\"."], ["Norb", "I'll look under the OTHER mat."], ["Norb", "..."], ["Norb", "It's the same KEY."], [null, "key"]],
		"cop": [["Norb", "It's not locked. It's the Sheriff's house. There's a note."], ["Norb", "\"DEAR BURGLAR. I'M AT WORK. MY NUMBER'S ON THE FRIDGE.\""], [null, "door"], ["Norb", "I'm not a BURGLAR. I'm going to ignore that note, on PRINCIPLE."]],
		"led": [["Norb", "Locked. But there's a dog door. I'm bigger than a dog."], ["Norb", "How much bigger, though?"], [null, "squeak"], ["Norb", "Arms. Head. HAT. ...And that's my belly."], [null, "creak"], ["Norb", "I'm half a man in, and half a man OUT. If anybody asks, I'm a very bad centaur."], [null, "pop"], ["Norb", "I'm IN. I'll use the big one next time."]],
		"jog": [["Norb", "It isn't locked. It's FULL."], [null, "rustle"], ["Norb", "It's mail. It's pushing BACK. Come on. Put your shoulder in it, Norb. You've only got the two."], [null, "door"]],
		"kid": [["Norb", "There's a drawing on it. It's a man in a hat. It says \"IF YOU ARE HIM, COME IN. DON'T LET MOM SEE.\""], ["Norb", "..."], ["Norb", "It could be ANY man in a hat."], [null, "door"], ["Norb", "I can hear a vacuum."]]}.get(k, []))
	if k == "qui":
		if at("quillkey") == 0:
			Sound.play("locked")
			g.bark("Locked. There's a card in the slot. \"KEY ON LOAN. SEE OUTSIDE LIBRARY.\" There's a tiny library by the PATH.")
			return
		Sound.play("key")
		await say(s, [["Norb", "In we go. On our toes. She'd hear a SNEEZE from the library."]])
	put("open_" + k)
	g.place.unlock("hm_d_" + k)
	if k == "pet": g.place.unlock("hm_d_pet2")


static func _of(night: String) -> Dictionary:
	for k: String in ORDER:
		if HOMES[k].night == night: return HOMES[k]
	return {}


# ================================================================ No. 1

static func _odd() -> int:
	return ["clock", "plant", "bed"].filter(func(q: String) -> bool: return at("odd_" + q) > 0).size()


static func _pet(s: Story, what: String) -> void:
	var g := s.g
	var k := what.get_slice("_", 0)
	var side := 0 if what.ends_with("a") else 1
	if k == "dresser":
		if at("done_pet") > 0:
			g.bark("I've closed it. I've closed BOTH of them. I've put the socks back how they were. In PAIRS.")
			return
		if _odd() < 3:
			Sound.play("locked")
			g.bark("It's locked. So's the other one. It's the same lock. But they can't be the same MAN. There's got to be a difference. (%d of 3)" % _odd())
			return
		await say(s, [["Norb", "One of them's older. One of them can't keep a plant. They've only got the one bear. They're not the same. They're not the same at ALL."], ["Norb", "And the key's taped under the bear."], [null, "key"], ["Norb", "It's a birthday card. It's at the back, under the socks. It's been opened so much it's gone SOFT."], ["Norb", "\"To my favorite. Don't tell your brother. Love, Mom.\""], ["Norb", "...Oh. That's why. That's why they won't stand next to each other. One of them's got THIS."],
			["Norb", "I'll just check the other drawer."], [null, "key"], ["Norb", "..."], ["Norb", "\"To my favorite. Don't tell your brother. Love, Mom.\""], ["Norb", "They've BOTH got one. They've each been feeling bad about it for thirty YEARS."]])
		var i := await Workshop.choose(s, ["Swap the cards.", "Put them back. She did it on purpose."])
		put("swap", 1 if i == 0 else 2)
		await say(s, [["Norb", "It's the same card. They'll never know I touched it. Unless they look at the back. She wrote their NAMES on the back."], ["Norb", "...They'll look at the back."]] if i == 0 else [["Norb", "She had two boys, and she told them both they'd won. That's not a lie. That's just good MATH."]])
		await _card(s, "pet")
		return
	var q: Array = PAIRS[k]
	put("seen_%s%d" % [k, side])
	if q[2] != "" and at("odd_" + k) == 0 and at("seen_%s0" % k) > 0 and at("seen_%s1" % k) > 0:
		put("odd_" + k)
		Sound.play("clue")
		await say(s, [["Norb", q[side]], ["Norb", q[2]]])
		g.ui.toast("They're not the same (%d of 3)" % _odd(), "That's the drawers next." if _odd() == 3 else "There's more of them. One on each side.", UI.AMBER)
	else: g.bark(q[side])


# ================================================================ No. 2

static func _cop(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"hm_c_hats": g.bark("Three hats. One for work. One for best. One's white, and it's still in its plastic. That's for a WEDDING.")
		"hm_c_fish": g.bark("Two fish. They've got name tags on the glass. \"DEPUTY.\" \"OTHER DEPUTY.\"")
		"hm_c_bed": g.bark("It's a big bed. There's six pillows on it. Nobody's slept on ANY of them. You can still see the price.")
		"hm_c_bunk": g.bark("THIS one's been slept in. One flat pillow. One gray blanket. One bear, in a very small pair of handcuffs.")
		"hm_cell":
			var d := HmMinis.Dial.new({"title": "A STEEL DOOR", "code": [3, 6, 2], "under": ["HATS", "PILLOWS", "FISH"], "notes": [], "hint": "HATS. PILLOWS. FISH. He's written it DOWN. You just have to count them."})
			if await g.play(d) < 0.5: return
			put("cell")
			g.place.unlock(id)
			Sound.play("lock")
			g.bark("He's got a CELL. At HOME.")
		"hm_c_book":
			if at("done_cop") > 0:
				g.bark(["", "\"TIME SERVED.\" I did that. I'm a JUDGE now.", "\"PRISONER HAD A GOOD DINNER.\" That was me. I'm the JAILER."][at("jail")])
				return
			await say(s, [["Norb", "It's the arrest book. The real one. He told me he'd never arrested ANYBODY."], ["Norb", "\"1997. BUCKLEY, DALE. JAYWALKING. IN A FIELD.\""], ["Norb", "\"BUCKLEY, DALE. OVERDUE BATH.\" \"BUCKLEY, DALE. LOOKED AT A PIE.\""], ["Norb", "It's all HIM. It's every single night. In at ten. Out at six, for good behavior."],
				["Norb", "There's something on the first page. \"CAN'T DROP OFF UNLESS I KNOW THE BAD GUY'S LOCKED UP.\""], ["Norb", "\"HAVEN'T GOT A BAD GUY.\""], ["Norb", "..."], ["Norb", "Oh, Dale."]])
			var i := await Workshop.choose(s, ["Write: \"TIME SERVED. GO TO BED.\"", "Leave the prisoner a tender."])
			put("jail", i + 1)
			await say(s, [["Norb", "\"TIME SERVED. YOU CAN USE THE BIG BED NOW. SIGNED, THE PUBLIC.\""], ["Norb", "I've done it in block capitals. So he won't know it's me. ...I ALWAYS do block capitals."]] if i == 0 else [["Norb", "One tender. It's my emergency one. It's been in the coat since LUNCH."], ["Norb", "Nobody should do time on an empty stomach."]])
			await _card(s, "cop")


# ================================================================ No. 3

static func _qui(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"hm_q_box":
			if at("quillkey") > 0:
				g.bark("I took one, and I left one. I left my pamphlet. It's sixty one pages. She'll have to build an EXTENSION.")
				return
			await say(s, [["Norb", "It's a library for birds. \"TAKE ONE. LEAVE ONE. LOWER YOUR VOICE.\""], ["Norb", "And her key's in here somewhere. She'd have FILED it."]])
			await Workshop.quiz(s, ["Under A, for \"A Key\"", "Under K, for \"Key, A\"", "Under Q, for \"Quill\""], [["Norb", "No. You drop the \"A\". She told me that when I was nineteen. In front of PEOPLE."], [], ["Norb", "That'd be VAIN. She'd never."]], 1)
			Sound.play("key")
			put("quillkey")
			g.bark("K. \"Key, A.\" It's got a due date stamped on it. I've got two WEEKS.")
		"hm_q_desk":
			g.bark("\"MONDAY: QUIET.\" \"TUESDAY: QUIET.\" \"WEDNESDAY: LOUD!!!\" It's underlined. There's a little LIGHTNING BOLT.")
		"hm_q_poster": await say(s, [["Norb", "\"THE LATE FEES. LIVE.\" It's a photo of four people in black. The one at the back's got sticks."], ["Norb", "It's got her GLASSES on."]])
		"hm_dewey":
			if at("padded") > 0:
				g.ui.bark(g.place.things["hm_dewey"].node, ["SHH!", "RENEWED! RENEWED!", "ONE, TWO, THREE, FOUR!"][Workshop._next("dewey", 3)], Color("a8e08a"), 2.1)
				return
			await say(s, [["Dewey", "PASSWORD!"], ["Norb", "You've got glasses on."], ["Dewey", "PASSWORD!"], ["Norb", "He's got a key on his perch. He's standing on it. He's looking at me like I've folded a PAGE down."]])
			await Workshop.quiz(s, ["\"Please?\"", "\"Polly want a CRACKER?\"", "\"Shh.\""], [["Dewey", "LOUDER THAN THAT AND YOU'RE BARRED!"], ["Dewey", "NO FOOD! NO DRINK! CAN'T YOU READ?"], []], 2)
			await say(s, [["Dewey", "..."], ["Dewey", "(shh)"], [null, "key"], ["Norb", "He dropped it. We understand each other. He's the first person in there who's ever WHISPERED back."]])
			put("parrotkey")
		"hm_q_door":
			if at("parrotkey") == 0:
				Sound.play("locked")
				g.bark("It's padded. It's padded on BOTH sides. There's a key for it somewhere. The parrot's looking very casual.")
				return
			put("padded")
			g.place.unlock(id)
			Sound.play("lock")
			g.bark("It goes \"whump\". Whatever's in there, she doesn't want anybody to HEAR it.")
		"hm_q_drums":
			if at("done_qui") > 0:
				g.bark("No. No. I've still got the last one in my TEETH.")
				return
			await say(s, [["Norb", "It's a drum kit."], ["Norb", "She's told me to be quiet eleven hundred times. I've KEPT COUNT. And every Wednesday she comes home, shuts a padded door, and does THIS."], ["Norb", "There's a set list. \"SHH.\" \"SHH (REPRISE).\" \"BACK ROOM OF THE SCIENCE SECTION.\""], ["Norb", "..."], ["Norb", "I'm only going to hit it ONCE."]])
			await g.play(HmMinis.Drums.new({}))
			await say(s, [[null, "boom"], ["Norb", "..."], ["Norb", "I hit it more than once."], ["Norb", "I get it. I GET it. That's where she keeps all the noise."]])
			await _card(s, "qui")
			await say(s, [[null, "door"], ["Norb", "That's the front door. She's HOME. She's home, and I'm holding STICKS."]])
			g.ui.toast("Get out of the house", "Or get in something, till she goes.", UI.AMBER)
			_in = "qui"
			_home(g, "Ms. Quill")


# ================================================================ No. 4

static func _led(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"hm_l_treats":
			put("treats", 3)
			Sound.play("item")
			g.bark("\"FOR DUCHESS. (SHE'S HAD THREE.)\" I'll take a couple. They're liver. They come in the shape of a HEART.")
		"hm_l_bowl":
			if at("done_led") > 0: g.bark("It was full a minute ago. I didn't see it go. I HEARD it go.")
			elif at("treats") < 1: g.bark("\"DUCHESS.\" It's empty. It's been licked. By WHAT? There's a jar of treats on the counter.")
			else:
				put("treats", at("treats") - 1)
				_feed = by(24.0, 15.0)
				var q := _guard_of(g, "Duchess")
				if not q.is_empty():
					q.path = g.place.path(q.p.position, Vector3(11.0, 0, 28.0))
					q.wait = 0.0
				Sound.play("munch")
				g.bark("Here, girl! ...I can hear it going DOWN. Go. GO.")
		"hm_l_bed": g.bark("It's got a canopy. It's got a step up. There's a dent in the blanket. The dent just turned AROUND.")
		"hm_l_album":
			await g.play(HmMinis.Album.new({"page": true}))
			if at("done_led") > 0: return
			await say(s, [["Norb", "She had a dog. A real one. With a FACE."], ["Norb", "And then it's 2011. And the pictures keep going, and the dog doesn't."], ["Norb", "She just... kept taking them. She kept going to the same places. She kept the leash."], ["Norb", "..."], [null, "ding"], ["Norb", "Something's sat down on my foot."], ["Norb", "..."], ["Norb", "It's WARM."], ["Norb", "...Good girl."], ["Norb", "I've told everybody you're cloaked. I was only being SMART. You've been here the whole time, haven't you?"], [null, "ding"], ["Norb", "I won't put it on the forum."]])
			g.guards = g.guards.filter(func(q: Dictionary) -> bool: return is_instance_valid(q.p) and q.p.who != "Duchess")
			put("done_led")
			_duchess(g.place)
			g.place.folk["Duchess"].position = g.place.nearest_free(g.norb.position + Vector3(0.7, 0, 0.5))
			await _card(s, "led")


# ================================================================ No. 5

static func _jogs(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"hm_j_phone": await say(s, [[null, "beep"], ["Jogging Man", "\"Hi! It's me! I'm just wondering what number I'm at!\""], [null, "beep"], ["Jogging Man", "\"Me again! If anybody's in, could you turn a LIGHT on?\""], [null, "beep"], ["Jogging Man", "\"Is there a dog?\""], ["Norb", "There's two hundred of them. He's been calling his own HOUSE."]])
		"hm_j_mail":
			if at("done_jog") > 0:
				g.bark("MILES. It's all for MILES. I've put it in piles. MILES, PILES. I'm not even TRYING.")
				return
			await say(s, [["Norb", "It's five years of mail. Somewhere in here there's a NAME."], ["Norb", "I'll keep what's got handwriting on it. The rest wants to sell him a gutter."]])
			await g.play(HmMinis.Mail.new({}))
			await say(s, [["Norb", "\"Dear Miles.\" \"Happy birthday, Miles.\" \"MILES, YOUR LIBRARY BOOK.\""], ["Norb", "Who's MILES?"], ["Norb", "There's a photo in this one. He's in little shorts. He's got a mustache. He's waving with BOTH hands, and he's..."], ["Norb", "He's RUNNING."], ["Norb", "...This is the Jogging Man's house. He went out for ten minutes, in 2015. He's been around this street every day SINCE. He just doesn't know which one's his."]])
			put("home")
			await _card(s, "jog")
			await say(s, [["Norb", "Somebody's got to tell him. Somebody's got to CATCH him first."]])


static func _miles(s: Story) -> void:
	await say(s, [["Norb", "STOP! MILES! STOP!"], ["Jogging Man", "Can't stop! Heart r... What did you call me?"], ["Norb", "Miles. It's on your MAIL."], ["Jogging Man", "I've got MAIL?"], ["Norb", "You've got a HOUSE. Number 5. It's orange. It's right THERE."], ["Jogging Man", "..."], ["Jogging Man", "I only went out for ten minutes. And there was a dog. And when I looked around, they were all just... houses."], ["Norb", "You've run past it for five YEARS."], ["Jogging Man", "I thought, \"That one's nice.\" Every time. I thought, \"I bet he's happy.\""]])
	var i := await Workshop.choose(s, ["\"Go home, Miles.\"", "\"One more lap. Then go home.\""])
	await say(s, [["Jogging Man", "I don't know if my legs know how."], ["Norb", "It's just walking. It's running, for people with TIME."]] if i == 0 else [["Jogging Man", "One more. A SLOW one. I want to look at it."], ["Norb", "Take your time."], ["Jogging Man", "...Nobody's ever SAID that to me."]])
	await s.g.ui.fade(1.0, 0.5)
	put("home", 2)
	s.g.place.drop("Jogging Man")
	s.g.place.person("Jogging Man", 25.0, 35.6, 40)
	await s.g.ui.fade(0.0, 0.5)
	await say(s, [["Jogging Man", "I'm on my own STEP."], ["Jogging Man", "There's a cup of tea in there. I made that."], ["Norb", "Don't drink it, Miles."]])
	G.nerve = 1.0
	Sound.play("good")


# ================================================================ No. 6

static func _kid(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"hm_k_fridge": g.bark("\"MY FAMILY.\" That's him. That's his mom. That's a cat. Who's the one in the CAPE? ...That's a coat. That's MY coat.")
		"hm_k_door":
			await say(s, [["Norb", "It wants a password. It's what he always says. He only ever says one THING."]])
			await Workshop.quiz(s, ["\"Tenders.\"", "\"Why?\"", "\"Open up! It's the WATCH!\""], [["Norb", "That's what I always say."], [], ["Norb", "Shh. SHH. There's a MOM out here."]], 1)
			put("hq")
			g.place.unlock(id)
			Sound.play("lock")
			g.bark("It's on a string. It goes to a spoon. It's a better system than MINE.")
		"hm_k_board": await _board(s)
		"hm_k_desk":
			if at("done_kid") > 0: g.bark("It's a small hat. It's got tape in it, to make it fit. He'll grow into it. He'll be so ITCHY.")
			elif at("board") == 0: g.bark("It's his case book. I shouldn't read a man's case book till I've seen his BOARD.")
			else: await _report(s)


static func _board(s: Story) -> void:
	await s.g.play(HmMinis.Crayon.new({"page": true}))
	if at("board") > 0: return
	put("board")
	await say(s, [["Norb", "There's a man in the middle. In a hat. \"WHO IS HE???\""], ["Norb", "He's under SURVEILLANCE. Good. Who's the... he's got a beard. He's got a robe on."], ["Norb", "..."], ["Norb", "I've got everybody in this town on a board. I never thought I'd be on anybody ELSE'S."], ["Norb", "There's a report. It's on the desk."]])


static func _report(s: Story) -> void:
	await say(s, [["Norb", "\"THE HAT MAN. A REPORT.\""], ["Norb", "\"1. HE LIVES UNDER THE GROUND. 2. HE KNOWS ABOUT PIPES. 3. HE TALKS TO ME LIKE I AM A MAN.\""], ["Norb", "\"4. MOM SAYS DON'T. 5. NOBODY BELIEVES HIM. 6. I DO.\""], ["Norb", "..."], ["Norb", "There's a box at the bottom. \"GOOD GUY? YES / NO.\" He hasn't filled it in. He's put, \"NEED MORE DATA\"."], ["Norb", "That's... that's the most professional thing I've ever SEEN."]])
	var i := await Workshop.choose(s, ["Leave him some data. The good pencil.", "Write: \"KEEP DIGGING, PARTNER.\""])
	put("tick", i + 1)
	await say(s, [["Norb", "It's my lucky one. It's solved four cases, and a crossword. He'll need it more."], ["Norb", "You can't tick the box YOURSELF. That's tampering."]] if i == 0 else [["Norb", "\"KEEP DIGGING, PARTNER.\" There. That's not evidence. That's just MAIL."]])
	await _card(s, "kid")
	await say(s, [["Norb", "He took this out of his mom's purse. He's put a tag on it. \"EXHIBIT B. WHERE DOES SHE GO ON SATURDAYS?\""], ["Norb", "...That's a really good QUESTION, kid."]])
	var g := s.g
	g.guards = g.guards.filter(func(q: Dictionary) -> bool: return is_instance_valid(q.p) and q.p.who != "Some Kid's Mom")
	g.place.drop("Some Kid's Mom")


# ================================================================ No. 7

const SIGHTS := ["\"MRS. HENDERSHOT, 11:20 PM. MOVED A GNOME. MOVED IT BACK.\"", "\"A CAT. NOT MINE. WE LOOKED AT EACH OTHER. WE BOTH LET IT GO.\"", "\"THE PETERSONS' LIGHTS WENT OFF AT THE SAME TIME. BOTH SIDES.\"", "\"DALE'S IN. ALL QUIET. HE'S SNORING LIKE A LAWFUL MAN.\"", "\"DRUMS. FAINT. I DIDN'T HEAR ANY DRUMS.\"", "\"COLLAR WENT BY. NOBODY IN IT. ALL WELL.\"", "\"THE KID'S STILL UP. I FLASHED THE LIGHT TWICE. HE FLASHED IT BACK.\"", "\"STEVE'S MOWING. IT'S DARK. HE WAVED WITH THE WRONG ARM.\"", "\"MY OWN WINDOW'S LIT. I LEFT IT ON. IT LOOKS NICE FROM HERE.\""]


static func _sev(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"hm_7_chair":
			await say(s, [["Norb", "Somebody's worn a dip in it. It's not ONE dip. It's six dips. On top of each other."], ["Norb", "It points out of the window. It points at a house. It's got a green dish in the yard, and a... "], ["Norb", "That's MY house."]] if at("chair") == 0 else [["Norb", "It fits. It didn't fit yesterday. ...That's seven dips."]])
			put("chair")
		"hm_7_scope": g.bark("That's my dish. That's my lawn. That's my WINDOW. I can see my other hat." if at("log") == 0 else "There's nobody in. He's over HERE.")
		"hm_7_rota": g.bark("\"MON, DALE. TUE, A PETERSON.\" It goes all the way around. \"SUN\" just says \"...\"" if at("log") == 0 else "\"SUN: NORBERT.\" I've filled it in. In PEN.")
		"hm_7_log":
			if at("log") == 0: await _finale(s)
			elif "watchfedora" not in G.owned: # he quit before it was his, before 0.58.2
				await s._new_hat("watchfedora")
				G.cred += 5
				G.save()
			elif await HmReports.log_book(s): pass
			else:
				var due := G.seconds - float(Extras.box("homes").get("logged", 0.0)) > 300.0
				if not due:
					g.bark("I've done tonight's. I'm not going to make things UP. That's what the FORUM'S for.")
					return
				Extras.box("homes")["logged"] = G.seconds
				Sound.play("paper")
				g.bark("I'll put: " + SIGHTS[Workshop._next("sights", SIGHTS.size())])
				G.nerve = 1.0
				G.points += 1


static func _finale(s: Story) -> void:
	var g := s.g
	await say(s, [["Norb", "It's a log. It's a real one. Dates. Times. Initials. It's BEAUTIFUL."], ["Norb", "So who are they WATCHING?"]])
	await g.play(HmMinis.Log.new({"page": true}))
	put("log")
	put("done_sev")
	Extras.box("homes")["logged"] = G.seconds
	G.save()
	Sound.music("silent")
	await say(s, [["Norb", "..."], ["Norb", "It's me."], ["Norb", "It's every night. It's thirty YEARS. Somebody sat in that chair, in the dark, and wrote down that my light was on."], ["Norb", "They weren't spying. You don't leave an UMBRELLA for somebody you're spying on."], ["Norb", "..."], ["Norb", "I used to lie there and think nobody knew I was down there."],
		["Norb", "And there's Sundays. Nobody does Sundays. There's just my name. \"NORBERT. FRONT LAWN, 10 TILL 4. (HE DOESN'T KNOW.)\""], ["Norb", "I'm out there every Sunday. With the dish. I'm looking for SAUCERS."], ["Norb", "\"HE SAW THE SMOKE AT THE PETERSONS'. HE SAW THE CAT IN THE DRAIN. HE'S NEVER MISSED ONE.\""], ["Norb", "I've been on the Neighborhood Watch for twenty three YEARS."], ["Norb", "..."], ["Norb", "...I should've had a HAT."]])
	Sound.music(g.place.tune)
	await s._new_hat("watchfedora")
	g.ui.toast("The Neighborhood Watch", "The chair's yours, whenever you like. There's always something to write down.", UI.AMBER)
	G.cred += 5
	G.save()


# ================================================================ saying hello

static func _chat(s: Story, who: String) -> bool:
	if who == "Jogging Man":
		if at("home") == 1: await _miles(s)
		elif at("home") == 0: s.g.bark("Can't stop! Heart rate! Lovely street!", s.g.place.folk[who])
		else: await say(s, [[["Jogging Man", "I sat DOWN today. I'd forgotten about sitting. You just STAY there."]], [["Jogging Man", "I had a run at six. I was back by ten past. I cried a bit."], ["Norb", "That's still running, Miles."], ["Jogging Man", "Yes. But it's got an END."]], [["Jogging Man", "I've opened some of the mail. I've won a CRUISE. It left in 2016."]]][Workshop._next("miles", 3)])
	elif who == "Some Kid": await say(s, [[["Some Kid", "Did you break into my house?"], ["Norb", "It's called a site VISIT."], ["Some Kid", "Did you look at my board?"], ["Norb", "...The yarn's very good."], ["Some Kid", "It's Mom's scarf."]], [["Some Kid", "I'm not allowed to say what I know about you."], ["Norb", "Good. That's GOOD. Never tell the subject."]], [["Some Kid", "Do you want to be partners?"], ["Norb", "What does it pay?"], ["Some Kid", "Gum."], ["Norb", "...When do I START?"]]][Workshop._next("kid", 3)])
	elif who == "Lady With A Leash": await say(s, [[["Lady With A Leash", "She says she's met you."], ["Norb", "She sat on my foot."], ["Lady With A Leash", "She doesn't sit on just ANYBODY'S foot, hon."]], [["Lady With A Leash", "People ask me if I know."], ["Norb", "Know what?"], ["Lady With A Leash", "Exactly, hon. Exactly."]], [["Lady With A Leash", "The jar's down three. And she's put on a pound."], ["Norb", "How can you TELL?"], ["Lady With A Leash", "The LEASH, hon."]]][Workshop._next("leash", 3)])
	elif who == "Duchess": s.g.bark("Who's a good girl? ...I can't see. But I bet it's YOU.")
	elif who.ends_with("Peterson"): await say(s, [[["One Peterson", "Somebody's been in our drawers."], ["The Other Peterson", "Best thing that ever happened to us."], ["Norb", "You're standing next to each OTHER."], ["One Peterson", "So we are."], ["The Other Peterson", "He's taller. Did you know he's TALLER?"]], [["The Other Peterson", "I'm her favorite."], ["One Peterson", "I'm her favorite."], ["Norb", "You've been saying that all day, haven't you?"], ["One Peterson", "It's GREAT."]], [["One Peterson", "He's giving me one of his plants."], ["The Other Peterson", "It's plastic."], ["One Peterson", "I know. I've ALWAYS known."]]][Workshop._next("twins", 3)])
	elif at("report") < HmReports.REPORTS.size(): return false
	elif who == "Sheriff Buckley": await say(s, [[["Sheriff Buckley", "Somebody's put a lamp on my step. So I can find my way back in. From where?"], ["Norb", "No idea, Dale."]], [["Sheriff Buckley", "I've slept right through. Six pillows. I didn't know which one to START on."]]][Workshop._next("hmdale", 2)])
	elif who == "Ms. Quill": await say(s, [[["Ms. Quill", "Your reports have been cataloged, Mr. Plunkett."], ["Norb", "Under what?"], ["Ms. Quill", "Fact."]], [["Ms. Quill", "Dewey would like it known that he's sorry."], ["Norb", "Is he?"], ["Ms. Quill", "He did it in my voice. So, no."]]][Workshop._next("hmquill", 2)])
	elif who == "Regular Steve": await say(s, [[["Regular Steve", "I HAVE BROUGHT THE POTATOES. THEY SAID \"SALAD\". I TOLD THE POTATOES."]], [["Regular Steve", "MY MOTHER HAS WRITTEN BACK. IT IS ON A FIELD IN IOWA."], ["Norb", "What's it say?"], ["Regular Steve", "\"WEAR A COAT\"."]]][Workshop._next("hmsteve", 2)])
	elif who == "Some Kid's Mom": await say(s, [[["Some Kid's Mom", "He's out till half past eight. He's got a BADGE. I don't know what to do with the evening."], ["Norb", "You could sit down."], ["Some Kid's Mom", "...On the CARPET?"]], [["Some Kid's Mom", "I kept that page. It's on the fridge. It's the only thing up there he didn't draw."]]][Workshop._next("hmmom", 2)])
	else: return false
	G.save()
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "watchfedora": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.27, 0.25, 0.022, Color("2a3450"), 15, 0, 20).cyl(Vector3(0, y, 0), 0.165, 0.14, 0.15, Color("2a3450"), 15, 0, 16).cyl(Vector3(0, y + 0.01, 0), 0.169, 0.163, 0.035, Color("d8a840"), 0, 0, 16)
	m.at(Vector3(0, y + 0.09, 0.13), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.035, 0.045, 0.09, Color("8a9298"), 0, 0, 12).cyl(Vector3(0, 0.088, 0), 0.04, 0.04, 0.008, Color("fff4c0"), 0, 1.4, 12).at()
	m.ball(Vector3(0.1, y + 0.03, 0.14), Vector3(0.028, 0.028, 0.012), Color("f0d070"), 0, 0.3)
	return true


## Goes in every house, does what there is to do, gets caught in each, and reads the log.
static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the houses: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	Extras.box("homes").clear()
	await g.go("pudding", LANE)
	g.ui.fade(0.0, 0.0)
	if g._robot.film != "": await g._robot.snap("lane")
	if not need.call(g.place.things.has("hm_lane"), "no way in"): return
	await s.use("hm_lane")
	if not need.call(G.place == "hm_court", "not on the street"): return
	await s.use("hm_list")
	await s.use("hm_d_sev")
	if not need.call(at("open_sev") == 0, "Number 7 opened early"): return
	var there := func(id: String) -> bool: # he can walk to it from the road
		var q: Dictionary = g.place.things[id]
		var way := g.place.path(g.place.nearest_free(g.place.spots["in"]), q.at)
		return need.call(not way.is_empty() and way[-1].distance_to(q.at) < float(q.get("reach", 1.2)) + 0.5, "can't walk to " + id)
	for k: String in ORDER + ["sev"]:
		if k == "qui": await s.use("hm_q_box")
		await s.use("hm_d_" + k)
		if not need.call(at("open_" + k) == 1, "shut out of " + k): return
		var r: Rect2i = g.place.houses[k].rect
		g.norb.position = g.place.nearest_free(HOMES[k].door + Vector3(0, 0, -1.4))
		g.place.enter(g.norb.position)
		for i in 6: await g.get_tree().process_frame
		if not need.call(g.place.inside_house == k, "not inside " + k): return
		if g._robot.film != "": await g._robot.snap("in-" + k)
		if k != "sev": # and out again, quicker than he meant to
			if k in TIMED: _home(g, {"pet": "One Peterson", "cop": "Sheriff Buckley"}[k])
			_in = k
			await caught(s)
			if not need.call(g.busy == 0 and G.place == "hm_court" and g.place.inside_house == "" and at("caught_" + k) == 1, "never thrown out of " + k): return
			g.norb.position = g.place.nearest_free(HOMES[k].door + Vector3(0, 0, -1.4))
			g.place.enter(g.norb.position)
			_in = k
		for round in 4:
			for id: String in g.place.things.keys():
				if not g.place.things.has(id) or id.begins_with("@") or id.begins_with("hide") or not id.begins_with("hm_") or id.begins_with("hm_d_"): continue
				var q: Dictionary = g.place.things[id]
				if not Rect2(r).has_point(Vector2(q.at.x, q.at.z)): continue
				if q.has("door") and q.door.lock == "": continue
				await s.use(id)
				if not need.call(g.busy == 0 and G.place == "hm_court", "stuck on " + id): return
		if not need.call(at("done_" + k) == 1, "nothing found in " + k): return
		for id: String in g.place.things.keys():
			var q: Dictionary = g.place.things[id]
			if not id.begins_with("@") and Rect2(r).has_point(Vector2(q.at.x, q.at.z)) and float(q.get("reach", 1.0)) > 0.0 and not there.call(id): return
		if _owner != "": _goes(g)
		if k == "jog": await s.use("@Jogging Man")
		print("HOUSE ", k)
	await g.go("hm_court", "in")
	g.ui.fade(0.0, 0.0)
	for who: String in g.place.folk.keys():
		for i in 3: await s.use("@" + who)
	if not need.call(at("home") == 2, "the jogger never got home"): return
	if g._robot.film != "":
		for k: String in ["in", "pet", "jog", "kid"]:
			g.norb.position = g.place.nearest_free(g.place.spots[k])
			g.place.enter(g.norb.position)
			await g._robot.snap("out-" + k)
	# and then he's on the Watch
	for n in HmReports.REPORTS.size():
		Extras.box("homes")["reported"] = -1000.0
		await g.go("hm_court", "in")
		g.ui.fade(0.0, 0.0)
		if not need.call(HmReports.due() or at("open_report") > 0, "no report"): return
		await s.use("hm_7_log")
		for i in 4:
			if not there.call("hm_r_%d" % i): return
			if g._robot.film != "":
				g.norb.position = g.place.nearest_free(g.place.things["hm_r_%d" % i].at + Vector3(0.6, 0, 0.6))
				g.place.enter(g.norb.position)
				await g._robot.snap("marker-%d-%d" % [n + 1, i + 1])
			await s.use("hm_r_%d" % i)
		if not need.call(HmReports.clues() == 4, "a marker's missing"): return
		await s.use("hm_7_log")
		if not need.call(at("report") == n + 1, "never closed report %d" % (n + 1)): return
	for i in 4: await s.use("hm_party")
	if g._robot.film != "":
		g.norb.position = g.place.nearest_free(Vector3(34.0, 0, 20.4))
		g.place.enter(g.norb.position)
		await g._robot.snap("party")
	for who: String in g.place.folk.keys():
		for i in 3: await s.use("@" + who)
	if not need.call(medal("hm_street"), "no medal for the Watch"): return
	print("HOUSE reports ", at("report"))
	for k: String in ORDER + ORDER: # and he minds the houses, badly once, and then well. (The odd evenings are hm_evenings.gd)
		var well := at("sat_" + k) > 0
		if not there.call("hm_keys"): return
		await s.use("hm_keys")
		await HmSits.start(s, k)
		if not need.call(HmSits.on != null and g.place.inside_house == k, "not minding " + k): return
		for w: Array in HmSits.SITS[k].wants:
			for f: String in [w[0]] + ([w[4]] if w.size() > 4 and w[4] != "?" else []):
				for e: String in ["_a", "_b"] if k == "pet" else [""]:
					if not need.call(g.place.things.has(("hm_p_%s%s" % [f, e]) if k == "pet" else f), "there's no " + f): return
		if k == "kid":
			for i in HmSits.NOOKS.size():
				if not need.call(g.place.path(g.norb.position, g.place.things["hm_n_%d" % i].at)[-1].distance_to(g.place.things["hm_n_%d" % i].at) < 1.4, "can't get to nook %d" % i): return
		var before := G.seconds
		var i := 0
		while HmSits.on != null or g.busy > 0:
			i += 1
			if g._robot.film != "" and i == 500: await g._robot.snap("sit-" + k)
			if g.busy == 0 and HmSits.on != null and (i % 120 == 0 and well or i % 700 == 0): await HmSits.on.mime()
			await g.get_tree().process_frame
			if not need.call(i < 40000, "never finished minding " + k): return
		if not need.call(at("sit_" + k) >= (3 if well else 1) and g.busy == 0 and G.place == "hm_court", "minding %s came to %d" % [k, at("sit_" + k)]): return
		print("HOUSE minded ", k, " ", at("sit_" + k), " in ", int(G.seconds - before))
	await s.use("hm_keys")
	if not need.call(medal("hm_keys7"), "no seventh key"): return
	await s.use("hm_out")
	need.call(G.place == "pudding", "never got back to town")
