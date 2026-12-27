class_name Goings
extends RefCounted
## Goings on. Something turns up in town, and nobody knows what it's for: a hole, a door, a line of people. Then it goes on
## for a few days, by itself, and what comes of it is up to what he did. One at a time, and what's left of it stays.
## Which comes first, and what the truth of it is, are this town's own (Astir.seed_()). SPOILERS: docs/spoilers/goings-SPOILERS.md
##
## Each has three parts. He's asked something in the first and the second. In between there are two things to be found, and if he's
## found them both he can say what's really going on. That's the ending nobody gets by guessing.
##
## Extras.box("goings"): "now" (which one), "part" 0 to 2, "due" when the next part starts, "a" what he said first, "e" how it ends,
## "found" [0, 1], "seen" he's been told about this part, "said" [what people have told him], "ends" {id: ending}, "all" [id + ending]

const NEWS := {"goings": {"when": ["card", 4], "in": "pudding", "say": ["Something's always going on", "Things turn up, and stay a while. What becomes of them depends on me."], "c": "c8b0ff"}}
const MEDALS := {"go_all": ["Man About Town", "Twelve things went on. I was in the WAY of all of them.", "See how all twelve goings on in town turn out."], "go_truth": ["There's Always A Reason", "It's never the reason you'd like.", "Get to the truth of five goings on."]}
const REST := 240.0 # seconds between one thing and the next
const LATER := 170.0 # and between one part and the next
const LONG := 1500.0 # it gets on without him after this
## Where the two things to be found are: x, z.
const SPOTS := { # where a clue can have been left: [across, down, how he'd put it]
	"home": [11.7, 36.5, "by our own mailbox"], "ida": [32.0, 36.5, "by Mrs. Hendershot's mailbox"], "steve": [48.0, 36.5, "by Regular Steve's mailbox"],
	"library": [66.2, 36.4, "outside the library"], "libbench": [64.8, 36.7, "by the bench outside the library"], "egg": [55.8, 34.8, "right next to the egg"],
	"sheriff": [77.6, 36.5, "outside the Sheriff's"], "post": [91.4, 36.3, "by the newspaper box, near the square"], "square": [94.5, 29.4, "by a bench in the square"],
	"barn": [110.4, 36.5, "outside Circuit Barn"], "fizz": [102.0, 36.4, "by the Fizz machine at Circuit Barn"], "farm": [4.2, 37.0, "by the sign for the farm road"],
	"crosswalk": [52.0, 36.8, "by the crosswalk on Maple Street"], "swings": [15.4, 46.4, "by the swings in the park"], "bench": [31.6, 47.4, "by the bench near the duck pond"],
	"pond": [31.6, 44.6, "by the duck pond sign"], "behind": [57.4, 42.4, "right next to the sign"], "front": [93.7, 44.6, "right at the front of the line"], "back": [86.4, 44.6, "at the very back of the line"],
	"diner": [17.6, 64.4, "outside the Greasy Comet"], "gulp": [35.4, 62.4, "outside the Gulp 'n' Go"], "pumps": [46.8, 59.6, "by the gas pumps"],
	"lanes": [70.4, 64.4, "outside Pudding Lanes"], "tower": [90.0, 62.7, "by the water tower fence"], "bingo": [105.2, 62.4, "outside the bingo hall"]}

const FACTS := ["A hole's the only thing that gets bigger the more you take AWAY from it. Except a pizza box.", "Every door's got two sides. Somebody's always on the wrong one.", "The British are the best in the world at standing in lines. They had an empire. It was mostly waiting.",
	"The deepest hole anybody ever dug is seven and a half miles. It's nine inches across. They dug the whole way to nothing, and put a LID on it.", "A sign's only a wall that's got opinions.",
	"An ostrich egg's the biggest cell there is. It's ONE cell. I've had apartments described to me as smaller.", "Statues used to be painted. All of them. Bright colors. History was a MINIATURE GOLF COURSE.",
	["pudding", "Sorry's the hardest word. No, it isn't. It's \"Worcestershire\"."], ["pudding", "There used to be two million pay phones in America. Where did they go? Who's CALLING them?"], "A clock that's stopped is right twice a day. A clock that's slow is never right. There's a lesson in that. It's: STOP.", "The average couch has got a dollar fifty six down it. That's why they're so expensive. It's in there already.", "Parrots don't know what they're saying. Neither does anybody on the radio.",
	["night", "If something turns up overnight, somebody was up."]]

