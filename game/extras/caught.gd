class_name Caught
extends RefCounted
## SPOILERS (a small one). In chapter two Plorb says what the trust falls are for: "It's for next time. One day it won't be me back there."
## Once all his experiments are done and Dad's home, he's on a bench on Maple Street, one afternoon, in a hat somebody lent him,
## with one box on Experiment Two that he never filled in. Told straight in docs/spoilers/caught-SPOILERS.md.

const LOOKS := {"Plorb, Out": {"alien": true, "skin": "9a78c0", "lanyard": "e8c84a", "tie": "b03a2c", "eyes": 2, "hat": "fedora", "head": "grey", "top": "dcd8e4", "legs": "4a4658", "tall": 0.88},
	"Dad, Hatless": {"skin": "ecc4aa", "hair": "a8a098", "hair_style": "pony", "beard": "neck", "jowl": 1.0, "belly": 0.8, "top": "6a7a5a", "pat": 16, "legs": "7a6a50", "socks": "e8e4d8", "sandals": true, "glasses": "3a3a44", "tall": 1.0}}
const FACTS := ["You can't catch yourself. I've tried it. It's called sitting down."]
const BENCH := Vector3(63.0, 0, 36.0)
const HERE := Vector3(61.3, 0, 37.3) # where he stands to do it, so that falling backward is sideways to look at

const THERE := Vector3(66.2, 0, 36.6) # by the library door, too far off to have caught anybody


const LINE := "Man In Line" # who he is to anybody who goes by Circuit Hut before "Where Dad Went" has gotten there
const MET := [[LINE, "You can go ahead of me, if you're in a hurry."], ["Norb", "It's shut."], [LINE, "It says five minutes."], ["Norb", "...That's a good hat."], [LINE, "So's yours."], ["Norb", "(What a nice man. I hope his family knows where he is.)"]]


## The first time he goes by. They don't know each other from Adam.
static func hello(s: Story, who: String) -> bool:
	if who != LINE or box().has("met"): return false
	box()["met"] = true
	await s._case_talk(MET)
	return true


static func box() -> Dictionary: return Extras.box("ct")
static func ready() -> bool:
	return not box().has("done") and G.hero == "Norb" and G.special == "" and not G.flags.has("resume") and int(G.cases.get("solder", 0)) < 0 and Study.learned() >= Study.LIST.size() and Game.me != null and Game.me.story.now.get("id", "") == "after"
static func _by_day() -> bool: return Hours.light(Game.me.hour)
static func wants(id: String) -> bool: return id == "@Plorb" and Game.me.place != null and Game.me.place.has_meta("ct") and ready()


static func people(p: Place) -> void:
	if p.key != "pudding" or p.folk.has("Plorb") or not ready() or not _by_day(): return
	p.person("Plorb, Out", BENCH.x - 0.4, BENCH.z + 0.1, 0, "sit", "Plorb")
	p.set_meta("ct", true)


static func use(s: Story, id: String) -> bool:
	if id != "@Plorb" or not s.g.place.has_meta("ct") or not ready(): return false
	await _fall(s)
	return true


static var _hush := false
## No traffic while they're at it: the road's right behind the bench.
static func no_cars(_p: Place, _at: Vector3) -> bool: return _hush and Game.me != null and Game.me.busy > 0


