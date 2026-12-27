class_name Lessons
extends RefCounted
## SPOILERS (docs/spoilers/lessons-SPOILERS.md). Officer Tweed ticked the wrong box on a form, in ink, so he's learning burglary by
## mail. He's too polite to stop. Each time he's caught he has to write down how, and Norb tells him, so what caught him last time won't
## catch him again. What he can't unlearn is parking tickets. Three cases, a long way apart ("rest" in cases.gd).
##
## Extras.box("lessons"): how1, how2 (0 his chalk, 1 the noise, 2 waiting), trap (he tried the same thing twice), here (he's come back
## to his cart), guard (what Norb held on to), passed (what Norb ticked).

const HIM := "Officer Tweed"
const CHALK := Color("6aa8f0")
## Where he leaves his cart, for the first two. Then where he is for the last one.
const CARTS := [[184.6, 90.6], [149.6, 118.4]]
const LAST := [97.0, 32.6]
## Where the real ones are, the second time: outside City Hall, with the meters paid.
const BAYS := [[128.9, 90.9], [131.6, 90.9], [134.6, 90.9]]
const NOTE := [89.9, 36.4]

const CASES := [
	{"id": "ls1", "from": 3, "sticker": "locked", "tell": 2, "far": true, "title": "Somebody Stole The Shh", "lead": "Somebody's stolen the \"SHH\" sign from the library. Nobody heard a thing.",
		"stops": [
			{"at": "@Ms. Quill", "place": "pudding", "hint": "Ms. Quill's sign is gone. She's at the library, on Maple Street. I'll keep my voice down. SOMEBODY has to.", "got": "He left a receipt. \"1 (ONE) SIGN. THANK YOU.\" And there's blue chalk on the floor, right under the nail.",
				"hours": [8, 20], "wait": 10, "early": "The library's dark. She's gone home. It's never been this quiet, and there's nobody to enjoy it.",
				"talk": [["Ms. Quill", "Shh."], ["Norb", "I didn't say anything."], ["Ms. Quill", "I'm practicing, Mr. Plunkett. I've never had to do it before. The sign did it."], ["Norb", "How long's it been up there?"],
					["Ms. Quill", "Thirty-one years. This morning a boy laughed, and I had to go over to him. In person."], ["Norb", "What did you do?"], ["Ms. Quill", "I asked him what was so funny. He told me. It was quite good."],
					[null, "go:Ms. Quill,Norb:ls_nail"], ["Norb", "There's a slip of paper on the nail. \"RECEIVED: 1 (ONE) SIGN. THANK YOU.\""], ["Norb", "It's a burglar who leaves receipts. And there's chalk on your floor. Blue."], ["Ms. Quill", "I can't find him by shushing, Mr. Plunkett. I've tried it out the window."]]},
			{"at": "@Dot", "place": "pudding", "hint": "\"THANK YOU.\" There's only one person in town who gives out receipts, and she's never said thank you. Ask Dot, at the Gulp 'n' Go, on Gravy Boulevard.", "got": "Dot's doorbell went, too. She didn't notice till noon. But Officer Tweed says it was 11:06. Exactly.",
				"talk": [["Norb", "Is this one of your receipts?"], ["Dot", "Nope. Mine don't say thank you."], ["Dot", "What happened when you walked into the store today?"], ["Norb", "...Nothing. Nothing happened."], ["Dot", "That's it. That's the bell. Somebody's had it off the door."],
					["Dot", "I turned around at noon and there was Steve. He'd had a whole hot dog. I've been snuck up on nine times since."], ["Norb", "So it could have gone any time this morning."], ["Dot", "Officer Tweed says 11:06. He held the door for me while I looked."],
					["Norb", "How would HE know?"], ["Dot", "He does the parking. He knows what time everything is."], ["Dot", "He left one of these. It was in with the gum."], ["Norb", "\"RECEIVED: 1 (ONE) BELL. IT WAS A NICE ONE.\""]]},
			{"at": "@Odessa", "door": "sh_po_door", "place": "pudding", "hint": "First a sign, and then a bell. Whatever's next, somebody's going to write to somebody about it. Odessa sees all of it, at the post office. It's downtown, on Gravy Boulevard, past Fork Lane. (8 to 5.)",
				"hours": [8.0, 17.0], "wait": 9.0, "early": "The post office is 8 to 5. I'll just stand here and be first.", "got": "It's on a PARKING ticket. The back says, \"Lesson One. Three things nobody will miss. (10 points.)\"",
				"talk": [["Odessa", "Number forty-one."], ["Norb", "I haven't got a number."], ["Odessa", "Nobody has. Somebody took the machine. It stopped at forty-one, and forty-one went home."], ["Norb", "So who's next?"], ["Odessa", "There's no next, baby. I've had to look at people and decide."],
					["Norb", "Did he leave a receipt?"], ["Odessa", "On the counter. He'd wiped the counter."], ["Norb", "This one's on a form. It says \"VEHICLE\", and he's crossed it out, and he's put \"MACHINE, NUMBER\"."], ["Norb", "That's a parking ticket. There's only one man in town who's got those. He does the chalk."],
					["Norb", "And there's printing on the back. \"LESSON ONE. TAKE THREE THINGS NOBODY WILL MISS. (10 POINTS.)\""], ["Odessa", "Nobody'll miss?"], ["Odessa", "You find that man, and you tell him I missed it at ten, and I missed it at ten fifteen."]],
				"choose": "lessons:how1"},
			{"at": "ls_cart", "place": "pudding", "hint": "Officer Tweed's got a little cart. It'll be parked on Biscuit Street, by Ladle Lane, one street down from the post office. It'll be parked well.",
				"hints": {"box:lessons:how1=0": "Blue footprints. They start outside the post office, and they go off east along Gravy Boulevard. I'm going to see where they stop.",
					"box:lessons:how1=1": "He's got Dot's bell in his pocket. It's coming from somewhere south of the post office. It gets louder when I'm warmer.",
					"box:lessons:how1=2": "His cart's on Biscuit Street, at the corner of Ladle Lane, by the pizza place. He's got to come back to it sometime."},
				"got": "His own cart's got a parking ticket on it. He wrote it himself. He was four minutes over.",
				"talk": [["Norb", "That's where they stop. Blue feet, and a very small cart.", "box:lessons:how1=0"], ["Norb", "That's the bell. He's got it in his left pocket. He's trying to stand still, and it's not working.", "box:lessons:how1=1"], ["Norb", "There's his cart, and there's nobody in it. I'll get behind this newspaper.", "box:lessons:how1=2"]],
				"mini": "lessons:wait", "mini_if": "box:lessons:how1=2",
				"then": [["Norb", "FREEZE!"], [HIM, "May I put it down first, sir?"]]},
			],
		"at": "@Officer Tweed", "place": "pudding", "hint": "I've got him. He's at his cart, on Biscuit Street, by Ladle Lane. He isn't running. He's waiting for me to finish. What I don't know is why.",
		"talk": [[HIM, "Is there a problem, sir?"], ["Norb", "There's a sign, a bell and a number machine in this cart."], [HIM, "Yes, sir. I left receipts."], ["Norb", "And there's a parking ticket on the window. It's in your handwriting."], [HIM, "I was four minutes over, sir."],
			["Norb", "You gave YOURSELF a ticket?"], [HIM, "I asked myself nicely. I hadn't got an excuse."], ["Norb", "Why'd you do it, officer? Why those three?"]],
		"q": ["You can't stand NOISE. They all make a noise", "You're a master thief. The chalk's just a COVER", "It's HOMEWORK"], "right": 2,
		"wrong": ["I like a bell, sir. I gave it a ring when I took it. It seemed polite.", "That's very kind of you, sir. I got a six.", ""],
		"after": [[HIM, "...It's due on Friday, sir."], ["Norb", "What is?"], [HIM, "Burglary. It's a course, by mail. There are nine lessons."], ["Norb", "You're a policeman. Why would you sign up for burglary?"], [HIM, "I was aiming for Watercolors. It's the next box down."],
			["Norb", "So write and tell them!"], [HIM, "It's ticked, sir. In ink."], ["Norb", "Then quit! People quit things all the time!"], [HIM, "There's a procedure for that. It's Lesson Nine."], ["Norb", "..."],
			["Norb", "It said three things nobody'd miss. You took a quiet, a ding and a turn. The whole town runs on those."], [HIM, "I thought about it for a week, sir. I'll have them back by five."],
			[HIM, "There's just this bit at the bottom. \"HOW WERE YOU CAUGHT? WHAT WILL YOU CHANGE?\" I never know what to put."], ["Norb", "Well, it's not my place to... give me the pen."],
			["Norb", "It was your feet. You're in chalk all day, officer. You can't rob a town in your work shoes.", "box:lessons:how1=0"], [HIM, "Slower, please, sir. \"Not... in... my... work... shoes.\"", "box:lessons:how1=0"],
			["Norb", "It was your pocket. You jingled. You want to put a thing like that in a sock.", "box:lessons:how1=1"], [HIM, "Slower, please, sir. \"In... a... sock.\" Any particular sock?", "box:lessons:how1=1"],
			["Norb", "It was your hands. They were both full. Never go back to the cart. The cart's the first place anybody'd wait.", "box:lessons:how1=2"], [HIM, "Slower, please, sir. \"The... first... place.\" That's very good. Did you read that somewhere?", "box:lessons:how1=2"]],
		"truth": "He ticked the wrong box on a form, and he's too polite to stop. He's got eight lessons to go. I told him everything I know about not getting caught. It took forty minutes. He used both sides.",
		"end": "He asked me how to spell \"Plunkett\". He said it was for the FOOTNOTES.",
		"post": ["SIGN, BELL AND NUMBER RETURNED", "\"We hardly missed them,\" says nobody", "Three stolen items were back in place by five o'clock, each with a receipt. The library is quiet, the gas station is not, and the post office has called number forty-two. He asked for one stamp."]},

	{"id": "ls2", "from": 5, "needs": ["ls1", "pump", "fedora"], "rest": ["ls1", 6], "sticker": "eye", "tell": 1, "far": true, "title": "Received With Thanks", "lead": "Regular Steve says his mailbox has gone thin. He put a letter in it, and it fell over.",
		"stops": [
			{"at": "@Regular Steve", "place": "pudding", "hint": "Regular Steve's got a complaint about his mailbox. He's on Maple Street, just past Mrs. Hendershot's.", "got": "It's a PAINTING of a mailbox. The receipt says the real one's \"being kept somewhere legal\".",
				"talk": [[null, "go:Regular Steve:ls_box"], ["Regular Steve", "NORBERT. LOOK AT MY MAILBOX FROM THE FRONT."], ["Norb", "It's a mailbox, Steve."], ["Regular Steve", "NOW LOOK AT IT FROM THE SIDE."], ["Norb", "...Where does it go?"],
					["Regular Steve", "I PUT A LETTER IN IT. THE LETTER IS ON THE GRASS. I PUT IT IN AGAIN."], ["Norb", "It's a painting. It's a really good one. He's done the rust."], ["Norb", "And there's a slip on the back. \"RECEIVED: 1 (ONE) MAILBOX. IT IS BEING KEPT SOMEWHERE LEGAL.\""],
					["Norb", "It's him. He's on Lesson Four."], ["Regular Steve", "WILL I GET THE OTHER ONE BACK."], ["Norb", "Don't you like this one?"], ["Regular Steve", "IT IS BEAUTIFUL. IT DOES NOT HOLD MAIL."]]},
			{"at": "ls_pump", "place": "pudding", "hint": "Dot's been on the phone. She's got a customer who won't leave. It's the pumps at the Gulp 'n' Go, on Gravy Boulevard.", "got": "Officer Tweed buys two dollars in dimes from Dot. Every morning. He says they're \"for the bench\".",
				"talk": [[null, "go:Dot:ls_pump"], ["Dot", "Touch it."], ["Norb", "It's a gas pump."], ["Dot", "Touch it."], ["Norb", "...It's wet."], ["Dot", "I've had four cars at that thing since eight. Three of them drove off happy."], ["Norb", "What about the fourth?"],
					["Dot", "That was Brad. He held his gas cap up to it for ten minutes. He said it was slow."], ["Norb", "\"RECEIVED: 1 (ONE) PUMP. IT WAS HEAVIER THAN IT LOOKED.\" It's him, all right."], ["Dot", "He's painted the gum on it. That's MY gum. That's the exact gum."],
					["Norb", "Has he been in? Officer Tweed?"], ["Dot", "Every morning. Two dollars in dimes. I said, what's that for, and he said, \"The bench.\""], ["Norb", "What bench?"]]},
			{"at": "ls_bench", "place": "pudding", "hint": "\"The bench.\" There's benches in the square, on Maple Street, by the statue. I'll sit down and think about which one he meant.", "got": "He chalked the ground where the bench was, like he does with a tire. And I'm in his footnotes.",
				"talk": [["Norb", "One, two, three benches. They're all here. I'll take a load off."], [null, "thud"], ["Norb", "...There was less bench than I expected."], ["Norb", "He's even got the scratch on it. I made that scratch. It says \"THEY KNOW\"."],
					["Norb", "There's a blue chalk mark on the ground, where the real one was. That's what he does to tires."], ["Norb", "And there's something stapled to the back. \"LESSON FOUR. LEAVE SOMETHING IN ITS PLACE, SO IT ISN'T MISSED. Show your work.\""],
					["Norb", "\"Last time, I was let down by my shoes (Plunkett, in conversation). I have taken steps.\"", "box:lessons:how1=0"], ["Norb", "\"Last time, I was let down by my pockets (Plunkett, in conversation). Please see sock.\"", "box:lessons:how1=1"],
					["Norb", "\"Last time, I was let down by my own cart (Plunkett, in conversation). I have made another one.\"", "box:lessons:how1=2"], ["Norb", "I'm in the footnotes."]],
				"choose": "lessons:how2"},
			{"at": "ls_note", "place": "pudding", "hint": "He's got to be close. I'll do what worked last time.", "got": "He LISTENED to me. What caught him the last time won't catch him now.",
				"hints": {"box:lessons:how1=0": "Blue footprints! They go from the bench to the sidewalk on Maple Street. He never learns.",
					"box:lessons:how1=1": "That's jingling. That's two dollars in dimes. It's right by the square, on Maple Street.",
					"box:lessons:how1=2": "There's his cart! It's right there, by the square, on Maple Street. I'll wait. It worked last time."},
				"talk": [["Norb", "They stop right here. At his shoes.", "box:lessons:how1=0"], ["Norb", "There's nobody in them. There's a note in the left one. \"You were right about the shoes, sir. I'm in my socks.\"", "box:lessons:how1=0"],
					["Norb", "It's a sock. It's full of dimes, and it's hanging on a stick. It's a wind chime.", "box:lessons:how1=1"], ["Norb", "There's a note in it. \"You were right about the sock, sir. This is my spare.\"", "box:lessons:how1=1"],
					["Norb", "Any minute now. He's got to come back to his cart.", "box:lessons:how1=2"], [null, "clocks", "box:lessons:how1=2"], ["Norb", "...The wheels aren't touching the ground.", "box:lessons:how1=2"],
					["Norb", "It's a painting. I've been staking out a painting. And there's a ticket on my coat. \"LEFT STANDING: 40 MINUTES.\"", "box:lessons:how1=2"],
					["Norb", "He did everything I told him to."], ["Norb", "Nobody's ever done everything I told them to."]],
				"choose": "lessons:again"},
			{"at": "ls_cart", "place": "pudding", "hint": "His cart's got to be downtown somewhere. It's on Custard Street, by Fork Lane. He'll have left it by a meter.",
				"hints": {"box:lessons:how2=0": "Blue footprints, from the bench. They go off east, along Maple Street, and then they turn south. I'm going after them.",
					"box:lessons:how2=1": "Two dollars in dimes. I can hear them. He's a long way south east of the square, down past City Hall. It gets louder when I'm warmer.",
					"box:lessons:how2=2": "His cart's on Custard Street, outside Old News. That's downtown, two streets south of the post office. This time I'll knock on it first."},
				"got": "They aren't in it, and he's ticketed his own cart again. He can't leave ANYTHING where it isn't allowed.",
				"talk": [["Norb", "Blue feet. A cart. It's a real one. I kicked it.", "box:lessons:how2=0"], ["Norb", "That's dimes. That's a man standing very still, with a lot of dimes.", "box:lessons:how2=1"], ["Norb", "I've knocked on it. It's a real cart. Now I wait.", "box:lessons:how2=2"]],
				"mini": "lessons:wait", "mini_if": "box:lessons:how2=2",
				"then": [["Norb", "FREEZE!"], [HIM, "That was very quick, sir. I'd put you down for tomorrow."]]},
			],
		"at": "@Officer Tweed", "place": "pudding", "hint": "He's at his cart, on Custard Street, outside Old News. The cart's empty. So where do you keep a gas pump?",
		"talk": [["Norb", "All right. There's a mailbox, a gas pump and a bench missing, and there's nothing in this cart."], [HIM, "It's a very small cart, sir. It was a lot of trips."], ["Norb", "And it's got another ticket on it."], [HIM, "I was doing the rust, sir. You lose track of the time."],
			["Norb", "So where are they?"], [HIM, "I can't say, sir. That's the bonus question."]],
		"q": ["In the RIVER. Nobody'd look there", "You've SOLD them. That's what the dimes are", "They're PARKED. And you've paid the meters"], "right": 2,
		"wrong": ["You can't stop on a river, sir. I looked it up.", "I'm nine dollars down on it, sir.", ""],
		"after": [[HIM, "...City Hall, sir. Meters four, five and six."], ["Norb", "I walked right PAST them. I thought, \"That's a well parked bench.\""], [HIM, "Thank you, sir."], ["Norb", "How long have you been feeding the meters?"], [HIM, "Every two hours. You can't just leave a bench."],
			["Norb", "These are good, you know. The paintings. Three people tried to buy gas from one."], [HIM, "I only did them so it wouldn't look empty."], ["Norb", "What did you get for Lesson Three?"], [HIM, "A four, sir. I'd said please."],
			[HIM, "It's the same question at the bottom. \"HOW WERE YOU CAUGHT? WHAT WILL YOU CHANGE?\""], ["Norb", "No. I'm not doing it. I'm not helping you again."], [HIM, "No, sir. Quite right."], ["Norb", "..."], ["Norb", "I'm only going to say this once."], [HIM, "I've brought a bigger pad."]],
		"truth": "He took a bench out of the middle of town, and left us a nicer one. He kept three meters paid for two days. He put it all back himself, and the pump and the bench he painted went to the library.",
		"end": "He's racing through them. He says there's an EXAM at the end. I asked him what he's got to take. He looked at me for a long time, and he said, \"I'd rather not say, sir.\"",
		"post": ["BENCH FOUND PARKED", "Pump and mailbox \"also well within the lines\"", "City Hall says the three had forty minutes left on the meter and were no trouble. Two of the paintings are now at the library, where a sign asks the public not to sit on them. The sign says \"SHH\" as well."]},

	{"id": "ls3", "since": "after", "from": 7, "needs": ["ls2"], "rest": ["ls2", 6], "sticker": "question", "tell": 3, "title": "Owner Must Be Present", "lead": "There's a notice by our front door. I'm being robbed tonight, between eight and nine. It asks if that's convenient.",
		"stops": [
			{"at": "ls_notice", "place": "pudding", "hint": "There's a notice next to our own front door, on Maple Street. I've read it four times. I'm going to read it out loud.", "got": "\"One item. Between 8 and 9. The owner won't get it back.\" And Mom told him I'd be in.",
				"talk": [["Norb", "\"NOTICE OF REMOVAL. 1 (ONE) ITEM. OWNER: N. PLUNKETT. BETWEEN 8 AND 9 PM. OWNER MUST BE PRESENT.\""], ["Norb", "\"THE ITEM CAN NOT BE RETURNED. SORRY FOR ANY INCONVENIENCE.\""], ["Norb", "It's the exam. It's Officer Tweed's exam, and it's me."],
					["Norb", "MOM! Did a man come to the door?"], ["Mom", "(from inside) With the lovely handwriting? He asked if tonight was all right, hon."], ["Norb", "What did you TELL him?"], ["Mom", "(from inside) I said you'd be in."],
					["Norb", "What have I got that I couldn't get back?"]]},
			{"at": "ls_notice", "place": "pudding", "hint": "Eight o'clock. Our front door, on Maple Street. The owner's going to be VERY present.", "hours": [19.9, 20.9], "wait": 20.0, "early": "It says between eight and nine. He'll be on time. He's the only man in town who is.", "got": "I stood there for an hour. I've still got everything. But there's a receipt, and paint over the word.",
				"talk": [["Norb", "Eight o'clock. I've got a flashlight. I've got a sandwich. Nobody gets past me."]],
				"choose": "lessons:guard"},
			{"at": "ls_spot", "place": "pudding", "hint": "Blue paint. It's still wet. So he was HERE, and he was standing somewhere he could see me. I'll look across the street from our front door.", "got": "Three little holes in the ground, across from our house. That's an easel. He was here a long time.",
				"talk": [["Norb", "Three little holes in the ground. That's an easel."], ["Norb", "You can see our whole front door from here. You can see the light on. You can see right where I was."], ["Norb", "And he's cleaned his brush on a leaf. There's yellow, and black. And a LOT of hat color."],
					["Norb", "He didn't come to the door. He never crossed the street. So how'd he take anything?"]]},
			{"at": "ls_tix", "place": "pudding", "hint": "He can't help himself. Wherever he goes, he writes tickets, and he always puts the time. There's one car in this town that's never been parked right. It's the Sheriff's. That's on Maple Street, past the library.", "got": "He tickets that cruiser every twelve minutes. There's one at 7:52, and one at 9:04. In between, nothing.",
				"talk": [["Norb", "\"7:28.\" \"7:40.\" \"7:52.\" It's the Sheriff's own car, and he's ticketed it every twelve minutes."], ["Norb", "And then it's \"9:04\"."], ["Norb", "He missed five. He's never missed one. He's ticketed himself at a funeral."],
					["Norb", "And there's a thumbprint on the last one. It's yellow. It's still wet."], ["Norb", "So he's close."]]},
			],
		"at": "@Officer Tweed", "place": "pudding", "hint": "The paint's still wet. The square's right next to the Sheriff's, on Maple Street. There's somebody by the statue, with an easel.",
		"talk": [[HIM, "Good evening, sir. Watch the edges. It's drying."], ["Norb", "I know you took something. I've been through my pockets. I've been through my files."], [HIM, "Yes, sir. I left a receipt."], ["Norb", "The word's run. It says \"RECEIVED: 1 (ONE)\", and then it's just blue."],
			[HIM, "I'm sorry, sir. I was working fast. The light was going."]],
		"q": ["My HAT. This one's a copy", "NOTHING. You lost your nerve", "An HOUR. You took an hour of my time"], "right": 2,
		"wrong": ["I wouldn't, sir. It'd be like taking the roof off.", "I had it all, sir. From eight till nine.", ""],
		"after": [[HIM, "Eight till nine, sir. I'm afraid it's been used."], ["Norb", "I stood there for an HOUR! I didn't sit down! I didn't eat my sandwich!"], [HIM, "I know, sir. You hold very still."], [HIM, "You'd better have a look."], [null, "show:lessons:eight"],
			["Norb", "That's our front door. That's the light on. That's me."], [HIM, "I needed an hour of you, sir. I didn't think you'd say yes."], ["Norb", "Is that Mom? In the window?"], [HIM, "She looked out four times. I could only fit one."],
			["Norb", "..."], ["Norb", "I look like I live there."],
			[HIM, "There's only the form, sir. It has to be ticked by whoever tried to stop me. In ink."]],
		"choose": "lessons:form",
		"truth": "He took one hour, and he gave it back in a frame. It's over the couch. Mom moved the good lamp.",
		"end": "It was Watercolors. We checked. We both had to sit down. He's on skies now. There was a cloud over the library this morning, and it had a TICKET under it.",
		"post": ["MAN ROBBED, PLEASED", "\"Take another one,\" says victim", "The Sheriff isn't looking for anybody. The missing hour is described as quiet, between eight and nine, with one squirrel in it. Anybody who finds it can keep it."]},
]
const FACTS := ["Most burglars go in by the front door. Everybody does. It's got a HANDLE on it.", "They put a clock in a parking meter so the street would know when you'd left. The street doesn't care. The street's asphalt.",
	["@Odessa", "She's got a machine that knows who's next. I've asked it. It only says who's next for stamps."]]
