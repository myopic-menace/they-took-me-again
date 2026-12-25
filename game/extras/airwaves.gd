class_name Airwaves
extends RefCounted
## The stations on Norb's dial (onair.gd) don't say the same thing forever. There are four nights of them: what's in OnAir.STATIONS is the
## first, and the other three are here. Every station's got its own bit of one story, and none of them knows about the others.
## Extras.box("airwaves"): "night" 0 to 3, "at" {station: the line he's up to}, "out" {station: 1, heard to the end tonight}, "next" when
## there can be another night, "over" 1 once he has heard the last one, "gus" 1 when Gus has had his say.

const ENOUGH := 7 # stations heard to the end, and it's a night
const LAST := ["swap", "golf"] # and on the last night, these two have to be among them: it's how it ends
const GAP := 240.0

const FACTS := ["Radio goes further at NIGHT. It bounces off the sky. So the sky's in on it.", "Some of the hiss between the stations is left over from the start of the UNIVERSE. So don't turn it off. It's in the middle of something.",
	["@Gus", "A cow can tell north from south, Gus. All she needs is a CAR."]]

const MEDALS := {"airwaves": ["It's All Connected", "Four nights, and I heard it ALL. I've been saying it for YEARS.", "Hear most of the radio stations out, four nights running."]}

