class_name DayOff
extends Verity
## SPOILERS. No Further Action: somebody's been leaving official notices all over town, one on everything, and the town thinks it's
## being inspected again. It rolls out everything it's got for a man who came to read the meter. The real one's on Norb's porch, with
## Mom's lid. He isn't inspecting anything. It's his day off, the first in eleven thousand years, and he's never had to spend one.
## Case dayoff, steps ao_*, after chapter nine. The small games are in dayoff_games.gd. How it goes: docs/spoilers/dayoff-SPOILERS.md

const AUD := "The Auditor"
const MEL := "Melvin"
const ASIDES := ["ao"]
const HATS := [["ao_form", "Form Nine, Folded", "It's a hat. It's also an application for one.", "won"]]
const LOOKS := {"Melvin": {"skin": "d8a888", "hair": "6a5a48", "hair_style": "short", "top": "c8c4a0", "legs": "4a5a6a", "badge": true, "belly": 0.35, "tall": 0.98}}
const NAMES := {"Melvin": "d8d08a", "Everybody": "ffd86a"}
const MEDALS := {"ao_done": ["Approved", "I taught a man to do nothing. He took notes.", "See No Further Action through to the end."]}
const NEWS := {"dayoff": {"when": ["after", 999], "case": "dayoff", "say": ["There's a notice on my trash can", "It's got a STAMP on it. It's in The Files ({board})."]}}
const FACTS := [
	"There's a town that voted itself \"Fine\". It came second.",
	"There was a snowflake as big as a frying pan. Montana, 1887. It's in the record books. Nobody thought to KEEP it.",
	"The first weekend was one day long. Somebody ASKED for the other one.",
	["@Wanda", "Pie's the only food that gets a window."],
	["@Sheriff Buckley", "Traffic cones used to be concrete. They took it very PERSONALLY when you hit one."],
]

const CASES := [
	{"id": "dayoff", "from": 7, "needs": ["ch9"], "sticker": "print", "gift": "ao_form", "tell": 0, "title": "No Further Action", "lead": "There's a notice on my trash can. It's got a number, and a stamp. Somebody's inspecting this town. AGAIN.",
		"post": ["TOWN FOUND ADEQUATE", "\"We'll take it,\" says Sheriff", "Pudding Falls gave a full civic welcome on Wednesday to a man who'd come to read a meter. He has asked if he can come back next month. He has asked if there'll be a band."],
		"stops": [
			{"at": "normbin", "place": "pudding", "hint": "The trash can, out front. There's something STAPLED to it.", "got": "\"No. 1. Trash can.\" He'd only just gotten here. He hadn't warmed up.", "talk": [["Norb", "\"NO. 1. TRASH CAN. HOLDS TRASH. ADEQUATE.\""], ["Norb", "It's got a number. It's got a stamp. It's in very NEAT handwriting."], ["Norb", "I know what this is. Somebody's INSPECTING us. The last time we got inspected, they took the town up."], ["Norb", "...And it says number one. So there's a number two."]], "story": "ao_notes"}],
		"at": "@Mrs. Hendershot", "place": "pudding", "hint": "He's gone home. There's one thing left in the file. Mrs. Hendershot had her BINOCULARS on him all day.", "talk": [["Norb", "I don't get it, Mrs. Hendershot. It was his day off. He still put a notice on everything he saw."], ["Mrs. Hendershot", "Not everything, dear. \"8:52. Walked right by the bank.\""], ["Mrs. Hendershot", "What do you suppose they ARE?"]],
		"q": ["It's a LIST. We're being REMOVED", "They're thank you notes. With a STAMP", "He can't help it. It's a condition"], "right": 1,
		"wrong": ["He didn't take a thing, dear. He brought a dish back.", "", "He helped it from six o'clock till nine, dear. I've got it here. \"Put down pencil. Had seconds.\""],
		"after": [["Mrs. Hendershot", "Some people say it with flowers. I don't suppose they've got any, where he works."], ["Norb", "He gave my trash can an \"adequate\"."], ["Mrs. Hendershot", "That was five in the morning, dear. He hadn't warmed up."], ["Norb", "And I spent all DAY with him. He didn't put one on me."], ["Mrs. Hendershot", "It was on the back of your robe. All afternoon. I thought you knew."], ["Mrs. Hendershot", "It came off in my hedge. I've been keeping it flat for you."], [null, "paper"], ["Norb", "\"NO. 7. NORBERT PLUNKETT. SEE NO. 5.\""], ["Norb", "What's number five?"], ["Norb", "...It's the bench."], ["Mrs. Hendershot", "And what did he say about the bench, dear?"], ["Norb", "He crossed out \"adequate\"."]],
		"truth": "He had one day off in eleven thousand years. He spent the first half of it on our porch, working up to the doorbell.", "end": "Melvin came back on Monday. We don't have a meter on Mondays. He brought his own sash."},
]
## [flag, what to do, about it, the notice, whoever's there]
const NOTES := [
	["ao_n2", "Find number two", "It'll be close. Mrs. Hendershot's out, and she's cutting her lawn with scissors.", "ao_t2"],
	["ao_n3", "Find number three", "\"Next: duck pond.\" It's behind the trees, across Maple Street.", "ao_t3"],
	["ao_n4", "Find number four", "\"Next: was told there is pie.\" There's only one place that tells people that.", "ao_t4"],
	["ao_n5", "Find number five", "\"Next: sit down.\" The square's got three benches. He'd want the one with a view.", "ao_t5"]]
const OFF := [
	["ao_sat", "Teach him to sit down", "The lawn chairs, by the side of the house. It's where I trained.", "ao_chair"],
	["ao_talked", "Teach him to talk about nothing", "Mrs. Hendershot's hedge. She's the best there is.", "ao_hedge"],
	["ao_wasted", "Teach him to waste something", "The duck pond. He's got four million forms. He's brought some.", "ao_pond"]]

var _at := 0


