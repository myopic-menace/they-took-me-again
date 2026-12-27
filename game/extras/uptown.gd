class_name Uptown
extends RefCounted
## Upper Pudding: a walk from the end of Maple Street. Oodlemart, where he can buy things for people, or a machine for his own
## messages. A barber, a bank, a cinema, a laundry, a fire department of one, an inn that won't let him in, and two people in a
## van who've missed an exit. The place is in up_places.gd, and what's in it in up_props.gd.
##
## Extras.box("uptown"): got (what he's holding), given {who: true}, carts, next_cart, insoles, machine, heard, next_msg,
## van (how many times they've been), next_van, inn (knocks), plugs, t_<who> (how far through what they say).

const GREET := "Odell"
const BOSS := "Rhonda"
const DRIVER := "The Driver"
const MAPS := "The Navigator"
const LOOKS := {
	GREET: {"skin": "7a5038", "hair": "e8e4dc", "hair_style": "short", "top": "1f6a72", "legs": "4a4a50", "badge": true, "glasses": "c8a040", "tall": 0.93},
	BOSS: {"skin": "e0b090", "hair": "c8a060", "hair_style": "bun", "top": "ffd24a", "legs": "2a4a50", "badge": true, "tall": 0.99},
	"Tyler": {"skin": "e8c0a0", "hair": "4a3020", "hair_style": "long", "top": "1f6a72", "legs": "3a3a48", "badge": true, "tall": 1.06},
	"Lyle": {"skin": "d8a07c", "hair": "1e1a1c", "hair_style": "short", "beard": "tache", "top": "f0ece0", "legs": "2a3a5a", "apron": "d8e4e8", "belly": 0.3, "tall": 0.98},
	"Marlene": {"skin": "e8c0aa", "hair": "8a3a4a", "hair_style": "curlers", "dress": "3a4a3a", "glasses": "2a2a2a", "tall": 0.92},
	"Monty": {"skin": "e0b898", "hair": "b8b0a4", "hair_style": "short", "top": "7a2434", "print": "e8c050", "legs": "2a2430", "tie": "e8c050", "tall": 1.02},
	"Noreen": {"skin": "a87250", "hair": "3a2a24", "hair_style": "bun", "dress": "7ab0c0", "pat": 8, "apron": "f0ece0", "belly": 0.3, "tall": 0.95},
	"Gladys": {"skin": "e8c8b4", "hair": "f0eee8", "hair_style": "bun", "top": "e8c040", "legs": "e8c040", "belt": "c8402e", "hat": "cap", "tall": 0.8},
	"Otis": {"skin": "8a5a40", "hair": "d8d4cc", "beard": "full", "top": "6a5a7a", "pat": 16, "legs": "4a4038", "hat": "straw", "tall": 0.97},
	DRIVER: {"skin": "e8b898", "hair": "e0c070", "hair_style": "long", "top": "f0a030", "legs": "4a6a9a", "hat": "cap", "shoes": "c8742a", "tall": 0.98},
	MAPS: {"skin": "8a5638", "hair": "2a1a16", "hair_style": "long", "top": "3aa89a", "legs": "d8d0c0", "glasses": "e8c040", "shoes": "e05a8a", "tall": 0.96},
}
const NAMES := {GREET: "8ad8d0", BOSS: "ffd24a", "Tyler": "9ac8c0", "Lyle": "e88a7a", "Marlene": "a8c89a", "Monty": "e8a0a8", "Noreen": "9ad0e0", "Gladys": "ffe070", "Otis": "c0a8d8", DRIVER: "ffb050", MAPS: "6ae0c8", "Somebody At The Door": "a8ffd8"}
const PLACES := {"up_town": {"door": "in", "out": "up_out", "zoom": 13.0, "cases": true, "notes": [[10, 6, "COMICS!!"], [24.5, 6, "Lyle (SCISSORS)"], [39, 5, "Bank. My $1.12"], [55.5, 3, "ROW F"], [72.5, 5, "Socks (LEFT)"], [87, 5, "Fire bike"], [102, 3, "NOT LETTING ME IN"], [18, 34, "Pudding"], [62, 27, "OODLES"], [62, 54, "loose carts"], [99, 46, "a cow??"]]}}
const NEWS := {"uptown": {"when": ["card", 5], "in": "pudding", "thing": "up_way", "say": ["There's more town", "Upper Pudding. The turn's just past Circuit Barn."], "c": "8ad8d0"}}
const MEDALS := {"presents": ["Everybody Got Something", "I'm not generous. I'm building a network of people who owe me a fork.", "Find the right present for eleven people."], "carts": ["Shepherd", "They follow me now. They can tell I'm kind.", "Bring home twenty stray shopping carts."]}

