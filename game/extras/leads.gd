class_name Leads
extends RefCounted
## SPOILERS (small ones). False leads. In some cases, one of the things he's told isn't so. It goes on the list with his other clues, and
## before he names anybody he has to say which of them can't be true. That's instead of showing the clue that proves it (see proof.gd).
##
## It's only ever something somebody SAID, never something he saw, and it can't be true if one of the other clues is ("against").
## Another file's case can bring its own as `"false": {...}`, the same as these:
## "stop": who tells him, by stop. "talk": what they say, after what's there already. "line": how it's written down.
## "against": the clue that says otherwise. "or": other stops where something wasn't so either. "right": what he says when he's got it.
##
## Extras.box("leads"): by case, "told", and "out" once he's crossed it out.

const ALL := {
	"crunch": {"stop": 1, "against": 0, "line": "He told Wanda he isn't from around here. He's only passing through.",
		"talk": [["Norb", "Is he from town?"], ["Wanda", "He says not, hon. He says he's only passing through."], ["Wanda", "He's said it every Tuesday since March."]],
		"right": [["Norb", "He posted it from the Comet, right before I read it. And nobody who's only passing through has got a \"usual\"."], ["Norb", "He's as local as I am."]]},
	"gasman": {"stop": 1, "against": 2, "line": "He told Ms. Quill he's from Washington. He's never set foot in the Sheriff's office.",
		"talk": [["Norb", "Did he say who he is?"], ["Ms. Quill", "He said he was from Washington. He said he had never set foot in the Sheriff's office."], ["Norb", "I didn't ask about the Sheriff's office."], ["Ms. Quill", "No. Neither did I."]],
		"right": [["Norb", "He's never set foot in there? He keeps his notebook behind their coffee."], ["Norb", "That's not a man from Washington. That's a man with a favorite mug."]]},
	"klaus": {"stop": 2, "against": 3, "line": "The Sheriff heard a truck go up on her lawn this morning.",
		"talk": [["Sheriff Buckley", "There was a truck, though. This morning. I heard it go right up on her grass."], ["Norb", "A TRUCK? Did you see it?"], ["Sheriff Buckley", "I was in bed, son. But it was a very clear noise."]],
		"right": [["Norb", "I've been over that lawn on my knees. A truck leaves tracks, and there's not one on it."], ["Norb", "He was in bed. He heard a truck the way I hear helicopters."]]},
	"pages": {"stop": 2, "against": 1, "line": "Ms. Quill says it could be the printer. It chews up anything that's left near it.",
		"talk": [["Norb", "It couldn't have been an accident, could it?"], ["Ms. Quill", "There's always the printer. It chews up anything that's left near it."], ["Norb", "I KNEW there was something about that printer."]],
		"right": [["Norb", "Those pages weren't chewed. I know chewed. They were cut, dead straight, forty one times."], ["Norb", "So Ms. Quill's wrong about something. I didn't know that could happen."]]},
	"missed": {"stop": 1, "against": 3, "line": "He's got a long black car. Wanda saw it outside, when he came in.",
		"talk": [["Norb", "What's he driving?"], ["Wanda", "There was a car out front when he came in, hon. Long. Black. I figured it was his."], ["Norb", "It's always a long black car."]],
		"right": [["Norb", "He's been running after me all day. He's still getting his breath back. Who does that, if he's got a car?"], ["Norb", "Somebody else was parked there. It was just a car. They do make them in black."]]},
	"stars": {"stop": 2, "against": 0, "line": "Brad told Wanda he writes them. On his phone, over lunch, at her counter.",
		"talk": [["Norb", "And you've got no idea who's writing them?"], ["Wanda", "Oh, that's Brad, hon. He told me so himself. He says he does them on his phone. He sits right there, all lunch."]],
		"right": [["Norb", "They're all typed at Kiran's counter, at noon. And at noon, Brad's on a stool in the diner."], ["Norb", "He's bragged himself into an alibi."]]},
	"aisle9": {"stop": 1, "against": 2, "or": [1], "line": "Tyler says it's all empty back there. There's no heat on, and nobody ever goes in.",
		"talk": [["Norb", "What's behind that wall, Tyler?"], ["Tyler", "Nothing. It's, like, empty. There's no heat on. Nobody ever goes in."], ["Norb", "Have you got a stopwatch? You've gotten faster."]],
		"right": [["Norb", "Empty? It's warm in there. It bubbles. It's got a Rhonda in it."], ["Norb", "He's a good kid. He lies like he's reading it off a card."]]},
}
const ASK := ["Hold on. These can't all be true.", "Wait. Somebody's told me something that isn't so.", "Hang on. One of these doesn't go with the rest."]
const SEEN := ["No, that one's good. I saw it myself.", "I've looked at that one twice. It's true.", "Nobody told me that. I found it."]
const HEARD_SO := ["No. That goes with everything else I've got.", "There's nothing here that says that's wrong.", "I've got no reason to cross that out. I looked for one."]
const SURE := "I'm sure of this one. So what can't be true, if this is?"
const SHOWN := 4
const FACTS := ["In 1835, a newspaper said there were beavers on the Moon, and they walked on two legs. It sold out for a week. I'd have bought two."]


