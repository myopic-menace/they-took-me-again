class_name HsDoors
extends RefCounted
## Who's behind the doors he can't go through. Nobody opens up. That doesn't mean they've got nothing to say.
## Each house on a street (hs_lots.gd) gets one of these, a different one every time, and keeps it. A street's own HEARD goes first.
##
## in: what can be heard in there before he knocks, a name from sounds/. knocks: what happens, one after the other, and then the
## last two take turns. In them, "N: " is Norb, "~" is a sound, and anything else is whoever's inside.

const DOORS := {
	"list": {"in": "", "knocks": [["Is it Thursday?", "N: It's... no.", "Then I'm not in."], ["Is it Thursday NOW?", "N: It's been four minutes.", "So we're closer."], ["I'm in on Thursdays. I've got a sign.", "N: There isn't a sign.", "It's on THIS side."]]},
	"twins": {"in": "", "knocks": [["Who is it?", "Who IS it?", "N: How many of you are there?", "One.", "One."], ["It's him again.", "It's HIM again.", "N: You're twins.", "No.", "No."], ["Tell him we're not twins.", "We're not. There's a THIRD one, and he's out."]]},
	"vac": {"in": "vacuum", "knocks": [["~vacuum", "WHAT?", "N: I didn't SAY anything yet!", "I CAN'T HEAR YOU! I'M VACUUMING!"], ["~vacuum", "IT'S SUPPOSED TO BE CLEAN IN HERE!", "N: IS it?", "I DON'T KNOW! I CAN'T STOP TO LOOK!"], ["~vacuum", "...", "N: You've stopped.", "It's full. I don't know who I AM now."]]},
	"parrot": {"in": "squeak", "knocks": [["Come in!", "N: It won't open.", "Come in!", "N: ...Is that a PARROT?", "Who's a pretty boy?"], ["Come in! Come in!", "N: I'm not falling for that TWICE.", "Coward!"], ["He's not home. He's not home.", "N: Who told you to SAY that?", "He did. He's behind the couch."]]},
	"magician": {"in": "whoosh", "knocks": [["One moment! I'm in two halves.", "N: Is that BAD?", "It's fine. The other half's getting the door."], ["Think of a card.", "N: Okay.", "Was it the four of clubs?", "N: ...NO.", "Then we're both disappointed."], ["I'd let you in, but I've vanished the handle.", "N: Can't you bring it BACK?", "That's the second half of the trick. I dropped out."]]},
	"tax": {"in": "stamp", "knocks": [["If you're from the county, I've moved.", "N: I'm not from the county.", "Then I've moved BACK."], ["I declared the shed!", "N: I didn't ask about the shed.", "...What did you hear about the shed?"], ["There's no second shed.", "N: ...", "There's no THIRD shed."]]},
	"soup": {"in": "bubble", "knocks": [["Is it about the smell?", "N: What smell?", "Oh, good. Give it an hour."], ["It's jam.", "N: What KIND of jam?", "We've stopped asking it that."], ["Don't knock so hard! It's setting.", "N: Jam's SUPPOSED to set.", "Not on the ceiling."]]},
	"sale": {"in": "", "knocks": [["Not buying.", "N: I'm not selling.", "...Oh. Do you want to BUY something?"], ["I've got a waffle iron.", "N: Does it work?", "It works on WAFFLES."], ["Two waffle irons. Final offer.", "N: That's MORE than before.", "You're a tough customer."]]},
	"tuba": {"in": "bassnote", "knocks": [["~bassnote", "Sorry! Was it too loud?", "N: What IS that?", "It's a lullaby."], ["~bassnote", "Any requests?", "N: Something quieter.", "~bassnote", "That's as quiet as it goes. It's a big one."], ["The baby's asleep, so I'm practicing.", "N: You're playing the TUBA.", "He's a very good baby."]]},
	"door": {"in": "", "knocks": [["Knock knock.", "N: I'M knocking. YOU say who's there.", "Who's there?", "N: ...Norb.", "Norb who?", "N: I don't have the rest READY."], ["Knock knock.", "N: Who's there?", "Isn't that YOUR house?", "N: I've lost track."], ["You've been practicing.", "N: Knock knock.", "Come in.", "N: ...That's not how it GOES."]]},
	"wrong": {"in": "", "knocks": [["He doesn't live here!", "N: Who doesn't?", "Nobody. Nobody doesn't live here."], ["You want next door.", "N: Next door said to try HERE.", "They would. They WOULD."], ["Did they say anything about the hedge?", "N: What hedge?", "Exactly. EXACTLY."]]},
	"book": {"in": "paper", "knocks": [["Shhh. Two pages left."], ["One page left.", "N: That was ages ago.", "It's a very good page."], ["It was the gardener.", "N: You've just told me the ENDING.", "I had to tell SOMEBODY."]]},
	"cats": {"in": "meow", "knocks": [["~meow", "Don't open it! They're all by the door.", "N: How many?", "I had a number once. Some of them moved."], ["~meow", "N: Is that ALL of them?", "That's Eugene. He does impressions."], ["~meow", "Do you want one?", "N: I've GOT one.", "Do you want him to have a friend?", "N: He's got ME. He's coping."]]},
	"nap": {"in": "purr", "knocks": [["Mmf. Five more minutes.", "N: It's not MORNING.", "Then I'm early."], ["~purr", "N: You're snoring.", "I'm resting my nose."], ["I was having a dream. You were in it.", "N: What was I doing?", "Knocking."]]},
	"spy": {"in": "beep", "knocks": [["The pigeons fly low in winter.", "N: ...", "N: The cheese is under the TABLE.", "...Wrong. But I LIKED it."], ["What's the password?", "N: I haven't got one.", "That's it. That's actually it. I need to change that."], ["New password.", "N: \"I haven't got one either.\"", "...How are you DOING this?"]]},
	"chess": {"in": "tick", "knocks": [["Shhh. He's thinking.", "N: Who is?", "The other fellow. He's been thinking since March."], ["Did he move?", "N: I can't SEE him.", "Neither can I. It's by mail."], ["It's my turn!", "N: What are you going to do?", "...I'd forgotten I'd have to do something."]]},
	"kid": {"in": "", "knocks": [["Mom says I'm not supposed to say she's in the shower.", "N: ...", "She's in the shower."], ["Are you a stranger?", "N: I live over THERE.", "What's your favorite dinosaur?", "N: Stegosaurus.", "...You can stay on the step."], ["Mom says who are you talking to.", "N: What did you say?", "\"The step.\""]]},
	"grandma": {"in": "", "knocks": [["Is that you, Gerald?", "N: No, ma'am.", "Well, come in, Gerald, it's open.", "N: It ISN'T, though."], ["You've lost weight, Gerald.", "N: You can't SEE me.", "I can hear it."], ["Gerald, dear, I know you're not Gerald.", "N: Then why do you CALL me that?", "Somebody ought to be."]]},
	"boxer": {"in": "bell", "knocks": [["~bell", "Round nine!", "N: Who are you FIGHTING?", "The fitted sheet."], ["~bell", "N: Who's winning?", "It's got a corner over my HEAD."], ["It's folded!", "N: You FOLDED it?", "I've folded. The sheet's fine."]]},
	"yodel": {"in": "", "knocks": [["Yo-de-lay-hee...", "N: ...", "You're supposed to do the next bit.", "N: I didn't know there was a NEXT bit."], ["Yo-de-lay-hee...", "N: Hoo?", "...That's the best one I've had in years."], ["We could get a third.", "N: I'd have to KNOW a third."]]},
	"smart": {"in": "beepbeep", "knocks": [["Hello. I am the house.", "N: ...The HOUSE?", "No, I'm Ron. But you should have seen your face.", "N: You COULDN'T see my face.", "I'm imagining it. It's great."], ["This is the house again.", "N: Hello, Ron.", "Ron is not here. Ron is in the basement.", "N: ...What did you DO with Ron?"], ["It's Ron. What's the house been telling you?", "N: ...I'm going to go NOW."]]},
	"diet": {"in": "munch", "knocks": [["~munch", "I'm not eating anything!", "N: I didn't ask."], ["~rustle", "N: That's a chip bag.", "That's the WIND.", "N: It's sour cream and onion wind."], ["If my wife asks, you heard a salad.", "N: What does a salad SOUND like?", "Sad."]]},
	"fort": {"in": "rustle", "knocks": [["You can't come in! It's a FORT!", "N: What's it made of?", "The couch. And the other couch. And Dad."], ["State your business!", "N: Reconnaissance.", "...We'd better ask Dad what that is. Dad's a wall right now."], ["Password's \"pillow.\"", "N: Pillow.", "You weren't supposed to KNOW it!"]]},
	"plumb": {"in": "drip", "knocks": [["Are you the plumber?", "N: No.", "Could you be?"], ["It's up to the second stair.", "N: You should CALL somebody.", "The phone's on the first stair."], ["It's stopped!", "N: Did you fix it?", "No. I think it's thinking."]]},
	"poet": {"in": "", "knocks": [["What rhymes with \"orange\"?", "N: Nothing.", "\"Nothing.\" ...It's not perfect, but it's got FEELING."], ["What rhymes with \"door\"?", "N: Floor. More. Before.", "Slow DOWN. I've only got the one pencil."], ["I've finished it. \"O orange. Nothing. Door. More.\"", "N: ...", "N: That's the saddest thing I've ever HEARD."]]},
	"clean": {"in": "splash", "knocks": [["Take your shoes off!", "N: I'm OUTSIDE.", "I've just done the step."], ["Are you standing on the step?", "N: ...No.", "I can hear you standing on it."], ["You've got a good clean knock. I'll say that for you.", "N: I WASH.", "It shows."]]},
	"golf": {"in": "pop", "knocks": [["Fore!", "N: INDOORS?", "~smash", "...Indoors. Yes. I see it now."], ["That's a hole in one!", "N: Which hole?", "It's a new one. It's in the TV."], ["My wife wants to know what par is for a lamp.", "N: Two?", "I got it in ONE."]]},
	"candid": {"in": "", "knocks": [["You're the fellow with the saucers.", "N: ...Yes.", "Saw one once. Over the bank. Nineteen eighty... no. No, you'll only make a thing of it.", "N: I will NOT make a thing of it!"], ["It was a blimp.", "N: What KIND of blimp?", "See, that's a thing. You're making it."], ["It had windows.", "N: ...", "Blimps have windows. Go home."]]},
	"wed": {"in": "", "knocks": [["Is it the flowers?", "N: No.", "Is it the cake?", "N: It's Norb.", "...Bride or groom's side?"], ["Do you play the organ?", "N: No.", "Do you play ANYTHING?", "N: I'm all right at the radio."], ["It's off. No, it's on. It's off again.", "N: The wedding?", "The OVEN. The wedding's lovely."]]},
	"stat": {"in": "static", "knocks": [["~static", "Move left a little.", "N: Me?", "Perfect. Don't move. I've got channel four."], ["~static", "You moved.", "N: I've got a LIFE.", "It was the last five minutes!"], ["Could you hold up one arm?", "N: ...Like this?", "That's Spanish. Other arm."]]},
	"ghost": {"in": "creak", "knocks": [["We don't believe in ghosts in this house.", "N: Neither do I. They're a DISTRACTION.", "Good. Then you won't mind him."], ["He says hello.", "N: Who does?", "Nobody. We don't believe in him. It hurts his feelings."], ["He's asked if you're staying long.", "N: Why?", "He's shy. He waits till people go."]]},
	"moving": {"in": "thump", "knocks": [["Lift YOUR end!", "N: What is it?", "It's a piano. Or it was, before the stairs."], ["It's stuck.", "N: Have you tried turning it?", "We've turned it. We've turned the HOUSE."], ["We've decided it lives there.", "N: On the STAIRS?", "It's a landing piano now."]]},
	"news": {"in": "paper", "knocks": [["Have you seen the paper?", "N: What's in it?", "No, have you SEEN it? It didn't come."], ["Found it. It was on the roof.", "N: How'd you get it down?", "I didn't. I'm reading it through the skylight."], ["What's it say on page two?", "N: I haven't GOT one.", "Mine's got a pigeon on it. I'm waiting."]]},
	"exam": {"in": "", "knocks": [["What's the capital of Nebraska?", "N: Lincoln.", "Are you SURE?", "N: They named him after it."], ["What's nine times seven?", "N: Sixty three. What's this FOR?", "It's for my son.", "N: Why isn't HE doing it?", "He's got football."], ["We got a B.", "N: WE?", "They took points off for Lincoln. You need to stop explaining."]]},
	"diver": {"in": "bubble", "knocks": [["Glub.", "N: ...Pardon?", "I'm testing the helmet. How do I sound?", "N: WET."], ["The lake's got a bottom, you know.", "N: What's down there?", "More of the lake. And a very nice canoe."], ["I'm not allowed to say what I saw.", "N: Who said?", "Doctor. It gets my heart going. It was a really BIG canoe."]]},
	"tele": {"in": "ring", "knocks": [["~ring", "Hold on, I'm on the phone. Hello? ...It's for you.", "N: Who IS it?", "He says he's standing at my door."], ["~ring", "It's him again.", "N: It's NOT me. I'm here.", "That's what HE said."], ["I've taken it off the hook.", "N: And?", "He's still talking."]]},
	"art": {"in": "", "knocks": [["Hold STILL!", "N: I'm holding still.", "Not you. The pears."], ["Would you sit for me?", "N: Sit where?", "On the step. I'm doing doors this year. From the inside."], ["I've finished it. It's called \"Man, Knocking.\"", "N: Can I SEE it?", "It's the back of the door. It's very true to life."]]},
	"bee": {"in": "", "knocks": [["Don't move. Are you wearing yellow?", "N: No.", "Do you smell like pie?", "N: ...Define SMELL."], ["They like you. They've gone quiet.", "N: How MANY of them?", "It isn't a number, with bees. It's a MOOD."], ["I've told them about you.", "N: You TOLD them?", "You have to. It's the law. They were very interested in the hat."]]},
	"wake": {"in": "alarm", "knocks": [["Is it on fire?", "N: Is WHAT on fire?", "Any of it. I like to ask."], ["I've got nine smoke alarms.", "N: That's a lot.", "They keep each other company."], ["~beep", "N: One of them's beeping.", "I know. I don't know WHICH. I've been up since the weekend."]]},
	"rival": {"in": "", "knocks": [["We don't want any theories.", "N: I haven't GOT... I've got a few.", "We're a coincidence family."], ["It's all a coincidence.", "N: ALL of it?", "Everybody says that. What are the odds?"], ["Funny you should knock.", "N: Why?", "No reason. That's my whole point."]]},
	"gym": {"in": "clunk", "knocks": [["Ninety eight! Ninety nine!", "N: Push ups?", "Stairs. I keep forgetting why I went up."], ["One! Two! ...", "N: You've stopped at two.", "I'm building up to it."], ["Feel that? That's the burn.", "N: I can't feel anything. I'm OUTSIDE.", "It's the toast. I'll be right back."]]},
	"hat": {"in": "", "knocks": [["Is that a real fedora?", "N: How did you KNOW?", "There's a peephole. I'm not a wizard."], ["You've got it on at an angle.", "N: It's a DELIBERATE angle.", "It's brave."], ["My husband's gone and bought one.", "N: Has he got the head for it?", "He's got the head for a bucket. But he's so happy."]]},
	"secret": {"in": "", "knocks": [["Whatever it is, I didn't see it.", "N: See WHAT?", "That's the spirit."], ["I told you, I didn't see it, and it was green.", "N: ...", "I've said too much. It was a hose."], ["It WAS a hose.", "N: I believe you.", "Nobody's ever believed me before. ...I'm not sure it was a hose."]]},
	"train": {"in": "whir", "knocks": [["Stand clear of the platform!", "N: What platform?", "The kitchen table. The four fifteen's due."], ["~toot", "She's late.", "N: How late?", "There's a cat on the line."], ["All change!", "N: Where does it GO?", "Around. It's the only one that's never let anybody down."]]},
	"song": {"in": "hum", "knocks": [["La la la... what's the next line?", "N: I don't know the SONG.", "Neither do I. It's just the la part."], ["I've had it in my head since Sunday.", "N: How does it go?", "~hum", "N: ...", "N: NO. No no no. Now I've got it."], ["It's gone!", "N: Mine ISN'T.", "That's how I got rid of it. I'm sorry."]]},
	"spoon": {"in": "", "knocks": [["Are you here about the spoons?", "N: What spoons?", "...He's not here about the spoons. Put them BACK out."], ["You came back. So it IS about the spoons.", "N: I don't know anything about any SPOONS!", "That's just what a spoon man would say."], ["Take one. Take ONE, and we never spoke.", "N: The door's shut.", "It's under the mat.", "N: There isn't a MAT.", "...Somebody's had the mat."]]},
	"scare": {"in": "", "knocks": [["BOO!", "N: ...", "N: I live with a CAT. I've been jumped on by experts."], ["BOO!", "N: You did that already.", "It's all I've got. I do parties."], ["...", "N: Hello?", "...", "N: ...That's WORSE. That's much better."]]},
	"home": {"in": "", "knocks": [["Hi! We're not in.", "N: You ANSWERED.", "It's a recording.", "N: ...What do I do?", "Leave a message. After the beep.", "~beep"], ["You didn't leave a message.", "N: I got NERVOUS.", "Everybody does. We've got forty of them breathing."], ["You've reached the Tuttles. Again.", "N: It's Norb. I just wanted to say hello.", "...", "Well, hello, Norb. That's the nicest one we've had."]]},
}
## When they've gone to bed.
const ASLEEP := [["~purr", "N: That's snoring. That's PROFESSIONAL snoring."], ["...", "N: Nobody. They're all in bed. It's just me and the MOTHS."], ["We're ASLEEP!", "N: ...You don't SOUND asleep.", "We were! It was going so WELL!"], ["Go home, Norb.", "N: How do they always KNOW?"],
	["~creak", "N: Somebody's got up. Somebody's standing on the other side. We're both just STANDING here."], ["It's the middle of the night!", "N: That's when it HAPPENS.", "What happens?", "N: ...The night."], ["...", "N: There's a light on, a long way back. It just went OFF."]]

