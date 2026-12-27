class_name Clients
extends RefCounted
## SPOILERS. People come to him. Once the town's heard of him, somebody asks for him at the door, comes down the stairs and tells him
## what's happened. He can take it or not, and then it's in The Files like any other. One at a time, and the bigger ones want a bigger name.
## Once he's got the office (office.gd), some of them would rather be seen going in there.
##
## A case with "client": {who, rank (what he has to be called by now, see Standing.RANKS), pay (dollars, on top of what the Post pays),
## office (they'll only come to the office), door (what they tell him), yes, no (what they say to it)}.
##
## Extras.box("clients"): "known" {case: 1} he's been told about it, "told" {case: 1} and took it there and then, "next" when somebody may
## turn up. How they all end: docs/spoilers/clients-SPOILERS.md

const REST := 540.0 # seconds from one client's case being over to the next of them
const SOON := 12.0 # and how long he's been home before anybody asks for him

const KID := "Some Kid"
const ONE := "One Peterson"
const TWO := "The Other Peterson"
const IDA := "Mrs. Hendershot"
const DALE := "Sheriff Buckley"
const STEVE := "Regular Steve"
const QUILL := "Ms. Quill"

const CASES := [
	{"id": "cl_dollar", "from": 2, "turn": 6, "sticker": "locked", "proves": [2, 1], "tell": 2, "title": "A Dollar Too Much",
		"client": {"who": "Marlene", "rank": 2, "pay": 12, "yes": "Thank you, dear. I'd leave a deposit, but that's how it started.", "no": "I'll put you down as pending. You're used to that, dear.",
			"door": [["Marlene", "Is this Norbert Plunkett's basement?"], ["Norb", "Who wants to know?"], ["Marlene", "Your bank, dear."], ["Norb", "Is it about the dollar?"], ["Marlene", "It's about A dollar. It isn't yours."],
				["Marlene", "I balance the drawer at four. There's one account, so it isn't a long job. For three weeks now, it's come out wrong."], ["Norb", "You've been robbed."], ["Marlene", "I've been given nineteen dollars. There's a form for being robbed. There isn't one for this."],
				["Marlene", "The man from head office is coming with his own pencil. I'd like to know whose it is before he asks."]]},
		"lead": "Marlene at First Pudding Savings balances the drawer every day at four. For three weeks, there's been too much in it. Somebody's robbing a bank backward.",
		"stops": [
			{"at": "up_counter", "place": "up_town", "hint": "First Pudding Savings, in Upper Pudding. Have a look at the counter, where the money turns up.", "no": "That's how many are gone, dear. It isn't where they've gone.", "got": "The dollars are under the blotter, folded very small. There are six pen chains on that counter, and two pens.",
				"talk": [["Norb", "It's a very clean counter. Six little chains, for six pens. Two pens."], ["Marlene", "They walk off, dear. They always have. I've got a box of them."], ["Norb", "And where do you find the dollars?"], ["Marlene", "Under the blotter. Folded up small."], ["Norb", "Like somebody was hiding it."], ["Marlene", "Like somebody was sorry."]]},
			{"at": "cl_bench", "place": "up_town", "hint": "Whoever it is comes in while she's open. There's a bench outside First Pudding Savings. I'll sit on it, and see who comes out looking pleased with himself.", "got": "Lyle the barber came out with something in his pocket. It clicks. He's written his own name with it, twice.",
				"find": {"kind": "follow", "him": "Lyle", "seed": 7, "notes": ["He's got one hand in his pocket. He's walking like there's an egg in it.", "He's stopped. He's written his own name on a receipt. He's holding it out to look at it.", "Click. Click. He's shut his eyes. Click."]},
				"talk": [["Norb", "He went in with a coupon, and he came out with a secret."], ["Norb", "That's not what a robber looks like. That's a man who's bought himself something nice."]]},
			{"at": "@Gladys", "place": "up_town", "hint": "Gladys at the fire department in Upper Pudding sees everybody go by, and she writes it all in the log. Ask her what she's writing it with.", "got": "Gladys has a pen from the bank, with four inches of chain on it. She went pink. She says it's paid for.",
				"talk": [["Norb", "That's a nice pen, Gladys."], ["Gladys", "You don't have to lean on it. It just goes."], ["Norb", "It's got four inches of chain on it."], ["Gladys", "..."], ["Gladys", "It's paid for."]]}],
		"at": "@Marlene", "place": "up_town", "hint": "Back to Marlene, at the bank. She'll want it in round numbers.",
		"talk": [["Marlene", "Another one this morning. That's twenty."], ["Norb", "Have you ever sold anything, Marlene?"], ["Marlene", "It's a bank, dear. We've never sold anything in our lives."]],
		"q": ["Somebody's washing money, one dollar at a time", "It's head office. They're testing you", "They're buying your pens, and they're too polite to say so"], "right": 2,
		"wrong": ["With whose soap, dear? It's twenty dollars.", "Head office has never tested anything. It hasn't occurred to them.", ""],
		"after": [["Marlene", "They're not for sale. They're on a chain."], ["Norb", "That's how people know they're good."], ["Marlene", "They cost the bank forty cents."], ["Norb", "And they're leaving you a dollar."], [null, "tick"], ["Marlene", "..."],
			["Marlene", "Mr. Plunkett, that's the best month this bank has ever had."], ["Norb", "How's my account doing?"], ["Marlene", "One dollar and twelve cents, dear. We can't all be pens."]],
		"truth": "Half of Upper Pudding's been buying pens from a bank that doesn't sell them. They each waited till Marlene looked away, and then they overpaid. It's the only heist I've ever seen that made a profit.",
		"end": "There are twenty-six pens gone, and twenty dollars. So six people haven't paid. ...I've got one of those pens. I've had it since 2009.",
		"post": ["BANK MAKES MONEY", "\"It wasn't on purpose,\" says bank", "First Pudding Savings has had its best month on record, after customers were found to be secretly buying its pens. The bank will now sell them openly. Sales have stopped."]},

	{"id": "cl_sale", "from": 2, "turn": 7, "sticker": "question", "tell": 2, "title": "Not For Sale",
		"client": {"who": "Enid", "rank": 2, "pay": 14, "yes": "Good. Come at suppertime. Everybody else does.", "no": "Then I'll sit here a minute, if it's all the same to you. It's lovely and warm.",
			"door": [["Enid", "Is it always this warm down here?"], ["Norb", "It's the boiler."], ["Enid", "I'm not complaining. I may stay."], ["Enid", "Strangers keep walking into my house. At suppertime. One of them opened the oven and said, \"Original.\""], ["Norb", "What do they want?"], ["Enid", "Three bedrooms. We've got one."],
				["Enid", "There's a sign on the lawn that says we're for sale. I pull it up, and I put it in the trash. In the morning, there's another one."], ["Norb", "Have you asked Burt?"], ["Enid", "If he's selling the house without telling me, I'd like to know it before I ask him."]]},
		"lead": "There's a FOR SALE sign on Enid and Burt's lawn, on Pickle Street. Enid didn't put it there. She throws it out every night, and every morning there's another one.",
		"stops": [
			{"at": "cl_sign", "place": "pudding", "hint": "Enid and Burt live at the west end of Pickle Street. The sign's out front. Have a look at BOTH sides of it.", "no": "That says it's been used before. So has my sofa.", "got": "The sign's been used twice. The front says \"FOR SALE.\" The back says \"LOST,\" in crayon.",
				"talk": [["Norb", "\"FOR SALE.\" It's been knocked in with a shoe. There's a heel mark on the top."], ["Norb", "A real estate agent's got a mallet. So this isn't one."], ["Norb", "There's something on the back. It's crayon. \"LOST.\" And the rain's had the rest of it."], ["Norb", "Nobody loses a house. They're very easy to find."]]},
			{"at": "@" + KID, "place": "pudding", "hint": "Crayon, and shoes that size. That's Some Kid. He's outside Circuit Barn, on Maple Street. He scares easily.", "no": "I haven't got anybody called Boulder. I've got a rock.", "got": "Some Kid puts up the signs. He's lost somebody called Boulder, who's gray, and doesn't hurry.",
				"talk": [["Norb", "You're the only person in town with crayon on both elbows."], [KID, "It's art."]], "mini": "clients:kid",
				"then": [["Norb", "What's his name?"], [KID, "Boulder. If you see him, don't call him. He won't come. He'll just look like he's thinking about it."]]},
			{"at": "cl_rock", "place": "pudding", "hint": "Back to the lawn on Pickle Street. Enid says strangers keep turning up. Has anything ELSE turned up?", "got": "There's a rock in Enid's flowers. It's crossed the lawn on its own, and it's been at the petunias.",
				"talk": [["Norb", "That's a nice rock. She's put petunias around it."], ["Norb", "There's a bite out of the petunias. It's very low down."], ["Norb", "And there's a line in the dirt behind it, all the way back to the path. It's moved. It's gone about nine feet."], ["Norb", "I've read about rocks that do that. They're in Death Valley. They haven't got petunias."]]}],
		"at": "@Enid", "place": "pudding", "hint": "Enid's indoors, at the west end of Pickle Street. Burt's in there, too, so mind how you put it.",
		"talk": [["Enid", "Well? Is it Burt?"], ["Norb", "That rock out front. Has it always been there?"], ["Enid", "It just turned up, one day. I've gotten very fond of it. It's a good listener."]],
		"q": ["Burt's selling. He's found somewhere colder", "It's a real estate agent, and she's run out of houses", "Nobody's selling. Somebody's LOST, and you've been calling him a rock"], "right": 2,
		"wrong": ["He couldn't sell it. We'd have to agree on a price.", "I looked out at two in the morning, and there wasn't anybody out there over four feet tall.", ""],
		"after": [["Norb", "They've got two sides, Enid. You've been throwing them out, and you've never turned one over."], ["Enid", "\"LOST. BOULDER. HE IS A TORTOISE. HE DOESN'T KNOW HE IS LOST.\""], ["Enid", "..."], ["Enid", "I've been telling that rock about my knee."],
			["Burt", "You thought I was selling the house?"], ["Enid", "Well, you never said you weren't."], ["Burt", "Why would I sell it? You've finally gotten it warm."], ["Enid", "It is NOT warm."]],
		"truth": "Some Kid was out of cardboard, so he used old FOR SALE signs to look for his tortoise. The tortoise was the rock in the petunias. Everybody was looking for him, and one of them was telling him her troubles.",
		"end": "Boulder's home. By the weekend he was back in Enid's petunias. Nobody carried him. It's half a mile. He'd have had to leave before he ARRIVED.",
		"extra": "Boulder's about as big as a hubcap. He's sixty, and he bites flowers.",
		"post": ["ROCK WAS TORTOISE", "\"He never once interrupted,\" says Pickle Street woman", "A tortoise missing for weeks has been found in a flower bed, where he was mistaken for a rock. He was well fed. He's believed to know a great deal about a local couple's thermostat."]},

	{"id": "cl_twice", "from": 3, "turn": 9, "sticker": "eye", "tell": 2, "title": "The Same Case Twice",
		"client": {"who": ONE, "rank": 3, "pay": 18, "yes": "And if my brother asks, I came about the boiler.", "no": "Fine. I'll go home, and find it's all been done. AGAIN.",
			"door": [[ONE, "Is my brother here?"], ["Norb", "No."], [ONE, "Good. Then neither am I."], [ONE, "Somebody's doing my chores. I get up in the morning, and it's done. The dishes. The trash. The leaves are in a pile. I LIKE a messy leaf."], ["Norb", "How long's it been going on?"], [ONE, "A month. I haven't lifted a finger, and I've never been so tired."],
				["Norb", "You've got a brother right there. Why come to me?"], [ONE, "Because he'll say it was him, and I'd never hear the end of it. I want it in writing. Whoever it is, I want it to be somebody else."]]},
		"lead": "Somebody's sneaking around No. 8 Teaspoon Court at night, doing a Peterson's chores. He wants to know who. He'd like it not to be his brother.",
		"stops": [
			{"at": "@Paperboy", "place": "pudding", "hint": "The Paperboy does Teaspoon Court before it's light, so he'll have seen something. He's outside the library now, on Maple Street. Don't let him get started.", "no": "That says somebody's up. It doesn't say whose dishes they were.", "got": "At three in the morning, one of the Petersons does the dishes. Or the leaves. Nobody can say which Peterson.",
				"talk": [["Norb", "You do Teaspoon Court. What goes on at No. 8, before it's light?"], ["Paperboy", "What DOESN'T go on, mister!"]], "mini": "clients:paper",
				"then": [["Paperboy", "And it's not only dishes. Some nights he's out front, with a rake. Same fella."], ["Norb", "You're sure it's the same one?"], ["Paperboy", "Same robe."]]},
			{"at": "@" + TWO, "place": "pudding", "hint": "The OTHER Peterson keeps looking at me. He's on Maple Street, just past the Sheriff's. I'd better find out how much he knows.", "no": "He HIRED you? That isn't proof. That's just him all over.", "got": "The other Peterson's hired me, too. Somebody's been doing HIS chores.",
				"talk": [[TWO, "Don't look at me. Look at the tree."], ["Norb", "Which tree?"], [TWO, "I want to hire you. Somebody's been doing my half of the chores, and I don't want my brother to hear about it."], ["Norb", "...For about a month?"], [TWO, "He'll say I've been slacking. I HAVE been slacking. I'd just like it to be my own business."], ["Norb", "That's the same case."], [TWO, "What is?"], ["Norb", "Nothing. It's nine dollars."]]},
			{"at": "hm_lane", "place": "pudding", "hint": "Whoever it is comes out at about three in the morning. Wait at the top of Teaspoon Court, off Maple Street, and see who's up.", "got": "At three in the morning, one Peterson raked his brother's leaves. Somebody ELSE was in there, doing dishes.",
				"hours": [1.0, 4.5], "wait": 3.0, "early": "The Paperboy said three in the morning. I'd have to wait here till then.",
				"find": {"kind": "follow", "him": ONE, "night": true, "seed": 3, "notes": ["That's my client. He's got a trash can in each hand. He's carrying them like they're asleep.", "He's raking. He's only doing the left side. His own side's the right.", "He's hung the rake up on his brother's hook. He's straightened it."]},
				"talk": [["Norb", "He's done his brother's leaves, and he hasn't touched his own."], ["Norb", "And the kitchen light's on. There's somebody at the sink, and it isn't him. He's out here."]]}],
		"at": "@" + ONE, "place": "pudding", "hint": "Tell one Peterson. He's outside the library, on Maple Street. His brother's never far behind.",
		"talk": [[ONE, "Well? Tell me it's a burglar."], ["Norb", "Is your brother around?"], [ONE, "Why's he standing there?"], [TWO, "It's a sidewalk."]],
		"q": ["It's you. You're doing it in your sleep", "It's your brother. And somebody's doing his", "It's a very small cleaning service"], "right": 1,
		"wrong": ["I sleep like a plank. Ask him. He's never stopped telling people.", "", "They'd have a van. I keep a lookout for vans."],
		"after": [[ONE, "My BROTHER?"], ["Norb", "He does yours, and you do his. You've both been up every night for a month."], [ONE, "I only did it because he's got a bad back."], [TWO, "My back's fine. YOU'VE got a bad back."], [ONE, "Who told you that?"], [TWO, "You did. At the wedding. You said \"ow.\""],
			[ONE, "So I owe you for thirty sinks."], [TWO, "I owe you for the leaves."], ["Norb", "Then you're even."], [ONE, "We have never been EVEN."]],
		"truth": "They each got up at three in the morning to do the other one's chores, and hid it. If they'd done their own, they'd have had the same clean house, and some sleep. They both paid me to find that out.",
		"end": "They still get up at three. They do it at the same time now, back to back, and neither of them mentions it. But somebody's started on the Sheriff's leaves, next door. They both say it isn't them.",
		"extra": "The one at the sink had blue slippers on. The one with the rake had brown ones.",
		"post": ["MYSTERY HELPER WAS BROTHER", "So was the other one", "Two men on Teaspoon Court have each been unmasked as the stranger who does the other one's chores. Neither has said thank you. Both have said, \"I knew.\""]},

	{"id": "cl_street", "from": 4, "turn": 12, "sticker": "pin", "tell": 3, "title": "Number 14, Trivet Lane",
		"client": {"who": "Roberta", "rank": 4, "pay": 22, "yes": "I'll stamp you, hon. You'll need to be stamped.", "no": "That's all right. It's waited since 1961.",
			"door": [["Roberta", "Hello, hon. I'm not here. City Hall doesn't make visits."], ["Norb", "Then who are you?"], ["Roberta", "I'm at lunch."], ["Roberta", "I've had a complaint from Trivet Lane. It's about the noise. It's a good letter. There's a chart."], ["Norb", "I don't know a Trivet Lane."],
				["Roberta", "Nobody does. It's on the town map, so we plow it. We've plowed it since 1961. I went to have a look at it yesterday, and it's a lawn."], ["Norb", "Somebody's hidden a street."], ["Roberta", "I've got ten working days to write him an answer, and nowhere to send it."]]},
		"lead": "City Hall's had a letter from number 14, Trivet Lane. It's on the map. They've plowed it since 1961. Roberta went to look, and there ISN'T a Trivet Lane.",
		"stops": [
			{"at": "cv_hall_clerk", "place": "pudding", "hint": "Start with the map. Roberta keeps it at the clerk's window, at City Hall, on Biscuit Street.", "no": "That says when, hon. It doesn't say who.", "got": "Trivet Lane went onto the map in 1961, in different ink. There's one address on it: number 14.",
				"talk": [["Roberta", "There. Between Noodle and Pickle."], ["Norb", "That's in different ink."], ["Roberta", "It's from 1961. They'd run out of the blue."], ["Norb", "Every other street's got houses. This one's got a 14, and that's in pencil."], ["Roberta", "That's him. That's the man with the chart."], ["Norb", "Fourteen, Trivet Lane. ...I feel like I've met him."]]},
			{"at": "cl_trivet", "place": "pudding", "hint": "If there's a street, there's a sign. It's supposed to be off Pickle Street, on the green lot toward the west end.", "no": "That's what he asked for. I know what he asked for. I sent the mower.", "got": "Trivet Lane's twenty feet of lawn. The town plows it and mows it, because number 14 keeps writing in.",
				"talk": [["Norb", "\"TRIVET LANE.\" It's twenty feet long. It's grass."], ["Norb", "It's been mowed, edged and swept. There's a tag on the post. \"WORK DONE AT RESIDENT'S REQUEST. NO. 14.\""], ["Norb", "He's written to them about the snow. He's written to them about the drains. It hasn't got any drains."]]},
			{"at": "microfilm", "place": "pudding", "hint": "1961. The library's got all the old papers on microfilm, on Maple Street. Somebody drew that map.", "no": "That's who drew it, hon. He never complained about a thing.", "got": "The mapmaker made Trivet Lane up, to catch anybody who copied his map. There's never been a street there.",
				"talk": [["Norb", "\"TOWN GETS NEW MAP.\" There he is. He's got a ruler behind his ear."], ["Norb", "\"I always put in one street that isn't there,\" he says. \"If I see it on another fellow's map, I know he copied mine.\""], ["Norb", "It's a trap. It's a trap for map thieves, and he never told the town."]]},
			{"at": "sh_dead", "place": "pudding", "hint": "City Hall must have written back to him before. A letter to a street that isn't there has to end up somewhere. Try the post office, on Gravy Boulevard.", "got": "Number 14 underlines things three times, numbers his points, and encloses a chart. I think we'd get along.",
				"talk": [["Norb", "There's a whole bundle. \"14 TRIVET LANE. NO SUCH PLACE.\" \"We're sorry about the hum.\" \"We're sorry about the streetlight.\" \"Please stop signing these A FRIEND.\""], ["Norb", "And this is one of his. He's underlined \"HUM\" three times. He's numbered his points. He's enclosed a chart."], ["Norb", "It's a very good chart."], ["Norb", "I'd like to MEET this man."]]}],
		"at": "@Roberta", "place": "pudding", "hint": "Back to Roberta, at City Hall, on Biscuit Street. She's there from eight to five. She'll want a name.",
		"talk": [["Roberta", "So there's no Trivet Lane."], ["Norb", "There never was."], ["Roberta", "Then who's at number 14, hon? Because he's got lovely margins."]],
		"q": ["The mapmaker. He's moved in", "There's a hidden street, and that lawn's the lid", "...It's me"], "right": 2,
		"wrong": ["He'd be a hundred and four. His hand would shake.", "I stood on it, hon. I've got the shoes to prove it.", ""],
		"after": [["Norb", "It's my chart. I'd forgotten I did the hum in green."], ["Roberta", "You live on Maple Street."], ["Norb", "I was twenty-five. You can't put your real address on a complaint. They'd know where you live. So I took one off the map that nobody was using."],
			["Roberta", "The last one came on Monday, hon."], ["Norb", "I wrote a hundred and twenty of them that week. I gave them to my mother to mail. One a month."], ["Norb", "..."], ["Norb", "She's very reliable."], ["Roberta", "You've had it plowed, hon."], ["Norb", "I was being convincing."],
			["Roberta", "And the drains?"], ["Norb", "A real person would've asked about the drains."], ["Roberta", "..."], ["Roberta", "So what was the noise?"], ["Norb", "It's a hum. It's in B flat. It's right under my bedroom, and it only stops when the water's hot."], ["Roberta", "...I'll send somebody."]],
		"truth": "A mapmaker made up a street to catch thieves, and years ago I borrowed it, to write to City Hall. I forgot. My mother didn't. The trap took sixty years to go off, and it caught me.",
		"end": "City Hall's had another letter, from number 16. It's very polite. It's about number 14.",
		"post": ["TOWN PLOWED LAWN FOR DECADES", "\"It was a very clear lawn,\" says clerk", "City Hall has confirmed that Trivet Lane doesn't exist. Residents are asked to stop writing in. Both of them."]},

	{"id": "cl_polite", "from": 4, "since": "after", "turn": 14, "sticker": "television", "proves": [2, 1], "tell": 0, "title": "The Last Second",
		"client": {"who": "Brad", "rank": 4, "pay": 26, "office": true, "yes": "Sick. Don't put me in the paper, bro.", "no": "Okay. I'll just keep being wrong, then.",
			"door": [["Brad", "Bro. Is this place real?"], ["Norb", "What do you want, Brad?"], ["Brad", "I've got a stalker, bro. A super polite one."], ["Brad", "Every video I put up, there's one comment. It's never mean. It's just right. \"The sun isn't a hologram. Page 88.\" That's the whole thing."], ["Norb", "So block them."], ["Brad", "I went and got the book, bro. It WAS on page 88."],
				["Norb", "..."], ["Brad", "I've got forty-one thousand subscribers, and somebody out there knows stuff. I need to know who I'm up against."]]},
		"lead": "Somebody corrects every video Brad puts up, politely, with a page number. They're always right. He'd like me to find out who. I'd like to shake their hand.",
		"stops": [
			{"at": "bradvan", "place": "pudding", "hint": "Brad does his editing in his hatchback, by the pumps on Gravy Boulevard. The comments are all in there. Read them.", "no": "That says when, bro. It doesn't say who.", "got": "The comments come right after the last second of every video. There's never been one after eight at night.",
				"talk": [["Norb", "\"The pyramids are not a battery. Page 212.\" \"Sharks are a good deal older than that. Page 12.\""], ["Norb", "They come in right after the last second. So whoever it is, they watch the WHOLE thing. Even the part where he forgets to turn it off."], ["Norb", "And there's never been one after eight at night. That's when somebody locks up."]]},
			{"at": "libshelf2", "place": "pudding", "hint": "Page 212 of WHAT? The library's on Maple Street. The answer's on a shelf.", "got": "There's a small, sharp pencil dot next to everything Brad's gotten wrong. The books are all back in order.",
				"talk": [["Norb", "\"The Pyramids: What They Were Not.\" Page 212. There's a dot in the margin. It's pencil. You could thread a needle with that dot."], ["Norb", "And \"Sharks.\" Page 12. The same dot."], ["Norb", "Somebody's come in here, looked up every single thing he said, and put the books back in order. That isn't a stalker. That's staff."]]},
			{"at": "@" + QUILL, "place": "pudding", "hint": "I know somebody with a pencil like that. Ms. Quill, at the library, on Maple Street. She won't like being asked.", "got": "Ms. Quill's seen all two hundred and six of them. She says the one about sharks was nearly good.",
				"talk": [["Norb", "Ms. Quill. Do you ever watch anything, on the computer?"], [QUILL, "This is a library, Mr. Plunkett."]], "mini": "clients:quill",
				"then": [[QUILL, "You will tell him, I suppose."], ["Norb", "He's a client."], [QUILL, "Then tell him that the one about sharks was nearly good."]]}],
		"at": "@Brad", "place": "pudding", "hint": "Tell Brad. He's on Maple Street, by the square. He'll be filming.",
		"talk": [["Brad", "Did you find him? Is he big?"], ["Norb", "How many people watch your videos to the very end, Brad?"], ["Brad", "It says one, bro. I figured it was a glitch."]],
		"q": ["It's a rival channel. They're after your car", "It's Ms. Quill, and she's on your side", "It's me. I've been doing it in my sleep"], "right": 1,
		"wrong": ["Nobody's after the car, bro. I've had it for sale.", "", "No way. Yours have way more capitals."],
		"after": [["Brad", "The LIBRARY lady?"], ["Norb", "She's seen all of them. She started at the beginning."], ["Brad", "Bro. My mom skips to the end."], ["Brad", "So what's she want? Is it a takedown?"], ["Norb", "She wants you to look things up. She says the shark one was nearly good."], ["Brad", "..."], ["Brad", "She said nearly?"]],
		"truth": "Ms. Quill's been correcting Brad because she thinks he could get better. That's two hundred and six videos, and she hasn't given up. I've met people who gave up on me in one.",
		"end": "Brad's put a new one up. He says where he got everything, with the page. There's one comment. It says, \"Improving.\" He's had it printed. It's on the dash.",
		"extra": "She isn't out to sink him. She'd like him to look things up.",
		"post": ["LOCAL VIDEO MAN CITES SOURCE", "Viewers thought it was a prank", "A popular video about the moon has ended, for the first time, with a list of books. The library reports that all nine have been borrowed. They were all borrowed by the same man, who asked where the ON button was."]},

	{"id": "cl_forty", "from": 5, "turn": 16, "sticker": "key", "tell": 2, "title": "Forty Cold Ones",
		"client": {"who": DALE, "rank": 5, "pay": 30, "office": true, "yes": "I'd shake on it, son, but there's a window.", "no": "I understand. I'd sooner not know, myself.",
			"door": [[DALE, "Shut the door, son."], ["Norb", "Is this about the pie?"], [DALE, "It isn't always about the pie."], [DALE, "I've got a box in my cabinet. Forty cases. It's every one we never solved, back to 1971. There's a man coming from Columbus to count them."], ["Norb", "And you don't want him to see how many there are."],
				[DALE, "I'd be glad to show him. The box is empty. Somebody's taken all forty."], ["Norb", "Who'd steal a box of things that nobody knows?"], [DALE, "I can't report it, son. It'd be forty-one."]]},
		"lead": "The Sheriff had forty cases that nobody ever solved, in a box. Somebody's taken all of them, and there's a man coming from Columbus to count what's in it.",
		"stops": [
			{"at": "swampfile", "place": "pudding", "hint": "The Sheriff's filing cabinet, in his office on Maple Street. That's where the box was.", "no": "That says they're tidy, son. I'd sooner have a name.", "got": "There's a slip in every empty folder, with the time on it, to the minute.",
				"talk": [["Norb", "The lock's fine. The folders are all here. There's just nothing in them."], ["Norb", "No. There's a slip in each one. \"Borrowed, 2:14 PM.\" \"Borrowed, 2:15 PM.\" There's forty of them."], ["Norb", "That's the tidiest robbery I've ever seen. They've written down the minutes."]]},
			{"at": "@" + STEVE, "place": "pudding", "hint": "Regular Steve's always out on Maple Street, looking normal. If somebody walked off with forty files, it went right by him.", "no": "Half the town's got butterscotch. The other half's asked for one.", "got": "It all left in a red wagon, under a blanket. Whoever was pulling it paid Steve in butterscotch.",
				"talk": [["Norb", "Steve. Somebody left the Sheriff's with a lot of paper. Did you see them?"]], "mini": "clients:steve",
				"then": [[STEVE, "THE WAGON WENT THAT WAY. IT WENT SLOWLY. IT STOPPED TO LOOK AT A BIRD."]]},
			{"at": "idaboard", "place": "pudding", "hint": "Somebody with butterscotch, who writes down the minutes. I live next door to one. Look at the board in Mrs. Hendershot's back room.", "got": "Mrs. Hendershot's got all forty on her wall. Thirty-nine of them are crossed out, in red.",
				"talk": [["Norb", "It's all of them. She's got a red line through thirty-nine."], ["Norb", "\"PROWLER, 1988. TWO GLASS EYES. LOOKED RIGHT AT ME.\" And under that: \"Me. In the window. New binoculars.\""], ["Norb", "\"MAN IN HEDGE.\" \"Norbert.\" \"MAN IN SAME HEDGE.\" \"Norbert.\" \"HEDGE GONE.\" ...That one wasn't me."]]}],
		"at": "@" + DALE, "place": "pudding", "hint": "Tell the Sheriff, on Maple Street, before the man from Columbus gets here.",
		"talk": [[DALE, "Tell me quietly, son. Ida's here. She wants to know if we've got a stapler."], ["Norb", "...Does she."]],
		"q": ["The man from Columbus has them. It's a trap", "Mrs. Hendershot has them. She's been solving them", "You took them home, Dale, and forgot"], "right": 1,
		"wrong": ["He's from Columbus, son. He'd have left a receipt.", "", "I looked at home. I found a sandwich. It wasn't one of the forty."],
		"after": [[DALE, "IDA?"], [IDA, "Thirty-nine, dear. I'd have been quicker, but I had a cake in."], [DALE, "We had four men on some of those. How'd you do it?"], [IDA, "Well, I'd phoned most of them in, Dale. I only had to look up what I'd meant."], ["Norb", "I was nine of them."], [IDA, "Twelve, dear."],
			[DALE, "So what's the one that's left?"], [IDA, "\"Man in a gray car, on Maple Street. Counts things.\" He's been out there since breakfast."], [DALE, "..."], [DALE, "That's the man from Columbus."], [IDA, "Then that's forty, dear."]],
		"truth": "Mrs. Hendershot stole forty unsolved cases, and brought them back solved. Most of them, she'd reported herself. That isn't cheating. It's follow-up.",
		"end": "The man from Columbus opened the box, and counted nothing. He counted it again. He's asked if he can take the box back with him, to show the others.",
		"extra": "She keeps the butterscotch in her sleeve.",
		"post": ["SHERIFF SOLVES EVERYTHING", "\"I had some help,\" says Sheriff, pointing", "Pudding Falls has no unsolved crimes, for the first time since 1971. A state inspector has called it \"impossible\" and \"a very nice empty box.\" The Sheriff has asked everybody to give him till Monday."]},
]

