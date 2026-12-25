class_name SmallTalkAway
extends RefCounted
## SPOILERS. People he only meets on a mission, for when they've got nothing to do with what he's there for: until 0.48 all of
## these only said "...". A key with a place in front ("audit/Zib") is what they say there. "mn_lot/*" is for anybody at all there.
## Lines with a ">" are his, so they only go where it's always Norb (not where you play Barb, or Zib, or him as a boy).

const AWAY := {
	# the ship, and what's under Route 9
	"ship/Plorb": [["I've got a mug that says \"WORLD'S BEST EXAMINER\". I bought it. But there wasn't anybody else in line."], ["If you need anything, there's a button. It's a picture of a button. The real one's on order."], ["My mother wanted me to go into rocks."], ["I have a clipboard for feelings. It's this one. It's nearly full, and it's only breakfast."]],
	"ship/Blurna": [["TRAY."], ["WE HAD A SPICE ONCE. THERE WERE COMPLAINTS."], ["DO NOT ASK WHAT IS IN IT. I ASKED. NOW I HAVE TO KNOW."], ["I MADE A SMALL ONE FOR MYSELF. IT IS ALSO GREEN."]],
	"Agent Khaki": [["Nice wall."], ["I had a cracker for lunch. Plain. It was a bit much."], ["My wife thinks I sell paint. She's asked which color. I said, \"Yes.\""]],
	"Agent Sand": [["We had a birthday last month. We all stood near a cake."], ["I've been here nine years. I think. We don't have a calendar. It had pictures on it."], ["I'm undercover as myself."], ["If you see Khaki, tell him it's his turn to blink."]],
	"Agent Ecru": [["I've said plenty today."], ["Don't look at the plant. It's new. It's nervous."]],
	"Agent Oatmeal": [["That's my real name. I got the job on the strength of it."], ["I'd offer you a coffee. It's water. It's in a brown cup."], ["I went on vacation. I came back. Nobody'd noticed either one. I got a commendation."]],
	"Agent Fawn": [["You look like nobody. That's the nicest thing I can say here."], ["I hummed on Monday. There's been a memo."], ["Somebody upstairs wore a TIE once. It had a stripe. He's in Alaska."]],
	"Agent Beige": [["Is it Wednesday? Oh, I do hope it's Wednesday."], ["Shh. She's getting to the good part."]],
	"Agent Taupe": [["Go ahead. I'm looking at the ceiling. It's a nice ceiling. It's had work done."], ["I do all the voices, when I read. They don't know that. I do them in my HEAD."]],
	# up there, and the end of it all
	"home/Mom, bowling": [["Stand up straight, hon. There's company."], ["Don't touch that, Norbert. It's older than Ohio."]],
	"audit/The Auditor": [["Podium. That is where the talking goes."], ["I have closed nine billion files. I have never once been thanked. I have never once expected it. I have it noted."], ["Do not lean on the furniture. The furniture is evidence."], ["You are casting a shadow. There is a form."]],
	"audit/Mom, bowling": [["Is he eating? Ask him if he's eating."], ["You've got lint on you, hon. Hold still. There. Now you look like you're from somewhere."], ["Just tell him what you tell the mailman, hon."], ["Your father'd be so proud. He'd be asking where they got the chairs."]],
	"audit/Plorb": [["I'm not allowed to clap. I'm clapping on the inside. It's quite loud."], ["I've put in a good word for you. It was \"adequate\". It's the best one they let us use."], ["If it goes badly, I've got a very comfortable tube."]],
	"audit/Blurna": [["I BROUGHT SNACKS. THEY ARE GREEN."], ["THIS IS BETTER THAN LUNCH."], ["HE HAS NEVER RETURNED A TRAY. NOT ONCE. I WANTED SOMEBODY TO KNOW."]],
	"con/Blurna": [["Lanyard, dear. Around the neck. No. The OTHER neck."], ["We've had four hundred humans through here today. Two of them had the right number of thumbs."], ["Mind the panel on \"Sleep\", dear. Everybody's coming out of it upset."], ["Lost and found's one pant leg and a beard. If they're yours, don't tell me how."]],
	"Human Fan 2": [["I've got the \"SMALL TALK\" deluxe edition! It's NINE HOURS!"], ["Have you done the elevator? You all stand in it! And nobody SPEAKS! I went four times!"], ["I'm saving up for a KNEE!"], ["My favorite's the one who says \"well, better let you go\"! And then STAYS!"]],
	# running for mayor
	"Some Kid, manager": [["You're up two points. One of them's my grandma."], ["Don't smile. We tested it."], ["I've promised somebody a bridge. We're going to need a river."], ["What's our position on bedtimes?", ">Against.", "That's the youth vote."]],
	"fair/Madame Ounce": [["You've lost four ounces since you came in. It's the worry."], ["You're going to ask me something. No. You've changed your mind. ...There it is again."], ["Your hat weighs six ounces. Your opinion of it weighs nine."], ["I guessed a baby this morning. I was out by a sock."]],
	"fair/Lonnie": [["I'd vote for you, pal. But I'd want to see you throw first."], ["The big bear's not for sale, pal. The big bear's holding up the tent."], ["It's all skill, pal. Mostly mine."], ["The bottles aren't glued down. Who said glued? ...It's jam."]],
	"fair/Nan": [["You'd look lovely in butter, dear. It's the beard. It holds."], ["I did the last mayor. We had him on toast."], ["Nobody breathe on the cow."], ["It's a cold room, it's quiet, and it's full of butter. I've been asked to Paris, dear. Why would I GO?"]],
	"fair/Skip": [["Whatever. I'm voting for the wheel."], ["Some lady's been on six times. She says it's cheaper than her apartment."], ["There's a green button and a red button. I've got, like, a really good relationship with the green one."], ["You can see the whole county from the top. It's the same as down here. But nobody asks you stuff."]],
	"fair/Chuck": [["TESTING! TESTING! IT ISN'T ON, SIR! THIS IS JUST ME!"], ["I LOST MY VOICE IN MARCH, SIR! THIS IS WHAT CAME BACK!"], ["MY WIFE SAYS I SHOUT, SIR! I SAID, \"WHAT?\""], ["THIS IS MY INDOOR VOICE, SIR! I'VE GOT AN OUTDOOR ONE! WE'RE SAVING IT FOR A FOG!"]],
	"fair/Carl, fair": [["Politics, Norbert? I'd sooner eat."], ["Shake my hand if you like. It's mostly mustard."], ["I've done nine holes today. They were doughnuts."], ["There's a hole by the parking lot. No flag. I played it anyway. It's for a fence post."]],
	# a Thursday in 1989
	"Little Norb": [["I'm a SPY."], ["This is my TABLE."], ["Did you know a spider has eight eyes? It only needs TWO."]],
	"Little Brad": [["I had FOUR cakes."], ["He won't come OUT. I said I was SORRY. I wasn't, but I SAID it."], ["That balloon's FAKE."]],
	"Dale, 1989": [["I've been growing it since May, ma'am. People say it's coming in."], ["I might go for deputy. You get a hat. You don't have to spray anything."], ["If anybody asks, ma'am, the nachos are supposed to look like that."]],
	"Wanda, 1989": [["I burned my thumb on table six. I'm thinking of opening my own place, just so I know where the edges are."], ["You've got frosting on your elbow, Barb. Leave it. It suits you."], ["Who invites a clown to a bowling alley? He's on lane two. He's GOOD."]],
	"Ida, 1989": [["Seven fifty two, Barbara. I'm only saying. I'm not writing it down. ...I've written it down."], ["That man at the snack bar has had three napkins. For ONE hot dog."], ["Your boy hasn't blinked since six o'clock. I admire it."]],
	"Walt, 1989": [["Hear that hum? That's sixty cycles. That's a building that wants to talk."], ["I've got a screw left over, Barb. I don't know what from. I hope it wasn't holding anything up."], ["I'll only be a minute. I'm just going to look behind it."]],
	"The Mattress Prince": [["My father says I've got to earn the crown. I said, \"Can I nap for it?\""], ["Don't touch the towel. The towel's from Akron."], ["I visualize the pins. Then I visualize them sorry."]],
	"Little Zib": [["Are you still there?"], ["I've got a rock. It's a listening rock."], ["If nobody comes under here in a minute, I win."]],
	# his old desk
	"school/Mr. Moss, teacher": [["You got tall, Norbert. The question hasn't changed."], ["Eyes on your own paper. It's the same rule. It was always you I was talking to."], ["I've had that desk sanded four times. The duck comes back."]],
	# four inches tall
	"Nan Darn": [["You mind the vacuum, dear. It doesn't knock."], ["I was argyle, once. You wouldn't think it."]],
	"Second Sock": [["I was a PAIR, you know. I was the LEFT."], ["It's not so bad. You get to pick your own drawer."], ["Do you know what a dryer IS? It's a rumor. It's a hot rumor."]],
	"Third Sock": [["I'm a gym sock. You don't have to say anything. I know."], ["Somebody tried to match me with a tan one. In THIS light."], ["I've got a hole. I call it a window."]],
	"Tube": [["Keep it moving. Heel, toe. Heel, toe."], ["Eyes on the outlet. That's where they come from."]],
	"Bootie": [["You're BIG. Are you a boot?"], ["I can fit a whole marble. Watch. ...I can't get it out."]],
	# the city, in the rain
	"noir/Mom, singing": [["This one goes out to table nine. They haven't finished their greens."], ["It's a sad song, sweetheart. He leaves. And he forgets his jacket."], ["The dress itches, but the mashed potatoes are free."]],
	# inside the game
	"Dog, unfinished": [["BA. BA. (THE \"RK\" IS IN THE NEXT UPDATE.)"], ["WOOF. PLACEHOLDER."], ["TAIL NOT FOUND. HAPPY ANYWAY."]],
	"Mom, version 1": [["SIT UP STRAIGHT, [NAME]."], ["YOU WILL CATCH YOUR DEATH. DEATH IS IN THE NEXT ROOM."], ["I LOVE YOU, SON. THIS LINE WAS NOT IN THE SCRIPT."]],
	# the airport
	"Lorraine": [["We've got you down for a two o'clock, hon. Don't fidget. It shows up in the back."], ["Magazines are on the table. They're all from the same week. It was a good week."], ["My first one ran out of here with the cape still on. He got as far as the parking lot. He looked FREE."]],
	"Duane": [["Keep your elbows in, sir. And your sideburns."], ["Did you pack that beard yourself, sir?"], ["I found a comb in a comb last week. I've stopped looking in things."]],
	"Mr. Olmstead": [["I packed for a week. I've worn the shirt a hundred and forty times. It's still got the pin in."], ["They've got very good peanuts. I've stopped asking where they come from."], ["My wife thinks I'm in Denver. She says it's done wonders for me."]],
	"Mrs. Pell": [["I'm early. I'm four days early. I wanted to get the good chair."], ["I've brought a photo of what I want. It's a boat, dear. But look at the FEELING of it."]],
	"Captain Marcel": [["Please keep your chin in the upright position."], ["We're expecting some light layering over the ears."], ["In thirty years I've never lost a passenger. I lost an eyebrow. We don't fly that route now."]],
	"Different Lady": [["I went to the grocery store as SOMEBODY ELSE! I bought an EGGPLANT!"], ["I keep introducing myself to myself. We get along."]],
	# the museum
	"Late Visitor": [["They've got a whole room of spoons. I've been in it since four."], ["I always come late. The exhibits are more relaxed."], ["You've got a spot of something on your sweater, dear. Is it camouflage?"]],
	"Night Guard Phil": [["Take your time, sir. We're here till six. We're here till six every night. It's a long time, isn't it?"], ["The mummy's just a rolled up rug. The rug's from Egypt, though."], ["Is it for a school project, sir?"]],
	"Night Guard Bill": [["I'll be over here, looking the other way. It's a nice way. There's a barometer."], ["We don't get a lot of intruders. We put a sign up. \"INTRUDERS WELCOME\". Phil did the lettering."]],
	# the most Ohio there is
	"Gate Vleem": [["Have an average day!"], ["We've got a parade at four! It's one car! It has its blinker on!"], ["Children under nine get a FREE casserole! They have to carry it ALL DAY!"]],
	"Ride Vleem": [["Next up, The DMV! You've got to be THIS TIRED to ride!"], ["Please keep your sighs inside the vehicle!"], ["A man got off and called his BROTHER! We've never had that before!"]],
	"Line Vleem": [["I've been in this line for two years. I've met somebody. She's four people ahead."], ["Somebody cut in. We all said \"wow\". Quietly. Like on Earth."], ["When I get to the front, I say \"oh, you go ahead\". That's the best part."]],
	"Lawn Vleem": [["I've got a SHED! There's nothing IN it! I go and STAND there!"], ["I said \"that ought to do it\" and I HIT it! I hit it with my HAND!"], ["The neighbor's an inch over! I haven't said anything! I'm just BREATHING about it!"]],
	"Fry Vleem": [["Do you want sauce? We've got three. They're all called sauce."], ["I said \"my pleasure\" and it WAS."], ["I've been told they aren't supposed to hum."]],
	# the lot behind the old supermarket
	"Gate Guard": [["Nobody gets in without a badge. Or with one. It's quiet."], ["I was in an episode. I'm the shadow in Utah."]],
	"Other Gate Guard": [["He does the gate. I do the other half of the gate."], ["You hear something? No? That's what I'll put down, then."]],
	"Boom Mike": [["Say something normal. ...No. Try again."], ["I can hear your stomach. It's in the show now."], ["People think silence is nothing. I've got forty kinds. I've got one from a church."]],
	"Pam": [["We're four minutes over, and we haven't started."], ["I've got two pens and one of them's for crying."], ["If anybody asks, that wall's always been there."]],
	"Rex Verity": [["Which side's my good side? They've told me. They won't tell me WHY."], ["What are they hiding? ...Sorry. It just comes out. I said it to my dentist."]],
	"Makeup Lady": [["Stop touching it, honey. It's a face, it's not a doorbell."], ["I used to do wax fruit. It held still."]],
	"Snack Guy": [["Take one. ONE. I count them. It's all I've got."], ["The cheese has been in more episodes than anybody."]],
	# down the hill
	"dy_hill/Mavis": [["Keep off the ramp, hon. It's got a wheelbarrow on it, and the wheelbarrow's got a TEMPER."], ["Nobody's allowed to win twice. Nobody's ever tried."]],
	"dy_hill/Elmer": [["You can always tell a good one. It's got a bit of string on it."], ["Folks think it's about going fast. It's about still having the wheels."]],
	"dy_hill/Dolores": [["I packed a sandwich, for the bottom. I've never gotten there hungry."], ["Do these go left, dear? It hasn't come up before."]],
	"dy_hill/Trent": [["I've had it in a wind tunnel, Norm. It was a hallway. My cousin had a fan."], ["I'm not nervous. I'm AERODYNAMIC."]],
	# the little town, the lodge, the inn, the circle
	"ry_hall/Pete": [["Mm."], ["Watch the river. It's still wet."], ["That man there's been waiting on that platform since 1981. I gave him a bench."]],
	"tr_lodge/Gordy": [["It's THURSDAY, friend! I don't know anything ELSE!"], ["No phones, no peeking, and no asking the otter! He doesn't KNOW!"]],
	"tr_lodge/Agnes": [["Have a mint, dear. It's good for the nineteen fifties."], ["You're frowning, dear. It's never in the forehead. It's further back."]],
	"tr_lodge/Barb": [["The nuts are better this week. Hank thinks they're new nuts."], ["We're not here to win, hon. We're here because it's warm."]],
	"tr_lodge/Kyle": [["Don't look at our sheet. ...You can look. It's mostly a drawing."], ["I knew that one. I knew it on the way home, last week."]],
	"tr_lodge/Other Kyle": [["He never writes down what I say. I said \"Paris\". It wasn't Paris. But he should've WRITTEN it."], ["I'm in charge of the eraser."]],
	"The Colonel": [["I was in a war, you know. It was a community theater. But the boots were real."], ["Don't sit there. I've got my eye on that chair. I've got a feeling it's going to be IMPORTANT."]],
	"Lady Cordelia": [["These pearls were my grandmother's. She wants them back by Monday."], ["Do let me know if I faint. I like to do it near the rug."]],
	"Dr. Bole": [["I'm a real doctor, as it happens. Feet. It hasn't come up."], ["In my professional opinion, he'll be dead by nine. It's on the poster."]],
	"Miss Thorn": [["I've got a poison ring. It's got mints in. Would you like one? ...You should've SEEN your face."], ["Nobody ever suspects the one who's having a nice time."]],
	"Baxter": [["The butler never did it, sir. That's the first thing they teach us. It's also the last thing they'd want you to know."], ["Your coat, sir. ...Ah. It's that sort of coat. I'll put it by itself."]],
	"The Cook": [["If he dies before the pie's out, I'm not reheating it."], ["That's real gravy. The blood's ketchup. Don't mix them up. Lord Plumley did."]],
	"ca_inn/Mrs. Applegate": [["Mind the body, my love! He's not there YET! But mind it!"], ["I wrote the whole thing on the back of a seed catalog. The gardener was nearly a TURNIP."]],
	"Pearl": [["Take a chair. They all wobble. We think it helps."], ["I brought the lemon bars. Nobody has to talk about anything until they've had a lemon bar."]],
	"Big Ron": [["I drive a truck. Did drive a truck. Do. It depends which week you ask."], ["You all right, buddy? You don't have to be."]],
	"Neil": [["I didn't sign the sheet. I signed it, and then I crossed it out. And then I felt rude."], ["Does anybody else check the closet? ...Okay. Good. Me neither."]],
	"Mo": [["There's coffee, love. It's terrible. It gives us something to agree on."], ["Everybody sits facing the door, the first time. You'll get around to the good chair."]],
	# October, 1994. He's nine.
	"Mom, 1994": [["I'm right here, sweetheart. I'm just going to stand here a minute."], ["Have you got your shoes on the right feet? Oh, you have. Look at you."]],
	"Ida, 1994": [["It's past eight, Norbert. I'm not counting. I'm just telling you what it is."], ["Look both ways. I'll look too."]],
	"Miss Quill, 1994": [["Hello. I'm new. Is it always this quiet? ...It's wonderful."], ["I've got four boxes of books in the car. I'm only supposed to be here a year."]],
	"Deputy Dale, 1994": [["Evening, partner. You're out late."], ["You need anything, you look for the fella with the cones."]],
	"Wanda, 1994": [["I got you a napkin, sugar. You've got a bit of today on your chin."], ["Sit anywhere, hon. Your feet'll reach, one of these years."]],
	# in line, in the cold. Anybody
	"mn_lot/*": [["Shh. It's a line. You're either in it, or you're weather."], ["I don't know what it is. But I've been here since Tuesday, so it had better be GOOD."], ["Are you behind me? No? Then I didn't see you."], ["I had a tent. They said no tents. I'm wearing the tent."], ["My sister's coming at ten with a thermos. She's not my sister. I met her in the last line."], ["You can't stand there. That's Vince's. He's gone to look at his car."]],
}