## Everything he can buy: [id, name, price, aisle, who it's for, what he says as he picks it up]. The aisle says where, not who.
const GOODS := [
	["bread", "\"REGULAR BREAD\"", 3, 1, "Regular Steve", "It says \"REGULAR BREAD\". In big letters. For somebody who'd want people to know."],
	["cherries", "A can of cherries, for a pie", 4, 2, "Sheriff Buckley", "\"PIE CHERRIES. FOR PIE.\" I know a man who'd want these, and wouldn't want to be SEEN wanting them."],
	["pan", "A loaf pan. With a lid", 12, 3, "Mom", "It's a loaf pan. It's got a lid. Somebody's been using the same tin since before I was born."],
	["stamp", "A rubber stamp. It says \"SHH\"", 8, 4, "Ms. Quill", "It's a stamp. You press it, and it says \"SHH\". It'd save somebody a lot of breath."],
	["polish", "Gnome polish", 7, 6, "Mrs. Hendershot", "\"FOR ALL SMALL OUTDOOR MEN.\" One bottle does eight. I know somebody with nine."],
	["bell", "A cowbell. Number 48", 10, 6, "Gus", "It's got \"48\" on it. I know a man with forty seven."],
	["night", "A nightlight. It's a duck", 6, 7, "Brad", "It's a duck, and it glows. I know a grown man with a ring light who'd never, ever ask."],
	["puzzle", "A jigsaw. 500 pieces of a beach", 9, 7, "Wanda", "It's a beach. With nobody ON it. For somebody who's had people on her since five in the morning."],
	["cushion", "A cushion, for a stool", 8, 8, "Dot", "It's for a stool. For somebody who's been behind one counter for nineteen years."],
	["cozy", "A cozy, for a microwave", 9, 10, "Kiran", "It's a little jacket. For a microwave. I know exactly ONE person."],
	["strap", "An accordion strap", 11, 10, "Lonesome Lou", "Why's an accordion strap in electric? ...Because it's for somebody on the radio."],
	["plugs", "Earplugs. Pack of forty", 5, 5, "", "\"BLOCKS ALL KNOWN SNORES.\" I don't need these. I don't snore. I've got a whole STREET that says I do."],
	["insoles", "Insoles. \"WALK LIKE A MAN HALF YOUR FEET\"", 30, 5, "", "They're going in. Right now. In the aisle."],
	["machine", "An answering machine", 40, 10, "", "People could call me, and I wouldn't have to be there. That's the dream."],
]
## What happens when he gives it to them.
const THANKS := {
	"Regular Steve": [["Regular Steve", "BREAD. OF THE REGULAR KIND."], ["Norb", "I saw it, and I thought of you."], ["Regular Steve", "YOU THOUGHT OF ME. AND YOU THOUGHT: \"REGULAR\"."], ["Norb", "...It was the first word I thought."], ["Regular Steve", "THIS IS THE BEST DAY. I WILL PUT IT WITH THE LAMPS."]],
	"Sheriff Buckley": [["Sheriff Buckley", "What's this, son?"], ["Norb", "It's nothing. It's a can."], ["Sheriff Buckley", "It says \"for pie\"."], ["Norb", "I didn't read it."], ["Sheriff Buckley", "...I didn't either."], ["Sheriff Buckley", "I'm putting it in the EVIDENCE drawer. You're a good boy, Norbert."]],
	"Mom": [["Mom", "Oh, hon. It's got a lid."], ["Norb", "It's just a pan."], ["Mom", "Where'd you get the money?"], ["Norb", "I EARNED it. In small amounts. From people."], ["Mom", "..."], ["Mom", "I'm not crying, hon. It's the onion."], ["Norb", "There ISN'T an onion."], ["Mom", "There's going to be."]],
	"Ms. Quill": [["Norb", "It's a present. You press it on people."], ["Ms. Quill", "*STAMP*"], ["Norb", "...That's my hand."], ["Ms. Quill", "I know what it is, Mr. Plunkett."], ["Ms. Quill", "I've been shushing for twenty four years. I've got a dent in my lip. Thank you."]],
	"Mrs. Hendershot": [["Mrs. Hendershot", "Gnome polish! Now, how did you know they were looking dull, dear?"], ["Norb", "I observe."], ["Mrs. Hendershot", "I'll do Reginald first. He's been a bit down."], ["Norb", "He's a gnome."], ["Mrs. Hendershot", "So he's got further to go up, dear. It's going in the log. \"NORBERT. NICE. 1.\""]],
	"Gus": [["Gus", "Forty eight."], ["Norb", "You've got forty seven cows."], ["Gus", "Yep."], ["Norb", "So it's for the next one."], ["Gus", "..."], ["Gus", "I'd stopped at forty seven. Didn't know why. Didn't have the bell."], ["Gus", "...Yep."]],
	"Brad": [["Brad", "Bro. What is this? Is this a duck?"], ["Norb", "It glows. It's for if you wanted to SEE something. At night. For content."], ["Brad", "..."], ["Brad", "Does it stay on? Like all the way till morning?"], ["Norb", "Nine hours."], ["Brad", "...That's fake. That's so fake. Can I keep it?"]],
	"Wanda": [["Wanda", "What's all this, sugar?"], ["Norb", "It's a beach. It's got nobody on it. You'd have to do it sitting down."], ["Wanda", "..."], ["Wanda", "Five hundred pieces. Nobody asking me for ketchup."], ["Norb", "Can I have some ketchup?"], ["Wanda", "You can have the BOTTLE, hon."]],
	"Dot": [["Dot", "What do I owe you?"], ["Norb", "Nothing. It's a present."], ["Dot", "What's the catch?"], ["Norb", "There isn't one."], ["Dot", "..."], ["Dot", "I'm charging you fifty cents less. For a week. Don't tell anybody. They'll want kindness."]],
	"Kiran": [["Kiran", "Dude. It's a jacket."], ["Norb", "For Number Four. You said she gets cold."], ["Kiran", "You REMEMBERED that?"], ["Norb", "It's in the file."], ["Kiran", "...It's got her little window and everything. I'm not going to tell the other ones who it's from, man. They'd all want to meet you."]],
	"Lonesome Lou": [["Lonesome Lou", "A strap. The old one's string, friend. It's been string since '91."], ["Norb", "I could HEAR it. There's a sort of twang. At four in the morning."], ["Lonesome Lou", "You're up at four?"], ["Norb", "SOMEBODY'S got to be."], ["Lonesome Lou", "..."], ["Lonesome Lou", "Well, then. This next one's for you."]],
}
const NOPE := [["For me? It's lovely. It's not for me, though, is it.", "It might be somebody's."], ["What would I do with that?", "...I hadn't gotten that far."], ["That's very kind. No.", "It's a no with a KIND in it. I'll take it."]]

