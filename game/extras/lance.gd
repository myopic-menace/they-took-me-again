class_name Lance
extends RefCounted
## SPOILERS. Mom's stories: "Dr. Lance, Space Surgeon", on the television upstairs. One part for every page of the pad (today.gd),
## twelve in a season, and then it's repeats. Norb watches it with Mom, or not at all. At the end of each he says how it'll come
## out, for two dollars, and there's always something in it that gives it away. She's never once been wrong, and she doesn't tell him.
##
## Extras.box("lance"): "n" how many he's seen, "day" the page he last saw one on, "guess" what he said, "right" how many this season, "best"

const KEEPS := ["lance"]
const NAMES := {"Dr. Lance": "8ad8e8", "Nurse Vivian": "f0a8c0", "Captain Drake": "e8b070", "The Baroness": "c8a0f0", "The Announcer": "d8d8d0", "The Voice": "a0a8d8", "The Judge, on TV": "d8c898"}
const LOOKS := {
	"Dr. Lance": {"skin": "e0b090", "hair": "1c1a1c", "hair_style": "messy", "top": "e8f0f0", "coat": "f4f6f6", "legs": "8ab0b8", "tall": 1.06},
	"Nurse Vivian": {"skin": "8a5a40", "hair": "2a1e1e", "hair_style": "bun", "dress": "f0e4ea", "tall": 0.96},
	"Captain Drake": {"skin": "c88a68", "hair": "8a8a8c", "beard": "full", "top": "3a4a7a", "coat": "2a3a6a", "legs": "2a2a3a", "hair_style": "messy", "tall": 1.04},
	"The Baroness": {"skin": "f0d0c0", "hair": "e8e4f0", "hair_style": "beehive", "dress": "6a2a6a", "glasses": "e0c050", "tall": 1.0},
	"The Announcer": {"skin": "d8a080", "hair": "4a3a30", "hair_style": "short", "top": "2a2a34", "tie": "c83a3a", "legs": "2a2a34", "tall": 1.0},
	"The Voice": {"skin": "b8a0a8", "hair": "2a2a30", "hair_style": "short", "top": "1e1e28", "coat": "1e1e28", "legs": "1e1e28", "tall": 1.05},
	"The Judge, on TV": {"skin": "e0b090", "hair": "a4a09a", "hair_style": "messy", "beard": "full", "glasses": "c8a040", "dress": "26262e", "tall": 1.06}}
const MEDALS := {"dl_season": ["A Whole Season", "Twelve parts. I wasn't crying. It was the picture. It's an old television.", "Watch a whole season of Dr. Lance with Mom."],
	"dl_eye": ["Space Detective", "Eight right in one season. She says it runs in the family. She didn't say which side.", "Guess how it comes out eight times in one season of Dr. Lance."]}
const FACTS := ["They're called soap operas because soap paid for them. There's no soap in them, and there's no opera. That's two lies in two words.",
	"The longest story on the AIR went on for seventy two years. You'd miss a week, and there'd been a wedding.", ["@Mom", "In real life, only one person in a very large number gets amnesia, Mother. On channel six it's Tuesdays."],
	"The first TV remote had a wire on it. People kept falling over what was on."]
const STAKE := 2
const PASS := 8

