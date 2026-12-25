class_name Gossip
## SPOILERS. Word gets round. After one of the big missions, the people who were there have something to say about it,
## and so do the people who weren't. Once each, the next time he talks to them.

## [who, the case it's about, what's said]
const LIST := [
	["Wanda", "lasttender", [["Wanda", "I've put a bell on the tender basket, sugar."], ["Norb", "Because of the THIEF?"], ["Wanda", "Because of the thief."]]],
	["Sheriff Buckley", "lasttender", [["Sheriff Buckley", "I read your confession, son. Four pages."], ["Norb", "I wanted to be THOROUGH."], ["Sheriff Buckley", "You drew the tender."], ["Norb", "From MEMORY."]]],
	["Mrs. Hendershot", "lasttender", [["Mrs. Hendershot", "\"Nine seconds,\" I've got here."], ["Norb", "You TIMED it? In the DARK?"], ["Mrs. Hendershot", "I could hear you, dear. We could all hear you."]]],
	["Mom", "smallhat", [["Mom", "I've put a label on the washer, sweetie. \"NOT HOT.\""], ["Norb", "That's all I ASK."], ["Mom", "I found a very small chair behind it. I left it where it was."]]],
	["Regular Steve", "smallhat", [["Regular Steve", "YOU LOOK TALL TODAY."], ["Norb", "I'm the same as I always AM."], ["Regular Steve", "YES. THAT IS WHAT I MEANT. TODAY."]]],
	["Kiran", "notreal", [["Kiran", "I took the tutorial out, man."], ["Norb", "Good. He INTERRUPTED."], ["Kiran", "He put it in his notes that you did."]]],
	["Ms. Quill", "notreal", [["Ms. Quill", "Kiran's game is on the library computer. Nine people have finished it."], ["Norb", "How do they get past the TUTORIAL?"], ["Ms. Quill", "They read it, Mr. Plunkett."]]],
	["Brad", "notreal", [["Brad", "I reviewed Kiran's game. \"Fake,\" I said. \"All of it.\""], ["Norb", "It's a video GAME, Brad."], ["Brad", "So I was RIGHT."]]],
	["Gus", "airport", [["Gus", "Had my beard done. Out at the airport."], ["Norb", "How was it?"], ["Gus", "Bumpy landing."]]],
	["Mom", "airport", [["Mom", "Marcel says you were ever so brave in the chair, Norbert."], ["Norb", "He asked about my VACATION, Mom."], ["Mom", "You've never had a vacation, hon."], ["Norb", "I know. He WAITED."]]],
	["Dot", "airport", [["Dot", "I flew out Monday. Shampoo and set."]]],
	["Sheriff Buckley", "dice", [["Sheriff Buckley", "Not The Sheriff says hello."], ["Norb", "How IS he?"], ["Sheriff Buckley", "He stole a loaf of bread, in his own time. ...Same night next week?"]]],
	["Brad", "dice", [["Brad", "For the record, it was a twenty."], ["Norb", "I know. You SAID."], ["Brad", "I've called four hundred things fake, Norb. That's the one I stand behind."]]],
	["Kiran", "dice", [["Kiran", "I've been thinking about my chair, man."], ["Norb", "What ABOUT him?"], ["Kiran", "I think he wants to be a sofa. I think that's his journey."]]],
	["Ms. Quill", "fedorajob", [["Ms. Quill", "The museum has written to us. We've been made Friends."], ["Norb", "That's how they GET you."], ["Ms. Quill", "There's a tote bag."], ["Norb", "...What SIZE?"]]],
	["Gus", "fedorajob", [["Gus", "Cow keeps asking about the job."], ["Norb", "What does she SAY?"], ["Gus", "Moo. But like a professional."]]],
	["Dot", "fedorajob", [["Dot", "You still owe me four dollars, hon. For the idling."], ["Norb", "You turned it OFF."], ["Dot", "I idled inside."]]],
	["Wanda", "tuesday", [["Wanda", "{Part}, sugar. Lovely day. Mind the... oh, no. We've stopped doing that."], ["Norb", "Stopped doing WHAT?"], ["Wanda", "What'll it be, hon?"]]],
	["Sheriff Buckley", "tuesday", [["Sheriff Buckley", "My car still smells of pond."], ["Norb", "I thought it was a LOOP."], ["Sheriff Buckley", "There's a duck in the glovebox, son. She's got eggs. I'm walking."]]],
	["Some Kid", "tuesday", [["Some Kid", "I've still got my balloon, mister."], ["Norb", "Radio operator's KNOT."], ["Some Kid", "It's gone all small. I love him."]]],
	["Mrs. Hendershot", "people", [["Mrs. Hendershot", "I've got my glasses on now, Norbert."], ["Norb", "What do you SEE?"], ["Mrs. Hendershot", "Oh. You're much wider."]]],
	["Regular Steve", "people", [["Regular Steve", "I STAND BY MY EVIDENCE. IT WAS A CAT. IT WAS SIX FEET TALL."], ["Norb", "That was ME, Steve."], ["Regular Steve", "THEN YOU WERE VERY CONVINCING."]]],
	["Mom", "people", [["Mom", "Judge Pike's asked for the Commander's autograph."], ["Norb", "He can't WRITE, Mom."], ["Mom", "He sat on it, hon. The judge had it framed."]]],
	["Mom", "ohio", [["Mom", "They've sent me the cup, sweetie. The one from up there."], ["Norb", "Is it the same as OURS?"], ["Mom", "It's got a chip in it. Now who'd go to the trouble of a chip?"], ["Norb", "...I can't IMAGINE."]]],
	["Regular Steve", "ohio", [["Regular Steve", "MY COUSIN WENT TO THE PARK. SHE STOOD IN THE LINE FOR FOUR HOURS."], ["Norb", "For the DMV?"], ["Regular Steve", "SHE BOUGHT THE PHOTO. SHE IS BLINKING. SHE HAS SO MANY EYES."]]],
	["Wanda", "decaf", [["Wanda", "I read the beans out loud now, sugar. Every delivery. Every bag."], ["Norb", "As it should BE."], ["Wanda", "The driver cries a little."]]],
	["Sheriff Buckley", "decaf", [["Sheriff Buckley", "The hydrant on Maple's still running brown."], ["Norb", "Is it HOT?"], ["Sheriff Buckley", "It's better than the station's. We've put a cup out."]]],
	["Gus", "decaf", [["Gus", "Cows had some of that coffee."], ["Norb", "Are they all RIGHT?"], ["Gus", "They've painted the barn."]]],
	["Dot", "decaf", [["Dot", "I was asleep standing up. With my eyes open."], ["Norb", "How long?"], ["Dot", "Nobody could tell, hon. That's what hurt."]]],
	["Some Kid", "golden", [["Some Kid", "They let me bring the breadman HOME."], ["Norb", "How is he?"], ["Some Kid", "Stale. But he's still my friend."]]],
	["Mrs. Hendershot", "golden", [["Mrs. Hendershot", "Production's up nine percent since I had a look at that line."], ["Norb", "You still go IN?"], ["Mrs. Hendershot", "I don't go in, Norbert. I telephone. They stand up when it rings."]]],
	["Brad", "golden", [["Brad", "I'd like to be clear that I've never seen a UFO."], ["Norb", "You said THREE. You said one WAVED."], ["Brad", "That was the mustard talking."], ["Norb", "It was HONEST mustard, Brad."]]],
	["Sheriff Buckley", "vote", [["Sheriff Buckley", "Mayor bit me this morning."], ["Norb", "What did you DO?"], ["Sheriff Buckley", "Nothing. That's what the bite was about."]]],
	["Mom", "vote", [["Mom", "I voted for you, sweetie. Twice."], ["Norb", "That's FRAUD, Mom."], ["Mom", "That's mothers, hon."]]],
	["Gus", "vote", [["Gus", "Good mayor, that goose."], ["Norb", "What's he done?"], ["Gus", "Not much. That's what I like."]]],
	["Mom", "lane89", [["Mom", "You've been in my box, haven't you?"], ["Norb", "You bowled a three HUNDRED. In front of EVERYONE. And you never SAID."], ["Mom", "Well, it was a busy night, hon."]]],
	["Dot", "diploma", [["Dot", "Doctor, is it?"], ["Norb", "It's a DIPLOMA, Dot. High school."], ["Dot", "I've got a knee, if you're taking them."]]],
	["Kiran", "diploma", [["Kiran", "Class of this year, man! That makes me your senior."], ["Norb", "You're twenty FOUR."], ["Kiran", "Respect your elders."]]],
	["Lonesome Lou", "forecast", [["Lonesome Lou", "I went outside, son. Just to the step."], ["Norb", "How WAS it?"], ["Lonesome Lou", "Bigger than I left it."]]],
	["Mrs. Hendershot", "forecast", [["Mrs. Hendershot", "I've been on the television, I hear. Since 1983."], ["Norb", "Just your LAWN."], ["Mrs. Hendershot", "Then I'll want thirty five years of repeat fees, Norbert. In moss killer."]]],
	["Sheriff Buckley", "tenth", [["Sheriff Buckley", "Ida says you've been standing on a mat."], ["Norb", "It's a free COUNTRY."], ["Sheriff Buckley", "Just swamp gas, son. Coming UP through the mat."]]],
	["Mom", "tenth", [["Mom", "You've been out so much lately, sweetie! Have you met somebody?"], ["Norb", "I've met SEVERAL somebodies, Mom. They've got a clipboard."], ["Mom", "Well, that's how it starts."]]],
]


## What this person's still got to say, taken off the list. Empty if it's nothing.
static func next(who: String) -> Array:
	for q: Array in LIST:
		var k := "gs_%s_%s" % [q[1], q[0]]
		if q[0] == who and int(G.cases.get(q[1], 0)) < 0 and not G.looked.has(k):
			G.looked[k] = 1
			return q[2]
	return []