## What the people up there say, a bit at a time and then round again.
const TALK := {
	GREET: [
		[[GREET, "Welcome to Oodlemart!"], ["Norb", "I'm only looking."], [GREET, "Welcome to Oodlemart, then, son. I've got to say it. There's a man in Cleveland who counts."], ["Norb", "What if you didn't?"], [GREET, "Nobody knows. He's never stopped counting long enough to say."]],
		[[GREET, "Eighty four, I am. I retired in '89. I was home for one afternoon."], ["Norb", "What happened?"], [GREET, "Nothing. That's what happened. So I came down here and started saying hello."]],
		[[GREET, "Somebody's left the carts all over town again. Two dollars each, if you bring them in."], ["Norb", "That's not a job. I don't do jobs."], [GREET, "It's not a job. It's a rescue."], ["Norb", "...I do rescues."]],
		[[GREET, "You know what most folks say back to me?"], ["Norb", "\"Hello\"?"], [GREET, "\"Bathrooms?\""]],
		[[GREET, "Welcome to... oh, it's you. Come in, come in."], ["Norb", "You didn't SAY it."], [GREET, "That's for customers, son."]]],
	BOSS: [
		[[BOSS, "Hi there! Are you finding everything?"], ["Norb", "Not yet. I've been at it since 1994."], [BOSS, "...Have you tried aisle six?"]],
		[[BOSS, "I've been on my feet since Tuesday."], ["Norb", "It IS Tuesday."], [BOSS, "Then I'm doing better than I thought."]],
		[["Norb", "Who's in charge here?"], [BOSS, "I am."], ["Norb", "Who's in charge of YOU?"], [BOSS, "Cleveland."], ["Norb", "The whole city?"], [BOSS, "It feels like it."]],
		[[BOSS, "We've got a machine that tells us what people are going to buy."], ["Norb", "What am I going to buy?"], [BOSS, "It says \"no\"."], ["Norb", "...It's good."]]],
	"Tyler": [
		[["Norb", "Do you work here?"], ["Tyler", "I've got the shirt."], ["Norb", "That's not an answer."], ["Tyler", "Yeah, that's what Rhonda said."]],
		[["Tyler", "I'm stacking the beans so you can't see me behind the beans."], ["Norb", "I can see you."], ["Tyler", "I need more beans."]],
		[["Tyler", "Somebody asked me for a left handed spatula. So I went out back, and I stood there for five minutes, and I came in and said no."], ["Norb", "Did you look?"], ["Tyler", "I looked at the sky. It was nice."]],
		[["Tyler", "Are you the guy from the internet?"], ["Norb", "...I'm A guy from the internet."], ["Tyler", "My mom says you were right about the birds."], ["Norb", "Tell your mother there's a meeting."]]],
	"Lyle": [
		[["Lyle", "Sit down."], ["Norb", "No."], ["Lyle", "I'd only tidy it up. Around the neck."], ["Norb", "It's insulation."], ["Lyle", "I dream about it, you know. In the dream I've got a rake."]],
		[["Lyle", "Thirty one years I've cut this town. I've done everybody but you."], ["Norb", "And THAT'S why I'm the only one who knows anything."], ["Lyle", "..."], ["Lyle", "I can't rule it out."]],
		[["Lyle", "The Sheriff has a trim. Gus has a trim. Your mother has a set, every Friday, and she talks about you the whole time."], ["Norb", "What does she say?"], ["Lyle", "That's between a woman and her barber."], ["Norb", "...Is it bad?"], ["Lyle", "Takes me two hours to do forty minutes of hair. What do you think?"]],
		[["Norb", "How much to not cut it?"], ["Lyle", "Four dollars."], ["Norb", "That's the same as cutting it."], ["Lyle", "It's a lot harder."]]],
	"Marlene": [
		[["Marlene", "Good {part}, and welcome to First Pudding Savings. Name?"], ["Norb", "I can't tell you that."], ["Marlene", "One dollar and twelve cents, Mr. Plunkett."], ["Norb", "...How did you know?"], ["Marlene", "There's only the one account."]],
		[["Norb", "Where do you keep the money?"], ["Marlene", "What money?"], ["Norb", "MY money!"], ["Marlene", "It's in my purse, dear. I know which one's yours. It's got a sticker on it."]],
		[["Marlene", "You've earned some interest."], ["Norb", "How much?"], ["Marlene", "I don't mean the money. I've been wondering how you are."]],
		[["Marlene", "We were robbed once. 1967. He got as far as the vault."], ["Norb", "And then?"], ["Marlene", "He walked into the wall. I put ice on it. He opened an account."], ["Norb", "I thought there was only ONE account."], ["Marlene", "He closed it. He got the ice."]]],
	"Monty": [
		[["Monty", "One for the film, sir?"], ["Norb", "Which film?"], ["Monty", "The film, sir."], ["Norb", "How long's it been on?"], ["Monty", "Since it came out, sir. 1961. It'd be rude to stop it now."]],
		[["Monty", "I know every word."], ["Norb", "Go on, then."], ["Monty", "\"Aaaaaaaah.\""], ["Norb", "...That's REALLY good."], ["Monty", "That's page one, sir."]],
		[["Norb", "What happens at the end?"], ["Monty", "They find it was only lonely, sir. It wanted to watch the film."], ["Norb", "Does it get to see the film?"]],
		[["Monty", "I must ask you not to sit in Row F."], ["Norb", "There ISN'T a Row F."], ["Monty", "Thank you, sir. You'd be amazed how many try."]]],
	"Noreen": [
		[["Noreen", "Is that robe a WASH robe, or a robe you've washed?"], ["Norb", "It's a robe with a history."], ["Noreen", "I can see that, hon. That's a 1988 collar. They don't make them that kind any more."]],
		[["Noreen", "I've been in here nineteen years, and I've never found two that match."], ["Norb", "Two what?"], ["Noreen", "Socks. People. Take your pick."]],
		[["Norb", "What does the \"Doctor\" stand for? In \"Spin Doctor\"?"], ["Noreen", "I got the stains out of a dentist, once. He said, \"You should have been a doctor.\" So I got a sign."]],
		[["Noreen", "You can tell everything about a man from his pockets. Ticket stubs. Half a mint. You know what's in yours?"], ["Norb", "You've been in my pockets?"], ["Noreen", "Your mother brings them in. It's lists. It's all lists. And one drawing of your cat."]]],
	"Gladys": [
		[["Gladys", "Is it a fire?"], ["Norb", "No."], ["Gladys", "...Is it a cat?"], ["Norb", "No."], ["Gladys", "Well, I've got my HAT on now."]],
		[["Norb", "Are you the whole fire department?"], ["Gladys", "I volunteered. In 1952. They asked who else was volunteering, and I looked around, and it was a mirror."]],
		[["Gladys", "I've put out twelve fires. Ten were birthday cakes."], ["Norb", "And the other two?"], ["Gladys", "They were birthday cakes too. But big."]],
		[["Gladys", "Ninety one, I am. I still go down the pole."], ["Norb", "There's no upstairs."], ["Gladys", "That's what makes it HARD, son."]]],
	"Otis": [
		[["Otis", "Shh. He's thinking."], ["Norb", "Who's thinking?"], ["Otis", "Black."], ["Norb", "There's nobody there."], ["Otis", "That's why it's taking him so long."]],
		[["Otis", "I play myself. I've lost four thousand games."], ["Norb", "So you've WON four thousand games."], ["Otis", "..."], ["Otis", "Well, now. I never once looked at it from over there."]],
		[["Norb", "Who's better? You or you?"], ["Otis", "He's better. But I want it more."]],
		[["Otis", "You want to sit in for Black? He's gone to get a sandwich."], ["Norb", "I'd have you in four."], ["Otis", "Four moves?"], ["Norb", "Four hours. I move slowly. It's PSYCHOLOGICAL."], ["Otis", "...He's not going to like you."]]],
}
## Where they stand: [x, z, turn, how]. Otis goes home when it's dark, and the inn only wakes up then.
const STAND := {GREET: [62.8, 44.6, 200, "stand"], BOSS: [70.8, 43.4, 0, "stand"], "Tyler": [54.0, 31.6, 180, "stand"], "Lyle": [24.2, 10.6, 0, "stand"], "Marlene": [38.8, 8.4, 0, "stand"], "Monty": [57.4, 13.6, 330, "stand"], "Noreen": [71.0, 9.8, 0, "stand"], "Gladys": [85.4, 12.6, 20, "stand"], "Otis": [27.0, 34.8, 0, "sit"]}

## The inn. A knock at a time.
const KNOCKS := [
	[["Norb", "*KNOCK KNOCK*"], ["Somebody At The Door", "We're full."], ["Norb", "There isn't a single CAR out here."], ["Somebody At The Door", "They didn't come by car."]],
	[["Norb", "*KNOCK KNOCK*"], ["Somebody At The Door", "Do you snore?"], ["Norb", "No."], ["Somebody At The Door", "They ALL say that."], ["Norb", "I've got it in writing."], ["Somebody At The Door", "From who?"], ["Norb", "...From across the street."], ["Somebody At The Door", "Goodbye."]],
	[["Norb", "Can I see a room? I'm from the... Room Inspectorate."], ["Somebody At The Door", "Are you living?"], ["Norb", "Am I living where?"], ["Somebody At The Door", "That's a yes. It's extra."]],
	[["Norb", "What time's breakfast?"], ["Somebody At The Door", "Midnight. There's soup. There's chili. There's a shake, but it's more of a shiver."], ["Norb", "...I've never wanted to be let in anywhere so much."]],
	[["Somebody At The Door", "You again."], ["Norb", "You know me?"], ["Somebody At The Door", "We've got you down. You've got a table."], ["Norb", "When for?"], ["Somebody At The Door", "Oh, not for ages. AGES. You have a nice walk."]],
]
const PLUGS := [["Norb", "I've brought you earplugs. For the snoring. Forty pairs."], ["Somebody At The Door", "...Oh. Oh, that's so thoughtful."], ["Somebody At The Door", "Hold on."], ["Norb", "What's happening?"], ["Somebody At The Door", "They've gone straight through. They're on the floor. All eighty."], ["Norb", "Through your ears?"], ["Somebody At The Door", "Through everything, dear. But nobody's ever tried. We'll put you down for a room with a window."]]

