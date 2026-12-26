class_name SdFour
extends RefCounted
## Four Seconds Left. In 1972 the fog came in on the last play. Delmar Fitch ran with the ball, and he's said ever since that he got there.
## Nobody saw it. Three people heard something, each from their own place on the field, and what they heard says which goalpost he left his
## spoon by. Then there's one kick to come. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_four"): heard {who: 1}, dug {n: 1}, tries (since he was last told something), spoon (he's got it), k (talks since).

const SIDE := {"id": "sd_four", "n": 3.9, "title": "Four Seconds Left", "sticker": "idea",
	"lead": "It says THEM 61, spoons 0. It's said that since 1972. And there's a man on the bench who says it's wrong. By six.",
	"truth": "They haven't lost. There's still one second left."}
const DELMAR := "Delmar Fitch"
const NAMES := {DELMAR: "e8b070"}
const LOOKS := {DELMAR: {"skin": "b07850", "hair": "d8d8d4", "hair_style": "short", "top": "8a3a34", "coat": "8a3a34", "legs": "4a5468", "tall": 1.06, "belly": 0.35}}
const FACTS := ["Fog's only a cloud that came down to look at something.", "If nobody sees a thing happen, it still happened. That's my whole forum.", "A football's the only ball that's got corners. You can't predict it. That's why they USE it."]

