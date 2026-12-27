class_name HsIn3
extends RefCounted
## SPOILERS. Inside six more of the homes of hs_homes.gd: polls, quiz, jigsaw, letters, paint and fish.

const VERBS := {"hs_polls_box": "Vote", "hs_quiz_buzzer": "Play a round", "hs_jigsaw_puzzle": "Find a piece", "hs_letters_desk": "Help with a letter", "hs_paint_wall": "Pick a color", "hs_fish_tank": "Talk to the fish"}

const LOOKS := {
	"Henrietta": {"skin": "9a6a4c", "hair": "54504e", "hair_style": "updo", "top": "3a5a8a", "legs": "3a3a48", "shoes": "2e2e34", "badge": true, "tall": 0.94},
	"Rhoda": {"skin": "eac4a6", "hair": "5a1e1c", "hair_style": "waves", "top": "d8a030", "legs": "4a3a5a", "glasses": "2e2e34", "tall": 0.99},
	"Truman": {"skin": "7a4e36", "hair": "d8d4cc", "hair_style": "messy", "top": "8ab0cc", "legs": "4a4a50", "glasses": "8a8a90", "tall": 1.03},
	"Floyd": {"skin": "e6b896", "hair": "a8a49c", "hair_style": "none", "beard": "tache", "top": "7a8a5a", "pat": 15, "legs": "5a4a3a", "jowl": 0.6, "tall": 0.96, "belly": 0.3},
	"Harriet": {"skin": "e8bfa2", "hair": "5a3a24", "hair_style": "curl", "top": "e4e0d4", "straps": "4a6a9a", "legs": "4a6a9a", "shoes": "d8c890", "tall": 0.95},
	"Cecil": {"skin": "d8a684", "hair": "3a302a", "hair_style": "short", "top": "2e6a6a", "tie": "d8b850", "legs": "3a3a40", "glasses": "3a3a40", "tall": 0.97},
}
const NAMES := {"Henrietta": "a0c0f0", "Rhoda": "f0c870", "Truman": "b8dcf0", "Floyd": "c8d89a", "Harriet": "f0ccb0", "Cecil": "8adcd0"}
const FACTS := [
	["@Rhoda", "Reno's further west than Los Angeles. Look at a map. Then look at it again."],
	["@Truman", "The first jigsaws were maps. For children. Somebody wanted them to know how it all fits together."],
	["@Cecil", "They say a goldfish forgets in three seconds. It's more like months. He REMEMBERS me."],
	["@Harriet", "White isn't one color. The paint store's got forty of them. Somebody NAMED them all."]]

# ---------------------------------------------------------------- what they've got to say

const HENRIETTA := [
	[["Henrietta", "Good, a voter. Polls are open. They close when I sit down."], ["Norb", "What are we voting on?"], ["Henrietta", "Today's question. There's a new one whenever I've finished counting."], ["Norb", "Who asks for these?"], ["Henrietta", "That was question six. It lost."]],
	[["Norb", "Do YOU vote?"], ["Henrietta", "I count. You can't do both. You'd start rooting for something."]],
	[["Henrietta", "I knock on forty doors a week. Thirty of them pretend it's a radio."], ["Norb", "And the other ten?"], ["Henrietta", "Those are radios."]],
	[["Norb", "What's the margin of error?"], ["Henrietta", "One. It's always one. It depends if you come."]]]
const POLLS := [ # [the question, what can be ticked, what she says to each]
	["\"Should the stop sign say please?\"", ["Yes", "No"], ["Yes. One hundred percent. I'll tell the sign.", "No. One hundred percent. That's a strong feeling about a sign."]],
	["\"Which is the better chair?\"", ["The one by the window", "The one by the door"], ["The window. I'll let the other one down gently.", "The door. That's an upset. The window's been ahead since spring."]],
	["\"Is four o'clock the afternoon, or the evening?\"", ["The afternoon", "The evening", "It depends on the month"], ["The afternoon. Good. I've got plans that depend on it.", "The evening. Then I've missed supper by an hour.", "You wrote that in. There wasn't a box for that. There is now."]],
	["\"Does this town have enough benches?\"", ["Yes", "No", "Who's asking?"], ["Yes. I'll tell the man with the bench.", "No. I'll tell the man with the bench. He'll be so pleased.", "I am. It's written on my shirt."]],
	["\"Do you trust this poll?\"", ["Yes", "No"], ["Yes. That's the first time that one's come out in front.", "No. And you came all the way here to say so. That's what it's for."]]]

