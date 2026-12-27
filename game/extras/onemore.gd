class_name OneMore
extends Verity
## SPOILERS. Everything in this town comes to eleven, and Norb wants to know who picked the number. Three cases: el1 from chapter
## two, el2 from chapter four, el3 once the story's over and Dad's home. The third one goes back to a night in October 1994
## (steps el_*), and you play him, aged nine. He counted to ten, and nobody came, so he counted one more.

const KID := "Norb, nine"
const ASIDES := ["el"]
const IDA := "Ida, 1994"
const DALE := "Deputy Dale, 1994"
const QUILL := "Miss Quill, 1994"
const WANDA := "Wanda, 1994"
const BARB := "Mom, 1994"
const NAMES := {KID: "ffd86a", IDA: "c8b0ff", DALE: "e8c070", QUILL: "a8d8a0", WANDA: "ff9ab0", BARB: "ff9ad0"}
const LOOKS := {
	KID: {"skin": "f0ccb4", "hair": "8a5c34", "hair_style": "short", "top": "3a6a8a", "print": "e8a83a", "belly": 0.6, "legs": "4a5a7a", "shoes": "a86a4a", "glasses": "2a2a34", "tall": 0.72},
	IDA: {"skin": "e8c0aa", "hair": "b0a498", "hair_style": "bun", "top": "b89ac8", "dress": "7a6a8a", "glasses": "c8a040", "belly": 0.2, "tall": 0.9},
	DALE: {"skin": "d8a07c", "hair": "2a221e", "hair_style": "messy", "beard": "tache", "top": "b09468", "legs": "5a4a36", "badge": true, "tall": 1.05},
	QUILL: {"skin": "c89878", "hair": "2a2024", "hair_style": "long", "top": "2a2a34", "print": "e84a5a", "legs": "2a2a34", "glasses": "20202a", "tall": 0.98},
	WANDA: {"skin": "a87250", "hair": "2a1e1a", "hair_style": "bun", "top": "e88aa0", "apron": "f0ece0", "legs": "3a3a44", "tall": 0.96},
	BARB: {"skin": "ecbca0", "hair": "7a4a2a", "hair_style": "curlers", "top": "e8a0b8", "dress": "8a6a9a", "glasses": "3a6ab0", "belly": 0.35, "tall": 0.93},
}
const MEDALS := {"onemore": ["And One For Luck", "Ten's a number. Eleven's a LIGHT LEFT ON.", "Find out why everything's eleven."]}
## What people see when they look at things as somebody else (see Story.other)
const SHRUGS := ["That's a grown up thing. I'll leave it.", "I'd look at that properly, but I'm busy.", "Dad'd know what that is.", "It looks different in the dark. It looks like it's thinking.", "Not now. I'm on a mission.", "I bet that's worth a hundred dollars. Or nothing.", "I'm putting that in the notebook. I'll draw it later.", "If I was taller, I'd know what that was.", "Mom says don't touch. She's not here. I'm still not touching it.", "I think it's a clue. I think EVERYTHING might be."]
const ACTUALLYS := ["Well, ACTUALLY, I'm nearly ten.", "Did you know a light year isn't a year? It's really far.", "Dad says you can fix anything with solder. Except soup.", "I know eleven kinds of screw.", "Actually, bats aren't blind. They're just listening."]
const HINTS := {}
const FILES := "I don't have any files. I've got a crayon."

