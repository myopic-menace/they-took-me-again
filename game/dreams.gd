class_name Dreams
## What happens when he goes to bed. Eight dreams, one after another, and then whichever he likes.
## Each is a few stops on an island of its own (places10.gd). While one is on, `on` is its id.

const LIST := [
	{"id": "agree", "title": "The One Where Everybody Agrees", "goal": "Find somebody who'll argue", "sub": "They've all gone quiet. They're nodding.",
		"start": [["Norb", "It's Maple Street. Somebody's put the rest of it away."]],
		"stops": [
			{"at": "@Sheriff Buckley", "talk": [["Sheriff Buckley", "Norbert. I've looked into it. It wasn't swamp gas."], ["Norb", "...What?"], ["Sheriff Buckley", "It was never swamp gas. Here. Have my badge."], ["Norb", "I don't WANT the badge. I want you to say gas."]]},
			{"at": "@Mrs. Hendershot", "talk": [["Mrs. Hendershot", "I've burned the log, dear. You were right the whole time."], ["Norb", "You BURNED it? What am I going to do without the log?"]]},
			{"at": "@Ms. Quill", "talk": [["Ms. Quill", "We've moved you to Nonfiction."], ["Norb", "Which shelf?"], ["Ms. Quill", "All of them."]]},
			{"at": "@Brad", "talk": [["Brad", "You were right, man. About everything. I've got nothing."], ["Norb", "Say it's a hologram."], ["Brad", "Whatever you think."], ["Norb", "SAY it's a HOLOGRAM, BRAD."]],
				"ask": [["\"The sky's a hat.\"", "Brad", "Great point."], ["\"Birds are a kind of fish.\"", "Brad", "Wow. So true."], ["\"I'm wrong about ALL of it.\"", "Brad", "If you say so. You'd know."]],
				"then": [["Norb", "This is it. This is the bad place. It's got parking."], ["Brad", "...Nice fedora, though."], ["Norb", "..."], ["Norb", "It's a trilby."], ["Brad", "Is it?"], ["Norb", "It IS! The brim's NARROW! Oh, thank you. Oh, thank you, Brad."]]}],
		"wake": "Somebody tell me I'm wrong. QUICK.", "journal": "Everybody agreed with me. It was the worst night of my life."},

	{"id": "tender", "title": "The One With The King", "goal": "Go before the throne", "sub": "It smells amazing in here. Don't say so.",
		"start": [["Norb", "It's a throne room. It's warm. It's got a CRUNCH to it."]],
		"stops": [
			{"at": "dreamcourt", "talk": [["Norb", "Breaded dinosaurs. Standing up. They're not for dipping. They're bowing."]]},
			{"at": "dreamking", "talk": [["The Tender King", "KNEEL, EATER."], ["Norb", "I can't, sir. I'd never get back up."], ["The Tender King", "FOUR THOUSAND OF MY PEOPLE. WHY?"]],
				"ask": [["\"It's the crunch.\"", "The Tender King", "...THAT IS FAIR. WE WORK VERY HARD ON THE CRUNCH."], ["\"You never let me down.\"", "The Tender King", "NOT ONCE? NOT EVEN THE FROZEN ONES?"], ["\"I was lonely, and it was Tuesday.\"", "The Tender King", "...IT IS SO OFTEN TUESDAY."]],
				"then": [["Norb", "You're always warm. And you never ask me how work's going."], ["The Tender King", "WE DO NOT KNOW WHAT WORK IS."], ["Norb", "NOBODY DOES!"], ["The Tender King", "CHOOSE YOUR SAUCE. IT SHALL BE YOUR NAME."]]},
			{"at": "dreammoat", "talk": [["Norb", "Three pools. No lifeguard."]],
				"ask": [["Honey mustard", "The Tender King", "ARISE, SIR HONEY MUSTARD."], ["Barbecue", "The Tender King", "ARISE, NORBERT THE SMOKY."], ["Nothing. Plain. As nature intended", "The Tender King", "...THE PLAIN ONE. HE WAS FORETOLD."]],
				"then": [["Norb", "I've got a title. I've got to put that on my mailbox."], ["The Tender King", "GO NOW. AND NORBERT? ...EAT A VEGETABLE. ONCE."], ["Norb", "I don't take orders from a snack."]]}],
		"wake": "I'm hungry. I'm conflicted. But I'm hungry.", "journal": "I was knighted by a chicken tender. I had him for lunch. He'd have wanted that."},

	{"id": "tiny", "title": "The One Where I'm An Inch Tall", "goal": "Get off the kitchen counter", "sub": "Everything's enormous. Or I've finally been folded.",
		"start": [["Norb", "That's a spoon. That's a spoon the size of a canoe."]],
		"stops": [
			{"at": "dreammug", "talk": [["Norb", "\"WORLD'S OKAYEST SON.\" It's forty feet tall. And I'm STILL only okayest."]]},
			{"at": "dreamcrumb", "talk": [["The Crumb", "You're new. Which toast are you off?"], ["Norb", "I'm not a crumb. I'm a man."], ["The Crumb", "That's what I said. Day one."], ["Norb", "What do you do up here?"], ["The Crumb", "We wait for The Cloth."], ["Norb", "What's The Cloth?"],
				["Mom", "Norbert? I'm just going to give this counter a wipe!"], ["The Crumb", "...It's been an honor."], ["Norb", "MOTHER! I'M BY THE JAM!"]]},
			{"at": "dreamtoaster", "talk": [["Norb", "The toaster. It goes up. That's all I need. I need up. What's it set to?"]],
				"ask": [["One", "Norb", "Barely warm. That's my whole SOCIAL life."], ["Three", "Norb", "Medium. Nobody's ever been hurt by medium."], ["\"Bagel\"", "Norb", "I don't know what \"bagel\" does. Nobody knows what \"bagel\" does."]],
				"then": [["Norb", "Three. Two. One. I REGRET THE HAT."], [null, "boom"]]}],
		"wake": "DING.", "journal": "I was an inch tall. Mom nearly vacuumed me up."},

	{"id": "gnomes", "title": "The One With The Tenth Gnome", "goal": "Sit down by the fire", "sub": "There are nine of them, and ten logs' worth of quiet.",
		"start": [["Norb", "Nine of them. Around a fire. And they've saved a seat."]],
		"stops": [
			{"at": "dreamgnome", "talk": [["The First Gnome", "You're late, Tenth."], ["Norb", "I'm not a gnome."], ["The First Gnome", "How tall are you?"], ["Norb", "It depends on the hat."], ["The First Gnome", "That's what a gnome would say."], ["Norb", "What do you all do? Staring at the sky all day?"], ["The First Gnome", "We're watching."], ["Norb", "For WHAT?"], ["The First Gnome", "We were hoping YOU knew."]]},
			{"at": "dreamlog", "talk": [["Norb", "It's got my name on it. It's a very small log."]],
				"ask": [["Look up too", "The First Gnome", "There. You're doing it."], ["Ask what they've seen so far", "The First Gnome", "A bird. In 1986. We still talk about it."], ["Offer them a tender", "The First Gnome", "We don't eat. We're concrete. ...Leave it on the log."]],
				"then": [["Norb", "Nothing's happening."], ["The First Gnome", "No."], ["Norb", "...It's nice."], ["The First Gnome", "It's VERY nice."]]}],
		"wake": "I think I've been promoted.", "journal": "There's a tenth gnome. It's me. The hours are terrible, but nobody talks."},

	{"id": "hats", "title": "The One In Court", "goal": "Hear the charges", "sub": "All rise. Some of them can't. They're hats.",
		"start": [["Norb", "It's a courtroom. Everybody in it's a hat. ...I've had this dream. I usually WIN it."]],
		"stops": [
			{"at": "dreamjury", "talk": [["Norb", "Twelve hats. There's a traffic cone. There's a bucket. This jury's been rigged."]]},
			{"at": "dreamjudge", "talk": [["The Judge", "Norbert Plunkett. Thirty four years. One head. And you've never once had us cleaned."], ["Norb", "Objection."], ["The Judge", "To WHAT?"], ["Norb", "I don't know. I've just always wanted to say it."], ["The Judge", "How do you plead?"]],
				"ask": [["\"Not guilty.\"", "The Judge", "The band's given evidence, Norbert. The band."], ["\"It's called PATINA.\"", "The Judge", "It's called soup."], ["\"You can't wash felt!\"", "The Judge", "There are brushes. There are people who care."]],
				"then": [["Norb", "I love you. All of you. I talk to you more than I talk to people."], ["The Judge", "We know. We're on your head."], ["The Judge", "The sentence is one gentle brush. Every Sunday."], ["Norb", "For how long?"], ["The Judge", "LIFE."]]}],
		"wake": "Where's my lint roller? WHERE'S MY LINT ROLLER?", "journal": "Found guilty by twelve hats and a bucket. The bucket wept."},

	{"id": "school", "title": "The One At The Reunion", "goal": "Find somebody you know", "sub": "It's the school gym. It still smells like dodgeball.",
		"start": [["Norb", "Oh no. Oh, no. It's the gym. And I'm in my pajamas."]],
		"stops": [
			{"at": "dreamcrowd", "talk": [["Norb", "They're all mannequins. They've got name tags. \"HELLO. I'M DOING REALLY WELL.\""]]},
			{"at": "dreampants", "talk": [["My Pants", "Thank you. Thank you all for coming."], ["Norb", "Those are my pants."], ["My Pants", "And there he is, everybody. Look what he came in."], ["Norb", "You were in the WASH!"], ["My Pants", "So, Norbert. What have you been doing, all these years?"]],
				"ask": [["\"I've been busy.\"", "My Pants", "Busy! He's got a CORKBOARD!"], ["\"I've been to space.\"", "My Pants", "Well. That's better than Kyle. Kyle does gutters."], ["\"I've been fine, thank you.\"", "My Pants", "...You know what? You have, actually."]],
				"then": [["My Pants", "I've been around those legs for nine years, ladies and gentlemen. He's walked further this month than he did in the whole of 2011."], ["Norb", "...You counted?"], ["My Pants", "It's all I do. I'm pants."], ["My Pants", "He's got terrible pockets. But he's all right."], ["Norb", "...Thank you, pants."]]}],
		"wake": "I need to buy those pants something nice.", "journal": "My pants gave a speech. They've got better posture without me."},

	{"id": "forum", "title": "The One With One View", "goal": "Find out who's been reading", "sub": "It's The Forum. It's got chairs. Forty one thousand chairs.",
		"start": [["Norb", "It's The Forum. It's a place. And there's nobody in it. ...That's about right."]],
		"stops": [
			{"at": "@First Guy", "talk": [["First Guy", "First!"], ["Norb", "First at WHAT?"], ["First Guy", "..."], ["First Guy", "Nobody's ever asked."]]},
			{"at": "@Source Guy", "talk": [["Source Guy", "Source?"], ["Norb", "I'm STANDING here."], ["Source Guy", "That's anecdotal."]]},
			{"at": "@The Lurker", "talk": [["The Lurker", "Oh. Hi. You can SEE me?"], ["Norb", "How long have you been back here?"], ["The Lurker", "Eleven years. I've read all of yours. Even the one about the kettle."], ["Norb", "NOBODY read the one about the kettle."], ["The Lurker", "I read it twice."], ["Norb", "Then why didn't you ever say anything?"],
				["The Lurker", "I didn't have anything to add. I just liked knowing somebody else was up."], ["Norb", "..."]],
				"ask": [["\"What's your name?\"", "The Lurker", "It's just a number. All the words were taken."], ["\"You should post.\"", "The Lurker", "I've got a draft. It's been a draft since 2012. It says \"same\"."], ["\"Same time tomorrow?\"", "The Lurker", "I'll be here. You won't know. But I'll be here."]]}],
		"wake": "One view. There was always one view.", "journal": "It was never zero replies. It was one person, being shy."},

	{"id": "chair", "title": "The One With My Chair", "goal": "See what's through the door", "sub": "There's no hurry. There's never been any hurry.",
		"start": [["Norb", "It's my chair. It's just... out here. And somebody's left a door open."]],
		"stops": [
			{"at": "dreamchair", "talk": [["My Chair", "There he is. Sit down. You look tired."], ["Norb", "I'm asleep."], ["My Chair", "I know. You're dribbling on my cousin."], ["Norb", "Are you going to make a speech? Everything makes a speech."], ["My Chair", "I'm a chair, Norbert. I've only got one thing to say. ...My gas lift's going."], ["Norb", "Since WHEN?"], ["My Chair", "2014. I've been holding you up with willpower."]],
				"ask": [["\"I'll get you a new one.\"", "My Chair", "I don't want a new one. I want a rest."], ["\"Why didn't you say?\"", "My Chair", "You looked so comfy."], ["\"I'll never leave you.\"", "My Chair", "You went to SPACE, Norbert. I had a lovely week."]],
				"then": [["My Chair", "I like it when you go out. You come back with news."], ["My Chair", "Go on. There's somebody laughing through there. I'll keep it warm."]]},
			{"at": "dreamdoor", "talk": [["Norb", "It's lunch. I can smell lunch. There's a lot of people. They've left a gap at the table. It's got a coaster."], ["Norb", "...I'll be right back."], ["My Chair", "I know. You always are."]]}],
		"wake": "...Good morning, chair.", "journal": "My chair told me to go out. It's got my best interests at heart. It's got springs."},
]
const FOLK := {"agree": [["Sheriff Buckley", 4.0, 7.4, 40], ["Mrs. Hendershot", 14.2, 7.0, 320], ["Ms. Quill", 5.6, 10.4, 60], ["Brad", 13.4, 10.6, 300]], "forum": [["First Guy", 4.0, 3.5, 20], ["Source Guy", 14.6, 3.5, 340], ["The Lurker", 16.4, 10.8, 270]]}

