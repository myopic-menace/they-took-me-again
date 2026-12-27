class_name Escaped
extends Verity
## SPOILERS. The Human Has Escaped: Mom's station wagon has gone from the Museum of Man, where it's been on show since 1989 as "The Human".
## Everybody on Vleem thinks it's got loose. Norb knows it's a heist, and he follows every clue there is, and gets every one of them wrong.
## Case escaped, steps he_*, after Who's Got A Spoon? The small games are in escaped_games.gd.
## How it goes: docs/spoilers/escaped-SPOILERS.md

const GLOOB := "Professor Gloob"
const ASIDES := ["he"]
const HATS := [["he_net", "The Expert", "It's a pith helmet. It's got a net on it. It's for the wild human.", "won"]]
const MEDALS := {"he_done": ["Soft Parasite", "Smaller. Soft. Often found inside.", "See The Human Has Escaped through to the end."]}
const NEWS := {"escaped": {"when": ["after", 999], "case": "escaped", "say": ["Zib's on the stairs, and he's out of breath", "He says there's a human loose. It's in The Files ({board})."]}}
const FACTS := [
	"A car's got more miles on it than most people. It just doesn't TALK about it.",
	"If you follow your own tracks for long enough, you're famous.",
	"You signal so that people know what you're going to do. It's the only HONEST thing a car says.",
	["night", "It's Thursday somewhere. I think about that a lot."],
	["@Mom", "You drive at nineteen, Mother. In a twenty five. It's one of the things I ADMIRE about you."],
]

const CASES := [
	{"id": "escaped", "from": 7, "needs": ["whospoon"], "sticker": "footprint", "gift": "he_net", "tell": 0, "title": "The Human Has Escaped", "lead": "Zib says there's a human loose on his planet. I told him, it's all right, I'm right here. He said not THAT one.",
		"post": ["STREET LAMP \"FELT WATCHED\"", "\"By something with its lights on low,\" says lamp's owner", "No, this paper doesn't know either. The Sheriff has put it down as swamp gas. The lamp's fine."],
		"stops": [
			{"at": "radio", "place": "basement", "hint": "He'll be on the radio. 1280, on the rig, in the basement. It's Thursday. Mother's looking for her bowling shoes.", "got": "There's a HUMAN loose on Vleem. And I'm sitting down.", "talk": [["Norb", "Thursday. Mother's off to bowling, any minute. Then it's just me, and the hum."], ["Norb", "Dad's at the movies. He's not seeing one. He likes the line.", "dad"], ["Norb", "TruthHound to Believer. Come in, Bel..."], [null, "steps"], ["Norb", "...That's not the radio. That's the stairs."]], "story": "he_call"}],
		"at": "cork", "place": "basement", "hint": "Nine miles, and a woo. It goes up on The Board, in the basement.", "talk": [["Norb", "Every Thursday. Nine miles. Tuna. A blinker. And a woo."], ["Norb", "I had ALL of it. I had it in a list. I read it out loud."], ["Norb", "So why didn't I see it?"]],
		"q": ["They'd covered their TRACKS", "I never thought she'd have somewhere to GO", "It was DARK"], "right": 1,
		"wrong": ["There was a groove in the floor. They've been wearing a groove in it since 1989.", "", "It had its lights on. It put its blinker on. For a whole block."],
		"after": [["Norb", "I said, it can't be Mother. She doesn't go woo."], ["Norb", "Thirty four years, I've lived under that woman. She says, \"I'm off, hon.\" And I say, \"Okay.\""], ["Norb", "I'm supposed to be the one who asks questions."], ["Norb", "...I asked her this morning. I said, \"What are you doing today?\" She had to sit down."]],
		"truth": "It never escaped. Somebody left a door open, because it looked sad. And somebody else thought she was sneaking.", "end": "The number on its forehead has gone up by nine again. The Professor says it's a growth spurt."},
]
const SCENE := [
	["he_rope", "Look at the rope", "It's on a hook. By the empty space.", "he_hook"],
	["he_floor", "Look where it was", "There's a very clean rectangle. I know a clean rectangle when I SEE one.", "museumcar"],
	["he_chart", "Look at the Professor's chart", "On the wall. He's been MEASURING it.", "he_chart"],
	["he_guard", "Question the guard", "He's been here all night. He's holding a sandwich. He isn't EATING it.", "@Guard"]]
const SEEN := [
	["he_v1", "Ask the one with two eyes", "By the fountain. He saw it go past.", "@Vleem"],
	["he_v2", "Ask the one with three eyes", "By the snack stall. That's a very good look.", "@Vleem 2"],
	["he_v3", "Ask the one with one eye", "Outside the gift shop. He's waving at everybody.", "@Vleem 3"],
	["he_v4", "Ask Blad", "He's by the bench. He says it's debunked.", "@Blad"]]

var _at := 0


static func box() -> Dictionary: return Extras.box("he")
static func over() -> bool: return int(G.cases.get("escaped", 0)) == -1
static func play(which: String) -> Mini: return EscapedGames.play(which)
static func steps(s_: Story) -> Array: return Escaped.new(s_)._steps()
static func medal(id: String) -> bool: return id == "he_done" and over()


