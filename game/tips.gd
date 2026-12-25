class_name Tips
## The Tip Line: the red phone in the basement. Somebody's seen something. He looks in two places, and then decides whatever he likes.
## There's always another one. A tip is a case (cases.gd) called "tip", made up from this list, and any answer at the end is the right one.

## [id, title, who's calling, what they say, what he says, [place, thing, where to look, what he makes of it], [the same again]]
const LIST := [
	["bin", "My Trash Is Being SORTED", "Worried caller", "Hello? Somebody's going through my trash. And they're... recycling it.", "Don't touch ANYTHING. Is it sorted by COLOR?",
		["pudding", "dinerbin", "Start with the biggest dumpster in town, around the side of the diner.", "It's been sorted. Cardboard. Glass. And a third pile, just marked \"SAD\"."],
		["pudding", "alleycat", "Somebody saw it happen. There's a cat who works that alley.", "He won't talk. But he's got a tiny reflective VEST on. In spirit."]],
	["swing", "The Swing Swings Itself", "Worried caller", "It's the swings, at the pond. They go by themselves. At night. HIGH.", "How high? Would you say... ORBITAL?",
		["pudding", "swing", "The swings, by the duck pond.", "There's a dent in the seat. It's the size of an egg. And there's a very small amount of bread."],
		["pudding", "duckpond", "Bread means ducks. Have a word with the ducks.", "They've all stopped quacking. The one at the back's got wood chips on his FEET."]],
	["statuehat", "The Founder Changed Hats", "Old timer", "I've walked past that statue every day for sixty years. Yesterday he had a different HAT on.", "What KIND of hat, sir? Think. BRIMS.",
		["pudding", "statue", "Take a good look at Ezekiel Pudding.", "Bronze head. Real hat. It's a seven and a quarter. And it's been BRUSHED."],
		["mall", "widehat", "Seven and a quarter, wide brim. There's one place that sells those.", "There's an empty stand next to it. \"ON LOAN. TO A MAN OF BRONZE.\""]],
	["gum", "The Gum Never Runs Out", "Bored teenager", "So there's a gumball machine at the mall? And, like, nobody fills it? And it's always full?", "Always? ALWAYS full? Step AWAY from the gum.",
		["mall", "gumvend", "The vending machine, at Pudding Plaza.", "I bought one. It went back UP. I counted them. There's one more than before."],
		["mall", "mallmonitors", "There'll be footage. The security screens.", "2 AM. A hand comes up out of the flap. It puts in one gumball. It waves."]],
	["phonebox", "It Says My Name", "Worried caller", "The library copier. I pressed \"copy\", and it said \"Hello, Janet.\" I'm not even Janet.", "Did you TELL it that, ma'am? Don't TELL it that.",
		["pudding", "copier", "The photocopier, in the library.", "I pressed the button. It made a copy of the ROOM. I'm not in it."],
		["pudding", "microfilm", "Look up JANET in the old papers.", "1974. \"LIBRARY BUYS COPIER. LOCAL WOMAN, JANET, WELCOMES RIVAL.\" ...Oh, Janet."]],
	["silohum", "The Silo Knows A Tune", "Old timer", "Gus's silo. It hums. Tuesday it was a waltz.", "A WALTZ? In THIS economy?",
		["farm", "silo", "Tillery Farm. Put your ear on the silo.", "It is. It's humming. It's humming the hold music from the bank."],
		["farm", "cow46", "Somebody else out there must have heard it.", "Forty six is chewing in three four time. She's not even HIDING it."]],
	["crowmail", "Crows Are Getting Mail", "Bored teenager", "My crow got a letter. Like, addressed. To the crow.", "Do NOT open it. Opening a crow's mail's a FEDERAL crime. Probably.",
		["farm", "scarecrow", "If crows get mail, the scarecrow's the post office.", "There's a slot in his chest. There's a stamp in his hat. It's got a WORM on it."],
		["pudding", "mailbox", "Check the other end. My own mailbox.", "\"TO THE OCCUPANT OF THE BIG PINE.\" We've been getting their catalogs. For YEARS."]],
	["dino", "The Dinosaur Moved", "Worried caller", "The dinosaur at the mini golf. It was facing left. It's facing RIGHT now.", "Did it look HUNGRY? Did it look like it had a PLAN?",
		["east", "dino", "Route 9. The dinosaur at the mini golf.", "It's been moved, all right. There's a scrape. There's a scrape, and a little pencil line that says \"BETTER\"."],
		["east", "clown", "It used to be looking at hole nine. Find out why it stopped.", "I see it now. It's the clown. I wouldn't want to look at him either."]],
	["ice", "The Ice Is Too Good", "Night driver", "I've had ice at every motel from here to Reno. That ice at the Restless Inn? That's not from HERE.", "Describe the CUBES, sir. Slowly.",
		["east", "icebox", "The ice machine at The Restless Inn.", "It's perfect. It's clear. There's a tiny fly in one. He's wearing a tiny SCARF."],
		["east", "falls", "The motel gets its water from somewhere. The falls.", "It's four feet of water. And it's already COLD. In the sun. Like it's been told to be."]],
	["forkbend", "Somebody Used The Fork", "Night driver", "The big fork out on Route 9. It's got gravy on it.", "How MUCH gravy? Sir. This is important. Enough for a MASH?",
		["east", "fork", "The World's Second Largest Fork.", "Gravy. Fresh. Forty feet up. And one bite mark, on the third prong. WIDE."],
		["pudding", "watertower", "If there's a fork that size, there's a plate. Look from under the water tower.", "It's round. It's huge. It's on legs. It's not a tower, it's a SERVING DISH."]],
	["escalator", "The Escalator's Counting", "Bored teenager", "The escalator at the mall. It ticks. I counted. It's counting DOWN.", "From WHAT? What number's it ON?",
		["mall", "escalator", "Listen to the escalator, at Pudding Plaza.", "Tick. Tick. It's not counting. It's TUTTING. It's disappointed in me for not taking the stairs."],
		["mall", "malldirectory", "Check the map. See where it used to go.", "\"SECOND FLOOR.\" There's no second floor. There's never BEEN a second floor. Where did they GO?"]],
	["summit", "There's A Second Summit", "Old timer", "I climbed the hill. I got to the top. And there was a sign that said \"NEARLY\".", "Nearly WHAT? NEARLY WHAT?",
		["hill", "summit", "Go up WPUD Hill. All the way.", "This is the top. I'm at the top. And it still goes up a bit, if you look at it sideways."],
		["hill", "hillscope", "Use the binoculars. Look for a higher bit.", "There's a man on another hill. With binoculars. He's looking at ME. ...He's waving a sign. \"NEARLY.\""]],
	["records", "The Accordion Records Are Multiplying", "Worried caller", "I returned one accordion record to WPUD. They sent me back TWO.", "It's how they breed, ma'am. Did you put them in the DARK?",
		["hill", "records", "The record shelves, at WPUD.", "\"A TO M.\" It's got four hundred M's in it. They're all MEDLEYS."],
		["hill", "records3", "There's one shelf that isn't accordion. Compare.", "It's one record. It's shaking. It's surrounded. I've put it nearer the door."]],
	["canoe", "The Canoes Are Leaving", "Old timer", "There were nine canoes on that rack. Now there's eight. Nobody rows out there.", "They're not being rowed, sir. They're ESCAPING.",
		["lake", "canoes", "The canoe rack, at Lake Disappointment.", "Eight. And there's a gap, and a note in the gap. \"GONE OVER THE FALLS. WORTH IT.\""],
		["lake", "lakescope", "Scan the water. There's a pair of pay binoculars.", "There it is. Upside down, in the middle. There's a family of ducks living in it. They've got a DECK."]],
	["bigprint", "Something Big Is Shy", "Night driver", "I saw it cross the road. Eight foot tall. It put its hand up and said \"sorry\".", "...It said SORRY? Then it's CANADIAN.",
		["lake", "bigprint", "There's a footprint in the woods, at the lake.", "It's enormous. And it's gone around the flowers. It's TIPTOED."],
		["lake", "outhouse", "Everything out there uses the same outhouse. Check it.", "Somebody very tall's been in here. They've knocked the lamp. They've left a five dollar bill, and \"FOR LAMP\"."]],
	["fishstare", "The Goldfish Are Watching", "Worried caller", "I won a goldfish. It's been staring at my husband for a week. It's never once blinked at him.", "Fish can't BLINK, ma'am. ...That we KNOW of.",
		["fair", "fishgame", "The fish stall, at the Harvest Fair.", "Forty of them. I moved left. They moved left. I tipped my hat. ONE of them tipped something back."],
		["fair", "cider", "One of them mentioned the cider. Don't ask how. Check the barrel.", "It's got a scale in it. A FISH scale. ...It weighs three ounces. It's quite accurate."]],
	["pumpkin", "It's The Same Pumpkin", "Old timer", "Six years running, same pumpkin wins. Same SCAR on it. I grow pumpkins. They don't come BACK.", "Unless something's keeping it ALIVE.",
		["fair", "bigpumpkin", "The Big Pumpkin, at the Harvest Fair.", "I knocked. It's hollow. I knocked twice. Something knocked THREE times."],
		["farm", "farmbench", "Pumpkins that big need a farmer. Try where Gus sits.", "There's a trowel, a thermos, and a birthday card. \"TO MY BIG GIRL. SEVEN TODAY.\""]],
	["ladder", "There's Music Under The Street", "Bored teenager", "So I dropped my phone down a drain? And somebody, like, picked it up and changed my ringtone?", "To WHAT? Was it a FOLK song?",
		["under", "canalsign", "Down the hatch. The drain's under everything. Follow the canal.", "\"NO DIVING. NO DUMPING. CHOIR PRACTICE: THURSDAY.\""],
		["under", "turnstile", "Sound carries down here. Listen at the metro.", "It goes click, click, click, DING. That's not a turnstile. That's PERCUSSION."]],
	["popcorn", "The Popcorn Won't Pop", "Night driver", "I bought popcorn at the drive-in. It was corn. I've been driving around with it for two days.", "Is it STILL corn? Look at it now. SLOWLY.",
		["east", "popcorn", "The popcorn machine, at the drive-in on Route 9.", "It isn't broken. There's a switch. \"POP\", and \"NOT YET\". It's been on \"NOT YET\" since 1978."],
		["east", "projector", "If it isn't popping, where's the SOUND coming from? Try the projector.", "There's a reel marked \"POPPING, SOUND OF, FORTY MINUTES\". It's the most used one here."]],
	["wishes", "My Wish Got Sent Back", "Worried caller", "I threw a penny in the fountain at the mall. When I got home, it was in my shoe. With a receipt.", "What did you WISH for, ma'am? Was it out of STOCK?",
		["mall", "mallfountain", "The fountain, at Pudding Plaza.", "There's a slot, under the water. \"RETURNS.\" It's worn smooth."],
		["mall", "mallfiling", "Somebody's keeping the paperwork. Try the filing cabinet in the security office.", "Behind the pigeon. \"WISHES, DECLINED.\" Mine's in here. \"THIS IS A BUTTON. NICE TRY.\""]],
	["townline", "The Town's Getting Smaller", "Night driver", "The \"leaving town\" sign. It used to be by the big tree. I'm leaving four feet EARLIER now.", "And did you feel any different, sir? Sooner?",
		["east", "leaving", "The town line sign, out on Route 9.", "There's a trench. There's a row of little trenches. It isn't being moved. It's WALKING."],
		["east", "crow9", "There's a scarecrow out there. It'll have gone right past him.", "He's stopped pointing at the corn. He's pointing at the SIGN. And he's keeping a tally. In CORN."]],
	["bench", "Somebody Shortened The Bench", "Old timer", "There's a bench up the hill. I've sat on it for forty four years. Today it's an inch and a half shorter.", "Is the bench shorter, sir? Or are you an inch and a half WIDER? ...I have to ASK.",
		["hill", "lookbench", "The bench, up on WPUD Hill.", "I measured it with my own back. An inch and a half, gone. It's a very clean cut. It's been SANDED."],
		["hill", "hillbin", "The rest of it went somewhere. Check the trash can.", "An inch and a half of bench. With a bow on it. \"SAVE FOR THE NEXT ONE.\""]],
	["snore", "The Lake Was Snoring", "Old timer", "I fish at the lake, nights. Last night it was snoring. Then it stopped. Then it said, \"What?\"", "And what did YOU say? Word for WORD, sir.",
		["lake", "lakesign", "Lake Disappointment. Start with the notice.", "\"NO MONSTER.\" And under that, in pencil, very small: \"NO FISHING BEFORE TEN. SOME OF US WORK.\""],
		["lake", "bunk1", "It could've been somebody at the old camp. Check the bunks.", "It's been slept in. It's soaking wet. There's a pair of earplugs on the pillow. They're the size of MELONS."]],
	["kite", "The Tree Took My Kite", "Bored teenager", "So the big tree took my kite? And I went back, and it had, like, MORE kites?", "Did it look PLEASED with itself?",
		["pudding", "pk_oak", "The big oak, in the little park. That's out west, on Custard Street.", "Three kites, a flying disc, and a canoe. They're in order of size. Somebody up there's been FILING."],
		["pudding", "cv_field_score", "Kites like an open field. Try the scoreboard, at the football field, farther west.", "There's string caught on it. It goes up over the bleachers, and all the way back to the TREE. It's been reeling them IN."]],
	["snail", "The Signs Have Changed Their Story", "Old timer", "There's a row of little signs at the west end of Noodle Street. I've driven by them for thirty years. They never used to RHYME.", "Read them to me, sir. In ORDER. Don't add anything.",
		["pudding", "nk_rhyme0", "The row of little signs, at the west end of Noodle Street.", "The paint's dry. There's a brush in the grass, the size of an EYELASH. Somebody small's been making edits."],
		["pudding", "nk_snail", "They're all about one snail. He's at the other end of the row.", "He's got a carton of milk, and an alibi. The carton's from 1983. The alibi's BETTER."]],
	["hopscotch", "The Hopscotch Won't Stop", "Worried caller", "My daughter drew a hopscotch. It was ten squares. That was Monday. Now it goes past three houses.", "Which way's it HEADED, ma'am? Is it heading for the water?",
		["pudding", "nk_hop", "The hopscotch, on Noodle Street, by Spoon Lane.", "The lines get straighter as it goes. By a hundred and ninety one, somebody's using a LEVEL."],
		["pudding", "nk_couch", "Anybody who's done two hundred squares needs to sit down. There's a couch on the curb, on Pickle Street.", "There's chalk on the left cushion, and a sun visor on the right one. I've got a suspect. She's got good KNEES."]],
	["tide", "The Tide Came In", "Old timer", "I walk down Last Street in the mornings. Today the tide was in. Son, we're three hundred miles from the OCEAN.", "How far up did it come? Ankles? KNEES? Did it bring anything?",
		["pudding", "es_tide", "There's a tide table on Last Street, just west of Spoon Lane.", "Somebody's filled in today's. \"6:10. BRIEF, BUT POLITE.\" The ink's still running."],
		["pudding", "es_boat", "If the water came up, the boats know. There's a rowboat farther west on Last Street.", "It's still up on its bricks. There's a wet line on the bricks, one inch up. He measured it. There's a RULER."]],
	["chess", "Somebody's Losing Slowly", "Worried caller", "There's a chess table in the big park. One piece moves every night. My husband says it's the wind. The wind's WINNING.", "Which color's the wind, ma'am? This MATTERS.",
		["pudding", "pk_chess", "The chess tables, in the big park, south of Last Street.", "White's moved a knight. There's a note under it. \"TAKE YOUR TIME.\" It's dated April."],
		["pudding", "pk_sundial", "They'd have to agree on a time. There's a sundial in the same park.", "There's a pawn sitting on two thirty. And there's two folding chairs behind the hedge, with NAMES on them."]],
	["porch", "The Chairs Won't Stop Rocking", "Night driver", "I drove by a porch at midnight. Two chairs, rocking. Nobody in them. I drove by again at four.", "Were they rocking TOGETHER, sir? Or were they taking TURNS?",
		["pudding", "cv_old_porch", "The rocking chairs, in front of the senior center. Custard Street, past downtown.", "There's a card game on the railing. One hand's a lot better than the other. They've both gone in for a SWEATER."],
		["pudding", "cv_bus_spares", "Anybody up at midnight's going somewhere. The bus station's right next door.", "There's two cushions on the back seat of the spare one. And a thermos. And a map, with a circle around the BLOCK."]],
	["butterscotch", "Somebody's Using The Old Works", "Worried caller", "They haven't made butterscotch out there since I was a girl. Last night there was somebody in the vat. He was WHISTLING.", "In the vat, or ON the vat? Take your time.",
		["pudding", "ld_vat", "The vat, at the old works. That's all the way out by Skillet Road, past the big park.", "It's been swept. There's a chair in there, a radio, and a calendar from the year it shut. Somebody's still on SHIFT."],
		["pudding", "ld_spoon", "They'd need something to stir it with. The biggest spoon in town's a few steps away.", "There's a dish towel on the handle, and it's damp. Somebody's doing the DISHES, for a factory that's closed."]],
	["tank", "The Other Tower Says Bless You", "Night driver", "I park by the water tower to eat my sandwich. The far one. Last night I sneezed, and it said, \"Bless you.\"", "The one by the bowling, sir, or the one that says SPARE?",
		["pudding", "cv_tower_gate", "The other water tower. It's as far southeast as town GOES.", "I sneezed. On purpose. ...\"Bless you.\" It's got a very kind voice. There's a wire coming out of the bottom."],
		["pudding", "sv_rahorn", "Follow the wire. It goes to the old radio station, on Skillet Road.", "The loudspeaker's wired in backward. It isn't talking. It's LISTENING. And somebody with good manners is on the other end."]],
]
## Which chapter the ones a long way across town start in. The rest only need him to know the place.
const FAR := {"kite": 2, "snail": 2, "hopscotch": 3, "tide": 3, "chess": 4, "porch": 4, "butterscotch": 5, "tank": 5}
## What it could be: [the choice, what he says, what the forum makes of it]
const CULPRITS := [
	["It's the MOLES", "It's the moles. It's always been the moles. They've had centuries to PLAN.", "TruthHound_88's moles theory: 41 replies, 40 of them from moles."],
	["It's BIG TENDER", "It's Big Tender. They're in everything. They're in ME.", "Somebody replied \"what about nuggets\". They've been asked to leave."],
	["It's a WARNING", "It's a warning. I don't know what about. That's what makes it such a good one.", "Six people have boarded up their windows. One's boarded up his neighbor's."],
	["It's a guy named DOUG", "It's just a guy. A guy named Doug. That's the scariest one of all.", "Four Dougs have come forward. None of them know what they did."],
	["It's TIME TRAVEL", "It's time travel. I'll prove it yesterday.", "The first reply was posted before the question."],
	["It's the STOPLIGHTS", "It's the stoplights. They talk to each other. There's a WIRE. Why do you think they're all red at once?", "Nine people have stopped stopping. The Sheriff would like a word."],
	["It's MAGNETS", "Magnets. Next question. There ISN'T a next question. MAGNETS.", "A physicist replied, at length. Nobody's read it."],
	["It's a very small CIRCUS", "It's a circus. A very, very small one. It'd explain the smell.", "Someone's asked where to buy tickets. Very small tickets."],
	["It's the BIRDS", "The birds. Who's got wings, a grudge, and nothing on the calendar? BIRDS.", "The replies have been signed off, one after another, with \"tweet\"."],
	["It's ME, from the FUTURE", "It's me. From the future. Leaving me clues. I should've used BIGGER ones.", "A user called TruthHound_89 says \"good luck\"."],
	["It's NOTHING", "I think... I think it might just be nothing. No. NO. That's what it is. It's a SUSPICIOUS nothing.", "GasMan_Dale agrees with you. You've washed your hands twice."],
	["It's the FOUNDER'S GHOST", "It's Ezekiel Pudding. He's back. And he wants his FALLS.", "Somebody's started a petition to give him the falls."],
	["It's a SECRET BAKERY", "It's a secret bakery. There's a wall somewhere in this town, and behind that wall there's ROLLS.", "Forty people are tapping on walls. The Sheriff's asked them to stop."],
	["It's SEVERAL geese", "It isn't one thing. It's several geese, working together. Like a jazz band.", "\"I KNEW it,\" says everybody. Everybody always knew it."],
	["It's the WEATHER", "It's the weather. They make it in a shed. I know which SHED.", "Somebody's posted a photo of a shed. Eight hundred people have gasped."],
	["It's a MISPRINT", "It's a misprint. Somebody typed this town up wrong, in 1961, and everybody's been too polite to say.", "Three people have found spelling mistakes in their cars."],
	["It's the man who paints the ROADS", "It's the man who paints the lines on the road. Think about it. He decides where EVERYBODY goes.", "Nobody's ever met him. Six people have driven around him."],
	["It's a very LONG STORY", "It's a long story. I know the start, and I know the end. The middle's mostly gravy.", "There's one reply. \"go on\""],
]
const GOLD := 18 # how many he closes before they send the gold phone
const HELLOS := ["Tip Line. You're talking to the truth. Speak UP.", "Tip Line. This call's being recorded. By me. On PURPOSE.", "Tip Line. Is this line secure? Because MINE isn't.", "Tip Line. If this is about the meatloaf, Mother, I'm coming.", "Tip Line. We never close. I'd LIKE to close.", "Tip Line. You're caller number one. You're ALWAYS caller number one.", "Tip Line. I'm sitting down. Go AHEAD.", "Tip Line. Start from the beginning. Start from before the beginning.", "Tip Line. If you're selling something, I'll want to know who SENT you.", "Tip Line. You don't have to give your name. I'll work it out.", "Tip Line. Is it moving? Are YOU moving?", "Tip Line. Hold on. ...Pencil. All right. Tell me everything."]
## And once it's closed, whoever it was calls back. It has to follow from what he found, whatever he decided it was.
const BACK := {
	"bin": "Me again. It was my HUSBAND. He gets up at four and sorts it. He's been telling me for years that recycling's a fad.",
	"swing": "Me again. It was the ducks. They saw me looking, and they slowed right down. Like they were only SITTING there.",
	"statuehat": "It's me. I went back with my glasses on. It's a very nice hat. I've left him a scarf. ...Is this how it STARTS, son?",
	"gum": "So I waved back? And it gave me a blue one. I'm, like, kind of okay with it now.",
	"phonebox": "It's me. I went to leave, and it said \"Goodbye, Janet\". I said goodbye. I've told everybody at work I'm Janet. It's just easier.",
	"silohum": "Gus says it's only a fan. So I asked the fan for a polka. ...I've got to go, son. I'm dancing in a FIELD.",
	"crowmail": "So the crow wrote back? It's mostly scratches. But there was a quarter in it. So I think I'm, like, his lawyer.",
	"dino": "Me again. I went and stood where he's looking now. It's the SUNSET. Nobody'd ever pointed him at the sunset.",
	"ice": "I called the motel and asked who makes the ice. Fella said, \"He'd rather not say.\" I'm in Reno. I'm driving BACK.",
	"forkbend": "It's me. I'm at the diner. Wanda says it's her gravy, all right. She's short a gallon, and one very large NAPKIN.",
	"escalator": "So it got to zero? And it just said, \"Thank you for waiting.\" And it WENT, dude. It goes up now. There's nothing up there.",
	"summit": "I'm back up here. There's a new sign. It says \"THERE YOU GO\". So I sat down and had my sandwich.",
	"records": "It's me. I put one on the shelf next to my Christmas album. This morning I've got \"An Accordion Christmas\".",
	"canoe": "I got a postcard. It's from the canoe. It's wet, and it says, \"WISH YOU WERE ROWING.\"",
	"bigprint": "Saw him again. He was carrying a lamp. He held it up, so I could see it. I gave him a thumbs up. He's got a very big THUMB.",
	"fishstare": "It's me. Somebody blinked. It was my husband. The fish has gone back to looking out the window. I think he WON.",
	"pumpkin": "I went and asked Gus. He can't carve her. Every year, he gets the knife out, and then he puts her back to bed.",
	"ladder": "So I got my phone back? It was on the curb, dry, in a little sock. There's six new songs on it. They're, like, GOOD.",
	"popcorn": "It popped. All of it. At a red light. ...It's the best popcorn I ever had, sir. I can't find my DASHBOARD.",
	"wishes": "It's me. I took the button back, and I threw in a real penny. No receipt. I'm not telling you what it was for. ...But it's got PAWS.",
	"townline": "I pulled over to look at that sign. I turned around for one second, and it was next to the car. I think it only wants a RIDE.",
	"bench": "I'm up at my bench. There's a new one next to it. It's an inch and a half long. There's an ant on it. We've said good morning.",
	"snore": "I went out at ten fifteen, like the sign says. Never caught so many. And something under the boat said, \"Little to the left.\"",
	"kite": "So I left the tree a sandwich? And it dropped my kite. Like, on my head. I think we've got a deal.",
	"snail": "I drove by again. There's a new sign on the end. \"THANKS FOR ASKING.\" I've started going home that way.",
	"hopscotch": "Me again. It's my MOTHER. She's seventy four. She goes out at five in the morning, and she says she'll stop when she gets to the lake.",
	"tide": "It's me, son. It was a fella with a hose. He washes the beach. I said, who washes a beach? He said, \"Who doesn't?\"",
	"chess": "Me again. It's my husband. He's been playing the mailman since April. He told me he was at the GYM.",
	"porch": "I picked up two of them last night, with a thermos. They wanted to go once around the block, with the windows down. They tipped me in mints.",
	"butterscotch": "Me again. It's the old foreman. He does the spoon on Sundays. He gave me one out of his pocket, from the last batch. I'm KEEPING it.",
	"tank": "I'm under it now. I said good night. It said good night. Then somebody else said it, from about a mile off. I think we're a CLUB."}