## The van. One visit each, and then they only ever drive by.
const VAN_AT := [[24.0, 50.4, 90], [18.4, 41.8, 25], [62.2, 52.6, 96]]
const VISITS := [
	[[DRIVER, "It said \"NEXT EXIT\"."], [MAPS, "It said \"EXIT\". You added the \"NEXT\"."], [DRIVER, "Sir! Sir. Is this Ohio?"], ["Norb", "That's a very BIG question."], [MAPS, "I've got us on a lake."], [DRIVER, "The map's upside down."], [MAPS, "..."], [MAPS, "I've got us on a cloud."], ["Norb", "Which way are you going?"]],
	[[DRIVER, "Don't say it."], [MAPS, "I didn't say anything."], [DRIVER, "You were going to say \"fountain\"."], [MAPS, "I said \"left at the fountain\". I didn't say \"left, AT the fountain\"."], ["Norb", "You're IN the pudding."], [DRIVER, "We know we're in the pudding."], [MAPS, "It's actually very refreshing."], ["Norb", "I'll push. On three. I don't do three. On four."]],
	[[MAPS, "We found the exit."], ["Norb", "You did?"], [DRIVER, "It was the one before."], [MAPS, "It's ALWAYS the one before."], ["Norb", "What's that on the roof?"], [DRIVER, "That's a jackalope. It was here when we woke up."], [MAPS, "We've called it Exit."], ["Norb", "...So you HAVE found it."], [DRIVER, "..."], [MAPS, "He's been saving that. Look at his face. He's so happy."], [DRIVER, "Have this. It's off the dashboard. You've earned it."]],
]
const WAYS := ["\"Left. Then left. Then keep an open mind.\"", "\"Follow the birds. They're government. They've got GPS.\"", "\"Nobody's ever left. It's never come up.\""]
const BYES := [[MAPS, "He said left."], [MAPS, "We're following a PIGEON now. This is what you wanted."], [MAPS, "Well, that's us, then. I'll unpack."]]
const PASSING := ["That was it! THAT WAS IT!", "I said \"next\"!", "Is that the same cow?", "We've BEEN here! I know that pudding!", "You're holding it UPSIDE DOWN!"]

## On his answering machine.
const MESSAGES := [
	["Mom", "Hi, hon. It's Mom. I'm upstairs. ...I just wanted to see if it worked. Love you. Bye. ...How do I hang up? NORBERT! HOW DO I HANG UP?"],
	["Sheriff Buckley", "Norbert, it's Sheriff Buckley. That light you reported. It was the sun. ...It's gas. The sun's gas. I looked it up. So I was right."],
	["Mrs. Hendershot", "It's Ida, dear. I can see you're out. I can see you're out because I can see you. Turn around. ...No, the other way."],
	["Lonesome Lou", "This is Lou, up on the hill. Nobody called in tonight. So I thought I'd call out."],
	["Kiran", "Hey, man. It's Kiran. The microwaves say hi. ...Actually just the one."],
	["Regular Steve", "HELLO, NORBERT'S BOX. I AM SPEAKING TO A BOX. THIS IS A VERY REGULAR THING TO DO. HOW ARE YOUR LAMPS."],
	["Ms. Quill", "Mr. Plunkett. \"Saucers And You\" is now six thousand days overdue. I'm not angry. I'm just going to breathe for a minute."],
	["Dot", "It's Dot. You left a glove here. It's fifty cents. It's a dollar if you want both."],
	["Wanda", "Sugar, it's Wanda. There's a tender here that came out looking just like your cat. I've put it in the freezer. Come and see."],
	["Brad", "Bro. It's Brad. If you hear a noise, that's not me. I'm not scared. I'm just calling to check YOU'RE not scared. Bro? ...Bro?"],
	["Gus", "...Yep."],
	["Odell", "Welcome to Oodlemart! ...Sorry, son. Habit. It's Odell. There's a cart in the pond."],
	["Marlene", "Good {part}, this is First Pudding Savings. Your balance is one dollar and twelve cents. I'm just calling everybody. That's everybody."],
	["Gladys", "This is the fire department. There's no fire. I'm testing the line. ...If there was a fire, this is how I'd sound. FIRE!!"],
	["Somebody At The Door", "This is The Last Inn. We could hear you snoring last night. You were in your own bed. It's four miles."],
	["Mom", "It's Mom again, hon. I've made too much meatloaf. I've made the right amount of meatloaf. I've made meatloaf. Come up."],
	["A Beep", "Beeeeeeeeeep. ...Beep beep. Beeeep."],
	["The Navigator", "Hi. We met you by the fountain. We're at a phone booth. Could you look out of your window and tell us if we're outside?"],
]
## Left in the seat of a cart, by whoever had it last. It's every other one, and it's always the same handwriting.
const LISTS := [
	[["Norb", "There's a shopping list in this one. \"Bread. Soap. One pear.\""], ["Norb", "...There's a pear."]],
	[["Norb", "It's the same handwriting. \"Bread. Soap. Did you eat the pear?\""], ["Norb", "I DID eat the pear. That's not a shopping list. That's an interview."]],
	[["Norb", "\"Soap. Matches. It's getting cold. Tie your robe.\""], ["Norb", "I'm being watched. By somebody who's running low on soap."]],
	[["Norb", "I left a marble in this one, last time. It was in the middle. It's rolled up against the front."], ["Norb", "And there's a list. \"Bread. Thank you for the marble.\""], ["Norb", "It wasn't a present. It was a test."]],
	[["Norb", "\"Thank you for bringing him home. He wanders.\""], ["Norb", "It's a he. I've been driving him around by the ears."]],
	[["Norb", "I'm writing on the bottom of this one. \"WHO IS THIS?\" ...I've put \"please\"."]],
	[["Norb", "It's answered. \"Bread. Put him away, and watch your marble.\""], ["Norb", "...Watch it do what?"]]]
const HOME := Vector3(9.35, 0, 8.1) # where the machine sits
const STRAYS := [Vector3(28.6, 0, 44.6), Vector3(90.6, 0, 47.4), Vector3(43.6, 0, 30.6), Vector3(62.4, 0, 18.2), Vector3(9.4, 0, 39.4), Vector3(103.8, 0, 47.0), Vector3(47.0, 0, 55.2), Vector3(79.6, 0, 25.0), Vector3(30.6, 0, 25.4), Vector3(112.0, 0, 25.2), Vector3(14.0, 0, 30.4)]
const FACTS := [["up_town", "This street's called Upper Street. It's four inches lower than Maple. I took a marble."], ["up_town", "A store that size has its own weather. It rained in aisle six. That was a sprinkler. That's what they said."], ["up_town", "The average shopping cart travels eleven miles in its life. Nobody ever goes with it."], ["up_town", "There are nine aisles and the last one's ten. I want everybody to THINK about that."], ["@Lyle", "Beard hair grows five inches a year. Mine's been the same since 2003. It's resting."], ["@Marlene", "Money's only paper everybody agrees about. That's a cult. It's a good one. I'd join."], ["@Otis", "The man who invented the folding chair sat down to think about it. In what?"], ["@Gladys", "You can't put out a grease fire with water. You can't put out a birthday cake with a HOSE either. Not twice."], ["@Odell", "Hello was invented for the telephone. Before that people just walked up and stood there."], "The barcode on everything starts with the same two lines. I'm not going to tell you what they mean. I don't know. That's what they mean."]

