class_name Clues
## SPOILERS. What each stop of a case told him, in a line, the way he'd write it down. It goes on the case's page in The Files
## as he finds it, and beside the names when it's time to name one. A line never says what the answer is.
##
## A case in extras/ can bring its own: "got": "The line" on each stop, and "tell": 1 on the case, for which of them gives it away.

## The one that gives it away comes first: he puts a ring round it once he's named the wrong name. Then a line for each stop.
const GOT := {
	"pie": [1, "The diner's never locked. ANYBODY could walk in.", "Crumbs by the fridge, and a tiny star. It's off a uniform.", "A napkin and a fork, in a pencil cup. Cherry on a badge."],
	"tenders": [2, "They left an empty bag, and a Gulp 'n' Go receipt.", "One customer bought every bag. With a wheelbarrow.", "Four hundred tenders, gone from their bags. Not one crumb. The sauce is sealed."],
	"fedora": [2, "A fedora on the statue. It's too BIG for him.", "Thirty four of them. All in MY size.", "Order slips. A bun, a badge, a child, a set of curlers. From Circuit Barn."],
	"pump": [1, "There's a hose. It goes around the back.", "Two hundred strings, UNTIED, saved for next year."],
	"mayor": [1, "There was a bird on him. He didn't flinch.", "He won't turn around. There's a PRICE STICKER on his shoe.", "In 1996 he stepped out for lunch. He never came back."],
	"book": [0, "Out for six years. Thirty one borrowers. It's never been back.", "A mustache on Monday. A bowling bag after that. And a plan, in the copier. LEAP. Cake."],
	"numbers": [2, "A woman's voice. \"Eggs. Milk.\" And a clink, like a gnome.", "Her code book says \"EGGS. MILK. PRUNES.\"", "Fourteen bags on Dot's counter. All the same. And they've all got marshmallows."],
	"birds": [1, "It's a drone. It's only flown FOUR times since March.", "\"GERALD ONLY FLIES WHEN HE GOES OUT.\""],
	"ducks": [1, "The pond's blue, and it bubbles. It tastes delicious.", "The cooler's full of Blue. Same fizz. Same regret.", "All forty ducks are up the water tower. They moved."],
	"bingo": [1, "Glitter under the door, and a size twelve BOOT PRINT.", "A THREE and a four. The Sheriff took them. He typed it."],
	"falls": [2, "The waterfall gets turned off at nine.", "There's a FAUCET on it.", "A hose, all the way to town. \"PLEASE STOP ASKING.\" And the drip's blue."],
	"hole9": [1, "Nobody's ever won. The clown keeps the balls.", "I sent a note down. \"WE DO NOT HAVE FOUR THOUSAND GOLF BALLS.\" Typed, and stamped in beige.", "The prize is wrapped, and it's \"ALREADY CLAIMED\"."],
	"drivein": [2, "It's ME up there. In the tub. I was nine.", "One bare patch in the weeds, the size of a car. One good cracker.", "Mom's car's full of ticket stubs. \"ADMIT ONE.\" Every night since March."],
	"truthcon": [2, "Four other people signed in as me.", "I came in third. At being me.", "Forty names on a sheet. \"REASON FOR ENTERING: TUESDAY.\""],
	"room6": [2, "In his car: blankets, batteries, \"So You've Seen A Light\".", "He's been in there a month, and he hides when you knock.", "Six hundred hours of film. It's all sky."],
	"trilby": [2, "Reginald made this hat. He KNEW it.", "The customer wanted room in it for wires.", "The hat book, 1993: \"Sold to W. PLUNKETT.\""],
	"tenderwar": [1, "Tammy says a nugget's a tender that gave up.", "Hank wants to know how she's doing. He said it angry.", "It's the same chicken, out of the same box. For SEVEN YEARS."],
	"santa": [1, "He's been in that chair since 1993. He won't say why.", "Every name in town's checked off but one. With MY diagram.", "He remembers me. I got as far as the fountain."],
	"highscore": [2, "The top ten's all M.O.M. I'm not even ON it.", "Four million tickets. Comes in on Mondays, with a casserole.", "A photo from 1989. A jacket that says \"COUNTY CHAMPION\"."],
	"solder": [2, "His list: \"SOLDER. MILK. BACK IN FIVE.\"", "In 1994 you bought solder at Circuit Hut. It never reopened.", "\"BACK IN 5 MINUTES.\" And one man, first at the rope."],
	"chain": [3, "It came from Dot. Somebody sent it to her.", "Dot had it from Kiran.", "Kiran got it off the library computer. It's the oldest one there.", "The first one's from 1998. It's signed with a wizard."],
	"deadair": [0, "A woman, on MY frequency, reading out who had what in the trash.", "The signal's coming from next door to my house."],
	"squeeze": [2, "The same tune, through the wall, since before I was born.", "Four hundred record sleeves. They're all empty.", "The record snapped in half. In 1983."],
	"forecast": [2, "\"Showers at six, clearing at ten past.\" Who KNOWS that?", "It's raining on his TV. It isn't his PARKING LOT. There's a gnome in it.", "The camera slipped. It's pointing down.", "Six o'clock, every morning, ten minutes. It's on somebody's lawn."],
	"hangup": [1, "It's a couple in a parked car. They've been parked a while.", "Earl's in a parked car too. He says \"evening\", very close."],
	"human": [0, "Zib's whole story. There's a street in it, and a sky, and he HATES those."],
	"lane89": [2, "1989. Mom's gone for a weekend. I'm under a table.", "A slipper, and a card: \"FIVE TODAY!\"", "By Monday I'd put a coat hanger on the roof. I forgot what for."],
	"diploma": [1, "\"NOT PICTURED.\" Twice. It's like I wasn't even there.", "In the boiler room, where I hid, there was already a chair."],
	"record": [1, "My drawer's empty. \"SEE PRINCIPAL.\"", "It isn't crimes. It's every QUESTION I asked. He'd checked some."],
	"carton": [0, "\"MISSING.\" There's a gray square, where a picture should be.", "The yearbook committee ran it. The yearbook.", "Gus never had my face. And the notice goes around the back."],
	"vote": [0, "No speeches. No promises. He just stood there, and people LIKED him."],
	"golden": [1, "Five golden tenders. Five people get to look inside.", "I've been in. They made me sign something at the door."],
	"smallhat": [1, "She washed it. You don't WASH a hat.", "A whole town of right socks, behind the washer. They leave the LIGHTS on."],
	"lasttender": [0, "It was dark. It took nine seconds. And everybody in there already knew."],
	"notreal": [0, "I leaned on every tree. The only thing he got wrong was on my head."],
	"airport": [0, "One chair. One captain. He asked about my vacation, and he waited."],
	"dice": [0, "It's back in its box. It's got a little HOLE drilled in it."],
	"fedorajob": [0, "I've read the label. It's named after a princess."],
	"tuesday": [0, "Five mornings, all the same. Chalk marks. Somebody had a clipboard."],
	"tenth": [6, "It's a stamp card. Somebody's keeping count.", "Number four. They wanted to see what's funny.", "Number five. A man was wrong. They timed how long I could LEAVE it.", "Number six. Two people, one door. They took notes.", "Number seven. Why did I come in here? They'd like to know too.", "Number eight. Saying goodbye. It's HARDER than it looks.", "Number nine. Hide and seek. They aren't testing me. They're asking.", "The free one. There wasn't a test. \"Subject is ALL RIGHT.\""],
	"people": [0, "Steve saw a \"cat\". Six feet tall, in a long black dress."],
	"ohio": [0, "It's all wrong, except one kitchen. That's Mom's. It's perfect."],
	"decaf": [0, "It isn't poison. It's just made everybody sleepy."],
	"goose": [0, "Three geese flew off south. He watched. Then he sat back down."],
	"knock": [1, "There's a hatch, under the laundry basket.", "A man, right under my chair, writing down every NOISE I make.", "Nine broom handles, all worn out. On my floor."],
	"gator": [2, "The growl's got a whistle at the end. It's breathing.", "\"NO FISHING. SHE DOESN'T LIKE IT.\" Somebody looks after her.", "A deck chair. A magazine. She looks like somebody on her break."],
	"metro": [2, "There's a metro. In a town with one traffic light.", "Forty stations on the map. Only ours is open.", "I drove it. It was incredible. They've got the same BENCH in Paris."],
	"hoa": [2, "Fined for moss. The gnome was moved from underneath.", "There's a whole other Maple Street, looking up at ours.", "A map of every garden, from below. It's all complaints about what hangs down."],
	"lost": [1, "Doris runs it. She's got a ticket for everybody.", "She's kept everything anybody ever dropped. She hasn't sold one.", "Forty envelopes. My birthday. My handwriting."],
	"dessie": [2, "\"NO MONSTER.\" Nobody puts that up at a lake that DOESN'T have one.", "Peg says it's had two paddles and most of a wedding.", "I got a photo. It's got a neck, a head, and a door."],
	"brim": [2, "They meet at dusk. \"BRING A HAT. SAY NOTHING.\"", "Nineteen men, and one of them went and got me a chair.", "\"7:05, TENDERS. 7:20, SIT. 9:00, HOME.\""],
	"todd": [1, "\"LAST SEEN: NOT BEING SEEN.\"", "His diary, day 400: \"Doug's stopped looking. It's a TRICK.\"", "He asked me if I was \"IT\"."],
	"rustle": [2, "Fresh crumbs. They went into the trees.", "Tiny handprints, on the trash cans, at a camp that's shut.", "He put three cups out on the stump, and he WAITED for me."],
	"postcard": [1, "The spare astronaut's mother lives next door to me.", "\"9:00 PM. Waved.\" Every night, for forty six years."],
	"smallstep": [0, "Slippers. They come out of the hut, and they stop.", "\"BACK IN FIVE. PLEASE WAIT.\" Nobody saw the note."],
	"socks": [0, "They've been washed. They've got names. \"CEDRIC. BIT SHY.\"", "There's a box for me. She kept my birthday wishes."],
	"loaf": [2, "It smells like being six.", "I took two samples. It's sweet. It's a bit red.", "I made it off her own card, every way I could. It isn't what she puts in. It's something she does."],
	"hatgnome": [1, "I had a perfect throw. It bounced off.", "The hats came in a crate: \"THREE TO FIVE.\" Three to five WHAT?"],
	"contest": [2, "Four pounds of chicken. Carl's mostly cardigan.", "He ate sixty two. There isn't a CRUMB on him.", "The crumbs go under the tablecloth. There's a very SMALL napkin."],
	"butter": [2, "It's me. In butter. It's got the mole.", "Folks VOTE for it. It wasn't close.", "Four hundred ballots. NORBERT. NORBERT. NORBERT."],
	"geese": [2, "Goose Four always comes in last. He doesn't mind.", "Chuck says there's nothing special in the bread.", "Goose Two's packed a bag. Goose Four's picture's to the wall."],
	"guess": [3, "She knew about Major. There's only ONE person who knows about Major.", "The scale's a clock. It isn't the scale that's TELLING her.", "She got Skip right too. She LISTENS to people.", "Four lies, told to one person. She had somewhere to be at two. It's to do with the top of her head."],
	"spook": [1, "The bed's made. There's a towel swan, and a mint.", "A guestbook. \"LOVELY VIEW OF THE SCREAMING.\""],
	"wheel": [1, "Skip could stop it. Nobody's ASKED him to.", "Lunch goes up on a rope. \"NO MUSTARD. SHE KNOWS WHY.\""],
	"star": [1, "The star doesn't go to any small print.", "One lady ate everything. She came in alone. Did she?"],
	"ranch": [1, "A big fella brings it. Long coat. He ate her WINDOW BOX.", "The coat buttons down the back. The truck's got no seat."],
	"sniper": [2, "LuckyDuck_61 beat me by one dollar. AGAIN.", "The bids are coming from inside my house.", "BidBarn receipts, in the dresser. \"Hats he's nearly bought.\""],
	"crunch": [2, "He posted it from the Greasy Comet. He's local.", "Hood up. Orders a salad, loud. Whispers \"the usual\".", "A protein shake, and a ticket for a truck with a crossed out saucer."],
	"knows": [2, "It knows when I put my hand up. It's got subscribers.", "No camera. A pencil shaving, from a window next door.", "It's Ida's log. It's stamped: \"PROPERTY OF THE LIBRARY.\""],
	"gasman": [2, "Every police file says \"SWAMP GAS\". Same spelling.", "Three in the morning, at the library. He's got a key.", "A notebook of replies, behind the coffee filters. In the Sheriff's office."],
	"snooze": [0, "Nine minutes. Then a creak, on OUR stairs.", "Kiran says it's only a gear. He would."],
	"shapes": [0, "The sign says HELP W NTED. There's a boot for the A.", "Tammy gets one BELL a day. At three. On a napkin.", "I decoded a whole shift. It just says AAAAA."],
	"crow": [1, "\"PAID IN FULL. IN BOTTLE CAPS.\"", "About forty small gentlemen, in black coats.", "Every night, they come and SIT on him."],
	"realm": [0, "Four hundred thousand hits, and nobody EVER said they'd felt one."],
	"rumble": [0, "Kiran asked who won. Somebody under the table told him."],
	"ch7": [0, "Fourteen seasons. Rubber feet. Pie tins. One EMPTY drawer."],
	"ch8": [0, "Nobody pushed him. He walked out by himself, and he waved."],
	"ch9": [0, "He told me about Greg. Greg saw a light. NOBODY believed him."],
	"ch10": [3, "Thirty four candles. Thirty five holes.", "There's always one extra on the order. It's gone before the cake's cut.", "One small flame, on our back step. Every year. For four minutes.", "It isn't only MY birthday."],
	"concon": [0, "Two thousand people, and every one of them was PLEASED to see the rest."],
	"derby": [0, "Elmer lies down in it, so he can't be seen. A little girl came in last, once. She never came back."],
	"littletown": [0, "I'm in it. Three quarters of an inch high, at my desk. They'd left my light on."],
	"lockedroom": [0, "Tasha just walked in. Nobody heard a key."],
	"midnight": [0, "\"ON SALE SINCE 9 AM.\" It's on the door. Nobody in that line minds."],
	"mlady": [0, "She fixes elevators. I know that, because I asked."],
	"murder": [0, "Lester's script stops at five past nine. He's dead for the REST of it."],
	"el1": [1, "Eleven HUNDRED results. It isn't an accident.", "It says eleven. Kiran says it's ten, and one for the jar.", "Dot puts out ten. And one more. She doesn't know who for.", "Mrs. Hendershot waits ten minutes. Then she gives it ONE more."],
	"el2": [1, "It's a library rule. Somebody argued for it, very well.", "It's in crayon, at BELT level. I had to bend.", "\"HE MIGHT BE ON ELEVEN.\" There's a drawing of a man in a tie.", "A little voice called the radio. He said he was \"the MANAGEMENT\"."],
	"el3": [2, "The same small light, every October. It blinks eleven times.", "Zib did ten, and then one more. In case I hadn't SEEN it.", "I put those notices up. I was nine. I was waiting for Dad."],
	"quiznight": [0, "I knew every answer. They're all things I've said. At dinner."],
	"shower": [0, "It wasn't the water. I came out in the quiet, and I'd run out of things to watch."],
	"tookme": [0, "Four of them. FIVE chairs. They put it out every week."],
	"swapmeet": [0, "He's kept that lunchbox. He's been bringing it here to give it back."],
	"aisle9": [2, "There's a mark on the ceiling. Somebody took a nine down.", "Tyler said \"there's no aisle nine\" very fast. They practiced.", "It's warm in there. \"Your turn, Rhonda.\" \"Feet UP.\""]}