const RHODA := [
	[["Rhoda", "You're the first person through that door with a face like a contestant."], ["Norb", "What's a contestant's face like?"], ["Rhoda", "Worried, but not about this. Sit. Stand. Whatever wins. It's three questions, and I'm faster than you."]],
	[["Rhoda", "It's called \"Half Right.\" Weeknights at seven. I've got every episode on tape."], ["Norb", "Have you ever been on it?"], ["Rhoda", "Shall we play?"]],
	[["Norb", "What do you win?"], ["Rhoda", "A toaster. It's not about the toaster."], ["Norb", "Is it a good toaster?"], ["Rhoda", "Four slots."]],
	[["Rhoda", "My thumb's insured. For nine dollars. It's all they'd go to."]]]
const QUESTIONS := [ # [the card, three answers with the right one first, what he says about it]
	["How many states touch Ohio?", ["Five", "Four", "Six"], "Five. I check the BORDERS every night."],
	["Which has the shortest day?", ["Jupiter", "Mars", "The moon"], "Jupiter. Ten hours. You'd never get anything done."],
	["How many hearts does an octopus have?", ["Three", "One", "Eight"], "Three. One each for love, and one for emergencies."],
	["Which is further west?", ["Reno", "Los Angeles", "They're level"], "Reno. The coast leans. Nobody mentions it."],
	["How many bones in a giraffe's neck?", ["Seven", "Twenty", "One long one"], "Seven. I've got seven. His are just more committed."],
	["Which of these is a berry?", ["A banana", "A strawberry", "A raspberry"], "A banana. A strawberry's been LYING to us since breakfast."],
	["What color's a polar bear, under the fur?", ["Black", "White", "Pink"], "Black. It's a disguise. It's two disguises."],
	["Which planet's day is longer than its year?", ["Venus", "Mercury", "Saturn"], "Venus. You'd have a birthday before lunch."],
	["What's the hardest thing in your body?", ["Tooth enamel", "Your skull", "Your knee"], "Teeth. That's why I keep them where I can SEE them."]]

const TRUMAN := [
	[["Truman", "Watch the edge. It's two thousand pieces, and they're all sky."], ["Norb", "What's it a picture of?"], ["Truman", "Sky."], ["Norb", "Nothing in it? No planes? No lights?"], ["Truman", "I'll let you know. I'm not done."]],
	[["Truman", "I flew mail for thirty years. You'd think I'd recognize some of it."]],
	[["Norb", "How do you tell them apart?"], ["Truman", "By the shape. You stop seeing the blue after a week. Then you go outdoors, and there it is again."]],
	[["Truman", "There's a man upstate doing the ocean. We write to each other. He's got a boat in his. I wrote back, \"Good for you.\" I pressed very hard."]]]
const TRUMAN_AFTER := [
	[["Truman", "It took me a while to sit down again, after that last piece."], ["Norb", "Are you going to frame it?"], ["Truman", "I'm going to have breakfast on it. It's the only table I've got."]],
	[["Truman", "Next one's called \"Snow.\""], ["Norb", "Snow where?"], ["Truman", "On snow."]]]
const PIECES := [ # [what he's after, three pieces with the right one first, what's wrong with the others]
	["This one goes right in the corner. Top left. I've looked everywhere for it.", ["Two flat sides", "One flat side", "No flat sides"], ["That's an edge, but it isn't a corner. Look for two.", "That's from the middle somewhere. Good sky, though."]],
	["Now the bottom edge. The pieces on both sides of the gap have knobs pointing in at it.", ["A flat side, and two holes", "A flat side, and two knobs", "Two flat sides"], ["Knob to knob. They'll never forgive me.", "I've had four corners all along, and I don't need five."]],
	["This gap's in the middle. Three knobs pointing in, and one hole.", ["Three holes, and a knob", "Three knobs, and a hole", "Four holes"], ["Other way around. It's what the gap isn't.", "Close. It'd rattle."]]]

const FLOYD := [
	[["Floyd", "Come in. I'm writing to a company."], ["Norb", "What did they do?"], ["Floyd", "They made a door stop. My door has stopped."], ["Norb", "...That's a complaint?"], ["Floyd", "No. I thought somebody ought to tell them."]],
	[["Floyd", "People only write when a thing breaks. Think what that does to a man who makes hinges."]],
	[["Norb", "Do they write back?"], ["Floyd", "The hinge people send a card at Christmas. It opens beautifully."]],
	[["Floyd", "I buy stamps by the roll. They're very good stamps. I've told them so."]]]
const FLOYD_AFTER := [
	[["Floyd", "I'm writing to the stamp people again. It got there."], ["Norb", "They'll be pleased."], ["Floyd", "I should think they'll have it up on the wall."]],
	[["Floyd", "My brother's coming in the spring. I've oiled the gate, so I'll have to write to the oil people."]]]

