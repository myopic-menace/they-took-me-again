class_name Mlady
extends RefCounted
## M'lady lessons. Norb goes on a date. There's a profile, some practice, a supper, and a word he's got to keep in.
## It runs from the case "mlady", from chapter two on. Afterwards there's a supper club at the Greasy Comet, with four people to sit with.
## The people he meets are fine. It's him.

const ASIDES := ["ml"]
const MOM := "Mom"
const NAMES := {"Joyce": "ffb87a", "Bernard": "9ac8e8", "Philippa": "d8b0e8", "Ozzie": "b8b8c0"}
const LOOKS := {
	"Joyce": {"skin": "8a5c40", "hair": "241c1e", "hair_style": "locs", "top": "d8783a", "legs": "3a4458", "straps": "3a4458", "belly": 0.2, "jowl": 0.3, "tall": 1.0},
	"Bernard": {"skin": "e0b090", "hair": "e8e4dc", "beard": "full", "top": "2a4a6a", "legs": "3a3a44", "hat": "cap", "hat_c": "1a2a4a", "belly": 0.6, "hair_style": "tufts", "tall": 1.02},
	"Philippa": {"skin": "e6c0a8", "hair": "8a4a3a", "hair_style": "long", "dress": "a88ac8", "pat": 4, "glasses": "3a3a5a", "tall": 0.96},
	"Ozzie": {"skin": "a87450", "hair": "2a2422", "hair_style": "short", "beard": "tache", "top": "1e1e24", "legs": "1e1e24", "tie": "101014", "tall": 1.04},
}
const MEDALS := {"ml_club": ["The Golden Napkin", "I sat with ALL of them. I asked them things. They answered.", "Have supper with everybody at the Friday club."], "ml_table": ["One Table", "Five spoons. One of them's mine.", "Get everybody from the Friday club around one table."]}
const LEARN := [
	["ml_hat", "Lessons: the hat", "The Sheriff wears a hat to work. Nobody laughs. I want to know how.", "@Sheriff Buckley"],
	["ml_talk", "Lessons: small talk", "Mrs. Hendershot can talk for an hour. I've timed it from behind the hedge.", "@Mrs. Hendershot"],
	["ml_gift", "Lessons: something to bring", "Circuit Barn does gifts. They're next to the batteries.", "@Kiran"]]
## Who's at supper: what they do, how quick the plate goes cold, how much they look at him, and what they say.
## What they say is [what sort, the words]: 0 they're telling him something, 1 they've stopped, 2 they've asked him.
const FOLK := {
	"Mrs. Hendershot": {"lines": [[2, "How's your mother, dear?"], [0, "They've moved the bus stop. Two feet. I've measured."], [1, "Well. There we are, then."], [0, "I had a cat that could open the fridge."], [2, "And what is it you DO all day?"], [1, "Mm."]]},
	"Joyce": {"food": 0.11, "eyes": 0.15, "hat": 0.13, "lines": [[0, "I fix elevators. There's two in the county."], [2, "Your profile said \"seeker\". Of what?"], [1, "So."], [0, "People don't look at you in there. They look at the numbers."], [2, "Is that hat wool?"], [0, "One time I was stuck with a tuba player. Four hours."], [1, "Good fries."], [2, "What do you do on a Friday?"]]},
	"Bernard": {"food": 0.1, "eyes": 0.12, "hat": 0.19, "lines": [[0, "I keep the lighthouse."], [1, "It's three hundred miles to the sea."], [0, "Not one ship. Not on my watch."], [2, "Are you a boat man?"], [1, "Hm. Fog."], [0, "The bulb's the size of a pig. I call him Leonard."], [2, "What do you do about gulls?"], [1, "Aye."]]},
	"Philippa": {"food": 0.12, "eyes": 0.21, "hat": 0.12, "lines": [[0, "I nap for the county. We came in third."], [2, "What pillow are you on?"], [0, "It's all in the ankles, people don't know that."], [1, "...Sorry. I was off there."], [2, "Do you snore, or do you whistle?"], [0, "I once slept through a parade. I was in it."], [1, "Zz."], [2, "How do you relax?"]]},
	"Ozzie": {"food": 0.19, "eyes": 0.15, "hat": 0.14, "lines": [[0, "I cry at funerals. They pay me. It's a real job."], [2, "Have you had anybody go lately?"], [1, "..."], [0, "I did three on Saturday. I was dry by the last one. I used an onion."], [2, "What makes you laugh?"], [0, "I can't watch the weather. There's always somewhere it's raining."], [1, "Nice booth."], [2, "Would you want a big one, or just family?"]]},
}
const CLUB := {
	"Joyce": [["Joyce", "Seat's warm. I told them it's reserved. They asked who for, and I said \"a hat\"."], ["Norb", "You said that?"], ["Joyce", "Sit down, Norbert."]],
	"Bernard": [["Bernard", "Evening. Clear tonight. You can see all the way to the mattress place."], ["Norb", "And no ships?"], ["Bernard", "And no ships."], ["Norb", "Then it's working."], ["Bernard", "...Nobody's ever put it like that."]],
	"Philippa": [["Philippa", "Keep it down till the soup. I've got regionals."], ["Norb", "I've slept through four FIRE alarms."], ["Philippa", "...Do you want to be on a team?"]],
	"Ozzie": [["Ozzie", "I'm off duty. If I well up, it's the mustard."], ["Norb", "Could you do me? If I went?"], ["Ozzie", "For you? No charge."], ["Norb", "..."], ["Norb", "That's the nicest thing anybody's ever said."]]}
const CASES := [
	{"id": "mlady", "from": 2, "sticker": "hat", "post": ["LOCAL MAN ASKED A QUESTION, WAITED", "Diner \"went quiet\"", "Witnesses at the Greasy Comet say a resident of Maple Street asked somebody how they were on Friday, and then didn't say anything. \"He just listened,\" said a waitress. \"I dropped a pie.\" His mother has bought three copies of this paper."], "title": "M'lady", "lead": "There's a word I say. It comes out by itself. And now Mom's gone and put my name on a list.",
		"stops": [
			{"at": "@Mom", "place": "pudding", "hint": "Mom's in the kitchen, and she's humming. She only hums when she's DONE something.", "talk": [["Mom", "Now don't be mad, honey. I signed you up."], ["Norb", "Down for what?"], ["Mom", "Wanda's doing a singles supper. Friday. It's two for one on soup."], ["Norb", "I've got a very full SCHEDULE, mother."], ["Mom", "You've got it on the fridge, hon. It says \"watch the sky\"."], ["Norb", "And who'll be watching it, if I'm eating soup?"], ["Mom", "I'll run out and look."], ["Norb", "...You've got to look up. Not just out."], ["Mom", "They want a few words about you, for the card. Go on. Be yourself. But a bit less."]], "story": "ml_card"}],
		"at": "pc", "place": "basement", "hint": "Write it up, on the computer. I've got a crumb trail and a napkin.", "talk": [["Norb", "Every other time, I've said the word, and they've left. Eleven out of eleven. The bus DRIVER left."], ["Norb", "This one stayed for pie. What did I do different?"]],
		"q": ["It was the HAT", "I asked her something, and shut UP", "It was the soup"], "right": 1,
		"wrong": ["It's the same hat. It's always been the same hat.", "", "The last fella left before the crackers."],
		"after": [["Norb", "I always go in with a speech. I've got cards. There's a bit about steel."], ["Norb", "And I said \"what's it like, between floors?\" And then I didn't have a card for the next bit. So I just waited."], ["Norb", "She talked for twenty minutes. She did the noises. Nobody had ever ASKED her."], ["Norb", "..."], ["Norb", "I don't think it's a word for ladies at all. I think it's what I say when I'm scared somebody's going to say something."]],
		"truth": "That word's a door I shut, very politely. If you leave it open, people come in and tell you about elevators.", "end": "Joyce serviced the one in the town hall. It's got three buttons, and the building's got two floors. The bottom one's worn right down. There's a tag: \"KEEP RUNNING. N.P.\""},
]
const GIFTS := ["Flowers. They're for a grave. It says so", "Jerky, with a bow on it", "A tiny fire extinguisher"]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("mlady")
static func met() -> Dictionary:
	var b := box()
	if not b.get("met") is Dictionary: b["met"] = {}
	return b["met"]
