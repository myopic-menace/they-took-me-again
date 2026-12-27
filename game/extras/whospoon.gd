class_name WhoSpoon
extends Verity
## SPOILERS. Who's Got A Spoon?: there's a noise behind Zib on the radio, and Norb's sure he's found somebody better. Zib's heard it too,
## and he's sure it's Norb who has. So each of them makes the other a present, out of the one part of his own radio that the other one's
## present needs. And the spoon's a third one, somewhere else, in an attic, who's been listening to them both all along.
## Case whospoon, steps wg_*, after the day off. Some of it's played as Zib. The small games are in spoon_games.gd.
## How it goes: docs/spoilers/whospoon-SPOILERS.md

const SPOON := "The Spoon"
const DOWN := "Come Down"
const ASIDES := ["wg"]
const HATS := [["wg_bowl", "The Bowl", "It's a cereal bowl. It's upside down. There's still a spoon IN it.", "won"]]
const NAMES := {"The Spoon": "ffd86a", "Come Down": "ffd86a"}
const MEDALS := {"wg_done": ["Three On The Line", "There were always three of us. One of us was eating.", "See Who's Got A Spoon? through to the end."]}
const NEWS := {"whospoon": {"when": ["after", 999], "case": "whospoon", "say": ["Something on the radio, behind Zib", "It went clink. It's in The Files ({board})."]}}
const FACTS := [
	"The first radio was just a man shouting. They took the man out later.",
	"An attic is a basement that gave up. Or down. I'll have to think about it.",
	"Spoons were invented after soup. For a while there, it was just a very wet argument.",
	["night", "Radio goes further at night. It's got less to bump into."],
	["@Mom", "If you put two phones together, they'll talk to each other. It's mostly about you."],
]

const CASES := [
	{"id": "whospoon", "from": 7, "needs": ["dayoff"], "sticker": "broadcast", "gift": "wg_bowl", "tell": 0, "title": "Who's Got A Spoon?", "lead": "There's somebody with Zib. I heard them last night, behind him, on the radio. They were eating cereal. He's never mentioned any cereal.",
		"post": ["HUM STOPS, THEN STARTS", "Street \"didn't know it had one\"", "A low hum that nobody on Maple Street had ever noticed stopped on Friday morning. Eleven people called this paper to say it was too quiet. It came back on Sunday, and they called again to say thank you."],
		"stops": [
			{"at": "radio", "place": "basement", "hint": "He's on at ten every night. 1280, on the radio rig. It's in the basement.", "got": "CLINK. That's a spoon. Zib doesn't have a spoon.", "talk": [["Norb", "Every night at ten. Me, and Zib, and 1280 on the dial. We've never missed one."], ["Norb", "He used to talk in whole sentences. Now I get about nine words, and he's gone."], ["Norb", "And last night there was a noise. Behind him. It went clink."], ["Norb", "I know that noise. That's a spoon. In a bowl."], ["Norb", "Where he's from, they don't have spoons. I've asked. They've got a small shovel."], ["Norb", "...He's got somebody over there."], ["Norb", "And I can't ask Dad. He went out for a battery on Tuesday. He rang. He's third.", "dad"]], "story": "wg_call"}],
		"at": "cork", "place": "basement", "hint": "Three of us. Six walls. It goes up on The Board, in the basement.", "talk": [["Norb", "He heard a spoon. I heard a spoon. It was the SAME spoon."], ["Norb", "One question. That's all it would have taken. \"Zib, have you got a spoon?\""], ["Norb", "So why didn't I just ask him?"]],
		"q": ["I'm a PROFESSIONAL", "I was scared he'd say YES", "It would've been RUDE"], "right": 1,
		"wrong": ["I spent four hours in somebody's bed being a lump. It wasn't that.", "", "I told HIM there was nothing behind my back. With a bow on it. It wasn't manners."],
		"after": [["Norb", "If you don't ask, nobody can say it."], ["Norb", "He had it up on HIS board, too. Same string. He'd drawn a tall one with a bowl."], ["Norb", "I'm putting up three pins. Me. Zib. And there's no picture for the third one."], ["Norb", "I'll put a spoon."]],
		"truth": "He took his radio apart for me, and I took mine apart for him. And all that time there was somebody in an attic, trying to eat quietly.", "end": "Its mother called ours. They were on for two hours. Nobody will tell us what it was ABOUT."},
]
## What he does on Friday morning, and what Zib does on Friday night.
const MAKE := [
	["wg_pack", "Take out the power pack", "It's in the radio rig. It's the heavy part. It's the part that makes it go.", "radio"],
	["wg_box", "Find a box for it", "The comics have got a good one. By the stairs. They'll understand.", "comics"],
	["wg_wrap", "Wrap it up", "On the workbench, in the laundry. There's paper left from Christmas.", "workbench"]]
const ZIBS := [
	["wg_zboard", "Put it on the board", "He had a box. It had a BOW on it. That's evidence.", "zboard"],
	["wg_zmic", "Take out the microphone", "It's in the rig. It's the good part. It's the part that's me.", "vrig"],
	["wg_zbox", "Find a box for it", "There's a whole stack of flat round food boxes. They're square. Nobody's ever explained it.", "zpizza"]]

## What Zib thinks of things in somebody else's basement.
const HERE := {
	"pc": "His computer. It's got eleven thousand posts in it. I've read them all twice. I didn't like the one about mops.",
	"cork": "His board. It's got string on it. It's the same string. There's a card that says \"100 DAYS\", and it's got a ring around it.",
	"toys": "Tiny aliens. Mint. Boxed. There's one that looks like my dentist.",
	"bed": "He sleeps on it in the night? With the door unlocked? He's so brave.",
	"minifridge": "Eleven cans, and one grape. I left that grape. I wondered if he'd noticed.",
	"cat": "Commander Biscuits. Four legs. I don't like to ask what happened.",
	"treadmill": "It's got a coat on it. That's how you know.",
	"poster": "\"They're out there.\" ...I'm in here.",
	"comics": "They're in the laundry basket. They used to have a box. Somebody's been through here.",
	"laundry": "It's full of comics. Somebody's tucked them in.",
	"boiler": "So THAT'S a boiler. ...She's bigger than I thought.",
	"washer": "It's a robot. It's only got one eye, and it's got a sock in it.",
	"redphone": "A red one. I don't know who it's for. I'm not going to TOUCH it.",
	"up": "His mother's up there. I'm not here. I've never BEEN here."}
