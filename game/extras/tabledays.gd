class_name TableDays
extends RefCounted
## No two days in town are the same, because the town's got one folding table, and somebody different has it every day. It
## stands on the grass across from the Sheriff's. Lloyd, whose table it is, comes along with it. He doesn't trust anybody to fold it.
## The day goes with the list on Norb's pad (today.gd): a new page, a new day. Whatever day it is, people in the street mention it.
##
## Extras.box("tabledays"): "for" the page it was dealt for, "on" which day, "went" he's been to it, "had" [the last few],
## "seen" {day: how many times he's been}, "said" [who's mentioned it today], "frog" what he's put into the lemonade
##
## A day: name, how it's put on the pad, the sign, what's on the table (prop), hi, ask, out (one for each answer: [what's said,
## dollars, whether people like him for it]), twice (when he comes back the same day), folk (what they say in the street), mom (over supper).

const KEEPS := ["tabledays"]
const NAMES := {"Lloyd": "c8b890"}
const LOOKS := {"Lloyd": {"skin": "d8a888", "hair": "d8d4cc", "hair_style": "tufts", "beard": "tache", "top": "8a9a6a", "legs": "6a5a44", "belly": 0.35, "tall": 0.93, "glasses": "4a4a4a"}}
const MEDALS := {"td_table": ["Trusted With The Table", "There's a knack to the legs. I'm not at liberty to DISCUSS it.", "See what the folding table's for on fourteen different days."]}
const FACTS := ["A folding table's got four legs and one opinion. It's always about your thumb.", "The card table was invented so that people could sit down and lie to each other at the right height.",
	["@Lloyd", "A trestle's not a table, Lloyd. It's two horses and a rumor."], "Every town's got one good folding table. If yours hasn't, it's yours. You've GOT it.",
	"Lemonade's the only business where the boss is seven and nobody's called the state."]
const SPOT := Vector3(90.8, 0, 44.9)
const LAST := "bday" # this one's kept for when he's been to the others

