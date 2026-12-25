class_name WvArcade
extends RefCounted
## Space Raccoon, at Circuit Barn. He's always had the top three. Somebody called BRD has the fourth, and three letters at a time
## is all either of them gets to say. Norb's sure it's a bird. The game is the one from the mall (quarters.gd). How it ends:
## docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_arcade"): best, at (how many times BRD has been in), beat (he's gone past what BRD left), said [his answers],
## next (when BRD's been in again), tries (at this one), told (who BRD is).

const BREAK := 150.0 # seconds before BRD's been in
const HIS := [2900, 2300, 1700] # what TRU had already
## What BRD left: [the score, the words, one to a row, what Norb makes of it, what he can answer, what he says when he has].
const ROUNDS := [
	[1500, ["BRD"], "TRU. TRU. TRU. ...BRD? Who's BRD? That's MY board.", [], ""],
	[3100, ["HEY", "BRO"], "Three thousand one hundred. By a bird. It's put \"HEY\". It's TALKING to me.", ["WHO", "SHH", "NO"], "They can TYPE now. That's going on the map. Near the top."],
	[3500, ["ITS", "BRD"], "\"IT'S BIRD.\" It's just come out and ADMITTED it.", ["AHA", "WHY", "OK"], "You can't rattle it. It's got nothing to lose. It lives in a tree."],
	[3900, ["FRY", "4 U"], "\"FRY. FOR YOU.\" ...There's a french fry on top of the machine. In a napkin. It's curly.", ["THX", "HOT", "NOM"], "A bird gave up a fry. Do you know what that means, to a bird?"],
	[4300, ["U R", "GUD"], "\"YOU ARE GOOD.\" ...Nobody's put that on a machine before. Not about me. I've LOOKED.", ["U 2", "TRU", "AWW"], "I've been a little hard on birds."],
	[4700, ["SAT", "3PM", "2PL"], "\"SATURDAY. 3 PM. TWO PLAYER.\" It wants to meet.", ["YES", "K", "UM"], "I'll need birdseed. Is that rude? I'll bring it in a COAT pocket. I'll see how it goes."],
]
const MEDALS := {"wv_brd": ["Two Player", "There's somebody at the machine who's nearly as good as me. We've never discussed species.", "Keep going back to Space Raccoon at Circuit Barn, and keep beating whoever keeps beating him."]}
const NEWS := {"wv_arcade": {"when": ["photos", 1], "in": "pudding", "thing": "arcade", "say": ["Space Raccoon works", "The machine at Circuit Barn. Somebody else has gotten onto the board."], "c": "ffd040"}}
const FACTS := ["Arcade machines only ever gave you three letters. Whole friendships had to fit in that. \"HI.\" And there's a letter left over.",
	["@Kiran", "He's let me have that machine on free play since 2011. I've saved about nine hundred dollars. I ought to be rich."]]


static func box() -> Dictionary: return Extras.box("wv_arcade")
static func num(k: String) -> int: return int(box().get(k, 0))
static func round_() -> int: return clampi(num("at"), 0, ROUNDS.size() - 1)
static func done() -> bool: return box().get("told", false)
static func medal(id: String) -> bool: return id == "wv_brd" and done()
static func left() -> Array: return [["Space Raccoon, against BRD", num("at") + int(box().get("beat", false)), ROUNDS.size(), "The machine at Circuit Barn. Beat what's at the top, and give it a few minutes.", "The arcade machine at Circuit Barn works."]] if G.did("files") else []


## What he has to beat. If it's going badly, BRD wasn't having such a good day either.
static func target() -> int: return roundi(ROUNDS[round_()][0] * Settings.by(0.65, 1.0) * pow(0.88, maxi(0, num("tries") - 2)) / 100.0) * 100


## The whole board, best first: [who, how much, whose words they are].
static func board() -> Array:
	var l: Array = []
	for n: int in HIS: l.append(["TRU", n, 0])
	if num("best") > HIS[-1]: l.append(["TRU", num("best"), 0])
	if done(): l.append(["N+B", 9999, 2])
	else:
		var words: Array = ROUNDS[round_()][1]
		for i in words.size(): l.append([words[i], target() - i * 10, 1])
		var said: Array = box().get("said", [])
		if box().get("beat", false) and not said.is_empty(): l.append([said[-1], num("best") + 10, 0])
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[1] > b[1])
	return l.slice(0, 7)


static func ready() -> bool: return not box().get("beat", false) or G.seconds >= float(box().get("next", 0.0)) or float(box().get("next", 0.0)) > G.seconds + BREAK + 1.0


static func verb(id: String) -> String: return "Play Space Raccoon" if id == "arcade" and G.place == "pudding" else ""


static func wants(id: String) -> bool: return id == "arcade" and G.place == "pudding" and not done() and box().get("beat", false) and num("at") > 0 and ready()


