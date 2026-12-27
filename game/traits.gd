class_name Traits
## Who he is: good points and known issues, picked on his first trip up, and skills that go up by doing things. Mostly sitting.

## [id, name, what it costs (or gives back, below nought), what it says, what it does]
const LIST := [
	["soft", "Soft Shoes", 3, "Eleven years of not waking Mother.", "Sneaks a lot faster."],
	["stride", "Purposeful Stride", 4, "He's late for something. He won't say what.", "Walks and runs a bit faster."],
	["camel", "Camel", 2, "One can. All day. He's proud of it.", "Fizz lasts twice as long."],
	["thick", "Thick Skin", 2, "He's read the comments. ALL the comments.", "People tire him out half as fast."],
	["lecturer", "Born Lecturer", 3, "He once cleared a wedding.", "Explains people to sleep quicker."],
	["magpie", "Magpie", 3, "It was just LYING there. In a drawer. In a house.", "Finds something in more drawers."],
	["beige", "Forgettable", 4, "His own yearbook has a question mark.", "Guards don't see him from as far."],
	["stomach", "Iron Stomach", 2, "It's not \"expired\". It's \"experienced\".", "Food does twice the good."],
	["breather", "Loud Breather", -3, "You can hear him from the porch. NEXT door's porch.", "Guards notice him from further off."],
	["flat", "Flat Feet", -3, "They go \"pap\". Pap. Pap. Pap.", "Runs slower, and not as far."],
	["thirsty", "Always Thirsty", -2, "Water's for fish. Fish that've given up.", "Fizz runs out faster."],
	["shy", "Easily Peopled", -2, "A man said \"morning\" to him. It took all day.", "People tire him out faster."],
	["fussy", "Fussy Eater", -2, "Tenders. Plain. Not touching.", "Food does half the good."],
	["pale", "Indoor Skin", -2, "He's see-through at noon.", "Burns in the sun twice as fast."],
	["mutter", "Mutters", -1, "He's not talking to you. He's talking NEAR you.", "Talks to himself twice as often."],
	["hathair", "Hat Hair", -1, "Nobody knows. There's a hat on it.", "Does nothing. Nobody will EVER know."],
]
const JOBS := ["Independent Researcher", "Between Things (11 years)", "Forum Moderator (unpaid)", "Night Watchman (his own house)", "Gifted Child (retired)"]
## [id, name, what it does, what he says when it goes up]
const SKILLS := [
	["explain", "Explaining", "People drop off sooner.", ["I've found a new way to say \"actually\".", "I can do footnotes now. OUT LOUD.", "That one snored before I'd begun.", "I've cut it down to the good parts. It's all good parts.", "Somebody said \"go on\". I think they meant it.", "I drew it in the air. They nodded at the air.", "I can do the whole thing between two bus stops.", "He asked a question. It was \"where's the door\". It still counts.", "I explained it to a parking meter first. As a warm up.", "They finished my sentence. They finished it right."]],
	["sneak", "Sneaking", "He's quicker on tiptoe.", ["My knees only click on the way DOWN now.", "I'm like a shadow. A wide one.", "I snuck up on myself.", "The third stair creaks. So I don't have a third stair.", "A cat didn't look up. A cat.", "I breathed in, and I went behind a lamppost. Nearly all of me.", "I walked past a mirror. Nobody was in it. ...It was a picture.", "It's all in the toes. Nobody credits the toes.", "I sat in a room for an hour. They turned the lights off.", "I said \"boo\", and then I had to say where I was."]],
	["cardio", "Cardio", "Running uses less fizz, and he can keep it up for longer.", ["I ran. On purpose. Don't tell Mother.", "My lungs sent a complaint. In writing.", "I've got a second wind. I never used the first.", "I passed a jogger. He was tying his shoe. I PASSED him.", "Something in my leg woke up. It said, \"Who's this?\"", "I ran for a bus I didn't need.", "A man on a bench said I had \"a pace\". I'm having it framed.", "I've learned to breathe in AND out.", "The hat stayed on the whole way. That's technique.", "I wasn't being chased. I checked. I just went."]],
	["rummage", "Rummaging", "There's more in the drawers.", ["I know what's in it by the squeak.", "Every sock tells a story. Usually the same one.", "I've got the fingers of a much worse person.", "It's never the top drawer. It's never EVER the top drawer.", "I put it all back neater. That's how they'll know.", "There's always one key that doesn't fit anything. I love that key.", "I can find a dime in the dark. It says so on the dime.", "You start at the back. The front's what they WANT you to see."]],
	["talk", "Small Talk", "People wear him out less.", ["I said \"how are you\". And then I waited.", "I made it all the way to the weather.", "Somebody laughed. I'd made a joke. It was on purpose.", "I asked about her knee. She's got TWO of them. We did both.", "There was a silence. I didn't put a fact in it.", "I said \"you too\", and it was the right time to say it.", "Somebody waved. I waved back. We were BOTH finished at the same time.", "I remembered his kid's name. He had to look it up."]],
	["snack", "Snacking", "Food does more good.", ["I can taste the year.", "I've started bringing my own napkin. It's got my initials on it.", "I've stopped chewing the easy ones.", "I had one now, and I saved one for later. Later was the porch.", "I can tell which side it was fried on.", "I shared one. I gave him the good one. I don't know what's happening to me.", "There's a right order. It's crispy, soft, crispy."]],
	["detect", "Detecting", "Each case he closes is worth 1 more credibility.", ["I'm starting to see how it all fits. It doesn't. But I can SEE it.", "I've got a feeling about this. It's in my neck.", "Everybody's hiding something. Some of it's nice.", "I didn't say anything. I just raised the brim. He told me everything.", "It's never who you think. So I've started thinking of somebody else.", "I looked at the shoes first. It's always in the shoes.", "I was wrong twice, and I got there quicker."]],
	["sit", "Sitting", "People sit down beside him.", ["Lower back: loose. Mind: sharp. Chair: warm.", "I've found a new part of the chair.", "There are only four men alive who can sit like this.", "I sat so well that somebody asked me where the restroom was.", "I got up, and the chair stayed down. That's respect.", "I can do a bench now. A bench is hard. There's no arms to help you."]],
]
const TOP := 10