static func about(who: String) -> Array:
	if not over(): return []
	return {"Mom": ["She goes woo. On Thursdays. It's downhill."], "Glorna": ["She's got four hands. She can steer, and wave, and pass the mints."], "Zib": ["He gets carsick at four miles an hour. He says it's the best thing that's ever HAPPENED to him."]}.get(who, [])


# ================================================================ afterwards: Thursdays

static func people(p: Place) -> void:
	if p.key != "home" or G.hero != "Norb" or not over() or G.flags.has("resume") or G.special != "" or p.things.has("he_door"): return
	p.put("he_hook", 18.9, 9.0, 0, {"off": true}, Places.u("he_door", "The rope, on its hook", "It's off. The big doors are open. It must be Thursday.", {"reach": 1.6}))


static func verb(id: String) -> String:
	return "See who's in the car" if id == "he_door" else ""


const RIDES := [
	[["Mom", "Shoes off the seat, Norbert."], ["Norb", "I'm standing out of the ROOF, Mother."], ["Mom", "Then off the headrest, hon."]],
	[["Zib", "Can we go down the hill again?"], ["Glorna", "We've been down it six times, dear."], ["Zib", "Can we, though?"], [null, "horn"], ["Mom", "Hold on to your hats."]],
	[["Norb", "How fast are we going?"], ["Mom", "Fifty one, hon."], ["Norb", "...Woo."]],
	[["Glorna", "I put the good goo in. It's got bits."], ["Mom", "It's purring."], ["Norb", "That's Zib."]],
	[["Zib", "Which one's yours?"], ["Mom", "That one, sweetie. The little blue one. It looks like a mint."], ["Norb", "I can see my HOUSE from here."], ["Mom", "No, you can't, hon."], ["Norb", "I can see where it'd be."]]]


static func use(s_: Story, id: String) -> bool:
	if id != "he_door": return false
	var n := int(box().get("rides", 0))
	box()["rides"] = n + 1
	var g_: Game = s_.g
	g_.lock()
	Sound.play("door")
	await g_.ui.fade(1.0, 0.4)
	Sound.play("horn")
	await s_._case_talk(RIDES[n % RIDES.size()])
	await g_.ui.fade(0.0, 0.5)
	g_.loose()
	g_.bark(["Four and a half miles out. Four and a half back. My ears are cold.", "He was having his sandwich when we came in. He had his back to us. He's very GOOD at it."][n % 2])
	return true


# ================================================================ things

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "he_net": return false
	var c := Color("d8c89a")
	m.cyl(Vector3(0, y - 0.01, 0), 0.29, 0.25, 0.03, c, 15, 0, 20).ball(Vector3(0, y + 0.03, 0), Vector3(0.18, 0.17, 0.2), c, 15).cyl(Vector3(0, y + 0.03, 0), 0.188, 0.184, 0.035, Color("7a5a3a"), 0, 0.05, 18)
	for i in 14: # the net
		var a := i / 14.0 * TAU
		m.bar(Vector3(cos(a) * 0.28, y, sin(a) * 0.28), Vector3(cos(a + 0.2) * 0.25, y - 0.2, sin(a + 0.2) * 0.25), 0.004, Color("e8f0e8"))
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"he_hook": # a brass post, with a hook on it, and a red rope that's been coiled up nicely. With o.off, it's just the way it always is on a Thursday
			m.size = Vector3(0.4, 1.1, 0.4)
			m.cyl(Vector3.ZERO, 0.17, 0.15, 0.04, Color("b8923a"), 0, 0.4, 18).cyl(Vector3(0, 0.04, 0), 0.03, 0.03, 0.92, Color("c8a04a"), 0, 0.4, 12).ball(Vector3(0, 1.0, 0), Vector3(0.06, 0.06, 0.06), Color("d8b05a"), 0, 0.4)
			for i in 12: # round and round
				var a := i / 12.0 * TAU
				var b := (i + 1) / 12.0 * TAU
				for k in 3: m.bar(Vector3(cos(a) * 0.15, 0.68 + sin(a) * 0.17, 0.05 + k * 0.035), Vector3(cos(b) * 0.15, 0.68 + sin(b) * 0.17, 0.05 + k * 0.035), 0.02, Color("a8283a"))
		"he_chart": # how much the Human's grown. It goes up in a very straight line
			m.size = Vector3(2.0, 1.4, 0.1)
			m.box(Vector3(0, 1.6, 0), Vector3(2.0, 1.3, 0.04), Color("e8e0c8")).box(Vector3(0, 2.28, 0), Vector3(2.1, 0.07, 0.07), Color("6a4a3a")).box(Vector3(0, 0.95, 0), Vector3(2.1, 0.07, 0.07), Color("6a4a3a"))
			m.say(Vector3(0, 2.08, 0.03), Vector3.ZERO, "THE HUMAN: GROWTH", 0.13, Color("3a2a3a"))
			for i in 8: m.box(Vector3(-0.77 + i * 0.22, 1.05 + (0.1 + i * 0.1) / 2, 0.025), Vector3(0.14, 0.1 + i * 0.1, 0.02), Color("8a5a4a"))
			m.bar(Vector3(-0.85, 1.2, 0.045), Vector3(0.88, 2.0, 0.045), 0.012, Color("c83a4a"))
		"he_rail": # the lookout, and the sign that's on it
			m.size = Vector3(7.0, 1.2, 0.3)
			for i in 6: m.cyl(Vector3(-3.4 + i * 1.36, 0, 0), 0.07, 0.06, 0.85, Color("9a8ab0"), 0, 0.1, 12)
			for y: float in [0.5, 0.82]: m.bar(Vector3(-3.5, y, 0), Vector3(3.5, y, 0), 0.045, Color("b8a8c8"))
			m.box(Vector3(2.6, 1.32, 0), Vector3(1.7, 0.62, 0.05), Color("4a3a5a"))
			m.say(Vector3(2.6, 1.42, 0.03), Vector3.ZERO, "LOOKOUT.", 0.15, Color("ffe6a0"))
			m.say(Vector3(2.6, 1.2, 0.03), Vector3.ZERO, "PLEASE LOOK OUT.", 0.11, Color("ffe6a0"))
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


