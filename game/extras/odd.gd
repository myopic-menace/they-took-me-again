class_name OddJobs
extends RefCounted
## Odd jobs. SPOILERS: docs/spoilers/odd-SPOILERS.md
## Norb hasn't got a job. He's got a card in the window of the Gulp 'n' Go, and now and then somebody puts a slip under it:
## a couch, a bag, a wall, a lawn or a knot. Three slips at a time, never two of a kind. What it pays goes in his purse
## (purse.gd), and nothing ever needs it. The games themselves are in odd_games.gd and odd_more.gd.
##
## Extras.box("odd"): slip_<0 to 2> (which one's up there), wait_<0 to 2> (seconds till there's another), last (the one he did
## last), best_<id> (stars, 1 to 3, or 4 for a mess that he was paid for anyway), jobs (how many he's done), met (he's read
## his own card).

const FACTS := ["There's a math problem about getting a couch around a corner. It took them fifty eight years. I did it on Tuesday.", "\"Sofa\" is Arabic. \"Couch\" is French. \"Settee\" is my grandmother's.",
	"A woman named Margaret Knight invented the machine for flat paper bags. A man tried to steal it. She took him to COURT, and she won.", "Eggs go on top. That isn't a rule. That's gravity.",
	"A dollar bill's mostly cotton. You can put it through the wash. I've put it through by ACCIDENT, for science.", "I don't have a job. I've got a card.", ["@Dot", "A bag's got five sides, Dot. You're only ever looking at two of them."],
	["@Gary", "Security's from the Latin for \"without care\", Gary. You could put that on a badge."], "You can't tie a knot in anything with more than three dimensions. It's been proved. That's where I'm keeping my cables.", "There's more of a lawn under the ground than on top of it. We're only seeing its hair.",
	["pudding", "That wall's got a wall under it. They ALL have."]]
const KINDS := ["couch", "bag", "wash", "mow", "knot"]
const TITLE := {"couch": "Something to shift", "bag": "Something to pack", "wash": "Something to wash", "mow": "Something to mow", "knot": "Something to undo"}
const WAIT := 150.0 # seconds of play before there's another slip where the last one was
const NEWS := {"odd": {"when": ["card", 6], "in": "pudding", "thing": "od_board", "after": ["shop", "book"], "say": ["Odd jobs", "My card's up outside the Gulp 'n' Go. Somebody's put a slip under it."], "c": "9ad07a"}}
const MEDALS := {"od_all": ["Self-Employed", "Every couch, bag, wall, lawn and knot. He doesn't have a boss. He's got a town.", "Do every odd job on the board."],
	"od_best": ["Odd Is Fine", "Three stars on the lot. He's put it on the card.", "Do every odd job on the board as well as it can be done."]}
const HATS := [["od_bag", "The Sack Cap", "It's a paper bag. I folded it. It's got a brim. It says \"THANK YOU\" on the inside, to me.", "won"]]