const DAYS := {
	"yard": {"name": "THE YARD SALE", "pad": "It's the YARD SALE today.", "sign": "YARD SALE", "prop": "junk",
		"hi": [["Lloyd", "Everything's a dollar."], ["Norb", "How much is the table?"], ["Lloyd", "The table's not for sale. The table's never for sale. Step back a little."]],
		"ask": ["The box marked \"CABLES\"", "The lamp", "\"I'm only looking.\""],
		"out": [[[["Norb", "This one goes to something. They ALL go to something."], ["Lloyd", "To what?"], ["Norb", "That's what the box is for."]], -1, 1], [[["Norb", "Hold on. That's MY lamp."], ["Lloyd", "Your mother brought it down this morning."], ["Norb", "...I'll give you a dollar for it."], ["Lloyd", "She said you would. She's left you the dollar."]], 0, 0], [[["Lloyd", "Looking's fine. Most of it's been looked at since eight."], ["Norb", "And nobody's bought the waffle iron?"], ["Lloyd", "It's got a waffle in it."]], 0, 0]],
		"twice": "It's down to the waffle iron, and a man who's thinking about it.",
		"folk": {"Mrs. Hendershot": [["Mrs. Hendershot", "There's a yard sale. I've been past it four times, dear. I haven't bought anything."], ["Norb", "Then why go past it?"], ["Mrs. Hendershot", "To see whose it all was."]], "Kiran": [["Kiran", "Somebody's selling a VCR over there for a dollar, man."], ["Norb", "Does it work?"], ["Kiran", "I sold it to them. So, no."]], "Dot": [["Dot", "I bought back my own ashtray this morning, hon."]]},
		"mom": [["Norb", "There was a yard sale, Mother."], ["Mom", "I know, hon. I had to make some room."], ["Norb", "In where?"], ["Mom", "Eat your supper."]]},
	"hats": {"name": "HAT DAY", "pad": "It's HAT DAY. FINALLY.", "sign": "BEST HAT", "prop": "hats",
		"hi": [["Lloyd", "It's the hat competition. We're short a judge."], ["Norb", "I've been ready for this since I was eleven."], ["Lloyd", "You can't pick your own."], ["Norb", "..."]],
		"ask": ["The straw one, with the bird", "The colander", "My own"],
		"out": [[[["Norb", "It's got a brim you could land on. And something has."], ["Lloyd", "That's a real bird, son. It got on at the bank."]], 2, 1], [[["Norb", "It's got ventilation. It keeps the rays out, and it does pasta."], ["Lloyd", "That's Gus's. He only came to borrow it back."]], 2, 1], [[["Lloyd", "I just said."], ["Norb", "I recused myself. Then I thought about it, and I came back."], ["Lloyd", "...It is a good hat."]], 0, 1]],
		"twice": "The winner's been asked to take a lap. The bird's gone with it.",
		"folk": {"Sheriff Buckley": [["Sheriff Buckley", "Hat day, Norbert. I'm not entering. It'd be a conflict."], ["Norb", "Of what?"], ["Sheriff Buckley", "Mine's got a badge on it."]], "Ms. Quill": [["Ms. Quill", "Somebody has returned a book in a hat, Mr. Plunkett. For the occasion."]], "Wanda": [["Wanda", "You look nice, sugar. Is that the hat?"], ["Norb", "It's the hat."], ["Wanda", "It's a good day for it."]]},
		"mom": [["Norb", "They asked me to judge the hats."], ["Mom", "Oh, Norbert. Who won?"], ["Norb", "Hats did, Mother. HATS won."]]},
	"birds": {"name": "THE BIRD COUNT", "pad": "They're counting BIRDS today. They'll need me.", "sign": "BIRDS", "prop": "birds",
		"hi": [["Lloyd", "It's the bird count. I've got eleven so far."], ["Norb", "Eleven what?"], ["Lloyd", "Birds."]],
		"ask": ["\"There's one behind you.\"", "\"Did you count the one counting US?\"", "\"Those aren't all birds.\""],
		"out": [[[["Lloyd", "Twelve."], ["Norb", "It's gone behind you again."], ["Lloyd", "I'm not falling for that. ...Thirteen."]], 0, 1], [[["Norb", "On the wire. It's got its head on one side. It's doing us in pairs."], ["Lloyd", "How many has it got?"], ["Norb", "It keeps losing its place at my hat."]], 0, 1], [[["Lloyd", "I've got a column for that."], ["Norb", "You've got a column?"], ["Lloyd", "\"Other.\" It's mostly hats, on a windy day."]], 0, 0]],
		"twice": "He's at thirty one. Some of them have been around twice.",
		"folk": {"Regular Steve": [["Regular Steve", "I WAS COUNTED THIS MORNING. I WAS STANDING IN A TREE."], ["Norb", "What as?"], ["Regular Steve", "\"LARGE.\""]], "Gus": [["Gus", "They're counting birds."], ["Norb", "How many have YOU got?"], ["Gus", "Enough."]], "Mrs. Hendershot": [["Mrs. Hendershot", "They never ask me about the birds, Norbert. I've got them by name."]]},
		"mom": [["Norb", "I assisted with the bird count."], ["Mom", "Were there a lot?"], ["Norb", "There were EXACTLY enough. That's what worries me."]]},
	"bake": {"name": "THE BAKE SALE", "pad": "There's a BAKE SALE.", "sign": "BAKE SALE", "prop": "cakes",
		"hi": [["Lloyd", "It's for the roof."], ["Norb", "Which roof?"], ["Lloyd", "Whichever goes first."]],
		"ask": ["The one with the lattice ($2)", "The one nobody's touched ($1)", "\"Who made this one?\""],
		"out": [[[["Norb", "It's apple. With something behind the apple."], ["Lloyd", "That's more apple."], ["Norb", "...It goes all the way back."]], -2, 1], [[["Norb", "Why hasn't anybody touched it?"], ["Lloyd", "The Sheriff made it."], ["Norb", "It's holding together very well."], ["Lloyd", "It's held three people up already."]], -1, 1], [[["Lloyd", "I'm not allowed to say. There's a feud."], ["Norb", "About the recipe?"], ["Lloyd", "About the plate."]], 0, 0]],
		"twice": "There's crumbs, and a sign that says \"THANK YOU\". The roof's going to be fine.",
		"folk": {"Wanda": [["Wanda", "I'm not allowed in the bake sale, sugar."], ["Norb", "Why not?"], ["Wanda", "They said it's like a shark at a swim meet."]], "Sheriff Buckley": [["Sheriff Buckley", "I put a pie in this year. Did you see it?"], ["Norb", "I saw it from across the ROAD, Dale."], ["Sheriff Buckley", "I wanted it to be sturdy."]], "Kiran": [["Kiran", "I made brownies out of a box, man. I left them in the box. People like the box."]]},
		"mom": [["Norb", "I went to the bake sale."], ["Mom", "Did you see mine?"], ["Norb", "Which one was yours?"], ["Mom", "The empty plate, hon. It went at five past eight."]]},
	"photo": {"name": "THE TOWN PHOTO", "pad": "They're taking the TOWN PHOTO. I'll have to be careful.", "sign": "SMILE", "prop": "camera",
		"hi": [["Lloyd", "Everybody in, please. It goes up in city hall for a year."], ["Norb", "And who looks at it?"], ["Lloyd", "Whoever's in line for the bathroom."]],
		"ask": ["Stand at the back", "Stand in the MIDDLE", "\"I'll hold the camera.\""],
		"out": [[[["Lloyd", "I can only see a hat."], ["Norb", "PERFECT."], ["Lloyd", "...It's come out nice, actually. You look like you're coming up over the hill."]], 0, 1], [[["Norb", "If I'm in the middle, they can't crop me out."], ["Lloyd", "Big smile."], ["Norb", "This IS it."]], 0, 1], [[["Lloyd", "You sure? You won't be in it."], ["Norb", "Somebody's got to know who was STANDING there."], ["Lloyd", "I'll write you on the back. \"Taken by.\""]], 3, 1]],
		"twice": "It's drying. Somebody's got three hands in it. I'm not saying who.",
		"folk": {"Ms. Quill": [["Ms. Quill", "I blinked, Mr. Plunkett. I have blinked in every town photograph since 1994."], ["Norb", "That's a pattern."], ["Ms. Quill", "It's a flash."]], "Mrs. Hendershot": [["Mrs. Hendershot", "Did you see where they put me? Behind Gus. I'll be a pair of elbows."]], "Dot": [["Dot", "I had my hair done for it. Then I stood by the pumps, and it's undone."]]},
		"mom": [["Norb", "They took the town photo. I was careful."], ["Mom", "Did you smile?"], ["Norb", "I was careful about THAT, too."]]},
	"cuff": {"name": "HEALTH DAY", "pad": "It's HEALTH DAY. They've got a machine.", "sign": "HEALTH", "prop": "cuff",
		"hi": [["Lloyd", "Arm in there. It gives you a hug, and then it gives you a number."], ["Norb", "And who gets the number?"], ["Lloyd", "You do. I can't read it without my other glasses."]],
		"ask": ["Put my arm in", "\"I'll do yours.\"", "\"My heart's classified.\""],
		"out": [[[["Norb", "It's got hold of me. It's thinking. ...It's let go."], ["Lloyd", "What's it say?"], ["Norb", "\"NORMAL.\" ...I've never been called that before."]], 0, 1], [[["Lloyd", "Nobody's ever offered."], ["Norb", "One twenty over eighty."], ["Lloyd", "Is that good?"], ["Norb", "It's textbook. I'd hide it."]], 0, 1], [[["Lloyd", "Suit yourself. There's a sticker either way."], ["Norb", "...What's on the sticker?"], ["Lloyd", "It's a heart with sneakers on."]], 0, 0]],
		"twice": "I've had my hug. I'm not going to get greedy.",
		"folk": {"Wanda": [["Wanda", "It said I should sit down more, sugar."], ["Norb", "What did you say?"], ["Wanda", "I said, \"With who watching the grill?\""]], "Sheriff Buckley": [["Sheriff Buckley", "They took my pressure. The fella went and got another fella."]], "Kiran": [["Kiran", "It says I've got the heart of an eighteen year old, man."], ["Norb", "Does he know?"]]},
		"mom": [["Norb", "A machine told me I'm normal."], ["Mom", "Did you keep the receipt?"], ["Norb", "It's going on the board."]]},
	"books": {"name": "THE BOOK SWAP", "pad": "There's a BOOK SWAP. Leave one, take one.", "sign": "BOOKS", "prop": "books",
		"hi": [["Lloyd", "Leave one, take one."], ["Norb", "What if I leave one, and somebody learns something?"], ["Lloyd", "It's never come up."]],
		"ask": ["Leave \"Hedges Of The Midwest\"", "Leave my own PAMPHLET", "Only take one"],
		"out": [[[["Lloyd", "Is it any good?"], ["Norb", "It's got a twist. There's a chapter on FENCES."], ["Lloyd", "I'll have that myself."]], 0, 1], [[["Lloyd", "\"WHO MOVED THE POST OFFICE?\" Did somebody?"], ["Norb", "Page four."], ["Lloyd", "...Well, I'll be. That's a good foot and a half."]], 0, 1], [[["Lloyd", "That's not how it works."], ["Norb", "I'll bring it back."], ["Lloyd", "Then that's a library."]], 0, 0]],
		"twice": "Somebody's left the same book three times. Nobody's taking the hint.",
		"folk": {"Ms. Quill": [["Ms. Quill", "I hear there are books in the street, Mr. Plunkett. Unstamped."], ["Norb", "Do you want me to go undercover?"], ["Ms. Quill", "I've been. I took two. I left a bookmark."]], "Mrs. Hendershot": [["Mrs. Hendershot", "I left a romance out for somebody, and I'm watching to see who."]], "Gus": [["Gus", "Got a book."], ["Norb", "What's it about?"], ["Gus", "Holding the door open."]]},
		"mom": [["Norb", "There was a book swap in town."], ["Mom", "Did you get anything nice?"], ["Norb", "It's a history of string, Mother. It's got a second volume."]]},
	"quiet": {"name": "QUIET DAY", "pad": "It's QUIET DAY. Nobody's allowed to talk till five.", "sign": "SHHHHH", "prop": "bell",
		"hi": [["Lloyd", "[He's holding up a card.] \"HELLO, NORBERT.\""], ["Norb", "Hello, ll..."], ["Lloyd", "[He's got a second card.] \"SHH.\" [He had it ready.]"]],
		"ask": ["Write him a card", "Nod", "Say it ANYWAY"],
		"out": [[[["Norb", "[He writes for some time. He turns it around.] \"WELL, ACTUALLY\""], ["Lloyd", "[He looks for a card. He doesn't have one for that.]"], ["Norb", "[He's won a debate without opening his mouth.]"]], 0, 1], [[["Norb", "[He nods.]"], ["Lloyd", "[He nods.]"], ["Norb", "[It's the best talk he's had all week.]"]], 0, 1], [[["Norb", "Who DECIDED that nobody's..."], [null, "ding"], ["Lloyd", "[He rings the bell. He puts out a jar. It says \"$1\".]"], ["Norb", "[He pays. It was worth it.]"]], -1, 0]],
		"twice": "[There's a card on the table. \"BACK IN FIVE MINUTES. DON'T TELL ANYBODY. DON'T TELL ANYBODY ANYTHING.\"]",
		"folk": {"Mrs. Hendershot": [["Mrs. Hendershot", "[She's got a card.] \"I'VE GOT SO MUCH TO TELL YOU.\" [She turns it over.] \"SO MUCH.\""]], "Ms. Quill": [["Ms. Quill", "[She looks up. She listens. There's nothing to shush. She's never looked so happy.]"]], "Sheriff Buckley": [["Sheriff Buckley", "[He's whispering.] Arrested a fella for humming, Norbert. Let him go. It was a good one."]]},
		"mom": [["Norb", "Nobody talked in town today, Mother. Not a word."], ["Mom", "Wasn't it lovely?"], ["Norb", "I could hear my own hat."]]},
	"lemon": {"name": "THE LEMONADE STAND", "pad": "Somebody's opened a LEMONADE STAND.", "sign": "LEMONAID", "prop": "lemon",
		"hi": [["Lloyd", "I've rented it to a kid. He's gone to get more cups."], ["Norb", "You rented it? What did he give you?"], ["Lloyd", "I'm holding a frog."]],
		"ask": ["Buy a cup", "Put $2 in the business", "\"There's an E in lemonade.\""],
		"out": [[[["Norb", "That's lemon, and that's water. There's no \"ade\" in it at all."], ["Lloyd", "He's working on the ade."]], -1, 1], [[["Norb", "I'm an INVESTOR."], ["Lloyd", "I'll tell him. He'll put you on the sign."]], -2, 1], [[["Lloyd", "I told him that. He said it's \"aid\", like for emergencies."], ["Norb", "..."], ["Norb", "I'd like to RETRACT that."]], 0, 0]],
		"twice": "He's come back with one cup. He's going to make people take turns.",
		"folk": {"Some Kid": [["Some Kid", "I've got a business, mister. I've got a table, and a pitcher, and I've got debts."], ["Norb", "To who?"], ["Some Kid", "My frog's in there with him."]], "Dot": [["Dot", "He's undercutting me, hon. A quarter. I respect it."]], "Mrs. Hendershot": [["Mrs. Hendershot", "Eleven customers since noon. I've had four of them."]]},
		"mom": [["Norb", "There's a kid with a lemonade stand."], ["Mom", "You had one of those."], ["Norb", "Mine sold information."], ["Mom", "I bought all of it, hon."]]},
	"pets": {"name": "THE PET SHOW", "pad": "It's the PET SHOW. I'm not bringing the Commander. He'd win.", "sign": "PET SHOW", "prop": "pets",
		"hi": [["Lloyd", "Three entries. A goose, a rock and a sandwich."], ["Norb", "Whose is the sandwich?"], ["Lloyd", "The rock's owner put it down for a second. It's in now."]],
		"ask": ["The goose", "The rock", "The sandwich"],
		"out": [[[["Lloyd", "The goose won last year."], ["Norb", "It's got a way of LOOKING at you, Lloyd."], ["Lloyd", "That's how it won last year."]], 2, 1], [[["Norb", "It sat. It stayed. It didn't blink once."], ["Lloyd", "He's called Doug."], ["Norb", "Of course he is. LOOK at him."]], 2, 1], [[["Norb", "It's well groomed. It's got a good crust. It's been very brave."], ["Lloyd", "The goose is looking at it."], ["Norb", "GIVE IT THE RIBBON. QUICKLY."]], 2, 0]],
		"twice": "The rock's sulking. You can tell.",
		"folk": {"Regular Steve": [["Regular Steve", "I WISHED TO ENTER MY LAMP. THEY ASKED IF IT WAS ALIVE."], ["Norb", "What did you say?"], ["Regular Steve", "I SAID, \"ARE YOU?\" THE LAMP IS ON A WAITING LIST."]], "Gus": [["Gus", "I've got forty seven of them. Can't enter them all."], ["Norb", "Enter the BEST one."], ["Gus", "Then I'd have forty six that knew."]], "Sheriff Buckley": [["Sheriff Buckley", "That goose is a repeat offender, Norbert. And now it's got a rosette."]]},
		"mom": [["Norb", "I judged the pet show."], ["Mom", "Did you tell them about the Commander?"], ["Norb", "I said he was available for comment."]]},
	"ask": {"name": "THE SURVEY", "pad": "There's a survey. They want to know what I think. At last.", "sign": "SURVEY", "prop": "forms",
		"hi": [["Lloyd", "It's one question. \"Are you satisfied with the town?\" Yes or no."], ["Norb", "I've brought my own paper."], ["Lloyd", "There's a box. You check it."]],
		"ask": ["Check YES", "Check NO", "Staple on an APPENDIX"],
		"out": [[[["Norb", "I checked \"yes\". I'd like it to know I was WATCHING it while I did."], ["Lloyd", "You're the first. Everybody's been waiting to see what you'd put."]], 0, 1], [[["Lloyd", "What would you change?"], ["Norb", "Nothing. I just want them to keep trying."], ["Lloyd", "I'll put a smiley face by it."]], 0, 1], [[["Lloyd", "This is eleven pages."], ["Norb", "It's a SUMMARY."], ["Lloyd", "...There's a drawing of my table in here. That's very good. You got the hinge."]], 0, 1]],
		"twice": "The results are in. Ninety eight percent. Two percent want to know who's asking.",
		"folk": {"Mrs. Hendershot": [["Mrs. Hendershot", "I wrote \"no\", and then I wrote \"but don't change anything\"."]], "Wanda": [["Wanda", "It asked was I satisfied. I said, \"Hon, that's my line.\""]], "Ms. Quill": [["Ms. Quill", "There was a comma missing from the question. I've left it a new one."]]},
		"mom": [["Norb", "The town asked me what I think."], ["Mom", "Oh, those poor people."], ["Norb", "I was BRIEF, Mother."]]},
	"drill": {"name": "THE DRILL", "pad": "It's the emergency drill. For ONCE they're taking it seriously.", "sign": "FLOOD", "prop": "drill",
		"hi": [["Lloyd", "Pretend it's a flood. What do you do?"], ["Norb", "Where's the water coming from?"], ["Lloyd", "It's pretend."], ["Norb", "That's what they'll say."]],
		"ask": ["Go UP", "Go DOWN, to the basement", "\"I'd save the table.\""],
		"out": [[[["Norb", "I'm on the curb. I'm as high as I can go."], ["Lloyd", "That's a pass. That's a good four inches."]], 2, 1], [[["Lloyd", "In a flood."], ["Norb", "It's got a door."], ["Lloyd", "You've drowned, son. Take a leaflet."]], 0, 0], [[["Lloyd", "..."], ["Lloyd", "You'd do that?"], ["Norb", "It FLOATS, Lloyd. We'd both be on it."], ["Lloyd", "Nobody's ever said that. Seventeen years of drills."]], 2, 1]],
		"twice": "The flood's over. Everybody was very BRAVE about it.",
		"folk": {"Sheriff Buckley": [["Sheriff Buckley", "It's only a drill, Norbert."], ["Norb", "And how would we know?"], ["Sheriff Buckley", "...My shoes are dry."]], "Dot": [["Dot", "I got under the counter, like it says. There was a very nice man already there."]], "Kiran": [["Kiran", "I saved the batteries, man. In the drill. I carried them all out, and then I carried them all back."]]},
		"mom": [["Norb", "There was a flood drill."], ["Mom", "I did mine, hon. I stood on the third stair and I thought about it."]]},
	"none": {"name": "NOBODY'S DAY", "pad": "Nobody's got the TABLE today. It's just standing there.", "sign": "", "prop": "",
		"hi": [["Norb", "What's it for today?"], ["Lloyd", "Nothing. Nobody booked it."], ["Norb", "So why did you bring it out?"], ["Lloyd", "Well. In case."]],
		"ask": ["Stand here with him for a bit", "\"I could use a table.\"", "\"I'll let you get on.\""],
		"out": [[[["Norb", "..."], ["Lloyd", "..."], ["Lloyd", "That's a nice cloud."], ["Norb", "...Yes. I'm not even going to LOOK into it."]], 0, 1], [[["Lloyd", "What for?"], ["Norb", "I'd put my elbows on it. I'd point at things on a map."], ["Lloyd", "I'll put you down for a Thursday."]], 0, 1], [[["Lloyd", "Right you are."], ["Norb", "...That IS a good table, Lloyd."], ["Lloyd", "It's the hinge."]], 0, 0]],
		"twice": "There's a leaf on it. He's let it stay.",
		"folk": {"Wanda": [["Wanda", "Nobody took the table today. I sent him over a coffee."]], "Mrs. Hendershot": [["Mrs. Hendershot", "He's just standing there with it, Norbert. I've written \"table\", and I've looked at it for some time."]], "Mom": [["Mom", "Is Lloyd out there by himself, hon? Go and say hello. You're good at standing next to people."]]},
		"mom": [["Norb", "Nobody wanted the table today."], ["Mom", "That's a shame. What did you do?"], ["Norb", "I stood next to it."], ["Mom", "Well, there you are, then."]]},
	"bday": {"name": "SOMEBODY'S BIRTHDAY", "pad": "There's a BIRTHDAY at the table today. Nobody's saying whose.", "sign": "31 TODAY", "prop": "party",
		"hi": [["Norb", "Whose birthday is it?"], ["Lloyd", "The table's."], ["Norb", "..."], ["Lloyd", "Twenty two years. My wife found it by the road. She said, \"Somebody'll want that.\""], ["Lloyd", "She was usually right about that sort of thing."]],
		"ask": ["Sing", "Shake it by the LEG", "Take my hat off"],
		"out": [[[["Norb", "Happy birthday to... what's its name?"], ["Lloyd", "She called it Eileen. On account of the leg."], ["Norb", "...Happy birthday, dear Eileen."]], 0, 1], [[["Norb", "Congratulations. You've never let anybody down."], ["Lloyd", "Once. In '96. It was the potato salad's fault."]], 0, 1], [[["Lloyd", "You don't take that off for anybody."], ["Norb", "I know who I take it off FOR, Lloyd."]], 0, 1]],
		"twice": "It's had a good day. I gave it a pat.",
		"folk": {"Wanda": [["Wanda", "I did a cake for a table this morning, sugar. I've done stranger. Not many."]], "Sheriff Buckley": [["Sheriff Buckley", "Twenty two years, and it's never been in any trouble. I wish I could say that about the chairs."]], "Mrs. Hendershot": [["Mrs. Hendershot", "I knew his wife, Norbert. She'd wave with the whole arm."]]},
		"mom": [["Norb", "It was the table's birthday."], ["Mom", "Is it that time again? I sent a card."], ["Norb", "You knew?"], ["Mom", "It had a doily on it, hon. At our wedding."]]}}