## And what Norb thinks of things in Zib's, at one in the morning.
const THERE := {
	"zup": "Glorna's up there. If she sees me, I'll get soup.",
	"zboard": "His board. There's a drawing. It's somebody tall. They've got a bowl. ...He's not even HIDING it.",
	"zpizza": "Eleven boxes. There were eleven last time. No. Somebody's had one. The round part's just sitting there.",
	"zcat": "Shh. Captain. It's me.",
	"zseat": "It's still warm. No. That's me. I sat on it to check."}

var _at := 0


static func box() -> Dictionary: return Extras.box("wg")
static func over() -> bool: return int(G.cases.get("whospoon", 0)) == -1
static func play(which: String) -> Mini: return SpoonGames.play(which)
static func steps(s_: Story) -> Array: return WhoSpoon.new(s_)._steps()
static func medal(id: String) -> bool: return id == "wg_done" and over()


static func about(who: String) -> Array:
	if not over(): return []
	return {"Zib": ["He took his microphone out so that I could hear the END of my sentences."], "Mom": ["She let us both sit in the dark till breakfast. She said we looked happy."], "Glorna": ["She found a lump in her son's bed. She gave it toast."]}.get(who, [])


# ================================================================ where he is, once it's all over

## Zib's in Norb's basement by day. At night he's at home, by his own radio, and so he is when Norb's about to call him on it.
static func away(g: Game) -> bool:
	if ["whospoon", "escaped"].any(func(k: String) -> bool: return G.follow == k and Cases.is_open(k)): return true
	return (g.hour >= 21.0 or g.hour < 6.0) and not g.story.wants("@Zib") # unless somebody's sent Norb to see him


const NIGHT := ["Good night, Norb. I'll be on the radio. In ten minutes.", "It's nine. Mother counts us. There's only me, and she still counts.", "Good night. Don't solve anything without me.", "I'm going home. I'll wave. You won't see it. But I'll have waved."] # it goes the way he goes: up the stairs
const MORNING := ["Morning! Did anything happen? Don't tell me. ...Tell me.", "Good morning. Your mother gave me a waffle. I think it was a test.", "I'm back! It smells the same. I LIKE how it smells.", "Morning. I waved. Did you see it?"]
const BUSY := "I've got a thing at home. It isn't a secret. It's only a thing."
const FOOT := Vector3(9.3, 0, 6.3)
const TOP := Vector3(9.3, 2.55, 2.9)

static var _look := 0.0
static var _left: Place # where he went up the stairs, so he comes down them again

static func tick(g: Game, dt: float) -> void:
	_look -= dt
	if _look > 0.0: return
	_look = 0.5
	if g.place == null or G.place != "basement" or G.special != "" or G.hero != "Norb" or g.story.now.get("id", "") != "after" or g.tied(): return
	var z: Person = g.place.folk.get("Zib")
	if away(g) == (z == null) or z and z.has_meta("off"): return
	var p := g.place
	var chair := p.things.has("zib_chair")
	if z == null:
		z = p.person("Zib", 7.3, 4.5, 270, "sit" if chair else "stand")
		if g.robot or not is_instance_valid(_left) or _left != p: return
		_left = null
		z.set_meta("off", true)
		z.pose = "stand"
		z.position = TOP
		if not await _climb(g, z, FOOT): return
		g.bark(MORNING[_turn("came") % MORNING.size()], z)
		await g.walk(z, Vector3(7.3, 0, 4.5), 2.0, 270.0)
		if not is_instance_valid(z): return
		if chair: z.pose = "sit"
		z.remove_meta("off")
		return
	z.set_meta("off", true)
	z.pose = "stand"
	if not g.robot:
		g.bark(NIGHT[_turn("went") % NIGHT.size()] if g.hour >= 21.0 or g.hour < 6.0 else BUSY, z)
		await g.wait(1.2)
		if is_instance_valid(z) and g.place == p: await g.walk(z, FOOT, 2.0)
		if is_instance_valid(z) and g.place == p: await _climb(g, z, TOP)
	if not is_instance_valid(p): return
	_left = p
	if is_instance_valid(z) and z == p.folk.get("Zib") and g.story.now.get("id", "") == "after": p.drop("Zib")


static func _turn(k: String) -> int:
	var n := int(box().get(k, 0))
	box()[k] = n + 1
	return n


## Up the stairs, or down them. False if Norb's gone somewhere else in the meantime.
static func _climb(g: Game, z: Person, to: Vector3) -> bool:
	var p := g.place
	while is_instance_valid(z) and g.place == p and z.position.distance_to(to) > 0.05:
		var d := to - z.position
		z.position += d.limit_length(minf(d.length(), 2.2 * g.get_process_delta_time()))
		z.speed = 1.6
		z.turn(atan2(d.x, d.z))
		await g.get_tree().process_frame
	if is_instance_valid(z): z.speed = 0.0
	return is_instance_valid(z) and g.place == p


# ================================================================ afterwards: three on the line

static func people(p: Place) -> void:
	if p.key != "basement" or G.hero != "Norb" or not over() or G.flags.has("resume") or G.special != "" or p.things.has("wg_line"): return
	p.put("wg_mic", 6.72, 1.5, 0, {}, Places.u("wg_line", "Zib's microphone", "It's the one he said it into. It's never been dropped.", {"free": true, "reach": 1.3}))


static func verb(id: String) -> String:
	return "See who's up" if id == "wg_line" else ""


const NIGHTS := [
	[[DOWN, "I came down two steps today."], ["Zib", "TWO? In one day?"], [DOWN, "I went back up three. But I'd been."]],
	[["Norb", "Is everybody there?"], ["Zib", "I'm here."], [DOWN, "..."], [DOWN, "Clink."], ["Norb", "That's everybody."]],
	[[DOWN, "What's a \"brim\"?"], ["Zib", "Oh no."], ["Norb", "Have you got four hours?"], [DOWN, "...I'll get my bowl."]],
	[[DOWN, "There's somebody new in the cellar across the street. I can hear them being loud."], ["Norb", "What are they saying?"], [DOWN, "\"Hello.\" They keep saying it out the window."], ["Zib", "What did you say?"], [DOWN, "Nothing. ...I waved the spoon."]],
	[["Zib", "I had a dream that I was outside."], [DOWN, "Was it horrible?"], ["Zib", "It was all right. You were there. You were a chair."], [DOWN, "I'd be good at that."]],
	[[DOWN, "My mother wants to know if your mothers are real."], ["Mom", "Tell her yes, hon."], [DOWN, "...She says she thought so. She's got a casserole."]],
	[["Norb", "It's quiet tonight."], ["Zib", "Yeah."], [DOWN, "Yeah."], ["Norb", "...It's a GOOD one, though."]]]


