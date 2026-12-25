class_name Noel
extends RefCounted
## SPOILERS. "The Claus File": a story of its own, on one night, from the title screen. It has its own saved game,
## and gives nothing away about the main one. Steps work as in story.gd. The places are in places11.gd.

const PATH := "user://claus.json"
## Who does whom. Nobody knows about anybody else. [who, for, what he wrote down, in their words]
const RING := [
	["Mom", "Sheriff Buckley", "\"It's a cushion. For somebody who nods off.\""],
	["Sheriff Buckley", "Wanda", "\"Slippers. On her feet all day. Forty pies don't bake themselves.\""],
	["Wanda", "Dot", "\"Earplugs. That door of hers goes BING. All night long.\""],
	["Dot", "Ms. Quill", "\"It's a sign. It lights up. It says SHHH.\""],
	["Ms. Quill", "Gus", "\"A book about towers. He's got a STACKING problem.\""],
	["Gus", "Regular Steve", "\"One lamp. Fella's only got the three.\""],
	["Regular Steve", "Mrs. Hendershot", "\"A SMALL STONE MAN. SHE HAS NINE. I GAVE HER ALL NINE.\""],
	["Mrs. Hendershot", "Norb", "\"It's for a fella who needs to get OUT more.\""]]
const ASKED := ["x_ida", "x_steve", "x_gus", "x_quill", "x_dot", "x_wanda", "x_cop"]

## What he thinks of the things that wait for the main story.
const SHUT := {"pc": "The forum's empty. They're all with their FAMILIES. All of them. At ONCE. ...Suspicious.", "radio": "Carols. On every frequency. It's a JAMMING signal.", "bed": "That's exactly what he WANTS.", "redphone": "The Tip Line's closed for the holiday. So's crime. ALLEGEDLY.",
	"cabinet": "Nine hundred files. Not one on HIM. Who took it?", "hatch": "Something's humming down there. It's \"Silent Night\".", "farmsign": "It's under a foot of snow. So's the sign.", "busstop": "No buses. The driver's HOME. With EGGNOG.", "scope": "It's cloudy. How CONVENIENT.",
	"up": "Not yet.", "down": "Not yet. I'm busy up HERE.", "cork": "One red string. It goes north.", "chart": "No chores today. It's in the Geneva Convention.", "mailbox": "It's frozen shut. I'll come back with a HAIR dryer."}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


func talk(l: Array) -> void:
	await s._case_talk(l)


func left() -> int:
	return ASKED.filter(func(k: String) -> bool: return not G.did(k)).size()


## Who's about, and what they've got on.
func folk() -> void:
	var p := g.place
	if G.place == "noelbase": return
	if G.place != "noel": return
	var id: String = s.now.id
	if id in ["x_mom", "x_trap"]:
		p.person("Mom", 12.6, 29.4, 180)
	elif id == "x_dinner":
		p.person("Mom", 16.4, 30.8, 90, "sit")
	elif id in ["x_out", "x_ask", "x_ring", "x_letter"]:
		p.person("Ida, claus", 11.6, 36.3, 180, "stand", "Mrs. Hendershot")
		if id == "x_out": return
		p.person("Steve, claus", 32.8, 36.0, 200, "stand", "Regular Steve")
		p.person("Gus, claus", 46.2, 35.6, 180, "stand", "Gus")
		p.person("Quill, claus", 4.6, 41.2, 90, "stand", "Ms. Quill")
		p.person("Dot, claus", 67.4, 36.6, 180, "stand", "Dot")
		p.person("Wanda, claus", 33.4, 62.4, 180, "stand", "Wanda")
		p.person("Buckley, claus", 14.6, 64.2, 180, "stand", "Sheriff Buckley")


