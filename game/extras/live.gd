class_name Live
extends Verity
## SPOILERS. Chapter nine: Live At Nine. The one with the choice. There are four ways it can go, and the town remembers which.
## It runs from the case ch9, once ch8 is closed. What he picked is G.choices.ending: "truth", "hoax", "camera" or "dark".

const ASIDES := ["lv"]
const NAMES := {"Greg": "c8b090", "Everyone at home": "a8b8c8", "Superfan": "ffb0e0"}
const LOOKS := {
	"Greg": {"skin": "d89a68", "hair": "b8a890", "hair_style": "short", "beard": "full", "top": "6a5a4a", "pat": 16, "legs": "4a4a40", "belly": 0.5, "tall": 1.12},
	"Superfan": {"skin": "e8b898", "hair": "7a4a2a", "hair_style": "long", "top": "8ab0a0", "coat": "2b2a30", "legs": "3a3a44", "hat": "fedora", "beard": "neck", "glasses": "20202a", "tall": 0.95},
}
const HATS := [["onairfedora", "The On Air Fedora", "It's got a red light on the front. When it's on, I'm TALKING. It's always on.", "won"]]
const MEDALS := {"endings": ["Four Sides To Every Story", "I've lived it four ways. In every one of them, I'm the one who's sweating.", "See every way chapter nine can end."]}
const CASES := [
	{"id": "ch9", "from": 7, "needs": ["ch8"], "gift": "onairfedora", "sticker": "television", "title": "Chapter Nine: Live At Nine", "lead": "They've got Zib in a trailer. At nine o'clock, he's going to be on every television in the country. And so am I.",
		"post": ["LIVE SHOW GOES OUT LIVE", "Nine o'clock program was on at nine o'clock", "Millions saw a local man talk about a brim for nine minutes. Nobody changed the channel. What happened next is a matter of opinion, and this paper doesn't have one. The celery has been given to the goose."],
		"stops": [
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff saw where the truck went. He gave it a ticket.", "talk": [["Sheriff Buckley", "They've got him over at the lot, Norbert. In a trailer. I looked in the window."], ["Norb", "Is he in CHAINS?"], ["Sheriff Buckley", "He's in a robe. There's a fella peeling him a grape."], ["Norb", "They're SOFTENING him. Dale, get the whole town. Get EVERYBODY."], ["Sheriff Buckley", "They've already gone, son. There's free seats."]], "story": "lv_lot"}],
		"at": "@Mom", "place": "pudding", "hint": "It's over. Go and tell Mom. She was there, but go and tell her.", "talk": [["Mom", "Well, that was a lovely evening. What was he after, that poor man? In the end?"]],
		"q": ["ALIENS. It's in the name of the show", "Something to tell his BROTHER", "The scarf was the whole thing"], "right": 1,
		"wrong": ["Was it, hon? He had one stood in front of him, and he was looking at the telephone.", "", "It was a nice scarf. But no, hon."],
		"after": [["Norb", "Greg saw a light, and nobody believed him. So Rex went to look for it. For FORTY YEARS."], ["Norb", "He didn't want to be famous. He wanted to go home and say, \"You were right.\""], ["Mom", "That's a good brother."], ["Norb", "..."], ["Norb", "Did you ever go looking, Mother? For ME? When I said I'd seen things?"], ["Mom", "I went first, sweetheart. I just didn't know how to TELL you."]],
		"truth": "Rex Verity was looking for one true thing, to bring home to his brother. I know somebody like that. He's got my hat on.", "end": "The big lights are still in the Sheriff's garage. There's a tag on them. \"KEEP TILL TUES. FOR N.P.\""},
]
const ENDINGS := {
	"truth": ["THE TRUTH", "He told everybody everything. Nobody believed a word."],
	"hoax": ["THE BIGGEST LIAR IN OHIO", "He said he'd made it all up. It was the only lie he ever told."],
	"camera": ["THE OTHER END OF THE CAMERA", "He showed them what Rex was hiding. It wasn't what he thought."],
	"dark": ["OFF THE AIR", "He pulled out the plug. Four people know what happened next."]}
const ASKS := [["lv_a_mom", "Ask Mom what to do", "She's by the bleachers. She's brought a cushion. She's brought TWO cushions.", "@Mom"], ["lv_a_steve", "Ask Regular Steve what to do", "He's got more to lose than anybody. He's got a hundred and seven lamps.", "@Regular Steve"], ["lv_a_pam", "Ask Pam what she wants", "She's by the cameras. She's holding a box.", "@Pam"], ["lv_a_rex", "Ask Rex what he's looking for", "He's in his trailer. The door's open.", "@Rex Verity"]]


static func steps(s_: Story) -> Array:
	return Live.new(s_)._steps()


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "onairfedora": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.27, 0.27, 0.025, Color("26242c"), 15, 0, 16).cyl(Vector3(0, y, 0), 0.165, 0.14, 0.2, Color("26242c"), 15, 0, 14).cyl(Vector3(0, y + 0.005, 0), 0.169, 0.166, 0.05, Color("5a5a64"), 15, 0, 14)
	m.box(Vector3(0, y + 0.1, 0.165), Vector3(0.2, 0.085, 0.03), Color("16161a")).box(Vector3(0, y + 0.1, 0.182), Vector3(0.18, 0.066, 0.006), Color("ff3a2a"), 0, 1.7)
	return true


static func medal(id: String) -> bool:
	return id == "endings" and (G.choices.get("endings", []) as Array).size() >= ENDINGS.size()