static func medal(id: String) -> bool: return met().size() >= CLUB.size() if id == "ml_club" else id == "ml_table" and box().get("table", false)
static func by(gentle: float, regular: float) -> float: return ConGames.by(gentle, regular)
static func steps(st: Story) -> Array: return Mlady.new(st)._steps()
static func play(which: String, o := {}) -> Mini: return {"card": Card, "tip": Tip, "talk": Talk, "dinner": Dinner}[which].new(o)


func say(who: String, words: String) -> void: await s.say(who, words)


func talk(l: Array) -> void: await ConCon.new(s).talk(l)


func ask(l: Array) -> int:
	g.lock()
	s.right = 0
	var i := await g.ask(l)
	s.right = -1
	g.hush()
	g.loose()
	return i


# ================================================================ Fridays

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or G.special != "" or not box().get("done", false) or G.step_id.begins_with("ml_"): return
	if not p.folk.has("Joyce") and not p.has_node("Joyce"): p.person("Joyce", 21.0, 59.6, 180)


static func chat(st: Story, who: String) -> Array:
	return [["Sit down for supper", Mlady.new(st).supper]] if who == "Joyce" else []


static func hello(st: Story, who: String) -> bool:
	if who != "Joyce" or G.step_id.begins_with("ml_"): return false
	await Mlady.new(st).talk([
		[["Joyce", "It's Friday somewhere, Norbert. There's a seat."]],
		[["Joyce", "They've got music in the new one at the bank. It's just the one song."], ["Norb", "Which song?"], ["Joyce", "Nobody's ever stayed in long enough."]],
		[["Joyce", "You didn't say it."], ["Norb", "I swallowed it. It was a big one."]],
		[["Joyce", "Bernard's asked if you can come and look at Leonard."], ["Norb", "The bulb?"], ["Joyce", "He doesn't ask just anybody."]]][int(box().get("n", 0)) % 4])
	return true


func supper() -> void:
	var who: Array = CLUB.keys()
	var b := box()
	if not b.get("best") is Dictionary: b["best"] = {}
	var best: Dictionary = b["best"]
	var l: Array = who.map(func(n: String) -> String: return "Sit with %s%s%s" % [n, "  (%d)" % roundi(float(best.get(n, 0)) * 100) if best.has(n) else "", "  (there's news)" if met().has(n) and SupperClub.got(n) < 2 else ""])
	if SupperClub.ready(): l.append("Everybody. One table")
	var i := await ask(l + ["Not tonight"])
	if i < 0 or i >= l.size(): return
	if i == who.size():
		await SupperClub.table(self)
		return
	var w: String = who[i]
	var news := met().has(w)
	var q := SupperClub.next(w)
	await talk(q[0])
	var a: float = await g.play(Talk.new({"who": w, "lines": q[1]}))
	var c: float = await g.play(Dinner.new({"who": w}))
	await talk(q[2])
	if news and SupperClub.got(w) < 2:
		SupperClub.far()[w] = SupperClub.got(w) + 1
		if SupperClub.ready(): g.ui.toast("Everybody's told me everything", "They should meet. There's a big table by the pie.", UI.GREEN)
	var k := snappedf((a + c) / 2.0, 0.01)
	var was := float(best.get(w, 0.0))
	best[w] = maxf(was, k)
	Flyer.tell("supper", {"key": w, "n": roundi(k * 100)})
	met()[w] = 1
	b["n"] = int(b.get("n", 0)) + 1
	Sound.play("win" if k > was else "good")
	g.ui.toast("Supper with %s: %d out of 100" % [w, roundi(k * 100)], "The best one yet. There was a laugh." if k > was else "Best: %d. I went on a bit about steel." % roundi(was * 100), UI.AMBER)
	g.bark("They asked if I'm coming NEXT week." if k > 0.7 else "I had soup in my lap for some of that. Nobody SAID anything.")
	G.save()


# ================================================================ how it goes

func _after(l: Array) -> String:
	for q: Array in l:
		if not G.did(q[0]): return q[3]
	return l[-1][3]


