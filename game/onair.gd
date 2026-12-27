class_name OnAir
## The radio rig when the story isn't using it: a dial full of stations, and Norb's own show, The Basement Hour.

## [id, where on the dial, name, from which chapter, what they say, one after the other]
const STATIONS := [
	["lou", 5.0, "WPUD, the voice of Pudding Falls", 1, [["Lonesome Lou, radio", "WPUD, the voice of Pudding Falls. That was forty minutes of accordion. Here's forty more."], ["Lonesome Lou, radio", "Weather. There's some."], ["Lonesome Lou, radio", "Traffic. It's Gus. ...He's moved."], ["Lonesome Lou, radio", "Lost and found. Somebody's found a glove. Somebody else has lost a goose. Draw your own conclusions."], ["Lonesome Lou, radio", "Oh, and Gus is short one cow. If she passes you, she'll have her blinker on."]]],
	["truck", 11.0, "Truckers", 1, [["Big Cheryl", "Breaker breaker, this is Big Cheryl. I've eaten a second, larger breakfast."], ["Tiny", "Copy that, Cheryl. This is Tiny. I'm stuck behind a cow."], ["Big Cheryl", "Whose cow?"], ["Tiny", "Its own cow, Cheryl. It's driving."], ["Big Cheryl", "...Is it speeding?"], ["Tiny", "It's being very considerate."]]],
	["police", 17.0, "The sheriff's band", 1, [["Sheriff Buckley, radio", "Dispatch, I've got a suspicious individual on Maple. Hat. Shorts. Muttering."], ["Dispatch", "That's Norbert, Sheriff."], ["Sheriff Buckley, radio", "...He's STILL suspicious."], ["Dispatch", "Sheriff, we've had a report of lights in the sky."], ["Sheriff Buckley, radio", "Close the curtains, Bernice."], ["Dispatch", "It's from YOU, Sheriff."]]],
	["ida", 23.0, "The numbers", 1, [["The Numbers", "Seven. Nine. Four. Eggs. Milk. Four."], ["The Numbers", "Prunes. I repeat. Prunes."], ["The Numbers", "Six. Two. Not the cheap ones, Dot."]]],
	["lance", 29.0, "Dr. Lance, Space Surgeon", 1, [["Announcer", "Tonight, on Dr. Lance, Space Surgeon!"], ["The Nurse", "Doctor! The patient has no heart!"], ["Dr. Lance", "Then he'll have to use mine. ...Again."], ["The Nurse", "But Doctor, that's how you lost your memory!"], ["Dr. Lance", "Who are you? Who am I? Whose LEG is this?"], ["Announcer", "Will Dr. Lance find the leg's owner? Tune in tomorrow. He won't remember to."]]],
	["preach", 35.0, "The Church of the Holy Casserole", 1, [["The Preacher", "And LO, the casserole was WITHOUT PEAS."], ["The Preacher", "And the people said: FINALLY."], ["The Preacher", "And there were crumbs upon the top, and they were crunchy. Can I get a \"crunch\"?"], ["The Preacher", "Today's collection is for a new collection plate. Somebody took the old one. To put CASSEROLE on."]]],
	["swap", 41.0, "Swap Shop", 1, [["The Swap Man", "You're on Swap Shop. What have you got?"], ["Swap caller", "I've got a ladder. I want a shorter ladder."], ["The Swap Man", "Sir, have you tried not going all the way up?"], ["Swap caller", "...I'd like to swap this phone call."], ["The Swap Man", "Next caller. You've got a goose, and you want a glove. ...Hold on. HOLD ON."]]],
	["baby", 47.0, "Somebody's baby monitor", 1, [["A tired dad", "Hush little baby, don't say a word. Papa's going to... Papa's going to refinance."], ["A tired dad", "And if that fixed rate doesn't stay low... Papa's going to sell the boat we never..."], ["A tired dad", "...Is somebody breathing? Karen, somebody's BREATHING on this thing."]]],
	["drive", 53.0, "A drive-through window", 1, [["Drive-through", "Welcome to Burger Canoe, can I take your order?"], ["A hungry man", "Can I get a number four with no pickles?"], ["Drive-through", "Sir, the number four IS the pickles."], ["A hungry man", "Then what's the number five?"], ["Drive-through", "Sorry."], ["A hungry man", "...The number five's \"sorry\"?"], ["Drive-through", "It comes with a drink."]]],
	["golf", 59.0, "Whispering golf", 1, [["Golf whisperer", "He's approaching the ball."], ["Golf whisperer", "He's looking at the ball. The ball is not looking at him."], ["Golf whisperer", "And he's... he's eating a sandwich. Oh, that's lovely."], ["Golf whisperer", "It's hour four of hole one. You can feel the tension. That's the sandwich."]]],
	["calm", 65.0, "Relaxation tape", 1, [["A calm lady", "You are calm. You are a lake."], ["A calm lady", "There's nothing in the lake."], ["A calm lady", "There's somebody in the lake. Sir. SIR. Get out of the lake."], ["A calm lady", "You are calm. You are calling the lake police."]]],
	["time", 71.0, "The correct time", 1, [["The Time Lady", "At the tone, the time will be... close enough."], ["The Time Lady", "At the tone, the time will be later than you think."], ["The Time Lady", "At the tone, you will have been listening to this for a while, hon. Go outside."]]],
	["bureau", 77.0, "Nothing", 3, [["Agent Beige", "This is not a broadcast. You're not hearing this."], ["Agent Beige", "Please stop not hearing this, Mr. Plunkett."], ["Agent Taupe", "Is he still there?"], ["Agent Beige", "He's still there. I can hear him chewing. ...Is that a tender?"]]],
	["zib", 83.0, "Human Facts", 2, [["The Radio", "WELCOME TO HUMAN FACTS. FACT ONE. HUMANS KEEP THEIR BONES ON THE INSIDE. WE THINK."], ["The Radio", "FACT TWO. WHEN A HUMAN IS HAPPY, IT SHOWS YOU ITS TEETH. DO NOT RUN."], ["The Radio", "FACT THREE. EVERY HUMAN HAS A \"DENTIST\". IT IS A KIND OF ENEMY."], ["The Radio", "FACT FOUR. MOTHER, I AM ON THE AIR. MOTHER. YES. THE BLUE BOWL."]]],
	["teens", 89.0, "Two people breathing", 1, [["June, radio", "You hang up."], ["Earl, radio", "No, YOU hang up."], ["June, radio", "...Are you still there?"], ["Earl, radio", "I'm still here."], ["June, radio", "...Who's that third one breathing?"]]],
	["moon", 95.0, "Moonway Services, on hold", 6, [["Kevin, radio", "Thank you for holding for Moonway Services. Your call is important to us."], ["Kevin, radio", "You are number... one. In the line. You've been number one since 1972."], ["Kevin, radio", "While you wait, did you know the Moon is mostly parking?"]]],
	["open", 99.0, "Open Line, on WPUD", 1, OpenLine.CALLS],
]