const HOWS := ["Follow the blue footprints", "Listen for the bell in his pocket", "Wait for him by his cart"]
const HOWS2 := ["Follow the blue footprints", "Listen for two dollars in dimes", "Wait for him by his cart"]
const GO := ["He's walked blue chalk right out of the door. He's got very tidy feet.", "He's got Dot's bell in his pocket. Every time he moves, he's a door.", "He'll have to go back to his cart. It's on a meter."]
const GO2 := ["He's in new shoes, and he's walked them through the same old chalk.", "He's got two dollars in dimes on him. That's not a pocket. That's a tambourine.", "He'll be back to feed the meter. He couldn't live with himself."]


static func box() -> Dictionary: return Extras.box("lessons")
static func num(k: String) -> int: return int(box().get(k, -1))
static func at(k: String) -> int: return int(G.cases.get(k, 0))


## How he goes about it. Says how many stops that leaves out.
static func choose(s: Story, what: String) -> int:
	var g := s.g
	match what:
		"how1":
			var i := await _pick(s, HOWS, [0, 1, 2])
			box()["how1"] = i
			box().erase("here")
			await s._case_talk([["Norb", GO[i]]])
		"how2", "again":
			var l: Array = [0, 1, 2]
			if what == "again": l.erase(num("how1"))
			var i := await _pick(s, HOWS2, l)
			box()["how2"] = i
			box().erase("here")
			if i == num("how1"):
				box()["trap"] = 1
				await s._case_talk([["Norb", "It worked last time. It's a classic."]])
				return 0
			await s._case_talk([["Norb", GO2[i]]])
			return 1 if what == "how2" else 0
		"guard": await _guard(s)
		"form": await _form(s)
	return 0