func steps() -> Array:
	return [
	{"id": "x_wake", "place": "noelbase", "spot": "room", "hour": 21.0, "title": ["DECEMBER 24, 9 PM", "The Claus File"], "goal": "Open the file on The Board", "sub": "There's a man. He's got a LIST.", "at": "cork", "need": ["x_filed"],
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.2)
			await g.wait(0.8)
			await say("Norb", "December twenty fourth. Nine PM. The town thinks it's a holiday.")
			await say("Norb", "I think it's the longest running home invasion in HISTORY.")
			await say("Mom", "NORBERT! Come up and help me with the stockings!")
			await say("Norb", "In a MINUTE, Mom! I'm EXPOSING somebody!")
			g.hush()
			g.loose(),
		"on": {"cork": func() -> void:
			g.lock()
			await say("Norb", "Subject: Claus, S. Also known as Nick. Also known as Kris. Also known as FATHER. Whose?")
			await say("Norb", "He sees you when you're sleeping. He knows when you're awake. That's not a song. That's a CONFESSION.")
			await say("Norb", "One suit. One night. Two billion homes. No warrant.")
			var i := await g.ask(["\"And what does he TAKE?\"", "\"And who FUNDS him?\"", "\"And nobody's ever checked his BAG.\""])
			await say("Norb", ["Cookies. He takes the cookies. He's building up to something.", "Follow the carrots. They all lead NORTH.", "It goes in full. It comes out full. That's not a bag. That's a DOOR."][i])
			await say("Norb", "Thirty eight years I've been asleep when he came. That's not bad luck. That's WARM MILK.")
			await say("Norb", "Not tonight. Tonight I catch him.")
			g.hush()
			g.loose()
			s.done("x_filed"),
		"up": func() -> void: g.bark("Not yet. I need to go over the FILE. It's on The Board."),
		"noeltree": func() -> void: g.bark("My tree. It's eleven inches tall. The star's a satellite. It's REALISTIC."),
		"bed": func() -> void: g.bark("That's exactly what he WANTS.")}},

	{"id": "x_mom", "place": "noelbase", "back": "room", "goal": "See what Mom wants", "sub": "Up the stairs. She's doing stockings.", "need": ["x_hung"], "cast": folk,
		"at": func() -> String: return "up" if G.place == "noelbase" else "noel:@Mom",
		"on": {"up": func() -> void: await up(), "down": func() -> void: await down(), "@Mom": func() -> void:
			g.lock()
			await say("Mom", "There he is! Pass me that one, hon. Mind the cushion.")
			await say("Norb", "Why are you KNITTING? It's nine o'clock at night.")
			await say("Mom", "Oh, it's nothing. It's for... nothing. Look at my stockings!")
			await say("Norb", "Norbert. Commander Biscuits. Norbert's radio. ...Where's yours?")
			await say("Mom", "Mine? Oh, he doesn't do mine, hon.")
			await say("Norb", "What do you MEAN he doesn't do yours?")
			await say("Mom", "He's a busy man. He does so many. I expect I got missed off.")
			await say("Norb", "For how LONG?")
			await say("Mom", "It doesn't matter! Now, I've left out two cookies and a glass of milk. You be NICE to him.")
			await say("Norb", "Oh, I'll be nice. I'll be nice and AWAKE.")
			await say("Mom", "Bed by ten, Norbert.")
			g.hush()
			g.loose()
			s.done("x_hung")}},

	{"id": "x_trap", "place": "noel", "back": "living", "goal": "Set the trap", "need": ["x_bait", "x_flour", "x_bell"], "cast": folk,
		"sub": "Bait on the coffee table. Flour on the hearth. A bell on the tree.",
		"at": func() -> String: return "noelplate" if not G.did("x_bait") else "hearth" if not G.did("x_flour") else "bigtree",
		"goals": [["x_bait", "Swap the bait", "The plate on the coffee table. Nobody's crossing a WORLD for a cookie."], ["x_flour", "Flour the hearth", "He'll leave prints. Or he'll leave a CAKE."], ["x_bell", "Rig the tree", "One bell. One string. One GENIUS."]],
		"on": {"noelplate": func() -> void:
			if G.did("x_bait"):
				g.bark("Nine tenders. Ranch on the side. Nobody could walk past that. I've walked past it twice. I've got it down to nine.")
				return
			await talk([["Norb", "Two cookies. AMATEUR bait."], ["Norb", "This man's had two billion cookies. You know what he HASN'T had? Something hot."], ["Mom", "Are those my good tenders?"], ["Norb", "It's a STING, Mom."], ["Mom", "Well, put a napkin out, then."]])
			g.place.remove("noelplate")
			g.place.put("tenderplate", 11.0, 30.3, 0, {}, Places.u("noelplate", "The bait", "", {"free": true, "y": 0.44}))
			s.done("x_bait"),
		"hearth": func() -> void:
			if G.did("x_flour"):
				g.bark("Flour. A perfect, unbroken field of it. It's the most cooking I've ever done.")
				return
			await talk([["Norb", "Flour. All over the hearth. He comes down, he steps out, and I've got a shoe size."], ["Mom", "Who's going to clean that up?"], ["Norb", "The FBI."]])
			g.place.put("flour", 12.55, 29.25, 0, {}, {"free": true})
			s.done("x_flour"),
		"bigtree": func() -> void:
			if G.did("x_bell"):
				g.bark("Touch a branch and it rings. I've touched four. It works.")
				return
			await talk([["Norb", "One bell. One string. If he so much as LOOKS at a present, I'll know."], ["Mom", "That's my good button thread."], ["Norb", "It's my good TRAP."], ["Mom", "Night, hon. Don't stay up. He won't come if you're awake."], ["Norb", "...That's EXACTLY what his people would say."]])
			s.done("x_bell"),
		"@Mom": func() -> void: await talk([["Mom", "I always leave him a note as well. Just to say thank you."], ["Norb", "You THANK him? He's got a KEY to our CHIMNEY."]]),
		"down": func() -> void: g.bark("The trap's up here. I'm not going down until it's SET.")}},

	{"id": "x_wait", "place": "noel", "back": "living", "hour": 23.5, "mom_away": true, "goal": "Hide behind the armchair", "sub": "And stay AWAKE. It's only until morning.", "at": "momchair", "need": ["x_waited"],
		"on": {"momchair": func() -> void:
			g.lock()
			await say("Norb", "I sat in this chair once. We don't talk about it. Nobody said anything about BEHIND it.")
			g.hush()
			g.norb.pose = "sneak"
			await g.play(Awake.new())
			await say("Norb", "Two fifty nine. Easy. I'm not even tired. I could do this all... all...")
			g.hush()
			await g.ui.fade(1.0, 1.4)
			Sound.play("sleep")
			await g.wait(1.6)
			Sound.play("thump")
			await g.wait(0.9)
			Sound.play("ding")
			await g.wait(0.5)
			g.place.remove("noelplate")
			g.place.put("emptyplate", 11.0, 30.3, 0, {}, Places.u("noelplate", "The plate", "Nine tenders. GONE. He's wiped it. With the NAPKIN. What kind of MONSTER.", {"free": true, "y": 0.44}))
			g.place.put("bootprints", 12.4, 30.4, 0, {"n": 5}, {"free": true})
			g.place.put("present", 13.2, 30.5, 20, {"c": "8a3a5a", "c2": "e8c84a"}, Places.u("mygift", "A present", "\"TO: NORBERT. FROM: S.\" It's not a present. It's EVIDENCE."))
			g.set_hour(3.0, true)
			await g.ui.fade(0.0, 0.3)
			await say("Norb", "AHA! I'm AWAKE! I was RESTING my...")
			await say("Norb", "The bell. The flour. THE TENDERS!")
			await say("Norb", "Nine! He ate NINE! In the time it takes to BLINK!")
			await say("Norb", "Boot prints. Out of the hearth. Around the table. And straight out of the FRONT DOOR.")
			await say("Norb", "...You came down the chimney, and you left by the DOOR? You could have used the door the WHOLE TIME?")
			g.norb.pose = "stand"
			g.hush()
			g.loose()
			s.done("x_waited"),
		"down": func() -> void: g.bark("No. Tonight I'm sleeping up here. NOT sleeping. NOT sleeping up here.")}},

	{"id": "x_out", "place": "noel", "back": "living", "hour": 3.0, "goal": "Follow the prints", "sub": "Out of the front door. They're still WARM. Probably.", "at": "@Mrs. Hendershot", "need": ["x_ida"], "cast": folk,
		"on": {"@Mrs. Hendershot": func() -> void:
			g.lock()
			await say("Norb", "FREEZE! Hands where I can see them! Hoof it and I'll... Mrs. HENDERSHOT?")
			await say("Mrs. Hendershot", "Good evening, Norbert.")
			await say("Norb", "Why've you got a BEARD?")
			await say("Mrs. Hendershot", "It's cold.")
			await say("Norb", "Why's it on ELASTIC?")
			await say("Mrs. Hendershot", "...All right. All right! It's me. I'm him. There's no such man, there's only ME.")
			await say("Norb", "You did two billion houses? In SLIPPERS?")
			await say("Mrs. Hendershot", "One house. Thirty eight years. Just the one. Somebody has to, and nobody else would.")
			await say("Norb", "Whose?")
			await say("Mrs. Hendershot", "I can't tell you that. It's a fella who needs to get OUT more.")
			await say("Norb", "Poor guy.")
			await say("Mrs. Hendershot", "Yes.")
			await say("Norb", "And the TENDERS?")
			await say("Mrs. Hendershot", "What tenders? I had one cookie in 1997 and I've regretted it since.")
			await say("Norb", "Hang on. If you're right HERE... who's THAT? In my notes it says ONE suspect. There's a beard over THERE as well!")
			g.hush()
			g.loose()
			s.done("x_ida"),
		"down": func() -> void: g.bark("The trail's OUTSIDE. I don't say that often.")}},

	{"id": "x_ask", "place": "noel", "back": "porch", "hour": 3.3, "goal": "Question every Santa in town", "at": who, "need": ASKED, "cast": folk,
		"sub": "They're all over. They're all hiding from EACH OTHER.",
		"goals": [["x_steve", "Question every Santa in town", "There's one in Mrs. Hendershot's gnomes, next door. He's TALKING to them."], ["x_gus", "Question every Santa in town", "There's one with a COW, outside Steve's."], ["x_dot", "Question every Santa in town", "There's one at the library. She's up to something."], ["x_quill", "Question every Santa in town", "One's heading for the farm. West on Maple Street, just past my house."], ["x_wanda", "Question every Santa in town", "One's outside the Gulp 'n' Go. South, on Gravy Boulevard."], ["x_cop", "Question every Santa in town", "One's stuck in the front of the diner."]],
		"on": {"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "Not a word, Norbert. I've got a REPUTATION."], ["Norb", "As WHAT?"], ["Mrs. Hendershot", "As a nosy old bat. I worked hard for it."]]),
		"@Regular Steve": func() -> void: await ask("x_steve", [["Regular Steve", "HO. HO. HO. I AM A NORMAL AMOUNT OF JOLLY."], ["Norb", "Steve, why are you Santa?"], ["Regular Steve", "I READ THAT IT IS MANDATORY."], ["Norb", "It's not MANDATORY. Who told you that?"], ["Regular Steve", "EVERY SONG."], ["Regular Steve", "EACH YEAR I BRING HER A SMALL STONE MAN. SHE HAS NINE. I GAVE HER ALL NINE."], ["Norb", "Those are from YOU? She thinks they're BREEDING."], ["Regular Steve", "PLEASE DO NOT TELL HER. SHE WAVES AT THEM. IT IS THE BEST PART OF MY YEAR."], ["Norb", "...Did you eat nine tenders?"], ["Regular Steve", "I ATE NINE BATTERIES."]], [["Regular Steve", "THE BEARD IS A MOP. IT IS A NEW MOP."]]),
		"@Gus": func() -> void: await ask("x_gus", [["Gus", "Evenin'. You never saw me."], ["Norb", "Gus, you've got a cow in ANTLERS."], ["Gus", "She ain't happy about it neither."], ["Norb", "You're supposed to go down the CHIMNEY."], ["Gus", "Tried it with the cow. Once."], ["Gus", "It's a lamp. Fella's only got the three. First winter he come here, he stood at his window all night, lookin' at other folks' lights."], ["Gus", "So I bring him one. Every year. I figure he thinks they GROW there."], ["Norb", "And the tenders?"], ["Gus", "Son, I raise 'em. I can't look 'em in the breadcrumb."]], [["Gus", "Shh. She's asleep. She sleeps standin'. So do I."]]),
		"@Ms. Quill": func() -> void: await ask("x_quill", [["Ms. Quill", "Whisper, please. I'm at work."], ["Norb", "You're in a FIELD. It's three in the morning."], ["Ms. Quill", "Then you'll have no trouble whispering."], ["Ms. Quill", "It's a book about towers. He's got a STACKING problem. I thought, if he read up on it."], ["Norb", "Does he read them?"], ["Ms. Quill", "He returns them. In March. With a jar of cream on top. He thinks it's a very slow library."], ["Norb", "Did you eat my tenders?"], ["Ms. Quill", "There's no eating in the library."], ["Norb", "This is a FIELD."], ["Ms. Quill", "It's an outreach program."]], [["Ms. Quill", "Shh."]]),
		"@Dot": func() -> void: await ask("x_dot", [["Dot", "We're closed."], ["Norb", "Dot, you're in ANTLERS. You're climbing into the LIBRARY."], ["Dot", "I'm returning a book."], ["Norb", "It's got an EXTENSION CORD."], ["Dot", "...It's a sign. It lights up. It says SHHH. She's going to hate it. She's going to LOVE it."], ["Dot", "Last year I got her a bell with no clapper. She rang it for an HOUR."], ["Norb", "And who does YOU?"], ["Dot", "Nobody. I mean, him. The real one. I always get pie. And earplugs. I figure he's heard my door."], ["Norb", "Did HE eat nine tenders tonight?"], ["Dot", "I wouldn't touch a tender that's been out. I know what we do to ours."]], [["Dot", "You were never here. I was never here. The sign was ALWAYS here."]]),
		"@Wanda": func() -> void: await ask("x_wanda", [["Wanda", "Oh! Honey! I'm just... getting gas."], ["Norb", "You haven't got a CAR. You've got a SACK."], ["Wanda", "It's a big purse."], ["Wanda", "Earplugs. That's all. That door of hers goes BING. All night long. I can hear it from the diner. I thought, that poor girl."], ["Wanda", "And a pie. You can't just give somebody earplugs, hon. It looks like you're saying something."], ["Norb", "Pie number FORTY?"], ["Wanda", "Don't you start."], ["Norb", "Did you eat my tenders?"], ["Wanda", "I'm a cook, baby. I haven't sat down to eat since 1988."]], [["Wanda", "Go on home. It's freezing. You're in SHORTS."]]),
		"@Sheriff Buckley": func() -> void: await ask("x_cop", [["Sheriff Buckley", "Evening, son. Nothing to see here."], ["Norb", "You're STUCK. In the diner."], ["Sheriff Buckley", "It's a stakeout."], ["Norb", "You're Santa. You're breaking and ENTERING."], ["Sheriff Buckley", "I'm entering. I haven't broken anything. Apart from a rib."], ["Sheriff Buckley", "Slippers. She's on her feet all day. Forty pies don't bake themselves. I leave 'em by the stove. She tells folks it's elves."], ["Norb", "Who does YOURS, Sheriff?"], ["Sheriff Buckley", "The big fella. The real one. Every year. A little cushion. Hand knitted. Got my NAME on it."], ["Norb", "...Knitted?"], ["Sheriff Buckley", "I sleep on 'em all. Every shift. Never told a soul."], ["Norb", "And where were you at two fifty nine? When nine TENDERS went missing?"], ["Sheriff Buckley", "Here. I've been here since ELEVEN."]], [["Sheriff Buckley", "Give me a push, son. No. No! Other way. ...Leave me. I'm comfortable."]]),
		"down": func() -> void: g.bark("The trail's OUTSIDE.")}},

	{"id": "x_ring", "place": "noel", "back": "porch", "hour": 4.0, "goal": "Work it out on The Board", "sub": "Home. Down to the basement. He needs STRING for this.", "need": ["x_ringed"], "cast": folk,
		"at": func() -> String: return "noelbase:cork" if G.place == "noelbase" else "down",
		"on": {"up": func() -> void: await up(), "down": func() -> void: await down(), "cork": func() -> void:
			g.lock()
			await say("Norb", "Seven Santas. Every one of them thinks they're the ONLY one. And every one of them GETS something. From \"the real one\".")
			await say("Norb", "Somebody's knitting for the Sheriff. Somebody's baking for Dot. It's not a man. It's a CHAIN.")
			g.hush()
			await g.play(Ring.new())
			await say("Norb", "Mom does the Sheriff. The Sheriff does Wanda. Wanda does Dot. Dot does Quill. Quill does Gus. Gus does Steve. Steve does Mrs. Hendershot.")
			await say("Norb", "And Mrs. Hendershot does... \"a fella who needs to get out more\".")
			await say("Norb", "...")
			await say("Norb", "HEY.")
			await say("Norb", "Thirty eight years. She's been outside my window for thirty eight years with a pair of BINOCULARS. She was making a LIST.")
			await say("Norb", "Fine. So it's a circle. Everybody does one, and everybody gets one. Eight people, and me makes nine. So it goes all the way around, and back to...")
			await say("Norb", "No. It doesn't. There's a gap. Nobody's got Mom.")
			await say("Norb", "Who's not doing their ONE? Who's sitting at the end of the line, getting a present every year, and not passing it ON? What kind of a selfish, lazy...")
			await say("Norb", "...")
			await say("Norb", "Oh.")
			await say("Norb", "It's me. I'm the gap.")
			g.hush()
			g.loose()
			s.done("x_ringed")}},

	{"id": "x_letter", "place": "noelbase", "back": "room", "hour": 4.3, "goal": "Find out what Mom wants", "need": ["x_read"], "cast": folk,
		"sub": "He knows the plates of every van in the county. He doesn't know THIS.",
		"at": func() -> String: return "up" if G.place == "noelbase" else "noel:mailbox",
		"goals": [["x_read", "Find out what Mom wants", "She writes to him every year. There's a letter in the mailbox, out front."]],
		"on": {"up": func() -> void: await up(), "down": func() -> void: await down(), "mailbox": func() -> void:
			g.lock()
			await say("Norb", "Bills. Coupons. And... \"SANTA. THE NORTH POLE.\" RETURNED. \"INSUFFICIENT ADDRESS.\" That's Mom's writing.")
			await say("Norb", "There's LOADS of them. There's one for every year.")
			await say("Norb", "I shouldn't. It's private. It's a federal CRIME. ...I'm already wanted.")
			await say("Mom", "\"Dear Santa. It's Barb. Nothing for me, thank you. I've got everything.\"")
			await say("Mom", "\"But if you've got a minute. My boy's downstairs. He's working on something very important. I don't like to bother him.\"")
			await say("Mom", "\"If he could come up for dinner. Just the once. At the table. I'd do the good plates.\"")
			await say("Mom", "\"P.S. No hat.\"")
			await say("Norb", "...")
			await say("Norb", "No HAT?")
			await say("Norb", "It's the same letter. Every year. It's the same LETTER.")
			await say("Norb", "\"P.S. No hat.\" She's underlined it. In 2009 she underlined it TWICE.")
			await say("Norb", "...Okay. Okay! I can do this. I've got four hours, no money, and a roll of tape.")
			g.hush()
			g.loose()
			s.done("x_read"),
		"@Mrs. Hendershot": func() -> void: await talk([["Norb", "It's ME. I'm the FELLA."], ["Mrs. Hendershot", "Took you long enough."], ["Norb", "You gave me a TELESCOPE. When I was nine. You gave me SOCKS. You gave me the RADIO."], ["Mrs. Hendershot", "You looked bored."], ["Norb", "...What does my mom want for Christmas?"], ["Mrs. Hendershot", "Well, I don't read people's MAIL, Norbert."], ["Mrs. Hendershot", "...But it's in your mailbox."]])}},

	{"id": "x_wrap", "place": "noelbase", "spot": "room", "hour": 4.7, "goal": "Make the present, and wrap it", "sub": "The workbench, in the laundry. How hard can it be?", "at": "workbench", "need": ["x_wrapped"],
		"on": {"up": func() -> void: g.bark("Not without a PRESENT."), "workbench": func() -> void:
			g.lock()
			await say("Norb", "\"This coupon is good for one dinner. Upstairs. With your son. No expiry date.\"")
			await say("Norb", "\"P.S. ...\" Come on. You can write it. It's two words.")
			await say("Norb", "\"P.S. No hat.\"")
			await say("Norb", "There. I've gone cold all over.")
			g.hush()
			var how: float = await g.play(Wrap.new())
			await say("Norb", "It's perfect. It's got corners. It's got ELEVEN corners." if how > 0.7 else "It looks like it's been in a crash. But it was a FESTIVE crash.")
			await say("Norb", "Now. Do I just put it in her stocking? No. Anybody could do that. If I'm doing this, I'm doing it PROPERLY.")
			await say("Norb", "I'm going down that CHIMNEY.")
			g.hush()
			g.loose()
			G.looks.hat = "santa"
			g.dress("hat", "santa")
			s.done("x_wrapped")}},

	{"id": "x_roof", "place": "noelroof", "spot": "ladder", "hour": 5.0, "title": ["DECEMBER 25, 5 AM", "The Roof"], "goal": "Go down the chimney", "sub": "It's a proven method. By ONE guy.", "at": "chimney", "need": ["x_down"],
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.2)
			await g.wait(1.0)
			await say("Norb", "It's high. It's really high. It's a BUNGALOW. Why's it so HIGH?")
			await say("Norb", "...Huh. You can see the whole town. Everybody's got a light on.")
			g.hush()
			g.loose(),
		"on": {"dishy": func() -> void: g.bark("My backup dish. Mom thinks it's a WOK. It was a wok."),
		"weathercock": func() -> void: g.bark("It's pointing north. OF COURSE it is."),
		"roofladder": func() -> void: g.bark("No. I came up here to go DOWN. The other way down."),
		"chimney": func() -> void:
			g.lock()
			await say("Norb", "Okay. In I go. Feet first. Like a letter.")
			var i := await g.ask(["Breathe in", "Take the coat off", "Think thin thoughts"])
			await say("Norb", ["In. In. IN. That's it. That's all the in there IS.", "It's under the coat as well. It's ME. I'm the coat.", "Celery. Celery. A photo of some celery."][i])
			g.hush()
			await g.play(Chimney.new())
			g.loose()
			s.done("x_down")},
		"after": func() -> void:
			g.lock()
			await g.go("noel", "hearthside", 0.0)
			G.looks.hat = "santa"
			g.set_hour(5.3, true)
			g.ui.fade(0.0, 0.4)
			Sound.music("silent")
			Sound.play("thump")
			g.norb.pose = "lie"
			await g.wait(1.0)
			g.norb.pose = "stand"
			await say("Norb", "Nailed it. I can't see, I'm covered in SOOT, and there's a BIRD in my shirt.")
			g.hush()
			g.loose()},

	{"id": "x_fill", "place": "noel", "back": "hearthside", "hour": 5.3, "goal": "Hang up a stocking for Mom", "sub": "There's a space at the end. There's always been a space.", "at": "gapsock", "need": ["x_filled"], "mom_away": true,
		"on": {"gapsock": func() -> void:
			g.lock()
			await say("Norb", "She hasn't even got a stocking. There's just a NAIL.")
			await say("Norb", "...She put the nail up. Every year. And then she didn't say anything.")
			await say("Norb", "One sock. Mine. Left foot. It's clean. It's the clean ONE.")
			Sound.play("item")
			g.place.remove("gapsock")
			g.place.put("stocking", 13.25, 28.1, 0, {"c": "e8e4d8", "who": "MOM", "full": 1}, Places.u("gapsock", "Mom's stocking", "", {"free": true}))
			await g.wait(0.6)
			await say("Mom", "...Hello? Is somebody there?")
			await say("Norb", "...")
			var i := await g.ask(["\"Ho ho ho\"", "\"It's just Norbert, Mom\"", "Hold very still, like a coat rack"])
			await say("Norb", ["Ho. Ho. ...Ho.", "It's just Norb... HO HO HO. It's just HO HO HO.", "..."][i])
			await say("Mom", "...Is it YOU?")
			if i == 2: await say("Norb", "...Ho.")
			await say("Mom", "Well! I won't look. I know I'm not supposed to look. You must be frozen, you poor thing. Wipe your feet!")
			await say("Mom", "...Thank you for doing my Norbert. Every year. He pretends he doesn't notice. He keeps ALL of it.")
			await say("Norb", "...")
			await say("Mom", "Night, Santa.")
			await say("Norb", "Night, B... Barb.")
			g.hush()
			g.loose()
			s.done("x_filled"),
		"down": func() -> void: g.bark("Not yet. There's a nail.")}},

	{"id": "x_dinner", "place": "noel", "spot": "doorway", "hour": 19.6, "title": ["DECEMBER 25, 7:30 PM", "No Hat"], "goal": "Sit down at the table", "sub": "She's done the good plates.", "at": "table", "need": ["x_sat"], "cast": folk, "turn": 90.0,
		"run": func() -> void:
			G.looks.hat = "none"
			g.dress("hat", "none")
			Sound.music("silent")
			g.ui.fade(0.0, 1.2),
		"on": {"down": func() -> void: g.bark("No. It's dinner. I'm UPSTAIRS. I signed something."),
		"@Mom": func() -> void: await sit(),
		"table": func() -> void: await sit()}},

	{"id": "x_last", "place": "noel", "spot": "living", "hour": 22.0, "turn": 180.0, "goal": "Open the present from \"S.\"", "need": ["x_opened", "x_look"], "mom_away": true,
		"sub": "It's not evidence any more. It's just his.",
		"at": func() -> String: return "mygift" if not G.did("x_opened") else "hearth",
		"goals": [["x_opened", "Open the present from \"S.\"", "It's not evidence any more. It's just his."], ["x_look", "Look at the hearth", "Something's BOTHERING him."]],
		"run": func() -> void:
			if not g.place.things.has("mygift"):
				g.place.put("present", 13.2, 30.5, 20, {"c": "8a3a5a", "c2": "e8c84a"}, Places.u("mygift", "A present", ""))
			G.looks.hat = "fedora"
			g.dress("hat", "fedora"),
		"on": {"down": func() -> void: g.bark("In a minute. There's one present left."),
		"mygift": func() -> void:
			g.lock()
			await say("Norb", "\"TO: NORBERT. FROM: S.\" In fountain pen. Mrs. Hendershot, you're a TERRIBLE criminal.")
			Sound.play("item")
			await say("Norb", "It's... binoculars. They're HER binoculars. The old ones. There's a card.")
			await say("Mrs. Hendershot", "\"So you can wave back.\"")
			await say("Norb", "...")
			await say("Norb", "It's gone all BLURRY. It's the binoculars. They're CRYING.")
			await say("Norb", "...She's at her window. She's WAVING.")
			await say("Norb", "Case closed. There's no man. There's no bag. It's nine people in cheap beards, and not one of them told anybody. It's the best kept secret in Ohio, and I'm not going to SAY anything.")
			await say("Norb", "...That's never happened before.")
			await say("Norb", "Hang on.")
			await say("Norb", "Who ate the TENDERS?")
			g.hush()
			g.loose()
			s.done("x_opened"),
		"hearth": func() -> void:
			if not G.did("x_opened"):
				g.bark("Flour everywhere. There's a me-shaped hole in it.")
				return
			g.lock()
			await say("Norb", "Mrs. Hendershot came in by the door. She's got a KEY. Those are her slippers, there.")
			await say("Norb", "Then these are mine. Sandals. Heavy on the left. Fine.")
			await say("Norb", "...So whose are THOSE? Size nineteen. Boots. They don't come in from the door.")
			await say("Norb", "They come out of the FIREPLACE. They go to the plate. And they go back.")
			await say("Norb", "They go back UP.")
			Sound.play("clue")
			g.stage.shake = 0.3
			Sound.play("thump")
			await g.wait(1.0)
			Sound.play("ding")
			await g.wait(0.6)
			await say("Norb", "...")
			await say("Norb", "MOM! MOM, GET MY CAMERA!")
			g.hush()
			g.loose()
			s.done("x_look")},
		"after": func() -> void: await curtain()},
	]


