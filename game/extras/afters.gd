class_name Afters
extends RefCounted
## SPOILERS. What came of it. A few minutes after a case is closed, whoever it was about calls out as he goes by, and there's one
## more thing to say: how it's going, or the bit of it that never got answered. Each is told once, and nothing waits for one.

const WAIT := 150.0 # seconds since he closed it
const REST := 100.0 # and since the last one he was told

## The ones that end quietly. Never two of those running, if there's anybody with a silly one to tell first.
const QUIET := ["smallstep", "record", "solder", "lasttender", "todd", "knock", "snooze", "highscore", "postcard", "star", "book", "metro", "geese", "lost", "aisle9"]

## By case: who, what they call out, and what's said. "till": the step after which it wouldn't make sense any more.
## One that goes on from another isn't named for a case: "of" is the cases it needs shut, and "then" the one that has to be told first.
const CODA := {
	"pie": {"who": "Wanda", "call": "Norbert! I got a tip.", "talk": [["Wanda", "Dale left a dollar last night. Under the plate."], ["Norb", "Then he knows that you know."], ["Wanda", "Don't be silly, hon. There was a note with it."], ["Norb", "What did it say?"], ["Wanda", "\"From the thief.\""]]},
	"tenders": {"who": "Wanda", "till": "party", "call": "Sugar? You're good with numbers.", "talk": [["Wanda", "How tall's my freezer? On the inside?"], ["Norb", "Six foot one. I've stood in it. It was August."], ["Wanda", "Huh."], ["Norb", "Why?"], ["Wanda", "No reason, hon. ...Six foot one?"]]},
	"fedora": {"who": "Regular Steve", "till": "party", "call": "NORBERT. I HAVE PUT ON THE HAT.", "talk": [["Regular Steve", "I HAVE PUT ON THE HAT. NOW I CANNOT SEE THE SKY."], ["Norb", "It's the BRIM, Steve. That's what it's for."], ["Regular Steve", "THEN HOW DO YOU KNOW IF ANYBODY IS COMING."], ["Norb", "..."], ["Norb", "You tip it back. About an inch. There."], ["Regular Steve", "OH. IT IS STILL THERE."]]},
	"ls1": {"who": "Ms. Quill", "till": "party", "call": "Mr. Plunkett. The sign is back.", "talk": [["Ms. Quill", "He's cleaned it. It's a good deal louder."], ["Norb", "So you don't have to say it yourself anymore."], ["Ms. Quill", "The boy came in again today. He laughed. I pointed at the sign."], ["Norb", "Did it work?"], ["Ms. Quill", "I went over anyway. I wanted to know if he had another one."]]},
	"ls2": {"who": "Regular Steve", "till": "party", "call": "NORBERT. THE OFFICER LET ME KEEP THE THIN ONE.", "talk": [["Norb", "What do you use it for?"], ["Regular Steve", "BILLS."]]},
	"ls3": {"who": "Mom", "call": "Hon? That officer's been at the door again.", "talk": [["Norb", "What's he taken?"], ["Mom", "Nothing, sweetie. He's doing the back of the house. He wanted to know if I'd look out of the window."], ["Norb", "What did you say?"], ["Mom", "I said I always do."]]},
	"onestar": {"who": "Man With A Ladder", "call": "I'd like to do the church.", "talk": [["Norb", "That's FORTY FEET."], ["Man With A Ladder", "He says it's lovely up there. I'm going to hold it for him, and look at my shoes."]]},
	"pump": {"who": "Dot", "call": "You still going on about pump three?", "talk": [["Norb", "Where is it, Dot? One, two, four. Where's three?"], ["Dot", "Sign man charged by the number. My dad had him do a one, a two and a four. Saved himself nine dollars."], ["Norb", "I've got a whole BINDER on this."], ["Dot", "He told that story every Christmas. He'd hold up the three fingers."], ["Norb", "...Which three?"], ["Dot", "One, two and four."]]},
	"mayor": {"who": "Sheriff Buckley", "call": "Son. We heard from Dobbs.", "talk": [["Norb", "MAYOR Dobbs? He went out for a sandwich in 1996!"], ["Sheriff Buckley", "He sent a card. It's a place in Delaware. He says it's very popular."], ["Norb", "And he likes it there?"], ["Sheriff Buckley", "He doesn't know yet, son. He's third in line."]]},
	"book": {"who": "Ms. Quill", "till": "party", "call": "Mr. Plunkett. Somebody's written in it.", "talk": [["Ms. Quill", "The book came by this morning. There's pencil on page forty."], ["Norb", "That's DEFACEMENT."], ["Ms. Quill", "It is. It says, \"He'll like this part.\""], ["Norb", "You'll want an eraser. I've got three."], ["Ms. Quill", "No, thank you, Mr. Plunkett. I've put a bookmark in it."]]},
	"birds": {"who": "Kiran", "till": "party", "call": "Hey, man! Gerald went up today!", "talk": [["Kiran", "Three times, man. THREE. I had to find the charger."], ["Norb", "So he's getting out. Whoever he is."], ["Kiran", "He went to the gas station, and he looked at a bush for a while."], ["Norb", "Good for him. You've got to start with a bush."], ["Kiran", "Yeah. We're all pretty happy about it."]]},
	"bingo": {"who": "Sheriff Buckley", "till": "party", "call": "Son. Hypothetically.", "talk": [["Sheriff Buckley", "Say a man had gold glitter in his cruiser. In the vents."], ["Norb", "How much glitter?"], ["Sheriff Buckley", "I put the heat on, and it was New Year's."], ["Norb", "You'll want tape. Wrap it around your hand, sticky side out."], ["Sheriff Buckley", "I arrested a fella this morning. He said thank you. He said it was beautiful."]]},
	"ranch": {"who": "Wanda", "call": "Sugar! I looked him in the eye!", "talk": [["Wanda", "The bucket fella. This morning. I thought, no, I'm going to say hello properly."], ["Norb", "And?"], ["Wanda", "Loveliest lashes I ever saw on a man."], ["Norb", "Wanda. He's a cow."], ["Wanda", "He works nights, hon. We all look like something."]]},
	"shapes": {"who": "Mom", "call": "Hon? A man called for you.", "talk": [["Mom", "From the mall. A Mr. Hank. He said you're a natural."], ["Norb", "WRONG NUMBER."], ["Mom", "He said, is that Norbert's mother?"], ["Norb", "It's a very common name."], ["Mom", "He said you're on at ten on Thursday, and he's saving you the good tongs."], ["Norb", "..."], ["Norb", "Which tongs?"]]},
	"hole9": {"who": "Carl", "call": "Kid. Clown coughed up another one.", "talk": [["Norb", "What's it say?"], ["Carl", "\"IS HE STILL UP THERE.\" It's typed."], ["Norb", "What did you tell them?"], ["Carl", "I put \"WHO?\""], ["Norb", "That's GOOD, Carl."], ["Carl", "They sent back a form."]]},
	"crunch": {"who": "Brad", "call": "Bro. BRO. The lettuce guys read it.", "talk": [["Norb", "The tender thing? Are you fired?"], ["Brad", "They cried, bro. They want me to do one for lettuce."], ["Norb", "What did you write?"], ["Brad", "\"Cold. Wet. It showed up.\""], ["Norb", "..."], ["Norb", "I can HEAR it, Brad."]]},
	"gasman": {"who": "Sheriff Buckley", "call": "You were up late, son.", "talk": [["Norb", "So were you. You answered in four minutes."], ["Sheriff Buckley", "I was up anyway."], ["Norb", "You put \"MARSH gas\"."], ["Sheriff Buckley", "I'm branching out."]]},
	"asleep": {"who": "Mom", "call": "Hon, I've had a thought. About our case.", "talk": [["Norb", "It's CLOSED, Mother."], ["Mom", "I know. But what if it was Steve?"], ["Norb", "Steve was at the bowling alley."], ["Mom", "Was he, though? I drew a little chart."], ["Norb", "..."], ["Norb", "That's a good nose."]]},
	"airport": {"who": "Mrs. Hendershot", "call": "Norbert! There's a card from Denver.", "talk": [["Mrs. Hendershot", "Mr. Olmstead got there. The Captain drove him, in the van. It took three days. They stopped for photographs."], ["Norb", "What does he say?"], ["Mrs. Hendershot", "\"Very nice. Mountains. Had a trim. It wasn't the same.\""], ["Norb", "So is he coming home?"], ["Mrs. Hendershot", "He's at the airport now, dear."]]},
	"golden": {"who": "Brad", "call": "Bro. We're good, right? About the mustard?", "talk": [["Norb", "You said my toaster post was beautiful."], ["Brad", "That was the jar talking."], ["Norb", "It was HONEST mustard."], ["Brad", "..."], ["Brad", "I've got it bookmarked, okay? I read it when I can't sleep. Tell anybody and I'll debunk you."]]},
	"notreal": {"who": "Kiran", "call": "Man! I sold a copy!", "talk": [["Norb", "Of the game? To who?"], ["Kiran", "Mrs. Hendershot. She's been on the tutorial for two days."], ["Norb", "She's stuck?"], ["Kiran", "No, man. She's arguing with it."], ["Norb", "Who's winning?"], ["Kiran", "It apologized."]]},
	"decaf": {"who": "Wanda", "call": "Sugar? The bean man called.", "talk": [["Wanda", "Sleepy Joe himself. He wanted to know how we liked them."], ["Norb", "What did you say?"], ["Wanda", "I said the whole town slept like babies."], ["Norb", "They slept like mailboxes. They were standing up."], ["Wanda", "He's putting it on the bag, hon."]]},
	"rumble": {"who": "Mom", "call": "Hon? Susan's got an invitation.", "talk": [["Mom", "That little boy with the triangle. He's five on Saturday. He'd like her to come."], ["Norb", "What do you get for a boy who's got a DEATH machine?"], ["Mom", "Batteries, sweetie."], ["Norb", "..."], ["Norb", "What does Susan wear?"]]},
	"concon": {"who": "Regular Steve", "call": "NORBERT. THERE IS A LETTER FOR NORM.", "talk": [["Regular Steve", "IT IS FROM THE KNIGHT. HE ASKS IF NORM IS ALSO TIRED."], ["Norb", "..."], ["Norb", "What's his name? The knight?"], ["Regular Steve", "HE HAS SIGNED IT \"A KNIGHT\"."], ["Norb", "Write back. Say Norm's fine. Say Norm's bringing a second blanket."]]},
	"aisle9": {"who": "Odell", "call": "Son! Cleveland sent a man.", "talk": [["Norb", "What? What did he do?"], ["Odell", "He counted the aisles. Seven, eight, ten. He checked a box. Then he asked if there was anywhere a fella could sit down."], ["Norb", "What did you tell him?"], ["Odell", "He was in there two hours. Rhonda gave him the footstool."]]},
	"snooze": {"who": "Mom", "call": "You were up before me, hon.", "talk": [["Norb", "I set it a minute early."], ["Mom", "I came halfway down. There was a light on."], ["Norb", "I wanted to see what you DO with it."], ["Mom", "I stood on the stairs, sweetie. You were standing at the bottom."], ["Norb", "It's a good minute."], ["Mom", "It's crowded, with two."]]},
	"numbers": {"who": "Mrs. Hendershot", "call": "Norbert. Somebody's answered.", "talk": [["Mrs. Hendershot", "This morning. I read out my list, and a voice came back. A man. In Norway."], ["Norb", "What did he say?"], ["Mrs. Hendershot", "\"Eggs, two. Fish.\""], ["Norb", "It's a code."], ["Mrs. Hendershot", "It's supper, dear. He sounds as if he lives alone. I've told him to get some greens."]]},
	"falls": {"who": "Dot", "call": "Quit telling people I'm nice.", "talk": [["Norb", "I never SAID anything!"], ["Dot", "There was fourteen dollars in the mailbox this morning. In an envelope. \"FOR THE RIVER.\""], ["Norb", "That's a full month."], ["Dot", "It's in quarters. It smells like basement."], ["Norb", "Lots of people have a BASEMENT, Dot."]]},
	"hoa": {"who": "Mrs. Hendershot", "call": "I've had a note from downstairs, dear.", "talk": [["Mrs. Hendershot", "\"Dear upstairs. The carrot has stopped growing. We find we miss it.\""], ["Norb", "They FINED you for that carrot."], ["Mrs. Hendershot", "Eleven times. I've planted another one. I've aimed it at the dining room."]]},
	"smallhat": {"who": "Mom", "call": "Hon? I'm doing a wash.", "talk": [["Norb", "What's in it?"], ["Mom", "Towels."], ["Norb", "Just towels?"], ["Mom", "You can check, sweetie. I'll wait."], ["Norb", "..."], ["Norb", "I'm not checking because I don't trust you. I'm checking because I trusted you LAST time."], ["Mom", "That's fair, hon."]]},
	"dice": {"who": "Sheriff Buckley", "call": "Son. You left something on my desk.", "talk": [["Sheriff Buckley", "A set of dice. In a sock. With a badge drawn on it."], ["Norb", "You can't be the law with BORROWED dice."], ["Sheriff Buckley", "I rolled 'em all night. I got a four."], ["Norb", "Which time?"], ["Sheriff Buckley", "All night, son."]]},
	"star": {"who": "Mom", "call": "Hon? Wanda says you were asking.", "talk": [["Norb", "Have you still got it? The photo?"], ["Mom", "It's in my purse, sweetie. It's behind the coupons."], ["Norb", "You can't even see me in it."], ["Mom", "I can."], ["Norb", "..."], ["Norb", "You've got gravy on your chin."], ["Mom", "That was you too, hon."]]},
	"truthcon": {"who": "Brad", "till": "party", "call": "Bro! I've been working on my you.", "talk": [["Brad", "Listen. \"Well, ACK-shully.\""], ["Norb", "It's \"ACTUALLY\". There's a T in it."], ["Brad", "There's no T when you do it, bro."], ["Norb", "There's ABSOLUTELY a... say it again."], ["Brad", "\"Say it again.\""], ["Norb", "...That's very good. I hate that."]]},
	"drivein": {"who": "Mom", "call": "You waved this morning, hon.", "talk": [["Norb", "I was reaching for the cereal."], ["Mom", "It was both arms."], ["Norb", "It was a high shelf."], ["Mom", "I know, sweetie. I moved it up there last night."]]},
	"trilby": {"who": "Mom", "call": "Hon? That hat man telephoned.", "talk": [["Mom", "He's found a box. It's been on his shelf since 1993. It's blue. It's all paid for."], ["Norb", "Well? Does it fit?"], ["Mom", "I haven't tried it, sweetie. I've only looked at it."], ["Norb", "For how long?"], ["Mom", "...It's a very nice blue."]]},
	"santa": {"who": "Kiran", "call": "Dude, that Santa guy came in.", "talk": [["Norb", "He got up? He left the chair?"], ["Kiran", "He bought batteries. Double A. He asked if I'd wrap them."], ["Norb", "Who are they for?"], ["Kiran", "Some kid. He said that's half of it, and the other half's upstairs already."], ["Norb", "..."], ["Norb", "He could've just MAILED them."]]},
	"chain": {"who": "Ms. Quill", "call": "Mr. Plunkett. You have mail. I believe you're \"The Wizard\".", "talk": [["Norb", "It's from Carol. \"I forwarded it to ten people, like it said. Seven of them wrote back.\""], ["Norb", "\"I hadn't heard from Jean since 1988. We're all having lunch.\""], ["Ms. Quill", "And the other three?"], ["Norb", "\"The other three will be disappointed.\""]]},
	"deadair": {"who": "Mom", "call": "I heard your show last night, hon.", "talk": [["Norb", "It's on at one in the morning."], ["Mom", "Well, Ida did the trash days, and then she said \"don't touch that dial\". So nobody did."], ["Norb", "How many's nobody?"], ["Mom", "I went out on the step, sweetie. All the lights were off, and you were coming out of every window on the street."], ["Norb", "..."], ["Norb", "Did I mumble?"], ["Mom", "Only the ending, honey."]]},
	"squeeze": {"who": "Ms. Quill", "call": "A question, Mr. Plunkett. About the radio.", "talk": [["Ms. Quill", "The accordion missed a note last night. At twenty six minutes. I sat straight up in bed."], ["Norb", "It's you. You're the lady on Maple who can't sleep."], ["Ms. Quill", "I couldn't say who you mean. Is he well?"], ["Norb", "He was eating a sandwich."], ["Ms. Quill", "...Good. He never used to leave himself time."]]},
	"forecast": {"who": "Mrs. Hendershot", "call": "There's a man in my sprinkler, dear.", "talk": [["Mrs. Hendershot", "It's Lou, from the radio. He's brought a folding chair."], ["Norb", "He's outside? He hasn't been outside since '96!"], ["Mrs. Hendershot", "He held out his hand, and he said \"showers\". He was very moved."], ["Norb", "What did you do?"], ["Mrs. Hendershot", "I turned it up."]]},
	"hangup": {"who": "Kiran", "call": "Hey man. You know those old people in the car?", "talk": [["Kiran", "He came in and bought batteries for her walkie talkie. He said, don't tell her."], ["Norb", "That's very sweet."], ["Kiran", "Then she came in and bought batteries for his."], ["Norb", "And she said \"don't tell him\"?"], ["Kiran", "They were in the store at the same TIME, dude. They were in the same line."]]},
	"carton": {"who": "Gus", "call": "Norbert. Folks keep bringing the milk back.", "talk": [["Norb", "Is it off?"], ["Gus", "Nope. They say they've found you."], ["Norb", "I'm not lost. It's only the PHOTO that was lost."], ["Gus", "I told 'em. One lady said she'd seen you by a bush."], ["Norb", "...Was there a reward?"], ["Gus", "Milk."]]},
	"loaf": {"who": "Mom", "call": "Hon? You were humming.", "talk": [["Norb", "I was reading."], ["Mom", "You were humming at the oven, sweetie. I was only heating up a bun."], ["Norb", "It needed the time."], ["Mom", "It did. It came out lovely."]]},
	"todd": {"who": "Mom", "call": "Hon? There's a dentist on the phone.", "talk": [["Mom", "It's Doug, from the camp. He says there's a man with a beard behind his fish tank."], ["Norb", "TODD. So he's found him."], ["Mom", "He says no, hon. He says he hasn't started looking. He's only on sixty."]]},
	"brim": {"who": "Mrs. Hendershot", "call": "My husband sent you this, dear.", "talk": [["Norb", "Everybody thinks he's dead, you know."], ["Mrs. Hendershot", "He's very quiet, dear. It comes to the same thing. It's the minutes, from the woods."], ["Norb", "\"Brother Plunkett's letter was read aloud. It ran to nineteen pages. It took the whole sit.\""], ["Norb", "And? Did they like it?"], ["Mrs. Hendershot", "They've asked if the next one could be on quieter paper."]]},
	"rustle": {"who": "Sheriff Buckley", "call": "Son. You haven't seen a badge, have you?", "talk": [["Sheriff Buckley", "I've been wearing one out of a cereal box all week. Nobody's said anything."], ["Norb", "...What shape's the real one in?"], ["Sheriff Buckley", "Bit grubby. Why?"], ["Norb", "It won't be. Leave a plate out on Monday. Something breaded. And don't ask me who I know."]]},
	"postcard": {"who": "Mrs. Hendershot", "call": "He's written BACK, Norbert.", "talk": [["Mrs. Hendershot", "\"Dear Mom. I can see your porch light. It's the little one, next to the big round roof.\""], ["Norb", "What big round roof? That's my house."], ["Norb", "...That's my dish."], ["Mrs. Hendershot", "I've put in a brighter bulb, dear. You might want to draw your curtains."]]},
	"contest": {"who": "Carl", "call": "Kid. Somebody left me a carrot.", "talk": [["Carl", "On the step, this morning. It'd been washed. It was very, very clean."], ["Norb", "They know. They know you don't eat the tenders."], ["Carl", "Sixty two of 'em, and they never let on. How long do you think they've known?"], ["Norb", "What did you do with it?"], ["Carl", "I folded the napkin."]]},
	"butter": {"who": "Mom", "call": "Hon? Nan sent us the hand.", "talk": [["Norb", "Which hand?"], ["Mom", "The one you point with. It's in the freezer. I had to take the peas out."], ["Norb", "Why's the thumb gone?"], ["Mom", "I had a muffin, sweetie."], ["Norb", "..."], ["Norb", "Was it good?"], ["Mom", "It was very you."]]},
	"guess": {"who": "Mom", "call": "I had my hair done, honey.", "talk": [["Norb", "What did you tell her?"], ["Mom", "Hardly anything. She asked how the rabbit was."], ["Norb", "There's no RABBIT, Mother. I've never met a rabbit."], ["Mom", "I said you'd say that. She turned the book around, and she'd already written it down."]]},
	"gator": {"who": "Dot", "call": "Friend of yours came in last night.", "talk": [["Dot", "Big coat. Big hat. Green. Bought four bags of bath salts and a magazine."], ["Norb", "Linda. Did she pay?"], ["Dot", "Exact change. It was damp."], ["Norb", "And you didn't say anything?"], ["Dot", "I said \"have a good one\". She held the door for Gus."]]},
	"lost": {"who": "Regular Steve", "call": "NORBERT. I HAVE BEEN SENT AN UMBRELLA.", "talk": [["Regular Steve", "IT IS FROM A DORIS. SHE SAYS IT IS MINE. I HAVE NOT LOST AN UMBRELLA."], ["Norb", "Then what's it for?"], ["Regular Steve", "SHE SAYS I WILL LOSE IT ON FRIDAY. SHE THOUGHT I WOULD LIKE SOME TIME WITH IT FIRST."], ["Norb", "So keep HOLD of it, Steve."], ["Regular Steve", "I DO NOT WANT TO LET HER DOWN."]]},
	"ducks": {"who": "Dot", "call": "Hey. One of yours came down.", "talk": [["Dot", "A duck. Six this morning. He walked up to the slush machine, and he just looked at it."], ["Norb", "What did he want?"], ["Dot", "He put down a bottle cap."], ["Norb", "You didn't serve him?"], ["Dot", "A small. He's been doing so well, hon."]]},
	"knock": {"who": "Mr. Underhill", "call": "Norbert? Is everything all right up there?", "talk": [["Mr. Underhill", "You didn't explain anything to anybody last night."], ["Norb", "I went to bed early."], ["Mr. Underhill", "I know. I sat up. I'd made a sandwich."], ["Norb", "...I could knock. When I'm turning in. So you'd know."], ["Mr. Underhill", "I would SLEEP, Norbert."]]},
	"sniper": {"who": "Mom", "call": "Hon? There's a man on the computer about a hat.", "talk": [["Mom", "He's in Akron. He wants to buy one off LuckyDuck."], ["Norb", "You're selling them?"], ["Mom", "I told him no. I said I'm only looking after them."], ["Norb", "What did he offer?"], ["Mom", "Ninety dollars."], ["Norb", "...WHICH hat?"], ["Mom", "Well, you're not supposed to know there's a brown one."]]},
	"crow": {"who": "Gus", "call": "He's got a job.", "talk": [["Norb", "Who has?"], ["Gus", "Him. On the pole."], ["Norb", "Doing what?"], ["Gus", "Scaring."], ["Norb", "Does he scare anybody?"], ["Gus", "Nope."], ["Gus", "Crows come and watch."]]},
	"highscore": {"who": "Kiran", "call": "Dude. There's a new name on Gnome Invaders.", "talk": [["Kiran", "It goes M.O.M., and then it goes N.O.R. Second place."], ["Norb", "That could be anybody."], ["Kiran", "Four hundred and ten points, man. The other nine M.O.M.s are gone. She had the guy take them off."], ["Norb", "Why?"], ["Kiran", "She said she wanted to see you two on the same page."]]},
	"hatgnome": {"who": "Lonnie", "call": "Pal. PAL. You've started something.", "talk": [["Lonnie", "They're all throwing their own hats now. Nobody's missed since Friday."], ["Norb", "What are they winning?"], ["Lonnie", "Their hat."], ["Norb", "That's a PERFECT business, Lonnie."], ["Lonnie", "I haven't made a dime, pal. There's a line around the goat."]]},
	"knows": {"who": "Ms. Quill", "call": "There's been a complaint, Mr. Plunkett. About the website.", "talk": [["Ms. Quill", "It was out of date last night. For twenty five minutes."], ["Norb", "I was in the tub."], ["Ms. Quill", "Yes. I didn't feel I could put that."], ["Norb", "What DID you put?"], ["Ms. Quill", "\"He's all right. He's singing.\""]]},
	"tenderwar": {"who": "Hank", "call": "Keep walking. Look like I'm mad at you.", "talk": [["Norb", "What did I do?"], ["Hank", "Nothing. It's our anniversary, and I've lost my voice, and she's got a CROWD over there."], ["Norb", "What do you want me to do?"], ["Hank", "Tell her she's dry. Tell her loud."], ["Norb", "TAMMY! YOU'RE DRY!"], ["Hank", "...Look at that. She's all lit up."]]},
	"geese": {"who": "Chuck", "call": "SIR! IT'S ABOUT GOOSE FOUR, SIR!", "talk": [["Chuck", "HE'S STOPPED RACING, SIR! HE'S AT THE BUS STOP!"], ["Norb", "Where's he going?"], ["Chuck", "NOWHERE, SIR! HE LOOKS AT EVERYBODY WHO GETS OFF THE NUMBER 9!"], ["Norb", "..."], ["Norb", "How long's he been doing that?"], ["Chuck", "SINCE THE DAY YOU GOT ON IT, SIR!"]]},
	"wheel": {"who": "Skip", "call": "Car nine sent something down.", "talk": [["Skip", "There was a note in the basket. It's for you."], ["Norb", "What's it say?"], ["Skip", "\"Which one of us looks like they're winning?\""], ["Norb", "Which one of them wrote it?"], ["Skip", "It's in two handwritings. They took turns."]]},
	"smallstep": {"of": ["smallstep", "postcard"], "who": "Kevin", "call": "Excuse me. Did you deliver my card?", "talk": [["Kevin", "She's written back. Forty six years, and it got here in two days."], ["Norb", "What did she say?"], ["Kevin", "\"Put a coat on.\""], ["Norb", "It's the MOON, Kevin. There's no weather."], ["Kevin", "I know."], ["Kevin", "I've put it on."]]},
	"metro": {"who": "Clarence", "call": "Good evening, sir. We've had a passenger.", "talk": [["Norb", "Another one? Who?"], ["Clarence", "The gentleman from beneath your basement, sir. He asked if there was a quiet car."], ["Norb", "There's only ONE car."], ["Clarence", "Quite so, sir."], ["Clarence", "I stopped humming."]]},
	"record": {"who": "Mr. Moss", "call": "Plunkett. There's one I never got.", "talk": [["Mr. Moss", "\"Age seven. Who decided it was Monday?\" I've been through that whole library."], ["Norb", "I never got that one either."], ["Mr. Moss", "Twenty seven years, I've been looking."], ["Norb", "..."], ["Norb", "Do you want to look together?"], ["Mr. Moss", "Bring a pencil."]]},
	"spook": {"who": "Gleeb", "call": "ROUND MAN. WE HAVE EXTENDED.", "talk": [["Gleeb", "ANOTHER WEEK. THE MANAGER SAID IT IS EXTRA."], ["Norb", "There isn't a manager."], ["Gleeb", "HE WAS SHORT. HE HAD A MASK. HE TOOK IT IN CORN."], ["Norb", "...That's a raccoon."], ["Gleeb", "HE CARRIED THE BAGS."]]},
	"fedorajob": {"who": "Reginald", "call": "Sir. A moment. It's about the princess.", "talk": [["Reginald", "I've put a card in the window. \"A LADY'S HAT. ANYBODY MAY TRY IT.\""], ["Norb", "And how's it going?"], ["Reginald", "I sold one to a truck driver this morning, sir. Six foot four. He looked in the mirror for some time."], ["Norb", "What did he say?"], ["Reginald", "\"There she is,\" sir."]]},
	"vote": {"who": "Sheriff Buckley", "call": "Son. The mayor's fixed the stoplight.", "talk": [["Norb", "HOW? He's a goose."], ["Sheriff Buckley", "He stands in the middle, and he looks at you. When he's done looking, you can go."], ["Norb", "That's not a STOPLIGHT, Dale. That's a goose in the road."], ["Sheriff Buckley", "Nobody's run it yet, son."]]},
	"solder": {"who": "Dad", "call": "Norbert. Got a minute? It's about some milk.", "talk": [["Dad", "Your mother's asked me to pick some up."], ["Norb", "DON'T GO, Dad."], ["Dad", "I've thought about that. I think it's the lines. I'm no good with a line."], ["Dad", "So if you came, you could stand in front."], ["Norb", "..."], ["Norb", "I'll get my coat."]]},
	"socks": {"who": "Vleem", "call": "Oh! It's you! We've had a strange one!", "talk": [["Vleem", "Two of them came in! Together! They're a PAIR!"], ["Norb", "Then they're not lost."], ["Vleem", "That's what I said! I said, there's nothing wrong with either of you!"], ["Norb", "So what did they want?"], ["Vleem", "I think they only came to visit! They stayed for the dance!"]]},
	"lasttender": {"who": "Wanda", "call": "Sugar? I tried something.", "talk": [["Wanda", "Karaoke night. I put out TWO last tenders."], ["Norb", "Then neither one's the last one."], ["Wanda", "That's what I figured. They sat there till closing, hon. Side by side."], ["Norb", "Nobody took them?"], ["Wanda", "Dale said it'd be like splitting up a couple."]]},
	"dessie": {"who": "Ranger Peg", "call": "Don't get excited. There's been a sighting.", "talk": [["Norb", "She's come up again?"], ["Ranger Peg", "It isn't her. She's on the bottom. I went out and knocked on her."], ["Norb", "Then what did they see?"], ["Ranger Peg", "Lady from Akron got a picture. It's got a long neck, and it's a long way out."], ["Ranger Peg", "Hon, this one was chewing."]]},
	"reserved": {"who": "Wanda", "call": "Sugar! Mr. Pottle called!", "talk": [["Norb", "What did he say?"], ["Wanda", "It's about the booth. In 2049. He says he might be a little late."], ["Norb", "It's thirty one years AWAY!"], ["Wanda", "He's already left, hon."]]},
	"clocks": {"who": "Sheriff Buckley", "call": "Son. Were you up early Saturday?", "talk": [["Norb", "I heard a noise. I turned the light on. For a minute. Why?"], ["Sheriff Buckley", "I had pie at four in the morning."], ["Norb", "...Oh, no."], ["Sheriff Buckley", "Wanda was in her slippers. Nobody said anything. We all just thought it was a dark one."]]},
	"suggest": {"who": "Regular Steve", "call": "NORBERT. I HAVE MADE ONE OF MY OWN.", "talk": [["Norb", "A suggestion? What is it?"], ["Regular Steve", "IT SAYS \"COME OVER\". IT DOES NOT SAY WHO."], ["Norb", "..."], ["Norb", "Would tonight be all right?"], ["Regular Steve", "IT DOES NOT SAY WHEN. I WAS NOT SURE HOW EXACT TO BE."], ["Norb", "Tonight, Steve. At seven. In your house. By the door."]]},
	"stars": {"who": "Kiran", "call": "Dude. He did one of me.", "talk": [["Norb", "What did you get?"], ["Kiran", "\"MAN AT COUNTER. Four stars. Goes away at noon.\""], ["Norb", "That's the best thing about you."], ["Kiran", "I know, man. I'm thinking about going away at ten, too."]]},
	"score": {"who": "Craig From School", "call": "Norb! Basement Norb! It's THREE!", "talk": [["Craig From School", "Three nights on the couch, man. I fell asleep on it. On purpose."], ["Norb", "And the car?"], ["Craig From School", "I miss the alarm clock a little."], ["Craig From School", "Curt sent a review. Four stars. He says the towels could've been thicker."]]},
	"steady": {"who": "Wanda", "call": "Sugar, your stool's facing the road again.", "talk": [["Norb", "How long have I been in the WINDOW, Wanda?"], ["Wanda", "Since you were twenty two, hon. You fill a room."], ["Norb", "You could've gotten a plaster one. For $40."], ["Wanda", "I looked at him. He doesn't finish his plate."]]},
	"plot": {"who": "Mrs. Pruitt", "call": "Norbert! Craig's asked to be moved.", "talk": [["Norb", "Moved WHERE?"], ["Mrs. Pruitt", "Next to you."], ["Norb", "..."], ["Norb", "What did you say?"], ["Mrs. Pruitt", "I said I'd see how you both behave."]]},
	"over": {"who": "Dudley", "call": "Hello, there. Can you spare a tick?", "talk": [["Dudley", "I can't sleep in a bed. It doesn't go around."], ["Norb", "So where are you sleeping?"], ["Dudley", "In the clock. Weekends. I go home for the week."], ["Dudley", "Winslow's been sleeping at mine. He says it's the tick."]]},
	"bump": {"who": "Old Man At The Board", "call": "Son. They've changed the timetable.", "talk": [["Norb", "What to?"], ["Old Man At The Board", "Every ten minutes. It's the holidays. Everybody wants lids."], ["Norb", "So you're PLAYING every ten minutes?"], ["Old Man At The Board", "I've had to let a few of them win."]]},
	"forty": {"who": "The Paper Kid", "call": "Mister! Mr. Hydrant canceled!", "talk": [["Norb", "He's a hydrant. How did he cancel?"], ["The Paper Kid", "I went to collect. He soaked me."], ["Norb", "...That's how I'd do it."], ["The Paper Kid", "You were up at three. I saw. What's the red string for?"], ["Norb", "I'll send you a letter."]]},
	"line": {"who": "Dot", "call": "Hon, did you leave a mop outside my door?", "talk": [["Norb", "It was only for a minute. Why?"], ["Dot", "Because there's four people behind it."], ["Norb", "What do they think it's for?"], ["Dot", "I didn't like to ask. I sold them all a coffee."], ["Norb", "..."], ["Norb", "I'll leave it there till lunch."]]},
	"roast": {"who": "Gus", "call": "I got one of them lights out here.", "talk": [["Norb", "Over the barn? What did you do?"], ["Gus", "Called the lady. Put foil on it, like she said."], ["Norb", "You got foil on a saucer?"], ["Gus", "It held real still. It's warm. Smells good, too."], ["Norb", "..."], ["Norb", "Gus. That's a turkey."], ["Gus", "Huh. Then I don't know what that is up on the roof."]]},
	"ransom": {"who": "Sheriff Buckley", "call": "Son. Do I own a harpsichord?", "talk": [["Norb", "Have you had a letter?"], ["Sheriff Buckley", "I've had two. I paid the first one. It's in the cell. It won't fit through the bars."], ["Norb", "What's the second one say?"], ["Sheriff Buckley", "It says they've got my tuba."], ["Norb", "...Do you HAVE a tuba?"], ["Sheriff Buckley", "I'm not taking any chances, son."]]},
	"holdthis": {"who": "Regular Steve", "call": "NORBERT. IT TUGGED.", "talk": [["Norb", "You're still holding it?"], ["Regular Steve", "I TUGGED BACK."], ["Norb", "Steve, there's nobody there. The other end's tied to a cone."], ["Regular Steve", "THEN THE CONE AND I HAVE AN UNDERSTANDING."]]},
	"lakesays": {"who": "Ranger Peg", "call": "I've had to put up another sign, hon.", "talk": [["Norb", "What's it say?"], ["Ranger Peg", "\"NO ECHO.\" That's sixty dollars of paint."], ["Norb", "And do people read it?"], ["Ranger Peg", "Out loud. All day. Then they stand there and wait."], ["Norb", "...Does anything say it back?"], ["Ranger Peg", "I've stopped going down there."]]},
	"missed": {"who": "Mrs. Hendershot", "call": "Your raincoat's written to you, dear!", "talk": [["Mrs. Hendershot", "From Portugal. It came to me by mistake. I read it by mistake."], ["Norb", "Murray's in Portugal? What about the gutters?"], ["Mrs. Hendershot", "\"Very sunny. Left my glasses on a bus. A young man has been chasing me with them since lunch. I don't know what came over me.\""], ["Norb", "He ran? Did he stop?"], ["Mrs. Hendershot", "There's a second card, dear. It's from behind a hedge."]]},
	"pages": {"who": "Sheriff Buckley", "call": "Son! I did the thing with the room!", "talk": [["Sheriff Buckley", "I got them all in one room. I cleared my throat. I said, \"The culprit is in this room.\""], ["Norb", "What was the crime?"], ["Sheriff Buckley", "I didn't have one yet. I just wanted to see how it felt."], ["Norb", "...And?"], ["Sheriff Buckley", "Four people confessed. One of them was Dot, and she'd only come in for change. It was the best night of my career."]]},
	"klaus": {"who": "Mrs. Hendershot", "call": "There's been another confession, dear.", "talk": [["Mrs. Hendershot", "A young man. I've never seen him before in my life. He'd come on the bus. He said he was so sorry about the gnome."], ["Norb", "Which gnome?"], ["Mrs. Hendershot", "That's what I asked. He said, \"All of them.\" And then he bowed."], ["Norb", "...Did you get his name?"], ["Mrs. Hendershot", "I got a very nice fruit basket."]]},
	"pie2": {"of": ["pie", "mayor"], "then": "pie", "who": "Sheriff Buckley", "call": "Son. What do you wear to a diner?", "talk": [["Norb", "You go to the diner every..."], ["Norb", "I mean, I wouldn't know how often you go."], ["Sheriff Buckley", "Through the front, I mean. With a chair."], ["Norb", "..."], ["Norb", "I'd wear the badge. I'd get the cherry off it first."]]},
	"pie3": {"of": ["pie"], "then": "pie2", "who": "Wanda", "call": "Forty one, hon. You're the first one I've told.", "talk": [["Wanda", "Forty one pies this morning. Nobody'd touched a one."], ["Norb", "He's stopped? Is he sick?"], ["Wanda", "He came in at two, same as always. He sat out FRONT, sugar. He ordered it."], ["Norb", "What did you do?"], ["Wanda", "I charged him. He looked so proud."], ["Wanda", "...He left me a napkin. It's a swan."]]},
	"brad2": {"of": ["room6", "golden"], "who": "Brad", "call": "Bro. Hypothetically. How good's that flashlight?", "talk": [["Brad", "The night I logged a light over the fork. That was you, right? With a flashlight?"], ["Norb", "When?"], ["Brad", "The ninth. Quarter past three."], ["Norb", "I was home on the ninth, Brad. I was on the radio."], ["Brad", "..."], ["Norb", "..."], ["Brad", "I'm going to go and charge my batteries."], ["Norb", "All of them, Brad. Charge ALL of them."]]},
}

