class_name NeighborsKept
extends RefCounted
## Three more stories for neighbors.gd, told from one neighbor to the next, as in neighbors_across.gd. These go in and out of the
## stores downtown, and in each of them somebody's been quietly keeping something going for years.

const FACTS := ["The first loaf of bread is older than the first FARM. So somebody was hungry, and THEN they had an idea.",
	"In 1911 a watchmaker's daughter carried the right time around London in her purse. People PAID her to look at it.",
	["@Otto", "There's a bakery with an oven that hasn't gone out since the 1700s. I asked Otto who's WATCHING it. He says that's what a baker is."]]

const TALES := {
	"jar": {"title": "Somebody In The Refrigerator", "slow": [6], "after": "after", "end": "There's a crate of jars outside the bakery. \"TAKE ONE HOME. HE EATS FRIDAYS.\"", "parts": [
		["Mom", [["Mom", "Sweetie, if I'm not back by six, would you feed the jar?"], ["Norb", "WHAT jar?"], ["Mom", "Behind the pickles."], [null, "door"], ["Norb", "..."], ["Norb", "Mother. It's BREATHING."], ["Mom", "He does that before a meal."], ["Norb", "Who's HE?"], ["Mom", "I never asked, hon. Ida gave him to me in 1999. He has a spoon of flour, and you don't slam the door."], ["Norb", "There's been somebody in the REFRIGERATOR for nineteen YEARS?"], ["Mom", "He was here before the good couch."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "Mine's in with the marmalade, dear. I call him the lodger."], ["Norb", "You've got one TOO?"], ["Mrs. Hendershot", "By Friday he's over the top of the jar. I can't throw him out. So I give half of him away. It's all in here. \"June, 1999. Half of the lodger to Barb. Half to the Sheriff.\""], ["Norb", "Half and half's ALL of him."], ["Mrs. Hendershot", "You'd think so, dear. And on Friday, there he is."], ["Norb", "And who gave him to YOU?"], ["Mrs. Hendershot", "Flo, at the ice cream parlor. She said to keep him cold, and if anybody asked, he's yogurt."]],
			["\"WHO would ask?\"", "\"Did you ever ask HIM?\"", "\"How many HALVES have you given away?\""], [
				[["Mrs. Hendershot", "You, dear. Nineteen years on. I'd stopped expecting it."]],
				[["Mrs. Hendershot", "He's a very good listener. He gets bigger when I talk about my sister."]],
				[["Mrs. Hendershot", "Forty one. I drew a map."], ["Norb", "..."], ["Norb", "It's a very GOOD map. Can I borrow it?"]]]],
		["Sheriff Buckley", [["Norb", "Sheriff. Have you got a JAR?"], ["Sheriff Buckley", "...That's evidence, son. It's in the evidence refrigerator."], ["Norb", "Evidence of WHAT?"], ["Sheriff Buckley", "Somebody left it on the front step, in a basket. There was a dish towel tucked around it. I put out a bulletin. Nobody came."], ["Norb", "And you FEED it?"], ["Sheriff Buckley", "Well, I couldn't put it in the system."], ["Norb", "What's that stuck on the FRONT of it?"], ["Sheriff Buckley", "...It's a junior deputy badge. It's only a sticker."], ["Norb", "This goes all the way UP, Dale. I need somebody who knows about flour."], ["Sheriff Buckley", "There's Otto, at the bakery. He's shut, though. He's never shut."]]],
		["Otto", [["Otto", "There is no bread."], ["Norb", "What HAPPENED?"], ["Otto", "Bertram. My starter. One hundred and nine years, he goes up in the night, he comes down in the morning. On Monday he did not go up."], ["Otto", "I made him warm. I gave him the good rye. I played him the accordion."], ["Norb", "And?"], ["Otto", "He is flat."]],
			["\"What does he LOOK like?\"", "\"Has he ever been OUT?\"", "\"Is there only the ONE of him?\""], [
				[["Otto", "He is in a jar. He is the color of a sweater. He has bubbles, like somebody who is about to speak."], ["Norb", "...Behind the PICKLES."], ["Otto", "I am sorry?"], ["Norb", "NOTHING. Don't throw him OUT."], ["Otto", "Only my sister ever looked after him. One time. In 1998. She would not talk about it. She went across the street, and had an ice cream."]],
				[["Otto", "Never. One time, in 1998, I took a vacation. My sister came to feed him. When I got home, she could not look at me. She said she had only been out for an ice cream."], ["Norb", "...From FLO."], ["Otto", "She does not like ice cream."]],
				[["Otto", "There is one Bertram. My great grandmother carried him in her hat."], ["Norb", "And NOBODY else ever had him? Not for a DAY?"], ["Otto", "My sister. In 1998, for a week. She was not herself after. She wrote to a lady who sells ice cream."]]]],
		["Flo", [["Norb", "Flo. 1998. The YOGURT."], ["Flo", "...Who told you?"], ["Norb", "It's in my mother's REFRIGERATOR."], ["Flo", "Otto's sister came in here crying, sweetheart, with a bowl under her coat. He'd gone flat on her. Eighty nine years old, and she'd had him four days."], ["Flo", "I said, give me a spoonful. I'll keep it going out back, just in case. And the next morning, the old one woke up."], ["Norb", "So then there were TWO."], ["Flo", "She made me swear. And I couldn't throw him out. And he doubles, sweetheart. I've only got the one freezer."], ["Norb", "So there's something ALIVE in every refrigerator in this town. And it's all the SAME one."], ["Norb", "I've been saying that for YEARS."], ["Flo", "About this?"], ["Norb", "About SOMETHING."]]],
		["Otto", [["Norb", "Smell THAT."], ["Otto", "...It smells of pickles."], ["Norb", "He's been living behind them."], [null, "pop"], ["Otto", "..."], ["Otto", "Bertram?"], [null, "pop"], ["Otto", "He knows me. Look at him. He is showing off."]],
			["\"There's forty MORE of him.\"", "\"It was your SISTER.\"", "\"He's been very well looked AFTER.\""], [
				[["Otto", "Forty? He has a bigger family than I do."], ["Norb", "He's in every house on the STREET."], ["Otto", "Then on Sunday I am closed, and everybody is coming."]],
				[["Otto", "Hilde? Every Sunday she calls. For twenty years she says, \"And how is he?\" I thought she meant me."], ["Norb", "..."], ["Norb", "She probably meant BOTH."], ["Otto", "This Sunday, I will tell her. Bring him. Bring all of him."]],
				[["Otto", "I see that. He is fat. Who did this?"], ["Norb", "My MOTHER."], ["Otto", "Tell her he has never looked so well. Tell her to come on Sunday. Tell everybody. They should bring their jars."]]]],
		["Mom", [["Mom", "Otto came by, hon. He left us a loaf. He says it's half ours."], ["Norb", "It's been half ours since 1999. It was in with the PICKLES."], [null, "munch"], ["Norb", "..."], ["Norb", "Mother. This is him."], ["Mom", "It is, sweetie."], ["Norb", "I used to say good NIGHT to him."], ["Mom", "He's still behind the pickles, hon. That's just the half that wanted to get out more."]],
			["\"Does he know about ME?\"", "\"What did his sister SAY?\"", "\"Pass the BUTTER.\""], [
				[["Mom", "Nineteen years in one house, never goes out, comes alive around suppertime? I'd say you two have met."]],
				[["Mom", "She cried, and Otto cried, and then she said he'd let the rye get dry. She's staying till spring."]],
				[["Mom", "It's right by you. Leave him some."]]]],
	]},
	"third": {"title": "The Man In The Third Row", "slow": [6], "after": "after", "end": "There's a board by the bus stop now. Everybody in town puts up how it ENDED.", "parts": [
		["Mr. Merriweather", [["Mr. Merriweather", "I wonder if I might ask you something, sir. We've a gentleman who comes in to cry for us, when it's a small crowd."], ["Norb", "You PAY him?"], ["Mr. Merriweather", "Twelve dollars. He's worth more. But on Friday he stood up, right in the middle of the fishing stories, and he put on his hat and left."], ["Norb", "He walked OUT? On a FUNERAL?"], ["Mr. Merriweather", "He always has, sir. I took it that he was overcome."], ["Norb", "What does he LOOK like?"], ["Mr. Merriweather", "Gray coat. Third row. I've never learned his name. It's not the sort of thing one can ask a man in tears. The Pastor might know, over at the church."]]],
		["Pastor Faye", [["Norb", "Do you get a man in a GRAY COAT? In the third row?"], ["Pastor Faye", "Every Sunday, dear. He says \"amen\" as if he's just been handed something."], ["Norb", "Does he stay to the END?"], ["Pastor Faye", "..."], ["Pastor Faye", "No. He slips out during the sermon. I've been cutting it down for him. I started at forty minutes. I'm at twelve."], ["Norb", "He's EDITING you."], ["Pastor Faye", "Well, the rest of them have never been happier."]]],
		["Ms. Quill", [["Ms. Quill", "The gentleman in the gray coat? He attends my evening lectures, Mr. Plunkett. \"The Envelope: A History.\" He is the audience."], ["Norb", "He's IN the audience."], ["Ms. Quill", "No."], ["Ms. Quill", "He gasped at the gum. I had to put down my pointer."], ["Norb", "And then he LEFT."], ["Ms. Quill", "Just before the stamp. I have forty slides on the stamp."], ["Norb", "He's at the church. He's at the FUNERALS. He's at the ENVELOPES. Nobody's interested in all THREE."]]],
		["Brad", [["Brad", "Gray coat guy? Bro. That's my live audience. I film in the parking lot, and he stands there and goes, \"Whoa.\""], ["Norb", "And does he see how it comes OUT?"], ["Brad", "He took off right before I said what the light was."], ["Norb", "What WAS it?"], ["Brad", "Swamp gas."], ["Norb", "Then he's the smartest man you've ever MET."]],
			["\"He's from a RATINGS company.\"", "\"It's four men with one COAT.\"", "\"He's never seen an ENDING.\""], [
				[["Brad", "...Did he look like he liked it? Bro. Was he writing?"], ["Norb", "He was CRYING."], ["Brad", "Yes!"]],
				[["Brad", "How would they decide who gets it?"], ["Norb", "By the WEATHER. ...I've got to ask somebody who sells GLOVES."]],
				[["Brad", "Like, ever? That's the saddest thing I ever heard. Somebody should tell him how it ends."], ["Norb", "Not YOU. You'd tell him it was swamp gas."]]]],
		["Dot", [["Dot", "Gray coat? That's Hugh. He's waiting for the bus."], ["Norb", "At a FUNERAL?"], ["Dot", "Stop's right outside. He gets cold. There's a stop at the church, there's a stop at the library. He goes in someplace warm till the Nine comes."], ["Norb", "He's been to nineteen LECTURES!"], ["Dot", "Some nights he gets interested, and he misses it. Then he's got to wait for the next one."], ["Norb", "So he's seen the first forty minutes of everything in this TOWN."], ["Dot", "He came in here once and asked me if I knew how any of it came out."], ["Norb", "What did you TELL him?"], ["Dot", "I said the man dies. He said he'd gotten that far."]]],
		["Sheriff Buckley", [["Norb", "Dale. I need you to pull over the BUS. On Friday. For fifteen minutes."], ["Sheriff Buckley", "What did it do?"]],
			["\"It's got a LIGHT out.\"", "\"It LOOKED at me.\"", "\"It's for Hugh. He's never seen the END.\""], [
				[["Sheriff Buckley", "Which light?"], ["Norb", "I don't know, Dale. Which one takes FIFTEEN MINUTES?"], ["Sheriff Buckley", "...The little one over the license plate. You've got to find a screwdriver first."]],
				[["Sheriff Buckley", "Son, I can't pull over everything that's looked at you. I'd never get home."], ["Norb", "It's for HUGH."], ["Sheriff Buckley", "Gray coat? He cried at my retirement party. I hadn't even retired. ...Fifteen minutes. I'll check the tires. One at a time."]],
				[["Sheriff Buckley", "The end of what?"], ["Norb", "ANYTHING."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I'll check its tires. I'll do them one at a time. I'll do the spare."]]]],
		["Mr. Merriweather", [["Mr. Merriweather", "He stayed, sir. To the very end. The Sheriff had the bus against the curb. He was explaining a hubcap to it."], ["Norb", "And what did Hugh DO?"], ["Mr. Merriweather", "Well, sir, when it's over, we all go next door, and there are sandwiches. He stood there with a plate. He said, \"Has there always been this part?\""], ["Mr. Merriweather", "I said, \"Every time, sir.\" And he had two of everything. He was making up for 1994."]],
			["\"Can he still CRY?\"", "\"Did anybody tell him about the STAMP?\"", "\"What KIND of sandwiches?\""], [
				[["Mr. Merriweather", "Not a drop, sir. He knows how it turns out now. I've had to let him go. He's coming on Thursday as a guest."]],
				[["Mr. Merriweather", "Ms. Quill sat with him. All forty slides. He's gone to tell the Pastor. She's back up to twenty minutes."]],
				[["Mr. Merriweather", "Egg, sir. No crusts. I've set two aside for you. You had the look of a man who'd ask."]]]],
	]},
	"cards": {"title": "I Know What You Did", "slow": [6], "after": "after", "end": "The coffee's free again at the Gulp 'n' Go. Dot says it's a MISTAKE.", "parts": [
		["Sheriff Buckley", [["Sheriff Buckley", "Somebody's sending letters, son. No name. It was on my desk. \"I KNOW WHAT YOU DID.\""], ["Norb", "What DID you do?"], ["Sheriff Buckley", "I've been up two nights with it. I've made a list. It's mostly parking."], ["Norb", "Is that ALL it says?"], ["Sheriff Buckley", "No. There's a second line."], ["Sheriff Buckley", "\"THANK YOU.\""], ["Norb", "..."], ["Norb", "That's the most frightening thing I've ever READ."]]],
		["Dot", [["Dot", "Yeah, I got one. I figure it's about the coffee."], ["Norb", "WHAT about the coffee?"], ["Dot", "I don't charge the night nurses. I never told anybody that. So now I charge them."], ["Norb", "You STOPPED?"], ["Dot", "Somebody knew."]]],
		["Kiran", [["Kiran", "\"I KNOW WHAT YOU DID. THANK YOU.\" I couldn't think of anything, man. I figured they had the wrong guy."], ["Norb", "So what did you DO?"], ["Kiran", "I've been doing stuff. In case. I walked nine dogs. I shoveled four driveways."], ["Norb", "There's no SNOW, Kiran."], ["Kiran", "I know. It was really hard."]]],
		["Brad", [["Brad", "Bro. I got the letter. I'm freaking out."], ["Norb", "What did you DO?"], ["Brad", "Nothing! I never do anything! That's, like, my whole deal! So what do they KNOW?"]],
			["\"It's BLACKMAIL.\"", "\"It's a WARNING.\"", "\"What did you do on SATURDAY?\""], [
				[["Brad", "They're not asking for any money, though."], ["Norb", "That's the EXPENSIVE kind."]],
				[["Brad", "About what?"], ["Norb", "They're THANKING you. For something you haven't done YET."], ["Brad", "...I'm going to stay in the car."]],
				[["Brad", "Nothing. I pushed some lady's car. For, like, a mile. Then I walked back."], ["Brad", "...Huh."]]]],
		["Mom", [["Mom", "Mine's on the refrigerator, hon. Under the pineapple."], ["Norb", "Aren't you WORRIED? They KNOW what you DID!"], ["Mom", "Well, I'd hope so, sweetie. I've been doing it for thirty four years."], ["Norb", "..."], ["Norb", "There's no STAMP on this."], ["Mom", "No. There wouldn't be."], ["Norb", "Who can send a letter without a STAMP?"], ["Mom", "Somebody at the post office, I'd think. Take her a muffin."]]],
		["Odessa", [["Odessa", "Next."], ["Norb", "It's YOU. \"I KNOW WHAT YOU DID.\""], ["Odessa", "Baby, I'm the post office. I know what everybody did."], ["Odessa", "I know who pays whose gas bill, and doesn't put a name on it. I know who mails a birthday card to a man with no family, and signs it \"The Boys\"."], ["Norb", "So you wrote them all a THREAT?"], ["Odessa", "I wrote them a thank you. It's a small card. I had to keep it short."]],
			["\"The Sheriff's made a LIST.\"", "\"Put the THANK YOU first.\"", "\"I never got ONE.\""], [
				[["Odessa", "I've seen it. He mailed it to himself. It's all parking, and he left out the lady with the stairs."], ["Norb", "What lady?"], ["Odessa", "That's what I'm saying."]],
				[["Odessa", "\"Thank you. I know what you did.\""], ["Norb", "..."], ["Odessa", "..."], ["Odessa", "Baby, that's worse."]],
				[["Odessa", "You got two. You sent them both back. You wrote \"NICE TRY\" on them."], ["Norb", "That does sound like ME."], ["Odessa", "I'll send it again. Open it this time."]]]],
		["Mom", [["Mom", "There's a letter for you, hon. You've written \"NOT ME\" on it, but it's got your name on."], ["Norb", "..."], [null, "rustle"], ["Norb", "\"I KNOW WHAT YOU DID. THANK YOU.\""], ["Norb", "What did I DO?"], ["Mom", "You've been all over town, sweetie, asking everybody how they are."], ["Norb", "That was an INTERROGATION."], ["Mom", "I know. They loved it."]],
			["\"I'm writing BACK.\"", "\"Put it on the REFRIGERATOR.\"", "\"Who's 'The BOYS'?\""], [
				[["Mom", "That's nice. What'll you put?"], ["Norb", "\"I KNOW WHAT YOU DID, TOO.\""], ["Mom", "She'll keep that, hon."]],
				[["Mom", "There's a space. I left one, next to mine."]],
				[["Mom", "I couldn't say, sweetie."], ["Norb", "You're holding a PEN."], ["Mom", "It's his birthday Friday."]]]],
	]},
}


## Otto's friends are kinder about it if everybody got the right jar back.
static func told(id: String, n: int, lines: Array) -> Array:
	if id == "jar" and n == 6 and Neighbors.box().has("jar_whose"):
		return lines.slice(0, 1) + ([["Mom", "He says you knew every one of them by the bubbles."], ["Norb", "I LISTENED, Mother. It's what I DO."]] if float(Neighbors.box().jar_whose) >= 0.8 else [["Mom", "He says you gave Ida the Sheriff's, and they've both decided to keep it."], ["Norb", "They're the same PERSON, Mother."]]) + lines.slice(1)
	return lines


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("jar") and p.spots.has("et_ba"):
		var b: Vector3 = p.spots["et_ba"]
		add.call("nb_jars", "nb_jars", b.x + 2.1, b.z - 0.7, {}, "A crate of jars", ["\"TAKE ONE HOME. HE EATS FRIDAYS.\" I've got one, thanks. I've had one since I was FIFTEEN.", "They all went up a bit when I leaned in. They KNOW me.", "One of them's got a junior deputy badge on it. He's only VISITING."])
	if over.call("third"): add.call("nb_ends", "sign", 63.9, 65.2, {"t": "HOW IT ENDED\n(FOR HUGH)", "w": 1.6, "h": 0.8, "y": 0.6, "px": 0.2, "c": "4a5a6a"}, "A board, for Hugh", ["\"HUGH: THE STAMP WINS. MS. Q.\" \"HUGH: AND THEN WE ALL SAID AMEN. P.F.\"", "\"HUGH: IT WAS SWAMP GAS, BRO.\" Somebody's crossed that out. It was ME.", "\"DEAR ALL. PLEASE DON'T TELL ME ABOUT THURSDAY. I'M GOING TO STAY FOR IT. HUGH.\""])
	if over.call("cards"): add.call("nb_card", "sign", 36.4, 62.6, {"t": "COFFEE:\nFREE FOR\nNO REASON", "w": 1.4, "h": 0.9, "y": 0.5, "px": 0.2, "c": "8a4a3a"}, "Dot's sign", ["\"COFFEE: FREE FOR NO REASON.\" She's crossed out the reason. I can still READ it. It says \"NURSES\".", "I had one. I said \"thank you\". She said, \"What have you HEARD?\""])


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"nb_jars":
			m.size = Vector3(1.0, 1.0, 0.6)
			m.box(Vector3(0, 0.2, 0), Vector3(0.94, 0.4, 0.56), Color("a8845a"), 1)
			for y: float in [0.1, 0.3]: m.box(Vector3(0, y, 0.285), Vector3(0.96, 0.13, 0.03), Color("c09a6a"), 1)
			for i in 5:
				var x := -0.36 + i * 0.18
				m.cyl(Vector3(x, 0.4, 0.05 - (i % 2) * 0.16), 0.075, 0.075, 0.2, Color("e8dcc0"), 0, 0, 12).cyl(Vector3(x, 0.6, 0.05 - (i % 2) * 0.16), 0.08, 0.08, 0.035, Color(["a8323a", "4a7a5a", "d8a83a", "4a6a9a", "a8323a"][i]), 0, 0, 12)
			m.box(Vector3(0, 0.82, -0.24), Vector3(0.9, 0.34, 0.03), Color("f4ecd4")).say(Vector3(0, 0.82, -0.22), Vector3.ZERO, "TAKE ONE HOME.\nHE EATS FRIDAYS.", 0.09, Color("4a2c1a"), "hand")
		_: return false
	return true