static func box() -> Dictionary: return Extras.box("ao")
static func over() -> bool: return int(G.cases.get("dayoff", 0)) == -1
static func play(which: String) -> Mini: return DayOffGames.play(which)
static func steps(s_: Story) -> Array: return DayOff.new(s_)._steps()
static func medal(id: String) -> bool: return id == "ao_done" and over()


static func about(who: String) -> Array:
	if not over(): return []
	return {"Mom": ["She got her lid back. She'd already lent it out again by the time he sat down."], "Mrs. Hendershot": ["She talked about a hedge for nine minutes, and nothing happened. It was a masterclass."]}.get(who, [])


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or not over() or G.flags.has("resume") or G.special != "": return
	if not p.things.has("ao_kept"): p.put("ao_note", 93.9, 32.9, 90, {"no": "5"}, Places.u("ao_kept", "Notice No. 5", "\"BENCH. ADEQUATE.\" And that's crossed out. \"NICE.\" ...He means me.", {"free": true}))
	if not p.folk.has(MEL): p.person(MEL, 95.4, 35.6, 20, "stand")
	if G.seconds >= float(box().get("due", 0.0)) and not p.folk.has(AUD): # he put in for another day
		var a := p.person(AUD, 93.2, 32.0, 90, "sit")
		a.wear(_dressed(true))
		if not p.things.has("ao_his"): p.put("ao_lid", 93.3, 33.1, 0, {}, {"id": "ao_his", "free": true, "y": 0.5})


## His other days off, in order. He's getting better at it. After that they go around, a bit shorter.
const VISITS := [
	[[AUD, "Day Off, Two. I was late."], ["Norb", "YOU were late?"], [AUD, "There was a cloud. I pulled over."], ["Norb", "What did it look like?"], [AUD, "I am not at liberty to... No. I am. It was a duck."]],
	[[AUD, "Day Off, Three. I have brought the stapler."], ["Norb", "To do some stapling?"], [AUD, "No. It is also having a day off."], ["Norb", "...Hello, stapler."], [AUD, "It does not have to answer."]],
	[[AUD, "Day Off, Four. I said \"some weather\" to a man at the bus stop."], ["Norb", "What did he say?"], [AUD, "He said, \"You can say that again.\""], ["Norb", "So what did you do?"], [AUD, "I said it again."]],
	[[AUD, "Day Off, Five. I turned one down."], ["Norb", "One of yours?"], [AUD, "No. A cloud. It was not very good."], ["Norb", "You're getting picky."], [AUD, "I am getting picky. ...I will put that on the form. Under \"progress\"."]],
	[[AUD, "Day Off, Six. Somebody in Filing asked me for one."], ["Norb", "A day off? What did you say?"], [AUD, "I said, \"Who will cover?\" It is what I always say."], [AUD, "And then I said that I would."], ["Norb", "..."], [AUD, "There is a chart now. It has stickers. Some of them are ducks."]]]
const LATER := [
	[[AUD, "I wasted a stamp this morning. I stamped the table."], ["Norb", "How was it?"], [AUD, "Approved."]],
	[[AUD, "Mrs. Hendershot kept me for forty minutes."], ["Norb", "What about?"], [AUD, "I could not tell you. It was marvelous."]],
	[[AUD, "I have to be back by midnight."], ["Norb", "What happens at midnight?"], [AUD, "It is somebody else's turn."]]]


static func hello(s_: Story, who: String) -> bool:
	if not over() or s_.g.place.key != "pudding": return false
	if who == AUD: return await _visit(s_)
	if who != MEL: return false
	var l := [[[MEL, "I'm not here officially. I just thought I'd stand where I stood."], ["Norb", "Is there anything to read?"], [MEL, "No. ...Somebody waved, though."]],
		[[MEL, "I did a street in Dayton this morning. Forty houses. One lady said, \"Oh. It's you.\""], ["Norb", "That's nearly a parade."], [MEL, "That's what I thought."]],
		[[MEL, "Your numbers are still going down, by the way."], ["Norb", "That's classified."], [MEL, "I put \"windy\"."]]]
	var n := int(box().get("len", 0))
	box()["len"] = n + 1
	await s_._case_talk(l[n % l.size()])
	return true


## He's on the bench again. A few words the first time, and then the clouds, for as long as anybody likes.
static func _visit(s_: Story) -> bool:
	var n := int(box().get("days", 0))
	if G.seconds >= float(box().get("due", 0.0)):
		box()["days"] = n + 1
		box()["due"] = G.seconds + 1500.0
		await s_._case_talk(VISITS[n] if n < VISITS.size() else LATER[(n - VISITS.size()) % LATER.size()])
		return true
	s_.g.lock()
	await s_.say(AUD, "There is room.")
	var i := await s_.g.ask(["(Sit down for a bit.)", "\"I won't keep you.\""])
	s_.g.hush()
	s_.g.loose()
	if i == 0: await s_.g.play(DayOffGames.play("clouds2"))
	else: await s_._case_talk([[AUD, "TAKE CARE."], ["Norb", "Of what?"], [AUD, "They never say."]])
	return true