static func _fall(s: Story) -> void:
	var g: Game = s.g
	var p: Person = g.place.folk["Plorb"]
	g.lock()
	_hush = true
	Sides.aside(g.place, HERE, 8.0, ["Plorb"]) # nobody going by stands in the middle of it
	g.cam(BENCH + Vector3(0.4, 0, 1.6), 7.0)
	await g.walk(g.norb, HERE, 2.4, 200)
	g.face(g.norb, p)
	await g.say("Norb", "PLORB? You're outside. You're on a bench.")
	await g.say("Plorb", "I'm blending in. A man lent me his hat. He said I looked cold.")
	await g.say("Norb", "That's a fedora.")
	await g.say("Plorb", "Is that bad?")
	await g.say("Norb", "...No. It's a good one.")
	await g.say("Plorb", "I've finished your file. Ten experiments. There's only one box I never filled in.")
	await g.say("Norb", "Which one?")
	await g.say("Plorb", "Experiment Two. The trust fall. It says, \"Caught by.\" I put my own name. In pencil.")
	await g.say("Norb", "Well, it WAS you back there.")
	await g.say("Plorb", "I was being paid.")
	await g.say("Norb", "...You want to do it now? HERE?")
	await g.say("Plorb", "Close your eyes, and fall backward.")
	await g.say("Norb", "And you'll catch me.")
	await g.say("Plorb", "...")
	await g.say("Plorb", "I'll be over here. With the clipboard.")
	s.right = 0 if g.robot else -1
	var i := await g.ask(["(Fall.)", "\"Is there a table?\"", "\"...Who's back there?\""])
	s.right = -1
	if i == 1:
		await g.say("Norb", "Is there a table?")
		await g.say("Plorb", "There's no table. I had it taken out.")
	elif i == 2:
		await g.say("Norb", "...Who's back there?")
		await g.say("Plorb", "That's the experiment.")
	g.hush()
	s.score("")
	await g.ui.fade(1.0, 0.9)
	Traffic.clear(g) # and whoever was already on the way
	await g.wait(0.5)
	await g.say("Norb", "(He's over there. I can hear the pencil.)")
	g.hush()
	Sound.play("whoosh", -8.0, 0.7)
	await g.wait(1.3)
	await g.say("Norb", "Oof.")
	await g.say("Somebody", "I've got you, champ.") # nobody's to see who it is till it's light
	g.hush()
	var d := g.place.person("Dad, Hatless", HERE.x - 0.44, HERE.z + 0.44, 135, "hold", "Dad")
	p.position = THERE # over there with the clipboard, where he said he'd be
	p.pose = "stand"
	g.face(p, g.norb)
	g.norb.position = HERE
	g.norb.turn(PI * 0.75, true)
	g.norb.rotation.x = -0.42
	await g.wait(0.4)
	await g.ui.fade(0.0, 1.4)
	await g.wait(1.2)
	await g.say("Norb", "...Dad?")
	await g.say("Dad", "I was only going by for milk.")
	g.hush()
	g.norb.rotation.x = 0.0
	g.face(g.norb, d)
	await g.walk(d, HERE + Vector3(-0.9, 0, 0.7), 1.4)
	d.pose = "stand"
	g.face(d, g.norb)
	g.face(g.norb, d)
	await g.say("Norb", "You don't take SOLDER to buy milk.")
	await g.say("Dad", "...")
	await g.say("Dad", "That fella in my hat asked if I could spare four seconds.")
	await g.say("Dad", "I said I owed you a few more than that.")
	g.hush()
	await g.wait(1.8)
	Sound.play("paper")
	await g.say("Plorb", "I've had to erase a word. The paper's very thin there now.")
	g.face(g.norb, p)
	await g.say("Norb", "What did you put?")
	await g.say("Plorb", "The highest mark we have.")
	g.hush()
	g.ui.toast("Experiment Two: Trust Fall", "Caught by: DAD.", UI.AMBER)
	await g.wait(1.6)
	await g.say("Norb", "...It says \"Dad\".")
	await g.say("Plorb", "Yes.")
	g.hush()
	await g.wait(1.0)
	await g.say("Plorb", "Your hat, sir.")
	await g.say("Dad", "You hang on to it. It gets cold up there.")
	g.face(d, g.norb)
	await g.say("Dad", "Well. I'd better get that milk.")
	await g.say("Norb", "I'll come WITH you.")
	await g.say("Dad", "It's only milk.")
	await g.say("Norb", "I know. I like milk.")
	g.hush()
	box()["done"] = true
	await g.ui.fade(1.0, 0.8)
	g.place.drop("Dad")
	g.place.drop("Plorb")
	Sides.back()
	_hush = false
	g.place.remove_meta("ct")
	g.cam_back()
	G.nerve = 1.0
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.8)
	g.loose()


static func robot(g: Game) -> void:
	await g.go("mall", "bus")
	if g.place.folk.has("Dad") or not g.place.folk.has(LINE): push_error("ROBOT FAILED: anybody can see who's in the line")
	else: g.norb.position = g.place.nearest_free(g.place.folk[LINE].position + Vector3(0.9, 0, 0.9))
	await hello(g.story, LINE)
	if not box().has("met") or await hello(g.story, LINE): push_error("ROBOT FAILED: he says it twice, or never")
	G.cases["solder"] = 3
	g.story.people("mall")
	if g.place.folk.has(LINE) or not g.place.folk.has("Dad"): push_error("ROBOT FAILED: he's seen the chin, and there's still a stranger under it")
	G.cases["solder"] = -1
	if ready(): push_error("ROBOT FAILED: the experiments aren't done")
	for k in Study.LIST.size(): G.looked["study_%d" % k] = 1
	await g.go("pudding", "square")
	g.hour = 14.0
	await g.ui.fade(0.0, 0.1)
	people(g.place)
	if not wants("@Plorb"): push_error("ROBOT FAILED: he isn't on his bench")
	g.norb.position = g.place.nearest_free(BENCH + Vector3(0.4, 0, 1.4)) # as near as he is when he presses the button
	var by: Person = g.place.person("Kid In A Cape", HERE.x, HERE.z + 0.6, 180, "stand", "Somebody Going By")
	use(g.story, "@Plorb")
	await g.wait(0.5)
	if by.visible: push_error("ROBOT FAILED: somebody's standing in the middle of it")
	while not box().has("done") or g.busy > 0: await g.wait(0.2)
	await g.wait(0.2)
	if by.has_meta("aside"): push_error("ROBOT FAILED: whoever went by is still out of the way")
	g.place.drop("Somebody Going By")
	if ready() or g.place.folk.has("Plorb") or g.place.folk.has("Dad") or absf(g.norb.rotation.x) > 0.01 or g.busy > 0: push_error("ROBOT FAILED: it isn't over: busy %d" % g.busy)
