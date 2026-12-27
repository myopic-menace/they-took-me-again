class_name Everybody
extends Verity
## SPOILERS. Chapter eleven, Everybody Else: for once the story's over, Dad's home, and Mom's had her birthday. They go to Niagara for
## a night, somebody calls to ask whether there's a responsible adult at home, and Norb says no. So the Vleem fetch everybody in. They
## leave him, and he's insulted. He's the responsible adult.
## Case ch11, steps ev_*. The small games are in everybody_games.gd. How it goes: docs/spoilers/everybody-SPOILERS.md

const ASIDES := ["ev"]
const HATS := [["ev_l", "The Learner's Hat", "It's got an L on it. It stands for \"LET him, he's trying\". Zib had a spare.", "won"]]
const LOOKS := {"Mr. Elver": {"alien": true, "skin": "5a8a86", "tie": "e8e0d0", "eyes": 2, "glasses": "2a2c30", "tall": 1.3, "wide": 0.72}}
const NAMES := {"Mr. Elver": "8ad0c8", "Voice": "c8b0e8", "Everybody": "ffd86a"}
const MEDALS := {
	"ev_sign": ["Speaking", "They asked if there was one. I looked around. It was me.", "See Everybody Else through to the end."],
	"ev_off": ["Last One Out", "Five things, left on. One man, turning them off.", "In Everybody Else, turn off everything that's been left on."]}
const NEWS := {"ch11": {"when": ["after", 999], "case": "ch11", "say": ["There's a suitcase in the hall", "It's Mother's. It's packed. It's in The Files ({board})."]}}
const FACTS := [
	"Niagara Falls moves back about a foot a year. It's leaving. It's just being polite about it.",
	"If the Sun went out, it'd be eight minutes before anybody knew. I'd want it in writing.",
	"There's a man whose job is to call the Moon and see how far away it is. It's always \"a little farther\".",
	"The sunsets on Mars are blue. So one of us has got it the wrong way around.",
	"A shepherd moon is a little one that keeps a planet's rings tidy. Nobody ASKED it to. It just goes around.",
	["@Mom", "The first babysitter's list had two things on it. They were both \"don't\"."],
	["@Mrs. Hendershot", "A night watchman used to shout \"All's well\", every hour. It woke EVERYBODY up. But they felt better."],
	["ship", "There's no up in space. That's why the signs are all so nervous."],
]

const CASES := [
	{"id": "ch11", "from": 7, "needs": ["ch10"], "sticker": "saucer", "gift": "ev_l", "tell": 1, "title": "Everybody Else", "lead": "There's a suitcase in the hall. It's Mother's. It's got her good shoes in it. Nobody in this house has ever PACKED anything.",
		"post": ["NOTHING HAPPENED FRIDAY", "Everybody agrees", "Nobody can remember a thing about Friday. The Sheriff says that's how you know it was quiet. A man on Maple Street, asked if he saw anything, said \"No,\" and then said it again."],
		"stops": [
			{"at": "momcar", "place": "pudding", "hint": "Mom's car, in the driveway. The trunk's open. There's 214 miles on it, and somebody's planning a 215th.", "got": "A map, a thermos, and two tickets for a boat.", "talk": [["Norb", "There's a map in here. There's a thermos. There's a sandwich with \"WALT\" on it."], ["Norb", "And two tickets. \"The Lady Of The Fog. Bring a coat.\" ...It's a boat."], ["Norb", "They're not bringing a chair in. They're not going to the dump. They're going out."]]},
			{"at": "@Mom", "place": "pudding", "hint": "Mom's in the kitchen, with her good coat on. INDOORS.", "got": "\"You're in charge.\" That's what she said. I laughed.", "talk": [["Norb", "Mother. There's a suitcase in the hall."], ["Mom", "I know, hon. It's mine."], ["Norb", "Is it for the casseroles?"], ["Mom", "It's Niagara Falls. Your father got it for my birthday. It's only the one night."], ["Mom", "We were going to go the week after the wedding. He's had it on his list."], ["Norb", "That's thirty five YEARS, Mother."], ["Mom", "He was in a line, hon."]], "story": "ev_list"}],
		"at": "@Mom", "place": "pudding", "hint": "One page left in the file. It says \"WHY NOT ME?\" Mom's in the kitchen. It's peas.", "talk": [["Mom", "Pencil out at the table, hon?"], ["Norb", "It's the last question. I've got everything but the last question."], ["Norb", "They took the whole town. They took Brad. Why didn't they want me?"], ["Mom", "Well. What did you put?"]],
		"q": ["They just forgot", "I'm the responsible ADULT", "I know too MUCH"], "right": 1,
		"wrong": ["Nobody forgot you, sweetheart. Have another look at it.", "", "You know a great deal, hon. It isn't that."],
		"after": [["Mom", "There. That wasn't so hard to spell."], ["Norb", "You could have TOLD me it was me."], ["Mom", "I did, hon. By the door."], [null, "go:Mom:sink"], [null, "ring"], ["Mom", "Would you get that? My hands are wet."], [null, "go:Norb:phone"], ["Norb", "Hello?"], ["Voice", "Good evening. This is a courtesy call. Is there a responsible adult at this address?"], ["Norb", "...Speaking."], ["Voice", "Oh, good. It's only that we're one short."], ["Norb", "One what?"], ["Mom", "Who'd like some more peas?"], ["Little Vleem", "ME."], ["Norb", "...Can I call you back?"]],
		"truth": "They can't take whoever's in charge. It goes around them. It went around me twice.", "end": "Zib came for the little one on Sunday. It didn't want to go. It said, \"Well, ACTUALLY.\" I had to go and stand in the yard."},
]
const LIST := [
	["ev_bye", "See them off", "They're in the living room, with their coats on. Mom's checking the stove from here.", "@Mom"],
	["ev_read", "Read the list", "It's on the fridge. Eleven things. She's NUMBERED them.", "fridge"],
	["ev_rang", "Answer the phone", "It's in the living room. Nobody calls at this time. That's when they'd call.", "phone"]]
const TOWN := [
	["ev_ida", "Read Mrs. Hendershot's logbook", "Next door, on her desk, in the back room. She'll have it to the minute.", "idalog"],
	["ev_dale", "See if the Sheriff's in", "He's always in. He's in even when he's out.", "ev_t_dale"],
	["ev_dot", "Try the Gulp 'n' Go", "It's open all night. It's a LAW, nearly.", "ev_t_dot"],
	["ev_brad", "Look in on Brad", "His hatchback, by the pumps. There's a light on in it.", "bradvan"],
	["ev_wanda", "Look for Wanda", "The diner. She hasn't had a morning off since 1991.", "ev_t_wanda"]]
const SHIP := [
	["ev_s_ida", "Settle Mrs. Hendershot", "She keeps looking for a window.", "@Mrs. Hendershot"],
	["ev_s_dale", "Settle the Sheriff", "He's got his back to a corner. He's making sure it STAYS a corner.", "@Sheriff Buckley"],
	["ev_s_dot", "Settle Dot", "She hasn't said anything. She's saying it louder than usual.", "@Dot"],
	["ev_s_brad", "Settle Brad", "He's explaining to a wall that it isn't one.", "@Brad"],
	["ev_s_wanda", "Settle Wanda", "She's giving a plant its third refill.", "@Wanda"]]
## What's been left on, and what he says when he turns it off. The last is how it goes on the form.
const ON := {
	"sprinkler": ["The sprinkler", "It's been on all night. The gnomes are up to their belts. ...Off. There.", "the sprinkler", "squeak"],
	"mower": ["Steve's mower", "It's mowing by itself. It's done the lawn, and the driveway, and some of the street. ...Whoa, boy. Whoa.", "a lawnmower. By the REINS", "clunk"],
	"pump": ["Pump four", "Four hundred and eleven dollars. It's been filling the same bucket since last night. ...Click.", "the gas", "clunk"],
	"copcar": ["The cruiser's lights", "They've been going around all night, with nobody in them. It's the saddest DISCO in Ohio. ...Off.", "a police car", "beep"],
	"jukebox": ["The jukebox", "Eleven hours of \"Achy Breaky Orbit\", to an empty room. Nobody should have to SING to that. ...Goodnight.", "a jukebox. I said goodnight to it", "tick"]}