static var on := "" # the dream he's in
static var stop := 0


static func dreamed() -> int:
	return LIST.filter(func(d: Dictionary) -> bool: return G.looked.has("dream_" + d.id)).size()


static func find(id: String) -> Dictionary:
	for d: Dictionary in LIST:
		if d.id == id:
			return d
	return {}


## What he should look at next, for the arrow.
static func at() -> String:
	var d := find(on)
	return d.stops[stop].at if not d.is_empty() and stop < d.stops.size() else ""


static func people(p: Place) -> void:
	var c := Places10.corner(LIST.find(find(on)))
	for q: Array in FOLK.get(on, []):
		p.person(q[0], c.x + q[1], c.y + q[2], q[3])


static var _lay := 2.0

static func bed(s: Story) -> void:
	var g := s.g
	if not s.cases_open():
		g.bark("Bed. Not now. History's happening.")
		return
	s.right = 0
	var l := ["Go to sleep. See who's in there", "No. Something might happen without me"]
	if Hours.whole(): l.insert(1, Hours.nap()[0])
	var i := await g.ask(l)
	s.right = -1
	g.hush()
	if i == 1 and l.size() == 3:
		await Hours.lie_down(g)
		return
	if i > 0:
		g.bark("I'll sleep when I'm right.")
		return
	var next := LIST.filter(func(d: Dictionary) -> bool: return not G.looked.has("dream_" + d.id))
	await sleep(s, (next[0] if not next.is_empty() else LIST.pick_random()).id)


