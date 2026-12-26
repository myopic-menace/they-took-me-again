class_name BigDays
extends RefCounted
## Kiran's van. It goes to other people's weekends. The first is the Realm: forty grown adults in a field, hitting each other with foam.
## It runs from the case "realm", from chapter two on. Afterwards the van's parked at Circuit Barn, and he can go back as often as he likes.

const ASIDES := ["bd"]
const REALM := "bd_realm"
const NAMES := {"King Randall": "ffd86a", "Sir Brenda": "ff9a8a", "Wizard Keith": "b8a0ff", "Goblin Phil": "a0d880", "Lady Maureen": "f0b8d8", "Greg": "a8c8d8"}
const LOOKS := {
	"King Randall": {"skin": "e0b090", "hair": "c8c0b8", "beard": "full", "dress": "a83a4a", "coat": "a83a4a", "hat": "crown", "belly": 0.5, "glasses": "3a3a44", "hair_style": "messy", "tall": 1.03},
	"Sir Brenda": {"skin": "a86848", "hair": "8a4a2a", "hair_style": "waves", "top": "a8b0b8", "legs": "8a929a", "print": "a83a32", "belly": 0.4, "tall": 1.08},
	"Wizard Keith": {"skin": "e6c0a8", "hair": "e8e4dc", "beard": "full", "dress": "4a3a8a", "coat": "4a3a8a", "hat": "wizard", "glasses": "c8a040", "tall": 0.96},
	"Goblin Phil": {"skin": "78a43c", "hair": "2c2e24", "hair_style": "tufts", "top": "6a4a32", "legs": "4a3a2a", "tie": "a83a32", "glasses": "2a2a2a", "belly": 0.4, "ears": true, "tall": 0.92},
	"Lady Maureen": {"skin": "7a5038", "hair": "c8c4c0", "hair_style": "bun", "dress": "7a5aa8", "hat": "bd_hennin", "tall": 0.95},
	"Greg": {"skin": "e0b090", "hair": "5a4030", "top": "9ab0b8", "legs": "7a8a92", "tall": 1.0},
}
const PLACES := {REALM: {"door": "gate", "zoom": 14.0, "clock": "THE REALM. PARKING UNTIL 5", "notes": [[28, 39, "The gate"], [28, 7, "The castle. It's pallets"], [44, 18, "The ring"], [11, 16, "The lists"], [12, 31, "Ye soup"], [28, 20, "The battle"]]}}
const MEDALS := {"bd_death": ["Best Death", "It's a little gold man, lying down.", "Die well, in the Realm."], "bd_bridge": ["None Shall Pass", "Nobody passed. One of them went around.", "Hold the bridge in the Realm against eight in a row."], "bd_squire": ["Sworn Sword", "It's a foam one. I've sworn it's a REAL one.", "Beat all five in the ring."]}
const CASES := [
	{"id": "realm", "from": 2, "sticker": "cow", "post": ["BATTLE ENDS", "First casualty in eleven years", "The war in Upper Field is over. It began over a parking space. \"Somebody finally fell down,\" said the King, a dentist. \"It was beautiful. He went on for about four minutes.\" The field will be returned to the cows on Monday."], "title": "The Battle Of Upper Field", "lead": "There's been a WAR on, north of town. Every other weekend. For eleven years. And nobody's been hurt, and nobody's won. They stop for lunch. What kind of war's got a lunch?",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran's got a van and a cape. He's at Circuit Barn.", "talk": [["Norb", "Why's there a cape on the photocopier?"], ["Kiran", "It's the Realm this weekend. It's like, we've got a field. We've got a king and everything."], ["Norb", "Who VOTED for him?"], ["Kiran", "He's got the van insurance. Do you want to come? We're one short."], ["Norb", "One WHAT short?"], ["Kiran", "So, everybody wants to be a knight."], ["Norb", "I'll be a knight."], ["Kiran", "We need a peasant, man."], ["Norb", "..."], ["Norb", "I'll go. As an observer. In a peasant's clothing."]], "story": "bd_muster"}],
		"at": "pc", "place": "basement", "hint": "Write it up, on the computer. I've got grass in my hat.", "talk": [["Norb", "Eleven years. Forty people. Four hundred thousand hits. Not one single death."], ["Norb", "So how come it took a peasant to END it?"]],
		"q": ["The swords were SOFT", "The King was keeping it going, for the PARKING", "Nobody'd ever said \"you got me\""], "right": 2,
		"wrong": ["Of course they were soft. That's not a secret. It says \"SOFT\" on them.", "He's a dentist. He's got his OWN parking.", ""],
		"after": [["Norb", "They'd all got a reason. \"I blocked it.\" \"I'm magic.\" \"That was my cloak.\" Forty people, all of them winning."], ["Norb", "And I know how that is. I've won every argument I've ever had. I was usually in the room by myself, by the end."], ["Norb", "And then she got me. Right in the turnip. And I just said so."], ["Norb", "..."], ["Norb", "They clapped. I lost, and they clapped. Nobody ever tells you that's one of the options."]],
		"truth": "You can block every single thing anybody ever swings at you. It takes eleven years, and you don't get lunch. Or you can say \"that got me\", and fall over, and somebody helps you up.", "end": "The Realm's got a charter. It's a lease. \"ONE FIELD, ALTERNATE WEEKENDS, FOR ONE TURNIP A YEAR.\" Signed 1991. \"N.P.\""},
]
const JOB := [["bd_l1", "Be a peasant: tell the King", "It's on the card. \"RAIN'S COMING.\" That's all I say. I've been practicing.", "@King Randall"], ["bd_l2", "Be a peasant: tell the Wizard", "He's throwing tennis balls at a tree.", "@Wizard Keith"], ["bd_l3", "Be a peasant: tell the Goblin", "He's green. He's got a calculator.", "@Goblin Phil"]]
const TRIALS := [["bd_t1", "Get noticed: fight the Goblin", "He's in the ring. He says he can fit me in at two fifteen.", "@Goblin Phil"], ["bd_t2", "Get noticed: ride in the lists", "There's a mop, and there's a broom. The cow said no.", "bd_lists"], ["bd_t3", "Get noticed: take the King his soup", "It's right across the battle. It's very full.", "bd_soup"]]
## The ring: who, how fast, how often they fake it, how many to win, what they say before and after.
const RING := [
	["Goblin Phil", 0.86, 0.0, 4, "I can give you ten minutes. Then I've got a call.", "I'll put that down as a loss. I like losses."],
	["Greg", 0.98, 0.12, 4, "You can't see me. My hand's on my head.", "How did you know?"],
	["Wizard Keith", 1.08, 0.2, 5, "I cast \"SWORD\".", "I'm out of spells, son. And breath."],
	["King Randall", 1.2, 0.28, 5, "Rinse. Then we'll begin.", "You've been flossing."],
	["Sir Brenda", 1.34, 0.36, 6, "Eleven years, I've been waiting for somebody to try.", "Now THAT got me."]]
## Who comes over the bridge, after that. They only have to be hit twice. Then there's another one.
const BRIDGE := [
	["A Peasant", "I've got turnips to deliver."], ["The Other Peasant", "Did he get past? He's got my turnips."],
	["A Tax Collector", "It's four percent. It's only FOUR PERCENT."], ["Somebody's Dad", "I'm just looking for the bathroom."],
	["The Bard", "I'll be doing this in song."], ["The Front Of A Horse", "We're a horse."], ["The Back Of A Horse", "He went without me."],
	["The King's Accountant", "This bridge has never made a penny."], ["A Dragon", "Roar. Watch the wing. It's rented."],
	["A Man Selling Swords", "Take that. Now, how did it feel? Fourteen dollars."], ["Three Goblins, One Coat", "We are one tall man."],
	["Death", "It's Gary. From the parking."]]
const TALK := {
	"King Randall": [[["King Randall", "Hark! And when did you last have a cleaning?"], ["Norb", "I'm a peasant."], ["King Randall", "So, never."]], [["King Randall", "Heavy lies the crown. Porcelain lies better. I can do you a deal."]]],
	"Sir Brenda": [[["Sir Brenda", "I drive the number nineteen. Forty kids. This is how I relax."]], [["Sir Brenda", "I've never been knocked down. I don't mean here. I mean generally. I'm a big fella. People go around."], ["Norb", "Is that good?"], ["Sir Brenda", "It gets samey."]]],
	"Wizard Keith": [[["Wizard Keith", "LIGHTNING!"], [null, "pop"], ["Norb", "That's a tennis ball."], ["Wizard Keith", "It's a tennis ball if you don't believe."]], [["Wizard Keith", "I retired from the post office. Now I throw things at people and they thank me."]]],
	"Goblin Phil": [[["Goblin Phil", "Twelve of us are goblins. We're all from the same firm. It's a team building thing."], ["Norb", "And has it built a team?"], ["Goblin Phil", "We bit a client."]], [["Goblin Phil", "The paint's deductible."]]],
	"Lady Maureen": [[["Lady Maureen", "Peasant Three. You're standing in the moat."], ["Norb", "It's grass."], ["Lady Maureen", "It's a very dry moat."]], [["Lady Maureen", "Parking's a quest. Did you validate your quest?"]]],
	"Greg": [[["Greg", "You can't see me."], ["Norb", "Your hand's on your head."], ["Greg", "That's how you know."]], [["Greg", "I've been invisible since Saturday morning. Could you scratch my nose?"], ["Norb", "...Where IS it?"]]],
	"Kiran": [[["Kiran", "I'm the bard. I've got, like, one song."], ["Norb", "Is it good?"], ["Kiran", "It's the hold music from work."]]],
	"Regular Steve": [[["Regular Steve", "I AM A HUMAN KNIGHT. I HAVE MADE MY ARMOR FROM THE PAPER YOU ARE ALL BORN IN."], ["Norb", "That's CARDBOARD, Steve."], ["Regular Steve", "AH. YES. I ALSO WAS BORN IN CARDBOARD."]]]}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("bigdays")