const FOLDED := [["Lloyd", "It's five o'clock, near enough. ...Do you want to do the legs?"], ["Norb", "ME?"], ["Lloyd", "There's a catch on the left. You have to talk to it."], ["Norb", "...Hello, Eileen. It's all right. We're going home."], [null, "clunk"], ["Lloyd", "Fourteen different days, you've been. Nobody else has been to all of them. I only go because I've got the table."]]
const HANDS_OFF := ["Watch the hinge.", "It goes back at five. It goes back wiped.", "You can lean. Don't LEAN lean.", "Four legs. I've checked them. I check them mornings.", "I had an offer from Upper Pudding. I said, \"Get your own.\""]


static func box() -> Dictionary: return Extras.box("tabledays")
static func sub(k: String) -> Dictionary: return box().get_or_add(k, {})
static func num(k: String) -> int: return int(box().get(k, 0))
static func on() -> String:
	var id := str(box().get("on", ""))
	return id if DAYS.has(id) and Today.ready() and num("for") == Today.num("day") else ""
static func been() -> int: return sub("seen").size()
static func medal(_id: String) -> bool: return num("folded") == 1
static func left() -> Array: return [["Days at the folding table", been(), DAYS.size(), "It's a different day every time he turns the page on his pad.", "The town's got one folding table. It's across from the Sheriff's."]] if Today.ready() else []