## The second time around, a case can go another way (extras/plus.gd). The clue that's different, in place of the one that was.
const AGAIN := {
	"pie": "The Sheriff's on salads. By the fridge: a pink hair curler.",
	"tenders": "ONE bag, padlocked. A chart, with a little man in a hat.",
	"fedora": "The order form said \"3-4\". The machine read it as... oh, no.",
	"pump": "It isn't gas. It's wet, it's cold, and it tastes like winning.",
	"mayor": "2004: \"MAYOR GREETS SELF AT PARADE.\" In the same picture.",
	"book": "The borrower's card. It's very GOOD handwriting. I know it.",
	"numbers": "A little cage, with a handle. Seventy five BALLS in it.",
	"birds": "Kiran's still got all his motors. \"He met somebody.\" In May.",
	"ducks": "A time clock. Forty little cards. They've all punched in.",
	"bingo": "\"BORROWED.\" And there's a thumbprint. It sparkles.",
	"falls": "There's a box on the hose, with a dial. It's set to \"COZY\".",
	"hole9": "\"FORTY GOLF BALLS, USED. SOLD TO: CARL.\" Since 1984.",
	"drivein": "Scissors, and a list: \"SLOW MIDDLE. MORE HAT.\"",
	"truthcon": "An entry form: \"N. PLUNKETT. THE REAL ONE.\" It isn't mine.",
	"room6": "It's pointed at the door. \"NORB AND BRAD. SCENE ONE.\"",
	"tenderwar": "HER apron says \"HANK\". And hers has got his crunch on it.",
	"santa": "I'm ticked off. There's a new list. It says \"NICK\".",
	"highscore": "There's somebody next to her in the photo. With a broom.",
	"chain": "Ms. Quill says this one isn't mine. It's the reply.",
	"deadair": "The signal's moving. It stops at every trash can.",
	"squeeze": "A box for a tape. \"ME, BEING THE RECORD.\"",
	"forecast": "A note on the faucet: \"HE'D BE SO DISAPPOINTED.\"",
	"hangup": "Earl's writing something down. He says it's the score.",
	"carton": "A different notice. Somebody's drawn a little horse on it.",
	"knock": "A music stand: \"NORBERT, OVERHEAD. ARRANGED FOR BROOM.\"",
	"gator": "She's circled a listing. \"ONE BATH. QUIET STREET.\"",
	"hoa": "All the fines are crossed out. There's a circle around ours: \"WINNER?\"",
	"todd": "Day 11,501: \"DON'T TELL DOUG I SAW HIM.\" There was soup.",
	"rustle": "A cloth napkin, ironed. \"CHEZ DON.\"",
	"socks": "Cedric's gone. \"SETTLED IN NICELY.\" In WHAT?",
	"loaf": "An order slip: \"ONE LOAF, TO GO. SAME AS YESTERDAY.\"",
	"hatgnome": "The new hats fit. Then they slide off. My hand smells like toast.",
	"contest": "There's nobody under the table. There's a sign: \"ON STRIKE.\"",
	"butter": "The cow got two hundred and one votes. I got one ninety nine.",
	"geese": "A sign, at goose height: \"NO TAG BACKS.\"",
	"guess": "A printout. \"MY BODY, BY NUMBERS.\" That's off my website.",
	"spook": "\"WE CAME FOR THE WEEKEND. WE HAVE PAINTED THE HALL.\"",
	"wheel": "A playing card. A seven. \"TAKE YOUR TIME. V.\"",
	"star": "It's a NEW star. Wanda was up a ladder, with glitter.",
	"ranch": "There's a brush in the bucket. It's six inches wide.",
	"crunch": "The poetry's on DINER order slips. It isn't Brad's writing.",
	"gasman": "Letters FROM me, asking about gas. I never wrote them.",
	"snooze": "I looked. It was the cat. He had a paw on the button.",
	"shapes": "There's a fifth shape. It's got a brim. It's got a chin.",
	"crow": "The crows haven't been in. The new one stands with his ARMS out."}