# ================================================================ things

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "ao_form": return false
	var c := Color("ffd8e0")
	for sx: float in [-1.0, 1.0]: m.at(Vector3(0, y + 0.09, sx * 0.055), Vector3(sx * -16, 0, 0)).box(Vector3.ZERO, Vector3(0.44, 0.2, 0.012), c).box(Vector3(0, 0.14, 0), Vector3(0.24, 0.1, 0.012), c).box(Vector3(0, 0.02, sx * 0.008), Vector3(0.3, 0.014, 0.004), Color("a8405a")).box(Vector3(-0.04, -0.03, sx * 0.008), Vector3(0.22, 0.014, 0.004), Color("a8405a")).at()
	m.box(Vector3(0, y - 0.01, 0), Vector3(0.46, 0.05, 0.3), c.darkened(0.08))
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"ao_note": # a pink notice, on a wire stand
			m.size = Vector3(0.4, 1.1, 0.4)
			m.cyl(Vector3.ZERO, 0.13, 0.12, 0.03, Color("6a5a3a"), 0, 0, 14).bar(Vector3(0, 0.03, 0), Vector3(0, 0.8, 0), 0.012, Color("8a7a58"))
			m.at(Vector3(0, 0.98, 0.01), Vector3(-10, 0, -3)).box(Vector3.ZERO, Vector3(0.36, 0.46, 0.015), Color("ffb8cc")).say(Vector3(0, 0.12, 0.012), Vector3.ZERO, "No. " + String(o.get("no", "2")), 0.12, Color("5a1a2a"), "bold")
			for i in 3: m.box(Vector3(-0.02, 0.0 - i * 0.05, 0.01), Vector3(0.24 - (i % 2) * 0.05, 0.014, 0.004), Color("8a3a4a"))
			m.cyl(Vector3(0.1, -0.17, 0.004), 0.045, 0.045, 0.008, Color("a02a3a"), 0, 0, 14).at()
		"ao_boat": # Form Nine, folded
			m.size = Vector3(0.5, 0.3, 0.3)
			var c := Color("ffd8e0")
			for sx: float in [-1.0, 1.0]: m.at(Vector3(0, 0.1, sx * 0.07), Vector3(sx * 24, 0, 0)).box(Vector3.ZERO, Vector3(0.44, 0.16, 0.012), c).at()
			m.box(Vector3(0, 0.03, 0), Vector3(0.34, 0.02, 0.12), c.darkened(0.1)).at(Vector3(0, 0.2, 0), Vector3(0, 0, 45)).box(Vector3.ZERO, Vector3(0.15, 0.15, 0.012), c).at()
		"ao_lid":
			m.size = Vector3(0.4, 0.05, 0.3)
			m.soft(Vector3(0, 0.02, 0), Vector3(0.4, 0.035, 0.3), 0.03, Color("7ab8d8")).box(Vector3(0, 0.04, 0), Vector3(0.2, 0.006, 0.05), Color("f0e8c8"))
		_: return false
	return true


# ================================================================ telling it

func _open(wait := 1.0) -> void:
	g.lock()
	g.ui.fade(0.0, 1.0)
	await g.wait(wait)
	g.loose()


func _again(l: Array) -> void:
	_at += 1
	g.bark(l[_at % l.size()])


func _next(l: Array) -> String:
	for q: Array in l: if not G.did(q[0]): return q[3]
	return ""


## Three eyes, a sash, and somebody's cardigan.
func _auditor(x: float, z: float, turn: float, pose := "stand") -> Person:
	var p := _put(AUD, x, z, turn, pose)
	p.wear(_dressed(G.did("ao_wasted")))
	return p


## Whoever's only going by keeps out of the two of them, till Sides.back().
func _just_us(at: Vector3) -> void:
	Sides.aside(g.place, at, 6.0, [AUD])


# ---------------------------------------------------------------- WEDNESDAY MORNING

func _notices() -> void:
	if G.place != "pudding" or s.now.id != "ao_notes": return
	var p := g.place
	for q: Array in [["ao_t2", 34.0, 36.0, 0, "2"], ["ao_t3", 36.6, 43.9, 0, "3"], ["ao_t4", 13.6, 58.6, 0, "4"], ["ao_t5", 93.9, 32.9, 90, "5"]]:
		if not p.things.has(q[0]): p.put("ao_note", q[1], q[2], q[3], {"no": q[4]}, Places.u(q[0], "Notice No. " + q[4], "", {"reach": 1.7, "free": true}))
	for n: String in ["Mrs. Hendershot", "Sheriff Buckley", "Wanda", "Kiran"]: p.drop(n)
	_put("Mrs. Hendershot", 32.8, 36.2, 60)
	_put("Sheriff Buckley", 37.7, 43.8, 20)
	_put("Wanda", 12.4, 57.0, 0)
	_put("Kiran", 95.0, 31.4, 250)


func _notes_run() -> void:
	await _open()
	if G.did("ao_n2"): return
	await talk([["Norb", "Everybody's out. It's nine in the morning. The Sheriff just went by with a duck."], ["Norb", "They've all seen it. They've all seen a notice. They remember what happened LAST time."], ["Norb", "Find the notices. Find the man. Look adequate."]])


func _note(id: String, lines: Array) -> void:
	Sound.play("paper")
	await talk(lines)
	s.done(id)


func _n2() -> void:
	if G.did("ao_n2"):
		_again(["\"WAITED WITH THEM.\" He stood here for an hour and ten minutes. With gnomes.", "\"BUS DID NOT COME.\" It never does."])
		return
	await _note("ao_n2", [["Norb", "\"NO. 2. GNOMES. NINE. ALL FACING EAST. ASKED WHY. WAS TOLD: 'THE BUS.' WAITED WITH THEM.\""], ["Norb", "\"BUS DID NOT COME. STAYED ANYWAY.\""],
		["Mrs. Hendershot", "Five o'clock until ten past six, dear. He gave me a nod. I gave him one back. He wrote it down."], ["Norb", "What did he look like?"], ["Mrs. Hendershot", "Tall. A mustard cardigan. Somebody knitted that with love, and then ran out of wool."],
		["Norb", "An inspector. In a cardigan. He's disguised as somebody's grandfather."], ["Mrs. Hendershot", "\"Adequate.\" I've had this lawn forty years. I want \"good\", Norbert. Hold the other end of this ruler."], ["Norb", "It says \"NEXT: DUCK POND.\""]])