## A new page on the pad (today.gd): somebody else has got the table.
static func deal() -> void:
	var had: Array = box().get_or_add("had", [])
	var l := DAYS.keys().filter(func(k: String) -> bool: return k != LAST and not sub("seen").has(k)) # ones he's never been to come first
	if l.is_empty(): l = DAYS.keys() if sub("seen").has(LAST) else [LAST]
	var fresh := l.filter(func(k: String) -> bool: return k not in had.slice(-6))
	if not fresh.is_empty(): l = fresh
	var id: String = l[Astir.dice("table", Today.num("day")).randi() % l.size()]
	had.append(id)
	while had.size() > 6: had.pop_front()
	box().merge({"on": id, "for": Today.num("day"), "went": 0, "said": []}, true)
	if Game.me and Game.me.place and Game.me.place.key == "pudding" and not Game.me.place.seen(SPOT): _set_out(Game.me.place)


static func _set_out(p: Place) -> void:
	p.remove("fd_table")
	if on() == "":
		p.drop("Lloyd")
		return
	p.put("fd_table", SPOT.x, SPOT.z, 0, {"day": on()}, {"id": "fd_table", "name": "The Folding Table", "reach": 1.9, "free": true})
	if not p.folk.has("Lloyd"): p.person("Lloyd", SPOT.x - 1.25, SPOT.z + 0.15, 40)