const CASES := [
	{"id": "el1", "from": 2, "sticker": "eye", "title": "The Number Eleven", "lead": "Eleven dollars. Eleven minutes. Eleven seconds. I've been writing them down. It's always eleven. Somebody in this town has picked a number.",
		"post": ["TOWN FOUND TO BE \"MOSTLY ELEVEN\"", "Ten thought to be underneath", "A local man has counted everything on Maple Street, and it came to eleven. He then counted it again. The Post's own staff counted its pencils, and would rather not say."],
		"stops": [
			{"at": "pc", "place": "basement", "hint": "Go through my own records, on the computer in the basement.", "talk": [["Norb", "\"The camera cost ELEVEN dollars.\" \"He looked at me for ELEVEN seconds.\" \"Wanda says ELEVEN weeks.\""], ["Norb", "I searched my own posts for the word \"eleven\"."], ["Norb", "Eleven HUNDRED results."], ["Norb", "I'm either onto something, or I've got a very small vocabulary."]]},
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran charged me eleven dollars for a camera. Why not ten?", "talk": [["Norb", "Everything in here's eleven dollars. The camera. The cable. The OTHER cable. Who sets the prices?"], ["Kiran", "It's ten."], ["Norb", "It says eleven."], ["Kiran", "It's ten, and one for the jar."], ["Norb", "What jar?"], ["Kiran", "There's a jar. It was here when I started. You charge ten, you put one in the jar. If somebody comes in short, it comes out of the jar."], ["Norb", "Who told you that?"], ["Kiran", "The guy before me. Somebody told him."]]},
			{"at": "@Dot", "place": "pudding", "hint": "The hot dogs at the Gulp 'n' Go. I'm going to count them. Properly.", "talk": [["Norb", "I need to count your stock, Dot. It's for science."], ["Dot", "It's all moving."], ["Norb", "So's science."]], "mini": "onemore:tally",
				"then": [["Norb", "Eleven. Eleven. And then ten."], ["Dot", "Yeah. I ate one."], ["Norb", "But you put out eleven."], ["Dot", "I put out ten. And one more."], ["Norb", "One more for who?"], ["Dot", "..."], ["Dot", "Huh."]]},
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot times everything. Ask her about her minutes.", "talk": [["Norb", "When you're watching somebody, Mrs. Hendershot, how long do you wait before you write it down?"], ["Mrs. Hendershot", "Eleven minutes."], ["Norb", "I KNEW it. Why eleven?"], ["Mrs. Hendershot", "Ten minutes is a fair time to wait for anybody. And then you give it one more."], ["Norb", "Why?"], ["Mrs. Hendershot", "In case, dear."], ["Norb", "In case of what?"], ["Mrs. Hendershot", "I've got it written down somewhere. I've got it in crayon."]]}],
		"at": "@Kiran", "place": "pudding", "hint": "I've got it. Tell Kiran what's in his jar.", "talk": [["Kiran", "Go on, then. What's the big number?"]],
		"q": ["Nobody in this town can COUNT", "It's TEN. And somebody's always put one more", "Eleven's the number of the LIZARDS"], "right": 1,
		"wrong": ["I did two years of accounting, man. It's in the basement of my heart.", "", "Lizards have five on each foot. I looked it up, because of you."],
		"after": [["Kiran", "Yeah. That's what I said."], ["Norb", "But it's everybody. The diner. The gas station. The woman with the binoculars. They all do ten, and then they all do one more."], ["Norb", "And not one of them can tell me what it's for."], ["Kiran", "There's something on the bottom of the jar."], [null, "clunk"], ["Norb", "It's a bit of paper. It's been taped on for years. \"ONE MORE. JUST IN CASE.\""], ["Norb", "It's in crayon."]],
		"truth": "It was never eleven. It's ten, with one extra, all over town. Everybody does it, and nobody knows why.", "end": "A bit of paper on a jar. \"ONE MORE. JUST IN CASE.\" In green crayon. There's two letters in the corner, and somebody's spilled gravy on them."},

	{"id": "el2", "from": 4, "needs": ["el1"], "sticker": "pin", "title": "One More, Just In Case", "lead": "There were notices. Somebody told this whole town to go one past ten, in crayon. And the town DID it. Who's got that kind of power?",
		"post": ["WHO TOLD US TO?", "Town asks town", "Forty residents agreed yesterday that they've always done one more, and that somebody must have said so. \"It was on a pole,\" said one. The pole declined to comment."],
		"stops": [
			{"at": "@Ms. Quill", "place": "pudding", "hint": "If it was written down, Ms. Quill's got it. Ask at the library.", "talk": [["Norb", "Ms. Quill. How many books can I take out?"], ["Ms. Quill", "None, Mr. Plunkett. You know why."], ["Norb", "How many can anybody take out?"], ["Ms. Quill", "Ten. And one more."], ["Norb", "AHA. Where's it say that?"], ["Ms. Quill", "It's in the rules. It's the only one I didn't write. It was argued, very well, by a member of the public."], ["Norb", "Who?"], ["Ms. Quill", "Somebody who needed to be sure he'd have to come back."]]},
			{"at": "el_note0", "place": "pudding", "hint": "There's one of the notices left. On a pole, on Maple Street, near my house. I've walked past it for years.", "talk": [["Norb", "\"WHEN YOU GET TO TEN, DO ONE MORE.\" It's nearly gone. It's more tape than paper."], ["Norb", "Why's it so low? I've got to bend. I don't bend."], ["Norb", "A government man would put it at eye level. This is at BELT level."], ["Norb", "...Unless he was a very short government man."]]},
			{"at": "el_note2", "place": "pudding", "hint": "There'll be more of them. Try the poles along Maple Street, going east.", "talk": [["Norb", "\"DON'T STOP AT TEN. HE MIGHT BE ON ELEVEN.\" WHO might?"], ["Norb", "There's a drawing. It's a man. He's got a tie on. He's in a line of other men, and none of them have got faces."], ["Norb", "It's a cult. It's a cult of MEN IN TIES."]]},
			{"at": "@Lonesome Lou", "place": "hill", "hint": "Lonesome Lou's been on the air since before the notices. Take the Number 9 up WPUD Hill.", "talk": [["Norb", "Lou. How many songs do you play in an hour?"], ["Lonesome Lou", "Ten. And one more, for the fella."], ["Norb", "What fella?"], ["Lonesome Lou", "I had a call. Way back. It was past eleven at night. Little voice. He said, \"Can you play one more? He likes a song on the drive.\""], ["Norb", "Did he say who he was?"], ["Lonesome Lou", "He said he was \"the management\"."], ["Norb", "So it goes all the way to the top."], ["Lonesome Lou", "I've played it every night since, son. I don't know if he ever got home."]]}],
		"at": "@Sheriff Buckley", "place": "pudding", "hint": "Short. Crayon. Calls himself the management. Tell the Sheriff who he's looking for.", "talk": [["Sheriff Buckley", "I've got one of those notices, you know. It's in my hat. Who do you think put them up?"]],
		"q": ["The BUREAU. They're very beige, and very low down", "A cult of men in ties", "Somebody about four foot six"], "right": 2,
		"wrong": ["They laminate, Norbert. They'd never use tape.", "I've met one or two. They can't agree on lunch.", ""],
		"after": [["Sheriff Buckley", "...That's about right. That's about how high he came up to."], ["Norb", "You saw him?"], ["Sheriff Buckley", "I gave him a cone."], ["Norb", "You gave the MASTERMIND a cone?"], ["Sheriff Buckley", "He asked nicely. He wanted one more on the end, by the road. So it'd be easy to see the turn."], ["Norb", "What was his name, Dale?"], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "You want to talk to your mother about that, son. Not now. When there's time to sit down."]],
		"truth": "One small person, one night, one crayon. He got a whole town to keep going a bit longer. I've had a forum since 2007, and I can't get Brad to stop at a stop sign.", "end": "There's a cone in the Sheriff's office with a ribbon on it. He won't let anybody drive near it. The ribbon says \"N.P.\""},

	{"id": "el3", "from": 7, "needs": ["el2", "solder"], "sticker": "idea", "title": "The Eleventh One", "lead": "The Bureau's written to me. They've explained two hundred and one of my sightings. There are ELEVEN they can't. They'd like to know if I know.",
		"post": ["LIGHT LEFT ON", "Has been on for some time", "A town that has always done one more now knows why, and has decided not to stop. The Post, which has ten pages, has added this one."],
		"stops": [
			{"at": "pc", "place": "basement", "hint": "The Bureau's list is on the computer.", "talk": [["Norb", "It's from the Bureau. It's long. They've never had this much to say."]], "mail": {"title": "The other eleven", "from": "Bureau of Not Aliens", "text": "Dear Mr. Plunkett,\n\nTwo hundred and one of your reports were a balloon. We're sorry, and so is the balloon.\n\nThat leaves eleven. They're all the same one. A small white light. Low in the east. Every October, on the same night.\n\n1994 to 2004. Then it stops.\n\nIt isn't ours. We've looked. It blinks eleven times."}, "then": [["Norb", "...I remember that one. That's the FIRST one. That's the one that started it."]]},
			{"at": "@Zib", "place": "zib", "hint": "A small white light, a very long way off. I know somebody a very long way off. Ask Zib.", "talk": [["Norb", "Zib. Did you ever blink a light at Ohio?"], ["Zib", "...When I was little. I wasn't supposed to. It was past bedtime."], ["Norb", "With what?"], ["Zib", "The flashlight! Your mom gave it to me! When I was five! I did it every year, on the night she gave it to me. I pointed it at where she went."], ["Norb", "Light takes four point three YEARS to get here, Zib."], ["Zib", "I know. I thought, \"That's all right. He might still be up.\""], ["Norb", "How many times did you blink it?"], ["Zib", "Ten. I could only count to ten."], ["Norb", "It says eleven."], ["Zib", "I did one more. I don't know why. It just looked like you hadn't seen it yet."]]},
			{"at": "@Mom", "place": "pudding", "hint": "The Sheriff said to ask Mom. When there's time to sit down. There's time.", "talk": [["Norb", "Mother. October, 1994."], ["Mom", "Oh, honey. Let me turn the pan off."], [null, "go:Mom:stove"], [null, "go:Mom:Norb"], ["Mom", "I've got a shoebox. I went around after, and took a few of them down. I couldn't leave them ALL out in the rain."], ["Norb", "It's the notices. It's the crayon. You know who did it?"], ["Mom", "Look at the back, Norbert."], ["Norb", "\"PROPERTY OF N.P. AGE 9 AND 51 WEEKS.\""], ["Norb", "...That's how I do my Rs."], ["Mom", "You don't remember, do you? You had your slippers on."]], "story": "el_step"}],
		"at": "@Mom", "place": "pudding", "hint": "One question left. Ask Mom.", "talk": [["Mom", "So now you know, hon. They all did it for you. And they've never stopped."], ["Mom", "Who d'you think it's for, now? The one more?"]],
		"q": ["Dad", "BIG ELEVEN", "Whoever's late"], "right": 2,
		"wrong": ["It was, to start with. But he's been home for weeks, hon, and they're all still doing it.", "There's no such thing, Norbert. I'd have had a letter.", ""],
		"after": [["Norb", "It isn't for anybody. It's for whoever. It's so there's always one left, when you get there."], ["Mom", "That's all it ever was."], ["Norb", "I thought somebody was running this town. And it was a kid. In slippers. With a crayon."], ["Mom", "He did a lovely job."], ["Norb", "He could've used a ruler."]],
		"truth": "I counted to ten, and he didn't come. So I counted one more. And then I went out and told everybody else to. It was me. It's ALWAYS me.", "end": "Mom sets one more place than there are people. She always has. Tonight there was a knock."},
]
const JOBS := [
	["el_j_ida", "Ask Miss Ida to leave her light on", "She's next door. She turns it off at ten. She's strict.", "@" + IDA],
	["el_j_quill", "Ask at the library", "The new lady's locking up. She's got BOOTS on.", "@" + QUILL],
	["el_j_dale", "Ask the deputy", "He's outside the Sheriff's, with some cones. He's got ten. I counted.", "@" + DALE],
	["el_j_wanda", "Ask at the diner", "On Gravy Boulevard. Down Spoon Lane. I'm allowed as far as Spoon Lane.", "@" + WANDA],
	["el_j_notes", "Put up the notices", "Five poles, on Maple Street. As high as I can reach.", "el_note"]]