func _n3() -> void:
	if G.did("ao_n3"):
		_again(["\"LEFT BREAD.\" He did, too. It's been cut into very EVEN squares.", "The Sheriff's duck has got a price on it. It's facing the wrong way."])
		return
	await _note("ao_n3", [["Norb", "\"NO. 3. DUCK POND. COUNTED THE DUCKS. NONE. COUNTED THEM AGAIN. NONE. LEFT BREAD.\""], ["Norb", "What are you doing, Dale?"], ["Sheriff Buckley", "Putting a duck in. I'm not getting written up for an empty pond."], ["Norb", "That one's wood."], ["Sheriff Buckley", "It's a start."],
		["Norb", "What kind of inspector leaves bread?"], ["Sheriff Buckley", "The kind that's planning on ducks."], ["Norb", "...That's the smartest thing you've ever said."], ["Sheriff Buckley", "I read it on one of your posters."], ["Norb", "\"NEXT: WAS TOLD THERE IS PIE.\""]])


func _n4() -> void:
	if G.did("ao_n4"):
		_again(["\"UNABLE TO FILE.\" There's a crumb on it. It's been LAMINATED by butter.", "Wanda's put out the good napkins. They've got a FOLD in them."])
		return
	await _note("ao_n4", [["Norb", "\"NO. 4. PIE. ASKED FOR ONE. WAS GIVEN ONE. WAS ASKED IF I WANTED MORE. UNABLE TO FILE.\""], ["Wanda", "Big quiet fella. He looked at that pie till it went cold, sugar. Then he ate it all at once, and he had to hold on to the table."],
		["Norb", "What did he say?"], ["Wanda", "He said, \"Is it always this?\" I said, \"Wednesdays it's cherry.\""], ["Norb", "That's code."], ["Wanda", "He left a tip. It's a receipt for a tip."], ["Norb", "Did he have anything with him?"], ["Wanda", "Something flat, under his arm. Blue. He wouldn't put it down. I set a plate on it, and he moved the plate."],
		["Norb", "It's a clipboard. A blue one. That's the highest kind."], ["Norb", "\"NEXT: SIT DOWN.\" ...That's either a bench or a threat."]])


func _n5() -> void:
	if G.did("ao_n5"):
		_again(["\"NICE.\" That isn't even a CATEGORY.", "There's a piece of yellow wool on the armrest. He got up and sat down a lot."])
		return
	await _note("ao_n5", [["Norb", "\"NO. 5. BENCH. SAT. STOOD UP. SAT AGAIN. ADEQUATE.\""], ["Norb", "He's crossed out \"ADEQUATE\"."], ["Norb", "He's put \"NICE\"."], ["Kiran", "Is that bad? That feels bad, man. That's like when my dad says \"interesting\"."],
		["Norb", "He was here for two hours. There's wool on it. There's a mark, where he put his clipboard down. It's got round corners."], ["Norb", "There's no \"NEXT\" on this one."], ["Norb", "So this is the last thing he looked at. And then he went to write his report."]])
	var i := await pick("ao_theory", ["\"He's going to close the town.\"", "\"He's going to close the bench.\"", "\"We've got till noon.\""])
	await talk([[["Kiran", "Again? I just restocked."]], [["Kiran", "Dude. It's the only one with a back."]], [["Kiran", "Why noon?"], ["Norb", "It's ALWAYS noon."]]][i])
	await talk([["Sheriff Buckley", "NORBERT! There's a fella at the edge of town! He's got a van, and a clipboard, and he's looking at a HOUSE!"], ["Norb", "He's here. Get everybody. Get the good banner. Line up in the square, and nobody say anything TRUE!"]])
	s.done("ao_called")


# ---------------------------------------------------------------- NOON

const LINE := [["Sheriff Buckley", 93.4], ["Brad", 94.9], ["Regular Steve", 96.4], ["Wanda", 97.9], ["Gus", 99.4]]


func _parade() -> void:
	if G.place != "pudding" or s.now.id != "ao_noon": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	for q: Array in LINE: _put(q[0], q[1], 34.4, 0)
	_put("Mrs. Hendershot", 91.6, 35.4, 40)
	_put("Kiran", 101.2, 35.0, 330)
	_put("Dot", 90.8, 34.2, 60, "arms")
	if not g.place.things.has("ao_banner"): g.place.put("sign", 96.4, 32.9, 0, {"t": "WELCOME, SIR\nEVERYTHING'S FINE", "w": 3.6, "h": 0.9, "y": 1.7, "px": 0.26, "c": "8a2f3a"}, {"id": "ao_banner", "free": true})


func _noon_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.9)
	g.cam(Vector3(96.6, 0, 35.6), 9.5)
	await g.wait(1.0)
	await say("Sheriff Buckley", "Chins up. Shirts in. Steve, count your arms.")
	await say("Regular Steve", "TWO. I AM KEEPING THE OTHERS IN MY COAT.")
	await say("Norb", "Nobody talk. Nobody float. When he looks at you, be dull. I'll keep you all down.")
	g.hush()
	var w := _put(MEL, 105.0, 37.0, 270)
	Sound.play("ding")
	await g.walk(w, Vector3(101.6, 0, 36.9), 2.2)
	g.loose()
	var k := await g.play(play("line"))
	g.lock()
	await g.walk(w, Vector3(98.2, 0, 36.9), 3.0)
	w.turn(PI, true)
	g.face(g.norb, w)
	await say(MEL, "...")
	await say(MEL, "Is this... for ME?")
	await say("Sheriff Buckley", "Welcome to Pudding Falls, sir. It's an honor to be looked at." if k > 0.5 else "Welcome to Pudding Falls, sir. That was swamp gas. All five of them.")
	await say(MEL, "I'm only here for the meter.")
	await say("Norb", "(\"The meter.\" He's got a meter. He's going to MEASURE us.)")
	await say("Wanda", "Pie, sugar? It's cherry. There's more. There's as much as it takes.")
	await say("Mrs. Hendershot", "I've made you a sash, dear.")
	await say(MEL, "I've done this nine years. Mostly people shut the curtains. I had a man hide behind his own lamp.")
	g.hush()
	Sound.play("cheer")
	w.wear(_sashed())
	await g.wait(0.9)
	await say("Everybody", "HOORAY FOR THE METER!")
	g.hush()
	g.loose()
	var i := await pick("ao_ask", ["\"Is there anything ELSE you'd like, sir?\"", "\"How are we DOING, sir?\"", "\"Can I see your PEN, sir?\""])
	await talk([[[MEL, "Well. If it's no trouble. ...Is there a band?"], ["Gus", "I've got a kazoo."], [MEL, "I'd love a kazoo."]], [[MEL, "You're doing great. This is the best house on my route."], ["Norb", "We're the best house?"]], [[MEL, "It's a ballpoint. It says \"PUDDING POWER & LIGHT\"."], ["Norb", "...That's a big department."]]][i])
	await talk([["Norb", "...The notices are pink. That form's yellow. Sir. What does it SAY on your clipboard?"], [MEL, "\"300 Maple Street. Read meter. Beware of hat.\""], ["Norb", "...He's the METER man."], ["Everybody", "..."],
		["Sheriff Buckley", "You mean I bought a DUCK for the electric company?"], [MEL, "Do I have to give back the sash?"], ["Mrs. Hendershot", "No, dear. It's got your measurements."], ["Norb", "Then who's been sitting on our bench?"], [MEL, "Oh. Is it a tall fella? Yellow cardigan?"], [MEL, "He's on your porch. He's been there since I pulled up. I thought he was a coat rack."]])
	s.done("ao_wrongman")