## The part's name, what happens, what Mom asks, what he can say, which one's right, and how the next part begins.
const PARTS := [
	["THE LEG", [["Dr. Lance", "Nurse. Whose leg is this?"], ["Nurse Vivian", "Nobody knows, Doctor. It came by itself. It took the stairs."], ["The Baroness", "What a shock. I must sit down."], ["Captain Drake", "I'd sit too. But then I'd have to get up. I'll just... LEAN."], ["Mom", "He's a lovely leaner."]],
		"Whose leg is it, hon?", ["The Baroness's", "The Captain's", "It's a SPARE"], 1,
		[["Captain Drake", "All RIGHT! It's mine! I've been hopping since Tuesday!"], ["Dr. Lance", "I'll put it back. Which side do you want it?"]]],
	["THE OTHER SURGEON", [["Nurse Vivian", "There's an impostor, Doctor. They've got your mask on. They've got your coat."], ["Dr. Lance", "Have they got my watch?"], ["Nurse Vivian", "They're operating! And they asked for a \"scalpel, darling\"!"], ["Captain Drake", "That's a bad business, ma'am."], ["The Baroness", "I couldn't say, darling. I've been home all evening."]],
		"Who's under the mask?", ["The Captain", "ANOTHER leg", "The Baroness"], 2,
		[["The Baroness", "Very well, darling. It was me. I only wanted to be needed."], ["Nurse Vivian", "You took out his appendix."], ["The Baroness", "He said he wasn't using it."]]],
	["THE TWO LANCES", [["Dr. Lance", "I'm Lance. I remember it all. My birthday. My first patient. The combination to the safe."], ["Dr. Lance", "No, I'M Lance. ...I think. Is this a hospital?"], ["Nurse Vivian", "There's TWO of them! One's his twin, Vance! But which?"], ["Mom", "They do that with a mirror, sweetie."]],
		"Which one's the real one?", ["The one who remembers it all", "The one who DOESN'T", "The MIRROR"], 1,
		[["The Voice", "Curse you, brother! How did they know?"], ["Dr. Lance", "Know what?"], ["Nurse Vivian", "That's him."]]],
	["THE WILL", [["Nurse Vivian", "\"I leave it all to the one who's always been here, and has never once asked me for anything.\""], ["Captain Drake", "That's me! I only asked for the boat!"], ["The Baroness", "I asked for nothing, darling. I asked for it several times."], ["Dr. Lance", "What a nice fern. Has it always been here?"], ["Nurse Vivian", "Always, Doctor."]],
		"So who gets the money?", ["The FERN", "The Captain", "The Baroness"], 0,
		[["Nurse Vivian", "It says here... it all goes to the fern."], ["Captain Drake", "It's PLASTIC!"], ["Nurse Vivian", "It still never asked."]]],
	["THE THIRTEENTH FLOOR", [["Dr. Lance", "The elevator's stopped at thirteen. We've only GOT twelve."], ["Nurse Vivian", "It's so quiet. There's a carpet. There's a little bowl of soaps."], ["The Voice", "Will you be wanting a wake up call?"], ["Dr. Lance", "Why? What happens?"]],
		"What's up on the thirteenth floor?", ["The MOON", "A dungeon", "A hotel"], 2,
		[["Dr. Lance", "It's a HOTEL! I'd like to check out."], ["Nurse Vivian", "You checked in, Doctor. In March."], ["Dr. Lance", "Was it nice?"]]],
	["THE SOUP", [["Captain Drake", "Something's wrong with this soup! My mustache has gone STIFF!"], ["Nurse Vivian", "I made it, just like my mother's. I only left it for a moment, with the Doctor."], ["The Baroness", "I never touch soup, darling. It's wet."], ["Dr. Lance", "I helped! It wanted salt. I used the jar with the little skull on it."]],
		"Who poisoned the Captain?", ["Nurse Vivian", "Dr. LANCE", "The Baroness"], 1,
		[["Dr. Lance", "It WASN'T salt?"], ["Nurse Vivian", "It had a skull on it, Doctor."], ["Dr. Lance", "I thought that was the brand."]]],
	["THE WEDDING", [["The Baroness", "What a beautiful bride you make, Vivian. But where IS he?"], ["Nurse Vivian", "He'll come. He forgets, that's all. He does always come."], ["Dr. Lance", "What a lot of flowers! Who's getting married?"], ["Captain Drake", "You've got one in your buttonhole, old man."]],
		"Who's she marrying, do you think?", ["The Captain", "Vance, the TWIN", "Dr. LANCE. He's forgotten"], 2,
		[["Dr. Lance", "Stop the wedding! I object!"], ["Nurse Vivian", "You can't object, Doctor. You're the groom."], ["Dr. Lance", "...Then I withdraw it."]]],
	["THE LONG SLEEP", [["Nurse Vivian", "The Captain won't wake up. We've tried the alarm. We've tried a brass band."], ["The Baroness", "I've kissed him twice, darling. Nothing."], ["Dr. Lance", "His nose moved."], ["Nurse Vivian", "It does that at four o'clock, Doctor. When the tea cart goes by."]],
		"What's going to wake him up?", ["The TEA CART", "True LOVE", "A BIGGER band"], 0,
		[["Captain Drake", "...Is that a Danish?"], ["Nurse Vivian", "He's BACK!"], ["The Baroness", "I'm trying not to take it personally."]]],
	["THE TRIAL", [["The Judge, on TV", "Order! Dr. Lance, you're charged with leaving a trumpet in a man."], ["Dr. Lance", "Did it help?"], ["Captain Drake", "He's a good doctor, your honor! He's done this leg THREE times!"], ["The Judge, on TV", "SILENCE! You always were Mother's favori... I mean, ORDER!"]],
		"How's it going to come out?", ["GUILTY", "Not guilty", "That's not a judge. That's the twin"], 2,
		[["The Voice", "Curse you, brother! You'd have got LIFE!"], ["Dr. Lance", "I've got one, thank you. It's very full."]]],
	["THE ASTEROID", [["Captain Drake", "It's eleven miles across, and it's heading straight for us!"], ["The Baroness", "I shall pack, darling."], ["Nurse Vivian", "Doctor, listen to it. It goes... thump. Thump. Thump."], ["Dr. Lance", "Poor thing. It's nervous."]],
		"What do you think it is, hon?", ["A BOMB", "It's a PATIENT", "The fern's come back"], 1,
		[["Nurse Vivian", "It's a boy!"], ["Captain Drake", "It's eleven miles ACROSS!"], ["Nurse Vivian", "It's a big boy."]]],
	["THE PHOTOGRAPH", [["Dr. Lance", "Nurse. There's a photograph in my coat. There's me. There's a cake. There's a woman, and she's laughing."], ["Nurse Vivian", "..."], ["Dr. Lance", "She looks so happy. I wonder who the lucky fellow is."], ["Nurse Vivian", "You always say that, Doctor. You say it every time you find it."]],
		"Who's the lady in the picture, Norbert?", ["The Baroness", "It's NURSE VIVIAN", "His MOTHER"], 1,
		[["Nurse Vivian", "It's me, Lance. We've been married for fourteen years. I took a job here, so that you'd keep on meeting me."], ["Dr. Lance", "...How do you do."], ["Nurse Vivian", "Every day. I don't mind it."]]],
	["THE LAST ONE", [["Mom", "It's the last one, hon. Get comfortable."], ["Dr. Lance", "Excuse me, Nurse. Have we met?"], ["Nurse Vivian", "Not today."], ["Dr. Lance", "I'd like to. If that's all right."], ["Nurse Vivian", "It's all right."], ["Mom", "..."], ["Norb", "There's something in my eye."], ["Mom", "It's in both of them, sweetie."]],
		"Do you think he'll know her tomorrow?", ["\"NO.\"", "\"YES.\"", "\"It doesn't matter.\""], -1,
		[["The Announcer", "Tonight, on Dr. Lance, Space Surgeon! From the very beginning!"], ["Norb", "They're showing it all again."], ["Mom", "I know, hon. I've seen this one. So has he."]]]]