static func has(id: String) -> bool:
	return id in G.traits


static func find(id: String) -> Array:
	for q: Array in LIST:
		if q[0] == id:
			return q
	return []


## What's left to spend. He can't leave the house owing.
static func spare(l: Array) -> int:
	var n := 0
	for id: String in l:
		n -= int(find(id)[2])
	return n


## The experience it takes to get to a level.
static func need(n: int) -> float:
	return 10.0 * n * (n + 1) / 2.0


static func level(id: String) -> int:
	var xp := float(G.skills.get(id, 0.0))
	var n := 0
	while n < TOP and xp >= need(n + 1):
		n += 1
	return n


## He's done a bit of something. `xp` is about one for each thing anybody would notice.
static func learn(id: String, xp: float, says := true) -> void:
	if G.hero != "Norb" or Game.me == null or not Game.me.playing:
		return
	var was := level(id)
	G.skills[id] = float(G.skills.get(id, 0.0)) + xp * Snacks.k("learn") * Treats.curtain() * Perks.k("learn")
	var now := level(id)
	if now == was or not says:
		return
	Sound.play("clue", -6.0)
	for q: Array in SKILLS:
		if q[0] == id:
			var opened := Knacks.up(id, now)
			Game.me.ui.toast("%s: level %d" % [q[1], now], opened if opened != "" else q[2], Color("9ad0ff"))
			if Game.me.busy == 0:
				Game.me.bark(q[3][(now - 1) % q[3].size()])


## What a skill does for him by now, for its page in the coat.
static func does(id: String) -> String:
	for q: Array in SKILLS: if q[0] == id: return q[2] + "\n" + Knacks.page(id)
	return ""


static func pace(run: bool, sneaking: bool) -> float:
	var k := (1.08 if has("stride") else 1.0) * Snacks.k("pace") * Moods.pace() * Perks.k("pace")
	if sneaking:
		return 1.35 * (1.35 if has("soft") else 1.0) * (1.0 + level("sneak") * 0.03) * Gear.sneaks()
	return (4.5 * (0.88 if has("flat") else 1.0) if run else 2.55) * k * Uptown.pace() * Stock.k("pace")