static func _pick(s: Story, words: Array, l: Array) -> int:
	var g := s.g
	g.lock()
	await s.say("Norb", "I know who. Now I've got to catch him. What's my move?")
	if g.robot: # so that a test can go each way
		for a in OS.get_cmdline_user_args(): if a.begins_with("--how="): s.right = l.find(int(a.substr(6)))
	var i := await g.ask(l.map(func(k: int) -> String: return words[k]))
	s.right = -1
	g.hush()
	g.loose()
	return l[i]


## The hour goes by. Whatever he holds on to, it isn't that.
static func _guard(s: Story) -> void:
	var g := s.g
	g.lock()
	await s.say("Norb", "He only wants one thing. So I'll hold on to it. What's he after?")
	var i := await g.ask(["My HAT", "My sandwich", "Mom's good doormat"])
	box()["guard"] = i
	await s.say("Norb", ["Both hands on the brim. He'd have to take ME with it.", "I'm holding it with both hands. It's getting warm. That's how I know it's there.", "I'm standing on it. Let him try. He'd have to say, \"Excuse me.\""][i])
	for q: Array in [[20.25, "8:15. Nothing. That's how it starts."], [20.5, "8:31. Squirrel. I've written it down."], [20.8, "8:48. Somebody's across the street. He's just standing there, looking at our house. ...Some people have got nothing to do."]]:
		g.hush()
		await g.ui.fade(0.8, 0.5)
		g.set_hour(q[0], true)
		await g.wait(0.5)
		await g.ui.fade(0.0, 0.5)
		await s.say("Norb", q[1])
		await g.ask([["Keep watching", "Don't blink"], ["Look serious", "Keep watching"], ["Keep watching", "Ignore him. I'm busy"]][[20.25, 20.5, 20.8].find(q[0])])
	g.hush()
	await g.ui.fade(0.8, 0.5)
	g.set_hour(21.1, true)
	Sound.play("clocks")
	await g.wait(0.9)
	await g.ui.fade(0.0, 0.5)
	await s.say("Norb", "Nine o'clock! I've still got %s! I've still got EVERYTHING! He never even showed up!" % ["my hat", "my sandwich", "the doormat"][i])
	g.hush()
	Sound.play("paper")
	await g.wait(0.6)
	await s.say("Norb", "...There's a receipt on the step.")
	await s.say("Norb", "\"RECEIVED: 1 (ONE)...\" And then there's blue paint all over the word. \"THANK YOU. IT WAS LOVELY.\"")
	await s.say("Norb", "WHAT was?")
	g.hush()
	g.loose()