const NIGHTS := [
	{
		"lou": [["Lonesome Lou", "That was forty minutes of accordion. We had a request. It was to stop. So here's a slow one."], ["Lonesome Lou", "Traffic. There's a station wagon going north on Gravy Boulevard at nine miles an hour. It's being driven by a cow."], ["Lonesome Lou", "Lost and found. Gus has lost a cow. A fella called Dennis has lost a station wagon. ...Folks, I'm only one man."]],
		"truck": [["Tiny", "Cheryl. The cow's changing lanes."], ["Big Cheryl", "Did she signal?"], ["Tiny", "For about a mile."], ["Big Cheryl", "That's more than you do, Tiny."], ["Tiny", "There's something on the back seat. Long neck. It's looking right at me."], ["Big Cheryl", "...Is it buckled up?"], ["Tiny", "It's the only one of 'em that is."]],
		"police": [["Sheriff Buckley", "Dispatch, I've pulled over a station wagon."], ["Dispatch", "What's the driver look like, Sheriff?"], ["Sheriff Buckley", "Big. Brown eyes. Not saying much."], ["Dispatch", "Did you ask for a license?"], ["Sheriff Buckley", "She ate it."], ["Dispatch", "She ate her license?"], ["Sheriff Buckley", "She ate MINE, Bernice. I had to let her go."]],
		"ida": [["The Numbers", "Nine. Nine. Two. Butter. Eggs."], ["The Numbers", "Cow. I repeat. Cow."], ["The Numbers", "That isn't an item, Dot. I'm looking out the window."]],
		"lance": [["Announcer", "Previously, on Dr. Lance, Space Surgeon! He's found a leg! It isn't his!"], ["The Nurse", "Doctor! We know who it belongs to!"], ["Dr. Lance", "Don't tell me. I want to diagnose it."], ["Dr. Lance", "It's a left. So we're looking for somebody who goes in circles."], ["Announcer", "Tune in tomorrow! He's going to try it on!"]],
		"preach": [["The Preacher", "And LO, the collection plate hath come BACK."], ["The Preacher", "And there was a hoofprint in the crust. And I said, who among us has done this?"], ["The Preacher", "And nobody spoke. But somebody went 'moo'."]],
		"swap": [["The Swap Man", "You're on Swap Shop. What have you got?"], ["Dennis", "I want my station wagon back."], ["The Swap Man", "And what are you offering?"], ["Dennis", "Nothing! It's MINE! I only went in to ask what a number five was. I left it running!"], ["The Swap Man", "So who's got it now, Dennis?"], ["Dennis", "...I'd rather not say on the radio."]],
		"baby": [["A tired dad", "Hush little baby, don't you cry. Papa's just going to make a call."], ["A tired dad", "Hi. Is this Swap Shop? I've got a boat. I've never even taken it out. I want some sleep."], ["A tired dad", "No, sir. That's what I want FOR it."]],
		"drive": [["Drive-through", "Welcome to Burger Canoe, can I take your order?"], ["A customer", "Moo."], ["Drive-through", "...Do you want fries with that?"], ["A customer", "Moo."], ["Drive-through", "And a number five for the goose. Pull on up, ma'am."]],
		"golf": [["Golf whisperer", "Hour nine of hole one. He has finished the sandwich."], ["Golf whisperer", "He's asked his caddy for the mustard. The caddy has shaken his head."], ["Golf whisperer", "They've been together twenty years. You could hear a pin drop. ...That was the pin."]],
		"calm": [["A calm lady", "You are calm. You are a lake."], ["A calm lady", "The man in the lake has asked to use my phone. His name's Dennis."], ["A calm lady", "Dennis saw his headlights go by on the other side. So he took the short way."], ["A calm lady", "You are calm. Dennis is not calm."]],
		"time": [["The Time Lady", "At the tone, the time will be ten past. I'm not telling you ten past what."], ["The Time Lady", "At the tone, it'll be one cow later than it was. I looked up. I lost count."]],
		"bureau": [["Agent Beige", "This is still not a broadcast."], ["Agent Taupe", "There's a cow in the parking lot."], ["Agent Beige", "There is no cow."], ["Agent Taupe", "She parked very well."], ["Agent Beige", "...Is she one of ours?"], ["Agent Taupe", "She's brown."], ["Agent Beige", "...Get her a lanyard."]],
		"zib": [["The Radio", "HUMAN FACTS. FACT FIVE. ON EARTH, THE COWS CAN DRIVE. WE HAD THAT DOWN AS A MYTH."], ["The Radio", "FACT SIX. A 'BLINKER' IS HOW A HUMAN TELLS YOU IT IS THINKING ABOUT IT."], ["The Radio", "MOTHER SAYS I MAY STAY UP TO SEE WHERE SHE GOES."]],
		"teens": [["June", "Earl. There's a car next to us."], ["Earl", "Is it the one with the breathing?"], ["June", "It's bigger breathing."], ["Earl", "...You hang up."], ["June", "I'm not hanging up NOW, Earl."]],
		"moon": [["Kevin", "You're still number one in the line, sir. There's somebody behind you now."], ["Kevin", "She's calling from a car. She doesn't say a lot."], ["Kevin", "Would you mind if she went ahead of you? She's only got the one question."]],
	},
	{
		"lou": [["Lonesome Lou", "That was four minutes of accordion. I'd do you the other thirty six, but I keep getting up to look out the window."], ["Lonesome Lou", "Traffic. Everybody's behind the cow. Nobody's honked. It's the best manners I've ever seen on that road."], ["Lonesome Lou", "Gus called in. He's not worried. He says she'll come home when she's seen the golf course."]],
		"truck": [["Big Cheryl", "How many have you got behind you now, Tiny?"], ["Tiny", "Forty cars, two buses and a wedding."], ["Big Cheryl", "Where's everybody going?"], ["Tiny", "Nobody knows. We're all just following the one in front."], ["Big Cheryl", "And who's the one in front following?"], ["Tiny", "...She's got a map out, Cheryl."]],
		"police": [["Sheriff Buckley", "Dispatch, I'm in a parade."], ["Dispatch", "What parade?"], ["Sheriff Buckley", "I put my lights on to stop it. And a band joined in."], ["Dispatch", "Do you need backup?"], ["Sheriff Buckley", "We could use a trombone."]],
		"ida": [["The Numbers", "Forty cars. Two buses. One bride."], ["The Numbers", "Cancel the eggs, Dot. I can't get across the road."], ["The Numbers", "...Oh, she's waving. The bride. She's having a lovely time."]],
		"lance": [["The Nurse", "Doctor! The patient's stuck in traffic! There's some kind of a parade!"], ["Dr. Lance", "Then I'll operate on whoever's here."], ["Dr. Lance", "...Nurse. Why is it only you and me?"], ["Announcer", "Will the Nurse be all right? Tune in tomorrow! She's asked for the day off!"]],
		"preach": [["The Preacher", "And the cow went FORTH. And the cars went after her. And no man asked WHERE."], ["The Preacher", "That isn't scripture, folks. I'm just looking out the door."], ["The Preacher", "Let us all go and stand on the steps."]],
		"swap": [["The Swap Man", "So you've got a boat, and you want some sleep. Hold on. I've got Dennis on line two. He's in a lake."], ["A tired dad", "...Has Dennis got any sleep?"], ["Dennis", "I've got my evenings free till I find that car."], ["A tired dad", "Can you hold a baby?"], ["The Swap Man", "Gentlemen, that's a SWAP."]],
		"baby": [["A tired dad", "Hush little baby, the boat's all gone. Dennis is coming at half past one."], ["A tired dad", "He's a little damp. He seems very nice. He's lost his car."], ["A tired dad", "Karen. KAREN. It's stopped crying. ...No, it's me. I've stopped."]],
		"drive": [["Drive-through", "Welcome to Burger Canoe. How many of you ARE there?"], ["A hungry man", "We're with the cow."], ["Drive-through", "Okay. What'll it be?"], ["A hungry man", "What did she have?"], ["Drive-through", "...That's sixty two number fours."]],
		"golf": [["Golf whisperer", "And there's a pair of headlights on the fairway. I'd whisper, but I'm already whispering."], ["Golf whisperer", "It's a station wagon. It's stopping at the first green. It has put its blinker on."], ["Golf whisperer", "He's looking at the cow. The cow's looking at the ball. The goose is looking at me."]],
		"calm": [["A calm lady", "You are calm. You are a lake. You've got a boat on you now."], ["A calm lady", "Dennis is in the boat. Dennis hasn't rowed before. He's going around, and around."], ["A calm lady", "Breathe in. Breathe out. LEFT, Dennis. Your other left."]],
		"time": [["The Time Lady", "At the tone, the time will be stuck behind a cow, like everybody else."], ["The Time Lady", "At the tone, it'll be too late to call your sister. Call her anyway. She's up. She's watching the parade."]],
		"bureau": [["Agent Beige", "The cow isn't happening."], ["Agent Taupe", "She's wearing the lanyard."], ["Agent Beige", "Did she swipe in?"], ["Agent Taupe", "She's got better clearance than I have."], ["Agent Beige", "Don't look at her. What did she want?"], ["Agent Taupe", "I think she only came in to turn around."]],
		"zib": [["The Radio", "FACT SEVEN. WHEN HUMANS FIND SOMETHING BEAUTIFUL, THEY GO VERY SLOWLY BEHIND IT. IT IS CALLED 'TRAFFIC'."], ["The Radio", "FACT EIGHT. I HAVE BEEN SENT TO BED. I HAVE TAKEN THE RADIO."]],
		"teens": [["Earl", "June? There's a whole lot of cars up here now."], ["June", "Is somebody playing a trombone?"], ["Earl", "They're playing our song."], ["June", "We haven't got a song, Earl."], ["Earl", "...I think that's it."]],
		"moon": [["Kevin", "Thank you for holding. The lady behind you had a question. It was, 'Is there any grass?'"], ["Kevin", "I had to say no. She took it very well."], ["Kevin", "I've put her through to golf."]],
	},
	{
		"lou": [["Lonesome Lou", "Forty minutes of accordion, and nobody asked me to stop. I think you're all asleep."], ["Lonesome Lou", "Traffic. There's one station wagon out. There's a man at the wheel, and a cow showing him the way."], ["Lonesome Lou", "Lost and found. ...It's empty, folks. That's the first time since I took this job."]],
		"truck": [["Big Cheryl", "What's behind you, Tiny?"], ["Tiny", "Just road."], ["Big Cheryl", "You miss her?"], ["Tiny", "She let me merge, Cheryl. Twenty six years, I've been trying to merge."], ["Big Cheryl", "...Come on over, hon. I'm making a third breakfast."]],
		"police": [["Sheriff Buckley", "Dispatch, it's all quiet."], ["Dispatch", "Did you arrest anybody?"], ["Sheriff Buckley", "I gave the goose a ride home."], ["Dispatch", "Front seat or back seat?"], ["Sheriff Buckley", "He asked for the front, Bernice. I'm not made of stone."]],
		"ida": [["The Numbers", "Eggs. Milk. Butter. You can get across the road again."], ["The Numbers", "Oats. The large bag."], ["The Numbers", "They aren't for me. Don't ask, Dot."]],
		"lance": [["Dr. Lance", "Nurse! I remember everything! It's MY leg!"], ["The Nurse", "Then whose are you standing on?"], ["Dr. Lance", "..."], ["Dr. Lance", "Tune in tomorrow!"], ["Announcer", "That's MY line."]],
		"preach": [["The Preacher", "The collection plate has gone AGAIN."], ["The Preacher", "And in its place there was a bag of oats. And a note. 'I O U ONE PLATE.'"], ["The Preacher", "And I looked upon it, and I said: that's more than we usually get."]],
		"swap": [["The Swap Man", "Dennis! Did you get your car back?"], ["Dennis", "I did. There's a cow in it. She won't get out till I've driven her home."], ["The Swap Man", "And what would you like for her?"], ["Dennis", "I'm not swapping her. I just called to say hi."]],
		"baby": [["A tired dad", "..."], ["A tired dad", "He's asleep. Dennis did a voice. ...I'm asleep. I'm saying this asleep."], ["A tired dad", "Whoever that is, breathing on here. You can stay. Karen says hi."]],
		"drive": [["Drive-through", "Welcome to Burger Canoe. ...Dennis. You came back."], ["Dennis", "I never found out. What IS the number five?"], ["Drive-through", "Sorry."], ["Dennis", "..."], ["Dennis", "That's all right."]],
		"golf": [["Golf whisperer", "The cow has put her nose to the ball."], ["Golf whisperer", "It's rolling. It's taking its time. There's a goose holding the flag."], ["Golf whisperer", "It's IN. ...I'm so sorry. I've woken everybody up."], ["Golf whisperer", "He's shaking her hoof. He had half a sandwich in his bag the whole time. He's given it to her."]],
		"calm": [["A calm lady", "You are calm. You are a lake. There's nobody in you."], ["A calm lady", "...It's a little quiet, isn't it?"], ["A calm lady", "There's a boat here, if anybody wants it. You are calm. You are bringing your own sandwich."]],
		"time": [["The Time Lady", "At the tone, the time will be exactly right. I went outside and asked somebody."], ["The Time Lady", "At the tone, it'll be now. Make the most of it, hon. It's only on once."]],
		"bureau": [["Agent Beige", "There was no cow."], ["Agent Taupe", "No."], ["Agent Beige", "She's left her lanyard."], ["Agent Taupe", "Should I shred it?"], ["Agent Beige", "...Put it on the hook. She may not come back."]],
		"zib": [["The Radio", "FACT NINE. SOMETIMES ALL THE HUMANS GO THE SAME WAY, AND IT IS NOT EVEN AN EMERGENCY."], ["The Radio", "WE ARE GOING TO TRY IT HERE. WE DO NOT HAVE A COW. MY COUSIN HAS OFFERED."]],
		"teens": [["June", "They've all gone home."], ["Earl", "Just us, then."], ["June", "And the breathing."], ["Earl", "Night, breathing."], ["June", "...You hang up, Earl."]],
		"moon": [["Kevin", "Good news, sir. You're number one again."], ["Kevin", "She left us a review. Four stars. 'No grass. Nice man.'"], ["Kevin", "...I've had it framed."]],
	},
]