func up() -> void:
	await s._travel("noel", "hall")


func down() -> void:
	await s._travel("noelbase", "stairs")


## Whoever's nearest and hasn't been asked.
func who() -> String:
	var best := ""
	var far := INF
	for q: Array in [["x_ida", "@Mrs. Hendershot"], ["x_steve", "@Regular Steve"], ["x_gus", "@Gus"], ["x_quill", "@Ms. Quill"], ["x_dot", "@Dot"], ["x_wanda", "@Wanda"], ["x_cop", "@Sheriff Buckley"]]:
		if G.did(q[0]) or not g.place.things.has(q[1]): continue
		var d: float = g.place.things[q[1]].at.distance_to(g.norb.position)
		if d < far:
			far = d
			best = q[1]
	return best


func ask(flag: String, lines: Array, again: Array) -> void:
	if G.did(flag):
		await talk(again)
		return
	await talk(lines)
	G.flags[flag] = true
	Sound.play("clue")
	var n := left()
	g.ui.toast("In the notebook", "Seven Santas. ZERO tenders accounted for." if n == 0 else "%d of 7 Santas questioned." % (7 - n), UI.AMBER)
	if n == 0:
		await talk([["Norb", "That's everybody. I've got more Santas than I've got STRING. I need The Board."]])
	s.done(flag)