static func thirst() -> float:
	return (0.5 if has("camel") else 1.0) * (1.6 if has("thirsty") else 1.0) * Snacks.k("thirst") * Gear.thirst() * Perks.k("thirst") * Stock.k("thirst") * KnMenu.fed() * Needs.thirst()


static func people() -> float:
	return (0.5 if has("thick") else 1.0) * (1.6 if has("shy") else 1.0) * (1.0 - level("talk") * 0.05) * Snacks.k("people") * Moods.people() * Gear.people_() * Perks.k("people") * Stock.k("people")


static func noticed() -> float:
	return (0.85 if has("beige") else 1.0) * (1.15 if has("breather") else 1.0) * Moods.noticed() * Gear.noticed() * Treats.hem() * Perks.k("noticed") * Stock.k("noticed") * Chill.noticed() * LunchRush.eyes()


static func bores() -> float:
	return (1.35 if has("lecturer") else 1.0) * (1.0 + level("explain") * 0.05) * Snacks.k("bores") * Moods.bores() * Gear.bores() * Perks.k("bores") * Stock.k("bores") * Needs.bores()


static func food() -> float:
	return (2.0 if has("stomach") else 1.0) * (0.5 if has("fussy") else 1.0) * (1.0 + level("snack") * 0.05) * Snacks.k("food") * Perks.k("food")