## How it came out, for as long as the town's got to live with it. Nothing while a mission's on.
static func came() -> String:
	return G.choices.get("ending", "") if int(G.cases.get("ch9", 0)) == -1 and not G.flags.has("resume") and G.special == "" and G.hero == "Norb" else ""


static func people(p: Place) -> void:
	var e := came()
	if e == "": return
	if p.key == "pudding":
		p.person(MIKE, 79.0, 65.2, 40, "hold")
		match e:
			"truth":
				if not p.folk.has("Glorna"): p.person("Glorna", 20.2, 29.9, 230)
				p.person("Superfan", 93.6, 35.2, 60, "cheer")
				_sign(p, "lv_sign", 101.4, 36.6, "AS SEEN ON TV\n(COSTUME NOT\nFOR SALE)", "The town sign", "\"AS SEEN ON TV.\" They sell a mug. It's got Zib on it. It says \"GREAT COSTUME\". He's bought the SHELF.")
			"hoax":
				_sign(p, "lv_sign", 101.4, 36.6, "N. PLUNKETT\nHE MADE IT ALL UP\n(he didn't)", "A plaque, for me", "\"N. PLUNKETT. HE MADE IT ALL UP.\" And underneath, in a lot of different pens: \"he didn't\". \"thank you\". \"HE DID NOT, FROM STEVE\".")
			"camera":
				p.person(REX, 94.2, 36.0, 60)
				p.person("Greg", 95.6, 36.4, 320)
	if p.key == "basement" and G.choices.has("lv_reply") and not p.things.has("lv_green"):
		p.put("tv_note", 6.72, 1.07, 0, {}, Places.u("lv_green", "A letter from Nebraska", [
			"He wrote BACK. Green pen. \"I KNOW YOU DO. IT WAS IN THE MARGIN. G.\"",
			"He wrote BACK. Green pen. \"READ PART FORTY. IT'S A LOT OF BRIM. I'M ON FORTY ONE. G.\"",
			"He wrote BACK. \"MEDIUM POINT. GREEN. IT WAS THE COLOR. G.\" He's taped one to the page."][clampi(int(G.choices.lv_reply), 0, 2)], {"reach": 1.4}))
		p._mark_paths()
	if p.key == "basement" and e == "dark" and not p.things.has("lv_drawer"):
		p.put("tv_real", 11.4, 8.9, 180, {}, Places.u("lv_drawer", "A drawer marked REAL EVIDENCE", "Rex left it here. It's locked. The note doesn't say \"ONE DAY\" anymore. It says \"THURSDAY, 9:14 PM\"."))
		p._mark_paths()


static func _sign(p: Place, id: String, x: float, z: float, words: String, name_: String, look: String) -> void:
	if p.things.has(id): p.remove(id)
	p.put("sign", x, z, 0, {"t": words, "w": 2.2, "h": 1.0, "y": 0.8, "px": 0.22, "c": "3a4a5a"}, Places.u(id, name_, look))
	p._mark_paths()


static func hello(s_: Story, who: String) -> bool:
	if not s_.g.place.folk.has(who): return false # just gone home
	if came() == "" or s_.g.place.key != "pudding": return false
	var l: Array = {MIKE: [[[MIKE, "I stayed. There's a hum under this bowling alley."], ["Norb", "I know."], [MIKE, "Don't tell me what it is."], ["Norb", "...I'd never."]], [[MIKE, "It goes up half a note on Thursdays."], ["Norb", "That's the tray bake."]], [[MIKE, "Listen."], ["Norb", "I can't hear anything."], [MIKE, "I know. Isn't it GOOD?"]]],
		"Superfan": [[["Superfan", "I love your costume!"], ["Norb", "It's not a costume. It's my CLOTHES."], ["Superfan", "He's so in CHARACTER."]], [["Superfan", "I've been the Zib for three conventions."], ["Norb", "What's it like?"], ["Superfan", "People are nice to you. You just wave."]]],
		"Glorna": [[["Glorna", "I've been to the SHOPS, dear. In the daytime. I held a melon."], ["Norb", "What did people say?"], ["Glorna", "\"Great costume.\" I said, \"Thank you, it's my skin.\" They LAUGHED."]], [["Glorna", "Barbara's showing me the mailbox."], ["Mom", "It's got a little flag, look."]]],
		REX: [[[REX, "We're calling it \"What Were We Hiding?\" It's mostly me saying sorry to Utah."], ["Norb", "Is it popular?"], [REX, "It's on at four in the morning, Norbert. It's the best thing I've ever made."]], [[REX, "Greg said eleven words yesterday."], ["Norb", "What were they?"], [REX, "\"That scarf's silly. It's always been silly. Can I have it?\""], ["Norb", "...That IS eleven."]]],
		"Greg": [[["Greg", "..."], ["Greg", "It was green."], ["Norb", "I believe you."], ["Greg", "...Yeah. Everyone keeps saying."]], [["Greg", "Miss the suit, a little."], ["Norb", "I've got a coat you could try."], ["Greg", "...That's nice in there."]], [["Greg", "Your one about the dishwasher."], ["Norb", "I counted AGAIN."], ["Greg", "And?"], ["Norb", "...It was on rinse."], ["Greg", "Still. Good one."]]]}.get(who, [])
	if l.is_empty(): return false
	s_.g.face(s_.g.place.folk[who], s_.g.norb)
	var k := "lv_chat_" + who
	var n := int(G.looked.get(k, 0))
	G.looked[k] = n + 1
	await s_.g.talk(l[n % l.size()])
	return true