func _steps() -> Array:
	return [
	{"id": "ml_card", "aside": true, "no_cases": true, "place": "basement", "spot": "stairs", "turn": 200.0, "hour": 16.0, "title": ["THE BASEMENT, 4 PM. A FEW WORDS ABOUT YOU.", "M'lady"], "goal": "Fill in the card", "sub": "On the computer. It says \"a few words\". I've got a draft. It's from 2011.", "at": "pc", "need": ["ml_wrote"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "A few words. I've got four thousand. There's a map."]]),
		"on": {"pc": func() -> void:
			if G.did("ml_wrote"): return
			await talk([["Norb", "Mom says: keep what's true. Cut anything that sounds like a duel."]])
			var k := await g.play(Card.new())
			await talk([["Norb", "\"Norb. Thirty four. Likes: the sky. Good with a radio. Kind to birds.\""], ["Norb", "That's it? That's all that's left?"], ["Norb", "...It's not a bad little fellow, is it?" if k > 0.6 else "It still says \"SWORN ENEMIES: SEE OVER\". That's fine. That's just honest."], [null, "ding"], ["Norb", "There's an answer. There's one. Somebody's answered."], ["Norb", "\"I fix elevators. I've got questions about the hat. Joyce.\""], ["Norb", "QUESTIONS. She's GOOD."], ["Norb", "I don't know how to do ANY of this. I'm going to need lessons."]])
			s.done("ml_wrote")},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "ml_learn", "aside": true, "no_cases": true, "place": "pudding", "spot": "porch", "turn": 90.0, "hour": 13.0, "title": ["PUDDING, FRIDAY. SIX HOURS TO SOUP.", "Lessons"], "goal": LEARN[0][1], "sub": LEARN[0][2], "goals": LEARN, "need": ["ml_hat", "ml_talk", "ml_gift"], "at": func() -> String: return _after(LEARN),
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Norb", "Three lessons. The hat, the talking, and a TRIBUTE."]]),
		"on": {
			"@Mom": func() -> void: await talk([["Mom", "I've ironed your good shirt, hon."], ["Norb", "I've got a good shirt?"], ["Mom", "It was in the wrapper."]]),
			"@Sheriff Buckley": func() -> void:
				if G.did("ml_hat"):
					await talk([["Sheriff Buckley", "You're over tipping, son. You'll put your back out."]])
					return
				await talk([["Norb", "Dale. Two men in hats. Talk to me."], ["Sheriff Buckley", "It's a hat, Norbert. You touch it, you nod, you keep walking."], ["Norb", "And then I say it."], ["Sheriff Buckley", "Say what?"], ["Norb", "...M'la"], ["Sheriff Buckley", "No."], ["Norb", "It's half OUT, Dale!"], ["Sheriff Buckley", "Swallow it. Here's how it goes. Everybody's got their own amount of hat. Give 'em that much, and no more."]])
				var k := await g.play(Tip.new())
				await talk([["Sheriff Buckley", "That's a tip. That's a real one. I'd let that go by."] if k > 0.6 else ["Sheriff Buckley", "You bowed to the dog."], ["Norb", "He bowed first." if k <= 0.6 else "I felt it. It was so small."], ["Sheriff Buckley", "And when you sit down to eat, son, it comes off."], ["Norb", "What does?"], ["Sheriff Buckley", "The hat."], ["Norb", "...We'll see."]])
				s.done("ml_hat"),
			"@Mrs. Hendershot": func() -> void:
				if G.did("ml_talk"):
					await talk([["Mrs. Hendershot", "Ask her about her mother, dear. No. Don't."]])
					return
				await talk([["Norb", "Ida. How do you talk to people?"], ["Mrs. Hendershot", "You're doing it now, dear."], ["Norb", "This doesn't count. You're a source."], ["Mrs. Hendershot", "When they're telling you something, hush. When they stop, ask. When they ask, tell them, and then stop."], ["Norb", "Stop when?"], ["Mrs. Hendershot", "Before the sword, dear."]])
				var k := await g.play(Talk.new({"who": "Mrs. Hendershot"}))
				await talk([["Mrs. Hendershot", "That was a chat, Norbert."] if k > 0.6 else ["Mrs. Hendershot", "You told me about steel twice, dear."], ["Norb", "How long did I go?"], ["Mrs. Hendershot", "Four minutes. I've got it in the book."], ["Norb", "That's a record."]])
				s.done("ml_talk"),
			"@Kiran": func() -> void:
				if G.did("ml_gift"):
					await talk([["Kiran", "No returns, man. It's got a bow on it."]])
					return
				await talk([["Norb", "I need a gift. It's for a lady of the SHAFTS."], ["Kiran", "The what?"], ["Norb", "She fixes elevators."], ["Kiran", "That's so cool. Okay, so I've got three things."]])
				var i := maxi(await ask(GIFTS), 0)
				box()["gift"] = i
				await talk([["Kiran", ["It's got a little cross on it. I can pick that off.", "Teriyaki. Classy.", "Under five bucks. It's real, it works on, like, a candle."][i]], ["Norb", "She'll be SPEECHLESS."], ["Kiran", "Just be, like, normal. Do you have a normal?"], ["Norb", "I had one. I lent it to someone."]])
				Sound.play("item")
				s.done("ml_gift")},
		"after": func() -> void: await g.ui.fade(1.0, 0.6)},

	{"id": "ml_supper", "aside": true, "no_cases": true, "place": "pudding", "spot": "diner", "turn": 180.0, "hour": 19.0, "title": ["THE GREASY COMET, 7 PM.", "Singles Supper"], "goal": "Go and sit down", "sub": "Corner booth. She's reading the menu like it's got a fault.", "at": "@Joyce", "need": ["ml_ate"],
		"cast": func() -> void:
			if G.place != "pudding": return
			for q: Array in [["Joyce", 21.0, 59.6, 180], ["Bernard", 11.6, 60.0, 180], ["Philippa", 9.0, 60.0, 200], ["Ozzie", 14.4, 59.4, 120]]:
				if not g.place.folk.has(q[0]): g.place.person(q[0], q[1], q[2], q[3]),
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["Wanda", "Evening, sugar. You're on four. She's early."], ["Norb", "Is that bad?"], ["Wanda", "Breathe, hon. In too."]]),
		"on": {
			"@Wanda": func() -> void: await talk([["Wanda", "Soup's on the house if you ask her one question. That's my rule."]]),
			"@Bernard": func() -> void: await talk([["Bernard", "I keep the lighthouse."], ["Norb", "What lighthouse?"], ["Bernard", "Exactly."]]) if LastStreet.num("w_Bernard") == 0 else await talk([["Norb", "Who's watching it?"], ["Bernard", "Leonard."], ["Norb", "...That's fair."]]),
			"@Philippa": func() -> void: await talk([["Philippa", "..."], ["Norb", "She's asleep. She's got a fork in her hand."]]),
			"@Ozzie": func() -> void: await talk([["Ozzie", "I'm so sorry."], ["Norb", "What for?"], ["Ozzie", "Habit."]]),
			"@Joyce": _date},
		"after": func() -> void: await g.ui.fade(1.0, 0.7)},

	{"id": "ml_home", "aside": true, "no_cases": true, "place": "pudding", "spot": "porch", "turn": 90.0, "hour": 21.8, "goal": "Go in and tell Mom", "sub": "She's up. She's got the light on, and she's pretending to do the crossword.", "at": "@Mom", "need": ["ml_told"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "It's Friday next FRIDAY too. I checked."]]),
		"on": {"@Mom": func() -> void:
			await talk([["Mom", "Well?"], ["Norb", "She did a cable for me. With her mouth. \"Wub, wub, wub, ting.\""], ["Mom", "That's lovely, hon."], ["Norb", "The \"ting\"'s the door."], ["Mom", "Is she your girlfriend?"], ["Norb", "No. She's my Friday."], ["Mom", "..."], ["Mom", "That's the best sort, honey."], ["Norb", "Did you look at the sky?"], ["Mom", "I looked every ten minutes. I wrote it down."], ["Norb", "...\"Seven ten. Dark. Seven twenty. Dark. Seven thirty. A plane, I waved.\""], ["Norb", "Mother. This is the best LOG I've ever read."]])
			s.done("ml_told")},
		"after": func() -> void:
			box()["done"] = true
			met()["Joyce"] = 1
			g.ui.toast("The Friday club", "Joyce keeps the corner booth at the Greasy Comet. There's three more to sit with.", UI.AMBER)
			await g.ui.fade(1.0, 0.5)
			G.flags["resume_spot"] = "kitchen"
			s.come_back()},
	]


