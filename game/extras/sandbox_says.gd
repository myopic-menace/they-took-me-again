extends RefCounted
class_name SandboxSays
## What people say to him in the sandbox, where there's no story to talk about. Each line's used once before any comes round again.

const SAYS := {
	"Mom": ["You're up! It's only two.", "I made a sandwich, and I ate it, and I made another one. That one's yours.", "Did you hear about the... no. I'll let you read it in the paper.", "I've washed the cape, hon. The other cape. The one you don't talk about.", "There's a man on the television who looks like you. He's lost, too.",
		"I went to the store and I got the wrong ones, so I got the right ones too.", "Take a jacket. I know you're wearing a jacket. Take another one.", "I like it when it's quiet. I like it when it's loud, too. I just like it, hon.", "Your room's a biohazard, sweetie. I had a man round. He took a photo, and left.", "I've lost my glasses. They're on my head. I just wanted to see if you'd say.",
		"If you see Ida, tell her I saw her."],
	"Mrs. Hendershot": ["2:04 PM. Subject leaves house. That's you, dear.", "I've got a pair of binoculars for each eye.", "Something went past at four. It wasn't a car, and it wasn't sorry.", "I don't spy. I happen to be at the window, with the lights off.", "That's a different walk you've got today. Is it the shoes, or are you up to something?",
		"I've started a second book. The first one's full of you.", "Somebody's moved my bird bath. An inch. It's either a crime or a very strong bird.", "I haven't slept since Tuesday. Neither has number nine.", "I saw what you did. I'm not saying which thing.", "You waved at me yesterday. I've put it under \"Threats\"."],
	"Sheriff Buckley": ["Afternoon, son. Whatever it is, it's swamp gas.", "Nine calls this morning. Eight were about you. One was you.", "I've been to the academy, son. They had a whole day on swamp gas. It was the only day.", "If you see anything strange, write it down. Then fold it up. Then keep it.",
		"Quiet day. I don't like it. I like it, but I don't like it.", "I arrested a goose once. It got off.", "I've got a gun, a badge, and a sandwich. I've only ever used the one.", "I'm looking for a man with a hat. Not you. A smaller hat.", "Town's got a crime rate of one. We take it in turns.", "I dusted for prints this morning. That's all. I just dusted."],
	"Ms. Quill": ["Shh.", "You are holding that book upside down, Mr. Plunkett. You've been holding it upside down since 1998.", "Somebody has returned a sandwich.", "I've moved you, in the catalog. You were under \"Fiction\". You're under \"Weather\" now.", "There is a whisper in Biography. I'm letting it finish.",
		"We've a new book about secrets. Nobody will tell me where it's shelved.", "I read four hundred pages last night. The butler didn't do it. He was the only one who didn't.", "Your card's expired. So has the man who signed it.", "I like you best on Wednesdays, when you're not here.", "Overdue isn't a crime, Mr. Plunkett. It's a character."],
	"Kiran": ["We've got a sale on. It's on everything I ordered by accident.", "A guy came in for a cable. He didn't say what for. I didn't ASK, man. I've grown.", "That radio in the window picked up a voice last night. It was just some dude ordering soup. It was gripping.", "I put a \"BACK IN FIVE MINUTES\" sign up in March.",
		"You ever think about how every battery's just waiting? ...Sorry. It's been slow.", "The display TV's haunted. It's only haunted on channel four. I've marked it down.", "Somebody bought one walkie-talkie. ONE, Norb.", "I fixed a toaster and now it does the news.", "Don't lean on that. It's load bearing. It's the only thing that is."],
	"Wanda": ["Sit anywhere, hon. Not there.", "Pie's cherry. Yesterday it was apple. I don't know what it'll be tomorrow, sugar. It decides.", "There was a fella in here ordered nothing, twice.", "I've been on my feet since 1986.", "Coffee's fresh. The mug isn't. They balance out.", "You've got the look of a man who's about to tell me something, hon. Let me sit down first.",
		"Somebody left a tip shaped like a question.", "I can carry nine plates. I've only got the seven plates.", "The bell over the door rang, and nobody came in. I poured them a coffee anyway. It's gone.", "If anybody asks, sugar, you were here the whole time. You usually are."],
	"Dot": ["Pump four's haunted. There's only three.", "Fella paid in acorns. Correct change.", "You buying, or are you being?", "I heard a noise out back. I've priced it.", "Restroom key's on a hubcap. The hubcap's on a car. The car's in Dayton.", "Slow day. Fast night. Don't ask.", "Nope.", "Hot dogs are two for one. They're not two. They're one, with a line on.",
		"Somebody put a dollar in the air machine and it said \"thanks\"."],
	"Regular Steve": ["HELLO. I AM HAVING A DAY.", "I HAVE BOUGHT A FENCE. I DO NOT KNOW WHO WINS.", "MY FAVORITE FOOD IS THE HOT ONE.", "I MOWED THE LAWN. IT CAME BACK.", "DO YOU ALSO HAVE THE BONES? GOOD. GOOD. ME TOO.", "I WENT TO THE PARTY. I STOOD IN THE CORNER WITH THE LAMP. WE TALKED FOR HOURS.", "THE WEATHER IS ON ME AGAIN.", "I HAVE LEARNED A JOKE. A MAN WALKS INTO A BAR. HE IS HURT."],
	"Brad": ["What's up, Debunkers! ...I'm not filming. It's just how I say hello now.", "I debunked breakfast this morning. It's just early lunch.", "I went one whole day without saying \"fake\". I had a nosebleed.", "This town's got nothing going on, bro. I've got nine hours of footage of it.", "Is that hat real? Like, is it a real HAT?", "I had a guy comment \"first\" on a video I haven't made."],
	"Gus": ["Howdy.", "Cow's fine.", "Lost a glove. Found a different one.", "Rained Tuesday. Rained up.", "Yep.", "Scarecrow quit.", "Had a dream I was a farmer. Woke up. Went to work."],
}
## About something he's asked to stay.
const STAYED := ["I gave somebody directions today. I said, \"Go left at %s.\" They thanked me.", "I've stopped noticing %s. That worries me more than when I noticed.", "My sister's coming on Sunday. I'm going to show her %s.", "There's been a petition about %s. It's to KEEP it.", "I said good morning to %s today. By accident. It's a habit now."]
## When somebody likes him, or doesn't, or it's late, or he was in the paper.
const FOND := ["There he is! I was only just saying something nice about you.", "I saved you one. I'm not going to say one what.", "You're a good egg, Norb. A bit cracked. But a good egg.", "I told somebody you were my friend. They said, \"Which one?\" I said, \"The one with the HAT.\""]
const COLD := ["Oh. It's you.", "I've got nothing to say to you. That's it. That's the nothing.", "I'm busy. I'm not. But I'm busy.", "Mm."]
const LATE := ["It's late, Norb. Even the moths have gone in.", "What are you doing up? What am I doing up?", "It's past my bedtime. It's past everybody's bedtime. This town hasn't got a bedtime."]
const READ := ["I read the paper. \"%s\". That was YOU, wasn't it?", "\"%s\", it says. I said to myself, I know that hat.", "They've got you in the Post again. \"%s\". I've cut it out.", "\"%s\". Page one. On a slow day, I grant you."]


static func line(who: String, said: Dictionary, rng_: int) -> String:
	var l: Array = SAYS[who]
	var left := range(l.size()).filter(func(i: int) -> bool: return not said.has("%s%d" % [who, i]))
	if left.is_empty():
		for i in l.size(): said.erase("%s%d" % [who, i])
		left = range(l.size())
	var i: int = left[rng_ % left.size()]
	said["%s%d" % [who, i]] = 1
	return l[i]
