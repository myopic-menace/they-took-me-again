class_name Moms
extends RefCounted
## SPOILERS. The Abductees: the weekend in 1989 when Barb Plunkett bowled a perfect game, and went out to the car.
## You play as Mom. It runs from the case "Vanishes For Weekend" (cases.gd), and then goes back to where Norb was.
## Steps work as in story.gd. While one of these is on, G.hero is "Barb".

const LOOKS := {
	"b_party": "Five candles, one blanket, and four chairs nobody's sat in. Brad came. Brad's sitting on the presents.",
	"b_cake": "I made it myself. It's supposed to be a rocket. It's a very SUPPORTIVE rocket.",
	"b_trophies": "Second place. Second place. \"Most Improved Cardigan.\" Second place.",
	"b_juke": "It only plays one song. Everybody's pretending they've got a favorite.",
	"b_arcade": "Gnome Invaders. I'm not allowed on it anymore. I made a man cry.",
	"b_score": "I don't look at it, hon. It's rude to look.",
	"b_phone": "I ought to call my sister. She'll want to know about my knees.",
	"b_rights": "All rights. Not one left. It's like a very sad army.",
	"b_lost": "Lost property. Eleven left mittens and somebody's uncle.",
	"b_door13": "\"STAFF ONLY.\" There's a draft. And it hums. Somebody ought to put a towel along that.",
	"b_snacks": "Tenders. A dollar ten. They're not as good as mine, but they're trying.",
	"b_wagon": "My car. It'll be paid off in 1997.",
	"slab": "It's got a crease in the paper. I'll just turn it over.",
	"probe": "It's a thermometer, isn't it? Bless them. They've gone and frightened everybody.",
	"duck": "Well, he's happy in his work.",
	"cone": "\"EARTH ROYALTY.\" I won't say anything.",
	"scream": "\"Please do not scream at staff.\" I should HOPE not.",
	"waitbench": "It's warm. Somebody's been sitting here worrying.",
	"magazines": "All two years old. I've read that one. He does it.",
	"alienplant": "You want a bigger pot, don't you? Yes, you do.",
	"cow47": "Hello, hon. Are they feeding you?",
	"hand": "Oh, go on, then. There. Good boy.",
	"slimebar": "Green, Pink, Regret and Corn. And not one of them's been given a lid.",
	"shipfridge": "Eleven yogurts and a boot. This is a house full of boys.",
	"goovend": "\"Exact feelings only.\" I've got a purse full.",
	"yogurt": "Somebody's name's on it. That's just manners.",
	"hab_couch": "It's a couch, facing the wall. I've been to houses like that.",
	"hab_stove": "There's a shoe in it. It needs another ten minutes.",
	"hab_fridge": "A smaller fridge. They're doing their best.",
	"helm": "\"GO\" and \"APOLOGIZE\". I could use one of those in the kitchen.",
	"globe": "There's nothing on it but Ohio. That's about right.",
	"porthole": "That's everybody I've ever met. Down there. And I left the iron on.",
	"lostfound": "They could do with a system.",
	"files": "It needs alphabetizing. It needs an alphabet.",
	"incident": "\"Days since last incident: 0.\" Is that me? I'm so sorry.",
	"gusreview": "\"Five stars. - Gus.\" So THAT'S where he goes.",
	"fountain": "It threw a coin at me. I threw it back. We did that for a while.",
	"snackstall": "Gravel. In a cone. Well, there's a jar of pickles in the car.",
	"giftshop": "Little houses, in snow. I'll take one. Do you take a check?",
	"shoestall": "Left shoes. So that's... oh, Dale's going to be livid.",
	"museumcar": "That's my car. They've put a rope around it. It still needs an oil change.",
	"glornacouch": "She's kept the plastic on. I like her.",
	"glornatv": "It's Dr. Lance! He's just about to lose his memory. I won't say a word.",
	"glornafridge": "One meatloaf. No crust on it. We'll have to have a talk.",
	"glornatupper": "Bowls. All sizes. And not one lid. This woman needs me.",
	"customs": "I've nothing to declare, hon. I've got mints.",
	"mothercar": "Parked across two spaces. I'm not judging. I drove a Burdick.",
	"mildstreet": "Mild Street. It looks it.",
	"auditsign": "\"Is your planet worth keeping?\" That's a little personal.",
	"crossing": "\"HUMAN CROSSING.\" I look both ways. It's just good sense.",
	"zibdown": "It's dark down there. Somebody ought to put a boy in it.",
	"contube": "No, thank you. I get dizzy on an escalator.",
	"b_counter": "Dale keeps it very neat. He's got a ruler back there. He's got a ruler for the ruler.",
	"b_lane": "Lane five. It pulls to the left. So does Walt.",
	"ticket": "I took a number. It's four hundred and six billion. That's all right, hon. I brought a crossword.",
	"formrack": "Fifty slots, and one form. And somebody dusts around it. Every day, by the look of it.",
	"locker0": "A tiny umbrella, and eleven left socks. And nobody's PAIRED them. Well, you couldn't.",
	"locker1": "Somebody's vacation picture. It waved. I waved back.",
	"locker2": "Somebody's lunch. It looks worried. I've told it he'll probably get a sandwich out.",
	"locker3": "\"HANG IN THERE.\" It's a man on a table. He's got no blanket. That's what I'D have put on the poster.",
	"locker4": "A hook, with nothing on it. That's where a cardigan goes.",
	"locker5": "Deodorant, for nine armpits. Well, good for him.",
	"cellbed0": "They've left a battery on the pillow. It's meant to be a mint. I've put a real one next to it, so they can see.",
	"cellbed1": "Hospital corners. Somebody's mother did a nice job on whoever does these.",
	"cellbed2": "This one's been slept in by somebody who worried all night. You can tell by the blanket.",
	"lamppod": "\"HUMAN CHIEFTAIN. SHY.\" It's a lamp, hon. He's got lovely posture, though.",
	"gnomepod": "\"SMALL GENERAL.\" That's IDA'S! She's been blaming the paperboy since Easter.",
	"hab_tv": "There's a man on there, watching television. I told him he's sitting too close. He moved back.",
	"hab_toilet": "They've put flowers in it. I don't have the heart.",
	"hab_pic": "It's a family photo. It's four mops. Everybody's looking at the camera. We've never once managed that.",
	"shippad": "Is that how you get off? There isn't even a handrail.",
	"hide1": "You could fit a whole person in there. I've propped it open. Somebody'd only get stuck.",
	"hide2": "There's a uniform in here with a button off. I've got a needle. I'm not made of stone.",
	"hide3": "Room for one. And a sandwich.",
	"case0": "A little stapler. It's all right. I like one with some WEIGHT to it.",
	"case1": "\"Humans point it at the box and become still.\" Well, that's Walter, all right.",
	"case2": "\"Food bag, worn.\" It's a sock. I could darn that.",
	"case3": "\"Royal scepter. Kept near the throne.\" I'm not going to be the one to TELL them.",
	"case4": "\"The bread is released when it has changed.\" I've known people like that.",
	"case5": "\"Two hats, conjoined.\" ...I hope he's got a large family.",
	"glornatable": "One chair pulled out, and two cups. She lives with a little boy. I think she sets the other one just in case.",
	"homepad": "Lane 13, from the other end. If you're very quiet, you can hear Ida reading out the rules.",
}
const SHRUGS := ["Well, isn't that something.", "I'll just give that a wipe.", "That needs a coaster.", "I'm sure it's very good, hon. I don't know what it is.", "Somebody's put work into that.", "I had one of those. Somebody sat on it.", "That's lovely. It could stand to be somewhere else.", "Somebody's proud of that. You can always tell.", "I won't touch it, hon. I'll just move it an inch.", "That'll be there when I get back.", "My knees have an opinion about that."]
const ACTUALLYS := ["I don't like to say anything. But since you ask.", "My sister had one of those. It was her hip, in the end.", "You'll want a cardigan. It turns.", "It's all in the wrist, hon. And the grudge.", "I'm not telling you how to do it. I'm just going to stand here.", "You know what'd fix that? A lid."]
## What people say to her, and not to Norb: [name, which steps ([] for all of them), lines].
const SAYS := [
	["Vleem", ["b_bridge"], ["I've been asleep. In peas. Don't tell the boss."]],
	["Vleem", ["b_exam", "b_crew"], ["The pilot's busy. He's looking at a map. He's looking at it very hard."]],
	["Vleem", [], ["There's cake, and nobody's shouted. I've had two.", "I put a napkin on my lap. It stayed there. I feel like a king."]],
	["Vleem 2", ["b_staple"], ["THE BANNER FALLS DOWN. IT HAS ALWAYS FALLEN DOWN. WE CLAP."]],
	["Vleem 2", [], ["IT JOINS WHAT WAS APART. IT GOES \"KA-CHUNK\". I HAVE NOT STOPPED THINKING ABOUT IT.", "I HAVE STAPLED TWO NAPKINS. NOW THEY HAVE EACH OTHER."]],
	["Vleem 3", [], ["I CAME FOR THE CAKE. I STAYED FOR THE CORNER PIECE.", "WE WERE GOING TO PLAY A GAME. BUT THE BOY WITH THE RULES IS UNDER THE TABLE."]],
	["Glorna", ["b_exam", "b_crew"], ["One minute, dear, whoever you are. I had a red light and a green light, and they've swapped."]],
	["Glorna", ["b_staple"], ["Those are the good napkins, Barb. I've been saving them for four planets."]],
	["Glorna", ["b_zib"], ["He's been under there since the candles, Barb. I don't know what to DO with him."]],
	["Glorna", ["b_door"], ["It's that one, Barb. The one that smells like shoes."]],
	["Little Zib", ["b_staple"], ["There's nobody under here."]],
	["Little Zib", [], ["Is he REALLY five?", "I turned the light off, to save it. Then I turned it on, to see if it was off."]],
	["Dale, 1989", ["b_home"], ["It came out of the WALL, Mrs. Plunkett. I'm writing it up. I've put \"swamp gas\"."]],
	["Wanda, 1989", ["b_home"], ["Three days, Barb. I've had a lot of time to think about that gravy. The pie stays."]],
	["Ida, 1989", ["b_home"], ["Sixty one hours, Barbara. I've got every one of them written down. I left a space for you."]],
	["Walt, 1989", ["b_home"], ["He wouldn't come out, Barb. So I didn't go home."]],
	["The Mattress Prince", ["b_home"], ["I'm going to lie down. I'm going to lie down for a living."]],
]
const FILES := "I've got my purse, hon. That's all the files I need."
const TEAM := {"@Wanda, 1989": "b_wanda", "@Ida, 1989": "b_ida", "@Walt, 1989": "b_walt"}
const CREW := {"@Guard": "b_guard", "@Vleem": "b_vleem", "@Blurna": "b_blurna"}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## The bowling alley: who's in it, on the Thursday and on the Sunday.
func alley() -> void:
	if G.place != "lanes89":
		return
	var p := g.place
	var late := G.did("b_thrown")
	if G.did("b_gone") and p.things.has("b_wagon"):
		p.remove("b_wagon")
	if G.did("b_eleven") and not p.has_meta("scored"):
		p.set_meta("scored", true)
		p.remove("b_score")
		p.put("scoresheet", 15.0, 3.1, 0, {"done": 1}, Places.u("b_score", "The score", "", {"free": true, "reach": 2.0}))
	p.person("Little Norb", 28.0, 9.3, 0, "sit")
	p.person("Dale, 1989", 29.4, 16.3, 0)
	p.person("Little Brad", 24.6, 6.3, 60, "asleep" if late else "sit")
	p.person("Wanda, 1989", 15.2, 15.0, 160, "asleep" if late else "stand")
	p.person("Ida, 1989", 18.8, 15.4, 200, "asleep" if late else "hips")
	p.person("Walt, 1989", 24.6, 17.4, 90)
	p.person("The Mattress Prince", 7.4, 14.6, 140, "asleep" if late else "arms")