const ALL := {
	"hole": {"name": "The Hole", "where": "on the grass, across from the library", "near": [["steve", "library"], ["swings", "crosswalk"]], "at": [73.0, 45.0], "prop": "go_hole", "look": ["Look down it", "Look down it", "Look at it"],
		"new": ["There's a hole", "On the grass, across from the library. It wasn't there yesterday."],
		"one": [["Norb", "That's a hole. It's the right SHAPE for a hole."], ["Norb", "There's no dirt. Where's the dirt? You can't have a hole without a heap. That's conservation."]],
		"ask": ["Shout down it.", "Put a cone on it."],
		"did": [[["Norb", "Hello?"], ["Norb", "...It said \"hello\". It said it BETTER than me."]], [["Norb", "There. It's got a hat on. Nobody falls down something with a HAT on."]]],
		"gossip": [["Mrs. Hendershot", "It's four feet across, Norbert. It was three and a half at breakfast. I don't like a hole with ambition."], ["Kiran", "I dropped a quarter in. I didn't hear it land. I've been listening since nine, man."]],
		"two": [[["Norb", "People have been shouting down it all day. There's a line. Somebody's told it their troubles."], ["Norb", "It says them back to you, a bit slower. That's a hundred dollars an HOUR, in the city."]], [["Norb", "The cone's gone. It's got the cone. It's down there, being seen by nobody."], ["Norb", "There are four more cones around it. They don't match. The whole street's been bringing it cones."]]],
		"clues": [[["A bucket of dirt", "It's a bucket of dirt. It's got a label. \"HOLE (REST OF)\". It's in very REGULAR handwriting."], ["A library slip", "\"BASEMENTS, AND HOW TO HAVE ONE.\" It's checked out to a Mr. R. Steve."]],
			[["A very small shovel", "It's a kid's shovel. It's worn right down. There's a kid somewhere with a very good arm."], ["A map, in crayon", "It's a map. It goes: OUR HOUSE, DOWN, DOWN, DOWN, CHINA, LUNCH."]]],
		"then": ["Tell everybody to fill it in.", "Leave it be. It isn't hurting anybody."],
		"truth": ["It's Steve. He wants a basement.", "It's that kid. He's going to china."],
		"ends": [
			[["Norb", "They've filled it in. The whole street came. With a spoon each."], ["Norb", "They've put a little sign up. \"HOLE. IT WAS HERE.\" Nobody'll tell me who cried."]],
			[["Norb", "It's got a rail now. It's got a bench. People bring lunch."], ["Norb", "It's the third best thing to do in town. There's a leaflet. It says \"MIND\"."]],
			[["Norb", "He's done it. It's got a hatch, and a lamp. You can hear a radio down there."], ["Regular Steve", "COME DOWN ANY TIME, NORB HUMAN. I HAVE ONE COUCH, AND A MOTHER ON ORDER."], ["Norb", "...He's got it just like mine. He's even got the damp."]],
			[["Norb", "The Sheriff's stopped him at nine feet. He'd packed a sandwich, and a tie."], ["Some Kid", "Is it far?"], ["Norb", "It's all DOWNHILL, kid. That's what they don't tell you."], ["Norb", "He's putting in a slide. That's what you do with a dream. You put a slide in it."]]],
		"left": ["Hole. It was here. I've stood on it. It feels like a floor with a secret.", "It's still going down. I asked it how it was. It said \"how it was\".", "Steve's basement. It's got a doormat. It says \"DOWN\".", "It's a slide, into a hole. There's a line of adults."],
		"after": [["Mrs. Hendershot", "I've got a line in the log that says \"hole: closed\". I've read that line to three people, Norbert. One of them was on the phone by mistake."], ["Wanda", "I take my break at the hole now, sugar. It's the only one around here that listens."], ["Mom", "That nice Steve asked me how damp a basement ought to be, sweetie. I said, \"Ask my son. He's an expert.\""], ["Sheriff Buckley", "Boy asked me for a passport. For a hole. I stamped his hand."]]},
	"door": {"name": "The Door", "where": "in the park, by the swings", "near": [["bench", "diner"], ["square", "post"]], "at": [19.2, 48.0], "prop": "go_door", "look": ["Try the door", "Try the door", "Look at the door"],
		"new": ["There's a door in the park", "It's by the swings. There's no house on it. There's nothing on it. It's only a door."],
		"one": [["Norb", "It's a door. It's got a frame, and a knob. It doesn't have a building."], ["Norb", "I've been around the back. It's the back of a door. That's EXACTLY what they'd want me to find."]],
		"ask": ["Knock.", "Go through it."],
		"did": [[["Norb", "..."], ["Norb", "Nobody's in. I could've told you that. I can SEE nobody's in."]], [["Norb", "I'm through. It's the same park. It's the same, but I feel like a guest."]]],
		"gossip": [["Mom", "I wiped my feet on it, hon. It's only manners."], ["Dot", "Somebody asked me for the key to it. I charged him a deposit."]],
		"two": [[["Norb", "There's a doorbell on it now. There's a mail slot, and there's mail."], ["Norb", "\"To whoever lives at the door.\" It's a gas bill. For the park."]], [["Norb", "Everybody's going through it. They walk all the way across the grass, so that they can come in."], ["Norb", "A lady said \"after you\", and I said \"after YOU\", and we've both missed lunch."]]],
		"clues": [[["A long list", "\"1. DOOR. 2. OTHER THREE WALLS. 3. ROOF (ASK SOMEBODY TALL).\" There's a drawing of a ladder. It's lying down."], ["A receipt", "\"One front door, red. Customer says it's the part he likes. Rest of house: customer will think about it.\""]],
			[["A white glove", "It's a white glove. It's got a splinter in it. From feeling for something that wasn't there. And then it was."], ["A blank note", "It's a letter to a carpenter. There's nothing on it. He's drawn a square, with his HANDS, and somebody's traced around them."]]],
		"then": ["Lock it, and keep the key.", "Prop it open with a brick."],
		"truth": ["It's the man with the ladder. He's building a house.", "It's the mime's. It's the way out of the box."],
		"ends": [
			[["Norb", "It's locked. I've got the key. I've got the key to the park."], ["Norb", "There's a man been waiting on the other side since breakfast. He could walk around. He says it wouldn't be the same."]],
			[["Norb", "It's propped open. There's a draft. There can't BE a draft. It's a field."], ["Norb", "They've hung a bell on it. It dings when a squirrel comes in."]],
			[["Man With A Ladder", "I started with the bit I'd use the most."], ["Norb", "Where's the rest of it?"], ["Man With A Ladder", "It's all upstairs from here."], ["Norb", "He's put a doormat down. He's put a CHAIR on the doormat. He's home. He's outside, and he's home."]],
			[["Norb", "He's opened it. He's gone up to it, and felt for the knob, and there WAS one."], ["Norb", "He's come out. He's looking at his hands. He's got so much room."], ["Town Mime", "...Oh, that's better."], ["Norb", "He's shut it again. He didn't let it slam."]]],
		"left": ["It's still locked. I've still got the key. It's like having a view on a leash.", "It's open. Come in. You ARE in.", "There's a mat, and a chair, and a man's name on the bell. It says \"PULL UP A LADDER\".", "It's the mime's old door. He comes by and shuts it. He does it for real."],
		"after": [["Sheriff Buckley", "Had a call about a break in, at the door. Fella went over."], ["Kiran", "I said \"close the door, were you born in a barn\", man. To a guy in a park. He said yes."], ["Ms. Quill", "He's asked for a book on roofs, Mr. Plunkett. I said, \"Start with walls.\" He said, \"That's the middle.\""], ["Wanda", "The mime came in. He leaned on the counter. He looked so pleased that it was there."]]},
	"sorry": {"name": "The Sorry Pies", "where": "by the bench, in the park", "near": [["gulp", "pumps"], ["ida", "bench"]], "at": [24.4, 46.3], "prop": "go_pie", "look": ["Look at the pie", "Look at the pies", "Look at the bench"],
		"new": ["Somebody's left a pie", "It's by the bench, in the park. There's a note on it."],
		"one": [["Norb", "It's a pie. It's still got its FOIL on. There's a note. It says \"SORRY\"."], ["Norb", "Sorry for what? It's not signed. Nobody bakes a whole pie over nothing."]],
		"ask": ["Eat it. (It's evidence.)", "Leave a note: \"WHO IS THIS?\""],
		"did": [[["Norb", "It's cherry. It tastes guilty."], ["Norb", "Whatever it was, I forgive them. I'd have forgiven MORE, for apple."]], [["Norb", "\"WHO IS THIS?\" There. I've underlined it. I've left a pencil."]]],
		"gossip": [["Wanda", "It's not one of mine, sugar. Mine says sorry afterward."], ["Sheriff Buckley", "I've got a pie with no crime. It's usually the other way around."]],
		"two": [[["Norb", "There's three now. \"SORRY.\" \"SO SORRY.\" \"SORRY ABOUT THE LAST ONE, I HEARD IT WAS EATEN.\""], ["Norb", "People have started LEAVING things to be sorry about. There's a man trying to look wronged."]], [["Norb", "They've written back. \"I'D RATHER NOT SAY.\" And there's another pie."], ["Norb", "Everybody in town thinks it's for them. I've never seen people so happy to be let down."]]],
		"clues": [[["A greasy hubcap", "It's been washed. It's been used as a pie dish. There's only one place in town with a key on a hubcap."], ["A long, long list", "\"PEOPLE I'VE TOLD THE RESTROOM WAS BROKEN.\" It's got the whole TOWN on it. It's got me on it four times."]],
			[["A page from a logbook", "\"Friday. Baked. Nobody saw me. I'd know.\" It's written very SMALL, for somebody who writes that much."], ["A pair of binoculars, floury", "There's flour on the eyepieces. There's a thumbprint in lard. She's been watching them being eaten."]]],
		"then": ["Tell everybody it's from me.", "Say sorry back."],
		"truth": ["It's Dot. It's about the restroom.", "It's Mrs. Hendershot. It's about the logs."],
		"ends": [
			[["Norb", "I said it was me. I thought I'd get thanked."], ["Norb", "They've all been around. They've all told me what for. It took till midnight. I had no idea."], ["Norb", "I'm sorry. I mean it. I've had to bake."]],
			[["Norb", "I left a note. \"SORRY TOO.\" Then somebody else did. The whole bench is notes."], ["Norb", "\"Sorry about your fence.\" \"Sorry about the song.\" \"Sorry, I thought you were somebody else, for a YEAR.\" It's the best thing this town's ever written."]],
			[["Dot", "All right. It works. It's always worked. I just like the quiet."], ["Norb", "You baked nine pies."], ["Dot", "Took me an hour each. I did 'em in the back, on the slushie shift. Best nine hours I've had."], ["Norb", "She's hung the key up. On a hook. Where people can REACH it."]],
			[["Mrs. Hendershot", "I read them back, Norbert. All thirty years. I'd put \"alone again\" next to a good many people."], ["Mrs. Hendershot", "And there was I at the window. Alone again. Writing it down."], ["Norb", "...Do you want to come to the bench?"], ["Mrs. Hendershot", "I'd have to log it."], ["Norb", "Log it."]]],
		"left": ["\"HERE SAT NORBERT, WHO WAS SORRY.\" It's a plaque. I didn't ask for the comma.", "It's all notes. There's one for me. \"Sorry I laughed at the hat. It's a good hat.\"", "There's an empty pie dish. \"RESTROOM'S OPEN. D.\"", "Two cups, and a logbook. The last page says \"Not alone. Nice day.\""],
		"after": [["Mom", "I heard about the pies, sweetie. I forgave you for the drapes. You didn't mention the drapes. We'll come back to the drapes."], ["Ms. Quill", "Somebody left \"sorry, I turned the corners down\" on that bench, Mr. Plunkett. I've had to sit in the stacks for a while."], ["Kiran", "The restroom's OPEN, man. I went in. I didn't need to. I just stood there."], ["Wanda", "Ida came in and sat. Facing the room. I gave her the good spoon."]]},
	"line": {"name": "The Line", "where": "on Maple Street, across from the square", "near": [["front", "post"], ["front", "back"]], "at": [94.3, 43.3], "prop": "go_rope", "crowd": 5, "look": ["Join the line", "Join the line", "Look at the spot"],
		"new": ["There's a line", "It's on Maple Street, across from the square. There's nothing at the front of it."],
		"one": [["Norb", "It's a line. There's nothing at the END of it. There's only a man, looking confident."], ["Norb", "I asked what it's for. They said, \"You'll have to wait like everybody else.\""]],
		"ask": ["Get in it.", "Go to the FRONT and look official."],
		"did": [[["Norb", "I'm in. I've moved up one. I've never wanted something so much, and I don't know what it is."]], [["Norb", "NEXT."], ["Norb", "A lady gave me a form. I've stamped it. I don't have a stamp. I used my thumb."]]],
		"gossip": [["Mrs. Hendershot", "There are eight of them. The third one's pretending he knows, Norbert. Look at his neck."], ["Dot", "I sold nine coffees to a line today. Whatever it's for, I'm for it."]],
		"two": [[["Norb", "It's gone around the block. It's met itself. There's a bit in the middle where nobody's next."], ["Norb", "Somebody's selling places. Somebody's selling places in the line to BUY places."]], [["Norb", "There's a second window. I didn't open a second window. There isn't a window."], ["Norb", "They're calling me \"sir\". Somebody wants to speak to my manager. It's my mother."]]],
		"clues": [[["A shoelace", "It's a broken shoelace. It was at the very front. Right where the first man was... BENDING DOWN."], ["A photo, from the Post", "It's Monday. It's a man tying his shoe. And there's somebody standing BEHIND him. Politely."]],
			[["Half a sandwich", "It's cut exactly in half. There's a note. \"SAVED YOU THIS. I'M AT THE FRONT. P.\""], ["The other half", "\"SAVED YOU THIS. I'M AT THE BACK. P.\" It's the same writing. It's the same SANDWICH."]]],
		"then": ["Tell them it's sold out.", "Start a SECOND line."],
		"truth": ["He was tying his shoe.", "It's the Petersons. They're waiting for each other."],
		"ends": [
			[["Norb", "\"SOLD OUT.\" They took it very well. They said it was worth it for the atmosphere."], ["Norb", "One man wants to know when there'll be more. I said Friday. Why did I say Friday?"]],
			[["Norb", "It's worked. The second one's longer. People are leaving the first line because it's \"gone downhill\"."], ["Norb", "I'm at the front of both of them. I let a lady go ahead of me. I let her go ahead of me in both."]],
			[["Norb", "He'd finished tying it on Monday. He turned around, and there were four people there. He didn't like to leave."], ["Norb", "I told him he could go. He shook my hand. He'd missed a wedding."], ["Norb", "It was his. She'd waited. She was ninth."]],
			[["One Peterson", "You were BEHIND me?"], ["The Other Peterson", "You were in FRONT of me?"], ["Norb", "They've had forty people between them since Monday, and the same lunch."], ["Norb", "They've gone home. Side by side. In a line."]]],
		"left": ["\"LINE STARTS HERE.\" It's Thursday tomorrow. I'm not going to be here. I'm going to be sick.", "Two signs. \"LINE STARTS HERE.\" \"NO, HERE.\"", "It's a shoelace, in a frame. \"ON THIS SPOT, NOTHING HAPPENED, FOR A WEEK.\"", "There's a bench now. It's for two. It says \"PETERSON\" on both ends."],
		"after": [["Kiran", "I asked my boss to stock the thing from the line, man. He's ordered forty."], ["Sheriff Buckley", "I was in both of 'em. I liked the first one better, before it got big."], ["Wanda", "I did the cake for that wedding, hon. It said \"FINALLY\"."], ["Mrs. Hendershot", "They walked past TOGETHER, Norbert. I've been counting that as one man since 1987."]]},
	"no": {"name": "The Sign", "where": "on the corner of Spoon Lane", "near": [["diner", "sheriff"], ["library", "behind"]], "at": [58.8, 43.0], "prop": "go_no", "look": ["Read the sign", "Read the sign", "Read the sign"],
		"new": ["There's a new sign", "It's on the corner of Spoon Lane. It ISN'T a street name."],
		"one": [["Norb", "It says \"NO\"."], ["Norb", "No what? No parking? No stopping? No hope? It's an official sign. It's got the rivets."]],
		"ask": ["Obey it.", "Write \"WHY?\" on it."],
		"did": [[["Norb", "All right. I won't."], ["Norb", "I don't know what I'm not doing. But I've stopped."]], [["Norb", "\"WHY?\" There. In pencil. That's the oldest question there is, and I've put it on a post."]]],
		"gossip": [["Mom", "I was going to have the drapes done, hon. Then I saw the sign, and I thought, no."], ["Kiran", "I was about to ask somebody something. And there it was, man. It saved me a week."]],
		"two": [[["Norb", "There's another one under it. \"WELL, ALL RIGHT.\""], ["Norb", "I'd only just stopped. I'd gotten GOOD at it."]], [["Norb", "It's been answered. There's a second sign. \"BECAUSE.\""], ["Norb", "They've used the same rivets. That's a budget. Somebody's got a budget for ARGUING with me."]]],
		"clues": [[["An order form", "\"ONE SIGN. TO READ: _____\" And a coffee ring. And then, \"DO YOU WANT PIE WITH THAT? NO.\""], ["A donut box", "There's a pen in it, and a badge polishing cloth. And a note. \"ASK SIGN MAN IF 'NO' WAS THE PIE.\""]],
			[["A box of letters", "It's every letter you'd need for \"QUIET PLEASE\". There's only two missing. There's an N, and there's an O."], ["A date stamp", "It's been stamped on the BACK of the sign. \"OVERDUE.\" With real feeling."]]],
		"then": ["Take the signs down.", "Put up a sign of my own."],
		"truth": ["It's the Sheriff's order form. The NO was about pie.", "It's Ms. Quill. She's shushing the town."],
		"ends": [
			[["Norb", "I took it down. And then nobody knew if they could."], ["Norb", "They stood on that corner till dark. I've put it back. It's facing the hedge. The hedge can take it."]],
			[["Norb", "I put up \"YES?\" There's a crowd. A man's proposed to a lady in front of it."], ["Norb", "She said, \"Read the other one.\" But she was smiling."]],
			[["Sheriff Buckley", "\"What's it to say,\" he asks me. And Wanda says \"Pie?\" And I say \"No.\""], ["Norb", "What was it meant to say?"], ["Sheriff Buckley", "\"SLOW\", son. It was for the ducks."], ["Norb", "There's a new one. \"SLOW. (ALSO: PIE? YES.)\" He's learned to be specific."]],
			[["Ms. Quill", "One leaf blower, Mr. Plunkett. All these years. I had a budget for one sign."], ["Norb", "And it only stretched to \"NO\"?"], ["Ms. Quill", "I found I only needed the two letters."], ["Norb", "They've stopped. The whole street's stopped. It's so quiet that I can hear my hat."]]],
		"left": ["It's saying no to a hedge. The hedge hasn't grown since.", "\"NO.\" \"YES?\" It's the best conversation on this street.", "\"SLOW. (ALSO: PIE? YES.)\" I'm slow. I'm ALSO pie.", "\"NO.\" And under it, very small: \"thank you\". That's how you know it's a librarian."],
		"after": [["Dot", "Somebody turned that sign around. There's a hedge out there with a complex."], ["Wanda", "She said yes, in the end, sugar. He'd have to ask at the RIGHT sign, she said."], ["Wanda", "I only asked the man did he want pie. I didn't know it was going on a pole."], ["Mrs. Hendershot", "It's so quiet now that I can hear what they're saying in the diner. I've had to buy a second book."]]},
	"knit": {"name": "The Statue's Scarf", "where": "in the square, at the statue", "near": [["farm", "tower"], ["diner", "square"]], "at": [96.5, 31.3], "prop": "go_scarf", "look": ["Look at the scarf", "Look at the sweater", "Look at the statue"],
		"new": ["The statue's got a scarf on", "Ezekiel Pudding, in the square. It's been knitted. It fits."],
		"one": [["Norb", "He's bronze. He's been out here since 1911. And somebody's decided he's cold."], ["Norb", "It's a good scarf. It's got a P on it. You don't knit a P for a stranger."]],
		"ask": ["Leave some wool out.", "Stake it out. In a bush."],
		"did": [[["Norb", "That's a ball of wool. It's off my own robe. I'm a bit SHORTER now."]], [["Norb", "I was in that bush for four hours. I shut my eyes once. He's got a hat."]]],
		"gossip": [["Ms. Quill", "It's a moss stitch, Mr. Plunkett. Whoever it was had a whole evening, and something on their mind."], ["Sheriff Buckley", "He's better dressed than me. I'm looking into it."]],
		"two": [[["Norb", "They used it. There's a sweater. It's got my ROBE in it. I'm part of history now."], ["Norb", "The pigeons have moved in under it. He's got a warm, moving chest."]], [["Norb", "Hat, scarf, mittens. He's had to be measured for those mittens."], ["Norb", "Somebody's put a little one on the pigeon. It isn't ENJOYING it."]]],
		"clues": [[["A knitting pattern", "\"SWEATER, LADIES'.\" The word LADIES' has been crossed out. It says \"HEIFER'S\". There are four sleeves."], ["A tuft of wool, with hay in", "There's hay in it. It's been wound around a fence post. Somebody's been practicing on a fence."]],
			[["A box of mittens", "It's got a tag. \"FOR WHOEVER'S LEFT OUT.\" There's twenty pairs. There's one shaped like a pigeon."], ["A photo, in a frame", "It's a young man, in a bad sweater, by the statue. \"HE FELT THE COLD.\" It's got a lipstick kiss on it, and it's from the diner."]]],
		"then": ["Tell them it's a crime against bronze.", "Wear the one that's left over."],
		"truth": ["It's Gus. He's practicing, for a cow.", "It's Wanda. He felt the cold."],
		"ends": [
			[["Norb", "It's come off. They've left it folded, on the step. With a note. \"SORRY, EZEKIEL.\""], ["Norb", "It snowed on him. Only on him. I've put my own HAT up there. I'm not a monster."]],
			[["Norb", "There was one left over. It's got one arm. It's got a P. My name's Plunkett."], ["Norb", "I'm wearing the same thing as a statue. One of us is pulling it off."]],
			[["Gus", "Can't get it wrong on Geraldine. She'd say."], ["Norb", "So you practiced on our founder."], ["Gus", "He's about the right width."], ["Norb", "There's a cow up at the farm in a turtleneck. I'm told she looks intellectual."]],
			[["Wanda", "My Ray proposed right there, sugar. November. In a sweater I'd made him. It was awful, that sweater."], ["Wanda", "He wore it every day. He'd have worn it to the moon."], ["Norb", "...Can you make a bigger one?"], ["Wanda", "Arms up, hon."]]],
		"left": ["He's got my second best hat. It's bronze under there. It's hat on top.", "We match. I nodded. He was very NATURAL about it.", "He's got a sweater with four arms. He's told people it's a vest.", "It's a new scarf. It says \"R + W\". He's looking after it for them."],
		"after": [["Mom", "Whose hat is that on Ezekiel, sweetie? It's got your lean."], ["Kiran", "You and the statue, man. Twins. Don't tell him I said he wears it better."], ["Ms. Quill", "A cow in a turtleneck looked in at my window, Mr. Plunkett. I felt I ought to have more poetry."], ["Dot", "Wanda made me gloves. For the pumps. Nobody's made me anything since the lawsuit."]]},
	"phone": {"name": "The Pay Phone", "where": "outside Circuit Barn", "near": [["home", "post"], ["barn", "fizz"]], "at": [106.0, 36.9], "prop": "go_phone", "look": ["Answer it", "Answer it", "Look at the phone"],
		"new": ["A phone's ringing", "There's a pay phone, by Circuit Barn. Nobody remembers it being there. It won't stop."],
		"one": [["Norb", "That phone's not on any of my maps. It's ringing. It's ringing for me. I'm the only one here."], ["Norb", "Hello?"], [null, "beep"], ["Norb", "...Breathing. Somebody's breathing. Then a click. That's a professional."]],
		"ask": ["Say \"WHO IS THIS?\"", "Breathe back."],
		"did": [[["Norb", "WHO IS THIS? WHO DO YOU WORK FOR? DO THEY PROVIDE DENTAL?"], ["Norb", "It's hung up. It hung up politely."]], [["Norb", "..."], ["Norb", "We went on for a minute. It was the best phone call I've had all year."]]],
		"gossip": [["Kiran", "That's not one of ours, man. Ours don't work."], ["Mrs. Hendershot", "It rings at ten past, Norbert. On the dot. I've set my egg by it."]],
		"two": [[["Norb", "It's ringing again. Hello?"], [null, "beep"], ["Norb", "It said, \"...Is it cold out?\" And then it hung up."], ["Norb", "How does it know I'm out?"]], [["Norb", "It's ringing again. I breathed. IT breathed."], ["Norb", "Then it said, \"One moment, please,\" and there was music. I've been put on hold by a breather."]]],
		"clues": [[["A telephone bill", "It's four hundred calls. All to the same number. All from our house. I've been bugged by my own phone."], ["A coat, folded up", "It's got a label in it. It says \"NORBERT\". It's MY coat. Somebody's left it here. In my size."]],
			[["A pizza menu", "\"CALL US ANY TIME.\" The number's got a smudge on it. That seven could be a one."], ["A cold pizza", "It's in a box. \"FOR: THE GENTLEMAN AT THE BARN. NO ANSWER. TRIED NINE TIMES.\""]]],
		"then": ["Take it off the hook.", "Give it an ANSWERING MACHINE."],
		"truth": ["...Mother?", "I'd like to order a pizza."],
		"ends": [
			[["Norb", "It's stopped. It's quiet. I've beaten a phone."], ["Norb", "...I went back at ten past. I held it to my ear for a bit. In case it was sorry."]],
			[["Norb", "\"You've reached a phone. Nobody lives here. Leave your name, and what you know.\""], ["Norb", "There's forty messages. Thirty nine of them are the town. They only wanted somebody to tell. One of them's a duck."]],
			[["Mom", "Well, you won't carry a phone, sweetie. So I had one put where you walk."], ["Norb", "You BREATHED at me!"], ["Mom", "I was listening to see if you had a cough."], ["Norb", "I'm THIRTY FOUR, Mother."], ["Mom", "I know, hon. It's ten past. Have you got your coat?"]],
			[["Norb", "They'd been trying to deliver one since spring. The man was so happy that he cried on the pepperoni."], ["Norb", "I've got nineteen pizzas. I've kept one. I've taken the rest up and down the street, and nobody asked me a single question."]]],
		"left": ["It's off the hook. If you lean in, it says, \"If you'd like to make a call...\" I would. That's the sad part.", "\"You have forty two new messages.\" The duck has called back.", "There's a sticker on it. \"NORBERT: PRESS ANY BUTTON FOR MOM.\" I've pressed them all.", "There's a slice taped to it. \"FOR EMERGENCIES.\" It's an emergency."],
		"after": [["Wanda", "Phone's gone quiet, sugar. I'd gotten used to somebody wanting somebody."], ["Sheriff Buckley", "I left a tip on your machine, son. It's me that took out the trash."], ["Mrs. Hendershot", "Your mother rings that phone at ten past, Norbert. And at eleven past she looks out of the window. I've never put that in the log."], ["Kiran", "You brought me a pizza, dude. No reason. I've been trying to work out the reason all week."]]},
	"egg": {"name": "The Egg", "where": "on the grass, by the library", "near": [["gulp", "post"], ["library", "egg"]], "at": [57.4, 33.9], "prop": "go_egg", "look": ["Listen to the egg", "Listen to the egg", "Look at the nest"],
		"new": ["There's an egg", "It's on the grass by the library. It's up to my waist."],
		"one": [["Norb", "It's an egg. It's three feet high. Whatever laid that is walking around relieved."], ["Norb", "It's warm. It's warm all the way around. Somebody's only just got up."]],
		"ask": ["Sit on it.", "Draw a face on it."],
		"did": [[["Norb", "I'm sitting on it. This is what they don't tell you about nature. It's BORING, and it's got a draft."]], [["Norb", "There. He's called Gregory. He looks worried. He's got a lot ahead of him."]]],
		"gossip": [["Ms. Quill", "I've looked under \"Eggs, large\", Mr. Plunkett. It says \"see: Run\"."], ["Wanda", "I'd need a bigger pan, hon."]],
		"two": [[["Norb", "They've made a sign-up sheet. I've got Tuesdays. The Sheriff did four hours, and he says he's never been so calm."], ["Norb", "It moved. It moved when I sang. I've stopped singing. I'm not ready to be a father."]], [["Norb", "Everybody's brought Gregory something. A hat. A rattle. A lease."], ["Norb", "He's leaning. He's leaning toward the library. He's going to be a reader."]]],
		"clues": [[["A tub of plaster", "\"PARADE FLOAT, PUDDING FALLS, 1974.\" There's a list. \"EGG. BIGGER EGG. HEN (NO MONEY LEFT).\""], ["An old photo", "It's 1974. It's a truck, with an egg on it, going around a corner too fast. The next photo's just the truck."]],
			[["Some very big feathers", "They're real. They're huge. No, they're normal. There's just a LOT of them. There's one hen's worth, and she's been here all week."], ["A tiny door", "It's around the back. It's got straw behind it. There's a hen in there. She's not hatching it. She's renting it."]]],
		"then": ["Crack it.", "Keep it warm. However long it takes."],
		"truth": ["It fell off a float. In 1974.", "There's a hen LIVING in it."],
		"ends": [
			[["Norb", "I tapped it. With a spoon. It said \"OW\"."], ["Norb", "It was Brad. He was going to jump out of it. For a video. He's been in there since Thursday."]],
			[["Norb", "We kept it warm. All of us. In shifts. For a week."], ["Norb", "It hasn't hatched. Nobody minds. The sign-up sheet's still up. People have started bringing soup."]],
			[["Norb", "It fell off a parade, before I was born. It rolled into the trees, and it's been working its way back ever since."], ["Norb", "They've put it on a truck. It's going around town, very slowly. It's going to finish."], ["Norb", "Everybody came out. An old lady saluted. She was the hen."]],
			[["Norb", "I knocked. She looked out. She looked at me like I was from the bank."], ["Norb", "It's got two rooms. She's hung a picture. It's of an egg."], ["Norb", "I've put her name on the door. That's nice. It's a chicken who's got out of her mother's... it's a chicken with her own place."]]],
		"left": ["It's half an egg. Brad's still doing the video. It's called \"EGG: DEBUNKED\".", "There's a nest, and a sign-up sheet, and a thermos. I've got Tuesdays. I LIKE Tuesdays.", "\"ON THIS SPOT, AN EGG. FORTY FOUR YEARS LATE.\" It's got a little rosette.", "She's got a window box now. She's better at this than me."],
		"after": [["Mrs. Hendershot", "That boy was in the egg for three days, Norbert. I had him down as \"breakfast\"."], ["Sheriff Buckley", "I still go and sit there, son. There's no egg to speak of. I just like the shift."], ["Mom", "I was at that parade, sweetie! I was on the bus shelter! I told people there was an EGG, and nobody believed me."], ["Dot", "There's a hen in there paying more rent than you."]]},
	"clock": {"name": "The Grandfather Clock", "where": "on Maple Street, by the Sheriff's", "near": [["library", "libbench"], ["bingo", "diner"]], "at": [88.6, 36.7], "prop": "go_clock", "look": ["Ask it the time", "Ask it the time", "Look at the clock"],
		"new": ["There's a grandfather clock", "It's on Maple Street, by the Sheriff's. It's got the time. It's got the WRONG time."],
		"one": [["Norb", "It's a grandfather clock. It's outdoors. Somebody's grandfather is late."], ["Norb", "It says ten to four. It's an hour fast. Or everything else in the world is an hour slow. I'm not ruling that out."]],
		"ask": ["Put it right.", "Put my own watch to it."],
		"did": [[["Norb", "There. Ten to three. I've changed the time. I've got that kind of finger."]], [["Norb", "I'm an hour ahead now. I can see what's coming. It's supper."]]],
		"gossip": [["Sheriff Buckley", "Fella told me I was late. I said for what? He said he'd know in an hour."], ["Wanda", "I've got people wanting lunch at breakfast, sugar. I've got pancakes in a panic."]],
		"two": [[["Norb", "It's an hour fast again. I put it right, and somebody's put it wrong. On purpose. With a key."], ["Norb", "I've put it back six times now. We're taking turns. It's the closest I've been to a TENNIS match."]], [["Norb", "Everybody's gone by it. The whole street's in the future. The other side of the road's still back there."], ["Norb", "A man waved at me from an hour ago. I didn't know what to tell him."]]],
		"clues": [[["A sign, half painted", "\"QUIET HOUR: 4 TO 5.\" And under it, in pencil: \"it isn't four until SOMEBODY says so.\""], ["A clock key, in a book", "It's a winding key. It's being used as a bookmark. It's in \"Silence, And How To Get Some\"."]],
			[["A birthday card", "\"HAPPY 90TH, ARTHUR!\" It's been returned to sender. It says \"NOT IF I CAN HELP IT\"."], ["A cake box", "It's empty. There's a candle in it, and a note. \"Tell them it was YESTERDAY. Tell them I had a lovely time.\""]]],
		"then": ["Stop it. Nobody needs to know.", "Put it an hour SLOW, to even it out."],
		"truth": ["It's Ms. Quill. She wants the QUIET hour sooner.", "It's a man called Arthur. He's skipping his birthday."],
		"ends": [
			[["Norb", "I've stopped it. It says twelve. It'll be right twice a day, which is twice more than most of US."], ["Norb", "Nobody's late now. Nobody's early. There's a man over there who's been about to go home since Tuesday."]],
			[["Norb", "It's an hour slow. So the ones who were early are on time, and the ones who were on time have got an hour to kill."], ["Norb", "They've started a band. This is what happens. This is why there are clocks."]],
			[["Ms. Quill", "An hour is an hour, Mr. Plunkett. I only wanted mine a little nearer."], ["Norb", "You moved time."], ["Ms. Quill", "I moved a clock. The town did the rest. It was so quiet. I read a whole page."], ["Norb", "The Sheriff's given her a second quiet hour. A real one. She's gone and sat down."]],
			[["Arthur", "If it's never four o'clock, they can't come in with the cake."], ["Norb", "What's the matter with the cake?"], ["Arthur", "Everybody I'd have asked is on the wall, in frames."], ["Norb", "...I'd come. I'd have to bring my mother."], ["Norb", "He's put it right himself. It struck four. There were sixty people. He cried on the icing."]]],
		"left": ["It's twelve o'clock. It's always been twelve o'clock. I find it restful.", "It's an hour slow. The band meets here. They're never on time, and they're never late.", "\"QUIET HOUR: 4 TO 5. ALSO 5 TO 6.\" It's ticking in a whisper.", "It's right. To the second. There's a paper hat on it. Arthur winds it on Sundays."],
		"after": [["Kiran", "My shift hasn't ended, man. That clock's stopped. I'm gonna be so rich."], ["Dot", "That band asked me what time they were on. I said, \"Which clock?\" They wrote it down. It's a song now."], ["Mrs. Hendershot", "Two quiet hours, Norbert. I heard a leaf land. I've logged the leaf."], ["Mom", "I danced with Arthur, sweetie. He's ninety. He's got lovely hands. He led."]]},
	"couch": {"name": "The Couch", "where": "on Maple Street, outside the library", "near": [["crosswalk", "pumps"], ["gulp", "lanes"]], "at": [70.0, 36.7], "prop": "go_couch", "look": ["Sit on it", "Sit on it", "Look at the couch"],
		"new": ["There's a couch", "It's outside the library, facing the road. It isn't anybody's."],
		"one": [["Norb", "It's a couch. It's outside. It's facing the traffic."], ["Norb", "I sat on it. It knows me. We've never MET, and it knows me."]],
		"ask": ["Look down the back of it.", "Bring it a cushion."],
		"did": [[["Norb", "There's a dollar six, a pen, and another, smaller couch. No. It's a wallet."], ["Norb", "It's got no name in it. It's got a picture of a staircase."]], [["Norb", "There. That's my second best cushion. It's been to court."]]],
		"gossip": [["Wanda", "I sat down for one minute. My minute's up. I could see it from there."], ["Mrs. Hendershot", "A couch, Norbert. In the open. People are being COMFORTABLE where anybody can see."]],
		"two": [[["Norb", "Everybody's looked down the back of it now. They've found twenty-six remotes. None of them work anything. One of them stopped a bus."], ["Norb", "There's a line for the left cushion. The left cushion's where the money is."]], [["Norb", "Somebody's brought a lamp. Somebody's brought a rug. There's a coffee table, with a COASTER on it."], ["Norb", "It's a living room. There's traffic in it. A man came by in a truck, and he wiped his feet."]]],
		"clues": [[["A tape measure", "It's pulled out to seven feet two. There's a note on it. \"STAIRS: SEVEN FEET ONE.\" Somebody's CRIED on the one."], ["A moving company's cap", "\"GENTLE BROS. WE'LL GET IT IN.\" There's a dent in it from 1998. There's the same dent, from today."]],
			[["A list, on the fridge side of a magnet", "\"BRAD'S ROOM: 1. COUCH OUT. 2. TREADMILL IN. 3. TELL BRAD.\" There's no check mark by the three."], ["A video camera", "It's Brad's. The last thing on it's his mom, and she's saying \"Hold the other end, honey.\" He thinks it's for a video."]]],
		"then": ["Take it home. To the basement.", "Point it at something better."],
		"truth": ["It wouldn't go up the stairs. They went for help. In 1998.", "It's Brad's. His mom wants the room."],
		"ends": [
			[["Norb", "I got it as far as our stairs. It doesn't bend. Neither do I."], ["Mom", "You're not bringing that in here, sweetie. We have a couch. You're ON it."], ["Norb", "I've dragged it back. It took all night. I had to keep stopping, to sit on it."]],
			[["Norb", "I've turned it around. It's facing the hill now. You can see the whole sky."], ["Norb", "Nobody's talked for an hour. A man came by to fetch his kid, and now there's TWO of them."]],
			[["A Gentle Brother", "Seven feet two. Into seven feet one. I see it when I shut my eyes."], ["Norb", "Have you tried the window?"], ["A Gentle Brother", "..."], ["The Other Gentle Brother", "..."], ["Norb", "They've gone. They were running. I've ended a war with one word."]],
			[["Brad", "It's called minimalism, bro. I'm living without a couch. It was MY idea."], ["Norb", "Where are you sleeping?"], ["Brad", "...On the treadmill. It's off. Mostly."], ["Norb", "I've told his mother. She'd thought he was thirty one and might be going. He'd thought she'd thrown him out. They've both been so polite."], ["Norb", "He's back in. The couch stays here. It's for anybody whose mom needs the room."]]],
		"left": ["It's still facing the road. I know every inch of it now. I know its weight.", "It's facing the sky. I sat down on Monday. It's a good couch.", "There's a cushion on a stand. \"SEVEN FEET TWO. NEVER FORGET.\"", "\"BRAD'S COUCH. SIT DOWN. CALL YOUR MOTHER.\" I did. She could SEE me."],
		"after": [["Kiran", "I heard you two on the stairs, man. You and the couch. You said \"please\" to it."], ["Sheriff Buckley", "Eight people looking up. I came to move 'em along. That was two days ago."], ["Dot", "They got it in through the window. The house has got no stairs now. They took 'em out, for spite."], ["Mom", "Brad's mother called me, sweetie. We talked for two hours. You're both staying."]]},
	"snow": {"name": "The Snowman", "where": "on the grass, by the duck pond", "near": [["barn", "fizz"], ["farm", "gulp"]], "at": [47.6, 47.6], "prop": "go_snow", "look": ["Touch it", "Touch it", "Look at it"],
		"new": ["There's a snowman", "It's on the grass, by the duck pond. It hasn't snowed. Nobody's said anything."],
		"one": [["Norb", "It's a snowman. There's no snow. There's no snow anywhere but him."], ["Norb", "He's cold. He's smiling. That's what I'd do, if I was the only one left."]],
		"ask": ["Give him a hat.", "Ask him where the REST of it is."],
		"did": [[["Norb", "It's my spare. He's got a better head for it than me. It's rounder."]], [["Norb", "He won't talk. He's got a carrot where his ALIBI should be."]]],
		"gossip": [["Mom", "Has he got anywhere to go, hon? He looks like he's waiting to be picked up."], ["Ms. Quill", "Nobody's checked out \"Snow\", Mr. Plunkett. I looked twice."]],
		"two": [[["Norb", "He's got a scarf, and gloves, and a coat. He's got a hot water bottle. They're trying to be kind."], ["Norb", "He's the only one in town who shouldn't be WARM, and he's too polite to say."]], [["Norb", "He's moved. He was facing the road. He's facing my house."], ["Norb", "Nobody saw it. I asked everybody. They said, \"Who?\" They're all in on it. Or they weren't looking."]]],
		"clues": [[["An extension cord", "It's orange. It goes under the grass for sixty yards. It goes into the back of Circuit Barn."], ["A freezer manual", "\"DISPLAY MODEL. DO NOT LEAVE OPEN.\" It's been left open. There's a carrot shaped GAP in the packaging."]],
			[["A bag of cement", "\"WHITE. SETS IN AN HOUR.\" It's empty. There's a corn cob pipe in the bottom, with a PRICE on it."], ["A farm receipt", "\"1 CARROT. 2 COAL. 1 SCARECROW, RETURNED: TOO SCARY.\" It's got a hoofprint on it, for a signature."]]],
		"then": ["Build him a friend.", "Let him go. Put him in the sun."],
		"truth": ["It's Kiran. He left the FREEZER open.", "It's Gus. He's concrete. He's a nice scarecrow."],
		"ends": [
			[["Norb", "I didn't have any snow. I used mashed potato. I used MOTHER'S mashed potato."], ["Norb", "They look good together. He's cold, and she's got butter in. The birds only like one of them."]],
			[["Norb", "I moved him into the sun. I held his stick. I said, \"It's all right. It's only WATER.\""], ["Norb", "He's a puddle. There's a carrot in it. I've put the carrot in my pocket. In case he wants it back."]],
			[["Kiran", "I leaned on it, man. It was open all weekend. I came in, and there was weather."], ["Norb", "So you built a man."], ["Kiran", "It was that, or tell my boss. I gave him a name tag. He's got a better one than me."], ["Norb", "They've plugged him in. He's Employee Of The Month."]],
			[["Gus", "Birds weren't scared of the other one. They were scared FOR him."], ["Norb", "So you made one out of cement."], ["Gus", "Smiles all year. Doesn't take a day off. The crows bring him things."], ["Norb", "He can't get him home. He's four hundred pounds. He's ours now. He's the only one of us who'll never leave."]]],
		"left": ["He's got a friend. She's gone a bit brown on top. Haven't we all.", "It's a carrot, on the grass. I've put a little fence around it.", "\"HI, I'M FROSTY. ASK ME ABOUT WARRANTIES.\" He's sold more than Kiran.", "He's concrete. There's a crow on him, and a button that isn't his. He's doing well."],
		"after": [["Mom", "That was supper, sweetie. That was supper for two days."], ["Wanda", "I kept his scarf, sugar. It's on the hook by the door. In case."], ["Sheriff Buckley", "Bought a toaster off a snowman. I felt rushed."], ["Mrs. Hendershot", "He's in at six every morning, Norbert. He doesn't move, he doesn't gossip. I may have to marry again."]]},
	"lost": {"name": "The Missing Poster", "where": "on Maple Street, by the duck pond", "near": [["libbench", "pond"], ["home", "swings"]], "at": [37.2, 43.3], "prop": "go_lost", "look": ["Read the poster", "Read the poster", "Read the poster"],
		"new": ["Somebody's missing", "There's a poster on Maple Street, by the duck pond. You'd better have a look at the name."],
		"one": [["Norb", "\"MISSING. ANSWERS TO NORBERT. LAST SEEN IN A BASEMENT. REWARD.\""], ["Norb", "I'm missing. I didn't know. How long have I been gone?"]],
		"ask": ["Turn myself in.", "Go out and look for me."],
		"did": [[["Norb", "I went to the Sheriff. I said, \"I've found him.\" He said, \"Where?\" I said, \"HERE.\""], ["Norb", "He's asked me to come back with some identification. Or with Norbert."]], [["Norb", "I looked in all the places I go. I'd just left. Every time. I'm very good."]]],
		"gossip": [["Kiran", "Dude. They're looking for you. You want me to say I haven't seen you? I'm looking right at you, so it'd be, like, a skill."], ["Mrs. Hendershot", "Missing? You've been past my window six times, Norbert. If you're missing, I'd like to know who THAT was."]],
		"two": [[["Norb", "There's a second poster. \"NOT HIM.\" With my photo."], ["Norb", "I've been ruled out. I've been ruled out of being me."]], [["Norb", "There's a search party. I've joined it. I'm in charge of the south side. Nobody knows me like I do."], ["Norb", "They've all got whistles. They're shouting my name. It's the nicest thing that's ever happened to me, and I can't answer."]]],
		"clues": [[["A green feather", "It's bright green. It's next to a cracker. The cracker's got a bite out of it, in the shape of an opinion."], ["A small brass perch", "It's engraved. \"NORBERT. HE REPEATS THINGS.\" I've been called that. But not on a perch."]],
			[["An old receipt", "\"200 POSTERS. RUSH.\" It's from Oodlemart. It's from when I was seven. It's been paid for in quarters."], ["A small red mitten", "It's got my name sewn in it. I lost that at the fair. I lost it the same day I lost my mother."]]],
		"then": ["Take it down. I'm not lost.", "Put the reward up."],
		"truth": ["It's a parrot. He's called Norbert.", "It's Mother's. It's from when I was seven."],
		"ends": [
			[["Norb", "I took it down. And then I thought, what if he comes back, and there's nothing here to say they were looking?"], ["Norb", "I've put it up again. I've drawn a door on it."]],
			[["Norb", "I've made it twelve dollars. I've had calls. There's a man in Toledo who says he's me."], ["Norb", "He knew my shoe size. He knew about the hamster. I've sent him two dollars, to stop."]],
			[["Norb", "He was on the library roof. He's green. He looked at me, and he said, \"They're LISTENING.\""], ["Norb", "I said, \"Who's listening?\" He said, \"WHO'S LISTENING?\" We went on till dark. We're on the same page. There's no writing on it."], ["Norb", "I took him home to his lady. She said, \"Thank you, Norbert.\" We both said, \"You're WELCOME.\""]],
			[["Mom", "I had two hundred made, sweetie. You were only gone twenty minutes. You were under the coats."], ["Norb", "Then why's there one up now?"], ["Mom", "I never could throw the last one away. It blew off the fridge. Somebody kind must've thought I still needed it."], ["Norb", "...I was in the coats because I was looking for you."], ["Mom", "I know, sweetie."]]],
		"left": ["\"MISSING.\" And a little door. I check it on Sundays. In case I'm in.", "\"REWARD: $12.\" I walk past it slowly. Nobody's tried.", "\"FOUND.\" There's a feather on it. He writes to me. It's mostly my own letters, but louder.", "\"FOUND. UNDER THE COATS.\" It's her writing. She's put the date."],
		"after": [["Ms. Quill", "I walked by the poster with the door, Mr. Plunkett. I knocked. I don't know what came over me."], ["Sheriff Buckley", "I've had six Norberts in this week, son. One of 'em was very convincing. He complained about the chair."], ["Dot", "That parrot came by for gas money. He says you sent him. He says you say hi. He says you say hi."], ["Mrs. Hendershot", "I helped put those posters up, Norbert. In the rain. Harold held the ladder. We did all two hundred, and you were in the coats."]]},
}