static func _form(s: Story) -> void:
	var g := s.g
	g.lock()
	await s.say("Norb", "\"DID THE STUDENT...\" There's two boxes. I've got to pick one.")
	var i := await g.ask(["\"I caught him\"", "\"He got away with it\""])
	box()["passed"] = i
	Sound.play("stamp")
	if i == 0: await g.talk([[HIM, "Then I've failed, sir. It's a resit, in the spring."], ["Norb", "Will you need somebody to catch you?"], [HIM, "If it's convenient."]])
	else: await g.talk([[HIM, "...That's a pass, sir. I'll have to declare it."], [HIM, "So there's only Lesson Nine. How to stop."], ["Norb", "How do you stop?"], [HIM, "You write and ask, sir. I've done four drafts."]])
	await g.talk([[HIM, "They've sent the new form, for next year. Would you stand over me, sir? I don't want to do it twice."], ["Norb", "\"Burglary. Watercolors. Locksmithing.\" It's the MIDDLE one. Go slow. I'm watching your pen."]])
	Sound.play("stamp")
	await g.wait(0.7)
	await g.talk([[HIM, "It's ticked, sir."], ["Norb", "Which one?"], [HIM, "I had my eyes shut."]])
	g.hush()
	g.loose()


# ================================================================ what's out there

## Which of them has him out, and where: [x, z, turn], or nothing.
static func _him_at() -> Array:
	for i in 2:
		var k := "ls%d" % (i + 1)
		var last: int = 4 if i == 0 else 5
		if at(k) == last or at(k) == last - 1 and num("how%d" % (i + 1)) != 2: return [CARTS[i][0] - 1.5, CARTS[i][1] + 0.5, 40]
	return [LAST[0], LAST[1], 60] if at("ls3") == 4 else []


static func has_him(p: Place) -> bool: return p.folk.has(HIM) and p.folk[HIM].has_meta("ls")


## Everything of his that ought to be standing about, by what it's called: [prop, x, z, turn, how it's made, how it's used].
static func _want() -> Dictionary:
	var d := {}
	for i in 2:
		var k := "ls%d" % (i + 1)
		if at(k) >= (3 if i == 0 else 4):
			d["ls_cart"] = ["ls_cart", CARTS[i][0], CARTS[i][1], 0, {"n": i}, {"name": "A very small cart", "reach": 1.9, "look": "It's got a ticket on it. It's his own cart."}]
			d["ls_meter"] = ["sd_ticket_meter", CARTS[i][0] + 1.5, CARTS[i][1] + 0.5, 0, {"n": 0}, {"free": true, "name": "A parking meter", "reach": 1.0, "look": "It's run out. He's written it up."}]
	if at("ls1") == -1 or Cases.is_open("ls1"): d["ls_nail"] = ["ls_nail", 68.6, 34.2, 25, {"up": at("ls1") == -1}, {"free": true, "name": "The \"SHH\" sign" if at("ls1") == -1 else "A nail", "reach": 1.3, "look": Fresh.of(["I read it in a whisper.", "It's back up. She's dusted it.", "He's put it up straighter than it was."]) if at("ls1") == -1 else "It's a nail, with nothing on it. It's the loudest thing in here."}]
	if at("ls2") >= 0 and (G.follow == "ls2" or Cases.is_open("ls2")):
		d["ls_box"] = ["ls_paint", 46.6, 35.72, 0, {"n": 0}, {"name": "Steve's mailbox", "reach": 1.3, "look": "\"REGULAR STEVE. HUMAN. NO JUNK MAIL.\" ...It's got no sides."}]
		d["ls_pump"] = ["ls_paint", 45.4, 57.95, 65, {"n": 1}, {"name": "Gas pump", "reach": 1.6, "look": "$1.09. It smells like paint."}]
		d["ls_bench"] = ["ls_paint", 93.75, 28.0, 90, {"n": 2}, {"name": "A bench", "reach": 1.6, "look": "It's a nice bench. It's a very FLAT bench."}]
		if at("ls2") >= 1:
			for i in 3:
				d["ls_real%d" % i] = [["mailbox", "pump", "bench"][i], BAYS[i][0], BAYS[i][1], 0, {"c": "5a5a5a"} if i == 0 else {}, {"name": ["A mailbox, parked", "A gas pump, parked", "A bench, parked"][i], "reach": 1.5,
					"look": ["It's right in the middle of the space. Somebody's paid for two hours.", "It's a gas pump, at a meter. It's not even over the line.", "Somebody's parked a bench. You don't see parking like that anymore."][i]}]
				d["ls_coin%d" % i] = ["sd_ticket_meter", BAYS[i][0] + 0.2, BAYS[i][1] + 1.3, 0, {"n": 0}, {"free": true, "name": "Meter %s" % ["four", "five", "six"][i], "reach": 0.8, "look": "It's full. Every dime in it's facing the same way."}]
			d["ls_lines"] = ["ls_lines", BAYS[1][0], BAYS[1][1], 0, {}, {"free": true, "name": "", "reach": -9.0}]
	if at("ls2") == 3: d["ls_note"] = [["ls_shoes", "ls_sock", "ls_paint"][clampi(num("how1"), 0, 2)], NOTE[0], NOTE[1], 0, {"n": 3}, {"name": ["A pair of shoes", "A sock, on a stick", "A very small cart"][clampi(num("how1"), 0, 2)], "reach": 1.5, "look": "He listened to me."}]
	if at("ls2") == -1:
		for i in 2: d["ls_hung%d" % i] = ["ls_paint", [62.4, 71.3][i], [34.5, 28.8][i], [0, 35][i], {"n": i + 1}, {"free": true, "name": ["\"Pump\"", "\"Bench\""][i], "reach": 1.3, "look": ["\"PUMP. Watercolor. O. TWEED.\" There's a mark where somebody's tried to pay it.", "\"BENCH. Watercolor. O. TWEED. PLEASE DO NOT SIT.\" There's a footprint on it."][i]}]
	if at("ls3") >= 0 and (G.follow == "ls3" or Cases.is_open("ls3")):
		d["ls_notice"] = ["ls_notice", 12.25, 34.12, 0, {}, {"free": true, "name": "A notice", "reach": 1.4, "look": "\"SORRY FOR ANY INCONVENIENCE.\""}]
		if at("ls3") >= 2: d["ls_spot"] = ["ls_holes", 12.6, 44.6, 0, {}, {"free": true, "name": "Three little holes", "reach": 1.5, "look": "It's an easel. Or it's a very small, very heavy stool."}]
		if at("ls3") >= 3: d["ls_tix"] = ["ls_tix", 89.0, 33.35, 0, {}, {"free": true, "name": "A lot of parking tickets", "reach": 1.5, "look": "Every twelve minutes. You could set a clock by him."}]
		if at("ls3") >= 4: d["ls_easel"] = ["ls_easel", LAST[0] + 1.0, LAST[1] + 0.4, 30, {}, {"name": "", "reach": -9.0}]
	if at("ls3") == -1: d["ls_frame"] = ["ls_frame", 10.6, 28.1, 0, {}, {"free": true, "name": "\"8 to 9\"", "reach": 2.0, "look": Fresh.of(["\"8 TO 9. Watercolor. O. TWEED.\" I'm holding very still in it.", "He's got the light right. It's a sixty watt. You can tell.", "Mom's in the window. He says she looked out four times. I've asked her. She said it was five."])}]
	return d


## The real ones, while there's a painting where they were.
static func _hide(p: Place, on: bool) -> void:
	var l: Array = p.get_meta("ls_hid", [])
	if on and l.is_empty():
		if p.things.has("stevebox"): l.append(p.things.stevebox.node)
		for n: Node in p._still.get_children():
			if n is Node3D and (n.position.distance_to(Vector3(45.4, 0, 57.5)) < 0.1 and n.get_meta("kind", "") == "pump" or n.position.distance_to(Vector3(93.2, 0, 28.0)) < 0.1 and n.get_meta("kind", "") == "bench"): l.append(n)
		p.set_meta("ls_hid", l)
	for n: Variant in l: if is_instance_valid(n): n.visible = not on


static func out(p: Place) -> bool: return p != null and p.key == "pudding" and G.hero == "Norb" and Streets.out("city_hall")


static func people(p: Place) -> void:
	if out(p): _set_out(p, Vector3.INF)


static func moved(s: Story, _id: String) -> void: if out(s.g.place) and s.g.norb != null: _set_out(s.g.place, s.g.norb.position)


static var _wait := 0.0
static var _was := []