const HARRIET := [
	[["Harriet", "Don't lean on that. It's wet. Or it's about to be."], ["Norb", "What color's it GOING to be?"], ["Harriet", "That's the question. I've been at it since I moved the dresser. You've got a fresh pair of eyes. Pick one."]],
	[["Harriet", "The man at the paint store sees me coming, and he gets out the little sticks."]],
	[["Norb", "Couldn't you leave it like it was?"], ["Harriet", "Hand me that brush."]],
	[["Harriet", "It always looks right in the can. So did I, probably."]]]
const HARRIET_AFTER := [
	[["Harriet", "He called on Sunday. I told him about the wall. He asked how tall he was."], ["Norb", "What did you say?"], ["Harriet", "I said, \"Come and check.\""]],
	[["Harriet", "I've started on the hall. There's nothing behind anything in the hall. I looked first."]]]
const COLORS := [ # [the name on the can, the paint, what she says once it's up]
	[["Warm Toast", "c89a64", "That's toast, all right. I can't sit in here without wanting jam."], ["Municipal Green", "86987a", "I feel like I ought to take a number."], ["Dry Dock", "8c98a0", "It's a very calm gray. It's calmer than I am."]],
	[["Second Cup", "9a7458", "It's coffee. I'll be up all night just looking at it."], ["Butter, Resting", "e4d08a", "It's cheerful. It was cheerful at me the whole time I was painting."], ["A Quiet Word", "a894a8", "Purple. They didn't have the nerve to put it on the can."]],
	[["Lake, Cloudy", "7c9aa4", "That's nice. That's really very nice. I don't like it."], ["Peach, Almost", "e0ac88", "Almost is right."], ["Porch Light", "ecdca8", "It looks like somebody's expected. That's worse, somehow."]]]

const CECIL := [
	[["Cecil", "Wipe your feet, please. He notices."], ["Norb", "Who notices?"], ["Cecil", "Mr. Prentiss. It's his house. I rent the couch."], ["Norb", "That's a fish."], ["Cecil", "He's never brought it up."]],
	[["Norb", "How much is the rent?"], ["Cecil", "A pinch in the morning, and a pinch at night. He put it up at Easter."]],
	[["Cecil", "He goes to the left for yes, and to the right for no. If he goes to the back, he wants to think it over."]],
	[["Cecil", "I asked him about a new rug in October. He's still at the back."]]]
const CECIL_AFTER := [
	[["Cecil", "I haven't told him. He's got a lot of plants depending on him."], ["Norb", "What if the other Prentiss comes?"], ["Cecil", "Then they can sort it out between them. I'll make coffee."]],
	[["Cecil", "I got the rug. He went to the left."]]]
const FISH := [ # [what he asks, what the fish does, what's said about it]
	["\"Is something going on in this town?\"", [["Norb", "He went to the left. That's a yes. That's a witness."], ["Cecil", "He went left because you're standing on the right."], ["Norb", "Then why am I standing on the right? Who put me here?"]]],
	["\"Is Cecil a good tenant?\"", [["Norb", "He's gone behind the castle."], ["Cecil", "..."], ["Cecil", "I was late once. It was one morning. I'd had a dentist."], ["Norb", "He's coming out. He's gone left."], ["Cecil", "Oh, thank goodness."]]],
	["\"Can I see the lease?\"", [["Norb", "Left. That's a yes."], ["Cecil", "It's in the drawer. My aunt left it. \"The house goes to Prentiss, who has looked after me so well.\" That's him. He was hers."], ["Norb", "...It's typed. There's a letterhead. \"Prentiss and Prentiss, Attorneys At LAW.\""], ["Cecil", "..."],
		["Cecil", "She did have a lawyer."], ["Norb", "So it's his house. The other one's. Has he ever come by?"], ["Cecil", "He sent a card once. It said, \"Hope you're settling in.\" I read it out to the tank."], ["Norb", "...I don't think he minds. I think that's what the card said."]]]]


# ---------------------------------------------------------------- what's in there

