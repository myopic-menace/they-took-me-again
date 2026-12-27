class_name SdMisprint
extends RefCounted
## The Misprint. Five old papers, in five boxes, in five parts of town, and each has one wrong letter in it. Put together, they're an apology.
## Then there's whose it is, and who it's to: two people who've been in the same town for sixty years, and don't know it was only a T.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_misprint"): got {n: 1}, rosa (he's heard about the T), v, a (he's asked them), set (it's printed), first (who he's told to stay put), k.

const SIDE := {"id": "sd_misprint", "n": 5.5, "title": "The Misprint", "sticker": "print",
	"lead": "There's one wrong letter in the paper. ONE. Nobody gets one letter wrong. You get them all right, or you're telling somebody something.",
	"truth": "It was one letter. It's always one letter. That's why I check."}
const ROSA := "Rosalind Tibbs"
const V := "Virgil, by the statue"
const A := "Alma, by the buses"
const NAMES := {ROSA: "c0b8e8"}
const LOOKS := {ROSA: {"skin": "8a5a3e", "hair": "a8a49e", "hair_style": "waves", "top": "5a5a8a", "legs": "3a3a48", "apron": "4a4a4e", "glasses": "c8a050", "tall": 0.9}}
const FACTS := ["\"Mind your P's and Q's\" is from printing. The letters are all backward, and those two look like each other.", "There used to be a letter for \"th\". It looked like a Y. So \"ye olde\" was always just \"the\". They've been LYING on signs."]
const DAYS := ["MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY"]
const BOXES := [[21.0, 65.0, "Gravy Boulevard"], [-30.0, 121.0, "Custard Street"], [150.0, 37.0, "the downtown end of Maple Street"], [204.0, 149.0, "Noodle Street"], [92.0, 205.0, "Last Street"]]
## The headline, the story, the word that's wrong, what it should have been, the letter that's in there, and what he makes of it.
const PAPERS := [
	["SOCIAL A SUCCESS", "Everybody came to the church social on Friday. There was a hot seal for all. A man sang. He had been asked to. Then he was asked not to. The chairs have been counted, and there is one more than before.", "seal", "meal", "S", "A hot seal. For all. ...No. It's \"meal\". There's an S where the M goes."],
	["HOME BY SUPPER", "The fire crew got a cot down from a very tall tree. It had been up there since lunch. It was given a bowl of milk, and it slept in the truck. The crew says it was no trouble. It went back up at six.", "cot", "cat", "O", "They got a COT out of a tree. And gave it milk. ...It's a cat. There's an O in the cat."],
	["BIG WIN AT FAIR", "First prize went to a very large bear. It was green, and it was four feet long. The man who grew it cried. He said it was mostly water. Second prize went to a smaller one, which was his brother's.", "bear", "bean", "R", "You don't GROW a bear. You grow a bean. Somebody's put an R on the end of it."],
	["WINDY ON SUNDAY", "It blew all day. The mayor lost his rat on the bridge. A small girl caught it, and gave it back to him. He put it on, and said it was still warm. The wind has said nothing.", "rat", "hat", "R", "He lost his rat. And put it on. ...His hat. That's an R. That's ANOTHER R."],
	["ONE HUNDRED TODAY", "She was a hundred on Friday. There was cake, and a slice of hay for everyone. She ate hers standing up. She says that the secret is to sit down first. Nobody has asked her what she means.", "hay", "ham", "Y", "A slice of hay? It's \"ham\". There's a Y in the ham."],
]
const AFTER := [
	[[ROSA, "I set the whole front page last night. Not one mistake."], ["Norb", "I know. I went through it twice. What are you hiding?"]],
	[["Norb", "Do you miss putting them in?"], [ROSA, "I put a comma in upside down this week. Just for you."], ["Norb", "...Page three."], [ROSA, "Page three."]],
	[[ROSA, "Those two came by. She's got him wearing a scarf."], ["Norb", "Is he all right?"], [ROSA, "He's leaning into it."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func found(i: int) -> bool: return sub().get("got", {}).has(str(i))
static func count() -> int: return sub().get("got", {}).size()
static func waiting() -> bool: return Sides.on(SIDE.id) and has("set")


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.has_meta("services") and p.get_meta("services").has("nw") and p.has_meta("civic") and p.get_meta("civic").has("bus") and p.get_meta("civic").has("old") and p.things.has("statue") \
		and BOXES.all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1])).distance_to(Vector3(q[0], 0, q[1])) < 2.0)