static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if out(g.place) and g.norb != null: _heard(g, dt)
	if _wait > 0.0: return
	_wait = 0.25
	if not out(g.place) or g.norb == null: return
	var now := [G.follow, at("ls1"), at("ls2"), at("ls3"), Cases.is_open("ls1"), Cases.is_open("ls2"), Cases.is_open("ls3"), num("how1"), num("how2"), num("here")]
	if now == _was and _settled: return
	_was = now
	_set_out(g.place, g.norb.position)


static var _settled := false

## Puts out what isn't there yet, and takes away what's done with, once he isn't looking at it. From nowhere, all of it at once.
static func _set_out(p: Place, me: Vector3) -> void:
	_settled = true
	var d := _want()
	var new_ := false
	for id: String in p.things.keys():
		if not id.begins_with("ls_"): continue
		if d.has(id) and p.things[id].node.position.distance_to(Vector3(d[id][1], 0, d[id][2])) < 0.5: continue
		if me != Vector3.INF and not d.has(id) and p.things[id].node.position.distance_to(me) < 15.0:
			_settled = false
			continue
		p.remove(id)
		new_ = true
	for id: String in d:
		if p.things.has(id): continue
		var q: Array = d[id]
		p.put(q[0], q[1], q[2], q[3], q[4], (q[5] as Dictionary).merged({"id": id}))
		if q[0] in ["mailbox", "pump", "bench"]: p.things[id].erase("kind")
		new_ = true
	var fake := d.has("ls_box")
	if fake or p.has_meta("ls_hid"): _hide(p, p.things.has("ls_box") or p.things.has("ls_bench") or fake)
	var him := _him_at()
	if him.is_empty():
		if has_him(p):
			if me == Vector3.INF or p.folk[HIM].position.distance_to(me) > 15.0: p.drop(HIM)
			else: _settled = false
	elif not has_him(p) or p.folk[HIM].position.distance_to(Vector3(him[0], 0, him[1])) > 3.0:
		p.drop(HIM)
		var to := p.nearest_free(Vector3(him[0], 0, him[1]))
		p.person(HIM, to.x, to.z, him[2]).set_meta("ls", 1)
	if new_ and me != Vector3.INF: p.mark_new()
	_walked(p)


## He's come back to his cart, with his hands full.
static func here(p: Place) -> void:
	box()["here"] = 1
	var i := 0 if at("ls1") == 3 else 1
	var to := p.nearest_free(Vector3(CARTS[i][0] - 1.5, 0, CARTS[i][1] + 0.5))
	p.drop(HIM)
	p.person(HIM, to.x, to.z, 40).set_meta("ls", 1)


# ---------------------------------------------------------------- what he can be followed by

## Which way he's being followed just now, and from where to where: [how, from, to], or nothing.
static func _after() -> Array:
	if at("ls1") == 3: return [num("how1"), Vector3(146.5, 0, 62.3), Vector3(CARTS[0][0] - 1.4, 0, CARTS[0][1] + 0.9)]
	if at("ls2") == 3: return [num("how1"), Vector3(94.6, 0, 28.8), Vector3(NOTE[0], 0, NOTE[1] + 0.7)]
	if at("ls2") == 4: return [num("how2"), Vector3(94.6, 0, 28.8), Vector3(CARTS[1][0] - 1.4, 0, CARTS[1][1] + 0.9)]
	return []


## Blue footprints on the sidewalk, all the way.
static func _walked(p: Place) -> void:
	var q := _after()
	var n: Variant = p.get_node_or_null("ls_prints")
	var key := str(q) if not q.is_empty() and q[0] == 0 else ""
	if n != null and n.get_meta("of") == key: return
	if n != null:
		n.name = "gone"
		n.queue_free()
	if key == "": return
	var way := p.path(p.nearest_free(q[1]), p.nearest_free(q[2]))
	if way.size() < 2: return
	var spots: Array = []
	var left := 0.0
	for i in way.size() - 1:
		var a := way[i]
		var b := way[i + 1]
		var long := a.distance_to(b)
		if long < 0.01: continue
		var to := (b - a) / long
		while left < long:
			var side := to.cross(Vector3.UP) * (0.11 if spots.size() % 2 else -0.11)
			spots.append(Transform3D(Basis(Vector3.UP, atan2(to.x, to.z)), a + to * left + side))
			left += 0.58
		left -= long
	var m := Kit.Mesher.new()
	m.soft(Vector3(0, 0.012, 0.07), Vector3(0.12, 0.012, 0.19), 0.005, CHALK, 0, 0.12).box(Vector3(0, 0.012, -0.1), Vector3(0.09, 0.012, 0.09), CHALK, 0, 0.12)
	var all := MultiMesh.new()
	all.transform_format = MultiMesh.TRANSFORM_3D
	all.mesh = m.done()
	all.instance_count = spots.size()
	for i in spots.size(): all.set_instance_transform(i, spots[i])
	var mi := MultiMeshInstance3D.new()
	mi.multimesh = all
	mi.material_override = Kit.show(all.mesh).material_override
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.name = "ls_prints"
	mi.set_meta("of", key)
	mi.set_meta("many", spots.size())
	p.add_child(mi)


static var _ding := 0.0
static var _spot: Node3D

## What's in his pocket. It's written up on the side it's coming from, too.
static func _heard(g: Game, dt: float) -> void:
	_ding -= dt
	if _ding > 0.0: return
	_ding = 2.6
	var q := _after()
	if q.is_empty() or q[0] != 1 or g.tied(): return
	var d: Vector3 = (q[2] - g.norb.position) * Vector3(1, 0, 1)
	var near := d.length()
	if near < 2.5 or near > 60.0 and G.follow not in ["ls1", "ls2"]: return
	var bell := at("ls1") == 3
	Sound.play("ding" if bell else "key", clampf(-2.0 - near * 0.24, -22.0, -2.0), 1.15 if bell else 1.5)
	if not is_instance_valid(_spot) or _spot.get_parent() != g.place:
		_spot = Node3D.new()
		g.place.add_child(_spot)
	_spot.position = g.norb.position + d.limit_length(3.4)
	var t := "ding" if bell else "jingle"
	g.ui.bark(_spot, t.to_upper() + "!" if near < 12.0 else t if near < 45.0 else "(%s)" % t, Color("ffd890"), 0.7)
	_ding = 1.5 if near < 12.0 else 2.6 if near < 45.0 else 3.6


## The one over the couch can be looked at properly, as often as he likes.
static func use(s: Story, id: String) -> bool:
	if id == "ls_frame": await s.g.play(Eight.new())
	return false


static func verb(id: String) -> String: return {"ls_frame": "Look at \"8 to 9\"", "ls_notice": "Read it", "ls_tix": "Read them", "ls_cart": "Look in it"}.get(id, "")