## The same, when there's snow on the ground.
const ON_ICE := {
	"sprinkler": "It's been on all night, in this. The gnomes have all got icicles. One of them's a chandelier. ...Off. There.",
	"mower": "It's mowing by itself. It's done the snow. It's done it in stripes. ...Whoa, boy. Whoa."}

var _count := 0.0
var _at := 0


static func box() -> Dictionary: return Extras.box("ev")
static func over() -> bool: return int(G.cases.get("ch11", 0)) == -1
static func play(which: String) -> Mini: return EverybodyGames.play(which)
static func steps(s_: Story) -> Array: return Everybody.new(s_)._steps()
static func medal(id: String) -> bool: return id == "ev_sign" and over() or id == "ev_off" and int(box().get("off", 0)) >= ON.size()


static func about(who: String) -> Array:
	if not over(): return []
	return {"Mom": ["She had me down as the one in charge. She's had me down for years. She never crossed it out."], "Dad": ["He's been to Niagara Falls. He was ninth in line. He says the people in it were lovely."],
		"Mrs. Hendershot": ["She can't sleep till she's said goodnight to the street. By name."], "Sheriff Buckley": ["He's got a night-light. It's for the prisoners."], "Dot": ["She can't sleep unless something's humming. Low."],
		"Wanda": ["There's a stool under the counter. It's for when it's quiet. She's used it now. I saw."], "Brad": ["He's looking after a rabbit for somebody."]}.get(who, [])


## Nobody drives, while there's nobody to.
static func no_cars(_p: Place, _at: Vector3) -> bool: return Game.me != null and Game.me.story != null and Game.me.story.now.get("id", "") == "ev_town"


## What's there once it's over: the slip, on the fridge, under a magnet.
static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or not over() or p.things.has("ev_slip"): return
	p.put("ev_slip", 14.7, 28.09, 0, {}, Places.u("ev_slip", "The pink copy", "\"RESPONSIBLE ADULT: N. Plunkett.\" She's put it next to my drawing of a saucer. I was SIX when I did the saucer.", {"reach": 1.5, "free": true}))


static func hello(s: Story, who: String) -> bool:
	if not _has(who): return false
	for f: GDScript in Extras.having("hello"):
		if f != Everybody and f != Candle and await f.call("hello", s, who): return true
	return await _told(s, who)


const AFTER := {
	"Brad": [["Brad", "Hey. Random question. If somebody found a rabbit. Like, a stuffed one."], ["Norb", "I'd say it was in good hands."], ["Brad", "..."], ["Brad", "Cool. Cool cool. It's for a friend."]],
	"Dot": [["Dot", "I slept through my break."], ["Norb", "How was it?"], ["Dot", "Somebody was humming."]],
	"Wanda": [["Wanda", "I sat down yesterday. On my stool. In the middle of lunch."], ["Norb", "What happened?"], ["Wanda", "Nothing, sugar. They all got their own coffee. I've been furious ever since."]],
	"Sheriff Buckley": [["Sheriff Buckley", "Somebody turned my lights off, Friday."], ["Norb", "Did they leave the little one on?"], ["Sheriff Buckley", "...That's for the prisoners."], ["Norb", "I know, Dale."]],
	"Mrs. Hendershot": [["Mrs. Hendershot", "There's a gap in my book, dear. Friday. It only says \"Norbert is wrong,\" and I don't know what about."], ["Norb", "It was probably a typo."], ["Mrs. Hendershot", "I've framed it."]]}


static func _has(who: String) -> bool: return G.hero == "Norb" and over() and AFTER.has(who) and not box().get("said_" + who, false)


static func _told(s: Story, who: String) -> bool:
	box()["said_" + who] = true
	await s._case_talk(AFTER[who])
	return true


# ================================================================ things

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "ev_l": return false
	var c := Color("f4f0e6")
	m.ball(Vector3(0, y + 0.0, 0), Vector3(0.172, 0.14, 0.18), c, 0, 0, 10, 16).cyl(Vector3(0, y - 0.02, 0.02), 0.19, 0.185, 0.02, c.darkened(0.12), 0, 0, 18)
	m.box(Vector3(0, y + 0.1, 0.165), Vector3(0.15, 0.15, 0.012), Color("ffffff")).box(Vector3(-0.028, y + 0.1, 0.174), Vector3(0.03, 0.11, 0.008), Color("c8241c")).box(Vector3(0.008, y + 0.06, 0.174), Vector3(0.075, 0.03, 0.008), Color("c8241c"))
	m.bar(Vector3(0, y + 0.13, 0), Vector3(0, y + 0.24, -0.02), 0.006, Color("8a8e92")).ball(Vector3(0, y + 0.25, -0.02), Vector3(0.02, 0.02, 0.02), Color("ffb84a"), 0, 1.2)
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"ev_tag": # a pink card, on a little wire stand, where somebody used to be
			m.size = Vector3(0.4, 1.0, 0.4)
			m.cyl(Vector3.ZERO, 0.13, 0.12, 0.03, Color("8a86ac"), 0, 0, 14).bar(Vector3(0, 0.03, 0), Vector3(0, 0.78, 0), 0.012, Color("b8b4d0"))
			m.at(Vector3(0, 0.92, 0.01), Vector3(-12, 0, 4)).box(Vector3.ZERO, Vector3(0.44, 0.32, 0.015), Color("ff9ac0")).say(Vector3(0, 0.04, 0.012), Vector3.ZERO, "UNATTENDED", 0.062, Color("5a1a3a"), "bold").say(Vector3(0, -0.07, 0.012), Vector3.ZERO, "we've got them", 0.05, Color("5a1a3a"), "hand").at()
		"ev_x": # an X, in chalk
			m.size = Vector3(1.2, 0.02, 1.2)
			m.swept(Vector3(0, 0.004, 0), 1.8, 1.8)
			for a: float in [45.0, -45.0]: m.at(Vector3(0, 0.012, 0), Vector3(0, a, 0)).box(Vector3.ZERO, Vector3(1.3, 0.008, 0.14), Color("f4f4f0"), 0, 0.03).at()
		"ev_lump": # somebody small, under a blanket
			m.size = Vector3(0.9, 0.5, 0.5)
			m.soft(Vector3(0, 0.14, 0), Vector3(0.8, 0.26, 0.42), 0.12, Color("c8a05a")).soft(Vector3(-0.2, 0.24, 0), Vector3(0.3, 0.26, 0.3), 0.12, Color("d0a862"))
			for i in 4: m.box(Vector3(-0.24 + i * 0.17, 0.285 if i > 1 else 0.33, 0.0), Vector3(0.03, 0.02, 0.3), Color("a8402e"))
			m.bar(Vector3(-0.3, 0.33, 0.03), Vector3(-0.36, 0.47, 0.05), 0.012, Color("b890b8")).ball(Vector3(-0.365, 0.49, 0.05), Vector3(0.028, 0.028, 0.028), Color("b890b8"))
		"ev_cart": # out of the grocery's parking lot
			m.size = Vector3(0.8, 1.0, 1.1)
			var c := Color("9aa2a8")
			for x: float in [-0.3, 0.3]:
				for z: float in [-0.4, 0.4]: m.ball(Vector3(x, 0.07, z), Vector3(0.035, 0.07, 0.07), Color("2a2c30"))
				m.bar(Vector3(x, 0.14, -0.42), Vector3(x, 0.14, 0.42), 0.02, c).bar(Vector3(x, 0.14, -0.4), Vector3(x, 0.98, -0.5), 0.02, c)
				for k in 4: m.bar(Vector3(x, 0.36 + k * 0.13, -0.45), Vector3(x, 0.36 + k * 0.13, 0.5), 0.011, c)
			for k in 7: m.bar(Vector3(-0.3 + k * 0.1, 0.34, 0.5), Vector3(-0.3 + k * 0.1, 0.76, 0.52), 0.011, c)
			m.box(Vector3(0, 0.34, 0.02), Vector3(0.6, 0.02, 0.94), c.darkened(0.2)).bar(Vector3(-0.32, 0.98, -0.5), Vector3(0.32, 0.98, -0.5), 0.03, Color("c84a42"))
		"ev_slip":
			m.size = Vector3(0.4, 1.7, 0.1)
			m.box(Vector3(0, 1.45, 0.01), Vector3(0.26, 0.36, 0.008), Color("ffa8c8")).box(Vector3(0.24, 1.5, 0.01), Vector3(0.18, 0.2, 0.008), Color("fffbe8"))
			m.say(Vector3(0, 1.54, 0.017), Vector3.ZERO, "RESPONSIBLE", 0.034, Color("5a1a3a"), "bold").say(Vector3(0, 1.49, 0.017), Vector3.ZERO, "ADULT", 0.034, Color("5a1a3a"), "bold").say(Vector3(0, 1.37, 0.017), Vector3.ZERO, "N. Plunkett", 0.045, Color("26222a"), "hand")
			m.ball(Vector3(0, 1.62, 0.02), Vector3(0.018, 0.018, 0.012), Color("c84a42")).ball(Vector3(0.24, 1.48, 0.018), Vector3(0.05, 0.016, 0.004), Color("7a9ac4")).ball(Vector3(0.24, 1.5, 0.018), Vector3(0.02, 0.018, 0.004), Color("9ac8a8"))
		_: return false
	return true


