class_name YouHeard
extends RefCounted
## SPOILERS. What the people he knows best make of the small things around town (sides.gd), once one's over. Sides.ECHO is for whoever's
## going by; this is for Mom and the rest, when he says hello. Each is told once, nothing waits for one, and the name puts it last in
## Extras.hello, so anybody with a story of their own to tell goes first.

const REST := 150.0 # seconds between two

const HEARD := {
	"sd_pair": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "He walked past this morning, dear. The Jogging Man. WALKED."], ["Norb", "How far?"], ["Mrs. Hendershot", "Nine steps. Then he heard something."]],
		"Regular Steve": [["Regular Steve", "I HAVE WRITTEN TO GLENN."], ["Norb", "What did he say?"], ["Regular Steve", "NOTHING. HE IS VERY WISE."]]},
	"sd_nightlog": {
		"Dot": [["Dot", "Three moths."], ["Norb", "What?"], ["Dot", "Last night. Three. She likes a number."]],
		"Kiran": [["Kiran", "So I got a B, man."], ["Norb", "In WHAT?"], ["Kiran", "Nothing. She says my nothing's coming along."]]},
	"sd_tomorrow": {
		"Sheriff Buckley": [["Sheriff Buckley", "I didn't spill it today, son."], ["Norb", "What happened?"], ["Sheriff Buckley", "Nothing. I've got a clean shirt on over a clean shirt. I'm very warm."]],
		"Kiran": [["Kiran", "I was on time again, man."], ["Norb", "How is it?"], ["Kiran", "There's nobody HERE, dude. There's a whole hour of it."]]},
	"sd_bells": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "I bought one of those bells, dear. Nine dollars. I had to send it back."], ["Norb", "Did it go off by itself?"], ["Mrs. Hendershot", "It went off with somebody standing there. I like to know before that."]],
		"Kiran": [["Kiran", "So like, nobody was ringing the bell, man?"], ["Norb", "EVERYBODY was ringing the bell."], ["Kiran", "Whoa."], ["Kiran", "That's kind of the same thing, though."]]},
	"sd_last": {
		"Wanda": [["Wanda", "There's one tender left, sugar."], ["Norb", "..."], ["Norb", "You have it."], ["Wanda", "I made it, hon. I can't have it."], ["Norb", "Then what do we DO?"], ["Wanda", "I'm going to go in the back and drop some more."]],
		"Regular Steve": [["Regular Steve", "I TOOK THE LAST NAPKIN. IT WAS EXTREMELY POLITE. I SAID SORRY TO IT."], ["Norb", "What did the NAPKIN say?"], ["Regular Steve", "IT SAID \"THANK YOU, COME AGAIN.\" I DID."]]},
	"sd_manager": {
		"Wanda": [["Wanda", "Kenny came in for coffee, sugar. I said, \"Is that a mustache?\" He left me nine dollars."], ["Norb", "On a one dollar coffee?"], ["Wanda", "I've been saying it to everybody since."]],
		"Gus": [["Gus", "Saw the Kenny boy."], ["Norb", "Did you say anything?"], ["Gus", "\"Yep.\""], ["Norb", "What did HE say?"], ["Gus", "Cried."]]},
	"sd_desk": {
		"Mom": [["Mom", "I've got all ten of them up on the fridge, sweetie."], ["Norb", "They spelled my name wrong on nine."], ["Mom", "I've fixed those, hon. In pen."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "I've cut out your sunset, Norbert. I've written the time on it."], ["Norb", "What for?"], ["Mrs. Hendershot", "So it knows."]],
		"Brad": [["Brad", "Bro, that kite photo's fake."], ["Norb", "It's a KITE, Brad."], ["Brad", "Exactly. Who just HAS a kite?"]]},
	"sd_late": {
		"Ms. Quill": [["Ms. Quill", "The gentleman came in, Mr. Plunkett. He stood at my desk for the whole of a morning."], ["Norb", "What did he say?"], ["Ms. Quill", "\"B flat.\""], ["Norb", "And what did YOU say?"], ["Ms. Quill", "I have lent him the sequel. It has every page. I counted them in front of him."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I had a call, son. Two men running down Maple Street, and one of them was yelling about a library."], ["Norb", "Did you look into it?"], ["Sheriff Buckley", "I figured it was reading week."]]},
	"sd_curb": {
		"Mom": [["Mom", "The trash man wouldn't take the trash today, hon. He asked me if I'd LOOKED through it first."], ["Norb", "He's right, Mother. You should."], ["Mom", "It was potato peels."], ["Norb", "How many?"]],
		"Gus": [["Gus", "Trash man's in here with a box."], ["Norb", "What does he do with it?"], ["Gus", "Reads. Says \"no\". Reads."]]},
	"sd_steps": {
		"Sheriff Buckley": [["Sheriff Buckley", "I've had nine people in here, son. They all say they're being followed. By somebody short."], ["Norb", "And what did you tell them?"], ["Sheriff Buckley", "Four. On a scale of one to five."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "That child asked me if I feel WATCHED, Norbert."], ["Norb", "What did you say?"], ["Mrs. Hendershot", "I said I'm fully booked on the other side of it."]]},
	"sd_left": {
		"Dot": [["Dot", "A little car came through here, hon. It had a boot on it. It waited at the pump."], ["Norb", "What did you do?"], ["Dot", "I washed its windshield. It's the size of a cracker."]],
		"Wanda": [["Wanda", "Somebody's bought that house on Biscuit Street, sugar. They said the lady was so comfortable."], ["Norb", "That's the cork."]]},
	"sd_dish": {
		"Wanda": [["Wanda", "The dish was on my step this morning, sugar. Twenty years I've fed this town. Nobody ever left ME supper."], ["Norb", "What was in it?"], ["Wanda", "I don't know yet, hon. I'm still looking at the lid."]],
		"Gus": [["Gus", "Dish came."], ["Norb", "Did you fill it?"], ["Gus", "Eggs."], ["Norb", "How many eggs?"], ["Gus", "It's a big dish."]]},
	"sd_shovel": {
		"Regular Steve": [["Regular Steve", "I HAVE SEEN WHERE MY SNOW WENT."], ["Norb", "Did you want it back?"], ["Regular Steve", "NO. IT HAS FOUND WORK."]],
		"Ms. Quill": [["Ms. Quill", "They've returned the castle book, Mr. Plunkett. There's a drawing in the back."], ["Norb", "Of WHAT?"], ["Ms. Quill", "A wall, with a hat behind it. I've filed it under local history."]]},
	"sd_likeness": {
		"Sheriff Buckley": [["Sheriff Buckley", "It was Ida, was it?"], ["Norb", "I can't reveal my SOURCES, Dale."], ["Sheriff Buckley", "She got my belt right. My own mother never got my belt right."]],
		"Wanda": [["Wanda", "She noticed my wrist."], ["Norb", "She notices everything."], ["Wanda", "Nobody else has, sugar. I took her over a pie."]]},
	"sd_nine14": {
		"Kiran": [["Kiran", "So it was, like, all of us, dude?"], ["Norb", "All at once."], ["Kiran", "I've been watching that show alone for six years, man. I could've been watching it with everybody."]],
		"Mom": [["Mom", "They showed the end again on Sunday, hon. For everybody who missed it."], ["Norb", "What was behind the door?"], ["Mom", "Another door."]]},
	"sd_cord": {
		"Sheriff Buckley": [["Sheriff Buckley", "I told all forty of them whose it was."], ["Norb", "Were they angry?"], ["Sheriff Buckley", "Thirty of them asked if there was a waiting list."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "10:40. Your mother, in her good coat, with a very long rope and a little girl."], ["Norb", "You knew?"], ["Mrs. Hendershot", "I'm on the third socket, dear."]]},
	"sd_lent": {
		"Wanda": [["Wanda", "The Petersons were in. Both of them. In ONE booth."], ["Norb", "What did they have?"], ["Wanda", "One pie, two forks, and a saw. I put it by the coats."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "6:00. A Peterson, going over to borrow a rake."], ["Norb", "Which Peterson?"], ["Mrs. Hendershot", "They'd both set off, dear. They met in the middle."]]},
	"sd_ducks": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "I've been to count those ducks, Norbert. I get six, and a hat."], ["Norb", "That's the official figure, Ida."], ["Mrs. Hendershot", "The hat sneezed."]],
		"Sheriff Buckley": [["Sheriff Buckley", "That number four's the best swimmer of the lot."], ["Norb", "(Don't say pine. Don't say pine.) He's very... dry, Dale."], ["Sheriff Buckley", "That's training."]]},
	"sd_echo": {
		"Brad": [["Brad", "Bro, I went up to that echo. I said my thing, and the whole hill said it back."], ["Norb", "I KNOW what it said, Brad."], ["Brad", "How?"], ["Norb", "..."], ["Norb", "I read lips."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "I've been shouting at that sign for years, Norbert. It's a very good listener."], ["Norb", "What do you shout?"], ["Mrs. Hendershot", "What the neighbors are up to, dear. I like to be sure somebody's got it down."]]},
	"sd_hydrants": {
		"Sheriff Buckley": [["Sheriff Buckley", "There's a hydrant out there that looks like me."], ["Norb", "It's a very good likeness."], ["Sheriff Buckley", "A dog went up to it this morning. He thought about it. Then he sat."], ["Norb", "That's RESPECT, Dale."], ["Sheriff Buckley", "I gave him a badge."]],
		"Ms. Quill": [["Ms. Quill", "Somebody's painted a bee on a hydrant, Mr. Plunkett. It has the correct number of legs."], ["Norb", "SIX. I checked."], ["Ms. Quill", "Did you?"], ["Norb", "...I'd assume."]]},
	"sd_ladles": {
		"Sheriff Buckley": [["Sheriff Buckley", "You see anybody you know, at that supper?"], ["Norb", "I didn't see ANYBODY, Dale."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Good man."]],
		"Wanda": [["Wanda", "I hear there's a supper, at that lodge."], ["Norb", "I couldn't say."], ["Wanda", "That's right, sugar. And you couldn't say who sends over the rolls."]],
		"Regular Steve": [["Regular Steve", "I WENT TO A SUPPER. THERE WAS SOUP. NOBODY ASKED ME WHY."], ["Norb", "That's the whole idea, Steve."], ["Regular Steve", "I HAVE WAITED MY WHOLE LIFE FOR NOBODY TO ASK ME WHY."]]},
	"sd_stand": {
		"Dot": [["Dot", "That kid's giving it away, with a jar next to it. So I tried it with the gas."], ["Norb", "How'd it go?"], ["Dot", "I've got a jar."]],
		"Kiran": [["Kiran", "I went to that lemonade stand, man. There's only the one chair, so I didn't know if I was, like, waiting."], ["Norb", "You can't wait, Kiran. Then it's a bus stop."], ["Kiran", "That's what they said. So I hovered."]]},
	"sd_key": {
		"Ms. Quill": [["Ms. Quill", "The town clock's right, Mr. Plunkett. I've had to move the library by six minutes."], ["Norb", "You've been running late?"], ["Ms. Quill", "I've been running consistently."]],
		"Mom": [["Mom", "I heard that clock strike six, hon, and supper was ready. That's never happened before."], ["Norb", "Supper's ALWAYS ready at six."], ["Mom", "It's always ready when you come upstairs, sweetie."]]},
	"sd_lodge": {
		"Gus": [["Gus", "Got a new hat."], ["Norb", "It's the tenth, Gus. There were only ever nine."], ["Gus", "What's it for?"], ["Norb", "Nobody knows."], ["Gus", "Good hat."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "Thirty years I've watched that lodge, Norbert. What do they DO in there?"], ["Norb", "I took an OATH, Ida."], ["Mrs. Hendershot", "Is it soup?"], ["Norb", "..."], ["Mrs. Hendershot", "I can smell it from here, dear. I only wanted to see your face."]]},
	"sd_mine": {
		"Sheriff Buckley": [["Sheriff Buckley", "I pulled the file on that mine, son. There's one page in it."], ["Norb", "What does it SAY, Dale?"], ["Sheriff Buckley", "\"Mind your own business. Nicely.\""]],
		"Wanda": [["Wanda", "Forty men used to come in the diner every Friday, sugar. Clean as a whistle. One smudge each, on the chin."], ["Norb", "And you never asked?"], ["Wanda", "I'd never seen a smudge in the same place forty times, hon. I figured they had their reasons."]]},
	"sd_draw": {
		"Sheriff Buckley": [["Sheriff Buckley", "I've been writing Bea a warning for that canoe since I got the badge, son."], ["Norb", "Did you ever ask her about it?"], ["Sheriff Buckley", "It says \"OVERSIZE LOAD\". I figured that covered it."]],
		"Mom": [["Mom", "I had a ticket in that raffle, hon. Number 90."], ["Norb", "You wanted a CANOE, Mother?"], ["Mom", "I wanted the ham."]]},
	"sd_eyes": {
		"Sheriff Buckley": [["Sheriff Buckley", "Got a report of nobody, down at the water works."], ["Norb", "What did he LOOK like, Dale?"], ["Sheriff Buckley", "Morris says about your height."]],
		"Mom": [["Mom", "Morris Teague called, hon. He said thank you."], ["Norb", "What for? I wasn't there."], ["Mom", "That's what he said you'd say."]]},
	"sd_noon": {
		"Ms. Quill": [["Ms. Quill", "I went to that school, Mr. Plunkett. We had a perfectly ordinary lunch."], ["Norb", "It got longer. In 1992."], ["Ms. Quill", "..."], ["Ms. Quill", "I'd like those nine minutes looked into."]],
		"Mom": [["Mom", "You've caught the sun, hon."], ["Norb", "It's been after me since I was eight, Mother."], ["Mom", "I know, sweetie. I got the note."]]},
	"sd_four": {
		"Sheriff Buckley": [["Sheriff Buckley", "I was at that game, son. I was in the band. All these years, I thought we lost."], ["Norb", "It's sixty one to seven, Dale."], ["Sheriff Buckley", "There's a second left."]],
		"Gus": [["Gus", "Delmar's got his spoon back."], ["Norb", "How'd you know?"], ["Gus", "He had soup."]]},
	"sd_slips": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "A man's measured my hedge, Norbert. He wrote \"PASSED\", and he left."], ["Norb", "By nine?"], ["Mrs. Hendershot", "By twenty past, dear. I've written that down as well."]],
		"Dot": [["Dot", "Some fella put a slip on my hot dogs. \"WOBBLE: SOME.\""], ["Norb", "Did they pass?"], ["Dot", "They've been here since Sunday, hon. They've passed everybody."]]},
	"sd_acre": {
		"Gus": [["Gus", "House went past me, Tuesday."], ["Norb", "How fast?"], ["Gus", "I waved. Wednesday, they waved back."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I pulled over a trailer last night, son. Out at Shady Acres."], ["Norb", "Was it SPEEDING, Dale?"], ["Sheriff Buckley", "I couldn't tell you. I walked alongside it till it stopped."]]},
	"sd_awake": {
		"Kiran": [["Kiran", "I had the radio on last night, man. For, like, a minute. And then it was Thursday."], ["Norb", "What did you think of it?"], ["Kiran", "There was a fly. I think I was the fly."]],
		"Wanda": [["Wanda", "I heard you on the radio, sugar."], ["Norb", "How much of it?"], ["Wanda", "\"Attention.\""]],
		"Ms. Quill": [["Ms. Quill", "I found your broadcast very clear, Mr. Plunkett. I made notes."], ["Norb", "You stayed awake?"], ["Ms. Quill", "They're one line long. The line goes down the page, and off the desk."]]},
	"sd_misprint": {
		"Ms. Quill": [["Ms. Quill", "There's a correction in the Post, Mr. Plunkett. It's fifty seven years late."], ["Norb", "It was only one letter."], ["Ms. Quill", "It generally is."]],
		"Wanda": [["Wanda", "Virgil came in with a lady, sugar. He asked for one menu."], ["Norb", "They could've had two."], ["Wanda", "I offered, hon. She said they weren't going to risk it."]]},
	"sd_limit": {
		"Mom": [["Mom", "There's a space at the back of my coupon book now, hon."], ["Norb", "What's going in it?"], ["Mom", "I'm looking for one that takes two."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "I've got you leaving the house with a strange woman, Norbert."], ["Norb", "That was my MOTHER, Ida."], ["Mrs. Hendershot", "That's what she told me, dear. I've put \"claims to be\"."]],
		"Wanda": [["Wanda", "I've put that coupon up by the register, sugar."], ["Norb", "It's used."], ["Wanda", "I know. It took long enough."]]},
	"sd_whoever": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "Mrs. Beem's put out a window box. So Mr. Pell's put out a bigger one."], ["Norb", "I SETTLED that!"], ["Mrs. Hendershot", "Don't you dare, Norbert. I've bought a chair for it."]],
		"Mom": [["Mom", "Where did you get flowers, hon?"], ["Norb", "They're for whoever, Mother. And that's me. It's official."], ["Mom", "Well, tell whoever they want water."]]},
	"sd_dog": {
		"Kiran": [["Kiran", "A dog went by the store, man. He was walking himself. He had the leash and everything."], ["Norb", "He's got a route. He's got five stops."], ["Kiran", "I don't have five stops."], ["Norb", "..."], ["Norb", "He'd let you come, Kiran. He goes slow."]],
		"Sheriff Buckley": [["Sheriff Buckley", "That dog waited at the crosswalk. Then he looked both ways."], ["Norb", "He always does."], ["Sheriff Buckley", "I'm having Officer Tweed follow him for a week. See what he picks up."]]},
	"sd_stood": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "I know that yellow umbrella, Norbert. It's all through my logs. \"Yellow. Standing about.\""], ["Norb", "And you never asked why?"], ["Mrs. Hendershot", "I thought he was lost, dear. I'd put the porch light on for him."]]},
	"sd_career": {
		"Ms. Quill": [["Ms. Quill", "Three small children came in, Mr. Plunkett. They asked me how I know."], ["Norb", "What did you say?"], ["Ms. Quill", "I showed them the shelves. Now they're asking the shelves."]],
		"Brad": [["Brad", "Bro. This kid asked me what I do. I said I debunk stuff. She said, \"Why?\""], ["Norb", "And what did you say?"], ["Brad", "I was there an HOUR, bro."]]},
	"sd_inch": {
		"Dot": [["Dot", "Got robbed this morning."], ["Norb", "WHAT? How tall was he?"], ["Dot", "Six foot."], ["Norb", "By the strip, or by the ballpoint?"], ["Dot", "That's what Dale asked."]],
		"Sheriff Buckley": [["Sheriff Buckley", "Letter from the state. I'm officially five foot eight."], ["Norb", "Congratulations, Dale."], ["Sheriff Buckley", "I've got to wear the sticks home."]]},
	"sd_sample": {
		"Regular Steve": [["Regular Steve", "I HAVE JOINED THE LIBRARY."], ["Norb", "As YOU?"], ["Regular Steve", "THEY HAVE GIVEN ME MY OWN ROOM."]],
		"Mom": [["Mom", "Did your friend find the bus all right, hon?"], ["Norb", "What friend?"], ["Mom", "Never mind, sweetie. Is that the blue one? Good."]]},
	"sd_owls": {
		"Mom": [["Mom", "That bus was late tonight, hon."], ["Norb", "Who told you?"], ["Mom", "Forty one people waved at my kitchen, sweetie."]]},
	"sd_duke": {
		"Dot": [["Dot", "You're number nine for the Duke, doll. I'm four."], ["Norb", "There's a list?"], ["Dot", "There's a list for the list."]]},
	"sd_toaster": {
		"Dot": [["Dot", "Kiran gave me a toaster. It had a note on."], ["Norb", "What did it say?"], ["Dot", "\"BE KIND.\" I've never been so careful with a bagel."]]},
	"sd_gutter": {
		"Mom": [["Mom", "The Petersons have asked me for lessons, hon."], ["Norb", "To win?"], ["Mom", "They were very vague about it, sweetie."]]},
	"sd_rungs": {
		"Ms. Quill": [["Ms. Quill", "There's a gentleman on my roof, Mr. Plunkett. He's been very quiet."], ["Norb", "Do you want him down?"], ["Ms. Quill", "He's the best behaved person in the building."]],
		"Mom": [["Mom", "Were you up on the library, hon?"], ["Norb", "Who TOLD you?"], ["Mom", "I was hanging out the wash, sweetie. You waved."]]},
	"sd_fork": {
		"Gus": [["Gus", "Fella on Last Street says my truck's an F."], ["Norb", "What's a good truck?"], ["Gus", "He said F's good."]],
		"Mom": [["Mom", "I didn't hear you come in, hon."], ["Norb", "Nobody does. It's the socks."], ["Mom", "I heard the refrigerator open, sweetie."]]},
	"sd_him": {
		"Wanda": [["Wanda", "You STAYED, sugar. I won the pool."], ["Norb", "There was a pool?"], ["Wanda", "Dale had one minute. I had four. Your mother had \"all night\", hon. She always does."]]},
	"sd_ticket": {
		"Sheriff Buckley": [["Sheriff Buckley", "I hear you passed inspection, son."], ["Norb", "I idle a little high."], ["Sheriff Buckley", "I know. I can hear it from the desk."]],
		"Kiran": [["Kiran", "Dude. Dot says you've got a license plate now."], ["Norb", "It's for the drive-thru."], ["Kiran", "Could you give me a ride home?"], ["Norb", "...I can walk in front of you."]],
		"Regular Steve": [["Regular Steve", "I ALSO WOULD LIKE TO BE INSPECTED."], ["Norb", "What for, Steve?"], ["Regular Steve", "PEACE OF MIND."]]},
	"sd_knock": {
		"Mom": [["Mom", "You did your knock last night, hon."], ["Norb", "And you answered."], ["Mom", "I always do, sweetie. You knock, and I knock, and then I can go to sleep."]]},
	"sd_sender": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "Odessa says there's a package being held for you. Until you're fifty two."], ["Norb", "It's from ME, Ida."], ["Mrs. Hendershot", "What's in it?"], ["Norb", "I'm not going to tell ME!"]],
		"Gus": [["Gus", "Heard you refused your mail."], ["Norb", "It's the only way to get it."], ["Gus", "..."], ["Gus", "I'll try that with the bills."]]},
	"sd_paper": {
		"Brad": [["Brad", "Bro, the stripes. Is that merch?"], ["Norb", "It's a CRIME SCENE, Brad."], ["Brad", "Where do I get it?"], ["Norb", "...There's a bench."]],
		"Dot": [["Dot", "I've got something that'll take those stripes off, hon. Nine dollars."], ["Norb", "Is it safe?"], ["Dot", "It'll take the coat off, too."]]},
	"sd_boat": {
		"Ms. Quill": [["Ms. Quill", "I've looked up that painting, Mr. Plunkett. \"Boat, with seven figures.\""], ["Norb", "There's nobody in it, Ms. Quill."], ["Ms. Quill", "..."], ["Ms. Quill", "Then I'll put \"on loan\"."]]},
	"sd_radio": {
		"Kiran": [["Kiran", "I found a walkie talkie in the lost and found, man. It said, \"Copy that.\" So I did."], ["Norb", "You did WHAT?"], ["Kiran", "I made, like, forty copies. It's hard to get them to lie flat."]],
		"Sheriff Buckley": [["Sheriff Buckley", "Somebody put a traffic cone on Ezekiel's head."], ["Norb", "Did you take it off?"], ["Sheriff Buckley", "You can't just move a cone, son. I had everybody go around."]]},
	"sd_tour": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "I had nine of them at three o'clock, Norbert. I waved, from the wrist."], ["Norb", "They're supposed to think you haven't noticed them."], ["Mrs. Hendershot", "I've got a new hat for not noticing them in."]],
		"Dot": [["Dot", "A busload came in, and they all wanted to stand where you stood."], ["Norb", "Where did I stand?"], ["Dot", "By the ice. I put some tape down. It's a dollar."]]},
	"sd_apron": {
		"Mom": [["Mom", "They've got nice big signs up at the grocery, hon. I could leave my glasses at home."], ["Norb", "And did you?"], ["Mom", "I came back with nine cans of the wrong thing. But I could READ it."]]},
	"sd_sign": {
		"Ms. Quill": [["Ms. Quill", "City Hall has replied to me, Mr. Plunkett. I wrote to them about the gutter."], ["Norb", "When?"], ["Ms. Quill", "There was a different gutter."]],
		"Sheriff Buckley": [["Sheriff Buckley", "City Hall sent me a letter, son. \"RECEIVED.\" That's all it said."], ["Norb", "What did you send them?"], ["Sheriff Buckley", "A Christmas card."]]},
	"sd_swarm": {
		"Wanda": [["Wanda", "I hear you moved forty thousand bees."], ["Norb", "I moved five people. The bees were very reasonable."], ["Wanda", "Sugar, that's been my experience too."]]},
	"sd_guard": {
		"Gus": [["Gus", "Four new ones for breakfast. Six in the morning."], ["Norb", "What do they have?"], ["Gus", "They stand up when I bring the toast."]],
		"Kiran": [["Kiran", "Dude, I took a shortcut by the box factory, and a guy told me to wait for quiet."], ["Norb", "Did you?"], ["Kiran", "It was actually pretty nice."]]},
	"sd_hole": {
		"Dot": [["Dot", "Three guys in vests came in. They wanted three coffees, as yesterday."], ["Norb", "And what did they have yesterday?"], ["Dot", "I've never seen them before in my life."]]},
	"sd_guest": {
		"Brad": [["Brad", "Bro, everybody's talking about this Pembroke guy. I think I partied with him."], ["Norb", "What was he like?"], ["Brad", "Super quiet."]],
		"Ms. Quill": [["Ms. Quill", "A Mr. Pembroke has applied for a library card. By post. In four different hands."], ["Norb", "Did you give him one?"], ["Ms. Quill", "He's the only member who has never been late."]]},
	"sd_ward": {
		"Regular Steve": [["Regular Steve", "I WENT TO THE HOSPITAL. THEY ASKED WHERE IT HURT. I SAID, \"VANILLA.\""], ["Norb", "And?"], ["Regular Steve", "I HAVE BEEN CURED TWICE."]]},
	"sd_hour": {
		"Mom": [["Mom", "The school called, hon. About the bell. They say it wasn't you."], ["Norb", "I SAID it wasn't me!"], ["Mom", "I know, sweetie. I sent them a letter at the time."], ["Norb", "What did it say?"], ["Mom", "\"My son would never hurt that bell.\""]],
		"Sheriff Buckley": [["Sheriff Buckley", "Officer Tweed's been different since that detention. He puts his hand up."], ["Norb", "Do you call on him?"], ["Sheriff Buckley", "When it's his turn."]],
		"Brad": [["Brad", "Bro, I did the hour. The whole thing. I've never FINISHED anything before."], ["Norb", "How does it feel?"], ["Brad", "Long."]]},
	"sd_spare": {
		"Mrs. Hendershot": [["Mrs. Hendershot", "Your mother carried a chair out in March, dear. By herself. I had it down as a divorce."], ["Norb", "It was the spare, Ida."], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "Has she got one of me?"]],
		"Dot": [["Dot", "Your mom buys two of everything, hon. I always figured you were a big eater."], ["Norb", "It's for emergencies, Dot."], ["Dot", "One grape, though. Twice a week. I did wonder."]],
		"Regular Steve": [["Regular Steve", "I ALSO HAVE A SPARE HOUSE. IT IS NOT UP THERE."], ["Norb", "Up where, Steve?"], ["Regular Steve", "I SAID IT IS NOT."]]},
}