## Whether it's in the museum, where it lives. (The room shows and hides its own things, so it goes under the floor.)
func _in(yes: bool) -> void:
	if G.place == "home" and g.place.things.has("museumcar"): g.place.things["museumcar"]["node"].position.y = 0.0 if yes else -30.0


## And wherever else it's got to, with whoever's sticking out of the top.
func _car(x: float, z: float, turn: float, heads: Array) -> void:
	_lose("he_car")
	g.place.put("car", x, z, turn, {"c": "8a5a4a"}, Places.u("he_car", "The Human", "Four wheels. Hard shell. It needs an oil change.", {"reach": 2.6}))
	for i in heads.size():
		var a := deg_to_rad(turn)
		var at := Vector3([-0.4, 0.4, -0.4, 0.4][i], 0, [0.35, 0.35, -0.75, -0.75][i]).rotated(Vector3.UP, a)
		var p := _put(heads[i], x + at.x, z + at.z, turn, "stand")
		p.set_meta("always", true)
		p.position = Vector3(x + at.x, 0.3 if heads[i] == "Norb" else 0.55, z + at.z)


func _museum() -> void:
	_in(false)
	if not g.place.things.has("he_hook"): g.place.put("he_hook", 18.9, 9.0, 0, {}, Places.u("he_hook", "The rope, on its hook", "", {"reach": 1.7}))
	if not g.place.things.has("he_chart"): g.place.put("he_chart", 15.4, 8.12, 0, {}, Places.u("he_chart", "The Professor's chart", "", {"reach": 2.0, "free": true}))


func _tidy() -> void:
	if G.place != "home": return
	for id: String in ["he_hook", "he_chart", "he_car", "he_rail"]: _lose(id)
	_in(true)


# ---------------------------------------------------------------- THURSDAY, EIGHT O'CLOCK

func _call_cast() -> void:
	if G.place == "basement": _nobody()


func _call() -> void:
	g.lock()
	g.norb.position = Vector3(5.4, 0, 3.2)
	g.norb.turn(PI / 2, true)
	g.cam(Vector3(6.6, 0, 4.0), 7.5)
	var z := _put("Zib", 9.8, 6.0, 270)
	g.ui.fade(0.0, 0.7)
	await g.walk(z, Vector3(7.0, 0, 4.2), 4.0)
	g.face(z, g.norb)
	g.face(g.norb, z)
	z.pose = "panic"
	await say("Zib", "Norb! Lock the DOOR! Stay INSIDE! The Human's escaped!")
	z.pose = "stand"
	await say("Norb", "...I'm right HERE, Zib.")
	await say("Zib", "Not you. THE Human. The one in the museum.")
	await say("Norb", "There's another one?")
	await say("Zib", "It's five yards long. It's got a hard shell, and its eyes light up. It went down Mild Street. It was doing forty.")
	g.hush()
	await g.wait(0.8)
	await say("Norb", "Zib. That isn't a human. That's a station wagon.")
	await say("Zib", "The plaque says...")
	await say("Norb", "That's my MOTHER'S station wagon. You people took it in 1989. By mistake.")
	await say("Zib", "...")
	await say("Zib", "It's LOOSE, Norb.")
	await say("Norb", "They don't GET loose. Somebody got in it, and turned the key. That's not an escape. That's a heist.")
	await say("Norb", "MOTHER! THEY'VE STOLEN YOUR... No. It's Thursday. She's at bowling. With yours.")
	await say("Zib", "Mine said it was coffee.")
	await say("Norb", "They've got a machine there, Zib.")
	await say("Zib", "Then they're both out there! With that thing on the LOOSE!")
	await say("Norb", "Then there's no time to lose. Get me into that museum.")
	g.hush()
	g.cam_back()
	g.loose()
	s.done.call_deferred("he_called")


# ---------------------------------------------------------------- THE SCENE

func _scene_cast() -> void:
	if G.place != "home": return
	_nobody()
	_museum()
	_put(GLOOB, 16.6, 12.4, 90)
	_put("Zib", 14.2, 13.6, 60)
	_put("Guard", 20.4, 16.4, 200, "hold")