## The lot, with the whole town in it.
func _full(on_stage := false) -> void:
	if G.place != "lot": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	g.place.unlock("tv_d_rex")
	g.place.unlock("tv_d_edit")
	_put(PAM, 34.6, 30.9, 180, "arms")
	_put(MIKE, 26.4, 31.2, 180, "hold")
	_put("Mom", 30.6, 32.6, 180)
	for q: Array in [["Sheriff Buckley", 22.6, 32.6], ["Wanda", 24.2, 32.6], ["Mrs. Hendershot", 32.0, 32.6], ["Ms. Quill", 36.4, 32.6], ["Kiran", 37.8, 32.6], ["Gus", 39.4, 32.6], ["Regular Steve", 41.0, 32.6], ["Dot", 21.0, 32.6]]: _put(q[0], q[1], q[2], 180)
	if not g.place.things.has("lv_card"):
		g.place.put("tv_note", 58.6, 5.12, 0, {}, Places.u("lv_card", "A birthday card", "\"STILL LOOKING? G.\" There's one for every year, under it. They're all in GREEN PEN."))
		g.place._mark_paths()
	if on_stage:
		_put(REX, 34.0, 24.0, 270, "sit")
	else:
		_put(REX, 57.6, 8.4, 20, "bored")
		var z := _put("Zib", 7.8, 9.0, 60)
		_robe(z)


func _robe(z: Person) -> void:
	var l: Dictionary = Cast.look("Zib").duplicate()
	l.coat = "c8a8d8"
	z.wear(l)


func _steps() -> Array:
	return [
	{"id": "lv_lot", "aside": true, "no_cases": true, "place": "lot", "spot": "gate", "turn": 0.0, "hour": 19.0, "title": ["CHAPTER NINE", "Live At Nine"], "goal": "Find Zib", "sub": "He's in a trailer. The pink one. There's a man outside it with a GRAPE.", "at": "@Zib", "need": ["lv_found"],
		"cast": func() -> void:
			_full()
			if G.place == "lot": _put("Snack Guy", 12.8, 14.6, 200),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "Two hours. In two hours, he's on every television in the COUNTRY.")
			await say("Wanda", "Evening, sugar! We've saved you a seat!")
			await say("Norb", "They've brought BLANKETS. It's not a PICNIC, Wanda!")
			await say("Mrs. Hendershot", "I've brought a thermos.")
			g.hush()
			g.loose(),
		"on": {
			"@Snack Guy": func() -> void: await talk([["Snack Guy", "He asked for a grape. Nobody's ever asked me for a grape."], ["Norb", "What do they usually ask for?"], ["Snack Guy", "\"Is this ALL celery?\""]]),
			"@" + REX: func() -> void: await talk([[REX, "Not now, son. I'm getting ready."], ["Norb", "(He's just sitting there. He's holding a TELEPHONE.)"]]),
			"@" + PAM: func() -> void: await talk([[PAM, "Two hours. He's in Makeup. They haven't found any yet that sticks."]]),
			"@Zib": _found},
		"after": func() -> void: pass},

	{"id": "lv_ask", "aside": true, "no_cases": true, "place": "lot", "back": "makeup", "goal": ASKS[0][1], "sub": ASKS[0][2], "goals": ASKS, "need": ["lv_a_mom", "lv_a_steve", "lv_a_pam", "lv_a_rex"],
		"at": func() -> String:
			for q: Array in ASKS:
				if not G.did(q[0]): return q[3]
			return "@" + REX,
		"cast": _full,
		"on": {
			"@Zib": func() -> void: await talk([["Zib", "I'm practicing. \"Hello.\" \"HELLO.\" \"Oh! Hello.\" Which one's me?"], ["Norb", "The third one."]]),
			"@Mom": func() -> void: await _asked("lv_a_mom", [["Mom", "Sit down, hon. You've gone gray."], ["Norb", "What do I DO, Mother? You've kept it quiet since 1989. Do you want me to stop it?"], ["Mom", "..."], ["Mom", "She's my best friend, Norbert. All these years, she's come in by the mops."], ["Mom", "I'd like to walk down Maple Street with her. Just the once. In the daytime. With our handbags."], ["Norb", "...You want me to TELL them?"], ["Mom", "I want you to do what you think's right. But you asked."]]),
			"@Regular Steve": func() -> void: await _asked("lv_a_steve", [["Regular Steve", "THE TOWN KNOWS WHAT I AM. OHIO DOES NOT."], ["Regular Steve", "THERE IS A MAN AT THE POST OFFICE. HE SAYS \"MORNING, STEVE\". HE DOES NOT LOOK UP."], ["Regular Steve", "IT IS THE BEST PART OF MY WEEK."], ["Norb", "You want it kept quiet."], ["Regular Steve", "IT IS TOO LATE FOR QUIET. NOW SOMEBODY WOULD HAVE TO SAY IT WAS ALL A LIE. AND EVERYBODY WOULD LAUGH AT THEM. FOREVER."], ["Norb", "..."], ["Regular Steve", "IT IS TOO MUCH TO ASK. SO I AM NOT ASKING."]]),
			"@" + PAM: func() -> void: await _asked("lv_a_pam", [["Norb", "What's in the box?"], [PAM, "Fourteen years. Everything I ever cut out."], [PAM, "The feet. The fishing line. Greg's zipper. Him asking a man in Utah to look MORE scared."], ["Norb", "You KEPT it?"], [PAM, "I was going to be a journalist, Norbert. I had a hat and everything."], [PAM, "One word from you, and this goes out instead. Nobody'd look at your friend twice. They'd all be looking at Rex."], ["Norb", "...That'd FINISH him."], [PAM, "I know. That's why it's still in the box."]]),
			"@" + REX: func() -> void: await _asked("lv_a_rex", [["Norb", "You know what he is. You KNOW he's real."], [REX, "I knew the second he liked the foot. Nobody'd fake that."], ["Norb", "So what do you want?"], [REX, "..."], [REX, "I had a brother. HAVE a brother. Greg. He was eleven, and I was nine."], [REX, "He saw a light. Over the reservoir. He ran home and told EVERYBODY. They laughed for a year. And then he sort of... stopped. Telling anybody anything."], [REX, "I said, \"I'll find it, Greg. I'll find it, and I'll show them.\""], ["Norb", "\"Property of Greg.\" He's the BIGFOOT."], [REX, "He liked it in there. Nobody could see him."], [REX, "I don't even need it on TV, son. The TV's just how I pay for the gas."], ["Norb", "..."], ["Norb", "I need to go and stand somewhere."]])},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "lv_live", "aside": true, "no_cases": true, "place": "lot", "spot": "chair", "turn": 90.0, "hour": 21.0, "title": ["9 PM.", "You're On"], "goal": "", "sub": "", "need": ["lv_done"],
		"cast": func() -> void: _full(true),
		"run": _live,
		"after": func() -> void: await g.ui.fade(1.0, 0.6)},

	{"id": "lv_home", "aside": true, "no_cases": true, "place": "basement", "spot": "room", "turn": 0.0, "hour": 23.5, "goal": "", "sub": "", "need": ["lv_end"],
		"cast": func() -> void:
			if G.place != "basement": return
			for n: String in g.place.folk.keys(): g.place.drop(n)
			_put("Mom", 7.6, 5.4, 250)
			_put("Zib", 7.2, 3.4, 200),
		"run": _home,
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.7)
			var e: Array = ENDINGS[G.choices.get("ending", ENDINGS.keys()[0])]
			if not g.robot:
				await g.ui.title(e[0], e[1], 3.4)
			g.loose()
			G.flags["resume_spot"] = "kitchen" # up the stairs from where he was
			s.come_back()
			var n: int = (G.choices.get("endings", []) as Array).size()
			g.ui.toast("Ending %d of %d: %s" % [n, ENDINGS.size(), e[0].capitalize()], "The town's going to remember this one." + (" It could have gone another way. The Files can play it again." if n < ENDINGS.size() else " That's all four."), UI.AMBER)}]


