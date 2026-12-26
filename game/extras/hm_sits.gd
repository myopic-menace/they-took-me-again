class_name HmSits
extends RefCounted
## SPOILERS. Once he's on the Watch, there are six keys on a rack in Number 7. The neighbors go out for the evening, and
## he minds the house. They leave a note, and the house wants things, two or three at once, and each house has its own
## idea of how: No. 1 wants everything done twice, No. 2 has somebody in the cell who mustn't be woken, No. 3 has a
## parrot who tells him lies, No. 4 has a dog who takes whatever he's carrying, at No. 5 the mail won't stop, and at
## No. 6 it's all been hidden. One to three stars. When all six have gone well, there's a seventh key, and it's his.
##
## Extras.box("homes"): sit_<home> (the most stars), sat_<home> (how many times), sits (he's seen the rack), seventh.

const NOBODY := Vector3(-9, 0, -9)
## in: where he starts. gap: seconds between wants, gently and otherwise. wants: where, what it says on the note, what
## he says when it's done, what comes of not doing it, and where to fetch something from first.
const SITS := {
	"pet": {"in": Vector3(10.5, 0, 12.6), "back": "One Peterson", "how": "Everything twice. Both sides.",
		"note": "\"DEAR NORBERT. WE'RE OUT. BOTH OF US. PLEASE DO EVERYTHING ON BOTH SIDES. IF YOU ONLY DO ONE, HE'LL THINK I'M SHOWING OFF. SIGNED, PETERSON.\"",
		"first": [["Norb", "There's two of the note. One on each side."], ["Norb", "They're word for word. Neither of them knows about the OTHER one."]],
		"wants": [["tv", "Channel six. Both of them.", "Six and six. If I'd left one on five, there'd have been a situation.", "One of them was on channel five. They'll have to TALK about it."],
			["clock", "Wind the clocks. Don't FIX them.", "Three minutes apart. Exactly how they left it. Exactly how they like it.", "The clocks agree now. That's going to start a fight."],
			["plant", "Water the plants. Yes, both.", "One drink for the living, and one for the plastic.", "The plastic one's drooping. How's it drooping?"],
			["couch", "Plump the cushions. Leave the dents.", "You go around the dent. You RESPECT the dent.", "I've lost a dent. That took him eight years."],
			["bed", "Turn the beds down. Same corner.", "It's like a hotel, for one man, twice.", "One bed's down. He'll think he's being hurried."],
			["dresser", "One clean shirt each. The gray.", "Gray, and the other gray.", "They're going to go out in different grays."]],
		"end": [["One Peterson", "How was it?"], ["Norb", "I've been in the same room fourteen times, and I've only been in it seven."], ["One Peterson", "Did he ask about me?"], ["Norb", "He wasn't here."], ["One Peterson", "No. ...But he would've."]],
		"more": [[["One Peterson", "We went to the movies. We sat at opposite ends."], ["Norb", "Was it good?"], ["One Peterson", "He laughed at the same bits. I could hear him."]], [["One Peterson", "We split a dessert."], ["Norb", "That's a big step."], ["One Peterson", "We split it before we ordered it. Two spoons. Two plates. Two desserts."]]]},
	"cop": {"in": Vector3(28.5, 0, 13.0), "back": "Sheriff Buckley", "how": "Watch the cans. There's a man asleep in the cell.",
		"note": "\"NORBERT. THERE'S A MAN IN THE CELL. HE HANDED HIMSELF IN. I DON'T KNOW WHAT FOR, AND NEITHER DOES HE. HE'S ASLEEP. KEEP IT THAT WAY. FEED THE FISH.\"",
		"first": [["Norb", "I'm in charge of a prisoner. Me. With a key."], ["Norb", "It's Steve. He's lying to attention. He's got all six pillows."], ["Norb", "And there's still cans on the floor. So: slow past the cans."]],
		"wants": [["hm_c_fish", "Feed the fish. Four flakes.", "One, two, three, four. The big one looked at me. FIVE.", "The fish are up at the glass. They're all looking at the same bit of me."],
			["hm_c_hats", "Turn the hats a quarter. They fade.", "A quarter turn. That's how you keep a hat even. I'm going to go home and turn mine.", "One of his hats has gone pale on the left. He'll have to face the other way."],
			["hm_c_tv", "Tape the ball game.", "It's taping. It's taping over \"CAR CHASES (SLOW), PART TWO\". It's how it would've ended.", "There was a game on. There isn't now."],
			["hm_c_bed", "Hospital corners, please.", "I've done one hospital corner. The others are more of a clinic.", "He'll have to sleep in an unmade bed. Like an animal."],
			["hm_c_book", "Sign the book on the hour.", "\"ALL QUIET. HE'S SMILING.\" Signed, me. In the book. On the other side of the pen, for once.", "I've missed the hour. There's a gap. In a legal document."],
			["hm_c_table", "Set the table for breakfast. One.", "One plate. One fork. ...I've put two. He can say no.", "There's no plate out. He'll have it over the sink."],
			["hm_c_dresser", "Iron the Hawaiian one. (Don't ask.)", "It's ironed. I didn't ask. There's a tag. It says \"SOMEDAY\". I didn't ask.", "It's creased. Someday's going to be creased."]],
		"again": ["hm_c_bunk", "Settle the prisoner. Tuck in the feet.", "\"THANK YOU, OFFICER.\" He called me officer. He was asleep, but he still SAID it.", "He's sat up. He's confessing. He's doing it in alphabetical order."],
		"end": [["Sheriff Buckley", "He give you any trouble?"], ["Norb", "He asked if he could stay."], ["Sheriff Buckley", "What'd you say?"], ["Norb", "I said that isn't how it works. Then I found him another blanket."], ["Sheriff Buckley", "You'd make a terrible sheriff, Norbert."], ["Sheriff Buckley", "I mean it nicely. So do I."]],
		"more": [[["Sheriff Buckley", "Where's my prisoner?"], ["Norb", "He's made the bed. He's left a tip."], ["Sheriff Buckley", "In a cell?"], ["Norb", "It's a hubcap."]], [["Sheriff Buckley", "I went line dancing."], ["Norb", "Was it good?"], ["Sheriff Buckley", "Everybody kept in line. I didn't have to say a word."]]]},
	"qui": {"in": Vector3(44.5, 0, 13.0), "back": "Ms. Quill", "how": "No running. And don't believe the parrot.",
		"note": "\"MR. PLUNKETT. THE LATE FEES HAVE A SHOW. DEWEY WILL TELL YOU WHAT NEEDS DOING. HE WILL BE LYING. THE LIST IS CORRECT. I WROTE IT.\"",
		"first": [["Dewey", "SHE SAID I'M IN CHARGE!"], ["Norb", "She said you'd SAY that."], ["Dewey", "FEED THE COUCH!"], ["Norb", "She said you'd say that, too."], ["Norb", "I've got to go by the list. Nothing's going to light up and help me."]],
		"wants": [["hm_q_desk", "Desk: close my diary. Don't read it.", "It's shut. I only read the word \"Plunkett\". That could be anybody.", "It's been open the whole time. I've seen a whole paragraph."],
			["hm_q_shelf", "Shelf: one book is in backwards.", "Got him. A book about knots. He'd gotten himself turned around.", "She'll know. She'll walk in, and she'll know."],
			["hm_q_drums", "Drums: loosen the snare. QUIETLY.", "Half a turn. It went \"ting\". It was a very respectful ting.", "The snare's too tight. If a moth lands on it, we'll all go deaf."],
			["hm_q_poster", "Poster: it's lost a corner.", "It's back up. She's in the middle. She's got her tongue out. It's a very QUIET tongue.", "The poster's come off. It's facing the wall. It's sulking."],
			["hm_q_rule", "The rule, on the wall: dust it.", "\"RUNNING IS A KIND OF SHOUTING.\" You could eat off it. In silence.", "The rule's dusty. That's how RULES go."],
			["hm_dewey", "Dewey: a seed. ONE.", "\"TWO!\" One. \"TWO!\" ...Two. We're not telling her about two.", "He's eaten the list. He's eaten the bit about seeds."]],
		"again": ["hm_dewey", "Dewey: calm him down. A whisper.", "Shh. Shh. Overdue. Overdue. That's it. He LIKES that word.", "He's told the whole street my shoe size."],
		"end": [["Ms. Quill", "We were called back for a second song, Mr. Plunkett. We didn't have one. We did the first one louder."], ["Norb", "Dewey was fine."], ["Dewey", "HE CRIED!"], ["Norb", "I did not. It was dust."], ["Ms. Quill", "He lies. ...There's a tissue, by the lamp."]],
		"more": [[["Ms. Quill", "Somebody threw a shoe."], ["Norb", "At you?"], ["Ms. Quill", "TO me. It's my size. It was very thoughtful."]], [["Dewey", "HE GAVE ME TWO!"], ["Ms. Quill", "He's lying, of course."], ["Norb", "...Of course."], ["Ms. Quill", "Mr. Plunkett. There's a seed on your lapel."]]]},
	"led": {"in": Vector3(11.5, 0, 32.8), "back": "Lady With A Leash", "how": "She takes things. Out of your hand.",
		"note": "\"HON. SHE'S HAD HER SUPPER. SHE'LL SAY SHE HASN'T. SHE TAKES THINGS, SO HOLD ON TIGHT. IF SHE'S IN A MOOD THERE'S TREATS IN THE JAR.\"",
		"first": [[null, "ding"], ["Norb", "Hello, Duchess. I can hear you. I can't see you. That's how most of my relationships go."], ["Norb", "I'm carrying things tonight. They're not for you."], [null, "squeak"], ["Norb", "That's a very worrying squeak."]],
		"wants": [["hm_l_bed", "Her blanket goes on the bed. It's on the couch.", "There. It's tucked in. It's gone UP a bit, in the middle. She's good.", "She's on a cold bed. I can hear her being brave.", "hm_l_couch", "the blanket"],
			["hm_l_bowl", "Fresh water. The jug's by the treats.", "It's going down. The water. All by itself. It's horrible. Good girl.", "The bowl's dry. It's been pushed at my foot. Twice.", "hm_l_treats", "the jug"],
			["hm_l_ribbon", "Polish the rosette. The cloth's by the bed.", "\"BEST NOT IN SHOW.\" You could see your FACE in it. I couldn't see hers.", "The rosette's gone dull. She earned that by not being there.", "hm_l_bed", "the cloth"],
			["hm_l_tv", "Her show's on. The remote's in her bowl.", "Squirrels. She's sat down. I can tell, because I'm not being pulled.", "She's missed the squirrels. There's a whole episode of nothing she'll never catch.", "hm_l_bowl", "the remote"],
			["hm_l_album", "New photo for the album. It's on the TV.", "It's a very nice picture of a lawn. She looks happy.", "The photo's on the floor. It's got a tooth in it. There's no TOOTH in it.", "hm_l_tv", "the photo"],
			["hm_l_couch", "Her squeaky goes on the couch. Try the album.", "It's down. It's gone. It's squeaking, going away.", "She's lost her squeaky. She's telling me about it. Nobody can hear it but me.", "hm_l_album", "the squeaky"]],
		"end": [["Lady With A Leash", "Was she good, hon?"], ["Norb", "She took a blanket out of my hands. She took a remote. She took my left sandal, and I haven't seen it since eight."], ["Lady With A Leash", "She doesn't do that with people she can't stand."], ["Norb", "..."], ["Norb", "She can keep the sandal."]],
		"more": [[["Lady With A Leash", "She's put on weight."], ["Norb", "How can you tell?"], ["Lady With A Leash", "The leash is heavier, hon."]], [["Lady With A Leash", "I went dancing. First time in years. I kept looking down so I wouldn't step on her."], ["Norb", "She was here."], ["Lady With A Leash", "I know, hon. Force of habit."]]]},
	"jog": {"in": Vector3(27.5, 0, 32.8), "back": "Jogging Man", "how": "The mail won't stop. And he'll call for directions.",
		"note": "\"HI NORBERT! JUST RUNNING OUT! BACK IN TEN MINS! IF I CALL, TELL ME WHICH WAY HOME IS! THEY'VE STARTED SENDING ALL THE MAIL AT ONCE! MILES!\"",
		"first": [["Norb", "\"Back in ten mins.\" He said that in 2015."], [null, "rustle"], ["Norb", "And that's the mail. It's coming in on its own. They must have a chute."]],
		"wants": [["hm_j_tea", "Pour the tea. He likes it ready.", "One tea. Milk in. He'll be back for it. I believe that. I put a saucer on TOP, though.", "There's no tea. He'll go straight back out."],
			["hm_j_shoes", "Shoes by the door. Left foot first.", "He only turns left. So the left one's done twice the miles. ...Miles.", "He's got nothing by the door. He'll go in his socks."],
			["hm_j_medals", "Dust the medals. Say well done.", "Well done, Miles. Well done, Miles. Well done, Miles. There's a lot of these.", "Nobody's told his medals anything. They look a bit second."],
			["hm_j_bed", "New note on the pillow.", "\"BACK IN TEN MINS!\" I've put a question mark. Then I took it off.", "There's no note. If he comes in now, he'll think he's still out."],
			["hm_j_mill", "Run the treadmill in. One minute.", "I did it with my hand. I walked it with two fingers. I'm out of breath.", "It's seized up. It's a clothes rail now. It always wanted to be."]],
		"again": ["hm_j_mail", "MAIL. Before it gets to the ceiling.", "That's the gutters. That's the gutters again. That's a man who's very worried about gutters.", "The mail's reached the light switch. It's turned it off."],
		"ring": ["hm_j_phone", "The phone's ringing. It'll be him.", "", "He hung up. He'll be in Utah by now."],
		"end": [["Jogging Man", "I came HOME!"], ["Norb", "You did. You turned left."], ["Jogging Man", "I turned left, and there was a light on, and I thought, that's mine! That's MY light!"], ["Norb", "There's tea."], ["Jogging Man", "You made it so I'd come back to it."], ["Norb", "I made it because it was on the list, Miles."]],
		"more": [[["Jogging Man", "Thirteen miles! And I stopped at every one!"], ["Norb", "To rest?"], ["Jogging Man", "To say hello! Did you know there are PEOPLE out there?"]], [["Jogging Man", "I got back in ten minutes!"], ["Norb", "You were gone all evening."], ["Jogging Man", "The LAST ten minutes. They were good ones."]]]},
	"kid": {"in": Vector3(42.5, 0, 32.8), "back": "Some Kid's Mom", "how": "He's hidden it all. He'll say if I'm warm.",
		"note": "\"HI. HE'S FED. HE'LL ASK FOR THINGS. HE'S HIDDEN THEM HIMSELF. IT'S A TEST. HE TESTS EVERYBODY. YOU'RE THE ONLY ONE HE'S STUDIED FOR. THANK YOU. HIS MOM.\"",
		"first": [["Some Kid", "I've hidden everything."], ["Norb", "Everything?"], ["Some Kid", "Everything I'm going to ask you for."], ["Norb", "That's... actually a really good training exercise."], ["Some Kid", "I'll say if you're warm. I won't lie. That's how you know it's not a real one."]],
		"wants": [["@Some Kid", "He wants his cape.", "\"It's not a cape. It's a COAT.\" I know, kid. I know it is.", "He's cold. He says he's not. He says it's \"field conditions\".", "?", "the cape"],
			["@Some Kid", "He wants the GOOD crayon.", "Burnt orange. For the yarn. He holds it like a man who's seen things.", "He's had to use the green one. The whole board's green. It's compromised.", "?", "the good crayon"],
			["@Some Kid", "He wants the walkie talkie.", "\"Over.\" I'm right here. \"You have to say over.\" ...Over.", "He's talking into a banana. He's getting through to somebody.", "?", "the walkie talkie"],
			["@Some Kid", "He wants the true book about owls.", "\"They can turn their heads all the way around.\" \"Can YOU?\" I tried. I heard a click.", "There's no story. So he's told ME one. I won't sleep.", "?", "the owl book"],
			["@Some Kid", "He wants his magnifying glass.", "He's looking at my nose. He's writing something down.", "He's had to look at things the ordinary size. He's very DISAPPOINTED in them.", "?", "the magnifying glass"],
			["@Some Kid", "He wants Exhibit C.", "It's a rock. \"It was in our yard. It's not from our yard.\" ...Good work.", "Exhibit C's gone missing. A and B are being very QUIET about it.", "?", "Exhibit C"]],
		"end": [["Some Kid's Mom", "Was he any trouble?"], ["Norb", "He hid a rock from me for four minutes, and I've never respected anybody more."], ["Some Kid's Mom", "He asked if you had anybody to look after you."], ["Norb", "What did you tell him?"], ["Some Kid's Mom", "I told him you had a whole street, hon."]],
		"more": [[["Some Kid's Mom", "He's written you up. You got a B."], ["Norb", "What did I lose points for?"], ["Some Kid's Mom", "\"LOOKED IN THE SAME PLACE TWICE.\""], ["Norb", "That's called being thorough."]], [["Some Kid's Mom", "I sat in the car for an hour. In the driveway. I just sat there. Nobody asked me one thing."], ["Norb", "Did you like it?"], ["Some Kid's Mom", "I lasted an hour. Then I wanted to know what he'd found."]]]}}