## kind, who wants it done, what's on the slip, the game's own options, what gets said before, and after
const JOBS := {
	"c_gus": ["couch", "Gus", "COUCH TO GO IN THE BARN. ONE OF THEM KEEPS STANDING UP FOR THE NEWS.", {"plan": "straight", "c": "8a5a3a"},
		[["Gus", "It's got to go through to the end. It's for Geraldine."], ["Norb", "You're giving a COW a couch?"], ["Gus", "I'm giving her the use of it."]],
		[["Gus", "She's looking at it."], ["Norb", "Does she like it?"], ["Gus", "She's looking at it."]]],
	"c_carl": ["couch", "Carl", "COUCH. THERE'S A CORNER. THERE'S A PLANT IN THE CORNER. MIND PHIL.", {"plan": "ell", "c": "4a7a5a"},
		[["Carl", "There's one corner. I'd have moved the plant, only he's settled."], ["Norb", "The plant's called Phil?"], ["Carl", "He came with it."]],
		[["Carl", "Now that's lovely. That's the same distance from the wall at both ends."], ["Norb", "You measured it?"], ["Carl", "I haven't yet."]]],
	"c_wanda": ["couch", "Wanda", "COUCH, BACK ROOM. PLEASE NOTE THE VASE.", {"plan": "ess", "c": "c84a5a"},
		[["Wanda", "It's for the back room, hon. I've been on my feet since 1988."], ["Norb", "What's wrong with the vase?"], ["Wanda", "Nothing. That's what I'd like you to note."]],
		[["Wanda", "Look at that. I could sit down."], ["Norb", "ARE you going to sit down?"], ["Wanda", "Oh, I shouldn't think so, hon."]]],
	"c_ida": ["couch", "Mrs. Hendershot", "ONE SETTEE. THE CAT IN THE HALL IS NOT TO BE DISTURBED. IT IS NOT MY CAT.", {"plan": "stairs", "c": "a88aa8"},
		[["Mrs. Hendershot", "You'll go around the cat, Norbert."], ["Norb", "Whose cat is it?"], ["Mrs. Hendershot", "I haven't liked to ask it."]],
		[["Mrs. Hendershot", "Very good. It'll want to go back next week."], ["Norb", "Why?"], ["Mrs. Hendershot", "So that I can see if I miss it."]]],
	"c_gary": ["couch", "Gary", "COUCH, TWO DOORWAYS. SECURITY WILL BE PRESENT (ME).", {"plan": "doors", "c": "4a5a7a"},
		[["Gary", "Two doorways. I've stood in them both. They're the same width as each other."], ["Norb", "And the couch?"], ["Gary", "I didn't stand in the couch."]],
		[["Gary", "I'll sign for that."], ["Norb", "You're signing for your OWN couch."], ["Gary", "Somebody's got to."]]],
	"c_quill": ["couch", "Ms. Quill", "ONE READING COUCH, THROUGH THE POTTERY. THERE ARE TEN. THERE SHOULD STILL BE TEN.", {"plan": "museum", "c": "7a6a4a"},
		[["Ms. Quill", "It's an exhibition of vases, Mr. Plunkett. We've had one visitor."], ["Norb", "What did they think?"], ["Ms. Quill", "It was the man delivering the vases."]],
		[["Ms. Quill", "People can sit, and look at the pottery."], ["Norb", "Or read a book?"], ["Ms. Quill", "One thing at a time."]]],
	"c_steve": ["couch", "Regular Steve", "HELLO. I HAVE A COUCH, LIKE EVERYBODY. IT IS AT THE WRONG END OF MY HOUSE.", {"plan": "u", "c": "7a8a9a"},
		[["Regular Steve", "IT IS A LONG WAY AROUND. I HAD THE HOUSE DONE THAT WAY."], ["Norb", "On purpose?"], ["Regular Steve", "I WAS ASKED IF I WANTED A HALL. I SAID HOW MUCH HALL IS REGULAR."]],
		[["Regular Steve", "NOW I WILL SIT ON IT, FOR THE TIME THAT PEOPLE DO."], ["Norb", "How long's that?"], ["Regular Steve", "I WAS HOPING THAT YOU KNEW."]]],
	"c_brad": ["couch", "Brad", "need a couch in the bathroom, don't make it weird", {"plan": "bath", "c": "c8a84a"},
		[["Brad", "Okay, so it's going in the bathroom."], ["Norb", "Why's it going in the bathroom?"], ["Brad", "Because I've got a TV in the bathroom. There's a perfectly rational explanation, Norb. That was it."]],
		[["Brad", "See? Totally normal."], ["Norb", "You can't open the DOOR now."], ["Brad", "I can open it a bit."]]],
	"b_steve": ["bag", "Regular Steve", "MY WEEKLY SHOPPING. IT IS THE SAME AS LAST WEEK. IT IS THE SAME AS EVERYBODY'S.", {"list": ["can", "can", "can", "can", "can", "can", "can", "can", "bread", "bread", "chips", "milk", "milk", "eggs"]},
		[["Regular Steve", "I HAVE A LIST. IT SAYS \"GROCERIES\"."], ["Norb", "That's eight cans of beans."], ["Regular Steve", "PERHAPS IT SHOULD BE MORE. I WILL PUT ONE IN THE CAR, FOR NEXT TIME."]],
		[["Regular Steve", "THANK YOU. I WILL CARRY IT IN THE ARMS THAT I HAVE."]]],
	"b_ida": ["bag", "Mrs. Hendershot", "GROCERIES. TWO BAGS OF CAT LITTER. NO REMARKS.", {"list": ["litter", "litter", "peach", "peach", "peach", "peach", "cake", "milk", "jar", "jar", "eggs"]},
		[["Mrs. Hendershot", "Not one word, Norbert."], ["Norb", "You don't HAVE a cat."], ["Mrs. Hendershot", "That was five words."]],
		[["Mrs. Hendershot", "It's for the driveway. It's the best thing there is, for ice."], ["Norb", "There hasn't BEEN any ice."], ["Mrs. Hendershot", "You see? It's very good."]]],
	"b_gus": ["bag", "Gus", "EGGS. DON'T TELL THE HENS.", {"list": ["eggs", "eggs", "eggs", "eggs", "eggs", "milk", "milk", "melon", "bread", "bread", "noodle"]},
		[["Norb", "You've got CHICKENS, Gus. You've got about thirty."], ["Gus", "They're having a week off."], ["Norb", "And the milk?"], ["Gus", "I don't like to ask twice in one day."]],
		[["Gus", "If anybody with feathers stops you, that's a bag of nails."]]],
	"b_brad": ["bag", "Brad", "party stuff. it's a party of like a lot of people. not just me", {"list": ["soda", "soda", "soda", "soda", "soda", "chips", "chips", "chips", "noodle", "noodle"]},
		[["Norb", "Who's coming to the party?"], ["Brad", "Loads of people. It's more of an online thing. They bring their own."], ["Norb", "So this is all for you."], ["Brad", "It's for the event."]],
		[["Brad", "...You can come, if you want. It's just me and the chips."], ["Norb", "I'm busy. I'm REALLY busy. What time?"]]],
	"b_gary": ["bag", "Gary", "SUPPLIES. ONE BAG. I NEED THE OTHER HAND FREE.", {"list": ["bulb", "bulb", "bulb", "bulb", "bulb", "can", "can", "can", "roll", "roll", "stick", "turkey"]},
		[["Gary", "One bag. The other hand's for the flashlight."], ["Norb", "What are all the bulbs for?"], ["Gary", "The flashlight."]],
		[["Gary", "Good, tight bag. If you ever want to work in a mall, don't. There's only one of us, and it's me."]]],
	"b_carl": ["bag", "Carl", "FIVE PIZZAS, FLAT. THEY'VE GOT TO STAY FLAT.", {"list": ["pizza", "pizza", "pizza", "pizza", "pizza", "soda", "soda", "cake", "peach", "peach", "jar"]},
		[["Carl", "It's hole five. The windmill's gone. I thought, what else is round?"], ["Norb", "You're making a windmill out of pizza?"], ["Carl", "Only the sails."]],
		[["Carl", "They've gone in lovely. That's a shame, really, I'll have to take them out again."]]],
	"b_lou": ["bag", "Lonesome Lou", "THIS ONE GOES OUT TO WHOEVER'S ON THE REGISTER. HEAVY ON THE BREAD.", {"list": ["stick", "stick", "bread", "bread", "turkey", "jar", "jar", "jar", "eggs", "eggs", "can"]},
		[["Lonesome Lou", "That's a long, long bread, friends. It's coming up on the belt now."], ["Norb", "Who are you talking to?"], ["Lonesome Lou", "I've been on my own a good while."]],
		[["Lonesome Lou", "And that was \"One Bag\", by Norbert. We'll be hearing more from him."], ["Norb", "...WILL we?"]]],
	"b_mom": ["bag", "Mom", "Norbert, it's your groceries. You can pack them yourself this once. Mom x", {"list": ["chips", "chips", "soda", "soda", "soda", "pizza", "pizza", "cereal", "bulb", "peach", "bread"]},
		[["Mom", "It's all yours, sweetheart. There's a peach in there."], ["Norb", "I didn't ask for a peach."], ["Mom", "No, you didn't, did you?"]],
		[["Norb", "You're paying me? For packing my own chips?"], ["Mom", "Well, you did it very nicely."], ["Mom", "Don't sit on the peach."]]],
	"w_dot": ["wash", "Dot", "SIDE WALL WANTS A WASH. YOU CAN'T READ IT. I'D LIKE TO KNOW WHAT I'M ADVERTISING.", {"wall": "dot", "found": "It's an advertisement for what's in there now. It's the same price."},
		[["Dot", "There's writing under there. It was here before I was."], ["Norb", "What does it say?"], ["Dot", "It says \"wash me\". That's a newer one."]],
		[["Dot", "\"Some cold.\" Well. At least they were honest."]]],
	"w_wanda": ["wash", "Wanda", "BACK OF THE DINER, HON. THE WALL NEEDS A WASH.", {"wall": "wanda", "found": "There's a doctor on it. He's having the third pie."},
		[["Wanda", "My aunt had something painted back there. Nobody remembers what."], ["Norb", "Somebody ALWAYS remembers. They're just not talking."], ["Wanda", "She ran out of wall, hon. That's all I know."]],
		[["Wanda", "Well, I'm not putting it back to a nickel."]]],
	"w_quill": ["wash", "Ms. Quill", "THE NORTH WALL OF THE LIBRARY. QUIETLY.", {"wall": "quill", "found": "It doesn't say please."},
		[["Ms. Quill", "Could you do it quietly?"], ["Norb", "It's a PRESSURE WASHER."], ["Ms. Quill", "Could you do it quietly for a pressure washer?"]],
		[["Ms. Quill", "The first librarian painted that herself. She only lent out four books."], ["Norb", "In a year?"], ["Ms. Quill", "She got them all back, though."]]],
	"w_dale": ["wash", "Sheriff Buckley", "OUTSIDE WALL. THERE'S AN OLD POSTER. I'VE BEEN MEANING TO FOLLOW IT UP.", {"wall": "dale", "found": "It wasn't a poster of a criminal. It was a job."},
		[["Sheriff Buckley", "There's a WANTED on there, under the moss. It's an open case."], ["Norb", "Since when?"], ["Sheriff Buckley", "Since before me. I'd sure like to bring somebody in for it."]],
		[["Sheriff Buckley", "Well, I'll be. That's how I got here. I saw that wall."], ["Norb", "So you're the guy."], ["Sheriff Buckley", "I've closed it, then. That's four this year."]]],
	"w_carl": ["wash", "Carl", "WALL BY HOLE NINE. PEOPLE KEEP HITTING IT. I'D LIKE IT TO BE A NICER WALL.", {"wall": "carl", "found": "It's a hole. It's painted. How many people have aimed at that?"},
		[["Carl", "It's a good wall. It's only that it's never been looked after."], ["Norb", "There's about two hundred DENTS in it. They're all in the same place."], ["Carl", "Are they? That's good shooting."]],
		[["Carl", "Oh, that's my dad's. He did love a joke. He never told anybody it was one."]]],
	"w_gary": ["wash", "Gary", "MALL, LOADING DOCK. THERE'S A FACE ON THE WALL. I DON'T LIKE HOW IT'S LOOKING AT ME.", {"wall": "gary", "found": "It's Gary. It's Gary with FIVE different mustaches."},
		[["Gary", "There's an eye, by the drainpipe. It follows you."], ["Norb", "ALL eyes follow you, Gary. That's what they're for."]],
		[["Gary", "1985, 1986, 1987... I'd forgotten 1987."], ["Norb", "What happened in 1988?"], ["Gary", "They ran out of paint. I kept the mustache in case."]]],
	"w_gus": ["wash", "Gus", "NORTH SIDE OF THE BARN. THERE'S A COW UNDER THERE. A PAINTED ONE.", {"wall": "gus", "found": "It's a wanted poster for a cow. It's got the wrong number of legs."},
		[["Gus", "My granddad painted it. So folks'd know who to bring back."], ["Norb", "Did it work?"], ["Gus", "They brought back everybody else's."]],
		[["Gus", "Five legs. He always said that one was the tail. We never liked to say."]]],
	"w_mom": ["wash", "Mom", "The side of the garage, sweetheart. Take your time over it. Mom x", {"wall": "mom", "found": "That's mine. I did that. I was six. I got the lights right and everything."},
		[["Mom", "It's only the garage, Norbert. It's gone a bit green."], ["Norb", "I'm a professional. I'll be the judge of how green it is."], ["Mom", "Go gently at the bottom. It's only chalk paint."]],
		[["Norb", "You never painted OVER it."], ["Mom", "Well, no. I had the ladder out once."], ["Mom", "You'd put your hat on me. In the picture. I've always liked that."], ["Norb", "...That's so they couldn't read your mind."], ["Mom", "I know, sweetheart."]]],
	"m_mom": ["mow", "Mom", "The back lawn, sweetheart. The mower's a little eager. Mom x", {"lawn": "mom"},
		[["Mom", "It doesn't have a brake, Norbert. Your father took it off to save weight."], ["Norb", "How do you stop it?"], ["Mom", "You run into something, hon."]],
		[["Mom", "That's lovely. You can see the hose."], ["Norb", "I thought that was a snake. I've been going around that since April."]]],
	"m_dale": ["mow", "Sheriff Buckley", "STATION LAWN. IT'S OVER THE LEGAL HEIGHT. I'D HAVE TO WRITE MYSELF UP.", {"lawn": "dale"},
		[["Sheriff Buckley", "Four inches is the limit. I measured it with a doughnut."], ["Norb", "A doughnut's THREE inches."], ["Sheriff Buckley", "Then I've been awful hard on folks."]],
		[["Sheriff Buckley", "That's legal. I'll tear up the ticket."], ["Norb", "You wrote it?"], ["Sheriff Buckley", "I wasn't going to play favorites."]]],
	"m_quill": ["mow", "Ms. Quill", "LIBRARY LAWN. IT'S BEEN TAKEN OUT AND NOT RETURNED TO ITS ORIGINAL LENGTH.", {"lawn": "quill"},
		[["Ms. Quill", "There's a hedgehog who reads out there in the evenings. Knock first."], ["Norb", "What does it read?"], ["Ms. Quill", "The ground, mainly."]],
		[["Ms. Quill", "Even all over. It's like a carpet."], ["Norb", "You've GOT a carpet."], ["Ms. Quill", "Now I've got two."]]],
	"m_ida": ["mow", "Mrs. Hendershot", "THE LAWN. THE GNOMES ARE WHERE THEY ARE FOR A REASON.", {"lawn": "ida"},
		[["Mrs. Hendershot", "If you hit one, you'll say sorry to it."], ["Norb", "They're made of concrete."], ["Mrs. Hendershot", "Then it'll be no trouble to be polite."]],
		[["Mrs. Hendershot", "Nigel's facing the wrong way."], ["Norb", "Which one's Nigel?"], ["Mrs. Hendershot", "The one who's facing the wrong way."]]],
	"m_pip": ["mow", "Ranger Pip", "PICNIC AREA AT THE FALLS. SOMEBODY LOST A PICNIC IN IT.", {"lawn": "pip"},
		[["Ranger Pip", "They only put the blanket down for a second."], ["Norb", "How long is that grass?"], ["Ranger Pip", "They're fine! They're in there. You can hear them."]],
		[["Ranger Pip", "There they are! And there's the potato salad."], ["Norb", "Don't eat the POTATO SALAD."], ["Ranger Pip", "They say it's from June."]]],
	"m_steve": ["mow", "Regular Steve", "MY LAWN PLEASE. TO THE USUAL LENGTH. (WHAT IS THE USUAL LENGTH?)", {"lawn": "steve"},
		[["Regular Steve", "I USED TO DO IT BY HAND. ONE AT A TIME. THE NEIGHBORS LOOKED OVER."], ["Norb", "With scissors?"], ["Regular Steve", "BY ASKING."]],
		[["Regular Steve", "IT IS ALL THE SAME NOW. HOW RESTFUL. PLEASE LET ME KNOW IF YOU DO CARPETS."]]],
	"m_carl": ["mow", "Carl", "HOLE SEVEN. IT'S MEANT TO BE FELT. IT ISN'T FELT ANY MORE.", {"lawn": "carl"},
		[["Carl", "It was plastic when I bought it."], ["Norb", "Plastic doesn't grow."], ["Carl", "Well, that's what I told it."]],
		[["Carl", "There's eleven balls in there. There's a putter. That's Dennis's putter."], ["Norb", "Who's Dennis?"], ["Carl", "He finished on eighteen, that's all I know."]]],
	"m_gus": ["mow", "Gus", "TOP FIELD. THE COWS SAID NO.", {"lawn": "gus"},
		[["Norb", "It's a field full of COWS, Gus. That's what they're for."], ["Gus", "They've had some of it. They say it's a bit samey."]],
		[["Gus", "That's a nice straight line you've got there."], ["Norb", "They're ALL straight. It can't do corners."], ["Gus", "Same as Geraldine."]]],
	"n_mom": ["knot", "Mom", "The Christmas lights, dear. I know what month it is. Mom x", {"knot": "lights"},
		[["Mom", "I put them away so carefully."], ["Norb", "They're in a ball."], ["Mom", "It was a very careful ball."]],
		[["Mom", "Oh, and they all come on! We never had them all come on."], ["Norb", "One of them's still flashing."], ["Mom", "That one's always been like that. It's happy."]]],
	"n_brad": ["knot", "Brad", "dog walking. it went fine. need a second person asap", {"knot": "leads"},
		[["Brad", "Okay, so I'm walking eight dogs."], ["Norb", "You're lying DOWN, Brad."], ["Brad", "There's a rational explanation. There was a squirrel."]],
		[["Brad", "Thanks. Seriously. I thought I lived there now."], ["Norb", "That big one's not on a leash."], ["Brad", "That one's not mine. He's just been really supportive."]]],
	"n_ida": ["knot", "Mrs. Hendershot", "MY WOOL. IT WAS NOT THE CAT. I HAVE NOT GOT A CAT.", {"knot": "wool"},
		[["Mrs. Hendershot", "It was wound, and I turned my back."], ["Norb", "I've got string at home. I've got a BOARD of it. Nobody touches mine."], ["Mrs. Hendershot", "Nobody'd dare, Norbert."]],
		[["Mrs. Hendershot", "Very neat. I'll make you something with it."], ["Norb", "Make me a vest."], ["Mrs. Hendershot", "I'll make you a small square."]]],
	"n_kiran": ["knot", "Kiran", "Extension cords, behind the counter. I've traced one of them back to itself.", {"knot": "plugs"},
		[["Kiran", "Every one of these is plugged into another one of these."], ["Norb", "So where's the power coming from?"], ["Kiran", "I'd rather not say it out loud in case it stops."]],
		[["Kiran", "There's one left over. It's still on."], ["Norb", "What's it plugged into?"], ["Kiran", "Let's leave that one."]]],
	"n_wanda": ["knot", "Wanda", "SPAGHETTI NIGHT, HON. IT'S SET. I NEED SOMEBODY WITH PATIENCE, OR A FORK.", {"knot": "pasta"},
		[["Wanda", "I left it for one minute. It was the wrong minute."], ["Norb", "You want me to untangle spaghetti."], ["Wanda", "Wash your hands, hon."]],
		[["Wanda", "Look at that. Now THAT'S served in a line. I could charge double."], ["Norb", "Did I hear \"charge DOUBLE\"?"], ["Wanda", "Not to you, hon."]]],
	"n_lou": ["knot", "Lonesome Lou", "CABLES AT THE STATION. ONE OF THEM IS THE STATION.", {"knot": "radio"},
		[["Lonesome Lou", "Don't unplug the gray one, friend."], ["Norb", "They're ALL gray."], ["Lonesome Lou", "Then you see my trouble."]],
		[["Lonesome Lou", "And we're back, folks. We've been off since Sunday, it turns out."], ["Norb", "Did anybody call?"], ["Lonesome Lou", "Nobody could've got through. That's what I'm going to tell myself."]]],
	"n_pip": ["knot", "Ranger Pip", "KITE DAY! IT WAS LAST SATURDAY! THEY'RE STILL UP!", {"knot": "kites"},
		[["Ranger Pip", "Thirteen kites! One sky!"], ["Norb", "Where are the kids?"], ["Ranger Pip", "Oh, they went home. They tied them to me."]],
		[["Ranger Pip", "My feet are on the ground! Both of them!"], ["Norb", "They weren't?"], ["Ranger Pip", "Not since Saturday!"]]],
	"n_gary": ["knot", "Gary", "MALL LIGHTS. ALL OF THEM. THE OTHER GUY PUT THEM AWAY. THERE ISN'T ANOTHER GUY.", {"knot": "more"},
		[["Gary", "Three hundred feet. I wound it around my arm."], ["Norb", "And then?"], ["Gary", "And then I needed my arm."]],
		[["Gary", "I'm going to write down how you did that."], ["Norb", "I moved the ends."], ["Gary", "Slower."]]]}