const NOTES := ["WHEN YOU GET\nTO TEN\nDO ONE MORE", "ONE MORE\nJUST IN CASE", "DON'T STOP AT TEN\nHE MIGHT BE\nON ELEVEN", "LEAVE A\nLIGHT ON\nPLEASE", "THIS MEANS YOU\n(THANK YOU)"]
const PINNED := ["There. That's as high as I go.", "I've done the N the right way around. MOSTLY.", "I drew him in a line. He'll be in a line. Mom says he can't leave a line.", "I put \"please\". It's not a rule, if you put please. It's a favor.", "That's the last one. That's five. ...I've got one more. I'll keep it for the radio man."]


static func steps(s_: Story) -> Array:
	return OneMore.new(s_)._steps()


static func medal(id: String) -> bool:
	return id == "onemore" and int(G.cases.get("el3", 0)) == -1


static func play(which: String) -> Mini:
	return {"tally": Tally, "ten": Ten, "ten2": Ten}[which].new({"night": which == "ten2"})


## What's left of the notices, thirty years on.
static func people(p: Place) -> void:
	if p.key != "pudding": return
	if G.hero != "Norb": return
	var look := ["\"WHEN YOU GET TO TEN, DO ONE MORE.\" It's more tape than paper.", "", "\"DON'T STOP AT TEN. HE MIGHT BE ON ELEVEN.\"", "\"LEAVE A LIGHT ON. PLEASE.\" They all did. I never noticed. It was just light.", ""]
	for i in [0, 2, 3]:
		if p.things.has("el_note%d" % i): continue
		p.put("el_note", Cover.POLES[i][0], Cover.POLES[i][1], 0, {"n": i, "old": 1}, Places.u("el_note%d" % i, "An old notice", look[i], {"reach": 1.6}))
	if int(G.cases.get("el3", 0)) == -1 and not p.things.has("el_place"):
		p.put("el_place", 16.2, 31.5, 0, {}, Places.u("el_place", "One more place", "There's always one more than there are of us. It's not a mistake. It's a policy.", {"reach": 1.5}))
	p._mark_paths()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"el_note":
			m.size = Vector3(0.4, 1.4, 0.4)
			var old: bool = o.has("old")
			m.cyl(Vector3.ZERO, 0.07, 0.07, 2.3, Color("7a5a3c"), 1)
			if o.has("bare"): return true
			var paper := Color("d8c8a0") if old else Color("fffbe8")
			m.at(Vector3(0, 1.08, 0.08), Vector3(0, 0, [-5, 3, 6, -3, 4][int(o.n)])).box(Vector3.ZERO, Vector3(0.62, 0.46, 0.015), paper).say(Vector3(0, 0.03, 0.012), Vector3.ZERO, NOTES[int(o.n)], 0.085, Color("7a9a70") if old else Color("2a8a3a"), "hand")
			for sx: float in [-0.27, 0.27]: m.box(Vector3(sx, 0.2, 0.012), Vector3(0.14, 0.05, 0.008), Color("e8e0c0") if old else Color("f8f4e0"))
			m.at()
		"el_cone":
			m.size = Vector3(0.4, 0.7, 0.4)
			m.box(Vector3(0, 0.03, 0), Vector3(0.44, 0.06, 0.44), Color("d8602a")).cyl(Vector3(0, 0.05, 0), 0.17, 0.04, 0.6, Color("e8702a")).cyl(Vector3(0, 0.28, 0), 0.115, 0.09, 0.13, Color("f8f4ec"))
			if o.has("bow"): m.ball(Vector3(-0.09, 0.62, 0.05), Vector3(0.09, 0.06, 0.03), Color("d8344a")).ball(Vector3(0.09, 0.62, 0.05), Vector3(0.09, 0.06, 0.03), Color("d8344a"))
		"el_place":
			m.size = Vector3(0.5, 0.9, 0.5)
			m.cyl(Vector3(0, 0.76, 0), 0.19, 0.19, 0.025, Color("f4f0e4"), 0, 0, 18).cyl(Vector3(0, 0.785, 0), 0.13, 0.13, 0.01, Color("e0dccc"), 0, 0, 18).bar(Vector3(-0.25, 0.77, -0.1), Vector3(-0.25, 0.77, 0.12), 0.012, Color("a8aeb4")).bar(Vector3(0.25, 0.77, -0.1), Vector3(0.25, 0.77, 0.12), 0.012, Color("a8aeb4"))
		_: return false
	return true