func sit() -> void:
	g.lock()
	await say("Mom", "Norbert? You're... you're UPSTAIRS.")
	await say("Norb", "I got a letter. From a guy. He said there was dinner.")
	await say("Mom", "And your HAT. Where's your hat? Are you sick?")
	await say("Norb", "I'm fine. It's... cold. Is it always this cold? Is this what WEATHER is?")
	g.norb.position = Vector3(17.6, 0, 32.55)
	g.norb.turn(PI, true)
	g.norb.pose = "sit"
	await say("Mom", "You've got your father's forehead.")
	await say("Norb", "You can SEE my FOREHEAD?")
	await say("Mom", "It's a lovely forehead. Eat your meatloaf.")
	g.hush()
	await g.wait(1.0)
	await say("Norb", "...So. How was your... day?")
	await say("Mom", "Oh! Well! Do you really want to know?")
	var i := await g.ask(["\"Yes\"", "\"Start from the beginning\"", "\"Is it classified?\""])
	await say("Norb", ["Yes. I do. I've got no FURTHER questions. That's the question.", "Start from the beginning. I'll take NOTES.", "Is it classified? Never mind. I've got clearance. I'm your SON."][i])
	await say("Mom", "Well. It was the funniest thing. I came down this morning, and there on the nail...")
	g.hush()
	await g.ui.fade(1.0, 1.4)
	if not g.robot:
		await g.ui.title("SHE TALKED FOR FOUR HOURS", "He asked follow up questions", 2.6)
	g.norb.pose = "stand"
	g.loose()
	s.done("x_sat")