## Round No. 6, somewhere to have put it.
const NOOKS := [["Under the couch", 41.0, 30.5], ["Behind the television", 41.0, 32.7], ["The coffee table", 43.6, 31.6], ["In the coat closet", 40.4, 32.6], ["The pantry", 50.7, 30.4], ["Under the kitchen table", 49.6, 32.9], ["Behind the fridge", 48.3, 32.4], ["The bottom bunk", 50.2, 27.2], ["Inside the colander", 48.8, 26.6], ["The cooler", 45.2, 26.8]]
const LIES := ["FEED THE COUCH!", "THE LAMP NEEDS A BATH!", "SHE SAID GIVE ME THE KEYS!", "PLAY THE DRUMS! HARD!", "THE DIARY'S FOR READING!", "EVERY BOOK! BACKWARDS! NOW!", "FORTY SEEDS! IT'S THE LAW!", "RUN! SHE SAID RUN!"]
const WHICH := ["\"I'm by a mailbox! It's blue!\"", "\"I can see a cow! She can see me!\"", "\"There's a sign! It says SLOW! I don't think that's about me!\"", "\"I've gone past a man in his yard! Twice! He waved less!\""]
const STARS := ["", "The house is standing. Some of it's standing in a different place.", "Nearly spotless. There's one thing. They'll find it.", "PERFECT. You'd never know I'd been. That's the best thing anybody can say about me."]

