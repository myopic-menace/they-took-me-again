class_name Ways
## Every kind of Norb has his own ways. What he checked on Form 1-A, what he put down as his job, and whatever he's got good at
## by doing it, each turn up twice over: as a way to rule out a name when it's time to say one, and as something only he would have noticed on the way.

## What each is called when it's offered, and how it goes. "@" is whoever he's talking to. A line with nobody saying it is a
## sound, and "*" is how he's standing. The last word before the answer always goes to the other one.
const HOW := {
	"soft": ["Creep up and just be there", [
		[["*", "hold"], ["Norb", "..."], ["@", "So I told them, nobody's ever going to... AAH!"], ["Norb", "Go on. Nobody's ever going to what?"], ["@", "How long have you been standing there?"], ["Norb", "Since before the weather bit."], ["@", "...All right. What did you hear?"]],
		[["Norb", "I've been in the room for six minutes."], ["@", "I was ALONE for those six minutes."], ["Norb", "That's what everybody says."], ["@", "I sang."], ["Norb", "You did. Both verses. We'll trade."], ["@", "...Fine. You first."]],
		[["Norb", "Did you know your floor's got one squeak? Third board from the wall."], ["@", "I've been here for years. It's never squeaked."], ["Norb", "That's because I haven't STOOD on it."], [null, "squeak"], ["@", "You've been here before?"], ["Norb", "Tell me about the case, and I'll tell you which nights."]]]],
	"stride": ["Walk past, very fast, holding paper", [
		[["Norb", "Can't stop. They've already told me. I just need you to confirm it."], ["@", "Who's told you?"], ["Norb", "I'm four minutes behind already."], ["@", "Oh! Sorry! What do you need me to confirm?"]],
		[["Norb", "Walk with me."], ["@", "Where are we going?"], ["Norb", "There and back. People tell you things when they're moving."], ["@", "That isn't tr... I've known since March. Oh. Oh, that's very good."], ["Norb", "Keep up. Known WHAT?"], ["@", "You say it. I'm out of breath."]],
		[["Norb", "Is this the right room for the meeting?"], ["@", "What meeting?"], ["Norb", "The one about what you did."], ["@", "Nobody told me there was a meeting. What are they saying?"]]]],
	"camel": ["Outlast them. One can. No rush", [
		[["Norb", "I've got one can, and I've got all day."], [null, "fizz"], ["@", "What are you doing?"], ["Norb", "I'm having a sip."], ["@", "And then what?"], ["Norb", "At about five o'clock, I'll have another one."], ["@", "I can't watch this. Just say it."]],
		[["Norb", "This can was opened on Sunday."], ["@", "It's... is it flat?"], ["Norb", "It's patient. So am I."], ["@", "Please drink it. Please drink the rest of it."], ["Norb", "When I've got an answer."], ["@", "All right! ALL RIGHT! What's the question?"]],
		[["Norb", "The average man needs eight glasses a day."], ["@", "And you?"], ["Norb", "I had something in the spring."], ["@", "...I don't want to be here when you stand up. What do you think it is?"]]]],
	"thick": ["Let them say whatever they like", [
		[["Norb", "Before I begin, would you like to insult me? Most people like to get it done early."], ["@", "I wasn't going to insult you."], ["Norb", "The hat's popular. The sandals are a classic."], ["@", "...You look like a wizard who missed the bus."], ["Norb", "That's good. I'm keeping that. Feel better?"], ["@", "Much. I feel terrible. What did you want to know?"]],
		[["@", "Norbert, everybody thinks you've lost your mind."], ["Norb", "I've read worse. I've had it as a cake."], ["@", "Somebody sent you a cake?"], ["Norb", "\"SHUT UP NORB.\" Lemon. It was a really nice cake."], ["@", "...I can't be mean to a man who liked the cake. Go ahead."]],
		[["Norb", "On a scale of one to ten, how annoying am I being?"], ["@", "Seven."], ["Norb", "I've got three more. I haven't even started humming."], ["@", "No. No humming. Say what you came to say."]]]],
	"lecturer": ["Begin at the beginning. In 1947", [
		[["*", "lecture"], ["Norb", "To understand what you've done, we have to go back to 1947."], ["@", "Do we?"], ["Norb", "A rancher named Mac goes out to look at his sheep."], ["@", "It was me. Whatever it was."], ["Norb", "I haven't gotten to the BALLOON yet."], ["@", "I'm begging you. What did I do?"]],
		[["*", "lecture"], ["Norb", "I've prepared some remarks. There's a part one, a part two, and a part one and a half."], ["@", "What's in part one and a half?"], ["Norb", "Corrections to part one."], [null, "sleep"], ["@", "Mm? Yes. Agreed. All of it."], ["Norb", "I hadn't started."], ["@", "Then skip to the end."]],
		[["*", "lecture"], ["Norb", "Well, actually, there's a difference between lying and not saying."], ["@", "I didn't say anything."], ["Norb", "EXACTLY. There are eleven kinds of not saying. The first is hats."], ["@", "If I guess what you're about to accuse me of, can we stop?"], ["Norb", "You can't guess. It has to be MY guess."], ["@", "Then guess! Guess NOW!"]]]],
	"magpie": ["Lay out what was in the drawer", [
		[["Norb", "One button. One key. One half of a photograph. Do you know where I found these?"], ["@", "In my drawer?"], ["Norb", "They were just lying there. In your drawer. With the drawer shut."], ["@", "That's my button."], ["Norb", "And you can have it back. When we've talked."], ["@", "...I really like that button. Go on."]],
		[["Norb", "I know everything about you. You've got three can openers and no cans."], ["@", "You went through my kitchen?"], ["Norb", "I went through it neatly."], ["@", "The third one's for best."], ["Norb", "I know. It was in tissue paper. I put it back in the tissue paper."], ["@", "...You did it nicer than I had it. What's your theory?"]],
		[["Norb", "Is this yours?"], ["@", "I've been looking for that since Christmas."], ["Norb", "It was behind the radiator. Things are always behind something. So are answers."], ["@", "You found it. I'd have told you anything."], ["Norb", "You can still tell me something."], ["@", "You're nearly there anyway. Say it."]]]],
	"beige": ["Stand there until they forget he's there", [
		[["Norb", "..."], ["@", "..."], ["@", "Hm hm hmm. Well, nobody's worked it out yet. That's nice."], ["Norb", "Worked WHAT out?"], ["@", "Were you here the whole time?"], ["Norb", "We said hello. You shook my hand."], ["@", "I thought you were a coat stand. ...What have you got?"]],
		[["Norb", "Do you know who I am?"], ["@", "Of course. You're... it's on the tip of my tongue. You're the... are you here about the boiler?"], ["Norb", "Yes."], ["@", "Oh, good. Because I've got a secret, and I can't tell anyone from town."], ["Norb", "I can see how that'd be hard. What do you think a boiler man would say it was?"], ["@", "I don't know. What would he?"]],
		[["Norb", "In my yearbook there's a question mark where my face goes."], ["@", "I'm sorry."], ["Norb", "Don't be. That question mark's been in EVERY room in this town. Do you know what a question mark hears?"], ["@", "...How much?"], ["Norb", "ALL of it."], ["@", "Then you'd better say it out loud."]]]],
	"stomach": ["Eat the evidence. Look them in the eye", [
		[["Norb", "This was at the scene. It's been there about a week."], ["@", "Don't touch it, then."], [null, "munch"], ["@", "NORBERT."], ["Norb", "Salty. A bit of carpet. Somebody was in a hurry."], ["@", "You got that from EATING it?"], ["Norb", "I can go again."], ["@", "No! No. Tell me what you think, and put the rest down."]],
		[["Norb", "What's the oldest thing in your refrigerator?"], ["@", "There's an egg I'm frightened of."], ["Norb", "Bring it here."], ["@", "You're not going to..."], [null, "munch"], ["Norb", "It's an egg with opinions. Now. Where were we?"], ["@", "Wherever you want to be."]],
		[["Norb", "Is that your lunch?"], ["@", "It was. It fell in the sink. On Tuesday."], [null, "munch"], ["Norb", "I'm a man with nothing to lose. It makes me very hard to lie to."], ["@", "I believe you. What do you want to hear?"]]]],
	"breather": ["Breathe. Just breathe. Near them", [
		[["Norb", "Hhhhh."], ["@", "Can I help you?"], ["Norb", "Hhhhhhh."], ["@", "Norbert, you're fogging up my glasses."], ["Norb", "You're not WEARING glasses."], ["@", "I'm fogging up, Norbert. ME. What is it? What do you want?"]],
		[["Norb", "Hhhh. Hhhh. Hhhh."], ["@", "Is there a dog in here?"], ["Norb", "It's me. It's how I sound. When I'm thinking."], ["@", "Could you think with your mouth shut?"], ["Norb", "Then it whistles."], [null, "squeak"], ["@", "Go back to the other one. What are you thinking about?"]],
		[["Norb", "Sorry. I ran here."], ["@", "When?"], ["Norb", "This morning. Hhhhh. It takes a while."], ["@", "Should I call somebody?"], ["Norb", "You should confess. Hhhh. To something. I'll sort it out later."], ["@", "Sit down first. Then tell me what I did."]]]],
	"flat": ["Pace. Pap. Pap. Pap", [
		[["Norb", "Let's go over it again."], [null, "step"], [null, "step"], ["@", "Could you stand still?"], ["Norb", "I think with my feet."], [null, "step"], [null, "step"], ["@", "It's like being questioned by a duck."], ["Norb", "And does the DUCK know something?"], ["@", "The duck had better say what it knows."]],
		[["@", "I heard you coming from the end of the street."], ["Norb", "That's to give you time to get your story straight."], ["@", "It worked. I've been standing here for five minutes, and I've got nothing."], ["Norb", "Pap, pap, pap."], ["@", "You just SAID that. With your mouth."], ["Norb", "I wanted to finish on a high. Ready?"], ["@", "Please."]],
		[["Norb", "There were footprints at the scene. Very flat ones. No arch at all."], ["@", "...Aren't those yours?"], ["Norb", "I followed them for an hour. The man's a master."], ["@", "Norbert, did you follow yourself here?"], ["Norb", "And look where it LED me."], ["@", "...I can't argue with that. What's he think it is?"]]]],
	"thirsty": ["Ask for a glass of water. And another", [
		[["Norb", "Could I trouble you for a drink?"], [null, "fizz"], ["Norb", "And another?"], [null, "fizz"], ["Norb", "And whatever that is. In the vase."], ["@", "That's got a FLOWER in it."], ["Norb", "It won't mind."], ["@", "If I tell you what you want to know, will you leave me the vase?"]],
		[["Norb", "I'm a bit dry. I'll have to stop every few words. That's. Just. How it."], ["@", "How it IS?"], ["Norb", "Is there. Any. Soda."], ["@", "There's a machine outside."], ["Norb", "I've. Finished. It."], ["@", "...Then let's be quick. For everyone."]],
		[["Norb", "You've been sweating. I notice these things."], ["@", "It's warm in here."], ["Norb", "That's perfectly good water, and you're just letting it out."], ["@", "I don't like how you're looking at my forehead."], ["Norb", "Then look at the CASE with me."], ["@", "Gladly. What's your answer?"]]]],
	"shy": ["Say nothing at all. Panic quietly", [
		[["Norb", "..."], ["@", "Yes?"], ["Norb", "..."], ["@", "Is it about the thing? It's about the thing. I KNEW you'd find out about the thing."], ["Norb", "...I was working up to \"hello\"."], ["@", "Oh. Well, it's too late now. What do you know?"]],
		[["Norb", "I wrote it down. Can I just hand you the card?"], ["@", "\"HELLO. I AM NORBERT. PLEASE CONFESS. IT'S BEEN A LONG DAY.\""], ["Norb", "There's a box to check."], ["@", "There's only one box."], ["Norb", "I didn't want to start a conversation."], ["@", "...That's the kindest anybody's ever accused me. Go on, then."]],
		[["Norb", "Is it all right if I face the wall?"], ["@", "If it helps."], ["Norb", "It helps. Hello, wall. I think I know what's going on."], ["@", "What does the wall think?"], ["Norb", "The wall doesn't judge."], ["@", "Then tell the wall. I'll listen in."]]]],
	"fussy": ["Refuse everything he's offered", [
		[["@", "Can I get you anything? Coffee? A cookie?"], ["Norb", "Has the cookie got BITS in it?"], ["@", "They're chocolate chips."], ["Norb", "So, bits."], ["@", "I could take them out."], ["Norb", "I'd know where they'd been."], ["@", "I just want you to be happy. What would make you happy?"], ["Norb", "The truth. Plain. Not touching anything."], ["@", "Say it how you'd like it, then."]],
		[["Norb", "I had a sandwich on the way here. Somebody'd cut it in squares."], ["@", "What's wrong with squares?"], ["Norb", "If you've got to ask, I can't help you. I can only ARREST you."], ["@", "You can't arrest me."], ["Norb", "Then we're both disappointed. That's a good place to start."], ["@", "I'm so tired. Tell me your theory."]],
		[["Norb", "I don't like that story."], ["@", "I haven't told you a story."], ["Norb", "Is there another one? Without the sauce?"], ["@", "It's the truth! It doesn't COME without the sauce!"], ["Norb", "So there is sauce."], ["@", "...You're wasted in that basement. Finish it."]]]],
	"pale": ["Stand in the light. Be reflective", [
		[["Norb", "Do you mind if I open the curtains?"], [null, "clunk"], ["@", "Oh! What IS that? Is that you?"], ["Norb", "I don't tan. I REFLECT."], ["@", "I can see my own hands through my eyelids."], ["Norb", "Then you can see what you've done with them."], ["@", "Shut the curtains, and I'll agree to anything sensible."]],
		[["Norb", "I can only stay a minute. I'm starting to crisp."], ["@", "It's seventy degrees. It's cloudy."], ["Norb", "It gets through. Do you want a man's ear on your conscience?"], ["@", "Come into the shade."], ["Norb", "When you've come into the light."], ["@", "That's quite good. What have you got?"]],
		[["@", "Are you feeling all right? You're see-through."], ["Norb", "Then you know I'm not hiding anything. Can YOU say that?"], ["@", "I can see your lunch."], ["Norb", "Can you see my hunch?"], ["@", "...No. You'll have to tell me that one."]]]],
	"mutter": ["Say it all out loud, by accident", [
		[["Norb", "Don't let on that you know. Don't let on. Just ask about the weather."], ["@", "Norbert, I can hear you."], ["Norb", "They can't hear me. Good. Act natural. What do I do with my hands?"], ["@", "You could put them in your pockets."], ["Norb", "Good thinking, Norbert."], ["@", "What is it that you know, Norbert?"]],
		[["Norb", "Mumble mumble, thirty one inches, mumble, the BUTTER, mumble."], ["@", "Did you say butter?"], ["Norb", "I didn't say anything."], ["@", "What about the butter?"], ["Norb", "What do YOU know about the butter?"], ["@", "Nothing! There's no butter in this! ...Is there? What's it all about?"]],
		[["Norb", "And that's when I say \"AHA\", and they go white, and then it's lunch."], ["@", "Is that what happens next?"], ["Norb", "Is what?"], ["@", "The \"aha\"."], ["Norb", "...Have you been reading my notes?"], ["@", "You've been reading me your notes. Do the \"aha\". I'm ready."]]]],
	"hathair": ["Threaten to take the hat off", [
		[["Norb", "You leave me no choice."], ["@", "What are you doing with your hands?"], ["Norb", "I'm holding the brim."], ["@", "Don't."], ["Norb", "I've had it on since Thursday."], ["@", "There's no need for that. We're all friends here. What do you want?"]],
		[["Norb", "I'm lifting it. That's one inch."], [null, "squeak"], ["@", "What was that sound?"], ["Norb", "That's the hair. It's finding out about air."], ["@", "Is it meant to be that shape?"], ["Norb", "Nobody knows. That's two inches."], ["@", "I'll talk! Put it back! Tell me what to SAY!"]],
		[["@", "You don't scare me, Norbert. I've seen you without the hat."], ["Norb", "When?"], ["@", "1997. School picture day."], ["Norb", "And how did you sleep?"], ["@", "..."], ["@", "What was your question again?"]]]],
	# what he put down as his job
	"Independent Researcher": ["Ask them to review the research", [
		[["Norb", "I've got my findings here. Sixty one pages. I need somebody to check my sources."], ["@", "Your sources are all you."], ["Norb", "I'm very well read. By me."], ["@", "This footnote just says \"TRUST ME\"."], ["Norb", "And DO you?"], ["@", "...A bit. What's the conclusion?"]],
		[["Norb", "Before I publish, I like to give people the right of reply."], ["@", "Publish it where?"], ["Norb", "The lamppost."], ["@", "The one by the bus stop? Everybody reads that lamppost!"], ["Norb", "I've got the tape in my hand."], ["@", "What does it say? Read me the headline."]]]],
	"Between Things (11 years)": ["Mention he's got nowhere to be", [
		[["@", "Haven't you got somewhere to be?"], ["Norb", "No."], ["@", "Later, though."], ["Norb", "I checked. It's clear until I die."], ["@", "...I close at six."], ["Norb", "I open at nothing. I'm free all night."], ["@", "What'll it take, Norbert?"]],
		[["Norb", "I'm between things."], ["@", "Between what and what?"], ["Norb", "The first thing hasn't gotten back to me. I could stand here for another eleven years. I've got the SHOES for it."], ["@", "You're wearing sandals."], ["Norb", "They breathe."], ["@", "All right. Let's get you to the next thing. What is it?"]]]],
	"Forum Moderator (unpaid)": ["Issue a formal warning", [
		[["Norb", "This is your first warning. After three, I lock the conversation."], ["@", "What did I do?"], ["Norb", "You went off topic. That's your SECOND warning."], ["@", "What happens when it's locked?"], ["Norb", "Nobody can talk to you. It's just quiet. FOREVER."], ["@", "...That's awful. What's the topic?"]],
		[["Norb", "I'm merging you with a similar suspect."], ["@", "You're WHAT?"], ["Norb", "It keeps things tidy. You'll be in \"General\"."], ["@", "I don't want to be in \"General\"!"], ["Norb", "Nobody does. Shall we mark this one as solved?"], ["@", "Yes. Please. Solved how?"]]]],
	"Night Watchman (his own house)": ["Read from the night log", [
		[["Norb", "2:10 AM. Fridge hums. 2:11 AM. Fridge stops. 2:12 AM. I miss it."], ["@", "What's that got to do with me?"], ["Norb", "2:13 AM. YOU walk past. In one slipper."], ["@", "You're up at 2:13?"], ["Norb", "SOMEBODY has to be. Why one slipper?"], ["@", "I'd rather talk about the case. What's your answer?"]],
		[["Norb", "I've guarded one house for eleven years. Do you know how many break-ins we've had?"], ["@", "None?"], ["Norb", "One. It was me. I'd forgotten my key. I caught me in four minutes."], ["@", "What did you do?"], ["Norb", "I let me off with a warning. I'm firm, but I'm fair."], ["@", "...I'd like the fair one, please. What do you think happened?"]]]],
	"Gifted Child (retired)": ["Show them the certificate", [
		[["Norb", "Are you familiar with this?"], ["@", "\"MOST PROMISING. GRADE TWO.\" Norbert, this is laminated."], ["Norb", "They said I could be anything."], ["@", "And?"], ["Norb", "I'm still deciding. In the meantime, I solve these."], ["@", "...Mine said \"NEAT HANDWRITING\". Go on. Be promising."]],
		[["Norb", "I read at a ninth grade level."], ["@", "You're thirty four."], ["Norb", "I read at it first."], ["@", "Did you get a sticker?"], ["Norb", "It was a star. I've still got the star. Would you like to see what it was for?"], ["@", "Was it for finishing your sentences? Finish this one."]]]],
	# what he's got good at by doing it: from level three
	"explain": ["Use the short version", [
		[["Norb", "I used to need two hours for this. I've got it down to one word."], ["@", "What's the word?"], ["Norb", "\"Actually.\""], [null, "sleep"], ["@", "Mm. It was... mm. You're right. Whatever it is."], ["Norb", "I haven't SAID what it is."], ["@", "Then say it softly."]],
		[["Norb", "I'll need a pointer, a glass of water, and somebody to do the slides."], ["@", "There aren't any slides."], ["Norb", "I DESCRIBE them. Slide one: you. Looking guilty. In a nice light."], ["@", "What's on the last slide?"]]]],
	"talk": ["Ask how they've been", [
		[["Norb", "So. How have you been?"], ["@", "...What?"], ["Norb", "I read that you're supposed to ask."], ["@", "Nobody's asked me that since the spring. It's been a lot, Norbert. It's been a lot."], ["Norb", "There, there. That's the other bit I read."], ["@", "You've been so nice about it. What did you come here to ask?"]],
		[["Norb", "Cold for the time of year."], ["@", "It is, isn't it?"], ["Norb", "I practiced that in the mirror. I've got one about parking, too."], ["@", "You've come such a long way."], ["Norb", "I've come about a crime."], ["@", "I know. But you asked about the weather first. Go on, hon. I mean, Norbert."]]]],
	"sit": ["Sit down. Get comfortable", [
		[["Norb", "Do you mind if I sit?"], ["@", "There isn't a chair."], ["Norb", "There's always a chair, if you know how to look."], [null, "creak"], ["@", "What are you sitting on?"], ["Norb", "Experience."], ["@", "It's hurting my back just to see it. What do you need?"]],
		[["Norb", "I once sat through a fire drill."], ["@", "Weren't you supposed to leave?"], ["Norb", "They came and stood around me. By the end, they were taking attendance off my chair."], ["@", "I'm not going to win this, am I?"], ["Norb", "People don't."]  , ["@", "Then let's hear it."]]]],
	"rummage": ["Know what's in their pockets", [
		[["Norb", "Left pocket: keys, a mint, a receipt. Right pocket: shame."], ["@", "How did you know about the mint?"], ["Norb", "It rattles."], ["@", "And the shame?"], ["Norb", "That's just a guess. There's usually some."], ["@", "...There's some. What did I do?"]],
		[["Norb", "Nice coat. Two pockets outside, one inside, and a hole in the lining."], ["@", "What hole?"], ["Norb", "There's a dime down there, and a ticket stub, and a letter you never sent."], ["@", "I wondered where that letter went. You know everything, don't you?"], ["Norb", "I know linings. I need you to help me with the rest."], ["@", "Tell me how far you've got."]]]],
	"sneak": ["Already be behind them", [
		[["@", "Norbert? Where did he go?"], ["Norb", "Behind you."], ["@", "I turned around."], ["Norb", "I'm behind you again."], ["@", "How long can you keep this up?"], ["Norb", "My knees say four minutes. But you didn't KNOW that."], ["@", "Come around the front and ask me properly."]],
		[["Norb", "Don't look now. There's somebody standing very close to you."], ["@", "It's you, isn't it?"], ["Norb", "It MIGHT be."], ["@", "I can feel the brim."], ["Norb", "Then you can feel that I'm serious."], ["@", "Mostly I can feel the brim. What do you think it is?"]]]],
	"detect": ["Narrow both eyes", [
		[["Norb", "..."], ["@", "Are you all right? Is it the light?"], ["Norb", "I'm NARROWING them."], ["@", "It's very effective. I feel looked at."], ["Norb", "I can go narrower. But then I can't see."], ["@", "No, stay there. That's perfect. What do you see?"]],
		[["Norb", "Your left shoe's tied differently from your right shoe."], ["@", "I tied one, and then the phone rang."], ["Norb", "WHO was on the phone?"], ["@", "Nobody. They hung up. ...Was that you?"], ["Norb", "I needed to see what you'd do with the shoe."], ["@", "You planned this. All of it. Then you must know the answer."]]]],
}
const SKILL := 3 # how good he has to be at a thing before it's a way of doing things
## Something only this sort of man would've noticed. [what he says, what comes of it: fizz, nerve, a point from Mom, or a bit better at something]
const SAW := {
	"soft": [["I came in so quietly that the room carried on without me.", "detect"], ["I just walked past a sleeping dog. He's still asleep. I'm a professional.", "sneak"], ["Two people were whispering, and I was standing between them.", "talk"], ["I left without anyone seeing. I had to go back for my hat.", "sneak"]],
	"stride": [["Somebody held a door for me. I looked like I KNEW what the door was for.", "nerve"], ["A man gave me his clipboard. He said \"thank God\". I've got a clipboard.", "point"], ["I got here before I'd decided to. That's efficient.", "cardio"], ["I overtook a bus. It was parked. It still counts.", "cardio"]],
	"camel": [["Still on this morning's can. It's like a friend now.", "fizz"], ["I found a full one in my coat. From the last case. Or the one before.", "fizz"], ["I haven't blinked OR had a drink since breakfast. I've just remembered both.", "detect"]],
	"thick": [["Somebody shouted something at me. It had a nice RHYTHM to it.", "nerve"], ["\"Get a life.\" I've written that down. It's good to have a list.", "nerve"], ["They laughed. I bowed. They stopped. One of them bowed back.", "talk"]],
	"lecturer": [["I explained the clue to the clue. I think it helped.", "explain"], ["There's a bird that keeps up with my lectures. He's on chapter three.", "explain"], ["I've got two listeners. One of them's a parking meter. It ran out before I did.", "explain"]],
	"magpie": [["There was a nickel under the clue. There's always something under the clue.", "rummage"], ["Shiny. Mine. No, focus. ...Shiny.", "rummage"], ["I've picked up a thing. I don't know what it does. It's round, and I love it.", "rummage"], ["Somebody dropped a coupon. It's for something I already have. I'm rich.", "point"]],
	"beige": [["A man leaned his umbrella on me.", "sneak"], ["They locked up with me still in there. I let myself out. I left a note. They'll think it's from the building.", "sneak"], ["Someone asked me to take a photo of the crowd. I was IN the crowd.", "nerve"]],
	"stomach": [["There was a sandwich here. I've dealt with it.", "fizz"], ["Lunch! It's been in the sun. So it's a HOT lunch.", "fizz"], ["It had a bite out of it. Now it's even.", "snack"]],
	"breather": [["I breathed on the glass, and there was a fingerprint.", "detect"], ["They heard me coming, and hid the good stuff. Now I know there's GOOD stuff.", "detect"], ["The echo in here's lovely. Hhhh. Hhhh. It's like having company.", "nerve"]],
	"flat": [["My feet left a perfect print. Now I know what a print LOOKS like.", "detect"], ["Pap. Pap. That board sounded different. Pap. No. It was my foot.", "detect"], ["I can feel a coin through this sandal. It's heads.", "rummage"]],
	"thirsty": [["There's a tap back there. I've finished it.", "fizz"], ["Somebody'd left half a soda. I know. I know. It was still cold.", "fizz"], ["There was a glass of water. It was standing on an envelope. It said \"CLUE\" on it. I had the water first.", "detect"]],
	"shy": [["I waited till everyone had gone. Then I had a really nice time.", "nerve"], ["Somebody waved. I waved back. They were waving at a dog. I'm fine.", "talk"], ["I went the long way around, so I wouldn't have to say \"excuse me\". There was something around there.", "detect"]],
	"fussy": [["Two things were touching. I moved them apart. There was a CLUE in the gap.", "detect"], ["They offered me a free sample. I asked for a list of what's in it. They gave me a dollar to go away.", "point"], ["The crumbs here are from the wrong brand. I'd know those anywhere. I've written LETTERS about those.", "snack"]],
	"pale": [["I'm so pale that I lit up the back of the shelf. There was a whole other shelf.", "rummage"], ["Somebody used me to read a map.", "nerve"], ["I found a really good bit of shade. I've marked it on my map. With a heart.", "nerve"]],
	"mutter": [["I said \"where would I hide it?\" and somebody TOLD me.", "talk"], ["I've been talking to myself. I made some good points. I've changed my mind twice.", "explain"], ["A lady said \"bless you\". I was only going over my notes.", "nerve"]],
	"hathair": [["Something fell out of my hat. It's a pencil. I've been looking for that pencil since March.", "rummage"], ["The wind got under it. Three people saw. I know where all three of them live.", "nerve"], ["My hat's got a dent in it. In the shape of a door. I've grown, or the door's shrunk.", "detect"]],
}
const WORTH := {"fizz": "Fizz, topped up.", "nerve": "He feels a bit better about people.", "point": "+1 Good Boy Point. She'd have wanted him to have it."}