## The Basement Hour. Each call: who, what they say, three answers, and what each one gets him: [new listeners, talk].
const SHOWS := [
	{"id": "air1", "from": 2, "title": "Are We Alone?",
		"open": [["Norb", "Good evening, Truth Hounds. You're listening to The Basement Hour, live from a secure location."], ["Mom", "Norbert? Do you want a grilled cheese?"], ["Norb", "...A secure location WITH GRILLED CHEESE."],
			["Norb", "Tonight's question: are we alone? The board's lit up. One light. It's the smoke alarm. No! It's a CALLER!"]],
		"calls": [
			{"talk": [["Mom", "Hello? Is this the radio? It's me. It's your mother."], ["Mom", "I'm calling about the grilled cheese."]], "q": ["\"Ma'am, do you BELIEVE?\"", "\"Mother, get off the LINE.\"", "\"What KIND of cheese?\""],
				"a": [[1, [["Mom", "In you? Every day, sweetie."], ["Norb", "In aliens."], ["Mom", "Oh. THEM. They're fine."]]], [0, [["Mom", "There's only the one line, hon. I'm in the kitchen. I can hear you through the floor."]]], [2, [["Mom", "The orange kind."], ["Norb", "Folks, we've got a DEVELOPING STORY."]]]]},
			{"talk": [["Brad", "Yeah, hi. Long time debunker, first time caller. Why does your show smell like soup?"], ["Norb", "It's RADIO, Brad."], ["Brad", "And yet."]], "q": ["\"Explain NIGHT, Brad.\"", "Hang up on him", "\"Thank you for calling.\""],
				"a": [[1, [["Brad", "Night birds."], ["Norb", "That's not an ANSWER!"], ["Brad", "It's four billion birds, man. Look up."]]], [1, [["Brad", "You can't hang up on me. I'm also on line two."], ["Norb", "We don't HAVE a line two!"]]], [2, [["Brad", "I... what? No. That's not how we... Are you okay?"], ["Norb", "I'm WINNING, Brad."]]]]},
			{"talk": [["The Radio", "HELLO. I AM A NORMAL CALLER, WITH A NORMAL MOUTH."], ["Norb", "Finally. Somebody serious. Go ahead, caller."], ["The Radio", "IS IT TRUE THAT HUMANS... THAT WE... EAT WITH THE SAME HOLE WE TALK WITH?"]], "q": ["\"It's a design flaw.\"", "\"Who's WE?\"", "\"Not at my mother's table.\""],
				"a": [[2, [["Norb", "Yes. It's a design flaw. I've written to several people about it."], ["The Radio", "THAT IS THE BRAVEST THING I HAVE EVER HEARD."]]], [1, [["The Radio", "US. THE ABOVE GROUND PEOPLE. WITH THE ELBOWS."], ["Norb", "Okay. That checks out."]]], [2, [["The Radio", "YOU HAVE A MOTHER TOO?"], ["Norb", "Upstairs."], ["The Radio", "MINE ALSO. ALWAYS."]]]]}],
		"close": [["Norb", "This hour was brought to you by Mountain Fizz. Mountain Fizz: it's legally a liquid."], ["Norb", "Keep your eyes up and your blinds down. This is Norbert Plunkett, signing off."], ["Norb", "...How do I turn this off? Mother? How do I turn this off?"]]},

	{"id": "air2", "from": 3, "title": "Things In The Sky",
		"open": [["Norb", "Welcome back, Truth Hounds. Both of you."], ["Norb", "Last week broke every record. Somebody hung up and then called back."], ["Norb", "Tonight: things in the sky. The phones are open. The window isn't."]],
		"calls": [
			{"talk": [["Gus", "Evening."], ["Norb", "Go ahead, caller. What did you see in the sky?"], ["Gus", "Cow."]], "q": ["\"Going up, or coming down?\"", "\"What KIND of cow?\"", "\"How did that make you feel?\""],
				"a": [[2, [["Gus", "Up. Then down. Then she had a mint."]]], [1, [["Gus", "Mine."], ["Norb", "...Folks, I've got chills."]]], [2, [["Gus", "...Proud, I guess."], ["Norb", "There's not a dry eye in this basement. It's mostly the boiler."]]]]},
			{"talk": [["Dale", "Hello. This is Dale. I'm a private citizen. I'd like to say, on the record, that it's swamp gas."], ["Norb", "How do you KNOW, Dale?"], ["Dale", "I'm reading it off a card."]], "q": ["\"WHO GAVE YOU THE CARD?\"", "\"What does it SMELL like?\"", "\"Blink twice, Dale.\""],
				"a": [[2, [["Dale", "It says... \"Do not mention the card.\" Oh, shoot."]]], [2, [["Dale", "It doesn't say. Hang on, there's a back. ...\"Beige.\""]]], [1, [["Dale", "It's the radio. You can't see me."], ["Norb", "Did you BLINK, Dale?"], ["Dale", "...Yes."], ["Norb", "I KNEW it."]]]]},
			{"talk": [["Mom", "Hi, honey! It's only me. I've got a story about the sky."], ["Norb", "Mother, no. We're live."], ["Mom", "It's from when you were four, and you wore the bonnet to the bank."], ["Norb", "Folks, we've got a technical... where's the BLEEP button? WHERE'S THE BLEEP BUTTON?"]], "mini": "bleep",
				"then": [["Mom", "And that's why he's not allowed in that bank anymore."], ["Norb", "Thank you, caller. THANK you."]], "gain": 3}],
		"close": [["Norb", "Tonight's show was brought to you by tinfoil. It's not just for leftovers. It IS for leftovers. But it's not just for leftovers."], ["Norb", "This is Norbert Plunkett. Stay inside. Stay strange. Good night."]]},

	{"id": "air3", "from": 4, "title": "The Tender Hour",
		"open": [["Norb", "Tonight, we go deep. We go golden. We go crispy. This is The Tender Hour."], ["Norb", "I've got a basket in front of me. For the listener at home: craggy. Glistening. One of them looks like Nebraska."]],
		"calls": [
			{"talk": [["Wanda", "Sugar, it's Wanda. You left without your change. And I've had four calls asking what you're chewing."]], "q": ["\"Describe the breading. SLOWLY.\"", "\"Is the fryer listening?\"", "\"What's the SECRET, Wanda?\""],
				"a": [[2, [["Wanda", "...Hon, this is a family diner."]]], [2, [["Wanda", "That fryer's heard things that'd curl your hat."]]], [1, [["Wanda", "Chicken."], ["Norb", "Chicken! Folks, she's CRACKED!"]]]]},
			{"talk": [["Kiran", "Hey, man. Quick one. Is a nugget a tender?"], ["Norb", "..."], ["Norb", "Who put you UP to this?"]], "q": ["\"It's a tender with no ambition.\"", "\"There are no bad questions. Except that.\"", "\"It's a SPECTRUM, Kiran.\""],
				"a": [[2, [["Kiran", "That's... I've felt like a nugget lately, man."], ["Norb", "Stay on the line, Kiran. We're here for you."]]], [1, [["Kiran", "Cool, cool, cool. So is a fish stick a..."], ["Norb", "GOOD NIGHT, Kiran."]]],
					[3, [["Norb", "Popcorn. Nugget. Strip. Tender. And at the far end, the fillet. Nobody comes back from the fillet."], ["Kiran", "...Whoa."]]]]},
			{"talk": [["Regular Steve", "HELLO. I TOO ENJOY THE CHICKEN FINGERS."], ["Norb", "Tenders."], ["Regular Steve", "THE CHICKEN DOES NOT HAVE FINGERS. I CHECKED. I CHECKED MANY CHICKENS."]], "q": ["\"That's the greatest question ever asked.\"", "\"Do YOU have fingers, Steve?\"", "\"They're called TENDERS.\""],
				"a": [[3, [["Regular Steve", "I HAVE OTHERS. WHERE DOES IT KEEP THE NUGGET."]]], [2, [["Regular Steve", "YES. A NORMAL AMOUNT."], ["Regular Steve", "...HOW MANY IS THAT?"]]], [2, [["Regular Steve", "TENDER IS A FEELING. I AM CONFUSED, AND ALSO HUNGRY."]]]]}],
		"close": [["Norb", "The Tender Hour was brought to you by honey mustard. It's honey. It's mustard. It's the best thing two things ever did."], ["Norb", "I'm Norbert Plunkett. Dip responsibly."]]},

	{"id": "air4", "from": 7, "title": "Open Lines, Everywhere",
		"open": [["Norb", "Good evening, Truth Hounds. And good evening to our new friends, out past the second moon. We're an INTERPLANETARY program now."], ["Norb", "It's the same microphone. It's still taped to a broom."]],
		"calls": [
			{"talk": [["Kevin", "Hello, Moonway Services, how can I... Oh. No. I'm calling YOU, aren't I?"], ["Kevin", "Could you play something? It's just me and the cheese tonight."]], "q": ["\"This one's for you, Kevin.\"", "\"How's the weather up there?\"", "\"Is it lonely?\""],
				"a": [[3, [["Norb", "This one goes out to Kevin, on the Moon. It's the smoke alarm. It's all I've got."], ["Kevin", "...It's beautiful."]]], [2, [["Kevin", "There isn't any. It's been very consistent."]]], [2, [["Kevin", "Not on Thursdays."], ["Norb", "What happens on Thursdays?"], ["Kevin", "Nothing. But it's always Thursday."]]]]},
			{"talk": [["The Auditor", "LONG TIME LISTENER. FIRST TIME CALLER."], ["Norb", "Sir! Are we being audited?"], ["The Auditor", "NO. I AM IN THE BATH."]], "q": ["\"Well, ACTUALLY, we didn't need to know that.\"", "\"What can we do for you, sir?\"", "\"Is there a FORM for this call?\""],
				"a": [[3, [["The Auditor", "CORRECT. I WITHDRAW THE BATH."]]], [3, [["The Auditor", "I WISH TO HEAR THE TENDER EPISODE. AGAIN. IT HAS LAYERS."]]], [3, [["The Auditor", "THERE ARE TWO. I HAVE FILLED THEM IN. IT WAS THE BEST PART OF MY DAY."]]]]},
			{"talk": [["Glorna", "Hello, love! It's only Glorna. Is your mother about?"], ["Mom", "I'm on the other line, Glorna!"], ["Glorna", "BARB!"], ["Norb", "Ladies. This is a NEWS program."]], "q": ["Let them talk", "Hang up on both of them", "\"Zib, do something.\""],
				"a": [[5, [["Glorna", "So I said to him, that's not a casserole, that's a crime scene."], ["Mom", "You did NOT!"], ["Norb", "...Folks, this is the best radio I've ever made."]]], [2, [["Mom", "Don't you dare, Norbert."], ["Glorna", "He wouldn't dare, Barb."], ["Norb", "...I wouldn't dare."]]], [3, [["Zib", "I am under the desk. It is comfortable. I am staying."], ["Norb", "That's my producer, everybody."]]]]}],
		"close": [["Norb", "Tonight's show was brought to you by casserole dishes. The only dish with a lid AND a grudge."], ["Norb", "I've got listeners on two planets and a moon. And I still don't know how to turn this off."]]},

	{"id": "air5", "from": 7, "needs": ["deadair", "squeeze"], "place": "hill", "title": "Live From The Top",
		"open": [["Lonesome Lou", "It's midnight on WPUD, and I'm resting my arms. Here's a fella who never rests his mouth."], ["Norb", "Thank you, Lou. This is The Basement Hour. Only I'm not IN the basement. I can see it from here. Mother's left the light on."],
			["Norb", "Tonight, for the first time, the whole town can hear me."], ["Norb", "I've had eleven years to plan what to say. ...I've forgotten it. Let's go to the phones."]],
		"calls": [
			{"talk": [["Mrs. Hendershot", "This is Ida Hendershot, sitting in the dark, as usual. You're very clear tonight, Norbert."], ["Norb", "Is that good?"], ["Mrs. Hendershot", "It's new."]], "q": ["\"What's everybody DOING, Ida?\"", "\"Whose trash is it tomorrow?\"", "\"Aren't you cold, at that window?\""],
				"a": [[30, [["Mrs. Hendershot", "They've got their lights on. Every house on Gravy Boulevard. Eleven minutes past midnight, and not one of them's gone to bed."], ["Norb", "...Are they all sick?"], ["Mrs. Hendershot", "They're listening, you goose."]]], [30, [["Mrs. Hendershot", "Yours. And you'll do it without being asked. I've already written it down."]]], [30, [["Mrs. Hendershot", "Somebody's got to keep an eye on things. ...It's nice to have the company."]]]]},
			{"talk": [["Sheriff Buckley", "Dispatch, this is Buckley, I'm up on... is this the radio? Am I on the radio?"]], "q": ["\"Say it, Sheriff. Say it's not swamp gas.\"", "\"Do you have a request?\"", "\"License and registration.\""],
				"a": [[50, [["Sheriff Buckley", "..."], ["Sheriff Buckley", "It was never swamp gas, son. I just didn't want anybody to worry."], ["Norb", "Can somebody RECORD this? Is anybody recording this?"]]], [30, [["Sheriff Buckley", "Something slow. I'm parked."]]], [40, [["Sheriff Buckley", "Ha. Well, now. ...I left it at home."], ["Norb", "I'm going to let you off with a warning, Sheriff."]]]]},
			{"talk": [["Zib", "Hello. Long time listener. Since the first one. I was the second listener."], ["Norb", "You were the only one who wasn't my mother."], ["Zib", "Do you remember what I asked you?"], ["Norb", "\"Is human real?\""], ["Zib", "And?"]], "q": ["\"Yeah. We're real.\"", "\"Some of us.\"", "\"Well, ACTUALLY...\""],
				"a": [[100, [["Zib", "Good. I had a feeling."], ["Zib", "...Over."]]], [100, [["Zib", "You are. I checked."]]], [100, [["Zib", "I have missed this. Please explain it for one hour."]]]]}],
		"close": [["Norb", "That's our show. If you're out there, in the dark, with your blinds down, thinking you're the only one..."], ["Norb", "You're not. I looked into it. It was a whole case."], ["Norb", "This is Norbert Plunkett. Signing off."], ["Lonesome Lou", "...You've got to press the red one, son."], ["Norb", "THAT'S how you turn it off?!"]]},
]