func _scene_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.9)
	g.cam(Vector3(16.8, 0, 13.4), 8.5)
	await g.wait(1.0)
	if not G.did("he_rope"):
		await say(GLOOB, "Nobody panic! Remember, it's more frightened of us than we are of... Good heavens. There's ANOTHER one.")
		await say("Zib", "It's all right, Professor. This is a SOFT one.")
		await say(GLOOB, "Is it safe?")
		await say("Norb", "I'm an expert. I've been a human for thirty four years.")
		await say(GLOOB, "I've been studying this one since they CAUGHT it. And it has never so much as blinked.")
		await say("Norb", "It's got four BLINKERS. Nobody touch anything. This is a crime scene.")
	g.hush()
	g.cam_back()
	g.loose()


func _scene(id: String) -> void:
	s.done(id)
	if SCENE.all(func(q: Array) -> bool: return G.did(q[0])): await _sum()


func _rope() -> void:
	if G.did("he_rope"):
		_again(["It's a very neat coil. That's somebody who's had to put away a lot of vacuum cords.", "Don't TOUCH it. ...I touched it."])
		return
	await talk([["Norb", "The rope that goes around it. It hasn't been cut. It's been taken off, and coiled up, and hung on a hook."], ["Zib", "So it's a tidy thief."], ["Norb", "Nobody puts the rope back, Zib. Not if they're only coming once."]])
	await _scene("he_rope")


func _floor() -> void:
	if G.did("he_floor"):
		_again(["It's two grooves. You could play a RECORD on that floor.", "It smells like lemon down here. And tuna. Museums always do."])
		return
	await talk([["Norb", "A clean rectangle. And tire marks, going out by the big doors."], ["Zib", "It's FEET marks."], ["Norb", "...They go out by the doors. And they come back. And they go out. There's a GROOVE, Zib. It's worn a groove in the tile."], ["Zib", "It's been pacing. Oh, the poor thing."]])
	await _scene("he_floor")


func _chart() -> void:
	if G.did("he_chart"):
		_again(["It's a very good chart. It's just a chart of something else.", "\"Projected to reach the ceiling by 2140.\""])
		return
	await talk([[GLOOB, "Ah! My life's work. Every year I look in through its forehead, and I write down the number. It's growing."], ["Norb", "That's not how big it is. That's the ODOMETER. That's how far it's been."], [GLOOB, "It hasn't been anywhere. It's an exhibit."],
		["Norb", "It goes up by four hundred and sixty eight a year. That's nine miles a week. It's exactly nine miles. EVERY week."], [GLOOB, "...I thought it was a very steady eater."]])
	await _scene("he_chart")


func _guard() -> void:
	if G.did("he_guard"):
		_again(["He's put half the sandwich down by the clean rectangle. In case it comes back hungry.", "He's looking at the doors. He's not even pretending not to."])
		return
	var w: Person = g.place.folk["Guard"]
	g.face(w, g.norb)
	await talk([["Norb", "When did you last see it?"], ["Guard", "Half past seven. It was at rest."], ["Norb", "And at eight?"], ["Guard", "...I went and had my sandwich."], ["Norb", "And who else knows when you have your sandwich?"], ["Guard", "Nobody. It's only Thursdays."],
		["Norb", "How long does it take you, to eat a sandwich?"], ["Guard", "About an hour and a half."]])
	var i := await pick("he_ask", ["\"What's IN it?\"", "\"You're sweating.\"", "\"You LIKED it, didn't you?\""])
	await talk([[["Guard", "Cheese."], ["Norb", "That's a ten minute sandwich."], ["Guard", "I'm a slow chewer, sir."]], [["Guard", "It's a warm museum."], ["Norb", "I can see my breath."]], [["Guard", "..."], ["Guard", "It's got a kind face."]]][i])
	await talk([["Guard", "Sir? When they catch it. They won't use the BIG nets, will they?"]])
	await _scene("he_guard")


func _sum() -> void:
	g.lock()
	await g.wait(0.4)
	var z: Person = g.place.folk.get("Zib")
	if z: g.face(z, g.norb)
	await say("Norb", "Right. It goes out every Thursday. It goes nine miles. It comes back, and somebody hangs up the rope. It's been going on since 1989.")
	await say("Zib", "And tonight it didn't come back.")
	await say("Norb", "Tonight something went wrong.")
	g.hush()
	g.loose()
	var i := await pick("he_who", ["\"It's the guard. He's sweating.\"", "\"It's the Professor. He wants it for himself.\"", "\"It's a master criminal. With a very short route.\""])
	await talk([[["Zib", "He's put his sandwich down for it, Norb."], ["Norb", "That's either guilt or bait."]], [["Zib", "He can't drive. He got stuck in the revolving door."], ["Norb", "That's just what he'd WANT us to have seen."]], [["Zib", "Nine miles isn't very far."], ["Norb", "That's how you know he's a master."]]][i])
	await talk([["Norb", "There's always somebody who saw something. Where's everybody gone?"], ["Zib", "They're in the plaza. They've got nets."]])
	s.done("he_scened")


# ---------------------------------------------------------------- WHAT EVERYBODY SAW

func _seen_cast() -> void:
	if G.place != "home": return
	_nobody()
	_in(false)
	_put("Vleem", 37.4, 27.4, 60)
	_put("Vleem 2", 34.6, 23.6, 20)
	_put("Vleem 3", 33.6, 36.0, 40)
	_put("Blad", 45.0, 33.6, 330, "arms")
	_put("Zib", 38.8, 33.2, 200)