func _asked(flag: String, lines: Array) -> void:
	await talk(lines)
	s.done(flag)


func _found() -> void:
	await talk([["Norb", "ZIB! Don't PANIC! I'm breaking you OUT!"], ["Zib", "Out of what? They gave me a ROBE."], ["Zib", "And there's a basket. It's got a pineapple in it. I've called him Kevin."],
		["Norb", "They're going to put you on TELEVISION, Zib."], ["Zib", "I KNOW."], ["Norb", "The whole PLANET'S going to look at you."], ["Zib", "That's, um. That's what I'd like."], ["Norb", "..."],
		["Zib", "I got so good at nobody seeing me. Thirty four years. I was the BEST at it. I don't think I want to be good at it anymore."], ["Norb", "They might be MEAN, Zib."], ["Zib", "Were they mean to you?"], ["Norb", "Every day. Since 2009."], ["Zib", "And you still went back on."],
		["Norb", "...Yeah."], ["Zib", "What would you do? If you were the one who gets to decide?"], ["Norb", "Nobody's ever let me DECIDE anything. I'm going to need to ask EVERYBODY."]])
	s.done("lv_found")


# ================================================================ nine o'clock

func _live() -> void:
	g.lock()
	g.norb.position = Vector3(30.0, 0, 24.0)
	g.norb.turn(PI / 2, true)
	g.norb.pose = "sit"
	g.cam(Vector3(32.0, 0, 27.0), 10.5)
	g.ui.fade(0.0, 0.8)
	await g.wait(1.0)
	await say(PAM, "Ten seconds. Where's the guest?")
	await say("Snack Guy", "He's locked himself in Makeup. He says he can't feel his hands. He's got more than I've got, so I don't know which.")
	await say(PAM, "We're LIVE. Norbert. Fill.")
	await say("Norb", "Fill WHAT?")
	await say(PAM, "The time! TALK! Just keep talking, and don't stop!")
	await say("Norb", "...")
	await say("Norb", "Nobody's EVER said that to me before.")
	g.hush()
	Sound.play("ding")
	var k := await g.play(Filibuster.new())
	G.choices["lv_fill"] = k
	await say("Everyone at home", "...")
	if k > 0.6:
		await say(PAM, "Nine minutes. On a BRIM. Nobody's changed the channel. Nobody's even BLINKED.")
		await say(MIKE, "I've got goose bumps. I've got them on TAPE.")
	else:
		await say(PAM, "You said \"submarines\", and then you just looked at the camera for a minute.")
		await say("Norb", "I was letting it SINK IN.")
	g.hush()
	var z := _put("Zib", 41.6, 26.8, 250)
	_robe(z)
	await g.walk(z, Vector3(36.4, 0, 25.4), 1.7, -90.0)
	await say("Zib", "I heard you through the wall. You sounded so HAPPY. So I came out.")
	await say(REX, "Ladies and gentlemen. For fourteen seasons, I've asked you one question.")
	await say(REX, "Norbert Plunkett. You know what's behind that door. You know who this is.")
	await say(REX, "...What are they hiding?")
	g.hush()
	Sound.music("")
	await g.wait(1.2)
	await say("Norb", "(Everybody's looking at me. Everybody. All of them. And they're all LISTENING.)")
	var seen: Array = G.choices.get("endings", [])
	var ids := ["truth", "hoax", "camera", "dark"]
	var words := ["\"His name's Zib. He's from space. It's ALL true.\"", "\"Nothing. I made it up. I made ALL of it up.\"", "\"Pam? Open the box.\"", "Pull out the big plug"]
	for i in 4:
		if ids[i] in seen: words[i] += "  (seen)"
	s.right = seen.size() % 4 if g.robot else -1
	var i := await g.ask(words)
	s.right = -1
	var e: String = ids[i]
	G.choices["ending"] = e
	if e not in seen: G.choices["endings"] = seen + [e]
	g.hush()
	Sound.music(g.place.tune)
	await call("_" + e, z)
	g.hush()
	g.norb.pose = "stand"
	g.cam_back()
	g.loose()
	s.done.call_deferred("lv_done")


