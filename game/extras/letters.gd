class_name Letters
## Private messages on DoYourOwn 2.0. The regulars write to him, one at a time, about something they wouldn't put on the board.
## Four letters each, a while apart, with an answer to pick for every one. How he answers most often decides how each one signs off,
## and everybody leaves him a line for his signature. Read on the forum's MESSAGES tab (Forum.Desk).

const GAP := 300.0 # how many seconds of playing between somebody's letters

## says: what they write. re: [what he answers, what comes back, how that was: "k" kind, "r" right, "o" odd].
## end: how they sign off, by how he's mostly been. sign: what he can put under his posts afterwards.
const WHO := {
	"GasMan_Dale": {"rank": 1, "sign": "\"It was gas. (?)\"", "parts": [
		{"says": "Norbert. I'd like to keep this off the board.\n\nI've got a jar in the garage. It's from August of 1991. The label says GAS. It's started to hum.",
			"re": [["Are you all right, Dale?", "I'm sixty three, and I'm writing to a man in a cape about a jar. I've been better. Thank you for asking.", "k"], ["So it ISN'T gas.", "I said it's humming. Gas can hum. You should've been at the lodge after chili night.", "r"], ["What NOTE is it humming?", "My sister says B flat. She was in the choir. I hadn't thought to ask it.", "o"]]},
		{"says": "I've moved it behind the paint. It's still going.\n\nI'll tell you where it's from. I was on the county road. There was a light, and there was a door in the light. I drove home and I said it was gas. That's the first time I ever said it.",
			"re": [["Why did you SAY gas?", "My father asked what I'd seen. He'd had a long day. I picked the smallest thing I could think of.", "k"], ["You SAW one. You've ALWAYS seen one.", "I had a mortgage and a bowling team, Norbert. A man with a bowling team saw gas.", "r"], ["Did the door open in, or OUT?", "...Out. Thirty some years, and nobody's ever asked me that.", "o"]]},
		{"says": "I've decided to open it. I've got gloves on. I've got the window up. I've got a sandwich.\n\nIf you don't hear from me, the tomatoes want water.",
			"re": [["Wait. Stay on the LINE.", "You can't hear a jar over a message board. But I've left the screen on. It's a bit like you're here.", "k"], ["Don't touch the RIM. It's EVIDENCE.", "It's my jar. ...I've stopped touching the rim.", "r"], ["Eat the sandwich FIRST.", "That's the first good advice you've given me since 2004.", "o"]]},
		{"says": "Well. The hum was an electric toothbrush. It had fallen down behind the paint.\n\nI opened the jar anyway. It didn't smell like anything. But for about a second, the garage had that light in it. The same one. Then it was a jar.",
			"re": [["What did you DO?", "I put the lid back on. I know. There's nothing in it now. I like it better labeled.", "k"], ["So what WAS it, Dale?", "It was gas, Norbert.\n\n...I've put a question mark on the label.", "r"], ["Can I have the JAR?", "It's in the mail. Don't open it near your mother.", "o"]]}],
		"end": {"k": "You're easier to talk to in here than out there. If you tell them I said so, it was gas.", "r": "I'll be arguing with you again on Monday. I look forward to it, if you must know.", "o": "My sister says you're a very odd man. She'd like you to come to supper."}},
	"FirstGuy": {"rank": 2, "sign": "\"Second, and proud of it.\"", "parts": [
		{"says": "hey. private question\n\ndoes it say anywhere who posted first. like ever. on the whole board",
			"re": [["Why do you ask?", "no reason. theres a reason. ill tell u later", "k"], ["ME. 1999. \"Hello is anybody there.\"", "oh. ok. cool. im fine. its fine", "r"], ["Define FIRST.", "dont do this to me man", "o"]]},
		{"says": "ok so im a twin. hes four minutes older\n\nevery year its his name first on the cake. its alphabetical AND its by age. i cant win",
			"re": [["That's a lot of CAKES.", "31 cakes. thank u. nobody ever counts the cakes", "k"], ["SOMEBODY'S got to be second.", "wow. did u read that on a mug", "r"], ["Have your OWN cake. A day EARLY.", "...write that down. no wait ill write it down. first", "o"]]},
		{"says": "he made an account. he doesnt even like aliens. he likes BOATS\n\nwe both posted at 9:00 and HIS IS ON TOP",
			"re": [["Do you want me to move yours up?", "no. it wouldnt count. but ur the first person who ever offered", "k"], ["I've checked the logs. To the SECOND.", "he won by 4. four seconds. its ALWAYS four", "r"], ["I'll ban BOATS.", "lmao hed cry. do it. dont do it. do it for one minute", "o"]]},
		{"says": "update. i asked him about it. he said he never noticed\n\nhe said he thought WE were first. like both of us. he says \"we\" about being BORN",
			"re": [["That's rather NICE.", "i know. its really annoying", "k"], ["He was only ahead by FOUR MINUTES.", "he says he was just checking it was ok out there. i gotta go theres something in my eye", "r"], ["Then who's SECOND?", "our sister. shes FURIOUS", "o"]]}],
		"end": {"k": "first to say thanks. i checked. nobody else has said it yet", "r": "ur a weird guy but u did the math", "o": "hes reading ur cape posts now. he laughed at one. out loud. on a boat"}},
	"SourceGuy": {"rank": 3, "sign": "\"A. Hat, personal communication, 2003.\"", "parts": [
		{"says": "I'm tracing something. \"There's a man in Pudding Falls who has never taken his hat off.\"\n\nIt's cited in eleven places. Not one of them says where it's from. Do you know the source?",
			"re": [["What'll you do when you FIND it?", "File it. ...I hadn't planned any further than that. It's mostly the looking.", "k"], ["That's ME.", "You're the subject. That isn't the same as the source. Please don't contaminate this.", "r"], ["It's a TRILBY.", "Noted. That's a twelfth version.", "o"]]},
		{"says": "It was in a church newsletter. They got it from a bowling league. The bowling league got it from a placemat.\n\nI've ordered the placemat.",
			"re": [["How much WAS it?", "Thirty one dollars. I've told my roommate it was eight.", "k"], ["Placemats AREN'T peer reviewed.", "This one's got a maze on it. The maze has been checked.", "r"], ["What's on the BACK?", "A children's menu, and a number to call. I called it. It's Wanda.", "o"]]},
		{"says": "Wanda had it from a customer. Booth four, 2003. He told her himself.\n\nHe left a thirty cent tip, and a diagram.",
			"re": [["She KEPT it?", "She keeps everything. She's the best archive in the county, and there's pie.", "k"], ["I'd have tipped MORE than that.", "I didn't say it was you. I notice that you did.", "r"], ["Describe the DIAGRAM.", "A hat. An arrow. The word \"NEVER\". The handwriting leans to the left.", "o"]]},
		{"says": "So it's you. You told Wanda, Wanda told the placemat, and it went all the way around. A man said a thing about himself once, and now it's true in eleven places.\n\nI've never closed one before. I don't know what to do with my hands.",
			"re": [["Pick another one. I'll HELP.", "Would you? I've got one about a duck. It goes back to the 1800s.", "k"], ["So I was RIGHT. Before EVERYBODY.", "Yes. I've checked it four ways. I'll never say it again, so take a screenshot.", "r"], ["Cite me as \"Anonymous HAT\".", "\"A. Hat, personal communication, 2003.\" It's beautiful.", "o"]]}],
		"end": {"k": "You're a reliable source, Norbert. I don't say that. I looked it up, and I've never said that.", "r": "I've written your name on the folder. In pen.", "o": "My roommate's found the placemat. He's done the maze. I'll have to order another one."}},
	"TinRoofTed": {"rank": 4, "sign": "\"There's always something on the roof.\"", "parts": [
		{"says": "IT'S ON THE ROOF AGAIN. TEN IN THE MORNING. THUMP. THEN NOTHING\n\nI LIVE ALONE. I'M NOT SCARED. I'M TYPING THIS FROM THE BATH. THERE'S NO WATER IN IT",
			"re": [["Stay in the bath. I'm WITH you.", "IT'S A GOOD BATH. IT'S CAST IRON", "k"], ["Every day? Or only WEEKDAYS?", "...NOT SUNDAYS. WHAT DOES IT DO ON SUNDAYS", "r"], ["Thump BACK.", "I DID. WITH A BROOM. IT DIDN'T COME ON THURSDAY. I THINK I HURT ITS FEELINGS", "o"]]},
		{"says": "I'VE KEPT A LOG. 10:05. 10:05. 10:11 (RAIN).\n\nIT DOESN'T COME ON HOLIDAYS. WHAT KIND OF ALIEN GETS COLUMBUS DAY",
			"re": [["One with a FAMILY.", "THAT MAKES IT BETTER SOMEHOW", "k"], ["A FEDERAL one.", "OH NO", "r"], ["Leave it a MUFFIN.", "I PUT ONE IN THE GUTTER. SOMETHING TOOK IT. IT WAS A SQUIRREL. WE MADE EYE CONTACT", "o"]]},
		{"says": "DOT'S COMING WITH THE LONG LADDER. SHE'S DOING IT FOR SOUP\n\nWHAT IF IT'S NICE UP THERE, AND I'VE BEEN SHOUTING AT IT",
			"re": [["Then say SORRY. Nicely.", "I'VE WRITTEN IT A CARD", "k"], ["Photograph EVERYTHING.", "MY PHONE'S ON THE WALL. IT ONLY PHOTOGRAPHS THE WALL", "r"], ["Send the soup up FIRST.", "DOT SAYS THE SOUP'S HERS", "o"]]},
		{"says": "It's the mail. There's no number on my porch, and he's got a good arm. There's four years of packages up there.\n\nSlippers. A calendar. Four birthday cards from my sister. I thought she'd stopped.\n\n(I've turned the big letters off. I was only shouting over the thumping.)",
			"re": [["CALL her, Ted.", "I did. She picked up before it rang. She's coming on Saturday. I've got slippers for both of us.", "k"], ["So it WASN'T aliens.", "One of the packages isn't addressed to anybody, and it ticked at Dot. She put it back. I said that's fine.", "r"], ["What's on the CALENDAR?", "Barns. It's four years old. It comes right again now and then, if you don't look at the top.", "o"]]}],
		"end": {"k": "It's quiet up there now. I left the broom out, in case it wants to talk.", "r": "I've put a number on the porch. It's my shoe size. I couldn't remember the real one.", "o": "The squirrel's had all four muffins. I've started making them smaller. He's noticed."}},
	"User41207": {"rank": 5, "sign": "\"same\"", "parts": [
		{"says": "hi. you don't have to answer this.",
			"re": [["I'm ANSWERING it.", "oh. ok. I didn't have a second part.", "k"], ["You've said \"same\" 1,204 times. I COUNTED.", "it was usually the same.", "r"], ["Same.", "ha.", "o"]]},
		{"says": "I work nights. the toll booth, on the old bridge. it's about six cars.\n\nI read the board in between. sometimes I read it to the cars.",
			"re": [["What do the cars SAY?", "\"keep the change\", mostly. one of them asked what happened with the ducks.", "k"], ["Why don't you ever POST?", "you all seem to be in the middle of something.", "r"], ["Is the bridge REAL?", "it was this morning. I'll check.", "o"]]},
		{"says": "they're putting a machine in. it says thank you in a man's voice. Friday's my last night.\n\nI don't know why I'm telling you. I think it's because you'll say it's a conspiracy.",
			"re": [["What will you do with your NIGHTS?", "I thought I'd see what's at the other end of the bridge. I've only ever done this side.", "k"], ["It IS one. WHOSE voice?", "...I looked it up. his name's Trevor. he lives in Ohio. you're right. that's something.", "r"], ["Unplug it. Do the voice YOURSELF.", "I did, for an hour. nobody noticed. one lady said the machine sounded tired.", "o"]]},
		{"says": "that was Friday. seven cars came, and all of them stopped.\n\none was a man with an empty jar. one had slippers on. a lady in a housecoat gave me a casserole, and told me to sit up straight.\n\nsomebody must have told them. this is the most I've ever typed.",
			"re": [["I might have MENTIONED it.", "I know. the note was signed \"ANONYMOUS (TRUTHHOUND_88)\".", "k"], ["Seven's ONE more than average.", "I wrote it in the book. under \"remarks\".", "r"], ["Did the casserole have CHIPS on top?", "yes. is it always like that? it's the best thing I've ever eaten in a toll booth.", "o"]]}],
		"end": {"k": "I sleep at night now. it's fine. it's dark. I'll still look in. same time tomorrow?", "r": "I kept the book. it's mostly your posts.", "o": "there's another toll booth at the other end of the bridge. there's a guy in it. he said \"same\"."}},
	"TruthHound_89": {"rank": 6, "sign": "\"I told me so.\"", "parts": [
		{"says": "Hello, TruthHound_88. You don't know me.\n\nI'm TALLER than you, and I think you're doing a GREAT job.",
			"re": [["Thank you. FINALLY.", "You're welcome. You've got excellent taste in hats. I can tell from HERE.", "k"], ["How MUCH taller?", "You'll find out. When you're OLDER.", "r"], ["That's exactly what I'D say.", "This message was sent automatically. TruthHound_89 is away from his desk.", "o"]]},
		{"says": "Are you still in the basement?\n\nIf YES: good. The ceiling's holding up the house, and so are you.\n\nIf NO: then who's watching the RADIO?",
			"re": [["Still here. The radio's ON.", "This message was sent automatically. It's number 2 of 4. (I KNEW you'd be there.)", "k"], ["How do you know about the RADIO?", "If you're asking that, you've forgotten. I said you'd forget. I wrote it on the back of the", "r"], ["Quick. What's the PASSWORD?", "It's the same one. I hope you've CHANGED it by now.", "o"]]},
		{"says": "You'll have worked it out. It's me. It's YOU.\n\nI'm writing this in 2006, and I've set it to go out when you make Deputy Moderator. I KNEW we'd make Deputy.\n\nMom's calling me up for dinner. It's the good one. I hope she still makes it.",
			"re": [["She does. She makes it on TUESDAYS now.", "TruthHound_89 can't answer. He's gone up to dinner.", "k"], ["You took all this time to WRITE to me?", "It isn't late. It's SCHEDULED.", "r"], ["Buy shares in RANCH.", "Couldn't be delivered. 2006 isn't accepting messages.", "o"]]},
		{"says": "This is the last one. I've only got three questions.\n\n1. Did they COME?\n2. Did anybody BELIEVE us?\n3. Is there somebody to TELL?\n\nIf it's no, that's all right. Go upstairs, and see if there's pie.",
			"re": [["Yes. Yes. ...Yes.", "Seen by TruthHound_89. (He was last here a very long time ago. In his picture, the hat's too big for him.)", "k"], ["We were RIGHT. Except about the DUCK.", "Seen by TruthHound_89. (He's put a star next to it. He puts a star next to everything.)", "r"], ["There's PIE.", "Seen by TruthHound_89. (He'd like it on record that he said so FIRST.)", "o"]]}],
		"end": {"k": "P.S. Be nice to Mom. Be nice to US.", "r": "P.S. I never doubted you. I doubted the MOON.", "o": "P.S. If you're reading this, I still owe you eleven dollars."}},
}

