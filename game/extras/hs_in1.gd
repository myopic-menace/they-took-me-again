class_name HsIn1
extends RefCounted
## SPOILERS. Inside the first six homes of hs_homes.gd: boxes, lava, hide, table, lost and piano.

const VERBS := {"hs_lava_jar": "Get a cookie", "hs_piano_keys": "Look for the bad note", "hs_table_table": "Sit down", "hs_lost_mine": "Look at that one",
	"hs_hide_curtain": "Look behind it", "hs_hide_couch": "Look behind it", "hs_hide_wardrobe": "Look in it", "hs_hide_rug": "Look under it", "hs_hide_laundry": "Look in it", "hs_hide_clock": "Look in it", "hs_hide_plant": "Look behind it"}

## [what's written on it, what turns out to be in it (a prop), its name, what he says about that afterwards, the talk]
const BOXES := [
	["KITCHEN", "coatrack", "A coat rack", "It said kitchen. It's a coat rack. That box LIED for nine years.",
		[["Hollis", "Here we go! Plates! I've been eating off a map."], ["Norb", "It's a coat rack."], ["Hollis", "...Where have my coats been?"], ["Norb", "You're wearing them. You're wearing four."]]],
	["MISC.", "lavalamp", "A lava lamp", "\"MISC.\" That's the most honest box in here.",
		[["Norb", "It says misc."], ["Hollis", "That's how you know I was tired."], ["Norb", "It's a lava lamp. ...It's stopped mid blob."], ["Hollis", "Oh, THAT'S what the electric bill is."]]],
	["FRAGILE", "beanbag", "A beanbag", "It was marked FRAGILE. It's a BEAN BAG.",
		[["Norb", "Careful. It says FRAGILE."], ["Hollis", "I've been walking around that one on tiptoe. Since the first week."], ["Norb", "It's a beanbag."], ["Hollis", "...I've been sitting on the stairs."], ["Norb", "You don't have any stairs."], ["Hollis", "Other people's."]]],
	["DO NOT\nOPEN", "globe", "A globe", "There's a pin in it, and it isn't in Ohio.",
		[["Norb", "It says DO NOT OPEN."], ["Hollis", "Who wrote that?"], ["Norb", "It's YOUR handwriting."], ["Hollis", "...Then I'd better hear me out. Open it."], ["Norb", "It's a globe. There's a pin in it."], ["Hollis", "That's where I was GOING to live. I got a flat tire outside a place called Pudding Falls."]]],
	["BOXES", "boxes", "More boxes", "He's opened five, and he's got three more. That's how it GETS you.",
		[["Hollis", "This one's heavy."], ["Norb", "It's boxes. It's a box of boxes."], ["Hollis", "In case I ever move."], ["Norb", "How many have you got now?"], ["Hollis", "More than when we started. Let's not do that one again."]]],
	["OPEN\nFIRST", "stool", "A stool, and a knife", "The box knife was in a box. He's been doing them with a key.",
		[["Norb", "\"OPEN FIRST.\" It's behind six others."], ["Hollis", "They loaded it first. So it came out last."], ["Norb", "It's a box knife. A stool to reach the top. And a list called \"HOW TO UNPACK.\""], ["Hollis", "What's it say?"], ["Norb", "\"One. Open this box first.\""], ["Hollis", "...I was SO organized."]]],
	["GARAGE", "fishtank", "A fish tank", "There's a note taped inside. \"GONE TO THE LAKE. NO HARD FEELINGS.\" It's very neat, for a fish.",
		[["Norb", "It's a fish tank. There's no fish in it."], ["Hollis", "He rode up front with me."], ["Norb", "Where is he now?"], ["Hollis", "He got his own place. He did it inside a week, too. I've never heard the end of it."]]],
	["PAPERS", "picture", "The lease, framed", "\"The tenant agrees to live at the house NEXT DOOR.\" He's put it up. He says it's the only thing he's ever hung.",
		[["Norb", "Papers. It's just papers. Electric. A pizza menu. ...This is your lease."], ["Hollis", "Great! I've been wondering who to call about the faucet."], ["Norb", "Hollis. What number is this house?"], ["Hollis", "Why?"], ["Norb", "...You've been in the wrong house for nine years."],
		["Hollis", "Well, that explains the lady."], ["Norb", "What lady?"], ["Hollis", "She came by the first night. She had a key. She was very nice about it. She said, \"You look settled.\""], ["Norb", "You had EIGHT BOXES in the hall."], ["Hollis", "I know! It's the kindest thing anybody's ever said to me."], ["Hollis", "...I'm not moving again. I'll have it framed."]]]]
const HOLLIS := [
	[["Hollis", "Come in, come in! Excuse the boxes. I've only just moved in."], ["Norb", "When?"], ["Hollis", "Nine years ago in March."], ["Norb", "That's not \"just.\" That's a resident."], ["Hollis", "I do one box, and I have to lie down. You pick. I can't look at them all at once."]],
	[["Hollis", "The trick is not to rush it."], ["Norb", "You're averaging NO boxes a year."], ["Hollis", "And I haven't broken anything."]],
	[["Hollis", "People say a house isn't a home till you've unpacked."], ["Norb", "Who says that?"], ["Hollis", "It's printed on the boxes."]],
	[["Norb", "What are you sleeping on?"], ["Hollis", "There's one that says bedding."], ["Norb", "Is it bedding?"], ["Hollis", "I haven't opened it. I sleep on TOP of it. It's very supportive."]],
	[["Hollis", "Do you want a coffee? I think it's in one of these."], ["Norb", "Which one?"], ["Hollis", "You'd be amazed how little that narrows it down."]]]
const HOLLIS_DONE := [
	[["Hollis", "Look at that! You can see the floor. It's nice. Who picked it?"], ["Norb", "Somebody next door."]],
	[["Hollis", "I've got a new hobby. I walk from one side of the room to the other. Nothing's in the way."], ["Norb", "How is it?"], ["Hollis", "It's a bit much, some days."]],
	[["Hollis", "I kept one box. Empty. For company."], ["Norb", "Then it isn't EMPTY, Hollis."]]]