static func fit(home: String, r: HsHomes.Fit) -> void:
	match home:
		"polls":
			for x: float in [2.6, 7.6]: r.put("bulb", x, 3.2, 0, {"e": 1.3})
			r.put("rug", 5.0, 3.4, 0, {"w": 3.6, "d": 2.2, "c": "4a5a7a"}, "", "", "", {"free": true})
			r.put("armchair", 1.0, 5.2, 90, {"c": "6a7a9a"}, "wchair", "The chair by the window", "It's sitting up very straight. It knows it's in the running.")
			r.put("armchair", 9.1, 4.6, 270, {"c": "9a7a5a"}, "dchair", "The chair by the door", "It's a chair. It's got nothing to be ashamed of.")
			r.put("shelf", 0.35, 2.4, 90, {"of": "books", "n": 4}, "results", "The results", "Every result since she started. They're all bound. \"ONIONS: YES.\" \"HATS: UNDECIDED.\" I could stay here all day.")
			r.put("dresser", 9.0, 0.4, 0, {}, "pencils", "A drawer of pencils", "Little short pencils. HUNDREDS. They're all on strings. They're all on the same string.")
			r.put("plant", 6.9, 0.5)
		"quiz":
			r.put("bulb", 4.5, 2.6, 0, {"e": 1.8, "lc": "fff0c8"})
			r.put("rug", 4.5, 3.0, 0, {"w": 4.4, "d": 2.6, "c": "7a3a5a"}, "", "", "", {"free": true})
			r.put("hs_in_podium", 3.4, 2.0, 0, {"c": "c8483a", "who": "RHODA"}, "hers", "Her podium", "She's got her name on it, in lights. It's holiday lights. It's still her name.")
			r.put("hs_in_podium", 5.7, 2.0, 0, {"c": "3a6ac8", "who": "GUEST"}, "buzzer", "The other podium", "", {"reach": 1.5})
			r.put("tv", 0.45, 4.6, 90, {"still": true}, "tv", "The TV", "\"Half Right.\" It's paused. The man's got his hand up. He's had it up since I came in.")
			r.put("shelf", 0.35, 2.2, 90, {"of": "books", "n": 5}, "tapes", "Her tapes", "\"HALF RIGHT, 1 TO 40.\" It goes on like that. There's one with no number on it, and it's been put in backward.")
			r.put("couch", 7.6, 5.6, 180, {"c": "8a6a4a"})
			r.put("lamp", 8.5, 0.5)
		"jigsaw":
			r.put("bulb", 4.6, 3.0, 0, {"e": 1.7})
			r.put("rug", 4.6, 3.0, 0, {"w": 4.0, "d": 2.8, "c": "5a6a70"}, "", "", "", {"free": true})
			r.put("chair", 3.4, 1.4, 160)
			r.put("chair", 6.3, 1.5, 200)
			r.put("shelf", 0.35, 3.0, 90, {"of": "books", "n": 5}, "boxes", "Finished ones", "\"FOG.\" \"A WHITE WALL.\" \"GRAVEL, FROM ABOVE.\" He's been in training.")
			r.put("picture", 2.0, 0.07, 0, {"w": 0.9, "h": 0.6, "c": "9ac0dc"}, "photo", "A photograph", "It's a little mail plane, and a young man in goggles. He isn't looking at the camera. He's looking up.")
			r.put("coatrack", 8.4, 0.5, 0, {}, "jacket", "Flying jackets", "They still smell like sky. I don't know what sky smells like. THAT.")
			r.put("couch", 8.3, 5.0, 270, {"c": "6a7a6a"})
		"letters":
			r.put("bulb", 4.6, 3.0, 0, {"e": 1.4})
			r.put("lamp", 6.5, 0.5, 0, {}, "lamp", "A lamp", "It's on. He's very pleased with it. I've started to be pleased with it too.")
			r.put("rug", 4.6, 3.4, 0, {"w": 3.0, "d": 2.0, "c": "7a4a3a"}, "", "", "", {"free": true})
			r.put("shelf", 0.35, 2.6, 90, {"of": "books", "n": 5}, "replies", "The replies", "\"HINGES.\" \"BUCKETS.\" \"THE PEOPLE WHO MAKE THE LITTLE FEET FOR CHAIRS.\" They've all written back. They're all so nice.")
			r.put("armchair", 7.9, 3.4, 270, {"c": "7a6a4a"})
			r.put("boxes", 8.2, 5.8, 0, {}, "stamps", "Boxes", "It's envelopes. He's got enough for everybody who's ever made anything.")
		"paint":
			r.put("bulb", 4.0, 3.2, 0, {"e": 1.8})
			r.put("dresser", 6.9, 1.6, 270, {}, "dresser", "The dresser", "It's been moved out from the wall. There's a clean patch where it stood.")
			r.put("rug", 3.8, 1.5, 0, {"w": 4.0, "d": 1.4, "c": "d8d0bc"}, "", "", "", {"free": true})
			r.put("hs_in_cans", 1.0, 1.0, 0, {}, "cans", "Paint cans", "Nineteen cans, and they've each got one brushful out of them. That's a RECORD, probably.")
			r.put("couch", 6.6, 4.6, 270, {"c": "8a8a7a"}, "couch", "The couch", "It's under a sheet. It's got spots on it from every year she's LIVED here.")
			r.put("table", 1.0, 4.4, 90, {"w": 1.2, "d": 0.7}, "sticks", "Little sticks", "Color cards. \"Fog.\" \"Older Fog.\" \"Fog At Last.\" I like how that one ends.")
		"fish":
			r.put("bulb", 4.4, 3.2, 0, {"e": 1.3})
			r.put("rug", 4.4, 3.2, 0, {"w": 3.2, "d": 2.0, "c": "2e5a60"}, "", "", "", {"free": true})
			r.put("hs_in_tank", 4.4, 0.6, 0, {}, "tank", "Mr. Prentiss", "", {"reach": 1.6})
			r.put("couch", 7.9, 3.2, 270, {"c": "4a7a78"}, "couch", "The couch", "There's a sign on it. \"TENANT.\" He's kept it very neat.")
			r.put("dresser", 1.2, 0.4, 0, {}, "drawer", "A chest of drawers", "\"LEASE.\" \"FLAKES.\" \"LETTERS TO MR. PRENTISS.\" I'd better ask before I look. It's not HIS house.")
			r.put("picture", 7.0, 0.07, 0, {"w": 0.6, "h": 0.8, "c": "c8b898"}, "aunt", "His aunt", "She's holding a bag, with a fish in it. They've got the same expression.")
			r.put("table", 1.2, 4.6, 90, {"w": 1.2, "d": 0.8}, "table", "The table", "It's laid for two. One of the plates is very small.")