static func medal(id: String) -> bool: return box().get("died", false) if id == "bd_death" else int(box().get("bridge", 0)) >= 8 if id == "bd_bridge" else id == "bd_squire" and int(box().get("ring", 0)) >= RING.size()
static func by(gentle: float, regular: float) -> float: return ConGames.by(gentle, regular)
static func steps(st: Story) -> Array: return BigDays.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
static func play(which: String, o := {}) -> Mini: return {"duel": Duel, "joust": Joust, "soup": Soup, "death": Death}[which].new(o)


func say(who: String, words: String) -> void: await s.say(who, words)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)


func ask(l: Array, first := 0) -> int:
	g.lock()
	s.right = first
	var i := await g.ask(l, first)
	s.right = -1
	g.hush()
	g.loose()
	return i


# ================================================================ Upper Field

static func place(key: String, p: Place) -> void:
	if key != REALM: return
	p.size_up(REALM, 56, 44, Color("5c7a3a"), 6)
	p.tune = "fair"
	p.ground(26, 12, 4, 30, Color("9a8460"), 7)
	p.ground(18, 13, 20, 14, Color("7a7a42"), 6)
	p.ground(0, 40, 56, 4, Color("8a7a5c"), 7)
	p.spots = {"gate": Vector3(28.0, 0, 37.6), "castle": Vector3(28.0, 0, 11.6), "field": Vector3(28.0, 0, 22.0), "ring": Vector3(44.0, 0, 21.0), "lists": Vector3(12.0, 0, 19.0), "van": Vector3(35.6, 0, 38.0)}
	p.put("bd_castle", 28.0, 5.6, 0, {}, {"free": true}).set_meta("wall", true)
	p.block(Vector3(28.0, 0, 5.6), Vector3(19.0, 3.0, 1.6))
	p.put("bd_throne", 28.0, 8.4, 0, {}, u("bd_throne", "The throne", "It's a lawn chair, with a cup holder. The cup holder's the ROYAL cup holder."))
	p.put("bd_arch", 28.0, 36.2, 0, {}, {"free": true})
	p.put("bd_van", 34.8, 40.6, 90, {}, u("bd_vanhome", "Kiran's van", "", {"reach": 2.6}))
	p.put("car", 14.0, 41.6, 90, {"c": "8a3a3a"})
	p.put("car", 46.0, 41.6, 90, {"c": "4a6a8a"})
	p.put("bd_privy", 49.6, 32.0, 0, {}, u("bd_privy", "Ye Olde Privy", "It's blue. It's plastic. They've drawn BRICKS on it."))
	# the lists
	p.put("bd_rail", 12.0, 16.0, 0, {}, u("bd_lists", "The lists", "", {"reach": 3.4}))
	p.put("bd_mops", 4.0, 13.8, 0, {}, u("bd_mops", "The stables", "Three brooms, two mops and a rake. The rake bites."))
	p.put("cow", 7.6, 12.0, 150, {}, u("bd_cow", "A cow", "They asked her to be a horse. She thought about it for a week."))
	# the ring
	p.put("bd_ring", 44.0, 18.0, 0, {}, {"free": true})
	p.put("bd_swords", 48.8, 14.0, 330, {}, u("bd_swords", "The armory", "It's foam. It says \"SOFT\" on every one. This one's got TEETH marks."))
	p.put("bd_board", 39.4, 13.4, 20, {}, u("bd_ringboard", "The ring", "", {"reach": 1.9}))
	# the tavern
	p.put("bd_tent", 9.4, 28.0, 0, {"c": "a8483a", "c2": "e8dcc0"}, {"free": true})
	p.put("bd_cauldron", 13.6, 31.0, 0, {}, u("bd_soup", "Ye soup", "", {"reach": 1.9}))
	p.put("table", 8.8, 32.4, 0)
	p.put("table", 5.4, 30.8, 90)
	p.put("eattable", 17.4, 34.0, 0, {}, u("bd_turkey", "A turkey leg", "It's nine dollars. It's as big as my head. I've held it up to check."))
	for q: Array in [[41.0, 28.6, "3a5a9a", "e8dcc0"], [47.0, 26.4, "4a7a4a", "e8c050"], [20.4, 31.4, "7a4a9a", "e8dcc0"]]: p.put("bd_tent", q[0], q[1], 0, {"c": q[2], "c2": q[3]}, {"free": true})
	for q: Array in [[16.6, 12.0, "a83a32"], [39.0, 10.4, "3a5a9a"], [20.0, 36.4, "a83a32"], [36.0, 36.4, "3a5a9a"]]: p.put("bd_flag", q[0], q[1], 0, {"c": q[2]}, {"free": true})
	for q: Array in [[2.4, 4.0], [6.8, 2.6], [50.0, 4.0], [53.6, 9.0], [53.0, 22.0], [2.0, 22.0], [2.4, 36.0], [45.0, 3.0], [11.6, 4.8], [53.4, 38.0]]: p.put("tree", q[0], q[1], q[0] * 41.0)
	for q: Array in [[21.0, 16.0], [35.0, 24.4], [22.6, 25.0]]: p.put("hay", q[0], q[1], q[0] * 20.0)
	for i in 14: p.put("tuft", 3.0 + (i * 17) % 50, 8.0 + (i * 11) % 28, i * 40.0, {}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("bd_") or kind.begins_with("bd_b_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var c := Color(o.get("c", "a83a32")); var c2 := Color(o.get("c2", "e8dcc0"))
	var wood := Color("8a6440"); var grey := Color("a8a49c"); var dark := Color("2a2628"); var card := Color("b8925e")
	match kind:
		"bd_castle": # pallets, bed sheets and a great deal of belief
			m.size = z0
			m.box(v.call(0, 1.5, 0), v.call(12.0, 3.0, 0.3), grey, 9)
			for x: float in [-7.6, 7.6]:
				m.cyl(v.call(x, 0, 0), 1.7, 1.6, 4.4, grey, 9, 0, 14).cyl(v.call(x, 4.4, 0), 1.95, 0.05, 2.2, Color("8a3a4a"), 0, 0, 14).bar(v.call(x, 6.4, 0), v.call(x, 7.4, 0), 0.05, wood).quad(v.call(x, 7.4, 0), v.call(x + 0.9, 7.2, 0), v.call(x + 0.9, 6.9, 0), v.call(x, 6.8, 0), Color("ffd86a"))
				m.box(v.call(x, 3.0, 1.58), v.call(0.4, 0.8, 0.1), dark)
			for i in 9: m.box(v.call(-5.2 + i * 1.3, 3.3, 0), v.call(0.7, 0.6, 0.34), grey, 9)
			m.box(v.call(0, 1.1, 0.17), v.call(2.4, 2.2, 0.06), dark)
			for i in 5: m.box(v.call(-0.96 + i * 0.48, 1.1, 0.24), v.call(0.12, 2.2, 0.06), wood)
			for x: float in [-4.0, 4.0]: m.box(v.call(x, 1.7, 0.2), v.call(1.2, 2.0, 0.03), Color("a83a32") if x < 0 else Color("3a5a9a"), 15).say(v.call(x, 1.8, 0.24), z0, "R", 0.9, Color("ffd86a"), "title")
			m.say(v.call(0, 2.62, 0.2), z0, "THIS WAY UP", 0.3, Color("6a665e"), "title")
		"bd_throne":
			m.size = v.call(1.2, 1.4, 1.0)
			for x: float in [-0.45, 0.45]: m.bar(v.call(x, 0, 0.35), v.call(x, 0.7, -0.35), 0.05, grey).bar(v.call(x, 0, -0.35), v.call(x, 0.7, 0.35), 0.05, grey).bar(v.call(x, 0.7, -0.35), v.call(x, 1.7, -0.5), 0.05, grey).box(v.call(x, 0.74, 0), v.call(0.12, 0.05, 0.75), grey)
			m.box(v.call(0, 0.45, 0), v.call(0.86, 0.05, 0.7), Color("a83a4a"), 15).box(v.call(0, 1.15, -0.42), v.call(0.86, 1.1, 0.05), Color("a83a4a"), 15)
			for i in 5: m.box(v.call(-0.4 + i * 0.2, 1.85 + (0.14 if i % 2 == 0 else 0.0), -0.5), v.call(0.12, 0.36, 0.04), Color("ffd040"))
			m.cyl(v.call(0.45, 0.78, 0.25), 0.07, 0.08, 0.16, Color("d8483a"), 0, 0, 10)
		"bd_arch":
			m.size = z0
			for x: float in [-3.4, 3.4]: m.box(v.call(x, 1.6, 0), v.call(0.3, 3.2, 0.3), wood, 1)
			m.box(v.call(0, 3.4, 0), v.call(7.4, 0.9, 0.12), card).say(v.call(0, 3.52, 0.08), z0, "THE REALM", 0.56, dark, "title").say(v.call(0, 3.12, 0.08), z0, "NO DOGS. NO REAL SWORDS. NO REAL DOGS", 0.17, dark)
		"bd_van":
			m.size = v.call(2.3, 2.2, 4.8)
			m.soft(v.call(0, 1.25, -0.3), v.call(2.1, 1.7, 4.0), 0.16, Color("d8b050")).soft(v.call(0, 0.9, 1.9), v.call(2.05, 0.9, 0.9), 0.16, Color("d8b050")).box(v.call(0, 1.62, 1.72), v.call(1.8, 0.66, 0.06), Color("8ab0c0"), 0, 0.1)
			for x: float in [-1.0, 1.0]:
				for z: float in [-1.4, 1.5]: m.at(v.call(x * 0.98, 0.38, z), v.call(0, 0, 90)).cyl(v.call(0, -0.12, 0), 0.38, 0.38, 0.24, dark, 0, 0, 16).cyl(v.call(0, -0.13, 0), 0.18, 0.18, 0.26, grey, 0, 0, 10).at()
				m.box(v.call(x * 1.055, 1.3, -0.5), v.call(0.02, 0.8, 2.6), Color("6a3a9a")).say(v.call(x * 1.075, 1.3, -0.5), v.call(0, 90 * x, 0), "WEEKENDS", 0.4, Color("ffe08a"), "title").box(v.call(x * 1.05, 1.66, 1.3), v.call(0.02, 0.5, 0.6), Color("8ab0c0"), 0, 0.1)
				m.ball(v.call(x * 0.72, 0.86, 2.34), v.call(0.16, 0.16, 0.08), Color("fff4d0"), 0, 0.4)
			m.box(v.call(0.2, 2.25, -0.6), v.call(1.5, 0.3, 2.2), Color("5a7a9a"), 15).bar(v.call(-0.6, 2.2, -2.0), v.call(-0.5, 2.5, 1.0), 0.06, Color("a83a32"))
		"bd_privy":
			m.size = v.call(1.3, 2.4, 1.3)
			m.box(v.call(0, 1.15, 0), v.call(1.2, 2.3, 1.2), Color("3a6aa8")).box(v.call(0, 2.36, 0), v.call(1.3, 0.12, 1.3), Color("e8e8e4")).box(v.call(0, 1.05, 0.61), v.call(0.9, 1.9, 0.03), Color("4a7ab8"))
			for i in 11: m.box(v.call(-0.3 + (i % 3) * 0.3 + (0.12 if (i / 3) % 2 else 0.0), 0.4 + (i / 3) * 0.24, 0.63), v.call(0.24, 0.14, 0.01), Color("2a4a7a"))
			m.say(v.call(0, 1.75, 0.64), z0, "YE", 0.3, Color("f4f0e0"), "title")
		"bd_rail":
			m.size = v.call(14.0, 1.0, 0.3)
			for i in 8: m.box(v.call(-7.0 + i * 2.0, 0.5, 0), v.call(0.12, 1.0, 0.12), wood, 1)
			for i in 7: m.box(v.call(-6.0 + i * 2.0, 0.8, 0), v.call(2.0, 0.42, 0.06), Color("a83a32") if i % 2 else Color("e8dcc0"))
		"bd_mops":
			m.size = v.call(2.6, 1.6, 0.6)
			m.box(v.call(0, 0.9, 0), v.call(2.6, 0.1, 0.1), wood)
			for x: float in [-1.25, 1.25]: m.box(v.call(x, 0.5, 0), v.call(0.1, 1.0, 0.1), wood)
			for i in 5: m.bar(v.call(-1.0 + i * 0.5, 0, 0.3), v.call(-1.0 + i * 0.5, 1.5, 0.02), 0.045, wood).ball(v.call(-1.0 + i * 0.5, 1.56, 0), v.call(0.16, 0.22, 0.12), Color("e8e0c8") if i % 2 else Color("c8a040")).ball(v.call(-1.06 + i * 0.5, 1.62, 0.1), v.call(0.03, 0.03, 0.02), dark).ball(v.call(-0.94 + i * 0.5, 1.62, 0.1), v.call(0.03, 0.03, 0.02), dark)
		"bd_ring":
			m.size = z0
			m.cyl(v.call(0, 0.004, 0), 3.7, 3.7, 0.01, Color("a88a5c"), 7, 0, 30)
			for i in 14: m.cyl(v.call(cos(i * TAU / 14) * 3.8, 0, sin(i * TAU / 14) * 3.8), 0.06, 0.06, 0.7, Color("a83a32") if i % 2 else Color("f0e8d8"), 0, 0, 8).bar(v.call(cos(i * TAU / 14) * 3.8, 0.6, sin(i * TAU / 14) * 3.8), v.call(cos((i + 1) * TAU / 14) * 3.8, 0.6, sin((i + 1) * TAU / 14) * 3.8), 0.03, Color("e8dcc0")) if i != 3 else m.cyl(z0, 0.02, 0.02, 0.01, dark)
		"bd_swords":
			m.size = v.call(2.2, 1.6, 0.6)
			for x: float in [-1.05, 1.05]: m.box(v.call(x, 0.7, 0), v.call(0.1, 1.4, 0.4), wood)
			m.box(v.call(0, 0.5, 0), v.call(2.1, 0.08, 0.1), wood).box(v.call(0, 1.1, 0), v.call(2.1, 0.08, 0.1), wood)
			for i in 6: m.bar(v.call(-0.85 + i * 0.34, 0.1, 0.28), v.call(-0.85 + i * 0.34, 1.6, 0.04), 0.1, Color(["d8483a", "4a8ad8", "e8c040", "5aa85a", "a85ac8", "e88a3a"][i])).box(v.call(-0.85 + i * 0.34, 0.42, 0.24), v.call(0.3, 0.08, 0.08), dark)
		"bd_board":
			m.size = v.call(1.5, 1.8, 0.3)
			for x: float in [-0.6, 0.6]: m.box(v.call(x, 0.8, 0), v.call(0.09, 1.6, 0.09), wood)
			m.box(v.call(0, 1.25, 0.03), v.call(1.6, 1.1, 0.06), card).say(v.call(0, 1.62, 0.08), z0, "THE RING", 0.24, dark, "title")
			for i in 5: m.box(v.call(-0.1, 1.36 - i * 0.14, 0.07), v.call(1.0 - (i % 3) * 0.15, 0.05, 0.01), dark)
		"bd_tent":
			m.size = z0
			for i in 12:
				var a := i * TAU / 12.0; var b := (i + 1) * TAU / 12.0
				var k := c if i % 2 else c2
				m.quad(v.call(cos(a) * 1.9, 1.9, sin(a) * 1.9), v.call(cos(b) * 1.9, 1.9, sin(b) * 1.9), v.call(cos(b) * 0.05, 3.6, sin(b) * 0.05), v.call(cos(a) * 0.05, 3.6, sin(a) * 0.05), k).quad(v.call(cos(a) * 0.05, 3.6, sin(a) * 0.05), v.call(cos(b) * 0.05, 3.6, sin(b) * 0.05), v.call(cos(b) * 1.9, 1.9, sin(b) * 1.9), v.call(cos(a) * 1.9, 1.9, sin(a) * 1.9), k)
				if i not in [2, 3]: m.quad(v.call(cos(a) * 2.0, 0, sin(a) * 2.0), v.call(cos(b) * 2.0, 0, sin(b) * 2.0), v.call(cos(b) * 1.9, 1.9, sin(b) * 1.9), v.call(cos(a) * 1.9, 1.9, sin(a) * 1.9), k).quad(v.call(cos(a) * 1.9, 1.9, sin(a) * 1.9), v.call(cos(b) * 1.9, 1.9, sin(b) * 1.9), v.call(cos(b) * 2.0, 0, sin(b) * 2.0), v.call(cos(a) * 2.0, 0, sin(a) * 2.0), k)
			m.ball(v.call(0, 3.66, 0), v.call(0.12, 0.12, 0.12), Color("ffd040"))
		"bd_cauldron":
			m.size = v.call(1.3, 1.2, 1.3)
			m.ball(v.call(0, 0.62, 0), v.call(0.66, 0.5, 0.66), dark).cyl(v.call(0, 0.94, 0), 0.62, 0.6, 0.1, dark, 0, 0, 20).cyl(v.call(0, 1.02, 0), 0.54, 0.54, 0.03, Color("d8904a"), 0, 0.15, 20)
			for i in 5: m.ball(v.call(cos(i * 1.3) * 0.3, 1.06, sin(i * 1.3) * 0.3), v.call(0.08, 0.05, 0.08), Color("f0c070")).bar(v.call(cos(i * TAU / 5) * 0.6, 0.05, sin(i * TAU / 5) * 0.6), v.call(0, 0.16, 0), 0.1, wood)
			m.light(v.call(0, 0.3, 0.7), Color("ff9a4a"), 0.6, 3.0).bar(v.call(0.1, 1.0, 0), v.call(0.6, 1.7, -0.2), 0.05, wood)
		"bd_flag":
			m.size = z0
			m.bar(z0, v.call(0, 4.0, 0), 0.08, wood).quad(v.call(0, 3.9, 0), v.call(1.5, 3.6, 0.1), v.call(1.1, 3.2, 0.1), v.call(0, 2.8, 0), c).quad(v.call(0, 2.8, 0.01), v.call(1.1, 3.2, 0.11), v.call(1.5, 3.6, 0.11), v.call(0, 3.9, 0.01), c)
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "bd_hennin": return false
	m.cyl(Vector3(0, y - 0.01, -0.02), 0.19, 0.01, 0.62, Color("d87aa8"), 15, 0, 18).cyl(Vector3(0, y - 0.02, -0.02), 0.2, 0.19, 0.06, Color("ffe08a"), 0, 0, 18)
	m.quad(Vector3(0, y + 0.6, -0.02), Vector3(0.12, y + 0.1, -0.34), Vector3(-0.12, y + 0.1, -0.34), Vector3(0, y + 0.6, -0.03), Color("f8d8e8")).quad(Vector3(0, y + 0.6, -0.03), Vector3(-0.12, y + 0.1, -0.35), Vector3(0.12, y + 0.1, -0.35), Vector3(0, y + 0.6, -0.02), Color("f8d8e8"))
	return true


## Everybody at their places. `war` puts them all in the middle.
static func crowd(p: Place, war := false) -> void:
	for n: String in p.folk.keys(): p.drop(n)
	if war:
		for q: Array in [["Sir Brenda", 28.0, 19.6, 0], ["King Randall", 25.0, 16.8, 120], ["Wizard Keith", 32.6, 18.2, 240], ["Goblin Phil", 24.4, 21.4, 70], ["Greg", 31.8, 22.6, 260], ["Lady Maureen", 34.4, 21.0, 270], ["Kiran", 22.4, 18.6, 90], ["Regular Steve", 29.6, 16.4, 180]]: p.person(q[0], q[1], q[2], q[3], "up" if q[0] != "Greg" else "stand")
		return
	for q: Array in [["King Randall", 28.0, 10.4, 0], ["Sir Brenda", 31.4, 19.0, 320], ["Wizard Keith", 50.6, 11.0, 130], ["Goblin Phil", 44.0, 17.4, 0], ["Lady Maureen", 25.0, 36.6, 40], ["Greg", 20.4, 22.0, 60], ["Kiran", 11.6, 34.4, 120], ["Regular Steve", 36.6, 28.6, 200]]: p.person(q[0], q[1], q[2], q[3])
	p.folk["Greg"].pose = "stand"


static func people(p: Place) -> void:
	if p.key == REALM and G.step_id != "bd_battle": crowd(p)
	elif p.key == "pudding" and (box().get("open", false) or Extras.box("bots").get("open", false) or Extras.box("littletown").get("open", false) or Extras.box("swapmeet").get("open", false) or Extras.box("lockedroom").get("open", false) or Extras.box("quiznight").get("open", false) or Extras.box("derby").get("open", false) or Extras.box("murder").get("open", false) or Extras.box("midnight").get("open", false)) and G.hero == "Norb" and G.special == "" and not p.things.has("bd_van"):
		p.put("bd_van", 117.6, 37.0, 90, {}, u("bd_van", "Kiran's van", "", {"reach": 2.6}))
		p._mark_paths()


static func verb(id: String) -> String:
	return {"bd_van": "Get in the van", "bd_vanhome": "Ride home", "bd_lists": "Get on a mop", "bd_soup": "Take the soup", "bd_ringboard": "Look at the ring", "bd_death": "Die"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if id not in ["bd_van", "bd_vanhome", "bd_lists", "bd_soup", "bd_ringboard"]: return false
	var c := BigDays.new(st)
	var free: bool = not G.step_id.begins_with("bd_")
	match id:
		"bd_van":
			var to: Array = [["The Realm", REALM, "gate"]] if box().get("open", false) else []
			if Extras.box("bots").get("open", false): to.append(["Robot Rumble", "bd_rumble", "door"])
			if Extras.box("littletown").get("open", false): to.append(["The Little Town", LittleTown.HALL, "door"])
			if Extras.box("swapmeet").get("open", false): to.append(["The Swap Meet", SwapMeet.LOT, "gate"])
			if Extras.box("lockedroom").get("open", false): to.append(["Locked In", LockedRoom.ROOM, "door"])
			if Extras.box("quiznight").get("open", false): to.append(["Quiz Night", QuizNight.ROOM, "door"])
			if Extras.box("derby").get("open", false): to.append(["Gravy Hill", Derby.HILL, "gate"])
			if Extras.box("murder").get("open", false): to.append(["The Plumley Arms", Murder.INN, "door"])
			if Extras.box("midnight").get("open", false): to.append(["The Line", Midnight.LOT, "gate"])
			var i := 0 if to.size() == 1 else await c.ask(to.map(func(q: Array) -> String: return q[0]) + ["Not now"])
			if i >= 0 and i < to.size(): await st._travel(to[i][1], to[i][2])
		"bd_vanhome":
			if free: await st._travel("pudding", "circuit")
			else: c.g.bark("It's got my good hat box in it. I'm not leaving till it's over.")
		"bd_lists": await c.again("joust", "The lists")
		"bd_soup": await c.again("soup", "The soup run")
		"bd_ringboard": await c.ring()
	return true


static func chat(_st: Story, who: String) -> Array:
	var c := BigDays.new(_st)
	return [["Do the death again", func() -> void: await c.again("death", "Best Death")]] if G.place == REALM and who == "King Randall" and not G.step_id.begins_with("bd_") else []


static func hello(st: Story, who: String) -> bool:
	if G.place != REALM or not TALK.has(who): return false
	var l: Array = TALK[who]
	var n := int(G.looked.get("bd_t_" + who, 0))
	G.looked["bd_t_" + who] = n + 1
	await BigDays.new(st).talk(l[n % l.size()])
	return true


## One of them again, for a better score.
func again(which: String, called: String) -> void:
	if G.step_id.begins_with("bd_"):
		g.bark("One thing at a time. I'm only a peasant.")
		return
	var b := box()
	if not b.get("best") is Dictionary: b["best"] = {}
	var k: float = snappedf(await g.play(play(which)), 0.01)
	var was := float(b["best"].get(which, 0.0))
	b["best"][which] = maxf(was, k)
	Flyer.tell("field", {"key": which, "n": roundi(k * 100)})
	Sound.play("win" if k > was else "good")
	g.ui.toast("%s: %d" % [called, roundi(k * 100)], "A record. Tell the bard." if k > was else "Best: %d" % roundi(was * 100), UI.AMBER)
	G.save()


## The five in the ring, one after another.
func ring() -> void:
	if G.step_id.begins_with("bd_") and not G.did("bd_t1"):
		g.bark("It's a list of who's beaten who. It's very long. It's mostly Brenda.")
		return
	var b := box()
	var n := int(b.get("ring", 0))
	var l := range(mini(n + 1, RING.size())).map(func(i: int) -> String: return "%s%s" % [RING[i][0], "" if i < n else "  (next)"])
	if n >= 3: l.append("Hold the bridge%s" % ("  (best: %d)" % int(b.get("bridge", 0)) if int(b.get("bridge", 0)) > 0 else ""))
	var i := await ask(l + ["Not now"])
	if i < 0 or i >= l.size(): return
	if n >= 3 and i == l.size() - 1:
		await bridge()
		return
	var q: Array = RING[i]
	await talk([[q[0], q[4]]])
	var k := await g.play(Duel.new({"i": i}))
	if k < 0.5:
		await talk([["Norb", "Two out of three. Four out of seven."]])
		return
	await talk([[q[0], q[5]]])
	if i == n:
		b["ring"] = n + 1
		g.ui.toast("The ring: %d of %d" % [n + 1, RING.size()], "Next: %s." % RING[n + 1][0] if n + 1 < RING.size() else "That's everybody. I've run out of people.", UI.AMBER)
	G.save()


# ================================================================ how it goes

func _after(l: Array) -> String:
	for q: Array in l:
		if not G.did(q[0]): return q[3]
	return l[-1][3]


func _line(flag: String, l: Array) -> void:
	if G.did(flag):
		await talk([["Norb", "Rain's STILL coming."]])
		return
	await talk([["Norb", "RAIN'S COMING."]] + l)
	s.done(flag)


func _steps() -> Array:
	return [
	{"id": "bd_muster", "aside": true, "no_cases": true, "place": REALM, "spot": "gate", "turn": 180.0, "hour": 10.0, "title": ["UPPER FIELD, SATURDAY. YEAR ELEVEN OF THE WAR.", "The Realm"], "goal": "Sign in", "sub": "There's a lady with a clipboard and a cone.", "goals": [["bd_card", "Sign in", "There's a lady with a clipboard and a cone.", "@Lady Maureen"]] + JOB, "need": ["bd_card", "bd_l1", "bd_l2", "bd_l3"], "at": func() -> String: return _after([["bd_card", "", "", "@Lady Maureen"]] + JOB),
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["Kiran", "So that's the castle. Don't lean on it."], ["Norb", "It's MAGNIFICENT."], ["Kiran", "It's pallets."]]),
		"on": {
			"@Lady Maureen": func() -> void:
				if G.did("bd_card"):
					await talk([["Lady Maureen", "Go and tell people it's going to rain, dear."]])
					return
				await talk([["Lady Maureen", "Hail, traveler. Name?"], ["Norb", "Sir Norbert of the Lower Room."], ["Lady Maureen", "I've got you down as \"Peasant Three\"."], ["Norb", "What happened to One and Two?"], ["Lady Maureen", "They've got knees. Here's your card. You own a turnip. You've got one line."], [null, "paper"], ["Norb", "\"Rain's coming.\" And what's my MOTIVATION?"], ["Lady Maureen", "Rain, dear."]])
				g.ui.toast("A turnip", "It's mine. It says so on the card.", UI.GREEN)
				s.done("bd_card"),
			"@King Randall": func() -> void:
				if not G.did("bd_card"): await hello(s, "King Randall")
				else: await _line("bd_l1", [["King Randall", "What news, good peasant?"], ["Norb", "...RAIN'S coming."], ["King Randall", "Is it?"], ["Norb", "It's all I've got."], ["King Randall", "It's very well delivered. The last one sort of mumbled."]]),
			"@Wizard Keith": func() -> void:
				if not G.did("bd_card"): await hello(s, "Wizard Keith")
				else: await _line("bd_l2", [["Wizard Keith", "I KNOW! I SUMMONED IT!"], [null, "thunder"], ["Norb", "..."], ["Wizard Keith", "...I didn't, you know. That's never happened before."], ["Norb", "I'll put it in the file."]]),
			"@Goblin Phil": func() -> void:
				if not G.did("bd_card"): await hello(s, "Goblin Phil")
				else: await _line("bd_l3", [["Goblin Phil", "What sort of chance?"], ["Norb", "What?"], ["Goblin Phil", "Sixty percent? Seventy? I've got canopies to move."], ["Norb", "It just says rain."], ["Goblin Phil", "I can't do anything with that."]])},
		"after": func() -> void:
			await talk([["Norb", "That's it. That's my part. It's ten fifteen."], ["Norb", "...I was born for more than weather. Somebody's got to NOTICE me."]])
			await g.ui.fade(1.0, 0.5)},

	{"id": "bd_day", "aside": true, "no_cases": true, "place": REALM, "spot": "field", "turn": 0.0, "hour": 14.0, "goal": TRIALS[0][1], "sub": TRIALS[0][2], "goals": TRIALS, "need": ["bd_t1", "bd_t2", "bd_t3"], "at": func() -> String: return _after(TRIALS),
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Greg", "They want a squire, for the big battle. You've got to get noticed."], ["Norb", "How would YOU know?"], ["Greg", "...Good point."]]),
		"on": {
			"@Goblin Phil": func() -> void:
				if G.did("bd_t1"):
					await talk([["Goblin Phil", "I've written you off."]])
					return
				await talk([["Goblin Phil", RING[0][4]]])
				var k := await g.play(Duel.new({"i": 0}))
				if k >= 0.5:
					box()["ring"] = maxi(int(box().get("ring", 0)), 1)
					await talk([["Goblin Phil", "Hang on. I had a shield."], ["Norb", "You had a briefcase."], ["Goblin Phil", RING[0][5]]])
				else: await talk([["Norb", "That hit my cloak. I don't have a cloak. That hit where a cloak would be."], ["Goblin Phil", "You'll fit right in."]])
				s.done("bd_t1"),
			"bd_lists": func() -> void:
				if G.did("bd_t2"):
					g.bark("I've parked the mop. She needs rest.")
					return
				await talk([["Norb", "Three passes. One mop. What's her name?"], ["Kiran", "It's a mop, man."], ["Norb", "RIDE, Itsamop!"]])
				var k := await g.play(Joust.new())
				await talk([["Norb", "I felt the wind. I felt it in my shorts."] if k > 0.5 else ["Norb", "I fell off a mop. I was STANDING on the ground, and I fell off."], ["Sir Brenda", "Good seat, that peasant."]])
				s.done("bd_t2"),
			"bd_soup": func() -> void:
				if G.did("bd_t3"):
					g.bark("That's enough soup for one kingdom.")
					return
				await talk([["Kiran", "It's for the King. He's up there. The battle's, like, in the way."], ["Norb", "I'll go around."], ["Kiran", "It goes cold if you go around."]])
				var k := await g.play(Soup.new())
				await talk([["King Randall", "Soup! And it's got some soup in it!" if k > 0.5 else "Is this... a bowl?"], ["King Randall", "In eleven years, nobody's ever brought me one the whole way."], ["Norb", "I didn't hit anybody. I had my hands full."], ["King Randall", "I noticed. I'd like you in the battle tonight. Stand near the front."]])
				s.done("bd_t3")},
		"after": func() -> void: await g.ui.fade(1.0, 0.7)},

	{"id": "bd_battle", "aside": true, "no_cases": true, "place": REALM, "spot": "field", "turn": 180.0, "hour": 18.6, "title": ["SUNSET. EVERYBODY'S HAD A SAUSAGE.", "The Last Battle"], "goal": "Face Sir Brenda", "sub": "She's never been beaten. She's looking at my turnip.", "at": "@Sir Brenda", "need": ["bd_fell"],
		"cast": func() -> void:
			if G.place == REALM: crowd(g.place, true),
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["King Randall", "HAVE AT THEM!"], [null, "cheer"], ["Goblin Phil", "Got you!"], ["Greg", "Blocked it."], ["Wizard Keith", "LIGHTNING!"], ["Goblin Phil", "I'm insulated."], ["Kiran", "That was my cloak."], ["Regular Steve", "I DO NOT HAVE THE ORGAN YOU HAVE STRUCK."], ["Norb", "...Does this ever stop?"], ["Lady Maureen", "Five o'clock Sunday, dear. Then we're back in two weeks."]]),
		"on": {
			"@Sir Brenda": _fall,
			"@King Randall": func() -> void: await talk([["King Randall", "I'm winning! We're all winning! Isn't it marvelous?"], ["Norb", "...You look tired."], ["King Randall", "I'm so tired, peasant."]])},
		"after": func() -> void: await g.ui.fade(1.0, 0.9)},

	{"id": "bd_feast", "aside": true, "no_cases": true, "place": REALM, "spot": "castle", "turn": 180.0, "hour": 20.0, "title": ["AFTER THE WAR.", "Peace"], "goal": "See the King", "sub": "Everybody's lying on the grass. They keep sighing.", "at": "@King Randall", "need": ["bd_peace"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Goblin Phil", "Do me again. Go on. Right in the ledger."], [null, "pop"], ["Goblin Phil", "AAGH! That's wonderful."]]),
		"on": {
			"@Sir Brenda": func() -> void: await talk([["Sir Brenda", "I got somebody. I've been swinging that thing since the kids were small. I never knew if it was plugged in."]]),
			"@Greg": func() -> void: await talk([["Greg", "I took my hand down. Everybody said hello."]]),
			"@King Randall": func() -> void:
				await talk([["King Randall", "Kneel, Peasant Three."], ["Norb", "I've got a knee."], ["King Randall", "Then lean. We've had this trophy eleven years. Nobody's ever qualified."], [null, "win"], ["Norb", "\"BEST DEATH.\" It's a little gold man. He's lying down."], ["King Randall", "You can be a knight now, if you'd like. I can move some people around."], ["Norb", "..."], ["Norb", "Who'd tell everybody about the rain?"], ["King Randall", "..."], [null, "thunder"], ["Wizard Keith", "I DIDN'T DO THAT ONE EITHER."], ["Norb", "I TOLD them."]])
				s.done("bd_peace")},
		"after": func() -> void:
			var b := box()
			b["open"] = true
			b["died"] = true
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. The Realm's there any time I want a fight.", UI.AMBER)
			await g.ui.fade(1.0, 0.6)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


func _fall() -> void:
	if G.did("bd_fell"): return
	await talk([["Sir Brenda", "Peasant."], ["Norb", "RAIN'S COMING."], ["Sir Brenda", "So am I."], [null, "whoosh"], [null, "pop"], ["Norb", "Oof. Right in the turnip."]])
	var said := false
	while true:
		if await ask(["\"I BLOCKED it.\"", "\"...That got me.\""], 1 if said else 0) != 0 or g.robot: break
		await talk([["Sir Brenda", "Did you."], ["Norb", "It's a very fast block. You wouldn't have SEEN it."], ["Sir Brenda", "No. That's what they all say."], [null, "whoosh"], [null, "pop"], ["Norb", "Ow."]] if not said else [["Sir Brenda", "Fair enough. We'll go again."], [null, "pop"], ["Norb", "It could go on like this for years."], ["Sir Brenda", "Eleven."]])
		said = true
	await talk([["Norb", "...That got me."], [null, "tick"], ["Sir Brenda", "What?"], ["Norb", "You got me. Fair and square. I'm... I think I'm dead."], ["Goblin Phil", "Somebody's dead?"], ["King Randall", "Who? WHO?"], ["Greg", "Give him some room! He's doing it!"], ["Norb", "They're all looking. I'd better do this properly."]])
	var k := await g.play(Death.new())
	g.norb.pose = "lie"
	Sound.play("cheer")
	await talk([["Sir Brenda", "I got him! I GOT somebody!"], ["King Randall", "Eleven years!"], ["Wizard Keith", "I felt that. In my own turnip." if k > 0.6 else "He sort of folded. It was very honest."], ["Goblin Phil", "You know what? That last one got me too."], [null, "pop"], ["Kiran", "Oh, that's way better. Me too. I'm dead."], ["Norb", "...Is it all right if I get up?"], ["Sir Brenda", "Give me your hand."]])
	g.norb.pose = "stand"
	s.done("bd_fell")


# ================================================================ foam

## They come over one at a time, a bit quicker each. Five hits in all, and it's anybody's bridge.
func bridge() -> void:
	var b := box()
	var n := 0
	var hits := 0
	var who: Array = BRIDGE.duplicate()
	who.shuffle()
	await talk([["King Randall", "It's only a plank, son. But it's MY plank."], ["Norb", "None shall pass."], ["King Randall", "Some of them'll need the bathroom."]])
	while hits < 5:
		var q: Array = who[n % who.size()]
		var d := Duel.new({"q": [q[0], 0.84 + 0.05 * minf(n, 14), clampf(n * 0.04, 0.0, 0.4), 2, "", ""], "held": n, "hits": hits, "says": q[1]})
		var k: float = await g.play(d)
		hits += d.theirs
		if k >= 0.5: n += 1
		if g.robot and n >= 9: break
	var was := int(b.get("bridge", 0))
	b["bridge"] = maxi(was, n)
	Flyer.tell("bridge", {"n": n})
	Sound.play("win" if n > was else "good")
	await talk([["Norb", Fresh.of(["The plank's gone. They've taken the plank.", "I let that one past. He looked like he NEEDED to.", "I held it. For a bit. That's all anybody can say about a bridge."])]])
	g.ui.toast("The bridge: %d turned back" % n, "A record. The plank's going to be NAMED after me." if n > was else "Best: %d" % was, UI.AMBER)
	G.save()


class Duel extends Mini:
	## High, middle or low. Meet it where it's coming, and then there's a moment when they're open.
	const KEYS := ["g_up", "g_right", "g_down"]
	const NO := ["That was my elbow.", "I'm wearing invisible armor.", "That hit my cloak.", "I'd already left.", "Best of nine?"]
	const HAD := ["Oof.", "Right in the turnip.", "That one had a SEAM on it.", "It says \"SOFT\"!"]
	var q: Array = []
	var mine := 0
	var theirs := 0
	var state := 0 # standing, coming, open, after
	var clock := 1.4
	var full := 1.0
	var at_ := 0
	var fake := -1
	var out := ""
	var whose := false
	var last := 0
	var swing := 0.0

	func need() -> int: return int(q[3])

	func auto() -> void: end(1.0)

	func begin() -> void:
		q = o.get("q", BigDays.RING[int(o.get("i", 0))])
		out = o.get("says", "")

	func step(dt: float) -> void:
		if ended or t < 0.9: return
		clock -= dt
		swing -= dt
		match state:
			0:
				if clock <= 0.0: _come()
			1:
				if fake >= 0 and clock < full * 0.62: # it wasn't that one
					at_ = fake
					fake = -1
					Sound.play("whoosh", -8.0)
				if clock <= 0.0: _hit(false)
			2:
				if clock <= 0.0: # he dithered
					out = "Too slow."
					whose = true
					state = 0
					clock = 0.7
			3:
				if clock <= 0.0:
					if mine >= need() or theirs >= need():
						Sound.play("win" if mine >= need() else "bad")
						end((0.6 + 0.4 * (1.0 - float(theirs) / need())) if mine >= need() else 0.45 * mine / need(), 0.5)
						state = 4
					else:
						state = 0
						clock = randf_range(0.35, 0.9)

	func _come() -> void:
		state = 1
		out = ""
		at_ = randi() % 3
		full = Shower.by(1.35, 0.88) / float(q[1]) * (1.0 - 0.02 * (mine + theirs))
		clock = full
		fake = posmod(at_ + 1 + randi() % 2, 3) if randf() < float(q[2]) else -1
		if fake >= 0:
			full *= 1.3
			clock = full
		Sound.play("tick", -8.0)

	func _hit(me: bool) -> void:
		whose = not me
		if me: mine += 1
		else: theirs += 1
		out = Fresh.of(NO) if me else Fresh.of(HAD)
		state = 3
		clock = 0.95
		swing = 0.3
		Sound.play("pop", -2.0, 1.2 if me else 0.8)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.9 or (e is InputEventKey and e.echo): return
		for i in 3:
			if not e.is_action_pressed(KEYS[i]): continue
			get_viewport().set_input_as_handled()
			last = i
			swing = 0.22
			if state == 1:
				if i == at_ and fake < 0: # met it
					state = 2
					at_ = randi() % 3
					full = Shower.by(1.25, 0.8) / sqrt(float(q[1]))
					clock = full
					Sound.play("thud", -2.0, 1.3)
				else: _hit(false)
			elif state == 2:
				if i == at_: _hit(true)
				else:
					out = "They BLOCKED it. They always block it."
					whose = true
					state = 0
					clock = 0.6
					Sound.play("thud", -6.0)
			return

	func _draw() -> void:
		frame("FOAM", "Up, right and down: high, middle, low. Red's where it's coming. Green's where they're open.")
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 420))
		BigDays.field(self, r, 250, "ring").show(self, r.position)
		for i in 9: ConGames.body(self, a + Vector2(56 + i * 96, 336 + (sin(t * 6 + i) * 4 if state == 3 else 0.0)), 0.5, Color(["a83a4a", "4a3a8a", "6a4a32", "7a5aa8", "9ab0b8"][i % 5]), Color("d8a888"), Color("5a4030"))
		var l: Dictionary = BigDays.LOOKS.get(q[0], Dolls.stranger(Color(["8a5a3a", "5a7a4a", "7a4a7a", "3a5a8a", "a88a3a", "6a6a72"][absi(q[0].hash()) % 6]), Color("d8a888"), Color("3a3030")))
		if o.has("held"):
			draw_rect(Rect2(a + Vector2(330, 72), Vector2(220, 56)), Color(0.05, 0.05, 0.07, 0.75))
			middle(a + Vector2(440, 100), "Turned back: %d" % int(o.held), 24, UI.TEXT, Kit.bold)
			for i in 5: draw_rect(Rect2(a + Vector2(370 + i * 30, 112), Vector2(22, 9)), Color("8a5a2a") if i < 5 - int(o.hits) - theirs else Color(1, 1, 1, 0.15))
		var lunge := 26.0 if swing > 0.0 else 0.0
		var me := a + Vector2(330 + lunge * (1 if state != 3 or not whose else -1), 452); var you := a + Vector2(560 - (lunge if whose else -lunge * 0.6 if state == 3 else 0.0), 452)
		ConGames.norb(self, me, 1.45)
		Dolls.draw(self, l, you, 1.45, {"face": -1.0})
		var hs := [-172.0, -112.0, -44.0]
		var my := me + Vector2(48, -96); var yo := you + Vector2(-48, -96)
		draw_line(my, my + (Vector2(86, hs[last] + 96) if swing > 0.0 else Vector2(34, -84)), Color("4a8ad8"), 17)
		var aim: float = hs[at_] + 96 if state == 1 else -70.0
		draw_line(yo, yo + Vector2(-90 if state == 1 else -30, aim), Color("d8483a"), 17)
		for i in 3: # where it's going, or where it could go
			var on: bool = i == at_ and state in [1, 2]
			var c: Color = (ConGames.RED if state == 1 else UI.GREEN) if on else UI.LINE
			var p := Vector2(a.x + 445, me.y + hs[i]) if state != 2 else Vector2(you.x, me.y + hs[i])
			if on:
				draw_circle(p, 30, Color(0.05, 0.05, 0.06).lerp(c, 0.3)); draw_arc(p, 30, -PI / 2, -PI / 2 + TAU * clampf(clock / full, 0, 1), 30, c, 7)
				middle(p + Vector2(0, 9), ["^", ">", "v"][i], 28, UI.TEXT, Kit.bold)
		for w in 2:
			var n: int = mine if w == 0 else theirs
			for i in need():
				var p := a + Vector2(40 + i * 30, 92) if w == 0 else a + Vector2(840 - i * 30, 92)
				draw_circle(p, 11, Color("16161a")); draw_circle(p, 8, (UI.GREEN if w == 0 else ConGames.RED) if i < n else Color("3a3e40"))
		var long := Kit.bold.get_string_size(q[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x
		draw_rect(Rect2(a + Vector2(20, 110), Vector2(66, 30)), Color(0.05, 0.05, 0.07, 0.75)); draw_rect(Rect2(a + Vector2(844 - long, 110), Vector2(long + 16, 30)), Color(0.05, 0.05, 0.07, 0.75))
		text(a + Vector2(28, 132), "Norb", 22, UI.GREEN, Kit.bold); draw_string(Kit.bold, a + Vector2(600, 132), q[0], HORIZONTAL_ALIGNMENT_RIGHT, 252, 22, UI.TEXT)
		if out != "": ConGames.bubble(self, (me if whose else you) + Vector2(0, -222), out, UI.AMBER, 23)


# ================================================================ mops

class Joust extends Mini:
	## Three passes. Keep the tip on the shield. It doesn't want to be there.
	const SAYS := ["RIDE, Itsamop!", "She's got the WIND in her strands.", "FASTER! She's only had one bucket."]
	var pass_ := 0
	var x := 0.0 # how close, up to 1
	var tip := 0.0 # up or down, from the middle
	var v := 0.0
	var shield := 0.0
	var you := 0
	var them := 0
	var told := ""
	var rest := 0.0
	var good := false
	var brace := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				pass_ += 1
				x = 0.0
				told = ""
				if pass_ >= 3:
					Sound.play("win" if you >= them else "good")
					end(clampf(you / 9.0 * 0.8 + (0.2 if you >= them else 0.0), 0.05, 1.0), 0.4)
			return
		x += dt / (Shower.by(5.6, 4.3) - pass_ * 0.45)
		var held := Input.is_action_pressed("g_use")
		brace = move_toward(brace, 1.0 if held else 0.0, dt * 4.0)
		var hop := sin(t * 11.0) * 0.9 + sin(t * 4.3 + pass_) * 0.75 + sin(t * 2.1) * 0.6
		v += (hop * Shower.by(1.0, 1.7) * (1.0 + pass_ * 0.22) + Controls.stick().y * 5.2 * (1.0 - brace * 0.45)) * dt
		v *= exp(-dt * 2.0)
		tip = clampf(tip + v * dt, -1.0, 1.0)
		if absf(tip) >= 1.0: v = 0.0
		shield = sin(t * (0.9 + pass_ * 0.35) + pass_ * 2.0) * (0.35 + pass_ * 0.12)
		if x >= 1.0:
			var d := absf(tip - shield)
			var k := 3 if d < 0.12 else 2 if d < 0.27 else 1 if d < 0.46 else 0
			var foe := clampi([1, 2, 2][pass_] + (1 if randf() < 0.3 else 0) - (1 if randf() < 0.35 else 0) - (1 if brace > 0.6 else 0), 0, 3)
			you += k
			them += foe
			good = k >= 2
			told = ["I hit the air. The air's down.", "I got her broom. In the face.", "SHIELD! That's SHIELD!", "Right in the MIDDLE! She SPUN!"][k]
			rest = 1.9
			Sound.play("boom" if k == 3 else "thud" if k > 0 else "whoosh")

	var rail: Scenery

	func _draw() -> void:
		frame("THE LISTS", "Up and down: keep the tip on the shield. Hold %s to brace." % Controls.key("use"))
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 420))
		BigDays.field(self, r, 226, "").show(self, r.position)
		if rail == null: # it goes in front of them
			rail = Scenery.new(self, Vector2(876, 90), 74, {"clear": true})
			for i in 22: rail.m.box(rail.wall_at(20 + i * 40, 20), Vector3(40 / 75.0, 0.2, 0.09), Color("a83a32") if i % 2 else Color("e8dcc0"), 1)
			for i in 11: rail.m.box(rail.wall_at(12 + i * 80, 44, -0.02), Vector3(0.09, 0.84, 0.09), Color("8a6440"), 1)
		for i in 14: ConGames.body(self, a + Vector2(24 + fposmod(i * 59.0 - x * 240.0, 832.0), 306), 0.42, Color(["a83a4a", "4a3a8a", "6a4a32", "7a5aa8"][i % 4]), Color("d8a888"), Color("5a4030"))
		var gap := (1.0 - x) * 470.0
		var me := a + Vector2(268, 430 + absf(sin(t * 11)) * -9); var yo := a + Vector2(440 + gap + (40 if rest > 0.0 else 0), 430 + absf(sin(t * 10)) * -9)
		if rest > 0.0: me.x += 60
		for q: Array in [[me, 1.0], [yo, -1.0]]: # what they're riding
			var tail: Vector2 = q[0] + Vector2(-64 * q[1], -26); var head: Vector2 = q[0] + Vector2(62 * q[1], -50); var edge := a.x + 872
			if head.x < edge: draw_line(head, tail if tail.x < edge else head.lerp(tail, (edge - head.x) / (tail.x - head.x)), Color("8a6440"), 9) # what's still off the page isn't drawn
			for i in 6: if q[0].x + (78 + i * 3) * q[1] < edge and head.x < edge: draw_line(q[0] + Vector2(62 * q[1], -50), q[0] + Vector2((78 + i * 3) * q[1], -72 + i * 10), Color("e8e0c8"), 7)
		if yo.x < a.x + 826: Dolls.draw(self, "Sir Brenda", yo, 1.35, {"face": -1.0, "walk": 0.0})
		Dolls.draw(self, "Norb", me, 1.35, {"face": 1.0, "walk": 0.0})
		var sh := yo + Vector2(-44, -92 + shield * 82)
		if sh.x < a.x + 840: draw_circle(sh, 33, Color("a83a32")); draw_circle(sh, 21, Color("f0e8d8")); draw_circle(sh, 9, Color("a83a32"))
		var hand := me + Vector2(34, -84); var end_ := Vector2(me.x + 178, me.y - 92 + tip * 82)
		draw_line(hand, end_, Color("e8c040"), 12); draw_circle(end_, 10, Color("e8c040")); draw_circle(end_, 5, UI.GREEN)
		rail.show(self, a + Vector2(2, 391))
		text(a + Vector2(560, 40), "Norb %d   Brenda %d" % [you, them], 24, UI.AMBER, Kit.bold); text(a + Vector2(290, 40), "Pass %d of 3" % mini(pass_ + 1, 3), 22, UI.DIM, Kit.bold)
		var w: String = told if told != "" else SAYS[mini(pass_, 2)] if x < 0.35 else ""
		if w != "": ConGames.bubble(self, a + Vector2(440, 122), w, (UI.GREEN if good else ConGames.RED) if told != "" else UI.AMBER, 24)
		if brace > 0.3: draw_rect(Rect2(me + Vector2(-48, 14), Vector2(88, 28)), Color(0.05, 0.05, 0.07, 0.75)); text(me + Vector2(-40, 34), "BRACED", 18, UI.TEXT, Kit.bold)