const LAVA_AT := [Vector2(2.5, 6.0), Vector2(2.1, 4.95), Vector2(1.2, 4.3), Vector2(1.0, 3.2), Vector2(2.0, 2.6), Vector2(3.1, 2.9), Vector2(4.1, 3.4), Vector2(5.1, 3.0), Vector2(5.5, 2.0), Vector2(6.5, 1.55)]
const LAVA_WITHOUT := [[], [1, 6], [1, 3, 6, 8]] # which cushions they take away, each time he gets there
const KIDS := ["Augie", "Posy", "Moe"]
const BURNT := [["Augie", "TSSSSS! That's your FOOT!"], ["Posy", "You're DEAD! You're dead, and you have to go back!"], ["Moe", "Dead."], ["Augie", "You touched it! It's a thousand degrees!"], ["Posy", "That was your GOOD shoe!"], ["Moe", "Dead again."]]
const LAVA_TALK := [
	[["Augie", "MISTER! Get off the FLOOR!"], ["Norb", "What's wrong with the floor?"], ["Posy", "It's lava."], ["Norb", "...How long has it been lava?"], ["Augie", "Since Mom went to the store."], ["Moe", "You're on fire."], ["Norb", "I know I'm on fire. What's the way across?"],
		["Posy", "You can only go on the cushions. The cookies are over there. We can't get to them. We've been here for hours."], ["Augie", "It's ten minutes."], ["Posy", "It's lava hours."]],
	[["Augie", "It came back. The lava."], ["Norb", "It always comes back. That's geology."], ["Posy", "Can you get the cookies again?"]],
	[["Posy", "Moe fell in."], ["Moe", "I live in it now."], ["Norb", "How is it?"], ["Moe", "Warm."]],
	[["Norb", "Who's in charge here?"], ["Augie", "Me."], ["Posy", "Me."], ["Moe", "The lava."], ["Norb", "...He's going to go far."]]]

const HIDE := ["curtain", "couch", "wardrobe", "rug", "laundry", "clock", "plant"]
const FOUND := {
	"curtain": [["Nora", "...What gave me away?"], ["Norb", "Your shoes."], ["Nora", "Forty years, and it's always the shoes."]],
	"couch": [["Nora", "Ha! That's a good minute faster than the last fellow."], ["Norb", "Who was the last fellow?"], ["Nora", "He came about the gas. In 1996."]],
	"wardrobe": [["Norb", "She's behind the coats."], ["Nora", "I went a long way back. There was a lamppost."], ["Norb", "What kind of lamppost?"], ["Nora", "Don't change the subject. You found me."]],
	"rug": [["Norb", "That's not a lump. That's a person."], ["Nora", "Twenty people have stood on me here. One of them had a drink put down on me."]],
	"laundry": [["Nora", "I folded myself."], ["Norb", "You're in with the towels."], ["Nora", "I'm a medium."]],
	"clock": [["Nora", "Tick."], ["Norb", "..."], ["Nora", "Tock?"], ["Norb", "It was very good. It's the cardigan."]],
	"plant": [["Norb", "That plant's got glasses."], ["Nora", "It's reading."], ["Norb", "..."], ["Nora", "All right."]]}
const NOT_THERE := ["Nobody. That's what she WANTS me to think.", "Dust. And a trophy. \"CHAMPION, 1987.\"", "Nope. It's a decoy. It's a decoy with nothing in it.", "She's been here. There's lipstick on it.", "Nothing. She's good.", "A note. \"NO.\" It's signed and everything."]

## [what it's called on the menu, what turns up, how it is]
const DISHES := [
	["The Bread, With Company", [["Luis", "The bread. With company."], ["Norb", "It's a sandwich."], ["Luis", "It is now that you've SAID it."], ["Norb", "What's the company?"], ["Luis", "Cheese. They've known each other for years."]]],
	["A Noodle", [["Luis", "Tonight, sir. A noodle."], ["Norb", "One noodle?"], ["Luis", "ONE noodle. It's nineteen feet long. I made it in the hall."], ["Norb", "Where does it start?"], ["Luis", "That's between you and it."]]],
	["Stew of Friday", [["Norb", "What's in the Stew of Friday?"], ["Luis", "Thursday."], ["Norb", "That's very good. ...That's VERY good. What's in the Stew of Saturday?"], ["Luis", "We're closed Saturdays."]]],
	["Eggs, Unannounced", [["Luis", "Eggs."], ["Norb", "I didn't hear anything."], ["Luis", "No."], ["Norb", "How do you want them eaten?"], ["Luis", "...Nobody has ever ASKED me that."]]],
	["The Potato", [["Luis", "I have cooked a potato. I did nothing to it. I stood next to it."], ["Norb", "It's got a confidence."], ["Luis", "I told it things."]]],
	["What I'm Having", [["Luis", "I made this for me. But you came."], ["Norb", "What is it?"], ["Luis", "Cereal."], ["Norb", "It's the good kind. It's got the shapes."], ["Luis", "Leave the marshmallows for last. That's the whole of what I know."]]]]
const LUIS := [
	[["Luis", "Good evening. Do you have a reservation?"], ["Norb", "It's a living room."], ["Luis", "It is the smallest restaurant in Ohio. Do you have a reservation?"], ["Norb", "Can I make one?"], ["Luis", "For when?"], ["Norb", "Now."], ["Luis", "...Let me see. Now, now, now. You're in luck. We've had a cancellation."], ["Norb", "Who canceled?"], ["Luis", "Everybody. Please, the table. It's the one that's a table."]],
	[["Luis", "Nineteen years I washed dishes at the steakhouse. I said, one day, my own place."], ["Norb", "How many seats?"], ["Luis", "One. I like to get it right."]],
	[["Norb", "Do you do takeout?"], ["Luis", "You may take yourself out, sir, whenever you're ready."]],
	[["Luis", "The inspector came. He sat at the table. He cried at the potato."], ["Norb", "Did you pass?"], ["Luis", "He's a very lonely man. Yes."]],
	[["Luis", "We are fully booked tonight."], ["Norb", "There's nobody here."], ["Luis", "I'm holding it for you."], ["Norb", "...Oh."]]]
