class_name Plaques
extends RefCounted
## SPOILERS (a small one). Once The Human's home again (escaped.gd), the Professor asks the expert to look over the plaques in the Museum of Man.
## Six glass cases, and three things he could say about each. What he writes goes up on it, and then somebody on Vleem takes it seriously.
## When all six are done there's one plaque left, and it's his own. He can change any of the six again whenever he likes.

const GLOOB := "Professor Gloob"
const HATS := [["pq_cap", "Curator's Cap", "It says \"ASK ME\". People have been ASKING me.", "won"]]
const MEDALS := {"pq_all": ["Primary Source", "I'm in the museum. Under glass. More or less.", "Write every plaque in the Museum of Man."]}
const FACTS := [
	"Museums only put out about a twentieth of what they've got. The rest's in a BASEMENT. That's where the good stuff always is.",
	"The first museum labels were written by a princess, on little clay drums. She wrote them in three languages. For NOBODY.",
	"If you put a rope around something, people will look at it for four times as long. I've tried it with a chair."]

## For each case: what's in it, and three ways to put it: [the words on the button, what's on the glass, what's under that, what he says as it goes up,
## who's read it, and how that went].
const CASES_ := [
	["A stapler", [
		["Say what it IS", "STAPLER", "\"Stapler. It joins paper. It's always just run OUT.\"", "It's the truth. It's a very plain truth.",
			"Vleem", [["Vleem", "Somebody read your plaque. And then they went to the big one, in the square, and they put PAPER in it."], ["Norb", "And?"], ["Vleem", "It WORKS. We've all had to sit down."]]],
		["Leave them the magic", "THE BINDER.\nIT JAMS", "\"The Binder. It joins what was apart. Some days, it jams.\"", "It's the most honest thing anybody's ever written about a god.",
			"Vleem", [["Vleem", "It says it JAMS. The Binder. Some days."], ["Norb", "I'm sorry. I thought you should know."], ["Vleem", "No, no. It's been a great comfort. I've had a week like that."]]],
		["Say what they're FOR", "LENT ONCE", "\"Lent to a coworker, in 2006. Never seen again.\"", "He knows who he IS.",
			"Vleem", [["Vleem", "\"Never seen again.\" We held a moment of silence. For your stapler."], ["Norb", "...It was a RED one."], ["Vleem", "We thought it might have been."]]]]],
	["A remote", [
		["Say what it IS", "REMOTE\nCONTROL", "\"Remote control. It changes the channel. It's never where you left it.\"", "There's nothing in there about the batteries. I'm not getting INTO the batteries.",
			"Vleem 3", [["Vleem 3", "I LOST MINE ON PURPOSE. SO THAT I COULD FEEL HUMAN."], ["Norb", "How was it?"], ["Vleem 3", "HORRIBLE. IT WAS IN THE COUCH. I'M DOING IT AGAIN TONIGHT."]]],
		["Leave them the magic", "MAGIC WAND.\nHIT IT", "\"Magic wand. If it doesn't work, hit it. If it still doesn't work, point it HARDER.\"", "That's not even a lie. That's the MANUAL.",
			"Vleem 3", [["Vleem 3", "I HAVE HIT EVERYTHING IN MY HOUSE."], ["Norb", "I only meant the WAND."], ["Vleem 3", "TWO THINGS WORK NOW THAT NEVER WORKED BEFORE. ONE OF THEM IS MY BROTHER."]]],
		["Say where to look", "LOOK UNDER\nMOTHER", "\"Missing since 2011. If lost, look under Mother.\"", "It's where it was. It was where it ALWAYS was.",
			"Vleem 3", [["Vleem 3", "I LOOKED UNDER MY MOTHER."], ["Norb", "What did she SAY?"], ["Vleem 3", "NOTHING I CAN REPEAT. BUT IT WAS THERE."]]]]],
	["One sock", [
		["Say what it IS", "ONE SOCK", "\"One sock. There used to be two. Nobody knows.\"", "It's short. It's TRUE. I've never been so sad.",
			"Little Vleem", [["Little Vleem", "WHERE IS THE OTHER ONE?"], ["Norb", "Nobody KNOWS."], ["Little Vleem", "..."], ["Little Vleem", "I HAVE STARTED A BOARD. I'VE GOT STRING."], ["Norb", "...Good KID."]]],
		["Ask for it BACK", "NORB'S", "\"This one's Norb's. He'd like it back, when you're done with it.\"", "It's worth a try. My left foot's been cold since May.",
			"Little Vleem", [["Little Vleem", "DO YOU REALLY WANT IT BACK?"], ["Norb", "It's all right. You can keep it."], ["Little Vleem", "YOU CAN HAVE ONE OF MINE. I HAVE SIX."]]],
		["Give it a job", "PUPPET,\nRESTING", "\"Puppet, resting. Please don't wake it.\"", "Look at it. It's worn OUT.",
			"Little Vleem", [["Little Vleem", "I DID A PUPPET SHOW. IT WAS ABOUT A MAN WHO WANTS EVERYBODY TO BE QUIET."], ["Norb", "How does it END?"], ["Little Vleem", "THE SOCK WINS."]]]]],
	["A plunger", [
		["Say what it IS", "PLUNGER", "\"Plunger. It's for when it's blocked. You'll know.\"", "Somebody had to TELL them.",
			"Vleem 2", [["Vleem 2", "Is it true? What it's FOR?"], ["Norb", "I'm afraid so."], ["Vleem 2", "We've been giving them out at WEDDINGS."]]],
		["Leave them the magic", "ROYAL\nSCEPTER", "\"Royal scepter. Whoever's holding it has to deal with it.\"", "That's exactly how it works at MY house.",
			"Vleem 2", [["Vleem 2", "I held it. For a photograph. Only for a second."], ["Norb", "Oh no."], ["Vleem 2", "Four people have asked me about their PIPES."]]],
		["Say it's a hat stand", "HAT STAND,\nSMALL", "\"Hat stand, small. For one hat, or none.\"", "I couldn't do it. I looked at their FACES, and I couldn't do it.",
			"Vleem 2", [["Vleem 2", "It won't hold a hat."], ["Norb", "Have you tried it upside DOWN?"], ["Vleem 2", "It won't hold a hat upside down EITHER. But now it's holding the TABLE."]]]]],
	["A toaster", [
		["Say what it IS", "TOASTER", "\"Toaster. It makes toast. You don't have to watch it. You WILL, though.\"", "Everybody does. It's the best show on in the mornings.",
			"Glorna", [["Glorna", "So you don't have to lock them in FIRST, dear? I've been reading them their rights."], ["Norb", "What did they SAY?"], ["Glorna", "They were very quiet. It was toast."]]],
		["Leave them the magic", "BREAD PRISON", "\"Bread prison. Most of them do two minutes. One of them did nine.\"", "I was there. I'm not ready to talk about the nine.",
			"Glorna", [["Glorna", "I lay awake all night, dear. The one that got nine MINUTES. What did it do?"], ["Norb", "It was a bagel."], ["Glorna", "Oh, the poor thing. They never have a chance."]]],
		["Say it's the sun", "SUN, INDOOR", "\"Sun, indoor. Seats two.\"", "It's warm, it's orange, and it comes UP. I'm not wrong.",
			"Glorna", [["Glorna", "I've got mine in the window, dear. Next to the plants."], ["Norb", "How are they doing?"], ["Glorna", "One of them's lovely and brown."]]]]],
	["Pants", [
		["Say what they ARE", "PANTS", "\"Pants. One leg each side. Both at once is for experts.\"", "I'm not saying which one I am.",
			"Guard", [["Guard", "It's LEGS, sir?"], ["Norb", "It's legs."], ["Guard", "..."], ["Guard", "I've been wearing mine on my EARS. Only on weekends."]]],
		["Leave them the magic", "HATS FOR\nTWO FRIENDS", "\"Two hats, conjoined. For very close friends.\"", "I tried it once. With a goose.",
			"Guard", [["Guard", "Me and my brother tried it, sir. The two hats."], ["Norb", "How far did you get?"], ["Guard", "As far as the door."]]],
		["Say what they can DO", "SWAPPED", "\"Pants. Sometimes you get somebody else's. If yours come back pressed, you've made a friend.\"", "...It's only what HAPPENED.",
			"Guard", [["Guard", "I pressed my brother's, sir. After I'd read that."], ["Norb", "What did he SAY?"], ["Guard", "He said, \"Who ARE you?\" But he said it nicely."]]]]]]