static func use(s_: Story, id: String) -> bool:
	if id != "wg_line": return false
	var n := int(box().get("nights", 0))
	box()["nights"] = n + 1
	Sound.play("tick")
	await s_._case_talk(NIGHTS[n % NIGHTS.size()])
	return true


# ================================================================ things

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "wg_bowl": return false
	m.cyl(Vector3(0, y - 0.02, 0), 0.25, 0.12, 0.17, Color("e8e4d8"), 0, 0.1, 20).cyl(Vector3(0, y + 0.15, 0), 0.08, 0.08, 0.03, Color("e8e4d8"), 0, 0.1, 14).cyl(Vector3(0, y + 0.03, 0), 0.235, 0.215, 0.025, Color("4a7ac8"), 0, 0.1, 20)
	m.bar(Vector3(0.14, y + 0.0, 0.16), Vector3(0.3, y + 0.24, 0.3), 0.012, Color("c8ccd4"), 0, 0.5)
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"wg_mic": # on a little stand, with a tag on it
			m.size = Vector3(0.3, 1.2, 0.3)
			m.cyl(Vector3.ZERO, 0.14, 0.12, 0.03, Color("3a3a40"), 0, 0.2, 16).bar(Vector3(0, 0.03, 0), Vector3(0, 0.98, 0), 0.014, Color("8a8e98"), 0, 0.4)
			m.ball(Vector3(0, 1.08, 0), Vector3(0.075, 0.1, 0.075), Color("b8a0d8"), 0, 0.4).cyl(Vector3(0, 0.96, 0), 0.05, 0.06, 0.05, Color("5a4a7a"), 0, 0.2, 14)
		"wg_pack": # the size of a bread box. With o.bow, somebody's wrapped it
			m.size = Vector3(0.6, 0.45, 0.45)
			if o.get("bow", false):
				m.box(Vector3(0, 0.2, 0), Vector3(0.58, 0.4, 0.42), Color("c83a4a")).box(Vector3(0, 0.2, 0), Vector3(0.09, 0.41, 0.43), Color("f0e0a0")).box(Vector3(0, 0.2, 0), Vector3(0.59, 0.41, 0.07), Color("f0e0a0"))
				for sx: float in [-1.0, 1.0]: m.at(Vector3(sx * 0.09, 0.46, 0), Vector3(0, 0, sx * 28)).box(Vector3.ZERO, Vector3(0.18, 0.07, 0.09), Color("f0e0a0")).at()
			else:
				m.box(Vector3(0, 0.2, 0), Vector3(0.58, 0.4, 0.42), Color("5a5e66"), 0, 0.2)
				for i in 5: m.box(Vector3(-0.16 + i * 0.08, 0.22, 0.212), Vector3(0.03, 0.22, 0.01), Color("2a2c30"))
		"wg_pie": # a flat round food box, with something in it that isn't flat
			m.size = Vector3(0.5, 0.25, 0.5)
			m.box(Vector3(0, 0.05, 0), Vector3(0.5, 0.08, 0.5), Color("e0c890")).at(Vector3(0, 0.14, 0), Vector3(-9, 0, 3)).box(Vector3.ZERO, Vector3(0.5, 0.03, 0.5), Color("e8d4a0")).box(Vector3(0, 0.02, 0), Vector3(0.3, 0.006, 0.1), Color("b8402a")).box(Vector3(0, 0.025, 0), Vector3(0.05, 0.012, 0.51), Color("c86ad8")).at()
		"wg_gap": # where it was, with the dust around it
			m.size = Vector3(0.6, 0.02, 0.45)
			m.box(Vector3(0, 0.004, 0), Vector3(0.72, 0.008, 0.56), Color("8a857a")).box(Vector3(0, 0.009, 0), Vector3(0.56, 0.008, 0.4), Color("2a2622"))
		_: return false
	return true


# ================================================================ telling it

func _again(l: Array) -> void:
	_at += 1
	g.bark(l[_at % l.size()])


func _next(l: Array) -> String:
	for q: Array in l: if not G.did(q[0]): return q[3]
	return ""


func _nobody() -> void:
	for n: String in g.place.folk.keys(): g.place.drop(n)


func _lose(id: String) -> void:
	if g.place.things.has(id): g.place.remove(id)


## Sat at a radio, with his back to everything.
func _sit(at: Vector3) -> void:
	g.norb.position = at
	g.norb.turn(PI, true)
	g.norb.pose = "type"


## What he says about a room full of things that aren't his.
func _looks(l: Dictionary) -> Dictionary:
	var d := {}
	for id: String in l: d[id] = func() -> void: g.bark(l[id])
	return d


# ---------------------------------------------------------------- TEN O'CLOCK

func _call() -> void:
	g.lock()
	_sit(g.place.spots["radio"])
	g.cam(Vector3(5.7, 0, 2.6), 7.5)
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	await say("Norb", "TruthHound to Believer. Come in, Believer. Over.")
	Sound.play("static")
	await say("Zib, radio", "Hello Norb I've only got nine words left tonight.")
	await say("Norb", "What do you mean, you've only got nine wo...")
	g.hush()
	Sound.play("tick")
	await g.wait(1.0)
	await say("Norb", "...He used them all TELLING me.")
	Sound.play("static")
	await say("Zib, radio", "I'm back! I sat on the batteries. They like that.")
	await say("Norb", "Zib. Is there somebody there with you?")
	await say("Zib, radio", "No! Is there somebody there with YOU?")
	await say("Norb", "No! Why would there be?")
	await say("Zib, radio", "No reason!")
	await say("Norb", "(He said that very fast.)")
	await say("Norb", "Okay! So I'll just tell you a JOKE, then. It's about a brim. (And I'll listen to what's behind him.)")
	g.hush()
	var k := await g.play(SpoonGames.play("noise"))
	await say("Norb", "Zib. I heard a spoon." if k > 0.6 else "Zib. Some of that wasn't me. And there was a spoon.")
	await say("Zib, radio", "...I heard one too.")
	await say("Norb", "(He's good. He's VERY good.)")
	await say("Zib, radio", "Oh! \"BRIM\"! Because it's... Ha! I just GOT it.")
	await say("Norb", "(Then who laughed the FIRST time?)")
	await say("Zib, radio", "I've got to go, Norb. I'm doing a thing. It's nothing! It's not FOR anybody!")
	g.hush()
	Sound.play("tick")
	await g.wait(1.4)
	g.norb.pose = "stand"
	g.norb.turn(0.0)
	await say("Norb", "Saturday's a hundred days. Since \"IS HUMAN REAL.\" I've got it on The Board. With a RING around it.")
	await say("Norb", "He never said. He's forgotten. He's got somebody with a bowl.")
	g.hush()
	await g.wait(0.9)
	await say("Norb", "...I'm getting him something anyway.")
	await say("Norb", "Something so good that the spoon looks like a CHEAPSKATE.")
	g.hush()
	g.loose()
	s.done.call_deferred("wg_called")