const REVIEWS := ["\"FINE.\"", "\"I'D COME BACK.\"", "\"THE BEST TABLE IN TOWN.\""]

const THELMA := [
	[["Thelma", "If it's got a name in it, I return it. If it hasn't, I give it one."], ["Norb", "What is all this?"], ["Thelma", "It's what people put down for a second, dear. Forty four years of seconds."], ["Norb", "And you kept it?"], ["Thelma", "Somebody's got to be where things are."], ["Thelma", "I know your face. Have a look at the little table. That one's been waiting a while."]],
	[["Thelma", "I find a lot on the bench by the Falls. People go there to think, and it weighs less without the umbrella."]],
	[["Norb", "What's the oldest thing in here?"], ["Thelma", "Me, dear. Then the ice skate."]],
	[["Thelma", "A man came for his keys once. He'd lost them in 1983."], ["Norb", "Was he pleased?"], ["Thelma", "He'd been in the garage the whole time. He was VERY pleased."]],
	[["Norb", "Do you ever lose anything?"], ["Thelma", "I lost a husband. At the county fair."], ["Norb", "I'm sorry."], ["Thelma", "Oh, no, he turned up. He's shelf four."], ["Norb", "..."], ["Thelma", "His GLASSES, dear. He's at work."]]]

const DELPHINE := [
	[["Miss Delphine", "Shoes. Hands. Elbows. Sit."], ["Norb", "I'm not here for a lesson."], ["Miss Delphine", "Nobody is. They're here because their mother dropped them off."], ["Norb", "My mother didn't..."], ["Miss Delphine", "She called ahead."], ["Norb", "..."], ["Miss Delphine", "That is a joke. I have three. One of the notes on this piano has gone bad, and at my age, they all sound like they're trying. Find it for me."]],
	[["Miss Delphine", "I have taught this town to play for fifty one years."], ["Norb", "Is anybody any good?"], ["Miss Delphine", "The dog at number nine has promise."]],
	[["Norb", "Can you play something?"], ["Miss Delphine", "I can. I'm saving it."], ["Norb", "For what?"], ["Miss Delphine", "Applause."]],
	[["Miss Delphine", "Your mother played, you know."], ["Norb", "Mom did? Was she good?"], ["Miss Delphine", "She was loud. In a small town, it comes to the same thing."]],
	[["Miss Delphine", "The black keys aren't wrong notes. Everybody treats them like wrong notes."], ["Norb", "I've ALWAYS said that. About other things."]]]


