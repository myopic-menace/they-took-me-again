class_name NeighborsSilly
extends RefCounted
## Three more stories for neighbors.gd, told from one neighbor to the next, as in neighbors_across.gd. Nobody learns anything in
## these. They're for in between the ones in neighbors_kept.gd.

const FACTS := ["The birthday song was in COURT for years. Every waiter in the country was singing a different one, to be safe.",
	"If you whisper to somebody, they whisper back. They can't help it. Try it on a TELLER.",
	["@Loretta", "Everybody's teeth are different, Loretta. Even twins'. So a smile's a FINGERPRINT you leave on a sandwich."]]

const TALES := {
	"hush": {"title": "Why Is Everybody Whispering?", "slow": [6], "after": "after", "end": "There's a sign outside the library. \"THIS IS MY VOICE.\"", "parts": [
		["Mom", [["Mom", "(Good morning, sweetie.)"], ["Norb", "(Why are we WHISPERING?)"], ["Mom", "(I don't know, hon. Ida was doing it.)"], ["Norb", "(Who's LISTENING?)"], ["Mom", "(I didn't like to ask. She seemed very sure.)"]]],
		["Mrs. Hendershot", [["Norb", "(What do you KNOW?)"], ["Mrs. Hendershot", "(Nothing, dear.)"], ["Norb", "(Then why are you whispering?)"], ["Mrs. Hendershot", "(\"8:05. Sheriff at gate. Whispers 'good morning.'\" When a man with a badge whispers at you, you don't shout back.)"], ["Norb", "(Did he look WORRIED?)"], ["Mrs. Hendershot", "(He looked like he was carrying a cake.)"]],
			["\"(It's a RAID.)\"", "\"(Somebody's ASLEEP.)\"", "\"(I've been ready for this for YEARS.)\""], [
				[["Mrs. Hendershot", "(On whom, dear? I've got a wash on.)"]],
				[["Mrs. Hendershot", "(All day? In the whole town? Well, I hope they feel better.)"]],
				[["Mrs. Hendershot", "(I can tell. You're the only one who's any good at it.)"]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "(Mornin', son.)"], ["Norb", "(Dale. What's the SITUATION?)"], ["Sheriff Buckley", "(I was hoping you'd know. I stopped for gas, and Dot was whispering. I figured somebody was behind the counter with her.)"], ["Norb", "(Was there?)"], ["Sheriff Buckley", "(I looked. It was only the hot dogs. So I whispered at them, too, to be safe.)"]]],
		["Dot", [["Norb", "(Dot. Blink twice if you're being ROBBED.)"], ["Dot", "(I've got a dollar ten in there. Be my guest.)"], ["Norb", "(So why are you WHISPERING?)"], ["Dot", "(Had a customer, first thing. She whispered. I whispered. It's good service.)"], ["Norb", "(WHO was it?)"], ["Dot", "(Ten dollars, regular, exact change. Told me my restroom sign has a comma in it.)"]]],
		["Ms. Quill", [["Norb", "(It started with YOU.)"], ["Ms. Quill", "What did, Mr. Plunkett?"], ["Norb", "(You bought gas. You WHISPERED at Dot. She whispered at the Sheriff. He whispered at Ida, and she whispered at my MOTHER. The whole town's been whispering since eight o'clock. WHAT DO YOU KNOW?)"], ["Ms. Quill", "..."], ["Ms. Quill", "Mr. Plunkett."], ["Ms. Quill", "This is my voice."]],
			["\"(...ALWAYS?)\"", "\"(So nobody's LISTENING.)\"", "\"(How do you order at a DRIVE-THRU?)\""], [
				[["Ms. Quill", "I was a cheerleader for one afternoon. They thought it was a gas leak."]],
				[["Ms. Quill", "In thirty years, Mr. Plunkett, not one person. It's in the job description."]],
				[["Ms. Quill", "I hold up a card."], ["Norb", "(What does it SAY?)"], ["Ms. Quill", "\"Shh. One small fries.\""]]]],
		["Mr. Fenn", [["Mr. Fenn", "GOOD MORNING!"], [null, "shake"], ["Norb", "..."], ["Norb", "(They'll HEAR you!)"], ["Mr. Fenn", "THEY'VE BEEN COMING IN ALL DAY WITH SORE THROATS! NOT ONE OF THEM CAN SPEAK UP! I'VE SOLD FORTY BOXES OF LOZENGES!"], ["Norb", "(It's not their throats. They're being POLITE.)"], ["Mr. Fenn", "WELL, IT'S GOING AROUND!"], ["Norb", "..."], ["Norb", "I think you just CURED it. I heard a car horn. I heard Dot tell somebody \"no\"."], ["Mr. Fenn", "(Oh, dear. I'd ordered more lozenges.)"]]],
		["Mom", [["Mom", "(Norbert.)"], ["Norb", "It's OVER, Mother. It was only Ms. Quill. That's how she TALKS."], ["Mom", "(I know, hon. Ida called.)"], ["Norb", "So why are you still WHISPERING?"], ["Mom", "(There's one piece of pie left.)"], ["Norb", "..."], ["Norb", "(Who KNOWS about this?)"]],
			["\"(Two FORKS.)\"", "\"(It's yours, Mother.)\"", "\"(Is it the PEACH?)\""], [
				[["Mom", "(They're already out, sweetie.)"]],
				[["Mom", "(It was, hon. That's why there's one piece.)"]],
				[["Mom", "(It's the peach.)"], ["Norb", "(SHUT THE DOOR.)"]]]],
	]},
	"beans": {"title": "How Many Beans?", "slow": [4, 5], "after": "after", "end": "The jar's back at the Gulp 'N' Blow. It's PICKLES now. I've put \"enough\".", "parts": [
		["Dot", [["Dot", "Quarter a guess. How many beans in the jar. Closest one takes it home."], ["Norb", "Six inches across. Nineteen around. You've got to allow for the SHOULDERS of the jar."], ["Norb", "..."], ["Norb", "Four thousand and twelve."], ["Dot", "Write it down."], ["Norb", "Am I RIGHT?"], ["Dot", "That's what the quarter's for."]]],
		["Kiran", [["Norb", "Did you do the BEANS?"], ["Kiran", "Oh, yeah, man. I put \"a lot\"."], ["Norb", "That's not a NUMBER, Kiran."], ["Kiran", "There was only a little line. I looked at the jar, and I thought, what do I really know for sure?"]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "I'm on sixty one, dear."], ["Norb", "You think there's SIXTY ONE?"], ["Mrs. Hendershot", "No, no. That's only today's. I started at one. I put in a quarter every morning, and I say the next number."], ["Norb", "That'll take you ten YEARS!"], ["Mrs. Hendershot", "Yes. But I'll be right, Norbert. I'll walk in there one day, and I'll be right."]],
			["\"That's a thousand DOLLARS.\"", "\"What if somebody's right FIRST?\"", "\"What do you even want with BEANS?\""], [
				[["Mrs. Hendershot", "Well, I don't smoke, dear."]],
				[["Mrs. Hendershot", "Then I'll have lost sixty one quarters. My sister lost a whole boat."]],
				[["Mrs. Hendershot", "I can't stand them. Harold used to hum."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "I've had to take the jar into custody, son."], ["Norb", "What did it DO?"], ["Sheriff Buckley", "There's been talk. Eunice came down from the North Side with a tape measure. She guessed a jar in 1966. She's a professional."], ["Norb", "And what did you do with HER?"], ["Sheriff Buckley", "I gave her a coffee, and I asked her to look at the wall."], ["Sheriff Buckley", "Then a fella offered me a bean, to look the other way. One bean. So now I don't know if it's one short, or one over."]]],
		["Dot", [["Dot", "Jar's back. I'm going to have to count them."], ["Norb", "You never COUNTED them?"], ["Dot", "I had eighty dollars in quarters. It didn't come up."], ["Norb", "..."], ["Dot", "So I sat up last night, and I did it. Every one, on the counter, in tens. You want to know?"], ["Norb", "YES."], ["Dot", "Four thousand and twelve."], [null, "shake"], ["Norb", "I'm... That's... I allowed for the SHOULDERS!"], ["Dot", "Then I went to find a pen. And Kiran came in. And he'd missed his lunch."]],
			["\"How many did he EAT?\"", "\"They were EVIDENCE.\"", "\"But you KNOW. You SAW it.\""], [
				[["Dot", "I asked him. He says, \"a lot\"."]],
				[["Dot", "They were navy beans. He had them on toast."]],
				[["Dot", "I know what was there last night. Contest says how many's in the jar."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "I counted what's left, son. Twice. I got three thousand nine hundred, and then the phone rang. Then I got three thousand eight hundred, and I'd been leaning on some."], ["Norb", "I had it RIGHT, Dale. To the BEAN."], ["Sheriff Buckley", "You did. Last night, for about a minute, there was nobody in this state more right than you."], ["Norb", "So who WON?"], ["Sheriff Buckley", "Well, I went down the whole sheet. There's only one answer on there that's still true."], ["Norb", "..."], ["Norb", "Don't SAY it."], ["Sheriff Buckley", "\"A lot.\""]]],
		["Mom", [["Mom", "Kiran came by, hon. He won a jar of beans, and he doesn't own a pan. So I've made chili."], ["Norb", "How many are IN there?"], ["Mom", "How many what, sweetie?"], ["Norb", "BEANS, Mother."], ["Mom", "Enough."], ["Norb", "..."], ["Norb", "THAT'S what I should've put."]],
			["\"I was right for a whole MINUTE.\"", "\"Did you save Ida one?\"", "\"Is there CORNBREAD?\""], [
				[["Mom", "I know, hon. The Sheriff called. He's never heard anybody so quiet."]],
				[["Mom", "I took her one bean, in an envelope. She said, \"Sixty two.\" She was thrilled."], ["Norb", "...That IS how many she was up to."]],
				[["Mom", "There's four thousand and twelve pieces, sweetheart."], ["Norb", "..."], ["Mom", "There's six."]]]],
	]},
	"other": {"title": "The Other N. Plunkett", "slow": [5, 6], "after": "after", "end": "My hat brush came back from Apple Creek. It's been USED. He does it the right way, with the nap.", "parts": [
		["Sheriff Buckley", [["Sheriff Buckley", "That was a heck of a speech, son."], ["Norb", "WHAT speech?"], ["Sheriff Buckley", "At the business lunch. It's in the paper. \"N. Plunkett brought the whole room to its feet.\""], ["Norb", "I've only done that ONCE. They were leaving."], ["Sheriff Buckley", "\"Mr. Plunkett is warm, brief, and beautifully dressed.\""], ["Norb", "...Somebody's using my NAME, Dale."], ["Sheriff Buckley", "I did wonder about \"brief\"."]]],
		["Loretta", [["Loretta", "Your X-rays came, sweetie. They're gorgeous."], ["Norb", "I haven't HAD any X-rays."], ["Loretta", "\"Plunkett, N.\" Not one filling. The doctor's put them up in the window."], ["Norb", "Those aren't my TEETH, Loretta."], ["Loretta", "I did say to him, that can't be Norbert. This one's smiling."], ["Norb", "I'm smiling NOW."], ["Loretta", "...Where, sweetie?"]]],
		["Ms. Quill", [["Ms. Quill", "Mr. Plunkett, I owe you an apology. I had you down as overdue. I've had to write \"overdue, but generous\"."], ["Norb", "Generous HOW?"], ["Ms. Quill", "The check for the reading lamps. \"N. Plunkett. With thanks for the quiet.\""], ["Norb", "He's DONATING. In my NAME."]],
			["\"He's a COPY. They made a better one.\"", "\"He's from the FUTURE. It goes well.\"", "\"Did the check CLEAR?\""], [
				[["Ms. Quill", "Then I'd like to know where one sends off for them. I have a sister."]],
				[["Ms. Quill", "In that case, Mr. Plunkett, you're going to learn to use a bookmark. I'm very moved."]],
				[["Ms. Quill", "The same day. I looked at your name for quite a while. I had to sit."]]]],
		["Odessa", [["Norb", "There's TWO of me, Odessa."], ["Odessa", "Sure there is. N. Plunkett, 300 Maple Street, Pudding Falls. And N. Plunkett, 300 Maple Street, Apple Creek. Nathaniel. He sells insurance."], ["Norb", "You KNEW?"], ["Odessa", "Baby, every town's got a Maple Street. The machine in Cleveland can't tell you apart. I send his on, when I catch it."], ["Norb", "What if it goes the other WAY? What if somebody wrote to ME?"], ["Odessa", "Like who?"], ["Norb", "...The Governor. I've sent him thirty LETTERS. He's never written BACK."], ["Odessa", "..."], ["Odessa", "Oh, baby. He wrote back thirty times."]]],
		["Mom", [["Mom", "A Nathaniel called for you, hon. Such a nice man. He asked if we'd had any trouble with the Moon."], ["Norb", "He's been READING them."], ["Mom", "All thirty. He thought they were for him. He says he couldn't think what he'd done, but the Governor seemed so tired."], ["Norb", "And NOW what?"], ["Mom", "Well, he got interested, sweetie. He hasn't slept since the weekend. He wanted to know where you bought your hat."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "That speech fella's in the paper again, son. It didn't go as well."], ["Norb", "What did he SAY?"], ["Sheriff Buckley", "\"Plunkett stuns lunch. 'Ask yourselves who chose these napkins,' he told a silent room, and left by the kitchen.\""], ["Norb", "..."], ["Norb", "He went out through the KITCHEN. I've been trying to tell people about the kitchen for YEARS."]],
			["\"I've got to STOP him.\"", "\"I've got to MEET him.\"", "\"Who DID choose the napkins?\""], [
				[["Sheriff Buckley", "I'd let him run it off, son. We did with you."], ["Norb", "I'm still RUNNING."], ["Sheriff Buckley", "It's a big yard."]],
				[["Sheriff Buckley", "Would you want to? There'd be nobody to disagree with."], ["Norb", "...One of us would have to be WRONG."]],
				[["Sheriff Buckley", "I made a call. Nobody'll say."], ["Norb", "NOBODY'LL SAY, DALE."], ["Sheriff Buckley", "...I didn't care for it either."]]]],
		["Odessa", [["Odessa", "Next. It's you. This came over from Apple Creek, by hand. He won't use the machine now."], ["Norb", "\"Dear N. Here's your Governor. I've gone back to insurance. My wife asked me to.\""], ["Norb", "\"I kept the last one. It says, 'Dear Mr. Plunkett, please stop.' It's the nicest thing anybody from the state ever sent me.\""], ["Norb", "\"P.S. They've asked for you, next time. The lunch. I told them you're the one who can FINISH it.\""], ["Odessa", "You going to do it?"]],
			["\"I'll be warm, and brief.\"", "\"I'll need a KITCHEN.\"", "\"I'll send him my hat brush.\""], [
				[["Odessa", "Baby, pick one."]],
				[["Odessa", "They've given you the table right next to it."], ["Norb", "...He TOLD them."]],
				[["Odessa", "That's two forty. You want tracking?"], ["Norb", "NO."], ["Odessa", "I don't know why I asked."]]]],
	]},
	"gus": {"title": "Happy Birthday, Gus", "slow": [5], "after": "after", "end": "There's a banner up outside the diner. \"GUS DAY\". The date's on a hook, so it comes off.", "parts": [
		["Wanda", [["Wanda", "You missed it last night, sugar. The whole counter sang."], ["Norb", "Sang WHAT?"], ["Wanda", "\"Happy Birthday.\" To Gus."], ["Norb", "Gus's birthday's in MARCH, Wanda. I've got it on FILE."], ["Wanda", "Well, he had a candle on his pie."], ["Norb", "Who PUT it there?"], ["Wanda", "I did, hon. The bulb went, over his stool. He couldn't find his fork."]]],
		["Gus", [["Norb", "It's NOT your birthday."], ["Gus", "Nope."], ["Norb", "You blew out the CANDLE!"], ["Gus", "It was drippin' on the crust."], ["Norb", "You could've SAID something."], ["Gus", "They'd gotten to the second verse."], ["Norb", "There ISN'T a second verse."], ["Gus", "Is now. Got a cow in it."]],
			["\"How old do they think you ARE?\"", "\"Did you make a WISH?\"", "\"I've got to TELL them.\""], [
				[["Gus", "They went with seventy. I'm sixty eight. I didn't mind roundin'."]],
				[["Gus", "Yep."], ["Norb", "What FOR?"], ["Gus", "Whipped cream. Came right over with it."]],
				[["Gus", "Go ahead."], ["Norb", "..."], ["Gus", "They're knittin'."]]]],
		["Dot", [["Dot", "Two dollars. It's for Gus's present."], ["Norb", "It isn't his BIRTHDAY, Dot."], ["Dot", "I know. He was in here on his birthday. He bought a wiper."], ["Norb", "Then why are you COLLECTING?"], ["Dot", "I'm at forty one dollars. I'm not walking around town giving it back."], ["Norb", "..."], ["Dot", "Two dollars."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "I'm doing the banner, son. Is there an I in \"seventieth\"?"], ["Norb", "It's not his BIRTHDAY, Dale. It's in March. He's SIXTY EIGHT."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I signed a proclamation."], ["Norb", "Proclaiming WHAT?"], ["Sheriff Buckley", "Gus Day. There's a parade. He's leading it."], ["Norb", "Who's he LEADING?"], ["Sheriff Buckley", "It's a short parade."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "It's his ninth this year, dear."], ["Norb", "His ninth WHAT?"], ["Mrs. Hendershot", "Birthday. I can see the counter from here, with the good glasses. \"January 11th. Bulb goes out. Candle. Pie. Singing. February 2nd. Bulb goes out. Candle. Pie.\""], ["Norb", "That's a very unlucky BULB."], ["Mrs. Hendershot", "\"6:58. Gus stretches. 6:59. Bulb goes out.\""], ["Norb", "..."], ["Norb", "He's UNSCREWING it."]],
			["\"I've got to report this.\"", "\"NINE pies.\"", "\"Why has nobody NOTICED?\""], [
				[["Mrs. Hendershot", "To whom, dear? The Sheriff does the harmony."]],
				[["Mrs. Hendershot", "Ten, dear. On his real one, he had two."]],
				[["Mrs. Hendershot", "Oh, I think people like a song. You don't look up, if you're enjoying yourself."]]]],
		["Gus", [["Norb", "The BULB, Gus."], ["Gus", "..."], ["Gus", "Yep."], ["Norb", "NINE times!"], ["Gus", "First one was the bulb."], ["Norb", "You've had a PARADE. You've got forty one dollars' worth of SOCKS."], ["Gus", "Cows've got most of 'em on."], ["Norb", "I ought to tell the whole TOWN."], ["Gus", "Yep."], ["Gus", "Yours is loose, too. The one over your stool. I gave it a quarter turn."], ["Norb", "..."], ["Norb", "What kind of PIE?"]]],
		["Wanda", [["Norb", "I'll just have a coffee. I'll have it RIGHT here. Under this light."], ["Wanda", "Sure, hon."]]],
	]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("beans"): add.call("nb_pickles", "sign", 39.4, 62.6, {"t": "HOW MANY\nPICKLES?\n25 CENTS", "w": 1.4, "h": 0.9, "y": 0.5, "px": 0.2, "c": "4a7a3a"}, "Dot's next contest", ["\"HOW MANY PICKLES? 25 CENTS.\" Somebody's written \"KIRAN: STAY OUT\" underneath.", "I can see nine. That's what they WANT me to see. There's a whole MIDDLE to that jar."])
	if over.call("gus"): add.call("nb_gusday", "sign", 14.6, 64.6, {"t": "GUS DAY\nTODAY", "w": 1.7, "h": 0.8, "y": 0.6, "px": 0.26, "c": "b8483a"}, "The Gus Day banner", ["\"GUS DAY. TODAY.\" The \"TODAY\"'s on a hook. There's one behind it that says \"SOON\".", "\"PARADE AT SIX. BRING YOURSELF.\" That's how many people it NEEDS.", "Somebody's put \"HAPPY 70TH\" on the back. And \"71ST\". And \"72ND\". He's had a busy YEAR."])