static var _put := "" # what's been put out, in this place


static func box() -> Dictionary: return Extras.box("goings")
static func num(k: String) -> int: return int(box().get(k, 0))
static func now() -> String: return str(box().get("now", "")) if ALL.has(box().get("now", "")) else ""
static func part() -> int: return clampi(num("part"), 0, 2)
static func list(k: String) -> Array: return box().get_or_add(k, [])
static func ends() -> Dictionary: return box().get_or_add("ends", {})
static func on() -> bool: return G.hero == "Norb" and G.special == "" and Pace.open("goings")


## Which of the two reasons it is, in this town. (The hole's dug by one person here, and by another next door.)
static func why(id: String) -> int: return Astir.dice("why " + id, num("round")).randi() % 2


## The order they turn up in, in this town.
static func order() -> Array:
	var l := ALL.keys()
	var r := Astir.dice("goings", num("round"))
	for i in range(l.size() - 1, 0, -1):
		var j := r.randi() % (i + 1)
		var w: String = l[i]
		l[i] = l[j]
		l[j] = w
	return l


static func truths() -> int:
	var d := {}
	for q: String in list("all"): if int(q.get_slice(":", 1)) >= 2: d[q.get_slice(":", 0)] = 1
	return d.size()


static func medal(id: String) -> bool: return truths() >= 5 if id == "go_truth" else ends().size() >= ALL.size()