static func letters() -> String:
	var l: Array = []
	for i in 5: l.append(PAPERS[i][4] if found(i) else "_")
	return " ".join(l)


static func note() -> Dictionary:
	if has("set"):
		if sub().get("first", "") == "v": return {"hint": "Virgil's at the statue, and he's not to move. So Alma's at the bus station. OUTSIDE it, by the buses."}
		if sub().get("first", "") == "a": return {"hint": "Alma's at the bus station, and she's not to move. So Virgil's by the statue, in the square."}
		return {"hint": "It's in the paper. V. was at the bus, and A. was at the bust. They'll both have READ it. Go and look."}
	if has("v") and has("a"): return {"hint": "V.'s Virgil. A.'s Alma. Neither of them knows. Tell Rosalind Tibbs, at the newspaper.", "at": "@" + ROSA}
	var slow := G.seconds - float(sub().get("t", 0.0)) > (50.0 if Settings.level == 0 else 120.0)
	if has("rosa"): return {"hint": "\"A. MEET ME AT THE BUST. SUNDAY, NOON. V.\" He was at the bus. She was at the bust." + (" There can't be many Vs in this town, or many As. And they'd remember it." if not slow else "") + ("" if not slow else " So who in this town starts with a V, and is still waiting for buses?" if not has("v") else "") + (" And who starts with an A, and is the right age? Try where people play cards." if slow and not has("a") else "")}
	if count() == 5: return {"hint": "S, O, R, R, Y. Somebody at the Pudding Post put that in there by hand. One letter a day.", "at": "sv_nw_door"}
	var l: Array = []
	for i in 5: if not found(i): l.append(BOXES[i][2])
	return {"hint": "%s. There's one old paper left in each of the yellow boxes. There's still %s.%s" % [letters(), " and ".join([", ".join(l.slice(0, -1)), l[-1]]) if l.size() > 1 else l[0], _near() if slow else ""]}


## How far the nearest one is that he hasn't been to.
static func _near() -> String:
	var g: Game = Game.me
	if g == null or g.norb == null or g.place.key != "pudding": return ""
	var l := range(5).filter(func(i: int) -> bool: return not found(i)).map(func(i: int) -> Vector3: return Vector3(BOXES[i][0], 0, BOXES[i][1]))
	l.sort_custom(func(a: Vector3, b: Vector3) -> bool: return a.distance_to(g.norb.position) < b.distance_to(g.norb.position))
	return " The nearest's %s." % Sides.bearing(g.norb.position, l[0])