const LAST_WORDS := ["No, I don't suppose he will. She'll be there, though.", "Well, that's nice, hon. I always say yes, too.", "...No. It doesn't, does it."]
const RIGHT := ["You got it, hon! That's two dollars.", "Well, look at you. That's two dollars.", "I thought so too. I didn't like to say. Two dollars, sweetie."]
const WRONG := ["Oh, that was a good guess, hon. It wasn't that.", "No, sweetie. It was the way they were standing.", "You were thinking too hard, hon. It's only half an hour."]
const ENOUGH := ["It's the news now. It's a man, pointing at a cloud.", "It's a show about gravel. It's on its FOURTH season.", "It's the weather. She's already told me the weather.", "It's an ad for a chair. It's making me feel things about a chair.", "There's another one tomorrow. I'm not going to be able to THINK till then."]
const ALONE := ["It's on, and she's out. I'm not watching it without her. We've got an arrangement.", "I could watch it now, and act surprised later. ...No. She'd know."]


static func box() -> Dictionary: return Extras.box("lance")
static func num(k: String) -> int: return int(box().get(k, 0))
static func ready() -> bool: return Today.ready() and G.did("radio_dead")
static func on() -> bool: return ready() and num("day") != Today.num("day") and Today.num("day") > 0
static func medal(id: String) -> bool: return num("n") >= PARTS.size() if id == "dl_season" else num("best") >= PASS
static func left() -> Array: return [["Parts of Dr. Lance, seen", mini(num("n"), PARTS.size()), PARTS.size(), "There's a new part every time he turns the page on his pad. Mom's got to be in.", "Mom's stories are on. It's the television, upstairs."]] if ready() else []
static func verb(id: String) -> String: return ("Watch Mom's stories" if on() else "See what's on") if id == "tv" and G.place == "pudding" and ready() and Game.me.story.cases_open() else ""


static func use(s: Story, id: String) -> bool:
	if id != "tv" or G.place != "pudding" or not ready() or not s.cases_open(): return false
	var g := s.g
	if not on(): g.bark(ENOUGH[_turn("enough", ENOUGH.size())])
	elif not Supper.here(g) or not g.place.folk.has("Mom"): g.bark(ALONE[_turn("alone", ALONE.size())])
	else: await watch(s)
	return true