const VOICE := "Behind The Door"
const SOUNDS := {"bubble": "boot", "drip": "splash", "smash": "bonk", "toot": "hoot", "alarm": "beep"} # what they are, if there isn't one of that name


## Plays what's in there. Quiet, because there's a door in the way.
static func noise(k: String, db := -14.0) -> void:
	if k == "": return
	Sound.play(SOUNDS.get(k, k), db, 0.85)


static func knocks(at: String, who: String, up: bool) -> Array:
	var box := Extras.box("houses")
	if not up:
		var z := int(box.get("z_" + at, absi(hash(at)) % ASLEEP.size()))
		box["z_" + at] = z + 1
		return ASLEEP[z % ASLEEP.size()]
	var l: Array = DOORS[who].knocks
	var before := HsAgain.voice(at, who) # and every house after the first starts further on
	var first := not box.has("k_" + at)
	var n := int(box.get("k_" + at, before % l.size()))
	box["k_" + at] = n + 1
	var said: Array = l[n] if n < l.size() else l[l.size() - 2 + (n - l.size()) % 2]
	return ["N: " + Fresh.of(HsAgain.VOICES)] + said if first and before > 0 else said


static func hear(s: Story, lines: Array) -> void:
	for l: String in lines:
		if l.begins_with("~"):
			noise(l.substr(1), -7.0)
			await s.g.wait(0.6)
		elif l.begins_with("N: "): await s.g.say("Norb", l.substr(3))
		else: await s.g.say(VOICE, l)
