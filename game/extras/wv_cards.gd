class_name WvCards
extends RefCounted
## The card table at Golden Hours. Morty and Alma have been at one hand since March, because the third player went out to see who was honking and got on the wrong bus.
## Norb sits in for him. It's a real game of bluffing: Morty gives himself away with his ears, and Alma looks up over her cards.
## How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_cards"): in_ (he's sat down once), won, played, card (how many postcards he's heard).

const HATS := [["wv_visor", "The Dealer's Visor", "It's green, and you can see through it. Everybody looks like they're lying. They are.", "won"]]
const MEDALS := {"wv_cards": ["Sitting In", "I finished a man's hand for him. It had been his turn since March.", "Win five hands at the card table at Golden Hours."]}
const NEWS := {"wv_cards": {"when": ["sheriff", 1], "in": "pudding", "thing": "wv_table", "say": ["There's an empty chair", "Golden Hours, on Custard Street. They're a player short, and the cards are already dealt."], "c": "a8b8e8"}}
const FACTS := [["@Alma", "She doesn't look at your cards. She looks at your hat. I've started keeping it very still."], "The king of hearts is the only king without a mustache. The other three KNOW something.",
	["@Morty", "Hardly anybody can move their ears. He can't stop. It's cost him about forty dollars."]]
const POSTCARDS := [ # from the man in the third chair, after a hand Norb's won
	["\"IT WAS NOT MY BUS. LOVELY PEOPLE. WHO'S WINNING?\"", "He got on the wrong bus in March?", "It's a very long bus, son."],
	["\"SAW A DAM. THEY GAVE ME A HAT. TELL ALMA I KNOW ABOUT THE FOUR.\"", "What four?", "I don't know what he's talking about, dear. Deal."],
	["\"THE DRIVER RETIRED. I'M DRIVING NOW. HEADED YOUR WAY, MORE OR LESS. KEEP MY SEAT WARM.\"", "I've been keeping it warm. Am I in his way?", "He says keep it warm, son. He doesn't say get up."]]
const WON := 3 # hands, for the visor


static func box() -> Dictionary: return Extras.box("wv_cards")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "wv_cards" and num("won") >= 5
static func left() -> Array: return [["Hands won at Golden Hours", mini(num("won"), 5), 5, "The card table. Watch Morty's ears, and Alma's eyes.", "There's a card game at Golden Hours."]] if G.did("files") else []
static func verb(id: String) -> String: return ("Look at the empty chair" if not box().get("in_", false) else "Sit in for a hand") if id == "wv_table" else ""