const AGAIN := {"couch": ["It's got to go back. I've changed my mind. It was better there. I THINK it was.", "It's the same couch. It's a new carpet. Nobody moves twice for a carpet, I said. They're moving twice.", "They've sat on it. They've talked it over. It's facing the wrong way."],
	"bag": ["It's the same groceries. They've EATEN the other ones.", "Same list as before. I know this list. I've seen this list. I'm going to pack it better.", "They asked for me. By name. Well, by \"him\"."],
	"wash": ["It's gone green again. It's a wall. It's outside.", "There's been weather. There's been a bird. I'm needed.", "It's the same wall, and I've got a fresh tank, and I know where the WINDOW is."],
	"mow": ["It's grown back. That's all grass knows how to do.", "Same lawn. Same mower. The gnomes have been moved. They've been moved back.", "It's an inch too long. I didn't measure it. They did."],
	"knot": ["It was straight when I LEFT it.", "Somebody's put it in a drawer. That's all it takes. Everybody knows about drawers.", "It's done it again. I think it likes the company."]}
const PAID := ["It's a mess. They paid me anyway. I think it was to stop.", "It's done. Nobody said it was good. Somebody said \"oh\".", "That's good work. I'd have had ME back.", "PERFECT. They don't make them like me. There was only the one."]
const PAY := [4, 8, 11, 15] # by stars
const FIRST := 5 # and that much more the first time
const FAR := 8 # and up to that much for going to see them, instead of doing it from the card
const AT := Vector3(35.7, 0, 61.6) # where the card is