const HUMAN := ["\"Rarely goes outside.\"", "\"Knows a lot about brims.\"", "\"Got out. Came back. Brought a friend.\""]

const GUARD := [
	[["Guard", "It's resting, sir. It had a big night."], ["Norb", "It's got MUD on it."], ["Guard", "I haven't seen any mud, sir."]],
	[["Guard", "I had it checked over. They said it needs its oil changed."], ["Norb", "I know somebody who's bringing four quarts."], ["Guard", "...That's very kind of nobody I've ever met, sir."]],
	[["Guard", "It's Thursday tomorrow."], ["Norb", "Is it?"], ["Guard", "I'm only saying, sir. I've got the bread in."]]]
const PROF := [
	[[GLOOB, "I've stopped measuring it. It didn't like it."], ["Norb", "How could you TELL?"], [GLOOB, "It beeped."]],
	[[GLOOB, "I'm on my tenth book. \"The Human: I Take It All Back.\""], ["Norb", "How's it going?"], [GLOOB, "It's mostly the title."]],
	[[GLOOB, "They've started reading the walls, you know. Before you, they only came in for the bathroom."]]]


static func box() -> Dictionary: return Extras.box("pq")
static func on() -> bool: return Escaped.over() and G.hero == "Norb" and G.special == "" and not G.flags.has("resume")
static func at(i: int) -> int: return int(box().get("c%d" % i, -1))
static func done() -> int: return range(6).filter(func(i: int) -> bool: return at(i) >= 0).size()
static func medal(id: String) -> bool: return id == "pq_all" and box().has("human")