const GRILLS := {
	"kid": {"who": KID, "case": "cl_sale", "title": "SOME KID, ABOUT THE SIGNS", "ask": "What are the signs for?", "shuts": "He's got his fingers in his ears. He's humming.",
		"rounds": [
			["I didn't do anything. What did I do?", "He's holding a crayon. He's just noticed that he's holding it.", "\"That's a nice crayon. What are you making?\"", "\"That's the same crayon that's on the sign.\"", 0, "...Signs. I ran out of cardboard. The show house lady throws these away.", "This isn't a crayon. It's a very small pencil."],
			["I put them up, and somebody takes them DOWN! Every night!", "His chin's going. He isn't angry.", "\"You must've made a lot of them.\"", "\"Did you know there are laws about signs?\"", 0, "Nine! It takes a whole crayon! If there's no sign, how's he going to know we're looking?", "Is it jail? Has it got a window?"],
			["You'll laugh. My cousin laughed.", "He's looking at your hat, to see if it's a serious one.", "\"I've been laughed at by the Air Force. Go ahead.\"", "\"Just say who it is, kid.\"", 0, "He's gray. He's this big. He's really slow, so he can't have gone FAR, but it's been weeks.", "He's just somebody I know."]]},
	"paper": {"who": "Paperboy", "case": "cl_twice", "title": "THE PAPERBOY, ABOUT NO. 8", "ask": "Who's up at three in the morning?", "shuts": "He's started folding papers. Loudly.",
		"rounds": [
			["I've seen things on that court you couldn't PRINT! Lights! Shapes!", "He's looking at the sky, for ideas.", "\"Take your time. Tell it your own way.\"", "\"Which light? Which window?\"", 1, "...The kitchen. At three in the morning. Fella at the sink, with his sleeves up.", "Well! It all began on my very first day, when I was handed a bag..."],
			["Could've been a burglar! Could've been two! Could've been a DUKE!", "He's having a wonderful time. He's doing the duke with one arm.", "\"A duke! What was he wearing?\"", "\"What did he take?\"", 1, "Well... nothing. He dried a plate, and he put it back.", "A cape! And right behind him, a smaller duke!"],
			["I'd know that face anywhere! Clear as day!", "He's looked at you, and then at his shoes.", "\"You've got a wonderful memory.\"", "\"Then which Peterson was it?\"", 1, "...I can't tell, mister. Thirty-four years on that street, and I can't tell. I've just been saying \"Peterson.\"", "Thank you! Then it WAS the duke."]]},
	"quill": {"who": QUILL, "case": "cl_polite", "title": "MS. QUILL, ABOUT HER EVENINGS", "ask": "Why does she watch them?", "shuts": "She's picked up the stamp. She's stamping things that don't need it.",
		"rounds": [
			["I do not use the terminal for amusement, Mr. Plunkett.", "She's straightened a pile of cards that was already straight.", "\"I'm sure it was for work.\"", "\"You're the only one who watches to the end.\"", 0, "It was for work. People come in and ask for things that do not exist. I like to know where they are getting them.", "I was not aware that anybody could see that."],
			["I could not tell you which... programs.", "She's daring you to say it.", "\"It's all right. We don't have to talk about it.\"", "\"The ones in the hatchback. You've seen every one.\"", 1, "Two hundred and six. One has to begin at the beginning, or it makes no sense. It makes no sense either way.", "Good. Then we shall not."],
			["He is wrong about very nearly everything.", "There's a book open on her desk. It's about something he hasn't gotten wrong yet.", "\"And you keep watching.\"", "\"So you want him to quit.\"", 0, "He held up a library book, in the fourth one. He had it the right way up. One does not give up on a person like that.", "I want him to look it UP, Mr. Plunkett."]]},
	"steve": {"who": STEVE, "case": "cl_forty", "title": "STEVE, ABOUT WHAT HE DIDN'T SEE", "ask": "Who took the files?", "shuts": "He's turned to face a wall. He thinks that's how it works.",
		"rounds": [
			["I SAW NOTHING. I SEE A NORMAL AMOUNT OF NOTHING.", "He's standing extremely still. He's decided that's what innocent looks like.", "\"You're not in trouble, Steve.\"", "\"I KNOW you saw something.\"", 0, "OH. THEN I SAW A GREAT DEAL.", "THEN YOU DO NOT NEED ME. GOOD DAY."],
			["THERE WAS A WAGON. IT WAS RED. THE PAPER HAD A BLANKET ON.", "He's showing you the blanket. He's tucking it in.", "\"That's a big help. Who was pulling it?\"", "\"WHO WAS PULLING IT?\"", 0, "I MAY NOT SAY. I WAS ASKED TO BE DISCREET. I DO NOT KNOW WHAT IT IS, BUT I AGREED TO BE IT.", "YOU ARE LOUD. NOW WE ARE BOTH LOUD."],
			["SHE GAVE ME A CANDY. I DID NOT SAY \"SHE.\"", "He's put a hand over a mouth. It's your mouth.", "\"That was nice of her. What kind was it?\"", "\"You said 'she.'\"", 0, "BUTTERSCOTCH. IT WAS IN HER SLEEVE. HOW DO THEY KEEP THEM IN THERE.", "THAT WAS A SNEEZE. I HAVE SNEEZED A WORD."]]},
}