const WAGE := 5 # dollars a star

static var on: HmSits = null
static var _kept: HmSits = null # till the next one, or it's gone before it has said goodbye

var g: Game
var s: Story
var k := ""
var want: Array = [] # {w: what, left, all, a, b (done on that side), got}
var bag: Array = [] # not wanted yet
var hand := ""
var missed := 0
var did := 0
var clock := 0.0
var long := 90.0
var soon := 0.0
var bother := 0.0 # till the parrot, the mail or the kid says something
var noise := 0.0
var rung := 0
var busy_dog := 0.0
var paper: Note
var was_hour := 0.0
var fast := false
var odd: HmEvenings = null # what's different tonight. Never till it's gone well (hm_evenings.gd)


static func at(q: String) -> int:
	return Homes.at(q)


static func stars(q: String) -> int:
	return at("sit_" + q)


static func good() -> int:
	return Homes.ORDER.filter(func(q: String) -> bool: return stars(q) >= 2).size()


static func set_out(p: Place) -> void:
	if on: on.away()
	if at("done_sev") > 0 and not p.things.has("hm_keys"): p.put("hm_keys", 58.5, 5.07, 0, {}, {"id": "hm_keys", "name": "A rack of keys", "free": true, "reach": 2.0})


static func rack(st: Story) -> void:
	if at("sits") == 0:
		Homes.put("sits")
		await Homes.say(st, [["Norb", "There's a rack. Six hooks. Six keys. There's a note."], ["Norb", "\"NORBERT. WE'RE ALL OUT A LOT. YOU KNOW YOUR WAY AROUND OUR HOUSES. SO WE THOUGHT YOU MIGHT AS WELL HAVE THE KEYS.\""], ["Norb", "They're ASKING me to go in. With a key. Through the door."], ["Norb", "It's going to take all the skill out of it."]])
	if good() == 6 and at("seventh") == 0:
		await _seventh(st)
		return
	var m := Rack.new({})
	var r := await st.g.play(m)
	if r >= 1.0: await start(st, Homes.ORDER[int(r) - 1])