static func people(p: Place) -> void:
	if p.key != "pudding" or Game.me == null or Game.me.story.now.get("no_cases", false): return
	_set_out(p)


static func open_() -> bool: return on() != "" and Game.me.story.cases_open()
static func wants(id: String) -> bool: return id == "fd_table" and open_() and num("went") == 0
static func verb(id: String) -> String: return "" if id != "fd_table" or on() == "" else ("Look at the table" if on() == "none" else "See about " + (DAYS[on()].name as String).to_lower())


static func use(s: Story, id: String) -> bool:
	if id not in ["fd_table", "@Lloyd"]: return false
	var g := s.g
	if on() == "" or not s.cases_open():
		g.bark("It's a table. I've got something on.")
		return true
	var d: Dictionary = DAYS[on()]
	if num("went") == 1:
		if id == "fd_table": g.bark(d.twice)
		elif on() == "quiet": await Workshop.say(s, [["Lloyd", "[He's got a card for this.] \"MIND THE HINGE.\""]])
		else: await Workshop.say(s, [["Lloyd", HANDS_OFF[_turn("hands", HANDS_OFF.size())]]])
		return true
	var times := int(sub("seen").get(on(), 0))
	await Workshop.say(s, d.hi if times == 0 else [["Lloyd", "%s. Again." % (d.name as String).capitalize() if on() != "quiet" else "[It's the same card. It's been laminated.]"], ["Norb", "I've been THINKING about my answer."]])
	if on() == "lemon" and num("frog") > 0:
		await Workshop.say(s, [["Lloyd", "He left this for you. \"FOR THE INVESTER.\" It's three dollars, and a cup."], ["Norb", "That's fifty percent. That's better than the bank."]])
		Purse.earn(g, 3, "It's sticky. It's all quarters.")
		box()["frog"] = 0
	var i := clampi(await Workshop.choose(s, d.ask), 0, 2)
	var o: Array = d.out[i]
	if o[1] < 0 and not Purse.spend(-int(o[1])):
		g.bark("I'm short. By all of it. I'll come back.")
		return true
	if on() == "lemon" and i == 1: box()["frog"] = 1
	await Workshop.say(s, o[0])
	box()["went"] = 1
	sub("seen")[on()] = times + 1
	if int(o[1]) > 0: Purse.earn(g, int(o[1]), "For helping out at %s." % _soft(d.name))
	if int(o[2]) > 0 and times == 0: # somebody saw, and it gets round
		var l: Array = (d.folk as Dictionary).keys()
		Astir.nudge(l[_turn("nudge", l.size())], 1)
	if been() >= DAYS.size() and num("folded") == 0:
		await Workshop.say(s, FOLDED)
		box()["folded"] = 1
		G.points += 1
		Medals.give(g)
	Today.look(g)
	G.save()
	return true