const HUNG_UP := ["...That's EXACTLY what I said it was. More or less.", "I'm putting that in the file. In a different PEN.", "That doesn't change anything. ...It changes it a BIT.", "Thank you for calling the Tip Line. You've been a CALLER.", "...They never call the POLICE back.", "They sounded happy. People don't call a HOTLINE to sound happy.", "Click. That's how most of my conversations end.", "I was close. In a wide sort of a way.", "I'd like it noted that I was the one who ANSWERED."]
const DONE := ["Case closed. That's the sound of JUSTICE. And my knees.", "Filed. Under \"F\". For \"FINALLY\".", "Another one for the drawer. The drawer's started pushing BACK.", "Solved it. Nobody'll ever know. I'll tell EVERYBODY.", "And THAT'S how it's done. In sandals.", "Closed. Twelve minutes. Nine of them were looking for my pen.", "Done. And they said it'd take a PROFESSIONAL.", "That's one less thing keeping one person up. That's the JOB.", "Shut. Stamped. I made the stamp out of a potato.", "Next. ...There's no next. I'll sit here in case there's a NEXT.", "I should get a bell. For when I've solved one. A small, humble bell.", "Closed. I didn't even have to stand up. My legs never knew a THING."]


static func ready() -> bool:
	return G.did("files") and G.chapter >= 2