const CASES := [
	{"id": "aisle9", "from": 3, "sticker": "question", "post": ["AISLE NINE FOUND", "It was next to aisle ten", "A missing aisle at Oodlemart was located this week by a customer in a bathrobe. \"We've no idea what you mean,\" said the staff, all nine of them, at once. Cleveland has been told that everything is fine. It is."],
		"title": "The Missing Aisle", "lead": "Oodlemart's got ten aisles. I've COUNTED them. There are nine. It goes seven, eight, ten. You don't just lose an aisle. That's forty feet of floor. What did they have on it? And who's buying it?",
		"stops": [
			{"at": "up_aisle10", "place": "up_town", "hint": "Oodlemart, in Upper Pudding. The turn's just past Circuit Barn. Look at the sign that says 10.", "talk": [["Norb", "Eight. TEN. There's eight feet between them. I've paced it."], ["Norb", "There's a mark on the ceiling, where a sign used to hang. It was the same size as the others."], ["Norb", "They didn't forget how to count. Somebody took nine down."], ["Norb", "The head office is in Cleveland. I'm going to write to them. They ought to know they've been robbed."]]},
			{"at": "@Tyler", "place": "up_town", "hint": "Somebody stacks these shelves. The one with the hair, at the back.", "talk": [["Norb", "What was in aisle nine?"], ["Tyler", "There's no aisle nine."], ["Norb", "You said that very fast."], ["Tyler", "We practiced."], ["Norb", "Who's \"WE\"?"], ["Tyler", "...Beans. I've got to do some beans."]]},
			{"at": "up_staff", "place": "up_town", "hint": "There's a door at the back, with no sign on it. Put an EAR on it.", "talk": [["Norb", "It's locked. It's warm. I can hear bubbling."], ["Norb", "And somebody just said, \"Your turn, Rhonda.\""], ["Norb", "...\"Twenty minutes, everybody. Feet UP.\""], ["Norb", "Feet up what?"], ["Norb", "That does it. I've faxed Cleveland, from the service desk. Four pages. The gap, the bubbling, and what the boy said."]]}],
		"at": "@Odell", "place": "up_town", "hint": "He's at the front door all day. He sees everybody go in. Ask Odell.", "talk": [["Norb", "Odell. There's no chair here."], [GREET, "No, son. Cleveland doesn't hold with chairs. No sitting, on the shop floor. It's in the book."], ["Norb", "You're eighty four."], [GREET, "Eighty five, in March."], ["Norb", "So where do you sit?"], [GREET, "..."]],
		"q": ["You've rented it to SOMEBODY", "You're testing things on the beans", "It's where you all sit down"], "right": 2,
		"wrong": ["Who'd want it, son? It's got no window.", "The beans are all right. It's Tyler I worry about.", ""],
		"after": [[GREET, "Rhonda did it. Three winters back. She told Cleveland that aisle nine had flooded, and it was cheaper not to have one."], [GREET, "Tyler brought the couch in at two in the morning. In pieces. Under some beans."], ["Norb", "A whole aisle. So nine people could sit down for twenty minutes."], [GREET, "Three years. And nobody's ever told Cleveland."], ["Norb", "..."], ["Norb", "What if somebody had? What if they'd sent, say. Four pages?"], [null, "ring"], [GREET, "Welcome to Oodlemart! ...Yes, sir. ...He's right here, sir."], [GREET, "It's Cleveland, son. They want to know who N. Plunkett is."], [GREET, "Here. That's Rhonda's flood report. And that's the rule book. Four hundred welcomes a day, it says."], ["Norb", "I've got my hearing test. HEARS THINGS. Mom had it framed. It's in my coat."]],
		"encore": {"mini": "turns:nine", "then": [["Norb", "I told a man on the phone there was nothing going on."], ["Norb", "I've never said that before in my life. It tasted like a penny."], [GREET, "What did he say?"], ["Norb", "He said thank you. He said nobody ever picks up. Then he counted to ten, and he left out the nine."], [GREET, "..."], [GREET, "There's an armchair free, son. If you ever get tired of standing around."]]},
		"truth": "Nobody stole an aisle. Somebody noticed that Odell's knees hurt. I've got four pages of proof, and I've had to tell Cleveland I imagined it.", "end": "The door's not locked to me now. There's tape on the back of the good chair. \"N.P. (CUSTOMER).\""},
]

static var pushing: Node3D = null # the cart he's got hold of
static var wonky := false
static var car := {} # the van, driving by: {"n": node, "said": he has heard them}


static func box() -> Dictionary: return Extras.box("uptown")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: Variant) -> void: box()[k] = v


static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]


static func good(id: String) -> Array:
	for q: Array in GOODS:
		if q[0] == id: return q
	return []


static func got() -> Array:
	if not box().has("got"): box()["got"] = []
	return box()["got"]


static func pace() -> float: return 1.06 if num("insoles") > 0 else 1.0


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool: return UpProps.prop(kind, m, o)


static func place(key: String, p: Place) -> void:
	if key == "up_town": UpPlaces.build(p)


static func people(p: Place) -> void:
	if G.hero != "Norb": return
	if p.key == "pudding" and not p.things.has("up_way"): p.put("up_sign", 116.0, 37.2, 0, {}, {"id": "up_way", "name": "Upper Pudding", "reach": 2.2})
	if p.key == "basement": _machine(p)
	if p.key != "up_town": return
	pushing = null
	car = {}
	if Hours.dark(G.hour): p.drop("Otis")
	else: p.remove("up_ghost")
	for w: String in STAND:
		if w == "Otis" and Hours.dark(G.hour) or p.folk.has(w): continue
		var q: Array = STAND[w]
		p.person(w, q[0], q[1], q[2], q[3])
	if G.did("case_aisle9"): p.unlock("up_staff")
	if num("next_cart") <= int(G.seconds) and num("out") == 0 and sub("strays").is_empty():
		var l := range(STRAYS.size())
		l.shuffle()
		for i: int in l.slice(0, 5): sub("strays")[str(i)] = 1
	for k: String in sub("strays"):
		var at: Vector3 = p.nearest_free(STRAYS[int(k)])
		if not p.things.has("up_cart" + k): p.put("up_cart", at.x, at.z, int(k) * 67.0, {}, {"id": "up_cart" + k, "name": "A stray shopping cart", "reach": 1.5, "free": true})
	if Hours.dark(G.hour) and not p.things.has("up_ghost"):
		p.put("up_ghost", 101.5, 14.0, 10, {}, {"id": "up_ghost", "name": "Somebody on the porch", "reach": 2.4, "free": true, "y": 0.62})
	_van(p)


## The travelers, if they're lost here today.
static func _van(p: Place) -> void:
	var n := num("van")
	if n >= VISITS.size() or G.seconds < float(box().get("next_van", 0.0)) or not box().has("next_van") or p.things.has("up_van"): return
	var q: Array = VAN_AT[n]
	p.put("up_van", q[0], q[1], q[2], {}, {"id": "up_van", "name": "A van with everything on it", "look": "It's got a door off another van. It's got a cooler, a flamingo, and a sleeping bag with something ASLEEP in it. The license plate says \"OOPS\".", "reach": 2.6, "free": n == 1, "y": 0.35 if n == 1 else 0.0})
	if n == 2: p.put("up_jackalope", q[0], q[1] + 0.2, 60, {}, {"free": true, "y": 3.0})
	var to: Array = [[26.0, 53.0, 200], [15.0, 44.8, 60], [59.6, 54.9, 0]][n]
	p.person(DRIVER, to[0], to[1], to[2])
	p.person(MAPS, to[0] + 1.5, to[1] + 0.3, to[2] - 60)


static func _machine(p: Place) -> void:
	if num("machine") == 0: return
	if p.things.has("up_machine"): p.remove("up_machine")
	var n := p.put("up_machine", HOME.x, HOME.z, 270, {}, {"id": "up_machine", "name": "Answering machine", "reach": 1.3})
	var lit := Kit.prop("up_blink", {}) # calls.gd turns it on and off
	lit.name = "blink"
	lit.visible = waiting() > 0
	n.add_child(lit)