## Everything he could go about it with: how he is, what he does, and what he's got good at.
static func mine() -> Array:
	var l: Array = G.traits.filter(func(k: String) -> bool: return HOW.has(k))
	if HOW.has(G.looks.get("job", "")): l.append(G.looks.job)
	for k: String in ["explain", "talk", "sit", "rummage", "sneak", "detect"]:
		if Traits.level(k) >= SKILL: l.append(k)
	return l


static func used(k: String) -> int:
	return int(G.looked.get("wayused_" + k, 0))


## Which one he'd use for this case, or nothing. Never a scene he's seen, and somebody has to be there to crack.
static func pick(c: Dictionary) -> String:
	if Cases.closed() == 0: return "" # the first time, he finds out what naming somebody's like
	if G.hero != "Norb" or not str(c.get("at", "")).begins_with("@"): return ""
	var l := mine().filter(func(k: String) -> bool: return used(k) < HOW[k][1].size())
	if l.is_empty(): return ""
	var least: int = l.map(used).min()
	l = l.filter(func(k: String) -> bool: return used(k) == least)
	return l[absi(str(c.id).hash()) % l.size()]


static func name_of(k: String) -> String:
	var q := Traits.find(k)
	if not q.is_empty(): return q[1]
	for s: Array in Traits.SKILLS:
		if s[0] == k: return s[1]
	return k.get_slice(" (", 0)