func _date() -> void:
	if G.did("ml_ate"): return
	var gift := int(box().get("gift", 0))
	await talk([["Joyce", "You're the hat."], ["Norb", "M'la"], ["Norb", "...MMM. Soup. I was saying, mmm, soup."], ["Joyce", "It's not here yet."], ["Norb", "I could smell it coming."], ["Joyce", "Sit down, Norbert. I don't bite. I've been under a gearbox since six."]])
	await talk([["Norb", "I've brought you a TRIBUTE."]] + [
		[["Joyce", "\"In Loving Memory.\""], ["Norb", "He said he'd pick that off."], ["Joyce", "No, leave it. There was a pump I was very fond of."]],
		[["Joyce", "It's jerky."], ["Norb", "It's got a bow."], ["Joyce", "I've had flowers. You can't eat flowers in a shaft."]],
		[["Joyce", "Is this a real extinguisher?"], ["Norb", "It'll do a candle."], ["Joyce", "...You had it inspected?"]]][clampi(gift, 0, 2)])
	var a := await g.play(Talk.new({"who": "Joyce"}))
	await talk([["Joyce", "You're all right at this." if a > 0.6 else "You breathe a lot when you're thinking."], ["Norb", "I had lessons."], ["Wanda", "Two soups. Watch the spoons, they're hot."]])
	var b := await g.play(Dinner.new({"who": "Joyce"}))
	await talk([["Joyce", "You didn't get any on you. I did." if b > 0.6 else "You've got soup on your eyebrow."], ["Joyce", "So. The hat. Is there something under it?"], ["Norb", "Just the TOP of me."]])
	var off := await ask(["Take it off", "\"It stays on. I'll tell you why.\""]) == 0
	if off:
		g.norb.wear(Game.norb_look().merged({"hat": ""}, true))
		Sound.play("pop")
		await talk([["Joyce", "Huh."], ["Norb", "What? What is it?"], ["Joyce", "Nothing. It's a head. It's a good one."], ["Norb", "It's COLD out there."], ["Joyce", "Put it back on, then. I only wanted to see if you would."]])
		g.norb.wear(Game.norb_look())
	else: await talk([["Norb", "I'm not hiding anything. It's just, when it's on, I know which one's me."], ["Joyce", "I've got a wrench like that."], ["Norb", "...Do you take it to weddings?"], ["Joyce", "It's in the bag."]])
	await talk([["Norb", "I had a card for this bit. It's about steel. I don't... I don't have the card."], ["Norb", "What's it like? Between floors?"], ["Joyce", "..."], ["Joyce", "Nobody's ever asked me that."]])
	await g.ui.fade(1.0, 0.7)
	g.lock()
	await g.wait(0.6)
	g.loose()
	g.ui.fade(0.0, 0.7)
	await talk([["Joyce", "...and THEN it goes \"ting\"."], ["Norb", "It knows."], ["Joyce", "That's what I've always said! It knows!"], ["Wanda", "Hon, we've been closed a half hour."], ["Joyce", "Listen. Norbert. I'm not after a boyfriend. I told my sister I'd come."], ["Norb", "I told my mom."], ["Joyce", "I just don't like eating on my own on a Friday."], ["Norb", "...You can just say that?"], ["Joyce", "Same time next week?"], ["Norb", "M'l"], ["Norb", "...Yes. Yes, please."]])
	s.done("ml_ate")


# ================================================================ a few words about you