static func _soft(n: String) -> String: return n.to_lower().replace("somebody's birthday", "the table's birthday")
static func _turn(k: String, n: int) -> int:
	box()["t_" + k] = num("t_" + k) + 1
	return (num("t_" + k) - 1) % n


## Everybody's got something to say about it, once.
static func hello(s: Story, who: String) -> bool:
	if who == "Lloyd": # when there's nothing on, he's still got the table
		await s.g.talk([["Lloyd", HANDS_OFF[_turn("hands", HANDS_OFF.size())]]])
		return true
	if not open_() or who == "Norb" or Extras.wants("@" + who): return false
	var said: Array = box().get_or_add("said", [])
	if who in said or not DAYS[on()].folk.has(who): return false
	said.append(who)
	await s.g.talk(DAYS[on()].folk[who])
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "fd_table": return false
	var day: String = o.get("day", "none")
	m.box(Vector3(0, 0.74, 0), Vector3(1.7, 0.05, 0.7), Color("e6e2d6"))
	for x: float in [-0.68, 0.68]:
		for z: float in [-0.27, 0.27]: m.bar(Vector3(x, 0, z), Vector3(x * 0.9, 0.72, z), 0.018, Color("8a8e94"))
		m.bar(Vector3(x * 0.96, 0.25, -0.27), Vector3(x * 0.96, 0.25, 0.27), 0.014, Color("8a8e94"))
	var sign_: String = DAYS[day].sign if DAYS.has(day) else ""
	var hue: Color = Color({"yard": "a8482a", "hats": "5a4a8a", "birds": "3a7a9a", "bake": "b84a6a", "photo": "3a3a44", "cuff": "b83a3a", "books": "4a6a3a", "quiet": "5a5a66", "lemon": "946a0a", "pets": "8a5a2a", "ask": "2a5a8a", "drill": "2a6a9a", "bday": "a83a8a"}.get(day, "8a8a8a"))
	if sign_ != "": # a bedsheet, on two broom handles
		for x: float in [-0.95, 0.95]: m.cyl(Vector3(x, 0, -0.42), 0.03, 0.025, 2.35, Color("a8824a"))
		m.box(Vector3(0, 2.02, -0.42), Vector3(1.9, 0.56, 0.02), Color("fffaf0")).box(Vector3(0, 1.755, -0.405), Vector3(1.9, 0.05, 0.004), hue).box(Vector3(0, 2.285, -0.405), Vector3(1.9, 0.05, 0.004), hue)
		m.say(Vector3(0, 2.03, -0.4), Vector3.ZERO, sign_, minf(3.1 / sign_.length(), 0.42), hue)
	var y := 0.765
	match DAYS[day].prop if DAYS.has(day) else "":
		"junk":
			m.box(Vector3(-0.55, y + 0.13, 0), Vector3(0.36, 0.26, 0.3), Color("b08a5a"), 15).cyl(Vector3(0.05, y, -0.05), 0.08, 0.05, 0.2, Color("6a8a9a")).cyl(Vector3(0.05, y + 0.2, -0.05), 0.15, 0.09, 0.17, Color("e8d8a8"), 0, 0.5)
			m.box(Vector3(0.52, y + 0.05, 0.05), Vector3(0.26, 0.1, 0.24), Color("3a3a40")).box(Vector3(0.52, y + 0.105, 0.05), Vector3(0.2, 0.02, 0.18), Color("d8a04a")).ball(Vector3(0.3, y + 0.07, 0.18), Vector3(0.07, 0.07, 0.07), Color("c83a3a"))
		"hats":
			for q: Array in [[-0.55, "e0c878"], [0.0, "a8b0b8"], [0.55, "5a3a3a"]]:
				m.cyl(Vector3(q[0], y, 0), 0.05, 0.05, 0.12, Color("8a6a4a"))
				if q[0] == 0.0: m.ball(Vector3(0, y + 0.18, 0), Vector3(0.16, 0.12, 0.16), Color(q[1])).box(Vector3(0, y + 0.14, 0), Vector3(0.44, 0.02, 0.05), Color(q[1]))
				else: m.cyl(Vector3(q[0], y + 0.12, 0), 0.23, 0.23, 0.02, Color(q[1])).cyl(Vector3(q[0], y + 0.14, 0), 0.14, 0.12, 0.12, Color(q[1]).darkened(0.1))
			m.ball(Vector3(-0.45, y + 0.31, 0), Vector3(0.05, 0.05, 0.07), Color("4a7ab8")).ball(Vector3(-0.45, y + 0.37, 0.04), Vector3(0.035, 0.035, 0.035), Color("4a7ab8"))
		"birds":
			m.box(Vector3(-0.4, y + 0.02, 0.05), Vector3(0.28, 0.02, 0.36), Color("c8a060")).box(Vector3(-0.4, y + 0.035, 0.05), Vector3(0.24, 0.01, 0.3), Color("fffaf0"))
			for x: float in [0.18, 0.31]: m.at(Vector3(x, y + 0.08, 0), Vector3(90, 0, 0)).cyl(Vector3(0, -0.12, 0), 0.06, 0.045, 0.22, Color("2a2a30")).at()
			m.ball(Vector3(0.66, y + 0.09, -0.1), Vector3(0.08, 0.08, 0.12), Color("8a8a96")).ball(Vector3(0.66, y + 0.18, -0.02), Vector3(0.05, 0.05, 0.05), Color("5a6a8a"))
		"cakes":
			for q: Array in [[-0.55, "c87a3a"], [-0.1, "e8c8d0"], [0.35, "8a5a34"], [0.68, "e8d08a"]]: m.cyl(Vector3(q[0], y, 0), 0.17, 0.18, 0.015, Color("f4f0ea")).cyl(Vector3(q[0], y + 0.015, 0), 0.14, 0.12, 0.09, Color(q[1])).ball(Vector3(q[0], y + 0.11, 0), Vector3(0.025, 0.025, 0.025), Color("c83a3a"))
		"camera":
			for a in 3: m.bar(Vector3(sin(a * TAU / 3) * 0.2 + 0.4, y, cos(a * TAU / 3) * 0.2), Vector3(0.4, y + 0.35, 0), 0.014, Color("6a5038"))
			m.box(Vector3(0.4, y + 0.44, 0), Vector3(0.22, 0.18, 0.2), Color("3a2a22")).cyl(Vector3(-0.35, y, 0), 0.1, 0.1, 0.03, Color("2a2a30"))
			m.at(Vector3(0.4, y + 0.44, 0.1), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.06, 0.07, 0.1, Color("1a1a20")).at()
		"cuff":
			m.box(Vector3(0.1, y + 0.13, -0.05), Vector3(0.5, 0.26, 0.3), Color("dfe4e6")).box(Vector3(0.1, y + 0.18, 0.105), Vector3(0.24, 0.09, 0.01), Color("7ae08a"), 0, 0.9)
			m.at(Vector3(-0.4, y + 0.09, 0), Vector3(90, 0, 0)).cyl(Vector3(0, -0.14, 0), 0.09, 0.09, 0.28, Color("3a5a9a")).at()
		"books", "forms":
			for i in 9:
				var c := Color(["8a3a3a", "3a5a8a", "4a7a4a", "c8a04a", "6a4a7a"][i % 5]) if day == "books" else Color("fffaf0")
				m.at(Vector3(-0.55 + (i % 3) * 0.52, y + 0.025 + (i / 3) * 0.045, 0), Vector3(0, i * 23 % 40 - 20, 0)).box(Vector3.ZERO, Vector3(0.3, 0.042, 0.22), c).at()
			if day != "books": m.bar(Vector3(0.7, y + 0.02, 0.2), Vector3(0.74, y + 0.02, 0.0), 0.012, Color("2a4a9a"))
		"bell":
			m.cyl(Vector3(0, y, 0), 0.14, 0.14, 0.03, Color("3a3a40")).ball(Vector3(0, y + 0.05, 0), Vector3(0.12, 0.1, 0.12), Color("e0b840")).ball(Vector3(0, y + 0.16, 0), Vector3(0.025, 0.025, 0.025), Color("e8e4d8"))
			m.box(Vector3(-0.5, y + 0.03, 0), Vector3(0.3, 0.05, 0.22), Color("fffaf0")).cyl(Vector3(0.5, y, 0), 0.08, 0.08, 0.18, Color("a8c8d0"))
		"lemon":
			m.cyl(Vector3(0, y, 0), 0.13, 0.15, 0.32, Color("f4e07a"), 0, 0.2).cyl(Vector3(0.5, y, 0), 0.05, 0.065, 0.13, Color("d84a4a"))
			for q: Vector2 in [Vector2(-0.45, 0.1), Vector2(-0.58, -0.04), Vector2(-0.35, -0.08)]: m.ball(Vector3(q.x, y + 0.06, q.y), Vector3(0.075, 0.06, 0.06), Color("f0d030"))
		"pets":
			m.ball(Vector3(-0.5, y + 0.16, 0), Vector3(0.14, 0.13, 0.2), Color("f0eee6")).bar(Vector3(-0.5, y + 0.2, 0.14), Vector3(-0.5, y + 0.46, 0.18), 0.04, Color("f0eee6")).ball(Vector3(-0.5, y + 0.48, 0.2), Vector3(0.055, 0.05, 0.07), Color("f0eee6")).ball(Vector3(-0.5, y + 0.47, 0.29), Vector3(0.025, 0.018, 0.05), Color("e88a2a"))
			m.ball(Vector3(0.08, y + 0.09, 0), Vector3(0.17, 0.11, 0.13), Color("8a8a88")).box(Vector3(0.6, y + 0.03, 0), Vector3(0.24, 0.03, 0.2), Color("e0b878")).box(Vector3(0.6, y + 0.055, 0), Vector3(0.25, 0.02, 0.21), Color("7ab04a")).box(Vector3(0.6, y + 0.085, 0), Vector3(0.24, 0.035, 0.2), Color("e0b878"))
			for q: Array in [[-0.5, "3a6ab8"], [0.08, "c83a3a"], [0.6, "3a8a4a"]]: m.box(Vector3(q[0], y + 0.05, 0.3), Vector3(0.1, 0.1, 0.01), Color(q[1]))
		"drill":
			m.cyl(Vector3(-0.45, y, 0), 0.09, 0.09, 0.3, Color("c83030")).cyl(Vector3(-0.45, y + 0.3, 0), 0.03, 0.03, 0.08, Color("2a2a30"))
			m.ball(Vector3(0.2, y + 0.04, 0), Vector3(0.24, 0.045, 0.24), Color("f08a2a")).ball(Vector3(0.2, y + 0.06, 0), Vector3(0.13, 0.05, 0.13), Color("e6e2d6"))
			m.box(Vector3(0.66, y + 0.02, 0), Vector3(0.2, 0.04, 0.28), Color("7ab0d8"))
		"party":
			m.cyl(Vector3(0, y, 0), 0.22, 0.22, 0.12, Color("f4e4ea")).cyl(Vector3(0, y + 0.12, 0), 0.15, 0.15, 0.1, Color("e88ab0"))
			for i in 5: m.cyl(Vector3(sin(i * TAU / 5) * 0.09, y + 0.22, cos(i * TAU / 5) * 0.09), 0.01, 0.01, 0.08, Color("fff0a0")).ball(Vector3(sin(i * TAU / 5) * 0.09, y + 0.32, cos(i * TAU / 5) * 0.09), Vector3(0.014, 0.024, 0.014), Color("ffc040"), 0, 1.6)
			for q: Array in [[-0.8, "d83a5a"], [-0.7, "3a8ad8"], [0.8, "e8c02a"]]: m.bar(Vector3(q[0], y, -0.3), Vector3(q[0] * 1.05, 1.6, -0.3), 0.005, Color("e8e4d8")).ball(Vector3(q[0] * 1.05, 1.75, -0.3), Vector3(0.15, 0.18, 0.15), Color(q[1]))
	return true