static func box() -> Dictionary:
	return Extras.box("odd")


static func at(k: String) -> int:
	return int(box().get(k, 0))


static func put(k: String, n := 1) -> void:
	box()[k] = n


static func of(kind: String) -> Array:
	return JOBS.keys().filter(func(k: String) -> bool: return JOBS[k][0] == kind)


static func done() -> int:
	return JOBS.keys().filter(func(k: String) -> bool: return at("best_" + k) > 0).size()


static func stars(k: String) -> int:
	return at("best_" + k) % 4


static func medal(id: String) -> bool:
	return id == "od_all" and done() == JOBS.size() or id == "od_best" and JOBS.keys().all(func(k: String) -> bool: return stars(k) == 3)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "od_bag": return false
	var c := Color("c8a070")
	m.box(Vector3(0, y + 0.09, 0), Vector3(0.36, 0.2, 0.34), c, 15).box(Vector3(0, y + 0.0, 0.02), Vector3(0.52, 0.03, 0.5), c.darkened(0.12), 15).box(Vector3(0, y + 0.03, 0), Vector3(0.38, 0.05, 0.36), Color("3a6a4a"))
	return true


static func ready() -> bool:
	return G.did("files") and G.special == "" and G.hero == "Norb" and Pace.open("odd")


## What he did before anybody thought to pay him for it.
static func owed() -> int:
	var n := 0
	for k: String in Nights.ORDER: if Nights.at("paid_" + k) == 0: n += Nights.stars(k) * Nights.WAGE
	for k: String in HmSits.SITS: if Homes.at("paid_" + k) == 0: n += HmSits.stars(k) * HmSits.WAGE
	return n