## Who else was there, what they heard, and what he puts on the page. Between them there's only one post it can be.
const HEARD := {
	"Morty": {"where": "Golden Hours", "says": "Morty, the referee: he had his back to the school. Somebody ran past in front of him, going to his right.",
		"talk": [["Norb", "1972. The Spoons game. You were the referee."], ["Morty", "Never saw a thing. That wasn't only the fog. That was my whole style."], ["Norb", "Did you hear anything?"], ["Morty", "Sure. I'm on the fifty. I've got my back to the school, so nobody can throw anything at me. And feet go by, right in front of me."], ["Norb", "Which way?"], ["Morty", "To my right. Going like the devil. I blew the whistle. Then I found out it was a mint."]]},
	"Roberta": {"where": "City Hall", "says": "Roberta, on the scoreboard: the ladder shook. Somebody was at HER end.",
		"talk": [["Norb", "Who did the scoreboard, in 1972?"], ["Roberta", "I did. I was seventeen. I liked to be up where the numbers were."], ["Norb", "Did anything happen up there? At the end?"], ["Roberta", "Something ran right by the ladder. The whole board shook. I dropped the seven."], ["Norb", "You had a seven?"], ["Roberta", "I'd brought one. Just to be hopeful."]]},
	"Darlene": {"where": "Shady Acres, the trailer park", "says": "Darlene, on the pom-poms: she was by the post on the bleachers side. It was the OTHER one that rang.",
		"talk": [["Norb", "Were you at the Spoons game? The one with the fog?"], ["Darlene", "Hon, I was the cheerleader."], ["Norb", "Which one?"], ["Darlene", "THE cheerleader. There was a flu."], ["Norb", "Did you hear anything?"], ["Darlene", "I'm holding on to the goalpost, so I don't get lost. I've got the one on the bleachers side. And the other one goes bong."], ["Norb", "Like somebody hit it?"], ["Darlene", "Like somebody hit it and said \"excuse me\"."]]},
}
## Four posts: [across and down the field, what's there]. The last one's his.
const POSTS := [
	[1.9, 9.2, "It's a tin. \"TIME CAPSULE. OPEN IN 1990.\" There's a note in it. \"SORRY WE'RE LATE.\" So somebody already did."],
	[1.9, 14.8, "It's a mint. It's in the shape of a whistle. I'm not going to tell anybody about this."],
	[54.2, 9.2, "It's a pom-pom. It's gone green. It used to be white. It's become PART of things."],
	[54.2, 14.8, ""],
]
const RIGHT := 3
const AFTER := [
	[[DELMAR, "Still one second."], ["Norb", "It hasn't moved?"], [DELMAR, "Roberta comes by at lunch and checks."]],
	[[DELMAR, "Fella stopped his car today. Rolled the window down. \"Is that right?\" he says. \"Seven?\""], ["Norb", "What did you say?"], [DELMAR, "I said, \"I was there.\""]],
	[["Norb", "Do you want to finish it?"], [DELMAR, "You ever have a really good sandwich, and you don't eat the last bite?"], ["Norb", "No."], [DELMAR, "...No. Me neither. But I know a man who did."]],
	[[DELMAR, "I told my grandson. He looked it up. He says there's nothing on the computer about it."], ["Norb", "There is now."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func heard(who: String) -> bool: return sub().get("heard", {}).has(who)
static func count() -> int: return sub().get("heard", {}).size()
static func field(p: Place) -> Vector2i: return p.get_meta("civic").field
static func at(p: Place, x: float, z: float) -> Vector3: return Vector3(field(p).x + x, 0, field(p).y + z)


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.has_meta("civic") and ["field", "hall", "old"].all(func(k: String) -> bool: return p.get_meta("civic").has(k)) and p.has_meta("ld_park")


static func note() -> Dictionary:
	if has("spoon"): return {"hint": "I've got the spoon. He's on the bench, at the football field. He's been on it for a while.", "at": "@" + DELMAR}
	var l := HEARD.keys().filter(func(w: String) -> bool: return not heard(w))
	if not l.is_empty():
		var hint := "Nobody SAW it. So who heard it? " + " ".join(l.map(func(w: String) -> String: return {"Morty": "The referee plays cards at Golden Hours.", "Roberta": "Whoever did the scoreboard works at City Hall.", "Darlene": "The cheerleader's at the trailer park."}[w]))
		return {"hint": hint + (" Or I can dig by a goalpost, and be wrong." if count() > 0 else "")}
	return {"hint": "Three people heard him go by. Work out where they were standing. There's only one goalpost it can be. Dig by THAT one." + (" The scoreboard's at the EAST end, and the bleachers are on the north side." if Settings.level == 0 or int(sub().get("tries", 0)) > 0 else "")}


static func got() -> Array:
	var l: Array = ["Delmar Fitch: he ran it in. He doesn't know which end. He left his spoon in the ground, two steps past a goalpost."]
	for w: String in HEARD: if heard(w): l.append(HEARD[w].says)
	if has("spoon"): l.append("A spoon. \"D. FITCH, 1972.\" Right where they said.")
	return l


# ================================================================ the field

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.has_meta("civic") or not p.get_meta("civic").has("field"): return
	if not p.folk.has(DELMAR):
		var b := at(p, 24.0, 20.55)
		p.person(DELMAR, b.x, b.z, 180, "sit")
		p.things["@" + DELMAR].reach = 1.8
	_board(p)
	for i in POSTS.size():
		if Sides.on(SIDE.id) and not p.things.has("sd_post%d" % i) and not sub().get("dug", {}).has(str(i)) and not has("spoon"):
			var a := at(p, POSTS[i][0], POSTS[i][1])
			p.put("sd_turf", a.x, a.z, i * 50, {}, {"id": "sd_post%d" % i, "name": "By the goalpost", "reach": 1.3, "free": true})


## What the scoreboard says, over what it's always said.
static func _board(p: Place) -> void:
	if p.has_meta("sd_board"):
		p.get_meta("sd_board").queue_free()
		p.remove_meta("sd_board")
	if not p.things.has("cv_field_score"): return
	var n := Kit.prop("sd_score", {"pts": "7" if Sides.at(SIDE.id) == Sides.DONE else "0", "t": "0:01" if Sides.at(SIDE.id) == Sides.DONE else "0:04"})
	p.things.cv_field_score.node.add_child(n)
	p.set_meta("sd_board", n)


static func verb(id: String) -> String: return "Dig" if id.begins_with("sd_post") else ""
static func wants(id: String) -> bool: return id == "@" + DELMAR and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + DELMAR: await _delmar(s)
	elif id.begins_with("sd_post"): await _dig(s, int(id.trim_prefix("sd_post")))
	else: return false
	return true


static func first(s: Story, id: String) -> bool:
	if id == "cv_field_score" and Sides.at(SIDE.id) == Sides.DONE:
		s.g.bark(Fresh.of(["\"SPOONS 7, THEM 61.\" One second to go. They're only fifty four behind.", "It's 0:01. I looked at it for a minute. It's still 0:01."]))
		return true
	var who := id.trim_prefix("@")
	if not id.begins_with("@") or not Sides.on(SIDE.id) or not HEARD.has(who) or heard(who): return false
	if not sub().has("heard"): sub()["heard"] = {}
	sub().heard[who] = 1
	sub()["tries"] = 0
	await s.g.talk(HEARD[who].talk)
	Sides.found(s.g, SIDE.id, HEARD[who].says)
	if count() == HEARD.size(): await s.g.talk([["Norb", "That's all three. So the feet went one way, and the bong came from one side."], ["Norb", "I don't need to have SEEN it. I just need to know where everybody was standing."]])
	return true


static func _dig(s: Story, i: int) -> void:
	var g := s.g
	if int(sub().get("tries", 0)) > 0 and count() < HEARD.size() and i != RIGHT or int(sub().get("tries", 0)) > 0 and count() == 0:
		g.bark("I can't dig up the whole field. Somebody must have heard which post it was.")
		return
	if not sub().has("dug"): sub()["dug"] = {}
	sub().dug[str(i)] = 1
	Sound.play("rustle")
	g.norb.pose = "crouch"
	await g.wait(0.7)
	g.norb.pose = "stand"
	g.place.remove("sd_post%d" % i)
	if i != RIGHT:
		sub()["tries"] = int(sub().get("tries", 0)) + 1
		await g.talk([["Norb", POSTS[i][2]], ["Norb", "It isn't a spoon."]])
		G.save()
		return
	await g.talk([["Norb", "There's something. It's about a foot down. It's..."], ["Norb", "It's a spoon."], ["Norb", "\"D. FITCH, 1972.\""], ["Norb", "He was telling the truth. The whole time. And everybody told him it was the weather."]])
	sub()["spoon"] = true
	for k in POSTS.size(): g.place.remove("sd_post%d" % k)
	Sides.found(g, SIDE.id, "His spoon. Two steps past the goalpost, right where %s." % ("they said" if count() == HEARD.size() else "he fell"))


# ================================================================ Delmar

static func _delmar(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
	elif Sides.at(SIDE.id) != Sides.ON:
		await g.talk([[DELMAR, "You're sitting out the last four seconds too, huh?"], ["Norb", "Of what?"], [DELMAR, "This. It's still going. 1972. We're down sixty-one to nothing, and the fog comes in. You couldn't see your own shoes. And everybody just went home."], [DELMAR, "Nobody ever called it."],
			["Norb", "So who's got the ball?"], [DELMAR, "I do."], ["Norb", "..."], [DELMAR, "I had it when the fog came. So I ran. I ran till I hit a goalpost. Two more steps, and I fell over. I'd scored. The only one we'd have had all year."], [DELMAR, "I stood up, and I yelled. And there was nobody there."],
			["Norb", "Did anybody believe you?"], [DELMAR, "My mother said it was very nice. They told me I'd got turned around in the weather."], ["Norb", "...So you saw something. And nobody else saw it. And they said it was weather."], [DELMAR, "That's about it."],
			["Norb", "I believe you."], [DELMAR, "...You do?"], ["Norb", "Sir, I'm the one who ANSWERS those letters."], ["Norb", "But I'm going to need evidence. For them."],
			[DELMAR, "We all carried a spoon, for luck. I stuck mine in the ground, right where I fell, so I could show people. By Monday they'd put new grass down. The whole field."], ["Norb", "And you never dug?"], [DELMAR, "There's four posts, and I don't know which END it was. And I've got knees for about one hole."]])
		Sides.begin(g, SIDE.id)
		people(g.place)
	elif not has("spoon"): await g.talk([[[DELMAR, "Any luck?"], ["Norb", "I'm interviewing witnesses."], [DELMAR, "There weren't any."], ["Norb", "There weren't any who SAW it."]], [[DELMAR, "It was about forty yards. Or it was four, a lot of times. It's hard to say, in fog."]]][int(G.seconds / 20.0) % 2])
	else: await _kick(s)


static func _kick(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	if not has("told"):
		await g.talk([["Norb", "Hold out your hand."], [DELMAR, "What's this?"], [DELMAR, "..."], [DELMAR, "That's my name."], ["Norb", "It was two steps past the post. Scoreboard end. You went the RIGHT WAY." + (" The referee heard you, and the scoreboard heard you, and the cheerleader heard you say \"excuse me\"." if count() == HEARD.size() else " I just knew. It's what I'd have done, in fog.")],
			[DELMAR, "..."], [DELMAR, "Give me a second. I've got one left."], ["Norb", "There's no wind. ...Yes. It's very windy."], [DELMAR, "Forty-six years. I'd started to think I made it up."],
			["Norb", "So that's six. You're down sixty-one to six."], [DELMAR, "Well. You get a kick, after."], ["Norb", "You get a what?"], [DELMAR, "After a touchdown. You get to kick it. It's one more point."], ["Norb", "...Have you still got the ball?"], [DELMAR, "What do you think I'm sitting on?"]])
		sub()["told"] = true
		G.save()
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	g.set_hour(clampf(g._light_to, 9.0, 17.5), true)
	var them := {"Morty": [44.4, 16.6, 60], "Roberta": [46.4, 17.4, 40], "Darlene": [42.6, 15.4, 80]}
	for w: String in them:
		var a := p.nearest_free(at(p, them[w][0], them[w][1]))
		p.person(w, a.x, a.z, them[w][2], "stand", w + ", at the field")
	var d := p.nearest_free(at(p, 41.6, 12.0))
	p.person(DELMAR, d.x, d.z, 90)
	g.norb.position = p.nearest_free(at(p, 43.2, 12.6))
	g.face(g.norb, p.folk[DELMAR])
	g.cam(at(p, 45.0, 13.0), 9.0)
	g.ui.fade(0.0, 0.6)
	await g.talk([["Darlene", "I've still got the pom-poms. The other one's around here someplace."], ["Morty", "I've got a real whistle this time. I've been practicing."], ["Roberta", "I brought the seven."], [DELMAR, "I can't see so far, these days. You line it up. I'll do the leg."]])
	var how := await g.play(Kick.new())
	if how > 0.0:
		Sound.play("cheer")
		await g.talk([["Darlene", "S! P! O! O! ...It's a LONG one!"], ["Morty", "It's good! It's GOOD! I saw that one!"], ["Roberta", "There. Seven."], ["Morty", "All right. Start the clock. Four seconds."]])
		for q: String in ["0:03", "0:02", "0:01"]:
			_tell(p, q)
			Sound.play("tick")
			await g.wait(0.8)
		await g.talk([[DELMAR, "Hold it."], [DELMAR, "Roberta. Leave it there."], ["Roberta", "There's a second left, Delmar."], [DELMAR, "I know."], ["Norb", "But then it's never over."], [DELMAR, "That's right."], [DELMAR, "So nobody's lost."], ["Norb", "I've been doing it all wrong."]])
	else: await g.talk([[DELMAR, "No hurry. We've got four seconds."]])
	g.ui.fade(1.0, 0.4)
	await g.wait(0.6)
	for w: String in them: p.drop(w + ", at the field")
	p.drop(DELMAR)
	g.cam_back()
	if how > 0.0:
		Sides.put(SIDE.id, Sides.DONE)
		people(p)
		Sides.put(SIDE.id, Sides.ON)
	else: people(p)
	g.norb.position = p.nearest_free(at(p, 25.4, 19.4))
	g.ui.fade(0.0, 0.6)
	g.loose()
	if how > 0.0:
		Purse.earn(g, 12, "Somebody bet Delmar, in 1972, that they'd never score. He's finally been able to collect.")
		Sides.finish(g, SIDE.id)


static func _tell(p: Place, t: String) -> void:
	if not p.has_meta("sd_board"): return
	p.get_meta("sd_board").queue_free()
	var n := Kit.prop("sd_score", {"pts": "7", "t": t})
	p.things.cv_field_score.node.add_child(n)
	p.set_meta("sd_board", n)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_turf":
		m.size = Vector3(0.6, 0.05, 0.6)
		m.swept(Vector3(0, 0.003, 0.06), 1.4, 1.2)
		for q: Array in [[0.0, 0.0, 0.3], [0.22, 0.12, 0.17], [-0.2, 0.16, 0.14]]: m.cyl(Vector3(q[0], 0.004, q[1]), q[2], q[2] * 0.8, 0.02, Color("7a6a44"), 6, 0.02, 9)
		return true
	if kind != "sd_score": return false
	m.size = Vector3.ZERO
	m.box(Vector3(-1.4, 3.42, 0.17), Vector3(1.6, 1.1, 0.03), Color("1e3a30"))
	m.say(Vector3(-1.4, 3.35, 0.2), Vector3.ZERO, o.get("pts", "0"), 1.0, Color("ff7a4a"), "pc")
	m.box(Vector3(0, 2.05, 0.02), Vector3(1.9, 0.72, 0.2), Color("1e3a30")).box(Vector3(0, 2.45, 0.02), Vector3(2.0, 0.08, 0.24), Color("d8b04a"))
	m.say(Vector3(0, 2.02, 0.14), Vector3.ZERO, o.get("t", "0:04"), 0.62, Color("ff7a4a"), "pc")
	return true


# ================================================================ one kick
class Kick extends Mini:
	## He lines it up, and Delmar kicks it. The wind takes it, always the same amount, so every miss says something about the next one.
	const WIDE := 0.17 # half as wide as the posts
	var aim := 0.0 # -1 to 1
	var hard := 0.5 # 0 to 1
	var wind := 0.0
	var fly := -1.0 # how far along it is
	var goes := 0
	var last := Vector2.INF # where it went
	var says := "Look at the flag. Then line me up."

	func rolls() -> Array: return ["up", "down", "left", "right"]
	func begin() -> void: wind = (0.28 + randf() * (0.12 if Settings.easy else 0.36)) * (-1.0 if randi() % 2 else 1.0)
	func helped() -> void: wind *= 0.5
	func ends() -> Vector2: return Vector2(aim + wind * (0.4 + hard * 0.6), hard)

	func kick() -> void:
		if fly >= 0.0: return
		fly = 0.0
		goes += 1
		says = ""
		Sound.play("boot")

	func step(dt: float) -> void:
		if ended: return
		if fly < 0.0:
			var by := Controls.stick()
			aim = clampf(aim + by.x * dt * 0.8, -1.0, 1.0)
			hard = clampf(hard - by.y * dt * 0.7, 0.0, 1.0)
			return
		fly += dt / 1.3
		if fly < 1.0: return
		fly = -1.0
		last = ends()
		if last.y < 0.42: says = "It's short. It was a lovely shape, though."
		elif last.y > 0.93: says = "That's gone over the bleachers. Somebody's getting that for breakfast."
		elif absf(last.x) <= WIDE:
			says = "..."
			end(clampf(1.05 - goes * 0.1, 0.55, 1.0), 0.9)
			return
		elif absf(absf(last.x) - WIDE) < 0.05: says = "BONG. Off the post! Well, it's a tradition."
		else: says = "It's off to the %s. The wind's got it. We've got all day." % ("left" if last.x < 0 else "right")
		Sound.play("bonk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or fly >= 0.0: return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e is InputEventMouseMotion:
			aim = clampf((mouse_at(e).x - area.get_center().x) / 330.0, -1.0, 1.0)
			hard = clampf((area.position.y + 400.0 - mouse_at(e).y) / 300.0, 0.0, 1.0)
		elif e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: kick()
		else: return
		get_viewport().set_input_as_handled()

	var field: Scenery
	var foot: Scenery

	func _field(z: Vector2) -> void:
		field = Scenery.new(self, z, 168, {"sky": Looker.sky(Color("8ab0c8")), "tilt": 28.0})
		field.ground(Looker.ground(Color("5f8440")), 6, 2.4)
		for i in 10: field.prop("tree" if i % 3 else "pine", 10 + i * 96, 138, {}, i * 40.0, 0.62)
		for i in 3: field.m.box(field.floor_at(130, 160) + Vector3(0, 0.2 + i * 0.26, -i * 0.36), Vector3(2.4, 0.08, 0.34), Color("b8bcc0"), 1).box(field.floor_at(730, 160) + Vector3(0, 0.2 + i * 0.26, -i * 0.36), Vector3(1.4, 0.08, 0.34), Color("b8bcc0"), 1)
		for i in 6: field.m.box(field.floor_at(z.x / 2.0, 176 + i * i * 7) + Vector3(0, 0.01, 0), Vector3(12.2, 0.02, 0.07 + i * 0.012), Color("9ab0c4") if Looker.white() else Color("dfe8d4"))
		var gold := Color("e8c84a")
		var p := func(x: float, y: float) -> Vector3: return field.over(z.x / 2.0 + x, y, 176)
		for x: float in [-1.0, 1.0]: field.m.bar(p.call(x * WIDE * 330, 20), p.call(x * WIDE * 330, 118), 0.045, gold, 0, 0.1)
		field.m.bar(p.call(-WIDE * 330, 118), p.call(WIDE * 330, 118), 0.045, gold, 0, 0.1).bar(p.call(0, 118), p.call(0, 176), 0.06, gold, 0, 0.1)
		field.m.bar(field.over(z.x - 90, 30, 176), field.over(z.x - 90, 176, 176), 0.03, Color("d8d8d0"))
		var b := Kit.Mesher.new().ball(Vector3(0, 0.32, 0), Vector3(0.2, 0.32, 0.2), Color("8a4a2a"), 15, 0, 12, 14)
		for y: float in [0.13, 0.49]: b.cyl(Vector3(0, y, 0), 0.165, 0.165, 0.03, Color("f4ead8"), 0, 0, 14)
		b.box(Vector3(0, 0.33, 0.19), Vector3(0.03, 0.2, 0.03), Color("f4ead8"))
		for i in 4: b.box(Vector3(0, 0.26 + i * 0.05, 0.2), Vector3(0.1, 0.015, 0.02), Color("f4ead8"))
		foot = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 80))

	func _draw() -> void:
		frame("ONE KICK", "%s: line it up, and how hard. %s: kick. %s: another time" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		var a := area.position + Vector2(24, 58)
		var w := area.size.x - 48.0
		var mid := Vector2(area.get_center().x, a.y)
		if field == null: _field(Vector2(w, 382))
		field.show(self, a)
		var pole := a + Vector2(w - 90, 34) # the flag says which way, and how much
		var l := absf(wind) * 130.0 * signf(wind)
		var wave := sin(t * 5.0) * 4.0
		draw_colored_polygon(PackedVector2Array([pole, pole + Vector2(l, 5 + wave), pole + Vector2(l, 33 + wave), pole + Vector2(0, 30)]), Color("c84a3a"))
		var from := Vector2(mid.x, a.y + 330)
		if last != Vector2.INF: # where the last one went
			var at := _to(last)
			for q: Vector2 in [Vector2(9, 9), Vector2(9, -9)]: draw_line(at - q, at + q, Color(0.05, 0.05, 0.06, 0.6), 7)
			draw_line(at - Vector2(7, 7), at + Vector2(7, 7), Color("ffffff", 0.7), 3)
			draw_line(at - Vector2(7, -7), at + Vector2(7, -7), Color("ffffff", 0.7), 3)
		if fly < 0.0:
			var to := _to(Vector2(aim, hard))
			for i in 9:
				draw_circle(from.lerp(to, i / 9.0), 4.5, Color(0.05, 0.05, 0.06, 0.6))
				draw_circle(from.lerp(to, i / 9.0), 3.0, Color(1, 1, 1, 0.9))
			ringed(to, 13, 0, TAU, 20, UI.GREEN, 3)
			_ball(from, 1.0)
		else:
			var e := ends()
			var straight := aim + (e.x - aim) * fly * fly
			var p := from.lerp(_to(Vector2(straight, e.y)), fly) - Vector2(0, sin(fly * PI) * 60.0)
			_ball(p, 1.0 - fly * 0.62)
		draw_rect(Rect2(a + Vector2(12, 200), Vector2(20, 160)), Color(0, 0, 0, 0.5))
		draw_rect(Rect2(a + Vector2(12, 360 - 160 * hard), Vector2(20, 160 * hard)), UI.AMBER)
		text(area.position + Vector2(30, 470), "Delmar", 20, Color("e8b070"), Kit.bold)
		text(area.position + Vector2(112, 470), says, fit(Kit.hand, says, 27, 730), UI.TEXT, Kit.hand)

	func _to(q: Vector2) -> Vector2: return Vector2(area.get_center().x + q.x * 330.0, area.position.y + 58 + 190 - q.y * 170.0)

	func _ball(p: Vector2, k: float) -> void:
		draw_set_transform(p, fly * 14.0 if fly >= 0.0 else 0.0, Vector2(k, k))
		foot.stand(self, Vector2(0, 24))
		draw_set_transform(Vector2.ZERO)



# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: four seconds, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	if not can(g.place):
		if Streets.STAGE >= 3: bad.call("there's no field, or nobody who was on it")
		print("ROBOT four seconds have to wait for the field")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	if g.place.path(g.norb.position, g.place.nearest_free(at(g.place, 25.4, 19.4))).is_empty(): bad.call("he can't walk to the field")
	await s.use("@" + DELMAR)
	await s.use("@" + DELMAR)
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	for i in POSTS.size(): if g.place.nearest_free(g.place.things["sd_post%d" % i].at).distance_to(g.place.things["sd_post%d" % i].at) > 1.0: bad.call("he can't dig by post %d" % i)
	await s.use("sd_post0")
	await s.use("sd_post1")
	if sub().dug.size() != 1: bad.call("he's digging up the whole field")
	var where := {"Morty": g.place.spots.cv_old_in, "Roberta": g.place.spots.cv_hall_in, "Darlene": Vector3(-46, 0, 230)}
	for w: String in where:
		Sides.nip(g, where[w])
		if not g.place.folk.has(w): return bad.call("%s isn't in at eleven" % w)
		await s.use("@" + w)
		await s.use("@" + w)
	if count() != 3 or note().hint == "": bad.call("three people, and he's heard %d" % count())
	await s.use("sd_post2")
	await s.use("sd_post3")
	if not has("spoon") or note().at != "@" + DELMAR: bad.call("there's no spoon")
	await s.use("@" + DELMAR)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for i in AFTER.size() + 1: await s.use("@" + DELMAR)
	await s.use("cv_field_score")
	var k := Kick.new() # it can be done, whatever the wind
	for i in 40:
		k.begin()
		k.hard = 0.7
		k.aim = -k.wind * 0.82
		if absf(k.ends().x) > Kick.WIDE or absf(k.aim) > 1.0: bad.call("nobody could kick that")
	k.free()
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT seven to sixty-one, and a second to go")
	G.extra.erase("sides")
