class_name Regulars
extends RefCounted
## What becomes of the small things shopkeepers tell him. Each of them has a few things to say (TALK, in their own files), and once he's
## heard those, there's how it came out: the cow comes back, the letter gets read, the register gets a name.
## Extras.box("regulars"): {who: true} for everybody he's stuck around long enough to hear it from.

const ENOUGH := 20 # of them, for the medal
const MEDALS := {"regulars": ["The Usual", "Twenty of them, and I heard how it all came OUT. They've stopped saying \"can I help you\". They say \"oh, it's you\".", "Go back to twenty shopkeepers until you've heard how their stories turned out."]}
const FACTS := [["@Quincy", "Three gold balls over a door means a pawn shop. It's been that way for six hundred years. Nobody's ever come back for the BALLS."],
	["@Dunk", "The first car washes had people PUSHING the cars through. So he's not waving. He's descended from pushers."],
	["@Irma", "One sock weighs about an ounce. That's all it takes to ruin a whole DRAWER."],
	["@Dr. Pawlowski", "A cat's got thirty two muscles in each EAR. And it still won't come when it's called. So that's a CHOICE."]]

const MORE := {
	"Ansel": [
		[["Ansel", "The pie lady's been back. She'd like her ten minutes taken off again."], ["Norb", "So she's done with the AFTERNOON?"], ["Ansel", "She's met a gentleman. He comes by at six."]],
		[["Ansel", "I asked the train where it gets the time. The driver says he looks in my window."], ["Norb", "So it's YOU. It all comes from YOU."], ["Ansel", "I'd been hoping it was somebody older."]]],
	"Dutch": [
		[["Dutch", "My daughter came home for the weekend. She ate six."], ["Norb", "Six HOLES?"], ["Dutch", "Six edges. She says she's thinking of changing her major."]],
		[["Dutch", "My wife's put a label on the breadbox. \"BUNS.\" So I put one under it. \"UNFINISHED.\""], ["Norb", "What did SHE do?"], ["Dutch", "She finished them."]]],
	"Gunnar": [
		[["Gunnar", "Greta calls. This time I hold the phone next to the ferns. I say, \"You ask them.\""], ["Norb", "What did they SAY?"], ["Gunnar", "She says the left one is too close to the radiator. I moved it. It is better."]],
		[["Gunnar", "The thistle came back. The man sent it to his brother-in-law, and the brother-in-law sent it to him."], ["Norb", "The SAME thistle?"], ["Gunnar", "Fourteen Christmases. In between, I water it."]]],
	"Geneva": [
		[["Geneva", "The wedding couple was in. Two of everything."], ["Norb", "They got married AGAIN?"], ["Geneva", "Twins, hon."]],
		[["Geneva", "The company sent us a machine for the door. It came with a man to put it in."], ["Norb", "But what about KENNY?"], ["Geneva", "Kenny's holding the door for the man."]]],
	"Birdie": [
		[["Birdie", "The man with the thing came back."], ["Norb", "What did he need?"], ["Birdie", "The other thing."]],
		[["Birdie", "Fella brought in a saddle. He only wanted a buckle."], ["Norb", "Did you FIX it?"], ["Birdie", "I put the buckle on. I put the saddle on the workbench. I shut the store for ten minutes."], ["Norb", "How WAS it?"], ["Birdie", "Dad had the height just right."]]],
	"Rory": [
		[["Rory", "The lady from 1991 came back."], ["Norb", "With WHAT?"], ["Rory", "The sequel."]],
		[["Rory", "Dude, the kid from the birthday tape came in. He's, like, forty."], ["Norb", "What did he WANT?"], ["Rory", "He rented it."], ["Rory", "He wanted to see if he still gets the bike."]]],
	"Inez": [
		[["Inez", "The trumpet and the drum kit came in together. They've started a band."], ["Norb", "What about their WIVES?"], ["Inez", "The wives are the band. The men carry things."]],
		[["Norb", "That song. You said you know the other half."], ["Inez", "You want it now?"], ["Norb", "..."], ["Norb", "Is it GOOD?"], ["Inez", "It's a lot like the first half, kid. It just stops in a better place."], ["Norb", "...Don't play it yet. I'd like to know it's HERE."]]],
	"Marlow": [
		[["Marlow", "The man I drew the cat for came back. He's worried. He says it isn't eating."], ["Norb", "What did you DO?"], ["Marlow", "I drew it a dinner."]],
		[["Marlow", "The tortoise opened his mouth on Friday. He looked right at me. Then he shut it again."], ["Norb", "He's working UP to it."], ["Marlow", "I've moved my chair."]]],
	"Bernadine": [
		[["Bernadine", "The lamp man came for his lamp, and a lady had bought it. She'd just put it in her car."], ["Norb", "What did he DO?"], ["Bernadine", "Now he buys it Mondays, and she buys it Wednesdays. They meet at the register, sugar. I take my time with the change."]],
		[["Norb", "I brought a box."], ["Bernadine", "Well, look at you, sugar. What's in it?"], ["Norb", "A smaller box."], ["Bernadine", "..."], ["Bernadine", "That's a start. Put it down anywhere."], ["Norb", "I'll need it BACK."]]],
	"Winona": [
		[["Winona", "The man with the wedding suit has written a book. It is called \"I Altered Myself\"."], ["Norb", "But it was YOU! You altered the SUIT!"], ["Winona", "I am thanked on page one. For the hanger."]],
		[["Winona", "Your mother was in. I told her about the corners."], ["Norb", "You said nobody ELSE would notice."], ["Winona", "She drops that stitch on purpose. She says it's how she'd know your coat from anybody's."]]],
	"Irma": [
		[["Irma", "Russell came back for his load."], ["Norb", "The one from AUGUST?"], ["Irma", "He wanted to add a sock."]],
		[["Irma", "Forty napkins this week, from Butter Street. It's always been forty-one."], ["Norb", "What happened to the OTHER one?"], ["Irma", "I don't repeat things, honey."], ["Norb", "..."], ["Irma", "I drove over there. The cat was on it."]]],
	"Tilda": [
		[["Tilda", "I found her. The lady that letter's addressed to."], ["Norb", "What did it SAY?"], ["Tilda", "She read it standing up. She laughed. She put it in her purse, and she bought a gravy boat."], ["Norb", "And you didn't ASK her?"], ["Tilda", "I gave her ten percent off the gravy boat."], ["Tilda", "She just said, \"Thank you.\" I'm going to die not knowing."]]],
	"Ramona": [
		[["Ramona", "The shirt lady's back. She wants to know what the cards see for his brother."], ["Norb", "What did you TELL her?"], ["Ramona", "Pants."]],
		[["Ramona", "I took that psychic test again."], ["Norb", "And?"], ["Ramona", "I got every single one wrong."], ["Norb", "EVERY one? But you'd have to KNOW them, to..."], ["Ramona", "They've asked me not to come back."]]],
	"Roscoe": [
		[["Roscoe", "The fifty year couple came back. It's about the little table between the beds."], ["Norb", "What's WRONG with it?"], ["Roscoe", "It's in the way."]],
		[["Norb", "You're not working NOW. Sing it."], ["Roscoe", "..."], ["Roscoe", "\"Mattress.\""], ["Norb", "..."], ["Roscoe", "\"Mattress.\""], ["Norb", "The second one goes DOWN. I didn't see that coming."]]],
	"Quincy": [
		[["Quincy", "The man with the trumpet didn't pawn it this year."], ["Norb", "Why NOT?"], ["Quincy", "His neighbors chipped in, my friend. They bought him lessons."]],
		[["Quincy", "I bought my watch back."], ["Norb", "From YOURSELF?"], ["Quincy", "I started high. I came down a little. I threw in the chain."], ["Quincy", "My wife says I was robbed."]]],
	"Edith": [
		[["Norb", "It HAPPENED. The something."], ["Edith", "And?"], ["Norb", "..."], ["Norb", "It was socks."], ["Edith", "Dismissed."]],
		[["Edith", "A fella from my old company wrote. He's found out what was in the second pot."], ["Norb", "WHAT was it?"], ["Edith", "He'll only tell the ones who asked for more."]]],
	"Mabel": [
		[["Mabel", "I had the idea! For the shoeboxes!"], ["Norb", "What IS it?"], ["Mabel", "SHOES!"]],
		[["Mabel", "The warranty ran out on the register!"], ["Norb", "So what's it CALLED?"], ["Mabel", "Patrick."], ["Norb", "That was FAST."], ["Mabel", "I've had it picked out since May."]]],
	"Juno": [
		[["Juno", "The guy who hums came back. He says the bike's stopped making the noise."], ["Norb", "What did you DO?"], ["Juno", "He's got a sore throat. I told him give it a week."]],
		[["Juno", "The tandem people were in. Both seats are worn exactly the same now."], ["Norb", "So it's FAIR."], ["Juno", "Yep. It's the pedals. They're brand new. They each thought it was the other one."]]],
	"Mr. Fenn": [
		[["Mr. Fenn", "I SIGNED YOUR MOTHER'S CARD, TOO! THE ONE FOR YOUR BIRTHDAY!"], ["Norb", "The one I'm not supposed to know ABOUT?"], ["Mr. Fenn", "..."], ["Mr. Fenn", "(What card?)"]]],
	"Bruno": [
		[["Bruno", "It was the butler."], ["Norb", "..."], ["Norb", "It's NEVER the butler."], ["Bruno", "Thirty years I say the butler! The one night I say the gardener!"], ["Norb", "He was WAITING for you, Bruno."]],
		[["Bruno", "Last night my wife gets to page ten, and she doesn't say \"huh\"."], ["Norb", "What did she SAY?"], ["Bruno", "\"Oh, no.\" And then she puts the light out, chief. She puts the light OUT."]]],
	"Odessa": [
		[["Odessa", "Mr. Alvarez's dog got a letter today."], ["Norb", "From WHO?"], ["Odessa", "From me. We're working it out."]],
		[["Odessa", "That boy who mailed himself to his grandma? She sent him home."], ["Norb", "How?"], ["Odessa", "Same way. She put a bow on him. She asked me what it'd cost to insure him, and we both had to stand there a minute."]]],
	"Dr. Iris": [
		[["Dr. Iris", "The Sheriff took his eye test over again. This time I made him stay in the chair."], ["Norb", "And?"], ["Dr. Iris", "He read me the truck."], ["Norb", "From IN here?"], ["Dr. Iris", "Both lines. And the phone number."]]],
	"Loretta": [
		[["Loretta", "The doctor came in!"], ["Norb", "The one who was due on THURSDAY?"], ["Loretta", "He's got a toothache, sweetie. He wanted to know if there was anybody who could see him."], ["Norb", "What did you tell him?"], ["Loretta", "I said the doctor's running late."]]],
	"Mr. Merriweather": [
		[["Mr. Merriweather", "A gentleman stopped in about a canoe, sir."], ["Norb", "The UNCLE'S canoe?"], ["Mr. Merriweather", "His own, as it turns out. He'd been looking for it since he was a young man. The family asked if he'd care to say a few words."], ["Norb", "What did he SAY?"], ["Mr. Merriweather", "\"So THAT'S where.\" It brought the house down."]]],
	"Bernadette": [
		[["Bernadette", "The fella with the map on his back was in. He wanted a \"YOU ARE HERE\"."], ["Norb", "But he MOVES. Where did you PUT it?"], ["Bernadette", "Between the shoulders, hon. Wherever he goes, that's where he is."], ["Norb", "...That's the most accurate map in OHIO."]]],
	"Randy": [
		[["Randy", "My manager quit."], ["Norb", "I thought you MADE UP your manager."], ["Randy", "..."], ["Randy", "We had a cake. It was a very nice send off. I had to eat for two."]],
		[["Randy", "That fella came back to thank me again."], ["Norb", "Was he YELLING?"], ["Randy", "Friend, this time he brought his wife. She's got more range."]]],
	"Dunk": [
		[["Dunk", "The cow came back."], ["Norb", "For another WASH?"], ["Dunk", "She had the punch card, man. She's one away."]]],
	"Josephine": [
		[["Josephine", "Remember the hat that landed on the horse? He bought the horse."], ["Norb", "He could've just asked for the HAT."], ["Josephine", "He said it looked better on the horse. That's page one, two and three."]]],
	"*": [
		[["*", "I found the form for coming back."], ["Norb", "Is it BLANK?"], ["*", "No. They're all filled in. There's one for every Monday."], ["*", "...That's my handwriting."]]],
	"Dr. Pawlowski": [
		[["Dr. Pawlowski", "The dog who ate the clock's back in."], ["Norb", "Is he SICK?"], ["Dr. Pawlowski", "No. He's early."]],
		[["Dr. Pawlowski", "That parrot's started talking again."], ["Norb", "What did he SAY?"], ["Dr. Pawlowski", "\"And another thing.\""]]],
	"Paulie": [
		[["Paulie", "The guy from the health department wrote to me. \"Your Holiness.\""], ["Norb", "You've got to TELL him."], ["Paulie", "I did! He said that's just what the Pope would say."]]],
	"Juniper": [
		[["Juniper", "The man on the laptop let me read his screenplay."], ["Norb", "How does it END?"], ["Juniper", "Somebody finally asks him if he's going to buy anything."], ["Norb", "And IS he?"], ["Juniper", "I don't know. I put down the pages, and I went over, and I asked him."]]],
	"Flo": [
		[["Flo", "You remember I said it's people on dates who have the lavender? That couple came in again."], ["Norb", "More LAVENDER?"], ["Flo", "Two vanillas, sweetheart. I think it's serious."]]],
	"Otto": [
		[["Otto", "Bertram asked for you."], ["Norb", "He DID?"], ["Otto", "I say many names to him, while I work. For most, nothing. For yours, a bubble."], ["Norb", "..."], ["Otto", "Also for \"butter\"."]]],
	"Vivian": [
		[["Vivian", "My husband came out from behind the curtain."], ["Norb", "What HAPPENED?"], ["Vivian", "A new review. \"The man behind the curtain has a kind cough.\""], ["Norb", "So where is he NOW?"], ["Vivian", "Back there. He's working on the cough."]]],
	"Fitz": [
		[["Fitz", "Somebody ordered a diet yesterday, mister. I served it. I said, \"There you go, sir.\" I smiled."], ["Norb", "You SMILED at it?"], ["Fitz", "Then I went in back, and I drank a root beer, standing up, like a man in a western."]]],
	"Bunny": [
		[["Bunny", "Juan gave me my onions back."], ["Norb", "Is the feud OVER?"], ["Bunny", "He'd grilled them, hon. They were perfect. It's war."]]],
	"Juan": [
		[["Juan", "This morning, my friend, the truck would not start."], ["Norb", "So you're STUCK here."], ["Juan", "No, no. If it doesn't move, it's a restaurant. I've put out a chair."]]],
	"Hattie": [
		[["Hattie", "You know that fella who always says he'll just have the one?"], ["Norb", "What did he do THIS time?"], ["Hattie", "He had the one. Paid up, and went home."], ["Hattie", "I called his wife, baby. She's worried, too."]]],
	"Chalky": [
		[["Chalky", "The lady in the raincoat came by."], ["Norb", "Did she PLAY?"], ["Chalky", "Didn't take the coat off. She looked at the table, she moved one ball half an inch, and she said good night."], ["Norb", "WHY?"], ["Chalky", "I've been trying to sink it since. It can't be done, String."]]],
	"Imogen": [
		[["Imogen", "Somebody clapped last night, darling. Not at the picture. At the curtain."], ["Norb", "At your HAND?"], ["Imogen", "I put it back out."], ["Imogen", "I took a bow with it. From the wrist."]]],
	"Anton": [
		[["Anton", "The Comet has given me a mug, monsieur."], ["Norb", "With your NAME on it?"], ["Anton", "It says \"TONY\"."], ["Anton", "It is an outrage. I keep it in the safe."]]],
	"Cal": [
		[["Cal", "It happened, man. The ice machine said it."], ["Norb", "WHAT did it say?"], ["Cal", "\"Clunk.\""], ["Norb", "..."], ["Cal", "I know. I thought it'd be longer."]]],
	"Mrs. Crimm": [
		[["Mrs. Crimm", "Mrs. Hendershot's been back, dear. She makes it two hundred and twelve."], ["Norb", "So you've made THREE."], ["Mrs. Crimm", "No, dear. She brought those with her. She said she couldn't leave it at a number like that."]]],
	# around town, up town, and out by the edges
	"Odell": [
		[["Odell", "The man in Cleveland called. He's lost count."], ["Norb", "What did you SAY?"], ["Odell", "I said, \"Welcome to Oodlemart.\" He said, \"One.\""]],
		[["Odell", "A lady stopped today. She said, \"Hello, Odell. How are YOU?\""], ["Norb", "And?"], ["Odell", "Well, I had nothing ready, son. I told her where the bathrooms were."]]],
	"Rhonda": [
		[["Norb", "I tried aisle six. It's LIGHT BULBS."], ["Rhonda", "Well? Did anything come to you?"]],
		[["Rhonda", "They've moved the machine to Cleveland. The one that knows what people are going to buy."], ["Norb", "WHY?"], ["Rhonda", "It told them what THEY were going to buy."], ["Norb", "What was it?"], ["Rhonda", "A machine."]],
		[["Rhonda", "I sat down today."], ["Norb", "WHERE?"], ["Rhonda", "Patio furniture. Eleven minutes. I very nearly bought it."]]],
	"Tyler": [
		[["Tyler", "I found the left handed spatulas."], ["Norb", "There ARE some?"], ["Tyler", "It's the same box. You just turn it around."]],
		[["Tyler", "They finally gave me a name tag. It says \"TRAINEE\"."], ["Norb", "How long have you WORKED here?"], ["Tyler", "Two years. There's a lady who calls me Tray."]]],
	"Lyle": [
		[["Lyle", "I had the dream again."], ["Norb", "With the RAKE?"], ["Lyle", "I got the rake out. I looked at you. And I said, \"No. He's not ready.\""], ["Norb", "...Thank you, Lyle."]],
		[["Lyle", "Your mother brought you in once. You were six."], ["Norb", "I stayed in the CAR. You had to cut the air next to me, through the window."], ["Lyle", "I only charged her half."]]],
	"Marlene": [
		[["Marlene", "The man who robbed us came in. He'd be ninety."], ["Norb", "To rob you AGAIN?"], ["Marlene", "To bring back the ice pack, dear. He'd had it cleaned."]],
		[["Norb", "Do you keep SECRETS here?"], ["Marlene", "In the vault, dear."], ["Norb", "How many have you GOT?"], ["Marlene", "They're nearly all yours. You talk while you fill in the slip."]]],
	"Monty": [
		[["Monty", "The projector stopped last night, sir. For four seconds."], ["Norb", "What HAPPENED?"], ["Monty", "Nobody knew what to do, sir. The creature and I just looked at each other."]],
		[["Monty", "We had a second person in on Friday, sir. He laughed at the sad part."], ["Norb", "That's OUTRAGEOUS."], ["Monty", "So I listened to it again, sir. And do you know, he's right."]]],
	"Noreen": [
		[["Noreen", "I found two that match!"], ["Norb", "Two WHAT?"], ["Noreen", "SOCKS, hon! Nineteen years! I've framed them!"], ["Norb", "Whose ARE they?"], ["Noreen", "Some fella's. He's been in twice. I can't give them back NOW."]],
		[["Noreen", "That dentist came back. Gravy, all down the front."], ["Norb", "Did you get it OUT?"], ["Noreen", "Four minutes. He calls me \"Doctor\" now. So I told him to floss."]]],
	"Gladys": [
		[["Gladys", "I had a call! A real one! SMOKE!"], ["Norb", "Was it a FIRE?"], ["Gladys", "It was a barbecue. I stood next to it with the hose for three hours. They made me a plate."]],
		[["Gladys", "I've got another volunteer."], ["Norb", "WHO?"], ["Gladys", "Young fella. He was on the other side of the window with a bucket. I waved, and he waved. That's how they got ME."]]],
	"Otis": [
		[["Otis", "I won one."], ["Norb", "Against YOURSELF?"], ["Otis", "He stood up. He shook my hand. I bought him a coffee."], ["Norb", "Who DRANK it?"], ["Otis", "We went halves."]],
		[["Otis", "He's not back from the sandwich."], ["Norb", "How long's it BEEN?"], ["Otis", "Since Thursday. So I moved his bishop. I'm waiting to see if he says anything."]]],
	"Pastor Faye": [
		[["Pastor Faye", "We used all the chairs, dear. All two hundred and six."], ["Norb", "Who CAME?"], ["Pastor Faye", "Everybody whose screen door he'd ever fixed. I had to stand."], ["Norb", "...That's a lot of DOORS."], ["Pastor Faye", "It was, wasn't it?"]],
		[["Pastor Faye", "Somebody rang the bell at four this morning."], ["Norb", "It wasn't ME."], ["Pastor Faye", "I know, dear. It was only the once, and very politely. They left a roll on the step."]]],
	"Darlene": [
		[["Darlene", "It moved again, hon. Four inches."], ["Norb", "Which WAY?"], ["Darlene", "BACK. I think it only wanted to see."]],
		[["Darlene", "Rudy found the boot."], ["Norb", "WHERE?"], ["Darlene", "On his foot. It's the OTHER one he'd lost. He's gone back out, hon."]]],
	"Roberta": [
		[["Norb", "I came on THURSDAY. To see who's in charge."], ["Roberta", "And?"], ["Norb", "There was a sign on the window. \"BACK FRIDAY.\""], ["Roberta", "That's me. I'm very hard to get hold of."]],
		[["Roberta", "We've got a tenth flag."], ["Norb", "Whose IS it?"], ["Roberta", "It's got a sandwich on it, and a phone number. We think it's a menu."], ["Norb", "But you put it UP?"], ["Roberta", "It's doing very well up there."]]],
	"Nurse Ginny": [
		[["Norb", "How are your FEET?"], ["Nurse Ginny", "...You're the first person who's ever asked twice."], ["Norb", "I wrote it DOWN."], ["Nurse Ginny", "They're better. Thank you, Norbert."]],
		[["Nurse Ginny", "We found your radio dial. It was behind the cabinet. You never swallowed it."], ["Norb", "..."], ["Norb", "Then what's been HUMMING?"]]],
	"Virgil": [
		[["Virgil", "Another ski came in."], ["Norb", "The RIGHT one?"], ["Virgil", "Another left. I've strapped them together. They'll go fine, as long as you want to go around."]],
		[["Virgil", "One of the spares got out on Tuesday."], ["Norb", "It DROVE?"], ["Virgil", "It rolled. Eleven feet. We're thinking of giving it a number."]]],
	"Lucille": [
		[["Lucille", "The man who does owls was asking about you."], ["Norb", "What did he SAY?"], ["Lucille", "\"Who?\""]],
		[["Lucille", "Your mom finished the mug."], ["Norb", "In LETTING GO?"], ["Lucille", "Well, that's the last class. She's still holding the handle."]]],
	"Morty": [
		[["Morty", "I found out whose turn it is."], ["Norb", "WHOSE?"], ["Morty", "Mine. Since March. I've been very rude."]],
		[["Morty", "We had a reunion. The navy. Four of us stood on a pier, and looked for Ohio."], ["Norb", "Did you SEE it?"], ["Morty", "We thought we did. It was a boat."]]],
	"Alma": [
		[["Alma", "He took one card. Watch the ears."], ["Norb", "They haven't MOVED."], ["Alma", "I know. It's either a flush, or he's asleep."]],
		[["Alma", "My husband came out of the garage, once. For my birthday."], ["Norb", "What did he SAY?"], ["Alma", "He said, \"It's bigger out here.\" And then we danced, dear."]]]
}