static func left() -> Array:
	return [["Goings on in town", ends().size(), ALL.size(), "Something's always turning up in town. Give it a few minutes, and go and look." if now() == "" else "There's something going on now: %s. It's %s." % [(ALL[now()].name as String).to_lower(), ALL[now()].where] + ("" if part() != 1 or box().get("done", false) else " " + _look()), "Things turn up in town, and stay a while."]] if on() else []


# ================================================================ time goes by

static func begin(id: String) -> void:
	var b := box()
	b.merge({"now": id, "part": 0, "a": 0, "e": -1, "found": [], "said": [], "seen": false, "done": false, "due": G.seconds}, true)


static func free_(g: Game) -> bool:
	return on() and g.place.key == "pudding" and g.story.cases_open() and g.guards.is_empty() and not g.story.now.get("no_cases", false) and not g.story.now.has("tick") and not g.story.now.has("horde")


static func tick(g: Game, _dt: float) -> void:
	if g.robot or not on() or not g.story.cases_open(): return
	if not box().has("due"): box()["due"] = G.seconds + 90.0
	step(g)


static func step(g: Game) -> void:
	if G.seconds >= float(box().due):
		if now() == "": _next()
		elif box().get("done", false) and (G.place != "pudding" or not g.place.things.has("go_it") or _unseen(g, g.place, g.place.things.go_it.at)): # he's done his bit, and it's gone on from there, behind his back
			if part() == 2: _over()
			else: box().merge({"part": part() + 1, "done": false, "seen": false, "due": G.seconds, "found": []}, true)
		elif not box().get("done", false) and G.seconds > float(box().due) + LONG: _without_him()
	if not free_(g): return
	_furnish(g)
	if now() == "" or box().get("seen", false) or box().get("done", false) or _put == "" or not Trouble.ev.is_empty() or g.ui.toasts.get_child_count() > 0 or Pace.hush(g.story): return
	box()["seen"] = true
	var d: Dictionary = ALL[now()]
	Sound.play("alert", -10.0)
	if part() == 0: g.ui.toast(d.new[0], d.new[1], Color("c8b0ff"))
	else: g.ui.toast(d.name, ("There's been a development. It's %s." if part() == 1 else "It's come to something. Go and see what. It's %s.") % d.where, Color("c8b0ff"))