const FACTS := [["basement", "Somebody knocked, and asked for me by name. I've had to write it down, so I know what it says when they do."], "A detective's allowed to say no. I've never seen one do it. They just sigh, and get their coat.",
	["@Marlene", "The first banks were temples. You'd give your money to a priest. Now it's a woman with a purse. It's better."], ["@Roberta", "Every map leaves something out. It's usually me."]]
const MEDALS := {"cl_all": ["By Appointment", "Six clients. Every one of them came to me. I'm thinking of getting a doorbell that's just mine.", "Close a case for everybody who comes asking."]}

static var now := {} # who's here: g, at (which place), id, wait, path, who (the person), there


static func box() -> Dictionary: return Extras.box("clients")
static func done(id: String) -> bool: return int(G.cases.get(id, 0)) < 0


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func every() -> Array: return Cases.LIST.filter(func(c: Dictionary) -> bool: return c.has("client") and not c.client.has("call")) # the rest of them phone: calls.gd


## Whether he's heard about it. The robot plays them all, except in a game from the beginning, where nobody's asked for him yet.
static func known(id: String) -> bool: return sub("known").has(id) or int(G.cases.get(id, 0)) != 0 or Game.me != null and Game.me.robot and not Pace.new_game()


## He took it on when he was asked, so he needn't be told again that it's open.
static func told(id: String) -> bool: return sub("told").has(id)