## Whether he's off on the mission that this stop turned into. He hasn't found anything out till he's back.
static func still_on(s: Dictionary) -> bool:
	return s.has("story") and Game.me != null and str(Game.me.story.now.get("id", "")).get_slice("_", 0) == str(s.story).get_slice("_", 0)


## The case he's off on a mission for, if it's one of those.
static func away() -> String:
	for c: Dictionary in Cases.LIST:
		var n := int(G.cases.get(c.id, 0)) - 1
		if n >= 0 and n < c.get("stops", []).size() and still_on(c.stops[n]): return c.id
	return ""


## What one stop told him, or nothing.
static func line(id: String, n: int) -> String:
	var c := Cases.find(id)
	if n < 0 or n >= c.get("stops", []).size(): return ""
	if c.stops[n].has("got"): return c.stops[n].got
	n = int(c.stops[n].get("slot", n)) # he may have done two of them the other way round
	if Plus.changed(id) and AGAIN.has(id) and int(Plus.MIXED[id].clue[0]) == n: return AGAIN[id]
	if Plus.changed(id) and Plus.MIXED[id].has("besides") and int(Plus.MIXED[id].besides[0]) == n: return Plus.MIXED[id].besides[2]
	return GOT[id][n + 1] if GOT.has(id) and n + 1 < GOT[id].size() else ""


## Everything he's got so far, in the order he got it.
static func got(id: String) -> Array:
	if Sides.mine(id): return Sides.got(id)
	var c := Cases.find(id)
	var out: Array = []
	for i in Cases.clues(id).x:
		if line(id, i) != "": out.append(line(id, i))
		if Leads.on(id) and Leads.stop(c, int(Leads.of(id).stop)) == i: out.append(Leads.of(id).line)
	if Grill.more(id) != "": out.append(Grill.more(id)) # last, so that nothing else changes places
	return out


## Which of them gives it away.
static func tell(id: String) -> int:
	var c := Cases.find(id)
	var n: int = Plus.MIXED[id].clue[0] if Plus.changed(id) else c.get("tell", GOT[id][0] if GOT.has(id) else -1)
	for i in c.get("stops", []).size():
		if int(c.stops[i].get("slot", i)) == n: return i
	return n


## He skipped to the end, the second time around: he's going on memory, so there's nothing written down.
static func from_memory(id: String) -> bool: return Plus.on() and G.extra.plus.get("mem", {}).has(id)
