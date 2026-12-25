class_name SupperClub
## The Friday supper club, once he's been round everybody. They've each got something going on, and it takes three Fridays to hear it.
## What's been heard is in Extras.box("mlady").far (who -> how many Fridays past the first), and .table when they've all sat down together.

## who: for the second and third Friday, [what's said first, what they talk about, what's said after]. The talk is as in Mlady.FOLK.
const MORE := {
	"Joyce": [
		[[["Joyce", "There's a job going. Capital City. Forty floors."], ["Norb", "FORTY? That's... that's a lot of numbers."], ["Joyce", "They've got one with a glass side. You can see out."], ["Norb", "Why would you want to see OUT?"]],
			[[0, "I've done the two in the county for nineteen years."], [0, "The bank's got a shudder. I like the shudder."], [2, "Would you go? If it were you?"], [1, "Forty floors."], [0, "My mother says take it. She's never been above a second floor."], [2, "Have you ever moved anywhere?"], [1, "I don't know."], [0, "I haven't told them no. I haven't told them anything."]],
			[["Joyce", "Everybody else said \"congratulations\"."], ["Norb", "What did I say?"], ["Joyce", "You said \"what's wrong with the shudder\"."]]],
		[[["Joyce", "I went up there. To have a look."], ["Norb", "And?"], ["Joyce", "Forty floors, and nobody says a word. It goes \"ting\", and they look at their shoes."]],
			[[0, "I rode it eleven times. Top to bottom."], [2, "What would you say to people, if you were stuck?"], [0, "There was a boy on nine who wanted to press all of them. So I let him."], [1, "His mother was livid."], [0, "And I thought about the bank. Mrs. Orr brings me a cookie."], [2, "Is it silly, staying for a cookie?"], [1, "Hm."], [0, "I've put a stool in mine now. In the corner. People sit."]],
			[["Joyce", "I called them Thursday. I said I've got a Friday thing."], ["Norb", "What THING?"], ["Joyce", "Eat your soup, Norbert."]]]],
	"Bernard": [
		[[["Bernard", "They're turning Leonard off."], ["Norb", "They can't turn off LEONARD."], ["Bernard", "County's found out there's no sea."]],
			[[0, "Letter came Tuesday. \"Surplus to coastline.\""], [2, "Did you know there was no sea?"], [0, "I did know. I took it as a sign I was doing well."], [1, "Aye."], [0, "Forty one years. He's never once blinked. Well. He blinks. That's his job."], [2, "Who'd you write to, about a thing like that?"], [1, "Hm."], [0, "Moths'll be heartbroken."]],
			[["Norb", "I'm going to write to them. I've written to them four hundred TIMES. They know my name."], ["Bernard", "Is that good?"], ["Norb", "They've got a DRAWER for me."]]],
		[[["Bernard", "They've come back. The county."], ["Norb", "They read my LETTER?"], ["Bernard", "They said to tell you please stop. And Leonard can stay."]],
			[[0, "He's down as a \"heritage bulb\" now. There's a plaque."], [2, "What did you put in the letter?"], [0, "Fella from the county came to look. Stood there till two in the morning."], [1, "Didn't say a word."], [0, "Then he says, \"My dad drove trucks. He'd have liked this.\""], [2, "Was your dad one for lights?"], [0, "Truckers use him. All this time. They come over the hill, and there's Leonard."], [1, "I never knew."]],
			[["Bernard", "Forty one years I thought nobody was out there."], ["Norb", "I look at him. From the lawn. Every NIGHT."], ["Bernard", "...Do you?"], ["Norb", "I thought he was a SATELLITE."]]]],
	"Philippa": [
		[[["Philippa", "I can't sleep."], ["Norb", "But that's... that's your whole THING."], ["Philippa", "Don't tell the team."]],
			[[0, "Eight nights. I just lie there. Being good at pillows."], [2, "What do you think about, when you can't?"], [0, "It's since we came in third. There was a boy from Dunmore. He DROOLED. It was beautiful."], [1, "He's nine."], [0, "I've tried sheep. They all look at me."], [2, "Does it ever happen to you?"], [1, "..."], [0, "If I stay up any longer I'll have to get a hobby."]],
			[["Norb", "I don't try to go to sleep. I try to stay UP. It's got a hundred percent failure rate."], ["Philippa", "...Say that again. Slower."]]],
		[[["Philippa", "We won."], ["Norb", "You WON?"], ["Philippa", "I tried to stay up. Like you said. I watched the whole of the opening speech."]],
			[[0, "I was gone by \"distinguished guests\"."], [0, "Six hours. They had to carry me off with the trophy."], [2, "Do you want to see it? It's a small gold bed."], [1, "There's a tiny me in it."], [0, "The boy from Dunmore shook my hand. He was asleep."], [2, "Would you come and talk to the team?"], [0, "They just need somebody to talk. About anything. For a long time."], [1, "You'd be so good."]],
			[["Norb", "I've got nine hours on STEEL."], ["Philippa", "Oh, they'll be gone in minutes."], ["Norb", "She said \"minutes\". That's not even the WARM UP."]]]],
	"Ozzie": [
		[[["Ozzie", "I laughed at one."], ["Norb", "At a FUNERAL?"], ["Ozzie", "Tuesday. They've put me on a warning."]],
			[[0, "It was a lovely man. He'd had himself buried in a canoe."], [0, "And it wouldn't go in. They'd measured him. They hadn't measured the canoe."], [2, "You'd have laughed, wouldn't you?"], [1, "Oh, dear."], [0, "It just came out. Honk. In front of the minister."], [2, "What do you do, when it's coming and you can't stop it?"], [0, "Twenty six years of crying. I didn't know I had one of those in me."], [1, "Honk."]],
			[["Norb", "I know about words that come out by themselves."], ["Ozzie", "What did you do?"], ["Norb", "I had some soup."], ["Ozzie", "...Did it help?"], ["Norb", "It's helping NOW."]]],
		[[["Ozzie", "The widow called. The canoe man's."], ["Norb", "Oh no."], ["Ozzie", "She wants to book me for her sister. She said, \"Bring the honk.\""]],
			[[0, "She said he'd planned it. He KNEW it wouldn't fit."], [0, "He wanted one person to go. Just one. And then they all could."], [2, "What would you want them to laugh at, at yours?"], [1, "I've had cards printed."], [0, "\"Ozzie. Tears. Also the other thing.\""], [2, "Would you check my spelling?"], [0, "I've got nine bookings. I cried when I saw. Real ones. I didn't charge."], [1, "Lovely mustard."]],
			[["Ozzie", "About yours. I thought it over. I'd do both."], ["Norb", "In which ORDER?"], ["Ozzie", "I'd wait and see how the hat goes in."]]]]}
