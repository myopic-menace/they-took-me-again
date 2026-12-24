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

const NEWS := {"goings": {"when": ["card", 8], "in": "pudding", "say": ["Something's always going on", "Things turn up in this town, and stay a while. What becomes of them depends on ME. That's a lot of PRESSURE."], "c": "c8b0ff"}}
const MEDALS := {"go_all": ["Man About Town", "Eight things went on. I was in the WAY of all of them.", "See how all eight goings on in town turn out."], "go_truth": ["There's Always A Reason", "It's never the reason you'd LIKE.", "Get to the truth of five goings on."]}
const REST := 240.0 # seconds between one thing and the next
const LATER := 170.0 # and between one part and the next
const LONG := 1500.0 # it gets on without him after this
## Where the two things to be found are: x, z.
const SPOTS := [[28.6, 43.4], [40.6, 46.2], [66.8, 45.0], [58.6, 36.8], [84.0, 36.8], [104.6, 43.4], [8.4, 48.8], [24.8, 63.6], [50.0, 63.6], [86.2, 64.2], [100.6, 63.4], [73.4, 47.4]]

const FACTS := ["A hole's the only thing that gets bigger the more you take AWAY from it. Except a pizza BOX.", "Every door's got two sides. Somebody's always on the WRONG one.", "The British are the best in the world at standing in lines. They had an EMPIRE. It was mostly waiting.",
	"The deepest hole anybody ever dug is seven and a half miles. It's nine inches across. They dug the whole way to nothing, and put a LID on it.", "A sign's only a wall that's got OPINIONS.",
	"An ostrich egg's the biggest cell there is. It's ONE cell. I've had apartments described to me as smaller.", "Statues used to be painted. All of them. Bright colors. History was a MINIATURE GOLF COURSE.",
	["pudding", "Sorry's the hardest word. No, it isn't. It's \"Worcestershire\"."], ["pudding", "There used to be two million pay phones in America. Where did they GO? Who's CALLING them?"], ["night", "If something turns up overnight, somebody was UP."]]