static func box() -> Dictionary:
	var b := Extras.box("airwaves")
	for k: String in ["at", "out"]:
		if not b.has(k): b[k] = {}
	return b


static func night() -> int:
	return clampi(int(box().get("night", 0)), 0, NIGHTS.size())


static func over() -> bool:
	return int(box().get("over", 0)) > 0


## What a station's got to say tonight.
static func lines(q: Array) -> Array:
	return q[4] if night() == 0 else NIGHTS[night() - 1].get(q[0], q[4])


## The last line of it he heard, or -1.
static func upto(q: Array) -> int:
	return (int(G.looked.get("st_" + q[0], 0)) if night() == 0 else int(box().at.get(q[0], 0))) - 1


static func heard(q: Array, line: int) -> void:
	if night() == 0 or not G.looked.has("st_" + q[0]): G.looked["st_" + q[0]] = line + 1
	if night() > 0: box().at[q[0]] = line + 1
	if line >= lines(q).size() - 1: box().out[q[0]] = 1


static func out(q: Array) -> bool:
	return box().out.has(q[0])


## The one he still has to hear before the last night's over, or "".
static func missing() -> String:
	if night() < NIGHTS.size() or over() or box().out.size() < ENOUGH: return ""
	for q: Array in OnAir.STATIONS:
		if q[0] in LAST and not out(q) and G.chapter >= int(q[3]): return q[2]
	return ""