static func _sashed() -> Dictionary:
	var l: Dictionary = LOOKS[MEL].duplicate()
	l["sash"] = "c8283a"
	return l


# ---------------------------------------------------------------- THE PORCH

func _porch() -> void:
	if G.place != "pudding" or s.now.id != "ao_porch": return
	if g.place.folk.has("Mom"): g.place.drop("Mom")
	_auditor(11.0, 34.75, 180, "hold")


func _porch_run() -> void:
	await _open()
	await talk([["Norb", "He's facing the door. He's got his finger out. He's about an inch from the bell."], ["Norb", "He isn't pressing it. He's just... NEAR it."]])


func _met() -> void:
	var a: Person = g.place.folk[AUD]
	_just_us(Vector3(12.0, 0, 35.4))
	g.cam(Vector3(12.0, 0, 36.2), 7.0)
	g.lock()
	await g.walk(g.norb, g.place.nearest_free(Vector3(12.9, 0, 34.9)), 2.2, 270) # beside him, not in front
	g.loose()
	g.face(g.norb, a)
	g.face(a, g.norb)
	await talk([[AUD, "Good afternoon. I have been here since eleven. I do not have an appointment."], ["Norb", "It's you. It's the... WE'RE ADEQUATE! It says so! It's on the TRASH CAN!"], [AUD, "I know. I wrote it."], ["Norb", "You're closing the town."], [AUD, "No."], ["Norb", "You're closing the bench."], [AUD, "I would not touch the bench."], ["Norb", "Then what do you want?"], [AUD, "I am returning a lid."], [null, "clunk"], ["Norb", "..."]])
	await talk([["Norb", "\"B. PLUNKETT.\" That's not a clipboard. That's tupperware."], [AUD, "It said to. It was on the tuna."], ["Norb", "Then what's all this? The gnomes! The BREAD! You were on that bench for two HOURS!"], [AUD, "I was early. I had not planned for that. I looked at things. Then I wrote down that I had."],
		["Norb", "In what capacity?"], [AUD, "None. It is my day off."]])
	var i := await pick("ao_when", ["\"When was your LAST one?\"", "\"You get DAYS OFF?\"", "\"Who's doing the auditing?\""])
	await talk([[[AUD, "This is it."], ["Norb", "This is your last one?"], [AUD, "It is also my first."]], [[AUD, "I get one. I am having it now."]], [[AUD, "Nobody. I left a cone."]]][i])
	await talk([[AUD, "I have applied every year. For eleven thousand years. It was always turned down."], ["Norb", "That's MONSTROUS. Who turned it down?"], [AUD, "I did."], [AUD, "There was nobody to cover."], ["Norb", "So what changed?"], [AUD, "Somebody put a cardigan on me. I was asleep for nine hours. And when I woke up, nothing had gone wrong."], [AUD, "It was very upsetting."],
		["Norb", "Mother's at the store. Supper's not till six."], [AUD, "That is five hours. ...What does one DO?"], ["Norb", "On a day off?"], [AUD, "I have brought a pencil."], ["Norb", "...Sir. I haven't had a MONDAY since 2006. You have come to the greatest living expert."]])
	g.cam_back()
	Sides.back()
	s.done("ao_porched")


# ---------------------------------------------------------------- HOW TO DO NOTHING

func _lessons() -> void:
	if G.place != "pudding" or s.now.id != "ao_off": return
	var p := g.place
	if p.folk.has("Mom"): p.drop("Mom")
	if p.folk.has("Mrs. Hendershot"): p.drop("Mrs. Hendershot")
	if not p.things.has("ao_chair"): p.put("lawnchair", 4.6, 32.3, 15, {}, Places.u("ao_chair", "The other lawn chair", "", {"reach": 1.8, "free": true}))
	if not p.things.has("ao_chair2"): p.put("lawnchair", 3.6, 34.1, 25, {}, {"id": "ao_chair2", "free": true})
	if not p.things.has("ao_hedge"): p.put("hedge", 24.5, 32.5, 90, {}, Places.u("ao_hedge", "Mrs. Hendershot's hedge", "", {"reach": 1.9, "free": true}))
	if not p.things.has("ao_pond"): p.put("ao_note", 37.8, 43.9, 0, {"no": "9"}, Places.u("ao_pond", "The edge of the pond", "", {"reach": 1.9, "free": true}))
	p.things["ao_pond"]["node"].visible = false
	_put("Mrs. Hendershot", 27.9, 34.4, 280) # side by side as he sees it, or the one hides the other
	if not G.did("ao_sat"): _auditor(3.4, 31.0, 20)
	elif not G.did("ao_talked"): _auditor(25.6, 34.0, 80)
	else: _auditor(36.4, 44.0, 0)