## The end. Whatever's on the roof, and then the title page.
func curtain() -> void:
	g.lock()
	await g.go("noelroof", "ladder", 200.0)
	g.set_hour(23.0, true)
	var p := g.place
	p.put("sleightrack", 11.8, 7.6, 0, {}, {"free": true})
	p.put("tenderbit", 10.6, 8.3, 0, {}, {"free": true})
	p.put("giftcard", 12.0, 8.5, 30, {}, {"free": true})
	g.ui.fade(0.0, 1.0)
	await g.wait(1.0)
	await say("Norb", "Two lines. In the snow. They start in the middle. And they stop in the middle.")
	await say("Norb", "Eight sets of hooves. One crumb. It's PAPRIKA.")
	await say("Norb", "And a card. \"NORBERT. NICE. FINALLY. P.S. MORE RANCH.\"")
	await say("Norb", "...")
	await say("Norb", "I'm leaving this one open.")
	g.hush()
	Sound.play("ding")
	await g.wait(1.6)
	await g.ui.fade(1.0, 1.6)
	Settings.claus = true
	Saves.note("claus", Saves.at("claus"), {"done": true, "at": int(Time.get_unix_time_from_system())})
	if not g.robot:
		await g.ui.title("THE CLAUS FILE", "Unsolved. Merry Christmas from Pudding Falls", 4.0)
		await g.ui.title("NEW HAT", "The Claus. It's waiting for him, in his coat, in the main game", 3.0)
	G.forget()
	g.loose()
	if g.robot:
		print("ROBOT DONE")
		Game.leave()
		return
	g.title()


# ================================================================ small games

class Awake extends Mini:
	## Counting sheep, on purpose, and trying not to. Anything that isn't a sheep wakes him up, if he says so.
	const OTHERS := [["cow", "That's a COW."], ["brad", "That's BRAD."], ["toast", "That's TOAST."], ["mom", "That's MOM."], ["deer", "That's a REINDEER. ...That's a REINDEER!"], ["tax", "That's a TAX FORM."], ["sofa", "That's a SOFA."]]
	var lids := 0.15
	var hop := 0.0
	var what := "sheep"
	var hit := false
	var clock := 45.0
	var n := 0
	var said := "One sheep. Don't LOOK at it."
	var said_t := 3.0
	var fast := 0.62

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		said_t -= dt
		if ended or t < 1.0: return
		clock -= dt
		lids = minf(1.0, lids + dt * Settings.by(0.02, 0.03))
		fast = minf(1.1, fast + dt * 0.009)
		hop += dt * fast
		if hop >= 1.0:
			hop = 0.0
			if what == "sheep": n += 1
			elif not hit:
				lids = minf(1.0, lids + 0.16)
				speak("Something went past. I nearly had it.")
			what = "sheep" if randf() < 0.52 else OTHERS.pick_random()[0]
			hit = false
		if lids >= 1.0: # he's off. It's cold on that floor, though
			lids = 0.45
			clock = minf(45.0, clock + 4.0)
			Sound.play("bonk")
			speak("I'm AWAKE! I hit my head on the lamp! It's FINE! It HELPED!")
		if clock <= 0.0: end(1.0, 0.3)

	func speak(w: String) -> void:
		said = w
		said_t = 2.2

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or hit: return
		if e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			hit = true
			if what == "sheep":
				lids = minf(0.98, lids + 0.13)
				Sound.play("sleep", -8.0)
				speak(Fresh.of(["That WAS a sheep. It's so FLUFFY. It's so...", "Sheep. Soft. Soft sheep. Shheeep.", "No. That's a sheep. They GOT me."]))
			else:
				lids = maxf(0.0, lids - 0.3)
				Sound.play("good", -6.0)
				speak(OTHERS.filter(func(q: Array) -> bool: return q[0] == what)[0][1])
			get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("STAY AWAKE", "%s when it ISN'T a sheep. Leave the sheep alone. They make it worse." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("141a30"))
		for i in 30: draw_circle(r.position + Vector2(fmod(i * 173.0, 830) + 5, fmod(i * 67.0, 180) + 6), 1.5, Color(1, 1, 1, 0.5))
		draw_circle(r.position + Vector2(720, 80), 34, Color("f0ecd0"))
		draw_rect(Rect2(r.position + Vector2(0, 330), Vector2(840, 90)), Color("c8d4e8"))
		for i in 2: draw_rect(Rect2(r.position + Vector2(350, 262 + i * 30), Vector2(140, 10)), Color("8a6a44"))
		for i in 3: draw_rect(Rect2(r.position + Vector2(358 + i * 57, 245), Vector2(10, 90)), Color("8a6a44"))
		var x := lerpf(-50.0, 890.0, hop)
		var y := 312.0 - maxf(0.0, 1.0 - absf(x - 420.0) / 170.0) * 130.0
		if x > 5 and x < 835: beast(r.position + Vector2(x, y), what)
		var h := 212.0 * lids * lids * (3.0 - 2.0 * lids)
		draw_rect(Rect2(r.position, Vector2(840, h)), Color("b8866e"))
		draw_rect(Rect2(r.position + Vector2(0, 420 - h), Vector2(840, h)), Color("b8866e"))
		for i in 24: # lashes
			draw_line(r.position + Vector2(20 + i * 35, h), r.position + Vector2(20 + i * 35 + (i - 12) * 0.7, h + 16), Color("3a2418"), 3)
		draw_rect(r, UI.LINE, false, 2)
		if said_t > 0.0:
			draw_rect(Rect2(r.position + Vector2(100, 372), Vector2(640, 38)), Color(0, 0, 0, 0.75))
			middle(r.position + Vector2(420, 398), said, 23, UI.TEXT)
		text(area.position + Vector2(330, 40), "Sheep: %d" % n, 22, UI.DIM)
		var m := int(lerpf(179.0, 30.0, clampf(clock / 45.0, 0.0, 1.0)))
		text(area.position + Vector2(760, 40), "%d:%02d AM" % [12 if m < 60 else m / 60, m % 60], 26, UI.AMBER, Kit.bold)

	func beast(c: Vector2, k: String) -> void:
		match k:
			"sheep":
				for i in 7: draw_circle(c + Vector2(cos(i * 0.9) * 22, sin(i * 0.9) * 13), 15, Color("f4f2ee"))
				draw_circle(c, 18, Color("f4f2ee")); draw_circle(c + Vector2(32, -8), 11, Color("3a3438")); draw_circle(c + Vector2(35, -10), 2.5, Color.WHITE)
				for q: float in [-14.0, -5.0, 8.0, 17.0]: draw_rect(Rect2(c + Vector2(q, 18), Vector2(5, 17)), Color("3a3438"))
			"cow": Net.Pic._cow(self, c, 0.75, 0.0)
			"brad":
				draw_line(c + Vector2(0, -8), c + Vector2(0, 18), Color("e8e8ee"), 24); draw_circle(c + Vector2(0, -28), 13, Color("e8b898"))
				for i in 5: draw_line(c + Vector2(-9 + i * 4.5, -36), c + Vector2(-11 + i * 5.5, -50), Color("e0c070"), 5)
				draw_line(c + Vector2(-6, 18), c + Vector2(-13, 36), Color("2a3444"), 9); draw_line(c + Vector2(6, 18), c + Vector2(14, 32), Color("2a3444"), 9); draw_line(c + Vector2(12, -8), c + Vector2(30, -30), Color("e8b898"), 7)
			"toast": draw_rect(Rect2(c - Vector2(26, 24), Vector2(52, 50)), Color("a8702a")); draw_rect(Rect2(c - Vector2(20, 18), Vector2(40, 38)), Color("e8c07a")); draw_circle(c + Vector2(-8, -2), 3, Color.BLACK); draw_circle(c + Vector2(8, -2), 3, Color.BLACK)
			"mom":
				draw_colored_polygon([c + Vector2(-10, -14), c + Vector2(10, -14), c + Vector2(24, 30), c + Vector2(-24, 30)], Color("b4687c")); draw_circle(c + Vector2(0, -26), 13, Color("e6b498"))
				for i in 5: draw_circle(c + Vector2(-12 + i * 6, -38 - (2 - absi(i - 2)) * 2), 5, Color("d890a8"))
				draw_circle(c + Vector2(-5, -26), 4, Color("a8527a"), false, 2); draw_circle(c + Vector2(5, -26), 4, Color("a8527a"), false, 2)
			"deer":
				Net.Pic._oval(self, c, Vector2(30, 15), Color("8a5a34")); draw_line(c + Vector2(24, -6), c + Vector2(36, -28), Color("8a5a34"), 10); Net.Pic._oval(self, c + Vector2(42, -32), Vector2(14, 9), Color("8a5a34")); draw_circle(c + Vector2(55, -31), 5, Color("ff3a2a"))
				for q: float in [-1.0, 1.0]:
					draw_line(c + Vector2(36, -40), c + Vector2(36 + q * 12, -58), Color("d8c090"), 3); draw_line(c + Vector2(36 + q * 7, -50), c + Vector2(36 + q * 18, -50), Color("d8c090"), 3)
				for q: float in [-20.0, -10.0, 12.0, 21.0]: draw_rect(Rect2(c + Vector2(q, 10), Vector2(5, 25)), Color("6a4224"))
			"tax":
				draw_rect(Rect2(c - Vector2(24, 32), Vector2(48, 64)), Color("f4f2ea")); middle(c + Vector2(0, -14), "FORM", 15, Color.BLACK, Kit.bold); middle(c + Vector2(0, 2), "1040", 17, Color.BLACK, Kit.bold)
				for i in 3: draw_rect(Rect2(c + Vector2(-17, 9 + i * 7), Vector2(34, 2)), Color(0, 0, 0, 0.4))
			"sofa": draw_rect(Rect2(c - Vector2(42, 24), Vector2(84, 30)), Color("8a6a4a")); draw_rect(Rect2(c - Vector2(42, 0), Vector2(84, 22)), Color("a8845c")); draw_rect(Rect2(c + Vector2(-50, -12), Vector2(14, 38)), Color("7a5a3a")); draw_rect(Rect2(c + Vector2(36, -12), Vector2(14, 38)), Color("7a5a3a"))