static func sleep(s: Story, id: String) -> void:
	var g := s.g
	var d := find(id)
	g.lock()
	g.norb.position = Vector3(1.95, 0.5, 7.5)
	g.norb.turn(0.0, true)
	g.norb.pose = "lie"
	if G.flags.has("lt_told"): # he's got manners, and somebody to use them on
		await s.say("Norb", "Goodnight, Maurice.")
		await s.say("Maurice", "Goodnight, Norbert.")
		g.hush()
	_lay = 9.0 if Hours.dark(g.hour) else 2.0 # by day it's only a nap
	Sound.play("sleep")
	await g.wait(1.2)
	await g.ui.fade(1.0, 1.2)
	on = id
	stop = 0
	await g.go("dream", id, 180.0)
	if not g.robot:
		await g.ui.title("DREAM JOURNAL", d.title, 1.8)
	g.ui.fade(0.0, 0.8, Color("201838"))
	g.ui.goal(d.goal, d.sub)
	await s._case_talk(d.start)
	g.loose()


static func use(s: Story, id: String) -> void:
	var g := s.g
	var d := find(on)
	if d.is_empty() or id != at():
		var q: Dictionary = g.place.things[id]
		g.bark(q.look if q.look != "" else Fresh.of(["I'll get to that. It's a dream. It'll wait.", "It's just looking at me.", "Not yet. There's an ORDER to these things."]))
		return
	var t: Dictionary = d.stops[stop]
	if id.begins_with("@"):
		g.face(g.place.folk[id.substr(1)], g.norb)
	await s._case_talk(t.talk)
	if t.has("ask"):
		g.lock()
		var i := await g.ask(t.ask.map(func(a: Array) -> String: return a[0]))
		await s.say(t.ask[i][1], t.ask[i][2])
		g.hush()
		g.loose()
	if t.has("then"):
		await s._case_talk(t.then)
	stop += 1
	if stop < d.stops.size():
		return
	await wake(s, d)


static func wake(s: Story, d: Dictionary) -> void:
	var g := s.g
	g.lock()
	var first := not G.looked.has("dream_" + d.id)
	G.looked["dream_" + d.id] = 1
	on = ""
	await g.ui.fade(1.0, 0.5, Color("f0e8ff"))
	await g.go("basement", "room")
	Needs.slept(_lay)
	g.set_hour(14.0, true)
	G.nerve = 1.0
	g.norb.position = Vector3(1.95, 0.5, 7.5)
	g.norb.turn(0.0, true)
	g.norb.pose = "lie"
	g.ui.fade(0.0, 0.6)
	await g.wait(0.6)
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(Vector3(3.2, 0, 7.4))
	g.bark(d.wake)
	g.loose()
	g.ui.goal(s.now.get("goal", ""), s.now.get("sub", ""))
	Traits.learn("sit", 3.0)
	if first:
		Sound.play("clue")
		g.ui.toast("Dream journal, %d of %d" % [dreamed(), LIST.size()], d.journal, Color("c0a8ff"))
		if dreamed() == LIST.size():
			await g.wait(2.0)
			await s._new_hat("nightcap")
	G.save()