static func _turn(k: String, n: int) -> int:
	box()["t_" + k] = num("t_" + k) + 1
	return (num("t_" + k) - 1) % n


static func watch(s: Story) -> void:
	var g := s.g
	var p := g.place
	var n := num("n")
	var part: Array = PARTS[n % PARTS.size()]
	g.lock()
	await g.ui.fade(1.0, 0.35)
	var up := Supper._seat(g.norb, Vector3(11.3, 0, 28.8), 25.0)
	var mom: Person = p.folk["Mom"]
	FirstGames.stay(mom, Vector3(8.75, 0, 31.4), 80.0, "sit", mom.get_meta("home", [mom.position, mom.rotation.y, mom.pose])) # and she stays for the next thing
	Sound.play("static", -12.0)
	await g.ui.fade(0.0, 0.4)
	if n == 0: await g.say("Mom", "Sit down, hon. It's starting. He's lost his memory, and he's a surgeon, and it's in space. That's all you need to know.")
	else: await _last_time(g, PARTS[(n - 1) % PARTS.size()])
	if n % PARTS.size() == 0: box()["right"] = 0 # a new season
	g.ui.banner("DR. LANCE, SPACE SURGEON\\nPart %d: %s".c_unescape() % [n % PARTS.size() + 1, (part[0] as String).capitalize()], Color("8ad8e8"))
	for l: Array in part[1]: await g.say(l[0], l[1])
	g.ui.banner("", Color.WHITE)
	await g.say("Mom", part[2])
	var i := clampi(await g.ask(part[3]), 0, 2)
	if part[4] < 0: await g.say("Mom", LAST_WORDS[i])
	else: await g.say("Mom", ["We'll see, hon.", "Ooh. You think so?", "Is that right.", "Two dollars says you're not sure.", "Write it on the envelope, hon.", "That's what I said in 1988."][n % 6])
	g.hush()
	await g.ui.fade(1.0, 0.35)
	up.call()
	g.norb.position = p.nearest_free(Vector3(12.0, 0, 31.6))
	box().merge({"n": n + 1, "day": Today.num("day"), "guess": i}, true)
	G.nerve = minf(1.0, G.nerve + 0.4)
	Astir.nudge("Mom", 1)
	await g.ui.fade(0.0, 0.4)
	g.loose()
	Medals.give(g)
	Today.look(g)
	G.save()


## How the last one came out, and who owes who.
static func _last_time(g: Game, was: Array) -> void:
	for l: Array in was[5]: await g.say(l[0], l[1])
	if was[4] < 0: return
	if num("guess") == int(was[4]):
		box()["right"] = num("right") + 1
		box()["best"] = maxi(num("best"), num("right"))
		await g.say("Mom", RIGHT[_turn("right_", RIGHT.size())])
		Purse.earn(g, STAKE, "From Mom, out of the jar. %d right this season." % num("right"))
	else: await g.say("Mom", WRONG[_turn("wrong_", WRONG.size())])


# ================================================================ the test

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED Dr. Lance: " + w)
	var s := g.story
	G.flags["radio_dead"] = true
	await g.go("pudding", "living", 45.0, true)
	g.ui.fade(0.0, 0.0)
	for q: Array in PARTS:
		if q.size() != 6 or q[3].size() != 3 or q[1].size() < 3 or q[5].is_empty(): bad.call("there's something missing from " + str(q[0]))
	g.place.drop("Mom")
	Today.box()["day"] = 100
	await s.use("tv")
	if num("n") != 0: bad.call("he watched it without her")
	g.place.person("Mom", 18.6, 29.5, 200, "stand")
	for n in PARTS.size() + 1:
		Today.box()["day"] = 101 + n
		if not on() or Extras.verb("tv") != "Watch Mom's stories": bad.call("part %d isn't on" % n)
		await s.use("tv")
		if num("n") != n + 1: bad.call("part %d didn't count" % n)
		if num("guess") not in [0, 1, 2]: bad.call("he never said")
		box()["guess"] = maxi(0, PARTS[n % PARTS.size()][4]) # he's got a good eye
		if on(): bad.call("it's on twice in a day")
		await s.use("tv")
	if num("best") != PARTS.size() - 1: bad.call("he got %d right" % num("best"))
	if not medal("dl_season") or not medal("dl_eye"): bad.call("no medals")