static func box() -> Dictionary: return Extras.box("leads")


## What there is for a case, whether he's been told it or not.
static func of(id: String) -> Dictionary: return {} if Plus.changed(id) else Cases.find(id).get("false", ALL.get(id, {}))


static func told(id: String) -> bool: return box().has(id) and not of(id).is_empty()
static func out(id: String) -> bool: return told(id) and box()[id].has("out")
static func on(id: String) -> bool: return told(id) and not out(id)


## The stop with this number in the case, whichever order he did them in.
static func stop(c: Dictionary, n: int) -> int:
	for i in c.stops.size(): if int(c.stops[i].get("slot", i)) == n: return i
	return n


## He's just heard what there was to hear at a stop. There may be one more thing.
static func after(s: Story, id: String, n: int) -> void:
	var l := of(id)
	if l.is_empty() or not Proof.asked() or Clues.from_memory(id) or stop(Cases.find(id), int(l.stop)) != n: return
	await s._case_talk(l.talk)
	box()[id] = {"told": 1}


## The ones he can cross out, by stop, and -1 is the false one. In an order of this town's own.
static func choices(id: String) -> Array:
	var c := Cases.find(id)
	var l := of(id)
	var keep := [stop(c, int(l.against))]
	var all: Array = range(Cases.clues(id).x).filter(func(i: int) -> bool: return Clues.line(id, i) != "")
	while all.size() > SHOWN - 1: all.erase(all.filter(func(i: int) -> bool: return i not in keep)[0])
	all.append(-1)
	var r := RandomNumberGenerator.new()
	r.seed = hash([NewTown.number(), "leads", id])
	for i in range(all.size() - 1, 0, -1):
		var n := r.randi() % (i + 1)
		var was: int = all[i]
		all[i] = all[n]
		all[n] = was
	return all.filter(func(i: int) -> bool: return i not in Proof.tried(id).clues.map(func(q: Variant) -> int: return int(q)))


static func words(id: String, i: int) -> String: return str(of(id).line) if i < 0 else Clues.line(id, i)


