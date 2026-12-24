class_name Knocks
extends RefCounted
## More for The Long Sit (endless.gd): house rules to play it under, and something small to decide most days.

## [name, what's different, how long he has to have lasted to try it]
const RULES := {
	"": ["The house as it is", "Nothing's changed. It never does.", 0],
	"open": ["Open house", "Nearly twice as many visitors. They give up a lot sooner.", 3],
	"dry": ["Dry house", "The fridge holds four cans, and that's it. He can carry a lot more down at night.", 4],
	"strict": ["Mom's rules", "She comes down at eight, every evening, to look at him. Dinner's twice the size.", 5],
	"bare": ["Nothing new", "No clear-outs. Three things from the last one, and that's his lot.", 6],
	"storm": ["The long storm", "Nobody much comes. Nor does Kiran, and there's no hot dinner. He starts with a full fridge, and everything runs down faster.", 7]}

## Something to decide: [what it says at the top, a few lines, what he can do about it].
## Each of those is [the words, one or more ways it could go: [what happens, what it does]].
## What it does: cans, tend, points and clothes are how many; fizz, food, web, rest and conv are how full;
## "visit" is who comes, "job" what goes wrong, "cat" (2 is a raccoon) and "card" somebody who deals with the next visitor.
const LIST := {
	"parcel": [["Norb", "There's a package on the stairs. It's for next door. It's HUMMING."],
		["Open it. For SAFETY", [["It's an electric blanket. It was on. It's on ME now.", {"rest": 0.35}], ["It's forty eight cans of cat food, and a card. The Commander's reading the card.", {"cat": 1}], ["It's a clock. It's EARLY. So am I, now.", {"rest": -0.15, "points": 4}]]],
		["Send it back up", [["She's come to say thank you. In PERSON. That's what you get.", {"visit": "Mrs. Hendershot", "tend": 2}]]]],
	"vacuum": [["Mom", "I'm coming down to vacuum, hon!"],
		["Let her", [["She found a floor. I didn't know it was that COLOR. She's left clean laundry. In a PILE.", {"clothes": 2, "conv": 0.15}]]],
		["\"It's ASLEEP, Mother!\"", [["She's thinking about that. It'll take her about an hour.", {"visit": "Mom"}]]]],
	"raccoon": [["Norb", "There's a raccoon at the window. He's looking at my tender. He's put his little HAND on the glass."],
		["Give him the tender", [["He's gone and sat on the third step. He's not letting anybody past. I've been ADOPTED.", {"tend": -1, "cat": 2}]]],
		["Draw the curtain", [["He's tapping. He's still tapping. It's a very SAD tap.", {"rest": -0.12}]]]],
	"survey": [["Norb", "It's a survey. On the phone. \"On a scale of one to ten.\" They want my OPINION."],
		["All two hundred questions", [["They were crying at the end. I've got loyalty points in a shop I've never HEARD of.", {"points": 9, "rest": -0.2}]]],
		["\"Eleven\", and hang up", [["I said it, and I hung up. It's the best I've felt all WEEK.", {"web": 0.25}]]]],
	"trial": [["Norb", "\"FREE TRIAL. INTERNET, BUT MORE.\" There's a button. It's very GREEN."],
		["Press the button", [["It's so FAST. I've been right in four places at once.", {"web": 0.6, "points": 4}], ["It's gone. It's all gone. The button's still green. It's LAUGHING.", {"job": "router"}]]],
		["Read the terms", [["It says \"by reading this you agree\". I've told everybody about it. I've told them in CAPITALS.", {"web": 0.2}]]]],
	"smoke": [["Norb", "Somebody's having a barbecue. It's coming under the DOOR. It's got a nose, and it's looking for mine."],
		["Hold his breath", [["I saw colors. I saw my GRANDMOTHER. She said \"stay in\".", {"rest": -0.12}]]],
		["Just a sniff", [["It was hickory. I licked the air. I'm not proud. I'm FULL, but I'm not proud.", {"food": 0.4, "conv": 0.2}]]]],
	"bowl": [["Norb", "It's Mother's old bowling bag. It weighs as much as a CHILD. A big one."],
		["Put it on the stairs", [["That's two loads of laundry's worth. My back's made a noise like a DOOR.", {"piles": 2, "rest": -0.18}]]],
		["Look inside", [["There's a ball, a shoe, and half a tender from 1989. ...It's kept.", {"food": 0.25}]]]],
	"weather": [["Norb", "\"It's the nicest day in eleven years.\" The weatherman's TAKEN HIS JACKET OFF."],
		["Turn it off", [["I turned it off so hard the knob's come away. I've still got it. It's MINE now.", {"web": -0.1}]]],
		["Watch the clouds, a bit", [["That was lovely. That was ten minutes of sky, and I never even STOOD.", {"rest": 0.25, "conv": 0.15}]]]],
	"signal": [["Norb", "Somebody next door's got faster internet than us. The password can't be \"password\"."],
		["Try it", [["It's \"password\". I'm IN. She'll be round. She logs EVERYTHING.", {"web": 1.0, "visit": "Mrs. Hendershot"}], ["It's \"password1\". She's not a FOOL.", {"web": 0.15}]]],
		["Leave it. He's a gentleman", [["I've written to the forum about how I didn't. Fourteen nods.", {"points": 4}]]]],
	"sale": [["Mom", "Norbert? I'm having a yard sale! Is any of this yours?"],
		["Sell her some laundry", [["Somebody BOUGHT it. Somebody's walking round in my slacks. They'll be let down.", {"clothes": -1, "points": 10}]]],
		["\"ALL of it, Mother!\"", [["She's brought it all back down. There's a chair leg, and a lot of corduroy.", {"clothes": 1, "conv": 0.08}]]]],
	"sunbeam": [["Norb", "A sunbeam's got in. It's on the rug. It's MOVING."],
		["Cover it up", [["It took a whole load. It's still in there. You can see it GLOWING.", {"clothes": -1, "points": 3}]]],
		["Sit in it", [["It's warm. It's like being a CAT. I had a dream about a lawn.", {"rest": 0.35, "conv": 0.18}]]]],
	"mouse": [["Norb", "The Commander's brought me something. It's in his mouth. He's very PROUD."],
		["Accept it", [["It was a sock. It's still a mess. He's on the stairs now. He's my SECOND.", {"cat": 1, "job": "cat"}]]],
		["\"No, thank you\"", [["He's put it in the fridge. He's put it ON the fridge. I've lost a can to it.", {"cans": -1}]]]],
	"raid": [["Norb", "It's the guild. They're one short. It'll take an hour. It always says an HOUR."],
		["Just the one hour", [["It was four hours. We lost to a DOOR. It was the best night of my life.", {"web": 0.7, "rest": -0.3}]]],
		["\"I've got a thing\"", [["They asked what thing. I said \"a bed\". They were very quiet.", {"rest": 0.15}]]]],
	"recall": [["Norb", "\"RECALLED: All Mountain Fizz with a number on the bottom.\" They've ALL got a number on the bottom."],
		["Drink one, to check", [["Nothing's happened. Except that I can hear ELECTRICITY.", {"cans": -1, "fizz": 1.0, "rest": 0.2}], ["It's flat. It was the flat ones. They've been HUMANE about it.", {"cans": -1, "food": -0.15}]]],
		["Send two back", [["They've sent a coupon, and a letter. It says \"sorry, Norbert\". They KNOW me.", {"cans": -2, "points": 12}]]]],
	"cookies": [["Norb", "There's a very small girl at the window. She's got cookies. She's got a CASH BOX."],
		["Buy some, through the gap", [["Six dollars. SIX. They're minty. She said \"pleasure\".", {"points": -6, "tend": 3}]]],
		["Explain what's behind them", [["She listened to all of it. Then she sold me a badge. She's sent her LEADER.", {"points": 3, "visit": "any"}]]]],
	"dark": [["Norb", "The power's gone. It's very dark. It's dark with the lights OFF."],
		["Light a candle", [["It's called \"Beach\". I've had to blow it out. It was giving me IDEAS.", {"conv": 0.12, "web": -0.1, "points": 3}]]],
		["Lie down till it's over", [["Eleven minutes. I had a whole NIGHT in there.", {"rest": 0.4, "web": -0.25}]]]],
	"door": [["Norb", "The door's open. At the top. There's a BREEZE. I can hear a bird, and he sounds like he's having a good time."],
		["Go up and shut it", [["I saw it. The outside. It was right THERE. It waved. That was a tree.", {"conv": 0.22}]]],
		["Shout until it shuts", [["It worked. Somebody shut it. From the INSIDE.", {"visit": "any"}]]]],
	"quiz": [["Norb", "It's a radio quiz. \"What's the capital of Ohio?\" It's a TRICK. It's always been a trick."],
		["\"Columbus.\"", [["I won. I WON. It's a canned ham. It's in the post. It's coming down the STAIRS.", {"food": 0.5}]]],
		["\"Who's ASKING?\"", [["They've put me through to somebody. He agrees with me. He's in a VAN.", {"web": 0.35}]]]],
	"standee": [["Norb", "They've thrown out a cardboard cowboy, at the video store. Kiran says I can have him."],
		["Put my hat on him", [["He's at the bottom of the stairs. He's a better listener than me. Whoever's next can have HIM.", {"card": 1}]]],
		["Keep the box he came in", [["It's a GOOD box. I've folded it up behind the laundry. It holds.", {"piles": 1}]]]],
	"letter": [["Norb", "It's a letter from the council. \"PROPOSED WINDOW.\" In MY WALL."],
		["Write back", [["Nineteen pages. With footnotes. They've withdrawn it. They've withdrawn the COUNCILLOR.", {"points": 7, "rest": -0.15}]]],
		["Put it under the bed", [["A man's come to measure. He's not on any list.", {"visit": "any"}]]]]}


static func open_rules(best: int) -> Array:
	return RULES.keys().filter(func(k: String) -> bool: return best >= int(RULES[k][2]))


## What it does, in a few words, for whoever would like to know.
static func adds_up(fx: Dictionary) -> String:
	var l := PackedStringArray()
	for k: String in fx:
		var n: Variant = fx[k]
		match k:
			"cans", "tend", "points": l.append("%+d %s" % [n, {"cans": "can", "tend": "tender", "points": "point"}[k] + ("" if absi(n) == 1 else "s")])
			"clothes": l.append("%s laundry" % ("more" if n > 0 else "less"))
			"piles": l.append("the stairs are blocked")
			"fizz", "food", "web", "rest": l.append("%s %s" % ["more" if n > 0 else "less", {"fizz": "fizz", "food": "full", "web": "online", "rest": "sleep"}[k]])
			"conv": l.append("a bit more talked into it")
			"visit": l.append("somebody's coming")
			"job": l.append("there's something to fix")
			"cat": l.append("the next visitor won't get past the stairs")
			"card": l.append("the next visitor gets the cardboard one")
	var all := ", ".join(l)
	return all.left(1).to_upper() + all.substr(1) + "."
