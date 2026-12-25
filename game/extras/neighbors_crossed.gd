class_name NeighborsCrossed
extends RefCounted
## Three more stories for neighbors.gd, told from one neighbor to the next, as in neighbors_across.gd. In each of them the whole
## town's sure of something that never happened: a man who counts spoons, a man who waves, and a man called Don.

const FACTS := ["Forks were banned from some tables once. People said God had already given them FINGERS. He gave them ten.",
	"A woman invented the windshield wiper in 1903. Every car company said NO. They couldn't SEE it.",
	["@Dot", "The first price tags were so people would stop ASKING, Dot. It hasn't worked ONCE."]]

const TALES := {
	"spoon": {"title": "The Spoon Man", "slow": [6], "end": "There's a jar outside the diner. \"TAKE ONE. COME BACK.\" It's the best TRAP I've ever seen.", "parts": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "Norbert. Quickly. Has a man been to see you about a spoon?"], ["Norb", "WHAT man?"], ["Mrs. Hendershot", "Keep your voice down, dear. It was in my pie box. From the diner. I got it home, and I opened the lid, and there it was. I've had it since March."], ["Norb", "You STOLE a spoon."], ["Mrs. Hendershot", "I meant to take it back that Thursday. And then it was the next Thursday."]],
			["\"Where IS it?\"", "\"Just give it BACK.\"", "\"I never heard THAT.\""], [
				[["Mrs. Hendershot", "In the piano."], ["Norb", "You haven't GOT a piano."], ["Mrs. Hendershot", "I bought one, dear. I had to put it somewhere."]],
				[["Mrs. Hendershot", "And say what? I've been ordering by telephone since April, in a voice."], ["Norb", "What VOICE?"], ["Mrs. Hendershot", "Welsh."]],
				[["Mrs. Hendershot", "Thank you, dear. \"10:15. Norbert was never here.\""], ["Norb", "Don't write that DOWN!"]]]],
		["Sheriff Buckley", [["Norb", "Sheriff. This is hypothetical. What do you get for a SPOON?"], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Who's been talking?"], ["Norb", "You've got one TOO?"], ["Sheriff Buckley", "It was in with the pie, son. I was three blocks away before I saw it. I had the siren on."], ["Norb", "So why didn't you turn AROUND?"], ["Sheriff Buckley", "I'd have had to arrest me. I've only got one cell, and I'd have wanted the bottom bunk."], ["Sheriff Buckley", "They say there's a man comes around. He never raises his voice. He just counts."]]],
		["Ms. Quill", [["Norb", "Ms. Quill. What do you know about the SPOON man?"], [null, "smash"], ["Ms. Quill", "..."], ["Ms. Quill", "I fine people for a living, Mr. Plunkett. I have a spoon in my desk that isn't mine. I've made it a card. \"Spoon. Borrowed. Due back:\" And then I couldn't think what to put."], ["Norb", "Who told you there's a MAN?"], ["Ms. Quill", "Ida. She had it from the Sheriff."], ["Norb", "And who told HIM?"], ["Ms. Quill", "I believe he worked it out by himself. In the night."]]],
		["Kiran", [["Kiran", "Oh, the spoons? I've got nine, man."], ["Norb", "NINE?"], ["Kiran", "They come with the pie. I thought it was like cereal. I thought I was collecting them."], ["Norb", "And nobody's come to your HOUSE? A quiet man? COUNTING?"], ["Kiran", "The Sheriff came by. He asked me if I had any spoons, and he looked so sad. So I said no. And then he looked even sadder."], ["Norb", "He wanted it to be SOMEBODY, Kiran."]]],
		["Mom", [["Norb", "Mother. Have we got any spoons that aren't OURS?"], ["Mom", "That whole drawer, hon. There's one in every pie box."], ["Norb", "...And what did you DO about it?"], ["Mom", "I sent her a card."], ["Norb", "Saying WHAT?"], ["Mom", "\"Thank you for the spoon.\""], ["Norb", "..."], ["Norb", "The Sheriff's lying awake at NIGHT, Mother. Ida bought a PIANO."], ["Mom", "Well, I hope she plays it."]]],
		["Wanda", [["Norb", "Wanda. How many spoons have you LOST?"], ["Wanda", "I haven't lost any, sugar. I put them in the boxes. I bought six hundred, back in March."], ["Norb", "On PURPOSE?"], ["Wanda", "I thought, they'll have to bring it back. And while they're here, they'll sit down and have a coffee."], ["Wanda", "Nobody ever did. I figured it was the pie."], ["Norb", "It's not the PIE. The whole town's in HIDING, Wanda."]],
			["\"They think there's a SPOON man.\"", "\"Leave it to ME.\"", "\"The Sheriff's READY to go to jail.\""], [
				[["Wanda", "Is there?"], ["Norb", "..."], ["Norb", "There COULD be. Have you got a long coat?"]],
				[["Wanda", "What are you going to do, hon?"], ["Norb", "What they're EXPECTING. Have you got a long coat?"]],
				[["Wanda", "Over a spoon? They're a dollar a dozen."], ["Norb", "He needs to be CAUGHT, Wanda. By a professional. Have you got a long coat?"]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "He came, son. The Spoon Man. Last night, at my window."], ["Norb", "DID he? What was he LIKE?"], ["Sheriff Buckley", "Long coat. Terrible voice. He said there's an amnesty. You bring it to the diner, you sit down, you have a coffee. And then he walked into my trash cans."], ["Norb", "He sounds very PROFESSIONAL."], ["Sheriff Buckley", "He went to every house on the street. They were lined up outside Wanda's by seven, with their heads down. She ran out of chairs."], ["Sheriff Buckley", "Ida brought the piano."]],
			["\"Did anybody see his FACE?\"", "\"Will he be BACK?\"", "\"How was the COFFEE?\""], [
				[["Sheriff Buckley", "He had a scarf up to here, and a hat down to there."], ["Norb", "What KIND of a hat?"], ["Sheriff Buckley", "Son, I've known you since you were six. I didn't look at the hat."]],
				[["Sheriff Buckley", "I hope so. I slept like a baby."], ["Sheriff Buckley", "Tell him to mind the trash cans."]],
				[["Sheriff Buckley", "I had four. I told her everything. I told her about a stapler I took in 1996."], ["Norb", "What did she SAY?"], ["Sheriff Buckley", "She gave me a fork to take home."]]]],
	]},
	"wave": {"title": "The Man In The Green Car", "slow": [5, 6], "end": "He threw the new wiper out on the corner. Somebody's put a FLOWER by it.", "parts": [
		["Kiran", [["Kiran", "Hey, do you know the guy in the green car?"], ["Norb", "WHAT guy in the green car?"], ["Kiran", "He waves at me every morning, man. Big wave. Whole arm. I've been waving back since May, and now it's too late to ask."], ["Norb", "Who do you THINK he is?"], ["Kiran", "I figured he's an uncle. I've got a lot of uncles."]]],
		["Dot", [["Norb", "A man in a green car. He WAVES at people."], ["Dot", "Sure. He's got an account."], ["Norb", "Did he SAY that?"], ["Dot", "He put his hand up. I took it as a yes."], ["Norb", "How much has he SPENT?"], ["Dot", "Two coffees and a wiper blade. He came in and looked at the blade, and I said it's on the account, and he got nervous and left it. The coffees he took."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "Green car? That's my new deputy."], ["Norb", "Since WHEN?"], ["Sheriff Buckley", "I wrote to the county for one in the spring. Next thing, there's a fella going up and down Maple Street, waving at everybody, rain or shine. Well. Mostly rain."], ["Norb", "Have you ever SPOKEN to him?"], ["Sheriff Buckley", "I don't like to. He's doing so well. I've put him in for a medal."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "\"8:02, green car, waves. 8:40, green car, waves back.\" I've got pages of him, dear."], ["Mrs. Hendershot", "I'm not speaking to him just now. We had a week of sunshine in October, and he went by six times with both hands on the wheel. As if we'd never met."], ["Norb", "And then what HAPPENED?"], ["Mrs. Hendershot", "It came on to rain, and he was all over me."]],
			["\"He's signaling to the CLOUDS.\"", "\"He only LIKES you when it's wet.\"", "\"Read me that AGAIN.\""], [
				[["Mrs. Hendershot", "Then they're very rude. They never wave back."]],
				[["Mrs. Hendershot", "My first husband was like that. He was a roofer."]],
				[["Mrs. Hendershot", "\"Sunshine. Nothing. Sunshine. Nothing. Rain. Waves.\""], ["Norb", "...I had something there. It was right on the end of my HAT."]]]],
		["Regular Steve", [["Regular Steve", "NORBERT. I HAVE SOLVED THE WAVING MAN. I STOOD IN THE ROAD."], ["Norb", "You WHAT?"], ["Regular Steve", "HE STOPPED. HE WAS VERY GOOD AT IT. HE SAID HIS WIPER FELL OFF IN MAY. SO HE LEANS OUT, AND HE WIPES THE GLASS WITH HIS SLEEVE."], ["Norb", "..."], ["Norb", "He's not WAVING?"], ["Regular Steve", "HE WAS ONLY DRIVING THROUGH. THEN EVERYBODY WAVED AT HIM. HE HAS RENTED AN APARTMENT."], ["Regular Steve", "HE ASKED ME WHY PEOPLE ARE SO NICE HERE. I SAID IT IS A REGULAR TOWN."]],
			["\"We have to TELL them.\"", "\"Nobody says ANYTHING.\"", "\"What if he gets it FIXED?\""], [
				[["Regular Steve", "THEN KIRAN WILL HAVE ONE LESS UNCLE."], ["Norb", "..."], ["Norb", "Nobody says ANYTHING."]],
				[["Regular Steve", "I AM GOOD AT THAT. I HAVE NOT SAID ANYTHING SINCE I GOT HERE."], ["Norb", "About WHAT?"], ["Regular Steve", "EXACTLY."]],
				[["Regular Steve", "THEN HE WILL SEE US CLEARLY. I DO NOT THINK HE SHOULD."]]]],
		["Mom", [["Mom", "Set another place on Sunday, sweetie. That nice man from the green car's coming."], ["Norb", "You don't know who he IS, Mother."], ["Mom", "He's the one who waves."], ["Norb", "He ISN'T waving. He's WIPING. I wasn't supposed to say."], ["Mom", "I know that, hon. I can see his sleeve. It's soaking."], ["Norb", "Then why did you wave BACK?"], ["Mom", "Well, I had my hand free."]]],
		["Kiran", [["Kiran", "So the green car guy came in, and he'd bought a wiper. I put it on for him. Took two minutes."], ["Norb", "You FIXED it?"], ["Kiran", "He drove off, and it started raining, and the wiper's going, and he's just... looking at everybody. With his hands down. And they're all waving at him, man."], ["Norb", "What did he DO?"], ["Kiran", "He stopped the car, and he got out, and he pulled it off again."], ["Norb", "So how does he SEE?"], ["Kiran", "He doesn't. He hit the library."]],
			["\"How's the LIBRARY?\"", "\"Does the Sheriff know?\"", "\"And he's your UNCLE.\""], [
				[["Kiran", "She waved at him, man. He waved back. He took out the drop box."]],
				[["Kiran", "Dude, he's giving him the medal. He says you don't see many who'd stop."]],
				[["Kiran", "Yeah. He's coming to my birthday. I told him what he does for a living, so he'd know."]]]],
	]},
	"don": {"title": "Ask Don", "slow": [5, 6], "end": "There's a sign on Maple Street. \"ASK DON.\" It's pushed in to EXACTLY the right depth.", "parts": [
		["Dot", [["Norb", "Dot. Every yard sale in this town's got a sign that says \"ASK DON.\" WHO is Don?"], ["Dot", "Everybody knows Don."], ["Norb", "What does he LOOK like?"], ["Dot", "Search me. But I had a couch I couldn't move, and a guy who wouldn't quit haggling. So I put a Don sign on it. He read it, he nodded, and he went home."], ["Norb", "So Don's got the COUCH?"], ["Dot", "Don's got everything, hon."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "Don's the best thing that ever happened to this county."], ["Norb", "You've MET him?"], ["Sheriff Buckley", "Haven't had the pleasure. But I had two men fighting over a birdbath, and it got as far as gloves. I said, \"Ask Don.\" And they went quiet, and they shook hands."], ["Norb", "What did he TELL them?"], ["Sheriff Buckley", "Must've been firm. Neither one of them's said a word about it since."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "Don? He's been here for years, dear. His father was Don as well."], ["Norb", "What did the FATHER do?"], ["Mrs. Hendershot", "He was who you asked."], ["Norb", "Before DON."], ["Mrs. Hendershot", "Yes, dear. I thought he was dreadful. He told my sister to keep a lamp."]],
			["\"Describe him. SLOWLY.\"", "\"Where does he LIVE?\"", "\"What if he's more than one MAN?\""], [
				[["Mrs. Hendershot", "Tall. Unless he was sitting. I only ever heard about him from people who'd just been."]],
				[["Mrs. Hendershot", "Well, you'd have to ask him that."], ["Norb", "I can't ask him till I FIND him."], ["Mrs. Hendershot", "No. That's how he gets any peace."]],
				[["Mrs. Hendershot", "He'd need to be, dear. He did four yards on Labor Day."]]]],
		["Brad", [["Brad", "Don's not real, bro. Don's a story. It's what people tell themselves so they don't have to haggle."], ["Norb", "I've seen his SIGNS."], ["Brad", "Right. And who MAKES the signs?"], ["Norb", "..."], ["Norb", "Don't you do that. That's MINE. I do that."], ["Brad", "I'm just asking questions."], ["Norb", "That's what I SAY! Get your own THING!"]]],
		["Ms. Quill", [["Ms. Quill", "It's from a pack of six, Mr. Plunkett. The hardware store has had them since 1983. I'm afraid people push them in too far."], ["Norb", "Push WHAT in too far?"], ["Ms. Quill", "The sign. There's a second line. It's underground. If you'd give that one a pull?"], [null, "rustle"], ["Norb", "\"ASK. DON...\""], ["Norb", "\"...'T TOUCH.\""], ["Ms. Quill", "Yes."], ["Norb", "There's no DON. There's never BEEN a Don. It's a rule about TOUCHING."]],
			["\"This town's been run by a STAKE.\"", "\"The birdbath. The COUCH.\"", "\"Push it back IN.\""], [
				[["Ms. Quill", "It's been run by worse. I've read the minutes."]],
				[["Ms. Quill", "They settled it themselves, I suppose. They only wanted somebody to go home and blame."]],
				[["Ms. Quill", "I was hoping you'd say that. I've got a chair out there I would rather not discuss."]]]],
		["Dot", [["Dot", "Hey. I met Don."], ["Norb", "You CAN'T have! He's half a SENTENCE!"], ["Dot", "New guy, on Ladle Lane. Moved in last week, from Toledo. He's a dentist. He came in for gas, and he said, \"Hi, I'm Don.\""], ["Dot", "Nine people got in line."], ["Norb", "He doesn't KNOW anything! He can't have known what they were TALKING about!"], ["Dot", "They show him the thing. He looks at it. He says, \"Forty bucks.\" They go away happy. He's done two couches and a canoe."]],
			["\"Somebody has to TELL him.\"", "\"What did he say about MY things?\"", "\"So the signs were EARLY.\""], [
				[["Dot", "I told him he was expected. He got kind of choked up. Nobody in Toledo ever asked him squat."]],
				[["Dot", "Didn't come up. I asked him about your tab, though."], ["Norb", "What did he SAY?"], ["Dot", "\"Forty bucks.\""]],
				[["Dot", "By about thirty years. That's still better than the bus."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "Don's settling in. He's got himself one of those signs, for his own yard."], ["Norb", "He's put up a sign that says to ask HIM."], ["Sheriff Buckley", "I helped him with it. Took us four tries. He pushes it in, and he steps back, and he says, \"No, Sheriff. I can still see the T.\""]]],
	]},
}