func _off_run() -> void:
	await _open()
	if G.did("ao_sat"): return
	await talk([["Norb", "Lesson one. This is a chair."], [AUD, "I am familiar with chairs."], ["Norb", "You're familiar with benches. Behind them. With a hammer. This one tips back."]])


## He goes on ahead, to the next lesson.
func _ahead(flag: String) -> void:
	await g.ui.fade(1.0, 0.4)
	G.flags[flag] = true
	g.norb.pose = "stand"
	Sides.back()
	_lessons()
	g.cam_back()
	await g.ui.fade(0.0, 0.4)
	s.done(flag)


func _chair() -> void:
	if G.did("ao_sat"):
		_again(["It's still warm. He tipped it back FOUR times.", "I'll come back to it. I ALWAYS come back to it."])
		return
	g.lock()
	await g.ui.fade(1.0, 0.4)
	var a := _auditor(4.6, 32.4, 15, "sit")
	a.position.y = 0.05
	g.norb.position = Vector3(3.6, 0, 34.2)
	g.norb.turn(deg_to_rad(25), true)
	g.norb.pose = "sit"
	_just_us(Vector3(4.6, 0, 33.4))
	g.cam(Vector3(4.6, 0, 33.4), 6.5)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	await talk([[AUD, "I am sitting."], ["Norb", "Good. Now stop."], [AUD, "Stop sitting?"], ["Norb", "Stop doing it. Just let it happen TO you."], [AUD, "..."], [AUD, "What is the deliverable?"], ["Norb", "There's no deliverable. There's clouds. You look at one, and you say what it looks like."]])
	await g.play(play("clouds"))
	await talk([[AUD, "How long were we doing that?"], ["Norb", "I don't know."], [AUD, "Nobody KEPT it?"], ["Norb", "It's just gone. It went by. That's the good part."], [AUD, "..."], [AUD, "I have dropped my pencil."], ["Norb", "Leave it."], [AUD, "..."], [AUD, "I am leaving it. I can hear it down there. But I am leaving it."]])
	await _ahead("ao_sat")
	g.loose()


func _hedge() -> void:
	if not G.did("ao_sat"):
		_again(["That's lesson two. You don't start a man on conversation. He could HURT himself."])
		return
	if G.did("ao_talked"):
		_again(["She's still talking. There's nobody there. She's warming down."])
		return
	await talk([["Norb", "Lesson two. You go up to somebody, and you talk to them about nothing. And then you go away again."], [AUD, "What is it for?"], ["Norb", "Nobody knows. Just watch her."], [AUD, "Madam. You have a hedge."], ["Mrs. Hendershot", "I do, dear."], [AUD, "..."]])
	var i := await pick("ao_hint", ["(Whisper: \"Say it's a NICE one.\")", "(Whisper: \"Ask how it's BEEN.\")", "(Whisper: \"Look up. Say 'some WEATHER'.\")"])
	await talk([[[AUD, "It is a nice one."], ["Mrs. Hendershot", "Isn't it? It was Harold's idea. I just kept up the argument."]], [[AUD, "How has it been?"], ["Mrs. Hendershot", "Oh, you know. Up and down. Mostly up. It's a hedge."]], [[AUD, "SOME WEATHER."], ["Mrs. Hendershot", "Oh, there's always some, dear. I'd worry if there was none."]]][i])
	await talk([[AUD, "..."], [AUD, "And what happens now?"], ["Mrs. Hendershot", "Well, now I say, \"I won't keep you.\""], [AUD, "You were keeping me?"], ["Mrs. Hendershot", "Only a little."], [AUD, "..."], [AUD, "I did not mind being kept."], ["Norb", "And now you say \"take care\", and you go."], [AUD, "Of what?"], ["Norb", "They never say."], [AUD, "TAKE CARE."], ["Mrs. Hendershot", "What a sweet man. He's got three eyes, dear, did you see? And he used every one."],
		[AUD, "There was no purpose to that. At any point. I kept waiting for it. I would like to do it again."]])
	g.lock()
	await _ahead("ao_talked")
	g.loose()


func _pond() -> void:
	if not G.did("ao_talked"):
		_again(["That's lesson three. It's the hard one. He's got to work up to it.", "He's not ready. He'd ask the pond for ID."])
		return
	if G.did("ao_wasted"): return
	await talk([["Norb", "Lesson three. This is the one that breaks people. You've got to WASTE something."], [AUD, "No."], ["Norb", "It can be small."], [AUD, "I have never wasted anything. I once kept a comma."], ["Norb", "What's in your pockets?"], [AUD, "Form Nine. It is the \"Wait, Hold On\". We had four million printed."], ["Norb", "And how many are left?"], [AUD, "Four million."], ["Norb", "Give me one."]])
	var i := await pick("ao_fold", ["(Fold it into a boat.)", "(Fold it into a hat.)", "(Fold it into a trilby.)"])
	Sound.play("paper")
	await talk([[["Norb", "There. It's a boat."], [AUD, "It was a legal document."], ["Norb", "It still is. It's just got a sail."]], [["Norb", "There. It's a hat."], [AUD, "It has a hole in the bottom."], ["Norb", "That's where YOU go."]], [["Norb", "It's a... the brim's not... hold on."], [AUD, "It is a boat."], ["Norb", "It's a trilby. ...It's a boat."]]][i])
	g.lock()
	_just_us(Vector3(36.0, 0, 45.6))
	g.cam(Vector3(36.0, 0, 45.6), 8.5)
	await say(AUD, "Now what?")
	await say("Norb", "Now you let GO of it.")
	var ice := Seasons.white(g.place) # the pond's shut for the winter, and it goes even better
	await say(AUD, "...It is frozen." if ice else "...It will get wet.")
	await say("Norb", "Then it's got nothing to hold it back." if ice else "It'll get SO wet.")
	g.hush()
	await g.wait(0.9)
	Sound.play("whoosh" if ice else "splash", -6.0)
	_boat(0)
	await g.wait(1.2)
	await say(AUD, "...It is going around.")
	await say(AUD, "Nobody is stopping it.")
	g.hush()
	await g.wait(0.8)
	await say(AUD, "Give me another one.")
	g.hush()
	await g.ui.fade(1.0, 0.5)
	for k in range(1, BOATS.size()): _boat(k)
	g.set_hour(17.7, true)
	Sound.play("whoosh" if ice else "splash", -4.0)
	if not g.robot: await g.ui.title("FOUR HOURS LATER.", "", 1.8)
	_auditor(36.4, 44.0, 0).wear(_dressed(true))
	await g.ui.fade(0.0, 0.8)
	await g.wait(0.9)
	await say("Sheriff Buckley", "Norbert? There's a FLEET on the duck pond.")
	await say(AUD, "It is a waste. It is a complete and total waste.")
	await say(AUD, "Look at them go.")
	await say(AUD, "It was empty this morning. I wrote that down. ...I will have to correct the form.")
	g.hush()
	await g.wait(1.0)
	await say("Norb", "...He's a natural.")
	g.hush()
	g.cam_back()
	Sides.back()
	g.loose()
	s.done("ao_wasted")