const MEDALS := {"le_all": ["Pen Pals", "Six people wrote to me. One of them was ME.", "Answer every private message on the forum."]}


static func medal(_id: String) -> bool:
	return WHO.keys().all(func(who: String) -> bool: return over(who))


static func box() -> Dictionary:
	return Extras.box("letters")


static func said(who: String) -> Array: # what he's answered so far, as numbers
	return box().get(who, {}).get("said", [])


static func over(who: String) -> bool:
	return said(who).size() >= WHO[who].parts.size()


## Whether there's a letter from them that he hasn't answered.
static func waiting(who: String) -> bool:
	if Forum.rank() < int(WHO[who].rank) or over(who): return false
	var since := G.seconds - float(box().get(who, {}).get("at", 0.0))
	return said(who).is_empty() or since >= GAP or since < 0.0 # before it was sent: he's started the whole thing over


## Everybody who's written at all, the ones still waiting first.
static func all() -> Array:
	var l := WHO.keys().filter(func(who: String) -> bool: return waiting(who) or not said(who).is_empty())
	return l.filter(func(who: String) -> bool: return waiting(who)) + l.filter(func(who: String) -> bool: return not waiting(who))


static func new_ones() -> int:
	return WHO.keys().filter(func(who: String) -> bool: return waiting(who)).size()


static func answer(who: String, i: int) -> void:
	var l := said(who).duplicate()
	l.append(i)
	box()[who] = {"said": l, "at": G.seconds}


## How he's mostly been with them. When it's even, it's how he was last.
static func manner(who: String) -> String:
	var n := {"k": 0, "r": 0, "o": 0}
	var last := "k"
	var l := said(who)
	for i in l.size():
		last = WHO[who].parts[i].re[int(l[i])][2]
		n[last] += 1
	for k: String in n:
		if n[k] > n[last]: last = k
	return last


## The lines they've left him, for under his posts.
static func signs() -> Array:
	return WHO.keys().filter(func(who: String) -> bool: return over(who)).map(func(who: String) -> String: return WHO[who].sign)