func _all(pose: String) -> void:
	for n: String in ["Mom", "Sheriff Buckley", "Wanda", "Mrs. Hendershot", "Ms. Quill", "Kiran", "Gus", "Regular Steve", "Dot"]:
		if g.place.folk.has(n): g.place.folk[n].pose = pose


func _truth(z: Person) -> void:
	g.norb.pose = "lecture"
	await say("Norb", "His name's Zib. He's from Vleem. It's four point three light years away, it smells like a dentist's, and he's my best friend.")
	await say("Norb", "There's a door in our bowling alley. My mother found it. The swamp gas comes from under a MATTRESS SHOP. I've been to the MOON. It's got a SWITCH.")
	await say("Norb", "I've been saying it for eleven years. It's all TRUE.")
	z.pose = "cheer"
	await say("Zib", "Hello!")
	g.norb.pose = "stand"
	z.pose = "stand"
	g.hush()
	await g.wait(1.5)
	Sound.play("ring")
	await say(PAM, "The phones are going. All of them.")
	await say("Norb", "What do they say?")
	await say(PAM, "They say it's the best costume they've ever seen.")
	await say("Norb", "...WHAT?")
	await say(PAM, "They want to know who does the hands.")
	await say("Zib", "They like my HANDS!")
	await say("Norb", "I told the TRUTH! On TELEVISION! With the truth sitting NEXT to me!")
	await say(REX, "Son. I believe you. I'm the only one who does. That's what it's like.")
	g.hush()
	var gl := _put("Glorna", 29.2, 31.0, 20)
	g.face(gl, g.place.folk["Mom"])
	Sound.play("chime")
	await g.wait(0.5)
	await say("Glorna", "Barbara. I came in by the FRONT.")
	await say("Mom", "...Did anybody say anything?")
	await say("Glorna", "A man said \"nice outfit\". He held the GATE.")
	await say("Mom", "Oh, Glorna.")
	await say("Norb", "...")
	await say("Norb", "Nobody ever believes me.")
	await say("Norb", "It's the best thing that's ever happened to us.")


func _hoax(z: Person) -> void:
	g.norb.pose = "stand"
	await say("Norb", "Nothing.")
	await say("Norb", "We're not hiding anything. I made it up. The lights. The cows. The door's a mop closet.")
	await say(REX, "...And him?")
	await say("Norb", "That's my cousin. From Toledo. It's rubber.")
	await say("Zib", "...")
	await say("Zib", "I'm from Toledo. I'm rubber.")
	await say(REX, "Why, son? Why would anybody do that?")
	await say("Norb", "...")
	await say("Norb", "I wanted somebody to come over.")
	g.hush()
	await g.wait(1.6)
	await say("Everyone at home", "HA HA HA HA!")
	await say("Everyone at home", "WHAT A LOSER!")
	await say("Norb", "Yeah. That's me. Biggest liar in Ohio. It's got a K in it. PLUNKETT. Two Ts.")
	g.hush()
	Sound.play("beep")
	await say(PAM, "And we're off.")
	await g.wait(0.9)
	Sound.play("steps")
	var st: Person = g.place.folk["Regular Steve"]
	await g.walk(st, Vector3(31.6, 0, 28.4), 2.6)
	g.face(st, g.norb)
	await say("Regular Steve", "NORBERT.")
	await say("Regular Steve", "MORNING, NORBERT.")
	await say("Norb", "It's NINE AT NIGHT, Steve.")
	await say("Regular Steve", "I KNOW. IT IS THE BEST THING I KNOW HOW TO SAY.")
	_all("cheer")
	Sound.play("cheer")
	await g.wait(1.2)
	_all("stand")
	await say("Sheriff Buckley", "Swamp gas. I've always said so. ...Thank you, son.")
	await say("Mom", "That's the only fib you've ever told. I'm so proud I could burst.")
	await say("Norb", "I had ELEVEN THOUSAND POSTS, Mother.")
	await say("Mom", "I know, hon. I read them all.")