## What a client gives him, on top of what the Post does. Half as much again if it was clean.
static func pays(c: Dictionary, clean: bool) -> int: return int(c.client.pay) + (tip(c) if clean else 0) if c.has("client") else 0
static func tip(c: Dictionary) -> int: return ceili(int(c.client.pay) / 2.0) if c.has("client") else 0


## Whoever's next, if his name's big enough for them. Nobody comes while he's still on somebody else's.
static func due() -> Dictionary:
	var l := every()
	if l.any(func(c: Dictionary) -> bool: return sub("known").has(c.id) and not done(c.id)): return {}
	l = l.filter(func(c: Dictionary) -> bool: return not known(c.id) and Standing.rank() >= int(c.client.rank) and (Game.me.story.at_least(c.since) if c.has("since") else G.chapter >= int(c.from)) and (not c.client.has("office") or Office.mine()))
	if Storm.tree() == "custard": l = l.filter(func(c: Dictionary) -> bool: return c.id != "cl_twice") # they've each got one side of a tree
	return {} if l.is_empty() else l[0]


## Somebody he's meant to be talking to for some other reason doesn't come and stand in his basement.
static func _busy(g: Game, who: String) -> bool:
	return g.story.case_at("@" + who) != "" or g.story.goal_id() == "@" + who or g.story.now.get("on", {}).has("@" + who)