## Which one's up in that place on the card, or "".
static func slip(i: int) -> String:
	if float(box().get("wait_%d" % i, 0.0)) > 0.0: return ""
	var k := str(box().get("slip_%d" % i, ""))
	if JOBS.has(k): return k
	var up: Array = range(3).map(func(j: int) -> String: return str(box().get("slip_%d" % j, "")))
	var kinds := KINDS.filter(func(q: String) -> bool: return not up.any(func(u: String) -> bool: return JOBS.has(u) and JOBS[u][0] == q))
	var last := str(box().get("last", ""))
	var all := JOBS.keys().filter(func(q: String) -> bool: return JOBS[q][0] in kinds and q != last)
	var fresh := all.filter(func(q: String) -> bool: return at("best_" + q) == 0)
	if done() < 5: # an easy one of each to begin with, and whatever he hasn't tried goes first
		fresh = fresh.filter(func(q: String) -> bool: return q == of(JOBS[q][0])[0])
		if fresh.is_empty(): fresh = all.filter(func(q: String) -> bool: return at("best_" + q) == 0)
		k = fresh[0] if not fresh.is_empty() else all.pick_random()
	else:
		var again := fresh.is_empty()
		if again: fresh = all
		var some: Array = fresh.map(func(q: String) -> String: return JOBS[q][0]) # any kind as likely as the next, however many are left of it
		var kind: String = KINDS.filter(func(q: String) -> bool: return q in some).pick_random()
		fresh = fresh.filter(func(q: String) -> bool: return JOBS[q][0] == kind)
		k = fresh.pick_random() if again else fresh[0] # they get harder as they go
	box()["slip_%d" % i] = k
	return k