func _seen_run() -> void:
	g.lock()
	g.ui.fade(0.0, 0.8)
	await g.wait(0.9)
	if not G.did("he_v1") and not G.did("he_v2") and not G.did("he_v3") and not G.did("he_v4"):
		await say(GLOOB + ", megaphone", "STAY IN YOUR HOMES. IF THE HUMAN APPROACHES YOU, MAKE YOURSELF LOOK LARGE, AND ASK IT ABOUT PARKING.")
		await say("Norb", "...That would actually work.")
	g.hush()
	g.loose()


func _saw(id: String, lines: Array) -> void:
	await talk(lines)
	s.done(id)
	if SEEN.all(func(q: Array) -> bool: return G.did(q[0])): await _add()


func _v1() -> void:
	if G.did("he_v1"):
		_again(["He's doing the noise for other people now. He's charging for it.", "\"Wooooo.\" It's getting better every time."])
		return
	await _saw("he_v1", [["Vleem", "It HOWLED at me."], ["Norb", "What did it sound like?"], ["Vleem", "It went, \"Wooooooo!\""], ["Norb", "One howl, or two?"], ["Vleem", "Two. One of them was a little out of tune."]])


func _v2() -> void:
	if G.did("he_v2"):
		_again(["It's getting drawn, for the police. It's been given a lovely smile.", "Two heads. On top. I've written that down twice."])
		return
	await _saw("he_v2", [["Vleem 2", "It's got two HEADS! They're on the TOP! They were laughing!"], ["Norb", "Laughing at what?"], ["Vleem 2", "At a CONE! It knocked over a cone! And then it stopped, and it put the cone back UP!"]])


func _v3() -> void:
	if G.did("he_v3"):
		_again(["He's still waving. I waved back. Now I'm involved.", "He's picked out a ring. It's a gasket."])
		return
	await _saw("he_v3", [["Vleem 3", "IT WAVED AT ME. I WAVED BACK. I THINK WE'RE ENGAGED."], ["Norb", "What did it wave with?"], ["Vleem 3", "A HAND. THEN ANOTHER HAND. THEN TWO MORE. IT WAS VERY FRIENDLY."], ["Vleem 3", "IT SMELLED LIKE TUNA."]])


func _v4() -> void:
	if G.did("he_v4"):
		_again(["\"Two people in a suit.\" He's got a booth for it already.", "He's never been right yet. I checked."])
		return
	await _saw("he_v4", [["Blad", "Debunked. It's not a human. It's two people, sitting in a big METAL thing."], ["Norb", "That's the most ridiculous thing I've ever..."], ["Norb", "What sort of people?"], ["Blad", "How would I know? They had their backs to me. They were singing."]])


func _add() -> void:
	await talk([["Norb", "So. It goes woo. In two parts. It's got four hands. It smells like tuna. It laughs at cones, and it says SORRY to them."], ["Zib", "Norb."], ["Norb", "What?"], ["Zib", "My mother makes tuna."], ["Norb", "...EVERYBODY'S mother makes tuna, Zib."]])
	var i := await pick("he_guess", ["\"It's teenagers.\"", "\"It's a cry for help.\"", "\"...You don't think it's...\""])
	await talk([[["Zib", "Do teenagers put the cone back?"], ["Norb", "The really DANGEROUS ones do."]], [["Zib", "It sounded like it was having a nice time."], ["Norb", "That's how you know it's serious."]], [["Zib", "What?"], ["Norb", "No. She's got two hundred and fourteen miles on that car. She doesn't GO anywhere. And she's never said woo in her life."], ["Zib", "Mine said \"whee\" once. She was falling off a chair."], ["Norb", "There you go, then. It's NOT them."]]][i])
	await talk([["Norb", "It went east. Get behind me, Zib. I'm going to TRACK it."]])
	s.done("he_asked")


# ---------------------------------------------------------------- THE LOOKOUT

const LOOK := Vector3(61.6, 0, 52.4)


func _look_cast() -> void:
	if G.place != "home": return
	_nobody()
	_in(false)
	if not g.place.things.has("he_rail"): g.place.put("he_rail", LOOK.x, 55.6, 0, {}, {"id": "he_rail", "free": true})
	_car(LOOK.x, LOOK.z, 0, ["Glorna", "Mom"])
	_put("Zib", LOOK.x - 6.4, 47.6, 60)