# ================================================================ telling it

func _open(wait := 1.0) -> void:
	g.lock()
	g.ui.fade(0.0, 1.2)
	await g.wait(wait)
	g.loose()


func _again(l: Array) -> void:
	_at += 1
	g.bark(l[_at % l.size()])


func _next(l: Array) -> String:
	for q: Array in l: if not G.did(q[0]): return q[3]
	return ""


func _empty() -> void:
	for n: String in g.place.folk.keys(): g.place.drop(n)


# ---------------------------------------------------------------- THURSDAY

func _house() -> void:
	if G.place != "pudding" or s.now.id != "ev_list": return
	for n: String in ["Mom", "Dad"]: g.place.drop(n)
	if G.did("ev_bye"):
		if g.place.things.has("momcar"): g.place.remove("momcar")
		return
	_put("Mom", 12.4, 30.8, 200)
	_put("Dad", 11.2, 31.6, 150)


func _list_run() -> void:
	await _open()
	if G.did("ev_bye"): return
	await talk([["Dad", "There's a line for the boat, champ. They say it goes all the way around the gift shop."], ["Norb", "And you want to be in it?"], ["Dad", "I've had my eye on it for years."]])


func _bye() -> void:
	await talk([["Mom", "There's meatloaf in the blue one. There's meatloaf in the other blue one. The list's on the fridge."], ["Norb", "What if something happens?"], ["Mom", "It's Pudding Falls, hon."], ["Norb", "That's what I'm saying."], ["Mom", "You're in charge."], ["Norb", "Of what?"], ["Mom", "Well. Everybody."], ["Norb", "Ha. HA. Good one, Mother."], ["Mom", "..."]])
	var i := await pick("ev_bye", ["\"What do I do if it rains?\"", "\"Define 'everybody'.\"", "\"Have a nice time.\""])
	await talk([[["Mom", "You let it, hon."]], [["Mom", "You'll know them when you see them."]], [["Mom", "..."], ["Mom", "Walt, did you hear that? Get in the car before he takes it back."]]][i])
	await talk([["Mom", "And if the phone rings, you don't tell them there's nobody home."], ["Norb", "I KNOW, Mother. I'm thirty four."], ["Mom", "I know you are. Look at you. With your own key."], ["Dad", "Two hundred and fourteen miles, on that car. She'll want to stretch her legs."]])
	g.lock()
	await g.ui.fade(1.0, 0.5)
	Sound.play("door")
	for n: String in ["Mom", "Dad"]: g.place.drop(n)
	if g.place.things.has("momcar"): g.place.remove("momcar")
	g.set_hour(18.4, true)
	await g.wait(0.9)
	Sound.play("horn", -10.0)
	g.ui.fade(0.0, 0.8)
	g.loose()
	s.done("ev_bye")


func _read() -> void:
	if not G.did("ev_bye"):
		_again(["\"ELEVEN THINGS.\" I'll read it when she's gone. If she sees me read it, she'll add to it.", "They're standing by the door. They've got COATS on."])
		return
	if G.did("ev_read"):
		_again(["Number three's \"Go to bed.\" I'm SAVING it.", "I've sniffed number eleven. It's Sunday's gravy."])
		return
	await talk([["Norb", "\"ELEVEN THINGS.\" It's not a list. It's a protocol."], ["Norb", "\"One. Eat something.\" \"Two. Eat something else.\" \"Three. Go to bed.\" ...I've been training for this my whole life."], ["Norb", "\"Eleven.\" There's gravy on eleven. It goes right across."],
		["Norb", "It says \"SIGN\". And then it's gravy. And then it says \"OR THEY'LL\". And then it's a lot of gravy."], ["Norb", "They'll WHAT?"], ["Norb", "...It'll be a package. I'll sign for it when it knocks."]])
	Sound.play("paper")
	g.lock()
	await g.ui.fade(1.0, 0.7)
	g.set_hour(21.23, true)
	if not g.robot: await g.ui.title("9:14 PM.", "One And Two, Done. Twice", 2.4)
	g.ui.fade(0.0, 0.8)
	g.loose()
	s.done("ev_read")
	_count = 0.0


func _ringing(dt: float) -> void:
	if not G.did("ev_read") or G.did("ev_rang"): return
	_count -= dt
	if _count > 0.0: return
	_count = 2.6
	Sound.play("ring", -6.0)


func _phone() -> void:
	if not G.did("ev_read"):
		g.bark("It's not ringing. I'm not going to START something.")
		return
	await talk([["Norb", "..."], ["Voice", "Good evening. This is a courtesy call. Is there a responsible adult at this address?"], ["Norb", "Who wants to know?"], ["Voice", "It's only for the form."], ["Norb", "(She said don't tell them there's nobody home. She never said what to do if they asked for an adult.)"]])
	var i := await pick("ev_said", ["\"No. There isn't one.\"", "\"Not here. There never has been.\"", "\"That's classified. It's a no.\""])
	await talk([["Voice", ["Not one? Not even a small one?", "Never? Goodness. How have you all managed?", "Is that the \"no\", at the end there?"][i]], ["Norb", ["You heard me. It's just some guy.", "We've been lucky.", "That's a matter of public record."][i]], ["Voice", "Then I'll put \"none\". Sorry to have bothered you. Somebody will be along."], ["Norb", "Who'll be along?"], [null, "tick"], ["Norb", "They hung up."],
		["Norb", "Ha. They got NOTHING out of me. Name, rank, nothing."], ["Norb", "...Number three. Bed."]])
	s.done("ev_rang")


# ---------------------------------------------------------------- FRIDAY

func _nobody() -> void:
	if s.now.id != "ev_town": return
	_empty()
	if G.place != "pudding": return
	var p := g.place
	if p.things.has("momcar"): p.remove("momcar")
	for q: Array in [["ev_t_dale", 79.6, 29.2], ["ev_t_dot", 37.0, 58.6], ["ev_t_wanda", 12.4, 57.0]]:
		if not p.things.has(q[0]): p.put("ev_tag", q[1], q[2], 0, {}, Places.u(q[0], "A pink card", "", {"reach": 2.0, "free": true}))
	if _all_seen() and not p.things.has("ev_x"): p.put("ev_x", X.x, X.y, 0, {}, Places.u("ev_x", "The X", "", {"reach": 1.4, "free": true}))
	_sub()


const X := Vector2(17.6, 38.8)


## Whoever else would've turned up. There isn't anybody.
func _still(_dt: float) -> void:
	for n: String in g.place.folk.keys():
		if n != "Zib": g.place.drop(n)


func _town_run() -> void:
	Sound.music("")
	await _open()
	if G.did("ev_ida") or G.did("ev_dale") or G.did("ev_dot") or G.did("ev_brad") or G.did("ev_wanda"): return
	await talk([["Norb", "It's quiet."], ["Norb", "There's no mower going... no, there IS a mower. There's nobody on the other end of it."], ["Norb", "There's no traffic. There's no Steve. There's nobody telling me to have a nice day."], ["Norb", "...Hello?"]])


func _all_seen() -> bool: return TOWN.all(func(q: Array) -> bool: return G.did(q[0]))
func _off() -> int: return ON.keys().filter(func(k: String) -> bool: return G.did("ev_off_" + k)).size()