static func tick(_g: Game, dt: float) -> void:
	for i in 3:
		var w := float(box().get("wait_%d" % i, 0.0))
		if w > 0.0: box()["wait_%d" % i] = maxf(0.0, w - dt)


static func people(p: Place) -> void:
	if p.key == "pudding" and ready() and not p.things.has("od_board"): p.put("od_board", AT.x, AT.z, 0, {}, {"id": "od_board", "name": "Norb's card", "free": true, "reach": 1.7})


static func wants(id: String) -> bool:
	return id == "od_board" and (at("met") == 0 or range(3).any(func(i: int) -> bool: return slip(i) != "" and at("best_" + slip(i)) == 0))


static func verb(id: String) -> String:
	return "" if id != "od_board" else "Read it" if at("met") == 0 else "Look at the slips"


static func use(s: Story, id: String) -> bool:
	if id != "od_board": return false
	if at("met") == 0:
		await Workshop.say(s, [["Norb", "\"ODD JOBS. ODD IS FINE. ASK FOR NORBERT. NO MORNINGS.\""], ["Norb", "That's my card. That's been up since March. It's had one reply, and it was the gas bill."], ["Norb", "...There's slips under it. There's three. With MONEY on them."],
			["Norb", "\"MORE IF YOU COME AND SEE US.\" It's on all of them. ...That's a LOT to ask."], ["Norb", "I'm not getting a job. I want that understood. A job's every day. This is only NOW and then."]])
		put("met")
		var back := owed()
		if back > 0:
			await Workshop.say(s, [["Norb", "And there's an ENVELOPE. \"FOR ALL THE NIGHTS, AND THE HOUSES. WE PASSED THE HAT. YOU NEVER ASKED.\""], ["Norb", "You're supposed to ask?"]])
			Purse.earn(s.g, back, "Back pay. Everybody chipped in. There's a button in there too.")
			for k: String in Nights.ORDER: if Nights.stars(k) > 0: Nights.put("paid_" + k)
			for k: String in HmSits.SITS: if HmSits.stars(k) > 0: Homes.put("paid_" + k)
	var up := range(3).map(func(i: int) -> String: return slip(i))
	if up.all(func(k: String) -> bool: return k == ""):
		s.g.bark("Nothing. The town's couches are all where it WANTS them. Somebody'll change their mind.")
		return true
	var m := Slips.new({"up": up})
	await s.g.play(m)
	if m.chosen != "": await work(s, m.chosen)
	return true


## Whoever wants it done will tell him so.
static func chat(s: Story, who: String) -> Array:
	if not ready() or at("met") == 0 or not s.g.at_large(): return []
	for i in 3:
		var k := slip(i)
		if k != "" and JOBS[k][1] == who: return [["Do that odd job", func() -> void: await OddJobs.work(s, k, OddJobs.walked(s.g))]]
	return []


