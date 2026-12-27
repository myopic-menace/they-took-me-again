class_name OverheardMore
extends RefCounted
## Five more pairs for overheard.gd, for once he's heard the first five out.

const PAIRS := {
	"case": {"who": ["Mr. Stubbs", "Mrs. Lumley"], "prop": "suitcase", "thing": ["The suitcase", "It's purple. It's got four stickers on it. Not one of them says whose."], "again": [["Mr. Stubbs", "We're not opening it."], ["Mrs. Lumley", "We've agreed on that. It's the only thing we've agreed on."]], "goes": [
		{"hear": [[0, "Madam, that's my suitcase."], [1, "It's mine. It's purple."], [0, "Mine's purple."], [1, "Mine has a handle."], [0, "...Now you're just describing it."]],
			"say": [["Norb", "What's in it?"], ["Mrs. Lumley", "I'd rather not say, in the street."], ["Mr. Stubbs", "I'd rather not, either."], ["Norb", "Then how do you know it's yours?"], ["Mrs. Lumley", "Because I'd rather not say."]],
			"ask": ["SHAKE it", "Whisper it. To me"], "then": [
				[["Mr. Stubbs", "It went \"clonk\"."], ["Mrs. Lumley", "Mine goes \"clonk\"."], ["Mr. Stubbs", "Mine's never made a sound. It sounds upset."]],
				[["Mrs. Lumley", "(It's nine wooden spoons, and a photograph of a horse.)"], ["Mr. Stubbs", "(It's a wedding suit. It's not that kind of wedding.)"], ["Norb", "...I can't help you people."]]]},
		{"hear": [[1, "Yours is the blue toothbrush."], [0, "I'd have said I was the green."], [1, "The green's got a chew mark."], [0, "Yes."]],
			"say": [["Norb", "You OPENED it."], ["Mrs. Lumley", "It isn't mine."], ["Mr. Stubbs", "It isn't mine, either. But neither of us had anything for the night."], ["Mrs. Lumley", "His name's Vince. He plays the harmonica. He irons his socks."], ["Norb", "Where is he?"], ["Mr. Stubbs", "I expect he's got one of ours."]],
			"ask": ["Then who's got the THIRD one?", "Does Vince wear a hat?"], "then": [
				[["Mrs. Lumley", "Whoever it is, they've got nine wooden spoons, and they're doing their best."]],
				[["Mr. Stubbs", "There's a hat box. It's locked."], ["Norb", "..."], ["Norb", "I'd like to meet this man."]]]},
		{"hear": [[0, "Is that my shirt you've got on?"], [1, "It's Vince's."], [0, "Then why do I feel like I ironed it?"], [1, "You did, Mr. Stubbs."]],
			"say": [["Mr. Stubbs", "He wrote to us. He's in Akron. He's been wearing my wedding suit."], ["Norb", "Is he sending it back?"], ["Mrs. Lumley", "He's getting married in it. He met a woman on the train. She asked about the spoons."], ["Mr. Stubbs", "He says to keep the harmonica."]],
			"ask": ["Go to the WEDDING", "PLAY something"], "then": [
				[["Mrs. Lumley", "We haven't a thing to wear."], ["Mr. Stubbs", "We've got Vince's things."], ["Mrs. Lumley", "...He'd like that."]],
				[["Mr. Stubbs", "I only know half of one."], ["Mrs. Lumley", "I know the other half."], [null, "hum"], ["Norb", "...Those aren't the same song. Don't stop."]]]}]},
	"statue": {"who": ["Living Statue", "Man With A Stopwatch"], "again": [["Living Statue", "I'm working."], ["Man With A Stopwatch", "He is. I've got it right here."]], "goes": [
		{"hear": [[1, "You blinked."], [0, "I did not."], [1, "You just talked."], [0, "A statue can talk. It can't blink."]],
			"say": [["Norb", "How long's he been standing there?"], ["Man With A Stopwatch", "Six hours, ten minutes. I'm going to see him move."], ["Norb", "What's he a statue of?"], ["Living Statue", "A man who's waiting for a bus."], ["Norb", "..."], ["Norb", "That's the most realistic thing I've ever seen."]],
			"ask": ["Tell him his SHOE'S untied", "WAIT with them"], "then": [
				[["Living Statue", "They're bronze."], ["Man With A Stopwatch", "He looked, though. With his whole face."]],
				[["Norb", "..."], ["Norb", "..."], ["Norb", "I itch. I itch everywhere."], ["Living Statue", "That's the job, kid."]]]},
		{"hear": [[0, "You swayed."], [1, "I'm allowed to sway."], [0, "I saw your knee go."], [1, "...Who's holding the watch?"], [0, "I am. You asked me to."]],
			"say": [["Man With A Stopwatch", "I said I could do it better than him."], ["Living Statue", "He's at nineteen minutes. It's not bad."], ["Man With A Stopwatch", "There's a bee."], ["Living Statue", "There's always a bee."]],
			"ask": ["Be the BEE", "Give them both a dollar"], "then": [
				[["Norb", "Bzzz."], ["Man With A Stopwatch", "..."], ["Living Statue", "Oh, that's good. He thinks it's a real one."], ["Man With A Stopwatch", "There's TWO bees."]],
				[["Living Statue", "That's his first dollar."], ["Man With A Stopwatch", "I can't pick it up."], ["Living Statue", "No. That's the other part of the job."]]]},
		{"hear": [[1, "How long's your shift?"], [0, "An hour."], [1, "You've been here for four."], [0, "I know."]],
			"say": [["Norb", "Then why don't you go home?"], ["Living Statue", "He's come every day. He brings a sandwich. I couldn't walk off in the middle of it."], ["Man With A Stopwatch", "I only stayed because I thought he'd be lonely."], ["Living Statue", "..."], ["Man With A Stopwatch", "...You moved."], ["Living Statue", "I shrugged. I'm off the clock."]],
			"ask": ["What was his time?", "SHAKE on it"], "then": [
				[["Man With A Stopwatch", "I never pressed it. I got here the first day, and I forgot. I've been making it up."], ["Living Statue", "I know. It's been twelve minutes to four since Monday."]],
				[["Living Statue", "You'll get bronze on you."], ["Man With A Stopwatch", "I don't mind."], ["Norb", "It's all over his hand. He's just standing there, looking at it."], ["Living Statue", "He's a natural."]]]}]},
	"party": {"who": ["Barney", "Dinah"], "again": [["Barney", "(Not in front of her.)"], ["Dinah", "(Not in front of him.)"]], "goes": [
		{"hear": [[0, "Why don't you go on home?"], [1, "Why don't you?"], [0, "There's nothing going on at home."], [1, "I didn't say there was."]],
			"say": [["Barney", "(Psst. Hat. There's forty people behind my couch. It's a surprise. Keep her talking.)"], ["Dinah", "(Psst. There's forty people in my garage. It's a surprise. Don't let him leave.)"], ["Norb", "..."], ["Norb", "(It's the same house.)"]],
			"ask": ["Nobody go ANYWHERE", "Is it the same forty?"], "then": [
				[["Barney", "What's the matter with him?"], ["Dinah", "He's just being friendly. Aren't you? Be friendly longer."]],
				[["Barney", "(There were forty when I left. Now that you mention it, half of them went out for ice.)"]]]},
		{"hear": [[1, "What's in the box?"], [0, "Shoes. What's in yours?"], [1, "Shoes."], [0, "Yours says \"HAPPY\" on it."], [1, "They're good shoes."]],
			"was": [[["Dinah", "It rained, the other night. We had to send them all home. Tonight's the night."]], [["Barney", "I asked. It's the same forty. They said they'd stand wherever they were told."]]],
			"say": [["Barney", "(It's a cake. Act like it's shoes.)"], ["Dinah", "(It's a cake. Does it look like shoes?)"], ["Norb", "What size are they?"], ["Barney", "Two tiers. ...Ten and a half."]],
			"ask": ["You should both go home now", "SWAP boxes"], "then": [
				[["Barney", "You go in the front, hon."], ["Dinah", "I'll go in by the garage."], ["Norb", "They're going to jump out at each other."]],
				[["Dinah", "It's the same bakery."], ["Barney", "...It's the same shoe."]]]},
		{"hear": [[0, "I still can't believe it."], [1, "I screamed."], [0, "I screamed. You threw a cake."]],
			"say": [["Norb", "How was it?"], ["Dinah", "Everybody yelled \"surprise\", from both ends. It went on for a while."], ["Barney", "Nobody knew who it was for."], ["Norb", "Whose birthday was it?"], ["Dinah", "His."], ["Barney", "Hers. Mine's in June."], ["Dinah", "...Mine's in June."]],
			"ask": ["Then it was NOBODY'S birthday", "Do it AGAIN in June"], "then": [
				[["Barney", "Forty people. Somebody's got to have had one."], ["Dinah", "Gerald did. He cried. He thought we'd gone to so much trouble."]],
				[["Dinah", "He'll never see it coming."], ["Barney", "I'm right here, Dinah."], ["Dinah", "(He's got no idea.)"]]]}]},
	"tour": {"who": ["Tour Guide", "The Whole Group"], "again": [["Tour Guide", "Stay together, please."], ["The Whole Group", "There's just me."], ["Tour Guide", "And you're doing very well."]], "goes": [
		{"hear": [[0, "And on your left, the historic mailbox."], [1, "What's historic about it?"], [0, "It's been here since this morning."], [1, "How do you know?"], [0, "So have I."]],
			"say": [["Tour Guide", "And here we have a local. Look at the coat. You won't see that in Cleveland."], ["The Whole Group", "Does it talk?"], ["Norb", "That mailbox is from 1962. They moved it eight feet, so it couldn't see the bank."], ["The Whole Group", "Oh, he's good. Is he extra?"]],
			"ask": ["Follow me. I know everything", "Where's the rest of the group?"], "then": [
				[["Tour Guide", "Sir, I've got the umbrella."], ["Norb", "..."], ["Norb", "He's got the umbrella. I can't argue with that. That's a system."]],
				[["Tour Guide", "I lost seven at the donut place."], ["The Whole Group", "They looked happy. I nearly went."]]]},
		{"hear": [[0, "This is the oldest bench in Ohio."], [1, "It says 2009."], [0, "It's had a hard life."]],
			"was": [[["The Whole Group", "It's the local! I told everybody at the hotel about the mailbox."]], []],
			"say": [["Norb", "You're making this up."], ["Tour Guide", "All right. What do YOU know about this street?"], ["Norb", "It was a creek. They put it in a pipe. If you lie down you can hear it being angry."], ["The Whole Group", "..."], ["The Whole Group", "I can hear it!"], ["Tour Guide", "...So can I."]],
			"ask": ["Write that DOWN", "Where did you train for this?"], "then": [
				[["Tour Guide", "I don't have a pen. I've only got the umbrella."]],
				[["Tour Guide", "Tuesday."]]]},
		{"hear": [[1, "Tell him."], [0, "I can't."], [1, "He'll understand. He's a professional."]],
			"say": [["Tour Guide", "I'm not a guide. I got off the bus, and I held up my umbrella to get a cab."], ["Norb", "And?"], ["Tour Guide", "Twelve people got in line."], ["Norb", "Why didn't you say something?"], ["Tour Guide", "I did. I said, \"This way.\" It just came out."], ["The Whole Group", "It was the best vacation I've had."]],
			"ask": ["You're a guide now", "I had thirty FOLLOWERS once"], "then": [
				[["Tour Guide", "I've been a tax man for thirty years. No one's ever taken my picture before."], ["The Whole Group", "Stand next to the mailbox."]],
				[["Tour Guide", "What happened to them?"], ["Norb", "I explained something."], ["The Whole Group", "Was it about a mailbox?"], ["Norb", "...It started with a mailbox."]]]}]},
	"glove": {"who": ["Eloise", "Woodrow"], "again": [["Woodrow", "It's a nice glove."], ["Eloise", "It's half of a nice glove."]], "goes": [
		{"hear": [[0, "That's my glove."], [1, "It's my glove. I found it."], [0, "I've got the other one right here."], [1, "So you're the one who's got it!"]],
			"say": [["Norb", "You've got ONE glove each?"], ["Eloise", "I dropped mine Friday. And there he is, wearing it."], ["Woodrow", "I dropped mine Friday. I looked down, and there it was."], ["Norb", "Whose is the left?"], ["Eloise", "His is the left."], ["Woodrow", "Hers is the right one. I mean, it's the right. I'm not saying she's right."]],
			"ask": ["Whoever's hand is colder", "There's a THIRD glove"], "then": [
				[["Eloise", "Feel that."], ["Woodrow", "Good night. Feel that."], ["Eloise", "Oh, you poor man."], ["Woodrow", "...It's still my glove."]],
				[["Woodrow", "Where?"], ["Norb", "That's what THEY'D like to know."], ["Eloise", "Who's he with?"], ["Woodrow", "I thought he was with you."]]]},
		{"hear": [[1, "You had them both Monday."], [0, "And you had them both Wednesday."], [1, "So it's a Thursday."], [0, "Nobody said anything about a Thursday."]],
			"say": [["Eloise", "We take turns. It's all worked out."], ["Woodrow", "I bring them over at eight. She gives me an egg."], ["Eloise", "I take them back to him the next night. He's got a little dog."], ["Norb", "You could just buy another pair."], ["Woodrow", "..."], ["Eloise", "..."], ["Woodrow", "They don't make them."]],
			"ask": ["One each. On Thursdays", "They DO make them"], "then": [
				[["Eloise", "Well, that leaves us with a cold hand each."], ["Woodrow", "I hadn't thought of that."], ["Eloise", "No. Me neither."]],
				[["Woodrow", "Not like these."], ["Norb", "There's a WHOLE BIN of them, at the..."], ["Eloise", "Not like these, dear."]]]},
		{"hear": [[0, "Are you warm enough?"], [1, "I'm all right on this side."], [0, "I'm all right on that one."]],
			"say": [["Norb", "You're only wearing one each. Where's your other hand?"], ["Woodrow", "Well. It's here."], ["Eloise", "It's in his pocket. With mine."], ["Norb", "..."], ["Norb", "Oh. It's a whole system."]],
			"ask": ["Who really DROPPED it?", "What happens in the spring?"], "then": [
				[["Eloise", "I did. Friday."], ["Woodrow", "I did, too. I saw hers go. So I dropped mine."], ["Eloise", "...You had your own?"], ["Woodrow", "They're in the car. They've been in the car for a month."]],
				[["Woodrow", "I've been worrying about that."], ["Eloise", "I've got an umbrella, Woodrow. It's a small one."]]]}]},
}
const NAMES := {"Mr. Stubbs": "d8c0a0", "Mrs. Lumley": "c8d8a8", "Living Statue": "e0b060", "Man With A Stopwatch": "a8c8d8", "Barney": "f0a888", "Dinah": "c8b0f0", "Tour Guide": "f0e080", "The Whole Group": "90d8c0", "Eloise": "f0b8c8", "Woodrow": "b0c8a0"}
const LOOKS := {
	"Mr. Stubbs": {"skin": "e4b898", "hair": "8a7a6a", "hair_style": "ring", "beard": "tache", "top": "f0ece0", "coat": "6a5a44", "tie": "8a4a3a", "legs": "4a4438", "belly": 0.4, "tall": 0.94},
	"Mrs. Lumley": {"skin": "b8805c", "hair": "4a3a34", "hair_style": "bun", "dress": "5a7a5a", "coat": "3a5a4a", "glasses": "e8c860", "tall": 0.96},
	"Living Statue": {"skin": "b08848", "hair": "a07a3c", "hair_style": "short", "top": "b08848", "coat": "9a743a", "legs": "a07a3c", "shoes": "8a6630", "hat": "bowler", "hat_c": "9a743a", "tall": 1.04},
	"Man With A Stopwatch": {"skin": "f0c8a8", "hair": "c86a3a", "hair_style": "short", "top": "4a7a9a", "legs": "c8b890", "glasses": "2a2a2a", "shoes": "f0f0f0", "belly": 0.3},
	"Barney": {"skin": "e8b898", "hair": "4a2a1c", "hair_style": "short", "top": "d86a4a", "pat": 16, "legs": "4a5a7a", "belly": 0.5},
	"Dinah": {"skin": "e8b898", "hair": "d09a34", "hair_style": "long", "top": "8a6ab8", "legs": "3a3a4a", "tall": 0.94},
	"Tour Guide": {"skin": "d8a480", "hair": "5a5a5a", "hair_style": "short", "top": "f4f0e4", "tie": "3a4a6a", "legs": "5a5a64", "hat": "straw", "badge": true, "tall": 1.03},
	"The Whole Group": {"skin": "f0c4a4", "hair": "d8d4cc", "hair_style": "curlers", "top": "f0a0b0", "print": "f8f0a0", "legs": "f0ece0", "glasses": "1a1a1a", "hat": "visor", "belly": 0.3, "tall": 0.92},
	"Eloise": {"skin": "7a4e38", "hair": "c8c4c0", "hair_style": "bun", "coat": "a84a5a", "dress": "5a4a5a", "glasses": "c8a860", "jowl": 0.5, "tall": 0.9},
	"Woodrow": {"skin": "8a5c40", "hair": "d8d4d0", "hair_style": "ring", "beard": "tache", "top": "e8e0d0", "coat": "4a5a4a", "legs": "4a4a44", "hat": "cap", "hat_c": "6a5a44"}}
const MEDALS := {"hearsay": ["Hearsay", "Five more. One of them's a statue. I still got the last word.", "Five more pairs turn up on the sidewalks. See every one of them through to the end."]}
const FACTS := [["@Mr. Stubbs", "They put wheels on the Moon before they put them on a SUITCASE, Mr. Stubbs. Three years before. I've got the dates."],
	["@Living Statue", "A real statue does move. It's about a hair a year. Nobody's got the TIME for it."],
	["@Eloise", "Mittens are warmer than gloves, Eloise. The fingers keep each other company."],
	["@Tour Guide", "The first tour guides had an umbrella for the sun. The FOLLOWING was a side effect."]]