func _camera(z: Person) -> void:
	await say("Norb", "Pam? Open the box.")
	await say(PAM, "...Are you sure?")
	await say("Norb", "He asks what everybody's hiding. Somebody ought to ask HIM.")
	g.hush()
	Sound.play("static")
	g.stage.shake = 0.15
	await g.wait(0.8)
	await say(PAM, "Season one. That's a rubber foot. Season three. That's a pie tin, and that's Mike's thumb.")
	await say(REX, "Pam. Don't.")
	await say(PAM, "Season nine. That's you, asking a man to look more scared of a cow.")
	await say("Everyone at home", "BOO!")
	await say(REX, "...")
	await say(PAM, "And then there's this one. I never knew what to do with this one.")
	g.hush()
	Sound.music("silent")
	await g.wait(1.2)
	await say(REX, "\"Is it on? Okay. Greg. It's Rex. It's day one. Nothing yet. I'll try again tomorrow.\"")
	await say(REX, "\"Greg. It's Rex. Day four hundred. Nothing. It's a nice sky, though.\"")
	await say(REX, "\"Greg. It's Rex. I'm in Utah. It was only a light. I'm sorry. I'll try again tomorrow.\"")
	await say(PAM, "There's fourteen years of them. One for every night.")
	await say("Norb", "...")
	await say("Norb", "I thought there'd be something BAD in it.")
	g.hush()
	await g.wait(0.9)
	Sound.play("ring")
	await say(MIKE, "Rex. It's for you.")
	await say(REX, "Ma? ...Ma, I'm on the AIR.")
	await say("Greg", "...It's not Ma.")
	await say(REX, "...")
	await say("Greg", "I liked the foot.")
	_all("cheer")
	Sound.play("cheer")
	await g.wait(1.0)
	_all("stand")
	await say("Zib", "Nobody's looking at me at all.")
	await say("Norb", "Do you mind?")
	await say("Zib", "...No. This is the best episode EVER.")


func _dark(z: Person) -> void:
	await say("Norb", "Mr. Verity. Is that the big plug?")
	await say(REX, "...Which?")
	g.hush()
	g.norb.pose = "stand"
	Sound.play("slam")
	Sound.music("silent")
	g.stage.shake = 0.4
	await g.ui.fade(1.0, 0.15)
	for n: String in ["tv_back"]: g.place.things[n]["node"].visible = false
	for q: Node in g.place.find_children("*", "OmniLight3D", true, false): (q as OmniLight3D).visible = false
	g.set_hour(2.0, true)
	await g.wait(0.9)
	await say(PAM, "We've lost the lot. We're off. We're off EVERYWHERE.")
	await say(REX, "What did you DO? That was it! That was the ONE!")
	g.hush()
	await g.ui.fade(0.0, 1.4)
	await say("Norb", "Look up.")
	await say(REX, "...")
	await say("Norb", "You can't tell anybody. You can't film it. Not one PICTURE. You can't even wear the scarf.")
	await say("Norb", "But if you'd still like to know, he'd still like to say hello.")
	await say(REX, "...Can I make a phone call?")
	g.hush()
	var torch := OmniLight3D.new() # it's got B.P. on the handle
	torch.position = Vector3(35.8, 1.7, 26.4)
	torch.light_color = Color("8affa8")
	torch.light_energy = 2.4
	torch.omni_range = 7.0
	g.place.add_child(torch)
	Sound.play("beep")
	await g.wait(0.8)
	await say(REX, "Greg. It's Rex. You don't have to say anything. I've got somebody here. I'm just going to hold the phone up.")
	g.face(g.place.folk[REX], z)
	await say("Zib", "Um. Hello, Greg. It's about the light.")
	await say("Zib", "That was us. That was my mom, learning to park. She's very sorry. She's STILL not very good.")
	await say("Zib", "It was real. It was really there. You saw it.")
	g.hush()
	await g.wait(2.0)
	await say("Greg", "...")
	await say("Greg", "It was green.")
	await say("Zib", "It WAS green!")
	await say(REX, "...")
	await say(REX, "That's my brother. That's my BROTHER'S voice.")
	await say("Norb", "I know. I've got some dust in my glasses. It's a very dusty NIGHT.")


func _home() -> void:
	g.lock()
	g.cam(Vector3(6.4, 0, 5.6), 7.0)
	g.ui.fade(0.0, 0.8)
	await g.wait(1.0)
	match G.choices.get("ending", "truth"):
		"truth":
			await say("Zib", "I've had four thousand emails. They all say \"how did you do the eyes\".")
			await say("Norb", "What are you telling them?")
			await say("Zib", "\"I was born with them.\" They think I'm so FUNNY.")
			await say("Mom", "Glorna's gone home for her purse. We're going to look at the post office.")
			await say("Norb", "I told the whole world, Mother. And it said \"nice hat\".")
			await say("Mom", "Well. It IS a nice hat.")
		"hoax":
			await say("Zib", "The forum's gone quiet.")
			await say("Norb", "There were nine thousand of them this morning. There's one left. BelieverInSurface.")
			await say("Zib", "What's he say?")
			await say("Norb", "\"That's just what they'd MAKE him say.\"")
			await say("Zib", "...I'm so sorry, Norb.")
			await say("Norb", "There's a casserole on the step. There's NINE casseroles on the step. One of them's a LAMP.")
			await say("Mom", "They're good people, hon. They just can't say it out loud.")
		"camera":
			await say("Zib", "They've been on the phone for three hours. Rex and Greg.")
			await say("Norb", "What are they talking about?")
			await say("Zib", "The reservoir. And who broke a bike.")
			await say("Norb", "I wanted to catch him OUT. I had the box. I had him.")
			await say("Mom", "You did catch him out, hon. You caught him being nice.")
			await say("Norb", "...That's never happened to me before.")
		"dark":
			await say("Zib", "He shook all my hands. He did them in ORDER.")
			await say("Norb", "He'll never tell anybody. It'd be the biggest story in the WORLD, and he'll never say a word.")
			await say("Mom", "How do you know, hon?")
			await say("Norb", "He gave me his drawer. The one that says REAL EVIDENCE. He said he doesn't need it anymore.")
			await say("Norb", "...He LOCKED it, Mother. There's something IN it.")
	g.hush()
	await g.wait(0.8)
	await _friday()
	await say("Norb", "...")
	await say("Norb", "Has anybody got any TENDERS?")
	g.hush()
	g.cam_back()
	g.loose()
	s.done.call_deferred("lv_end")