static func start(st: Story, q: String) -> void:
	var t := HmSits.new()
	t.g = st.g
	t.s = st
	t.k = q
	on = t
	_kept = t
	await t.begin()


# ================================================================ one evening

func by(a: float, b: float) -> float:
	return Settings.by(a, b)


func door() -> String:
	return "hm_d_" + k


func begin() -> void:
	var c: Dictionary = SITS[k]
	var p := g.place
	g.lock()
	Sound.play("key")
	await g.ui.fade(1.0, 0.4)
	was_hour = G.hour
	g.set_hour(19.0, true)
	g.guards.clear()
	p.lock(door(), "I'm minding it.")
	if k == "pet": p.lock("hm_d_pet2", "I'm minding it.")
	for n: String in p.folk.keys():
		if n != "Duchess" and n != "Dewey": p.drop(n)
	if k == "cop": p.person("Regular Steve", 32.0, 7.0, 0)
	if k == "kid":
		p.person("Some Kid", 44.0, 32.4, 0)
		for i in NOOKS.size(): p.put("hm_nook", NOOKS[i][1], NOOKS[i][2], 0, {}, {"id": "hm_n_%d" % i, "name": NOOKS[i][0], "free": true, "reach": 1.1})
	odd = HmEvenings.tonight(self)
	if odd: odd.ready()
	g.norb.position = p.nearest_free(c.in)
	p.enter(g.norb.position)
	paper = Note.new()
	paper.sit = self
	g.ui.add_child(paper)
	g.ui.move_child(paper, 1)
	paper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	paper.mouse_filter = Control.MOUSE_FILTER_IGNORE
	await g.ui.fade(0.0, 0.5)
	g.loose()
	await Homes.say(s, [["Norb", odd.row[2]], ["Norb", odd.row[3]]] if odd else [["Norb", c.note]] + (c.first if at("sat_" + k) == 0 else []))
	long = by(80.0, 95.0)
	soon = 0.5
	bother = 9.0