# ================================================================ the form
class Form extends Mini:
	## Filled in once, at the reception desk of a spaceship (story.gd, "waiting"). Good points cost something, and known issues pay for them.
	var at_ := 0
	var side := 0 # 0 good points, 1 known issues, 2 the job and the button
	var got: Array = []
	var job := 0
	var _sure := false
	var said := "You only fill this in once. Good points are paid for in issues."

	func begin() -> void:
		job = randi() % JOBS.size()

	func auto() -> void:
		got = ["magpie", "breather"]
		_sign()

	func list(k: int) -> Array:
		return LIST.filter(func(q: Array) -> bool: return (q[2] > 0) == (k == 0))

	func row(k: int, i: int) -> Rect2:
		return Rect2(area.position.x + 24 + k * 420, area.position.y + 146 + i * 34, 412, 31)

	func low(i: int) -> Rect2: # the job, at random, sign here
		return Rect2(area.position.x + [24, 392, 612][i], area.end.y - 90, [356, 208, 244][i], 40)

	func _input(e: InputEvent) -> void:
		if ended:
			return
		var n := 3 if side == 2 else 8
		if e.is_action_pressed("g_down"):
			if side < 2 and at_ == 7:
				at_ = 0 if side == 0 else 2
				side = 2
			elif side < 2: at_ += 1
		elif e.is_action_pressed("g_up"):
			if side == 2:
				side = 0 if at_ == 0 else 1
				at_ = 7
			else: at_ = maxi(0, at_ - 1)
		elif e.is_action_pressed("g_right"):
			if side == 2: at_ = mini(at_ + 1, 2)
			else: side = 1
		elif e.is_action_pressed("g_left"):
			if side == 2: at_ = maxi(at_ - 1, 0)
			else: side = 0
		elif e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			var hit := false
			for k in 2:
				for i in 8:
					if row(k, i).has_point(mouse_at(e)):
						side = k; at_ = i; hit = true
			for i in 3:
				if low(i).has_point(mouse_at(e)):
					side = 2; at_ = i; hit = true
			if e is InputEventMouseMotion or not hit:
				return
			_pick()
		elif e.is_action_pressed("g_use"):
			_pick()
		elif e.is_action_pressed("g_pause"): # on a controller that's how you say you're done
			side = 2
			at_ = 2
			said = "Ready? Then sign it. %s" % Controls.key("use")
		elif e.is_action_pressed("g_back"):
			if not _sure: # there's only ever the one form
				_sure = true
				said = ("Throw the form away? %s again, and it's in the trash." if not got.is_empty() else "Hand it in blank? It stays in his coat, for when you know him better. %s again.") % Controls.key("back")
			else: end(-1.0)
		else:
			return
		get_viewport().set_input_as_handled()
		at_ = clampi(at_, 0, n if side == 2 and n < 3 else (2 if side == 2 else 7))
		Sound.play("tick", -14.0)

	func _pick() -> void:
		_sure = false
		if side == 2:
			match at_:
				0:
					job = (job + 1) % JOBS.size()
					said = "It's all the same desk. On a case: %s." % _way(JOBS[job])
				1: _chance()
				2: _sign()
			return
		var q: Array = list(side)[at_]
		if q[0] in got:
			got.erase(q[0])
		else:
			got.append(q[0])
		Sound.play("pick", -8.0)
		said = q[3]

	func _chance() -> void:
		got = []
		var all: Array = LIST.map(func(q: Array) -> String: return q[0])
		all.shuffle()
		for id: String in all:
			if got.size() < 5 and (Traits.find(id)[2] < 0 or Traits.spare(got) >= int(Traits.find(id)[2])):
				got.append(id)
		said = "That's uncanny. That's him."

	## How this sort of man gets an answer out of somebody.
	func _way(id: String) -> String:
		return (Ways.HOW[id][0] as String).to_lower()

	func _sign() -> void:
		if Traits.spare(got) < 0:
			Sound.play("bonk")
			said = "He needs %s of issues. Be honest." % Kit.count(-Traits.spare(got), "more point")
			return
		G.traits = got.duplicate()
		G.looks["job"] = JOBS[job]
		Sound.play("win")
		end(1.0, 0.3)

	func _draw() -> void:
		frame("KNOW YOURSELF (FORM 1-A)", "%s: check it. Good points cost, issues pay. %s: never mind." % [Controls.key("use"), Controls.key("back")])
		text(area.position + Vector2(24, 74), "Name: NORBERT PLUNKETT.  Age: 34.  Height: \"depends on the hat\".", 21, UI.DIM)
		var k: int = Traits.spare(got)
		text(area.position + Vector2(24, 104), said, 23, Color("ffe8b0"), Kit.hand)
		text(area.position + Vector2(690, 104), "Points: %d" % k, 26, UI.GREEN if k >= 0 else Color("ff7a6a"), Kit.bold)
		for s in 2:
			text(row(s, 0).position + Vector2(0, -8), ["GOOD POINTS", "KNOWN ISSUES"][s], 20, UI.GREEN if s == 0 else UI.AMBER, Kit.bold)
			var l := list(s)
			for i in l.size():
				var r := row(s, i)
				var on := side == s and at_ == i
				draw_rect(r, Color("24352d") if on else Color("1b1e20"))
				if on: draw_rect(r, UI.GREEN, false, 1.5)
				draw_rect(Rect2(r.position + Vector2(8, 8), Vector2(15, 15)), UI.DIM, false, 1.5)
				if l[i][0] in got:
					draw_line(r.position + Vector2(9, 15), r.position + Vector2(15, 22), UI.GREEN, 3)
					draw_line(r.position + Vector2(15, 22), r.position + Vector2(26, 5), UI.GREEN, 3)
				text(r.position + Vector2(36, 22), l[i][1], 20, UI.TEXT if on or l[i][0] in got else UI.DIM)
				text(r.position + Vector2(378, 22), "%+d" % -int(l[i][2]), 19, UI.AMBER if s == 1 else UI.GREEN, Kit.bold)
		if side < 2:
			middle(Vector2(area.get_center().x, area.end.y - 101), "%s  On a case: %s." % [list(side)[at_][4], _way(list(side)[at_][0])], 20, UI.TEXT)
		for i in 3:
			var r := low(i)
			var on := side == 2 and at_ == i
			draw_rect(r, Color("24352d") if on else Color("1b1e20"))
			draw_rect(r, UI.GREEN if on else UI.LINE, false, 1.5)
			middle(r.get_center() + Vector2(0, 7), ["Job: " + JOBS[job], "Surprise me", "That's him. Sign here."][i], 20, UI.TEXT if on else UI.DIM)