# ---------------------------------------------------------------- FRIDAY MORNING

func _make_cast() -> void:
	if G.place != "basement": return
	_nobody()
	if G.did("wg_pack"): _gap()
	if G.did("wg_wrap") and not g.place.things.has("wg_there"): _present()


func _gap() -> void:
	if not g.place.things.has("wg_hole"): g.place.put("wg_gap", 5.0, 2.05, 0, {}, {"id": "wg_hole", "free": true})


func _present() -> void:
	g.place.put("wg_pack", 11.55, 2.3, 0, {"bow": true}, {"id": "wg_there", "free": true})


func _make_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.9)
	await g.wait(0.9)
	if not G.did("wg_pack"):
		await say("Norb", "What does he need? He needs power. He's running that rig off two batteries, out of a museum. He SITS on them.")
		await say("Norb", "And my rig's got a power pack the size of a bread box. It could run a motel.")
		await say("Norb", "If I took that out, I'd have a very nice radio that doesn't do anything.")
		g.hush()
		await g.wait(0.7)
		await say("Norb", "...It only ever did ONE thing. It got me him.")
	g.hush()
	g.loose()


func _pack() -> void:
	if G.did("wg_pack"):
		_again(["It's just a box with a dial on it, now.", "Shh. It's resting."])
		return
	g.lock()
	await say("Norb", "Hold still. This won't hurt. You're just going to go quiet.")
	g.hush()
	Sound.play("clunk")
	Sound.music("")
	_gap()
	await g.wait(1.3)
	await say("Norb", "...That hum's been behind me for eleven years. I didn't know it was a hum till it stopped.")
	await say("Norb", "It weighs as much as a dog.")
	g.hush()
	g.loose()
	s.done("wg_pack")


func _box() -> void:
	if not G.did("wg_pack"):
		g.bark("I need something to put IN it first. That's how boxes work.")
		return
	if G.did("wg_box"):
		_again(["They're in the laundry basket. I've put a towel over them. It's only till Saturday.", "Nobody breathe."])
		return
	await talk([["Norb", "Out you come, issue one. It's all right. You're only going in the laundry basket."], [null, "paper"], ["Norb", "...I've never seen the bottom of this box. There's a note from MOTHER in it."],
		["Norb", "\"These are lovely, hon. I read them all. I was very careful.\""], ["Norb", "She was. There isn't a mark."]])
	s.done("wg_box")


func _wrap() -> void:
	if not G.did("wg_box"):
		g.bark("I've got the paper. I've got the tape. I don't have a box.")
		return
	if G.did("wg_wrap"): return
	g.lock()
	g.norb.position = Vector3(12.2, 0, 2.5)
	g.norb.turn(PI, true)
	await say("Norb", "It's Christmas paper. It says \"MERRY\" on it forty times. I've crossed out thirty nine. He'll get the idea.")
	Sound.play("rustle")
	g.hush()
	await g.ui.fade(1.0, 0.4)
	_present()
	_put("Zib", 10.6, 6.0, 0)
	await g.ui.fade(0.0, 0.4)
	await say("Norb", "And a bow. It's cassette tape. It's got forty minutes of accordion on it. He doesn't have to KNOW that.")
	await say("Mom", "NORBERT! ZIB'S COME TO SEE YOU! I'VE SENT HIM DOWN!")
	await say("Norb", "He's here? NOW? It's right THERE! It's got a bow on it!")
	g.hush()
	g.norb.turn(0.0)
	g.loose()
	var k := await g.play(SpoonGames.play("block"))
	g.lock()
	var z: Person = g.place.folk.get("Zib")
	if z:
		g.face(z, g.norb)
		await g.walk(z, Vector3(12.0, 0, 4.0), 2.0)
	g.cam(Vector3(12.0, 0, 3.3), 7.0)
	await say("Zib", "...There's a bow sticking out from behind your ear." if k < 0.6 else "...I thought I saw a bow.")
	g.hush()
	g.loose()
	var i := await pick("wg_lie", ["\"It's a bomb.\"", "\"It's my new boiler. She's shy.\"", "\"It's private.\""])
	await talk([["Zib", ["With a RIBBON on it?", "...Hello, boiler.", "...Oh."][i]], ["Norb", ["It's a POLITE bomb.", "We only just met. We're taking it slowly.", "(That came out wrong. That came out like a door.)"][i]], ["Zib", "..."],
		["Zib", "I only came to see if there was somebody... if you were... It doesn't matter."], ["Zib", "I'd better go. I'm doing a thing."]])
	g.lock()
	z = g.place.folk.get("Zib")
	if z: await g.walk(z, Vector3(10.6, 0, 6.0), 2.0)
	g.place.drop("Zib")
	g.cam_back()
	await say("Norb", "He looked at the bow. He looked at me. He didn't even ask who it was for.")
	await say("Norb", "...He's only like that when he's HIDING something. We're the same that way.")
	g.hush()
	g.loose()
	s.done("wg_wrap")


# ---------------------------------------------------------------- AND THAT NIGHT, FOUR LIGHT YEARS AWAY

func _zib_cast() -> void:
	if G.place == "zib": _nobody()