## The next show he could do from here, or nothing.
static func next(where := "") -> Dictionary:
	for s: Dictionary in SHOWS:
		if G.did(s.id):
			continue
		if G.chapter < int(s.from) or not Game.me.story.cases_open():
			return {}
		for c: String in s.get("needs", []):
			if int(G.cases.get(c, 0)) >= 0:
				return {}
		return s if where == "" or s.get("place", "basement") == where else {}
	return {}


static func found() -> int:
	return STATIONS.filter(func(q: Array) -> bool: return G.looked.has("st_" + q[0])).size()


## What using the rig does, once the story has no plans for it.
static func rig(s: Story) -> void:
	var g := s.g
	if not G.did("heard"): # nobody's out there yet, and there's nothing to find: he can listen, and go
		await g.play(Mini.Radio.new({"free": true}))
		return
	var show := next("basement")
	g.lock()
	g.norb.position = g.place.spots["radio"]
	g.norb.turn(PI, true)
	g.norb.pose = "type"
	var pick := 0
	if not show.is_empty():
		await s.say("Norb", Fresh.of(["The rig's warm. The hat's straight. The people are waiting.", "Testing. Testing. Is this... that's a hairbrush.", "Okay, world. Hold still.", "Nobody's listening yet. That's when you can say what you like.", "Red light's on. My throat's cleared. My mother's vacuuming.", "This is it. I've got notes. They're upside down. They're still notes."]))
		pick = await g.ask(["Go on the air: \"%s\"" % show.title, "See what's out there tonight", "(Leave it)"])
		g.hush()
	else:
		pick = 1
	if pick == 0:
		await broadcast(s, show)
	elif pick == 1:
		var had := found()
		await Airwaves.tune(g)
		await g.play(Dial.new())
		await Airwaves.off(g)
		if found() == STATIONS.size() and "qsl" not in G.owned:
			G.owned.append("qsl")
			G.points += 5
			Sound.play("win")
			g.ui.toast("Every station on the dial", "+5 Good Boy Points, and a map for the wall.", UI.AMBER)
			Chores.furnish(g.place)
		elif found() > had:
			g.ui.toast("Logbook", "%d of %d stations." % [found(), STATIONS.size()], UI.GREEN)
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(g.norb.position)
	g.loose()
	G.save()