static func fill(home: String, r: HsHomes.Fit) -> void:
	match home:
		"polls":
			r.person("Henrietta", 6.2, 1.9, 340)
			_tally(r)
		"quiz": r.person("Rhoda", 3.4, 1.2, 0)
		"jigsaw":
			r.person("Truman", 4.9, 1.1, 0)
			_sky(r)
		"letters":
			r.person("Floyd", 5.9, 2.4, 330)
			_desk(r)
		"paint":
			r.person("Harriet", 5.7, 2.4, 330)
			_wall(r)
		"fish": r.person("Cecil", 5.9, 2.0, 330)


static func go(s: Story, id: String) -> bool:
	match id:
		"hs_polls_box": await _vote(s)
		"hs_quiz_buzzer": await _round(s)
		"hs_jigsaw_puzzle": await _piece(s)
		"hs_letters_desk": await _letter(s)
		"hs_paint_wall": await _color(s)
		"hs_fish_tank": await _ask(s)
		_: return false
	G.save()
	return true


static func meet(s: Story, who: String) -> bool:
	match who:
		"Henrietta": await s.g.talk(HsHomes.next("henrietta", HENRIETTA))
		"Rhoda": await s.g.talk(HsHomes.next("rhoda", RHODA))
		"Truman": await s.g.talk(HsHomes.next("truman2", TRUMAN_AFTER) if HsHomes.num("done_jigsaw") else HsHomes.next("truman", TRUMAN))
		"Floyd": await s.g.talk(HsHomes.next("floyd2", FLOYD_AFTER) if HsHomes.num("done_letters") else HsHomes.next("floyd", FLOYD))
		"Harriet": await s.g.talk(HsHomes.next("harriet2", HARRIET_AFTER) if HsHomes.num("done_paint") else HsHomes.next("harriet", HARRIET))
		"Cecil": await s.g.talk(HsHomes.next("cecil2", CECIL_AFTER) if HsHomes.num("done_fish") else HsHomes.next("cecil", CECIL))
		_: return false
	return true


## What changes as it goes along is taken away and put back.
static func _again(r: HsHomes.Fit, id: String, n: int) -> bool:
	var k := "hs_%s_%s" % [r.home, id]
	if r.has(id) and r.p.things[k].get("n", -1) == n: return false
	if r.has(id): r.gone(id)
	return true


static func _won(s: Story, home: String, title: String, says: String) -> void:
	HsHomes.done(home)
	G.nerve = minf(1.0, G.nerve + 0.2)
	G.cred += 1
	s.g.ui.toast(title, says, UI.AMBER)


# ================================================================ every vote counts