func _zib_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	if not G.did("wg_zboard"):
		await say("Zib", "He's found somebody else.")
		await say("Zib", "I heard them. On the radio. Behind him. They've got a spoon. I don't have a spoon. I've got a small shovel.")
		await say("Zib", "And there was a box. With a bow. You don't put a bow on a box for nobody.")
	g.hush()
	g.loose()


func _zboard() -> void:
	if G.did("wg_zboard"):
		_again(["There's a drawing. I gave them nice shoes. I don't know why I did that.", "I've used all the red string. It goes around twice."])
		return
	await talk([["Zib", ["Exhibit one. \"It's a polite bomb.\" So who's he being polite to?", "Exhibit one. \"It's my new boiler. She's shy.\" ...I bet she's very warm.", "Exhibit one. \"It's private.\" He's never said \"private\" before. He told me about his knee."][int(G.choices.get("wg_lie", 0))]],
		["Zib", "Exhibit two. CLINK."], ["Zib", "So who IS it?"]])
	var i := await pick("wg_who", ["Somebody TALLER", "Somebody with a CAR", "Blad"])
	await talk([["Zib", ["Tall. He could show them the top shelf. I've never seen the top of anything.", "They'd go places. In the front. He'd get to do the radio.", "...No. Not even Blad. Blad would've used a fork."][i]],
		["Zib", "I'll draw them. ...I've made them look really nice. I'd like them too."], ["Zib", "..."],
		["Zib", "Tomorrow's a hundred days. Since I said it. I've had it on the board since day two."], ["Zib", "I'm getting him something anyway."]])
	s.done("wg_zboard")


func _zmic() -> void:
	if not G.did("wg_zboard"):
		g.bark("I should put it on the board first. While I can still remember how it CLINKED.")
		return
	if G.did("wg_zmic"):
		_again(["If I say something into it now, it just goes on the floor.", "Hello? ...No. That's only me."])
		return
	g.lock()
	_sit(g.place.spots["zib"])
	await say("Zib", "His microphone's held on with tape. I only get HALF of him. I've been guessing the rest for a hundred days.")
	await say("Zib", "I think he likes hats.")
	await say("Zib", "And this is a really good one. Mother got it for my hatch day. It's never been dropped.")
	await say("Zib", "It's the one I said it into. \"IS HUMAN REAL.\"")
	g.hush()
	await g.wait(0.8)
	await say("Zib", "If I take it out, nobody'll be able to hear me.")
	await say("Zib", "...I'd get to hear all of HIM, though.")
	g.hush()
	Sound.play("clunk")
	await g.wait(0.8)
	g.norb.pose = "stand"
	g.loose()
	s.done("wg_zmic")


func _zbox() -> void:
	if not G.did("wg_zmic"):
		g.bark("It's the best kind of box. I just don't have anything to put IN it.")
		return
	if G.did("wg_zbox"): return
	g.lock()
	await say("Zib", "I'll put it in a Pie-Za box. I'll keep the round part. I'll put it in a drawer.")
	g.hush()
	Sound.play("rustle")
	g.place.put("wg_pie", 5.0, 5.6, 20, {}, {"id": "wg_there", "free": true})
	await g.wait(0.6)
	await say("Zib", "It doesn't shut. It's got a lump. ...He'll think it's a very good Pie-Za.")
	await say("Glorna", "ZIBBERT! NORBERT'S HERE! HE'S COME DOWN THE WRONG STAIRS, BUT HE'S HERE!")
	await say("Zib", "He's here? NOW? It's on the FLOOR! It's got a string on it!")
	g.hush()
	g.loose()
	var k := await g.play(SpoonGames.play("block2"))
	g.lock()
	g.norb.position = Vector3(5.6, 0, 4.9)
	var n := _put("Norb", 9.6, 5.6, 270)
	g.cam(Vector3(7.0, 0, 5.2), 7.0)
	await g.walk(n, Vector3(7.4, 0, 5.2), 2.0)
	g.face(g.norb, n)
	await say("Norb", "...There's a string. It goes around the back of your knee." if k < 0.6 else "...You're standing like a DOOR, Zib.")
	g.hush()
	g.loose()
	var i := await pick("wg_zlie", ["\"It's my supper.\"", "\"It's a hat. For a very flat man.\"", "\"It's private.\""])
	await talk([["Norb", ["...Is there enough for two?", "...Do I KNOW him?", "...Oh."][i]], ["Zib", ["There's enough for one. It's for... ONE.", "You'd like him. He's very level.", "(That's what HE said. That's exactly what he said. I see how it happens now.)"][i]],
		["Norb", "I only came to see if there was somebody... if you'd..."], ["Norb", "I'd better go. There's a thing I'm not doing."]])
	g.lock()
	n = g.place.folk.get("Norb")
	if n: await g.walk(n, Vector3(9.6, 0, 5.6), 2.0)
	g.place.drop("Norb")
	g.cam_back()
	await say("Zib", "He looked so sad. Why would HE be sad?")
	await say("Zib", ["He's the one with the bomb.", "He's the one with the boiler.", "He said \"private\" first."][int(G.choices.get("wg_lie", 0))])
	g.hush()
	g.loose()
	s.done("wg_zbox")


# ---------------------------------------------------------------- ONE IN THE MORNING, TWICE

func _there_cast() -> void:
	if G.place == "zib": _nobody()


func _there_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	if not G.did("wg_left"):
		await say("Norb", "(He's out. It's one in the morning, and Zib's out. He's NEVER out.)")
		await say("Norb", "(He's with the spoon.)")
		await say("Norb", "(I'll leave it by his rig. And I'll go. And he'll never know it was... it says \"LOVE NORB\" on it. He'll know.)")
	g.hush()
	g.loose()


func _leave() -> void:
	if G.did("wg_left"):
		_again(["Two wires, and a hole. It's like looking at somebody with no front teeth.", "Don't touch it. It's a CRIME scene."])
		return
	g.lock()
	Sound.play("thud")
	g.place.put("wg_pack", 8.5, 2.7, -8, {"bow": true}, {"id": "wg_there", "free": true})
	await say("Norb", "There. A hundred years of power. With a BOW on it.")
	await say("Norb", "...Hang on.")
	g.cam(Vector3(7.4, 0, 2.2), 6.0)
	await say("Norb", "There's a hole in the front of his rig. There's just two wires.")
	await say("Norb", "His microphone's gone. He's been robbed.")
	await say("Norb", "It's the spoon. It got him out of the house, and it cleaned him out. It took his voice.")
	g.hush()
	await g.wait(0.6)
	await say("Norb", "They always come back. I've READ about it. And when they do, I'll be here.")
	await say("Norb", "I just need to look like something that belongs.")
	g.hush()
	g.cam_back()
	g.loose()
	s.done("wg_left")


