class_name Nights
extends RefCounted
## SPOILERS. Night work. There's a board of cards on Gravy Boulevard, and six people in town want somebody to mind
## something till six in the morning. Every shift is played its own way, goes wrong its own way, and has somebody in it
## who's up at that hour for a reason of their own.
##
## The shifts are nw_gulp.gd, nw_lib.gd, nw_store.gd, nw_farm.gd, nw_inn.gd and nw_phone.gd, all of them NwShift. The maps are
## nw_places.gd and the props nw_props.gd. Extras.box("nights") remembers: stars_<job> (1 to 3, 0 is never finished),
## end_<job> (what he chose), was_<job>_<twist> (a night with a twist that went well), hour (what time it was when he set off), runs. A shift that's walked out on isn't
## remembered at all. He clocks in again.

const FACTS := [["night", "There used to be a man who knocked on your window to wake you up. With a STICK. It was a whole job. Who woke HIM up?"], ["night", "Cows only lie down about half the night. The other half, they're THINKING."]]
const JOBS := {
	"gulp": {"name": "Gulp 'n' Go", "place": "nw_gulp", "boss": "Dot", "want": "MIND THE STORE", "how": "Somebody wants something. Find out WHAT. Bring it to the register.", "pay": "All the hot dogs that are left", "found": "Five customers. One mustache."},
	"lib": {"name": "The Library", "place": "nw_lib", "boss": "Ms. Quill", "want": "SHELVE THE BOOKS", "how": "Quietly. There's an automatic floor polisher. It has the right of way.", "pay": "One (1) fine, forgiven", "found": "Two people, in one margin."},
	"store": {"name": "Bodkin's", "place": "nw_store", "boss": "Gary", "want": "NIGHT WATCHMAN", "how": "Five boxes, five keys. The store's been shut since 1984. Keep LOOKING at things.", "pay": "Staff discount", "found": "Somebody's still doing the windows."},
	"farm": {"name": "Tillery Farm", "place": "nw_farm", "boss": "Gus", "want": "COUNT MY COWS", "how": "He's got twelve. He keeps getting thirteen. One of them isn't a COW.", "pay": "Milk", "found": "It was a very good costume."},
	"inn": {"name": "The Restless Inn", "place": "nw_inn", "boss": "the day man", "want": "ANSWER THE BELLS", "how": "They ring. They want something. They want it NOW.", "pay": "A pillow (used)", "found": "There's an eleventh bell."},
	"phone": {"name": "The Telephone Exchange", "place": "nw_phone", "boss": "the last girl", "want": "WORK THE SWITCHBOARD", "how": "Lights come on. They want somebody. Put the plug in the right hole.", "pay": "One free call", "found": "At the tone, the time will be Opal."},
}
const NEWS := {"nights": {"in": "pudding", "thing": "nw_board", "after": ["shop", "book"], "say": ["Night work", "There's a board of cards by the duck pond, off Spoon Lane. People want things minded till SIX."]}}
const ORDER := ["gulp", "lib", "store", "farm", "inn", "phone"]
## Once he's worked one, every night there after that has something the matter with it: [id, what it's called, what he's told]
const TWISTS := {
	"gulp": [["rush", "THE LATE BUS", "The late bus just got in. They've all got a bus to CATCH. Nobody's going to stand around."], ["moved", "SOMEBODY'S TIDIED", "Dot's been tidying. The signs are right. What's UNDER the signs isn't."], ["mumble", "QUIET CUSTOMERS", "They'll say it once. Then they'll only look at me. I've got to LISTEN."]],
	"lib": [["two", "THE OTHER BUFFER", "They've bought a second one. It's got a second EYE. I mean, it's got its own."], ["dark", "LIGHTS OUT", "The lights are on a timer. The timer's gone to BED. I've got a flashlight."]],
	"store": [["sale", "MIDNIGHT SALE", "It's the sale. They're ALL awake. From the first box."], ["order", "IN THAT ORDER", "The boxes have to go in order tonight. One to five. Or it rings, and it starts AGAIN."]],
	"farm": [["restless", "A FULL MOON", "There's a full moon. The herd won't settle. They've been walking around since TEN."], ["friend", "FOURTEEN", "I've counted fourteen. He's brought somebody. There's TWO of them."]],
	"inn": [["full", "NO VACANCY", "Every room's taken. There's a convention. It's for bell people."], ["shy", "SHY GUESTS", "They'll call. They won't shout. I've got to go to the door, and ASK."]],
	"phone": [["storm", "CROSSED LINES", "There's a storm on the wires. Everybody's in a hurry, and nobody can HEAR."], ["blank", "NO LABELS", "Somebody's washed the board. The labels came off. I'll have to go from MEMORY."]],
}
const PLACES := {
	"nw_gulp": {"door": "in", "out": "nw_out", "zoom": 10.5}, "nw_lib": {"door": "in", "out": "nw_out", "zoom": 11.0, "clock": "AFTER HOURS"},
	"nw_store": {"door": "in", "out": "nw_out", "zoom": 11.0, "clock": "AFTER HOURS"}, "nw_farm": {"door": "in", "out": "nw_out", "zoom": 12.5},
	"nw_inn": {"door": "in", "out": "nw_out", "zoom": 11.0, "clock": "TOO LATE"},
	"nw_phone": {"door": "in", "out": "nw_out", "zoom": 9.5, "clock": "AT THE TONE"}}