## What going to see them is worth: nothing from around the corner, and most if he's left town for it.
static func walked(g: Game) -> int:
	if g.place.key != "pudding": return FAR
	var off := Vector2(g.norb.position.x - AT.x, g.norb.position.z - AT.z).length()
	return 0 if off < 40.0 else FAR / 2 if off < 120.0 else FAR


static func work(s: Story, k: String, extra := 0) -> void:
	var g := s.g
	var j: Array = JOBS[k]
	var kind: String = j[0]
	var first := at("best_" + k) == 0
	if first: await Workshop.say(s, j[4])
	else: await Workshop.say(s, [["Norb", Fresh.of(AGAIN[kind])]])
	var opts: Dictionary = j[3].duplicate()
	opts["who"] = j[1]
	g.lock()
	await g.ui.fade(1.0, 0.3)
	var m: Mini = OddGames.Couch.new(opts) if kind == "couch" else OddGames.Bag.new(opts) if kind == "bag" else OddGames.Wash.new(opts) if kind == "wash" else OddMore.Mow.new(opts) if kind == "mow" else OddMore.Knot.new(opts)
	g.ui.fade(0.0, 0.3)
	var n := clampi(int(await g.play(m)), 0, 3)
	n = g.fair(n)
	g.loose()
	put("best_" + k, 4 if n == 0 and first else at("best_" + k) if n < stars(k) or n == 0 else n)
	put("jobs", at("jobs") + 1)
	box()["last"] = k
	for i in 3:
		if box().get("slip_%d" % i, "") == k:
			box().erase("slip_%d" % i)
			box()["wait_%d" % i] = WAIT
	if first or n > 1: await Workshop.say(s, j[5] if first and n > 0 else [["Norb", PAID[n]]])
	Purse.earn(g, PAY[n] + (FIRST if first else 0) + Perks.more("odd") + extra, "★".repeat(n) + "☆".repeat(3 - n) + "  " + PAID[n] + (" And $%d for coming all this way." % extra if extra > 0 else ""))
	G.points += 1 + (2 if first else 0)
	if j[1] in Astir.FOLK and (n == 3 or n == 0): Astir.nudge(j[1], 1 if n == 3 else -1) # they talk
	if done() == JOBS.size() and "od_bag" not in G.owned: await s._new_hat("od_bag")
	G.save()


static func play(w: String) -> Mini:
	if w == "od_slips":
		put("best_c_gus", 2)
		return Slips.new({"up": ["c_gus", "n_ida", "m_dale"]})
	if w.begins_with("od_couch"): return OddGames.Couch.new({"plan": OddGames.Couch.PLANS.keys()[int(w.substr(8))], "who": "Gus"})
	if w.begins_with("od_bag"): return OddGames.Bag.new(JOBS[of("bag")[int(w.substr(6))]][3].merged({"show": 1}))
	if w.begins_with("od_wash"): return OddGames.Wash.new(JOBS[of("wash")[int(w.substr(7))]][3].merged({"show": 1}))
	if w.begins_with("od_mow"): return OddMore.Mow.new(JOBS[of("mow")[int(w.substr(6))]][3])
	if w.begins_with("od_knot"): return OddMore.Knot.new(JOBS[of("knot")[int(w.substr(7))]][3])
	return null