static func _sign(g: Game) -> void:
	g.ui.banner("ON THE AIR      LISTENERS: %d" % G.listeners, Color("ff5a4a"))


static func broadcast(s: Story, show: Dictionary) -> void:
	var g := s.g
	g.lock()
	var hour := g._light_to
	g.set_hour(23.0)
	Sound.music("night")
	Sound.play("lock")
	_sign(g)
	for l: Array in show.open:
		await s.say(l[0], l[1])
	for c: Dictionary in show.calls:
		g.hush()
		Sound.play("ring")
		await g.wait(0.7)
		for l: Array in c.talk:
			await s.say(l[0], l[1])
		if c.has("mini"):
			var k := await g.play(Bleep.new())
			G.listeners += roundi(float(c.gain) * k) + 1
			for l: Array in c["then"]:
				await s.say(l[0], l[1])
		else:
			var i := await g.ask(c.q)
			for l: Array in c.a[i][1]:
				await s.say(l[0], l[1])
			G.listeners += int(c.a[i][0])
			if int(c.a[i][0]) > 1:
				Sound.play("clue", -6.0)
		_sign(g)
	for l: Array in show.close:
		await s.say(l[0], l[1])
	g.hush()
	Sound.play("slam")
	g.ui.banner("", Color.WHITE)
	Sound.music(g.place.tune)
	if not Hours.whole(): g.set_hour(hour) # once days and nights go by, it just stays dark
	G.flags[show.id] = true
	G.points += 1
	G.cred += 3
	Sound.play("win")
	g.ui.toast("The Basement Hour: " + show.title, "%d listeners. +1 Good Boy Point." % G.listeners, UI.AMBER)
	if show.id == "air5":
		G.owned.append("goldmic")
		g.ui.toast("The WPUD microphone", "Lou says to keep it. It's on my desk at home.", UI.AMBER)
	g.loose()
	G.save()