static func enough() -> bool:
	return box().out.size() >= ENOUGH and missing() == ""


## What it says at the top of the logbook.
static func tally() -> String:
	if missing() != "": return "one more to hear"
	return "tonight: %d of %d" % [mini(box().out.size(), ENOUGH), ENOUGH]


static func medal(id: String) -> bool:
	return id == "airwaves" and over()


static func left() -> Array:
	return [["Nights on the radio", 4 if over() else night(), 4, "Hear seven stations out to the end. Then give it a while, and tune in again.", "There's a radio in the basement."]]


## He's sat down to listen. It's another night, if he heard enough of the last one and it's been a while.
static func tune(g: Game) -> void:
	var b := box()
	if not enough() or G.seconds < float(b.get("next", 0.0)): return
	b["night"] = (night() + 1) % (NIGHTS.size() + 1)
	b["at"] = {}
	b["out"] = {}
	b.erase("told")
	if over(): return # it's all repeats, from here
	await g.say("Norb", ["", "They were all up late, last time. I don't think they were DONE.", "Everybody on this dial's got the same COW. And not ONE of them knows about the others.", "I've got a map, a pencil and a sandwich. This ends TONIGHT."][night()])
	g.hush()


## And he's switched it off.
static func off(g: Game) -> void:
	var b := box()
	if b.out.size() < ENOUGH:
		if b.out.size() > 1 and not over(): g.ui.toast("Tonight on the dial", "%d heard out to the end. %d would be the whole picture, nearly." % [b.out.size(), ENOUGH], UI.AMBER)
		return
	if missing() != "":
		g.ui.toast("Tonight on the dial", "I can't go to bed NOW. I haven't heard what happened on \"%s\"." % missing(), UI.AMBER)
		return
	if b.has("told"): return
	b["told"] = 1
	b["next"] = G.seconds + GAP
	if night() < NIGHTS.size() or over():
		if not over(): g.ui.toast("Tonight on the dial", "That's most of it. I'll try them again in a while. That COW's still out there.", UI.AMBER)
		return
	b["over"] = 1
	for l: Array in [["Norb", "A whole dial full of stations. One COW."], ["Norb", "They all had a little piece of it. And nobody had the WHOLE thing. Nobody but me."], ["Norb", "I've been saying it for twenty years. It's all CONNECTED."],
			["Mom", "Did she get home all right, hon?"], ["Norb", "..."], ["Norb", "You were LISTENING?"], ["Mom", "I had it on in the kitchen. I made a pie."]]:
		await g.say(l[0], l[1])
	g.hush()
	G.cred += 3
	Sound.play("win")
	g.ui.toast("It's all connected", "There's a rerun on, if I ever want to go through it AGAIN.", UI.AMBER)