class Card extends Mini:
	## His draft goes by, a line at a time. Keep what's true and wouldn't start a duel. There's not long to read it.
	const LINES := [["I AM KIND TO BIRDS", 1], ["M'LADY WILL BE REQUIRED TO DUEL", 0], ["I LOOK AT THE SKY A LOT", 1], ["SEEKING: A MAIDEN (WILL ACCEPT A SQUIRE)", 0], ["GOOD WITH A RADIO", 1], ["IQ: 190 (SELF TESTED)", 0], ["I CALL MY MOM EVERY DAY. SHE'S UPSTAIRS", 1], ["NO TIME WASTERS. NO GARYS", 0], ["I CAN COOK ONE THING", 1], ["MY SWORDS HAVE NAMES. YOU'LL LEARN THEM", 0],
		["I'VE GOT A GOOD COAT", 1], ["YOU MAY SPEAK SECOND", 0], ["I NOTICE THINGS", 1], ["MUST NOT BE A LIZARD (THERE'S A TEST)", 0], ["I'LL SHARE MY TENDERS, IF I LIKE YOU", 1], ["NO QUESTIONS TILL THE END", 0], ["I'VE SEEN SOME STRANGE LIGHTS", 1], ["FEDORA RANK: GRANDMASTER", 0], ["I'M A LITTLE NERVOUS", 1], ["REFERENCES: DENIED TO COMMENT", 0]]
	var deck: Array = []
	var n := 0
	var right_ := 0
	var y := 0.0
	var fly := 0.0
	var way := 0
	var kept: Array = []
	var good := true

	func matters() -> int: return 1

	func many() -> int: return 14

	func auto() -> void: end(1.0)

	func begin() -> void:
		var yes := LINES.filter(func(q: Array) -> bool: return q[1] == 1); var no := LINES.filter(func(q: Array) -> bool: return q[1] == 0)
		yes.shuffle(); no.shuffle()
		deck = yes.slice(0, 7) + no.slice(0, 7)
		deck.shuffle()

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if fly > 0.0:
			fly -= dt
			if fly <= 0.0:
				n += 1
				y = 0.0
				if n >= many(): end(clampf((right_ - many() * 0.5) / (many() * 0.5), 0.0, 1.0), 0.8)
			return
		y += dt / (Shower.by(5.2, 3.4) * (1.0 - n * 0.026))
		if y >= 1.0: _go(1) # what he doesn't cut goes in

	func _go(w: int) -> void:
		way = w
		fly = 0.38
		good = (deck[n][1] == 1) == (w == 1)
		if good: right_ += 1
		if w == 1: kept.append(deck[n][0])
		Sound.play("good" if good else "bad", -6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or fly > 0.0 or (e is InputEventKey and e.echo): return
		for q: Array in [["g_left", -1], ["g_right", 1]]:
			if not e.is_action_pressed(q[0]): continue
			get_viewport().set_input_as_handled()
			_go(q[1])
			return

	func _draw() -> void:
		frame("A FEW WORDS ABOUT YOU", "Left cuts it. Right keeps it. Keep what's true.")
		var a := area.position
		var paper := Rect2(a + Vector2(556, 66), Vector2(300, 404)) # the card
		draw_rect(paper, Color("f0e8d4")); draw_rect(paper.grow(-8), Color("c87a8a"), false, 2)
		middle(paper.position + Vector2(150, 42), "SINGLES SUPPER", 25, Color("a83a52"), Kit.title)
		text(paper.position + Vector2(20, 74), "Name: NORB", 20, Color("3a3032"), Kit.hand)
		for i in kept.size():
			var small := 17 # the long ones go on a bit smaller, all of them
			while Kit.hand.get_string_size(kept[i].to_lower(), HORIZONTAL_ALIGNMENT_LEFT, -1, small).x > 262 and small > 12: small -= 1
			draw_string(Kit.hand, paper.position + Vector2(20, 104 + i * 21), kept[i].to_lower(), HORIZONTAL_ALIGNMENT_LEFT, 262, small, Color("3a3032"))
		for i in 2:
			var r := Rect2(a + Vector2(24 + i * 262, 420), Vector2(240, 50))
			draw_rect(r, (ConGames.RED if i == 0 else UI.GREEN) * Color(1, 1, 1, 0.16)); draw_rect(r, ConGames.RED if i == 0 else UI.GREEN, false, 2)
			middle(r.get_center() + Vector2(0, 9), ["CUT IT", "KEEP IT"][i], 25, ConGames.RED if i == 0 else UI.GREEN, Kit.bold)
		if n < deck.size():
			var at := a + Vector2(276, 130 + y * 210)
			if fly > 0.0: at += Vector2(way * (0.38 - fly) * 900.0, 60 * (0.38 - fly))
			draw_set_transform(at, (way * (0.38 - fly) if fly > 0.0 else sin(t * 1.6) * 0.015), Vector2.ONE)
			draw_rect(Rect2(-232, -46, 464, 92), Color("e8e4d8")); draw_rect(Rect2(-232, -46, 464, 92), (UI.GREEN if good else ConGames.RED) if fly > 0.0 else Color("8a8478"), false, 3)
			var px := 25
			while Kit.bold.get_string_size(deck[n][0], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 436: px -= 1
			middle(Vector2(0, 9), deck[n][0], px, Color("2a2628"), Kit.bold)
			draw_set_transform(Vector2.ZERO)
		if fly <= 0.0: bar(a + Vector2(24, 396), 502, 1.0 - y, UI.AMBER)
		text(a + Vector2(430, 40), "%d of %d" % [mini(n + 1, many()), many()], 22, UI.DIM, Kit.bold)


# ================================================================ the right amount of hat

class Tip extends Mini:
	## Hold to tip it, let go when it's enough. Everybody's got their own amount. Too much, and the word gets out.
	const FOLK := [["The mailman", 0.2, "A nod", "3a5a9a"], ["A dog", 0.1, "Hardly", "b08a5a"], ["A widow", 0.62, "Properly", "2a2a30"], ["Another hat", 0.4, "Half", "6a5a3a"], ["Mayor", 0.5, "Fairly", "7a3a5a"], ["A hearse", 0.92, "RIGHT off", "16161a"], ["A bus", 0.3, "A bit", "c8963a"]]
	var row: Array = []
	var n := 0
	var x := 1.0 # where they are, right to left
	var tip := 0.0
	var held := false
	var done_ := false
	var hits := 0
	var out := "" # what came out
	var good := false
	var word := 0.0

	func matters() -> int: return 1

	func many() -> int: return 12

	func auto() -> void: end(1.0)

	func begin() -> void:
		row = FOLK.duplicate()
		row.shuffle()
		var last: Array = row.back()
		while row.size() < many():
			var q: Array = FOLK.pick_random()
			if q != last: row.append(q)
			last = q

	func wide() -> float: return Shower.by(0.1, 0.066)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		x -= dt / (Shower.by(4.4, 3.3) * (1.0 - n * 0.032))
		if held and not (Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)): # let go, maybe with the menu up
			held = false
			if not done_ and tip > 0.0: _release()
		if not done_ and x < 0.72 and x > 0.2 and held: # already holding when they come along is fine
			tip += dt * (0.62 + n * 0.025)
			if tip >= 1.0:
				tip = 1.0
				_release()
		elif held and x <= 0.2 and not done_: _release()
		elif done_ or not held: tip = maxf(tip - dt * 2.2, 0.0) if done_ else tip
		if x <= 0.0:
			if not done_: _mark(false, "I MISSED them.")
			n += 1
			x = 1.0
			tip = 0.0
			done_ = false
			out = ""
			if n >= many(): end(clampf(float(hits) / many(), 0.0, 1.0), 0.6)

	func _mark(ok: bool, w: String) -> void:
		done_ = true
		held = false
		good = ok
		out = w
		if ok: hits += 1
		Sound.play("good" if ok else "bad", -4.0)

	func _release() -> void:
		var d := tip - float(row[n][1])
		if absf(d) <= wide(): _mark(true, Fresh.of(["Afternoon.", "Good day.", "Evening."]))
		elif d > 0.0: _mark(false, "M'LADY. ...M'MAILMAN." if n % 2 else "M'LAAAADY.")
		else: _mark(false, "They didn't even SEE it.")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_use") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			get_viewport().set_input_as_handled()
			held = true

	var town: Scenery
	var dog: Scenery
	var bus: Scenery
	var hearse: Scenery

	func _town() -> void:
		town = Scenery.new(self, Vector2(876, 420), 286, {"sky": Looker.sky(Color("9ab8c8"))})
		town.street(0.0, 3.4)
		town.prop("lamppost", 640, 306)
		town.prop("bench", 470, 302)
		var b := Kit.Mesher.new()
		ParkProps.dog(b, "", ["b08a5a", "e0c8a0", 1.0, 1.0, false, false])
		var d := Kit.show(b.done())
		d.rotation_degrees.y = -76
		var turned := Node3D.new()
		turned.add_child(d)
		turned.scale = Vector3.ONE * 1.5
		dog = Scenery.alone(self, turned, Vector2(180, 130))
		for which in 2:
			b = Kit.Mesher.new()
			var c := Color("e0a83a") if which == 0 else Color("1c1c22")
			b.soft(Vector3(0.1, 0.95 if which == 0 else 0.72, 0), Vector3(2.7, 1.3 if which == 0 else 0.8, 1.0), 0.1, c)
			if which: b.soft(Vector3(-1.25, 0.52, 0), Vector3(0.7, 0.44, 0.96), 0.08, c)
			for i in 4: b.box(Vector3(-0.86 + i * 0.62, 1.18 if which == 0 else 0.86, 0.5), Vector3(0.5, 0.4 if which == 0 else 0.3, 0.03), Color("b8d0d8"))
			b.box(Vector3(0.1, 0.6 if which == 0 else 0.5, 0.505), Vector3(2.5, 0.06, 0.02), Color("3f6a68") if which == 0 else Color("c8c8d0"))
			for x: float in [-0.8, 0.95]: b.at(Vector3(x, 0.26, 0.4), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.26, 0.26, 0.16, Color("16161a"), 0, 0, 16).cyl(Vector3(0, 0.15, 0), 0.12, 0.12, 0.03, Color("a0a0a8"), 0, 0, 12).at()
			var one := Scenery.alone(self, Kit.show(b.done()), Vector2(260, 150))
			if which: hearse = one
			else: bus = one

	func _draw() -> void:
		frame("THE RIGHT AMOUNT OF HAT", "Hold %s to tip it. Let GO when it's enough." % Controls.key("use"))
		var a := area.position
		if town == null: _town()
		town.show(self, a + Vector2(2, 58))
		var m := a + Vector2(210, 442) # him, large
		ConGames.norb(self, m, 1.5, 1.0, false)
		var c := m + Vector2(-40, -168)
		draw_set_transform(c, -tip * 1.15, Vector2.ONE)
		if not Worn.on(self, Vector2(37, -8 - tip * 26), 118): draw_rect(Rect2(-22, -20 - tip * 26, 118, 12), Color("16161a")); draw_rect(Rect2(4, -78 - tip * 26, 72, 60), Color("2c2c34")); draw_rect(Rect2(4, -32 - tip * 26, 72, 12), Color("5a4a7a"))
		draw_set_transform(Vector2.ZERO)
		if n < row.size():
			var q: Array = row[n]
			var f := a + Vector2(lerpf(372, 762 if q[0] in ["A hearse", "A bus"] else 818, x), 450)
			var a_ := Rect2(a + Vector2(2, 58), Vector2(876, 420))
			match q[0]:
				"A dog": dog.stand(self, f + Vector2(0, -absf(sin(t * 9.0)) * 5.0), a_)
				"A hearse", "A bus": (hearse if q[0] == "A hearse" else bus).stand(self, f + Vector2(0, 6), a_)
				_: Dolls.draw(self, Dolls.stranger(Color(q[3]), Color("d8a888"), Color("4a3a30"), {"The mailman": "cap", "Another hat": "brownfedora"}.get(q[0], "")), f, 1.35, {"face": -1.0, "clip": a_})
			var g := Rect2(a + Vector2(44, 90), Vector2(34, 340)) # how much hat
			draw_rect(g, Color("16161a")); draw_rect(Rect2(g.position + Vector2(0, g.size.y * (1.0 - tip)), Vector2(34, g.size.y * tip)), UI.AMBER)
			var mid := g.position.y + g.size.y * (1.0 - float(q[1])); var h := wide() * g.size.y
			if n < 7 or Settings.easy or done_: draw_rect(Rect2(g.position.x - 7, mid - h, 48, h * 2), UI.GREEN, false, 4)
			else: shout(Vector2(g.position.x + 17, g.position.y - 8), "?", 26, UI.GREEN, Kit.bold)
			var sign_ := Rect2(a + Vector2(300, 74), Vector2(360, 66))
			draw_rect(sign_, Color("16161a")); draw_rect(sign_, UI.AMBER, false, 2)
			middle(sign_.position + Vector2(180, 29), q[0], 26, UI.TEXT, Kit.bold); middle(sign_.position + Vector2(180, 54), q[2], 20, UI.AMBER)
			if out != "": ConGames.bubble(self, m + Vector2(110, -250), out, UI.GREEN if good else ConGames.RED, 24)
		text(a + Vector2(700, 40), "%d right" % hits, 24, UI.AMBER, Kit.bold)


# ================================================================ small talk

class Talk extends Mini:
	## They're telling him something: hush. They've stopped: ask. They've asked: tell them, and then stop.
	const WAYS := ["LISTEN", "ASK", "TELL"]
	const KEYS := ["g_left", "g_up", "g_right"]
	const SAID := [["...", "Go on.", "Mm. MM."], ["And how did that feel?", "What was it like?", "And then WHAT?"], ["I'll be brief.", "Well. SINCE you ask.", "It's a short story."]]
	const OOPS := ["That reminds me of steel.", "...I was waiting for you to say something.", "I've got a CARD for this.", "Did you know the katana"]
	var who := "Joyce"
	var lines: Array = []
	var n := 0
	var warm := 0.5
	var clock := 0.0
	var state := 0 # their line, telling, what he said
	var run := 0.0
	var green := 0.0
	var out := ""
	var ok := false
	var hits := 0.0
	var pause := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func begin() -> void:
		who = o.get("who", "Joyce")
		lines = o.get("lines", []).duplicate()
		if lines.is_empty():
			lines = Mlady.FOLK[who].lines.duplicate()
			if Mlady.met().has(who): # he's sat here before
				for q: Array in SupperClub.MORE.get(who, []).slice(0, SupperClub.got(who)): lines += q[1]
				lines.shuffle()
				lines = lines.slice(0, 8)
		_next()

	func _next() -> void:
		state = 0
		clock = Shower.by(7.5, 4.8) * (1.0 - n * 0.02)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		match state:
			0:
				clock -= dt
				if clock <= 0.0: _mark(false, OOPS[1])
			1:
				run += dt * (0.5 + n * 0.02) * Shower.by(0.75, 1.0)
				if run >= 1.0: _mark(false, OOPS[3])
			2:
				pause -= dt
				if pause <= 0.0:
					n += 1
					if n >= lines.size():
						Sound.play("win" if hits > lines.size() * 0.6 else "good")
						end(clampf(hits / lines.size(), 0.0, 1.0), 0.6)
						state = 3
					else: _next()

	func _mark(well: bool, w: String, k := 1.0) -> void:
		ok = well
		out = w
		state = 2
		pause = 1.25
		if well: hits += k
		warm = clampf(warm + (0.12 * k if well else -0.12), 0.0, 1.0)
		Sound.play("good" if well else "bad", -5.0)

	func wide() -> float: return Shower.by(0.13, 0.085)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or (e is InputEventKey and e.echo): return
		if state == 1 and pressed(e):
			get_viewport().set_input_as_handled()
			if absf(run - green) <= wide(): _mark(true, "...and that's ALL there is to say.")
			elif run < green: _mark(true, "\"Yes.\" ...That's it. That was the story.", 0.4)
			else: _mark(false, OOPS[0])
			return
		if state != 0: return
		for i in 3:
			if not e.is_action_pressed(KEYS[i]): continue
			get_viewport().set_input_as_handled()
			var want := int(lines[n][0])
			if i != want: _mark(false, OOPS[2] if i == 2 else ("What? No, YOU go. I was listening to the wrong bit." if i == 0 else "And what's your... oh. You were still talking."))
			elif i == 2:
				state = 1
				run = 0.0
				green = randf_range(0.42, 0.72)
				Sound.play("tick")
			else: _mark(true, SAID[i].pick_random())
			return

	var table: Scenery

	func table_top() -> void:
		if table == null:
			table = Scenery.new(self, Vector2(620, 60), 26, {"clear": true, "dim": 0.9})
			table.m.box(table.floor_at(310, 24) + Vector3(0, -0.04, 0), Vector3(7.8, 0.08, 0.7), Color("f0e8d8"), 15).box(table.floor_at(310, 32) + Vector3(0, -0.24, 0.02), Vector3(7.8, 0.44, 0.05), Color("e0d4c0"), 15)
			for z: float in [200.0, 430.0]: table.m.cyl(table.floor_at(z, 24), 0.13, 0.25, 0.13, Color("f0ece0"), 0, 0, 14).cyl(table.floor_at(z, 24) + Vector3(0, 0.12, 0), 0.21, 0.21, 0.015, Color("c8783a"), 0, 0, 14)
			table.m.cyl(table.floor_at(315, 24), 0.05, 0.04, 0.34, Color("f4f0e6")).ball(table.floor_at(315, 24) + Vector3(0, 0.4, 0), Vector3(0.035, 0.06, 0.035), Color("ffd070"), 0, 1.6)
		table.show(self, area.position + Vector2(130, 266))

	func _draw() -> void:
		frame(o.get("title", "SMALL TALK"), "LISTEN while they talk, ask when they stop, tell when they ask. %s to stop." % Controls.key("use"))
		var a := area.position
		Mlady.dining(self, Rect2(a + Vector2(2, 58), Vector2(876, 260)), 236)
		draw_circle(a + Vector2(440, 92), 24, Color("ffe0a0")); draw_circle(a + Vector2(440, 92), 34, Color(1, 0.8, 0.5, 0.2))
		var l: Dictionary = G.looks.get(who, Cast.LOOKS.get(who, Mlady.LOOKS.get(who, {})))
		var lean := sin(t * 2.0) * 2.0
		ConGames.norb(self, a + Vector2(230, 352 + (3.0 if state == 1 else 0.0)), 1.15)
		if o.get("all", false):
			var i := 0
			for w: String in Mlady.CLUB: # whoever's talking sits up
				l = G.looks.get(w, Mlady.LOOKS.get(w, {}))
				var on: bool = state != 2 and n < lines.size() and lines[n][2] == w
				Dolls.draw(self, l, a + Vector2(386 + i * 98, 356 - (12.0 if on else 0.0) + sin(t * 2.0 + i) * 2.0), 1.05, {"face": -1.0, "talk": on})
				if on: middle(a + Vector2(386 + i * 98, 168), w, 18, UI.AMBER, Kit.bold)
				i += 1
		else: Dolls.draw(self, l, a + Vector2(650, 352 + lean), 1.15, {"face": -1.0})
		draw_rect(Rect2(a + Vector2(2, 300), Vector2(876, 178)), Color("3a2624")); table_top()
		if n < lines.size():
			if state != 2: ConGames.bubble(self, a + Vector2(560, 116), lines[n][1], UI.TEXT, 25)
			else: ConGames.bubble(self, a + Vector2(300, 126), out, UI.GREEN if ok else ConGames.RED, 23)
		if state == 1:
			var g := Rect2(a + Vector2(190, 346), Vector2(500, 36))
			draw_rect(g, Color("16161a")); draw_rect(Rect2(g.position + Vector2((green - wide()) * 500, 0), Vector2(wide() * 1000, 36)), Color("2a7a4a")); draw_rect(Rect2(g.position + Vector2((green + wide()) * 500, 0), Vector2(500 - (green + wide()) * 500, 36)), Color("6a2226"))
			draw_rect(Rect2(g.position + Vector2(run * 500 - 4, -8), Vector2(8, 52)), UI.AMBER)
			text(g.position + Vector2(0, 62), "...so THEN I said", 20, UI.DIM, Kit.hand); text(g.position + Vector2(404, 62), "A LECTURE", 20, ConGames.RED, Kit.bold); middle(g.position + Vector2(green * 500, 26), "STOP", 20, UI.TEXT, Kit.bold)
		else:
			for i in 3:
				var r := Rect2(a + Vector2(118 + i * 222, 340), Vector2(200, 62))
				draw_rect(r, Color(1, 1, 1, 0.07)); draw_rect(r, UI.AMBER if state == 0 else UI.LINE, false, 2)
				middle(r.get_center() + Vector2(0, 9), ["< LISTEN", "^ ASK", "TELL >"][i], 26, UI.TEXT if state == 0 else UI.DIM, Kit.bold)
			if state == 0: bar(a + Vector2(118, 416), 644, clock / Shower.by(7.5, 4.8), UI.AMBER)
		text(a + Vector2(560, 40), "Going well", 20, UI.DIM); bar(a + Vector2(660, 26), 190, warm, UI.GREEN if warm > 0.4 else ConGames.RED)


# ================================================================ supper

class Dinner extends Mini:
	## Three things to keep an eye on. One of them's got eyes. Too much looking is STARING.
	const NAMES_ := ["THEM", "THE SOUP", "THE HAT"]
	const BAD := [["They're looking for the waiter.", "I'm staring. Blink. BLINK."], ["It's on my sleeve.", ""], ["It's sliding.", ""]]
	var who := "Joyce"
	var m := [0.6, 0.6, 0.6]
	var on := 0
	var mood := 0.65
	var smile := 0.0
	var smile_in := 4.0
	var said := ""
	var said_t := 0.0
	var bad_t := 0.0
	var catch := 0
	var sum := 0.0

	func matters() -> int: return 1

	func long_() -> float: return 38.0

	func auto() -> void: end(1.0)

	func begin() -> void: who = o.get("who", "Joyce")

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		if o.get("all", false): who = Mlady.CLUB.keys()[int(t / 9.6) % Mlady.CLUB.size()] # they take turns
		var f: Dictionary = Mlady.FOLK[who]
		said_t -= dt
		var k := Shower.by(0.85, 1.3) * (1.0 + t * 0.009) * float(o.get("hard", 1.0))
		var falls := [f.eyes, f.food, f.hat]
		var trouble := false
		for i in 3:
			m[i] = clampf(m[i] + (0.5 if i == on else -float(falls[i]) * k) * dt, 0.0, 1.0)
			if i == 1 and on == 1 and m[1] >= 1.0: m[1] = 1.0
			if m[i] < 0.2:
				trouble = true
				if said_t <= 0.0: _say(BAD[i][0])
		if m[0] > 0.93 and on == 0:
			trouble = true
			if said_t <= 0.0: _say(BAD[0][1])
		mood = clampf(mood + (-0.085 if trouble else 0.02) * dt, 0.0, 1.0)
		bad_t = 0.3 if trouble else bad_t - dt
		sum += dt * mood
		if smile > 0.0:
			smile -= dt
			if smile <= 0.0:
				mood = maxf(mood - 0.09, 0.0)
				_say("Was that a smile? Was that for ME?")
		else:
			smile_in -= dt
			if smile_in <= 0.0:
				smile_in = randf_range(4.0, 6.5)
				smile = Shower.by(2.8, 1.9)
				Sound.play("chime", -6.0)
		if t > long_():
			Sound.play("win" if mood > 0.55 else "good")
			end(clampf(mood * 0.8 + catch * 0.045, 0.1, 1.0), 0.7)

	func _say(w: String) -> void:
		said = w
		said_t = 1.6

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or (e is InputEventKey and e.echo): return
		for q: Array in [["g_left", -1], ["g_right", 1]]:
			if e.is_action_pressed(q[0]):
				on = posmod(on + q[1], 3)
				Sound.play("tick", -12.0)
				get_viewport().set_input_as_handled()
				return
		if pressed(e):
			get_viewport().set_input_as_handled()
			if smile > 0.0 and on == 0:
				smile = 0.0
				catch += 1
				mood = minf(mood + 0.12, 1.0)
				_say(Fresh.of(["I did it back.", "Teeth. I used teeth.", "A small one. NATURAL."]))
				Sound.play("good", -4.0)
			elif smile > 0.0: _say("I smiled at the soup.")

	var cloth: Scenery

	func _draw() -> void:
		frame("SUPPER", "Left and right: look around. Keep all three in the green. If they smile, look UP and %s." % Controls.key("use"))
		var a := area.position
		Mlady.dining(self, Rect2(a + Vector2(2, 58), Vector2(876, 260)), 250)
		var l: Dictionary = G.looks.get(who, Mlady.LOOKS.get(who, {}))
		var c := a + Vector2(440, 176) # across the table
		var shut := fmod(t, 3.7) < 0.12 or (who == "Philippa" and fmod(t, 6.0) < 1.4 and smile <= 0.0)
		Dolls.bust(self, l if not l.is_empty() else Cast.look(who), c, 50.0, {"lids": 0.0 if shut else 1.0, "nod": 0.0 if mood > 0.4 or smile > 0.0 else 0.15, "clip": Rect2(a + Vector2(2, 58), Vector2(876, 211))})
		if smile > 0.0: draw_arc(c + Vector2(0, 18), 21, 0.15, PI - 0.15, 16, Color("7a2a2a"), 7); draw_arc(c, 84, -PI / 2, -PI / 2 + TAU * smile / Shower.by(2.8, 1.9), 40, Color("ffc8e0"), 5)
		if cloth == null:
			cloth = Scenery.new(self, Vector2(876, 212), 0, {"tilt": 62.0, "dim": 0.9})
			cloth.ground(Color("e4d8c0"), 15)
			for x in 12: for y in 4: if (x + y) % 2: cloth.m.box(cloth.floor_at(40 + x * 73, 30 + y * 60), Vector3(0.97, 0.012, 0.9), Color("dc9c8c"), 15)
			cloth.m.box(cloth.floor_at(438, 4), Vector3(11.9, 0.05, 0.1), Color("a8443a"), 15)
			cloth.m.cyl(cloth.floor_at(438, 60), 0.62, 0.8, 0.05, Color("f0ece0"), 0, 0, 26)
			cloth.m.cyl(cloth.floor_at(240, 70), 0.14, 0.17, 0.36, Color("c8dce8"), 0, 0, 12).box(cloth.floor_at(320, 64), Vector3(0.36, 0.03, 0.9), Color("f4f0e6"), 15)
		cloth.show(self, a + Vector2(2, 266))
		var b := a + Vector2(440, 326) # the soup
		draw_circle(b, 44, Color("f0ece0")); draw_circle(b, 35, Color("c8783a").lerp(Color("8a4a2a"), 1.0 - m[1])); draw_line(b + Vector2(30, -4), b + Vector2(92, -34 + (sin(t * 8) * 12 if on == 1 else 0.0)), Color("a8b0b4"), 7)
		var h := a + Vector2(690, 316) # the hat's on the seat, and wants to be on his head
		draw_set_transform(h, (0.5 - m[2]) * 0.9 + (sin(t * 20) * 0.05 if m[2] < 0.3 else 0.0), Vector2.ONE)
		if not Worn.on(self, Vector2(0, 21), 108): draw_rect(Rect2(-54, 10, 108, 11), Color("16161a")); draw_rect(Rect2(-33, -36, 66, 48), Color("2c2c34")); draw_rect(Rect2(-33, 0, 66, 10), Color("5a4a7a"))
		draw_set_transform(Vector2.ZERO)
		for i in 3:
			var r := Rect2(a + Vector2(70 + i * 254, 396), Vector2(232, 66))
			draw_rect(r, Color("16161a")); draw_rect(r, UI.AMBER if on == i else UI.LINE, false, 5 if on == i else 2)
			text(r.position + Vector2(14, 28), NAMES_[i], 22, UI.TEXT, Kit.bold)
			draw_rect(Rect2(r.position + Vector2(14, 40), Vector2(204, 14)), Color("2a2e30"))
			var red: bool = m[i] < 0.2 or (i == 0 and m[0] > 0.93)
			draw_rect(Rect2(r.position + Vector2(14, 40), Vector2(204 * m[i], 14)), ConGames.RED if red else UI.GREEN)
			draw_rect(Rect2(r.position + Vector2(14 + 204 * 0.2 - 1, 37), Vector2(2, 20)), UI.TEXT)
			if i == 0: draw_rect(Rect2(r.position + Vector2(14 + 204 * 0.93, 37), Vector2(2, 20)), ConGames.RED)
		var e: Vector2 = [c + Vector2(0, -78), b + Vector2(0, -62), h + Vector2(0, -62)][on] # where he's looking
		for z: float in [-9.0, 9.0]: draw_circle(e + Vector2(z, 0), 8, Color.WHITE); draw_circle(e + Vector2(z, 2), 4, Color("16161a"))
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(200, 160), said, UI.GREEN if said.contains("BACK") or said.contains("TEETH") or said.contains("NATURAL") else ConGames.RED, 21)
		text(a + Vector2(300, 40), "Pie in %d" % maxi(ceili(long_() - t), 0), 22, UI.AMBER, Kit.bold)
		text(a + Vector2(556, 40), "Going well", 20, UI.DIM); bar(a + Vector2(660, 26), 190, mood, UI.GREEN if mood > 0.4 else ConGames.RED)