## How many messages he hasn't heard. One every seven minutes or so, and no more than three.
static func waiting() -> int:
	if num("machine") == 0: return 0
	return maxi(chat_waiting(), PhoneIn.waiting())


static func chat_waiting() -> int: return clampi(int((G.seconds - float(box().get("since", 0.0))) / 400.0), 0, 3)


static func verb(id: String) -> String:
	if id.begins_with("up_aisle"): return "Shop in aisle " + id.trim_prefix("up_aisle")
	if id.begins_with("up_cart"): return "Bring it home"
	match id:
		"up_way": return "Walk to Upper Pudding"
		"up_out": return "Walk back to Maple Street"
		"up_machine": return "Play the messages" if waiting() > 0 else "Look at the answering machine"
		"up_corral": return "Put it to bed" if pushing else "Look at the carts"
		"up_inndoor": return "Knock"
		"up_case": return "Look at the Security counter"
		"up_massage": return "Sit in the massage chair ($1)"
		"up_fountain": return "Make a wish (a penny)"
		"up_milk": return "Look at the milk"
		"up_ghost": return "Say good evening"
	return ""


static func wants(id: String) -> bool:
	return id == "up_machine" and waiting() > 0 or id == "@" + DRIVER or id == "up_corral" and pushing != null


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not id.begins_with("up_"): return false
	if pushing and id != "up_corral" and not id.begins_with("up_cart"):
		if id in ["up_out"]: _let_go(g)
		else:
			g.bark("I've got a cart. One thing at a time. That's how they lost aisle nine.")
			return true
	if id.begins_with("up_aisle"):
		await _shop(s, int(id.trim_prefix("up_aisle")))
		return true
	if id.begins_with("up_cart"):
		await _take_cart(g, id)
		return true
	match id:
		"up_way":
			if not s.cases_open(): g.bark("Not now. I'm in the middle of something. It's a whole other half of a town. It'll keep.")
			else:
				await s._travel("up_town", "in")
				if num("been") == 0:
					put("been", 1)
					put("next_van", G.seconds + 240.0)
					await g.talk([["Norb", "Upper Pudding. I haven't been up here since they widened the road."], ["Norb", "It's got a bank. It's got a movie theater. It's got a store you can see from space. So somebody's meant to."], ["Norb", "And that house at the end's got a light on in every window, and nobody IN them."]])
		"up_out":
			g.get_place("pudding").spots["up_way"] = Vector3(115.4, 0, 38.0)
			await s._travel("pudding", "up_way")
		"up_corral":
			if pushing: await _home_cart(g)
			else: g.bark("\"CARTS SLEEP HERE. $2 EACH.\" %s" % ("There's %d of them still out there. In the dark." % sub("strays").size() if not sub("strays").is_empty() else "They're all in. I counted them. I said good NIGHT to them."))
		"up_inndoor": await _knock(g)
		"up_ghost":
			await g.talk([[["Norb", "Good evening."], ["Somebody At The Door", "Is it? I've lost track. I've lost track since 1911."], ["Norb", "I can see the DOOR through you."], ["Somebody At The Door", "It's a nice door."]], [["Norb", "Are you a ghost?"], ["Somebody At The Door", "I'm on my break."]], [["Somebody At The Door", "You're the one with the basement. We can hear you from here."], ["Norb", "The radio?"], ["Somebody At The Door", "The snoring, dear."]]][num("ghost") % 3])
			put("ghost", num("ghost") + 1)
		"up_machine": await _play(g)
		"up_case": await _case(g)
		"up_milk":
			if G.place == "up_town" and sub("given").has("Dad") or not _dad(): g.bark("Milk. Four kinds. My dad went out for some of this, once.")
			elif "milk" in got(): g.bark("I've got one. It's for him.")
			else:
				await g.talk([["Norb", "Milk."], ["Norb", "He stood in a line for it for a very long time."]])
				if await g.ask(["Buy it for Dad ($2)", "(Leave it)"]) == 0: _buy(g, ["milk", "A carton of milk", 2, 0, "Dad", "There's no line. I just picked it up. It took FOUR SECONDS."])
		"up_massage":
			if not Purse.spend(1): g.bark("It's a dollar. I don't HAVE a dollar. I'll just stand next to it.")
			else:
				g.lock()
				Sound.play("hum")
				await g.talk([["Norb", ["Ohohohohohohoh.", "Itititit's ininin my TEETEETEETH."][num("rub") % 2]], ["Norb", ["It's found something in my back. It's a remote control.", "I told it everything. I told it about the birds. It didn't judge. It kneaded."][num("rub") % 2]]])
				put("rub", num("rub") + 1)
				G.fizz = minf(1.0, G.fizz + 0.4)
				g.loose()
		"up_fountain":
			put("wish", num("wish") + 1)
			Sound.play("splash", -8.0)
			g.bark(["I wished for the truth. And a tender. In that order.", "I can't say what I wished for. Or it goes to somebody else. There's a line.", "I wished that everybody'd be all right. ...And a tender.", "There's a dollar eighty in there. That's a hundred and eighty people who WANTED something."][(num("wish") - 1) % 4])
		_:
			if not UpPlaces.says.has(id): return false
			var l: Array = UpPlaces.says[id]
			g.bark(l[num("l_" + id) % l.size()])
			put("l_" + id, num("l_" + id) + 1)
	return true


## The lady at the counter's got a shelf of her own. Until it's stocked, there's only the glass.
static func _case(g: Game) -> void:
	if not G.did("case_aisle9"): # not till the manager owes him one
		await g.talk([["Norb", "Cameras the size of a button. A pen that's a microphone. Glasses that can see BEHIND you."], ["Norb", "It's locked. There's a sign. \"NOT FOR SALE TO: MR. N. PLUNKETT.\""], ["Norb", "...It's laminated."]])
		return
	if num("case_sign") == 0:
		put("case_sign", 1)
		await g.talk([["Norb", "There's a new sign. \"MR. N. PLUNKETT MAY BUY ONE THING AT A TIME. HE KNOWS WHY.\""], ["Norb", "I DO know why. ...It's laminated as well."]])
	if ResourceLoader.exists("res://extras/spy.gd"): await load("res://extras/spy.gd").shelf(g)


static func _dad() -> bool: return Folk.knows("solder") or G.did("case_solder")


# ---------------------------------------------------------------- shopping

static func _shop(s: Story, n: int) -> void:
	var g := s.g
	var l: Array = []
	for q: Array in GOODS:
		if q[3] == n and not (q[0] in got() or num(q[0]) > 0 or q[4] != "" and sub("given").has(q[4])): l.append(q)
	if l.is_empty():
		g.bark(["I've had what I wanted out of this one. I'm just enjoying the floor.", "Forty kinds of the same thing. They're all made by one man.", "I came in for something. I've got no idea what. They've gotten it OUT of me."][n % 3])
		return
	if got().size() >= 3:
		g.bark("I've got two hands and a robe pocket. They're full. I've got to give something to somebody first.")
		return
	var o: Array = []
	for q: Array in l: o.append("%s ($%d%s)" % [q[1], q[2], Purse.short(q[2])])
	g.lock()
	await g.say("Norb", "Aisle %d. I've got $%d. Let's see what they WANT me to want." % [n, Purse.cash()])
	var i := await g.ask(o + ["(Just looking)"])
	g.hush()
	g.loose()
	if i < l.size(): _buy(g, l[i])