# ================================================================ the dial
class Dial extends Mini:
	## Tune about. Stop on a station and it talks. The logbook remembers what he has found.
	var dial := 50.0
	var vel := 0.0
	var on := -1
	var line := 0
	var left := 0.0
	var age := 0.0

	func begin() -> void:
		dial = randf_range(20, 80)

	func auto() -> void:
		if o.has("test"): # the robot finds every station
			for q: Array in OnAir.STATIONS:
				Airwaves.heard(q, Airwaves.lines(q).size() - 1)
		end()

	func there(q: Array) -> bool:
		return G.chapter >= int(q[3])

	func near() -> int:
		for i in OnAir.STATIONS.size():
			if there(OnAir.STATIONS[i]) and absf(float(OnAir.STATIONS[i][1]) - dial) < 1.3:
				return i
		return -1

	func step(dt: float) -> void:
		if ended:
			return
		var s := Controls.stick()
		vel = move_toward(vel, s.x * 18.0, dt * 50.0)
		dial = clampf(dial + vel * dt, 0, 100)
		var n := near()
		if n >= 0 and absf(s.x) < 0.1: # it settles on a station by itself
			dial = move_toward(dial, OnAir.STATIONS[n][1], dt * 1.5)
		if n != on:
			on = n
			left = 0.35
			if n >= 0:
				line = Airwaves.upto(OnAir.STATIONS[n])
		var got := 1.0 - clampf(absf(dial - float(OnAir.STATIONS[on][1])) / 1.3, 0, 1) if on >= 0 else 0.0
		Sound.static_noise(0.85 - got * 0.72)
		age += dt
		if on >= 0:
			left -= dt
			if left <= 0.0:
				var l := Airwaves.lines(OnAir.STATIONS[on])
				line = (line + 1) % l.size()
				if not G.looked.has("st_" + OnAir.STATIONS[on][0]):
					Sound.play("clue", -8.0)
				Airwaves.heard(OnAir.STATIONS[on], line)
				age = 0.0
				left = l[line][1].length() * 0.06 + 1.8

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3:
			return
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			end()
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_prev"): # jump to the next one he knows
			var way := 1 if e.is_action_pressed("g_next") else -1
			var best := -1
			for i in OnAir.STATIONS.size():
				var q: Array = OnAir.STATIONS[i]
				if G.looked.has("st_" + q[0]) and (float(q[1]) - dial) * way > 1.4 and (best < 0 or absf(q[1] - dial) < absf(OnAir.STATIONS[best][1] - dial)):
					best = i
			if best >= 0:
				dial = OnAir.STATIONS[best][1]
				vel = 0.0
				Sound.play("tick", -8.0)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and e.button_mask & 1:
			dial = clampf(dial + e.relative.x * 0.07, 0, 100)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			var d := Rect2(area.position + Vector2(30, 84), Vector2(820, 70))
			if d.has_point(mouse_at(e)):
				dial = (mouse_at(e).x - d.position.x) / 8.2

	func _draw() -> void:
		frame("WHAT'S OUT THERE", "%s tunes. %s / %s: stations he knows. %s switches off." % [Controls.key("move"), Controls.key("prev"), Controls.key("next"), Controls.key("back")])
		var d := Rect2(area.position + Vector2(30, 84), Vector2(820, 70))
		var glow := 0.86 + 0.14 * sin(t * 2.0)
		draw_rect(d.grow(6), Color("3a2a1a"))
		draw_rect(d, Color("e8b860") * glow)
		for i in 51:
			var x := d.position.x + i * 16.4
			draw_line(Vector2(x, d.position.y), Vector2(x, d.position.y + (28 if i % 5 == 0 else 14)), Color("3a2a14"), 2)
			if i % 10 == 0 and i < 50:
				text(Vector2(x + 4, d.position.y + 54), str(54 + i * 2 / 10 * 11), 21, Color("3a2a14"), Kit.bold)
		for q: Array in OnAir.STATIONS:
			if G.looked.has("st_" + q[0]):
				draw_circle(Vector2(d.position.x + float(q[1]) * 8.2, d.end.y - 8), 5, Color("a83028"))
		draw_rect(Rect2(d.position + Vector2(dial * 8.2 - 2, -8), Vector2(5, 86)), Color("d8322a"))
		# what it is picking up
		var r := Rect2(area.position + Vector2(30, 176), Vector2(500, 300))
		draw_rect(r, Color("0a1a12"))
		var wave := PackedVector2Array()
		for i in 126:
			var x := i * 4.0
			var hiss := sin(x * 1.7 + t * 31.0) * sin(x * 0.77 - t * 23.0) * 22.0
			var say := sin(x * 0.05 + t * 9.0) * sin(x * 0.013 + t * 5.0) * 26.0 * (1.0 if left > 1.8 else 0.15)
			wave.append(r.position + Vector2(x, 44 + (say if on >= 0 else hiss)))
		draw_polyline(wave, Color(0.54, 1.0, 0.78, 0.75), 2.0)
		if on >= 0:
			var q: Array = OnAir.STATIONS[on]
			var said := Airwaves.lines(q)
			var l: Array = said[clampi(line, 0, said.size() - 1)]
			text(r.position + Vector2(20, 112), q[2], 25, UI.AMBER, Kit.bold)
			if line >= 0 and left < 90.0:
				text(r.position + Vector2(20, 146), str(l[0]).get_slice(",", 0), 20, UI.GREEN, Kit.bold)
				draw_multiline_string(Kit.ui, r.position + Vector2(20, 176), str(l[1]).substr(0, int(age * 26.0)), HORIZONTAL_ALIGNMENT_LEFT, 460, 25, 4, UI.TEXT)
		else:
			middle(r.get_center() + Vector2(0, 30), ["...shhhkkk...", "...kkkssshhh...", "...ssskkkrrr..."][int(t * 2.0) % 3], 24, UI.DIM, Kit.pc)
		# the logbook
		var p := Rect2(area.position + Vector2(550, 176), Vector2(300, 300))
		Filing.sheet(self, p, Filing.PAPER.darkened(0.07), 0.012)
		Filing.sheet(self, p)
		Filing.ruled(self, p.position + Vector2(12, 48), 276, 15, 17)
		Filing.tape(self, p.position + Vector2(150, 1), -0.03)
		text(p.position + Vector2(14, 26), "LOGBOOK  %d/%d" % [OnAir.found(), OnAir.STATIONS.size()], 20, Color("a83028"), Kit.bold)
		text(p.position + Vector2(178, 26), Airwaves.tally(), fit(Kit.hand, Airwaves.tally(), 17, 112), Color("2a7a4a"), Kit.hand)
		for i in OnAir.STATIONS.size():
			var q: Array = OnAir.STATIONS[i]
			var have := G.looked.has("st_" + q[0])
			var s: String = q[2] if have else ("?" if there(q) else "? (not yet)")
			var px := 17
			while px > 12 and Kit.hand.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 272: px -= 1
			draw_string(Kit.plain(Kit.hand), p.position + Vector2(14, 46 + i * 15), Controls.tidy(s), HORIZONTAL_ALIGNMENT_LEFT, -1, mini(px, 16), Color("23407a") if have else Color("a89c80")) # no larger: they're as close as they can be
			if Airwaves.out(q): draw_polyline(PackedVector2Array([p.position + Vector2(278, 40 + i * 15), p.position + Vector2(282, 45 + i * 15), p.position + Vector2(290, 34 + i * 15)]), Color("2a7a4a"), 2.5) # heard to the end tonight