# ================================================================ the robot

static func robot(g: Game) -> void:
	for w: String in ["card", "tip", "talk", "dinner"]:
		for who: String in (CLUB.keys() if w in ["talk", "dinner"] else ["Joyce"]):
			var m := play(w, {"who": who})
			g.ui.over.add_child(m)
			m.area = Rect2(200, 130, 880, 540)
			for i in 6000:
				if m.ended: break
				m.t += 0.04
				m.step(0.04)
			if not m.ended: push_error("ROBOT FAILED: %s never ends" % w)
			m.queue_free()
	box()["done"] = true
	await g.go("pudding", "diner")
	if not g.place.folk.has("Joyce"): push_error("ROBOT FAILED: no Joyce")
	for n: String in CLUB: met()[n] = 1
	if not medal("ml_club"): push_error("ROBOT FAILED: no napkin")
	await Mlady.new(g.story).supper()
	if int(box().get("n", 0)) != 1: push_error("ROBOT FAILED: no supper")
	for w: String in SupperClub.MORE:
		for i in 2:
			for q: Array in SupperClub.MORE[w][i][1]: if q[0] not in [0, 1, 2]: push_error("ROBOT FAILED: %s says something odd" % w)
			await Mlady.new(g.story).talk(SupperClub.next(w)[0])
			SupperClub.far()[w] = i + 1
	await Mlady.new(g.story).supper()
	await SupperClub.table(Mlady.new(g.story))
	if not medal("ml_table"): push_error("ROBOT FAILED: no table")