const FACTS := ["The first bingo hall in the world was a tent. The numbers were beans. You could EAT the evidence.",
	"Helium's the only thing on Earth that leaves on purpose. It gets out of a balloon in a day, and it keeps going.",
	"A pigeon can find its way home from six hundred miles. I've gotten lost in a MATTRESS store."]

static var _next := 0.0
## They call out about one piece of news three times at the most: this long after the last time, and never the same way twice.
## After that they wait till he comes over. Extras.box("afters"): "called" {news: [how often, when]}
const AGAIN := [0.0, 240.0, 600.0]
const LATER := {
	"Mom": ["It'll keep, hon.", "Whenever you're ready, sweetie.", "It's nothing that'll get cold, hon."],
	"Sheriff Buckley": ["Whenever you're ready, son.", "No rush, son. It's only news.", "I'll be here, son. I'm on duty."],
	"Regular Steve": ["I STILL HAVE SOMETHING TO SAY. I AM KEEPING IT WARM.", "MY NEWS IS STILL NEW.", "I AM NOT IN A HURRY. I HAVE PRACTICED."],
	"Wanda": ["It'll keep, sugar.", "When your hands are free, sugar.", "I've still got that thing to tell you, hon."],
	"Kiran": ["No rush, man. I'm here till six.", "Whenever, dude.", "It's still funny, man. I checked."],
	"Brad": ["Bro. When you've got a second. Not that I care.", "I'm just standing here, bro. With news."],
	"Ms. Quill": ["When it suits you, Mr. Plunkett.", "It isn't overdue yet, Mr. Plunkett."],
	"Mrs. Hendershot": ["I've written down that I tried, dear.", "When you've got a minute, Norbert. I've got you down for one.", "It'll keep, dear. It won't keep long."],
	"Dot": ["I'm not going to chase you.", "Fine. I'll tell the pumps."],
	"Gus": ["Still here.", "It'll keep."],
	"Dad": ["No hurry, champ. I'm good at waiting.", "Take your time. I've got all day. I've checked."],
	"np": ["Your letter's still here, hon.", "It's leaning on the toaster, sweetie. Your letter."],
	"": ["When you've got a minute.", "I've still got that thing to tell you.", "It can wait."],
}
const WAVES := ["(waves)", "(a small wave)", "(waves, and points at you, and nods)"]