func _look_run() -> void:
	g.lock()
	await g.ui.fade(1.0, 0.0)
	g.norb.position = Vector3(LOOK.x - 5.2, 0, 48.2)
	g.norb.turn(PI / 4, true)
	g.loose()
	var k := await g.play(EscapedGames.play("which"))
	g.lock()
	g.cam(Vector3(LOOK.x - 1.6, 0, LOOK.z - 1.4), 8.5)
	await g.ui.fade(0.0, 1.0)
	await say("Norb", "(There it is. The Human. In the wild.)" if k > 0.8 else "(There it is. We've been past that same lamp four times. But there it is.)")
	await say("Zib", "(It's looking at the view.)")
	await say("Norb", "(Two heads. On top. Just like they said. One of them's got...)")
	g.hush()
	await g.wait(0.9)
	await say("Norb", "(...One of them's got curlers.)")
	await say("Zib", "(The other one's got my mother's hair.)")
	var m: Person = g.place.folk["Mom"]
	var gl: Person = g.place.folk["Glorna"]
	m.pose = "cheer"
	gl.pose = "cheer"
	await say("Mom", "WOOOOO!")
	await say("Glorna", "Woo!")
	m.pose = "stand"
	gl.pose = "stand"
	g.hush()
	await g.wait(1.2)
	await say("Norb", "MOTHER?!")
	Sound.play("horn")
	g.face(m, g.norb)
	g.face(gl, g.norb)
	await say("Mom", "...Hello, hon.")
	await say("Glorna", "We were bowling.")
	await say("Mom", "That's right. We were bowling, hon.")
	await say("Norb", "In a car? On a cliff?")
	await say("Mom", "...It's a very wide lane.")
	g.hush()
	await g.walk(g.norb, Vector3(LOOK.x - 2.3, 0, LOOK.z - 0.4), 2.4)
	await g.walk(g.place.folk["Zib"], Vector3(LOOK.x - 2.7, 0, LOOK.z - 1.9), 2.6)
	g.face(g.norb, m)
	g.face(g.place.folk["Zib"], gl)
	await say("Norb", "Every Thursday! First you said it was bowling. Then you said it was coffee. Then it was bowling again.")
	await say("Mom", "It is, hon. We've got a thermos.")
	await say("Norb", "Since when?")
	await say("Glorna", "We only went to look at it. In 1989. She missed it. And the big doors were open, and that nice guard had gone for his sandwich.")
	await say("Mom", "It's four and a half miles, out to here. And then it's four and a half back. We've never once been late.")
	await say("Glorna", "I got the wrong goo tonight. I didn't read the can. It's decaf.")
	g.hush()
	g.loose()
	var i := await pick("he_why", ["\"Why didn't you TELL me?\"", "\"You were doing forty.\"", "\"You went WOO.\""])
	g.lock()
	match i:
		0:
			await say("Mom", "You'd have worried, hon.")
			await say("Norb", "I'd have worried a lot.")
			await say("Mom", "You'd have made me a chart.")
			await say("Norb", "...It would've been a GOOD chart.")
		1:
			await say("Mom", "Fifty, down by the goo plant. Don't tell %s." % ("your father" if dad_home() else "Dale"))
			await say("Norb", "You drive at NINETEEN!")
			await say("Mom", "I do when you're in it, sweetheart.")
		2:
			await say("Mom", "Well, you have to, hon. It's downhill.")
			await say("Norb", "I've known you for thirty four years. You don't go \"woo\".")
			await say("Mom", "You never asked, sweetheart.")
	await say("Norb", "Hang on. You were both out of the roof. Who was driving?")
	await say("Glorna", "I've got four hands, dear.")
	g.hush()
	await g.wait(0.8)
	Sound.play("alert")
	await say(GLOOB + ", megaphone", "ATTENTION, HUMAN! WE KNOW YOU'RE UP THERE! COME OUT WITH YOUR WHEELS UP!")
	await say("Zib", "It's all of them. It's the nets.")
	await say("Glorna", "Oh, Barbara. If they find out it's only a car, they'll put it out for the trash.")
	await say("Mom", "...Well. We had a good run, hon.")
	g.hush()
	await g.wait(1.0)
	await say("Norb", "No.")
	await say("Norb", "They think it's an animal. So it's going to go home like one. Get DOWN, both of you. Under the dashboard.")
	await say("Norb", "Mother. When I put my hand up, do the wipers.")
	await say("Mom", "What's it going to run on, hon?")
	Sound.play("fizz")
	await say("Norb", "I've got a can of Mountain Fizz. It's for emergencies.")
	g.hush()
	Sound.play("whir")
	g.stage.shake = 0.35
	await g.wait(0.6)
	await say("Zib", "It's shaking!")
	await say("Norb", "That's how you know it's working.")
	g.hush()
	await g.ui.fade(1.0, 0.6)
	g.cam_back()
	g.loose()
	s.done.call_deferred("he_found")


# ---------------------------------------------------------------- HOME, BOY

func _walk_cast() -> void:
	if G.place != "home": return
	_nobody()
	_museum()
	if G.did("he_walked"):
		_in(true)
		return
	_put("Guard", 18.2, 12.6, 90, "stand")