# ================================================================ the test

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED table: " + w)
	var s := g.story
	Purse.earn(g, 40)
	await g.go("pudding", "square", 45.0, true)
	g.ui.fade(0.0, 0.0)
	box().erase("seen")
	Today.box().erase("list")
	Today.deal()
	for n in DAYS.size() + 2:
		if on() == "": bad.call("there's no day %d" % n)
		if n == DAYS.size() - 1 and on() != LAST: bad.call("%s came before the birthday" % on())
		var d: Dictionary = DAYS[on()]
		if d.ask.size() != 3 or d.out.size() != 3 or d.hi.is_empty() or d.mom.is_empty(): bad.call("something's missing from " + on())
		for w: String in d.folk: if not Folk.WHO.has(w): bad.call("who's " + w)
		for w: Array in d.out: if w.size() != 3: bad.call("an answer's not right in " + on())
		people(g.place)
		if not g.place.things.has("fd_table") or not g.place.folk.has("Lloyd"): bad.call("nobody's brought the table")
		if not wants("fd_table"): bad.call("it doesn't say it's there")
		for w: String in d.folk:
			if Extras.wants("@" + w): # they've got something more important to say first
				if await hello(s, w): bad.call("%s talked over something" % w)
			elif not await hello(s, w) or await hello(s, w): bad.call("%s should say it once" % w)
		await s.use("fd_table")
		if num("went") != 1: bad.call("he didn't get to " + on())
		await s.use("fd_table")
		await s.use("@Lloyd")
		Today.box().erase("list")
		Today.deal()
	if num("folded") != 1: bad.call("he never got to fold it")
	print("TABLE days: ", been(), ", purse ", Purse.cash())