const RULE_OUT := "Rule one out: " # it isn't an answer, so it says what it is, and stands apart from them


## The choices when it's time to name names: the usual ones, and his own.
static func options(c: Dictionary) -> Array:
	var k := pick(c)
	return c.q if k == "" else c.q + ["%s%s" % [RULE_OUT, HOW[k][0]]]


## His way. They crack, and that's one name fewer. Which one it was, he still has to work out for himself.
static func solve(s: Story, c: Dictionary, out := -1) -> void:
	var k := pick(c)
	var g := s.g
	var by := str(c.at).substr(1)
	var scene: Array = HOW[k][1][used(k)]
	G.looked["wayused_" + k] = used(k) + 1
	G.looked["way_" + str(c.id)] = k
	for l: Array in scene:
		if l[0] == null:
			Sound.play(l[1])
			await g.wait(0.6)
		elif l[0] == "*": g.norb.pose = l[1]
		else: await s.say(by if l[0] == "@" else l[0], l[1])
	g.norb.pose = "stand"
	if out < 0: out = 1 if int(c.right) == 0 else 0
	await s.say("Norb", Fresh.of(["%s? No. That's one off the list.", "I can cross out %s. In pen.", "Not %s. It was all in the eyebrows.", "%s is clear. I'd still like to know about the shoes.", "It isn't %s. I'd have bet a sandwich.", "That lets %s off. I'll have to stop squinting at them."]) % ("\"%s\"" % str(c.q[out]).replace("\"", "")))
	if not G.did("ways_tip"):
		G.flags["ways_tip"] = true
		g.ui.toast("That was HIS way", "His form, his job and his skills can all rule a name out.", Color("9ad0ff"))