func ship() -> void:
	if G.place != "ship":
		return
	var p := g.place
	s._ship_doors(["exam_door", "exam_wait", "wait_door", "cell_door", "cafe_door", "locker_door", "cow_door", "lower_door", "habitat_door", "bridge_door"])
	if not p.things.has("b_buick"):
		p.put("wagon", 30.4, 29.6, 90, {}, Places.u("b_buick", "My car", "It's got a ticket on it. \"PATIENT ONE.\"", {"reach": 2.4}))
		p._mark_paths()
	p.person("Plorb", 28.6, 32.2, 200)
	p.person("Guard", 12.6, 13.4, 90)
	p.person("Vleem", 34.4, 18.2, 270, "bored")
	p.person("Blurna", 31.0, 16.0, 0)
	p.person("Glorna", 55.6, 17.3, 150, "hips")


func planet() -> void:
	if G.place != "home":
		return
	var p := g.place
	for id: String in ["museumpic", "idol", "glornapic", "glornatable"]: # not yet, they haven't
		if p.things.has(id):
			p.remove(id)
	p.drop("Little Vleem")
	if not p.things.has("b_banner"):
		p.put("partyfort", 66.4, 11.2, 0, {"alien": 1}, Places.u("b_under", "Under the table", "", {"reach": 1.6}))
		p.put("partybanner", 66.0, 9.12, 0, {"t": "HAPPY HATCH DAY ZIB", "up": 1 if G.did("b_stapled") else 0}, Places.u("b_banner", "The banner", "It keeps coming down. On one side. The sad side.", {"reach": 1.8, "free": true}))
		p._mark_paths()
	p.person("Glorna", 63.2, 12.6, 60)
	p.person("Little Zib", 66.4, 12.0, 0, "sit")
	if not G.did("b_met"): # the whole party
		for q: Array in [["Vleem", 69.6, 12.4], ["Vleem 2", 70.6, 11.2], ["Vleem 3", 70.6, 13.2]]:
			p.drop(q[0])
			p.person(q[0], q[1], q[2], 270)


func cast() -> void:
	match G.place:
		"lanes89": alley()
		"ship": ship()
		"home": planet()


func _left(who: Dictionary) -> String:
	for k: String in who:
		if not G.did(who[k]):
			return k
	return ""