static func closed() -> int:
	return int(G.looked.get("tips", 0))


static func on() -> bool:
	return int(G.cases.get("tip", -1)) >= 0


static func find(id: String) -> Array:
	for q: Array in LIST:
		if q[0] == id: return q
	return []


## The tip he's on, laid out as a case.
static func now() -> Dictionary:
	var q := find(str(G.looks.get("tip", "")))
	if q.is_empty():
		return {}
	var stops: Array = []
	for i in [5, 6]:
		stops.append({"place": q[i][0], "at": q[i][1], "hint": q[i][2], "talk": [["Norb", q[i][3]]]})
	return {"id": "tip", "title": q[1], "lead": "%s, on the Tip Line: \"%s\"" % [q[2], q[3]], "stops": stops, "place": "basement", "at": "pc", "hint": "Write it up on the forum. Decide what it WAS.", "open": true, "tip": true}


## Which ones he could be sent on: only to places he knows, and none twice until he's had them all.
static func pool(s: Story) -> Array:
	var k := Atlas.reach(s)
	var l := LIST.filter(func(q: Array) -> bool: return k.get(q[5][0], false) and k.get(q[6][0], false) and G.chapter >= int(FAR.get(q[0], 0)))
	var fresh := l.filter(func(q: Array) -> bool: return not G.looked.has("tip_" + q[0]))
	if fresh.is_empty():
		for q: Array in l: G.looked.erase("tip_" + q[0])
		return l
	return fresh