# ================================================================ soup

class Soup extends Mini:
	## Right across the battle, with a very full bowl. It tips the way he's leaning. Things land on him.
	const OW := ["\"LIGHTNING!\"", "\"Sorry! Goblin coming through!\"", "\"You can't see me!\"", "\"HAVE AT THEM! Oh. Hello.\""]
	var far := 0.0
	var tilt := 0.0
	var v := 0.0
	var soup := 1.0
	var next := 2.2
	var warn := 0.0
	var side := 1.0
	var said := ""
	var said_t := 0.0
	var drops: Array = []

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		said_t -= dt
		var run := 1.45 if Input.is_action_pressed("g_run") else 1.0
		far += dt * run / Shower.by(27.0, 30.0)
		var k := Shower.by(0.72, 1.0) * (1.0 + far * 0.55) * (1.3 if run > 1.0 else 1.0)
		v += (tilt * 3.0 * k + sin(t * 2.3) * 0.35 * k + Controls.stick().x * 5.0) * dt
		v *= exp(-dt * 0.9)
		tilt += v * dt
		if absf(tilt) > 1.0:
			tilt = signf(tilt)
			v = -signf(tilt) * 0.5
			_spill(0.07)
			Sound.play("splash", -4.0)
		if absf(tilt) > 0.45: _spill((absf(tilt) - 0.45) * 0.3 * dt)
		next -= dt
		if warn > 0.0:
			warn -= dt
			if warn <= 0.0: # there it is
				v += side * Shower.by(0.9, 1.35)
				Sound.play("pop")
		elif next <= 0.0:
			next = randf_range(1.8, 3.1) - far * 0.6
			warn = 0.75
			side = 1.0 if randf() < 0.5 else -1.0
			said = Fresh.of(OW)
			said_t = 1.3
		for d: Array in drops:
			d[1].y += 700 * dt
			d[0] += d[1] * dt
		drops = drops.filter(func(d: Array) -> bool: return d[0].y < 6)
		if far >= 1.0:
			Sound.play("win" if soup > 0.5 else "good")
			end(clampf(soup * 1.05, 0.05, 1.0), 0.5)
		elif soup <= 0.0: # it's a bowl. He takes it anyway
			end(0.05, 0.8)

	func _spill(n: float) -> void:
		soup = maxf(soup - n, 0.0)
		if randf() < 0.5: drops.append([Vector2(signf(tilt) * 40, -170), Vector2(signf(tilt) * randf_range(40, 130), -120)])

	var castle: Node3D

	func _castle() -> Node3D: # it's plywood. It's good plywood
		var b := Kit.Mesher.new().box(Vector3(0, 0.85, 0), Vector3(1.5, 1.7, 0.4), Color("a8a49c"), 2).box(Vector3(0, 0.45, 0.21), Vector3(0.5, 0.9, 0.02), Color("4a3426"), 1)
		for x: float in [-0.8, 0.8]:
			b.box(Vector3(x, 1.05, 0.05), Vector3(0.46, 2.1, 0.5), Color("b4b0a8"), 2)
			for i in 2: b.box(Vector3(x - 0.14 + i * 0.28, 2.18, 0.05), Vector3(0.16, 0.18, 0.5), Color("b4b0a8"))
		for i in 4: b.box(Vector3(-0.42 + i * 0.28, 1.78, 0), Vector3(0.16, 0.18, 0.4), Color("a8a49c"))
		b.bar(Vector3(0.8, 2.1, 0), Vector3(0.8, 2.75, 0), 0.02, Color("6a4a30")).box(Vector3(0.96, 2.62, 0), Vector3(0.32, 0.2, 0.02), Color("a83a32"), 15)
		return Kit.show(b.done())

	func _draw() -> void:
		frame("SOUP", "Left and right: keep it level. %s to hurry." % Controls.key("run"))
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 420))
		var yard := BigDays.field(self, r, 236, "")
		if castle == null: castle = yard.put(_castle(), Vector3.ZERO)
		castle.position = yard.floor_at(793 - far * 260, 228) + Vector3(0, Scenery.HIGH, 0) # coming up
		yard.again()
		yard.show(self, r.position)
		for i in 12: # the war, going on behind him
			var p := a + Vector2(fposmod(i * 83.0 - far * 1500.0, 880.0), 330 + (i * 37) % 46)
			if p.x < a.x + 24 or p.x > a.x + 850: continue
			ConGames.body(self, p, 0.72, Color(["a83a4a", "4a3a8a", "6a4a32", "7a5aa8", "a8b0b8"][i % 5]), Color("8ab070") if i % 5 == 2 else Color("d8a888"), Color("5a4030"), ["", "cone", "horns", "helmet"][i % 4], 1.0 if i % 2 else -1.0)
			draw_line(p + Vector2(20, -44), p + Vector2(20, -44) + Vector2.from_angle(-1.2 + sin(t * 8 + i) * 0.8) * 52, Color(["d8483a", "4a8ad8", "e8c040"][i % 3]), 8)
		var me := a + Vector2(440, 462)
		var b := me + Vector2(tilt * 26, -232)
		Dolls.draw(self, "Norb", me + Vector2(0, -absf(sin(t * 9)) * 5), 1.4, {"face": 0.3, "tip": tilt * 0.12, "walk": 1.6, "left": b + Vector2(-46, 20 - tilt * 34), "right": b + Vector2(46, 20 + tilt * 34)})
		draw_set_transform(b, tilt * 0.75, Vector2.ONE)
		draw_rect(Rect2(-92, 12, 184, 10), Color("8a6440"))
		draw_colored_polygon(PackedVector2Array([Vector2(-52, -24), Vector2(52, -24), Vector2(32, 12), Vector2(-32, 12)]), Color("f0ece0"))
		draw_rect(Rect2(-46 + (1.0 - soup) * 12, -20 + (1.0 - soup) * 28, 92 - (1.0 - soup) * 24, maxf(4.0, soup * 9.0)), Color("d8904a"))
		draw_set_transform(Vector2.ZERO)
		for d: Array in drops: draw_circle(me + d[0], 6, Color("d8904a"))
		if warn > 0.0: # which side it's coming from
			var f := a + Vector2(440 - side * (90 + warn * 420), 250)
			draw_circle(f, 14, Color("d8f040")); draw_line(f, f - Vector2(side * 40, 0), Color(1, 1, 1, 0.5), 8)
			shout(a + Vector2(440 - side * 330, 220), "!", 54, ConGames.RED, Kit.title)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440 - side * 260, 120), said, UI.AMBER, 21)
		bar(a + Vector2(300, 26), 230, far, UI.GREEN); text(a + Vector2(168, 40), "The King", 20, UI.DIM); text(a + Vector2(570, 40), "Soup", 20, UI.DIM); bar(a + Vector2(630, 26), 220, soup, Color("d8904a"))