const BOATS := [[36.6, 46.4, 20], [38.2, 45.8, 80], [39.9, 46.6, 130], [37.2, 47.8, 200], [40.6, 48.0, 300], [38.8, 48.8, 250], [36.0, 48.2, 40], [38.9, 47.2, 160]]


func _boat(k: int) -> void:
	var q: Array = BOATS[k]
	g.place.put("ao_boat", q[0], q[1], q[2], {}, {"id": "ao_b%d" % k, "free": true})


static func _dressed(hat_: bool) -> Dictionary:
	var l: Dictionary = Cast.look(AUD).duplicate()
	l.erase("sash")
	l["coat"] = "d8b04a"
	if hat_: l["hat"] = "ao_form"
	return l


# ---------------------------------------------------------------- SUPPER

func _table() -> void:
	if G.place != "pudding" or s.now.id != "ao_supper": return
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	_put("Mom", 17.6, 29.7, 0)
	_auditor(16.6, 30.8, 0, "sit")
	if dad_home(): _put("Dad", 18.6, 29.9, 330)


func _supper() -> void:
	g.lock()
	g.norb.position = Vector3(15.7, 0, 32.0)
	g.norb.turn(deg_to_rad(110), true)
	g.cam(Vector3(16.6, 0, 31.4), 7.5)
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	await say("Mom", "Well, there you are. I was wondering about that lid.")
	await say(AUD, "Madam. I am returning this. It is undamaged. I have kept it level.")
	g.place.put("ao_lid", 17.3, 31.5, 10, {}, {"id": "ao_back", "free": true, "y": 0.8})
	Sound.play("clunk")
	await say("Mom", "All that way. You could have just rung the bell, sweetie.")
	await say(AUD, "I was working up to it.")
	if dad_home(): await say("Dad", "You don't want to rush a doorbell.")
	await say("Mom", "Sit. It's tuna. There's a corner piece.")
	await say(AUD, "...I asked you once what it was called.")
	await say("Mom", "You did. And I said \"tuna casserole\", and your face fell right off.")
	await say(AUD, "I was on duty. It had to go on the form.")
	await say("Mom", "And what is it when you're not?")
	g.hush()
	g.loose()
	var i := await pick("ao_called_it", ["\"It's called SUPPER, sir.\"", "\"It's called seconds. You'll see.\"", "(Pass him a fork.)"])
	await talk([[[AUD, "Supper."], [AUD, "...There was no box for that."]], [[AUD, "I have not had firsts."], ["Mom", "He's right, though, hon."]], [[AUD, "..."], [AUD, "Thank you. I will not be signing for this."]]][i])
	g.lock()
	await g.wait(0.6)
	Sound.play("slam")
	g.stage.shake = 0.2
	g.cam(Vector3(17.0, 0, 31.8), 8.0)
	var l := [["Sheriff Buckley", 16.1, 33.3], ["Wanda", 19.2, 31.7], ["Brad", 18.7, 32.8], ["Gus", 17.5, 33.2], [MEL, 15.4, 30.4]]
	for q: Array in l: _put(q[0], q[1], q[2], 180)
	g.place.folk[MEL].wear(_sashed())
	await say("Sheriff Buckley", "BARB! Lock the doors! The real one's still LOOSE! He's tall, he's got a yellow...")
	for q: Array in l: g.face(g.place.folk[q[0]], g.place.folk[AUD])
	await say("Sheriff Buckley", "...cardigan.")
	g.hush()
	await g.wait(1.2)
	await say("Gus", "He's got a hat on.")
	await say("Brad", "Nobody move. He can only see you if you're adequate.")
	await say(AUD, "I am off duty.")
	await say("Sheriff Buckley", "What does that MEAN, son?")
	await say("Norb", "It means he can have SECONDS, Dale.")
	await say("Mom", "There's plenty. Get some chairs. Wipe your feet. Is that a sash?")
	await say(MEL, "They gave it to me. I'm not taking it off.")
	g.hush()
	await g.ui.fade(1.0, 0.7)
	g.set_hour(21.0, true)
	for n: String in ["Sheriff Buckley", "Wanda", "Brad", "Gus"]: g.place.drop(n)
	_put(MEL, 18.9, 32.2, 200, "hold")
	var a := _auditor(16.3, 29.8, 60, "hold")
	g.face(a, g.place.folk["Mom"])
	await g.ui.fade(0.0, 0.8)
	await say(MEL, "I did get around to that meter, Mrs. Plunkett.")
	await say("Mom", "Oh, good. Is it all right?")
	await say(MEL, "It's going backwards.")
	await say(MEL, "It's been going backwards since 1989.")
	await say("Mom", "That'll be Glorna. She likes to plug in.")
	await say("Norb", "(I've been turning off lights. For THIRTY YEARS.)")
	await say(AUD, "I must go. It is nearly tomorrow.")
	await say("Mom", "Here. That's for your lunch. It's what was left.")
	Sound.play("clunk")
	await say(AUD, "It has a lid on it.")
	await say("Mom", "It does, hon. I'll want that back.")
	g.hush()
	await g.wait(1.4)
	await say(AUD, "...")
	await say(AUD, "Then I would have to come again.")
	await say("Mom", "I suppose you would.")
	await say(AUD, "I would have to put in for another day.")
	await say("Norb", "Will they give you one?")
	await say(AUD, "...I know the man.")
	g.hush()
	Sound.play("stamp")
	await g.wait(0.7)
	await g.ui.fade(1.0, 1.0)
	if not g.robot: await g.ui.title("NO FURTHER ACTION", "Day Off, One. Approved.", 3.2)
	g.cam_back()
	g.loose()
	box()["due"] = G.seconds + 900.0
	s.done.call_deferred("ao_fed")