func _walk_run() -> void:
	g.lock()
	await g.ui.fade(1.0, 0.0)
	g.loose()
	var k := await g.play(EscapedGames.play("easy"))
	g.lock()
	_in(true)
	g.norb.position = Vector3(20.2, 0, 15.0)
	g.norb.turn(PI * 0.8, true)
	_put("Zib", 19.2, 15.6, 160)
	var p := _put(GLOOB, 15.2, 13.0, 90, "cheer")
	var v := _put("Vleem 2", 14.2, 14.8, 90, "cheer")
	var w: Person = g.place.folk["Guard"]
	g.cam(Vector3(18.6, 0, 13.8), 8.5)
	await g.ui.fade(0.0, 1.0)
	Sound.play("cheer")
	await say(GLOOB, "Extraordinary! It CRIED! It winked at my WIFE!" if k > 0.6 else "Extraordinary! It honked at a baby! It's a wild ANIMAL!")
	await say("Vleem 2", "He held out his HAND, and it just followed him!")
	await say(GLOOB, "How did you DO it?")
	await say("Norb", "You've got to let it think it's ITS idea.")
	await say(GLOOB, "I must write this down. Everybody out. It needs its rest.")
	g.hush()
	g.walk(v, Vector3(14.4, 0, 19.6), 2.2)
	await g.walk(p, Vector3(15.2, 0, 19.4), 2.0)
	for n: String in [GLOOB, "Vleem 2"]: g.place.drop(n)
	Sound.play("door")
	await g.wait(0.8)
	g.cam(Vector3(20.0, 0, 13.4), 7.0)
	Sound.music("silent")
	await g.walk(w, Vector3(19.6, 0, 12.4), 1.2)
	g.face(w, g.place.things["museumcar"]["node"])
	await say("Guard", "There you are.")
	await say("Guard", "You've never been out past nine. I didn't know WHAT to think.")
	g.hush()
	await g.wait(0.9)
	await say("Norb", "...You knew?")
	g.face(w, g.norb)
	await say("Guard", "I shouldn't have done it, sir. I leave the big doors open. On Thursdays. And I go and have a sandwich.")
	await say("Guard", "They'd only just got it. It was sitting there, looking at that wall. I thought, that's no kind of life.")
	await say("Guard", "So I left the doors. And I had my back to it. And I heard it go.")
	g.hush()
	await g.wait(1.0)
	await say("Guard", "And when I turned around, it had come back. It had mud on its feet. And it was warm.")
	await say("Guard", "It could've gone anywhere, sir. It always came home.")
	g.hush()
	await g.wait(1.2)
	await say("Norb", "(He doesn't know there's anybody IN it.)")
	await say("Zib", "(DON'T tell him.)")
	g.face(w, g.place.things["museumcar"]["node"])
	await say("Guard", "I know it's only an exhibit. But I always say goodnight to it.")
	await say("Guard", "Goodnight, human.")
	g.hush()
	await g.wait(1.6)
	Sound.play("beepbeep", -8.0)
	await g.wait(1.4)
	await say("Guard", "...")
	await say("Guard", "It's never said it BACK before.")
	g.hush()
	await g.walk(w, Vector3(16.0, 0, 18.6), 1.2)
	g.place.drop("Guard")
	await g.wait(0.8)
	var m := _put("Mom", 20.3, 12.9, 250)
	var gl := _put("Glorna", 19.9, 10.6, 290)
	g.face(g.norb, m)
	await say("Mom", "...Has anybody got a napkin?")
	await say("Glorna", "I used to hold my breath. Going past him. Every single week.")
	await say("Mom", "We thought we were sneaking.")
	g.hush()
	await g.wait(0.8)
	await say("Norb", "It's YOUR car, Mother. You could just ask for it back.")
	g.face(m, g.norb)
	await say("Mom", "And who'd he say goodnight to?")
	g.face(gl, m)
	g.hush()
	await g.wait(1.6)
	await say("Norb", "...What time does he have his sandwich?")
	g.hush()
	await g.ui.fade(1.0, 0.9)
	g.cam_back()
	g.loose()
	s.done.call_deferred("he_walked")


# ---------------------------------------------------------------- NEXT THURSDAY

func _ride_cast() -> void:
	if G.place != "home": return
	_nobody()
	_tidy()
	_in(false)
	_put("Guard", 28.4, 24.0, 180, "hold")
	_put(GLOOB, 30.2, 25.4, 90)