## Where it's always supper: `down` is where the wall ends.
static func dining(m: Mini, r: Rect2, down: float) -> void:
	if not m.has_meta("supper"):
		var s := Scenery.new(m, r.size, down, {"dim": 0.6})
		s.wall(Color("a4625c"), 8, Color("5a3a30")).ground(Color("7a5040"), 1)
		s.m.box(s.wall_at(r.size.x / 2.0, down * 0.72, 0.03), Vector3(r.size.x / 75.0 + 0.4, 0.09, 0.07), Color("7a4c3a"), 1)
		for i in 4: # and a lamp by each of the pictures
			var x := 110.0 + i * 219.0
			s.panel(Rect2(x - 44, down * 0.2, 88, 66), Color("c89a48"), 0, 0.07).panel(Rect2(x - 37, down * 0.2 + 7, 74, 52), [Color("5a7a6a"), Color("7a8aa0"), Color("8a6a4a"), Color("6a5a7a")][i], 16, 0.09)
			if i < 3:
				var at := s.wall_at(x + 109, down * 0.4, 0.14)
				s.m.cyl(at, 0.15, 0.1, 0.2, Color("ffe0a0"), 0, 1.0, 10).bar(at + Vector3(0, 0, 0), at + Vector3(0, -0.2, -0.12), 0.025, Color("c89a48"))
		m.set_meta("supper", s)
	(m.get_meta("supper") as Scenery).show(m, r.position)