class Ring extends Mini:
	## Who does whom? Eight quotes, and a string from each to whoever it's for.
	const NAMES := ["Dot", "Gus", "Mrs. Hendershot", "Ms. Quill", "Norb", "Regular Steve", "Sheriff Buckley", "Wanda"]
	var row := 0
	var said := "Start with the easy ones. There aren't any easy ones."
	var pick := {} # who: who it's for
	var ok := {}
	var glow := 0.0

	func matters() -> int: return 1

	func begin() -> void:
		for q: Array in Noel.RING: pick[q[0]] = ""

	func auto() -> void:
		for q: Array in Noel.RING: pick[q[0]] = q[1]
		check()

	func check() -> void:
		var wrong := 0
		for q: Array in Noel.RING:
			if pick[q[0]] == q[1]: ok[q[0]] = true
			elif pick[q[0]] != "": wrong += 1; pick[q[0]] = ""
		if ok.size() == Noel.RING.size():
			said = "It goes AROUND. It goes all the way... nearly."
			glow = 1.0
			Sound.play("win")
			end(1.0, 2.6)
		else:
			Sound.play("good" if wrong == 0 else "bad")
			said = "%d right. The rest don't FIT. I've taken the pins out." % ok.size() if wrong > 0 else "So far, so GOOD. There's more."

	func turn(by: int) -> void:
		var q: Array = Noel.RING[row]
		if ok.has(q[0]): return
		var free := NAMES.filter(func(n: String) -> bool: return n != q[0] and not Noel.RING.any(func(w: Array) -> bool: return ok.has(w[0]) and w[1] == n))
		var i := free.find(pick[q[0]])
		pick[q[0]] = free[posmod(i + by if i >= 0 else (0 if by > 0 else -1), free.size())]
		Sound.play("tick")

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2(20, 58 + i * 46), Vector2(520, 43))

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.4: return
		if e.is_action_pressed("g_down"): row = posmod(row + 1, 9)
		elif e.is_action_pressed("g_up"): row = posmod(row - 1, 9)
		elif row < 8 and e.is_action_pressed("g_right"): turn(1)
		elif row < 8 and e.is_action_pressed("g_left"): turn(-1)
		elif e.is_action_pressed("g_use"):
			if row == 8: check()
			else: turn(1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 9:
				if rect(i).has_point(mouse_at(e)):
					row = i
					if i == 8: check()
					else: turn(1)
		else: return
		get_viewport().set_input_as_handled()

	func spot(who: String) -> Vector2:
		var all := ["Mom", "Sheriff Buckley", "Wanda", "Dot", "Ms. Quill", "Gus", "Regular Steve", "Mrs. Hendershot", "Norb"]
		return area.position + Vector2(708, 254) + Vector2.from_angle(-PI / 2 + all.find(who) * TAU / 9.0) * Vector2(112, 130)

	func _draw() -> void:
		frame("WHO'S SANTA FOR WHOM?", "Up and down: a quote. Left and right: who it's for. The last row checks it.")
		for i in 9:
			var r := rect(i)
			draw_rect(r, Color("24352d") if i == row else Color("1b1e20"))
			draw_rect(r, UI.GREEN if i == row else Color(1, 1, 1, 0.1), false, 1)
			if i == 8:
				middle(r.get_center() + Vector2(0, 8), "PIN IT UP, AND STAND BACK", 21, UI.GREEN, Kit.bold)
				continue
			var q: Array = Noel.RING[i]
			text(r.position + Vector2(10, 17), q[0] + " does...", fit(Kit.bold, q[0], 18, 0), UI.AMBER, Kit.bold)
			text(r.position + Vector2(10, 38), q[2], mini(fit(Kit.ui, q[2], 18, r.size.x - 18), 17 if Settings.large else 18), UI.TEXT)
			var w: String = pick[q[0]]
			var name_ := "?" if w == "" else ("Me?" if w == "Norb" else w)
			text(r.position + Vector2(510 - Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x, 18), name_, 19, UI.GREEN if ok.has(q[0]) else Color("9ad0ff"), Kit.bold)
		var b := Rect2(area.position + Vector2(554, 58), Vector2(306, 412))
		draw_rect(b, Color("8a6438"))
		draw_rect(b, Color("5a3e22"), false, 6)
		for q: Array in Noel.RING:
			if pick[q[0]] == "": continue
			var a := spot(q[0])
			var z := spot(pick[q[0]])
			draw_line(a, z, Color("e83a2a") if ok.has(q[0]) else Color(0.9, 0.5, 0.4, 0.6), 3.0)
			draw_circle(a.lerp(z, 0.8), 4, Color("e83a2a"))
		if glow > 0.0: # the one that isn't there
			for i in 7: draw_circle(spot("Norb").lerp(spot("Mom"), 0.18 + i * 0.105), 2.5 + sin(t * 6 + i), Color("ffe08a"))
		for n: String in ["Mom"] + NAMES:
			var c := spot(n)
			var l: Dictionary = Cast.look(n)
			draw_rect(Rect2(c - Vector2(25, 24), Vector2(50, 52)), Color("f0ead8"))
			draw_circle(c + Vector2(0, -3), 15, Color(l.skin))
			draw_rect(Rect2(c + Vector2(-15, -20), Vector2(30, 8)), Color(l.get("hair", l.get("coat", "3a3a3a"))))
			if n == "Norb" or n == "Regular Steve": draw_rect(Rect2(c + Vector2(-20, -15), Vector2(40, 4)), Color("2a2a30"))
			draw_circle(c + Vector2(-5, -3), 2, Color.BLACK); draw_circle(c + Vector2(5, -3), 2, Color.BLACK)
			middle(c + Vector2(0, 25), {"Mrs. Hendershot": "Ida H.", "Sheriff Buckley": "Sheriff", "Regular Steve": "Steve", "Ms. Quill": "Quill", "Norb": "ME"}.get(n, n), 14 if Settings.large else 16, Color.BLACK, Kit.bold)
			draw_circle(c + Vector2(0, -24), 4, Color("c83a2a"))
		middle(area.position + Vector2(440, 498), said, 21, UI.TEXT)


class Wrap extends Mini:
	## Fold, fold, tape, bow. The tape has its own ideas.
	const JOBS := [["CUT THE PAPER", "Straight. STRAIGHT. ...Straight-ish."], ["FOLD THE LEFT SIDE", "Crisp. Like a tender."], ["FOLD THE RIGHT SIDE", "It doesn't reach. Why doesn't it REACH?"], ["TAPE IT", "It's on the box. It's on ME."], ["PULL THE TAPE", "It's on my BEARD."], ["TIE THE BOW", "It's a knot. It's a festive knot."]]
	var job := 0
	var x := 0.0
	var good: Array = []
	var said := "One coupon. One box. One roll of tape. ELEVEN fingers. Ten."
	var pause := 0.0
	## What each job wants: a press at the right moment, a side to hold and let go of, the button to hold and let go of, or left, right, left
	const WAY := ["press", "left", "right", "press", "pull", "bow"]
	var held := false
	var ready_ := false # whatever was held in the last one doesn't count
	var last := 0
	var clock := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func zone() -> Vector2:
		if WAY[job] == "bow": return Vector2(1.0, 0.0)
		if WAY[job] != "press": return Vector2([0.0, 0.62, 0.74, 0.0, 0.56][job], 0.075 * Settings.by(1.5, 1.0))
		return Vector2(0.5 + sin(job * 2.1) * 0.24, (0.1 - job * 0.007) * Settings.by(1.5, 1.0))

	func step(dt: float) -> void:
		if ended: return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				job += 1
				x = 0.0
				last = 0
				clock = 0.0
				held = false
				ready_ = false
				if job >= JOBS.size():
					end(float(good.filter(func(b: bool) -> bool: return b).size()) / JOBS.size(), 1.6)
					said = "Done. Nobody look at it from the LEFT."
					Sound.play("win")
			return
		clock += dt
		var s := Controls.stick().x
		match WAY[job]:
			"press": x = 0.5 + 0.48 * sin(t * (1.9 + job * 0.28))
			"bow":
				x = maxf(0.0, x - dt * 0.05)
				var d := int(signf(s)) if absf(s) > 0.5 else 0
				if d != 0 and d != last and t > 0.6:
					last = d
					x += 0.105
					Sound.play("tick", -8.0, 0.8 + x * 0.5)
				if x >= 1.0: _did(true)
				elif clock > Settings.by(8.0, 5.5): _did(false)
			_:
				var mouse := Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
				var on := mouse or (s < -0.5 if WAY[job] == "left" else s > 0.5 if WAY[job] == "right" else Input.is_action_pressed("g_use"))
				if not on: ready_ = true
				if on and ready_:
					held = true
					x += dt * Settings.by(0.42, 0.58)
					if x > 1.0: _did(false)
				elif held: _did(absf(x - zone().x) < zone().y)

	func _did(ok: bool) -> void:
		good.append(ok)
		said = Fresh.of(["Oh, that's NICE.", "Look at that. Look at that EDGE.", "I should do this for a LIVING."]) if ok else JOBS[job][1]
		Sound.play("item" if ok else "bonk")
		if ok: poof(area.position + Vector2(440, 330), "", Color("f0ead8"), 14, "paper")
		pause = 1.0

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or pause > 0.0 or job >= JOBS.size() or WAY[job] != "press": return
		if e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			_did(absf(x - zone().x) < zone().y)
			get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("WRAP IT", {"press": "%s, when it's over the green." % Controls.key("use"), "left": "Hold left. Let go in the green.", "right": "Hold right. Let go in the green.", "pull": "Hold %s. Let go in the green." % Controls.key("use"), "bow": "Left, right, left, right! Quick, before it slips!"}[WAY[mini(job, 5)]])
		var c := area.position + Vector2(440, 210)
		draw_rect(Rect2(area.position + Vector2(60, 66), Vector2(760, 280)), Color("6a4a2c"))
		for i in 9: draw_line(area.position + Vector2(60, 90 + i * 30), area.position + Vector2(820, 90 + i * 30), Color(0, 0, 0, 0.12), 2)
		var n := good.size()
		var bad := good.filter(func(b: bool) -> bool: return not b).size()
		var tilt := bad * 0.035
		draw_set_transform(c, tilt, Vector2.ONE * 1.2)
		if n < 2: # the paper, flat
			var p := PackedVector2Array([Vector2(-190, -104), Vector2(190, -104 + bad * 16), Vector2(196 - bad * 20, 104), Vector2(-190, 108)])
			draw_colored_polygon(p, Color("a83238"))
			for i in 40: draw_circle(Vector2(-176 + (i % 10) * 39, -88 + (i / 10) * 56), 6, Color("f0ead8"))
		draw_rect(Rect2(-92, -56, 184, 112), Color("c8a070"))
		if n < 3: middle(Vector2(0, 8), "1 (ONE) DINNER", 20, Color("4a2a18"), Kit.hand)
		if n >= 2: draw_colored_polygon([Vector2(-104, -66), Vector2(18, -62), Vector2(6 if good[1] else 30, 64), Vector2(-104, 66)], Color("a83238"))
		if n >= 3: draw_colored_polygon([Vector2(104, -66), Vector2(-8, -60), Vector2(4 if good[2] else -34, 62), Vector2(104, 66)], Color("b83a40"))
		if n >= 3:
			for i in 18: draw_circle(Vector2(-88 + (i % 6) * 35, -44 + (i / 6) * 44), 6, Color("f0ead8"))
		for k in maxi(0, mini(n, 5) - 3):
			draw_set_transform(c + Vector2(0, -20 + k * 40), tilt + (0.05 if good[3 + k] else 0.7), Vector2.ONE * 1.2)
			draw_rect(Rect2(-46, -9, 92, 18), Color(1, 1, 0.9, 0.55))
			if not good[3 + k]: draw_rect(Rect2(-90, 22, 120, 16), Color(1, 1, 0.9, 0.45))
		draw_set_transform(c, tilt, Vector2.ONE * 1.2)
		if n >= 6:
			draw_rect(Rect2(-104, -7, 208, 14), Color("e8c84a")); draw_rect(Rect2(-7, -66, 14, 132), Color("e8c84a"))
			for q: float in [-1.0, 1.0]: Net.Pic._oval(self, Vector2(q * 24, -8 + (0 if good[5] else q * 14)), Vector2(24, 13), Color("f0d86a"))
			draw_circle(Vector2.ZERO, 9, Color("c8a02a"))
		draw_set_transform(Vector2.ZERO)
		if job < JOBS.size(): middle(area.position + Vector2(440, 380), JOBS[job][0], 26, UI.AMBER, Kit.bold)
		var b := Rect2(area.position + Vector2(140, 400), Vector2(600, 30))
		draw_rect(b, Color(0, 0, 0, 0.8))
		if job < JOBS.size():
			var z := zone()
			if WAY[job] != "press": draw_rect(Rect2(b.position + Vector2(2, 4), Vector2(596 * clampf(x, 0.0, 1.0), 22)), UI.AMBER.darkened(0.2))
			if z.y > 0.0: draw_rect(Rect2(b.position + Vector2((z.x - z.y) * 600, 0), Vector2(z.y * 1200, 30)), Color(0.23, 0.6, 0.38, 1.0 if WAY[job] == "press" else 0.6))
		draw_rect(b, UI.LINE, false, 2)
		var s := b.position + Vector2(clampf(x, 0.0, 1.0) * 600, 15)
		for q: float in [-1.0, 1.0]:
			if job > 0: # his thumbs, once the scissors are down
				draw_circle(s + Vector2(q * 7, 6), 10, Color("ecc4aa"))
				continue
			draw_line(s + Vector2(-q * 7, -18), s + Vector2(q * 6, 14), Color("e8ecf0"), 4)
			draw_circle(s + Vector2(q * 8, 20), 6, Color("e8503a"), false, 3)
		middle(area.position + Vector2(440, 474), said, 23, UI.TEXT)


class Chimney extends Mini:
	## Down. He has to breathe in for the thin parts, and he can't do it for long.
	const WIDE := 300.0
	const DEEP := 5200.0
	var y := 0.0
	var x := 0.0
	var air := 1.0
	var thin := false
	var stuck := 0.0
	var speed := 0.0
	var soot := 0.0
	var necks: Array = [] # [how deep, how long, which side it's open on]
	var bits: Array = [] # [where, what, met]
	var said := "It's snug. It's VERY snug. It's like a hug from a BUILDING."
	var said_t := 4.0
	const MET := {"nest": ["There's a NEST. It's OCCUPIED.", "Sorry! Sorry, madam!"], "brick": ["Who LEFT that there?", "OW. My other knee."], "web": ["Pfff. Pfffft. It's in my MOUTH.", "That's not a web. That's a HAMMOCK."], "boot": ["A boot. A big, red... that's OLD. That's been here YEARS."]}

	func matters() -> int: return 1

	func begin() -> void:
		var r := RandomNumberGenerator.new()
		r.seed = 25
		for i in 9: necks.append([620.0 + i * 500.0, 110.0 + i * 12.0, [0.0, -70.0, 70.0, 0.0, 80.0, -80.0, 0.0, -80.0, 60.0][i]])
		for i in 15: bits.append([Vector2(r.randf_range(-110, 110), 420.0 + i * 310.0), ["brick", "nest", "web", "brick"][i % 4], false])
		bits.append([Vector2(-70, 3050), "boot", false])

	func auto() -> void:
		end()

	func speak(w: String) -> void:
		said = w
		said_t = 2.4

	func step(dt: float) -> void:
		said_t -= dt
		if ended or t < 1.0: return
		soot = minf(1.0, y / DEEP)
		var hold := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if hold and air > 0.0:
			if not thin: Sound.play("whoosh", -16.0, 1.4)
			thin = true
			air = maxf(0.0, air - dt * Settings.by(0.36, 0.5))
			if air <= 0.0: speak("HAAAH. I can't... I had a big... MEATLOAF.")
		else:
			thin = false
			if not hold: air = minf(1.0, air + dt * 0.8)
		stuck = maxf(0.0, stuck - dt)
		speed = lerpf(speed, 0.0 if stuck > 0.0 else 235.0, minf(1.0, dt * 4.0))
		x = clampf(x + Input.get_axis("g_left", "g_right") * 230.0 * dt, -105.0, 105.0)
		var was := y
		y += speed * dt
		for q: Array in necks:
			if y > q[0] - 26 and y < q[0] + q[1]:
				var fits := thin and absf(x - q[2]) < 40.0
				if not fits:
					if was <= q[0] - 26 or stuck > 0.0 or true:
						y = minf(y, maxf(was, q[0] - 26)) if was < q[0] else was + 26.0 * dt
						speed = 0.0
						if said_t < -1.0: speak(Fresh.of(["I'm STUCK. This is how it ends. As a CORK.", "Breathe IN. In! There's no more IN!", "It's the tenders. It's ALL the tenders."]) if absf(x - q[2]) < 40.0 else "The gap's over THERE.")
		for b: Array in bits:
			if not b[2] and b[0].distance_to(Vector2(x, y)) < 46:
				b[2] = true
				stuck = 0.45
				Sound.play("bonk" if b[1] == "brick" else "squeak")
				speak(MET[b[1]].pick_random())
		if y >= DEEP:
			Sound.play("thump")
			end(1.0, 0.4)

	func _draw() -> void:
		frame("DOWN THE CHIMNEY", "Left and right. Hold %s to breathe IN, for the thin parts." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("0c0a0c"))
		var mid := r.position.x + 420
		var top := y - 150.0
		var row := floori(top / 26.0)
		for j in 18:
			var yy := r.position.y + (row + j) * 26.0 - top
			for side: float in [-1.0, 1.0]:
				for i in 5:
					var bx := mid + side * (WIDE / 2 + 26 + i * 52 + (26 if (row + j) % 2 else 0)) - 26
					var b := Rect2(bx, yy, 50, 24).intersection(r)
					if b.has_area() and (b.get_center().x - mid) * side > WIDE / 2 - 4: draw_rect(b, Color("6a3a30").lightened(fmod(absf((row + j) * 7.0 + i * 3.0), 5.0) * 0.02).darkened(i * 0.14))
		for q: Array in necks:
			var a: float = r.position.y + q[0] - top
			for side: float in [-1.0, 1.0]:
				var edge: float = mid + q[2] + side * 34.0
				var wall := mid + side * WIDE / 2
				var b := Rect2(minf(edge, wall), a, absf(wall - edge), q[1]).intersection(r)
				if b.has_area() and (wall - edge) * side > 0:
					draw_rect(b, Color("8a5040"))
					draw_rect(Rect2(b.position, Vector2(b.size.x, 6)).intersection(r), Color("b87a62"))
		for b: Array in bits:
			var c := Vector2(mid + b[0].x, r.position.y + b[0].y - top)
			if not r.grow(-26).has_point(c): continue
			match b[1]:
				"brick": draw_rect(Rect2(c - Vector2(25, 11), Vector2(50, 22)), Color("a85a44"))
				"nest":
					for i in 9: draw_line(c + Vector2(-26 + i * 6, 10), c + Vector2(-20 + i * 5, -4 + (i % 3) * 4), Color("8a6a3a"), 3)
					draw_circle(c + Vector2(0, -10), 10, Color("5a6a8a")); draw_circle(c + Vector2(4, -12), 2.5, Color.WHITE); draw_line(c + Vector2(9, -10), c + Vector2(18, -8), Color("e8a83a"), 4)
				"web":
					for i in 8: draw_line(c, c + Vector2.from_angle(i * TAU / 8) * 28, Color(1, 1, 1, 0.35), 1)
					for i in 3: draw_arc(c, 8 + i * 8, 0, TAU, 9, Color(1, 1, 1, 0.3), 1)
				"boot": draw_line(c + Vector2(0, -22), c + Vector2(0, 8), Color("8a2a24"), 20); draw_line(c + Vector2(-2, 12), c + Vector2(22, 12), Color("2a2224"), 16); draw_rect(Rect2(c + Vector2(-13, -30), Vector2(26, 10)), Color("d8d4d0"))
		# him
		var c := Vector2(mid + x, r.position.y + 150)
		var w := 24.0 if thin else 50.0 + sin(t * 3) * 2
		var dirty := func(q: String) -> Color: return Color(q).lerp(Color("1a1618"), soot * 0.6)
		draw_line(c + Vector2(-w * 0.35, 40), c + Vector2(-w * 0.35, 68), dirty.call("c89a80"), 11); draw_line(c + Vector2(w * 0.35, 40), c + Vector2(w * 0.35, 68), dirty.call("c89a80"), 11)
		Net.Pic._oval(self, c + Vector2(0, 14), Vector2(w, 36), dirty.call("2b2a30")); Net.Pic._oval(self, c + Vector2(0, 16), Vector2(w * 0.62, 28), dirty.call("46505c"))
		draw_line(c + Vector2(-w * 0.8, 0), c + Vector2(-w * 0.55 - 8, -44), dirty.call("2b2a30"), 11); draw_line(c + Vector2(w * 0.8, 0), c + Vector2(w * 0.55 + 8, -44), dirty.call("2b2a30"), 11)
		draw_circle(c + Vector2(0, -30), 19, dirty.call("ecc4aa")); Net.Pic._oval(self, c + Vector2(0, -16), Vector2(15, 7), dirty.call("6a4a2c"))
		if thin: draw_circle(c + Vector2(0, -20), 4, Color("5a2a2a")); draw_circle(c + Vector2(-15, -24), 6, Color("e88a7a")); draw_circle(c + Vector2(15, -24), 6, Color("e88a7a"))
		for q: float in [-1.0, 1.0]: draw_circle(c + Vector2(q * 8, -32), 6, Color.WHITE); draw_circle(c + Vector2(q * 8, -30), 2, Color.BLACK); draw_circle(c + Vector2(q * 8, -32), 6.5, Color("20202a"), false, 2)
		draw_colored_polygon([c + Vector2(-19, -42), c + Vector2(19, -42), c + Vector2(6, -66)], dirty.call("c8322a")); draw_rect(Rect2(c + Vector2(-21, -46), Vector2(42, 9)), dirty.call("f0ece8")); draw_circle(c + Vector2(7, -68), 6, dirty.call("f0ece8"))
		draw_rect(r, UI.LINE, false, 2)
		text(r.position + Vector2(18, 30), "BREATH", 18, UI.DIM, Kit.bold)
		bar(r.position + Vector2(18, 38), 130, air, Color("9ad0ff") if air > 0.3 else UI.AMBER)
		text(r.position + Vector2(700, 30), "%d ft to go" % int((DEEP - y) / 200.0), 20, UI.DIM)
		if said_t > 0.0:
			draw_rect(Rect2(r.position + Vector2(0, 382), Vector2(840, 38)), Color(0, 0, 0, 0.75))
			middle(r.position + Vector2(420, 408), said, 23, UI.TEXT)


static func play(which: String) -> Mini:
	match which:
		"awake": return Awake.new()
		"ring": return Ring.new()
		"wrap": return Wrap.new()
		"chimney": return Chimney.new()
	return Mini.new()