static func ready(g: Game) -> bool:
	return not g.robot and G.hero == "Norb" and G.special == "" and g.place.key in ["basement", "of_office"] and g.busy == 0 and g.story.cases_open() and not g.story.now.get("no_cases", false) and g.guards.is_empty() \
		and g.hour > 8.5 and g.hour < 20.0 and SmallGuest.now.is_empty() and g.ui.toasts.get_child_count() == 0 and G.seconds >= float(box().get("next", 0.0)) and alone(g)


## Nobody else is down there with him. Zib doesn't count: by the end he's there for good, and he can be furniture.
static func alone(g: Game) -> bool: return g.place.folk.values().all(func(p: Person) -> bool: return p == g.norb or not p.visible or p.who == "Zib")


static var _home := 0.0

static func tick(g: Game, dt: float) -> void:
	if g.robot and g.place.key == "pudding" and SPOTS.any(func(q: Array) -> bool: return spot(q[2]) != Vector3.INF and not g.place.folk.has(q[2])): g.life._change_over() # a robot doesn't walk up the street first
	if g.robot and g.busy == 0 and g.place.key == "pudding" and G.follow == "cl_street" and on("cl_street") and not CvTown.open("hall"): g.set_hour(10.0, true) # he'd wait on the step
	if g.place.key == "of_office": g.place.things.of_desk.reach = 0.0 if g.norb.pose == "sit" else 1.6 # sat down, the button's for whoever comes in
	_scenes(g, dt)
	if not now.is_empty():
		_go(g, dt)
		return
	if g.place.key not in ["basement", "of_office"]:
		_home = 0.0
		return
	_home += dt
	if _home < SOON or not ready(g): return
	_home = SOON - 3.0
	var c := due()
	if not c.is_empty() and not _busy(g, c.client.who): come(g, c)
	elif g.place.key == "of_office":
		var a := Office.due()
		if not a.is_empty() and not _busy(g, a.who): come(g, {"id": "", "client": a})