# ================================================================ October, 1994

func _town() -> void:
	if G.place != "pudding": return
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	for id: String in p.things.keys(): # not yet, they haven't
		if id.begins_with("nb_") or id.begins_with("town_") or id == "el_place": p.remove(id)
	if s.now.id == "el_step" or s.now.id == "el_home": _put(BARB, 12.4, 35.3, 270 if s.now.id == "el_step" else 90, "arms")
	_put(IDA, 30.4, 35.4, 0, "hips")
	_put(QUILL, 66.4, 36.5, 20)
	_put(DALE, 80.6, 36.6, 330, "hips")
	_put(WANDA, 16.4, 64.0, 20)
	for i in 5:
		var o := {"n": i}
		if not G.did("el_p%d" % i): o["bare"] = 1
		if p.things.has("el_note%d" % i):
			if p.things["el_note%d" % i].get("was", "") == str(o): continue
			p.remove("el_note%d" % i)
		p.put("el_note", Cover.POLES[i][0], Cover.POLES[i][1], 0, o, Places.u("el_note%d" % i, "A pole" if o.has("bare") else "My notice", "", {"reach": 1.7}))
		p.things["el_note%d" % i]["was"] = str(o)
	for i in 10: # Dale's, along the edge of the road, to the turn
		if not p.things.has("el_cone%d" % i): p.put("el_cone", 70.0 + i * 1.5, 39.2, 0, {}, {"id": "el_cone%d" % i, "free": true})
	if G.did("el_coned") and not p.things.has("el_cone10"): p.put("el_cone", 68.5, 39.2, 0, {"bow": 1}, {"id": "el_cone10", "free": true})
	elif not G.did("el_coned") and not p.things.has("el_gap"): p.put("el_cone", 68.5, 38.9, 0, {}, Places.u("el_gap", "The end of the cones", "", {"reach": 1.8, "free": true}))
	p._mark_paths()


## The basement, before he lived in it.
func _cellar() -> void:
	if G.place != "basement": return
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	for id: String in ["pc", "gamechair", "radio", "cork", "toys", "minifridge", "poster", "bed", "redphone", "pizza", "clothes", "treadmill", "comics", "cat", "cabinet"]:
		if p.things.has(id): p.remove(id)


func _next_job() -> String:
	for q: Array in JOBS:
		if G.did(q[0]): continue
		if q[0] == "el_j_dale" and G.did("el_cone_got"): return "el_gap"
		if q[3] != "el_note": return q[3]
		var best := ""
		var far := 999.0
		for i in 5:
			var d := g.norb.position.distance_to(Vector3(Cover.POLES[i][0], 0, Cover.POLES[i][1])) if g.norb else 0.0
			if not G.did("el_p%d" % i) and d < far:
				far = d
				best = "el_note%d" % i
		return best
	return ""


func _count(night := false) -> void:
	await g.play(Ten.new({"night": night}))


func _step() -> void:
	g.lock()
	g.ui.fade(0.0, 1.4)
	await g.wait(1.0)
	g.loose()
	await talk([[KID, "He said five minutes."], [BARB, "He went for solder, sweetheart. There'll be a line."], [KID, "It's been a hundred and NINETY minutes."], [BARB, "Then it's a good line. He's never left a line in his life, your father. He thinks it's rude."],
		[KID, "He's got the toaster half done. It's got its insides out."], [BARB, "He'll be back for that, then."], [KID, "When?"], [BARB, "..."], [BARB, "Tell you what. You count to ten. SLOWLY. And you watch that corner."]])
	await _count()
	await talk([[KID, "Ten."], [KID, "..."], [KID, "He's not there."], [BARB, "No, hon."], [KID, "Maybe I went too fast."], [BARB, "Maybe."], [KID, "Maybe he was only one more away. And I stopped."], [KID, "..."], [KID, "ELEVEN."], [null, "ring"], [BARB, "That's the phone. That might be him. Don't you move off that step."]])
	g.lock()
	g.place.drop(BARB)
	await g.wait(0.6)
	g.loose()
	await talk([[KID, "If I'd stopped at ten, I'd have missed him by one."], [KID, "What if EVERYBODY stops at ten? What if he's coming home, and they've all just turned the lights off, and shut, and gone in?"], [KID, "Somebody ought to TELL them."], [KID, "I've got a crayon. I've got my slippers on. I'll be five minutes."]])
	s.done.call_deferred("el_told")


func _asked(flag: String, lines: Array, options: Array, then: Array) -> void:
	if G.did(flag):
		g.bark(Fresh.of(["They said yes. I'm not going to ask twice. They might think about it.", "I've done this one.", "One down. I mean, one more."]))
		return
	await talk(lines)
	var i := await pick(flag, options)
	await talk(then[i])


func _ida() -> void:
	if G.did("el_j_ida"):
		g.bark("She's drawing a line down the page. The sky's on one side. I'm on the other.")
		return
	await _asked("el_j_ida", [[IDA, "Norbert Plunkett. It's past eight. You're in your slippers."], [KID, "What time do you turn your porch light off, Miss Ida?"], [IDA, "Ten o'clock. On the dot."], [KID, "What if somebody comes at a minute past?"], [IDA, "Then they ought to have come at ten."]],
		["\"He gets lost in the dark.\"", "\"It's only one more minute.\"", "\"You could WATCH for him.\""],
		[[[IDA, "...He does, doesn't he? He got lost in my hedge, in July. He was in there an hour. He was very polite about it."]], [[IDA, "And then it'd be one more after that, I suppose."], [KID, "No. Just the one. But every night."]], [[IDA, "I'm not a nosy person, Norbert."], [KID, "I know. That's why you'd be GOOD at it."]]])
	await talk([[IDA, "Well. I'm up anyway. My Kevin's away, and I don't sleep."], [IDA, "Ten o'clock. And one more minute. I'll keep an eye on your side of the hedge."], [KID, "You could write it down. So you don't forget."], [IDA, "...I've got a notebook. It's only for the sky."], [IDA, "I suppose there's room at the bottom."]])
	s.done("el_j_ida")