# ================================================================ dying

class Death extends Mini:
	## It's got steps. It ends several times.
	const KEYS := ["g_left", "g_up", "g_right", "g_down"]
	const MOVES := [["STAGGER", "CLUTCH", "REEL", "SINK"], ["WOBBLE", "REACH", "SPIN", "KNEEL"], ["CRAWL", "\"IS THAT A LIGHT?\"", "ROLL", "TWITCH"]]
	const WORDS := [["\"Tell my mother...\"", "\"...I've left the oven on.\"", "\"It's getting dark.\"", "\"No. That's my hat.\""], ["\"Wait. One more thing.\"", "\"My turnip goes to Kiran.\"", "\"NOT the coat.\"", "\"I can see a farm.\""], ["\"I'm not done.\"", "\"Somebody hold my glasses.\"", "\"Rain...\"", "\"...'s coming.\""]]
	var notes: Array = [] # [when, which, how it went]
	var act := 0
	var from := 0.0 # when this act began
	var hits := 0.0
	var all := 0
	var word := ""
	var word_c := Color.WHITE
	var word_t := 0.0
	var lean := 0.0
	var state := 0 # going, gone (for now)
	var gap := 0.0

	func matters() -> int: return 1

	func beat() -> float: return Shower.by(0.72, 0.54) - act * 0.035

	func auto() -> void: end(1.0)

	func begin() -> void: _act()

	func _act() -> void:
		state = 0
		from = maxf(t, 0.6) + 1.7
		notes.clear()
		var was := -1
		for i in 10 + act * 2:
			if act > 0 and i % 5 == 4: continue # a breath
			var k := randi() % 4
			if k == was: k = (k + 1) % 4
			was = k
			notes.append([from + i * beat(), k, 0])
		all += notes.size()

	func near() -> float: return Shower.by(0.24, 0.16)

	func step(dt: float) -> void:
		if ended: return
		word_t -= dt
		lean = lerpf(lean, PI / 2 if state == 1 else 0.0, 1.0 - exp(-dt * (7.0 if state == 1 else 2.2)))
		if state == 1:
			gap -= dt
			if gap <= 0.0:
				act += 1
				if act >= 3:
					end(clampf(hits / all, 0.05, 1.0))
				else:
					_act()
					_say(["", "He's getting UP!", "He's not FINISHED!"][act], UI.AMBER)
			return
		for n: Array in notes:
			if n[2] == 0 and t > n[0] + near():
				n[2] = -1
				_say("(a cough, at the back)", UI.DIM)
		if notes.all(func(n: Array) -> bool: return n[2] != 0):
			state = 1
			gap = 1.9 if act < 2 else 2.4
			Sound.play("thud")
			Sound.play("cheer", -6.0 + act * 3.0)

	func _say(w: String, c: Color) -> void:
		word = w
		word_c = c
		word_t = 0.7

	func _input(e: InputEvent) -> void:
		if ended or state != 0 or (e is InputEventKey and e.echo): return
		for i in 4:
			if not e.is_action_pressed(KEYS[i]): continue
			get_viewport().set_input_as_handled()
			for n: Array in notes:
				if n[2] != 0: continue
				if absf(t - n[0]) > near() * 1.5: return # nothing's due
				var well: bool = n[1] == i and absf(t - n[0]) <= near()
				n[2] = 1 if well else -1
				if well:
					var k := 1.0 if absf(t - n[0]) < near() * 0.5 else 0.7
					hits += k
					lean = [-0.4, 0.12, 0.4, 0.0][i]
					_say(MOVES[act][i] + ("!" if k == 1.0 else ""), UI.GREEN)
					Sound.play("bassnote", -4.0, [0.8, 1.2, 1.0, 0.65][i])
				else:
					_say("He just sort of STOOD there.", ConGames.RED)
					Sound.play("bad", -10.0)
				return
			return

	func _draw() -> void:
		frame("THE DEATH OF PEASANT THREE", "Press each one as it reaches the ring. Make it last.")
		var a := area.position
		BigDays.field(self, Rect2(a + Vector2(2, 58), Vector2(876, 420)), 232, "death").show(self, a + Vector2(2, 58))
		for i in 13: ConGames.body(self, a + Vector2(38 + i * 67, 316 + (absf(sin(t * 7 + i)) * -9 if state == 1 else 0.0)), 0.55, Color(["a83a4a", "4a3a8a", "6a4a32", "7a5aa8", "a8b0b8"][i % 5]), Color("8ab070") if i % 5 == 2 else Color("d8a888"), Color("5a4030"), ["", "cone", "horns", "helmet"][i % 4])
		draw_circle(a + Vector2(440, 372), 80, Color(1, 0.95, 0.7, 0.16))
		var down := clampf(absf(lean) / (PI / 2), 0.0, 1.0)
		ConGames.norb(self, a + Vector2(440 + (sin(t * 5) * 7 if state == 0 else -70.0 * down), 392 - 14 * down), 1.15, 1.0, true, lean)
		draw_rect(Rect2(a + Vector2(2, 404), Vector2(876, 74)), Color("16161a"))
		var ring := a + Vector2(150, 441)
		draw_circle(ring, 33, Color(1, 1, 1, 0.1)); draw_arc(ring, 33, 0, TAU, 34, UI.AMBER, 5)
		for n: Array in notes:
			var x: float = ring.x + (n[0] - t) * 250.0
			if n[2] != 0 or x > a.x + 850 or x < a.x + 30: continue
			var c := Color(["ffc8e0", "8ad8f0", "ffd86a", "a8e8a0"][n[1]])
			draw_circle(Vector2(x, ring.y), 25, c)
			var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT, Vector2.DOWN][n[1]]
			var p := Vector2(x, ring.y)
			draw_colored_polygon(PackedVector2Array([p + d * 16, p - d * 10 + d.orthogonal() * 14, p - d * 10 - d.orthogonal() * 14]), Color("16202a"))
		if act < 3:
			var w: Array = WORDS[act]
			var i := clampi(int((t - from) / (beat() * 3.2)), 0, 3)
			if state == 0 and t > from - 0.6: ConGames.bubble(self, a + Vector2(440, 112), w[i], UI.TEXT, 25)
			elif state == 1 and act == 2: ConGames.bubble(self, a + Vector2(440, 112), "...He's gone.", UI.AMBER, 26)
		if word_t > 0.0: shout(a + Vector2(440, 196), word, 32, word_c, Kit.title)
		text(a + Vector2(640, 40), "Applause", 20, UI.DIM); bar(a + Vector2(726, 26), 130, hits / maxf(all, 1.0), UI.GREEN)