# ================================================================ how it's all made

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ls_"): return false
	var wood := Color("b08850")
	match kind:
		"ls_cart":
			m.size = Vector3(1.5, 1.4, 0.9)
			var c := Color("e8ecee")
			m.soft(Vector3(0, 0.5, 0), Vector3(1.5, 0.5, 0.82), 0.1, c).box(Vector3(0, 0.46, 0.415), Vector3(1.3, 0.1, 0.01), Color("3a5a9a"))
			m.soft(Vector3(0.3, 1.02, 0), Vector3(0.72, 0.66, 0.74), 0.1, c).box(Vector3(0.3, 1.08, 0.372), Vector3(0.5, 0.34, 0.01), Color("2a3a48"))
			m.box(Vector3(0.665, 1.08, 0), Vector3(0.01, 0.36, 0.56), Color("2a3a48")).ball(Vector3(0.3, 1.38, 0), Vector3(0.09, 0.07, 0.09), Color("ffb030"), 0, 0.6)
			m.box(Vector3(-0.4, 0.78, 0), Vector3(0.6, 0.04, 0.7), Color("7a828a"))
			if int(o.get("n", 0)) == 0: # what he's got so far, under a blanket
				m.soft(Vector3(-0.42, 0.95, 0), Vector3(0.58, 0.34, 0.62), 0.13, Color("6a7a5a"), 15).box(Vector3(-0.42, 1.14, 0.1), Vector3(0.4, 0.2, 0.02), Color("f0e8d0"))
			for x: float in [-0.48, 0.5]: for z: float in [-0.4, 0.4]: m.at(Vector3(x, 0.17, z), Vector3(90, 0, 0)).cyl(Vector3(0, -0.05, 0), 0.17, 0.17, 0.1, Color("222226"), 0, 0, 14).at()
			m.box(Vector3(0.3, 0.98, 0.385), Vector3(0.2, 0.26, 0.01), Color("f4f0e4"), 0, 0.03).box(Vector3(0.3, 1.08, 0.392), Vector3(0.2, 0.05, 0.004), Color("c84a3a")) # his own
		"ls_nail":
			m.size = Vector3(0.6, 1.7, 0.3)
			m.cyl(Vector3(0, 0.02, 0), 0.24, 0.2, 0.05, wood, 1, 0, 14).box(Vector3(0, 0.8, 0), Vector3(0.09, 1.56, 0.09), wood, 1).box(Vector3(0, 1.42, 0.03), Vector3(0.5, 0.34, 0.04), Color("9a7440"), 1)
			if o.get("up", false):
				m.box(Vector3(0, 1.42, 0.06), Vector3(0.62, 0.4, 0.03), Color("f4efe0"), 0, 0.12).box(Vector3(0, 1.42, 0.056), Vector3(0.68, 0.46, 0.02), Color("2f5a3a"))
				m.say(Vector3(0, 1.42, 0.078), Vector3.ZERO, "SHH", 0.26, Color("2a2a30"))
			else:
				m.bar(Vector3(0, 1.52, 0.05), Vector3(0, 1.53, 0.14), 0.014, Color("8a8a90"), 0, 0, 6).box(Vector3(0.01, 1.42, 0.12), Vector3(0.15, 0.22, 0.008), Color("fbf8ee"), 0, 0.2)
				for x: float in [-0.12, 0.12]: m.box(Vector3(x, 0.012, 0.62), Vector3(0.13, 0.012, 0.3), CHALK, 0, 0.15)
		"ls_paint":
			var n := int(o.get("n", 0))
			var s: Vector2 = [Vector2(0.62, 1.36), Vector2(0.9, 1.9), Vector2(1.74, 0.96), Vector2(1.6, 1.46)][n]
			m.size = Vector3(s.x, s.y, 0.12)
			m.box(Vector3(0, s.y / 2, 0), Vector3(s.x, s.y, 0.03), Color("f2ecdc"))
			for x: float in [-0.3, 0.3]: m.bar(Vector3(s.x * x, 0.02, -0.34), Vector3(s.x * x, s.y * 0.7, -0.02), 0.02, wood)
			_paint(m, n)
		"ls_lines":
			m.size = Vector3.ZERO
			for x: float in [-4.1, -1.35, 1.35, 4.6]: m.box(Vector3(x, 0.012, 0.1), Vector3(0.09, 0.012, 2.0), Color("f0ece0"), 0, 0.03)
		"ls_shoes":
			m.size = Vector3(0.5, 0.3, 0.4)
			for x: float in [-0.12, 0.12]:
				m.soft(Vector3(x, 0.07, 0.03), Vector3(0.14, 0.12, 0.34), 0.05, Color("1e2024")).cyl(Vector3(x, 0.1, -0.06), 0.06, 0.065, 0.07, Color("0c0c0e"))
				m.box(Vector3(x, 0.012, 0.03), Vector3(0.18, 0.012, 0.38), CHALK, 0, 0.1)
			m.box(Vector3(-0.12, 0.2, -0.06), Vector3(0.12, 0.14, 0.01), Color("f4f0e4"), 0, 0.05)
		"ls_sock":
			m.size = Vector3(0.4, 1.4, 0.3)
			m.bar(Vector3.ZERO, Vector3(0, 1.4, 0), 0.025, wood).bar(Vector3(0, 1.36, 0), Vector3(0.3, 1.36, 0), 0.02, wood)
			m.bar(Vector3(0.28, 1.34, 0), Vector3(0.28, 1.0, 0), 0.055, Color("3a4a78")).ball(Vector3(0.3, 0.93, 0.03), Vector3(0.1, 0.11, 0.12), Color("3a4a78")).bar(Vector3(0.28, 1.3, 0), Vector3(0.28, 1.24, 0), 0.058, Color("d8a03a"))
			m.box(Vector3(0.28, 1.16, 0.07), Vector3(0.12, 0.14, 0.01), Color("f4f0e4"), 0, 0.05)
		"ls_notice":
			m.size = Vector3(0.5, 1.8, 0.05)
			m.box(Vector3(0, 1.4, 0), Vector3(0.46, 0.6, 0.015), Color("f6f2e6"), 0, 0.06).box(Vector3(0, 1.62, 0.01), Vector3(0.4, 0.08, 0.006), Color("c84a3a"))
			for i in 5: m.box(Vector3(-0.02 * (i % 2), 1.5 - i * 0.07, 0.01), Vector3(0.36 - 0.04 * (i % 2), 0.018, 0.004), Color("3a4a78"))
			m.box(Vector3(0.1, 1.15, 0.01), Vector3(0.14, 0.018, 0.004), Color("3a4a78"))
		"ls_holes":
			m.size = Vector3(0.9, 0.3, 0.8)
			m.swept(Vector3.ZERO, 1.6, 1.3)
			for q: Array in [[-0.32, 0.2], [0.32, 0.2], [0.0, -0.32]]: m.cyl(Vector3(q[0], 0.012, q[1]), 0.07, 0.07, 0.012, Color("1a1410"), 0, 0.02, 10).cyl(Vector3(q[0], 0.006, q[1]), 0.11, 0.11, 0.01, Color("6a5034"), 0, 0.02, 10)
			for i in 9: m.ball(Vector3(0.62 + sin(i * 2.4) * 0.24, 0.014, 0.1 + cos(i * 1.7) * 0.3), Vector3(0.045, 0.012, 0.045), [Color("f0c840"), Color("20202a"), CHALK][i % 3], 0, 0.06)
		"ls_tix":
			m.size = Vector3(0.9, 0.9, 0.2)
			for i in 6: m.at(Vector3(-0.42 + i * 0.17, 0.92 + (i % 2) * 0.06, -0.2), Vector3(-20, 0, -14 + i * 6)).box(Vector3.ZERO, Vector3(0.16, 0.24, 0.01), Color("f6f2e6"), 0, 0.06).box(Vector3(0, 0.09, 0.008), Vector3(0.16, 0.05, 0.004), Color("c84a3a")).at()
			m.ball(Vector3(0.46, 0.95, -0.18), Vector3(0.035, 0.045, 0.012), Color("f0c840"), 0, 0.2)
		"ls_easel":
			m.size = Vector3(0.8, 1.7, 0.6)
			for x: float in [-0.34, 0.34]: m.bar(Vector3(x, 0, 0.12), Vector3(x * 0.3, 1.7, -0.06), 0.022, wood)
			m.bar(Vector3(0, 0, -0.45), Vector3(0, 1.6, -0.08), 0.022, wood).box(Vector3(0, 0.78, 0.1), Vector3(0.9, 0.04, 0.08), wood)
			m.at(Vector3(0, 1.2, 0.08), Vector3(-6, 0, 0))
			_porch(m, 0.92)
			m.at()
		"ls_frame":
			m.size = Vector3(1.2, 2.2, 0.06)
			m.box(Vector3(0, 1.62, 0.0), Vector3(1.24, 0.94, 0.04), Color("8a6434"), 1).at(Vector3(0, 1.62, 0.025))
			_porch(m, 1.1)
			m.at()
		_: return false
	return true


## In watercolor, more or less.
static func _paint(m: Kit.Mesher, n: int) -> void:
	var z := 0.02
	var box_ := func(x: float, y: float, w: float, h: float, c: String, up := 0) -> void: m.box(Vector3(x, y, z + up * 0.006), Vector3(w, h, 0.006), Color(c), 0, 0.02)
	match n:
		0:
			box_.call(0, 0.64, 0.5, 1.2, "bcd8d0")
			box_.call(0, 0.12, 0.5, 0.18, "8ab06a", 1)
			box_.call(0, 0.55, 0.1, 0.9, "8a6a48", 1)
			box_.call(0, 1.08, 0.34, 0.28, "6a6a6e", 2)
			box_.call(-0.05, 1.12, 0.16, 0.14, "8a8a90", 3)
			box_.call(0.15, 1.18, 0.04, 0.2, "c83a34", 3)
			box_.call(0.08, 0.98, 0.1, 0.05, "a8683a", 3)
		1:
			box_.call(0, 0.95, 0.8, 1.8, "c8dce4")
			box_.call(0, 0.12, 0.8, 0.2, "9a988e", 1)
			box_.call(0, 0.98, 0.56, 1.6, "f6f4ee", 2)
			box_.call(0, 1.66, 0.58, 0.22, "d03a34", 3)
			box_.call(0, 1.32, 0.4, 0.28, "2a3a34", 3)
			box_.call(0.02, 1.34, 0.26, 0.08, "b8f0a0", 4)
			box_.call(0.31, 0.86, 0.05, 0.6, "20201e", 3)
			box_.call(-0.16, 0.62, 0.06, 0.05, "f0a0c0", 3) # Dot's gum
		2:
			box_.call(0, 0.48, 1.64, 0.86, "a8c890")
			box_.call(0, 0.1, 1.64, 0.14, "c8c0a8", 1)
			for i in 2: box_.call(0, 0.64 + i * 0.16, 1.44, 0.11, "e0a850", 2)
			box_.call(0, 0.42, 1.5, 0.1, "c88a3a", 2)
			for x: float in [-0.6, 0.6]: box_.call(x, 0.3, 0.07, 0.46, "3c4245", 1)
			box_.call(0.34, 0.65, 0.2, 0.02, "6a4420", 3) # THEY KNOW
		3:
			box_.call(0, 0.73, 1.5, 1.36, "c0d4dc")
			box_.call(0, 0.12, 1.5, 0.2, "8a8c90", 1)
			box_.call(0, 0.52, 1.3, 0.42, "e8ecee", 2)
			box_.call(0.26, 0.98, 0.62, 0.56, "e8ecee", 2)
			box_.call(0.26, 1.03, 0.44, 0.3, "2a3a48", 3)
			box_.call(0, 0.5, 1.2, 0.08, "3a5a9a", 3)
			for x: float in [-0.42, 0.42]: box_.call(x, 0.34, 0.26, 0.22, "222226", 3)
			box_.call(0.26, 1.3, 0.12, 0.09, "ffb030", 3)