class Slips extends Workshop.Paper:
	## His card, and what's under it.
	var chosen := ""
	var n := 0
	var no := 0.0

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func begin() -> void:
		while n < 2 and o.up[n] == "": n += 1

	func auto() -> void:
		chosen = o.up[n]
		end(1.0)

	func step(dt: float) -> void: no -= dt

	func card(i: int) -> Rect2:
		return Rect2(area.position + Vector2(16 + i * 292, 176), Vector2(264, 322))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var was := n
		if e.is_action_pressed("g_right"): n = posmod(n + 1, 3)
		elif e.is_action_pressed("g_left"): n = posmod(n - 1, 3)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseMotion: for i in 3: if card(i).has_point(mouse_at(e)): n = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and not card(n).has_point(mouse_at(e)): return
			if o.up[n] != "":
				chosen = o.up[n]
				Sound.play("paper")
				end(1.0)
			else:
				no = 0.5
				Sound.play("bonk", -8.0)
		else: return
		if was != n: Sound.play("pick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		draw_rect(area.grow(18), Color("4a5a50"))
		draw_rect(area.grow(4), Color("a88a60"))
		for i in 60: draw_circle(area.position + Vector2((i * 173) % 880, (i * 97) % 540), 2.0, Color(0.3, 0.18, 0.08, 0.25))
		var top := Rect2(area.position + Vector2(200, 10), Vector2(480, 148))
		sheet(top, Color("fff6c8"))
		middle(Vector2(top.get_center().x, top.position.y + 50), "ODD JOBS", 40, Color("8a2a2a"), Kit.hand)
		middle(Vector2(top.get_center().x, top.position.y + 86), "ODD IS FINE. ASK FOR NORBERT.", 25, INK, Kit.hand)
		middle(Vector2(top.get_center().x, top.position.y + 120), "NO MORNINGS.", 25, INK, Kit.hand)
		middle(Vector2(area.get_center().x, area.end.y - 8), "%s: take the job     %s: leave it" % [Controls.key("use"), Controls.key("back")], 21, Color("2a1a0a"))
		text(area.position + Vector2(708, 40), "He's got $%d" % Purse.cash(), 22, Color("2a1a0a"), Kit.bold)
		text(area.position + Vector2(8, 40), "%d of %d done" % [OddJobs.done(), OddJobs.JOBS.size()], 22, Color("2a1a0a"), Kit.bold)
		for i in 3:
			var r := card(i)
			if i == n: r.position.x += sin(t * 60.0) * 5.0 * maxf(0.0, no)
			if o.up[i] == "":
				draw_rect(r, Color(0, 0, 0, 0.12))
				if i == n: draw_rect(r.grow(4), UI.AMBER, false, 3.0)
				hand(r.position + Vector2(24, 140), "(Nothing here. Somebody'll want doing by and by.)", 22, Color("3a2414"), 216)
				continue
			var k: String = o.up[i]
			var j: Array = OddJobs.JOBS[k]
			if i == n: draw_rect(r.grow(7), UI.AMBER)
			sheet(r, {"couch": Color("f6f0dc"), "bag": Color("cfe4f0"), "wash": Color("f4d4dc"), "mow": Color("e4f0c8"), "knot": Color("e0d4f4")}[j[0]])
			draw_circle(r.position + Vector2(132, 12), 6.0, Color("b8443a"))
			hand(r.position + Vector2(18, 48), OddJobs.TITLE[j[0]], fit(Kit.hand, OddJobs.TITLE[j[0]], 25, 232), Color("8a2a2a"), 236)
			hand(r.position + Vector2(18, 84), j[2], 21, INK, 232, 180)
			hand(r.position + Vector2(18, 262), "signed, " + (j[1] as String), 19, Color("4a4a5a"), 232)
			var got := OddJobs.stars(k)
			if OddJobs.at("best_" + k) == 0: hand(r.position + Vector2(18, 298), "$%d to $%d" % [OddJobs.PAY[1] + OddJobs.FIRST + Perks.more("odd"), OddJobs.PAY[3] + OddJobs.FIRST + Perks.more("odd")], 24, Color("2a6a3a"), 232)
			else:
				hand(r.position + Vector2(18, 298), "$%d to $%d" % [OddJobs.PAY[1] + Perks.more("odd"), OddJobs.PAY[3] + Perks.more("odd")], 24, Color("2a6a3a"), 140)
				for q in 3: _star(r.position + Vector2(166 + q * 30, 292), 11.0, q < got)

	func _star(c: Vector2, r: float, on: bool) -> void:
		var pts := PackedVector2Array()
		for i in 10: pts.append(c + Vector2.from_angle(-PI / 2 + i * PI / 5) * (r if i % 2 == 0 else r * 0.45))
		draw_colored_polygon(pts, Color("d89a2a") if on else Color(0, 0, 0, 0.15))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	return OddProps.prop(kind, m, o)


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the odd jobs: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	box().clear()
	Extras.box("purse").clear()
	Extras.box("nights").clear()
	Extras.box("homes").clear()
	Nights.put("stars_farm", 2)
	need.call(owed() == 16, "owed the wrong amount")
	await g.go("pudding", "gulp")
	g.ui.fade(0.0, 0.0)
	if not need.call(g.place.things.has("od_board") and wants("od_board"), "no card"): return
	need.call(walked(g) == 0, "$%d for walking nowhere" % walked(g))
	g.norb.position.x += 60.0
	need.call(walked(g) == FAR / 2, "$%d for a walk" % walked(g))
	g.norb.position.x -= 60.0
	var q: Dictionary = g.place.things["od_board"]
	var way := g.place.path(g.place.nearest_free(g.norb.position), q.at)
	if not need.call(not way.is_empty() and way[-1].distance_to(q.at) < 1.8, "can't get to the card"): return
	if g._robot.film != "":
		g.norb.position = g.place.nearest_free(q.at + Vector3(0.9, 0, 1.0))
		g.place.enter(g.norb.position)
		await g._robot.snap("card")
	for plan: String in OddGames.Couch.PLANS: # it starts in the clear, and it's not there already
		var c := OddGames.Couch.new({"plan": plan, "who": "Gus"})
		g.ui.over.add_child(c)
		await g.get_tree().process_frame
		need.call(c.hits(c.a, c.b) == 0 and not c.home(), "a couch that starts in a wall: " + plan)
		c.queue_free()
	for n in JOBS.size():
		for i in 3: box().erase("wait_%d" % i)
		var up: Array = range(3).map(func(i: int) -> String: return slip(i))
		if not need.call(up.all(func(q: String) -> bool: return JOBS.has(q)) and JOBS[up[0]][0] != JOBS[up[1]][0] and JOBS[up[1]][0] != JOBS[up[2]][0] and JOBS[up[0]][0] != JOBS[up[2]][0], "two the same: %s" % [up]): return
		var new := up.filter(func(q: String) -> bool: return at("best_" + q) == 0)
		if not need.call(not new.is_empty(), "nothing new up, with %d done" % done()): return
		var k: String = new[0]
		if n < 2 and k == up[0]: await s.use("od_board") # off his card, by hand. After that it's quicker to be told
		else: await work(s, k)
		print("GADGET ", k, ": ", at("best_" + k), " stars, $", Purse.cash())
		if not need.call(g.busy == 0, "still busy after " + k): return
		if not need.call(at("best_" + k) > 0 and slip(up.find(k)) == "", "it's still up: " + k): return
	need.call(medal("od_all") and "od_bag" in G.owned, "never did them all: %d" % done())
	need.call(Purse.cash() >= JOBS.size() * 9 and Purse.cash() <= JOBS.size() * 20 + 16 and owed() == 0, "paid wrong: %d" % Purse.cash())