# ================================================================ the bleep button
class Bleep extends Mini:
	## The story goes by, one word at a time. Bleep the ones the whole town mustn't hear.
	const STORY := "When Norbert was four he wore a *bonnet to the bank and he told the teller he was a *princess and then he asked the manager for a *cuddle so we wrapped him in a *tablecloth and he sang the *bathtub song to the whole police department with a *colander on and the mayor said that is a very *small boy and he still has the *photograph in his *wallet"
	const AGAIN := "And when Norbert was nine he was a *tree in the school play and he waved at me with every single *branch and then he got the *hiccups so the teacher gave him some *pudding and he did a little *curtsy and the whole gymnasium sang him a *lullaby and he took his *blanket to the *dentist and he called the dentist *mommy and it's all in a *scrapbook"
	static var told := 0 # she's got more than one of them
	var running := 0
	var words: Array = [] # [word, where it is, bad, bleeped, passed]
	var x := 0.0
	var hits := 0
	var bad := 0
	var oops := 0
	var flash := 0.0
	var said := ""
	var said_t := 0.0

	var by: Looker = null

	func matters() -> int: return 2

	func begin() -> void:
		by = Looker.new("bleep")
		var at := 0.0
		var tale: String = STORY if told % 2 == 0 else AGAIN
		told += 1
		for w: String in tale.split(" "):
			var no := w.begins_with("*")
			w = w.trim_prefix("*")
			var wide := Kit.bold.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 44).x
			words.append([w, at + wide / 2, no, false, false, wide])
			at += wide + 34.0
			bad += 1 if no else 0
		x = -620.0

	func step(dt: float) -> void:
		by.step(dt)
		if ended:
			return
		flash = maxf(0.0, flash - dt * 3.0)
		said_t -= dt
		x += dt * Settings.by(190.0, 250.0)
		for w: Array in words:
			if not w[4] and x > w[1] + w[5] / 2 + 26:
				w[4] = true
				if w[2] and not w[3]:
					said = ["THEY HEARD THAT.", "IT'S OUT THERE NOW.", "NO. NO NO NO."][hits % 3]
					said_t = 1.0
					by.say("ok")
					running = 0
					Sound.play("bonk")
		if x > words[-1][1] + 420.0:
			Sound.play("win" if hits * 2 > bad else "bonk")
			by.say("done")
			end(clampf(float(hits) / bad - oops * 0.06, 0, 1), 0.8)

	func _input(e: InputEvent) -> void:
		if ended or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		flash = 1.0
		Sound.play("beep")
		for w: Array in words:
			if absf(w[1] - x) < w[5] / 2 + 26 and not w[3]:
				w[3] = true
				if w[2]:
					hits += 1
					running += 1
					by.say("good")
					poof(area.get_center() + Vector2(w[1] - x, 98), "%d IN A ROW" % running if running > 2 else "", UI.AMBER if running > 2 else UI.GREEN, 10 if running < 3 else 18, "star" if running > 2 else "dot")
					said = ["SAVED.", "NOBODY HEARD.", "CLEAN."][hits % 3]
				else:
					oops += 1
					running = 0
					said = "NOW \"%s\" SOUNDS DIRTY." % str(w[0]).to_upper()
				said_t = 1.0
				return

	func _draw() -> void:
		frame("SEVEN SECOND DELAY", "%s bleeps. Get the red words as they cross the light." % Controls.key("use"))
		var c := area.get_center()
		var r := Rect2(area.position.x + 20, c.y - 70, 840, 120)
		Looker.room(self, Rect2(area.position + Vector2(16, 54), Vector2(848, 446)), "studio")
		by.face(self, Rect2(Vector2(area.position.x + 34, c.y + 72), Vector2(136, 136)))
		by.words(self, Vector2(area.position.x + 184, c.y + 84), 190, 120)
		var ouch := said_t > 0.0 and by.mood < 0.0
		FirstGames.norb(self, Vector2(area.position.x + 752, c.y + 224), 0.0, ouch, 0.9 if ouch else 0.15 + flash * 0.4, 1.2)
		draw_rect(r, Color("0a0c0d"))
		draw_rect(Rect2(c.x - 46, r.position.y, 92, r.size.y), Color(1.0, 0.35, 0.3, 0.16 + flash * 0.6))
		for w: Array in words:
			var px: float = c.x + (w[1] - x)
			if px - w[5] / 2 > r.position.x + 6 and px + w[5] / 2 < r.end.x - 6:
				if w[3]:
					draw_rect(Rect2(px - w[5] / 2 - 4, c.y - 38, w[5] + 8, 50), Color("e8c040") if w[2] else Color("6a6458"))
					middle(Vector2(px, c.y), "BLEEP", 26, Color("201c10"), Kit.bold)
				else:
					middle(Vector2(px, c.y + 5), w[0], 44, Color("ff5a4a") if w[2] else UI.TEXT, Kit.bold)
		draw_rect(r, UI.LINE, false, 2)
		var lit := flash > 0.0
		draw_circle(Vector2(c.x, c.y + 130), 44, Color("5a1a16"))
		draw_circle(Vector2(c.x, c.y + (134 if lit else 126)), 38, Color("ff5a4a") if lit else Color("c8322a"))
		middle(Vector2(c.x, c.y + 134), "BLEEP", 21, Color.WHITE, Kit.bold)
		text(area.position + Vector2(30, 90), "Dignity left: %d of %d" % [bad - words.filter(func(w: Array) -> bool: return w[2] and w[4] and not w[3]).size(), bad], 24, UI.DIM)
		if said_t > 0.0:
			middle(Vector2(c.x, area.position.y + 150), said, 34, UI.AMBER, Kit.title)


# ================================================================ finding the other transmitter
class Hunt extends Mini:
	## Turn the loop until the hiss is loudest, and mark the line. Three lines cross at the house.
	const FROM := [Vector2(90, 300), Vector2(330, 60), Vector2(620, 320)]
	const HOUSE := Vector2(250, 214)
	const NAMES := ["Taking a bearing from the west side.", "Now the north side. Watch the goose.", "And the summit. Two hundred and twelve feet of science."]
	var n := 0
	var turn := 0.4
	var lines: Array = []
	var pause := 0.0
	var said := ""
	## What else is giving off a hiss, each time: how far round from the right way, and what it was
	const FALSE := [[[1.5, "THAT'S A TOASTER."], [-1.9, "THAT'S JUST WIND."]], [[-1.5, "THAT'S THE GOOSE."], [2.1, "THAT'S SOMEBODY'S HAIR DRYER."]], [[1.7, "THAT'S A BABY MONITOR. HE'S ASLEEP."], [-1.6, "THAT'S A TOASTER AGAIN."]]]

	var again := false # that was a wrong one, so he carries on from there

	func begin() -> void:
		_away()

	## He starts off pointing nowhere near it.
	func _away() -> void:
		turn = wrapf((HOUSE - (FROM[n] as Vector2)).angle() + [-1, 1].pick_random() * randf_range(2.2, 3.0), -PI, PI)

	## How loud one of the wrong ones is. Never as loud as the right one.
	func wrong(q: Array) -> float:
		var want := (HOUSE - (FROM[n] as Vector2)).angle() + float(q[0])
		return 0.74 * clampf(1.0 - absf(angle_difference(turn, want)) / 0.7, 0, 1)

	func matters() -> int: return 1

	func strength() -> float:
		var want := (HOUSE - (FROM[n] as Vector2)).angle()
		return maxf(clampf(1.0 - absf(angle_difference(turn, want)) / 1.6, 0, 1), maxf(wrong(FALSE[n][0]), wrong(FALSE[n][1])))

	func step(dt: float) -> void:
		if ended:
			return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				said = ""
				if n >= FROM.size():
					n = FROM.size() - 1
					end(1.0, 0.1)
				elif not again: _away()
				again = false
			return
		turn = wrapf(turn + Controls.stick().x * dt * 1.5, -PI, PI)
		var k := strength()
		Sound.static_noise(0.9 - k * 0.75)
		if fmod(t, lerpf(0.7, 0.09, k * k)) < dt:
			Sound.play("tick", -14.0 + k * 8.0, 0.8 + k * 0.7)

	func _input(e: InputEvent) -> void:
		if ended or pause > 0.0 or t < 0.3 or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		if strength() > minf(0.96, Settings.by(0.88, 0.93)):
			lines.append([FROM[n], (HOUSE - (FROM[n] as Vector2)).angle()])
			Sound.play("lock")
			said = ["GOT IT.", "GOT IT AGAIN.", "GOTCHA."][n]
			pause = 1.0 if n < 2 else 2.4
			n += 1
		else:
			said = "THAT'S NOTHING. THAT'S JUST OHIO."
			for q: Array in FALSE[n]:
				if wrong(q) > 0.3: said = q[1]
			if strength() > 0.76: said = "NEARLY. A HAIR MORE."
			again = true
			Sound.play("bonk")
			pause = 0.7

	func _draw() -> void:
		frame("DIRECTION FINDER", "%s turns the loop. Faster ticks mean closer. %s marks the line." % [Controls.key("move"), Controls.key("use")])
		var at := area.position + Vector2(80, 62)
		var paper := Rect2(at, Vector2(720, 380))
		draw_rect(paper, Color("e8dfc4"))
		var road := Color("b8ac8c")
		for q: Array in [[Vector2(0, 250), Vector2(720, 250), 16], [Vector2(0, 130), Vector2(720, 110), 12], [Vector2(180, 0), Vector2(200, 380), 12], [Vector2(460, 0), Vector2(440, 380), 12]]:
			draw_line(at + q[0], at + q[1], road, q[2])
		for i in 26:
			var h := Vector2(24 + (i * 53) % 668, [88, 156, 214, 288, 330, 36][i % 6])
			draw_rect(Rect2(at + h, Vector2(20, 15)), Color("8a7a5e") if h.distance_to(HOUSE) > 20 else Color("8a7a5e"))
		draw_rect(Rect2(at + HOUSE - Vector2(10, 8), Vector2(20, 16)), Color("8a7a5e"))
		draw_circle(at + Vector2(620, 320), 34, Color("9aa87a"))
		text(at + Vector2(584, 366), "WPUD HILL", 16, Color("5a5038"), Kit.bold)
		for l: Array in lines:
			draw_line(at + l[0], at + l[0] + Vector2.from_angle(l[1]) * 300.0, Color("c8322a"), 3.0)
		if n < FROM.size() and lines.size() <= n:
			var p: Vector2 = at + FROM[n]
			draw_circle(p, 9, Color("23407a"))
			draw_line(p, p + Vector2.from_angle(turn) * 90.0, Color("23407a"), 4.0)
			draw_arc(p, 24, turn - 0.5, turn + 0.5, 12, Color("23407a"), 3.0)
			text(area.position + Vector2(80, 472), NAMES[n], 22, UI.TEXT)
			bar(area.position + Vector2(560, 456), 240, strength(), UI.AMBER)
		if lines.size() == FROM.size():
			draw_arc(at + HOUSE, 26 + sin(t * 8.0) * 4.0, 0, TAU, 24, Color("c8322a"), 4.0)
			middle(at + HOUSE + Vector2(0, 52), "NEXT DOOR TO MY HOUSE?!", 24, Color("a83028"), Kit.bold)
		if said != "":
			shout(Vector2(area.get_center().x, at.y + 60), said, 38, UI.GREEN if said.begins_with("GO") else Color("ff6a5a"), Kit.title)