const HATS := [["nightvisor", "Employee Of The Night", "It's green, and you can see through it. Everything looks like a casino.", "won"], ["nightcrown", "The Night Manager", "There's a little moon on it, and it lights up. I'm in charge of the DARK.", "won"]]
const MEDALS := {"nw_twists": ["Nothing Fazes Him", "Thirteen bad nights. I had a sandwich through ALL of them.", "See every kind of trouble on the night work board, and come out with two stars."], "nw_all": ["The Graveyard Shift", "I've had six jobs. I kept ALL of them. For a night.", "Work every night shift on the board."]}
const NAMES := {"Opal": "c8b8f0", "Merv": "a8d8a0", "Mr. Fabrice": "f0b0d8", "Mr. Hobb": "e8c890", "A Rancher": "a8d8a0", "A Builder": "a8d8a0", "A Wealthy Man": "a8d8a0", "A Schoolboy": "a8d8a0", "A Lady": "a8d8a0"}
const FACES := {"The Buffer": ["nw_buffer", 0.4, 0.9]}
const MERV := {"skin": "e0ac88", "hair": "5a3a24", "beard": "tache", "top": "4a8a5a", "legs": "5a5244", "belly": 0.5, "tall": 0.98}
const LOOKS := {
	"Merv": MERV,
	"A Rancher": {"skin": "e0ac88", "hair": "5a3a24", "beard": "tache", "top": "4a8a5a", "legs": "5a5244", "belly": 0.5, "tall": 0.98, "hat": "sheriff"},
	"A Builder": {"skin": "e0ac88", "hair": "5a3a24", "beard": "tache", "top": "4a8a5a", "legs": "5a5244", "belly": 0.5, "tall": 0.98, "hat": "hardhat"},
	"A Wealthy Man": {"skin": "e0ac88", "hair": "5a3a24", "beard": "tache", "top": "4a8a5a", "legs": "5a5244", "belly": 0.5, "tall": 0.98, "hat": "tophat"},
	"A Schoolboy": {"skin": "e0ac88", "hair": "5a3a24", "beard": "tache", "top": "4a8a5a", "legs": "5a5244", "belly": 0.5, "tall": 0.98, "hat": "propeller"},
	"A Lady": {"skin": "e0ac88", "hair": "5a3a24", "beard": "tache", "top": "4a8a5a", "legs": "5a5244", "belly": 0.5, "tall": 0.98, "hat": "wig"},
	"Mr. Fabrice": {"skin": "d8b098", "hair": "e8e4dc", "hair_style": "bun", "beard": "tache", "top": "8a4a7a", "legs": "2a2430", "glasses": "d8a840", "tall": 1.04},
	"Opal": {"skin": "8a5a40", "hair": "d8d4d0", "hair_style": "bun", "top": "7a6ab0", "legs": "4a4058", "glasses": "d8b860", "tall": 0.93},
	"Mr. Hobb": {"skin": "e0b8a0", "hair": "d8d4cc", "beard": "full", "top": "8a3a3a", "coat": "6a4a3a", "legs": "4a4238", "glasses": "3a3a40", "tall": 0.95},
}
const BOARD := Vector3(50.4, 0, 48.2) # in town, by the lake
const RATINGS := ["", "I was THERE. That counts.", "That's a solid B.", "Not one mistake. I should be in CHARGE."]