static func _tally(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("polls")
	if not _again(r, "tally", n): return
	if not r.has("box"): r.put("hs_in_ballot", 4.3, 1.5, 0, {}, "box", "The ballot box", "", {"reach": 1.5})
	r.put("hs_in_tally", 4.3, 0.07, 0, {"n": n}, "tally", "The board", "\"VOTES THIS YEAR: %d.\" That's ALL of them. That's %s." % [n, "nobody" if n == 0 else "me"])
	r.p.things["hs_polls_tally"].n = n


static func _vote(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_henrietta") == 0: await meet(s, "Henrietta")
	var n := HsHomes.num("polls")
	if n > 0 and not HsHomes.rested("polls", 240.0):
		await g.talk([["Henrietta", Fresh.of(["I'm still counting the last one. It's one, but I like to be sure.", "One vote per question. I've got my eye on you.", "Recount. Come back in a few minutes."])]])
		return
	var q: Array = POLLS[n % POLLS.size()]
	await Workshop.say(s, [["Norb", "It says... %s" % q[0]]])
	var i := await Workshop.choose(s, q[1])
	Sound.play("stamp")
	HsHomes.now("polls")
	HsHomes.put("polls", n + 1)
	_tally(HsHomes.at_home(g.place, "polls"))
	await Workshop.say(s, [["Henrietta", "That's one vote in. Counting."], ["Henrietta", "..."], ["Henrietta", q[2][i]]])
	if n + 1 != POLLS.size(): return
	await Workshop.say(s, [["Henrietta", "That's all five this season. I've got a sticker for that. I had them printed a while ago."], ["Norb", "\"I VOTED FIVE TIMES.\""], ["Norb", "...That's usually a crime."],
		["Henrietta", "I went door to door with those questions, you know. People said, \"Who'd care what I think?\""], ["Norb", "EVERYBODY should. I've been saying what I think for years."], ["Henrietta", "I know. I can hear it from here. I put you down as likely."]])
	_won(s, "polls", "A likely voter", "I'm one hundred percent of the electorate. I'm a landslide.")


# ================================================================ Half Right

static func _round(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_rhoda") == 0: await meet(s, "Rhoda")
	if not HsHomes.rested("quiz", 240.0):
		await g.talk([["Rhoda", Fresh.of(["I'm icing my thumb. Give me a few minutes.", "It's the commercials. You can stretch.", "I'm shuffling the cards. I don't look. I do it with my eyes shut."])]])
		return
	HsHomes.now("quiz")
	var n := HsHomes.num("quiz_n")
	HsHomes.put("quiz_n", n + 1)
	var his := 0
	await Workshop.say(s, [["Rhoda", ["Fingers on buzzers. First to say it gets it.", "Round two. I've had a banana.", "Again? Good. I was hoping."][mini(n, 2)]]])
	for j in 3:
		var q: Array = QUESTIONS[(n * 3 + j) % QUESTIONS.size()]
		var order := [0, 1, 2]
		order.shuffle()
		await Workshop.say(s, [["Rhoda", q[0]]])
		g.lock()
		s.right = order.find(0)
		var i := await g.ask(order.map(func(k: int) -> String: return q[1][k]))
		s.right = -1
		g.loose()
		if order[i] == 0:
			his += 1
			Sound.play("ding", -6.0)
			await Workshop.say(s, [["Norb", q[2]]])
		else:
			Sound.play("bad", -10.0)
			await Workshop.say(s, [["Rhoda", "%s! It's \"%s.\" And that's my point." % [["No", "Half right", "So close"][j], q[1][0]]]])
	var hers := 3 - his
	await Workshop.say(s, [["Rhoda", "That's %d to you, and %d to me. %s" % [his, hers, "You've done this before." if his == 3 else "You win. I'll want to see that again." if his > hers else "I win. You're good, though. You frown at the right time."]]])
	if his == 3 and HsHomes.num("quiz_all") == 0:
		HsHomes.put("quiz_all")
		Purse.earn(g, 5, "For knowing things.")
	if n + 1 != 3: return
	await Workshop.say(s, [["Norb", "You knew ALL of those. You could go on the real one."], ["Rhoda", "..."], ["Rhoda", "I did. That's the tape that's in backward."], ["Rhoda", "I buzzed first. Every single time. I was so quick, I hadn't read the question."],
		["Norb", "What did you say?"], ["Rhoda", "\"Toaster.\" Nine times."], ["Norb", "...Was it ever right?"], ["Rhoda", "Once. They gave me the toaster."], ["Rhoda", "I've learned them all since. I only needed somebody to play."]])
	_won(s, "quiz", "Half right", "She made me some toast. It did all four at once. We clapped.")


# ================================================================ two thousand pieces of sky

static func _sky(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("pieces")
	if not _again(r, "puzzle", n): return
	r.put("hs_in_jigsaw", 4.8, 2.4, 0, {"n": n}, "puzzle", "The sky", "", {"reach": 1.7})
	r.p.things["hs_jigsaw_puzzle"].n = n


static func _piece(s: Story) -> void:
	var g := s.g
	var n := HsHomes.num("pieces")
	if n > 3:
		g.bark(Fresh.of(["All of it. All of the sky. There's a coffee ring over by the left.", "I found one of those. It's in there somewhere. It's blue."]))
		return
	if HsHomes.num("t_truman") == 0: await meet(s, "Truman")
	if not HsHomes.rested("pieces", 240.0):
		await g.talk([["Truman", Fresh.of(["Let your eyes rest. You're starting to see clouds in it.", "I'm sorting. Give me a few minutes. That's the light blue, and that's the light blue.", "Sit with that one for a while. It was a good one."])]])
		return
	if n < 3:
		var q: Array = PIECES[n]
		await Workshop.say(s, [["Truman", q[0]]])
		await Workshop.quiz(s, [q[1][1], q[1][0], q[1][2]], [["Truman", q[2][0]], [], ["Truman", q[2][1]]], 1)
		Sound.play("tick")
		HsHomes.now("pieces")
		HsHomes.put("pieces", n + 1)
		_sky(HsHomes.at_home(g.place, "jigsaw"))
		await Workshop.say(s, [["Truman", ["There. Click. That's the best sound there is.", "That's the ground done. There isn't any ground, but that's where it'd be.", "That's it. That's the middle of the sky. I used to have to find it with a compass."][n]]])
		if n == 0: g.bark("There's something blue stuck to my shoe. I'm keeping it. It's evidence.")
		return
	await Workshop.say(s, [["Truman", "One left. Just the one. And it isn't here."], ["Truman", "I've had the rug up. I've been through the vacuum. I've written to the ocean man."], ["Norb", "What does it look like?"], ["Truman", "Blue. About so big. Two knobs."],
		["Norb", "...I found something like that the first day. It was on my shoe. I thought it was evidence."], [func() -> void: Sound.play("tick")], ["Truman", "..."], ["Truman", "Well, would you look at that."]])
	HsHomes.put("pieces", 4)
	_sky(HsHomes.at_home(g.place, "jigsaw"))
	await Workshop.say(s, [["Norb", "What do we do now?"], ["Truman", "Same as I always did. You look at it for a minute, and then you go home."]])
	_won(s, "jigsaw", "Clear skies", "Two thousand pieces, and there's NOTHING in it. I checked. It's the best news I've had all week.")


# ================================================================ dear sirs

static func _desk(r: HsHomes.Fit) -> void:
	var n := mini(HsHomes.num("letters"), 4)
	if not _again(r, "desk", n): return
	r.put("hs_in_desk", 4.6, 0.75, 0, {"n": n}, "desk", "His desk", "", {"reach": 1.6})
	r.p.things["hs_letters_desk"].n = n


static func _letter(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_floyd") == 0: await meet(s, "Floyd")
	var n := HsHomes.num("letters")
	if n > 3:
		g.bark(Fresh.of(["\"Dear Sirs. The lid fits.\" He's going to make somebody's week.", "\"So is mine.\" It's in a frame. It's three words, and it's got the best spot on the desk."]))
		return
	if not HsHomes.rested("letters", 240.0):
		await g.talk([["Floyd", Fresh.of(["It's in the mail. You can't hurry the mail. They do a wonderful job.", "Nothing back yet. I check the box, and then I check the hinge.", "Give it a few minutes. It's got to get there first."])]])
		return
	HsHomes.now("letters")
	match n:
		0:
			await Workshop.say(s, [["Floyd", "\"Dear Sirs. My door has stopped.\" That's all I've got. I don't know how to sign it."]])
			HsHomes.put("letter_a", await Workshop.choose(s, ["\"Sincerely\"", "\"Suspiciously\"", "\"Urgently\""]))
			await Workshop.say(s, [["Floyd", "That's got some weight to it. I'll put it in the box."]])
		1:
			await Workshop.say(s, [["Floyd", "They wrote back!"], ["Floyd", ["\"Thank you.\" On good paper. Somebody pressed very hard.", "They've sent a man to look at the door. He was very nice. He says it's stopped.", "They've sent another one, overnight. I don't have another door. I'm thinking about it."][HsHomes.num("letter_a")]],
				["Floyd", "This next one's to the lamp people. \"Dear Sirs. It is still on.\" Should I put something in with it?"]])
			HsHomes.put("letter_b", await Workshop.choose(s, ["A photo of the lamp", "A stamp, for the reply", "The lamp"]))
			await Workshop.say(s, [["Floyd", "They'll be glad of that. I would."]])
		2:
			await Workshop.say(s, [["Floyd", ["The lamp people have hung it in the lobby. Next to a photo of a different lamp.", "They used the stamp to send me two stamps. I don't know where this ends.", "They've sent it back. It was still on. The box was warm."][HsHomes.num("letter_b")]],
				["Norb", "What's THIS one? It's got a stamp on it already. It's an old stamp."], ["Floyd", "That's not to a company."], ["Norb", "..."], ["Floyd", "It's to my brother. \"The door stopped. The lamp's still on.\" I never know how those ones will go over."]])
			if await Workshop.choose(s, ["Mail it", "Put it back"]) == 0: HsHomes.put("mailed", 1)
			await Workshop.say(s, [["Norb", "I'm going right past the mailbox."], ["Floyd", "..."], ["Floyd", "It's a very good mailbox."]] if HsHomes.num("mailed") else [["Floyd", "It'll keep. It's good paper."], ["Norb", "It wouldn't cost any more than the LAMP one."], ["Floyd", "..."], ["Floyd", "I'll walk it down myself. If I think about it, I won't."]])
		3:
			await Workshop.say(s, [["Floyd", "He wrote back."], ["Norb", "What did he say?"], ["Floyd", "\"So is mine.\""], ["Norb", "...That's three words."], ["Floyd", "He was always the talker."]])
			_won(s, "letters", "It got there", "I'm going to write to somebody. I'm going to tell them something works.")
	HsHomes.put("letters", n + 1)
	_desk(HsHomes.at_home(g.place, "letters"))


# ================================================================ what's behind the dresser

static func _wall(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("coats")
	if not _again(r, "wall", n): return
	var c := "b8a88c" if n == 0 else str(COLORS[mini(n, 3) - 1][HsHomes.num("coat_%d" % (mini(n, 3) - 1))][1])
	r.put("hs_in_wall", 3.8, 0.07, 0, {"c": c, "marks": n > 3}, "wall", "The wall", "", {"reach": 1.6})
	r.p.things["hs_paint_wall"].n = n


static func _color(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_harriet") == 0: await meet(s, "Harriet")
	var n := HsHomes.num("coats")
	if n > 3:
		g.bark(Fresh.of(["\"NINE. AND A HALF. HE STOOD ON A BOOK.\" It's in pencil. It's the best thing on the wall.", "It goes all the way up to here. That's taller than me."]))
		return
	if not HsHomes.rested("coats", 240.0):
		await g.talk([["Harriet", Fresh.of(["Let it dry. You can't judge a wall when it's wet.", "Give it a few minutes. It changes its mind.", "Not yet. It's still tacky. In both ways."])]])
		return
	HsHomes.now("coats")
	if n < 3:
		var l: Array = COLORS[n]
		var i := await Workshop.choose(s, l.map(func(q: Array) -> String: return q[0]))
		HsHomes.put("coat_%d" % n, i)
		HsHomes.put("coats", n + 1)
		Sound.play("whoosh", -12.0)
		_wall(HsHomes.at_home(g.place, "paint"))
		await Workshop.say(s, [["Harriet", l[i][2]], ["Harriet", ["No. We'll try another one when that's dry.", "It isn't that. Leave it with me a few minutes.", "I don't think it's the color."][n]]])
		return
	await Workshop.say(s, [["Norb", "There's a part you keep going around."], ["Harriet", "Where?"], ["Norb", "There. By the door frame. Nineteen colors, and there's a stripe with NONE of them on it."], ["Harriet", "..."], ["Harriet", "That was behind the dresser."],
		["Norb", "It's pencil. \"THREE.\" \"FOUR.\" \"FOUR, IN SHOES.\" It goes up to..."], ["Harriet", "Six foot one. He's in Denver."], ["Norb", "You don't have to pick a color that goes over it. You can stop. You just paint up to the edge."],
		["Harriet", "And leave it showing?"], ["Norb", "It's a measurement. You don't paint over your data."], ["Harriet", "..."], ["Harriet", "Hand me the little brush."]])
	HsHomes.put("coats", 4)
	_wall(HsHomes.at_home(g.place, "paint"))
	_won(s, "paint", "Up to the edge", "My mother's got one of those. I'm on it. I stop at fourteen. I wouldn't stand still.")


# ================================================================ the owner

static func _ask(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_cecil") == 0: await meet(s, "Cecil")
	var n := HsHomes.num("fish")
	if n >= FISH.size():
		g.bark(Fresh.of(["He's gone to the left. I didn't ASK anything.", "He looks like he owns the place. ...He looks like he's looking after it.", "He's at the back. He's thinking about the rug."]))
		return
	if not HsHomes.rested("fish", 240.0):
		await g.talk([["Cecil", Fresh.of(["He's resting. He had a visitor.", "One question at a time, please. He likes to swim it off.", "He's having his supper. It's the rent."])]])
		return
	HsHomes.now("fish")
	HsHomes.put("fish", n + 1)
	Sound.play("splash", -14.0)
	await Workshop.say(s, [["Norb", FISH[n][0]]] + FISH[n][1])
	if n + 1 == FISH.size():
		await Workshop.say(s, [["Cecil", "Should I tell him?"], ["Norb", "He knows. Look at him. He's known for years."]])
		_won(s, "fish", "The owner's a fish", "I've dealt with a lot of landlords. I've dealt with one. He's my mother. This one's calmer.")