func _quill() -> void:
	if G.did("el_j_quill"):
		g.bark("She's put the light back on. She's reading. She's got her BOOTS on the desk.")
		return
	await talk([[QUILL, "We're shut. I've been here nine days, and I've already got a thing about it."], [KID, "How many books can I have?"], [QUILL, "Ten. You've got ten."], [KID, "I need one more."], [QUILL, "It says ten."], [KID, "WHY does it?"]])
	var i := await pick("el_quill", ["\"If I've got one more, I HAVE to come back.\"", "\"It's for my dad. For when he gets in.\"", "\"Who'd know?\""])
	await talk([[[QUILL, "..."], [QUILL, "That's the best argument I've ever heard for anything."]], [[QUILL, "Has he had a long day?"], [KID, "He's STILL having it."]], [[QUILL, "I would. I'd lie awake."], [QUILL, "...I'd quite like to have something to lie awake about."]]][i])
	await talk([[QUILL, "Which one is it?"], [KID, "\"The Little Blue Truck Goes To Sleep.\""], [QUILL, "Isn't that a bit young for you?"], [KID, "It's not for me. He does the voice."], [null, "stamp"], [QUILL, "Ten. And one more. It's a rule now. I'll write it in."], [QUILL, "Bring it back when he's read it."]])
	s.done("el_j_quill")


func _dale() -> void:
	if G.did("el_j_dale"):
		g.bark("Eleven cones. You could see that from the Moon.")
		return
	if G.did("el_cone_got"):
		g.bark("He said to put it on the end. By the turn. The end nearest home.")
		return
	await talk([[DALE, "Evening, son. Watch the hole. It's a pothole. It's my first one."], [KID, "You've got ten cones."], [DALE, "That's what they come in."], [KID, "It stops before the turn. If you were driving home, and you were tired, you'd get to the last cone and you wouldn't know."], [DALE, "Know what?"], [KID, "That it's just around the corner."]])
	var i := await pick("el_dale", ["\"Have you got one more?\"", "\"It's for public safety.\"", "\"I'll give you half a sandwich.\""])
	await talk([[[DALE, "I've got one in the trunk. I was keeping it. In case I ever got lonely."]], [[DALE, "...Son, I took an OATH about public safety."]], [[DALE, "What's in it?"], [KID, "Tender."], [DALE, "You keep it. You hang on to that. Here."]]][i])
	await talk([[DALE, "You put it wherever you think, Deputy."], [KID, "I'm not a deputy."], [DALE, "I've only been one since Monday. It's not a big jump."]])
	Sound.play("item")
	G.flags["el_cone_got"] = true
	g.ui.toast("One cone", "It goes on the end of the row, nearest home.", UI.AMBER)
	_town()


func _gap() -> void:
	if not G.did("el_cone_got"):
		g.bark("That's where they stop. That's no good. It's nearly the turn, and then it isn't.")
		return
	Sound.play("clunk")
	G.flags["el_coned"] = true
	g.place.remove("el_gap")
	_town()
	await talk([[KID, "Eleven. I've put my ribbon on it. So he'll know it's not just ANY cone."]])
	s.done("el_j_dale")


func _wanda() -> void:
	if G.did("el_j_wanda"):
		g.bark("She's put it in the oven, with a plate on top. She wrote \"HOLD\" on it.")
		return
	await talk([[WANDA, "Hey, sugar. Does your mama know you're out?"], [KID, "She's on the phone. How many pies do you make?"], [WANDA, "Ten. It's all the cans I've got."], [KID, "And then you close?"], [WANDA, "When the tenth one's gone. Nine o'clock, most nights."], [KID, "What if somebody comes in after the TENTH one?"], [WANDA, "Then I say, \"Sorry, hon. You just missed it.\""]])
	var i := await pick("el_wanda", ["\"Don't say that. Don't EVER say that.\"", "\"You could make one more.\"", "\"He likes the crust.\""])
	await talk([[[WANDA, "..."], [WANDA, "All right, baby. All right. I won't."]], [[WANDA, "I'd need another tin."], [KID, "I've got a colander."], [WANDA, "...We'll call that Plan B."]], [[WANDA, "Who does, hon?"], [KID, "My dad. He's only late."]]][i])
	await talk([[WANDA, "I'll do one more. I'll put a plate on it, and I'll leave it in the oven. And I won't lock the door."], [KID, "What if somebody TAKES it?"], [WANDA, "Then I guess they needed it, sugar."]])
	s.done("el_j_wanda")


func _pin(i: int) -> void:
	if G.did("el_p%d" % i):
		g.bark("\"%s.\"" % NOTES[i].replace("\n", " "))
		return
	Sound.play("paper")
	G.flags["el_p%d" % i] = true
	_town()
	var n := 0
	for k in 5: n += int(G.did("el_p%d" % k))
	g.bark(PINNED[n - 1])
	if n == 5: s.done("el_j_notes")


func _home() -> void:
	if G.did("el_hugged"): return # she's said it, and the lights are going down
	await talk([[BARB, "NORBERT. I've been up and down this street. I've been in the hedge."], [KID, "I was five minutes."], [BARB, "You were an hour and a half."], [KID, "Was it him? On the phone?"], [BARB, "..."], [BARB, "It was only my friend, sweetie. From bowling."], [KID, "Look, though. LOOK."]])
	g.lock()
	g.norb.turn(deg_to_rad(80), false)
	await g.wait(0.8)
	g.loose()
	await talk([[BARB, "Ida's light's still on."], [KID, "And the library. And there's a cone. And there's pie."], [BARB, "What did you say to them?"], [KID, "I said, do one more. Just in case."], [BARB, "..."], [BARB, "Come here."], [KID, "You're squashing my crayon."], [BARB, "It's ten o'clock, baby. It's bed."], [KID, "It's not. It's ten, and one more."]])
	s.done("el_hugged")