const WAGE := 8 # dollars a star. He used to do it for the milk (OddJobs.owed)

static var on: NwShift = null # the one he's working


static func at(k: String) -> int:
	return int(Extras.box("nights").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("nights")[k] = n


static func stars(k: String) -> int:
	return at("stars_" + k)


static func finished() -> int:
	return ORDER.filter(func(k: String) -> bool: return stars(k) > 0).size()


## Two to pick from at first, and one more for each that's done.
static func posted(k: String) -> bool:
	return ORDER.find(k) < finished() + (2 if k != "phone" else 1) or stars(k) > 0


static func job_at(key: String) -> String:
	return key.substr(3) if PLACES.has(key) else ""


## The twists he's been through and come out of well.
static func twists() -> int:
	var n := 0
	for k: String in TWISTS: n += TWISTS[k].filter(func(q: Array) -> bool: return at("was_%s_%s" % [k, q[0]]) > 0).size()
	return n


static func all_twists() -> int:
	var n := 0
	for k: String in TWISTS: n += TWISTS[k].size()
	return n


static func medal(id: String) -> bool:
	return id == "nw_twists" and twists() == all_twists() or id == "nw_all" and finished() == ORDER.size()


static func place(key: String, p: Place) -> void:
	NwPlaces.place(key, p)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	return NwProps.prop(kind, m, o)


## For the pictures. (tests/minis.gd)
static func play(which: String) -> Mini:
	put("stars_gulp", 3)
	put("stars_lib", 2)
	put("was_gulp_rush")
	if which == "plugs": return NwPhone.Board.new({"lines": NwPhone.pick(NwPhone.CALLS, 8), "secs": 30.0})
	var m := Jobs.new({"n": 2 if which == "board" else 0})
	return m


# ================================================================ who's about

static func people(p: Place) -> void:
	on = null
	var g := Game.me
	if not PLACES.has(p.key):
		if Extras.box("nights").has("hour"): # home, one way or another
			g.set_hour(float(Extras.box("nights").hour), true)
			Extras.box("nights").erase("hour")
	if p.key == "pudding" and Workshop.ready(g.story): _town(p)
	elif p.key == "nw_farm":
		if stars("farm") > 0: p.person("Regular Steve", 12.4, 12.6, 150, "lie", "Regular Steve")
		NwFarm.herd(p, 12)
	elif p.key == "nw_inn" and stars("inn") > 0:
		p.unlock("nw_r11")
		p.person("Mr. Hobb", 5.6, 8.2, 0)
	elif p.key == "nw_store":
		NwStore.stand(p)
		if stars("store") > 0:
			p.unlock("nw_windows")
			p.person("Mr. Fabrice", 34.4, 21.0, 200)
	elif p.key == "nw_phone" and stars("phone") > 0:
		p.unlock("nw_stairs")
		p.person("Opal", 18.0, 7.0, 0, "sit")
	elif p.key == "nw_lib": NwLib.buffer(g)


static func _town(p: Place) -> void:
	if not p.things.has("nw_board"): p.put("nw_board", BOARD.x, BOARD.z - 1.2, 0, {}, {"id": "nw_board", "name": "The night work board", "reach": 2.0})
	if stars("gulp") > 0 and not p.folk.has("Merv"): p.person("Merv", 39.6, 62.2, 20)
	if stars("store") > 0 and not p.things.has("nw_window"): p.put("nw_window", 47.4, 46.8, 0, {"n": at("end_store")}, {"id": "nw_window", "name": "A shop window. Just the window", "reach": 2.2})
	if stars("lib") > 0 and not p.folk.has("Gary") and not p.folk.has("Big Lorraine"):
		p.person("Gary", 62.5, 36.2, 0, "sit")
		p.person("Big Lorraine", 63.6, 36.2, 0, "sit")


# ================================================================ every frame

static func tick(g: Game, dt: float) -> void:
	if on: on.every(dt)


## The polisher got him.
static func caught(s: Story) -> bool:
	if not PLACES.has(G.place): return false
	if on: await on.nabbed()
	else: await NwLib.shown_out(s.g)
	return true


# ================================================================ using it all

static func verb(id: String) -> String:
	if not id.begins_with("nw_"): return ""
	var p := Game.me.place
	match id:
		"nw_board": return "Look for WORK"
		"nw_out": return "Go home"
		"nw_clock": return "Clock in" if on == null else "Look at the clock"
		"nw_note": return "Read the note"
	if on:
		var w := on.word(id)
		if w != "": return w
	return "Look at: " + (p.things[id].name as String)


static func wants(id: String) -> bool:
	return id == "nw_clock" and on == null and stars(job_at(G.place)) == 0 or on != null and on.next(id)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("@"):
		if on and await on.used(id): return true
		return await _said(s, id.substr(1))
	if not id.begins_with("nw_"): return false
	match id:
		"nw_board": await _board(s)
		"nw_out": await _leave(s)
		"nw_clock":
			if on == null: await start(s, job_at(G.place))
			else: g.bark("%s. It's a long time till six." % ["Ten past twelve", "Twenty to two", "Quarter past three", "Ten to five"][clampi(int(on.done * 4.0), 0, 3)])
		"nw_window":
			g.bark(["", "It's ME. It's me, looking through a dish at a paper moon. He's got the BELLY right.", "It's Maple Street, all in felt. There's Mom, at the sink. The sink's got real WATER in it."][at("end_store")])
		_:
			if on == null or not await on.used(id): _idle(s, id)
	return true


static func _idle(s: Story, id: String) -> void:
	var name_: String = s.g.place.things[id].name
	if id.begins_with("nw_cow"): s.g.bark(["Evening.", "She's off the clock. So am I.", "That's a cow. I've got a CERTIFICATE now."][Workshop._next("nwcow", 3)] if stars("farm") > 0 else "It's a cow. I'd better clock in before I start having OPINIONS.")
	elif G.place == "nw_inn" and id == "nw_bells": s.g.bark("Eleven bells. I've counted the doors.")
	elif on == null: s.g.bark("%s. I haven't clocked in. I don't touch ANYTHING for free." % name_)
	else: s.g.bark("Not now. I'm WORKING.")


static func _board(s: Story) -> void:
	var g := s.g
	if not s.cases_open():
		g.bark("Not NOW. I've already got something on. I can't be in two places. I've TRIED.")
		return
	if at("read") == 0:
		put("read")
		await Workshop.say(s, [["Norb", "\"NIGHT WORK. APPLY WITHIN.\" Within WHAT? It's a board."], ["Norb", "I've never had a job. I've had \"projects\". But everything that happens in this town happens after midnight, and somebody's PAYING people to stand next to it."]])
	var m := Jobs.new({"n": mini(finished(), ORDER.size() - 1)})
	if await g.play(m) < 0.5 or m.chosen == "": return
	await go_to(s, m.chosen)


static func go_to(s: Story, k: String) -> void:
	var g := s.g
	if not Extras.box("nights").has("hour"): Extras.box("nights")["hour"] = g._light_to
	g.set_hour(0.2, true)
	await s._travel(JOBS[k].place, "in")
	if stars(k) == 0: g.ui.toast(JOBS[k].name, "There's a clock to punch. There's a note, too.", UI.AMBER)
	G.save()


static func _leave(s: Story) -> void:
	var g := s.g
	if on:
		if await Workshop.choose(s, ["Keep at it.", "Walk out. (I'd have to start the shift again.)"]) == 0: return
		on.tidy()
		on = null
	g.ui.banner("", Color.WHITE)
	g.get_place("pudding").spots["nw_board"] = BOARD
	await s._travel("pudding", "nw_board")
	G.save()


static func start(s: Story, k: String) -> void:
	var g := s.g
	Sound.play("stamp")
	var w: NwShift = {"gulp": NwGulp, "lib": NwLib, "store": NwStore, "farm": NwFarm, "inn": NwInn, "phone": NwPhone}[k].new()
	w.g = g
	w.s = s
	w.again = stars(k) > 0
	if w.again:
		var l: Array = TWISTS[k].filter(func(q: Array) -> bool: return at("was_%s_%s" % [k, q[0]]) == 0)
		var q: Array = l[0] if not l.is_empty() else TWISTS[k].pick_random()
		w.twist = q[0]
		await Workshop.say(s, [["Norb", "There's a note on the clock. \"TONIGHT: %s.\"" % q[1]], ["Norb", q[2]]])
	g.set_hour(0.2, true)
	on = w
	await w.began()


## Six o'clock. What he's owed, and what it all came to.
static func finish(k: String, slips: int) -> void:
	var g := Game.me
	var twist := on.twist if on else ""
	var n := clampi(3 - slips, 1, 3)
	var was := stars(k)
	on = null
	g.ui.banner("", Color.WHITE)
	g.set_hour(6.0)
	if Hours.whole(): Extras.box("nights")["hour"] = 6.0 # and it's the next morning when he gets home
	if twist != "" and n >= 2 and at("was_%s_%s" % [k, twist]) == 0:
		put("was_%s_%s" % [k, twist])
		G.points += 2
		var name_: String = TWISTS[k].filter(func(q: Array) -> bool: return q[0] == twist)[0][1]
		g.ui.toast("Stamped: %s" % name_, "%d of %d on the board." % [twists(), all_twists()], UI.AMBER)
		if twists() == all_twists(): await g.story._new_hat("nightcrown")
	if k == "lib": # it's gone back in its cupboard
		g.guards.clear()
		g.place.drop("The Buffer")
		g.place.drop("The Other Buffer")
	put("stars_" + k, maxi(n, was))
	put("runs", at("runs") + 1)
	G.points += 5 if was == 0 else 1
	if was == 0: G.cred += 1
	Sound.play("win")
	g.ui.toast("SIX O'CLOCK. " + "★".repeat(n) + "☆".repeat(3 - n), "%s Pay: %s. And $%d." % [RATINGS[n], JOBS[k].pay, n * WAGE], UI.GREEN)
	Purse.earn(g, n * WAGE)
	put("paid_" + k)
	if was == 0 and finished() < ORDER.size(): g.ui.toast("More night work", "There's another card up on the board.", UI.AMBER)
	if was == 0 and finished() == ORDER.size(): await g.story._new_hat("nightvisor")
	G.save()


# ================================================================ saying hello, afterwards

static func _said(s: Story, who: String) -> bool:
	var l: Array = []
	match who:
		"Merv":
			l = [[["Merv", "A lady asked me for directions today."], ["Norb", "To where?"], ["Merv", "Away from the pumps. But she ASKED, Norbert."]],
				[["Merv", "I sold a gum. I've framed the wrapper."], ["Norb", "What did you do with the gum?"], ["Merv", "He took it. That's how SELLING works."]],
				[["Merv", "I still do the hats. Not to fool anybody. It's nice to have a busy day."]]]
			if at("end_gulp") == 1: l.append([["Merv", "Dot comes Thursdays. She buys a milk. I give her a coupon. Then I go over there and buy it BACK."], ["Norb", "That's just the economy."]])
			else: l.append([["Merv", "You came in on Tuesday. In the sombrero."], ["Norb", "That was a RANCHER."], ["Merv", "...Course it was. He tipped very well."]])
		"Gary":
			if G.place != "pudding": return false
			l = [[["Gary", "I'M ON A BREAK."], ["Norb", "Who's watching the mall?"], ["Gary", "NOBODY. IT'S BEEN FINE."], ["Gary", "I'VE BEEN SHOUTING. SORRY. I WRITE LIKE THIS, TOO."]],
				[["Gary", "SHE'S READ THE SAME BOOKS AS ME."], ["Norb", "I know, Gary. I FILED them."]],
				[["Gary", "No running."], ["Norb", "I'm walking."], ["Gary", "I know. I was telling my heart."]]]
		"Big Lorraine":
			if stars("lib") == 0 or G.place != "pudding": return false
			l = [[["Big Lorraine", "Hauled a load to Reno. Turned right around. There's a page he hadn't answered."], ["Norb", "You could just TALK to him. He's there."], ["Big Lorraine", "We do both, sugar."]],
				[["Big Lorraine", "Two years I pictured him tall."], ["Norb", "And?"], ["Big Lorraine", "I'm tall. It's covered."]],
				[["Big Lorraine", "He's teaching me a knot. I've known it since I was six. Don't you say a word."]]]
		"Mr. Fabrice":
			l = [[["Mr. Fabrice", "Spring next. I'm thinking yellow. I'm thinking one enormous EGG."], ["Norb", "What does the egg mean?"], ["Mr. Fabrice", "It means \"Spring\", dear."]],
				[["Mr. Fabrice", "You're standing with your weight on the left. The dummies noticed."], ["Norb", "The dummies noticed?"], ["Mr. Fabrice", "I notice. I tell them. It's a small staff."]],
				[["Mr. Fabrice", "A woman stopped. In the street. She put her bags DOWN."], ["Mr. Fabrice", "Forty years. It was worth it for the bags."]]]
		"Mr. Hobb":
			l = [[["Mr. Hobb", "Front desk. ...That's what she used to say. I've got her voice for it, nearly."]],
				[["Mr. Hobb", "Somebody called at three. I answered it. Do you know how good that is? Being the one who ANSWERS?"]],
				[["Mr. Hobb", "I've put you down for Room 11. Whenever you like. The bell works."], ["Norb", "What if nobody comes?"], ["Mr. Hobb", "I'm right downstairs, son."]]]
		"Opal":
			l = [[["Opal", "At the tone, the time will be... oh, it's you. It'll be five past YOU."]],
				[["Opal", "I had a whole night's sleep. I got up, and I didn't know what time it was."], ["Norb", "Was it terrible?"], ["Opal", "I had TOAST, baby."]],
				[["Opal", "You said \"three seventeen\" like you were telling on it."], ["Norb", "It KNEW what it did."]]]
		"Regular Steve":
			if G.place != "nw_farm": return false
			l = [[["Regular Steve", "SHH. DEBORAH HAS JUST DROPPED OFF."], ["Norb", "Which one's Deborah?"], ["Regular Steve", "THE ONE WHO SNORES IN A CIRCLE."]],
				[["Regular Steve", "I HAVE SLEPT FOR AN ENTIRE HOUR. I HAD A PICTURE IN MY HEAD. IT MOVED."], ["Norb", "That's a dream, Steve."], ["Regular Steve", "THERE WAS A LAMP IN IT."]],
				[["Regular Steve", "GUS COUNTED THIRTEEN TODAY. HE SAID \"GOOD\"."]]]
	if l.is_empty(): return false
	await Workshop.say(s, l[Workshop._next("nw" + who.to_lower().replace(" ", ""), l.size())])
	G.save()
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which == "nightcrown": # a cap, with a moon on it
		m.cyl(Vector3(0, y - 0.005, 0), 0.17, 0.19, 0.11, Color("20264a"), 15, 0, 18).cyl(Vector3(0, y + 0.1, 0), 0.2, 0.19, 0.03, Color("2a3260"), 15, 0, 18)
		m.at(Vector3(0, y + 0.01, 0.13), Vector3(18, 0, 0)).box(Vector3(0, 0, 0.05), Vector3(0.26, 0.014, 0.13), Color("0e1020")).at()
		m.ball(Vector3(0, y + 0.07, 0.185), Vector3(0.045, 0.045, 0.015), Color("fff0b0"), 0, 1.2).cyl(Vector3(0, y + 0.005, 0), 0.176, 0.176, 0.02, Color("d8b860"), 0, 0, 18)
		return true
	if which != "nightvisor": return false
	m.cyl(Vector3(0, y, 0), 0.165, 0.16, 0.06, Color("2a6a4a"), 15, 0, 18)
	m.at(Vector3(0, y + 0.015, 0.13), Vector3(14, 0, 0)).box(Vector3(0, 0, 0.05), Vector3(0.3, 0.014, 0.2), Color("4ad88a"), 0, 0.35).at()
	m.box(Vector3(0, y + 0.035, 0.166), Vector3(0.14, 0.036, 0.008), Color("f0d070"))
	return true


## Looks at every card, works every shift, and does it all once more to see that it still can.
static func robot(g: Game) -> void:
	var s := g.story
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	Extras.box("nights").clear()
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the nights: " + what)
		return ok
	await g.go("pudding", BOARD)
	g.ui.fade(0.0, 0.0)
	if g._robot.film != "": await g._robot.snap("board")
	if not need.call(g.place.things.has("nw_board"), "no board"): return
	g.set_hour(15.0, true)
	for round in 4:
		for k: String in ORDER:
			if round > 0 and g._robot.film == "": print("  twist ", k, " ", round)
			if not need.call(posted(k), k + " isn't on the board yet"): return
			if round == 0 and k == "gulp": # the page itself, the first time
				await s.use("nw_board")
			if G.place != JOBS[k].place: await go_to(s, k)
			if not need.call(G.place == JOBS[k].place, "never got to " + k): return
			for id: String in g.place.things.keys():
				if id.begins_with("nw_") and id not in ["nw_out", "nw_clock"]: await s.use(id)
			await s.use("nw_clock")
			if not need.call(on != null, "never clocked in at " + k): return
			if g._robot.film != "": await g._robot.snap("in-" + k)
			on.fast = true
			var t := Time.get_ticks_msec()
			var shot := 0
			while on != null:
				await on.mime()
				shot += 1
				if g._robot.film != "" and shot in [2, 9]: await g._robot.snap("at-%s-%d" % [k, shot])
				await g.get_tree().process_frame
				if not need.call(Time.get_ticks_msec() - t < 90000, "stuck in " + k): return
			while g.busy > 0: await g.get_tree().process_frame
			if not need.call(stars(k) > 0, "nothing for " + k): return
			print("NIGHT ", k, " ", stars(k))
			if g._robot.film != "" and round == 1: await g._robot.snap("after-" + k)
			for who: String in g.place.folk.keys():
				for i in 3: await s.use("@" + who)
			await s.use("nw_out")
			if not need.call(G.place == "pudding" and absf(g.hour - (6.0 if Hours.whole() else 15.0)) < 0.1, "the wrong place, or the wrong time, after " + k): return
		if g._robot.film != "" and round == 0:
			for q: Vector3 in [Vector3(40.4, 0, 63.4), Vector3(63.0, 0, 37.4), Vector3(48.6, 0, 48.4)]:
				g.norb.position = g.place.nearest_free(q)
				g.place.enter(g.norb.position)
				await g._robot.snap("town")
		for who: String in ["Merv", "Gary", "Big Lorraine"]:
			for i in 4: await s.use("@" + who)
		if g.place.things.has("nw_window"): await s.use("nw_window")
	need.call(medal("nw_all") and "nightvisor" in G.owned, "no hat")
	need.call(medal("nw_twists") and "nightcrown" in G.owned, "only %d of %d twists" % [twists(), all_twists()])


class Jobs extends Workshop.Paper:
	## Six cards on a board. A card that isn't up yet is only a pin.
	var chosen := ""
	var n := 0
	var no := 0.0

	func begin() -> void:
		n = int(o.get("n", 0))

	func auto() -> void:
		chosen = "gulp"
		end(1.0)

	func step(dt: float) -> void:
		no -= dt

	func card(i: int) -> Rect2:
		return Rect2(area.position + Vector2(20 + (i % 3) * 292, 54 + (i / 3) * 244), Vector2(256, 230))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var was := n
		if e.is_action_pressed("g_right"): n = posmod(n + 1, 6)
		elif e.is_action_pressed("g_left"): n = posmod(n - 1, 6)
		elif e.is_action_pressed("g_down") and n < 3: n = n + 3
		elif e.is_action_pressed("g_up") and n > 2: n -= 3
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseMotion:
			for i in 6:
				if card(i).has_point(mouse_at(e)): n = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and not card(n).has_point(mouse_at(e)): return
			if Nights.posted(Nights.ORDER[n]):
				chosen = Nights.ORDER[n]
				Sound.play("paper")
				end(1.0)
			else:
				no = 0.5
				Sound.play("bonk", -8.0)
		else: return
		if was != n: Sound.play("pick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(690)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		draw_rect(area.grow(18), Color("6a4a34"))
		draw_rect(area.grow(4), Color("b88a58"))
		for i in 60: draw_circle(area.position + Vector2((i * 173) % 880, (i * 97) % 540), 2.0, Color(0.3, 0.18, 0.08, 0.25))
		middle(Vector2(area.get_center().x, area.position.y + 38), "NIGHT WORK", 32, Color("3a2414"), Kit.bold)
		for i in 6:
			var k: String = Nights.ORDER[i]
			var j: Dictionary = Nights.JOBS[k]
			var r := card(i)
			var here := i == n
			if here: r.position.x += sin(t * 60.0) * 5.0 * maxf(0.0, no)
			if not Nights.posted(k):
				draw_rect(r, Color(0, 0, 0, 0.12))
				if here: draw_rect(r.grow(4), UI.AMBER, false, 3.0)
				draw_circle(r.position + Vector2(128, 18), 6.0, Color("b8443a"))
				hand(r.position + Vector2(28, 116), "(there's a pin, but no card yet)", 22, Color("5a3a1e"), 200)
				continue
			if here: draw_rect(r.grow(7), UI.AMBER)
			sheet(r, [Color("f6f0dc"), Color("f4e8a8"), Color("cfe4f0"), Color("e4f0c8"), Color("f4d4dc"), Color("e0d4f4")][i])
			draw_circle(r.position + Vector2(128, 12), 6.0, Color("b8443a"))
			hand(r.position + Vector2(16, 44), j.want, fit(Kit.hand, j.want, 25, 228), Color("8a2a2a"), 230)
			hand(r.position + Vector2(16, 72), j.name, fit(Kit.hand, j.name, 21, 228), INK, 230)
			hand(r.position + Vector2(16, 98), j.found if Nights.stars(k) > 0 else j.how, 18, Color("4a4a5a"), 232, 116)
			var got := Nights.stars(k)
			for q in 3: _star(r.position + Vector2(30 + q * 30, 210), 11.0, q < got)
			if got > 0: # the nights that had something the matter with them
				for q in Nights.TWISTS[k].size():
					var c := r.position + Vector2(154 + q * 34, 210)
					var ok := Nights.at("was_%s_%s" % [k, Nights.TWISTS[k][q][0]]) > 0
					draw_circle(c, 13.0, Color("7a3a8a") if ok else Color(0, 0, 0, 0.12))
					if ok: draw_circle(c + Vector2(5, -3), 10.0, [Color("f6f0dc"), Color("f4e8a8"), Color("cfe4f0"), Color("e4f0c8"), Color("f4d4dc"), Color("e0d4f4")][i])
			if got == 0: hand(r.position + Vector2(112, 216), "signed, " + (j.boss as String), fit(Kit.hand, "signed, " + (j.boss as String), 17, 126), Color("4a4a5a"), 140)
		middle(Vector2(area.get_center().x, area.end.y + 48), "%s: take the job     %s: leave it" % [Controls.key("use"), Controls.key("back")], 21, UI.DIM)

	func _star(c: Vector2, r: float, full: bool) -> void:
		var pts := PackedVector2Array()
		for i in 11: pts.append(c + Vector2.from_angle(-PI / 2 + i * PI / 5) * (r if i % 2 == 0 else r * 0.45))
		if full: draw_colored_polygon(pts.slice(0, 10), Color("d89a20"))
		draw_polyline(pts, Color("6a4a1a"), 1.6)