func _ask(w: Array) -> void:
	var t := by(34.0, 24.0) * (1.25 if k in ["pet", "kid", "led"] else 1.0) * (1.15 if odd else 0.88 if stars(k) == 3 else 1.0)
	var q := {"w": w, "left": t, "all": t, "a": false, "b": false, "from": w[4] if w.size() > 4 else "", "what": w[5] if w.size() > 5 else ""}
	if odd and odd.id == "sides": q.first = ["a", "b"].pick_random()
	if q.from == "?":
		var free := range(NOOKS.size()).filter(func(i: int) -> bool: return not want.any(func(o: Dictionary) -> bool: return o.from == "hm_n_%d" % i))
		q.from = "hm_n_%d" % free.pick_random()
	want.append(q)
	Sound.play("ding", -10.0)


func _next_want() -> void:
	if bag.is_empty():
		bag = (SITS[k].wants as Array).duplicate()
		bag.shuffle()
	for w: Array in bag:
		if want.any(func(q: Dictionary) -> bool: return q.w[1] == w[1]): continue
		bag.erase(w)
		_ask(w)
		return


## Something the house does all by itself. It isn't asked for twice at once.
func _again(which := "again") -> void:
	var w: Array = SITS[k][which]
	if not want.any(func(q: Dictionary) -> bool: return q.w[1] == w[1]): _ask(w)


func every(dt: float) -> void:
	clock += dt
	var out := clock >= long
	g.set_hour(19.0 + minf(clock / long, 1.0) * 4.0)
	if not out:
		soon -= dt
		if soon <= 0.0 and want.size() < 3:
			soon = by(12.0, 9.0) * (1.2 if k in ["pet", "kid"] else 1.0)
			_next_want()
		elif want.is_empty(): soon = minf(soon, 1.5)
	for q: Dictionary in want.duplicate():
		q.left -= dt
		if q.a != q.b: # one side's done, and the other one knows
			q.pair -= dt
			if q.pair <= 0.0:
				q.a = false
				q.b = false
				Sound.play("bonk", -8.0)
				g.bark("Too slow. This side's gone back to how it was. They're competing.")
		if q.left <= 0.0:
			want.erase(q)
			if hand != "" and hand == q.what: hand = ""
			missed += 1
			Sound.play("bad")
			g.ui.toast("That's one I missed", q.w[3], Color("ff8a6a"))
	if odd: odd.each(dt, out)
	match k:
		"cop": _cans(dt)
		"qui": _parrot(dt)
		"led": _dog(dt)
		"jog": _post(dt, out)
		"kid": _warm(dt)
	if out and want.is_empty(): _over()


func _cans(dt: float) -> void:
	bother -= dt
	if bother <= 0.0 and not g.norb.sneaking and (Homes.CANS + (HmEvenings.PEACHES if odd and odd.id == "cans" else [])).any(func(c: Vector3) -> bool: return c.distance_to(g.norb.position) < 0.5):
		bother = 5.0
		Sound.play("clunk")
		Sound.play("bonk")
		g.stage.shake = 0.1
		g.ui.bark(g.place.folk["Regular Steve"], Fresh.of(["IS IT MORNING. I AM READY TO CONFESS.", "WHO GOES THERE. IS IT ME.", "I HEARD A CAN. I HAVE A LOT TO SAY ABOUT CANS."]))
		_again()


func _parrot(dt: float) -> void:
	noise = clampf(noise + (dt * by(0.34, 0.6) if g.norb.speed > 3.2 else -dt * 0.25), 0.0, 1.0)
	var d: Node3D = g.place.things["hm_dewey"].node
	if noise >= 1.0:
		noise = 0.0
		Sound.play("chitter")
		g.ui.bark(d, "RUNNING! HE'S RUNNING! TEN CENTS!", Color("a8e08a"), 2.1)
		_again()
	bother -= dt
	if bother <= 0.0 and not (odd and odd.id == "honest"): # he's promised
		bother = randf_range(6.0, 9.0)
		Sound.play("chitter", -10.0)
		g.ui.bark(d, Fresh.of(LIES), Color("a8e08a"), 2.1)


func _dog(dt: float) -> void:
	if odd and odd.id == "storm": return # she's got other things on her mind
	busy_dog -= dt
	bother -= dt
	_after_him("Duchess", Vector3(11.4, 0, 31.6), dt)
	if odd and odd.id == "two": _after_him("Baron", Vector3(15.0, 0, 27.4), dt)


func _after_him(who: String, rest: Vector3, dt: float) -> void:
	if not g.place.folk.has(who): return
	var d: Person = g.place.folk[who]
	g.place.things["@" + who].reach = 0.0 # she isn't who he's come to see
	var to := g.norb.position if hand != "" and busy_dog <= 0.0 else rest
	var way := g.place.path(d.position, to)
	d.speed = 0.0
	if way.size() > 1 and d.position.distance_to(to) > 0.6:
		var v := way[1] - d.position
		v.y = 0.0
		d.position += v.limit_length((by(1.5, 2.1) if hand != "" and busy_dog <= 0.0 else 1.2) * dt)
		d.speed = 1.6
		d.turn(atan2(v.x, v.z))
		if bother <= 0.0:
			bother = 0.9
			Sound.play("ding", -20.0, 1.9)
	if hand != "" and busy_dog <= 0.0 and d.position.distance_to(g.norb.position) < 0.8:
		if who == "Baron": g.bark("That was the OTHER one. He's got %s. He's very well behaved about it." % hand)
		else:
			var _said: String = Fresh.of(["She's got %s! She's got it, and she's under the COUCH!", "HEY! That's not... give me %s! It's just GOING! Across the ROOM!", "%s's gone out of my hand. It's gone around the corner. It's got a wag."]) % hand
			g.bark(_said.left(1).to_upper() + _said.substr(1))
		hand = ""
		busy_dog = by(9.0, 6.0)
		Sound.play("squeak")