## For every Friday after that.
const ANY := {
	"Joyce": [[["Joyce", "I've put a second stool in."], ["Norb", "Who's it for?"], ["Joyce", "Whoever's talking."]], [["Joyce", "Somebody pressed all the buttons, Tuesday."], ["Norb", "...It was a TEST."]]],
	"Bernard": [[["Bernard", "Leonard says hello."], ["Norb", "How does he SAY it?"], ["Bernard", "Same way he says everything."]], [["Bernard", "Eleven trucks last night. One flashed back."]]],
	"Philippa": [[["Philippa", "The team's asking when you're coming back. They got as far as the word \"carbon\"."]], [["Philippa", "Nationals are in March. We're in training. I had to be woken up to come here."]]],
	"Ozzie": [[["Ozzie", "Did a double yesterday. Cried at the first, honked at the second. Other way around from what they'd ordered."]], [["Ozzie", "Somebody asked for a \"medium\". I did a sort of hum."]]]}
const TABLE := [
	["Joyce", "I've pushed two together. Wanda said I couldn't. I told her I'm a professional."],
	["Bernard", "Is it a birthday?"], ["Norb", "It's a FRIDAY."],
	["Philippa", "Who's sitting next to who? I lean."],
	["Ozzie", "She can lean on me. I'm absorbent."],
	["Norb", "..."],
	["Norb", "I did a SEATING PLAN. It's got sight lines."],
	["Joyce", "Where are you, on it?"],
	["Norb", "I'm the X. By the exit."],
	["Joyce", "Scoot over, Bernard. He's coming in the middle."]]
const TALKS := [[0, "So the canoe's half in, and the minister looks at ME.", "Ozzie"], [2, "Norbert, settle this. Is an elevator a ROOM?", "Joyce"], [0, "He's a very good bulb. I've got a photo. Pass it around.", "Bernard"], [1, "Zz.", "Philippa"], [2, "Who had the soup? Nobody had the soup?", "Ozzie"], [0, "Nineteen years I've offered to show people the shaft. They look at their watches.", "Joyce"], [1, "...That's a lovely photo of a bulb.", "Bernard"], [2, "Same time next week, then? All of us?", "Joyce"], [0, "I was asleep for that. Start again from the canoe.", "Philippa"]]
const AFTER := [
	["Ozzie", "I'm welling up. It isn't the mustard."],
	["Bernard", "I haven't talked this much since the fog."],
	["Philippa", "I stayed awake for the whole thing. That's never happened. I'm so tired."],
	["Joyce", "You're quiet."],
	["Norb", "I had a card. For if it went quiet. It's got six TOPICS on it."],
	["Norb", "I never got it OUT."],
	[null, "good"],
	["Joyce", "Give it here, then. We'll do them next week."]]


static func far() -> Dictionary:
	var b := Mlady.box()
	if not b.get("far") is Dictionary: b["far"] = {}
	return b["far"]
static func got(who: String) -> int: return int(far().get(who, 0))
## Everybody's told him everything.
static func ready() -> bool: return MORE.keys().all(func(w: String) -> bool: return got(w) >= 2)


## What's said first, what they'll talk about, and what's said after, for the next time he sits with them.
static func next(who: String) -> Array:
	if not Mlady.met().has(who): return [Mlady.CLUB[who], [], []]
	if got(who) < 2: return MORE[who][got(who)]
	return [ANY[who][int(Mlady.box().get("n", 0)) % ANY[who].size()], [], []]


## They've all heard about each other by now.
static func table(c: Mlady) -> void:
	var g := c.g
	await c.talk(TABLE)
	var a: float = await g.play(Mlady.Talk.new({"who": "Joyce", "lines": TALKS, "title": "ONE TABLE", "all": true}))
	var d: float = await g.play(Mlady.Dinner.new({"who": "Joyce", "hard": 1.12, "all": true}))
	await c.talk(AFTER)
	var b := Mlady.box()
	var first: bool = not b.get("table", false)
	b["table"] = true
	b["n"] = int(b.get("n", 0)) + 1
	b["tbest"] = maxf(float(b.get("tbest", 0.0)), snappedf((a + d) / 2.0, 0.01))
	Sound.play("win")
	if first: G.cred += 3
	g.ui.toast("One table: %d out of 100" % roundi((a + d) * 50), "Five of us. I counted. I was one of THEM.", UI.AMBER)
	G.save()
