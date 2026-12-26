class_name OverheardThird
extends RefCounted
## The last five pairs for overheard.gd, for once he's heard the other ten out.

const PAIRS := {
	"old": {"who": ["Howard", "Lenny"], "again": [["Howard", "(Still nothing.)"], ["Lenny", "(It'll come to me.)"]], "goes": [
		{"hear": [[0, "It's YOU!"], [1, "It's ME! It's... you!"], [0, "How are the... how are they?"], [1, "Oh, you know. Bigger."]],
			"say": [["Howard", "(Psst. Do you know who this is?)"], ["Norb", "(You just hugged him.)"], ["Howard", "(He hugged me back. I'm in too deep.)"], ["Lenny", "(Psst. What's his name?)"], ["Norb", "(You don't know either?)"], ["Lenny", "(He asked after my kids. I don't have kids.)"]],
			"ask": ["How do you two know each other?", "Say NOTHING"], "then": [
				[["Howard", "How do we know each other! Ha!"], ["Lenny", "Ha! Tell him, buddy."], ["Howard", "...No, no. You tell it better."]],
				[["Norb", "..."], ["Howard", "(Thank you.)"], ["Lenny", "(Thank you.)"], ["Norb", "(I'll be taking this to my grave.)"]]]},
		{"hear": [[1, "Same time Thursday, pal?"], [0, "Wouldn't miss it, buddy."], [1, "Give my love to the... to everybody."]],
			"was": [[["Howard", "(He told me how we met. It was at sea. I was very brave.)"]], [["Lenny", "(You kept quiet. I won't forget it. What's YOUR name?)"]]],
			"say": [["Lenny", "(He had me give a speech at his daughter's wedding.)"], ["Norb", "(What did you say?)"], ["Lenny", "(\"What can I tell you about this guy.\" They clapped for a minute.)"], ["Howard", "(He's taking me fishing on Saturday. He thinks I fish.)"], ["Norb", "(Just ask him his name.)"], ["Howard", "(It's been nine weeks! It'd break his heart!)"]],
			"ask": ["Look at his MAIL", "Ask him how he SPELLS it"], "then": [
				[["Howard", "(I did. It was all to \"Current Resident\".)"], ["Norb", "...That could be anybody."]],
				[["Howard", "Say, how do you spell your name, again?"], ["Lenny", "Same as always."], ["Howard", "(...He's good.)"]]]},
		{"hear": [[0, "There's something I've got to tell you."], [1, "Me first."], [0, "I never saw you before in my life."], [1, "...Oh, thank goodness."]],
			"say": [["Norb", "So who are you?"], ["Howard", "Howard. I took him for a guy named Pete."], ["Lenny", "Lenny. I was starting to think I was Pete."], ["Norb", "Then it was all over nothing."], ["Lenny", "He drove me to the dentist."], ["Howard", "He's got my spare key."], ["Norb", "..."], ["Norb", "That's more than Pete ever did."]],
			"ask": ["Start OVER", "What happened to Pete?"], "then": [
				[["Howard", "Howard. How do you do?"], ["Lenny", "Lenny. ...You know, you look just like a friend of mine."]],
				[["Howard", "I saw him Tuesday. I walked right up to him."], ["Norb", "And what?"], ["Howard", "He said, \"Do I know you?\""]]]}]},
	"drive": {"who": ["Francine", "The Instructor"], "again": [["Francine", "Beep beep, hon."], ["The Instructor", "Never distract the driver."]], "goes": [
		{"hear": [[1, "Mirror."], [0, "I looked."], [1, "Signal."], [0, "Tick. Tick. Tick."], [1, "Now back her in. Easy. ...That's the curb."]],
			"say": [["Norb", "There isn't any car."], ["Francine", "It's my first lesson."], ["The Instructor", "You don't put a beginner in a car. Somebody could get hurt."], ["Norb", "How many lessons till she gets one?"], ["The Instructor", "I couldn't tell you. Nobody's ever gotten that far."]],
			"ask": ["You're too close to the hydrant", "Let ME drive"], "then": [
				[["The Instructor", "Don't take advice from a pedestrian, Francine."], ["Norb", "We're ALL pedestrians!"], ["The Instructor", "She isn't. She's a Buick."]],
				[["The Instructor", "Seat belt."], ["Norb", "..."], ["Norb", "...Click."], ["Francine", "He's left my blinker on."]]]},
		{"hear": [[0, "Beep beep!"], [1, "What was that for?"], [0, "There's a man in the road."], [1, "That's me, Francine."]],
			"was": [[["Francine", "I gave the hydrant plenty of room today. We waved."]], [["The Instructor", "You stalled her. It took me all night to push her home."]]],
			"say": [["Francine", "I got a ticket."], ["Norb", "For what?"], ["Francine", "Forty in a thirty."], ["The Instructor", "She took the hill at a run. I was very proud."], ["Norb", "Who wrote it?"], ["Francine", "I did. I pulled myself over. I didn't even argue."]],
			"ask": ["Fight it in COURT", "SLOW DOWN, Francine"], "then": [
				[["Francine", "I'd have to park."], ["The Instructor", "We haven't done downtown."]],
				[["Francine", "That's what I told me."], ["The Instructor", "She wouldn't listen. She was doing forty."]]]},
		{"hear": [[0, "I passed!"], [1, "She passed."], [0, "First try!"], [1, "She passed everybody. On the right."]],
			"say": [["Norb", "So NOW you can get a car."], ["Francine", "Oh, I don't want one. I sat in my sister's. You can't hear a thing, and nobody says hello."], ["Norb", "Then what was it all for?"], ["Francine", "I like to know I'm doing it right."], ["The Instructor", "Forty years I've taught this. She's the best I ever saw."], ["Norb", "What do YOU drive?"], ["The Instructor", "..."], ["The Instructor", "I was going to get something when I passed."]],
			"ask": ["Teach HIM, Francine", "Give me a ride home"], "then": [
				[["Francine", "Hands at ten and two."], ["The Instructor", "I know where they go."], ["Francine", "Then what are they doing over your eyes?"]],
				[["Francine", "Hop in, hon."], ["Norb", "..."], ["Norb", "We're walking."], ["Francine", "Roll your window up. There's a draft."]]]}]},
	"game": {"who": ["Cornelius", "Adele"], "again": [["Cornelius", "Please. I'm nine moves ahead."], ["Adele", "He's nine moves ahead of the wrong thing."]], "goes": [
		{"hear": [[0, "Bishop to B4."], [1, "Miss."], [0, "What do you mean, miss?"], [1, "There's nothing there. Go again."]],
			"say": [["Norb", "What are you playing?"], ["Cornelius", "Chess. In our heads. There's no board. It's very pure."], ["Adele", "It's Battleship."], ["Cornelius", "..."], ["Adele", "..."], ["Norb", "How long have you been going?"], ["Cornelius", "Since April."]],
			"ask": ["So who's winning?", "You'll have to FINISH it"], "then": [
				[["Cornelius", "I am. I've got her king in the corner."], ["Adele", "I don't have a king. I have a submarine."], ["Cornelius", "...So that's how it got out."]],
				[["Adele", "Well, we can't stop now. I've got him on the ropes."], ["Norb", "That's a third game."], ["Adele", "Don't tell Cornelius."]]]},
		{"hear": [[1, "G7."], [0, "That's my horse!"], [1, "Did I hit it?"], [0, "...It says it's all right."]],
			"was": [[["Cornelius", "I told my wife I'm winning. She said, \"At what?\""]], [["Adele", "We kept it going, like you said. I've had to buy a notebook."]]],
			"say": [["Adele", "We thought it over. We decided that one of us ought to switch."], ["Norb", "And?"], ["Cornelius", "We both switched."], ["Adele", "So now I'm playing chess, and he's on a boat."], ["Norb", "..."], ["Norb", "That's every argument I've ever had."]],
			"ask": ["Try GO FISH", "Let ME have a turn"], "then": [
				[["Adele", "Got any sevens?"], ["Cornelius", "Check."], ["Adele", "He's never going to change."]],
				[["Norb", "E4."], ["Cornelius", "Ah. A classic opening."], ["Adele", "You've sunk a ferry."], ["Norb", "I've WHAT?"], ["Adele", "It's all right. It doesn't run on Tuesdays."]]]},
		{"hear": [[0, "It's your move."], [1, "It's been my move since Friday."], [0, "Take your time."], [1, "I'm taking it."]],
			"say": [["Norb", "Are you stuck?"], ["Adele", "No. I've known what to say since Friday. It wins."], ["Norb", "Then say it!"], ["Adele", "And what would we do on Mondays?"], ["Cornelius", "..."], ["Cornelius", "I've had one like that since June."]],
			"ask": ["Say it TOGETHER, on three", "Nobody say ANYTHING"], "then": [
				[["Cornelius", "Checkmate."], ["Adele", "B9."], ["Cornelius", "...That's my last ship."], ["Adele", "That's my king."], ["Norb", "You've BOTH won. That's not possible."], ["Adele", "Best of three?"]],
				[["Adele", "Pass."], ["Cornelius", "Pass."], ["Norb", "You can't pass, in..."], ["Norb", "..."], ["Norb", "Carry on."]]]}]},
	"tail": {"who": ["Mr. Pruitt", "The Tail"], "again": [["The Tail", "You never saw me."], ["Mr. Pruitt", "He's right here. He's in the hat."]], "goes": [
		{"hear": [[0, "You're following me."], [1, "I'm not following you. I'm behind you."], [0, "You've been behind me since breakfast."], [1, "You're a slow walker."]],
			"say": [["Norb", "I knew somebody was being followed. I always thought it'd be me."], ["The Tail", "I'm a professional, sir. I'll ask you not to look at me."], ["Norb", "Who hired you?"], ["The Tail", "I can't discuss that."], ["Mr. Pruitt", "I wouldn't push him. He's had a long day. We've been to the bank."]],
			"ask": ["Lose him in a HEDGE", "Teach me to TAIL"], "then": [
				[["Mr. Pruitt", "I tried that. He got stuck. I had to go back for him."]],
				[["The Tail", "You stay ten feet back, and he never knows you're there."], ["Mr. Pruitt", "You're on my foot."], ["The Tail", "That's the advanced class."]]]},
		{"hear": [[1, "I've lost him."], [0, "I'm right here."], [1, "Sir, please. I'm working."]],
			"was": [[["The Tail", "No more hedges. I've still got a bird."]], [["The Tail", "You've been practicing. I saw you behind me on Tuesday."], ["Norb", "That wasn't me."], ["The Tail", "..."]]],
			"say": [["Mr. Pruitt", "I took my hat off for a minute. It was warm."], ["Norb", "That's all it took?"], ["The Tail", "The man I'm after has a brown hat."], ["Mr. Pruitt", "I put it back on, and he was so relieved. Then I had to scratch."]],
			"ask": ["He went THAT way", "What's in the notebook?"], "then": [
				[["The Tail", "Much obliged. ...He's quick."], ["Mr. Pruitt", "I'd better go, too. He gets worried."]],
				[["The Tail", "\"9:10. Subject feeds a duck. 9:20. Same duck.\""], ["Mr. Pruitt", "That was a different duck."], ["The Tail", "...This is why I'm not supposed to show people."]]]},
		{"hear": [[1, "Well, that's the last page."], [0, "You've spelled \"Pruitt\" wrong."], [1, "I didn't want you to know it was you."]],
			"say": [["Norb", "So who WAS it? Who wanted him followed?"], ["Mr. Pruitt", "Me."], ["Norb", "..."], ["Mr. Pruitt", "I retired in May. My daughter calls on Sundays, and she asks what I did all week. I never could think of anything."], ["The Tail", "I told him it only works if he doesn't know. He's been very good about it."], ["Mr. Pruitt", "Nineteen pages. I had no idea."]],
			"ask": ["Read him WEDNESDAY", "Follow ME next"], "then": [
				[["The Tail", "\"Subject helps a lady with a gate. Subject laughs at a sign. Subject buys two sandwiches.\""], ["Mr. Pruitt", "Who was the other one for?"], ["The Tail", "...It was egg. It was very good."]],
				[["The Tail", "I did, once. I got behind the wrong man."], ["Norb", "What did I do?"], ["The Tail", "\"Subject looks up. Subject looks up. Subject holds a door for a pigeon.\""], ["Norb", "...Put down that she said THANK YOU."]]]}]},
	"signs": {"who": ["Marvin", "Opaline"], "again": [["Marvin", "YES!"], ["Opaline", "He can't help it. It's a very good word."]], "goes": [
		{"hear": [[0, "YES!"], [1, "NO!"], [0, "YES!"], [1, "What are we on, anyhow?"], [0, "I thought you knew."]],
			"say": [["Marvin", "I'm for it."], ["Opaline", "I'm against it."], ["Norb", "For what?"], ["Marvin", "A lady handed me a sign. I was looking for the restroom."], ["Opaline", "I was in line behind him. She'd run out of yes."]],
			"ask": ["I'm FOR it. Whatever it is", "I'm AGAINST it. On principle"], "then": [
				[["Marvin", "That's two of us!"], ["Opaline", "I'd like a recount."]],
				[["Opaline", "Finally. Somebody who's thought it through."], ["Norb", "I haven't."], ["Opaline", "That's all right. It's early."]]]},
		{"hear": [[1, "YES!"], [0, "NO!"], [1, "Oh, that feels nice."], [0, "It's heavier than it looks."]],
			"was": [[["Marvin", "Here he is! We nearly had it through, the two of us."]], [["Opaline", "Here he is. We nearly had it stopped, the two of us."]]],
			"say": [["Norb", "You've swapped."], ["Marvin", "Her arm got tired. And while I was holding hers, she made some very good points."], ["Opaline", "So did he. I felt terrible about my old sign."], ["Norb", "And you still don't know what it is."], ["Opaline", "I think that's why it's been so friendly."]],
			"ask": ["Go HALF AND HALF", "Tell the PAPER"], "then": [
				[["Marvin", "Half of mine, and half of yours. That comes out \"YO\"."], ["Opaline", "YO!"], ["Marvin", "YO!"], ["Norb", "...People are waving."]],
				[["Marvin", "They came. They took our picture. \"FEELINGS RUN HIGH.\""], ["Opaline", "It doesn't say about what. I think they were hoping we'd tell them."]]]},
		{"hear": [[0, "We found out."], [1, "Don't tell him, Marvin. He'll only laugh."]],
			"say": [["Norb", "What is it? What's it about?"], ["Opaline", "It's a bench. They were going to vote on putting in a bench."], ["Marvin", "Right here. Right on this spot."], ["Norb", "And? Did it pass?"], ["Opaline", "They never got to it. There was a protest in the way."]],
			"ask": ["So do you WANT a bench?", "Sit down, the pair of you"], "then": [
				[["Marvin", "Well, I do now. I've been on my feet for weeks."], ["Opaline", "I'm against it."], ["Marvin", "Opaline."], ["Opaline", "...I'd be just as against it sitting down."]],
				[["Marvin", "What, on the signs?"], ["Opaline", "...Oh, that's better. What's yours say?"], ["Marvin", "I can't see. I'm sitting on it."], ["Norb", "That's called COMPROMISE."]]]}]},
}
const NAMES := {"Howard": "e8c890", "Lenny": "a8d0c0", "Francine": "f0a8c8", "The Instructor": "c8c8a0", "Cornelius": "b8b0e8", "Adele": "f0c0a0", "Mr. Pruitt": "d8c8a0", "The Tail": "a0b0c0", "Marvin": "a8d890", "Opaline": "f0a098"}
const LOOKS := {
	"Howard": {"skin": "ecc0a0", "hair": "7a6a5a", "hair_style": "ring", "top": "d8a840", "legs": "5a5a48", "glasses": "3a3a3a", "belly": 0.5, "tall": 0.97},
	"Lenny": {"skin": "9a6a4a", "hair": "3a3230", "hair_style": "short", "beard": "tache", "top": "4a8a7a", "pat": 16, "legs": "c8b890", "shoes": "f0f0f0", "belly": 0.3},
	"Francine": {"skin": "f0c8ac", "hair": "d8d8dc", "hair_style": "curlers", "dress": "d85a8a", "coat": "f0e8d8", "glasses": "e8a0b8", "tall": 0.9},
	"The Instructor": {"skin": "d8a888", "hair": "6a6460", "hair_style": "short", "top": "f4f0e4", "tie": "8a3a3a", "coat": "7a7a5a", "legs": "4a4a40", "badge": true, "hat": "cap", "hat_c": "7a7a5a", "tall": 1.04},
	"Cornelius": {"skin": "e8c0a4", "hair": "e0dcd8", "hair_style": "ring", "beard": "tache", "top": "f0ece0", "coat": "4a4a7a", "tie": "c8a840", "legs": "3a3a4a", "tall": 1.05},
	"Adele": {"skin": "7a4e38", "hair": "b8b0a8", "hair_style": "updo", "dress": "c86a4a", "coat": "8a4a3a", "glasses": "c8a860", "jowl": 0.5, "tall": 0.92},
	"Mr. Pruitt": {"skin": "f0ccb4", "hair": "d8d4d0", "hair_style": "ring", "top": "c8d8e0", "coat": "8a7a5a", "legs": "6a6a5a", "hat": "cap", "hat_c": "7a5638", "tall": 0.95},
	"The Tail": {"skin": "c88a66", "hair": "2a2420", "hair_style": "short", "top": "e8e4d8", "tie": "3a3a44", "coat": "b8a078", "legs": "3a3a40", "glasses": "1a1a1a", "hat": "bucket", "hat_c": "b8a078", "tall": 1.08},
	"Marvin": {"skin": "8a5c40", "hair": "4a4440", "hair_style": "short", "top": "6aa85a", "legs": "4a5a7a", "shoes": "f0f0f0", "belly": 0.4},
	"Opaline": {"skin": "ecc4a8", "hair": "b84a3a", "hair_style": "long", "top": "d86a5a", "print": "f8e8c8", "legs": "4a3a44", "glasses": "2a2a2a", "tall": 0.96}}
const MEDALS := {"onrecord": ["The Whole Town, On Record", "Fifteen arguments. I've settled ALL of them. They're all still going.", "The last five pairs turn up on the sidewalks. See every one of them through to the end."]}
const FACTS := [["@Howard", "A name's the one word in a sentence that doesn't MEAN anything, Howard. That's why it falls out."],
	["@Francine", "The first driver's license went to the man who invented the car, Francine. The neighbors had complained."],
	["@Adele", "They played Battleship on paper for years before anybody made a box for it, Adele. The first navy was a pencil."],
	["@Mr. Pruitt", "Somebody who's lost always walks in a circle, Mr. Pruitt. So if you want to follow them, just wait."],
	["@Marvin", "The dot over an \"i\" is called a tittle, Marvin. There isn't one in \"YES\" or \"NO\". That's how you know they're serious."]]