func _post(dt: float, out: bool) -> void:
	bother -= dt
	if bother > 0.0 or out: return
	bother = by(17.0, 13.0)
	rung += 1
	if rung % 2 == 0:
		Sound.play("ring")
		_again("ring")
	else:
		Sound.play("rustle")
		_again()


func _warm(dt: float) -> void:
	var kid: Person = g.place.folk.get("Some Kid")
	if kid == null: return
	var way := g.place.path(kid.position, g.norb.position)
	kid.speed = 0.0
	if way.size() > 2 and kid.position.distance_to(g.norb.position) > 1.5:
		var v := way[1] - kid.position
		v.y = 0.0
		kid.position += v.limit_length(3.4 * dt)
		kid.speed = 3.0
		kid.turn(atan2(v.x, v.z))
	g.place.things["@Some Kid"].at = kid.position
	g.place.things["@Some Kid"].reach = 1.9 if hand != "" else 0.0
	bother -= dt
	if bother > 0.0 or hand != "" or want.is_empty(): return
	bother = 2.0
	var far := INF
	for q: Dictionary in want: far = minf(far, g.place.things[q.from].at.distance_to(g.norb.position))
	if odd and odd.id == "opposite": far = 11.2 - far
	g.ui.bark(kid, "Freezing." if far > 9.0 else "Cold." if far > 6.0 else "Warmer." if far > 4.0 else "WARM." if far > 2.2 else "You're boiling.", Color("8ac8ff") if far > 6.0 else Color("ffd080") if far > 2.2 else Color("ff8a6a"))


# ================================================================ what he does about it

func _side(id: String) -> String:
	return id.substr(5).get_slice("_", 0) if id.begins_with("hm_p_") else id


func _for(id: String) -> Dictionary: # whatever wants this doing to it, the most pressing first
	var out := {}
	for q: Dictionary in want:
		if q.w[0] != _side(id) or q.from != "" and hand != q.what: continue
		if k == "pet" and q["b" if id.ends_with("_b") else "a"]: continue
		if out.is_empty() or q.left < out.left: out = q
	return out


func _in(id: String) -> Dictionary: # whatever's to be fetched from here
	for q: Dictionary in want:
		if q.from == id and hand != q.what: return q
	return {}


func next(id: String) -> bool:
	if k == "qui": return false
	return not _for(id).is_empty() or k == "led" and hand == "" and not _in(id).is_empty()


func word(id: String) -> String:
	if id.begins_with("hm_d_"): return "Give the key back early"
	if not _for(id).is_empty(): return "Hand it over" if id.begins_with("@") else "Do it"
	if id.begins_with("hm_n_"): return "Look: " + g.place.things[id].name.to_lower()
	if k == "led" and not _in(id).is_empty() and hand == "": return "Pick up " + str(_in(id).what)
	if id == "hm_l_treats": return "Throw her a treat"
	return ""


func used(id: String) -> bool:
	if id.begins_with("hm_d_"):
		if await Workshop.choose(s, ["Stay. I said I'd MIND it.", "Go home. (I'd have to start the evening again.)"]) == 1: await leave()
		return true
	var q := _for(id)
	if not q.is_empty():
		if odd and odd.stops(q, id): return true
		if k == "pet":
			q["b" if id.ends_with("_b") else "a"] = true
			if q.a != q.b:
				q.pair = by(15.0, 11.0)
				Sound.play("item", -4.0)
				g.bark(Fresh.of(["That's one. Now the SAME, over there.", "Done. Now his brother's.", "Half done. Quick. Before the other side notices."]))
				return true
		want.erase(q)
		did += 1
		if q.from != "": hand = ""
		Sound.play("good", -4.0)
		if id == "hm_j_phone" and odd and odd.id == "signs": await odd.turns()
		elif id == "hm_j_phone": await _rings()
		elif id == "hm_j_mail" and odd and odd.id == "sort": await odd.sorts()
		else: g.bark(q.w[2])
		return true
	var f := _in(id)
	if not f.is_empty():
		if hand != "":
			g.bark("I've got %s. I've only got ONE good hand." % hand)
			return true
		hand = f.what
		Sound.play("item")
		g.bark("Got %s. %s" % [hand, "Now, before she hears." if k == "led" else Fresh.of(["It was right there.", "He's good.", "Not there. He's laughing somewhere.", "I've been beaten by a person with a bedtime.", "That's where I'd have put it."])])
		return true
	if id == "hm_l_treats":
		busy_dog = by(14.0, 10.0)
		Sound.play("ding")
		g.bark("Here! Duchess! Fetch! ...It's gone. It didn't hit the floor.")
		return true
	if id.begins_with("hm_n_"):
		Sound.play("rustle", -8.0)
		g.bark(Fresh.of(["Nothing. A coin. A raisin. I'm putting the raisin back.", "Nope. There's a sock. It's not on the list.", "Nothing but crumbs. Good ones."]))
		return true
	if id == "hm_dewey" and odd and odd.id == "honest" and not want.is_empty():
		odd.tells()
		return true
	g.bark(Fresh.of(["That's fine as it is.", "It's not on the note. I'm sticking to the note.", "Nobody's asked me to do that."]))
	return true


## He only ever turns left.
func _rings() -> void:
	Sound.play("beep")
	await Homes.say(s, [["Jogging Man", WHICH[Workshop._next("which", WHICH.size())]], ["Jogging Man", "\"Which way's home?\""]])
	var i := await Workshop.choose(s, ["\"Turn right, Miles.\"", "\"Turn LEFT, Miles.\"", "\"Go straight, Miles.\""])
	if i == 1: g.bark("He only DOES left. If you say right, he's got to go left three times.")
	else:
		clock = maxf(0.0, clock - 6.0)
		g.bark("I shouldn't have said that. He doesn't DO that. He's going to go around the whole county.")


# ================================================================ and then they're back