func _sub() -> void:
	var n := _off()
	if n == 0 or s.now.id != "ev_town" or _all_seen(): return
	var l: Array = TOWN.filter(func(q: Array) -> bool: return not G.did(q[0]))
	s.now["sub"] = "%s  Left on, and turned off: %d of %d." % [l[0][2], n, ON.size()]
	g.ui.goal(l[0][1], s.now.sub)


func _turn_off(k: String) -> void:
	if G.did("ev_off_" + k):
		_again(["It's off. I checked. I checked twice.", "Off. You're WELCOME, everybody."])
		return
	Sound.play(ON[k][3])
	G.flags["ev_off_" + k] = true
	box()["off"] = maxi(int(box().get("off", 0)), _off())
	g.bark(ON_ICE.get(k, ON[k][1]) if Seasons.white(g.place) else ON[k][1])
	if _off() == ON.size(): g.ui.toast("Everything's off", "The gas, the lights, the lawn and the music.", UI.GREEN)
	_sub()


## The more of them there are, the worse he takes it.
func _taken() -> void:
	var n: int = TOWN.filter(func(q: Array) -> bool: return G.did(q[0])).size()
	await talk([[["Norb", "They're back. They've come back. I'll be next. I should get my good robe."]], [["Norb", "Any minute now. I'll just stand here, and look... TAKEABLE."]],
		[["Norb", "That's three of them. I'm standing in the open. I've got my arms out."], ["Norb", "...HELLO?"]],
		[["Norb", "They took everybody. They took people who don't even BELIEVE in them."], ["Norb", "I've got a map of their parking. I've been up there. I know Plorb's middle name."]],
		[["Norb", "That's it. That's the whole town. They took the whole town, and they looked at me, and they went, \"No, we're good.\""], ["Norb", "They took everybody EXCEPT me."], ["Norb", "Okay. If they want something they can find... There's chalk in this robe. I'm going to give them a target."]]][mini(n, 4)])


func _found(id: String) -> void:
	await _taken()
	s.done(id)
	if _all_seen() and G.place == "pudding":
		if not g.place.things.has("ev_x"): g.place.put("ev_x", X.x, X.y, 0, {}, Places.u("ev_x", "The X", "", {"reach": 1.4, "free": true}))
	else: _sub()


func _ida() -> void:
	if G.did("ev_ida"):
		_again(["\"Oh, now it's my t\". She never leaves a word like that. She crosses her T's twice.", "Every page ends the same. \"All quiet. Goodnight, street.\" Every one. For thirty years."])
		return
	await talk([["Norb", "Her pen's on the floor. She'd never leave a pen."], ["Norb", "\"9:14 PM. Norbert is on the telephone. He is shaking his head.\""], ["Norb", "\"9:16. A light over the street. The Sheriff goes up. He says excuse me to the tree.\""], ["Norb", "\"9:18. Wanda goes up. She's taken her apron off. 9:19. Regular Steve goes up. He is pretending to be surprised.\""], ["Norb", "\"9:21. Oh, now it's my t\""], ["Norb", "..."],
		["Norb", "She was TAKING NOTES. While it was happening. That's the bravest thing I've ever read."], ["Norb", "The page before's got an ending. They all have. \"11:00. All quiet. Goodnight, street.\" She's written it every night. She doesn't sleep till she has."]])
	await _found("ev_ida")


func _dale() -> void:
	if G.did("ev_dale"):
		_again(["\"FOR PRISONERS.\" It's shaped like a little moon. It's warm.", "The cell's empty. It's got a mint on the pillow. He does TURNDOWN SERVICE."])
		return
	await talk([["Norb", "It's a pink card. \"UNATTENDED. WE'VE GOT THEM.\" It's where his chair's gone cold."], ["Norb", "Unattended? He's a sheriff. He's the one who attends."], ["Norb", "His hat's gone. His little pillow's gone. The top drawer's open."], ["Norb", "There's a night-light in it. It's a moon. There's a label. \"FOR PRISONERS.\""], ["Norb", "He hasn't had a prisoner since 1998. It's PLUGGED IN."]])
	await _found("ev_dale")


func _dot() -> void:
	if G.did("ev_dot"):
		_again(["\"BACK IN 5. (I won't be.)\" She knew.", "I've listened to side two. It's still pump four. There's a part where a truck goes past. It's really moving."])
		return
	await talk([["Norb", "\"BACK IN 5. (I won't be.)\" That one isn't theirs. That's Dot's. She's got a stack of them."], ["Norb", "She's left her tape player going. It's not even music. It's just a hum."], ["Norb", "\"PUMP FOUR. 60 MIN. FOR SLEEPING.\" It's in her writing. It's nearly worn out."], ["Norb", "She's taped a gas pump. ...It's the only thing in there that never asks her for a key."]])
	await _found("ev_dot")


func _brad() -> void:
	if G.did("ev_brad"):
		_again(["The seat belt's still done up. On the passenger side. It's a very SMALL seat belt.", "I've got the rabbit. I've got it in my inside pocket. With the good pencils."])
		return
	await talk([["Norb", "There's a card on the windshield. \"UNATTENDED.\" The ring light's on. It's still recording."], ["Brad", "\"...and it's a BLIMP, okay? It's always a blimp. It's coming down. It's a really quiet bl\""], ["Norb", "There's somebody in the passenger seat. With a seat belt on."], ["Norb", "It's a rabbit. One of the ears has been loved right OFF it. It's got a tag. \"IF LOST, I'M NOT. I'M WITH BRAD.\""], ["Norb", "I'm taking this into custody. For its own protection."]])
	await _found("ev_brad")


func _wanda() -> void:
	if G.did("ev_wanda"):
		_again(["\"FOR WHEN IT'S QUIET.\" It's got a cushion. It's never been squashed.", "It IS quiet. I nearly sat on it. It isn't mine."])
		return
	await talk([["Norb", "There's an apron, folded up. There's forty pies, and nobody to say \"sugar\"."], ["Norb", "There's a stool behind here. Under the counter, pushed right back. It's got a cushion on it."], ["Norb", "The price is still on. \"$14. 1991.\" And there's a card. \"FOR WHEN IT'S QUIET.\""], ["Norb", "There isn't a dent in it. Nobody's USED it."], ["Norb", "...I've been in here every day for ten years. I've never once let it be quiet."]])
	await _found("ev_wanda")


func _be_taken() -> void:
	g.lock()
	g.norb.position = Vector3(X.x, 0, X.y)
	g.norb.turn(0.0)
	g.cam(Vector3(X.x, 0, X.y), 9.0)
	g.norb.pose = "cheer"
	await say("Norb", "I'M DOWN HERE! IT'S ME! I'VE GOT NOTHING ON THIS WEEKEND!")
	g.hush()
	await g.wait(1.2)
	await say("Norb", "I'VE BEEN BEFORE! I KNOW WHERE THE BATHROOM IS!")
	g.hush()
	await g.wait(1.4)
	g.norb.pose = "stand"
	await say("Norb", "...I'd be really GOOD at it.")
	g.hush()
	await g.wait(1.0)
	Sound.play("whoosh")
	await g.wait(0.5)
	var car := g.place.put("hatchback", X.x + 3.6, X.y - 0.2, 20, {"c": "8ac0a8", "t": "L"}, {"id": "ev_car", "free": true})
	if not g.robot:
		car.position = Vector3(X.x + 3.6, 7.0, X.y - 6.0)
		var tw := g.create_tween()
		tw.tween_property(car, "position", Vector3(X.x + 3.6, 0.9, X.y - 1.4), 1.1)
		tw.tween_property(car, "position", Vector3(X.x + 3.6, 0.0, X.y - 0.2), 0.35).set_trans(Tween.TRANS_BOUNCE)
		await tw.finished
	Sound.play("thud")
	g.stage.shake = 0.4
	var z := _put("Zib", X.x + 1.2, X.y - 1.3, 210, "cheer")
	g.face(z, g.norb)
	g.face(g.norb, z)
	g.loose()
	await talk([["Zib", "Norb! Did you see? I parked! There was a whole park, and I got it IN there!"], ["Norb", "They took everybody."], [func() -> void: z.pose = "stand"], ["Zib", "I know! It's really full! They sent me down for a last look around. In case we'd left somebody."], ["Norb", "You left me."], ["Zib", "..."], ["Zib", "No. I asked. You're not on the list."]])
	var i := await pick("ev_theory", ["\"It's because I know too much.\"", "\"I'm still filed as a cow.\"", "\"They couldn't get the beam around me.\""])
	await talk([["Zib", ["It doesn't say that. I looked under \"MUCH\".", "They fixed that. You got a card. It had a cow on it.", "It went around you. I saw it on the screen. It went around you twice."][i]], ["Zib", "It doesn't say anything. Everybody's got a name and a check mark. And then at the bottom there's just a line. With nothing on it."], ["Norb", "They've left me blank."], ["Norb", "Take me up there. I want to speak to somebody. I want to be asked."],
		["Zib", "I can't. I've only got the L. I'm not allowed to fly it without somebody next to me."], ["Norb", "Without who?"], ["Zib", "A responsible adult."], ["Norb", "..."], [func() -> void:
			g.norb.turn(deg_to_rad(90))
			await g.wait(0.7)
			g.norb.turn(deg_to_rad(-90))
			await g.wait(0.7)
			g.face(g.norb, z)], ["Norb", "HOW responsible?"], ["Zib", "It doesn't say."], ["Norb", "I've got a library card."], ["Zib", "Get IN!"]])
	s.done("ev_flown")