static func _buy(g: Game, q: Array) -> void:
	if not Purse.spend(q[2], q[1]):
		g.bark("It's $%d. I've got $%d. I'll come back when I've done something for somebody." % [q[2], Purse.cash()])
		return
	Sound.play("item")
	match q[0]:
		"insoles": put("insoles", 1)
		"machine":
			put("machine", 1)
			put("since", G.seconds - 390.0)
		_: got().append(q[0])
	g.ui.toast(q[1], {"insoles": "He walks a bit quicker, from now on.", "machine": "It's by the stairs, in the basement. People will call.", "plugs": "Somebody in Upper Pudding's been complaining about noise."}.get(q[0], "It's for somebody. Talk to people to give it to them."), Color("8ad8d0"))
	g.bark(q[5])


static func chat(s: Story, who: String) -> Array:
	var l := got().filter(func(k: String) -> bool: return k != "plugs")
	if l.is_empty() or sub("given").has(who) or not (THANKS.has(who) or who == "Dad"): return []
	return [["I got you something", func() -> void: await _give(s, who)]]


static func _give(s: Story, who: String) -> void:
	var g := s.g
	var l := got().filter(func(k: String) -> bool: return k != "plugs")
	var o: Array = []
	for k: String in l: o.append(name_of(k))
	var i := await g.ask(o + ["(Never mind)"])
	if i >= l.size(): return
	var k: String = l[i]
	if (good(k)[4] if k != "milk" else "Dad") != who:
		var no: Array = NOPE[hash(who + k) % NOPE.size()]
		await g.talk([[who, no[0]], ["Norb", no[1]]])
		return
	got().erase(k)
	sub("given")[who] = true
	await g.talk(THANKS[who] if who != "Dad" else [["Norb", "I got you some milk."], ["Dad", "..."], ["Dad", "How long was the line?"], ["Norb", "There wasn't one."], ["Dad", "..."], ["Dad", "I'd have waited, you know. For the milk. I'd have waited longer."], ["Norb", "I know. You did."]])
	Astir.nudge(who, 2)
	Sound.play("good")
	g.ui.toast("%s loves it" % who, "%d of %d people have a present" % [presents(), THANKS.size()], Color("ffd24a"))


static func name_of(k: String) -> String: return good(k)[1] if k != "milk" else "A carton of milk"


static func presents() -> int:
	var n := 0
	for w: String in THANKS:
		if sub("given").has(w): n += 1
	return n


static func medal(id: String) -> bool: return id == "presents" and presents() >= THANKS.size() or id == "carts" and num("carts") >= 20


static func left() -> Array: return [["Presents for people", presents(), THANKS.size(), "Oodlemart, in Upper Pudding. What would somebody want?", "Just past Circuit Barn there's a turn, and more town."]]


# ---------------------------------------------------------------- the carts

static func _take_cart(g: Game, id: String) -> void:
	if pushing:
		g.bark("I can only drive one. I don't have the license for two.")
		return
	sub("strays").erase(id.trim_prefix("up_cart"))
	put("out", 1)
	g.place.remove(id)
	pushing = Kit.prop("up_cart", {})
	g.norb.add_child(pushing)
	pushing.position = Vector3(0, 0, 0.78)
	wonky = num("carts") % 5 == 4
	Sound.play("squeak")
	g.bark("This one's got a wheel that wants to go left. It's got a wheel with ideas." if wonky else ["Come on. Let's get you home. You've had a big day.", "It's all right. I've got you. You're a long way from cheese.", "Don't look at the other ones. They KNOW what they did."][num("carts") % 3])
	if num("carts") == 0: g.ui.toast("A stray cart", "Walk it back to Oodlemart's parking lot. $2 each.", Color("ffd24a"))
	elif num("carts") % 2 == 0 and num("lists") < LISTS.size(): # what's in the seat of it
		put("lists", num("lists") + 1)
		Sound.play("paper")
		await g.talk(LISTS[num("lists") - 1])


static func _home_cart(g: Game) -> void:
	pushing.queue_free()
	pushing = null
	wonky = false
	put("out", 0)
	put("carts", num("carts") + 1)
	Sound.play("clunk")
	Purse.earn(g, 2, "A cart's home safe. %d so far." % num("carts"))
	if sub("strays").is_empty():
		put("next_cart", int(G.seconds) + 1200)
		Purse.earn(g, 5, "That's all of them. Odell put a bit extra in.")
	if num("lists") == LISTS.size() and num("slope") == 0:
		put("slope", 1)
		await _slope(g)
		return
	g.bark(["That's one. Go to sleep.", "In you go. There's room at the back.", "Two dollars. I'd have done it for one. Don't tell Odell."][num("carts") % 3])


## Where they all get to, and who's been writing to him.
static func _slope(g: Game) -> void:
	g.lock()
	Sound.play("roll")
	await g.talk([["Norb", "It's rolling. My marble's rolling. It's gone past the first cart."], ["Norb", "It's gone down the lot. It's gone out of the gate. It's gone left."], ["Norb", "...Nobody takes them. Nobody's EVER taken them. It's a slope."]])
	var o: Person = g.place.folk.get(GREET)
	var was := o.position if o else Vector3.ZERO
	if o:
		await g.ui.fade(1.0, 0.3 if not g.robot else 0.01)
		o.position = g.place.nearest_free(g.norb.position + Vector3(-1.6, 0, 0.7))
		g.face(o, g.norb)
		g.face(g.norb, o)
		await g.ui.fade(0.0, 0.3 if not g.robot else 0.01)
	await g.talk([[GREET, "Four inches, from the door to the road. I had a rock under the first one, for a year."], ["Norb", "So put it BACK! It only needs a ROCK!"], [GREET, "Nobody came in, that year. Nobody had to tell me there was a cart in the pond."], ["Norb", "...You pay TWO DOLLARS. For every one."],
		[GREET, "It's cheaper than cable."], ["Norb", "And the lists?"], [GREET, "I say \"welcome to Oodlemart\" four hundred times a day, son. By the time I've said it, they've gone by. I had some left over."], ["Norb", "..."], ["Norb", "It was a very good pear."]])
	if o:
		await g.ui.fade(1.0, 0.3 if not g.robot else 0.01)
		o.position = was
		o.turn(deg_to_rad(STAND[GREET][2]), true)
		await g.ui.fade(0.0, 0.3 if not g.robot else 0.01)
	g.loose()


## He's walked off with it. It'll be somewhere else tomorrow.
static func _let_go(_g: Game) -> void:
	if pushing: pushing.queue_free()
	pushing = null
	wonky = false
	put("out", 0)
	for i in STRAYS.size():
		if not sub("strays").has(str(i)):
			sub("strays")[str(i)] = 1
			return


static func tick(g: Game, dt: float) -> void:
	if pushing and not is_instance_valid(pushing): # gone with the street he was on
		pushing = null
		_let_go(g)
	if g.place.key != "up_town": return
	if pushing and wonky and g.norb.speed > 0.6:
		g.norb.position = g.place.slide(g.norb.position, g.norb.basis.x * dt * 0.75 * (1.0 if sin(G.seconds * 0.9) > -0.3 else -0.4))
	if not car.is_empty():
		if not is_instance_valid(car.n): car = {}
		elif not car.said and car.n.position.distance_to(g.norb.position) < 11.0:
			car.said = true
			Sound.play("honk")
			g.bark(Fresh.of(PASSING), car.n)
	elif num("van") >= VISITS.size() and G.seconds > float(box().get("next_van", 0.0)):
		for c: Dictionary in g.life.cars: # it's traffic like any other, so it stops for people, and nobody drives through it
			if c.n != null or c.r[1] < 0: continue
			c.n = Kit.prop("up_van", {})
			g.place.add_child(c.n)
			c.n.position = Vector3(-4, 0, c.r[0])
			c.n.rotation.y = PI / 2
			c.v = 6.0
			c.top = 6.5
			car = {"n": c.n, "said": false}
			put("next_van", G.seconds + 700.0)
			return