static func use(s: Story, id: String) -> bool:
	if id != "wv_table" or G.hero != "Norb": return false
	var g := s.g
	if not g.place.folk.has("Morty") or not g.place.folk.has("Alma"):
		g.bark("They've left their cards face down. I'm not going to look. I'm going to look at the ceiling.")
		return true
	if not box().get("in_", false):
		await g.talk([["Morty", "Don't touch those. Those are Sid's."], ["Norb", "Where's Sid?"], ["Alma", "He went to see who was honking, dear."], ["Norb", "When?"], ["Alma", "March."],
			["Norb", "..."], ["Norb", "Then the two of you have been sitting here, waiting for HIM?"], ["Morty", "It might be his turn."], ["Norb", "I could... I could just hold them FOR him. Till he's back."], ["Alma", "Morty. Pull out the chair."]])
		box()["in_"] = true
		G.save()
	var m := Cheat.new({"n": num("played")})
	m.set_meta("once", true)
	var how := await g.play(m)
	if m.quit: return true
	box()["played"] = num("played") + 1
	if how < 0.9:
		await g.talk([Fresh.of([["Alma", "You blink when it's a low one, dear."], ["Morty", "You had me worried, son. For about a second and a half."], ["Alma", "Never mind, dear. Sid never won one either."], ["Morty", "Beginner's luck. Mine. I began in 1951."]])])
		G.save()
		return true
	box()["won"] = num("won") + 1
	var n := num("won")
	await g.talk([[["Morty", "He's OUT! The kid's out! Look at that. Not a card on him."], ["Alma", "Oh, well done, dear. I had you for a six."], ["Morty", "It was the ears, wasn't it?"], ["Alma", "I looked up. I shouldn't have looked up."]][(n - 1) % 4]])
	Purse.earn(g, 2, "Won at cards. That's %d %s." % [n, "hand" if n == 1 else "hands"])
	if num("card") < POSTCARDS.size() and n >= [1, 2, 4][num("card")]:
		var q: Array = POSTCARDS[num("card")]
		box()["card"] = num("card") + 1
		await g.talk([["Alma", "There's a postcard from Sid, dear. Read it out."], ["Norb", q[0]], ["Norb", q[1]], ["Alma" if "dear" in q[2] else "Morty", q[2]]])
	if n == WON and "wv_visor" not in G.owned:
		await g.talk([["Morty", "Here. House rules. Three hands, and you get the visor."], ["Norb", "Who had it last?"], ["Morty", "It's always been on that hook. Nobody's ever got to three."]])
		await s._new_hat("wv_visor")
	if n == 5: await g.talk([["Alma", "We've put your name on the chair, dear."], ["Norb", "\"SID'S.\" And under it, \"OR NORBERT'S.\""], ["Morty", "It's the \"or\" that took a vote."]])
	G.save()
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "wv_visor": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.158, 0.158, 0.05, Color("2a4a34"), 0, 0, 18) # the band, and the shade in front of it
	for i in 9:
		var a := deg_to_rad(-64.0 + i * 16.0)
		m.at(Vector3(sin(a) * 0.2, y + 0.005, cos(a) * 0.2), Vector3(14, rad_to_deg(a), 0)).box(Vector3.ZERO, Vector3(0.068, 0.012, 0.13), Color("4ac86a"), 0, 0.15)
	m.at()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	g.set_hour(11.0, true)
	await g.go("pudding", "cv_old_in")
	CvTown.people(g.place)
	if not g.place.things.has("wv_table"):
		push_error("ROBOT FAILED: there's no card table")
		return
	for i in 6: await s.use("wv_table")
	if not medal("wv_cards") or "wv_visor" not in G.owned: push_error("ROBOT FAILED: six hands, and no visor")
	# and hands that nobody helps along: they all have to come to an end, and nobody loses a card
	var out := [0, 0, 0]
	for go in 300:
		var m := Cheat.new({"n": go % 9})
		m.begin()
		m.deaf = true
		var turns := 0
		while not m.ended and turns < 4000:
			turns += 1
			m.step(0.25)
			var all: int = m.pile.size() + m.gone + m.hands[0].size() + m.hands[1].size() + m.hands[2].size()
			if all != 15:
				push_error("ROBOT FAILED: %d cards" % all)
				return
			if m.state == 0 and m.who == 0 and turns % 2: m.lay_mine(m.best())
			elif m.state == 1 and m.who != 0 and m.lying and randf() < 0.12: m.call_it(0)
		if not m.ended:
			push_error("ROBOT FAILED: a hand of cards that never ends")
			return
		out[m.winner] += 1
		m.free()
	print("wv_cards: he won %d of 300, Morty %d, Alma %d" % out)
	if out[0] < 60 or out[0] > 200: push_error("ROBOT FAILED: that isn't a fair game")