static func left() -> Array:
	return [["Museum plaques", done() + int(box().has("human")), 7, "In the Museum of Man. The Professor will know which.", "Somebody a long way off could use an expert."]] if Escaped.over() else []


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "pq_cap": return false
	var c := Color("4a3a6a")
	m.ball(Vector3(0, y - 0.02, -0.01), Vector3(0.175, 0.15, 0.185), c, 15).cyl(Vector3(0, y - 0.02, 0), 0.182, 0.18, 0.045, Color("c8a84a"), 0, 0.2, 18)
	m.at(Vector3(0, y - 0.005, 0.17), Vector3(12, 0, 0)).box(Vector3(0, 0, 0.05), Vector3(0.26, 0.018, 0.14), Color("2a2438")).at()
	return true


static func people(p: Place) -> void:
	if p.key != "home" or not on(): return
	if not p.folk.has(GLOOB): p.person(GLOOB, 16.6, 12.6, 20)
	if not p.folk.has("Guard"): p.person("Guard", 19.4, 13.6, 330)
	for i in 6: if at(i) >= 0: _write(p, i)
	if box().has("human") and not p.things.has("pq_me"):
		p.put("sign", 11.0, 18.8, 0, {"t": "THE HUMAN,\nSOFT", "w": 1.5, "h": 0.7, "y": 0.8, "px": 0.18, "c": "4a3a5a"}, Places.u("pq_me", "Exhibit: The Human, Soft", HUMAN[int(box()["human"])] + " ...It's by the door. Everybody goes PAST it.", {"reach": 1.6}))


## Puts his words on the brass, and under it.
static func _write(p: Place, i: int) -> void:
	var th: Dictionary = p.things.get("case%d" % i, {})
	if th.is_empty(): return
	var q: Array = CASES_[i][1][at(i)]
	th["look"] = q[2]
	for l: Label3D in th["node"].find_children("*", "Label3D", true, false): l.text = q[1]


static func _which(id: String) -> int: return int(id.right(1)) if id.length() == 5 and id.begins_with("case") and id.right(1).is_valid_int() else -1
static func _here() -> bool: return on() and Game.me != null and Game.me.place != null and Game.me.place.key == "home"
static func verb(id: String) -> String: return ("Write its plaque" if at(_which(id)) < 0 else "Look at its plaque") if _here() and box().has("asked") and _which(id) in range(6) else ""
static func wants(id: String) -> bool: return _here() and (box().has("asked") and _which(id) in range(6) and at(_which(id)) < 0 or id == "@" + GLOOB and (not box().has("asked") or done() == 6 and not box().has("human")))


static func use(s: Story, id: String) -> bool:
	var i := _which(id)
	if not _here() or not box().has("asked") or i not in range(6): return false
	var g: Game = s.g
	var c: Array = CASES_[i]
	if at(i) >= 0:
		await s._case_talk([["Norb", c[1][at(i)][2]]])
	g.lock()
	s.right = 0 if g.robot else -1
	var k := await g.ask(c[1].map(func(q: Array) -> String: return q[0]) + ["Leave it"])
	s.right = -1
	g.hush()
	g.loose()
	if k > 2 or k == at(i): return true
	var first := at(i) < 0
	box()["c%d" % i] = k
	box().erase("r%d" % i)
	_write(g.place, i)
	Sound.play("stamp")
	await s._case_talk([["Norb", c[1][k][2]], ["Norb", c[1][k][3]]])
	if first: g.ui.toast("Plaque %d of 6" % done(), "The Professor's got one more thing to ask, when they're all done." if done() == 6 else "Somebody out there's going to read that.", UI.AMBER)
	return true