## Which of them isn't so. False if he'd sooner think about it.
static func sort(s: Story, c: Dictionary) -> bool:
	var g := s.g
	var id := str(c.id)
	var l := of(id)
	var sure := stop(c, int(l.against))
	if not box().has("shown"):
		box()["shown"] = 1
		g.ui.toast("One of these isn't true", "Cross out the one that can't be, if the others are.", UI.AMBER)
	if Proof.tried(id).has("rung"): g.ui.note([Clues.line(id, sure)], 0) # the choices are his clues already. The paper's only for the one with the ring
	else: g.ui.note([])
	await s.say("Norb", Fresh.of(ASK))
	while true:
		var all := choices(id)
		var more := Proof._more(s, id)
		s.right = all.find(-1)
		var said := await g.ask(all.map(func(i: int) -> String: return words(id, i)) + more.map(func(q: Array) -> String: return q[0]) + [Proof.LATER])
		s.right = -1
		if said >= all.size() + more.size():
			await Proof._later(s)
			return false
		if said >= all.size():
			await more[said - all.size()][1].call()
			continue
		Sound.play("paper")
		var i: int = all[said]
		if i < 0 or int(c.stops[i].get("slot", i)) in l.get("or", []):
			box()[id]["out"] = 1
			g.ui.note(Clues.got(id))
			for q: Array in l.right: await s.say(q[0], q[1])
			return true
		Proof.tried(id).clues.append(i)
		Proof.tried(id)["off"] = true
		await s.say("Norb", Fresh.of(HEARD_SO if str(c.stops[i].at).begins_with("@") else SEEN))
		Proof._missed(s, c, Proof.CLUE_COSTS)
		if Proof.tried(id).has("rung"):
			g.ui.note([Clues.line(id, sure)], 0)
			await s.say("Norb", SURE)
	return false


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(w: String) -> void: push_error("ROBOT FAILED leads: " + w)
	for i in Proof.FROM: G.cases[Cases.LIST[i].id] = -1
	var n := 0
	for c: Dictionary in Cases.LIST:
		var id := str(c.id)
		var l := of(id)
		if l.is_empty(): continue
		n += 1
		if not c.has("q") or Cases.part(id) == 0: bad.call("nobody to name in " + id)
		if not str(c.stops[int(l.stop)].at).begins_with("@"): bad.call("nobody says it in " + id)
		if str(l.line).length() not in range(8, 111): bad.call("too long to write down: " + id)
		if not l.talk.any(func(q: Array) -> bool: return str(c.stops[int(l.stop)].at) == "@" + str(q[0])): bad.call("somebody else says it in " + id)
		if int(l.against) == int(l.stop) or int(l.against) >= c.stops.size(): bad.call("nothing says otherwise in " + id)
		G.cases[id] = c.stops.size()
		if not choices(id).has(-1) or on(id) or Clues.got(id).has(l.line): bad.call("he knows it before he's told: " + id)
		await after(s, id, int(l.stop))
		if not on(id) or not Clues.got(id).has(l.line) or Clues.got(id).size() != c.stops.size() + 1: bad.call("it isn't written down: " + id)
		if Clues.got(id)[Proof.at(id, int(l.against))] != Clues.line(id, int(l.against)): bad.call("the ring's round the wrong one: " + id)
		if choices(id).size() > SHOWN or not choices(id).has(int(l.against)): bad.call("the one that says otherwise isn't there: " + id)
		g.lock()
		var got := await Proof.solve(s, c) # the robot always knows
		g.loose()
		g.hush()
		if not got.done or not got.first or not got.proof: bad.call("he worked it out, and it doesn't count: " + id)
		if box().has(id) or Clues.got(id).has(l.line): bad.call("it's still written down: " + id)
		G.cases[id] = -1
	if n < 7: bad.call("only %d of them" % n)
	# one that's wrong, and then one that's wrong again
	var c := Cases.find("stars")
	var was := [Settings.level, G.cred]
	Settings.level = 1
	G.cred = 40
	G.cases["stars"] = c.stops.size()
	box()["stars"] = {"told": 1}
	Proof.tried("stars").clues = [3]
	Proof._missed(s, c, Proof.CLUE_COSTS)
	if choices("stars").has(3) or G.cred != 39: bad.call("he can cross out the same one twice")
	Proof._missed(s, c, Proof.CLUE_COSTS)
	if not Proof.tried("stars").has("rung"): bad.call("no help after two")
	Proof.box().erase("stars")
	box().erase("stars")
	Settings.level = was[0]
	G.cred = was[1]