## How a closed case was closed, for its page. Nothing, if he just worked it out.
static func note(id: String) -> String:
	var k: String = str(G.looked.get("way_" + id, ""))
	return "" if not HOW.has(k) else "HOW: %s. \"%s.\"" % [name_of(k), HOW[k][0]]


## After a clue: now and then, something only he'd have noticed.
static func aside(s: Story, id: String, n: int) -> void:
	if G.hero != "Norb" or (randi() if id in ["tip", "daily"] else absi(("%s%d" % [id, n]).hash())) % 3 != 0: return
	var l: Array = G.traits.filter(func(k: String) -> bool: return SAW.has(k) and int(G.looked.get("saw_" + k, 0)) < SAW[k].size())
	if l.is_empty(): return
	l.sort_custom(func(a: String, b: String) -> bool: return int(G.looked.get("saw_" + a, 0)) < int(G.looked.get("saw_" + b, 0)))
	var k: String = l[0]
	var i := int(G.looked.get("saw_" + k, 0))
	G.looked["saw_" + k] = i + 1
	var q: Array = SAW[k][i]
	s.g.bark(q[0])
	var got: String = WORTH.get(q[1], "")
	match q[1]:
		"fizz": G.fizz = minf(1.0, G.fizz + 0.5)
		"nerve": G.nerve = minf(1.0, G.nerve + 0.35)
		"point": G.points += 1
		_:
			for t: Array in Traits.SKILLS:
				if t[0] == q[1]: got = "Good practice at %s." % str(t[1]).to_lower()
			Traits.learn(q[1], 6.0)
	Sound.play("item", -8.0)
	s.g.ui.toast(name_of(k), got, Color("9ad0ff"))