## The phone goes gold when he's closed as many as there are.
static func furnish(p: Place) -> void:
	if p.key == "basement" and closed() >= GOLD and not p.has_meta("goldphone"):
		p.set_meta("goldphone", true)
		var old: Node3D = p.things.redphone.node
		old.visible = false
		var n := Kit.prop("redphone", {"gold": 1})
		n.transform = old.transform
		p.add_child(n)


static func answer(s: Story, which := "") -> void:
	var g := s.g
	if not ready():
		g.bark("It's the Tip Line. It's never rung. It's waiting for me to be READY.")
		return
	if on():
		g.bark("One tip at a time. I've only got one pencil.")
		G.follow = "tip"
		return
	if not s.cases_open():
		g.bark("Not NOW. I'm in the middle of something ENORMOUS.")
		return
	var l := pool(s)
	var q: Array = find(which) if which != "" else l.pick_random()
	Sound.play("ring")
	g.lock()
	await g.wait(0.5)
	await s.say("Norb", Fresh.of(HELLOS))
	await s.say(q[2], q[3])
	await s.say("Norb", q[4])
	g.hush()
	g.loose()
	Sound.play("clue")
	G.looks["tip"] = q[0]
	G.looked["tip_" + q[0]] = 1
	G.cases["tip"] = 0
	G.follow = "tip"
	g.ui.toast("Tip Line: " + q[1], q[5][2], Color("ff8a7a"))
	G.save()