static func box() -> Dictionary: return Extras.box("regulars")


static func medal(id: String) -> bool: return id == "regulars" and box().size() >= ENOUGH


static func left() -> Array:
	var n := box().size()
	return [["Shopkeepers, and how it all came out", mini(n, ENOUGH), ENOUGH, "They don't tell you the whole of a thing the first time. Go back.", "Say hello to somebody in a store a few more times."]] if n > 0 else []


## What somebody says the nth time (from 1): what they always say, then how it came out, and around again.
static func says(who: String, talk: Array, n: int) -> Array:
	var more: Array = MORE.get(who, [])
	var i := (n - 1) % (talk.size() + more.size())
	if i < talk.size(): return talk[i]
	if i == talk.size() + more.size() - 1: box()[who] = true
	return more[i - talk.size()]


## How many times it takes to hear the whole of it.
static func turns(who: String, talk: Array) -> int: return talk.size() + MORE.get(who, []).size()


## Everybody in MORE is somebody who stands in a store, and hears it out.
static func robot(_g: Game) -> void:
	var had := {}
	for id: String in Shops.inside(): had[Shops.info(id).who] = Shops.all()[id].TALK
	for id: String in Services.all().keys().filter(func(k: String) -> bool: return not Services.never(k)):
		var w: Variant = Services.info(id).who
		had["*" if w is Array else w] = Services.all()[id].TALK
	for id: String in Eats.all():
		had[Eats.info(id).who] = Eats.all()[id].TALK
		if "THEIRS" in Eats.all()[id]: had.merge(Eats.all()[id].THEIRS)
	for d: Dictionary in [Uptown.TALK, Landmarks.TALK, CvTown.TALK]: had.merge(d)
	for w: String in MORE:
		if not had.has(w):
			push_error("ROBOT FAILED: nobody in a store is called " + w)
			continue
		var heard := {}
		for n in turns(w, had[w]): heard[str(says(w, had[w], n + 1))] = true
		if heard.size() != turns(w, had[w]) or not box().has(w): push_error("ROBOT FAILED: %s doesn't get to the end" % w)
	if not medal("regulars"): push_error("ROBOT FAILED: no medal for regulars")
	print("regulars: %d of them" % box().size())