static func hello(s: Story, who: String) -> bool:
	if who != "Gus" or not over() or box().has("gus") or G.hero != "Norb" or G.special != "": return false
	box()["gus"] = 1
	await s._case_talk([["Gus", "Thirty one's back."], ["Norb", "I KNOW. I heard the whole THING. How IS she?"], ["Gus", "Signals."], ["Norb", "When she's turning?"], ["Gus", "When she's thinkin' about it."]])
	G.save()
	return true


static func robot(g: Game) -> void:
	var known := OnAir.STATIONS.map(func(q: Array) -> String: return q[0])
	for n: Dictionary in NIGHTS:
		for k: String in n:
			if k not in known: push_error("ROBOT FAILED: there's no station called " + k)
			for l: Array in n[k]:
				if l[1].length() > 135: push_error("ROBOT FAILED: too long for the dial: " + l[1])
	Extras.box("airwaves").clear()
	for n in NIGHTS.size() + 1:
		G.seconds += GAP + 1.0
		await tune(g)
		if night() != n: push_error("ROBOT FAILED: it's night %d, and it should be %d" % [night(), n])
		await g.play(OnAir.Dial.new({"test": true}))
		G.extra = JSON.parse_string(JSON.stringify(G.extra))
		await off(g)
		await tune(g)
		if night() != n: push_error("ROBOT FAILED: the next night came too soon")
	if not over() or not Medals.earned("airwaves"): push_error("ROBOT FAILED: four nights, and it isn't over")
	await g.go("farm", "arrive")
	if not await hello(g.story, "Gus"): push_error("ROBOT FAILED: Gus has nothing to say about it")
	G.seconds += GAP + 1.0
	await tune(g)
	if night() != 0: push_error("ROBOT FAILED: no reruns")
	print("AIRWAVES ok")