func _steps() -> Array:
	var l := [
		{"id": "ao_notes", "place": "pudding", "spot": "porch", "turn": 0.0, "hour": 9.0, "title": ["WEDNESDAY. NINE IN THE MORNING.", "Adequate"], "goal": NOTES[0][1], "sub": NOTES[0][2], "goals": NOTES, "need": ["ao_called"], "at": func() -> String: return _next(NOTES), "cast": _notices, "run": _notes_run,
			"on": {"ao_t2": _n2, "ao_t3": _n3, "ao_t4": _n4, "ao_t5": _n5,
				"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "This one's a quarter inch over, dear. It's always that one."]]),
				"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "If anybody asks, son, it was here when I got here."]]),
				"@Wanda": func() -> void: await talk([["Wanda", "I've wiped the pie, sugar. I don't know why. You can't wipe a pie."]]),
				"@Kiran": func() -> void: await talk([["Kiran", "Should I put a shirt on over this shirt?"]])},
			"verbs": {"ao_t2": "Read it", "ao_t3": "Read it", "ao_t4": "Read it", "ao_t5": "Read it"}, "after": func() -> void: await g.ui.fade(1.0, 0.7)},
		{"id": "ao_noon", "place": "pudding", "spot": Vector3(96.4, 0, 36.0), "turn": 0.0, "hour": 12.0, "title": ["THE SQUARE. NOON.", "Everything's Fine"], "goal": "", "sub": "", "need": ["ao_wrongman"], "cast": _parade, "run": _noon_run, "after": func() -> void:
			await g.ui.fade(1.0, 0.7)
			g.cam_back()
			if g.place.things.has("ao_banner"): g.place.remove("ao_banner")},
		{"id": "ao_porch", "mom_away": true, "place": "pudding", "spot": Vector3(11.4, 0, 39.0), "turn": 180.0, "hour": 13.0, "title": ["MAPLE STREET. ONE O'CLOCK.", "Near The Bell"], "goal": "Talk to the man on the porch", "sub": "He's seven feet tall. He's got a cardigan on. He's holding something blue.", "need": ["ao_porched"], "at": "@" + AUD, "cast": _porch, "run": _porch_run, "on": {"@" + AUD: _met}, "after": func() -> void: await g.ui.fade(1.0, 0.6)},
		{"id": "ao_off", "mom_away": true, "place": "pudding", "spot": Vector3(6.4, 0, 34.5), "turn": 200.0, "hour": 13.5, "goal": OFF[0][1], "sub": OFF[0][2], "goals": OFF, "need": ["ao_sat", "ao_talked", "ao_wasted"], "at": func() -> String: return _next(OFF), "cast": _lessons, "run": _off_run,
			"on": {"ao_chair": _chair, "ao_hedge": _hedge, "ao_pond": _pond,
				"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "I hear he put \"stayed anyway\", dear. About my gnomes. I've had it framed already."]]),
				"@" + AUD: func() -> void: await talk([[AUD, "I am ready. I have cleared my afternoon. There was nothing in it. I cleared it anyway."]] if not G.did("ao_sat") else [[AUD, "She has a hedge. I have thought of an opening remark."]] if not G.did("ao_talked") else [[AUD, "I have a pocket full of forms, and I am standing by a pond. I do not like where this is going."]])},
			"verbs": {"ao_chair": "Sit down", "ao_hedge": "Start a conversation", "ao_pond": "Waste something"}, "after": func() -> void: await g.ui.fade(1.0, 0.8)},
		{"id": "ao_supper", "place": "pudding", "spot": Vector3(15.7, 0, 32.0), "turn": 110.0, "hour": 18.0, "title": ["SIX O'CLOCK.", "What Is It Called?"], "goal": "", "sub": "", "need": ["ao_fed"], "cast": _table, "run": _supper, "after": func() -> void:
			if g.place.things.has("ao_back"): g.place.remove("ao_back")
			G.flags["resume_spot"] = "kitchen"
			s.come_back()}]
	for q: Dictionary in l: q.merge({"aside": true, "no_cases": true})
	return l


static func robot(g_: Game) -> void:
	var st := g_.story
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.flags["party"] = true
	await g_.go("pudding", "square")
	st.people("pudding")
	if not g_.place.things.has("ao_kept") or not g_.place.folk.has(MEL): push_error("ROBOT FAILED: nobody kept the notice, or the sash")
	for i in 4: if not await hello(st, MEL): push_error("ROBOT FAILED: Melvin has nothing to say")
	for k in 8:
		box()["due"] = 0.0
		if not await hello(st, AUD) or int(box().get("days", 0)) != k + 1: push_error("ROBOT FAILED: he didn't get his day off")
	await hello(st, AUD)
	if not medal("ao_done"): push_error("ROBOT FAILED: it wasn't approved")