func _hide() -> void:
	if not G.did("wg_left"):
		g.bark("Plaid. Of COURSE it's plaid. ...Present first.")
		return
	g.lock()
	await say("Norb", "Under the plaid. I'm plaid on the inside. They'll never see me.")
	g.hush()
	await g.ui.fade(1.0, 0.5)
	g.norb.position = Vector3(2.4, 0.42, 7.8)
	g.norb.turn(PI / 2, true)
	g.norb.pose = "lie"
	g.cam(Vector3(3.6, 0, 7.4), 6.5)
	if not g.robot: await g.ui.title("FOUR HOURS LATER", "Any Minute Now.", 1.8)
	var m := _put("Glorna", 6.4, 7.2, 270)
	await g.ui.fade(0.0, 0.6)
	await g.walk(m, Vector3(4.4, 0, 7.6), 1.6)
	await say("Glorna", "Zibbert? I've brought your... Oh. You've gotten very PINK, dear.")
	await say("Norb", "...I'm a lump.")
	await say("Glorna", "Are you? That's nice.")
	g.hush()
	await g.wait(0.9)
	await say("Glorna", "Would a lump like some toast?")
	await say("Norb", "...What's on it?")
	g.hush()
	await g.ui.fade(1.0, 0.7)
	g.norb.pose = "stand"
	g.norb.position = g.place.spots["room"]
	g.cam_back()
	g.loose()
	s.done("wg_lumped")


func _here_cast() -> void:
	if G.place != "basement": return
	_nobody()
	_gap()


func _here_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	if not G.did("wg_zleft"):
		await say("Zib", "(He's out. It's one in the morning, and Norb's out. He's never out.)")
		await say("Zib", "(He's with the TALL one.)" if int(G.choices.get("wg_who", 0)) == 0 else "(They've gone for a drive.)" if int(G.choices.get("wg_who", 0)) == 1 else "(I hope it isn't Blad. I hope it's ANYBODY but Blad.)")
		await say("Zib", "(I'll leave it by his rig. It smells a little like cheese. He'll LIKE that.)")
	g.hush()
	g.loose()


func _zleave() -> void:
	if G.did("wg_zleft"):
		_again(["It used to hum. I thought that was him.", "It's just a box with a dial on it. It's horrible."])
		return
	g.lock()
	g.place.put("wg_pie", 6.6, 2.5, 12, {}, {"id": "wg_there", "free": true})
	Sound.play("rustle")
	await say("Zib", "There. Now I'll hear the ENDS of things.")
	await say("Zib", "...It's very quiet in here. His radio always hums.")
	g.cam(Vector3(5.4, 0, 2.4), 6.0)
	await say("Zib", "There's a gap. A big square gap, with dust all around it. Somebody's taken its insides.")
	await say("Zib", "He's been unplugged.")
	await say("Zib", ["It was the bomb. It went off politely.", "It was the boiler. I knew it. She was too quiet.", "It was Private. ...Is Private a person?"][int(G.choices.get("wg_lie", 0))])
	g.hush()
	await g.wait(0.6)
	await say("Zib", "They'll come back for the rest of it. I'll wait. I'll be very brave, and I'll be under something.")
	g.hush()
	g.cam_back()
	g.loose()
	s.done("wg_zleft")


func _zhide() -> void:
	if not G.did("wg_zleft"):
		g.bark("Something under a sheet. I've got one of these. Nobody ever looks.")
		return
	g.lock()
	await say("Zib", "Something under a sheet. I could be something under a sheet.")
	g.hush()
	await g.ui.fade(1.0, 0.5)
	g.norb.visible = false
	g.norb.position = Vector3(12.0, 0, 8.6)
	g.cam(Vector3(11.8, 0, 8.4), 6.0)
	if not g.robot: await g.ui.title("ALSO FOUR HOURS LATER", "Any Minute Now.", 1.8)
	var m := _put("Mom", 12.6, 5.0, 0, "hold")
	await g.ui.fade(0.0, 0.6)
	await g.walk(m, Vector3(12.5, 0, 8.3), 1.5)
	g.face(m, g.norb)
	await say("Mom", "Well, now. I don't remember you having feet.")
	await say("Zib", "...I'm a chair.")
	await say("Mom", "Of course you are, hon.")
	g.hush()
	await g.wait(0.9)
	await say("Mom", "Does the chair want a sandwich?")
	await say("Zib", "...What sort of chair would say no?")
	g.hush()
	Sound.play("ring")
	await g.wait(0.9)
	await say("Mom", "Glorna? It's me. Have you lost one?")
	await say("Glorna, phone", "No, dear. I've got one extra.")
	await say("Mom", "What's yours doing?")
	await say("Glorna, phone", "He's in the bed. He says he's a lump.")
	await say("Mom", "Mine's a chair.")
	g.hush()
	await g.wait(1.2)
	await say("Glorna, phone", "Should we tell them?")
	await say("Mom", "...They look so happy. Let's give it till breakfast.")
	g.hush()
	await g.ui.fade(1.0, 0.8)
	g.norb.visible = true
	g.norb.position = g.place.spots["room"]
	g.cam_back()
	g.loose()
	s.done("wg_chaired")


# ---------------------------------------------------------------- A HUNDRED DAYS

func _table_cast() -> void:
	if G.place != "basement": return
	_nobody()
	_gap()
	_put("Zib", 7.0, 5.0, 270)
	_put("Mom", 6.6, 3.3, 20)
	_put("Glorna", 5.3, 3.2, 40)
	if not g.place.things.has("wg_p1"):
		g.place.put("wg_pack", 6.1, 5.6, 10, {"bow": true}, {"id": "wg_p1", "free": true})
		g.place.put("wg_pie", 4.9, 5.7, -14, {}, {"id": "wg_p2", "free": true})