func _listen() -> void:
	await talk([[BARB, "You'll catch your death. There's nothing down here but the boiler."], [KID, "You can hear the front door from down here. You can hear the road. You can hear everything."], [KID, "If I go to bed, I might not hear him."], [BARB, "..."], [BARB, "I'll get you a blanket."], [KID, "It's only for tonight."], [BARB, "I know, hon."]])
	g.lock()
	await g.ui.fade(1.0, 0.8)
	g.place.drop(BARB)
	await g.wait(0.6)
	await g.ui.fade(0.0, 0.8)
	g.loose()
	await talk([[KID, "I'll count to ten again. That's all. And then I'll shut my eyes."]])
	await _count(true)
	await talk([[KID, "..."], [KID, "That wasn't me."], [KID, "I did ten. Something out there did one more."], [KID, "Is anybody out there?"]])
	g.lock()
	await g.ui.fade(1.0, 1.4)
	if not g.robot: await g.ui.title("TWENTY FOUR YEARS LATER", "He only came down for the night.", 3.4)
	g.loose()
	s.done.call_deferred("el_heard")


func _table() -> void:
	if G.place != "pudding": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	_put("Mom", 18.2, 30.4, 230)
	_put("Dad", 15.9, 32.3, 60)


func _now() -> void:
	g.lock()
	await g.ui.fade(0.0, 1.0)
	g.loose()
	await talk([["Mom", "And you never did come back up."], ["Norb", "I was listening."], ["Mom", "I know you were."], ["Dad", "I saw the lights, you know."], ["Norb", "What?"], ["Dad", "From the store. You can see the whole town from up on Route 9. It goes dark at ten. That's how I knew what time it was."], ["Dad", "And that night it didn't. I thought, \"That's nice. Somebody down there's got somebody waiting up.\""], ["Norb", "You were in the line. You could SEE it."], ["Dad", "I was second, champ. I was NEARLY there."],
		["Norb", "...If I'd done twelve..."], ["Mom", "No. No, hon. You did just right."], ["Dad", "They kept a pie for me. For twenty four years. Dale's been eating it, so it wouldn't go to waste."], ["Norb", "There's four plates. There's three of us."], ["Mom", "There's always one more. I've never known how to lay it any other way."]])
	var i := await pick("el_after", ["\"Tell them they can stop now.\"", "\"Don't tell them why. Let them just DO it.\"", "\"Tell them all to keep going.\""])
	await talk([[["Mom", "I did. When your father came home, I called around. I said, \"He's back. You can stop at ten.\""], ["Norb", "What did they say?"], ["Mom", "They said, \"All right, Barb.\" And then Wanda put another pie in."]], [["Mom", "They'd only go shy."], ["Dad", "Best things in this town, nobody knows why they're doing them."]], [["Mom", "They will, hon. You couldn't stop them with a truck."], ["Dad", "I'd like to see the one that says \"please\"."]]][i])
	await talk([[null, "thud"], [null, "thud"], ["Norb", "...Who's that?"], ["Mom", "I don't know. But we've got a plate."]])
	g.lock()
	await g.ui.fade(1.0, 1.0)
	if not g.robot: await g.ui.title("ONE MORE", "Just in case.", 3.0)
	g.loose()
	s.done.call_deferred("el_end")


func _steps() -> Array:
	var street := {}
	street["@" + IDA] = _ida
	street["@" + QUILL] = _quill
	street["@" + DALE] = _dale
	street["@" + WANDA] = _wanda
	street["el_gap"] = _gap
	for i in 5: street["el_note%d" % i] = func() -> void: await _pin(i)
	var base := {"aside": true, "no_cases": true, "hero": KID}
	var l := [
		{"id": "el_step", "place": "pudding", "spot": Vector3(11.5, 0, 35.3), "turn": 60.0, "hour": 20.0, "title": ["OCTOBER, 1994.", "Back In Five"], "goal": "", "sub": "", "need": ["el_told"], "cast": _town, "run": _step},
		{"id": "el_street", "place": "pudding", "back": Vector3(11.5, 0, 36.2), "goal": JOBS[0][1], "sub": JOBS[0][2], "goals": JOBS, "need": ["el_j_ida", "el_j_quill", "el_j_dale", "el_j_wanda", "el_j_notes"], "at": _next_job, "cast": _town, "on": street},
		{"id": "el_home", "place": "pudding", "back": Vector3(11.5, 0, 36.2), "hour": 22.0, "goal": "Go home", "sub": "Mom's on the step. She's got her coat on over her nightie.", "at": "@" + BARB, "need": ["el_hugged"], "cast": _town, "on": {"@" + BARB: _home}, "after": func() -> void: await g.ui.fade(1.0, 0.7)},
		{"id": "el_down", "place": "basement", "spot": "room", "turn": 0.0, "hour": 22.5, "title": ["THE BASEMENT.", "Just For Tonight"], "goal": "", "sub": "", "need": ["el_heard"], "cast": func() -> void:
			_cellar()
			if G.place == "basement" and not G.did("el_heard"): _put(BARB, 7.0, 5.6, 230, "arms"), "run": _listen},
		{"id": "el_now", "hero": "Norb", "place": "pudding", "spot": "kitchen", "turn": 220.0, "hour": 18.0, "goal": "", "sub": "", "need": ["el_end"], "cast": _table, "run": _now, "after": func() -> void: s.come_back()}]
	for q: Dictionary in l: q.merge(base)
	return l


# ================================================================ counting