static func _next() -> void:
	var l := order().filter(func(k: String) -> bool: return not ends().has(k))
	if l.is_empty(): # they've all been. They come round again, for the endings he hasn't had
		if list("all").size() >= ALL.size() * 4: return
		box()["round"] = num("round") + 1
		l = order().filter(func(k: String) -> bool: return range(4).any(func(e: int) -> bool: return "%s:%d" % [k, e] not in list("all") and (e < 2 or e == 2 + why(k))))
		if l.is_empty(): return
		var old: Dictionary = ends()
		box()["ends_were"] = old.size()
	if Seasons.at() > 2.5 or Seasons.at() < 0.15 or RealDays.today() == "christmas": l.erase("snow") # nobody would look twice, with snow on the ground or on the way
	if not Cases.find("line").is_empty() and Cases.is_open("line") and int(G.cases.get("line", 0)) >= 0: l.erase("line") # there's a case about another one, across the street
	if l.is_empty():
		box()["due"] = G.seconds + REST
		return
	begin(l[0])


static func _over() -> void:
	box()["now"] = ""
	box()["due"] = G.seconds + REST


## He never came. It sorted itself out, and somebody wrote it down.
static func _without_him() -> void:
	var d: Dictionary = ALL[now()]
	if part() < 2:
		Astir.note("%s's still there, Norbert. Everybody's been to see it but you." % d.name)
		_answer(0)
	else: _end()


static func _answer(i: int) -> void:
	if part() == 0: box()["a"] = i
	else: box()["e"] = i if i < 2 else 2 + why(now())
	box()["done"] = true
	box()["due"] = G.seconds + LATER


static func _end() -> void:
	var id := now()
	var e := clampi(num("e"), 0, 3)
	ends()[id] = e
	if "%s:%d" % [id, e] not in list("all"): list("all").append("%s:%d" % [id, e])
	list("tell").append("%s:%d" % [id, e])
	box()["done"] = true
	box()["due"] = G.seconds # the next step puts it away
	_put = "" # and what's left of it goes out in its place


# ================================================================ what's in the street

static func people(p: Place) -> void:
	if p.key != "pudding": return
	_put = ""
	var g := Game.me
	if g and on() and g.story and not g.story.now.get("no_cases", false): _furnish(g, p)


## What ought to be out there: what's going on, and what's left of what was.
static func want() -> Dictionary:
	var d := {}
	for id: String in ends(): d["go_was_" + id] = {"id": id, "o": {"n": 2, "e": int(ends()[id])}}
	var id := now()
	if id == "": return d
	d.erase("go_was_" + id)
	d["go_it"] = {"id": id, "o": {"n": part(), "a": num("a"), "e": num("e")}}
	if part() == 1 and not box().get("done", false): for i in 2: if i not in list("found") and float(i) not in list("found"): d["go_clue%d" % i] = {"id": id, "o": {"i": i}}
	return d


static func _spot(id: String, i: int) -> Array: return SPOTS[ALL[id].near[why(id)][i]]


## Where the clues he hasn't got are, in his words.
static func _look() -> String:
	var l := range(2).filter(func(i: int) -> bool: return i not in list("found") and float(i) not in list("found")).map(func(i: int) -> String: return _spot(now(), i)[2])
	return "There's something %s." % " and something ".join(l) if not l.is_empty() else ""


static func _furnish(g: Game, p: Place = null) -> void:
	var first := p != null
	if p == null: p = g.place
	var w := want()
	var key := str(w)
	if _put == key: return
	var all := true
	var up: Array[Node3D] = [] # what's new
	for t: String in p.things.keys(): # away with what's old, if he isn't looking
		if not (t.begins_with("go_was_") or t.begins_with("go_clue") or t == "go_it"): continue
		if w.has(t) and p.things[t].get("go", "") == str(w[t]): continue
		if not first and not _unseen(g, p, p.things[t].at) and not t.begins_with("go_clue"):
			all = false
			w.erase(t)
			continue
		p.remove(t)
		if t == "go_it": _crowd(p, 0)
	for t: String in w:
		if p.things.has(t): continue
		var d: Dictionary = ALL[w[t].id]
		var at := Vector3(d.at[0], 0, d.at[1])
		var o: Dictionary = w[t].o
		if t.begins_with("go_clue"):
			var q: Array = _spot(w[t].id, int(o.i))
			at = p.nearest_free(Vector3(q[0], 0, q[1]))
			p.put("go_clue", at.x, at.z, 24.0 + int(o.i) * 130.0, o, {"id": t, "name": d.clues[why(w[t].id)][o.i][0], "reach": 1.6, "free": true})
		else:
			if not first and not _unseen(g, p, at):
				all = false
				continue
			p.put(d.prop, at.x, at.z, 0.0, o, {"id": t, "name": d.name, "reach": 2.3 if w[t].id == "knit" else 1.9, "free": true})
			if t == "go_it" and o.n < 2: _crowd(p, int(d.get("crowd", 0)) * (1 + int(o.n)))
		p.things[t]["go"] = str(w[t])
		up.append(p.things[t].node)
	if all: _put = key
	if not first: for n in up: p._note_writing(n) # and if he's indoors, he can't read the new signs through the wall


static func _unseen(g: Game, p: Place, at: Vector3) -> bool: return g.robot or at.distance_to(g.norb.position) > 15.0 or not p.seen(at)


## What each of them looks like. There are never more than ten, and tests/ahead.gd has them made beforehand.
static func waiting(i: int) -> Dictionary:
	return {"skin": ["e0b090", "8a5a3c", "c08a68", "f0c8a8"][i % 4], "hair": ["3a2a20", "d8d4d0", "a86a3a", "1c1a1e", "c8a050"][i % 5], "hair_style": ["bun", "short", "long"][i % 3], "top": ["3a7ab8", "e8b83a", "5aa06a", "b86a9a", "d8703a", "7a8a9a"][i % 6], "legs": ["4a4a5a", "6a5a4a", "3a4a6a"][i % 3], "tall": [1.0, 0.92, 1.06, 0.97][i % 4]}