static func box() -> Dictionary: return Extras.box("afters")


## The one this person's got to tell him now, or "".
static func due(who: String) -> String:
	if G.hero != "Norb" or G.special != "" or G.seconds < float(box().get("last", -REST)) + REST: return ""
	for k: String in CODA:
		if CODA[k].who != who or not _ripe(k): continue
		if k in QUIET and box().get("quiet", false) and CODA.keys().any(func(q: String) -> bool: return q not in QUIET and _ripe(q)): continue
		return k
	return ""


static func _ripe(k: String) -> bool:
	var c: Dictionary = CODA[k]
	if box().has("told_" + k) or not _shut(k) or c.has("till") and G.did(c.till): return false
	return G.seconds >= float(box().get("shut_" + k, INF)) + WAIT


## Everything it's about is over and done with, and it's still the way he remembers it.
static func _shut(k: String) -> bool:
	var c: Dictionary = CODA[k]
	if c.has("then") and not box().has("told_" + c.then): return false
	return c.get("of", [k]).all(func(q: String) -> bool: return int(G.cases.get(q, 0)) == -1 and not Plus.changed(q))


static func hello(s: Story, who: String) -> bool:
	if not s.cases_open(): return false
	if Np.due(who):
		await Np.letter(s)
		return true
	var k := due(who)
	if k == "": return false
	box()["told_" + k] = 1
	box()["last"] = G.seconds
	box()["quiet"] = k in QUIET
	await s._case_talk(CODA[k].talk)
	return true


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 1.0
	for k: String in CODA: if not box().has("shut_" + k) and _shut(k): box()["shut_" + k] = G.seconds
	if g.robot or g.busy > 0 or g.norb == null or g.place == null or not g.story.cases_open(): return
	for w: String in g.place.folk:
		var p: Variant = g.place.folk[w]
		if not is_instance_valid(p) or not (p as Node3D).is_visible_in_tree() or p.position.distance_to(g.norb.position) > 6.0: continue
		var k := "np" if Np.due(w) else due(w)
		var said := call_out(k, w)
		if said == "": continue
		g.bark(said, p)
		return