static func box() -> Dictionary: return Extras.box("you_heard")


static func due(who: String) -> String:
	if G.seconds < float(box().get("last", -REST)) + REST: return ""
	for id: String in HEARD: if HEARD[id].has(who) and Sides.at(id) == Sides.DONE and not box().has(id + who): return id
	return ""


static func hello(s: Story, who: String) -> bool:
	if G.hero != "Norb" or not s.cases_open(): return false
	var id := due(who)
	if id == "": return false
	box()[id + who] = 1
	box()["last"] = G.seconds
	s.g.face(s.g.place.folk[who], s.g.norb)
	await s._case_talk(HEARD[id][who])
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: you_heard, " + t)
	var said := {}
	for id: String in HEARD:
		if Sides.file(id) == null: print("ROBOT you_heard: %s isn't here yet" % id)
		for who: String in HEARD[id]:
			if Sides.ECHO.get(id, {}).has(who): bad.call("%s says it twice about %s" % [who, id])
			for l: Array in HEARD[id][who]:
				if l[0] not in [who, "Norb"]: bad.call("somebody else is talking: " + l[0])
				if (l[1] as String).length() > 150: bad.call("%s goes on about %s" % [who, id])
				if (l[1] as String).length() > 20 and said.has(l[1]): bad.call("said twice: " + l[1])
				said[l[1]] = 1
	var was: Dictionary = Sides.box().get("at", {}).duplicate()
	for id: String in HEARD: Sides.put(id, Sides.NONE)
	for id: String in HEARD:
		for who: String in HEARD[id]:
			box()["last"] = -REST
			if due(who) != "": bad.call("%s talks about %s before it's happened" % [who, due(who)])
			Sides.put(id, Sides.DONE)
			if due(who) != id: bad.call("%s has nothing to say about %s" % [who, id])
			box()[id + who] = 1
			if due(who) != "": bad.call("%s says it again" % who)
			Sides.put(id, Sides.NONE)
	for id: String in HEARD: for who: String in HEARD[id]: box().erase(id + who)
	for who: String in ["Wanda", "Dot", "Kiran", "Sheriff Buckley", "Mrs. Hendershot", "Ms. Quill", "Gus", "Brad", "Regular Steve", "Mom"]: # and one of them out loud
		if g.place.folk.has(who):
			for id: String in HEARD: if HEARD[id].has(who): Sides.put(id, Sides.DONE)
			box()["last"] = -REST
			if not await hello(g.story, who): bad.call("%s said nothing" % who)
			if await hello(g.story, who): bad.call("%s didn't stop for breath" % who)
	Sides.box()["at"] = was
	print("ROBOT you_heard: %d things said about %d missions" % [HEARD.values().reduce(func(a: int, d: Dictionary) -> int: return a + d.size(), 0), HEARD.size()])