static func got() -> Array:
	var l: Array = []
	for i in 5: if found(i): l.append("%s: \"%s\", for \"%s\". %s." % [DAYS[i].capitalize(), PAPERS[i][2], PAPERS[i][3], PAPERS[i][4]])
	if has("rosa"): l.append("1961. \"A. MEET ME AT THE BUST. SUNDAY, NOON. V.\" It should have said bus.")
	if has("v"): l.append("V.: Virgil. He waited by the bus till Monday. So they had him drive it.")
	if has("a"): l.append("A.: Alma. She waited by the bust. It rained.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.has_meta("services"): return
	for i in 5:
		if not p.things.has("sd_news%d" % i): p.put("sd_newsbox", BOXES[i][0], BOXES[i][1], 0, {}, {"id": "sd_news%d" % i, "name": "An old paper", "reach": 1.3})
	if (count() == 5 or Sides.at(SIDE.id) == Sides.DONE) and not p.folk.has(ROSA) and p.get_meta("services").has("nw"):
		var c: Vector2i = p.get_meta("services").nw
		p.person(ROSA, c.x + 3.8, c.y + 1.8, 300)
	if waiting(): _out(p)


## The two of them, each in the wrong place. Where they usually are, they aren't.
static func _out(p: Place) -> void:
	for w: String in ["Virgil", "Alma"]: if p.folk.has(w): p.drop(w)
	if p.folk.has(V): return
	var v: Vector3 = p.nearest_free(p.things.statue.at + Vector3(0.4, 0, 2.3))
	p.person("Virgil", v.x, v.z, 30, "stand", V)
	var b: Vector2i = p.get_meta("civic").bus
	var a := p.nearest_free(Vector3(b.x + 15.0, 0, b.y + 13.2))
	p.person("Alma", a.x, a.z, 0, "stand", A)
	p.things["@" + V].name = "Virgil"
	p.things["@" + A].name = "Alma"


static func tick(g: Game, _dt: float) -> void:
	if waiting() and g.place != null and g.place.key == "pudding":
		for w: String in ["Virgil", "Alma"]: if g.place.folk.has(w): g.place.drop(w)


static func verb(id: String) -> String: return "Read" if id.begins_with("sd_news") else ""
static func wants(id: String) -> bool: return id.begins_with("sd_news") and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	if id.begins_with("sd_news"): await _paper(s, int(id.trim_prefix("sd_news")))
	elif id == "@" + ROSA: await _rosa(s)
	elif id == "@" + V: await _there(s, "v")
	elif id == "@" + A: await _there(s, "a")
	else: return false
	return true


# ================================================================ the papers

static func _paper(s: Story, i: int) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE or found(i):
		g.bark("\"%s.\" I've read this one. It's got a %s in it." % [PAPERS[i][0], PAPERS[i][4]] if found(i) else "It's last year's.")
		return
	if Sides.at(SIDE.id) != Sides.ON: await g.talk([["Norb", "It's one of the old boxes. Nobody's emptied it. There's one paper left."], ["Norb", "I'll just take a look at the..."], ["Norb", "Hold on. There's something WRONG with this."]])
	if await g.play(ProofSheet.new({"i": i})) <= 0.0: return
	await g.talk([["Norb", PAPERS[i][5]]])
	if Sides.at(SIDE.id) != Sides.ON:
		await g.talk([["Norb", "Whoever did this did every other word right. So it isn't a mistake. It's a letter."], ["Norb", "It's a %s's paper. There'll be one for every day." % DAYS[i].capitalize()]])
		Sides.begin(g, SIDE.id)
	if not sub().has("got"): sub()["got"] = {}
	sub().got[str(i)] = 1
	sub()["t"] = G.seconds
	Sides.found(g, SIDE.id, "%s. %d of 5." % [letters(), count()])
	if count() == 5:
		await g.talk([["Norb", "S. O. R. R. Y."], ["Norb", "It's an acronym. Secret... Operations... Regarding..."], ["Norb", "Regarding..."], ["Norb", "...No. I think it's just \"sorry\"."], ["Norb", "Sorry for what? To who?"]])
		people(g.place)


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		if id == "@Virgil" and not has("dv"):
			sub()["dv"] = true
			await g.talk([["Virgil", "I'm off at noon, Sundays."], ["Norb", "Since when?"], ["Virgil", "Since Sunday."]])
			return true
		if id == "@Alma" and not has("da"):
			sub()["da"] = true
			await g.talk([["Alma", "He's coming for cards, dear. Morty's beside himself."], ["Norb", "Is he any good?"], ["Alma", "He waits too long. But then he would."]])
			return true
		return false
	if not Sides.on(SIDE.id): return false
	if id == "@Josephine" and count() > 0 and not has("jo") and not has("rosa"):
		sub()["jo"] = true
		await g.talk([["Norb", "There are mistakes in your paper."], ["Josephine", "Not mine. I write it. Rosalind sets it, by hand, one letter at a time. She's done it since 1960."], ["Norb", "And she gets them wrong?"], ["Josephine", "She's never made a mistake in her life."], ["Josephine", "...She says she made one."]])
		return true
	if not has("rosa") or has("set"): return false
	if id == "@Virgil" and not has("v"):
		sub()["v"] = true
		await g.talk([["Norb", "How'd you get into buses, Virgil?"], ["Virgil", "I was waiting for somebody."], ["Norb", "...When?"], ["Virgil", "Sunday. 1961. We'd only ever written, in the little ads. One letter each. I'd never seen her face. So I put, \"Meet me at the bus.\" I had a clean shirt on."], ["Virgil", "She didn't come. That's all right. People don't."],
			["Norb", "How long did you wait?"], ["Virgil", "Till Monday. Then the fella said, \"If you're going to stand there, you may as well drive it.\""], ["Norb", "..."], ["Virgil", "I've gone past everybody's house in this town. I always slowed down a little. Never knew which was hers."]])
		_known(g, "V. is Virgil. He waited till Monday.")
		return true
	if id == "@Alma" and not has("a"):
		sub()["a"] = true
		await g.talk([["Norb", "Did you ever wait for anybody at the bust?"], ["Alma", "What a thing to ask. I did, though. 1961. There was a piece in the paper. \"A. Meet me at the bust.\""], ["Alma", "We'd been writing back and forth in there since March. I didn't know him from Adam, but I'd have known that V. anywhere."], ["Alma", "I had a new coat. He never came, dear. It rained."],
			["Norb", "How long did you wait?"], ["Alma", "Till a nice man with an umbrella asked if I was the statue. I was married to him for forty years."], ["Norb", "Was he a V.?"], ["Alma", "He was a Leonard. I wouldn't swap a day of it."], ["Alma", "I've always wondered what I'd said, though. That made the other one change his mind."]])
		_known(g, "A. is Alma. It rained.")
		return true
	return false


static func _known(g: Game, words: String) -> void:
	sub()["t"] = G.seconds
	Sides.found(g, SIDE.id, words)
	if has("v") and has("a"): await g.talk([["Norb", "They've lived in the same town. For SIXTY YEARS. And it was a T."], ["Norb", "I can't just TELL them. It was in the paper. It's got to be fixed in the paper."]])


# ================================================================ Rosalind

static func _rosa(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
	elif has("set"): await g.talk([[ROSA, "Well? Did they read it?"], ["Norb", "I'm going to go and look."]])
	elif not has("rosa"):
		await g.talk([["Norb", "S, O, R, R, Y."], [ROSA, "..."], [ROSA, "Well. It only took sixty years for somebody to read it properly."], ["Norb", "Sorry for what?"], [ROSA, "1961. I was nineteen, and it was late. It was the little ads. There was a sweet one. It came in an envelope, with fifty cents."],
			[ROSA, "\"A. MEET ME AT THE BUS. SUNDAY, NOON. V.\""], [ROSA, "And I set \"BUST\"."], ["Norb", "There's a bust?"], [ROSA, "Ezekiel, in the square. That's what we all called him, the Bust. He was only a head, back then. They bought the rest of him in 1970."], ["Norb", "So V. was at the bus..."], [ROSA, "And A. was at the bust. And I found the T in the wrong box on Monday morning."],
			[ROSA, "I never knew who they were. So I put it in the paper, one letter a day, in case they still took it. I didn't like to make a fuss."], ["Norb", "That's the WORST way to tell anybody anything."], ["Norb", "It's the way I'D have done it."], [ROSA, "I've still got it. Look. In my apron."], ["Norb", "...It's so small."]])
		sub()["rosa"] = true
		sub()["t"] = G.seconds
		Sides.found(g, SIDE.id, "Two people. A V. and an A. One of them went to the bus, and one went to the bust.")
	elif not (has("v") and has("a")): await g.talk([[ROSA, "I've been through every V in the phone book. Vetter. Voss. Vickery. I got right to the end before I noticed it goes by LAST names."], ["Norb", "Who'd wait at a bus for sixty years?"], [ROSA, "Somebody very patient. Or somebody who worked there."]])
	else:
		if not has("told"):
			sub()["told"] = true
			await g.talk([["Norb", "It's Virgil. And it's Alma."], [ROSA, "...I've been buying my ticket from him for years."], ["Norb", "I want to put in a correction."], [ROSA, "You'd better do it, then. I've had my turn. Mind, it's all backward. What looks like a D is a B."], [ROSA, "And if there's a T left over, I want it."]])
		if await g.play(Setting.new()) <= 0.0: return
		sub()["set"] = true
		await g.talk([["Norb", "\"CORRECTION. JUNE 1961. FOR 'BUST', READ 'BUS'. V. WAS AT THE BUS. A. WAS AT THE BUST. THE POST IS SORRY.\""], [ROSA, "Read it again."], ["Norb", "I read it four times."], [ROSA, "...All right. Pull the lever."], [ROSA, "He was at the bus, and she was at the bust. Well, now they'll both know right where to go."], ["Norb", "Yes."], ["Norb", "Oh, no."]])
		Sides.found(g, SIDE.id, "It's in the paper. They'll both have read it. That's what I'm worried about.")
		people(g.place)


# ================================================================ Sunday, noon

static func _there(s: Story, w: String) -> void:
	var g := s.g
	var v := w == "v"
	var one: String = sub().get("first", "")
	if one == w:
		await g.talk([["Virgil" if v else "Alma", "I haven't moved."], ["Norb", "GOOD."]])
		return
	if v: await g.talk([["Virgil", "It says she was at the bust. In the paper. All that time. So I thought, well. I'll go to the bust."], ["Norb", "And where are the buses?"], ["Virgil", "They'll keep."]])
	else: await g.talk([["Alma", "He was at the bus, dear. It's in the paper. So I've come to the bus."], ["Norb", "There's nobody here."], ["Alma", "No. I'm used to that part."]])
	if one == "":
		sub()["first"] = w
		await g.talk([["Norb", "She's read it too."] if v else ["Norb", "He's read it too."], ["Norb", "Listen to me. Stay here. Don't move. Don't be polite. Just stand there."], ["Virgil", "It's what I'm best at."] if v else ["Alma", "I've got a new coat on. I'm not going anywhere."]])
		Sides.found(g, SIDE.id, "One of them's staying put. Now for the other one.")
		return
	g.lock()
	await g.talk([["Norb", "You've got to come with me. RIGHT now. It's not far. It's about nine minutes and sixty years."]])
	g.ui.fade(1.0, 0.6)
	await g.wait(0.8)
	var p := g.place
	var stays := p.folk[V if one == "v" else A] as Person
	p.drop(A if one == "v" else V)
	var at := p.nearest_free(stays.position + Vector3(1.4, 0, 0.5))
	var other := "Alma" if one == "v" else "Virgil"
	p.person(other, at.x, at.z, 270, "stand", A if one == "v" else V)
	var comes := p.folk[A if one == "v" else V] as Person
	g.norb.position = p.nearest_free(stays.position + Vector3(0.6, 0, 3.0))
	g.face(stays, comes)
	g.face(comes, stays)
	g.face(g.norb, stays)
	g.cam(stays.position + Vector3(0.7, 0, 1.0), 6.0)
	g.ui.fade(0.0, 0.8)
	await g.wait(1.0)
	await g.talk([["Virgil", "..."], ["Alma", "You're late."], ["Virgil", "I was early."], ["Alma", "..."], ["Virgil", "It's a nice coat."], ["Alma", "It's the second one. I wore the first one out."], ["Virgil", "I drove by your house, I expect. Twice a day. Three times when they cut the 14."], ["Alma", "The Number 9? You always slowed down."], ["Virgil", "..."], ["Alma", "I thought it was the brakes."],
		["Virgil", "There's a place does a decent cup of coffee. It's a bit of a walk."], ["Alma", "Is there a bus?"], ["Virgil", "It doesn't stop here."], ["Alma", "Well, then. We'll walk."], ["Norb", "No bus. No bust. Just the two of them, going the same way. I'd print that."]])
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	g.cam_back()
	p.drop(V)
	p.drop(A)
	Sides.finish(g, SIDE.id)
	g.ui.fade(0.0, 0.7)
	g.loose()
	Purse.earn(g, 15, "From Rosalind Tibbs. It's fifty cents, for the ad. And sixty years of being SORRY about it.")


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sd_newsbox": return false
	m.size = Vector3(0.5, 1.1, 0.45)
	m.box(Vector3(0, 0.7, 0), Vector3(0.48, 0.75, 0.42), Color("d8a430"))
	m.box(Vector3(0, 0.8, 0.215), Vector3(0.36, 0.3, 0.01), Color("e8e0c8"))
	m.box(Vector3(0, 1.0, 0.215), Vector3(0.4, 0.1, 0.012), Color("2a2a30"))
	m.say(Vector3(0, 0.995, 0.225), Vector3.ZERO, "PUDDING POST", 0.065, Color("f4ecd8"))
	for i in 3: m.box(Vector3(0, 0.88 - i * 0.07, 0.222), Vector3(0.28, 0.025, 0.004), Color("6a6458"))
	for x: float in [-0.19, 0.19]:
		for z: float in [-0.16, 0.16]: m.box(Vector3(x, 0.17, z), Vector3(0.04, 0.34, 0.04), Color("3a3a40"))
	return true


# ================================================================ one old paper
class ProofSheet extends Mini:
	## A page of the Post, read a word at a time. One of them's got the wrong letter in it.
	const NOT_IT := ["It's spelled right. It's just a strange thing to say.", "No. That's how it goes. I checked it against my own head.", "That's a real word, and it's MEANT to be there.", "There's nothing wrong with that one. I looked at it until it went funny."]
	var i := 0
	var words: PackedStringArray
	var at_ := 0
	var boxes: Array[Rect2] = []
	var said := "One of these words isn't the word they meant."
	var miss := 0
	var right := false

	func _init(opts := {}) -> void:
		super(opts)
		i = opts.get("i", 0)
		words = (SdMisprint.PAPERS[i][1] as String).split(" ")

	func rolls() -> Array: return ["up", "down", "left", "right"]
	func helped() -> void: said = "It's one that couldn't HAPPEN, but for one letter."

	func place_() -> void:
		boxes.clear()
		var px := 29
		var x := 0.0
		var y := 0.0
		for w: String in words:
			var wide := Kit.ui.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
			if x + wide > area.size.x - 150:
				x = 0.0
				y += 44.0
			boxes.append(Rect2(area.position + Vector2(74 + x - 4, 196 + y - 30), Vector2(wide + 8, 40)))
			x += wide + 13.0

	func clean(k: int) -> String: return words[k].trim_suffix(".").trim_suffix(",")

	func choose() -> void:
		if clean(at_) == SdMisprint.PAPERS[i][2]:
			right = true
			said = "THERE."
			Sound.play("stamp")
			end(clampf(1.0 - miss * 0.08, 0.5, 1.0), 1.1)
			return
		said = NOT_IT[miss % NOT_IT.size()]
		miss += 1
		Sound.play("bonk", -8.0)

	func up_down(by: int) -> void:
		var c := boxes[at_].get_center()
		var best := at_
		var near := INF
		for k in boxes.size():
			var q := boxes[k].get_center()
			if absf(q.y - c.y - by * 44.0) < 4.0 and absf(q.x - c.x) < near:
				near = absf(q.x - c.x)
				best = k
		at_ = best

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or boxes.is_empty(): return
		if e is InputEventMouseMotion:
			for k in boxes.size(): if boxes[k].has_point(mouse_at(e)): at_ = k
			return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, words.size())
		elif e.is_action_pressed("g_right"): at_ = posmod(at_ + 1, words.size())
		elif e.is_action_pressed("g_up"): up_down(-1)
		elif e.is_action_pressed("g_down"): up_down(1)
		elif pressed(e): choose()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE PUDDING POST", "%s: read. %s: it's that word. %s: put it back" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		place_()
		var ink := Color("2a2622")
		var page := Rect2(area.position + Vector2(36, 58), Vector2(area.size.x - 72, 368))
		draw_rect(page, Color("e6dcc0"))
		text(area.position + Vector2(70, 92), SdMisprint.DAYS[i], 20, Color("6a5e4c"), Kit.bold)
		draw_line(area.position + Vector2(70, 102), Vector2(page.end.x - 34, area.position.y + 102), Color("6a5e4c"), 2)
		text(area.position + Vector2(70, 146), SdMisprint.PAPERS[i][0], 38, ink, Kit.bold)
		for k in words.size():
			if k == at_: draw_rect(boxes[k], Color("d8b848", 0.6))
			draw_string(Kit.ui, boxes[k].position + Vector2(4, 30), words[k], HORIZONTAL_ALIGNMENT_LEFT, -1, 29, ink)
		if right: draw_rect(boxes[at_].grow(4), Color("c03a2a"), false, 4.0)
		middle(Vector2(area.get_center().x, area.position.y + 466), said, fit(Kit.hand, said, 27, area.size.x - 80), UI.TEXT, Kit.hand)


# ================================================================ a line of type
class Setting extends Mini:
	## Type's backward. What looks like a d prints as a b. Four to choose from each time, and one of them's right.
	const LINE := "for bust, read bus"
	const GIVEN := " ,"
	const CLOSE := {"b": "dpq", "u": "nmo", "s": "zec", "t": "fjl", "f": "tjl", "o": "cea", "r": "nzv", "e": "aco", "a": "eco", "d": "bpq"}
	var got := 0
	var tray: Array = []
	var pick := 0
	var said := "One letter at a time. Read the LEAD, and think of the ink."
	var miss := 0

	func begin() -> void: _next()
	func rolls() -> Array: return ["left", "right"]
	func helped() -> void: said = "Hold it up to a mirror. In your head. The mirror's in your head."

	func _next() -> void:
		while got < LINE.length() and LINE[got] in GIVEN: got += 1
		if got >= LINE.length():
			said = "...bus. And there's a T left over."
			Sound.play("win", -4.0)
			end(clampf(1.0 - miss * 0.07, 0.5, 1.0), 1.5)
			return
		tray = [LINE[got]]
		for c in CLOSE[LINE[got]]: tray.append(c)
		tray.shuffle()

	func choose() -> void:
		if tray[pick] == LINE[got]:
			got += 1
			Sound.play("clunk", -10.0)
			said = ["Click.", "That's in.", "It's very HEAVY, for a letter.", "Click. I could do this all day."][got % 4]
			_next()
			return
		miss += 1
		said = "That prints as %s %s. Mind your P's and Q's." % ["an" if tray[pick] in "aefl" else "a", (tray[pick] as String).to_upper()]
		Sound.play("bonk", -8.0)

	func slot(k: int) -> Rect2: return Rect2(area.get_center().x - 250 + k * 130, area.position.y + 250, 110, 140)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion:
			for k in 4: if slot(k).has_point(mouse_at(e)): pick = k
			return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_left"): pick = posmod(pick - 1, 4)
		elif e.is_action_pressed("g_right"): pick = posmod(pick + 1, 4)
		elif pressed(e): choose()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("ONE CORRECTION", "It prints backward. %s: another letter. %s: put it in. %s: later" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		var mid := area.get_center().x
		draw_rect(Rect2(area.position + Vector2(60, 66), Vector2(area.size.x - 120, 66)), Color("e6dcc0")) # what it should say
		middle(Vector2(mid, area.position.y + 110), LINE, 36, Color("2a2622"), Kit.bold)
		var w := (area.size.x - 120) / LINE.length()
		for i in LINE.length(): # what's been set: it goes in from the right, since it's backward
			var x := area.end.x - 60 - (i + 1) * w
			var r := Rect2(x + 1, area.position.y + 154, w - 2, 62)
			if i < got: _lead(r, LINE[i], 38, Color("8a8c94"))
			else: draw_rect(r, UI.GREEN if i == got else Color("3a3c42"), false, 3.0 if i == got else 1.0)
		if not ended and tray.size() == 4:
			for k in 4:
				_lead(slot(k), tray[k], 92, Color("a4a6b0"))
				if k == pick: draw_rect(slot(k).grow(5), UI.GREEN, false, 4.0)
		text(area.position + Vector2(40, 460), "Rosalind", 20, Color("c0b8e8"), Kit.bold)
		text(area.position + Vector2(130, 460), said, fit(Kit.hand, said, 27, 700), UI.TEXT, Kit.hand)

	## A piece of it, with the letter the wrong way about.
	func _lead(r: Rect2, c: String, px: int, metal: Color) -> void:
		draw_rect(r, metal)
		draw_rect(Rect2(r.position, Vector2(r.size.x, 4)), metal.lightened(0.35))
		draw_rect(Rect2(r.position + Vector2(0, r.size.y - 5), Vector2(r.size.x, 5)), metal.darkened(0.4))
		if c == " ": return
		var wide := Kit.bold.get_string_size(c, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
		draw_set_transform(Vector2(r.get_center().x, r.get_center().y + px * 0.28), 0.0, Vector2(-1, 1))
		draw_string(Kit.bold, Vector2(-wide / 2, 0), c, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("1e2026"))
		draw_set_transform(Vector2.ZERO)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the misprint, " + t)
	var s := g.story
	for i in 5:
		var l := Array((PAPERS[i][1] as String).split(" ")).map(func(w: String) -> String: return w.trim_suffix(".").trim_suffix(","))
		if l.count(PAPERS[i][2]) != 1: bad.call("%s has it %d times" % [DAYS[i], l.count(PAPERS[i][2])])
	for c in Setting.LINE: if not c in Setting.GIVEN and (Setting.CLOSE.get(c, "").length() != 3 or c in Setting.CLOSE[c]): bad.call("there aren't four to pick from for " + c)
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3:
			for q: Array in BOXES: print("  box ", q, " free at ", p.nearest_free(Vector3(q[0], 0, q[1])))
			bad.call("something it needs isn't on the map")
		print("ROBOT the misprint has to wait for the town")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for i: int in [3, 0, 4, 1, 2]:
		if p.path(g.norb.position, p.nearest_free(p.things["sd_news%d" % i].at)).is_empty(): bad.call("he can't walk to the box on " + BOXES[i][2])
		await s.use("sd_news%d" % i)
		await s.use("sd_news%d" % i)
		if note().hint == "": bad.call("he doesn't know what's next")
	if count() != 5: return bad.call("five papers, and he's read %d" % count())
	Sides.nip(g, p.spots.sv_nw_in)
	if not p.folk.has(ROSA): return bad.call("there's nobody setting the type")
	await s.use("@Josephine")
	for i in 2: await s.use("@" + ROSA)
	Sides.nip(g, p.spots.cv_bus_in)
	await s.use("@Virgil")
	Sides.nip(g, p.spots.cv_old_in)
	await s.use("@Alma")
	if not has("v") or not has("a"): bad.call("he hasn't worked out who they are")
	await s.use("@" + ROSA)
	if not has("set") or not p.folk.has(V) or not p.folk.has(A): return bad.call("nobody went anywhere")
	for w: String in [V, A]: if p.path(g.norb.position, p.nearest_free(p.folk[w].position)).is_empty(): bad.call("he can't get to " + w)
	Sides.nip(g, p.spots.cv_bus_in)
	tick(g, 0.1)
	if p.folk.has("Virgil"): bad.call("there are two of Virgil")
	await s.use("@" + V)
	await s.use("@" + V)
	await s.use("@" + A)
	if Sides.at(SIDE.id) != Sides.DONE or p.folk.has(V) or p.folk.has(A): bad.call("it isn't over")
	Sides.nip(g, p.spots.cv_bus_in)
	for i in 2: await s.use("@Virgil")
	Sides.nip(g, p.spots.cv_old_in)
	for i in 2: await s.use("@Alma")
	for i in AFTER.size() + 1: await s.use("@" + ROSA)
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT one letter, sixty years")
	G.extra.erase("sides")