func _up() -> void:
	await g.ui.fade(1.0, 0.6)
	g.cam_back()
	await g.play(play("learner"))


# ---------------------------------------------------------------- UPSTAIRS

const HERE := {"Sheriff Buckley": [13.0, 5.4, 60], "Mrs. Hendershot": [13.0, 8.2, 270], "Wanda": [13.7, 10.3, 230], "Kiran": [19.6, 5.5, 160], "Ms. Quill": [14.3, 8.2, 60], "Dot": [17.4, 11.2, 180], "Gus": [15.6, 11.2, 200], "Brad": [22.2, 9.6, 90], "Regular Steve": [19.4, 11.2, 330]}
const BENCH := [["Sheriff Buckley", 13.5], ["Kiran", 14.4], ["Mrs. Hendershot", 15.3], ["Wanda", 16.5], ["Brad", 17.4], ["Dot", 18.3]]


func _ship() -> void:
	if G.place != "ship" or s.now.id != "ev_ship": return
	var p := g.place
	p.lock("wait_door", "I can't leave. I've only just got here. I only just got in.")
	p.lock("exam_wait", "It says \"STAFF\". It used to say \"NORBERT\". They've moved on.")
	_empty()
	for n: String in HERE:
		if n in ["Gus", "Ms. Quill", "Regular Steve"] or not G.did("ev_sat") or not G.did("ev_s_" + _key(n)) and n != "Kiran": _put(n, HERE[n][0], HERE[n][1], HERE[n][2])
	if G.did("ev_sat"):
		for q: Array in BENCH:
			if q[0] == "Kiran" or G.did("ev_s_" + _key(q[0])): _put(q[0], q[1], 4.75, 0, "sit")
	_put("Vleem", 20.4, 7.7, 0)
	_put("Zib", 21.9, 10.6, 300)
	_put("Mr. Elver", 21.0, 5.0, 330)
	if not _settled(): _put("Little Vleem", 12.9, 11.6, 60, "cower")


func _key(n: String) -> String: return {"Sheriff Buckley": "dale", "Mrs. Hendershot": "ida", "Wanda": "wanda", "Dot": "dot", "Brad": "brad"}.get(n, n)
func _settled() -> bool: return SHIP.all(func(q: Array) -> bool: return G.did(q[0]))


func _ship_run() -> void:
	await _open()
	if G.did("ev_sat"): return
	await talk([["Everybody", "NORBERT!"], ["Wanda", "Oh, sugar! They got you TOO!"], ["Norb", "...Yes. Obviously. It was terrible."], ["Kiran", "You came in with Zib, man. He was holding the door for you."], ["Norb", "It was terribly polite."],
		["Vleem", "Sir, are you with this party? They've been up all night. They won't sit down. One of them won't sit by another one. One of them's told me I'm a balloon."], ["Brad", "You ARE a balloon, dude."], ["Vleem", "I've tried the goo. I've tried the other goo."], ["Regular Steve", "I TOO WAS TAKEN. BY ALIENS. I HAVE NEVER SEEN ONE. THEY ARE SO TALL."]])
	var i := await pick("ev_sit", ["\"Leave this to me.\"", "\"Have you tried asking nicely?\"", "\"Everybody. SIT.\""])
	await talk([[["Vleem", "...Have you done it before?"], ["Norb", "I moderate a forum."]], [["Vleem", "I've asked in nine languages, sir. One of them was theirs."]], [["Norb", "..."], ["Dot", "No."], ["Norb", "...I'll use the bench."]]][i])


## Six on the benches, and the other three don't mind.
func _bench() -> void:
	if G.did("ev_sat"):
		_again(["It's full. It's never been full. The seat's thrilled.", "Nobody's touching anybody. It's like a bus, with morale."])
		return
	await g.play(play("bench"))
	await talk([["Norb", "There. That's everybody down."], ["Mrs. Hendershot", "It's very nice, dear."], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "I'll just get up for a minute."], [func() -> void:
		Sound.play("squeak", -6.0)
		await g.wait(0.3)
		Sound.play("squeak", -8.0)], ["Norb", "NO. Where are you all going?"], ["Vleem", "It's what they've been like, sir. They're tired out, and not one of them will nod off."], ["Norb", "They're not being difficult. It's bedtime. It's been bedtime for eleven hours."],
		["Norb", "They don't have their things."], ["Norb", "...I've seen their things. I've been in all their houses."]])
	s.done("ev_sat")