func _table_run() -> void:
	g.lock()
	g.norb.position = Vector3(3.8, 0, 5.2)
	g.norb.turn(PI / 2, true)
	g.cam(Vector3(5.6, 0, 5.4), 7.0)
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	await say("Norb", "What were you doing in MY house?")
	await say("Zib", "What were you doing in MINE?")
	await say("Norb", "I was waiting for your BURGLAR!")
	await say("Zib", "I was waiting for YOURS!")
	await say("Mom", "Presents, hon.")
	await say("Norb", "...Happy hundred days, Zib. I know you forgot.")
	await say("Zib", "I didn't forget. I've had it on the board since day two.")
	g.hush()
	Sound.play("paper")
	_lose("wg_p1")
	g.place.put("wg_pack", 6.1, 5.6, 10, {}, {"id": "wg_p1", "free": true})
	await g.wait(0.6)
	await say("Zib", "It's power. It's all your power.")
	await say("Zib", "I could talk for a hundred years. I could say the BORING parts.")
	await say("Zib", "...I don't have a microphone.")
	await say("Norb", "I know. You were robbed.")
	await say("Zib", "No. Um. Open yours.")
	g.hush()
	Sound.play("paper")
	_lose("wg_p2")
	g.place.put("wg_mic", 4.9, 5.7, 0, {}, {"id": "wg_p2", "free": true})
	await g.wait(0.6)
	await say("Norb", "It's... This is the one. This is the one you said it into.")
	await say("Zib", "It's so I could hear all of you. And not just the capitals.")
	await say("Norb", "But I can't plug it in. I don't have a power pa...")
	g.hush()
	await g.wait(1.4)
	await say("Norb", "...Oh.")
	await say("Zib", "...Oh.")
	await say("Glorna", "What is it? What've they done?")
	await say("Mom", "It's a very old one, hon.")
	g.hush()
	await g.wait(0.8)
	await say("Zib", "So that's two radios, and neither one works.")
	await say("Norb", "It's the nicest thing anybody's ever BROKEN for me.")
	g.hush()
	await g.wait(1.0)
	await say("Norb", "I thought you'd gotten somebody else.")
	await say("Zib", "ME? I thought YOU had! %s" % ["I thought they were TALL!", "I thought they had a CAR!", "I thought it was BLAD!"][int(G.choices.get("wg_who", 0))])
	await say("Norb", "You had a SPOON!")
	await say("Zib", "I don't have a spoon! I've got a small SHOVEL!")
	await say("Norb", "Well, I eat it out of the BOX!")
	g.hush()
	await g.wait(1.6)
	await say("Norb", "...Then whose spoon is it?")
	g.hush()
	g.loose()
	await _whose()
	await _together()


## Three things to go on: it's got a spoon, its chair squeaks, and it laughed at the brim joke before Zib did.
func _whose() -> void:
	await talk([["Norb", "Okay. What do we know? It's up at ten. EVERY night. It's got a bowl, and a chair that squeaks."], ["Zib", "And it laughed at your brim joke. Before I did."], ["Norb", "Nobody's ever laughed before you did. Nobody's ever laughed."], ["Norb", "So who sits up on their own, with a radio, listening to US?"]])
	while true:
		s.right = 1
		var i := await pick("wg_third", ["Our mothers. On the extension", "Somebody like US. With cereal", "The Bureau. They're on their break"])
		s.right = -1
		if i == 1: break
		if i == 0: await talk([["Mom", "We've got our own line, hon. It's got a curly part."], ["Norb", "...That's fair."]])
		else: await talk([["Zib", "The Bureau coughs. They always cough, and then somebody says \"sorry\"."], ["Norb", "...You're right. That was too good a chair."]])
	await talk([["Zib", "...There's another ONE?"], ["Norb", "There's only one way to find out. We've got half a radio each."]])


func _together() -> void:
	g.lock()
	await g.ui.fade(1.0, 0.6)
	_lose("wg_p1")
	_lose("wg_p2")
	_lose("wg_hole")
	if not g.robot: await g.ui.title("TEN O'CLOCK", "His Power. My Hum.", 1.8)
	g.set_hour(22.0, true)
	g.place.put("wg_mic", 6.72, 1.5, 0, {}, {"id": "wg_line", "free": true})
	_put("Zib", 6.9, 2.7, 215)
	_put("Mom", 3.9, 3.7, 80)
	_put("Glorna", 3.0, 4.7, 90)
	_sit(g.place.spots["radio"])
	g.cam(Vector3(6.4, 0, 3.0), 7.5)
	Sound.play("whir")
	await g.ui.fade(0.0, 0.8)
	await say("Norb", "It's humming. ...Hello, hum.")
	g.hush()
	g.loose()
	await g.play(HandsOn.play("rig", {"at": 64.0, "from": 30.0, "words": ["...clink.", "...clink..."]}))
	g.lock()
	await say("Norb", "This is TruthHound. And Believer. We know you're there. We can hear your spoon.")
	g.hush()
	await g.wait(1.4)
	Sound.play("ding", -10.0)
	await g.wait(1.0)
	await say(SPOON, "...Sorry.")
	await say("Zib", "It SPOKE! MOTHER! It SPOKE!")
	await say("Glorna", "I'm right here, dear.")
	await say("Norb", "Who is this?")
	await say(SPOON, "Nobody. I was only listening. You two are so good at it.")
	await say("Zib", "How long have you been there?")
	await say(SPOON, "Since \"human real\". I dropped my bowl.")
	await say("Norb", "Where are you?")
	await say(SPOON, "In the attic.")
	await say("Norb", "...In the attic?")
	await say(SPOON, "Everybody here lives in a cellar. It's normal. I just like it up here. My mother says I'll get sun on me.")
	g.hush()
	await g.wait(0.9)
	await say("Zib", "(Norb. It's one of US. It's just the other way up.)")
	g.hush()
	g.loose()
	var i := await pick("wg_ask", ["\"Do you want to say something? We'll listen.\"", "\"You laughed. At the BRIM one.\"", "\"IS... SPOON... REAL...\""])
	g.lock()
	await say(SPOON, ["...I don't have anything ready. ...Hello? Was that okay?", "It was funny. I've told it to the wall. It isn't as good when I do it.", "...I think so. ...Nobody's asked before."][i])
	await say("Norb", ["That was a GREAT one.", "...I've got forty more.", "Spoon real. Spoon VERY real."][i])
	await say("Zib", "What's your name?")
	await say(SPOON, "My mother calls me \"Come Down\".")
	g.hush()
	await g.wait(1.2)
	await say("Norb", "...Hello, Come Down.")
	await say(DOWN, "Hello.")
	Sound.play("ding", -10.0)
	g.hush()
	await g.wait(0.8)
	g.face(g.place.folk["Mom"], g.place.folk["Glorna"])
	g.cam(Vector3(4.0, 0, 4.4), 6.5)
	await say("Glorna", "There's a THIRD one, Barb.")
	await say("Mom", "I know, hon.")
	await say("Glorna", "How will Zibbert get his radio back?")
	await say("Mom", "Oh, there's eleven of those packs under the stairs. Microphones, too. His dad could never say no to a box.")
	await say("Norb", "...Since when?")
	await say("Mom", "You never ASKED, sweetheart.")
	g.hush()
	await g.wait(0.9)
	await say("Glorna", "What are you writing down?")
	await say("Mom", "I'm getting its mother's number.")
	g.hush()
	g.loose()
	s.done.call_deferred("wg_three")