## The people in the line. They're not there to talk to: he's asked them, and they said to wait.
static func _crowd(p: Place, n: int) -> void:
	for c: Node in p.get_children(): if c.has_meta("go_line"): c.queue_free()
	for i in n:
		var w := Person.make("Somebody Waiting", waiting(i))
		w.set_meta("go_line", true)
		p.add_child(w)
		w.position = Vector3(ALL.line.at[0] - 0.9 - i * 0.9, 0, ALL.line.at[1])
		w.turn(PI / 2, true)
		w.pose = ["stand", "bored", "stand", "stand"][i % 4]


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("go_"): return false
	var n := int(o.get("n", 0))
	var e := int(o.get("e", 0)) if n == 2 else -1
	var a := int(o.get("a", 0))
	var post := func(x: float, z: float, words: String, w := 1.0, h := 0.5, px := 0.16, c := "f0e8d0", tc := "3a2a20") -> void:
		m.box(Vector3(x, 0.45, z), Vector3(0.07, 0.9, 0.07), Color("6a5238"))
		m.box(Vector3(x, 0.9 + h / 2, z), Vector3(w, h, 0.06), Color(c))
		m.say(Vector3(x, 0.9 + h / 2, z + 0.04), Vector3.ZERO, words, px, Color(tc))
	var cone := func(x: float, z: float) -> void:
		m.box(Vector3(x, 0.02, z), Vector3(0.34, 0.04, 0.34), Color("2a2a2e")).cyl(Vector3(x, 0.04, z), 0.13, 0.03, 0.46, Color("e8702a")).cyl(Vector3(x, 0.2, z), 0.1, 0.075, 0.1, Color("f4f0e6"))
	match kind:
		"go_clue":
			m.box(Vector3(0, 0.03, 0), Vector3(0.36, 0.04, 0.3), Color("e8d8b0")).box(Vector3(0.1, 0.07, 0.04), Vector3(0.22, 0.05, 0.2), Color("b08a5a")).ball(Vector3(-0.1, 0.1, -0.03), Vector3(0.06, 0.06, 0.06), Color("8a6ad8"), 0, 0.6)
		"go_hole":
			if e == 0: m.cyl(Vector3(0, 0, 0), 0.95, 0.85, 0.05, Color("7a5a3a"), 12, 0, 18)
			else:
				m.cyl(Vector3(0, 0, 0), 1.05, 0.95, 0.05, Color("6a4e34"), 12, 0, 20).cyl(Vector3(0, 0.05, 0), 0.8, 0.8, 0.012, Color("08070a"), 0, 0, 20)
			if n == 0 or n == 1 and a == 0: m.ball(Vector3(0.95, 0.08, 0.2), Vector3(0.09, 0.07, 0.08), Color("8a8478"))
			if n == 1 and a == 1: for i in 4: cone.call(cos(i * PI / 2 + 0.6) * 1.15, sin(i * PI / 2 + 0.6) * 1.15)
			if e == 0: post.call(0.0, -0.7, "HOLE.\nIT WAS HERE.")
			if e == 1:
				for i in 8: m.cyl(Vector3(cos(i * PI / 4) * 1.1, 0, sin(i * PI / 4) * 1.1), 0.035, 0.035, 0.8, Color("c8b060"))
				for i in 8: m.bar(Vector3(cos(i * PI / 4) * 1.1, 0.78, sin(i * PI / 4) * 1.1), Vector3(cos((i + 1) * PI / 4) * 1.1, 0.78, sin((i + 1) * PI / 4) * 1.1), 0.025, Color("c8b060"))
				post.call(0.0, -1.35, "MIND", 0.7, 0.35, 0.2)
			if e == 2:
				m.at(Vector3(0, 0.1, -0.75), Vector3(-65, 0, 0)).box(Vector3(0, 0.06, 0.6), Vector3(1.3, 0.07, 1.2), Color("8a5a3a"), 1).at()
				m.box(Vector3(0, 0.07, 1.15), Vector3(0.8, 0.03, 0.4), Color("9a7a4a")).say(Vector3(0, 0.1, 1.15), Vector3(-90, 0, 0), "DOWN", 0.16, Color("3a2a20"))
				m.ball(Vector3(0.0, 0.12, 0.1), Vector3(0.12, 0.08, 0.12), Color("ffd890"), 0, 1.8)
			if e == 3:
				m.at(Vector3(0, 0.55, -0.55), Vector3(38, 0, 0)).box(Vector3.ZERO, Vector3(0.6, 0.04, 1.6), Color("d84a4a")).box(Vector3(0.32, 0.07, 0), Vector3(0.05, 0.16, 1.6), Color("e8b83a")).box(Vector3(-0.32, 0.07, 0), Vector3(0.05, 0.16, 1.6), Color("e8b83a")).at()
				m.box(Vector3(0, 0.5, -1.25), Vector3(0.6, 1.0, 0.08), Color("4a7ab8"))
		"go_door":
			for x: float in [-0.56, 0.56]: m.box(Vector3(x, 1.08, 0), Vector3(0.12, 2.16, 0.16), Color("e8e0d0"))
			m.box(Vector3(0, 2.2, 0), Vector3(1.24, 0.12, 0.18), Color("e8e0d0"))
			var open := e in [1, 3]
			m.at(Vector3(-0.5, 0, 0), Vector3(0, -70 if open else 0, 0))
			m.box(Vector3(0.5, 1.07, 0), Vector3(1.0, 2.12, 0.07), Color("b83a34"))
			for y: float in [0.6, 1.5]: m.box(Vector3(0.5, y, 0.04), Vector3(0.66, 0.6, 0.02), Color("a02e2a"))
			m.ball(Vector3(0.88, 1.02, 0.08), Vector3(0.05, 0.05, 0.05), Color("e8c050"), 0, 0.3).at()
			if n == 1: m.box(Vector3(0.2, 0.05, 0.4), Vector3(0.5, 0.05, 0.3), Color("f0e8d0")).ball(Vector3(0.68, 1.2, 0.1), Vector3(0.04, 0.04, 0.03), Color("f0f0e0"), 0, 0.8)
			if e == 0: m.box(Vector3(0.3, 1.0, 0.08), Vector3(0.16, 0.2, 0.08), Color("c8a040"))
			if e == 1: m.box(Vector3(-0.1, 0.08, 0.9), Vector3(0.24, 0.14, 0.12), Color("a8503a"))
			if e == 2:
				m.box(Vector3(0, 0.02, 0.8), Vector3(1.1, 0.03, 0.7), Color("8a7a4a")).box(Vector3(0, 0.42, 0.75), Vector3(0.45, 0.06, 0.45), Color("a87a4a")).box(Vector3(0, 0.75, 0.54), Vector3(0.45, 0.6, 0.05), Color("a87a4a"))
				for q: Vector2 in [Vector2(-0.19, 0.56), Vector2(0.19, 0.56), Vector2(-0.19, 0.94), Vector2(0.19, 0.94)]: m.box(Vector3(q.x, 0.2, q.y), Vector3(0.05, 0.4, 0.05), Color("8a6038"))
		"go_pie":
			m.box(Vector3(0, 0.38, 0), Vector3(0.9, 0.05, 0.6), Color("a88458"), 1)
			for q: Vector2 in [Vector2(-0.38, -0.23), Vector2(0.38, -0.23), Vector2(-0.38, 0.23), Vector2(0.38, 0.23)]: m.box(Vector3(q.x, 0.18, q.y), Vector3(0.06, 0.36, 0.06), Color("8a6a44"))
			var pies: Array = [[0.0, 0.0]] if n == 0 else [[-0.26, 0.0], [0.24, 0.12], [0.08, -0.14]] if n == 1 else []
			for q: Array in pies: m.cyl(Vector3(q[0], 0.41, q[1]), 0.13, 0.17, 0.05, Color("b8bcc0"), 0, 0, 14).cyl(Vector3(q[0], 0.455, q[1]), 0.155, 0.12, 0.04, Color("d8a050"), 0, 0, 14)
			if n < 2: m.at(Vector3(0.32, 0.5, -0.12), Vector3(-20, 0, 0)).box(Vector3.ZERO, Vector3(0.24, 0.16, 0.01), Color("fff6dc")).say(Vector3(0, 0, 0.01), Vector3.ZERO, "SORRY", 0.06, Color("a83a30")).at()
			if e == 0: m.box(Vector3(0, 0.44, 0.05), Vector3(0.5, 0.05, 0.3), Color("c8a040")).say(Vector3(0, 0.47, 0.05), Vector3(-90, 0, 0), "HERE SAT NORBERT,\nWHO WAS SORRY", 0.05, Color("3a2a20"))
			if e == 1: for i in 12: m.at(Vector3(-0.36 + (i % 4) * 0.24, 0.415 + i * 0.002, -0.18 + (i / 4) * 0.18), Vector3(0, i * 47, 0)).box(Vector3.ZERO, Vector3(0.17, 0.006, 0.13), [Color("fff6dc"), Color("f4e08a"), Color("cfe4f0"), Color("f4d4dc")][i % 4]).at()
			if e == 2: m.cyl(Vector3(0, 0.41, 0), 0.13, 0.17, 0.05, Color("b8bcc0"), 0, 0, 14).cyl(Vector3(0, 0.45, 0), 0.14, 0.14, 0.012, Color("8a9098"), 0, 0, 14)
			if e == 3:
				for x: float in [-0.3, 0.3]: m.cyl(Vector3(x, 0.41, 0.05), 0.045, 0.055, 0.1, Color("e8e4da") if x < 0 else Color("a8c8d8"))
				m.box(Vector3(0, 0.43, 0), Vector3(0.24, 0.04, 0.3), Color("7a3a4a"))
		"go_rope":
			for x: float in [-0.5, 0.5]: m.cyl(Vector3(x, 0, 0.5), 0.13, 0.1, 0.04, Color("8a7a4a")).cyl(Vector3(x, 0, 0.5), 0.03, 0.03, 0.9, Color("d8b850")).ball(Vector3(x, 0.93, 0.5), Vector3(0.06, 0.06, 0.06), Color("e8c860"))
			m.bar(Vector3(-0.5, 0.82, 0.5), Vector3(0, 0.62, 0.5), 0.03, Color("a83040")).bar(Vector3(0, 0.62, 0.5), Vector3(0.5, 0.82, 0.5), 0.03, Color("a83040"))
			if e == 0 or e == 1: post.call(-0.4 if e == 1 else 0.0, -0.4, "LINE STARTS\nHERE", 0.9, 0.44, 0.13)
			if e == 1: post.call(0.8, -0.4, "NO, HERE", 0.8, 0.34, 0.13)
			if e == 2: post.call(0.0, -0.4, "ON THIS SPOT,\nNOTHING HAPPENED,\nFOR A WEEK", 1.25, 0.6, 0.11, "8a5a3a", "ffe8b0")
			if e == 3: m.box(Vector3(0, 0.42, -0.3), Vector3(1.5, 0.07, 0.45), Color("7a5a3a"), 1).box(Vector3(0, 0.75, -0.5), Vector3(1.5, 0.4, 0.06), Color("7a5a3a"), 1).box(Vector3(-0.6, 0.2, -0.3), Vector3(0.08, 0.4, 0.4), Color("3a3a40")).box(Vector3(0.6, 0.2, -0.3), Vector3(0.08, 0.4, 0.4), Color("3a3a40")).say(Vector3(0, 0.76, -0.46), Vector3.ZERO, "PETERSON   PETERSON", 0.1, Color("ffe8b0"))
		"go_no":
			m.cyl(Vector3.ZERO, 0.05, 0.05, 2.5, Color("9a9ea4"))
			var plate := func(y: float, words: String, h: float, w: float, px: float, c: Color) -> void: m.box(Vector3(0, y, 0.06), Vector3(w, h, 0.04), c).say(Vector3(0, y, 0.09), Vector3.ZERO, words, px, Color("f8f4ea"))
			var red := Color("b83a34")
			if e == 0: m.box(Vector3(0, 2.1, -0.06), Vector3(0.95, 0.6, 0.04), red)
			elif e == 2: plate.call(2.05, "SLOW\n(ALSO: PIE? YES.)", 0.7, 1.25, 0.14, Color("c8782a"))
			else: plate.call(2.1, "NO", 0.6, 0.95, 0.42, red)
			if n == 1: plate.call(1.55, "WELL, ALL RIGHT" if a == 0 else "BECAUSE", 0.32, 1.25 if a == 0 else 0.95, 0.14, Color("3a6a4a"))
			if e == 1: plate.call(1.5, "YES?", 0.5, 0.95, 0.3, Color("3a7a4a"))
			if e == 3: plate.call(1.65, "thank you", 0.2, 0.6, 0.1, Color("8a5a4a"))
		"go_scarf": # it's put down in front of the statue, and he's 1.8 behind it
			var z := -1.8
			var wool: Color = [Color("c83a4a"), Color("c83a4a"), Color("4a7ab8")][mini(n, 2)]
			if n < 2 or e in [1, 3]:
				m.cyl(Vector3(0, 2.42, z), 0.27, 0.23, 0.17, wool, 10, 0, 14).box(Vector3(0.12, 2.12, z + 0.26), Vector3(0.17, 0.62, 0.06), wool, 10)
				m.say(Vector3(0.12, 1.95, z + 0.3), Vector3.ZERO, "P" if e != 3 else "R\n+\nW", 0.14, Color("fff0d0"))
			if n == 1 and a == 0 or e == 2: m.soft(Vector3(0, 2.05, z), Vector3(0.72, 0.8, 0.5), 0.13, Color("6a5a9a") if e != 2 else Color("6aa06a"), 10)
			if e == 2: for x: float in [-0.42, 0.42]: m.bar(Vector3(x * 0.7, 1.95, z + 0.1), Vector3(x * 1.5, 1.4, z + 0.3), 0.08, Color("6aa06a"), 10)
			if n == 1 and a == 1: m.cyl(Vector3(0, 3.12, z), 0.21, 0.08, 0.2, wool, 10).ball(Vector3(0, 3.36, z), Vector3(0.08, 0.08, 0.08), Color("fff0d0")).ball(Vector3(0.55, 2.92, z + 0.36), Vector3(0.12, 0.12, 0.12), wool, 10)
			if e == 0: m.cyl(Vector3(0, 3.12, z), 0.34, 0.34, 0.025, Color("3a3030")).cyl(Vector3(0, 3.14, z), 0.19, 0.16, 0.16, Color("3a3030"))
			m.box(Vector3(0.45, 0.1, 0.0), Vector3(0.34, 0.2, 0.26), Color("a8845a"), 1).ball(Vector3(0.4, 0.24, 0.0), Vector3(0.1, 0.1, 0.1), wool, 10).ball(Vector3(0.52, 0.23, 0.05), Vector3(0.09, 0.09, 0.09), Color("e8d8a0"), 10)
		"go_phone":
			m.box(Vector3(0, 0.55, 0), Vector3(0.12, 1.1, 0.12), Color("7a7e86")).box(Vector3(0, 1.45, -0.12), Vector3(0.8, 0.95, 0.06), Color("3a5a8a"))
			for x: float in [-0.39, 0.39]: m.box(Vector3(x, 1.45, 0.05), Vector3(0.04, 0.95, 0.36), Color("4a6a9a"))
			m.box(Vector3(0, 1.98, 0.05), Vector3(0.86, 0.16, 0.42), Color("2a4a7a"), 0, 0.2).say(Vector3(0, 1.98, 0.27), Vector3.ZERO, "PHONE", 0.13, Color("fff6dc"))
			m.box(Vector3(0.04, 1.42, 0.02), Vector3(0.36, 0.56, 0.2), Color("1e2026")).box(Vector3(0.1, 1.48, 0.13), Vector3(0.16, 0.2, 0.02), Color("b8bcc4"))
			if e == 0: m.bar(Vector3(-0.2, 1.3, 0.08), Vector3(-0.2, 0.75, 0.2), 0.014, Color("9a9ea4")).box(Vector3(-0.2, 0.68, 0.2), Vector3(0.07, 0.26, 0.07), Color("0e0e12"))
			else: m.box(Vector3(-0.21, 1.46, 0.08), Vector3(0.08, 0.4, 0.09), Color("0e0e12"))
			if n < 2: m.ball(Vector3(0, 2.12, 0.05), Vector3(0.07, 0.07, 0.07), Color("ffb040"), 0, 2.2)
			if e == 1: m.box(Vector3(0.0, 1.14, 0.12), Vector3(0.34, 0.07, 0.24), Color("d8d0c0")).ball(Vector3(0.12, 1.18, 0.2), Vector3(0.025, 0.02, 0.025), Color("ff3a2a"), 0, 2.0)
			if e == 2: m.box(Vector3(0.04, 1.78, 0.03), Vector3(0.5, 0.13, 0.2), Color("f4c8d8")).say(Vector3(0.04, 1.78, 0.14), Vector3.ZERO, "PRESS FOR MOM", 0.055, Color("8a2a4a"))
			if e == 3: m.box(Vector3(0.0, 0.12, 0.35), Vector3(0.6, 0.24, 0.6), Color("e8dcc0")).say(Vector3(0, 0.25, 0.35), Vector3(-90, 0, 0), "PIZZA", 0.15, Color("b83a30"))
		"go_egg":
			for i in 14: m.bar(Vector3(cos(i * 0.45) * 0.62, 0.04 + (i % 3) * 0.05, sin(i * 0.45) * 0.62), Vector3(cos(i * 0.45 + 0.9) * 0.68, 0.1 + (i % 2) * 0.07, sin(i * 0.45 + 0.9) * 0.68), 0.045, [Color("b8985a"), Color("a88448"), Color("c8a868")][i % 3])
			var shell := Color("f2ead6")
			if n < 2 or e in [1, 3]:
				m.ball(Vector3(0, 0.62, 0), Vector3(0.5, 0.64, 0.5), shell, 0, 0, 12, 18)
				for i in 9: m.ball(Vector3(cos(i * 2.4) * 0.4, 0.45 + (i % 4) * 0.13, absf(sin(i * 2.4)) * 0.4), Vector3(0.05, 0.05, 0.05), Color("c8a884"))
			if n == 1 and a == 1: for x: float in [-0.15, 0.15]: m.ball(Vector3(x, 0.8, 0.46), Vector3(0.05, 0.07, 0.03), Color("1c1a1e"))
			if n == 1 and a == 1: m.box(Vector3(0, 0.6, 0.5), Vector3(0.18, 0.03, 0.03), Color("1c1a1e"))
			if e == 0: m.cyl(Vector3(0, 0.06, 0), 0.3, 0.5, 0.42, shell, 0, 0, 16).cyl(Vector3(0, 0.47, 0), 0.44, 0.44, 0.012, Color("b8ac94"), 0, 0, 16)
			if e == 1: post.call(0.9, 0.0, "SIGN UP\nTUES: NORB", 0.7, 0.45, 0.11)
			if e == 2: post.call(0.0, 0.0, "ON THIS SPOT, AN EGG.\nFORTY FOUR YEARS LATE.", 1.5, 0.5, 0.12, "3a5a8a", "fff0c0")
			if e == 3: m.box(Vector3(0, 0.42, 0.46), Vector3(0.28, 0.42, 0.06), Color("b83a34")).ball(Vector3(0.08, 0.42, 0.51), Vector3(0.025, 0.025, 0.025), Color("e8c050")).box(Vector3(0, 0.88, 0.42), Vector3(0.22, 0.17, 0.05), Color("ffe08a"), 0, 0.9).box(Vector3(0, 0.76, 0.5), Vector3(0.3, 0.07, 0.1), Color("8a5a3a"))
		"go_clock":
			m.box(Vector3(0, 0.2, 0), Vector3(0.62, 0.4, 0.42), Color("6a4028"), 1).box(Vector3(0, 0.95, 0), Vector3(0.44, 1.2, 0.32), Color("7a4a2e"), 1).box(Vector3(0, 1.78, 0), Vector3(0.62, 0.56, 0.42), Color("6a4028"), 1).box(Vector3(0, 2.1, 0), Vector3(0.7, 0.08, 0.48), Color("5a3420"))
			m.box(Vector3(0, 0.95, 0.165), Vector3(0.28, 0.95, 0.01), Color("2a1c14")).bar(Vector3(0, 1.38, 0.18), Vector3(0.05, 0.72, 0.18), 0.012, Color("d8b850")).ball(Vector3(0.05, 0.68, 0.18), Vector3(0.08, 0.08, 0.02), Color("e8c860"), 0, 0.3)
			m.at(Vector3(0, 1.78, 0.215), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.22, 0.22, 0.015, Color("f8f2e0"), 0, 0, 20).at()
			var hr := PI / 2 if e == 0 else PI / 2 - TAU * (4.0 if e != 1 else 2.0) / 12.0
			m.bar(Vector3(0, 1.78, 0.24), Vector3(cos(hr) * 0.11, 1.78 + sin(hr) * 0.11, 0.24), 0.014, Color("1c1a1e")).bar(Vector3(0, 1.78, 0.24), Vector3(0, 1.95, 0.24), 0.01, Color("1c1a1e"))
			if n == 1: m.box(Vector3(0.0, 0.44, 0.24), Vector3(0.5, 0.16, 0.02), Color("fff6dc")).say(Vector3(0, 0.44, 0.255), Vector3.ZERO, "IT'S RIGHT" if a == 1 else "LEAVE IT", 0.08, Color("a83a30"))
			if e == 1: m.cyl(Vector3(0.65, 0, 0.1), 0.2, 0.2, 0.26, Color("c83a36"), 0, 0, 16).cyl(Vector3(0.65, 0.26, 0.1), 0.2, 0.2, 0.02, Color("f0ece0"), 0, 0, 16)
			if e == 2: post.call(0.75, 0.0, "QUIET HOUR\n4 TO 5\nALSO 5 TO 6", 0.9, 0.55, 0.12)
			if e == 3: m.cyl(Vector3(0, 2.13, 0), 0.16, 0.0, 0.36, Color("e86a9a"), 0, 0, 12).ball(Vector3(0, 2.5, 0), Vector3(0.05, 0.05, 0.05), Color("ffe04a"), 0, 0.5)
		"go_couch":
			var cloth := Color("6a8a5a")
			var turned := e == 1
			m.at(Vector3.ZERO, Vector3(0, 180 if turned else 0, 0))
			if e != 2:
				m.box(Vector3(0, 0.26, 0), Vector3(2.1, 0.32, 0.8), cloth.darkened(0.15), 10).box(Vector3(0, 0.66, -0.34), Vector3(2.1, 0.7, 0.2), cloth, 10)
				for x: float in [-1.0, 1.0]: m.box(Vector3(x, 0.45, 0.02), Vector3(0.2, 0.5, 0.82), cloth.darkened(0.08), 10)
				for x: float in [-0.44, 0.44]: m.box(Vector3(x, 0.47, 0.06), Vector3(0.84, 0.12, 0.62), cloth.lightened(0.1), 10)
				if n > 0: m.box(Vector3(-0.68, 0.68, -0.12), Vector3(0.36, 0.34, 0.12), Color("c86a4a"), 10)
			m.at()
			if n == 1 and a == 1:
				m.box(Vector3(0, 0.015, 0.7), Vector3(1.9, 0.02, 0.9), Color("a8483a")).box(Vector3(0, 0.32, 0.75), Vector3(0.8, 0.05, 0.4), Color("8a6240"), 1)
				for x: float in [-0.35, 0.35]: m.box(Vector3(x, 0.16, 0.75), Vector3(0.05, 0.3, 0.34), Color("6a4a30"))
				m.cyl(Vector3(1.35, 0, -0.1), 0.14, 0.12, 0.04, Color("3a3a40")).cyl(Vector3(1.35, 0.04, -0.1), 0.02, 0.02, 1.35, Color("b8a060")).cyl(Vector3(1.35, 1.36, -0.1), 0.24, 0.14, 0.3, Color("ffe8b0"), 0, 1.0, 14)
			if n == 1 and a == 0: for i in 6: m.box(Vector3(-0.7 + i * 0.27, 0.04, 0.66 + (i % 2) * 0.16), Vector3(0.08, 0.04, 0.22), Color("26262c"))
			if e == 2:
				m.cyl(Vector3.ZERO, 0.28, 0.24, 0.08, Color("4a4a50")).cyl(Vector3(0, 0.08, 0), 0.05, 0.05, 0.7, Color("b8a060")).box(Vector3(0, 0.86, 0), Vector3(0.55, 0.16, 0.5), cloth.lightened(0.1), 10)
				m.box(Vector3(0, 0.55, 0.12), Vector3(0.9, 0.26, 0.03), Color("fff6dc")).say(Vector3(0, 0.55, 0.14), Vector3.ZERO, "7 FEET 2\nNEVER FORGET", 0.09, Color("3a2a20"))
			if e == 3: post.call(1.45, 0.0, "BRAD'S COUCH.\nSIT DOWN.\nCALL YOUR MOTHER.", 1.15, 0.55, 0.11)
		"go_snow":
			var ice := Color("f2f6fa") if e != 3 else Color("d8d8d2")
			if e != 1:
				m.ball(Vector3(0, 0.42, 0), Vector3(0.5, 0.45, 0.5), ice, 0, 0, 10, 16).ball(Vector3(0, 1.05, 0), Vector3(0.36, 0.34, 0.36), ice, 0, 0, 10, 16).ball(Vector3(0, 1.52, 0), Vector3(0.25, 0.25, 0.25), ice, 0, 0, 10, 16)
				for x: float in [-0.09, 0.09]: m.ball(Vector3(x, 1.58, 0.22), Vector3(0.032, 0.032, 0.02), Color("1c1a1e"))
				m.bar(Vector3(0, 1.51, 0.22), Vector3(0.03, 1.49, 0.46), 0.03, Color("f08a2a"))
				for y: float in [0.95, 1.1, 1.24]: m.ball(Vector3(0, y, 0.34 - (y - 0.95) * 0.12), Vector3(0.032, 0.032, 0.02), Color("1c1a1e"))
				for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.32, 1.12, 0), Vector3(x * 0.78, 1.38, 0.08), 0.022, Color("6a4a30"))
			if n == 1 and a == 0 or n == 2 and e in [0, 2]: m.cyl(Vector3(0, 1.7, 0), 0.32, 0.32, 0.025, Color("3a3030")).cyl(Vector3(0, 1.72, 0), 0.19, 0.16, 0.18, Color("3a3030"))
			if n == 1 and a == 0: m.cyl(Vector3(0, 1.26, 0), 0.27, 0.23, 0.12, Color("c83a4a"), 10, 0, 14).soft(Vector3(0, 1.0, 0), Vector3(0.82, 0.42, 0.8), 0.14, Color("4a6a9a"), 10)
			if n == 1 and a == 1: for i in 3: m.ball(Vector3(-0.3 + i * 0.28, 0.02, 0.8 + i * 0.16), Vector3(0.12, 0.015, 0.09), Color("dcecf4"))
			if e == 0: # she's potato
				m.ball(Vector3(1.05, 0.34, 0.1), Vector3(0.42, 0.36, 0.42), Color("f0dca0"), 0, 0, 10, 16).ball(Vector3(1.05, 0.84, 0.1), Vector3(0.3, 0.28, 0.3), Color("f0dca0"), 0, 0, 10, 16).ball(Vector3(1.05, 1.22, 0.1), Vector3(0.2, 0.2, 0.2), Color("f0dca0"), 0, 0, 10, 16)
				for x: float in [-0.07, 0.07]: m.ball(Vector3(1.05 + x, 1.26, 0.28), Vector3(0.026, 0.026, 0.02), Color("4a8a3a"))
				m.box(Vector3(1.05, 1.41, 0.1), Vector3(0.14, 0.05, 0.14), Color("ffe060"))
			if e == 1:
				m.cyl(Vector3.ZERO, 0.6, 0.56, 0.015, Color("a8cfe4"), 0, 0, 18).bar(Vector3(-0.1, 0.05, 0.1), Vector3(0.16, 0.05, 0.18), 0.035, Color("f08a2a"))
				for i in 8: m.box(Vector3(cos(i * PI / 4) * 0.85, 0.15, sin(i * PI / 4) * 0.85), Vector3(0.05, 0.3, 0.05), Color("f4f0e6"))
				for i in 8: m.bar(Vector3(cos(i * PI / 4) * 0.85, 0.22, sin(i * PI / 4) * 0.85), Vector3(cos((i + 1) * PI / 4) * 0.85, 0.22, sin((i + 1) * PI / 4) * 0.85), 0.018, Color("f4f0e6"))
			if e == 2:
				m.box(Vector3(0.18, 1.16, 0.33), Vector3(0.24, 0.12, 0.02), Color("fff6dc")).say(Vector3(0.18, 1.16, 0.345), Vector3.ZERO, "FROSTY", 0.055, Color("2a5a9a"))
				m.bar(Vector3(0.4, 0.03, 0.2), Vector3(1.3, 0.03, 0.5), 0.02, Color("f07a2a")).box(Vector3(-0.85, 0.2, 0.2), Vector3(0.42, 0.4, 0.34), Color("3a6ab8")).say(Vector3(-0.85, 0.22, 0.38), Vector3.ZERO, "SALE", 0.13, Color("ffe04a"))
			if e == 3: m.ball(Vector3(0, 1.84, 0), Vector3(0.12, 0.09, 0.17), Color("1e1e26")).ball(Vector3(0.0, 1.93, 0.13), Vector3(0.07, 0.07, 0.07), Color("1e1e26")).bar(Vector3(0, 1.93, 0.18), Vector3(0, 1.91, 0.27), 0.018, Color("d8a040"))
		"go_lost":
			m.box(Vector3(0, 0.95, 0), Vector3(0.1, 1.9, 0.1), Color("6a5238"), 1)
			m.box(Vector3(0, 1.5, 0.06), Vector3(0.78, 1.0, 0.03), Color("fff8e4"))
			m.say(Vector3(0, 1.88, 0.08), Vector3.ZERO, "FOUND" if e in [2, 3] else "MISSING", 0.17, Color("2a7a4a") if e in [2, 3] else Color("b83a30"))
			m.box(Vector3(0, 1.53, 0.08), Vector3(0.44, 0.42, 0.01), Color("a8c0c8"))
			if e == 2: m.ball(Vector3(0, 1.5, 0.09), Vector3(0.1, 0.15, 0.02), Color("4ab85a")).ball(Vector3(0.02, 1.64, 0.09), Vector3(0.07, 0.07, 0.02), Color("5ac86a")).ball(Vector3(0.09, 1.63, 0.09), Vector3(0.03, 0.03, 0.02), Color("f0a030"))
			else:
				m.ball(Vector3(0, 1.52, 0.09), Vector3(0.11, 0.13, 0.02), Color("f0c8a8")).box(Vector3(0, 1.36, 0.09), Vector3(0.28, 0.08, 0.02), Color("4a3a5a"))
				if e != 3: m.box(Vector3(0, 1.45, 0.1), Vector3(0.16, 0.08, 0.02), Color("5a3a24")).box(Vector3(0, 1.63, 0.1), Vector3(0.34, 0.03, 0.02), Color("3a3030")).box(Vector3(0, 1.68, 0.1), Vector3(0.2, 0.08, 0.02), Color("3a3030"))
				else: m.ball(Vector3(0, 1.62, 0.09), Vector3(0.12, 0.05, 0.03), Color("6a4028"))
			m.say(Vector3(0, 1.16, 0.08), Vector3.ZERO, "REWARD: $12" if e == 1 else "UNDER THE COATS" if e == 3 else "NORBERT", 0.1 if e != 3 else 0.075, Color("2a2420"))
			if n == 1 and a == 0: m.box(Vector3(0, 0.72, 0.07), Vector3(0.62, 0.36, 0.03), Color("fff0a8")).say(Vector3(0, 0.72, 0.09), Vector3.ZERO, "NOT HIM", 0.13, Color("b83a30"))
			if n == 1 and a == 1: m.box(Vector3(0, 0.72, 0.07), Vector3(0.7, 0.36, 0.03), Color("cfe8ff")).say(Vector3(0, 0.72, 0.09), Vector3.ZERO, "SEARCH PARTY\nMEET HERE", 0.085, Color("2a4a7a"))
			if e == 0: m.box(Vector3(0.52, 1.5, 0.05), Vector3(0.2, 0.42, 0.03), Color("b83a34")).ball(Vector3(0.58, 1.48, 0.075), Vector3(0.015, 0.015, 0.015), Color("e8c050"))
		_: return false
	return true