# ================================================================ the tower
class Climb extends Mini:
	## Up the WPUD tower to change the bulb. Hold on when the wind blows.
	var town: Scenery
	var hill: Scenery
	var tower: Scenery
	var up := 0.0 # 0 to 1
	var wind := 0.0 # above 1 it is blowing
	var wait := 3.0
	var slip := 0.0
	var said := ""
	var said_t := 0.0
	var bird := -1.0 # up to 0 there isn't one. From 1 it's sitting on the next rung, and under that it's leaving
	var roosts := [randf_range(0.18, 0.32), randf_range(0.5, 0.62), randf_range(0.78, 0.88)] # how far up they are
	var twice := false # it's got another one in it
	var side := 1.0
	var rung := 0.0

	func matters() -> int: return 1

	func step(dt: float) -> void:
		if ended:
			return
		said_t -= dt
		wait -= dt
		if wait <= 0.0:
			wait = randf_range(3.6, 5.6) + 1.7
			wind = 2.6
			if not twice and up > 0.25 and randf() < 0.35: # and just when he thought it was over
				wait = 3.5
				twice = true
			else: twice = false
			side = [-1.0, 1.0].pick_random()
			Sound.play("whoosh", -8.0, 0.7)
			say(Fresh.of(["Gust! HOLD ON!", "Here it comes!", "Wind! WIND!"]))
		wind = maxf(0.0, wind - dt)
		var blowing := wind > 0.0 and wind < 1.9
		var go := -Controls.stick().y > 0.3
		if bird > 0.0 and bird < 1.0: bird -= dt
		if not roosts.is_empty() and up > float(roosts[0]) and bird <= 0.0:
			roosts.pop_front()
			bird = 1.0
			Sound.play("flutter", -8.0)
			say(["There's a pigeon. On my rung.", "It's the same pigeon.", "He's FOLLOWING me. He's got nice form."][2 - roosts.size()])
		if slip > 0.0:
			slip -= dt
			up = maxf(0.0, up - dt * 0.12)
		elif go and bird >= 1.0 and not blowing:
			if said_t <= 0.0: say("After you. No? NO?")
		elif go and blowing:
			slip = 0.8
			say(Fresh.of(["NOPE. NOPE. NOPE.", "My HAT!", "Mother was right!"]))
			Sound.play("bonk")
		elif go:
			up += dt * Settings.by(0.055, 0.042)
			rung += dt * 5.0
			if fmod(rung, 1.0) < dt * 5.0:
				Sound.play("tick", -12.0, 0.7)
		if up >= 1.0:
			up = 1.0
			Sound.play("win")
			say("LET THERE BE LIGHT.")
			end(1.0, 2.2)

	func _input(e: InputEvent) -> void:
		if ended or bird < 1.0 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		bird = 0.99
		Sound.play("flutter")
		say(Fresh.of(["Shoo. PLEASE. Thank you.", "Excuse me, sir. SIR.", "Watch the gust. Safe flight."]))
		poof(size / 2 + Vector2(0, -96), "", Color("c8ccd8"), 12, "paper")

	func say(s: String) -> void:
		said = s
		said_t = 1.6

	func _town() -> void:
		town = Scenery.new(self, Vector2(maxf(size.x, 1280.0), 330), 30, {"per": 34.0, "tilt": 38.0, "night": true, "clear": true, "aloft": true}).open()
		town.m.box(Vector3(0, -0.1, 9.0), Vector3(60, 0.2, 19.0), (Color("26333a").lerp(Color("8a96a8"), 0.7) if Looker.white() else Color("26333a")), 6)
		for i in 78:
			var q := Vector2(((i % 13) + 0.5 + 0.5 * (i / 13 % 2)) / 13.0 + (Looker.speck(i).x - 0.5) * 0.02, 44 + (i / 13) * 46 + Looker.speck(i).y * 8)
			if absf(q.x - 0.5) < 0.04: continue
			town.put(Scenery.house(1.5 + 0.5 * (i % 3), 1.1, [Color("d8c09a"), Color("a8b8a8"), Color("9ab0c4")][i % 3], [Color("8a4a3a"), Color("5a5a68")][i % 2], i % 4 != 1), town.floor_at(q.x * town.size.x, q.y))
		hill = Scenery.new(self, Vector2(town.size.x, 260), 14, {"night": true, "clear": true, "tilt": 24.0}).open()
		hill.m.box(Vector3(0, -0.1, 8.0), Vector3(30, 0.2, 16.0), (Color("4a6040").lerp(Color("c8d2de"), 0.85) if Looker.white() else Color("4a6040")), 6)
		for i in 16: hill.prop("bush", Looker.speck(i).x * town.size.x, 20 + Looker.speck(i).y * 90, {}, i * 40.0, 0.7)
		var b := Kit.Mesher.new()
		for i in 4: # four rungs' worth. The next one up starts where it ends
			var y := i * 64 / 75.0
			var col := Color("b8443a") if i / 2 == 0 else Color("e0dcd0")
			for x: float in [-0.8, 0.8]:
				b.box(Vector3(x, y + 0.427, 0), Vector3(0.1, 0.854, 0.1), col)
				b.bar(Vector3(x, y, -0.02), Vector3(-x, y + 0.854, -0.02), 0.022, col.darkened(0.3), 0, 0, 6)
			b.box(Vector3(0, y, 0.02), Vector3(1.6, 0.07, 0.07), col)
			for z in 2: b.bar(Vector3(-0.2, y + z * 0.427, 0.1), Vector3(0.2, y + z * 0.427, 0.1), 0.03, Color("d8d4c8"), 0, 0, 7)
		tower = Scenery.alone(self, Kit.show(b.done()), Vector2(160, 276), {"tilt": 0.0, "night": true, "dim": 1.5})

	func _bird(k: Solid, flap: int) -> void:
		var p := Vector2(0, -20)
		k.deep = 26.0
		k.draw_colored_polygon(PackedVector2Array([p + Vector2(-10, -8), p + Vector2(-36, 6), p + Vector2(-8, 12)]), Color("6a7080"))
		k.draw_circle(p, 17, Color("8a90a0"))
		if flap < 9: for s: float in [-1.0, 1.0]: k.draw_line(p, p + Vector2(s * 30, flap * 12.0), Color("a8aebc"), 10)
		k.draw_line(p + Vector2(4, -4), p + Vector2(12, -17), Color("6a8a88"), 15)
		k.draw_circle(p + Vector2(12, -17), 10, Color("5a8a7a"))
		k.draw_colored_polygon(PackedVector2Array([p + Vector2(20, -20), p + Vector2(31, -15), p + Vector2(20, -12)]), Color("e8b050"))
		k.draw_circle(p + Vector2(15, -19), 2.8, Color("1b1a1e"))
		for x: float in [-4.0, 5.0]: k.draw_line(p + Vector2(x, 14), p + Vector2(x, 21), Color("d87a4a"), 3.0)

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color("0a0e1a"))
		var c := size / 2
		for i in 90: # stars
			var p := Vector2(Looker.speck(i).x * size.x, fmod(Looker.speck(i).y * size.y + up * 90.0, size.y))
			draw_circle(p, 1.5 if i % 4 else 2.4, Color(1, 1, 0.92, 0.35 + 0.3 * sin(t * 2.0 + i)))
		Solid.stand(self, "moon", Vector2(size.x * 0.8, 196 + up * 60), 1.0, func(k: Solid) -> void:
			k.m.ball(Vector3(0, 46 * Solid.DOT, 0), Vector3.ONE * 46 * Solid.DOT, Color("f0ecd8"), 0, 0.5, 14, 28)
			for q: Vector3 in [Vector3(-14, 56, 9), Vector3(12, 34, 7), Vector3(8, 64, 5)]: k.m.ball(Vector3(q.x, q.y, 40) * Solid.DOT, Vector3(q.z, q.z, 6) * Solid.DOT, Color("cfcab4"), 0, 0.4), {"yaw": 0.0, "pitch": 0.0})
		var ground := size.y * 0.74 + up * 900.0
		if town == null: _town()
		# the town falls away
		town.show(self, Vector2(0, size.y * 0.72 + up * 190.0 - 30.0))
		# the tower
		var gap_ := 64.0
		var low_ := fmod(up * 3600.0, gap_ * 4.0) - gap_ * 4.0
		var top_ := maxf(c.y - 60 - (1.0 - up) * 3600.0, 0.0)
		while low_ < minf(ground, size.y):
			tower.stand(self, Vector2(c.x, low_ + gap_ * 4.0), Rect2(c.x - 90, top_, 180, minf(ground + 6.0, size.y) - top_))
			low_ += gap_ * 4.0
		if ground < size.y: hill.show(self, Vector2(0, ground - 14.0))
		var top := c.y - 60 - (1.0 - up) * 3600.0
		if top > -80:
			var lit := ended and up >= 1.0
			if lit:
				for i in 6:
					draw_circle(Vector2(c.x, top - 26), 220.0 - i * 34, Color(1.0, 0.3, 0.25, 0.07))
			Solid.stand(self, "bulb %s" % lit, Vector2(c.x, top), 1.0, func(k: Solid) -> void:
				k.draw_rect(Rect2(-66, -6, 132, 8), Color("8a3028"))
				k.m.cyl(Vector3(0, 0.05, -0.05), 0.2, 0.17, 0.12, Color("4a4a52")).ball(Vector3(0, 0.42, -0.05), Vector3(0.3, 0.33, 0.3), Color("ff5a4a") if lit else Color("6a3a36"), 0, 0.9 if lit else 0.0, 12, 22), {"size": Vector2(170, 90), "yaw": 0.0})
		# him
		var hang := sin(t * 14.0) * 12.0 if slip > 0.0 else sin(rung * PI) * 5.0
		var lean := side * 16.0 if wind > 0.0 and wind < 1.9 else 0.0
		var b := Vector2(c.x + hang, c.y + 20)
		var arm := sin(rung * PI) * 16.0
		Dolls.draw(self, "Norb", b + Vector2(0, 66), 0.9, {"turn": 180.0, "left": b + Vector2(-13, -50 - arm), "right": b + Vector2(13, -50 + arm), "knee": sin(rung * PI) * 0.7, "bend": Vector3(0, 0, lean * 0.012), "walk": 0.0})
		if bird > 0.0:
			var off_ := 0.99 - bird if bird < 1.0 else 0.0
			var p := c + Vector2(off_ * 700.0, -84 - off_ * 520.0)
			var flap := roundi(sin(t * 40.0) * 2.0) if bird < 1.0 else 9
			Solid.stand(self, "bird %d" % flap, p + Vector2(0, 20), 1.0, _bird.bind(flap), {"size": Vector2(130, 90), "yaw": -20.0})
		if wind > 0.0:
			for i in 14:
				var y := fmod(i * 67.0, size.y)
				var x := fposmod((t * 1500.0 + i * 211.0) * side, size.x + 300.0) - 150.0
				draw_line(Vector2(x, y), Vector2(x + 120, y), Color(1, 1, 1, 0.25 if wind < 1.9 else 0.1), 3)
		text(Vector2(40, 60), "THE BULB ON WPUD HILL", 32, UI.GREEN, Kit.bold)
		text(Vector2(40, 92), "%d of 140 feet" % int(up * 140), 24, UI.TEXT)
		var go := wind <= 0.0
		draw_rect(Rect2(c.x - 230, size.y - 70, 460, 44), Color(0, 0, 0, 0.7))
		middle(Vector2(c.x, size.y - 40), ("%s: shoo, politely" % Controls.key("use") if bird >= 1.0 else "%s: climb" % Controls.key("move")) if go else "STOP CLIMBING. HOLD ON TO THE TOWER.", 26, UI.TEXT if go else Color("ff8a6a"))
		if said_t > 0.0:
			shout(Vector2(c.x, c.y - 150), said, 36, UI.AMBER, Kit.title)