## Who's read one, and hasn't said so yet.
static func _read(who: String) -> int:
	for i in 6: if at(i) >= 0 and not box().has("r%d" % i) and CASES_[i][1][at(i)][4] == who: return i
	return -1


static func hello(s: Story, who: String) -> bool:
	if not _here(): return false
	var i := _read(who)
	if i >= 0:
		box()["r%d" % i] = true
		await s._case_talk(CASES_[i][1][at(i)][5])
		return true
	if who in [GLOOB, "Guard"] and box().has("asked") and await Afterwards.recall(s, who): return true
	if who == GLOOB:
		if not box().has("asked"):
			await s._case_talk([[GLOOB, "Ah! The expert! I've had LETTERS. About my plaques."], ["Norb", "What do they say?"], [GLOOB, "\"Are you SURE?\" Mostly."], [GLOOB, "Would you look them over? All six cases. Just put down what you think people ought to know."], ["Norb", "The TRUTH?"], [GLOOB, "...If you've got nothing better."]])
			box()["asked"] = true
			s.parted = true
			return true
		if done() == 6 and not box().has("human"):
			await _human(s)
			s.parted = true
			return true
		var n := int(box().get("prof", 0))
		box()["prof"] = n + 1
		await s._case_talk([[GLOOB, "%d to go. Take your time. They've been wrong for thirty years." % (6 - done())]] if done() < 6 else PROF[n % PROF.size()])
		return true
	if who == "Guard":
		var n := int(box().get("guard", 0))
		box()["guard"] = n + 1
		await s._case_talk(GUARD[n % GUARD.size()])
		return true
	return false


## The seventh.
static func _human(s: Story) -> void:
	var g: Game = s.g
	await s._case_talk([[GLOOB, "There's a line, Norbert. To READ. I've had to put the rope out."], [GLOOB, "I've got one plaque left. I've had it since we opened. It says \"THE HUMAN, SOFT\", and there's nothing under it."], ["Norb", "What do you want me to put?"], [GLOOB, "Well, I don't know. I've only ever read ABOUT you."]])
	g.lock()
	s.right = 2 if g.robot else -1
	var k := await g.ask(HUMAN)
	s.right = -1
	g.hush()
	g.loose()
	box()["human"] = k
	people(g.place)
	Sound.play("stamp")
	await s._case_talk([[GLOOB, ["Is that all?", "Is there a lot to KNOW?", "..."][k]], ["Norb", ["It's a work in progress.", "Have you got four HOURS?", "It's just the facts."][k]], [GLOOB, "I'll put it by the door. So that everybody sees it on their way OUT."]])
	if g.place.folk.has("Guard"):
		await s._case_talk([["Guard", "I'll be locking up in a minute, sir."], ["Norb", "Right. I'll get my hat."], ["Guard", "Goodnight, human."], ["Norb", "..."], ["Norb", "Goodnight."]])
	s._new_hat("pq_cap")


static func robot(g: Game) -> void:
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.flags["party"] = true
	for c: Array in CASES_:
		for q: Array in c[1]:
			for w: String in [q[2], q[3]] + q[5].map(func(l: Array) -> String: return l[1]): if w.length() > 175: push_error("ROBOT FAILED too long: " + w)
	await g.go("home", "museum")
	g.story.people("home")
	if await use(g.story, "case0"): push_error("ROBOT FAILED: nobody's asked him yet")
	await hello(g.story, GLOOB)
	for k in 3:
		for i in 6:
			box()["c%d" % i] = k
			box().erase("r%d" % i)
			_write(g.place, i)
			if not g.place.folk.has(CASES_[i][1][k][4]): g.place.person(CASES_[i][1][k][4], 14.0, 18.0)
			await hello(g.story, CASES_[i][1][k][4])
			if not box().has("r%d" % i): push_error("ROBOT FAILED: nobody read plaque %d" % i)
	for i in 6: box().erase("c%d" % i)
	for i in 6:
		await use(g.story, "case%d" % i)
		if at(i) < 0: push_error("ROBOT FAILED: there's nothing on case %d" % i)
	await hello(g.story, GLOOB)
	for i in 4:
		await hello(g.story, GLOOB)
		await hello(g.story, "Guard")
	if not medal("pq_all") or not g.place.things.has("pq_me"): push_error("ROBOT FAILED: he isn't in the museum")