## A client, or somebody who's only walking in (Office.ASKS), who's their own `client`.
static func come(g: Game, c: Dictionary) -> void:
	now = {"g": g, "at": g.place, "id": c.id, "name": c.client.who, "ask": c.client if c.id == "" else {}, "wait": 3.4, "path": PackedVector3Array(), "who": null, "there": false, "said": 0.0}
	Sound.play("ding")
	g.bark("That's the door. MY door." if g.place.key != "basement" else "That's the front door. ...Mother says it's for me." if sub("known").is_empty() else Fresh.of(["That's the front door. Mother says it's for me.", "Somebody's asked for me at the door. Mother's showing them down.", "There's somebody here for me. I can hear Mother telling them to watch the third step."]))
	if g.place.folk.has("Zib"): g.bark(Fresh.of(["I will be a lamp.", "I am not here. I've practiced.", "Tell them I came with the couch."]), g.place.folk["Zib"])


static func _go(g: Game, dt: float) -> void:
	if now.at != g.place or now.who != null and not is_instance_valid(now.who): # he walked out on them. They'll try again
		now = {}
		box()["next"] = G.seconds + 120.0
		return
	if g.busy > 0: return
	now.wait -= dt
	var home: bool = g.place.key == "basement"
	if now.who == null:
		if now.wait > 0.0: return
		var s: Vector3 = g.place.nearest_free(g.place.spots["stairs" if home else "door"])
		now.who = g.place.person(now.name, s.x, s.z, 270)
		var to: Vector3 = g.place.spots["room" if home else "seat"]
		now.path = g.place.path(s, g.place.nearest_free(to))
		Sound.play("steps" if home else "door")
		return
	var who: Person = now.who
	if not now.path.is_empty():
		if not now.has("off") and who.position.distance_to(g.norb.position) < 1.2 and now.path[-1].distance_to(g.norb.position) < 1.2: # he's stood where they were going
			now.path.clear()
			now.there = true
			return
		var d: Vector3 = (now.path[0] - who.position) * Vector3(1, 0, 1)
		if not now.has("off") and who.position.distance_to(g.norb.position) < 1.3 and d.dot(g.norb.position - who.position) > 0.0: # he's standing in the way. This is near enough
			now.path = PackedVector3Array()
			return
		if d.length() < 0.12:
			now.path.remove_at(0)
			if now.path.is_empty():
				who.speed = 0.0
				now.there = true
			return
		who.position += d.limit_length(1.9 * dt)
		who.speed = 1.9
		who.turn(atan2(d.x, d.z))
		g.place.things["@" + who.who]["at"] = who.position
		return
	who.speed = 0.0
	if now.has("off"): # and up they go again
		g.place.drop(who.who)
		now = {}
		return
	now.there = true
	if not home: g.place.things["@" + who.who]["reach"] = 3.4 # he may be behind his counter
	g.face(who, g.norb)
	now.said -= dt
	if now.said <= 0.0:
		now.said = 40.0
		g.bark(["Are you the one with the folder?", "I'll only be a minute. It's been a month.", "I can wait. I've brought something to look at."][G.seconds as int % 3] if who.who != STEVE else "HELLO.", who)