## Who's been mailing Rex those posts. However the show came out.
func _friday() -> void:
	await say("Zib", "Oh! Pam said to give you this. It's this week's.")
	Sound.play("paper")
	await say("Norb", "It's an envelope. It's from Nebraska. ...It doesn't have REX on it.")
	await say("Norb", "\"Mr. N. Plunkett.\" It's got ME on it.")
	await say("Norb", "It's my own post. From Monday. \"Is ANYBODY reading these?\"")
	g.hush()
	await g.wait(0.9)
	await say("Norb", "And somebody's put \"YES\". In green pen.")
	await say("Mom", "Well, now. Who'd do a thing like that?")
	g.hush()
	s.right = 2 if g.robot else -1
	var i := await pick("lv_pen", ["\"It's REX.\"", "\"It's YOU, Mother.\"", "\"It's GREG.\""])
	s.right = -1
	if i == 0:
		await say("Mom", "He'd have said, hon. That man says everything. Twice, if it's windy.")
		await say("Norb", "Then it's somebody who DOESN'T say. It's...")
	elif i == 1:
		await say("Mom", "I only ever use pencil, sweetie. In case I've got it wrong.")
		await say("Norb", "Then it's somebody who saw a green light. Over WATER. It's...")
	await say("Norb", "It's Greg." if i < 2 else "He knew about the light. I wrote down a lady's light, and he went over it until the pen came THROUGH.")
	await say("Norb", "\"He stopped telling anybody anything.\" That's what Rex said.")
	await say("Norb", "He DIDN'T, though. He told Rex every FRIDAY. He just never said it was him.")
	await say("Zib", "So Greg found us? Not Rex?")
	await say("Norb", "Nine years ago. He's been mailing Rex the ANSWER. And Rex put it in a tub.")
	g.hush()
	await g.wait(0.9)
	await say("Norb", "All that time. I thought I was shouting down a HOLE.")
	await say("Mom", "And there was somebody at the bottom, with a pen.")
	await say("Mom", "What do you want to say to him, sweetheart?")
	g.hush()
	var j := await pick("lv_reply", ["\"It was green. I BELIEVE you.\"", "\"You skipped part FORTY.\"", "\"What KIND of pen is that?\""])
	await say("Norb", ["\"Dear Greg. It was green. I BELIEVE you.\" That's it. I don't have a part two.", "\"Dear Greg. You skipped part FORTY. I'm not angry. I'm giving you another CHANCE.\"", "\"Dear Greg. What KIND of pen is that? It's got real AUTHORITY.\""][j])
	await say("Mom", "I'll find you a stamp.")


static func play(which: String) -> Mini:
	return {"fill": Filibuster}[which].new()