# ================================================================ using it

static func wants(id: String) -> bool: return id.begins_with("go_clue") or id == "go_it" and not box().get("done", false)


static func verb(id: String) -> String:
	if id.begins_with("go_clue"): return "Have a look"
	if id.begins_with("go_was_"): return "See how it's doing"
	return ALL[now()].look[part()] if id == "go_it" and now() != "" else ""


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("go_") or not s.g.place.things.has(id): return false
	var g := s.g
	if id.begins_with("go_was_"):
		var w := id.substr(7)
		if ends().has(w): g.bark(ALL[w].left[clampi(int(ends()[w]), 0, 3)])
		return true
	if now() == "": return id == "go_it"
	var d: Dictionary = ALL[now()]
	if id.begins_with("go_clue"):
		var i := int(id.substr(7))
		if i not in list("found"): list("found").append(i)
		Sound.play("clue")
		g.place.remove(id)
		await _say(s, [["Norb", d.clues[why(now())][i][1]]])
		if list("found").size() >= 2:
			await _say(s, [["Norb", ["I know what this is. I KNOW what this is.", "Oh. OH. It all fits. It fits like a SMALL SHOE.", "That's both of them. I've got the truth. I'm going to go and stand next to it.", "Of course. I said it on the first day. I said it to a pigeon.", "Well. Now I know. I've got to work out what to do with my face."][d.name.length() % 5]]])
			g.ui.toast(d.name, "You know what's going on now. Go back and say so, %s." % d.where, UI.GREEN)
		else: g.ui.toast("One more thing like that", _look(), UI.AMBER)
		G.save()
		return true
	if box().get("done", false):
		g.bark(Fresh.of(["I've had my say. It's up to the TOWN now.", "Give it time. It's thinking.", "Nothing yet. I'll come back when it's not expecting me.", "No change. I looked at it from the other side, too.", "It's busy. I can tell by how still it is.", "A man told me to come back later. He wasn't even with it."]) if part() < 2 else d.left[clampi(num("e"), 0, 3)])
		return true
	match part():
		0: await _ask(s, d.one, d.ask, d.did)
		1:
			var known := list("found").size() >= 2
			var opts: Array = d.then.duplicate()
			if known: opts += [d.truth[why(now())], "Not yet. I want to stand here a bit."]
			else: opts.append("I'm not SURE yet. I'll look for clues.")
			await _say(s, d.two[clampi(num("a"), 0, 1)] if not box().get("heard", "") == now() else [["Norb", "All right. What are we going to do about you?"]])
			box()["heard"] = now()
			var i := await _choose(s, opts, 2 if known else 0)
			if i == 2 and not known:
				g.ui.toast("What's this about?", _look(), UI.AMBER)
				return true
			if i >= 2 + int(known): return true # not now
			await _say(s, [["Norb", ["Right. That's settled. I'll see how it TAKES it.", "That's my decision. I've made it. It's out there now.", "I've SAID it. Out loud. In a street.", "There. I'd like it noted that I was calm.", "Somebody had to say something. I had the hat for it."][(d.name.length() + i) % 5]]])
			_answer(i)
			if i == 2: g.ui.toast("The truth", "Give it a while, and see what comes of it.", UI.GREEN)
		2:
			var e := clampi(num("e"), 0, 3)
			await _say(s, d.ends[e])
			Sound.play("win")
			var first: bool = "%s:%d" % [now(), e] not in list("all")
			_end()
			if first:
				G.cred += 1
				G.points += 3 if e >= 2 else 1
			g.ui.toast(d.name, ("The truth of it. " if e >= 2 else "") + "%d of %d goings on" % [ends().size(), ALL.size()], UI.GREEN)
			Medals.give(g)
	G.save()
	return true