# ---------------------------------------------------------------- people

static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	var g := s.g
	if g.place.key != "up_town": return false
	if who in [DRIVER, MAPS]:
		await _lost(g)
		return true
	if not TALK.has(who): return false
	g.face(g.place.folk[who], g.norb)
	var i := num("t_" + who)
	put("t_" + who, i + 1)
	await g.talk(Regulars.says(who, TALK[who], i + 1))
	return true


static func _lost(g: Game) -> void:
	var n := num("van")
	if n >= VISITS.size(): return
	g.lock()
	for w: String in [DRIVER, MAPS]: g.face(g.place.folk[w], g.norb)
	await g.talk(VISITS[n])
	if n == 0:
		var i := await g.ask(WAYS)
		await g.talk([["Norb", WAYS[i].trim_prefix("\"").trim_suffix("\"")], BYES[i], [DRIVER, "Thank you, sir! You've been... thank you!"]])
	elif n == 1:
		Sound.play("splash")
		await g.talk([["Norb", "One. Two. FOUR."], [DRIVER, "It's moving! It's MOVING!"], [MAPS, "There's a penny in my shoe. Somebody'd wished on it. I'm going to put it back."]])
	put("van", n + 1)
	put("next_van", G.seconds + 900.0)
	Sound.play("whoosh")
	await g.ui.fade(1.0, 0.3 if not g.robot else 0.01)
	for w: String in [DRIVER, MAPS]: g.place.drop(w)
	g.place.remove("up_van")
	for k: Node in g.place._still.get_children():
		if n == 2 and k is Node3D and (k as Node3D).position.y == 3.0: k.queue_free()
	await g.ui.fade(0.0, 0.5 if not g.robot else 0.01)
	g.loose()
	if n == 2: Purse.earn(g, 10, "It's a very small flamingo, with a ten dollar bill in its beak.")
	g.bark(["They went right.", "They waved. They waved with the arm that was meant to be steering.", "They went past twice. I waved both times."][n])


static func _knock(g: Game) -> void:
	Sound.play("thud")
	if "plugs" in got():
		got().erase("plugs")
		put("plugs", 1)
		await g.talk(PLUGS)
		return
	var n := num("inn")
	put("inn", n + 1)
	await g.talk(KNOCKS[mini(n, KNOCKS.size() - 1) if n < KNOCKS.size() else n % KNOCKS.size()])


static func _play(g: Game) -> void:
	if waiting() == 0:
		g.bark(["\"You have. NO. New messages.\" It enjoys that. It leans on the no.", "I left myself one. I sounded busy. I didn't want to bother me.", "\"Hello, this is Norbert Plunkett. I'm not here. I'm RIGHT here. But I'm not.\" It took nine tries."][num("heard") % 3])
		return
	var l: Array = []
	var many := waiting()
	var calls := PhoneIn.take() if PhoneIn.waiting() > 0 else {"say": [], "job": {}}
	for i in many:
		var said: Array = []
		if i >= many - calls.say.size(): said = calls.say[i - many + calls.say.size()] # the ones that matter come last
		else:
			for j in MESSAGES.size(): # past anybody he hasn't met
				var q: Array = MESSAGES[num("heard") % MESSAGES.size()]
				put("heard", num("heard") + 1)
				if not g.robot and not PhoneIn.true_(q): continue
				said = [q]
				break
		l.append(["Norb", "*BEEP*"] if i else ["Norb", "I've got messages. Plural. Like a dentist."] if many > 1 else ["Norb", "There's a light. Somebody called."])
		l.append_array(said)
	put("since", G.seconds)
	Sound.play("beep")
	await g.talk(l)
	_machine(g.place)
	if not calls.job.is_empty(): PhoneIn.heard(g, calls.job)


# ---------------------------------------------------------------- the test

static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: up town, " + t)
	Purse.earn(g, 400)
	await g.go("pudding", "porch")
	if not g.place.things.has("up_way"): bad.call("there's no way in")
	await s.use("up_way")
	if G.place != "up_town": return bad.call("he didn't get there")
	for w: String in STAND:
		if not g.place.folk.has(w): bad.call("no " + w)
		else:
			for i in Regulars.turns(w, TALK[w]): await s.use("@" + w)
	for i in KNOCKS.size() + 1: await s.use("up_inndoor")
	for id: String in ["up_case", "up_massage", "up_fountain", "up_milk", "up_corral"]: await s.use(id)
	G.flags["case_aisle9"] = true
	await s.use("up_case")
	G.flags.erase("case_aisle9")
	for q: Array in GOODS:
		if q[0] == "machine": continue
		got().clear()
		_buy(g, q)
		if q[4] != "" and q[0] not in got(): bad.call("he couldn't buy " + q[1])
		if q[4] != "":
			if chat(s, q[4]).is_empty(): bad.call("he can't give anything to " + q[4])
			got().erase(q[0])
			sub("given")[q[4]] = true
			for l: Array in THANKS[q[4]]:
				if l.size() != 2: bad.call("a line for %s" % q[4])
		elif q[0] == "plugs":
			await s.use("up_inndoor")
			if num("plugs") != 1: bad.call("nobody wanted the earplugs")
	if not medal("presents"): bad.call("everybody's had something, and there's no medal")
	if pace() <= 1.0: bad.call("the insoles don't work")
	for i in UpPlaces.NUMBERS: await s.use("up_aisle%d" % i)
	var was := num("carts")
	for k: String in sub("strays").keys():
		await s.use("up_cart" + k)
		if not pushing: bad.call("he can't push a cart")
		await s.use("up_corral")
	if num("carts") != was + 5: bad.call("%d carts home, not 5" % (num("carts") - was))
	for i in 12: # and what's written in them
		sub("strays")["0"] = 1
		await g.go("up_town", "in")
		await s.use("up_cart0")
		await s.use("up_corral")
	if num("slope") != 1: bad.call("nobody wrote to him")
	for n in VISITS.size():
		put("next_van", 0.0)
		await g.go("up_town", "in")
		if not g.place.folk.has(DRIVER): bad.call("the van isn't here, visit %d" % n)
		else: await s.use("@" + DRIVER)
		if num("van") != n + 1 or g.place.things.has("up_van"): bad.call("the van won't leave")
	for c: Dictionary in g.life.cars:
		if c.n: c.n.queue_free()
		c.n = null
	put("next_van", 0.0)
	tick(g, 0.1)
	if car.is_empty(): bad.call("they never drive by again")
	put("machine", 1)
	for i in 6:
		put("since", G.seconds - 1300.0)
		await g.go("basement", "stairs")
		if waiting() != 3 or not g.place.things.has("up_machine"): bad.call("no messages")
		else: await s.use("up_machine")
	if num("heard") != 18: bad.call("%d messages heard" % num("heard"))
	if g.busy != 0: bad.call("he's stuck")