static func fit(home: String, r: HsHomes.Fit) -> bool:
	match home:
		"boxes":
			r.put("bulb", 4.5, 3.4)
			r.put("rug", 4.6, 4.0, 0, {"w": 3.0, "d": 2.0, "c": "5a6a70"}, "", "", "", {"free": true})
			r.put("hs_in_box", 7.9, 0.6, 0, {"t": "BEDDING", "n": 1}, "bed", "BEDDING", "There's a pillow on top of it. The pillow's from the car.")
			r.put("hs_in_box", 7.05, 0.6, 0, {"t": "BEDDING 2", "n": 2})
			r.put("lawnchair", 1.2, 1.5, 40, {}, "chair", "A lawn chair", "It's a lawn chair. He's worn a HOLLOW in it. That's nine years of sitting.")
			r.put("phone", 0.1, 3.2, 90, {}, "phone", "The phone", "There's a number on it. It's not HIS number. He's been taking somebody's messages.")
		"lava":
			r.put("bulb", 4, 3.2, 0, {"lc": "ffb080"})
			r.put("couch", 3.5, 0.62, 0, {"c": "5a6a8a"}, "couch", "The couch", "There aren't any cushions on it. They're all doing a job.")
			r.put("tv", 0.5, 1.6, 90, {}, "tv", "The TV", "It's a volcano show. Nobody's watching it. They're LIVING it.")
			r.put("table", 6.3, 4.9, 0, {"w": 1.4, "d": 0.9}, "table", "The table", "It's an island. There's a flag on it. It's a sock.")
			r.put("counter", 6.0, 0.4, 0)
			r.put("hs_in_jar", 7.0, 0.4, 0, {}, "jar", "The cookie jar", "", {"reach": 1.35})
			r.p.set_meta("hs_cushions", range(LAVA_AT.size()).map(func(i: int) -> Node3D: return r.put("hs_in_cushion", LAVA_AT[i].x, LAVA_AT[i].y, i * 23.0, {"c": ["d8a840", "5a8aa8", "8aa85a", "c87a9a", "e0dcc8"][i % 5]}, "", "", "", {"free": true})))
		"hide":
			r.put("bulb", 4.5, 3.4)
			r.put("curtain", 0.12, 4.9, 90, {"c": "7a5a6a"}, "curtain", "A curtain", "", {"reach": 1.3})
			r.put("couch", 3.0, 1.7, 0, {"c": "6a7a5a"}, "couch", "The couch", "")
			r.put("hs_in_wardrobe", 5.4, 0.4, 0, {}, "wardrobe", "The wardrobe", "")
			r.put("hs_in_lump", 4.8, 4.4, 0, {}, "rug", "The rug", "")
			r.put("laundry", 7.6, 0.6, 0, {}, "laundry", "A laundry basket", "")
			r.put("hs_in_dial", 0.35, 2.4, 90, {"tall": true}, "clock", "A grandfather clock", "")
			r.put("plant", 8.3, 3.4, 0, {}, "plant", "A plant", "")
			r.put("trophies", 1.2, 0.4, 0, {}, "cups", "Her trophies", "\"HIDE AND SEEK, COUNTY CHAMPION, 1987.\" \"1988.\" \"1989.\" After that they couldn't find her to GIVE her one.")
			r.put("armchair", 7.4, 5.2, 225, {"c": "8a6a4a"}, "chair", "A chair", "I checked it. It's a chair. She's done a chair BEFORE, apparently.")
			r.put("poster", 3.3, 0.07, 0, {"t": "HAVE YOU\nSEEN ME?\n(NO)", "px": 0.16}, "poster", "A poster", "It's her. She put it up herself.")
		"table":
			r.put("bulb", 4, 3.2, 0, {"lc": "ffc070", "e": 1.4})
			r.put("rug", 4.0, 3.7, 0, {"w": 2.6, "d": 2.2, "c": "7a2e2e"}, "", "", "", {"free": true})
			r.put("table", 4.0, 3.6, 0, {"w": 1.1, "d": 0.9, "set": true}, "table", "The table", "", {"reach": 1.5})
			r.put("chair", 4.0, 2.8, 0)
			r.put("stove", 6.5, 0.45, 0, {}, "stove", "The stove", "One pot. One pan. One of everything. It's like the start of a fairy tale.")
			r.put("counter", 5.6, 0.45, 0)
			r.put("sink", 7.4, 0.45, 0)
			r.put("hs_in_lectern", 1.0, 5.0, 0, {}, "book", "The reservations", "It's every night for nineteen months. They all say \"HOLD.\"")
			r.put("coatrack", 0.5, 3.4, 90, {}, "coats", "The coat check", "Ticket number one. He's only got the one ticket. It's laminated.")
			r.put("picture", 2.4, 0.07, 0, {"w": 0.9, "h": 0.6, "c": "a86a4a"}, "photo", "A photograph", "It's the back of a steakhouse. There's somebody at the sink, waving. He's got a menu in his OTHER hand.")
			r.put("plant", 0.6, 0.6)
			r.put("waitbench", 6.4, 5.7, 180, {}, "wait", "The waiting area", "It's for when it's full. It's been full once. That was me.")
		"lost":
			r.put("bulb", 4.5, 3.2)
			for i in 4: r.put("hs_in_shelf", 1.2 + i * 1.75, 0.3, 0, {"n": i}, "shelf%d" % i, ["Shelf one", "Shelf two", "Shelf three", "Shelf four"][i], [
				"\"UMBRELLA, SORRY FOR ITSELF.\" \"UMBRELLA, FINE.\" \"SOMEBODY'S LUNCH, 1991. (EMPTY, DON'T PANIC.)\"", "\"ONE ICE SKATE. HOPING FOR ANOTHER.\" She's put a BOW on it.",
				"\"KEY TO SOMETHING.\" \"KEY TO SOMETHING ELSE.\" I could be in here for weeks.", "\"GLASSES. (WALTER'S. HE CAN'T FIND THE SHELF.)\""][i])
			for i in 2: r.put("hs_in_shelf", 0.3, 2.0 + i * 1.75, 90, {"n": 5 + i}, "side%d" % i, "Another shelf", ["\"BALLOON. (WAS.)\"", "\"A GOOD IDEA, ON A NAPKIN. CAN'T READ IT.\" I can't read it either. I feel sick."][i])
			r.put("armchair", 7.9, 2.0, 270, {"c": "8a6a7a"})
			r.put("rug", 5.6, 3.4, 0, {"w": 3.2, "d": 2.2, "c": "6a5a7a"}, "", "", "", {"free": true})
		"piano":
			r.put("bulb", 4.5, 3.2, 0, {"e": 1.4})
			r.put("rug", 4.6, 2.6, 0, {"w": 3.2, "d": 2.4, "c": "4a5a4e"}, "", "", "", {"free": true})
			r.put("hs_in_piano", 4.5, 0.55, 0, {}, "keys", "The piano", "", {"reach": 1.5})
			r.put("stool", 4.5, 1.4, 0)
			r.put("hs_in_metronome", 6.0, 0.5, 0, {}, "tick", "A metronome", "Tick. Tick. Tick. It's not counting UP to anything. I asked.")
			r.put("shelf", 0.35, 1.2, 90, {"of": "books", "n": 3}, "books", "Sheet music", "\"SCALES.\" \"MORE SCALES.\" \"SCALES: THE RECKONING.\"")
			r.put("chair", 0.6, 3.6, 90, {}, "wait", "The waiting chair", "It's where the mothers sit. Somebody's scratched \"HOW LONG\" on the arm.")
			r.put("chair", 0.6, 4.3, 90)
			r.put("poster", 2.4, 0.07, 0, {"t": "PRACTICE.\nI CAN TELL.", "px": 0.16}, "sign", "A sign", "She CAN tell. I haven't even touched it, and she can tell.")
			r.put("plant", 8.3, 0.6)
			r.put("armchair", 7.7, 2.4, 270, {"c": "6a3a3a"})
			for i in 6: r.put("chair", 3.2 + (i % 3) * 1.1, 5.0 + (i / 3) * 0.95, 180)
			r.put("filing", 0.45, 5.6, 90, {}, "files", "Her students", "Fifty one years of them, A to Z. Under P it says \"PLUNKETT, B. LOUD.\"")
		_: return false
	return true


static func fill(home: String, r: HsHomes.Fit) -> void:
	match home:
		"boxes":
			r.person("Hollis", 3.0, 3.5, 20)
			var open := HsHomes.num("boxes")
			for i in BOXES.size():
				var px := 2.35 + (i % 4) * 0.95 if i < 4 else 6.9
				var pz := 0.6 if i < 4 else 1.9 + (i - 4) * 0.85
				if i >= open:
					if not r.has("b%d" % i): r.put("hs_in_box", px, pz, 0, {"t": BOXES[i][0], "n": i}, "b%d" % i, "\"%s\"" % BOXES[i][0].replace("\n", " "))
				elif not r.has("o%d" % i):
					if r.has("b%d" % i): r.gone("b%d" % i)
					var hung: bool = BOXES[i][1] == "picture"
					r.put(BOXES[i][1], 1.6 if hung else px, 0.07 if hung else pz, 0, {"t": "BOXES"}, "o%d" % i, BOXES[i][2], BOXES[i][3])
			r.p._mark_paths()
		"lava":
			r.person("Augie", 3.0, 1.35, 0, "cheer")
			r.person("Posy", 6.3, 5.75, 180)
			r.person("Moe", 1.4, 1.7, 60, "sit")
			_cushions(r.p)
		"hide":
			if _spot == "": _hides()
		"table": r.person("Luis", 5.2, 2.6, 0)
		"lost":
			r.person("Thelma", 5.0, 2.2, 0)
			var his := HsHomes.num("done_lost") > 0
			if r.has("mine") and r.p.things["hs_lost_mine"].get("his", false) == his: return
			if r.has("mine"): r.gone("mine")
			r.put("hs_in_mitten", 6.6, 3.6, 0, {"t": "NORB'S"} if his else {}, "mine", "The little table", "", {"reach": 1.4})
			r.p.things["hs_lost_mine"].his = his
		"piano": r.person("Miss Delphine", 6.0, 2.2, 300)