## City Hall and the post office go home. If that's where he's going, he can wait on the step.
const STEPS := {"cv_hall_door14": ["cv_hall_clerk", "@Roberta"], "cv_hall_door15": ["cv_hall_clerk", "@Roberta"], "sh_po_door": ["sh_dead"]}

static func _step(s: Story, id: String) -> bool:
	if not STEPS.has(id) or not on("cl_street") or s.g.place.things[id].door.lock == "" or str(Cases.next("cl_street").at) not in STEPS[id]: return false
	var g := s.g
	g.lock()
	await s.say("Norb", "They open at eight.")
	s.right = 0
	var i := await g.ask(["Wait on the step till eight", "Come back later"])
	s.right = -1
	g.hush()
	if i == 0:
		await g.ui.fade(1.0, 0.6)
		g.set_hour(8.1, true)
		await g.wait(0.6)
		await g.ui.fade(0.0, 0.6)
	g.loose()
	return true


static func use(s: Story, id: String) -> bool:
	if await _step(s, id): return true
	if now.is_empty() or now.who == null or id != "@" + str(now.who.who) or now.has("off"): return false
	await hear(s)
	return true


## What they've come about, and what he says to it.
static func hear(s: Story) -> void:
	var g := s.g
	if now.id == "":
		await Office.hear(s, now.ask)
		off(g)
		return
	var c := Cases.find(now.id)
	var who: String = c.client.who
	now.path = PackedVector3Array()
	g.lock()
	await g.talk(c.client.door if g.place.key == "basement" else in_shop(c.client.door))
	s.right = 0
	var i := await g.ask(["I'll take the case", "Not today"])
	s.right = -1
	await g.talk([[who, c.client.yes if i == 0 else c.client.no]])
	g.loose()
	take(g, c, i == 0)
	off(g)


## Back up the stairs, or out of the door.
static func off(g: Game) -> void:
	if not now.is_empty() and now.who != null and is_instance_valid(now.who):
		now["off"] = 1
		now.path = g.place.path(now.who.position, g.place.nearest_free(g.place.spots["stairs" if g.place.key == "basement" else "door"]))


static func take(g: Game, c: Dictionary, yes: bool) -> void:
	sub("known")[c.id] = 1
	Pace.sub("off")[c.id] = 1
	box()["next"] = G.seconds + REST
	if yes:
		sub("told")[c.id] = 1
		Track.pick(c.id)
		Sound.play("clue")
		g.ui.toast("Case opened: " + c.title, "%s pays $%d, and $%d more for clean work." % [c.client.who, c.client.pay, tip(c)], UI.AMBER)
	else: g.ui.toast("It'll keep: " + c.title, "It's in The Files, for when I've got a minute.", UI.AMBER)
	Pace.look_round(g.story)
	G.save()


static func verb(id: String) -> String: return {"cl_sign": "Look at both sides", "cl_rock": "Look at the rock", "cl_trivet": "Read the sign", "cl_bench": "Sit, and wait"}.get(id, "") if not id.begins_with("@") else ""


static func wants(id: String) -> bool: return not now.is_empty() and now.there and not now.has("off") and now.who != null and is_instance_valid(now.who) and id == "@" + str(now.who.who)


static func play(which: String) -> Mini: return Grill.new((GRILLS[which] as Dictionary).duplicate(true))


# ================================================================ what's out in town for them

static func at(id: String) -> int: return int(G.cases.get(id, 0)) if G.hero == "Norb" else 0
static func on(id: String) -> bool: return G.hero == "Norb" and G.special == "" and at(id) >= 0 and Cases.is_open(id)


const SIGN := Vector3(8.3, 0, 172.4)
const ROCK := Vector3(3.0, 0, 171.8)
const BENCH := Vector3(35.4, 0, 17.0)
const LANE := Vector3(46.6, 0, 171.6)


static func people(p: Place) -> void:
	if p.key == "up_town": _keep(p, "cl_bench", on("cl_dollar"), BENCH, "A bench", "It's got a good view of the bank. You could sit here and not look like you were waiting for anybody.", "bench")
	if p.key != "pudding": return
	_keep(p, "cl_sign", on("cl_sale"), SIGN, "A sign on the lawn", "\"FOR SALE.\" It's been knocked in with a shoe.")
	_keep(p, "cl_rock", on("cl_sale"), ROCK, "A rock", "It's a very calm rock.")
	_keep(p, "cl_trivet", Streets.out("p3") and (on("cl_street") or at("cl_street") < 0), LANE, "Trivet Lane", "\"TRIVET LANE.\" It's the best kept street in town. There's nobody on it to spoil it.")


static func _keep(p: Place, id: String, there: bool, where: Vector3, name_: String, look: String, kind := "", turn := 0.0) -> void:
	if there and not p.things.has(id): p.put(kind if kind != "" else id, where.x, where.z, turn, {}, {"id": id, "name": name_, "look": look})
	elif not there and p.things.has(id): p.remove(id)


static var _wait := 0.0

## People who are always out walking stand still for as long as he's looking for them: the case, how far along it is, who, and where.
const SPOTS := [["cl_sale", 1, KID, Vector3(107.0, 0, 37.2)], ["cl_twice", 0, "Paperboy", Vector3(66.5, 0, 37.2)], ["cl_twice", 1, TWO, Vector3(88.0, 0, 37.2)], ["cl_twice", 3, ONE, Vector3(66.5, 0, 37.2)], ["tn2", 3, TWO, Tonight.TRUCK + Tonight.FRONT]]

static func spot(who: String) -> Vector3:
	for q: Array in SPOTS: if q[2] == who and at(q[0]) == q[1] and on(q[0]): return q[3]
	return Tonight.spot(who)