static func finish(s: Story) -> void:
	var g := s.g
	var l := CULPRITS.duplicate()
	l.shuffle()
	g.lock()
	var i := await g.ask(l.slice(0, 3).map(func(c: Array) -> String: return c[0]))
	await s.say("Norb", l[i][1])
	Sound.play("slam")
	g.stage.shake = 0.3
	await s.say("Norb", Fresh.of(DONE))
	var q := find(str(G.looks.get("tip", "")))
	if not q.is_empty() and BACK.has(q[0]):
		Sound.play("ring")
		await g.wait(0.6)
		await s.say(q[2], BACK[q[0]])
		await s.say("Norb", Fresh.of(HUNG_UP))
	g.hush()
	g.loose()
	var title: String = now().get("title", "")
	Purse.walked(g, now().get("stops", []))
	G.cases["tip"] = -1
	G.follow = ""
	G.cred += 2
	G.looked["tips"] = closed() + 1
	Sound.play("win")
	g.ui.toast("Tip closed: " + title, l[i][2], UI.AMBER)
	if closed() == 5:
		await s._new_hat("operator")
	elif closed() < 5:
		g.ui.toast("The Tip Line", "%d of 5. Then something nice happens. Probably." % closed(), Color("ff8a7a"))
	elif closed() == GOLD:
		g.ui.toast("The Tip Line", "%d tips. They've sent a gold phone. Nobody knows who \"they\" is." % closed(), UI.AMBER)
	furnish(g.place)
	G.save()