func steps() -> Array:
	return [
	{"id": "b_party", "hero": "Barb", "no_cases": true, "place": "lanes89", "spot": "door", "turn": 180.0, "hour": 19.0, "title": ["PUDDING LANES. A THURSDAY, IN 1989.", "The Abductees"], "goal": "Say happy birthday", "sub": "He's five today. He's under the table.", "at": "@Little Norb", "need": ["b_hello"], "cast": cast,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.4)
			await g.wait(1.0)
			await say("Dale, 1989", "Barb's here! Everybody, it's all right! BARB'S here!")
			await say("Barb", "Sorry, sorry. I had a casserole that wouldn't set.")
			await say("Ida, 1989", "It's the League Final, Barbara. We're on in five minutes.")
			await say("Barb", "And it's a birthday party, Ida. I can do TWO things. I'm a mother.")
			g.hush()
			g.loose(),
		"on": {"@Little Norb": func() -> void:
			var n: Person = g.place.folk["Little Norb"]
			g.face(g.norb, n)
			g.cam(n.position + Vector3(0.4, 0, 0.6), 7.0)
			await g.talk([["Barb", "Knock knock. Is there a birthday boy in there?"], ["Little Norb", "No."], ["Barb", "Oh. That's a shame. I've got a chicken tender for him."], ["Little Norb", "..."], ["Little Norb", "How MANY chicken tender?"],
				["Barb", "It's your party, sweetheart. Don't you want to come out and see your friends?"], ["Little Norb", "It's not friends. It's Brad."], ["Little Brad", "HE'S BEING WEIRD AGAIN!"]])
			g.lock()
			await say("Little Norb", "It's too loud out there. And everybody LOOKS at you.")
			var i := await g.ask(["\"What's it like under there?\"", "\"What if I sit on THIS side?\"", "\"Is there room for one more?\""])
			await say("Barb", ["What's it like under there?", "What if I just sit here, on THIS side?", "Is there room for one more?"][i])
			g.norb.pose = "sit" # the way she'll do it again, a long way from here
			g.face(g.norb, n)
			await g.wait(0.6)
			await say("Little Norb", ["Good. It's a base. You can see everybody's shoes.", "...Okay. But you have to be quiet. It's a base.", "No. ...Maybe. You'd have to know the password. It's \"password\"."][i])
			await say("Little Norb", "Well, actually, there's something else. It's dark in the back. I need my flashlight.")
			await say("Barb", "It's in the car, hon. I'll fetch it as soon as I've bowled.")
			await say("Little Norb", "Promise?")
			await say("Barb", "I promise.")
			g.hush()
			g.norb.pose = "stand"
			g.cam_back()
			g.loose()
			s.done("b_hello")}},

	{"id": "b_shoes", "hero": "Barb", "no_cases": true, "place": "lanes89", "back": "party", "goal": "Get your bowling shoes", "sub": "Dale's on the counter tonight. He's nineteen. He's already got the mustache.", "at": "@Dale, 1989", "need": ["b_shod"], "cast": cast,
		"on": {"@Dale, 1989": func() -> void:
			await g.talk([["Barb", "Size six and a half, please, Dale."], ["Dale, 1989", "I've got a six and a half RIGHT, Mrs. Plunkett."], ["Barb", "And a left?"], ["Dale, 1989", "No, ma'am. I've got a hundred and forty right shoes. Every night, there's a few less lefts."],
				["Dale, 1989", "I've told the sheriff. He said to stop calling."], ["Barb", "Who'd want just the LEFT ones?"], ["Dale, 1989", "I've got a theory, ma'am. Swamp gas."], ["Barb", "...You ought to be a policeman, Dale."],
				["Dale, 1989", "You think?"], ["Barb", "I'll wear one shoe and one slipper. It evens out."]])
			Sound.play("item")
			g.ui.toast("One bowling shoe", "Right foot. Size six and a half. Still warm.", UI.AMBER)
			s.done("b_shod")}},

	{"id": "b_team", "hero": "Barb", "no_cases": true, "place": "lanes89", "back": "shoes", "goal": "Get the team together", "sub": "Wanda, Ida, and Walt. If you count Walt.", "at": func() -> String: return _left(TEAM), "need": ["b_wanda", "b_ida", "b_walt"], "cast": cast,
		"on": {"@Wanda, 1989": func() -> void:
			if G.did("b_wanda"):
				g.bark("She's stretching. You leave her to it.")
				return
			await g.talk([["Wanda, 1989", "Barb. BARB. It's the Mattress King's boy. He's brought his own towel."], ["Barb", "It's a lovely towel."], ["Wanda, 1989", "He bowled a two ninety last week. He's ten points off God."],
				["Barb", "And how's the pie coming, hon?"], ["Wanda, 1989", "I put gravy in it. By mistake."], ["Barb", "..."], ["Barb", "Write that down."]])
			s.done("b_wanda"),
		"@Ida, 1989": func() -> void:
			if G.did("b_ida"):
				g.bark("She's reading the rules. For fun.")
				return
			await g.talk([["Ida, 1989", "I have read the League rules, Barbara. All of them. Twice."], ["Barb", "Of course you have."], ["Ida, 1989", "Rule nineteen. Nobody may leave the building until the last ball stops rolling."],
				["Barb", "Well, that's only sensible."], ["Ida, 1989", "I also need a team name for the trophy. We can't go on being \"Lane Five And Walt\"."], ["Barb", "It'll come to us."]])
			s.done("b_ida"),
		"@Walt, 1989": func() -> void:
			if G.did("b_walt"):
				g.bark("He's explaining it to the jukebox now.")
				return
			await g.talk([["Walt, 1989", "This jukebox isn't grounded, Barb. I've told them. I've told them for two hours."], ["Barb", "Are you going to bowl, Walter?"], ["Walt, 1989", "I'm building him a radio. For his birthday. A real one. Only there's a part I can't get."],
				["Barb", "What sort of part?"], ["Walt, 1989", "A crystal. A GOOD one. There isn't one in the state. It'll hiss, without it. It'll be a lovely box, that hisses."], ["Barb", "He'll love it, hon. He loves anything with a dial."],
				["Walt, 1989", "He's a good boy. He's just waiting for somebody to talk to."]])
			s.done("b_walt")}},

	{"id": "b_bowl", "hero": "Barb", "no_cases": true, "place": "lanes89", "back": "lanes", "goal": "Bowl", "sub": "Lane five. Do what you always do. Everything, all at once.", "at": "b_lane", "need": ["b_eleven"], "cast": cast,
		"on": {"b_lane": func() -> void:
			g.lock()
			g.norb.position = g.place.spots["foul"]
			g.norb.turn(PI, true)
			g.cam(Vector3(15.0, 0, 10.4), 12.0)
			await say("The Mattress Prince", "Two hundred and ninety one. I'd like to thank my towel.")
			await say("Wanda, 1989", "It's just you, Barb. You'd have to... no. Nobody could.")
			await say("Barb", "Hold my purse.")
			g.hush()
			g.loose()
			var k := await g.play(Eleven.new())
			g.lock()
			g.norb.position = g.place.spots["foul"]
			Sound.play("cheer")
			for n: String in ["Wanda, 1989", "Dale, 1989"]:
				g.place.folk[n].pose = "cheer"
			await say("Dale, 1989", "ELEVEN. That's ELEVEN STRIKES. That's never... I need to sit down. I need to sit down and call somebody.")
			await say("Barb", "Is it? I wasn't counting. I had the phone." if k > 0.6 else "Is it? I dropped a napkin in the middle. I was very upset about it.")
			await say("Ida, 1989", "One more, Barbara. One more, and it's a perfect game. There's never been a perfect game in this county.")
			await say("The Mattress Prince", "She won't do it. NOBODY does it. Not with that slipper.")
			await say("Little Norb", "Mom?")
			await say("Little Norb", "...It's gone all dark in the base.")
			g.hush()
			var i := await g.ask(["Take the shot. It's only one more ball", "Go and get the flashlight", "Look at the pins. Look at the table"])
			if i != 1:
				await say("Barb", ["It's only one more ball.", "", "Ten pins. One boy."][i])
				await say("Barb", "...")
			await say("Barb", "The pins aren't going anywhere.")
			await say("Ida, 1989", "Barbara! Rule nineteen!")
			await say("Barb", "I'm only going to the CAR, Ida.")
			g.hush()
			g.cam_back()
			g.loose()
			s.done("b_eleven")}},

	{"id": "b_car", "hero": "Barb", "no_cases": true, "place": "lanes89", "back": "lanes", "goal": "Get the flashlight from the car", "sub": "The brown wagon, out in the lot. You'll only be a minute.", "at": "b_wagon", "need": ["b_gone"], "cast": cast,
		"on": {"b_wagon": func() -> void:
			g.lock()
			var car: Node3D = g.place.things["b_wagon"].node
			g.face(g.norb, car)
			await say("Barb", "Map. Mints. Spare mints. Casserole, for after. Flash... light. There you are.")
			g.hush()
			Sound.play("item")
			await g.wait(0.7)
			Sound.music("")
			g.stage.shake = 0.3
			Sound.play("abduct")
			g._hover(car.position + Vector3(0, 9, 0))
			g.beam(car.position)
			await g.wait(0.8)
			await say("A voice from above", "THERE IT IS. FOUR WHEELS. HARD SHELL. THAT'S A HUMAN, ALL RIGHT.")
			await say("Vleem", "It's a BIG one. Look at its eyes. It's got a little tree in it.")
			await say("Barb", "Excuse me? That's my BURDICK!")
			g.hush()
			var t := g.create_tween()
			t.tween_property(car, "position:y", 1.7, 1.8).set_trans(Tween.TRANS_SINE)
			await g.wait(1.2)
			await say("Barb", "Oh, no you don't. There's a casserole in there!")
			g.hush()
			g.norb.position = car.position + Vector3(1.3, 0, 0.6)
			g.norb.pose = "float"
			t = g.create_tween()
			t.set_parallel()
			t.tween_property(car, "position:y", 7.5, 2.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
			t.tween_property(g.norb, "position:y", 6.2, 2.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
			await g.wait(0.9)
			g.bark("I LEFT THE IRON ON!")
			await g.wait(1.2)
			await g.ui.fade(1.0, 0.6, Color("d8ffe8"))
			g.beam(Vector3.INF)
			g._hover(Vector3.INF)
			g.norb.pose = "stand"
			g.loose()
			s.done("b_gone")}},

	{"id": "b_exam", "hero": "Barb", "no_cases": true, "place": "ship", "spot": "transit", "turn": 90.0, "hour": 23.0, "goal": "Speak to whoever's in charge", "sub": "There's a small purple gentleman. He's talking to the car.", "at": "@Plorb", "need": ["b_plorb"], "cast": cast,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.2, Color("d8ffe8"))
			await g.wait(1.2)
			await say("Plorb", "Hello, human. I am Plorb. This is my first day. Please state your name.")
			await g.wait(0.6)
			await say("Plorb", "...It's not saying anything. It's very strong.")
			await say("Plorb", "Are you comfortable? Is the floor too floory?")
			await say("Barb", "Well, this isn't the parking lot.")
			g.hush()
			g.loose(),
		"on": {"@Plorb": func() -> void:
			g.lock()
			var p: Person = g.place.folk["Plorb"]
			g.face(g.norb, p)
			g.face(p, g.norb)
			await say("Barb", "Excuse me, hon. It's a Burdick.")
			p.pose = "panic"
			await say("Plorb", "AAAAAH! SOMETHING'S COME OUT OF THE HUMAN!")
			await say("Barb", "There, there. Deep breath. In through the... whichever one of those is a nose.")
			p.pose = "stand"
			await say("Plorb", "You talk? The soft parasite talks?")
			var i := await g.ask(["\"I'm Barb. I'm a human. That's a car.\"", "\"When did you last eat, sweetheart?\"", "\"Who is your mother?\""])
			await say("Barb", ["I'm Barb. I'm a human, hon. That's my car.", "When did you last eat, sweetheart?", "And who is your mother?"][i])
			await say("Plorb", ["But it has a face. It has a grille. ...I've just spent an hour asking it about its feelings.", "...Tuesday. There's only goo. I don't like goo. I've never TOLD anybody that.", "She's in Accounts. She said I'd be good at this. ...I don't think I'm good at this."][i])
			await say("Plorb", "It's my first day. Everybody's upset. We've been flying in circles since lunch, and nobody will ASK for directions.")
			await say("Barb", "Right. Well. I've got a tuna casserole in that trunk, and I've got nowhere to be for ten minutes.")
			await say("Barb", "Where do you keep your forks?")
			await say("Plorb", "What's a fork?")
			await say("Barb", "Oh, honey.")
			g.hush()
			g.loose()
			Sound.play("item")
			g.ui.toast("Tuna casserole", "Serves eight. Or one spaceship. She'll want the dish back.", UI.AMBER)
			s.done("b_plorb")}},

	{"id": "b_crew", "hero": "Barb", "no_cases": true, "place": "ship", "back": "transit", "goal": "Feed everybody", "sub": "Three of them look like they haven't sat down in a year.", "at": func() -> String: return _left(CREW), "need": ["b_guard", "b_vleem", "b_blurna"], "cast": cast,
		"on": {"@Guard": func() -> void:
			if G.did("b_guard"):
				g.bark("He's having seconds. Good.")
				return
			g.lock()
			await say("Guard", "HALT. No... no loose humans in the corridor.")
			await say("Barb", "Your button's coming off, hon.")
			await say("Guard", "...It's been like that for a year.")
			await say("Barb", "Hold still.")
			g.hush()
			g.loose()
			await g.play(Sew.new())
			g.lock()
			await say("Guard", "You SEWED it. They just give you a new uniform. And then a new guard.")
			await say("Barb", "What's your name?")
			await say("Guard", "...It's just \"Guard\".")
			await say("Barb", "Well, you eat that while it's hot, Guard. And put a coaster down.")
			g.hush()
			g.loose()
			s.done("b_guard"),
		"@Vleem": func() -> void:
			if G.did("b_vleem"):
				g.bark("Fast asleep. In his peas.")
				return
			g.lock()
			await say("Vleem", "I'm the pilot. I'm not lost.")
			await say("Barb", "Nobody said you were lost.")
			await say("Vleem", "I'm not lost, and I'm not tired, and I'm not crying.")
			var i := await g.ask(["Say nothing. Pass the napkins", "\"Would you like me to look at the map?\"", "\"Sit down before you fall down.\""])
			await say("Barb", ["...", "Would you like me to look at the map? I won't tell anybody.", "Sit down before you fall down, hon."][i])
			await say("Vleem", ["...It's upside down, isn't it. The map. It's been upside down since Jupiter.", "It's got NO WORDS on it. Why's it got no words? ...Oh. That's the back.", "...I've been standing up since Jupiter. Nobody said I could sit down."][i])
			await say("Vleem", "What's this crunchy bit? On the top?")
			await say("Barb", "That's potato chips.")
			await say("Vleem", "You put... FOOD... on top of food?")
			g.hush()
			g.place.folk["Vleem"].pose = "asleep"
			g.loose()
			s.done("b_vleem"),
		"@Blurna": func() -> void:
			if G.did("b_blurna"):
				g.bark("She's had the recipe framed.")
				return
			await g.talk([["Blurna", "Kitchen's closed, dear."], ["Barb", "It smells like it. What's the special?"], ["Blurna", "Goo."], ["Barb", "What was it yesterday?"], ["Blurna", "Older goo."],
				["Barb", "I'm not here to step on anybody's toes. I'll just set this down. And if some of it falls into a bowl, it falls into a bowl."], ["Blurna", "..."], ["Blurna", "What IS that."], ["Barb", "It's a casserole."],
				["Blurna", "Thirty years I've fed this ship. Nobody's ever fed me."], ["Barb", "I know, sweetie. I know. It's always the cook."], ["Blurna", "...The pilot's boss wants to see you. On the bridge. She's in a mood. It's her boy's hatch day."]])
			s.done("b_blurna")}},

	{"id": "b_bridge", "hero": "Barb", "no_cases": true, "place": "ship", "back": "lunch", "goal": "Meet the boss", "sub": "The bridge. End of the main corridor. She's got her curlers in.", "at": "@Glorna", "need": ["b_glorna"], "cast": cast,
		"on": {"@Glorna": func() -> void:
			g.lock()
			var o: Person = g.place.folk["Glorna"]
			g.face(g.norb, o)
			g.face(o, g.norb)
			g.cam(o.position + Vector3(0.6, 0, 1.0), 8.0)
			await say("Glorna", "I sent them for ONE human. One. They've brought me a station wagon.")
			await say("Barb", "They were very careful with it.")
			await say("Glorna", "...Are you what was inside?")
			await say("Barb", "I'm Barb.")
			await say("Glorna", "Glorna. I'd shake your hand, but I don't know which one you use.")
			await say("Barb", "What did you want a human FOR, hon? If you don't mind me asking.")
			await say("Glorna", "...It's silly.")
			await say("Glorna", "It's my boy. It's his hatch day. He's crazy about humans. He's got the pajamas. He's never met one. Nobody has.")
			await say("Glorna", "I thought, if I got him a real one. For the party. He might come out from under the table.")
			g.hush()
			await g.wait(1.4)
			await say("Barb", "...")
			await say("Barb", "How long's he been under there?")
			await say("Glorna", "Since we sang.")
			await say("Barb", "Mine went under when we lit the candles.")
			g.hush()
			await g.wait(1.0)
			await say("Glorna", "...Yours is under a table?")
			await say("Barb", "Right now. This minute. I only came out for a flashlight.")
			await say("Glorna", "And the other children?")
			await say("Barb", "There's a Brad.")
			await say("Glorna", "Oh, we've got a Blad.")
			g.hush()
			await g.wait(0.8)
			var i := await g.ask(["\"Do you want a mint?\"", "\"You'd better show me this table.\"", "(Take her hand. One of them.)"])
			await say("Barb", ["Do you want a mint?", "You'd better show me this table.", "Come here, sweetie. Come here."][i])
			await say("Glorna", ["...I would LOVE a mint.", "It's four light years. ...It's downhill.", "...That's not a hand. But thank you. That's very kind."][i])
			await say("Glorna", "VLEEM! WAKE UP! Take us HOME! And turn that map AROUND!")
			g.hush()
			await g.ui.fade(1.0, 0.8)
			g.cam_back()
			g.loose()
			s.done("b_glorna")}},

	{"id": "b_staple", "hero": "Barb", "no_cases": true, "place": "home", "spot": "mild", "turn": 180.0, "hour": 14.0, "goal": "Look at the party", "sub": "Glorna's kitchen. It's the only house with a balloon on it. It's one balloon.", "at": "b_banner", "need": ["b_stapled"], "cast": cast,
		"run": func() -> void:
			g.ui.fade(0.0, 1.2)
			await g.talk([["Barb", "Well. It's another planet. And I'm in a slipper."], ["Glorna", "Mind the step. Mind the other step. That one's not a step, that's Kevin."]]),
		"on": {"b_banner": func() -> void:
			g.lock()
			g.cam(Vector3(66.0, 0, 11.6), 8.5)
			await say("Glorna", "It won't stay up. I've tried string. I've tried goo. I've tried asking it.")
			await say("Glorna", "We've got nothing that joins things. We never have. Everything here's just... NEAR other things.")
			await say("Barb", "Hold that end.")
			await say("Barb", "Purse. Mints. Coupons. Mints... there he is.")
			g.hush()
			g.loose()
			await g.play(CoverGames.play("banner"))
			g.lock()
			g.place.remove("b_banner")
			g.place.put("partybanner", 66.0, 9.12, 0, {"t": "HAPPY HATCH DAY ZIB", "up": 1}, Places.u("b_banner", "The banner", "It's up. It's STAYING up. They keep touching it.", {"reach": 1.8, "free": true}))
			Sound.play("slam")
			await say("Glorna", "...")
			await say("Glorna", "It has joined. What was apart.")
			await say("Barb", "It's a stapler, hon. It was two ninety nine.")
			await say("Vleem", "THE BINDER.")
			await say("Vleem 2", "THE BINDER OF ALL THINGS.")
			await say("Barb", "You can keep it. I've another one in the kitchen.")
			await say("Vleem 3", "She has ANOTHER ONE.")
			g.hush()
			g.cam_back()
			g.loose()
			s.done("b_stapled")}},

	{"id": "b_zib", "hero": "Barb", "no_cases": true, "place": "home", "back": "tea", "goal": "Talk to the boy under the table", "sub": "You know how to do this one.", "at": "@Little Zib", "need": ["b_met"], "cast": cast,
		"on": {"@Little Zib": func() -> void:
			g.lock()
			g.place.folk["Glorna"].pose = "stand"
			g.norb.position = Vector3(67.5, 0, 12.7)
			g.face(g.norb, g.place.folk["Little Zib"])
			g.norb.pose = "sit"
			g.cam(Vector3(66.6, 0, 12.2), 6.5)
			await say("Barb", "Knock knock.")
			await say("Little Zib", "I'm not here.")
			await say("Barb", "That's all right. I'll just sit on this side.")
			g.hush()
			await g.wait(1.0)
			await say("Little Zib", "...What are you?")
			var i := await g.ask(["\"I'm a mom.\"", "\"I'm a human, hon.\"", "\"I'm a little lost, to be honest.\""])
			await say("Barb", ["I'm a mom.", "I'm a human, hon.", "I'm a little lost, to be honest with you."][i])
			await say("Little Zib", ["We've got one of those.", "No, you're not. Humans have wheels. ...That's a very good costume, though.", "You can be lost here. It's a base."][i])
			await say("Little Zib", "It's too loud out there. And everybody looks at you.")
			await say("Barb", "...")
			s.score("mom")
			await say("Barb", "I know a boy who says that. Word for word.")
			await say("Little Zib", "Is he under a table?")
			await say("Barb", "He is. He's five. He likes shoes, and dials, and being right.")
			await say("Little Zib", "I'M five. I like dials.")
			await say("Little Zib", "Blad says there's nobody out there. He says I'm weird for looking.")
			i = await g.ask(["\"Then Blad's going to feel very silly.\"", "\"You keep looking.\"", "\"What if they're looking for YOU?\""])
			await say("Barb", ["Then one day Blad's going to feel very silly.", "You keep looking, sweetie. Somebody has to.", "What if they're out there right now, looking for YOU?"][i])
			await say("Little Zib", "What if I look and look, and there's nobody?")
			await say("Barb", "There's somebody. It might take a while. He's very stubborn.")
			g.hush()
			await g.wait(0.8)
			await say("Barb", "Here. You'd better have this. It's for bases.")
			Sound.play("item")
			await say("Little Zib", "It makes light? Out of a stick?")
			await say("Little Zib", "...You can have this, then. It's off my radio. It's the best bit. It hears far away things.")
			Sound.play("clue")
			g.ui.toast("A crystal", "Blue. Warm. It's humming. It's a good one.", UI.AMBER)
			await say("Barb", "Won't you need it?")
			await say("Little Zib", "It's for the boy. So he can hear me. When I find him.")
			g.hush()
			await g.wait(1.4)
			await say("Barb", "...I've got something in my eye, hon. It's a whole planet of dust.")
			g.hush()
			g.norb.pose = "stand"
			g.cam_back()
			g.loose()
			s.done("b_met")}},

	{"id": "b_door", "hero": "Barb", "no_cases": true, "place": "home", "back": "tea", "goal": "Go home", "sub": "The transit station, past the plaza. Glorna says there's a door. It's only used for shoes.", "at": "homepad", "need": ["b_thrown"],
		"cast": func() -> void:
			cast()
			if G.place == "home":
				g.place.person("Glorna", 11.4, 41.8, 230),
		"on": {"homepad": func() -> void:
			g.lock()
			g.face(g.norb, g.place.folk["Glorna"])
			g.cam(Vector3(10.4, 0, 41.4), 8.0)
			await say("Glorna", "It comes out behind a bowling alley. In some place called Pudding Falls. The boys use it. For the shoes.")
			await say("Barb", "...Behind lane thirteen?")
			await say("Glorna", "You KNOW it?")
			await say("Barb", "I'm in the middle of a game there.")
			await say("Glorna", "Oh, dear. It's Sunday.")
			await say("Barb", "It's WHAT?")
			await say("Barb", "I've got a perfect game going! I've got one ball left! And I promised that boy a flashlight!")
			await say("Glorna", "Then throw it from here.")
			await say("Barb", "From HERE?")
			await say("Glorna", "It's a door, Barb. It's open. It's only four light years. And it's downhill.")
			g.hush()
			var goes := 0
			while goes < 3 and await g.play(HandsOn.play("ball", {"from": 14.0 if goes else 0.0})) < 0.5:
				goes += 1
				if goes < 3: g.bark("It's come back. It's got FROST on it. Again.")
				await g.wait(1.2)
			Sound.play("roll")
			await say("Glorna", "...Did it go in?")
			await say("Barb", "I don't look, hon. It's rude to look.")
			await say("Glorna", "Barb? I don't... I don't have many... Would you want a coffee? Some time?")
			var i := await g.ask(["\"What are you doing Thursday?\"", "\"I thought you'd never ask.\"", "\"Only if you let me do the lids.\""])
			await say("Barb", ["What are you doing Thursday?", "I thought you'd never ask.", "Only if you let me sort out those lids."][i])
			await say("Glorna", "Thursday.")
			await say("Barb", "Thursday.")
			await say("Glorna", "What about the boys? Do we TELL them?")
			await say("Barb", "...If I tell him, he'll only say \"prove it\". No. They'll want to find it themselves. We'll just leave a few doors open.")
			g.hush()
			await g.ui.fade(1.0, 0.8, Color("d8ffe8"))
			g.cam_back()
			g.loose()
			s.done("b_thrown")}},

	{"id": "b_home", "hero": "Barb", "no_cases": true, "place": "lanes89", "spot": "door13", "turn": 0.0, "hour": 20.0, "goal": "Go and see the boy under the table", "sub": "They're all still here. Rule nineteen.", "at": "@Little Norb", "need": ["b_done"], "cast": cast,
		"run": func() -> void:
			g.lock()
			g.norb.visible = false
			g.cam(Vector3(15.0, 0, 8.4), 11.0)
			g.ui.fade(0.0, 1.2)
			await g.wait(1.4)
			await say("Ida, 1989", "Rule nineteen. Nobody leaves until the last ball stops rolling.")
			await say("Wanda, 1989", "Ida. It's been three days.")
			await say("Ida, 1989", "It hasn't STOPPED, Wanda. It hasn't been thrown.")
			g.hush()
			Sound.play("roll")
			await g.wait(1.0)
			await say("Dale, 1989", "...Does anybody else hear that?")
			g.hush()
			Sound.play("pin")
			g.stage.shake = 0.4
			g.place.put("fallenpins", 15.0, 4.6, 0, {}, {"free": true})
			await g.wait(0.3)
			Sound.play("pin", 0.0, 0.8)
			Sound.play("cheer")
			for n: String in ["Wanda, 1989", "Ida, 1989", "Dale, 1989"]:
				g.place.folk[n].pose = "cheer"
			g.place.folk["The Mattress Prince"].pose = "panic"
			await say("Dale, 1989", "STRIKE! THREE HUNDRED! IT CAME OUT OF THE WALL! IT'S GOT ICE ON IT!")
			await say("The Mattress Prince", "I'm going into BEDS! I'm going into beds, and I'm NEVER COMING OUT!")
			g.hush()
			g.norb.visible = true
			g.cam_back()
			await say("Barb", "Sorry I'm late. What did I miss?")
			await say("Wanda, 1989", "BARB! Where have you been?")
			await say("Barb", "...The car wouldn't start.")
			await say("Ida, 1989", "There isn't a car, Barbara. There's a very clean rectangle.")
			await say("Wanda, 1989", "It's like you were abducted.")
			await say("Barb", "...")
			await say("Barb", "Ida, honey. I've got us a team name.")
			g.hush()
			g.loose(),
		"on": {"@Little Norb": func() -> void:
			g.lock()
			var n: Person = g.place.folk["Little Norb"]
			g.norb.position = n.position + Vector3(1.2, 0, 0.7)
			g.face(g.norb, n)
			g.norb.pose = "sit"
			g.cam(n.position, 6.0)
			Sound.music("")
			await say("Barb", "Knock knock.")
			await say("Little Norb", "...Password.")
			await say("Barb", "\"Password.\"")
			await say("Little Norb", "You said you were going to the car.")
			await say("Barb", "I know, sweetheart. I'm so sorry.")
			await say("Little Norb", "That was sixty one hours. I counted. I did it in tenders.")
			await say("Little Norb", "Brad said you weren't coming back. I said ACTUALLY, you were.")
			g.hush()
			await g.wait(1.0)
			await say("Little Norb", "Was it aliens?")
			g.hush()
			await g.wait(1.2)
			var i := await g.ask(["\"What makes you say that?\"", "\"What would you do, if it was?\"", "(Fix his collar.)"])
			await say("Barb", ["What makes you say that, hon?", "What would you do, if it was?", "You've got frosting on you, hon. Hold still."][i])
			await say("Little Norb", "Because you promised. So it had to be something really big.")
			await say("Little Norb", "I had a plan. If you didn't come back, I was going to get a radio. And a really big antenna. And I was going to find them.")
			await say("Little Norb", "And I was going to tell them to give you back.")
			g.hush()
			await g.wait(2.0)
			await say("Barb", "...")
			await say("Barb", "And would you have come out from under there? To do that?")
			await say("Little Norb", "...")
			await say("Little Norb", "For a bit.")
			g.hush()
			await g.wait(1.0)
			await say("Barb", "I lost your flashlight, hon. I gave it to somebody who needed it. But he sent you this.")
			Sound.play("clue")
			await say("Little Norb", "It's humming.")
			await say("Walt, 1989", "Is that... Barb, is that a crystal? That's a GOOD one. Where on Earth did you...")
			await say("Barb", "Not on Earth, no.")
			await say("Little Norb", "What does it do?")
			s.score("mom")
			await say("Barb", "It hears far away things. You've just got to keep listening.")
			g.hush()
			await g.wait(1.0)
			await say("Little Norb", "...Mom? You can come in the base.")
			g.hush()
			g.norb.position = n.position + Vector3(0.62, 0, 0.1)
			g.norb.turn(0.0)
			await g.wait(1.6)
			await g.ui.fade(1.0, 1.4)
			if not g.robot:
				await g.ui.title("THE ABDUCTEES", "League Champions, 1989", 2.8)
			g.norb.pose = "stand"
			g.cam_back()
			g.loose()
			s.done("b_done")},
		"after": func() -> void:
			G.flags["after_in"] = true
			G.place = "pudding"
			G.step = s.index("after") - 1}]