## What somebody with news says as he goes by, this time, or "" if they've said enough.
static func call_out(k: String, who: String) -> String:
	if k == "": return ""
	var called: Dictionary = box().get_or_add("called", {})
	var was: Array = called.get(k, [0, -INF])
	var n := int(was[0])
	if n >= AGAIN.size() or n > 0 and G.seconds < float(was[1]) + AGAIN[n]: return ""
	called[k] = [n + 1, G.seconds]
	if n == 0: return "Hon? There's a letter for you!" if k == "np" else CODA[k].call
	return Fresh.of(WAVES if n == 2 else LATER.get("np" if k == "np" else who, LATER[""]))


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: afters, " + t)
	for k: String in CODA:
		for q: String in CODA[k].get("of", [k]): if Cases.find(q).is_empty(): bad.call("there's no case called " + q)
		for l: Array in CODA[k].talk: if (l[1] as String).length() > 175: bad.call("%s goes on for %d letters" % [k, (l[1] as String).length()])
	for k: String in CODA:
		var c: Dictionary = CODA[k]
		for q: String in c.get("of", [k]): G.cases[q] = -1
		var had := G.flags.duplicate()
		if c.has("till"): G.flags.erase(c.till)
		box()["shut_" + k] = G.seconds - WAIT - 1.0
		box()["last"] = -REST
		for o: String in CODA: if o != k: box()["told_" + o] = 1
		box().erase("told_" + k)
		var heard: Array = []
		for i in 40: # ten minutes and more of walking past
			heard.append(call_out(k, c.who))
			G.seconds += 60.0
		heard = heard.filter(func(t: String) -> bool: return t != "")
		if heard.size() != 3 or heard[0] != c.call or c.call in heard.slice(1): bad.call("%s calls out %s" % [c.who, heard])
		if due(c.who) != k: bad.call("%s has nothing to say about %s" % [c.who, k])
		if not await hello(g.story, c.who): bad.call("%s didn't say it" % c.who)
		if due(c.who) != "": bad.call("%s says it twice" % c.who)
		G.flags = had
	if g.busy > 0: bad.call("he's been left locked")
	G.extra.erase("afters")
	print("ROBOT %d of them had one more thing to say" % CODA.size())