# ================================================================ the floor is lava

static var _lava := false
static var _hot := 0.0
static var _dead := 0

static func _missing() -> Array:
	return LAVA_WITHOUT[mini(HsHomes.num("lava_n"), LAVA_WITHOUT.size() - 1)] if _dead < 4 else [] # they put them back, for somebody who keeps dying


static func _cushions(p: Place) -> void:
	for i in LAVA_AT.size(): p.get_meta("hs_cushions")[i].visible = i not in _missing()


static func _on_land(p: Place, at: Vector3) -> bool:
	var h: Vector2i = HsHomes.where(p, "lava").at
	for i in LAVA_AT.size():
		if i in _missing(): continue
		var q: Vector2 = Vector2(at.x - h.x, at.z - h.y) - LAVA_AT[i]
		if absf(q.x) < 0.56 and absf(q.y) < 0.56: return true
	return at.x - h.x > 6.0 and at.z - h.y < 1.7 # by the counter


static func _to_start(g: Game) -> void:
	var h: Vector2i = HsHomes.where(g.place, "lava").at
	g.route = PackedVector3Array()
	g.norb.position = Vector3(h.x + LAVA_AT[0].x, 0, h.y + LAVA_AT[0].y)
	_hot = 0.0


static func _erupt(s: Story) -> void:
	_lava = true
	_dead = 0
	_cushions(s.g.place)
	_to_start(s.g)
	Sound.play("whoosh", -4.0, 0.7)
	s.g.ui.toast("The floor's lava", "Get to the cookie jar, on the cushions. A quick step over a gap's all right.", Color("ff9a78"))


static func beat(g: Game, home: String, dt: float) -> void:
	if home != "lava": _lava = false
	if _lava:
		_hot = 0.0 if _on_land(g.place, g.norb.position) else _hot + dt
		if _hot > Settings.by(0.75, 0.5):
			_dead += 1
			Sound.play("fizz", -4.0, 0.8)
			var l: Array = BURNT[(_dead - 1) % BURNT.size()]
			g.bark(l[1], g.place.folk[l[0]])
			_to_start(g)
			if _dead == 4:
				_cushions(g.place)
				g.ui.toast("They've put some cushions back", "\"He's OLD,\" somebody said.", Color("ff9a78"))
	if g.place.has_meta("hs_homes") and not HsHomes.where(g.place, "hide").is_empty(): _seek(g, home, dt)


## For the robot: straight from one cushion to the next, no faster than he walks, with more of them gone each time.
static func cross(g: Game, bad: Callable) -> void:
	var h: Vector2i = HsHomes.where(g.place, "lava").at
	for go_ in 4:
		_erupt(g.story)
		for i in LAVA_AT.size():
			if i in _missing(): continue
			var to := Vector3(h.x + LAVA_AT[i].x, 0, h.y + LAVA_AT[i].y)
			while g.norb.position.distance_to(to) > 0.05:
				g.norb.position = g.norb.position.move_toward(to, 2.4 * 0.033)
				if g.place.hits(g.norb.position, 0.2): bad.call("there's something in the way of cushion %d" % i)
				beat(g, "lava", 0.033)
				if _dead > 0: break
			if _dead > 0: break
		if _dead > 0: bad.call("nobody could get across, with %d gone" % _missing().size())
		await go(g.story, "hs_lava_jar")
	if HsHomes.num("lava_n") < 3: bad.call("he got there, and it didn't count")


# ================================================================ hide and seek

static var _spot := "" # where she is. Empty once she's been found
static var _looked := 0
static var _was := ""
static var _tell := 6.0

static func _hides() -> void:
	var n := HsHomes.num("hide_n")
	_looked = 0
	_spot = HIDE[(n * 3 + 2) % HIDE.size()] if n < HIDE.size() else "behind" if n == HIDE.size() else HIDE[randi() % HIDE.size()]


static func _seek(g: Game, home: String, dt: float) -> void:
	if home != "hide" and _was == "hide" and _spot == "": # he's gone out, and that's long enough
		if g.place.folk.has("Nora"): g.place.drop("Nora")
		_hides()
	if home == "hide" and _was != "hide" and _spot != "":
		g.bark("\"...ninety nine. A HUNDRED.\" Who said that?" if HsHomes.num("hide_n") == 0 else "She's hidden again. I can FEEL her not breathing.")
		_tell = 7.0
	_was = home
	if home != "hide" or _spot in ["", "behind"]: return
	_tell -= dt
	if _tell > 0.0: return
	_tell = 7.0
	var d: float = g.place.things["hs_hide_" + _spot].at.distance_to(g.norb.position)
	g.bark("\"Cold.\" ...That came from everywhere." if d > 4.5 else "\"Warmer.\" She can't HELP herself." if d > 2.4 else "\"Hot.\" It was a very small \"hot.\"")


