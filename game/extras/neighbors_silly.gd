class_name NeighborsSilly
extends RefCounted
## Three more stories for neighbors.gd, told from one neighbor to the next, as in neighbors_across.gd. Nobody learns anything in
## these. They're for in between the ones in neighbors_kept.gd.

const FACTS := ["The birthday song was in COURT for years. Every waiter in the country was singing a different one, to be safe.",
	"If you whisper to somebody, they whisper back. They can't help it. Try it on a TELLER.",
	["@Loretta", "Everybody's teeth are different, Loretta. Even twins'. So a smile's a FINGERPRINT you leave on a sandwich."]]

const TALES := {
	"beans": {"title": "How Many Beans?", "slow": [4, 5], "after": "after", "end": "The jar's back at the Gulp 'N' Blow. It's PICKLES now. I've put \"enough\".", "parts": [
		["Dot", [["Dot", "Quarter a guess. How many beans in the jar. Closest one takes it home."], ["Norb", "Six inches across. Nineteen around. You've got to allow for the shoulders of the jar."], ["Norb", "..."], ["Norb", "Four thousand and twelve."], ["Dot", "Write it down."], ["Norb", "Am I right?"], ["Dot", "That's what the quarter's for."]]],
		["Kiran", [["Norb", "Did you do the beans?"], ["Kiran", "Oh, yeah, man. I put \"a lot\"."], ["Norb", "That's not a number, Kiran."], ["Kiran", "There was only a little line. I looked at the jar, and I thought, what do I really know for sure?"]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "I'm on sixty one, dear."], ["Norb", "You think there's SIXTY ONE?"], ["Mrs. Hendershot", "No, no. That's only today's. I started at one. I put in a quarter every morning, and I say the next number."], ["Norb", "That'll take you ten years!"], ["Mrs. Hendershot", "Yes. But I'll be right, Norbert. I'll walk in there one day, and I'll be right."]],
			["\"That's a thousand DOLLARS.\"", "\"What if somebody's right FIRST?\"", "\"What do you even want with BEANS?\""], [
				[["Mrs. Hendershot", "Well, I don't smoke, dear."]],
				[["Mrs. Hendershot", "Then I'll have lost sixty one quarters. My sister lost a whole boat."]],
				[["Mrs. Hendershot", "I can't stand them. Harold used to hum."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "I've had to take the jar into custody, son."], ["Norb", "What did it do?"], ["Sheriff Buckley", "There's been talk. Eunice came down from the North Side with a tape measure. She guessed a jar in 1966. She's a professional."], ["Norb", "And what did you do with her?"], ["Sheriff Buckley", "I gave her a coffee, and I asked her to look at the wall."], ["Sheriff Buckley", "Then a fella offered me a bean, to look the other way. One bean. So now I don't know if it's one short, or one over."]]],
		["Dot", [["Dot", "Jar's back. I'm going to have to count them."], ["Norb", "You never counted them?"], ["Dot", "I had eighty dollars in quarters. It didn't come up."], ["Norb", "..."], ["Dot", "So I sat up last night, and I did it. Every one, on the counter, in tens. You want to know?"], ["Norb", "YES."], ["Dot", "Four thousand and twelve."], [null, "shake"], ["Norb", "I'm... That's... I allowed for the SHOULDERS!"], ["Dot", "Then I went to find a pen. And Kiran came in. And he'd missed his lunch."]],
			["\"How many did he EAT?\"", "\"They were EVIDENCE.\"", "\"But you KNOW. You SAW it.\""], [
				[["Dot", "I asked him. He says, \"a lot\"."]],
				[["Dot", "They were dry beans, hon. He said they were a little crunchy."]],
				[["Dot", "I know what was there last night. Contest says how many's in the jar."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "I counted what's left, son. Twice. I got three thousand nine hundred, and then the phone rang. Then I got three thousand eight hundred, and I'd been leaning on some."], ["Norb", "I had it right, Dale. To the bean."], ["Sheriff Buckley", "You did. Last night, for about a minute, there was nobody in this state more right than you."], ["Norb", "So who won?"], ["Sheriff Buckley", "Well, I went down the whole sheet. There's only one answer on there that's still true."], ["Norb", "..."], ["Norb", "Don't SAY it."], ["Sheriff Buckley", "\"A lot.\""]]],
		["Mom", [["Mom", "Kiran came by, hon. He won a jar of beans, and he doesn't own a pan. So I've made chili."], ["Norb", "How many are in there?"], ["Mom", "How many what, sweetie?"], ["Norb", "Beans, Mother."], ["Mom", "Enough."], ["Norb", "..."], ["Norb", "THAT'S what I should've put."]],
			["\"I was right for a whole MINUTE.\"", "\"Did you save Ida one?\"", "\"Is there CORNBREAD?\""], [
				[["Mom", "I know, hon. The Sheriff called. I wrote it on the calendar."]],
				[["Mom", "I took her one bean, in an envelope. She said, \"Sixty two.\" She was thrilled."], ["Norb", "...That IS how many she was up to."]],
				[["Mom", "There's four thousand and twelve pieces, sweetheart."], ["Norb", "..."], ["Mom", "There's six."]]]],
	]},
	"other": {"title": "The Other N. Plunkett", "slow": [5, 6], "after": "after", "end": "My hat brush came back from Apple Creek. It's been USED. He does it the right way, with the nap.", "parts": [
		["Sheriff Buckley", [["Sheriff Buckley", "That was a heck of a speech, son."], ["Norb", "What speech?"], ["Sheriff Buckley", "At the business lunch. It's in the paper. \"N. Plunkett brought the whole room to its feet.\""], ["Norb", "I've only done that once. They were leaving."], ["Sheriff Buckley", "\"Mr. Plunkett is warm, brief, and beautifully dressed.\""], ["Norb", "...Somebody's using my name, Dale."], ["Sheriff Buckley", "I did wonder about \"brief\"."]]],
		["Loretta", [["Loretta", "Your X-rays came, sweetie. They're gorgeous."], ["Norb", "I haven't had any X-rays."], ["Loretta", "\"Plunkett, N.\" Not one filling. The doctor's put them up in the window."], ["Norb", "Those aren't my TEETH, Loretta."], ["Loretta", "I did say to him, that can't be Norbert. This one's smiling."], ["Norb", "I'm smiling now."], ["Loretta", "...Where, sweetie?"]]],
		["Ms. Quill", [["Ms. Quill", "Mr. Plunkett, I owe you an apology. I had you down as overdue. I've had to write \"overdue, but generous\"."], ["Norb", "Generous how?"], ["Ms. Quill", "The check for the reading lamps. \"N. Plunkett. With thanks for the quiet.\""], ["Norb", "He's donating. In my NAME."]],
			["\"He's a COPY. They made a better one.\"", "\"He's from the FUTURE. It goes well.\"", "\"Did the check CLEAR?\""], [
				[["Ms. Quill", "Then I'd like to know where one sends off for them. I have a sister."]],
				[["Ms. Quill", "In that case, Mr. Plunkett, you're going to learn to use a bookmark. I'm very moved."]],
				[["Ms. Quill", "The same day. I looked at your name for quite a while. I had to sit."]]]],
		["Odessa", [["Norb", "There's two of me, Odessa."], ["Odessa", "Sure there is. N. Plunkett, 300 Maple Street, Pudding Falls. And N. Plunkett, 300 Maple Street, Apple Creek. Nathaniel. He sells insurance."], ["Norb", "You knew?"], ["Odessa", "Baby, every town's got a Maple Street. The machine in Cleveland can't tell you apart. I send his on, when I catch it."], ["Norb", "What if it goes the other way? What if somebody wrote to me?"], ["Odessa", "Like who?"], ["Norb", "...The Governor. I've sent him thirty letters. He's never written BACK."], ["Odessa", "..."], ["Odessa", "Oh, baby. He wrote back thirty times."]]],
		["Mom", [["Mom", "A Nathaniel called for you, hon. Such a nice man. He asked if we'd had any trouble with the Moon."], ["Norb", "He's been reading them."], ["Mom", "All thirty. He thought they were for him. He says he couldn't think what he'd done, but the Governor seemed so tired."], ["Norb", "And now what?"], ["Mom", "Well, he got interested, sweetie. He hasn't slept since the weekend. He wanted to know where you bought your hat."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "That speech fella's in the paper again, son. It didn't go as well."], ["Norb", "What did he say?"], ["Sheriff Buckley", "\"Plunkett stuns lunch. 'Ask yourselves who chose these napkins,' he told a silent room, and left by the kitchen.\""], ["Norb", "..."], ["Norb", "He went out through the KITCHEN. I've been trying to tell people about the kitchen for YEARS."]],
			["\"I've got to STOP him.\"", "\"I've got to MEET him.\"", "\"Who DID choose the napkins?\""], [
				[["Sheriff Buckley", "I'd let him run it off, son. We did with you."], ["Norb", "I'm still running."], ["Sheriff Buckley", "It's a big yard."]],
				[["Sheriff Buckley", "Would you want to? There'd be nobody to disagree with."], ["Norb", "...One of us would have to be wrong."]],
				[["Sheriff Buckley", "I made a call. Nobody'll say."], ["Norb", "NOBODY'LL SAY, DALE."], ["Sheriff Buckley", "...I didn't care for it either."]]]],
		["Odessa", [["Odessa", "Next. It's you. This came over from Apple Creek, by hand. He won't use the machine now."], ["Norb", "\"Dear N. Here's your Governor. I've gone back to insurance. My wife asked me to.\""], ["Norb", "\"I kept the last one. It says, 'Dear Mr. Plunkett, please stop.' It's the nicest thing anybody from the state ever sent me.\""], ["Norb", "\"P.S. They've asked for you, next time. The lunch. I told them you're the one who can FINISH it.\""], ["Odessa", "You going to do it?"]],
			["\"I'll be warm, and brief.\"", "\"I'll need a KITCHEN.\"", "\"I'll send him my hat brush.\""], [
				[["Odessa", "Baby, pick one."]],
				[["Odessa", "They've given you the table right next to it."], ["Norb", "...He told them."]],
				[["Odessa", "That's two forty. You want tracking?"], ["Norb", "NO."], ["Odessa", "I don't know why I asked."]]]],
	]},
	"gus": {"title": "Happy Birthday, Gus", "slow": [5], "after": "after", "end": "There's a banner up outside the diner. \"GUS DAY\". The date's on a hook, so it comes off.", "parts": [
		["Wanda", [["Wanda", "You missed it last night, sugar. The whole counter sang."], ["Norb", "Sang what?"], ["Wanda", "\"Happy Birthday.\" To Gus."], ["Norb", "Gus's birthday's in March, Wanda. I've got it on file."], ["Wanda", "Well, he had a candle on his pie."], ["Norb", "Who put it there?"], ["Wanda", "I did, hon. The bulb went, over his stool. He couldn't find his fork."]]],
		["Gus", [["Norb", "It's NOT your birthday."], ["Gus", "Nope."], ["Norb", "You blew out the CANDLE!"], ["Gus", "It was drippin' on the crust."], ["Norb", "You could've said something."], ["Gus", "They'd gotten to the second verse."], ["Norb", "There ISN'T a second verse."], ["Gus", "Is now. Got a cow in it."]],
			["\"How old do they think you ARE?\"", "\"Did you make a WISH?\"", "\"I've got to TELL them.\""], [
				[["Gus", "They went with seventy. I'm sixty eight. I didn't mind roundin'."]],
				[["Gus", "Yep."], ["Norb", "What for?"], ["Gus", "Whipped cream. Came right over with it."]],
				[["Gus", "Go ahead."], ["Norb", "..."], ["Gus", "They're knittin'."]]]],
		["Dot", [["Dot", "Two dollars. It's for Gus's present."], ["Norb", "It isn't his birthday, Dot."], ["Dot", "I know. He was in here on his birthday. He bought a wiper."], ["Norb", "Then why are you collecting?"], ["Dot", "I'm at forty one dollars. I'm not walking around town giving it back."], ["Norb", "..."], ["Dot", "Two dollars."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "I'm doing the banner, son. Is there an I in \"seventieth\"?"], ["Norb", "It's not his birthday, Dale. It's in March. He's SIXTY EIGHT."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I signed a proclamation."], ["Norb", "Proclaiming what?"], ["Sheriff Buckley", "Gus Day. There's a parade. He's leading it."], ["Norb", "Who's he leading?"], ["Sheriff Buckley", "It's a short parade."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "It's his ninth this year, dear."], ["Norb", "His ninth what?"], ["Mrs. Hendershot", "Birthday. I can see the counter from here, with the good glasses. \"January 11th. Bulb goes out. Candle. Pie. Singing. February 2nd. Bulb goes out. Candle. Pie.\""], ["Norb", "That's a very unlucky bulb."], ["Mrs. Hendershot", "\"6:58. Gus stretches. 6:59. Bulb goes out.\""], ["Norb", "..."], ["Norb", "He's unscrewing it."]],
			["\"I've got to report this.\"", "\"NINE pies.\"", "\"Why has nobody NOTICED?\""], [
				[["Mrs. Hendershot", "To whom, dear? The Sheriff does the harmony."]],
				[["Mrs. Hendershot", "Ten, dear. On his real one, he had two."]],
				[["Mrs. Hendershot", "Oh, I think people like a song. You don't look up, if you're enjoying yourself."]]]],
		["Gus", [["Norb", "The BULB, Gus."], ["Gus", "..."], ["Gus", "Yep."], ["Norb", "NINE times!"], ["Gus", "First one was the bulb."], ["Norb", "You've had a parade. You've got forty one dollars' worth of SOCKS."], ["Gus", "Cows've got most of 'em on."], ["Norb", "I ought to tell the whole town."], ["Gus", "Yep."], ["Gus", "Yours is loose, too. The one over your stool. I gave it a quarter turn."], ["Norb", "..."], ["Norb", "What kind of pie?"]]],
		["Wanda", [["Norb", "I'll just have a coffee. I'll have it RIGHT here. Under this light."], ["Wanda", "Sure, hon."]]],
	]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("beans"): add.call("nb_pickles", "sign", 39.4, 62.6, {"t": "HOW MANY\nPICKLES?\n25 CENTS", "w": 1.4, "h": 0.9, "y": 0.5, "px": 0.2, "c": "4a7a3a"}, "Dot's next contest", ["\"HOW MANY PICKLES? 25 CENTS.\" Somebody's written \"KIRAN: STAY OUT\" underneath.", "I can see nine. That's what they WANT me to see. There's a whole MIDDLE to that jar."])
	if over.call("gus"): add.call("nb_gusday", "sign", 14.6, 64.6, {"t": "GUS DAY\nTODAY", "w": 1.7, "h": 0.8, "y": 0.6, "px": 0.26, "c": "b8483a"}, "The Gus Day banner", ["\"GUS DAY. TODAY.\" The \"TODAY\"'s on a hook. There's one behind it that says \"SOON\".", "\"PARADE AT SIX. BRING YOURSELF.\" That's how many people it NEEDS.", "Somebody's put \"HAPPY 70TH\" on the back. And \"71ST\". And \"72ND\". He's had a busy YEAR."])