func away() -> void: # puts it all back how it was
	on = null
	if is_instance_valid(paper): paper.queue_free()
	if odd: odd.done()
	g.set_hour(was_hour, true)


func leave() -> void:
	g.lock()
	await g.ui.fade(1.0, 0.4)
	away()
	await g.go("hm_court", "sev", 0.0)
	await g.ui.fade(0.0, 0.4)
	g.loose()


func _over() -> void:
	var c: Dictionary = SITS[k]
	var home := k
	var n := 3 if missed == 0 else 2 if missed <= 2 else 1
	var was := stars(k)
	var first := at("sat_" + k) == 0
	g.lock()
	Sound.play("door")
	paper.queue_free()
	var p := g.place
	var by_door: Vector3 = p.nearest_free(c.in)
	if p.folk.has(c.back): p.drop(c.back)
	var who := p.person(c.back, by_door.x, by_door.z, 0)
	if by_door.distance_to(g.norb.position) < 0.8: g.norb.position = p.nearest_free(by_door + Vector3(0, 0, -1.4))
	who.turn(atan2(g.norb.position.x - by_door.x, g.norb.position.z - by_door.z), true)
	g.loose()
	await Homes.say(s, odd.row[4] if odd and not HmEvenings.been(k, odd.id) else c.end if first else c.more[(at("sat_" + k) - 1) % c.more.size()])
	Homes.put("sat_" + k, at("sat_" + k) + 1)
	Homes.put("sit_" + k, maxi(was, n))
	Homes.put("last_sit", Homes.ORDER.find(k))
	Homes.put("paid_" + k)
	G.points += 4 if first else 1
	if first: G.cred += 1
	Sound.play("win")
	g.ui.toast("No. %d. %s" % [Homes.HOMES[home].n, "★".repeat(n) + "☆".repeat(3 - n)], STARS[n], UI.GREEN)
	Purse.earn(g, n * WAGE, "There was an envelope under the mat, with his name on it. Most of his name.")
	if odd: await odd.stamp(n)
	elif was < 2 and n >= 2: g.ui.toast("They'll be out again", "It won't be the same evening. It never IS, around here.", UI.AMBER)
	await leave()
	if good() == 6 and at("seventh") == 0: g.ui.toast("There's another hook on the rack", "It's got a key on it. I KNOW that key.", UI.AMBER)
	G.save()


## The other end of it.
static func _seventh(st: Story) -> void:
	Homes.put("seventh")
	await Homes.say(st, [["Norb", "There's a seventh hook. There's a label. \"NORBERT'S.\""], ["Norb", "That's my key. That's the key to MY door. Who's got my key?"], ["Norb", "There's a list with it. There's a list for minding my house."],
		["Norb", "\"THE FISH IN THE JAR IS A PICKLE. DON'T FEED IT.\" \"DON'T TOUCH THE BOARD. IF THE YARN FALLS OFF, PUT IT BACK WHERE IT WAS. IT MATTERS.\""],
		["Norb", "\"LEAVE THE LIGHT ON. HE LIKES TO SEE IT FROM THE END OF THE STREET.\""], ["Norb", "..."], ["Norb", "I've been all over this town. I've been a lot further. And every single time I came back, that light was on."], ["Norb", "I thought I'd just been leaving it on."],
		["Norb", "They've got a schedule for it. It's six names. It's been used. The corners have gone soft."], ["Norb", "I'm putting it back on its hook. That's the right place for it."]])
	G.cred += 3
	G.nerve = 1.0
	Sound.play("win")
	st.g.ui.toast("Seven keys", "Seven houses, and every one of them's got somebody.", UI.AMBER)
	G.save()


# ================================================================ on paper

class Note extends Control:
	## The list they left, up in the corner, with how long each thing will wait.
	var sit: HmSits
	var t := 0.0

	func _init() -> void:
		add_to_group("corner") # what's up with him goes under it

	func low() -> float:
		if sit == null or not visible: return 0.0
		var y := 64.0 + tall() + 14.0
		return 56.0 + (y - 56.0) * 1.2 if Settings.large else y

	func tall() -> float: return 58.0 + maxi(1, sit.want.size()) * 62.0 + (34.0 if sit.odd and sit.odd.heard != "" else 0.0)

	func _process(dt: float) -> void:
		t += dt
		visible = Game.me.busy == 0
		queue_redraw()

	func _draw() -> void:
		if sit == null: return
		UI.closer(self, Vector2(size.x - 18, 56), 1.2)
		var l: Array = sit.want
		var w := 356.0
		var r := Rect2(size.x - w - 18.0, 64.0, w, tall())
		draw_rect(r.grow(4), Color(0, 0, 0, 0.4))
		draw_rect(r, Color("f4eed8"))
		draw_rect(Rect2(r.position + Vector2(w / 2 - 34, -8), Vector2(68, 16)), Color(0.85, 0.8, 0.55, 0.85))
		draw_string(Kit.plain(Kit.hand), r.position + Vector2(16, 32), "No. %d: %s" % [Homes.HOMES[sit.k].n, "nearly done" if sit.clock >= sit.long else "please"], HORIZONTAL_ALIGNMENT_LEFT, 200, 24, Color("8a2a2a"))
		if sit.hand != "": draw_string(Kit.plain(Kit.hand), r.position + Vector2(140, 32), "(I've got %s)" % sit.hand, HORIZONTAL_ALIGNMENT_RIGHT, w - 154, 18, Color("2a6a3a"))
		if l.is_empty(): draw_string(Kit.plain(Kit.hand), r.position + Vector2(16, 76), "All done. For now.", HORIZONTAL_ALIGNMENT_LEFT, w - 30, 21, Color("7a7a7a"))
		if sit.odd and sit.odd.heard != "": draw_string(Kit.plain(Kit.hand), Vector2(r.position.x + 16, r.end.y - 14), "Dewey: " + sit.odd.heard, HORIZONTAL_ALIGNMENT_LEFT, w - 30, 18, Color("2a7a3a"))
		for i in l.size():
			var q: Dictionary = l[i]
			var y := r.position.y + 72.0 + i * 62.0
			var f := clampf(q.left / q.all, 0.0, 1.0)
			var c := Color("3a8a4a") if f > 0.5 else Color("d8942a") if f > 0.25 else Color("c83a2a")
			var words: String = sit.odd.written(q) if sit.odd else q.w[1]
			if q.a != q.b: words = "(half done) " + words
			var px := 21
			while px > 14 and Kit.plain(Kit.hand).get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > w - 32: px -= 1
			draw_string(Kit.plain(Kit.hand), Vector2(r.position.x + 16 + (sin(t * 40.0) * 1.5 if f < 0.25 else 0.0), y), words, HORIZONTAL_ALIGNMENT_LEFT, w - 30, px, Color("2a3a6a"))
			draw_rect(Rect2(r.position.x + 16, y + 12, w - 32, 8), Color(0, 0, 0, 0.12))
			draw_rect(Rect2(r.position.x + 16, y + 12, (w - 32) * f, 8), c)