## Whoever has to be there for the end of one is there when he gets there. They go back to what they were doing once he's gone.
static func _scenes(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0 or g.busy > 0 or g.norb == null or g.place.key not in ["pudding", "up_town"]: return
	_wait = 0.5
	people(g.place)
	if g.place.key != "pudding": return
	if at("cl_forty") == 3:
		_stay(g, IDA, Vector3(80.6, 0, 30.4), 250, "hold")
		_stay(g, DALE, Vector3(79.2, 0, 30.6), 20, "stand")
	if at("cl_twice") == 3 and g.place.folk.has(ONE) and g.place.folk.has(TWO):
		var one: Person = g.place.folk[ONE]
		if one.position.distance_to(g.norb.position) < 16.0: _stay(g, TWO, g.place.nearest_free(one.position + Vector3(1.5, 0, 0.4)), 0, "arms")


static func _stay(g: Game, who: String, where: Vector3, turn: float, pose: String) -> void:
	if not g.place.folk.has(who) or g.norb.position.distance_to(where) > 30.0: return
	var p: Person = g.place.folk[who]
	if p.position.distance_to(where) < 1.6: return
	FirstGames.stay(p, g.place.nearest_free(where), turn, pose, p.get_meta("home", [p.position, p.rotation.y, p.pose]))


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"cl_sign":
			m.size = Vector3(0.7, 1.0, 0.2)
			m.at(Vector3.ZERO, Vector3(0, 0, -5)).box(Vector3(0, 0.5, 0), Vector3(0.06, 1.0, 0.06), Color("b89868"), 1)
			m.box(Vector3(0, 0.92, 0.04), Vector3(0.86, 0.56, 0.03), Color("f4efe2"), 0, 0.05).box(Vector3(0, 1.14, 0.058), Vector3(0.86, 0.12, 0.006), Color("c83a30"), 0, 0.05)
			m.say(Vector3(0, 0.98, 0.066), Vector3.ZERO, "FOR", 0.17, Color("23407a")).say(Vector3(0, 0.78, 0.066), Vector3.ZERO, "SALE", 0.24, Color("c83a30")).at()
		"cl_rock":
			m.size = Vector3(0.8, 0.4, 0.6)
			m.swept(Vector3(0, 0.015, 0), 1.7, 1.2)
			m.ball(Vector3(0, 0.08, 0), Vector3(0.34, 0.27, 0.28), Color("7e7c72"), 0, 0.02).ball(Vector3(0.05, 0.16, 0.02), Vector3(0.24, 0.21, 0.2), Color("8c8a7e"), 0, 0.02)
			for i in 5: m.ball(Vector3(-0.16 + i * 0.085, 0.27 - absf(i - 2.0) * 0.045, 0.14), Vector3(0.045, 0.03, 0.03), Color("6a685e"))
			for i in 9: # petunias. One of them's been got at
				var a := i * TAU / 9.0
				var q := Vector3(cos(a) * 0.66, 0, sin(a) * 0.46)
				m.bar(q, q + Vector3(0, 0.17 if i != 2 else 0.07, 0), 0.02, Color("4a7a3a"))
				if i != 2: m.ball(q + Vector3(0, 0.2, 0), Vector3(0.085, 0.05, 0.085), [Color("c85a9a"), Color("9a5ac8"), Color("f0e0f0")][i % 3], 0, 0.03)
		"cl_trivet":
			m.size = Vector3(0.4, 2.0, 0.4)
			m.bar(Vector3.ZERO, Vector3(0, 2.3, 0), 0.045, Color("8a9094")).box(Vector3(0, 2.2, 0), Vector3(1.15, 0.26, 0.04), Color("2f6a48"), 0, 0.03).say(Vector3(0, 2.2, 0.026), Vector3.ZERO, "TRIVET LN", 0.2, Color("f4f4ec"))
			m.box(Vector3(0.0, 1.2, 0.06), Vector3(0.22, 0.3, 0.012), Color("f0d878"), 0, 0.03)
			m.box(Vector3(0.0, 0.012, 1.45), Vector3(1.7, 0.02, 2.5), Color("7cb050")) # the best lawn in town
			for i in 4: m.box(Vector3(-0.64 + i * 0.425, 0.024, 1.45), Vector3(0.21, 0.006, 2.5), Color("8cc05c"))
			for x: float in [-0.92, 0.92]: m.box(Vector3(x, 0.05, 1.45), Vector3(0.13, 0.1, 2.5), Color("c8c4b8"), 0, 0.02)
		_: return false
	return true


static func medal(id: String) -> bool: return id == "cl_all" and every().all(func(c: Dictionary) -> bool: return done(c.id))


# ================================================================ a test

## City Hall's shut, and he waits on the step for it.
static func _test_step(g: Game, bad: Callable) -> void:
	var was := g.robot
	g.robot = true
	G.cases["cl_street"] = 0
	await g.go("pudding", Vector3(152.0, 0, 88.0), 0.0, true)
	g.busy += 1 # so that nobody turns the clock on for him
	g.set_hour(22.0, true)
	CvTown.people(g.place)
	if g.place.things["cv_hall_door15"].door.lock == "": bad.call("City Hall's open at ten at night")
	g.busy -= 1
	if not await _step(g.story, "cv_hall_door15"): bad.call("he can't wait for City Hall")
	CvTown.people(g.place)
	if g.place.things["cv_hall_door15"].door.lock != "": bad.call("he's waited, and City Hall's still shut")
	g.robot = was


## What they say at the door, once he's got one of his own.
static func in_shop(l: Array) -> Array:
	return l.map(func(q: Array) -> Array: return [q[0], q[1].replace("Plunkett's basement?", "Plunkett's office?").replace("warm down here?", "warm in here?").replace("It's the boiler.", "It's the sign.")] if q.size() == 2 and q[1] is String else q)


static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED: clients, %s" % what)
	for k: String in GRILLS: await Grill.robot_plays(g, func() -> Mini: return play(k))
	var was := [G.cred, G.cases.duplicate(), G.follow, box().duplicate(true), G.chapter, Extras.box("office").duplicate(true)]
	for c: Dictionary in every(): G.cases.erase(c.id)
	box().clear()
	g.robot = false # nobody calls on a robot
	G.chapter = 7
	G.cred = 0
	if not due().is_empty(): bad.call("somebody comes to a man nobody's heard of")
	sub("known")["cl_street"] = 1
	await _test_step(g, bad)
	sub("known").erase("cl_street")
	G.cases.erase("cl_street")
	G.cred = 500
	var seen: Array = []
	for i in every().size():
		if i == 4:
			if not due().is_empty(): bad.call("%s doesn't mind the basement" % due().id)
			Extras.box("office")["mine"] = 1
		var c := due()
		if c.is_empty():
			bad.call("nobody comes, after %s" % [seen])
			break
		seen.append(c.id)
		var there := "of_office" if c.client.has("office") else "basement"
		if G.place != there: await g.go(there, "in" if there == "of_office" else "room", 0.0, true)
		g.ui.fade(0.0, 0.01)
		if there == "basement" and not g.place.folk.has("Zib"): g.place.person("Zib", 7.3, 4.5, 270) # as he is once it's all over
		if not alone(g): bad.call("nobody would knock in %s, with %s there" % [there, g.place.folk.keys()])
		come(g, c)
		for n in 900:
			_go(g, 0.05)
			if now.is_empty() or now.there: break
		if now.is_empty() or not now.there or not wants("@" + c.client.who): bad.call("%s never gets as far as him" % c.client.who)
		else:
			g.robot = true
			await hear(g.story)
			g.robot = false
			for n in 900:
				if now.is_empty(): break
				_go(g, 0.05)
			if not now.is_empty(): bad.call("%s never goes home" % c.client.who)
		now = {}
		if not Cases.is_open(c.id) or G.follow != c.id: bad.call("%s was taken, and isn't open" % c.id)
		if not due().is_empty(): bad.call("two at a time")
		G.cases[c.id] = -1
	if not medal("cl_all"): bad.call("all of them, and no medal")
	g.robot = true
	G.cred = was[0]
	G.cases = was[1]
	G.follow = was[2]
	G.chapter = was[4]
	G.extra["clients"] = was[3]
	G.extra["office"] = was[5]
	await g.go("basement", "room", 0.0, true)
	g.ui.fade(0.0, 0.01)