# ================================================================ a button

class Sew extends Mini:
	## The Guard's button. The needle goes where the thread's pointing, and there's a bit of small talk with every stitch.
	const HOLES := {"g_left": Vector2(-1, 0), "g_up": Vector2(0, -1), "g_right": Vector2(1, 0), "g_down": Vector2(0, 1)}
	const WAY := ["g_left", "g_right", "g_up", "g_down", "g_right", "g_left", "g_down", "g_up"]
	const TALK := ["Barb: \"Cold out?\"  Guard: \"...It's space.\"", "Barb: \"Have they got you on nights?\"  Guard: \"What's a night?\"", "Barb: \"You must get to meet people.\"  Guard: \"I tell them to halt.\"", "Barb: \"And do they?\"  Guard: \"...Yes. And then nobody knows what to say.\"",
		"Barb: \"You could ask how they are.\"  Guard: \"Is that allowed?\"", "Barb: \"How are you?\"  Guard: \"HALT.\"  Barb: \"That's all right. Try it AGAIN, hon.\"", "Barb: \"How are you?\"  Guard: \"...My feet hurt.\"", "Barb: \"There. That's a conversation. And that's a button.\""]
	const OUCH := ["Guard: \"Ow.\"  Barb: \"That was you, not the button.\"", "Barb: \"Not that one, hon. That one's for looks.\"", "Guard: \"Is it supposed to go through the pants?\""]
	var n := 0
	var slips := 0
	var pull := 0.0
	var jab := 0.0
	var idle := 0.0
	var said := "Barb: \"Hold still. This won't hurt. I've done this on a moving bus.\""

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		pull = maxf(0.0, pull - dt)
		jab = maxf(0.0, jab - dt)
		idle += dt

	func at(k: String) -> Vector2: return area.position + Vector2(440, 226) + HOLES[k] * 62.0

	func _put(k: String) -> void:
		if k == WAY[n]:
			said = TALK[n]
			n += 1
			pull = 1.3 # long enough to hear it
			idle = 0.0
			Sound.play("rustle", -8.0, 1.0 + n * 0.05)
			if n >= WAY.size():
				Sound.play("win")
				end(clampf(1.0 - slips * 0.15, 0.0, 1.0), 2.2)
		else:
			said = OUCH[slips % OUCH.size()]
			slips += 1
			jab = 0.4
			Sound.play("bonk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.9 or pull > 0.2: return
		for k: String in HOLES:
			if e.is_action_pressed(k) or e is InputEventMouseButton and Mini.pressed(e) and at(k).distance_to(mouse_at(e)) < 34.0:
				_put(k)
				get_viewport().set_input_as_handled()
				return

	var coat: Scenery
	var button: Node3D
	var hand: Node3D # hers, and what's in it

	func _coat() -> void:
		coat = Scenery.new(self, Vector2(840, 340), 340, {"tilt": 0.0})
		coat.wall(Color("7a66a4"), 15) # his uniform
		coat.m.box(coat.wall_at(146, 170, 0.04), Vector3(4.2, 4.8, 0.1), Color("6e5a98"), 15).box(coat.wall_at(296, 170, 0.1), Vector3(0.12, 4.8, 0.06), Color("5a487e"))
		for i in 12: coat.m.box(coat.wall_at(278, 14 + i * 29, 0.1), Vector3(0.03, 0.2, 0.03), Color("d8c8f0")) # stitches
		var b := Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0, 0, 0.16), 1.6, Color("d8b04a"), 0, 0, 36).bar(Vector3(0, 0, 0.16), Vector3(0, 0, 0.17), 1.36, Color("b88a30"), 0, 0, 36)
		for i in 36: b.bar(Vector3(cos(i * TAU / 36), sin(i * TAU / 36), 0.02) * 1.47 + Vector3(0, 0, 0.13), Vector3(cos((i + 1) * TAU / 36), sin((i + 1) * TAU / 36), 0.02) * 1.47 + Vector3(0, 0, 0.13), 0.1, Color("f0d070"))
		for k: String in HOLES: b.bar(Vector3(HOLES[k].x, -HOLES[k].y, 0) * 62 / 75.0 + Vector3(0, 0, 0.16), Vector3(HOLES[k].x, -HOLES[k].y, 0) * 62 / 75.0 + Vector3(0, 0, 0.18), 0.2, Color("2a2034"), 0, 0, 14)
		button = coat.put(Kit.show(b.done()), Vector3.ZERO)
		var skin := Color("ecb8a0")
		var h := Kit.Mesher.new().bar(Vector3(0, 0, 0), Vector3(0.86, 0.42, 0.1), 0.03, Color("e8ecf0"), 0, 0, 6, 0.04)
		h.soft(Vector3(1.18, 0.56, 0.12), Vector3(0.62, 0.56, 0.34), 0.15, skin)
		h.bar(Vector3(1.0, 0.66, 0.24), Vector3(0.72, 0.4, 0.2), 0.09, skin, 0, 0, 8, 0.075).bar(Vector3(1.0, 0.4, 0.22), Vector3(0.74, 0.3, 0.2), 0.085, skin, 0, 0, 8, 0.07)
		for i in 3: h.bar(Vector3(1.02 + i * 0.13, 0.36, 0.26), Vector3(0.94 + i * 0.13, 0.16, 0.2), 0.075, skin.darkened(0.04 * i), 0, 0, 8, 0.06)
		h.ball(Vector3(0.71, 0.4, 0.27), Vector3(0.05, 0.05, 0.03), Color("d84a6a"))
		h.bar(Vector3(1.42, 0.68, 0.12), Vector3(5.0, 2.3, 0.2), 0.32, Color("d86a8a"), 15, 0, 12).bar(Vector3(1.38, 0.66, 0.12), Vector3(1.6, 0.76, 0.12), 0.36, Color("f0e4ea"), 0, 0, 12)
		hand = coat.put(Kit.show(h.done()), Vector3.ZERO)

	func _draw() -> void:
		frame("ONE BUTTON", "Left, up, right, down. Take the needle to the hole that's lit.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 340))
		var c := area.position + Vector2(440, 226)
		var j := Vector2(sin(t * 70.0) * 5.0, 0) * jab
		var from := at(WAY[n - 1]) if n > 0 else c + Vector2(-210, 80)
		var to := from.lerp(c + Vector2(240, -120), 0.42 + sin(t * 2.0) * 0.03) if not ended else c + Vector2(260, -150)
		if coat == null: _coat()
		var up := Vector3(0, Scenery.HIGH, 0)
		button.position = coat.wall_at(420 + j.x, 166, 0.1) + up
		hand.position = coat.wall_at(to.x - r.position.x, to.y - r.position.y, 0.7) + up
		coat.again()
		coat.show(self, r.position)
		for i in range(1, n): draw_line(at(WAY[i - 1]) + j, at(WAY[i]) + j, Color("f4f0e6"), 9) if i % 2 == 1 else draw_line(at(WAY[i - 1]) + j, at(WAY[i]) + j, Color(0.3, 0.2, 0.1, 0.35), 5) # over the top, and then under
		for k: String in HOLES:
			var lit: bool = not ended and k == WAY[mini(n, WAY.size() - 1)]
			if lit: draw_circle(at(k) + j, 25 + sin(t * 6.0) * 3.0, Color(0.5, 1.0, 0.6, 0.55))
		if n > 0:
			for i in range(0, n - 1, 2): draw_circle(at(WAY[i]) + j, 7, Color("f4f0e6")); draw_circle(at(WAY[i + 1]) + j, 7, Color("f4f0e6"))
		draw_line(from + j, to, Color("f4f0e6"), 4) # as far as the needle
		middle(Vector2(area.get_center().x, area.position.y + 434), said, mini(23, int(1750.0 / said.length())), UI.AMBER if jab <= 0.0 else Color("ff8a6a"), Kit.bold)
		bar(area.position + Vector2(660, 26), 196, float(n) / WAY.size(), UI.GREEN)


# ================================================================ eleven strikes, and everything else
class Eleven extends Mini:
	## She never misses. The bowling isn't the hard part. The hard part is everybody who wants something in between.
	const JOBS := [["left", "Brad's got a splinter.", "He'll live."], ["right", "The phone. It's your sister.", "It's her hip."], ["up", "Norb wants a napkin.", "Both hands, hon."], ["down", "Your slipper's coming off.", "There we go."],
		["left", "Wanda needs a hug.", "You're doing great."], ["right", "Somebody's put a cup down with no coaster.", "Honestly."], ["up", "Walt's explaining a fuse.", "That's nice, Walter."], ["down", "There's a gutter ball. It's not yours. It's sad.", "Up you come, sweetie."]]
	const WAY := {"left": Vector2.LEFT, "right": Vector2.RIGHT, "up": Vector2.UP, "down": Vector2.DOWN}
	var turn := 0
	var jobs: Array = []
	var clock := 0.0
	var kept := 0
	var asked := 0
	var said := ""
	var said_t := 0.0
	var roll := -1.0 # how far the ball has gone, 0 to 1
	var held := true
	var last := -1

	func matters() -> int: return 2

	func begin() -> void:
		_deal()

	func auto() -> void:
		turn = 11
		end(1.0)

	func _deal() -> void:
		jobs = []
		for i in (1 if turn < 3 else 2 if turn < 8 else 3):
			var k := randi() % JOBS.size()
			while k == last:
				k = randi() % JOBS.size()
			last = k
			jobs.append(JOBS[k])
		clock = _time()

	func _time() -> float:
		return (2.7 - turn * 0.1) * Settings.by(1.5, 1.0)

	func step(dt: float) -> void:
		if ended:
			return
		said_t -= dt
		if roll >= 0.0:
			var was := roll
			roll += dt * 1.25
			if was < 0.72 and roll >= 0.72:
				Sound.play("pin")
				turn += 1
				said = ["Strike.", "Strike. Sorry, what were you saying?", "Oh! That's another one.", "Strike. Has anybody seen my glasses?", "And that one. Who wants a sandwich?"][turn % 5]
				said_t = 1.6
			if roll > 1.5:
				roll = -1.0
				if turn >= 11:
					Sound.play("win")
					end(float(kept) / maxi(asked, 1), 0.3)
				else:
					_deal()
			return
		var st := Controls.stick()
		if st.length() < 0.4:
			held = false
		if jobs.is_empty():
			return
		clock -= dt
		if clock <= 0.0:
			_answer("")
		elif not held and st.length() > 0.7:
			held = true
			_answer(("left" if st.x < 0 else "right") if absf(st.x) > absf(st.y) else ("up" if st.y < 0 else "down"))

	func _answer(way: String) -> void:
		var j: Array = jobs.pop_front()
		asked += 1
		clock = _time()
		if way == j[0]:
			kept += 1
			said = j[2]
			Sound.play("item", -8.0)
		else:
			said = "Oh, I've only got two hands."
			Sound.play("bonk", -6.0)
		said_t = 1.2

	func _input(e: InputEvent) -> void:
		if ended or roll >= 0.0:
			return
		if jobs.is_empty() and pressed(e):
			get_viewport().set_input_as_handled()
			roll = 0.0
			Sound.play("roll")
		elif not jobs.is_empty() and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			var d: Vector2 = mouse_at(e) - _middle()
			_answer(("left" if d.x < 0 else "right") if absf(d.x) > absf(d.y) else ("up" if d.y < 0 else "down"))

	func _middle() -> Vector2:
		return Vector2(area.position.x + 590, area.position.y + 300)

	var hall: Scenery
	var alley: Scenery
	var pin: Scenery
	var ball_: Scenery

	func _hall() -> void:
		hall = Scenery.new(self, Vector2(856, 438), 330, {"dim": 0.6})
		hall.wall(Color("5a4a78"), 8, Color("3a2e50")).ground(Color("7a5a48"), 1)
		for i in 5: hall.panel(Rect2(300 + i * 112, 78, 96, 10), [Color("ff8ac0"), Color("8ae0ff")][i % 2], 0, 0.05, 1.2)
		hall.prop("ballrack", 380, 346)
		hall.prop("table", 800, 352, {"w": 1.0})
		for i in 3: hall.prop("chair", 700 + i * 56, 372 + (i % 2) * 14, {"c": "d8603a"}, -30 + i * 30)
		alley = Scenery.new(self, Vector2(200, 420), 210, {"tilt": 58.0})
		alley.ground(Color("3a3a40"), 0, 5.0)
		alley.m.box(alley.floor_at(100, 210) + Vector3(0, 0.02, 0), Vector3(2.02, 0.08, 8.0), Color("e0b070"), 1)
		for x: float in [12.0, 188.0]: alley.m.box(alley.floor_at(x, 210), Vector3(0.12, 0.14, 8.0), Color("8a5a38"), 1)
		for i in 5: alley.m.box(alley.floor_at(50 + i * 25, 290 + absi(i - 2) * 8) + Vector3(0, 0.065, 0), Vector3(0.07, 0.01, 0.2), Color("8a4a2a"))
		pin = Scenery.alone(self, Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.08, 0.14, 0.16, Color("f4f0e4"), 0, 0, 10).cyl(Vector3(0, 0.16, 0), 0.14, 0.055, 0.2, Color("f4f0e4"), 0, 0, 10).cyl(Vector3(0, 0.31, 0), 0.072, 0.066, 0.05, Color("c83a32"), 0, 0, 10).ball(Vector3(0, 0.43, 0), Vector3(0.08, 0.1, 0.08), Color("f4f0e4")).done()), Vector2(140, 80), {"tilt": 34.0})
		var b := Kit.Mesher.new().ball(Vector3(0, 0.27, 0), Vector3.ONE * 0.27, Color("d86ab0"), 0, 0, 10, 16)
		for i in 3: b.ball(Vector3(cos(i * 1.1) * 0.09, 0.4 + sin(i * 1.1) * 0.05, 0.2), Vector3.ONE * 0.04, Color("5a1a40"))
		ball_ = Scenery.alone(self, Kit.show(b.done()), Vector2(140, 80), {"tilt": 20.0})

	func _draw() -> void:
		frame("BARB PLUNKETT, LANE FIVE", ("%s bowls. It's always a strike." % Controls.key("use")) if jobs.is_empty() else "%s: help whoever needs something." % Controls.key("move"))
		# the lane
		var x := area.position.x + 180
		var top := area.position.y + 70
		if hall == null: _hall()
		hall.show(self, area.position + Vector2(12, 58))
		alley.show(self, Vector2(x - 100, top))
		for r in 4:
			for i in r + 1:
				var p := Vector2(x + (i - r / 2.0) * 30, top + 104 - r * 24)
				if roll > 0.72:
					var k := roll - 0.72
					var a := i * 2.3 + r * 1.7
					p += Vector2(cos(a), -absf(sin(a)) - 0.3) * k * 260
					if k < 0.6:
						draw_set_transform(p, a + k * 12.0)
						pin.stand(self, Vector2(0, 16))
						draw_set_transform(Vector2.ZERO)
				else: pin.stand(self, p + Vector2(0, 9))
		if roll < 0.95:
			var y := lerpf(top + 380, top + 70, clampf(maxf(roll, 0.0) / 0.78, 0, 1))
			draw_set_transform(Vector2(x + 2, y + 9), 0, Vector2(1, 0.6))
			draw_circle(Vector2.ZERO, 20, Color(0, 0, 0, 0.3))
			draw_set_transform(Vector2(x, y), maxf(roll, 0.0) * 26.0)
			ball_.stand(self, Vector2(0, 21))
			draw_set_transform(Vector2.ZERO)
		# the sheet
		for i in 12:
			var b := Rect2(area.position.x + 316 + i * 45, area.position.y + 66, 42, 46)
			draw_rect(b, Color("e8e0cc"))
			if i < turn:
				draw_line(b.position + Vector2(9, 10), b.position + Vector2(33, 36), Color("b83a2a"), 5)
				draw_line(b.position + Vector2(33, 10), b.position + Vector2(9, 36), Color("b83a2a"), 5)
		# everybody
		var c := _middle()
		var now: String = jobs[0][0] if not jobs.is_empty() else ""
		for k: String in WAY:
			var p: Vector2 = c + WAY[k] * Vector2(150, 84)
			var on := k == now
			var col := UI.AMBER if on else Color("2a2e30")
			draw_circle(p, 34 + (sin(t * 12.0) * 3.0 if on else 0.0), col)
			var d: Vector2 = WAY[k]
			var side := Vector2(-d.y, d.x)
			draw_colored_polygon(PackedVector2Array([p + d * 18, p - d * 12 + side * 16, p - d * 12 - side * 16]), Color("14181a") if on else Color("4a5054"))
		Dolls.draw(self, "Mom", c + Vector2(0, 36), 0.72, {"face": -1.0 if now in ["", "left"] else 1.0 if now == "right" else 0.0, "pose": "cheer" if roll > 0.72 else "stand"})
		draw_rect(Rect2(c + Vector2(-42, 14), Vector2(84, 30)), Color("d86ab0") if jobs.is_empty() and roll < 0.0 else Color("3a2a36"))
		middle(c + Vector2(0, 37), "BOWL" if jobs.is_empty() else "BARB", 22, Color("ffffff"), Kit.bold)
		var words := Vector2(c.x, area.position.y + 156)
		if said_t > 0.0 and (jobs.is_empty() or roll >= 0.0) or not jobs.is_empty(): draw_rect(Rect2(words + Vector2(-262, -28), Vector2(524, 40)), Color(0.05, 0.05, 0.06, 0.8))
		if said_t > 0.0 and (jobs.is_empty() or roll >= 0.0):
			middle(words, said, fit(Kit.bold, said, 26, 508), UI.GREEN, Kit.bold)
		elif not jobs.is_empty():
			middle(words, jobs[0][1], fit(Kit.bold, jobs[0][1], 26, 508), UI.TEXT, Kit.bold)
			bar(Vector2(c.x - 150, area.position.y + 446), 300, clock / _time(), UI.AMBER)
			if jobs.size() > 1:
				middle(Vector2(c.x, area.position.y + 490), "and %d more" % (jobs.size() - 1), 20, UI.DIM)