# ================================================================ the robot

static func robot(g: Game) -> void:
	for w: String in ["duel", "joust", "soup", "death"]:
		var m := play(w)
		g.ui.over.add_child(m)
		m.area = Rect2(200, 130, 880, 540)
		for i in 5000:
			if m.ended: break
			m.t += 0.03
			m.step(0.03)
		if not m.ended: push_error("ROBOT FAILED: %s never ends" % w)
		m.queue_free()
	box()["open"] = true
	box()["died"] = true
	await g.go("pudding", "circuit")
	if not g.place.things.has("bd_van"): push_error("ROBOT FAILED: no van")
	await g.story.use("bd_van")
	if G.place != REALM: push_error("ROBOT FAILED: the van didn't go")
	for id: String in ["bd_lists", "bd_soup", "bd_ringboard"]: await g.story.use(id)
	if box().get("best", {}).size() != 2: push_error("ROBOT FAILED: nothing kept")
	await BigDays.new(g.story).bridge()
	if not medal("bd_bridge"): push_error("ROBOT FAILED: the bridge")
	await g.story.use("bd_vanhome")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck in the Realm")


## The field they're all on: `down` is how far down the picture it begins, and `what` is whatever else is there.
static func field(m: Mini, r: Rect2, down: float, what: String) -> Scenery:
	if m.has_meta("field"): return m.get_meta("field")
	var s := Scenery.new(m, r.size, down, {"sky": Looker.sky(Color("d88a5a") if what == "death" else Color("a8c8d8")), "night": Looker.dark()})
	m.set_meta("field", s)
	s.ground(Looker.ground(Color("7a8a4a")), 6, 0.4)
	for i in 13: s.prop("bush" if i % 3 else "pine", 20 + i * 70, down - 6, {} if i % 3 else {"s": 0.42 + (i % 2) * 0.12}, i * 40.0, 1.5 if i % 3 else 1.0)
	if what == "death": # it's a good evening for it
		s.m.ball(s.far_at(438, down - 40, 6.0), Vector3(1.7, 1.7, 0.1), Color("ffd890"), 0, 1.0, 12, 28)
	if what == "ring":
		s.m.box(s.floor_at(438, 354), Vector3(7.6, 0.04, 3.4), Color("a88a5c"), 12)
		for x: float in [160.0, 716.0]:
			s.m.bar(s.floor_at(x, 306), s.floor_at(x, 306) + Vector3(0, 2.7, 0), 0.05, Color("8a6440"), 1)
			s.m.box(s.floor_at(x, 306) + Vector3(0.36, 2.35, 0), Vector3(0.7, 0.6, 0.03), Color("a83a32") if x < 400 else Color("4a3a8a"), 15)
	return s