static func use(s: Story, id: String) -> bool:
	if id != "arcade" or G.place != "pudding" or not Quarters.open(s): return false
	var g := s.g
	if box().get("beat", false) and ready() and not done():
		if num("at") >= ROUNDS.size() - 1:
			await _meet(s)
			return true
		box().merge({"at": num("at") + 1, "beat": false, "tries": 0}, true)
		G.save()
	var fresh := num("seen") < num("at") + 1 and not done()
	if fresh:
		box()["seen"] = num("at") + 1
		await g.play(Board.new())
		await g.talk([["Norb", ROUNDS[round_()][2]]])
	while true:
		var m := Quarters.Raccoon.new()
		var got := [0]
		m.set_meta("once", true)
		m.over.connect(func(_s: float) -> void: got[0] = int(m.points))
		await g.play(m)
		var score: int = got[0]
		if g.robot: score = maxi(score, target() + 100)
		var best := score > num("best")
		if best: box()["best"] = score
		var won: bool = not done() and not box().get("beat", false) and score > target()
		if won:
			box().merge({"beat": true, "next": G.seconds + BREAK}, true)
			Sound.play("win")
			await _answer(s)
		else: box()["tries"] = num("tries") + 1
		G.save()
		var again := await g.play(Board.new({"score": score, "best": best})) > 0.5
		if again and not g.robot: continue
		if won: g.bark(ROUNDS[round_()][4] if num("at") > 0 else "And STAY fourth.")
		elif done(): g.bark(Fresh.of(["The raccoon's getting older. We ALL are.", "Good run. I'll leave it on for the next guy.", "He got a boot and a burrito. That's a good DAY, for a raccoon."]))
		else: g.bark(Fresh.of(["%s to beat. I had my thumb in the wrong place.", "%s. It hasn't even got thumbs.", "It's %s. I'll come at it with a clear head and a snack."]) % Quarters.commas(target()))
		break
	return true


## His three letters.
static func _answer(s: Story) -> void:
	var g := s.g
	var can: Array = ROUNDS[round_()][3]
	if can.is_empty(): return
	g.lock()
	await g.say("Norb", ["I'm on top. It wants three letters. I've got to make them count.", "Three letters. What do you say to a bird?", "Top again. Three letters. Take your TIME, Norbert."][num("at") % 3])
	var k := clampi(await g.ask(can), 0, can.size() - 1)
	var said: Array = box().get_or_add("said", [])
	said.append(can[k])
	Sound.play("beepbeep", -8.0)
	g.hush()
	g.loose()


static func _meet(s: Story) -> void:
	var g := s.g
	box().merge({"told": true, "best": maxi(num("best"), 4800)}, true)
	G.save()
	await g.talk([["Norb", "Saturday. 3 PM. I came at 2:15, to get a good look at the sky."], ["Norb", "There was a man already standing here. Tank top. Holding two curly fries."],
		["Norb", "I said, \"I'm sorry, Brad, I'm waiting for a BIRD.\""], ["Norb", "He looked at the machine. He looked at me. He looked at the machine for a really long time."], ["Norb", "He said, \"Yeah, bro. Me too.\""],
		["Norb", "It never showed up. So we played two player. We got nine thousand, nine hundred and ninety nine. It doesn't GO any higher."]])
	await g.play(Board.new({"score": 9999, "best": true}))
	await g.talk([["Norb", "It only gives you three letters, for two people. He put an N, and a plus. I said, \"What's the B for?\""], ["Norb", "He said, \"...Bird.\""], ["Norb", "That's the nicest thing Brad's ever done for anybody."]])


static func robot(g: Game) -> void:
	var s := g.story
	await g.go("pudding", "circuit")
	for i in ROUNDS.size() + 1:
		box()["next"] = 0.0
		await s.use("arcade")
	if not medal("wv_brd"): push_error("ROBOT FAILED: the bird never turned up")
	await s.use("arcade")
	for q: Array in ROUNDS:
		for w: String in q[1] + q[3]: if w.length() > 3: push_error("ROBOT FAILED: more than three letters: " + w)
	if board().size() > 7 or g.busy != 0: push_error("ROBOT FAILED: arcade, the board or the busy count")


# ================================================================ the board
class Board extends Mini:
	func begin() -> void: page_only = true

	func auto() -> void: end(0.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if pressed(e) or e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(1.0 if pressed(e) else 0.0)

	func _draw() -> void:
		var after := o.has("score")
		frame("SPACE RACCOON", "%s: %s   %s: that'll do" % [Controls.key("use"), "again", Controls.key("back")] if after and int(o.score) < 9999 else "%s: go on" % Controls.key("use"))
		var c := area.get_center().x
		draw_rect(Rect2(c - 300, area.position.y + 62, 600, 418), Color("07080c"))
		for i in 40: # the sky behind it
			var at := Vector2(fposmod(i * 137.5, 590.0), fposmod(i * 71.3 + t * (4 + i % 3 * 3), 408.0))
			draw_rect(Rect2(Vector2(c - 295, area.position.y + 66) + at, Vector2(2, 2)), Color(1, 1, 1, 0.2 + 0.2 * (i % 3)))
		middle(Vector2(c, area.position.y + 104), "%s" % Quarters.commas(roundi(o.score * smoothstep(0.0, 0.7, t))) if after else "HALL OF FAME", 38, UI.AMBER, Kit.pc)
		var l := WvArcade.board()
		for i in l.size():
			var y := area.position.y + 158 + i * 46
			if t < 0.12 * i: break
			var k := Color("ffd86a") if l[i][2] == 2 else Color("6ad8ff") if l[i][2] == 1 else UI.GREEN
			text(Vector2(c - 250, y), "%d" % (i + 1), 32, UI.DIM, Kit.pc)
			text(Vector2(c - 170, y), l[i][0], 36, k, Kit.pc)
			draw_string(Kit.pc, Vector2(c - 20, y), Quarters.commas(l[i][1]), HORIZONTAL_ALIGNMENT_RIGHT, 260, 32, k)