class Rack extends Workshop.Paper:
	## Six keys, and whose they are.
	var n := 0

	func begin() -> void:
		n = clampi(HmSits.at("last_sit"), 0, 5)
		for i in 6: # the first one he hasn't minded yet
			if HmSits.stars(Homes.ORDER[i]) == 0:
				n = i
				break

	func auto() -> void:
		end(0.0)

	func _spot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(60 + i % 3 * 262, 66 + i / 3 * 216), Vector2(236, 200))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_right"): n = (n + 1) % 6
		elif e.is_action_pressed("g_left"): n = (n + 5) % 6
		elif e.is_action_pressed("g_down") or e.is_action_pressed("g_up"): n = (n + 3) % 6
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseMotion:
			for i in 6:
				if _spot(i).has_point(mouse_at(e)): n = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and not _spot(n).has_point(mouse_at(e)): return
			Sound.play("key")
			end(n + 1.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var r := Rect2(area.position + Vector2(30, -10), Vector2(820, 560))
		draw_rect(r.grow(6), Color(0, 0, 0, 0.45))
		Solid.table(self, r, Color("96704a"), 17, Color("6a4a30"), 12.0)
		middle(Vector2(r.get_center().x, r.position.y + 48), "WHO'S OUT TONIGHT", 32, Color("ffe8b0"), Kit.bold)
		for i in 6:
			var k: String = Homes.ORDER[i]
			var h: Dictionary = Homes.HOMES[k]
			var q := _spot(i)
			var tag := Color("f4eed8") if i == n else Color("d8ccb0")
			var c := q.position + Vector2(118, 14)
			Solid.stand(self, "key", c + Vector2(3, 68), 1.0, _key, {"size": Vector2(130, 90), "yaw": -8.0, "pitch": 6.0})
			var b := Rect2(q.position + Vector2(8, 72), Vector2(220, 122))
			draw_rect(b, tag)
			if i == n: draw_rect(b.grow(3), UI.AMBER, false, 3.0)
			hand(b.position + Vector2(12, 26), "%d. %s" % [h.n, "Some Kid" if k == "kid" else h.who if k != "jog" else "Miles"], 20, Color("8a2a2a"), 204, 34)
			hand(b.position + Vector2(12, 54), HmSits.SITS[k].how, 18, INK, 204, 62)
			var st := HmSits.stars(k)
			if st >= 2: # the odd evenings that have gone well
				for d in 2:
					var o := b.position + Vector2(24 + d * 28, 106)
					var ok := HmEvenings.been(k, HmEvenings.ODD[k][d][0])
					draw_circle(o, 10.0, Color("7a3a8a") if ok else Color(0, 0, 0, 0.13))
					if ok: draw_circle(o + Vector2(4, -3), 8.0, tag)
			for d in 3: draw_colored_polygon(_star(b.position + Vector2(170 + d * 18, 110), 8.0), Color("d8942a") if d < st else Color(0, 0, 0, 0.15))
		middle(Vector2(r.get_center().x, r.end.y + 34), "%s: take the key     %s: leave them" % [Controls.key("use"), Controls.key("back")], 21, UI.DIM)

	func _key(k: Solid) -> void:
		var c := Vector2(0, -68)
		k.deep = 8.0
		k.draw_arc(c + Vector2(0, 20), 13.0, 0, TAU, 20, Color("c8ccd4"), 5.0)
		k.draw_line(c + Vector2(0, 33), c + Vector2(0, 62), Color("c8ccd4"), 6.0)
		for d in 2: k.draw_line(c + Vector2(0, 50 + d * 9), c + Vector2(12, 50 + d * 9), Color("c8ccd4"), 5.0)
		k.draw_circle(c, 7.5, Color("d8a840"))

	func _star(c: Vector2, s: float) -> PackedVector2Array:
		var l := PackedVector2Array()
		for i in 10: l.append(c + Vector2.from_angle(-PI / 2 + i * PI / 5) * (s if i % 2 == 0 else s * 0.45))
		return l


# ================================================================ the robot's evening

## Does the next thing there is to do, the way somebody would who's read the note.
func mime() -> void:
	if want.is_empty(): return
	var q: Dictionary = want[0]
	if q.from != "" and hand != q.what:
		hand = ""
		await used(q.from)
		if k != "led": return # she'd have it by then
	if k == "pet":
		var l := ["b", "a"] if q.get("first", "a") == "b" else ["a", "b"]
		for e: String in l + [l[1]]: # somebody might have been standing in front of it
			if not q[e]: await used("hm_p_%s_%s" % [q.w[0], e])
	else: await used(q.w[0])