## [what they say, [the three he could try], which is right, what they say to the two that aren't, and then to the one that is]
const NEEDS := {
	"Mrs. Hendershot": [[["Mrs. Hendershot", "There's no window, dear. There's one in the hallway, but it's got a planet in it."], ["Mrs. Hendershot", "I can't see the street. I don't know if it's all right."]],
		["\"You can write down the aliens.\"", "\"11:00. All quiet. Goodnight, street.\"", "\"You can watch me.\""], 1, [[["Mrs. Hendershot", "They don't DO anything, dear. That one's been stapling."]], [], [["Mrs. Hendershot", "I've got thirty years of you, Norbert. You don't have a surprise left in you."]]],
		[["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "Did you see it? With your own eyes?"], ["Norb", "I walked the whole thing. Both sides. {sprinkler}"], ["Mrs. Hendershot", "Well. Then I can put my pen down."]]],
	"Sheriff Buckley": [[["Sheriff Buckley", "I'm fine, son. I'm only keeping an eye on that corner. It's awful dark, in that corner."], ["Sheriff Buckley", "It's the others I'm thinking of."]],
		["\"There's nothing IN the corner, Dale.\"", "\"All of space is dark. You get used to it.\"", "(Put your flashlight in the corner. \"It's for the PRISONERS.\")"], 2, [[["Sheriff Buckley", "That's what a corner would WANT you to say."]], [["Sheriff Buckley", "...ALL of it?"], ["Norb", "Forget I said that."]], []],
		[["Sheriff Buckley", "..."], ["Sheriff Buckley", "That's very considerate. For the prisoners."], ["Norb", "I thought they'd like it."], ["Sheriff Buckley", "They do, son. They really do."]]],
	"Dot": [[["Dot", "It's too quiet."], ["Norb", "There's nine people shouting."], ["Dot", "Under that."]],
		["(Hum. Like a gas pump.)", "\"Do you want to TALK about it?\"", "\"Try the magazines.\""], 0, [[], [["Dot", "No."], ["Norb", "...That's fair."]], [["Dot", "I've read it. The dome did it."]]],
		[["Norb", "Mmmmmmmmm."], ["Dot", "...Lower."], ["Norb", "MMMMMMMMMM."], ["Dot", "..."], ["Dot", "Yeah. That's four."]]],
	"Brad": [[["Brad", "It's a SET, okay? That's a painted wall. That's a guy in a suit. We're in, like, a warehouse. In BURBANK."], ["Brad", "...Is there a way down, though? Like, if there was a down?"]],
		["\"You're in SPACE, Brad.\"", "\"It IS a set. You're right.\"", "(Give him the rabbit. Don't say anything.)"], 2, [[["Brad", "That's exactly what they'd have you SAY, on a set."]], [["Brad", "Don't. Don't say that. If YOU think it's a set, then it isn't one."]], []],
		[["Brad", "..."], ["Brad", "That's not mine."], ["Norb", "No."], ["Brad", "I'll just hold it. Till whoever's it is comes."], ["Norb", "That's good of you, Brad."]]],
	"Wanda": [[["Wanda", "Can I warm that up for you, hon? It's goo, but it's hot. That fella needs a napkin. That plant hasn't had a thing all night."]],
		["\"Could I get a refill?\"", "\"It's quiet, Wanda. You can sit.\"", "\"Nobody ORDERED anything.\""], 1, [[["Wanda", "Coming right up, sugar!"], ["Norb", "I've made it worse."]], [], [["Wanda", "That's when you've got to watch them, hon."]]],
		[["Wanda", "It's never quiet, sugar. There's always somebody..."], ["Norb", "I've got them. I've got all of them. Sit down."], ["Wanda", "..."], ["Wanda", "Well, look at that. It's got a back on it."]]]}


## What they say instead, once he's got it wrong and come back.
const AGAIN := {"Mrs. Hendershot": "I've asked about a window, dear. They've offered me a SCREEN SAVER.", "Sheriff Buckley": "It's still dark in that corner, son. I've been keeping you posted.", "Dot": "Still too quiet.",
	"Brad": "Burbank. I'm telling you. ...Is it FAR, though? Down?", "Wanda": "Be right with you, sugar. I've got a whole BENCH waiting."}


func _settle(who: String) -> void:
	var id := "ev_s_" + _key(who)
	if G.did(id):
		_again({"Mrs. Hendershot": ["Her pen's got its LID on. I've never seen the lid.", "She's asleep. She's got one eye... no. BOTH. Both eyes."], "Sheriff Buckley": ["He's gone. He's got his badge in his hand, like a teddy.", "The flashlight's staying where it is."], "Dot": ["If I stop humming, one eye opens.", "Mmmmmmm. ...She's off."],
			"Brad": ["I'm not looking. I didn't see anything. There's no rabbit.", "He's holding it for somebody."], "Wanda": ["She's sitting down. Nobody make any sudden orders.", "She's asleep with the pot in her hand. It's level."]}[who])
		return
	if not G.did("ev_sat"):
		await talk({"Mrs. Hendershot": [["Mrs. Hendershot", "I won't sit by the drafty one, dear."]], "Sheriff Buckley": [["Sheriff Buckley", "I'd sit, son, only there's a system. Nobody'll tell me what it is."]], "Dot": [["Dot", "Not next to him."]], "Brad": [["Brad", "I'm not sitting on a prop."]], "Wanda": [["Wanda", "I can't sit, sugar. They're short a waitress."]]}[who])
		return
	var q: Array = NEEDS[who]
	await talk([[who, AGAIN[who]]] if G.looked.has(id) else q[0])
	G.looked[id] = 1
	s.right = q[2] if g.robot else -1
	var i := await pick("ev_" + _key(who), q[1])
	s.right = -1
	if i != q[2]:
		await talk(q[3][i])
		return
	if who == "Sheriff Buckley": Sound.play("tick")
	var l: Array = (q[4] as Array).duplicate(true)
	for w: Array in l: if w[1] is String: w[1] = (w[1] as String).replace("{sprinkler}", "I turned your sprinkler off." if G.did("ev_off_sprinkler") else "There was one cat. It was a REGULAR cat.")
	await talk(l)
	for b: Array in BENCH:
		if b[0] != who: continue
		Sound.play("squeak", -8.0)
		_put(who, b[1], 4.75, 0, "sit")
	if SHIP.filter(func(k: Array) -> bool: return G.did(k[0])).size() == SHIP.size() - 1:
		await talk([["Norb", "They're quiet. They're all quiet. I did that. With my mouth."], ["Norb", "Seven. Eight. Nine. Ten."], ["Norb", "...TEN?"], ["Mrs. Hendershot", "Nine, dear. I've got it written down."], [func() -> void: g.place.drop("Little Vleem")], ["Norb", "Seven. Eight. Nine. ...I counted the plant."]])
	s.done(id)


func _others(who: String) -> void:
	await talk({"Kiran": [["Kiran", "I've had my phone up this whole time, man. There's one bar. It's not ours."], ["Norb", "Whose is it?"], ["Kiran", "It says \"Mom's saucer\". It wants a password."]],
		"Ms. Quill": [["Ms. Quill", "Their magazines are nine years overdue, Mr. Plunkett. I've started a file."], ["Norb", "Against who?"], ["Ms. Quill", "Against everyone. It's a waiting room."]],
		"Gus": [["Gus", "Fourth time I been up. It's busier than it was."], ["Norb", "How many stars?"], ["Gus", "They've changed the mint. Four and a half."]],
		"Zib": [["Zib", "I only hit the ONE satellite."], ["Norb", "It was two."], ["Zib", "The second one was already like that."]],
		"Regular Steve": [["Regular Steve", "I AM NOT ENJOYING THIS, AS A HUMAN. ALTHOUGH THE CHAIRS ARE FINALLY THE RIGHT SHAPE."]],
		"Little Vleem": [["Little Vleem", "Hee."], ["Norb", "Are you with somebody?"], ["Little Vleem", "SHHH."]]}[who])


## Somebody whose badge Norb's had since chapter three.
func _elver() -> void:
	if G.did("ev_paid"):
		_again(["He's writing checks. He's got such small HANDS for it.", "He says I'm owed for one shift. I'm not going to ask which."])
		return
	await talk([["Mr. Elver", "Good morning. I don't suppose you've seen a lanyard."], ["Norb", "What's it look like?"], ["Mr. Elver", "It's got a photograph of me on it. It's a good likeness. I'm smiling."], ["Norb", "What do you need it for?"], ["Mr. Elver", "It opens the Payroll office. I can't get in without it. I've had number forty since the spring."]])
	if "lanyard" not in G.items:
		await talk([["Norb", "I'll keep an eye out. Is it a photo of an eel?"], ["Mr. Elver", "It's a photo of me."]])
		return
	var i := await pick("ev_elver", ["(Give it back.)", "\"I've never seen it in my life.\""])
	if i == 1:
		await talk([["Mr. Elver", "No. Well. It's a common sort of lanyard."], ["Norb", "(It's around my neck.)"]])
		return
	G.items.erase("lanyard")
	Sound.play("item")
	await talk([["Norb", "It was in a locker. I was a COW at the time."], ["Mr. Elver", "Oh! Oh, thank you. I thought I'd have to be somebody else."], ["Vleem", "Is that... are you payroll? Nobody's been paid since the spring!"], ["Mr. Elver", "No. That was me. I am so sorry. I was number forty."], ["Vleem", "It's NOW SERVING thirty nine."], ["Mr. Elver", "I didn't like to push."], ["Norb", "I've started a whole economic crisis. In space."]])
	G.flags["ev_paid"] = true


func _desk() -> void:
	if not G.did("ev_sat"):
		await talk([["Vleem", "There's a bench, sir. It's got six seats on it. I've seen all six of them empty."]])
		return
	if not _settled():
		await talk([["Vleem", "I can't do anything for you till they're settled, sir. It's the noise. I've stamped my own hand."]])
		return
	await talk([["Vleem", "Nine hundred years I've been on this desk. I've never heard it like this. I can hear the carpet."], ["Norb", "I want to make a complaint."], ["Vleem", "Of course, sir. What about?"], ["Norb", "You took everybody. You took the whole town. You took Brad."], ["Norb", "Why didn't you take ME?"],
		["Vleem", "Oh, we don't TAKE them, sir. We mind them. You can't leave a town with nobody in charge. They get into things."], ["Vleem", "And your mother's away, sir. It's all right. We called first. I've got it here."]])
	Sound.play("paper")
	await talk([["Vleem", "\"9:14 PM. Asked if there was a responsible adult at the address.\""], ["Vleem", "\"Heard breathing.\""], ["Vleem", "\"The voice said, '%s'\"" % ["No. There isn't one.", "Not here. There never has been.", "That's classified. It's a no."][clampi(int(G.choices.get("ev_said", 0)), 0, 2)]], ["Norb", "What kind of an IDIOT would..."], ["Norb", "..."]])
	g.lock()
	await g.wait(0.9)
	g.loose()
	var i := await pick("ev_who", ["\"It could have been anybody.\"", "\"What did he sound like?\"", "\"...That was me.\""])
	if i < 2: await talk([["Vleem", ["It was your number, sir.", "A little like you, sir. A little farther from the phone."][i]], ["Norb", "...That was me."]])
	await talk([["Wanda", "Sugar. You told them there was nobody?"], ["Norb", "I thought it was a trap."], ["Vleem", "It's only a correction, sir. There's a form. It's one line. It says \"I was\", and then you put what you were."]])
	await _wrong()
	await talk([["Norb", "\"I was wrong.\" There. It's in pen."], ["Mrs. Hendershot", "{clock}. Norbert is wrong."], ["Norb", "You don't have to write it down."], ["Mrs. Hendershot", "I've had that page ready since 1994, dear."],
		["Vleem", "Lovely. Then I just need the responsible adult to sign them out."], ["Norb", "I TOLD you. She's in Niagara. She's in a line."], ["Vleem", "Not her, sir. The other one. The one she put."], ["Norb", "WHAT other one?"], ["Vleem", "There's always another one, when she's away. The beam can't pick them up. It's for safety. It goes right around."],
		["Vleem", "It went around somebody last night, sir. In a basement. Twice."], ["Norb", "Who did she put?"], ["Vleem", "It'd be on her list."], ["Norb", "All she left ME was one that says \"Eat something.\""], ["Norb", "...Number eleven."]])
	await g.play(play("gravy"))
	g.lock()
	await g.wait(0.6)
	g.loose()
	await talk([["Norb", "She said. She stood at the door in her coat, and she said it. And I went, \"Ha.\""], ["Norb", ["I thought it was because I knew too much.", "I thought I was down as a cow.", "I thought I didn't fit in the beam."][clampi(int(G.choices.get("ev_theory", 0)), 0, 2)]], ["Norb", "I wasn't left out."], ["Norb", "I was left in charge."], ["Kiran", "Of, like, all of us?"], ["Brad", "Oh, no."]])
	i = await pick("ev_mine", ["\"Where do I sign?\"", "\"Is there somebody else?\"", "\"...All right. They're with me.\""])
	await talk([[["Vleem", "Just there, sir. On the line. It's been waiting for you."]], [["Vleem", "I did look, sir. It's you, or it's the cone."]], [["Vleem", "There's a box for that, sir. It's the big one."]]][i])
	var did: Array = ON.keys().filter(func(k: String) -> bool: return G.did("ev_off_" + k)).map(func(k: String) -> String: return ON[k][2])
	await talk([["Vleem", "And it asks if you've done anything responsible, since last night."], ["Norb", "I turned off %s." % did[0] if did.size() == 1 else "I turned off %s. And %s." % [", ".join(did.slice(0, 3)), did[3] if did.size() > 3 else "...that's it"] if did.size() > 1 else "I read everybody's labels. I put a rabbit in my pocket."], ["Vleem", "That's more than we get from most planets."], [null, "stamp"]])
	await _saturn()


## It won't come out.
func _wrong() -> void:
	var i := await pick("ev_wrong", ["\"I was... misled.\"", "\"I was... tired.\"", "\"I was... RIGHT, in a way.\""])
	await talk([[["Vleem", "There isn't a box for that, sir."]], [["Vleem", "Everybody's tired, sir. It's a waiting room."]], [["Dot", "No."]]][i])
	await talk([["Norb", "It won't come out. It's stuck behind something."], ["Sheriff Buckley", "There's a pen, son."]])
	await pick("ev_wrong2", ["(Write it. Quickly. Don't look.)"])
	Sound.play("snip", -6.0)


func _saturn() -> void:
	await talk([["Vleem", "That's you all signed for. Unless you'd like to stay on. We go right past Saturn."], ["Everybody", "SATURN!"], ["Kiran", "Dude. SATURN."], ["Sheriff Buckley", "I've never been past Dayton."], ["Wanda", "Can we, Norb? Oh, can we?"], ["Vleem", "You'd be back by Monday. There's a window. You can see the rings."], ["Norb", "..."]])
	g.lock()
	g.cam(g.norb, 7.0)
	await g.wait(0.8)
	await say("Norb", "(The rings. I've had a bag packed for this since I was nine.)")
	await say("Gus", "Who's got the cows?")
	g.hush()
	await g.wait(1.3)
	await say("Norb", "...")
	g.hush()
	g.loose()
	var i := await pick("ev_saturn", ["\"...No.\"", "\"...Who HAS got the cows?\"", "\"...Supper's at six.\""])
	await talk([[["Everybody", "AWWWW."]], [["Gus", "Nobody. That's what I'm sayin'."], ["Norb", "...Then no. We're going home."], ["Everybody", "AWWWW."]], [["Everybody", "AWWWW."]]][i])
	await talk([["Norb", "There's forty pies down there. There's a library. There's four hundred dollars of gas in a bucket. You've all got things to be."], ["Brad", "Aw, man. WHY, though?"], ["Norb", "Because I SAID so."], ["Everybody", "..."], ["Norb", "...That was Mother. That came out of me."], ["Vleem", "That's him, all right."],
		[func() -> void:
			var z: Person = g.place.folk["Zib"] # out from behind the desk
			z.position = g.place.nearest_free(g.norb.position + Vector3(-1.5, 0, 0.3))
			g.face(z, g.norb)], ["Zib", "Norb? I'll take you. When I've got my P."], ["Norb", "What's the P?"], ["Zib", "It's what comes after the L."], ["Norb", "...I'll keep the bag packed."], ["Vleem", "They'll go down asleep, sir. It's easier on the knees. You'll just need to put them back."], ["Norb", "Back where?"], ["Vleem", "Where they go, sir. You'd know."]])
	s.done("ev_signed")


# ---------------------------------------------------------------- WHERE THEY GO

func _street() -> void:
	if G.place != "pudding" or s.now.id != "ev_beds": return
	_empty()
	if g.place.things.has("momcar"): g.place.remove("momcar")
	_put("Zib", 12.6, 38.2, 300)
	if not g.place.things.has("ev_pile"):
		g.place.put("ev_cart", 14.0, 38.4, 80, {}, {"id": "ev_pile", "free": true})
		g.place.put("ev_lump", 14.0, 38.4, 80, {}, {"id": "ev_top", "free": true, "y": 0.55})


func _beds_run() -> void:
	Sound.music("")
	await _open()
	await talk([["Zib", "They're all in the cart. Under blankets. They're really HEAVY, when they're not worried."], ["Norb", "Mother's home at six. That's an hour. That's nine people."], ["Zib", "Which one's which?"], ["Norb", "They've all got blankets on, Zib. We'll have to listen. They talk."]])
	await g.play(play("beds"))
	await talk([["Norb", "Nine. That's nine, in nine beds. I did the corners."], ["Zib", "You're really good at this."], ["Norb", "I just put them where they go."], ["Zib", "I've got to get the saucer back. It's Mom's. Bye, Norb!"], [func() -> void:
		Sound.play("whoosh")
		g.place.drop("Zib")
		await g.wait(0.8)], ["Norb", "...There's one left in the cart."], ["Norb", "One, two, three... That's ten. There's nine of them, and I've got ten."], ["Norb", "It's very small. It's snoring. It hasn't told me where it lives."], ["Norb", "It can have the couch."]])
	g.lock()
	await g.ui.fade(1.0, 0.9)
	g.loose()
	s.done.call_deferred("ev_tucked")


func _supper() -> void:
	if G.place != "pudding" or s.now.id != "ev_home": return
	for n: String in g.place.folk.keys():
		if g.place.folk[n].position.x < 24.0: g.place.drop(n)
	if not g.place.things.has("ev_lump"): g.place.put("ev_lump", 10.6, 28.75, 0, {}, Places.u("ev_lump", "Somebody small", "It's asleep. It's got one of my socks.", {"free": true, "y": 0.5}))
	_put("Mom", 12.2, 31.9, 270)
	_put("Dad", 11.4, 32.9, 250)


func _home() -> void:
	await _open()
	await talk([["Mom", "We're home, hon! Oh, it was lovely. It was so loud."], ["Dad", "We were ninth in line. And then they closed the boat."], ["Norb", "You drove four hours, and you didn't get on the boat?"], ["Dad", "It was a good line, though. We all traded numbers."], ["Mom", "And did anything happen?"], ["Norb", "..."]])
	var i := await pick("ev_happen", ["\"No.\"", "\"It was quiet.\"", "\"I ate something. And something else.\""])
	await talk([[["Mom", "Isn't that nice."]], [["Mom", "Was it? That's hard work, quiet."]], [["Mom", "Good boy. That's the main two."]]][i])
	await talk([["Mom", "And did you get to number eleven?"], ["Norb", "There was GRAVY on it."], ["Mom", "Oh, there wasn't. Oh, I am sorry."], ["Norb", "I got there."], ["Mom", "..."], ["Mom", "And were they good for you?"], ["Norb", "One of them needed a rabbit."], ["Mom", "He does, hon."],
		["Norb", "You know about the rabbit?"], ["Mom", "I sewed the ear on. Twice."], ["Norb", "..."], ["Norb", "You do that. Every time. You go to bowling, and you do ALL of them. In your head."], ["Mom", "Somebody's got to, sweetie. It's only for a bit. And then it's somebody else's turn."], ["Norb", "WHOSE turn?"], ["Mom", "..."], ["Mom", "Set the table, hon."]])
	g.lock()
	await g.ui.fade(1.0, 0.6)
	var mom: Person = g.place.folk["Mom"]
	mom.position = Vector3(18.0, 0, 30.6)
	mom.turn(deg_to_rad(200), true)
	var dad: Person = g.place.folk["Dad"]
	dad.position = Vector3(18.4, 0, 32.0)
	dad.turn(deg_to_rad(260), true)
	g.norb.position = g.place.nearest_free(Vector3(15.7, 0, 30.9))
	g.norb.turn(deg_to_rad(60), true)
	g.cam(Vector3(15.4, 0, 30.6), 9.0)
	await g.ui.fade(0.0, 0.8)
	g.loose()
	await talk([["Mom", "That's one, two, three. And who's that on the couch?"], ["Norb", "...That's extra."], ["Dad", "It's got a sock on its head."], ["Mom", "..."], ["Mom", "Well. That's four for peas, then."]])
	g.lock()
	Sound.music("cn_tune")
	g.cam(Vector3(10.8, 0, 29.4), 6.5)
	await g.wait(2.6)
	await g.ui.fade(1.0, 1.4)
	if not g.robot: await g.ui.title("EVERYBODY ELSE", "11:00. All quiet. Goodnight, street.", 3.6)
	g.cam_back()
	g.loose()
	s.done.call_deferred("ev_fed")


func _steps() -> Array:
	var town := {"idalog": _ida, "ev_t_dale": _dale, "ev_t_dot": _dot, "bradvan": _brad, "ev_t_wanda": _wanda, "ev_x": _be_taken}
	var verbs := {"idalog": "Read the last page", "ev_t_dale": "Read the card", "ev_t_dot": "Read the card", "ev_t_wanda": "Read the card", "bradvan": "Look inside", "ev_x": "Be taken"}
	for k: String in ON:
		town[k] = _turn_off.bind(k)
		verbs[k] = "Turn it off"
	var room := {"waitbench": _bench, "@Vleem": _desk}
	for q: Array in SHIP: room[q[3]] = _settle.bind((q[3] as String).substr(1))
	room["@Mr. Elver"] = _elver
	for n: String in ["Kiran", "Ms. Quill", "Gus", "Regular Steve", "Little Vleem", "Zib"]: room["@" + n] = _others.bind(n)
	var l := [
		{"id": "ev_list", "place": "pudding", "spot": Vector3(13.4, 0, 30.2), "turn": 220.0, "hour": 18.0, "title": ["THURSDAY. SIX O'CLOCK.", "One Night At Niagara"], "goal": LIST[0][1], "sub": LIST[0][2], "goals": LIST, "need": ["ev_bye", "ev_read", "ev_rang"], "at": func() -> String: return _next(LIST), "cast": _house, "run": _list_run, "tick": _ringing,
			"on": {"@Mom": _bye, "@Dad": func() -> void: _again(["He's got exact change. He's had it since the wedding.", "He's practicing standing."]), "fridge": _read, "phone": _phone}, "verbs": {"fridge": "Read the list", "phone": "Answer it"}, "after": func() -> void: await g.ui.fade(1.0, 0.8)},
		{"id": "ev_town", "mom_away": true, "place": "pudding", "spot": "porch", "turn": 0.0, "hour": 9.0, "title": ["FRIDAY. NINE IN THE MORNING.", "Nobody"], "goal": TOWN[0][1], "sub": TOWN[0][2], "goals": TOWN + [["ev_flown", "Stand on the X", "In the middle of Maple Street. It's a big X. They can't MISS it.", "ev_x"]], "need": ["ev_flown"], "at": func() -> String: return _next(TOWN) if not _all_seen() else "ev_x", "cast": _nobody, "run": _town_run, "tick": _still, "on": town, "verbs": verbs, "after": _up},
		{"id": "ev_ship", "place": "ship", "spot": Vector3(17.6, 0, 8.6), "turn": 20.0, "hour": 10.5, "title": ["LOW ORBIT. THE WAITING ROOM.", "Nobody Will Sit Down"], "goal": "Get them to sit down", "sub": "There's a bench. There's six places on it, and six opinions.", "goals": [["ev_sat", "Get them to sit down", "There's a bench. There's six places on it, and six opinions.", "waitbench"]] + SHIP + [["ev_signed", "Ask why it wasn't ME", "The desk. The one with the stapler.", "@Vleem"]], "need": ["ev_signed"],
			"at": func() -> String: return "waitbench" if not G.did("ev_sat") else _next(SHIP) if not _settled() else "@Vleem", "cast": _ship, "run": _ship_run, "on": room, "verbs": {"waitbench": "Sort out the bench"}, "after": func() -> void:
			await g.ui.fade(1.0, 1.0)
			g.cam_back()},
		{"id": "ev_beds", "mom_away": true, "place": "pudding", "spot": Vector3(13.2, 0, 39.2), "turn": 200.0, "hour": 17.0, "title": ["MAPLE STREET. FIVE O'CLOCK.", "Where They Go"], "goal": "", "sub": "", "need": ["ev_tucked"], "cast": _street, "run": _beds_run, "tick": _still},
		{"id": "ev_home", "mom_away": true, "place": "pudding", "spot": Vector3(10.2, 0, 31.4), "turn": 80.0, "hour": 18.0, "title": ["SIX O'CLOCK.", "Did Anything Happen?"], "goal": "", "sub": "", "need": ["ev_fed"], "cast": _supper, "run": _home, "after": func() -> void:
			if g.place.things.has("ev_lump"): g.place.remove("ev_lump")
			G.flags["resume_spot"] = "kitchen"
			s.come_back()}]
	for q: Dictionary in l: q.merge({"aside": true, "no_cases": true})
	return l


static func robot(g_: Game) -> void:
	var st := g_.story
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.flags["party"] = true
	await g_.go("pudding", "kitchen")
	st.people("pudding")
	if not g_.place.things.has("ev_slip"): push_error("ROBOT FAILED: there's no pink slip in the kitchen")
	if not medal("ev_sign") or medal("ev_off"): push_error("ROBOT FAILED: the wrong medals for being in charge")
	for who: String in AFTER:
		if not _has(who) or not await _told(st, who) or _has(who): push_error("ROBOT FAILED: %s has nothing to say about it" % who)
	for i in 30: # whoever's on the bench, there's a way for all of them to be happy
		var b := play("bench")
		b.begin()
		if b.who.size() != 6 or b.asks.size() != 6 or b._ways() < 1 or b.wrong() < 1: push_error("ROBOT FAILED: a bench nobody can sit on")
		b.free()
	var w := play("beds")
	w.begin()
	if w.todo.size() != 9: push_error("ROBOT FAILED: that isn't everybody")
	w.free()