## Eight to nine, from across the street. `w` is how wide.
static func _porch(m: Kit.Mesher, w: float) -> void:
	var box_ := func(x: float, y: float, a: float, b: float, c: String, up := 0, glow := 0.03) -> void: m.box(Vector3(x * w, y * w, 0.006 + up * 0.005), Vector3(a * w, b * w, 0.005), Color(c), 0, glow)
	box_.call(0, 0, 1.0, 0.74, "2a3458")
	box_.call(0, -0.3, 1.0, 0.14, "3a4a3e", 1)
	box_.call(0.02, -0.02, 0.78, 0.44, "7a8a70", 1)
	box_.call(0.02, 0.24, 0.86, 0.1, "4a3830", 2)
	box_.call(-0.1, -0.07, 0.17, 0.34, "8a3a32", 2) # the door, and the light over it
	box_.call(-0.1, 0.14, 0.05, 0.05, "ffe890", 3, 0.7)
	box_.call(-0.1, 0.0, 0.3, 0.42, "c8a860", 2, 0.12)
	box_.call(-0.1, -0.07, 0.17, 0.34, "8a3a32", 3)
	box_.call(0.22, 0.02, 0.24, 0.2, "ffd870", 3, 0.55) # the window, and who's in it
	box_.call(0.22, -0.02, 0.07, 0.12, "6a4a6a", 4)
	box_.call(0.22, 0.055, 0.06, 0.055, "d8a888", 5)
	box_.call(0.22, 0.085, 0.075, 0.03, "c8c4c0", 5)
	box_.call(0.02, -0.14, 0.13, 0.26, "17171c", 4) # and him
	box_.call(0.02, 0.02, 0.07, 0.06, "e0b090", 5)
	box_.call(0.02, 0.055, 0.15, 0.02, "17171c", 6)
	box_.call(0.02, 0.08, 0.09, 0.045, "17171c", 6)


# ================================================================ when he comes back to his cart

static func play(which: String) -> Mini:
	match which:
		"wait": return Wait.new({"title": "BEHIND THE NEWSPAPER"})
		"eight": return Eight.new()
	return Mini.new()


## What he took, held up to the light: eight till nine, from across the street, in watercolor.
class Eight extends Mini:
	const PIC := Vector2(780, 408)
	const WET := "shader_type canvas_item;
uniform sampler2D seen : filter_linear, repeat_disable;
float n(vec2 p) { return fract(sin(dot(floor(p), vec2(12.99, 78.23))) * 43758.5); }
float soft(vec2 p) { vec2 f = fract(p); f = f * f * (3.0 - 2.0 * f); return mix(mix(n(p), n(p + vec2(1, 0)), f.x), mix(n(p + vec2(0, 1)), n(p + vec2(1, 1)), f.x), f.y); }
vec3 dab(vec2 uv, vec2 px) { // the calmest of four corners, so it goes on in patches, like paint does
	vec3 best = vec3(0.0); float least = 9.0;
	for (int k = 0; k < 4; k++) {
		vec2 d = vec2(k % 2 == 0 ? -1.0 : 1.0, k < 2 ? -1.0 : 1.0);
		vec3 a = vec3(0.0); vec3 b = vec3(0.0);
		for (int i = 0; i < 4; i++) for (int j = 0; j < 4; j++) { vec3 c = texture(seen, uv + d * vec2(float(i), float(j)) * px).rgb; a += c; b += c * c; }
		a /= 16.0; b = abs(b / 16.0 - a * a);
		if (b.r + b.g + b.b < least) { least = b.r + b.g + b.b; best = a; }
	}
	return best;
}
void fragment() {
	vec2 size = vec2(780.0, 408.0);
	vec2 p = UV * size;
	vec2 wob = vec2(soft(p / 23.0) - 0.5, soft(p / 23.0 + 40.0) - 0.5) * 3.4 / size;
	vec2 px = 0.55 / size;
	vec3 c = dab(UV + wob, px);
	vec3 round_ = (texture(seen, UV + wob + vec2(px.x * 5.0, 0)).rgb + texture(seen, UV + wob - vec2(px.x * 5.0, 0)).rgb + texture(seen, UV + wob + vec2(0, px.y * 5.0)).rgb + texture(seen, UV + wob - vec2(0, px.y * 5.0)).rgb) / 4.0;
	c -= clamp(length(round_ - c) * 0.35, 0.0, 0.12); // darker where the wet stopped
	c *= 0.92 + 0.42 * soft(p / 41.0) * soft(p / 13.0 + 9.0);
	vec3 sheet = vec3(0.95, 0.925, 0.86);
	c = mix(c, sheet, 0.10 + 0.05 * n(p / 1.5)); // the paper comes through
	vec2 e = min(p, size - p);
	float edge = min(e.x, e.y) - 16.0 - 14.0 * soft(p / 19.0) - 5.0 * soft(p / 5.0);
	COLOR = vec4(mix(sheet, c, smoothstep(0.0, 5.0, edge)), 1.0);
}"
	var pic: TextureRect

	func _init(q := {}) -> void:
		super(q)
		page_only = true

	func begin() -> void:
		var view := SpyGames.world(self, Vector2i(PIC * 2.0), Vector3(0.6, 4.4, 12.0), Vector3(0.6, 1.75, 0), 5.3, Color("26315c"), true)
		var m := Kit.Mesher.new()
		m.box(Vector3(0, -0.05, 1.5), Vector3(16, 0.1, 7), Color("4a6a40"), 8).box(Vector3(0, -0.5, 4.9), Vector3(16, 0.9, 0.1), Color("3c5a3a")).box(Vector3(-0.9, 0.0, 2.2), Vector3(1.3, 0.04, 5.6), Color("a8a49a"), 13)
		m.box(Vector3(0.3, 1.5, -1.0), Vector3(8.4, 3.0, 0.1), Color("a8bc94"))
		for i in 10: m.box(Vector3(0.3, 0.24 + i * 0.3, -0.94), Vector3(8.4, 0.03, 0.03), Color("8a9c78"))
		m.at(Vector3(0.3, 3.5, -1.3), Vector3(48, 0, 0)).box(Vector3.ZERO, Vector3(9.4, 2.2, 0.1), Color("7a5044"), 4).at()
		m.box(Vector3(0.6, 0.01, 4.4), Vector3(16, 0.06, 1.3), Color("8a8a90"), 13).box(Vector3(0.6, 0.0, 6.4), Vector3(16, 0.04, 2.8), Color("34363e"))
		for q: Vector2 in [Vector2(-3.6, 4.7), Vector2(-1.2, 5.0), Vector2(1.9, 4.75), Vector2(4.4, 5.05), Vector2(0.4, 5.1)]: m.ball(Vector3(q.x, q.y, -3.0), Vector3(0.035, 0.035, 0.02), Color("fff4c0"), 0, 2.0)
		m.box(Vector3(-0.9, 1.08, -0.9), Vector3(1.06, 2.16, 0.06), Color("e8e0cc")).box(Vector3(-0.9, 1.04, -0.86), Vector3(0.86, 2.04, 0.06), Color("8a3230")).ball(Vector3(-0.58, 1.02, -0.8), Vector3(0.05, 0.05, 0.05), Color("e0b040"))
		m.ball(Vector3(-0.2, 2.02, -0.8), Vector3(0.1, 0.13, 0.1), Color("fff0b0"), 0, 2.2)
		m.box(Vector3(2.3, 1.65, -0.92), Vector3(1.7, 1.42, 0.05), Color("e8e0cc")).box(Vector3(2.3, 1.65, -0.9), Vector3(1.5, 1.22, 0.05), Color("ffd070"), 0, 1.0)
		for x: float in [1.7, 2.9]: m.box(Vector3(x, 1.65, -0.42), Vector3(0.24, 1.26, 0.03), Color("c86a5a"), 15, 0.25)
		m.box(Vector3(2.3, 0.95, -0.3), Vector3(1.8, 0.12, 0.5), Color("e8e0cc")).box(Vector3(2.3, 0.5, -0.45), Vector3(1.7, 0.9, 0.2), Color("a8bc94")) # hides the rest of her
		for i in 9: m.bar(Vector3(0.9 + i * 0.42, 0, 0.7), Vector3(0.9 + i * 0.42, 0.42, 0.7), 0.035, Color("e8e4d8"))
		m.box(Vector3(2.6, 0.32, 0.7), Vector3(3.5, 0.05, 0.03), Color("e8e4d8")).box(Vector3(2.6, 0.12, 0.2), Vector3(3.5, 0.24, 0.4), Color("4a7040"))
		for i in 17: m.ball(Vector3(0.95 + i * 0.205, 0.27 + sin(i * 2.3) * 0.07, 0.36 + cos(i * 1.9) * 0.08), Vector3(0.085, 0.08, 0.08), [Color("d86a7a"), Color("e8c050"), Color("6a8a4a")][i % 3])
		SpyGames.stand(view, Kit.show(m.done()), 0, 0)
		var lamp := OmniLight3D.new()
		lamp.light_color = Color("ffd890")
		lamp.light_energy = 2.4
		lamp.omni_range = 4.6
		lamp.position = Vector3(-0.2, 1002.1, 0.3)
		view.add_child(lamp)
		var me := Person.make("Norb", Game.norb_look())
		SpyGames.stand(view, me, -0.75, 0.35, -8)
		me.pose = "stand"
		var mom := Person.make("Mom", Cast.look("Mom"))
		SpyGames.stand(view, mom, 2.3, -0.62, -14)
		mom.pose = "stand"
		pic = TextureRect.new()
		pic.texture = view.get_texture()
		var wet := Shader.new()
		wet.code = WET
		var paint := ShaderMaterial.new()
		paint.shader = wet
		paint.set_shader_parameter("seen", view.get_texture())
		pic.material = paint
		pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		pic.size = PIC
		pic.position = area.position + Vector2(50, 40)
		pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(pic)

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or not (Mini.pressed(e) or e.is_action_pressed("g_back")): return
		get_viewport().set_input_as_handled()
		end(1.0)

	func _draw() -> void:
		frame("", "%s: put it down" % Controls.key("use"))
		draw_rect(Rect2(area.position + Vector2(34, 24), PIC + Vector2(32, 62)), Color("f2ecdc"))
		middle(Vector2(area.get_center().x, area.position.y + 474), "\"8 to 9\"     O. Tweed", 26, Color("4a4438"), Kit.hand)