class Filibuster extends Mini:
	## Keep talking. Three things he could say next, and only one of them follows on. Left and right, and press, before he runs dry.
	const CHAIN := [["THE TRILBY", "Why the brim got narrow", "My knee", "Sharks"], ["BRIMS", "Things that keep the sun off", "Yodeling", "Stamps"], ["THE SUN", "The Moon, and why it's better", "Butter", "Zippers"], ["THE MOON", "Cheese, and the cover-up", "Taxes", "Elbows"], ["CHEESE", "Every dip, in order", "Submarines", "The lute"],
		["DIPS", "Ranch is a state of mind", "Escalators", "Chess"], ["THE MIND", "Things only I remember", "Gravel", "Trombones"], ["MEMORY", "My eleven thousand posts", "Owls", "Hinges"], ["POSTS", "Fence posts. Who's behind them?", "Toast", "Jazz"], ["FENCES", "Mrs. Hendershot's hedge", "Velcro", "Soup"]]
	const SO := ["Which brings me to...", "And ANOTHER thing...", "Now. ACTUALLY...", "People don't KNOW this, but...", "I'll be brief..."]
	var n := 0
	var at := 1
	var order: Array = []
	var left := 1.0
	var right_ := 0
	var hush := 0.0
	var said := "\"This isn't a FEDORA. It's a...\""
	var good := true

	func matters() -> int: return 1

	func begin() -> void:
		_deal()

	func auto() -> void:
		end(1.0)

	func _deal() -> void:
		order = [1, 2, 3]
		order.shuffle()
		left = 1.0

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2(34 + i * 274, 382), Vector2(262, 88))

	func step(dt: float) -> void:
		if hush > 0.0:
			hush -= dt
			if hush <= 0.0: _on()
			return
		if ended or t < 1.0: return
		left -= dt / (Settings.by(7.0, 5.2) - n * 0.2)
		for i in 3:
			if rect(i).has_point(get_local_mouse_position()) and Input.get_last_mouse_velocity().length() > 1.0: at = i
		if left <= 0.0: _say(-1)

	func _on() -> void:
		n += 1
		if n >= CHAIN.size():
			n = CHAIN.size() - 1
			Sound.play("cheer")
			end(float(right_) / CHAIN.size(), 0.9)
			return
		_deal()

	func _say(i: int) -> void:
		var k: int = order[i] if i >= 0 else 0
		good = k == 1
		if good:
			right_ += 1
			said = "\"%s %s!\"" % [SO[n % SO.size()], CHAIN[n][1]]
			Sound.play("good", -4.0)
		elif k == 0:
			said = "\"...\"  \"...\"  \"...Um.\""
			Sound.play("bonk")
		else:
			said = "\"...%s.\" Somebody coughs. \"ANYWAY.\"" % CHAIN[n][k]
			Sound.play("bonk")
		hush = 1.3

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or hush > 0.0: return
		if e.is_action_pressed("g_left"): at = maxi(0, at - 1)
		elif e.is_action_pressed("g_right"): at = mini(2, at + 1)
		elif Mini.pressed(e):
			if e is InputEventMouseButton:
				at = -1
				for i in 3:
					if rect(i).has_point(mouse_at(e)): at = i
				if at < 0:
					at = 1
					return
			_say(at)
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("KEEP TALKING", "Left and right, and %s. What follows on from that?" % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 302))
		draw_rect(r, Color("1e1636"))
		for i in 3: draw_colored_polygon(PackedVector2Array([r.position + Vector2(190 + i * 230, 0), r.position + Vector2(230 + i * 230, 0), r.position + Vector2(300 + i * 160, 302), r.position + Vector2(120 + i * 160 + 40 * i, 302)]), Color("ffe8b0", 0.05))
		for i in 26: # them, out there in the dark
			var up := absf(sin(t * 6.0 + i)) * 7.0 if good and hush > 0.0 else 0.0
			draw_circle(r.position + Vector2(16 + i * 33, 300 - (i % 2) * 11 - up), 17, Color("0e0a1c"))
		var p := r.position + Vector2(420, 130)
		var bob := sin(t * 13.0) * 3.0 if hush > 0.0 and good else 0.0
		draw_circle(p + Vector2(0, 118), 74, Color("2b2a30")); draw_circle(p + Vector2(0, bob), 52, Color("ecc4aa")); draw_circle(p + Vector2(0, 38 + bob), 35, Color("6a4a2c")); draw_circle(p + Vector2(0, 21 + bob), 35, Color("ecc4aa"))
		if not Worn.on(self, p + Vector2(0, -36 + bob), 156): draw_rect(Rect2(p + Vector2(-78, -48 + bob), Vector2(156, 12)), Color("2a2830")); draw_rect(Rect2(p + Vector2(-42, -88 + bob), Vector2(84, 42)), Color("2a2830"))
		for sx: float in [-1.0, 1.0]: draw_circle(p + Vector2(sx * 20, -8 + bob), 14, Color("20202a")); draw_circle(p + Vector2(sx * 20, -8 + bob), 11.5, Color.WHITE); draw_circle(p + Vector2(sx * 20 + (at - 1) * 4, -4 + bob), 4, Color.BLACK)
		draw_circle(p + Vector2(0, 28 + bob), 6 + (absf(sin(t * 14)) * 9 if hush > 0.0 and good else 0.0), Color("5a1a20"))
		draw_line(p + Vector2(70, 160), p + Vector2(40, 52), Color("8c9296"), 5); draw_circle(p + Vector2(38, 48), 11, Color("3a3a42"))
		draw_rect(Rect2(r.position + Vector2(16, 14), Vector2(230, 40)), Color("c8281e")); draw_circle(r.position + Vector2(36, 34), 8, Color.WHITE if fmod(t, 1.0) < 0.6 else Color("ff8a7a")); text(r.position + Vector2(54, 43), "LIVE  9:0%d" % mini(9, n), 25, Color.WHITE, Kit.bold)
		text(r.position + Vector2(590, 42), "He's on: " + CHAIN[n][0], 23, UI.AMBER, Kit.bold)
		if hush > 0.0 or n == 0:
			var px := mini(26, int(1500.0 / maxf(1.0, said.length())))
			var w := Kit.bold.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 30
			draw_rect(Rect2(r.get_center().x - w / 2, r.position.y + 242, w, 42), Color("fffbe8") if good else Color("ffd8c8")); middle(Vector2(r.get_center().x, r.position.y + 271), said, px, Color("1a1a20"), Kit.bold)
		for i in 3:
			var q := rect(i)
			draw_rect(q, Color("3a5a4a") if i == at and hush <= 0.0 else Color("22262a")); draw_rect(q, UI.GREEN if i == at and hush <= 0.0 else UI.LINE, false, 3)
			var w: String = CHAIN[n][order[i]]
			middle(q.get_center() + Vector2(0, 8), w, mini(24, int(480.0 / w.length())), UI.TEXT, Kit.bold)
		bar(area.position + Vector2(34, 366), 810, left if hush <= 0.0 else 0.0, UI.GREEN if left > 0.35 else Color("ff6a5a"))


## All four of them, and what the town's like afterwards.
static func robot(g_: Game) -> void:
	var s_ := g_.story
	for k: String in ["ch7", "ch8", "ch9"]: G.cases[k] = -1
	for i in 4:
		for k: String in ["lv_done", "lv_end"]: G.flags.erase(k)
		await s_.go_aside("lv_live")
		while G.flags.has("resume") or g_.busy > 0 or s_.now.id != "after": await g_.get_tree().process_frame
		var e: String = G.choices.ending
		if (G.choices.endings as Array).size() != i + 1: push_error("ROBOT FAILED: %s came up twice" % e)
		G.save(true)
		G.choices = G.saved().choices
		await g_.go("basement" if e == "dark" else "pudding", "room" if e == "dark" else "square")
		if not (g_.place.things.has("lv_drawer") or g_.place.things.has("lv_sign") or g_.place.folk.has("Greg")): push_error("ROBOT FAILED: nobody noticed " + e)
		for who: String in g_.place.folk.keys():
			if who in [Verity.MIKE, Verity.REX, "Greg", "Superfan", "Glorna"] and e != "dark":
				for n in 3: await s_.use("@" + who)
		print("ENDING ", e)
	if not Medals.earned("endings"): push_error("ROBOT FAILED: no medal")