# ================================================================ the steps

func _steps() -> Array:
	var shut := {"up": func() -> void: g.bark("Not now. I'm in the middle of not telling anybody something.")}
	var l := [
		{"id": "wg_call", "place": "basement", "spot": "radio", "turn": 180.0, "hour": 22.0, "title": ["THE COMMAND CENTER. TEN O'CLOCK.", "Nine Words"], "goal": "", "sub": "", "need": ["wg_called"], "cast": func() -> void: if G.place == "basement": _nobody(), "run": _call, "after": func() -> void: await g.ui.fade(1.0, 0.7)},
		{"id": "wg_make", "place": "basement", "spot": "room", "turn": 200.0, "hour": 10.0, "title": ["FRIDAY MORNING.", "Something The Spoon Hasn't Got"], "goal": MAKE[0][1], "sub": MAKE[0][2], "goals": MAKE, "need": ["wg_pack", "wg_box", "wg_wrap"], "at": func() -> String: return _next(MAKE), "cast": _make_cast, "run": _make_run,
			"on": shut.merged({"radio": _pack, "comics": _box, "workbench": _wrap}), "verbs": {"radio": "Take out the power pack", "comics": "Borrow the box", "workbench": "Wrap it up"}, "after": func() -> void:
				await g.ui.fade(1.0, 0.7)
				_lose("wg_there")},
		{"id": "wg_zib", "hero": "Zib", "place": "zib", "spot": "room", "turn": 200.0, "hour": 19.0, "title": ["4.3 LIGHT YEARS AWAY. THAT NIGHT.", "Exhibit One"], "goal": ZIBS[0][1], "sub": ZIBS[0][2], "goals": ZIBS, "need": ["wg_zboard", "wg_zmic", "wg_zbox"], "at": func() -> String: return _next(ZIBS), "cast": _zib_cast, "run": _zib_run,
			"on": {"zboard": _zboard, "vrig": _zmic, "zpizza": _zbox, "zup": func() -> void: g.bark("Mother's up there. She'll ask what I'm doing. And I'll TELL her.")}, "verbs": {"zboard": "Put it on the board", "vrig": "Take out the microphone", "zpizza": "Borrow a box"}, "after": func() -> void:
				await g.ui.fade(1.0, 0.7)
				_lose("wg_there")},
		{"id": "wg_there", "place": "zib", "spot": "stairs", "turn": 180.0, "hour": 1.0, "title": ["ZIB'S BASEMENT. ONE IN THE MORNING.", "Nobody's Home"], "goal": "Leave the present by his rig", "sub": "On tiptoe. It's as heavy as a dog.", "goals": [["wg_left", "Leave the present by his rig", "On tiptoe. It's as heavy as a dog.", "vrig"], ["wg_lumped", "Hide, and wait for the thief", "In the bed. It's plaid. I'll blend.", "znest"]], "need": ["wg_left", "wg_lumped"], "at": func() -> String: return "znest" if G.did("wg_left") else "vrig", "cast": _there_cast, "run": _there_run,
			"on": _looks(THERE).merged({"vrig": _leave, "znest": _hide}), "verbs": {"vrig": "Leave the present", "znest": "Be a lump"}, "after": func() -> void: _lose("wg_there")},
		{"id": "wg_here", "hero": "Zib", "place": "basement", "spot": "stairs", "turn": 180.0, "hour": 1.0, "title": ["NORB'S BASEMENT. ALSO ONE IN THE MORNING.", "Nobody's Home Here Either"], "goal": "Leave the present by his rig", "sub": "On tiptoe. I've got a lot of toes.", "goals": [["wg_zleft", "Leave the present by his rig", "On tiptoe. I've got a lot of toes.", "radio"], ["wg_chaired", "Hide, and wait for the thief", "There's something under a sheet, in the back room. I could be under it too.", "sheet"]], "need": ["wg_zleft", "wg_chaired"], "at": func() -> String: return "sheet" if G.did("wg_zleft") else "radio", "cast": _here_cast, "run": _here_run,
			"on": _looks(HERE).merged({"radio": _zleave, "sheet": _zhide}), "verbs": {"radio": "Leave the present", "sheet": "Be a chair"}, "after": func() -> void: _lose("wg_there")},
		{"id": "wg_table", "place": "basement", "spot": "room", "turn": 90.0, "hour": 8.0, "title": ["SATURDAY. BREAKFAST.", "A Hundred Days"], "goal": "", "sub": "", "need": ["wg_three"], "cast": _table_cast, "run": _table_run, "after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.8)
			if not g.robot: await g.ui.title("THREE ON THE LINE", "One Of Them's Eating.", 2.8)
			g.norb.pose = "stand"
			g.cam_back()
			g.loose()
			G.flags["resume_spot"] = "kitchen" # up the stairs from where he was
			s.come_back()}]
	for q: Dictionary in l: q.merge({"aside": true, "no_cases": true, "mom_away": true})
	return l


# ================================================================ a test

static func robot(g_: Game) -> void:
	for l: Array in NIGHTS:
		for q: Array in l: if String(q[1]).length() > 175: push_error("ROBOT FAILED too long: " + q[1])
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.flags["party"] = true
	await g_.go("basement", "room")
	g_.story.people("basement")
	if not g_.place.things.has("wg_line"): push_error("ROBOT FAILED: nobody kept the microphone")
	for i in NIGHTS.size() + 1: if not await use(g_.story, "wg_line"): push_error("ROBOT FAILED: nobody's up")
	if not medal("wg_done"): push_error("ROBOT FAILED: there aren't three of them")