class Wait extends Turns.Desk:
	## He comes and goes, with one thing, or nothing, or two. Jump out when both his hands are full.
	const PIC := Vector2(848, 372)
	const PACE := 3.3
	const TRIPS := [1, 0, 2, 1, 2, 0, 2]
	const STOP := -1.15
	const AWAY := -7.4
	const EARLY := ["One hand full. He's still got one to wave with. Down. DOWN.", "He's only come to look at the meter. It's his OWN meter.", "He said, \"Good afternoon.\" He's talking to the newspaper. I'm the newspaper."]
	var view: SubViewport
	var him: Person
	var me: Person
	var things: Array = []
	var trip := 0
	var clock := 0.0
	var x := AWAY
	var phase := 0 # on his way, at the cart, on his way back
	var done := false

	func teach() -> Array: return ["He keeps coming back to his cart.", "Jump out when he's AT the cart, with something in both hands."]

	func begin() -> void:
		said = "He's got to come back sometime. I've cut two holes in this."
		view = SpyGames.world(self, Vector2i(PIC), Vector3(0, 3.0, 12.0), Vector3(0, 1.2, 0), 4.6, Color("a8c4cc"))
		var m := Kit.Mesher.new()
		m.box(Vector3(0, -0.05, 0.4), Vector3(18, 0.1, 5), Color("a8a49a"), 13).box(Vector3(0, -0.02, 2.4), Vector3(18, 0.1, 2.4), Color("4a4a50"), 7)
		m.box(Vector3(0, 1.9, -2.1), Vector3(18, 3.8, 0.1), Color("9a4a3a"), 9)
		for i in 5: m.box(Vector3(-6.4 + i * 3.2, 1.7, -2.02), Vector3(1.6, 1.3, 0.06), Color("3a4a5a")).box(Vector3(-6.4 + i * 3.2, 0.95, -1.98), Vector3(1.8, 0.1, 0.16), Color("d8d0c0"))
		SpyGames.stand(view, Kit.show(m.done()), 0, 0)
		SpyGames.stand(view, Kit.prop("ls_cart", {"n": 1}), 0.4, -0.2)
		SpyGames.stand(view, Kit.prop("sd_ticket_meter"), 1.7, 0.4)
		me = Person.make("Norb", Game.norb_look())
		view.add_child(me)
		me.position = Vector3(3.2, 1000, 0.5)
		me.rotation.y = -0.5
		me.pose = "hold"
		var n := Kit.Mesher.new()
		n.box(Vector3(-0.01, 1.2, 0.5), Vector3(0.8, 0.6, 0.02), Color("efe6cc")).box(Vector3(0, 1.43, 0.515), Vector3(0.7, 0.08, 0.005), Color("3a3630"))
		for i in 6: n.box(Vector3(-0.18 + (i % 2) * 0.36, 1.32 - (i / 2) * 0.1, 0.515), Vector3(0.3, 0.05, 0.005), Color("a8a090"))
		for q: float in [-0.1, 0.1]: n.ball(Vector3(q, 1.38, 0.52), Vector3(0.045, 0.045, 0.01), Color("17171c"))
		me.add_child(Kit.show(n.done()))
		him = Person.make(HIM, Cast.look(HIM))
		view.add_child(him)
		for s: float in [-1.0, 1.0]: # one for each hand
			var q := Kit.Mesher.new()
			q.soft(Vector3(s * 0.38, 0.98, 0.34), Vector3(0.36, 0.36, 0.36), 0.05, Color("c89a5a") if s < 0 else Color("6a8ab0")).box(Vector3(s * 0.38, 0.98, 0.525), Vector3(0.18, 0.2, 0.01), Color("f4f0e4"))
			var node := Kit.show(q.done())
			him.add_child(node)
			things.append(node)
		_place()

	func load_() -> int: return TRIPS[trip % TRIPS.size()]

	func _place() -> void:
		him.position = Vector3(x, 1000, 0.45)
		him.rotation.y = lerp_angle(him.rotation.y, [PI / 2, PI * 0.9, -PI / 2][phase], 0.3)
		him.speed = PACE if phase != 1 else 0.0
		var n := load_() if phase < 2 else 0
		him.pose = "hold" if n > 0 else "stand"
		things[0].visible = n > 0
		things[1].visible = n > 1

	func step(dt: float) -> void:
		super(dt)
		if done: return
		if robot: dt *= 3.0
		match phase:
			0:
				x = minf(STOP, x + PACE * dt)
				if x >= STOP:
					phase = 1
					clock = 0.0
			1:
				clock += dt
				if clock > Settings.by(2.6, 1.7):
					phase = 2
					Sound.play("thud" if load_() > 0 else "tick", -10.0)
			2:
				x -= PACE * dt
				if x <= AWAY:
					phase = 0
					trip += 1
		_place()

	func auto() -> void: if phase == 1 and load_() == 2: jump()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		if hush <= 0.0: jump()

	func jump() -> void:
		if phase == 1 and load_() == 2:
			done = true
			me.pose = "point"
			say("BOTH hands! He can't even wave!")
			Lessons.here(Game.me.place)
			end(marks(), 2.4)
			return
		hush = 1.0
		say(EARLY[slips % EARLY.size()] if phase == 1 and load_() == 1 else EARLY[1] if phase == 1 else "He's not at the cart. I'd be jumping out at a sidewalk.", false)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: jump out" % Controls.key("use"))
		draw_texture_rect(view.get_texture(), Rect2(area.position + Vector2(16, 54), PIC), false)
		speaks(436)


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: lessons, " + t)
	var s := g.story
	s.jump("after")
	G.flags["files"] = true
	G.chapter = 9
	for k: String in ["ls1", "ls2", "ls3"]: G.cases.erase(k)
	box().clear()
	Pace.box()["new"] = false
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	for k: String in ["pump", "fedora"]: G.cases[k] = -1
	# where everything goes, and whether he can get there
	for q: Array in [["ls1", 3, 0], ["ls1", 3, 1], ["ls1", 4, 2], ["ls2", 0, 0], ["ls2", 1, 0], ["ls2", 3, 0], ["ls2", 3, 1], ["ls2", 3, 2], ["ls2", 4, 0], ["ls2", 5, 1], ["ls3", 0, 0], ["ls3", 2, 0], ["ls3", 3, 0], ["ls3", 4, 0]]:
		for k: String in ["ls1", "ls2", "ls3"]: G.cases[k] = -1 if k < q[0] else 0
		G.cases[q[0]] = q[1]
		G.extra["pace"]["shut_at"] = {"ls1": [0, -99999.0], "ls2": [0, -99999.0]}
		box()["how1"] = q[2]
		box()["how2"] = q[2]
		_set_out(p, Vector3.INF)
		var n := Cases.next(q[0])
		var id: String = n.get("at", "")
		if n.get("hint", "") == "": bad.call("no hint at %s" % [q])
		if id == "@Ms. Quill" or not id.begins_with("ls_") and id != "@" + HIM: continue
		if not p.things.has(id):
			bad.call("%s isn't there at %s" % [id, q])
			continue
		var way := p.path(p.spots.porch, p.nearest_free(p.things[id].at + Vector3(0, 0, 0.8)))
		if way.is_empty(): bad.call("he can't get to %s at %s" % [id, q])
		elif way[-1].distance_to(p.things[id].at) > float(p.things[id].reach) + 0.3: bad.call("%s is out of reach at %s: %.1f" % [id, q, way[-1].distance_to(p.things[id].at)])
		var f: Variant = p.get_node_or_null("ls_prints")
		if (not _after().is_empty() and _after()[0] == 0) != (f != null): bad.call("the footprints are wrong at %s" % [q])
		if f != null: print("LESSONS %s: %d footprints" % [q, f.get_meta("many")])
	if not is_instance_valid(p.things.stevebox.node) or not p.things.stevebox.node.visible: bad.call("Steve never got his mailbox back")
	# what he learns: the same thing never works twice
	for i in 3:
		box()["how1"] = i
		box()["how2"] = i
		G.cases["ls2"] = 3
		if Cases.next("ls2").hint == Cases.find("ls2").stops[3].hint: bad.call("nothing's different the second time: %d" % i)
	# they keep their distance
	G.cases["ls2"] = 0
	G.extra["pace"]["shut_at"] = {"ls1": [Cases.closed(), G.seconds]}
	if Cases.could("ls2"): bad.call("he's back before anybody's missed him")
	G.extra["pace"]["shut_at"] = {"ls1": [Cases.closed(), G.seconds - 5401.0]}
	if not Cases.could("ls2"): bad.call("he's never coming back")
	print("ROBOT lessons are out")