## The Sheriff's got an opinion on how he sounded, and on how Don's been. They're kinder if he did it well.
static func told(id: String, n: int, lines: Array) -> Array:
	if id == "dish" and n == 0 and Sides.at("sd_dish") == Sides.DONE: # there's been one before
		return lines.slice(0, 1) + [["Norb", "ANOTHER dish. That's TWO. There's a NETWORK."], ["Wanda", "It's a small town, sugar. There's about four dishes."]] + lines.slice(1)
	if id == "wave" and n == 5 and float(Neighbors.box().get("wave_hose", 0.0)) >= 0.6:
		return lines + [["Mom", "He waved on Wednesday, too. There wasn't a cloud in the sky. You were very good, sweetie."], ["Norb", "...I was in BED on Wednesday."], ["Mom", "You were in the hedge, hon."]]
	if id == "don" and n == 6 and Neighbors.box().has("don_chair"):
		return lines + ([["Sheriff Buckley", "That was good advice he gave, the other afternoon. Hardly said a word. He looked shorter."]] if float(Neighbors.box().don_chair) >= 0.8 else [["Sheriff Buckley", "He had an off afternoon last week. Folks said he wouldn't stop talking."], ["Norb", "Maybe he had a lot to SAY."]])
	if id != "spoon" or n != 6 or float(Neighbors.box().get("spoon_voice", 0.0)) < 0.85: return lines
	return lines.map(func(l: Array) -> Array: return [l[0], str(l[1]).replace("Terrible voice.", "Voice like a church basement.")])


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("spoon"): add.call("nb_spoons", "nb_spoons", 24.4, 64.6, {}, "A jar of spoons", ["\"TAKE ONE. COME BACK.\" That isn't a sign. That's a LURE.", "I took one. I brought it back. I had a coffee. ...She's GOOD."])
	if over.call("wave"): add.call("nb_wiper", "nb_wiper", 47.6, 36.6, {}, "A windshield wiper", ["It's his. It's never been used. Somebody's put a FLOWER by it.", "I waved at it. I don't know why. My hand was FREE."])
	if over.call("don"): add.call("nb_don", "sign", 55.2, 36.2, {"t": "ASK DON.", "w": 1.4, "h": 0.6, "y": 0.4, "px": 0.26, "c": "8a3a2a"}, "Don's sign", ["\"ASK DON.\" I asked him about the moon landing. He looked at it. He said, \"Forty bucks.\"", "You can't see the T. I got down and checked. That's CRAFTSMANSHIP."])


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"nb_spoons":
			m.size = Vector3(0.7, 1.2, 0.5)
			for x: float in [-0.26, 0.26]:
				for z: float in [-0.16, 0.16]: m.box(Vector3(x, 0.35, z), Vector3(0.05, 0.7, 0.05), Color("6e5234"))
			m.box(Vector3(0, 0.72, 0), Vector3(0.66, 0.05, 0.46), Color("a8323a"), 1).cyl(Vector3(-0.12, 0.745, 0), 0.12, 0.13, 0.24, Color("a8c8c8"), 0, 0, 14)
			for i in 6: m.bar(Vector3(-0.12, 0.95, 0), Vector3(-0.12 + cos(i * 1.05) * 0.1, 1.12, sin(i * 1.05) * 0.1), 0.012, Color("d8dce4")).ball(Vector3(-0.12 + cos(i * 1.05) * 0.115, 1.16, sin(i * 1.05) * 0.115), Vector3(0.035, 0.05, 0.02), Color("d8dce4"))
			m.box(Vector3(0.17, 0.85, 0.12), Vector3(0.26, 0.2, 0.015), Color("f4f0e2")).say(Vector3(0.17, 0.85, 0.13), Vector3.ZERO, "TAKE ONE.\nCOME BACK.", 0.045, Color("2a2a34"), "hand")
		"nb_wiper":
			m.size = Vector3(0.6, 0.9, 0.3)
			m.ball(Vector3.ZERO, Vector3(0.24, 0.07, 0.18), Color("6a4a30"), 12).bar(Vector3(0, 0, 0), Vector3(0.12, 0.62, 0), 0.022, Color("2a2a30")).bar(Vector3(-0.14, 0.58, 0.02), Vector3(0.38, 0.68, 0.02), 0.026, Color("1c1c20"))
			m.bar(Vector3(-0.16, 0, 0.06), Vector3(-0.18, 0.3, 0.06), 0.012, Color("5a8a3a")).ball(Vector3(-0.18, 0.33, 0.06), Vector3(0.035, 0.035, 0.035), Color("e8c040"))
			for i in 6: m.ball(Vector3(-0.18 + cos(i * 1.05) * 0.055, 0.33 + sin(i * 1.05) * 0.055, 0.06), Vector3(0.034, 0.034, 0.015), Color("f0ece8"))
		_: return false
	return true