static func _look_in(s: Story, spot: String) -> void:
	var g := s.g
	if _spot == "":
		g.bark("She's standing right there. It'd be rude.")
		return
	_looked += 1
	Sound.play("rustle")
	if spot != _spot and not (_spot == "behind" and _looked > 3):
		g.bark(NOT_THERE[(_looked + HsHomes.num("hide_n")) % NOT_THERE.size()])
		return
	var n := HsHomes.num("hide_n")
	HsHomes.put("hide_n", n + 1)
	var at := g.norb.position
	var from: Vector3 = g.place.things["hs_hide_" + spot].at
	if _spot == "behind": from = at - g.norb.facing() * 1.1
	var to := g.place.nearest_free(at + (from - at).limit_length(0.9) + Vector3(0.5, 0, 0.5))
	g.place.person("Nora", to.x, to.z)
	g.face(g.place.folk["Nora"], g.norb)
	g.face(g.norb, g.place.folk["Nora"])
	Sound.play("pop")
	if _spot == "behind":
		_spot = ""
		await Workshop.say(s, [["Nora", "Boo."], [func() -> void: Sound.play("scream", -8.0)], ["Norb", "How long have you been behind me?"], ["Nora", "Since the front door. Since the mailbox."], ["Norb", "I turned around. I turned around four times."], ["Nora", "I know, dear. So did I."],
			["Nora", "That was my best one. I've been saving it since 1987. I never had anybody come back eight times to see it."], ["Norb", "..."], ["Norb", "Nobody's ever wanted me to FIND them before."], ["Nora", "Well. You keep looking. That's rare."]])
		HsHomes.done("hide")
		G.nerve = minf(1.0, G.nerve + 0.3)
		g.ui.toast("Found her, eight times", "It's a record. It was the ONLY record.", UI.AMBER)
	else:
		_spot = ""
		var more: Array = [["Nora", "Nora. County champion. Nobody's come LOOKING since about 1996."], ["Norb", "You've been hiding since 1996?"], ["Nora", "I took breaks."], ["Nora", "Go on out, and come back in. I'll do you a better one."]] if n == 0 else [["Nora", "Out you go. No peeking."]]
		await Workshop.say(s, FOUND[spot] + more)
	G.save()


# ================================================================ using things, and talking to people