static func _ask(s: Story, lines: Array, opts: Array, did: Array) -> void:
	await _say(s, lines)
	var i := await _choose(s, opts + ["Leave it, for now."], 0)
	if i < 0 or i > 1: return
	await _say(s, did[i])
	_answer(i)


static func _choose(s: Story, opts: Array, right: int) -> int:
	var g := s.g
	g.lock()
	s.right = right if g.robot else -1
	if g.robot and want_robot >= 0: s.right = want_robot
	var i := await g.ask(opts)
	s.right = -1
	g.hush()
	g.loose()
	return i


static var want_robot := -1 # which one the test picks


## Like Workshop.say. Whoever's in it and in town comes to stand by it, so that they aren't talking from across the road.
static func _say(s: Story, lines: Array) -> void: await Workshop.say(s, lines)


# ================================================================ and what people say about it

static func hello(s: Story, who: String) -> bool:
	if not free_(s.g): return false
	if now() != "" and part() < 2:
		var id := now()
		for i in 2:
			var q: Array = ALL[id].gossip[i]
			if q[0] == who and "%s%d" % [id, i] not in list("said") and (i == 0 or part() == 1 or box().get("seen", false)):
				list("said").append("%s%d" % [id, i])
				await s.g.talk([q, ["Norb", ["I'm LOOKING into it.", "I'm on it. I've been on it since I SAW it.", "Don't touch it. Don't even think at it.", "Leave it with me. I've got a pencil.", "I'm giving it my full attention. It's giving me none."][(id.length() + i) % 5]]])
				return true
	for t: String in list("tell"):
		var id := t.get_slice(":", 0)
		if not ALL.has(id): continue
		var q: Array = ALL[id].after[clampi(int(t.get_slice(":", 1)), 0, 3)]
		if q[0] != who: continue
		list("tell").erase(t)
		await s.g.talk([q])
		return true
	return false


# ================================================================ a test: every one of them, every way it can go

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED goings: " + w)
	var s := g.story
	Pace.sub("on")["goings"] = 1
	Pace.sub("on")["astir"] = 1
	G.cases["line"] = -1 # while that case is open, the line of people is left out
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	box().clear()
	# the order's a different one in every town, and so's the reason
	var orders := {}
	var whys := {}
	var was: int = Astir.seed_()
	for i in 40:
		Astir.box()["seed"] = i * 7919
		orders[str(order())] = 1
		whys[str(ALL.keys().map(func(k: String) -> int: return why(k)))] = 1
	Astir.box()["seed"] = was
	if orders.size() < 35 or whys.size() < 20: bad.call("towns are too much alike: %d orders, %d reasons" % [orders.size(), whys.size()])
	Seasons.hold = 3.5
	for i in 40:
		box()["round"] = i
		_next()
		if now() == "snow": bad.call("there's a mystery snowman, with snow on the ground")
	Seasons.hold = -1.0
	box().clear()
	for id: String in ALL:
		var d: Dictionary = ALL[id]
		if d.ends.size() != 4 or d.left.size() != 4 or d.after.size() != 4: bad.call("%s hasn't got four endings" % id)
		for q: Array in d.gossip + d.after: if q[0] not in Astir.FOLK: bad.call("%s isn't in town to say so" % q[0])
		var had := {}
		for go in 60: # till all four have been seen
			if had.size() == 4: break
			box()["round"] = go
			var e: int = [0, 1, 2 + why(id)][go % 3]
			if had.has(e): continue
			begin(id)
			for part_ in 3:
				G.seconds += 1.0
				step(g)
				if not g.place.things.has("go_it"): return bad.call("%s isn't there, part %d" % [id, part_])
				var at: Vector3 = g.place.things.go_it.at
				var near := g.place.nearest_free(at)
				if part_ == 0 and go == 0 and (g.place.path(g.norb.position, near).is_empty() or near.distance_to(at) > float(g.place.things.go_it.reach)): bad.call("nobody can get to %s" % id)
				if verb("go_it") == "" or not wants("go_it"): bad.call("%s doesn't ask for anything" % id)
				if part_ == 1:
					want_robot = 2
					await use(s, "go_it") # he isn't sure yet
					if box().get("done", false): bad.call("%s let him say what he doesn't know" % id)
					if e >= 2:
						for i in 2:
							if not g.place.things.has("go_clue%d" % i): return bad.call("%s has nothing to find" % id)
							var c: Vector3 = g.place.things["go_clue%d" % i].at
							if g.place.path(g.norb.position, c).is_empty(): bad.call("can't get to what's to be found for %s" % id)
							await use(s, "go_clue%d" % i)
				want_robot = [go % 2, mini(e, 2), 0][part_]
				if part_ < 2 and G.place == "pudding": for who: String in Astir.FOLK: if g.place.folk.has(who): await hello(s, who)
				await use(s, "go_it")
				if not box().get("done", false): return bad.call("%s, part %d, goes on for ever" % [id, part_])
				await use(s, "go_it")
				G.seconds += LATER + 1.0
				step(g)
			want_robot = -1
			if int(ends().get(id, -1)) != e: bad.call("%s ended %s, not %d" % [id, ends().get(id), e])
			step(g)
			if not g.place.things.has("go_was_" + id): bad.call("nothing's left of %s" % id)
			await use(s, "go_was_" + id)
			had[e] = 1
			var told := 0
			for who: String in Astir.FOLK: if await hello(s, who): told += 1
			if told != 1: bad.call("%d people brought up %s" % [told, id])
		if had.size() < 4: bad.call("only %d ways for %s to go" % [had.size(), id])
	if not medal("go_all") or not medal("go_truth"): bad.call("no medal")
	# nobody comes, and it all goes on by itself. And it's all there after a save
	box().clear()
	for i in 200:
		G.seconds += 400.0
		G.extra["goings"] = JSON.parse_string(JSON.stringify(box()))
		if not box().has("due"): box()["due"] = G.seconds
		step(g)
	if ends().size() < ALL.size(): bad.call("it waits for him: only %d" % ends().size())
	print("GOINGS all right")