const ALL := {
	"hole": {"name": "The Hole", "at": [73.0, 45.0], "prop": "go_hole", "look": ["Look down it", "Look down it", "Look at it"],
		"new": ["There's a hole", "On the grass, across from the library. It wasn't there yesterday."],
		"one": [["Norb", "That's a hole. It's the right SHAPE for a hole."], ["Norb", "There's no dirt. Where's the DIRT? You can't have a hole without a heap. That's CONSERVATION."]],
		"ask": ["Shout down it.", "Put a cone on it."],
		"did": [[["Norb", "HELLO?"], ["Norb", "...It said \"hello\". It said it BETTER than me."]], [["Norb", "There. It's got a hat on. Nobody falls down something with a HAT on."]]],
		"gossip": [["Mrs. Hendershot", "It's four feet across, Norbert. It was three and a half at breakfast. I don't like a hole with AMBITION."], ["Kiran", "I dropped a quarter in. I didn't hear it land. I've been listening since nine, man."]],
		"two": [[["Norb", "People have been shouting down it all DAY. There's a line. Somebody's told it their TROUBLES."], ["Norb", "It says them back to you, a bit slower. That's a hundred dollars an HOUR, in the city."]], [["Norb", "The cone's gone. It's got the cone. It's down there, being SEEN by nobody."], ["Norb", "There are four more cones round it. They don't MATCH. The whole street's been bringing it cones."]]],
		"clues": [[["A bucket of dirt", "It's a bucket of dirt. It's got a label. \"HOLE (REST OF)\". It's in very REGULAR handwriting."], ["A library slip", "\"BASEMENTS, AND HOW TO HAVE ONE.\" It's checked out to a Mr. R. Steve."]],
			[["A very small shovel", "It's a kid's shovel. It's worn right DOWN. That's not play. That's a CAREER."], ["A map, in crayon", "It's a map. It goes: OUR HOUSE, DOWN, DOWN, DOWN, CHINA, LUNCH."]]],
		"then": ["Tell everybody to fill it in.", "Leave it be. It isn't hurting anybody."],
		"truth": ["It's Steve. He wants a BASEMENT.", "It's that kid. He's going to CHINA."],
		"ends": [
			[["Norb", "They've filled it in. The whole street came. With a spoon EACH."], ["Norb", "They've put a little sign up. \"HOLE. IT WAS HERE.\" Nobody'll tell me who cried."]],
			[["Norb", "It's got a rail now. It's got a BENCH. People bring lunch."], ["Norb", "It's the third best thing to do in town. There's a leaflet. It says \"MIND\"."]],
			[["Norb", "He's done it. It's got a hatch, and a lamp. You can hear a radio down there."], ["Regular Steve", "COME DOWN ANY TIME, NORB HUMAN. I HAVE ONE COUCH, AND A MOTHER ON ORDER."], ["Norb", "...He's got it just like MINE. He's even got the DAMP."]],
			[["Norb", "The Sheriff's stopped him at nine feet. He'd packed a sandwich, and a tie."], ["Some Kid", "Is it far?"], ["Norb", "It's all DOWNHILL, kid. That's what they don't tell you."], ["Norb", "He's putting in a slide. That's what you do with a dream. You put a SLIDE in it."]]],
		"left": ["Hole. It was here. I've stood on it. It feels like a floor with a SECRET.", "It's still going down. I asked it how it was. It said \"how it was\".", "Steve's basement. It's got a doormat. It says \"DOWN\".", "It's a slide, into a hole. There's a line of adults."],
		"after": [["Mrs. Hendershot", "I've a line in the log that says \"hole: closed\". I've never felt so in charge, Norbert."], ["Wanda", "I take my break at the hole now, sugar. It's the only one round here that LISTENS."], ["Mom", "That nice Steve asked me how damp a basement ought to be, sweetie. I said, \"Ask my son. He's an expert.\""], ["Sheriff Buckley", "Boy asked me for a passport, son. For a hole. I stamped his hand."]]},
	"door": {"name": "The Door", "at": [19.2, 48.0], "prop": "go_door", "look": ["Try the door", "Try the door", "Look at the door"],
		"new": ["There's a door in the park", "It's by the swings. There's no house on it. There's nothing on it. It's only a door."],
		"one": [["Norb", "It's a door. It's got a frame, and a knob. It hasn't got a BUILDING."], ["Norb", "I've been round the back. It's the back of a door. That's EXACTLY what they'd want me to find."]],
		"ask": ["Knock.", "Go through it."],
		"did": [[["Norb", "..."], ["Norb", "Nobody's in. I could've told you that. I can SEE nobody's in."]], [["Norb", "I'm through. It's the same park. It's the same, but I feel like a GUEST."]]],
		"gossip": [["Mom", "I wiped my feet on it, hon. It's only manners."], ["Dot", "Somebody asked me for the key to it. I charged him a deposit."]],
		"two": [[["Norb", "There's a doorbell on it now. There's a mail slot, and there's MAIL."], ["Norb", "\"To whoever lives at the door.\" It's a gas bill. For the PARK."]], [["Norb", "Everybody's going through it. They walk all the way across the grass, so that they can come IN."], ["Norb", "A lady said \"after you\", and I said \"after YOU\", and we've both missed lunch."]]],
		"clues": [[["A long list", "\"1. DOOR. 2. OTHER THREE WALLS. 3. ROOF (ASK SOMEBODY TALL).\" There's a drawing of a ladder. It's lying DOWN."], ["A receipt", "\"One front door, red. Customer says it's the part he LIKES. Rest of house: customer will think about it.\""]],
			[["A white glove", "It's a white glove. It's got a splinter in it. From feeling for something that wasn't THERE. And then it WAS."], ["A blank note", "It's a letter to a carpenter. There's nothing on it. He's drawn a square, with his HANDS, and somebody's traced round them."]]],
		"then": ["Lock it, and keep the key.", "Prop it open with a brick."],
		"truth": ["It's the man with the ladder. He's building a HOUSE.", "It's the mime's. It's the way out of the BOX."],
		"ends": [
			[["Norb", "It's locked. I've got the key. I've got the key to the PARK."], ["Norb", "There's a man been waiting on the other side since Tuesday. He could walk ROUND. He says it wouldn't be the same."]],
			[["Norb", "It's propped open. There's a draft. There can't BE a draft. It's a FIELD."], ["Norb", "They've hung a bell on it. It dings when a squirrel comes in."]],
			[["Man With A Ladder", "I started with the bit I'd use the most."], ["Norb", "Where's the rest of it?"], ["Man With A Ladder", "It's all upstairs from here."], ["Norb", "He's put a doormat down. He's put a CHAIR on the doormat. He's home. He's outside, and he's HOME."]],
			[["Norb", "He's opened it. He's gone up to it, and felt for the knob, and there WAS one."], ["Norb", "He's come out. He's looking at his hands. He's got so much ROOM."], ["Town Mime", "...Oh, that's better."], ["Norb", "I'm not crying. There's a draft. It's from the DOOR."]]],
		"left": ["It's still locked. I've still got the key. I've never felt so RESPONSIBLE for a view.", "It's open. Come in. You ARE in.", "There's a mat, and a chair, and a man's name on the bell. It says \"PULL UP A LADDER\".", "It's the mime's old door. He comes by and shuts it. He does it for REAL."],
		"after": [["Sheriff Buckley", "Had a call about a break in, at the door. Fella went round."], ["Kiran", "I said \"close the door, were you born in a barn\", man. To a guy in a park. He said YES."], ["Ms. Quill", "He's asked for a book on roofs, Mr. Plunkett. I said, \"Start with walls.\" He said, \"That's the middle.\""], ["Wanda", "The mime came in, hon. He leaned on the counter. He looked so pleased that it was there."]]},
	"sorry": {"name": "The Sorry Pies", "at": [24.4, 46.3], "prop": "go_pie", "look": ["Look at the pie", "Look at the pies", "Look at the bench"],
		"new": ["Somebody's left a pie", "It's by the bench, in the park. There's a note on it."],
		"one": [["Norb", "It's a pie. It's still got its FOIL on. There's a note. It says \"SORRY\"."], ["Norb", "Sorry for WHAT? It's not signed. That's not an apology. That's a CONFESSION with a crust."]],
		"ask": ["Eat it. (It's evidence.)", "Leave a note: \"WHO IS THIS?\""],
		"did": [[["Norb", "It's cherry. It tastes GUILTY."], ["Norb", "Whatever it was, I forgive them. I'd have forgiven MORE, for apple."]], [["Norb", "\"WHO IS THIS?\" There. I've underlined it. I've left a pencil."]]],
		"gossip": [["Wanda", "It's not one of mine, sugar. Mine says sorry AFTERWARD."], ["Sheriff Buckley", "I've got a pie with no crime. It's usually the other way round."]],
		"two": [[["Norb", "There's three now. \"SORRY.\" \"SO SORRY.\" \"SORRY ABOUT THE LAST ONE, I HEARD IT WAS EATEN.\""], ["Norb", "People have started LEAVING things to be sorry about. There's a man trying to look WRONGED."]], [["Norb", "They've written back. \"I'D RATHER NOT SAY.\" And there's another pie."], ["Norb", "Everybody in town thinks it's for THEM. I've never seen people so happy to be let down."]]],
		"clues": [[["A greasy hubcap", "It's been washed. It's been used as a PIE DISH. There's only one place in town with a key on a hubcap."], ["A long, long list", "\"PEOPLE I'VE TOLD THE RESTROOM WAS BROKEN.\" It's got the whole TOWN on it. It's got me on it four times."]],
			[["A page from a logbook", "\"Tuesday. Baked. Nobody saw me. I'd know.\" It's written very SMALL, for somebody who writes that much."], ["A pair of binoculars, floury", "There's flour on the eyepieces. There's a thumbprint in lard. She's been watching them being EATEN."]]],
		"then": ["Tell everybody it's from ME.", "Say sorry back."],
		"truth": ["It's Dot. It's about the RESTROOM.", "It's Mrs. Hendershot. It's about the LOGS."],
		"ends": [
			[["Norb", "I said it was me. I thought I'd get THANKED."], ["Norb", "They've all been round. They've all told me what for. It took till MIDNIGHT. I had no idea."], ["Norb", "I'm sorry. I mean it. I've had to bake."]],
			[["Norb", "I left a note. \"SORRY TOO.\" Then somebody else did. The whole bench is notes."], ["Norb", "\"Sorry about your fence.\" \"Sorry about the song.\" \"Sorry, I thought you were somebody else, for a YEAR.\" It's the best thing this town's ever written."]],
			[["Dot", "All right. It works. It's always worked. I just like the quiet."], ["Norb", "You baked nine PIES."], ["Dot", "Took me an hour each. I did 'em in the restroom. It's a good room."], ["Norb", "She's hung the key up. On a HOOK. Where people can REACH it."]],
			[["Mrs. Hendershot", "I read them back, Norbert. All thirty years. I'd put \"alone again\" next to a good many people."], ["Mrs. Hendershot", "And there was I at the window. Alone again. Writing it down."], ["Norb", "...Do you want to come to the BENCH?"], ["Mrs. Hendershot", "I'd have to log it."], ["Norb", "Log it."]]],
		"left": ["\"HERE SAT NORBERT, WHO WAS SORRY.\" It's a PLAQUE. I didn't ask for the comma.", "It's all notes. There's one for me. \"Sorry I laughed at the cape. It was a good cape.\"", "There's an empty pie dish. \"RESTROOM'S OPEN. D.\"", "Two cups, and a logbook. The last page says \"Not alone. Nice day.\""],
		"after": [["Mom", "I heard about the pies, sweetie. I forgave you for the drapes. You didn't mention the drapes. We'll come back to the drapes."], ["Ms. Quill", "Somebody left \"sorry, I turned the corners down\" on that bench, Mr. Plunkett. I've had to sit in the stacks for a while."], ["Kiran", "The restroom's OPEN, man. I went in. I didn't need to. I just stood there."], ["Wanda", "Ida came in and SAT, hon. Facing the ROOM. I gave her the good spoon."]]},
	"line": {"name": "The Line", "at": [94.3, 43.3], "prop": "go_rope", "crowd": 5, "look": ["Join the line", "Join the line", "Look at the spot"],
		"new": ["There's a line", "It's on Maple Street, across from the square. There's nothing at the front of it."],
		"one": [["Norb", "It's a line. There's nothing at the END of it. There's only a man, looking confident."], ["Norb", "I asked what it's for. They said, \"You'll have to wait like everybody else.\""]],
		"ask": ["Get in it.", "Go to the FRONT and look official."],
		"did": [[["Norb", "I'm in. I've moved up one. I've never wanted something so much, and I don't know what it IS."]], [["Norb", "NEXT."], ["Norb", "A lady gave me a form. I've stamped it. I haven't got a stamp. I used my THUMB."]]],
		"gossip": [["Mrs. Hendershot", "There are eleven of them. The third one's pretending he knows, Norbert. Look at his neck."], ["Dot", "I sold nine coffees to a line today. Whatever it's for, I'm for it."]],
		"two": [[["Norb", "It's gone round the block. It's met ITSELF. There's a bit in the middle where nobody's next."], ["Norb", "Somebody's selling places. Somebody's selling places in the line to BUY places."]], [["Norb", "There's a second window. I didn't open a second window. There ISN'T a window."], ["Norb", "They're calling me \"sir\". Somebody wants to speak to my MANAGER. It's my MOTHER."]]],
		"clues": [[["A shoelace", "It's a broken shoelace. It was at the very front. Right where the first man was... BENDING DOWN."], ["A photo, from the Post", "It's Monday. It's a man tying his shoe. And there's somebody standing BEHIND him. Politely."]],
			[["Half a sandwich", "It's cut exactly in half. There's a note. \"SAVED YOU THIS. I'M AT THE FRONT. P.\""], ["The other half", "\"SAVED YOU THIS. I'M AT THE BACK. P.\" It's the same writing. It's the same SANDWICH."]]],
		"then": ["Tell them it's sold out.", "Start a SECOND line."],
		"truth": ["He was tying his SHOE.", "It's the Petersons. They're waiting for EACH OTHER."],
		"ends": [
			[["Norb", "\"SOLD OUT.\" They took it very well. They said it was worth it for the ATMOSPHERE."], ["Norb", "One man wants to know when there'll be more. I said Thursday. Why did I say THURSDAY?"]],
			[["Norb", "It's worked. The second one's longer. People are leaving the first line because it's \"gone downhill\"."], ["Norb", "I'm at the front of both of them. I've never been first at ANYTHING. I've been first at NOTHING, TWICE."]],
			[["Norb", "He'd finished tying it on Monday. He turned around, and there were four people there. He didn't like to LEAVE."], ["Norb", "I told him he could go. He shook my hand. He'd missed a WEDDING."], ["Norb", "It was his. She'd waited. She was ninth."]],
			[["One Peterson", "You were BEHIND me?"], ["The Other Peterson", "You were in FRONT of me?"], ["Norb", "They've had forty people between them since Monday, and the same LUNCH."], ["Norb", "They've gone home. Side by side. In a line."]]],
		"left": ["\"LINE STARTS HERE.\" It's Thursday tomorrow. I'm not going to be here. I'm going to be SICK.", "Two signs. \"LINE STARTS HERE.\" \"NO, HERE.\"", "It's a shoelace, in a frame. \"ON THIS SPOT, NOTHING HAPPENED, FOR A WEEK.\"", "There's a bench now. It's for two. It says \"PETERSON\" on both ends."],
		"after": [["Kiran", "I asked my boss to stock the thing from the line, man. He's ordered forty."], ["Sheriff Buckley", "I was in both of 'em, son. I liked the first one better, before it got big."], ["Wanda", "I did the cake for that wedding, hon. It said \"FINALLY\"."], ["Mrs. Hendershot", "They walked past TOGETHER, Norbert. I've been counting that as one man since 1987."]]},
	"no": {"name": "The Sign", "at": [58.8, 43.0], "prop": "go_no", "look": ["Read the sign", "Read the sign", "Read the sign"],
		"new": ["There's a new sign", "It's on the corner of Spoon Lane. It isn't a street name."],
		"one": [["Norb", "It says \"NO\"."], ["Norb", "No WHAT? No parking? No stopping? No HOPE? It's an official sign. It's got the RIVETS."]],
		"ask": ["Obey it.", "Write \"WHY?\" on it."],
		"did": [[["Norb", "All right. I won't."], ["Norb", "I don't know what I'm not doing. But I've STOPPED."]], [["Norb", "\"WHY?\" There. In pencil. That's the oldest question there is, and I've put it on a POST."]]],
		"gossip": [["Mom", "I was going to have the drapes done, hon. Then I saw the sign, and I thought, no."], ["Kiran", "I was about to ask somebody something. And there it was, man. It saved me a week."]],
		"two": [[["Norb", "There's another one under it. \"WELL, ALL RIGHT.\""], ["Norb", "I'd only just STOPPED. I'd got GOOD at it."]], [["Norb", "It's been answered. There's a second sign. \"BECAUSE.\""], ["Norb", "They've used the same rivets. That's a budget. Somebody's got a budget for ARGUING with me."]]],
		"clues": [[["An order form", "\"ONE SIGN. TO READ: _____\" And a coffee ring. And then, \"DO YOU WANT PIE WITH THAT? NO.\""], ["A donut box", "There's a pen in it, and a badge polishing cloth. And a note. \"ASK SIGN MAN IF 'NO' WAS THE PIE.\""]],
			[["A box of letters", "It's every letter you'd need for \"QUIET PLEASE\". There's only two missing. There's an N, and there's an O."], ["A date stamp", "It's been stamped on the BACK of the sign. \"OVERDUE.\" With real feeling."]]],
		"then": ["Take the signs down.", "Put up a sign of my own."],
		"truth": ["It's the Sheriff's order form. The NO was about PIE.", "It's Ms. Quill. She's shushing the TOWN."],
		"ends": [
			[["Norb", "I took it down. And then nobody knew if they COULD."], ["Norb", "They stood on that corner till dark. I've put it back. It's facing the hedge. The hedge can take it."]],
			[["Norb", "I put up \"YES?\" There's a crowd. A man's proposed to a lady in front of it."], ["Norb", "She said, \"Read the other one.\" But she was SMILING."]],
			[["Sheriff Buckley", "\"What's it to say,\" he asks me. And Wanda says \"Pie?\" And I say \"No.\""], ["Norb", "What was it MEANT to say?"], ["Sheriff Buckley", "\"SLOW\", son. It was for the ducks."], ["Norb", "There's a new one. \"SLOW. (ALSO: PIE? YES.)\" He's learned to be SPECIFIC."]],
			[["Ms. Quill", "One leaf blower, Mr. Plunkett. Eleven years. I had a budget for one sign."], ["Norb", "And it only stretched to \"NO\"?"], ["Ms. Quill", "I found I only needed the two letters."], ["Norb", "They've stopped. The whole street's stopped. It's so quiet that I can hear my HAT."]]],
		"left": ["It's saying no to a hedge. The hedge hasn't grown SINCE.", "\"NO.\" \"YES?\" It's the best conversation on this street.", "\"SLOW. (ALSO: PIE? YES.)\" I'm slow. I'm ALSO pie.", "\"NO.\" And under it, very small: \"thank you\". That's how you know it's a LIBRARIAN."],
		"after": [["Dot", "Somebody turned that sign around. There's a hedge out there with a complex."], ["Wanda", "She said yes, in the end, sugar. He'd have to ask at the RIGHT sign, she said."], ["Wanda", "I only asked the man did he want pie, hon. I didn't know it was going on a POLE."], ["Mrs. Hendershot", "It's so quiet now that I can hear what they're saying in the diner. I've had to buy a second book."]]},
	"knit": {"name": "The Statue's Scarf", "at": [96.5, 31.3], "prop": "go_scarf", "look": ["Look at the scarf", "Look at the sweater", "Look at the statue"],
		"new": ["The statue's got a scarf on", "Ezekiel Pudding, in the square. It's been knitted. It FITS."],
		"one": [["Norb", "He's bronze. He's been out here since 1911. And somebody's decided he's COLD."], ["Norb", "It's a good scarf. It's got a P on it. You don't knit a P for a STRANGER."]],
		"ask": ["Leave some wool out.", "Stake it out. In a bush."],
		"did": [[["Norb", "That's a ball of wool. It's off my own robe. I'm a bit SHORTER now."]], [["Norb", "I was in that bush for four hours. I shut my eyes ONCE. He's got a HAT."]]],
		"gossip": [["Ms. Quill", "It's a moss stitch, Mr. Plunkett. That's not a beginner. That's somebody with something on their mind."], ["Sheriff Buckley", "He's better dressed than me, son. I'm looking into it."]],
		"two": [[["Norb", "They used it. There's a sweater. It's got my ROBE in it. I'm part of HISTORY now."], ["Norb", "The pigeons have moved in under it. He's got a warm, moving CHEST."]], [["Norb", "Hat, scarf, mittens. He's had to be MEASURED for those mittens."], ["Norb", "Somebody's put a little one on the pigeon. It isn't ENJOYING it."]]],
		"clues": [[["A knitting pattern", "\"SWEATER, LADIES'.\" The word LADIES' has been crossed out. It says \"HEIFER'S\". There are four SLEEVES."], ["A tuft of wool, with hay in", "There's hay in it. It's been wound round a fence post. It smells of BARN, and of trying very hard."]],
			[["A box of mittens", "It's got a tag. \"FOR WHOEVER'S LEFT OUT.\" There's twenty pairs. There's one shaped like a PIGEON."], ["A photo, in a frame", "It's a young man, in a bad sweater, by the statue. \"HE FELT THE COLD.\" It's got a lipstick kiss on it, and it's from the DINER."]]],
		"then": ["Tell them it's a crime against bronze.", "Wear the one that's left over."],
		"truth": ["It's Gus. He's practicing, for a COW.", "It's Wanda. He felt the COLD."],
		"ends": [
			[["Norb", "It's come off. They've left it folded, on the step. With a note. \"SORRY, EZEKIEL.\""], ["Norb", "It snowed on him. Only on him. I've put my own HAT up there. I'm not a MONSTER."]],
			[["Norb", "There was one left over. It's got one arm. It's got a P. My name's PLUNKETT."], ["Norb", "I'm wearing the same thing as a statue. One of us is pulling it off."]],
			[["Gus", "Can't get it wrong on Geraldine. She'd say."], ["Norb", "So you practiced on our FOUNDER."], ["Gus", "He's about the right width."], ["Norb", "There's a cow up at the farm in a turtleneck. I'm told she looks INTELLECTUAL."]],
			[["Wanda", "My Ray proposed right there, sugar. November. In a sweater I'd made him. It was awful, that sweater."], ["Wanda", "He wore it every day. He'd have worn it to the moon."], ["Norb", "...Can you make a bigger one?"], ["Wanda", "Arms up, hon."]]],
		"left": ["He's got my second best hat. It's bronze under there. It's hat on TOP.", "We match. I nodded. He was very NATURAL about it.", "He's got a sweater with four arms. He's told people it's a VEST.", "It's a new scarf. It says \"R + W\". He's looking after it for them."],
		"after": [["Mom", "Whose hat is that on Ezekiel, sweetie? It's got your smell."], ["Kiran", "You and the statue, man. Twins. Don't tell him I said he wears it better."], ["Ms. Quill", "A cow in a turtleneck looked in at my window, Mr. Plunkett. I felt I ought to have more poetry."], ["Dot", "Wanda made me gloves. For the pumps. Nobody's made me anything since the lawsuit."]]},
	"phone": {"name": "The Pay Phone", "at": [103.5, 37.0], "prop": "go_phone", "look": ["Answer it", "Answer it", "Look at the phone"],
		"new": ["A phone's ringing", "There's a pay phone, by Circuit Barn. Nobody remembers it being there. It won't stop."],
		"one": [["Norb", "That phone's not on any of my MAPS. It's ringing. It's ringing for ME. I'm the only one here."], ["Norb", "Hello?"], [null, "beep"], ["Norb", "...Breathing. Somebody's BREATHING. Then a click. That's a professional."]],
		"ask": ["Say \"WHO IS THIS?\"", "Breathe back."],
		"did": [[["Norb", "WHO IS THIS? WHO DO YOU WORK FOR? DO THEY PROVIDE DENTAL?"], ["Norb", "It's hung up. It hung up POLITELY."]], [["Norb", "..."], ["Norb", "We went on for a minute. It was the best phone call I've had all YEAR."]]],
		"gossip": [["Kiran", "That's not one of ours, man. Ours don't work."], ["Mrs. Hendershot", "It rings at ten past, Norbert. On the dot. I've set my egg by it."]],
		"two": [[["Norb", "It's ringing again. Hello?"], [null, "beep"], ["Norb", "It said, \"...Is it cold out?\" And then it hung UP."], ["Norb", "How does it know I'm OUT?"]], [["Norb", "It's ringing again. I breathed. IT breathed."], ["Norb", "Then it said, \"One moment, please,\" and there was MUSIC. I've been put on HOLD by a BREATHER."]]],
		"clues": [[["A telephone bill", "It's four hundred calls. All to the same number. All from OUR HOUSE. I've been bugged by my own PHONE."], ["A coat, on a railing", "It's got a label in it. It says \"NORBERT\". It's MY coat. Somebody's left it here. In my SIZE."]],
			[["A pizza menu", "\"CALL US ANY TIME.\" The number's got a smudge on it. That seven could be a ONE."], ["A cold pizza", "It's in a box. \"FOR: THE GENTLEMAN AT THE BARN. NO ANSWER. TRIED NINE TIMES.\""]]],
		"then": ["Take it off the hook.", "Give it an ANSWERING MACHINE."],
		"truth": ["...Mother?", "I'd like to order a PIZZA."],
		"ends": [
			[["Norb", "It's stopped. It's quiet. I've beaten a PHONE."], ["Norb", "...I went back at ten past. I held it to my ear for a bit. In case it was SORRY."]],
			[["Norb", "\"You've reached a phone. Nobody lives here. Leave your name, and what you KNOW.\""], ["Norb", "There's forty messages. Thirty nine of them are the town. They only wanted somebody to TELL. One of them's a goose."]],
			[["Mom", "Well, you won't carry a phone, sweetie. So I had one put where you walk."], ["Norb", "You BREATHED at me!"], ["Mom", "I was listening to see if you'd got a cough."], ["Norb", "I'm THIRTY FOUR, Mother."], ["Mom", "I know, love. It's ten past. Have you got your coat?"]],
			[["Norb", "They'd been trying to deliver one since SPRING. The man was so happy that he cried on the pepperoni."], ["Norb", "I've got nineteen pizzas. They're all cold. They're all MINE. This is the best case I've EVER had."]]],
		"left": ["It's off the hook. If you lean in, it says, \"If you'd like to make a call...\" I WOULD. That's the sad part.", "\"You have forty two new messages.\" The goose has called BACK.", "There's a sticker on it. \"NORBERT: PRESS ANY BUTTON FOR MOM.\" I've pressed them all.", "There's a slice taped to it. \"FOR EMERGENCIES.\" It's an emergency."],
		"after": [["Wanda", "Phone's gone quiet, sugar. I'd got used to somebody wanting somebody."], ["Sheriff Buckley", "I left a tip on your machine, son. It's me that did the bins."], ["Mrs. Hendershot", "Your mother rings that phone at ten past, Norbert. And at eleven past she looks out of the window. I've never put that in the log."], ["Kiran", "Nineteen pizzas, dude. And you walked right past my window with ALL of them."]]},
	"egg": {"name": "The Egg", "at": [57.4, 33.9], "prop": "go_egg", "look": ["Listen to the egg", "Listen to the egg", "Look at the nest"],
		"new": ["There's an egg", "It's on the grass by the library. It's up to my WAIST."],
		"one": [["Norb", "It's an egg. It's three feet high. Whatever laid that is walking around RELIEVED."], ["Norb", "It's warm. It's in the SUN. I'm not ruling out the sun."]],
		"ask": ["Sit on it.", "Draw a face on it."],
		"did": [[["Norb", "I'm sitting on it. This is what they don't tell you about nature. It's BORING, and it's UP your robe."]], [["Norb", "There. He's called Gregory. He looks worried. He's got a lot ahead of him."]]],
		"gossip": [["Ms. Quill", "I've looked under \"Eggs, large\", Mr. Plunkett. It says \"see: Run\"."], ["Wanda", "I'd need a bigger pan, hon."]],
		"two": [[["Norb", "They've done a ROTA. I've got Tuesdays. The Sheriff did four hours, and he says he's never been so CALM."], ["Norb", "It moved. It moved when I sang. I've stopped singing. I'm not ready to be a FATHER."]], [["Norb", "Everybody's brought Gregory something. A hat. A rattle. A LEASE."], ["Norb", "He's leaning. He's leaning toward the LIBRARY. He's going to be a reader."]]],
		"clues": [[["A tub of plaster", "\"PARADE FLOAT, PUDDING FALLS, 1974.\" There's a list. \"EGG. BIGGER EGG. HEN (NO MONEY LEFT).\""], ["An old photo", "It's 1974. It's a truck, with an egg on it, going round a corner too FAST. The next photo's just the truck."]],
			[["Some very big feathers", "They're real. They're HUGE. No, they're normal. There's just a LOT of them. There's one hen's worth, and she's been here all WEEK."], ["A tiny door", "It's round the back. It's got straw behind it. There's a hen in there. She's not hatching it. She's RENTING it."]]],
		"then": ["Crack it.", "Keep it warm. However long it takes."],
		"truth": ["It fell off a FLOAT. In 1974.", "There's a hen LIVING in it."],
		"ends": [
			[["Norb", "I tapped it. With a spoon. It said \"OW\"."], ["Norb", "It was Brad. He was going to jump out of it. For a VIDEO. He's been in there since THURSDAY."]],
			[["Norb", "We kept it warm. All of us. In shifts. For a week."], ["Norb", "It hasn't hatched. Nobody minds. The rota's still up. People have started bringing SOUP."]],
			[["Norb", "It fell off a parade, before I was BORN. It rolled into the trees, and it's been working its way back ever SINCE."], ["Norb", "They've put it on a truck. It's going round town, very slowly. It's going to FINISH."], ["Norb", "Everybody came out. An old lady saluted. She was the HEN."]],
			[["Norb", "I knocked. She looked out. She looked at me like I was from the BANK."], ["Norb", "It's got two rooms. She's hung a picture. It's of an EGG."], ["Norb", "I've put her name on the door. It's nice, that. It's a chicken who's got out of her mother's... it's a chicken with her own PLACE."]]],
		"left": ["It's half an egg. Brad's still doing the video. It's called \"EGG: DEBUNKED\".", "There's a nest, and a rota, and a flask. I've got Tuesdays. I LIKE Tuesdays.", "\"ON THIS SPOT, AN EGG. FIFTY YEARS LATE.\" It's got a little rosette.", "She's got a window box now. She's better at this than ME."],
		"after": [["Mrs. Hendershot", "That boy was in the egg for three days, Norbert. I had him down as \"breakfast\"."], ["Sheriff Buckley", "I still go and sit there, son. There's no egg to speak of. I just like the shift."], ["Mom", "I was at that parade, sweetie! I was on the bus shelter! I told people there was an EGG, and nobody believed me."], ["Dot", "There's a hen in there paying more rent than you."]]},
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
	return [["Goings on in town", ends().size(), ALL.size(), "Something's always turning up in town. Give it a few minutes, and go and look." if now() == "" else "There's something going on now: %s." % (ALL[now()].name as String).to_lower(), "Things turn up in town, and stay a while."]] if on() else []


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
	if now() == "" or box().get("seen", false) or box().get("done", false) or _put == "" or not Trouble.ev.is_empty() or g.ui.toasts.get_child_count() > 0: return
	box()["seen"] = true
	var d: Dictionary = ALL[now()]
	Sound.play("alert", -10.0)
	if part() == 0: g.ui.toast(d.new[0], d.new[1], Color("c8b0ff"))
	else: g.ui.toast(d.name, "There's been a development. Go and look." if part() == 1 else "It's come to something. Go and see what.", Color("c8b0ff"))


static func _next() -> void:
	var l := order().filter(func(k: String) -> bool: return not ends().has(k))
	if l.is_empty(): # they've all been. They come round again, for the endings he hasn't had
		if list("all").size() >= ALL.size() * 4: return
		box()["round"] = num("round") + 1
		l = order().filter(func(k: String) -> bool: return range(4).any(func(e: int) -> bool: return "%s:%d" % [k, e] not in list("all") and (e < 2 or e == 2 + why(k))))
		if l.is_empty(): return
		var old: Dictionary = ends()
		box()["ends_were"] = old.size()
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


static func _furnish(g: Game, p: Place = null) -> void:
	var first := p != null
	if p == null: p = g.place
	var w := want()
	var key := str(w)
	if _put == key: return
	var all := true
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
			var r := Astir.dice("clue " + w[t].id, num("round"))
			var k := r.randi() % SPOTS.size()
			var q: Array = SPOTS[(k + int(o.i) * (1 + r.randi() % (SPOTS.size() - 1))) % SPOTS.size()]
			at = p.nearest_free(Vector3(q[0], 0, q[1]))
			p.put("go_clue", at.x, at.z, r.randf() * 360.0, o, {"id": t, "name": d.clues[why(w[t].id)][o.i][0], "reach": 1.6, "free": true})
		else:
			if not first and not _unseen(g, p, at):
				all = false
				continue
			p.put(d.prop, at.x, at.z, 0.0, o, {"id": t, "name": d.name, "reach": 2.3 if w[t].id == "knit" else 1.9, "free": true})
			if t == "go_it" and o.n < 2: _crowd(p, int(d.get("crowd", 0)) * (1 + int(o.n)))
		p.things[t]["go"] = str(w[t])
	if all: _put = key


static func _unseen(g: Game, p: Place, at: Vector3) -> bool: return g.robot or at.distance_to(g.norb.position) > 15.0 or not p.seen(at)


## The people in the line. They're not there to talk to: he's asked them, and they said to wait.
static func _crowd(p: Place, n: int) -> void:
	for c: Node in p.get_children(): if c.has_meta("go_line"): c.queue_free()
	for i in n:
		var w := Person.make("Somebody Waiting", {"skin": ["e0b090", "8a5a3c", "c08a68", "f0c8a8"][i % 4], "hair": ["3a2a20", "d8d4d0", "a86a3a", "1c1a1e", "c8a050"][i % 5], "hair_style": ["bun", "short", "long"][i % 3], "top": ["3a7ab8", "e8b83a", "5aa06a", "b86a9a", "d8703a", "7a8a9a"][i % 6], "legs": ["4a4a5a", "6a5a4a", "3a4a6a"][i % 3], "tall": [1.0, 0.92, 1.06, 0.97][i % 4]})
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
			if e == 1: post.call(0.9, 0.0, "ROTA\nTUES: NORB", 0.7, 0.45, 0.11)
			if e == 2: post.call(0.0, 0.0, "ON THIS SPOT, AN EGG.\nFIFTY YEARS LATE.", 1.5, 0.5, 0.12, "3a5a8a", "fff0c0")
			if e == 3: m.box(Vector3(0, 0.42, 0.46), Vector3(0.28, 0.42, 0.06), Color("b83a34")).ball(Vector3(0.08, 0.42, 0.51), Vector3(0.025, 0.025, 0.025), Color("e8c050")).box(Vector3(0, 0.88, 0.42), Vector3(0.22, 0.17, 0.05), Color("ffe08a"), 0, 0.9).box(Vector3(0, 0.76, 0.5), Vector3(0.3, 0.07, 0.1), Color("8a5a3a"))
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
			await _say(s, [["Norb", ["I know what this is. I KNOW what this is.", "Oh. OH. It all fits. It fits like a SMALL SHOE.", "That's both of them. I've got the TRUTH. I'm going to go and STAND next to it."][d.name.length() % 3]]])
			g.ui.toast(d.name, "You know what's going on now. Go back, and say so.", UI.GREEN)
		else: g.ui.toast("One more thing like that", "It's somewhere in town, and it's about the same thing.", UI.AMBER)
		G.save()
		return true
	if box().get("done", false):
		g.bark(["I've had my say. It's up to the TOWN now.", "Give it time. It's THINKING.", "Nothing yet. I'll come back when it's not EXPECTING me."].pick_random() if part() < 2 else d.left[clampi(num("e"), 0, 3)])
		return true
	match part():
		0: await _ask(s, d.one, d.ask, d.did)
		1:
			var known := list("found").size() >= 2
			var opts: Array = d.then.duplicate()
			if known: opts.append(d.truth[why(now())])
			else: opts.append("I'm not SURE yet. I'll look around.")
			await _say(s, d.two[clampi(num("a"), 0, 1)] if not box().get("heard", "") == now() else [["Norb", "All right. What are we going to do about YOU?"]])
			box()["heard"] = now()
			var i := await _choose(s, opts, 2 if known else 0)
			if i == 2 and not known:
				if not g.robot: g.ui.toast(d.name, "Somebody in town knows what this is. They'll have left something lying about.", UI.AMBER)
				return true
			await _say(s, [["Norb", ["Right. That's settled. I'll see how it TAKES it.", "That's my decision. I've made it. It's OUT there now.", "I've SAID it. Out loud. In a STREET."][(d.name.length() + i) % 3]]])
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
			g.ui.toast(d.name, ("That's the truth of it. " if e >= 2 else "That's how it turned out. ") + "%d of %d goings on." % [ends().size(), ALL.size()], UI.GREEN)
			Medals.give(g)
	G.save()
	return true


static func _ask(s: Story, lines: Array, opts: Array, did: Array) -> void:
	await _say(s, lines)
	var i := clampi(await _choose(s, opts, 0), 0, 1)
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
				await s.g.talk([q, ["Norb", ["I'm LOOKING into it.", "I'm on it. I've been on it since I SAW it.", "Don't touch it. Don't even THINK at it."][(id.length() + i) % 3]]])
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