func _ride_run() -> void:
	g.lock()
	g.norb.visible = false
	g.norb.position = Vector3(27.0, 0, 34.0)
	var w: Person = g.place.folk["Guard"]
	var p: Person = g.place.folk[GLOOB]
	g.cam(Vector3(31.0, 0, 26.0), 9.0)
	g.ui.fade(0.0, 0.9)
	await g.wait(1.0)
	await say(GLOOB, "I've finished the new plaque. \"THE HUMAN. Four wheels, hard shell. Comes when it's called.\"")
	await say("Guard", "That's very good, sir.")
	await say(GLOOB, "I kept the last part. It's the only bit that nobody's ever argued with.")
	g.hush()
	Sound.play("horn")
	var from := Vector3(19.0, 0, 28.6)
	_car(from.x, from.z, 90, ["Glorna", "Mom", "Zib", "Norb"])
	var car: Node3D = g.place.things["he_car"]["node"]
	var riders: Array = ["Glorna", "Mom", "Zib", "Norb"].map(func(n: String) -> Person: return g.place.folk[n])
	var goes := func(x: float) -> void:
		if not is_instance_valid(car) or not riders.all(is_instance_valid): return # he has gone somewhere else meanwhile
		car.position.x = x
		for i in 4: riders[i].position.x = x + [0.35, 0.35, -0.75, -0.75][i]
	var t := g.create_tween()
	t.tween_method(goes, from.x, 32.6, 2.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	await t.finished
	g.face(p, car)
	await say(GLOOB, "Guard! It's OUT! It's out AGAIN!")
	await say("Guard", "I can't see it from here, sir. I'm having my sandwich.")
	await say(GLOOB, "There's something on TOP of it! There's four of them!")
	await say("Guard", "...Are they soft, sir?")
	g.hush()
	await g.wait(0.8)
	await say(GLOOB, "\"Smaller, soft parasites are often found inside.\"")
	await say(GLOOB, "They look so happy.")
	g.hush()
	await g.wait(0.6)
	await say("Mom", "Ready, hon? It's downhill from here.")
	await say("Norb", "...Woo.")
	await say("Mom", "You've got to MEAN it, sweetheart.")
	g.hush()
	for q: Person in riders: q.pose = "cheer"
	Sound.play("beepbeep")
	t = g.create_tween()
	t.tween_method(goes, 32.6, 47.0, 2.4).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await g.wait(0.9)
	await say("Norb", "WOOOOOOOO!")
	g.hush()
	await g.ui.fade(1.0, 0.8)
	t.kill()
	if not g.robot: await g.ui.title("THE HUMAN, AT PLAY", "Four And A Half Miles Out. Four And A Half Back.", 3.2)
	for n: String in ["Glorna", "Mom", "Zib", "Norb"]: g.place.drop(n)
	_lose("he_car")
	g.norb.visible = true
	g.cam_back()
	g.loose()
	s.done.call_deferred("he_rode")


# ================================================================ the steps

func _steps() -> Array:
	var l := [
		{"id": "he_call", "place": "basement", "spot": "room", "turn": 90.0, "hour": 20.0, "goal": "", "sub": "", "need": ["he_called"], "title": ["THURSDAY. EIGHT O'CLOCK.", "Everybody's Out"], "cast": _call_cast, "run": _call, "after": func() -> void: await g.ui.fade(1.0, 0.6)},
		{"id": "he_scene", "place": "home", "spot": "museum", "turn": 180.0, "hour": 20.5, "title": ["THE MUSEUM OF MAN. HALF PAST EIGHT.", "Four Wheels, Hard Shell"], "goal": SCENE[0][1], "sub": SCENE[0][2], "goals": SCENE, "need": ["he_scened"], "at": func() -> String: return _next(SCENE), "cast": _scene_cast, "run": _scene_run,
			"on": {"he_hook": _rope, "museumcar": _floor, "he_chart": _chart, "@Guard": _guard,
				"@Zib": func() -> void: await talk([["Zib", "I used to come and look at it. After school. I thought it looked lonely."]]),
				"@" + GLOOB: func() -> void: await talk([[GLOOB, "Don't tell me what it eats. I've got a chapter on what it eats."]])},
			"verbs": {"he_hook": "Look at the rope", "museumcar": "Look where it was", "he_chart": "Look at the chart"}, "after": func() -> void: await g.ui.fade(1.0, 0.6)},
		{"id": "he_seen", "place": "home", "spot": "plaza", "turn": 180.0, "hour": 21.0, "title": ["THE PLAZA. NINE O'CLOCK.", "Make Yourself Look Large"], "goal": SEEN[0][1], "sub": SEEN[0][2], "goals": SEEN, "need": ["he_asked"], "at": func() -> String: return _next(SEEN), "cast": _seen_cast, "run": _seen_run,
			"on": {"@Vleem": _v1, "@Vleem 2": _v2, "@Vleem 3": _v3, "@Blad": _v4, "@Zib": func() -> void: await talk([["Zib", "Mother's going to be so worried. She hates LOUD things."]])}, "after": func() -> void: await g.ui.fade(1.0, 0.6)},
		{"id": "he_look", "place": "home", "spot": Vector3(56.4, 0, 48.2), "turn": 45.0, "hour": 22.0, "goal": "", "sub": "", "need": ["he_found"], "cast": _look_cast, "run": _look_run},
		{"id": "he_walk", "place": "home", "spot": "museum", "turn": 140.0, "hour": 23.0, "goal": "", "sub": "", "need": ["he_walked"], "cast": _walk_cast, "run": _walk_run},
		{"id": "he_ride", "place": "home", "spot": "plaza", "turn": 0.0, "hour": 20.0, "title": ["NEXT THURSDAY. EIGHT O'CLOCK.", "Sandwich"], "goal": "", "sub": "", "need": ["he_rode"], "cast": _ride_cast, "run": _ride_run, "after": func() -> void:
			_tidy()
			s.come_back()}]
	for q: Dictionary in l: q.merge({"aside": true, "no_cases": true, "mom_away": true})
	return l


# ================================================================ a test

static func robot(g_: Game) -> void:
	for l: Array in RIDES:
		for q: Array in l: if String(q[1]).length() > 175: push_error("ROBOT FAILED too long: " + q[1])
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.flags["party"] = true
	await g_.go("home", "museum")
	g_.story.people("home")
	if not g_.place.things.has("he_door"): push_error("ROBOT FAILED: it isn't Thursday")
	for i in RIDES.size() + 1: if not await use(g_.story, "he_door"): push_error("ROBOT FAILED: nobody's in the car")
	if not medal("he_done"): push_error("ROBOT FAILED: there's nobody soft in it")