static func go(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("hs_boxes_b") and id != "hs_boxes_bed":
		await _box(s, int(id.right(1)))
		return true
	if id.begins_with("hs_hide_") and id.trim_prefix("hs_hide_") in HIDE:
		await _look_in(s, id.trim_prefix("hs_hide_"))
		return true
	match id:
		"hs_lava_jar": await _cookie(s)
		"hs_table_table": await _dine(s)
		"hs_lost_mine": await _mitten(s)
		"hs_piano_keys": await _tune(s)
		_: return false
	G.save()
	return true


static func meet(s: Story, who: String) -> bool:
	var g := s.g
	match who:
		"Hollis":
			if HsHomes.num("boxes") >= BOXES.size(): await g.talk(HsHomes.next("hollis2", HOLLIS_DONE))
			else: await g.talk(HsHomes.next("hollis", HOLLIS))
		"Augie", "Posy", "Moe":
			if _lava:
				await g.talk([[["Augie", "Go go go go GO!"]], [["Posy", "Don't LOOK at it! Looking makes it hotter!"]], [["Moe", "I'm rooting for the lava."]]][KIDS.find(who)])
				return true
			await g.talk(HsHomes.next("lava", LAVA_TALK))
			if await Workshop.choose(s, ["Cross the lava", "Stay on fire"]) == 0: _erupt(s)
			else: g.bark("I'll burn. I've got things to do.")
		"Nora": await g.talk(HsHomes.next("nora", [[["Nora", "I can't hide with you LOOKING at me. Out. Then in again."]], [["Norb", "What's the secret?"], ["Nora", "Want to be found. Just not yet."]], [["Nora", "I hid from a census once. According to the government, that couch lives alone."]], [["Norb", "Have you ever hidden from THEM?"], ["Nora", "Who's them?"], ["Norb", "Exactly. EXACTLY."]]]))
		"Luis": await g.talk(HsHomes.next("luis", LUIS))
		"Thelma": await g.talk(HsHomes.next("thelma", THELMA))
		"Miss Delphine": await g.talk(HsHomes.next("delphine", DELPHINE))
		_: return false
	return true


static func _box(s: Story, i: int) -> void:
	var g := s.g
	if not HsHomes.rested("box", 240.0):
		g.bark(Fresh.of(["He's still getting over the last one. He's gone a bit pale.", "One at a time. He's got a system. The system's lying down.", "Not yet. He's writing that one down on his arm."]))
		return
	var n := HsHomes.num("boxes")
	if i != n: # they come out in the order they're written
		g.bark("There's one on top of it. It's always the one underneath.")
		g.ui.toast("\"%s\"" % BOXES[n][0].replace("\n", " "), "That one's next. He says they've got to come out in order.", UI.DIM)
		return
	Sound.play("rustle")
	await Workshop.say(s, BOXES[n][4])
	HsHomes.put("boxes", n + 1)
	HsHomes.now("box")
	fill("boxes", HsHomes.at_home(g.place, "boxes"))
	Sound.play("thump", -6.0)
	if n + 1 == BOXES.size():
		HsHomes.done("boxes")
		G.cred += 1
		g.ui.toast("Unpacked", "It only took nine years, and somebody to hold the other end.", UI.AMBER)
	else: g.ui.toast("%d down, %d to go" % [n + 1, BOXES.size() - n - 1], "He's going to need a minute.", UI.DIM)


static func _cookie(s: Story) -> void:
	var g := s.g
	if not _lava:
		if HsHomes.num("t_lava") == 0: await meet(s, "Augie")
		else: g.bark("\"You can't just WALK to it! You'd be DEAD!\" ...He's got a point. I should talk to them.")
		return
	_lava = false
	var n := HsHomes.num("lava_n")
	HsHomes.put("lava_n", n + 1)
	Sound.play("cheer", -6.0)
	match n:
		0: await Workshop.say(s, [["Augie", "He DID it! He did it, and he's only a bit dead!"], ["Norb", "It's all in the knees."], ["Posy", "Throw them! Throw us the cookies!"], [null, "munch"], ["Moe", "I dropped mine in the lava."], ["Norb", "...It's gone, Moe. You have to let it go."], ["Augie", "You can come back. We're going to make it harder."]])
		1: await Workshop.say(s, [["Posy", "We took TWO cushions away!"], ["Norb", "I noticed. I noticed with my shins."], ["Augie", "Are you a grown up?"], ["Norb", "Opinions differ."], [null, "munch"], ["Moe", "He's not a grown up."]])
		2: await Workshop.say(s, [["Augie", "Nobody's EVER done it with four gone."], ["Posy", "Dad tried. He's got a bad back now."], ["Norb", "What did he do wrong?"], ["Moe", "He got a job."], ["Norb", "..."], ["Posy", "We made you a certificate. It's a napkin."], ["Norb", "\"THIS MAN IS FIRE PROOF.\" It's got a gold star on it."], ["Norb", "I've been to night school. I never got a star."]])
		_: await Workshop.say(s, [[null, "munch"], ["Moe", "He's still got it."], ["Norb", "I never put it down."]])
	if n == 2:
		HsHomes.done("lava")
		G.cred += 1
		g.ui.toast("Officially fireproof", "It's on a napkin. It's signed.", UI.AMBER)
	if n < 3: G.nerve = minf(1.0, G.nerve + 0.2)
	_cushions(g.place)


static func _dine(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_luis") == 0:
		await meet(s, "Luis")
	if not HsHomes.rested("dine", 420.0):
		await g.talk([["Luis", "The kitchen is resting. I am the kitchen."]])
		return
	var n := HsHomes.num("dined")
	var d: Array = DISHES[n % DISHES.size()]
	HsHomes.now("dine")
	await Workshop.say(s, [["Luis", "Tonight there is one thing on the menu. \"%s.\"" % d[0]], ["Norb", ["I'll have that.", "I was HOPING you'd say that.", "Give me a minute. ...That one."][n % 3]], [null, "ding"]] + d[1] + [[null, "munch"], ["Norb", ["...", "It's hot in the middle. And at the sides.", "I've eaten in a basement for sixteen years. This has got a window."][n % 3]]])
	HsHomes.put("dined", n + 1)
	G.nerve = minf(1.0, G.nerve + 0.2)
	if n == 0: await Workshop.say(s, [["Norb", "What do I owe you?"], ["Luis", "Four dollars. Or tell me the truth about it."], ["Norb", "...I'll tell you the truth. I'm good at that. Nobody ever takes it as payment."]])
	var i := await Workshop.choose(s, REVIEWS)
	HsHomes.put("stars", HsHomes.num("stars") + i)
	await Workshop.say(s, [["Luis", ["\"Fine.\" ...Fine is not nothing. Fine is the bottom step. I'll be here.", "He'd come back! I'm putting it in the window. I'm getting a window.", "The best table... Sir. It's the ONLY table. I'll take it."][i]]])
	if n + 1 == DISHES.size():
		await Workshop.say(s, [["Luis", "That's the whole menu. You've had all of it. Nobody has ever had all of it."], ["Norb", "What happens now?"], ["Luis", "Now you're a regular. Regulars don't order. They say \"the usual,\" and I get to guess."], ["Norb", "I've never HAD a usual."]])
		HsHomes.done("table")
		G.cred += 1
		g.ui.toast("A regular", "There's a little card on the table now. It says Norb.", UI.AMBER)


static func _mitten(s: Story) -> void:
	var g := s.g
	if HsHomes.num("done_lost") > 0:
		g.bark("\"NORB'S. HE KNOWS WHERE IT IS.\"")
		return
	if HsHomes.num("t_thelma") == 0: await meet(s, "Thelma")
	await Workshop.say(s, [["Norb", "It's a mitten. It's a small one. The label says \"BOY, WORRIED.\""], ["Norb", "..."], ["Norb", "That's mine."], ["Thelma", "I can't just hand it over, dear. Anybody could say that. Tell me about it."], ["Thelma", "Where did you lose it?"]])
	await Workshop.quiz(s, ["By the Falls, looking up", "In a snowball fight", "At a party"], [["Thelma", ""], ["Thelma", "I don't think you were in many of those, dear."], ["Thelma", "You didn't stay long enough to take them off."]], 0)
	await Workshop.say(s, [["Thelma", "Looking up. Yes. You stood there till your nose went blue. I was on the bench. What's written inside?"]])
	await Workshop.quiz(s, ["My name", "A secret code", "\"L\""], [["Thelma", ""], ["Thelma", "It says Norb. If that's a code, it's not a good one."], ["Thelma", "There's an L on the other hand, I expect."]], 0)
	await Workshop.say(s, [["Thelma", "In your mother's writing. I'd have brought it over, but I only had a first name. And then you got so tall."], ["Thelma", "One more. What were you worried about?"]])
	await Workshop.choose(s, ["That they'd come", "That they wouldn't"])
	await Workshop.say(s, [["Thelma", "..."], ["Thelma", "Well. It's yours. Would you like it back?"], ["Norb", "..."], ["Norb", "It won't fit. And I'd only LOSE it."], ["Norb", "Can it stay here? It's the only thing I've ever lost that somebody was looking after."], ["Thelma", "I'll change the label."]])
	HsHomes.done("lost")
	G.nerve = 1.0
	Sound.play("chime")
	fill("lost", HsHomes.at_home(g.place, "lost"))
	g.ui.toast("\"NORB'S. HE KNOWS WHERE IT IS.\"", "It's the best thing anybody's written about me.", UI.AMBER)


static func _tune(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_delphine") == 0: await meet(s, "Miss Delphine")
	if not HsHomes.rested("tune", 420.0):
		await g.talk([["Miss Delphine", "It's behaving. Leave it while it's behaving."]])
		return
	var n := HsHomes.num("tuned")
	await g.play(Scale.new({"n": n}))
	HsHomes.now("tune")
	HsHomes.put("tuned", n + 1)
	match n:
		0:
			await Workshop.say(s, [["Miss Delphine", "There. Hear that? That's a scale. It goes up, and nobody gets hurt."], ["Norb", "What was wrong with them?"], ["Miss Delphine", "They'd been listening to the radio."], ["Miss Delphine", "Here. Eight dollars. It's what I charge, so it's what I pay."]])
			Purse.earn(g, 8, "For having ears.")
		1: await Workshop.say(s, [["Miss Delphine", "You've got an ear."], ["Norb", "I've got two."], ["Miss Delphine", "Don't spoil it."]])
		2:
			await Workshop.say(s, [["Miss Delphine", "All eight of them, in tune, on the same day. Sit down. I was saving this."], [null, "cn_pin"], ["Norb", "...What's it called?"], ["Miss Delphine", "I never named it. I wrote it when I was nineteen. You're the second person to hear it."], ["Norb", "Who was the first?"], ["Miss Delphine", "I was, dear."], ["Norb", "..."], ["Miss Delphine", "This is where the applause goes."], [null, "cheer"]])
			HsHomes.done("piano")
			G.nerve = minf(1.0, G.nerve + 0.3)
			g.ui.toast("The second person ever to hear it", "I'm not going to say what it sounded like.", UI.AMBER)
		_: await Workshop.say(s, [["Miss Delphine", ["It'll go again by Thursday. They do.", "Better. It sounds like a piano, and not like a decision.", "Thank you. The dog's here at four. I'd like it nice."][n % 3]]])


class Scale extends Mini:
	## Eight notes, and one of them's off. It can be heard, and it can be seen: its string shakes. Three times.
	const SCALE := [1.0, 1.1225, 1.26, 1.335, 1.498, 1.682, 1.888, 2.0]
	const OFF := [[1.07, 0.93, 1.055], [0.95, 1.05, 0.955], [1.045, 0.958, 1.04]]
	var at_ := 0
	var bad := 3
	var round_ := 0
	var ring := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
	var said := "Listen to them all first."
	var show_ := 0.0 # it plays them through by itself
	var next := 0
	var wait := 0.0
	var not_it: Array = []

	func begin() -> void:
		_deal()

	func _deal() -> void:
		var was := bad
		while bad == was: bad = randi() % 8
		next = 0
		show_ = 0.0
		not_it = []

	func auto() -> void:
		end(1.0)

	func hit(i: int) -> void:
		ring[i] = 1.0
		Sound.play("cn_pin", -4.0, SCALE[i] * (OFF[mini(int(o.get("n", 0)), 2)][round_] if i == bad else 1.0))

	func step(dt: float) -> void:
		for i in 8: ring[i] = maxf(0.0, ring[i] - dt * 0.9)
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0 and not ended: _deal()
			return
		if next < 8:
			show_ += dt
			if show_ > 0.36:
				show_ = 0.0
				hit(next)
				next += 1

	func _input(e: InputEvent) -> void:
		if ended or next < 8 or wait > 0.0: return
		var way := int(e.is_action_pressed("g_right")) - int(e.is_action_pressed("g_left"))
		if way != 0:
			at_ = posmod(at_ + way, 8)
			hit(at_)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 8:
				if not key(i).has_point(mouse_at(e)): continue
				if at_ == i: choose()
				else:
					at_ = i
					hit(i)
		elif e.is_action_pressed("g_use"): choose()
		elif e.is_action_pressed("g_up"): next = 0
		else: return
		get_viewport().set_input_as_handled()

	func choose() -> void:
		hit(at_)
		if at_ != bad:
			if at_ not in not_it: not_it.append(at_)
			said = ["That one's lovely. It's only STANDING next to it.", "\"No, dear. Listen to how it ends.\"", "That one's fine. Now I feel bad for accusing it."][not_it.size() % 3]
			return
		round_ += 1
		Sound.play("item")
		if round_ >= 3:
			said = "That's all of them. They've been SPOKEN to."
			round_ = 2
			bad = -1
			end(1.0, 1.4)
			return
		said = ["That's the one. It KNEW, too.", "Got it. There's another one, trying to look innocent."][round_ - 1]
		wait = 1.3

	func key(i: int) -> Rect2:
		return Rect2(area.position + Vector2(120 + i * 80, 270), Vector2(74, 168))

	var case_: Scenery

	func _case() -> void: # with the front off it
		case_ = Scenery.new(self, Vector2(800, 400), 390, {"tilt": 0.0, "dim": 0.8})
		case_.m.box(case_.wall_at(400, 200, -0.3), Vector3(10.8, 5.5, 0.2), Color("4a2a1a"), 1)
		case_.panel(Rect2(56, 8, 688, 200), Color("8a5a34"), 1, 0.02).panel(Rect2(56, 8, 688, 32), Color("c89a40"), 0, 0.14).panel(Rect2(56, 188, 688, 14), Color("c89a40"), 0, 0.14)
		for x: float in [26.0, 774.0]: case_.panel(Rect2(x - 26, 0, 52, 400), Color("5e3620"), 1, 0.5)
		for i in 8:
			var r := key(i)
			var x := r.get_center().x - area.position.x - 40.0
			case_.m.at(case_.wall_at(x, 24, 0.2), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.09, 0.08, 0.1, Color("e8dcc0"), 0, 0, 12).at()
			case_.m.soft(case_.wall_at(x, r.get_center().y - area.position.y - 54.0, 0.1), Vector3(0.96, r.size.y / 75.0, 0.3), 0.04, Color("f0ece0"))
		case_.panel(Rect2(52, 384, 696, 16), Color("6e4228"), 1, 0.6)

	func _draw() -> void:
		frame("THE BAD NOTE", "%s: play them     %s: that's the bad one     %s: hear them all again" % ["Left and right", Controls.key("use"), "Up"])
		if case_ == null: _case()
		case_.show(self, area.position + Vector2(40, 54))
		for i in 8:
			var r := key(i)
			var x := r.get_center().x
			var top := area.position.y + 78
			var low := r.position.y - 14
			var pts := PackedVector2Array()
			var wild: float = ring[i] * (9.0 if i == bad else 3.0)
			for j in 25:
				var k := j / 24.0
				var bend := sin(k * PI) * sin(t * (31.0 if i == bad else 60.0) + (k * 9.0 if i == bad else 0.0)) * wild
				pts.append(Vector2(x + bend, lerpf(top, low, k)))
			draw_polyline(pts, Color("d8b060").lerp(Color.WHITE, ring[i] * 0.6), 3.0, true)
			if ring[i] > 0.02: draw_rect(r, Color(1.0, 0.85, 0.5, ring[i] * 0.55))
			if i in not_it: middle(r.get_center() + Vector2(0, 14), "fine", 24, Color("8a867a"), Kit.hand)
			if i == at_ and next >= 8: draw_rect(r, UI.GREEN, false, 5.0)
		for i in 3: draw_circle(area.position + Vector2(400 + i * 40, 34), 9, UI.GREEN if i < round_ or bad == -1 else Color("3a3e40"))
		middle(Vector2(area.get_center().x, area.position.y + 480), said, 25, UI.TEXT, Kit.hand)