class Tally extends Mini:
	## Things go by, and he counts them. It's eleven. It's eleven again. And then somebody's eaten one.
	const ROUNDS := [["HOT DOGS, TURNING", 11], ["DONUTS, ON THE SHELF THAT MOVES", 11], ["THE SAME HOT DOGS", 10]]
	var n := 0
	var at := 1
	var go := 0.0
	var asking := false
	var hush := 0.0
	var right_ := 0
	var said := ""
	var lanes: Array = []

	func begin() -> void:
		_deal()

	func auto() -> void:
		end(1.0)

	func _deal() -> void:
		lanes = []
		var x := 0.0
		for i in int(ROUNDS[n][1]):
			x += randf_range(0.45, 1.25)
			lanes.append([x, randi() % 3, randf_range(0.0, TAU)])
		go = 0.0
		asking = false
		at = 1

	func step(dt: float) -> void:
		if ended: return
		if hush > 0.0:
			hush -= dt
			if hush <= 0.0:
				n += 1
				if n >= ROUNDS.size():
					n = ROUNDS.size() - 1
					end(maxf(0.34, right_ / 3.0))
				else: _deal()
			return
		if asking:
			for i in 4:
				if rect(i).has_point(get_local_mouse_position()) and Input.get_last_mouse_velocity().length() > 1.0: at = i
			return
		if t > 1.0: go += dt * Settings.by(1.7, 2.3) * (1.0 + n * 0.15)
		if go > float(lanes[-1][0]) + 6.6: asking = true

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2(124 + i * 162, 394), Vector2(148, 74))

	func _input(e: InputEvent) -> void:
		if ended or not asking or hush > 0.0: return
		if e.is_action_pressed("g_left"): at = maxi(0, at - 1)
		elif e.is_action_pressed("g_right"): at = mini(3, at + 1)
		elif Mini.pressed(e):
			if e is InputEventMouseButton:
				var hit := -1
				for i in 4:
					if rect(i).has_point(mouse_at(e)): hit = i
				if hit < 0: return
				at = hit
			var good := at + 9 == int(ROUNDS[n][1])
			right_ += int(good)
			said = ["Eleven. Of COURSE it's eleven.", "Eleven. AGAIN.", "TEN? It was eleven a minute ago."][n] if good else ("That's what I'd like it to be. It's eleven." if n < 2 else "It's ten. I said eleven, because it's ALWAYS eleven. One's gone.")
			Sound.play("good" if good else "bonk", -4.0)
			hush = 2.2
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	var belts: Scenery
	var ends_: Scenery
	var things := {}

	func _belts() -> void:
		belts = Scenery.new(self, Vector2(840, 320), 50, {"tilt": 58.0})
		belts.wall(Color("8a7060"), 14).ground(Color("6a5a50"), 5)
		ends_ = Scenery.new(self, Vector2(840, 320), 50, {"tilt": 58.0, "clear": true})
		for k in 3:
			var at := belts.floor_at(420, 95 + k * 88)
			belts.m.box(at + Vector3(0, -0.1, 0), Vector3(11.6, 0.3, 1.0), Color("7c848a"), 0)
			for z: float in [-0.52, 0.52]: belts.m.box(at + Vector3(0, 0.04, z), Vector3(11.6, 0.16, 0.08), Color("c8a83a"))
		for x: float in [14.0, 826.0]: ends_.m.box(ends_.floor_at(x, 180) + Vector3(0, 0.3, 0), Vector3(0.62, 0.7, 5.0), Color("5a6a72"), 10)
		var b := Kit.Mesher.new()
		for z: float in [-0.12, 0.12]: b.bar(Vector3(-0.36, 0.13, z), Vector3(0.36, 0.13, z), 0.13, Color("d8a860"), 0, 0, 10).ball(Vector3(-0.38, 0.13, z), Vector3.ONE * 0.13, Color("d8a860")).ball(Vector3(0.38, 0.13, z), Vector3.ONE * 0.13, Color("d8a860"))
		b.bar(Vector3(-0.44, 0.22, 0), Vector3(0.44, 0.22, 0), 0.11, Color("b84a32"), 0, 0, 10).ball(Vector3(-0.46, 0.22, 0), Vector3.ONE * 0.11, Color("b84a32")).ball(Vector3(0.46, 0.22, 0), Vector3.ONE * 0.11, Color("b84a32"))
		for i in 7: b.bar(Vector3(-0.36 + i * 0.1, 0.33, -0.05 if i % 2 else 0.05), Vector3(-0.26 + i * 0.1, 0.33, 0.05 if i % 2 else -0.05), 0.028, Color("f0c83a"), 0, 0.1)
		things.dog = Scenery.alone(self, Kit.show(b.done()), Vector2(140, 80), {"tilt": 50.0})
		b = Kit.Mesher.new()
		for i in 18:
			var u := Vector3(cos(i * TAU / 18.0), 0, sin(i * TAU / 18.0)) * 0.22 + Vector3(0, 0.12, 0)
			var w := Vector3(cos((i + 1) * TAU / 18.0), 0, sin((i + 1) * TAU / 18.0)) * 0.22 + Vector3(0, 0.12, 0)
			b.bar(u, w, 0.125, Color("c88a4a"), 0, 0, 8).bar(u + Vector3(0, 0.05, 0), w + Vector3(0, 0.05, 0), 0.1, Color("e88aa8"), 0, 0, 8)
			if i % 2: b.box(u * Vector3(1.05, 1, 1.05) + Vector3(0, 0.15, 0), Vector3(0.05, 0.02, 0.025), [Color("fff0a0"), Color("a0e8ff"), Color.WHITE][i / 2 % 3])
		things.donut = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 80), {"tilt": 56.0})

	func _draw() -> void:
		frame("HOW MANY?", ("Left and right, and %s." % Controls.key("use")) if asking else "Count them.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 320))
		if belts == null: _belts()
		belts.show(self, r.position)
		for k in 3: for i in 15: draw_rect(Rect2(r.position + Vector2(fmod(i * 60.0 + go * 26.0, 900.0) - 30, 63 + k * 88), Vector2(4, 62)).intersection(r), Color(0, 0, 0, 0.3))
		text(r.position + Vector2(18, 38), "%d.  %s" % [n + 1, ROUNDS[n][0]], 25, UI.AMBER, Kit.bold)
		for q: Array in lanes:
			var x: float = (go - float(q[0])) * 134.0
			if x < 40.0 or x > 800.0: continue
			var c := r.position + Vector2(x, 95 + int(q[1]) * 88)
			if n != 1:
				things.dog.stand(self, c + Vector2(0, 22))
			else:
				things.donut.stand(self, c + Vector2(0, 24))
		ends_.show(self, r.position)
		if asking or hush > 0.0:
			for i in 4:
				var b := rect(i)
				draw_rect(b, Color("3a5a4a") if i == at else Color("22262a")); draw_rect(b, UI.GREEN if i == at else UI.LINE, false, 3)
				middle(b.get_center() + Vector2(0, 12), str(9 + i), 36, UI.TEXT, Kit.title)
		if hush > 0.0:
			var w := Kit.bold.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 34
			draw_rect(Rect2(r.get_center().x - w / 2, r.get_center().y - 26, w, 48), Color("fffbe8")); middle(r.get_center() + Vector2(0, 7), said, 24, Color("1a1a20"), Kit.bold)


class Ten extends Mini:
	## Count to ten, slowly: press as the ring gets to the number. Nothing happens at ten. Then it's up to you.
	const WORDS := ["ONE", "TWO", "THREE", "FOUR", "FIVE", "SIX", "SEVEN", "EIGHT", "NINE", "TEN", "ELEVEN"]
	var n := 0
	var ring := 0.0
	var slips := 0
	var quiet := 0.0
	var flash := 0.0
	var tip := ""

	func night() -> bool:
		return o.get("night", false)

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.2: return
		flash = maxf(0.0, flash - dt * 1.6)
		if n >= 10:
			quiet += dt
			if night() and n == 10 and quiet > 3.4: # it isn't him that does this one
				n = 11
				flash = 1.6
				Sound.play("star" if ResourceLoader.exists("res://sounds/star.wav") else "clue")
				end(1.0 - slips * 0.04, 2.6)
			return
		ring += dt / Settings.by(1.75, 1.35)
		if ring > 1.22:
			ring = 0.0
			slips += 1
			tip = ["Still \"%s\". SLOWLY.", "That didn't count. \"%s\" again."][slips % 2] % WORDS[n].to_lower()

	func _input(e: InputEvent) -> void:
		if ended or t < 1.2 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		if n == 10:
			if night() or quiet < 1.2: return
			n = 11
			flash = 1.0
			Sound.play("good")
			end(1.0 - slips * 0.04, 1.8)
		elif n < 10:
			if absf(ring - 1.0) < Settings.by(0.24, 0.17):
				n += 1
				ring = 0.0
				flash = 0.7
				tip = ""
				Sound.play("tick", -2.0)
			elif ring > 0.25:
				slips += 1
				ring = 0.0
				tip = "Too fast. He's not a rocket."

	var room: Scenery

	func _place() -> void:
		if night(): # out of the little window
			room = Scenery.new(self, Vector2(840, 400), 360, {"night": true, "dim": 0.45, "clear": true})
			var wood := Color("7a5c44")
			for q: Rect2 in [Rect2(-10, -10, 860, 70), Rect2(-10, 60, 180, 190), Rect2(670, 60, 180, 190), Rect2(-10, 250, 860, 120)]: room.panel(q, wood, 1, 0.1)
			for q: Rect2 in [Rect2(162, 52, 516, 12), Rect2(162, 246, 516, 14), Rect2(162, 52, 12, 206), Rect2(666, 52, 12, 206), Rect2(414, 56, 10, 196)]: room.panel(q, Color("a88462"), 0, 0.2)
			room.ground(Color("5a4434"), 1)
			room.m.box(room.wall_at(420, 262, 0.2), Vector3(7.4, 0.08, 0.4), Color("a88462"), 1)
			return
		room = Scenery.new(self, Vector2(840, 400), 262, {"night": true, "clear": true, "tilt": 22.0}) # the corner of the street, and the light on it
		room.ground(Color("3e5a44") if not Looker.white() else Color("8a98b0"), 6, 4.0)
		room.m.box(room.floor_at(420, 352) + Vector3(0, 0.01, 0), Vector3(12, 0.05, 3.4), Color("4a4c5a"), 7).box(room.floor_at(420, 296) + Vector3(0, 0.03, 0), Vector3(12, 0.1, 0.6), Color("8a8c9a"), 13)
		for q: Array in [[60, 1.9, "7a86a0", "4a4a62", true], [240, 1.6, "8a7a90", "5a4a5a", false], [610, 1.7, "7a9094", "4a5a6a", false], [780, 1.9, "90847a", "5a4a48", true]]: room.put(Scenery.house(2.2, q[1], Color(q[2]), Color(q[3]), q[4]), room.floor_at(q[0], 262) + Vector3(0, 0, -0.6))
		room.prop("lamppost", 500, 300, {}, 0.0, 0.8)
		room.m.light(room.floor_at(500, 330) + Vector3(0, 1.8, 0), Color("ffd890"), 2.6, 5.0)
		room.prop("mailbox", 170, 294)

	func _draw() -> void:
		frame("COUNT TO TEN", ("%s, when the ring gets there." % Controls.key("use")) if n < 10 else ("" if night() or quiet < 5.0 else "%s." % Controls.key("use")))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 400))
		if room == null: _place()
		draw_rect(r, Color("07080f") if night() else Color("0e1430"))
		for i in 46: draw_circle(r.position + Vector2(Looker.speck(i).x * 830.0 + 5, Looker.speck(i).y * 210.0 + 5), 1.0 + (i % 3) * 0.6, Color("fff8e0", 0.35 + 0.3 * absf(sin(t * 0.8 + i))))
		room.show(self, r.position)
		if night(): # out of the little window
			if n == 11:
				var a := clampf(flash, 0.0, 1.0)
				for k in 4: draw_circle(r.position + Vector2(546, 118), 8.0 + k * 14.0 * a, Color("ffffff", (0.8 - k * 0.19) * a + (0.2 if k == 0 else 0.0)))
		var c := r.position + Vector2(420, 200 if not night() else 318)
		if n < 10:
			var k := clampf(ring, 0.0, 1.22)
			draw_arc(c, lerpf(108.0 if night() else 150.0, 62.0, k), 0, TAU, 60, UI.AMBER if absf(ring - 1.0) < Settings.by(0.24, 0.17) else Color("8a90a8"), 6)
			draw_circle(c, 56, Color("20263c")); middle(c + Vector2(0, 20), str(n + 1), 58, UI.TEXT, Kit.title)
			if tip != "": shout(r.position + Vector2(420, 384 if not night() else 192), tip, 22, Color("ffb090"))
		elif n == 10: middle(c + Vector2(0, 14), "..." if quiet > 1.2 else "TEN", 48, Color("c8ccd8", minf(1.0, 0.3 + quiet * 0.4)), Kit.title)
		elif not night(): middle(c + Vector2(0, 18), "ELEVEN.", 64, UI.AMBER, Kit.title)
		if n > 0 and flash > 0.0 and n < 10: middle(c + Vector2(0, -78), WORDS[n - 1], 30, Color("ffe8b0", flash), Kit.bold)
		if night() and n < 11: # his eyes, going
			var shut := clampf(n / 10.0, 0.0, 1.0) * 100.0 + sin(t * 1.4) * 8.0
			draw_rect(Rect2(r.position, Vector2(840, maxf(0.0, shut))), Color("05050a", 0.92))


## Back to 1994, and home again.
static func robot(g_: Game) -> void:
	var st := g_.story
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	await g_.go("pudding", "square")
	for i in [0, 2, 3]:
		if not g_.place.things.has("el_note%d" % i): push_error("ROBOT FAILED: the notice is gone from pole %d" % i)
	if not g_.place.things.has("el_place"): push_error("ROBOT FAILED: nobody's laid the place")
	if not Medals.earned("onemore"): push_error("ROBOT FAILED: no medal for eleven")
	if st == null: push_error("ROBOT FAILED")