# ================================================================ the game
class Cheat extends Mini:
	## Everybody has five cards. A card goes down on its face, and whoever put it there says what it is: it has to be higher than the last one.
	## If it isn't, that's a lie, and anybody can call it. Whoever's wrong picks up the pile. After a nine it starts from the bottom.
	## The first one with no cards left has won.
	const TOP := 9
	const AT := [Vector2(440, 430), Vector2(210, 118), Vector2(670, 118)]
	const WHO := ["Norb", "Morty", "Alma"]
	const NAMES := ["", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine"]
	var hands: Array = [[], [], []]
	var pile: Array = []
	var gone := 0 # cards out of it, after a nine
	var who := 0 # whose turn it is
	var state := 0 # 0: they're thinking, 1: it's down, and anybody can call it, 2: turned over
	var last := 0 # what was said
	var card := 0 # what it really is
	var said := 0
	var lying := false
	var wait := 0.0
	var long := 1.0 # how long that was, to begin with
	var at_ := 0
	var caller := -1
	var winner := -1
	var words := ""
	var by_ := 0 # whose words
	var tell := [0.0, 0.0, 0.0] # how far up his ears are, and her eyes
	var fake := false # one of them looks up for nothing
	var quit := false
	var deaf := false # for the test: nothing to hear
	var turns := 0

	func begin() -> void:
		var deck: Array = range(1, TOP + 1) + range(1, TOP + 1)
		deck.shuffle()
		for i in 15: hands[i % 3].append(deck[i])
		for h: Array in hands: h.sort()
		who = 1
		_think()

	func auto() -> void:
		winner = 0
		end(1.0)

	func _hear(n := "", db := 0.0, pitch := 1.0) -> void:
		if n == "": super._hear()
		elif not deaf: Sound.play(n, db, pitch)

	func _think() -> void:
		state = 0
		caller = -1
		wait = randf_range(0.7, 1.5)
		if who == 0:
			at_ = clampi(at_, 0, maxi(0, hands[0].size() - 1))
			wait = 0.0

	func say_of(c: int) -> int: return c if c > last else last + 1 # what he'd say it was

	## What the test plays: the lowest one that's true, or else the lowest there is.
	func best() -> int:
		for i in hands[0].size(): if hands[0][i] > last: return i
		return 0

	func lay_mine(i: int) -> void:
		if state == 0 and who == 0 and i >= 0 and i < hands[0].size(): _lay(i)

	func _lay(i: int) -> void:
		turns += 1
		card = hands[who][i]
		hands[who].remove_at(i)
		said = say_of(card)
		lying = said != card
		pile.append(card)
		state = 1
		by_ = who
		words = ["%s.", "That's a %s.", "%s, dear."][who] % NAMES[said]
		words = words.left(1).to_upper() + words.substr(1)
		fake = who > 0 and not lying and randf() < minf(0.05 + float(o.get("n", 0)) * 0.03, 0.22)
		long = Settings.by(3.4, 2.5) if who > 0 else randf_range(1.1, 1.7)
		wait = long
		caller = -1
		for k: int in [1, 2]: # whether one of the others is going to call it
			if k == who or caller > 0: continue
			var last_card: bool = hands[who].is_empty()
			var sure := (0.3 if lying else 0.06) if who == 0 else (0.16 if lying else 0.03)
			if who == 0: sure *= Settings.by(0.75, 1.0)
			if last_card: sure += 0.25
			if randf() < sure: caller = k
		_hear("rustle", -8.0)

	func call_it(k: int) -> void:
		if state != 1 or k == who: return
		caller = k
		by_ = k
		words = ["That's a lie.", "I don't think it is.", "Turn it over, dear."][k]
		state = 2
		var loser := who if lying else k
		wait = 2.6
		_hear("bonk" if loser == 0 else "good", -6.0)

	func _go_on() -> void:
		if state == 2:
			var loser := who if lying else caller
			hands[loser].append_array(pile)
			hands[loser].sort()
			pile.clear()
			last = 0
			words = ""
		else:
			last = said
			if last >= TOP:
				gone += pile.size()
				pile.clear()
				last = 0
		if hands[who].is_empty():
			_over(who)
			return
		if turns > 70: # they've got pudding at four
			var few := [0, 1, 2]
			few.sort_custom(func(a: int, b: int) -> bool: return hands[a].size() < hands[b].size())
			_over(few[0])
			return
		who = (who + 1) % 3
		_think()

	func _over(k: int) -> void:
		winner = k
		if deaf: ended = true
		else: end(1.0 if k == 0 else 0.3, 0.9)

	func step(dt: float) -> void:
		for k: int in [1, 2]: tell[k] = move_toward(tell[k], 1.0 if state == 1 and who == k and (lying or fake) and wait < long - 0.25 else 0.0, dt * 5.0)
		if ended: return
		if state == 0 and who == 0: return
		wait -= dt
		if wait > 0.0:
			if state == 1 and caller > 0 and wait < long * 0.35: call_it(caller)
			return
		if state == 0:
			var h: Array = hands[who]
			var true_ := range(h.size()).filter(func(i: int) -> bool: return h[i] > last)
			_lay(0 if true_.is_empty() or h[0] <= last and randf() < 0.3 else true_[0])
		else: _go_on()

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			quit = true
			end(0.0)
		elif state == 0 and who == 0:
			var n: int = hands[0].size()
			if e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, n)
			elif e.is_action_pressed("g_right"): at_ = posmod(at_ + 1, n)
			elif e is InputEventMouseMotion:
				for i in n: if spot(i).has_point(mouse_at(e)): at_ = i
				return
			elif pressed(e): _lay(clampi(at_, 0, n - 1))
			else: return
		elif state == 1 and who != 0 and pressed(e): call_it(0)
		elif state == 2 and wait < 2.0 and pressed(e): wait = 0.01
		elif state == 1 and who != 0 and e.is_action_pressed("g_down"): wait = minf(wait, 0.05 if caller < 0 else long * 0.34)
		else: return
		get_viewport().set_input_as_handled()

	func spot(i: int) -> Rect2:
		var n: int = hands[0].size()
		var gap := minf(82.0, 620.0 / maxf(n, 1.0))
		return Rect2(area.position + Vector2(440 - gap * (n - 1) / 2.0 + i * gap - 36, 373 - (18 if i == at_ and state == 0 and who == 0 else 0)), Vector2(72, 100))

	func _card(r: Rect2, c: int, lit := false) -> void: # nought is its back
		draw_rect(Rect2(r.position + Vector2(3, 4), r.size), Color(0, 0, 0, 0.35))
		draw_rect(r, Color("f2ecdc") if c > 0 else Color("a83a40"))
		if c > 0:
			middle(r.get_center() + Vector2(0, 16), str(c), 46, Color("a83a40") if c % 2 else Color("26282e"), Kit.bold)
		else:
			draw_rect(r.grow(-6), Color("e8c8b0"), false, 2.0)
			for i in 3: draw_line(r.position + Vector2(12 + i * r.size.x / 4.0, 12), r.position + Vector2(12 + i * r.size.x / 4.0, r.size.y - 12), Color("c8646a"), 2.0)
		draw_rect(r, UI.GREEN if lit else Color(0, 0, 0, 0.5), false, 4.0 if lit else 1.5)

	func _head(k: int) -> void:
		var c: Vector2 = area.position + AT[k]
		var up: float = tell[k]
		if k == 1:
			for x: float in [-1.0, 1.0]: # those are the ears
				draw_set_transform(c + Vector2(x * 34, 12 - up * 20), x * up * 0.3, Vector2(x, 1.0))
				ear.stand(self, Vector2(0, 25))
			draw_set_transform(Vector2.ZERO)
		Dolls.bust(self, WHO[k], c + Vector2(0, 4), 31.0, {"clip": Rect2(area.position + Vector2(24, 60), Vector2(832, 200)), "gaze": Vector2(0, -1.0 if k == 2 and up >= 0.5 else 0.7), "lids": 0.0 if k == 2 and up >= 0.5 else 0.45 if k == 2 else -1.0, "nod": -0.14 if k == 2 and up >= 0.5 else 0.1, "lift": up})

	var room: Scenery
	var top_: Scenery
	var ear: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(832, 426), 130, {"dim": 0.8})
		room.wall(Color("a8907a"), 8, Color("6a4a34")).ground(Color("6a4a40"), 4)
		room.panel(Rect2(356, 14, 120, 76), Color("e8e0d0"), 0, 0.05).panel(Rect2(364, 22, 104, 60), Color("8ab8d0"), 0, 0.07, 0.2).panel(Rect2(414, 22, 4, 60), Color("e8e0d0"), 0, 0.1)
		for x: float in [348.0, 484.0]: room.m.box(room.wall_at(x, 54, 0.1), Vector3(0.36, 1.3, 0.1), Color("b85a5a"), 15)
		for q: Array in [[60, 40, "7a9a6a"], [770, 44, "c8a05a"]]: room.panel(Rect2(q[0] - 26, q[1] - 22, 52, 44), Color("6a4a34"), 1, 0.05).panel(Rect2(q[0] - 20, q[1] - 16, 40, 32), Color(q[2]), 0, 0.07)
		for x: float in [186.0, 646.0]: room.m.soft(room.wall_at(x, 96, 0.2), Vector3(1.5, 1.7, 0.2), 0.14, Color("7a5a48"), 15)
		top_ = Scenery.new(self, Vector2(832, 326), 0, {"tilt": 64.0, "clear": true})
		var deep := 300.0 / 75.0 / sin(deg_to_rad(64.0))
		var mid := top_.floor_at(416, 176)
		top_.m.soft(mid, Vector3(10.9, 0.3, deep + 0.2), 0.12, Color("6a4630"), 1).box(mid + Vector3(0, 0.13, 0), Vector3(10.4, 0.06, deep - 0.3), Color("2e5a3e"), 15)
		for q: Array in [[60, 60, "c84a3a"], [776, 70, "4a7ab8"]]: top_.m.cyl(top_.floor_at(q[0], q[1]) + Vector3(0, 0.16, 0), 0.15, 0.16, 0.26, Color(q[2])).cyl(top_.floor_at(q[0], q[1]) + Vector3(0, 0.41, 0), 0.13, 0.13, 0.02, Color("4a2a1a"))
		ear = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.2, 0), Vector3(0.17, 0.21, 0.08), Color("e6c0a6")).ball(Vector3(0.02, 0.2, 0.06), Vector3(0.09, 0.13, 0.05), Color("cf9f88")).done()), Vector2(130, 70), {"tilt": 0.0})

	func _draw() -> void:
		var mine := state == 0 and who == 0
		var hint := ""
		if mine: hint = "%s: pick   %s: put it down" % [Controls.key("move"), Controls.key("use")]
		elif state == 1 and who != 0: hint = "%s: \"That's a LIE.\"   Or let it go." % Controls.key("use")
		frame("SID'S HAND", hint + "   %s: leave" % Controls.key("back"))
		if room == null: _room()
		room.show(self, area.position + Vector2(24, 60))
		_head(1)
		_head(2)
		top_.show(self, area.position + Vector2(24, 160))
		var c := area.position + Vector2(440, 268)
		for i in mini(pile.size(), 9):
			var top := i == mini(pile.size(), 9) - 1
			draw_set_transform(c + Vector2(sin(i * 2.3) * 7, cos(i * 1.7) * 4), sin(i * 5.1) * 0.12 * (0.0 if top else 1.0))
			_card(Rect2(-34, -48, 68, 96), card if top and state == 2 else 0)
			draw_set_transform(Vector2.ZERO)
		var under := area.position + Vector2(190, 268)
		if last > 0 or state > 0:
			middle(under, "It has to beat" if state == 0 else "They say it's" if who != 0 else "He says it's", 20, Color("c8dcc8"))
			middle(under + Vector2(0, 46), "%s" % NAMES[last if state == 0 else said].to_upper(), 42, Color.WHITE, Kit.bold)
		elif pile.is_empty(): middle(under + Vector2(0, 20), "Anything goes.", 24, Color("c8dcc8"))
		if words != "" and state > 0:
			var at: Vector2 = area.position + [Vector2(440, 366), Vector2(300, 212), Vector2(580, 212)][by_]
			if by_ != who or state < 2: shout(at, words, 26, Color.WHITE, Kit.bold)
		if state == 1 and who != 0: bar(area.position + Vector2(560, 262), 200, wait / long, UI.AMBER)
		if state == 2:
			var loser := who if lying else caller
			middle(area.position + Vector2(690, 250), "It's a %s." % NAMES[card], 28, UI.GREEN if loser != 0 else Color("ff9a8a"), Kit.bold)
			middle(area.position + Vector2(690, 284), "%s up the pile." % (["Norb picks", "Morty picks", "Alma picks"][loser]), 21, UI.TEXT)
		var n: int = hands[0].size()
		for i in n: _card(spot(i), hands[0][i], mine and i == at_)
		if mine and n > 0:
			var my: int = hands[0][clampi(at_, 0, n - 1)]
			if my > last: middle(area.position + Vector2(690, 268), "Honest.", 26, UI.GREEN, Kit.bold)
			else:
				middle(area.position + Vector2(690, 254), "A lie.", 26, Color("ffb070"), Kit.bold)
				middle(area.position + Vector2(690, 286), "He'll say it's a %s." % NAMES[say_of(my)], 21, UI.TEXT)
