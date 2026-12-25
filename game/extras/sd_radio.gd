class_name SdRadio
extends RefCounted
## Copy That. Norb says that somebody ought to do something, and his coat pocket says "copy that". There's a whole organization, they all
## answer to One, and nobody's ever seen him. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_radio"): five, three, two (who he's reported to), out (they've all been called to the statue), box (it's to go back in the box), k (talks since).

const SIDE := {"id": "sd_radio", "n": 1.2, "title": "Copy That", "sticker": "broadcast",
	"lead": "My coat pocket said \"copy that\". There's a walkie talkie in there, and it isn't MINE. It's got a number on it. I'm EIGHT.",
	"truth": "I took orders all day from a man with very good judgment. He agreed with EVERYTHING I said."}
const POCKET := "My Pocket"
const FIVE := "Big Lorraine"
const THREE := "Birdwatcher"
const TWO := "One Peterson"
const SIX := "The Other Peterson"
const FOUR := "Officer Tweed"
const KID := "Some Kid"
const MOM := "Mom, by the statue"
const NAMES := {POCKET: "9ae0b0"}
const FACTS := ["\"Roger\" is just R. It stood for \"received\". There was never a ROGER. I looked.", "The first walkie talkies weighed as much as a big dog. So you'd walk, OR you'd talk.",
	"A person says about sixteen thousand words a day. Nobody's checked who's LISTENING."]
const GNOME := [21.0, 72.1]
const CONE := [45.4, 69.7]
const BIRD := [65.6, 101.0]
const WHERE := {FIVE: [47.0, 69.6, 340], THREE: [64.0, 99.6, 40], TWO: [-12.6, 97.5, 270], SIX: [-9.0, 97.5, 90]}
const KEYS := {FIVE: "five", THREE: "three", TWO: "two", SIX: "two"}
const BOX := [14.0, 98.7]
const AGAIN := {
	FIVE: [[FIVE, "Still nothing from One about my gears."], ["Norb", "Did you ASK him?"], [FIVE, "You don't ask One, hat. You wait till he's cross about it."]],
	THREE: [[THREE, "Page twelve. He's just said \"what are you WRITING\"."], ["Norb", "What are you WRITING?"], [THREE, "...That's the one."]],
	TWO: [[TWO, "Shh. Six is telling me about his hedge."]],
	SIX: [[SIX, "Two's gone quiet. I expect he's thinking. He's deep."]],
}
const WHO := ["He's been right behind me all DAY", "He's up HIGH, where he can see it all", "It's ME"]
const GUESS := [
	[["Norb", "He was at the gnome. He was at the cone. He was at the flamingo."], ["Norb", "So was I. So he's been right BEHIND me. All DAY. And I never heard a THING."]],
	[["Norb", "He saw the gnome, and the cone, and the flamingo. You'd need a TOWER."], ["Norb", "There isn't a tower. ...That's how GOOD he is."]],
	[["Norb", "It's ME."], ["Norb", "..."], ["Norb", "No. I'd have TOLD me."]],
]
const ORDERS := ["CHEER.", "Point at a PETERSON.", "Everybody turn AROUND.", "As you WERE."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func asked() -> int: return ["five", "three", "two"].filter(func(k: String) -> bool: return has(k)).size()
static func day() -> bool: return G.hour >= 8.0 and G.hour < 20.0


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.things.has("statue") and ([[GNOME[0], GNOME[1] + 0.8], BOX] + WHERE.values()).all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1])).distance_to(Vector3(q[0], 0, q[1])) < 1.2)


static func note() -> Dictionary:
	if asked() == 3: return {"hint": "I've met Two, Three, Five and Six, and none of them has ever SEEN One. I'll get him out in the open. By the statue.", "at": "statue"}
	var p: Place = Game.me.place
	var l := [FIVE, THREE, TWO].filter(func(k: String) -> bool: return not has(KEYS[k]))
	l.sort_custom(func(a: String, b: String) -> bool: return _far(WHERE[a]) < _far(WHERE[b]))
	var to: String = "@" + l[0]
	return {"hint": "Report to %s. (By day. %d of 3.)" % [{FIVE: "Five, by a cone on Gravy Boulevard", THREE: "Three, on the corner of Biscuit Street", TWO: "Two, at the west end of Biscuit Street"}[l[0]], asked()], "at": to if p.key != "pudding" or p.things.has(to) else ""}


static func _far(q: Array) -> float: return Game.me.norb.position.distance_to(Vector3(q[0], 0, q[1]))


static func got() -> Array:
	var l: Array = ["A walkie talkie, in MY pocket. It's got an 8 on it. It said \"copy that\". I hadn't asked it anything."]
	if has("five"): l.append("Five drives a truck. One told her to turn a gnome around. He sounds put out. She didn't hear why.")
	if has("three"): l.append("Three writes down everything One says. It's eleven pages. On Wednesday he said \"aha\" forty times.")
	if has("two"): l.append("Two and Six talk all day, and they've never met. One HUMS, when he thinks nobody's on.")
	if asked() > 1: l.append("He's always on when I'm there, and I never hear him. Every time I open my MOUTH, he's already said it.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	var on := Sides.on(SIDE.id)
	var done := Sides.at(SIDE.id) == Sides.DONE
	if not p.things.has("sd_ra_gnome"): _gnome(p, not (Sides.at(SIDE.id) == Sides.WAITING))
	if not p.things.has("sd_ra_cone") and on and not has("five"): p.put("sd_ra_cone", CONE[0], CONE[1], 0, {}, {"id": "sd_ra_cone", "name": "A cone", "reach": 1.2})
	if not p.things.has("sd_ra_bird"): _flock(p, 0 if not has("three") else 1 if done else 40)
	if on and has("five") and not p.things.has("sd_ra_top"): p.put("sd_ra_cone", p.things.statue.at.x, p.things.statue.at.z, 0, {"up": 1}, {"id": "sd_ra_top", "name": "A cone, on Ezekiel", "reach": 0.1, "free": true})
	elif done: p.remove("sd_ra_top")
	for k: String in WHERE:
		if on and day() and G.special == "":
			if not has("in_" + k) or not p.folk.has(k):
				var q := p.nearest_free(Vector3(WHERE[k][0], 0, WHERE[k][1]))
				p.person(k, q.x, q.z, WHERE[k][2])
				sub()["in_" + k] = 1
		elif has("in_" + k) and Game.me.busy == 0:
			p.drop(k)
			sub().erase("in_" + k)


static func _gnome(p: Place, turned: bool) -> void:
	p.remove("sd_ra_gnome")
	p.put("sd_ra_gnome", GNOME[0], GNOME[1], 0, {"n": int(turned)}, {"id": "sd_ra_gnome", "name": "A gnome", "reach": 1.4})


## One flamingo, and as many friends as he's got by now.
static func _flock(p: Place, n: int) -> void:
	p.remove("sd_ra_bird")
	p.put("sd_ra_bird", BIRD[0], BIRD[1], 0, {"n": n}, {"id": "sd_ra_bird", "name": ["A flamingo", "Two flamingos", "A lot of flamingos"][0 if n == 0 else 1 if n == 1 else 2], "reach": 1.6, "free": true})


static var _t := 0.0

## Whatever's been ordered gets done while he isn't looking.
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.0 or g.norb == null or g.place == null or g.place.key != "pudding" or not Sides.on(SIDE.id) or g.busy > 0: return
	_t = 0.0
	var p := g.place
	if not has("gnome") and _far(GNOME) > 13.0:
		sub()["gnome"] = 1
		_gnome(p, true)
	if has("three") and not has("flock") and _far(BIRD) > 20.0:
		sub()["flock"] = 1
		_flock(p, 40)
	people(p)


static func verb(id: String) -> String: return {"sd_ra_gnome": "Look at him", "sd_ra_cone": "Look at it", "sd_ra_bird": "Look at it"}.get(id, "")
static func wants(id: String) -> bool:
	if id == "sd_ra_gnome": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	if id == "statue": return asked() == 3
	return KEYS.has(id.trim_prefix("@")) and not has(KEYS[id.trim_prefix("@")])


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_ra_"): return false
	var g := s.g
	match id:
		"sd_ra_gnome":
			if Sides.at(SIDE.id) == Sides.WAITING: await _begin(s)
			elif Sides.on(SIDE.id) and not has("gnome"): g.bark("He's still facing the HEDGE. They said they'd COPIED that.")
			else: g.bark("He's facing the STREET now. He looks ten years younger.")
		"sd_ra_cone": g.bark("It's ONE cone. It's holding the whole street up by ITSELF.")
		"sd_ra_bird":
			if Sides.at(SIDE.id) == Sides.DONE: g.bark("They left him ONE friend. They don't talk. They don't HAVE to.")
			elif has("flock"): g.bark("It's a flock. It's got a FRONT and a BACK. I only said he looked lonely.")
			elif Sides.on(SIDE.id): g.bark("It's plastic. It's the calmest bird I've ever MET.")
			else: g.bark("A flamingo. In OHIO. He'll have his reasons.")
	return true


## People who are somebody's already, and the statue.
static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id): return false
	var who := id.trim_prefix("@")
	if id == "statue" and asked() == 3:
		await _statue(s)
		return true
	if not KEYS.has(who): return false
	if has(KEYS[who]): await s.g.talk(AGAIN[who])
	else: await _report(s, who)
	return true


# ================================================================ the scenes

static func _crackle() -> void: Sound.play("static", -14.0)


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "There's a gnome here, and he's facing the HEDGE."], ["Norb", "What did he DO? Somebody ought to turn that poor man AROUND."]])
	_crackle()
	await g.wait(0.5)
	await g.talk([[POCKET, "Copy that."], ["Norb", "..."], ["Norb", "My POCKET said something."]])
	Sound.play("rustle")
	await g.wait(0.5)
	await g.talk([["Norb", "It's a walkie talkie. It isn't MINE. There's a number on it. \"8.\""], [POCKET, "Eight? Come in, Eight. Are you in position?"], ["Norb", "...YES."], [POCKET, "Good. One's just given the word."], ["Norb", "Who's ONE?"], [POCKET, "Nobody knows. That's how good he is."],
		[POCKET, "Go and report to the others, Eight. Five's got a cone. Three's got a bird. Two's got a brother. Over."], ["Norb", "(It's a whole ORGANIZATION.)"], ["Norb", "(And they think I'm IN it.)"]])
	g.loose()
	Sides.begin(g, SIDE.id)
	people(g.place)


static func _report(s: Story, who: String) -> void:
	var g := s.g
	var k: String = KEYS[who]
	var again := has("five") or has("three")
	g.lock()
	match k:
		"five":
			await g.talk([["Norb", "(Act NATURAL.)"], ["Norb", "I'm Eight."], [FIVE, "Ten four, hat. I'm Five."], ["Norb", "Who do you WORK for?"], [FIVE, "Same as you. One. He came on a while back: \"Somebody ought to turn that poor man around.\" So I'm on my way to turn a man around." if not has("gnome") else "Same as you. One. He came on a while back: \"Somebody ought to turn that poor man around.\" So I went and turned him around."],
				["Norb", "What's he SOUND like?"], [FIVE, "Put out. Like a fella who ordered fries, and got a salad."], ["Norb", "I know the TYPE."], ["Norb", "What's the cone for?"], [FIVE, "Couldn't say. It was here."],
				["Norb", "ONE cone. That's not a road closing. It's a HAT. It ought to be up on somebody's HEAD."]])
			_crackle()
			await g.wait(0.4)
			await g.talk([[FIVE, "There he goes! You get that? He wants it up on somebody's HEAD."], ["Norb", "I didn't hear him say ANYTHING."], [FIVE, "Well, no. You were talking."]] + ([["Norb", "(He did it AGAIN. Every time I open my MOUTH.)"]] if again else []) + [[FIVE, "Biggest head in town's Ezekiel. I'll get my ladder. Over."]])
		"three":
			await g.talk([[THREE, "Shh."], ["Norb", "What is it?"], [THREE, "Nine days. It hasn't moved. It's the best I've ever SEEN."], ["Norb", "It's PLASTIC."], [THREE, "That's what it wants you to think."], ["Norb", "...(He's GOOD.)"], ["Norb", "I'm Eight."],
				[THREE, "Three. I log One. Every word. It's eleven pages. \"Who LEAVES a shoe?\" \"That cloud's been there since LUNCH.\" And on Wednesday he said \"aha\". Forty times."], ["Norb", "What's it MEAN?"], [THREE, "Nobody knows. It's beautiful."],
				["Norb", "And look at this poor bird. A flamingo's a FLOCK animal. Where are his FRIENDS?"]])
			_crackle()
			await g.wait(0.4)
			await g.talk([[THREE, "\"Where... are his... friends.\" Page twelve! Did you HEAR that? He's KIND, too."], ["Norb", "WHEN? When did he say that?"], [THREE, "Just now. You talked right over him."]] + ([["Norb", "(He did it AGAIN. Every time I open my MOUTH.)"]] if again else [["Norb", "(I've got to stop doing that.)"]]))
		"two":
			var a := who
			var b := SIX if who == TWO else TWO
			await g.talk([["Norb", "I'm Eight. I'm looking for Two."], [a, "I'm %s. Hold on, I'm on with %s. He's a wonderful man." % (["Two", "Six"] if a == TWO else ["Six", "Two"])], [b, "Is that somebody with you, %s? Over." % ("Two" if a == TWO else "Six")], [a, "Just a hat. You were saying. About the rake. Over."],
				[b, "My brother's had it since May. Over."], [a, "Some people. Mine's just the same. Over."], ["Norb", "..."], ["Norb", "Have you ever MET him?"], [a, "Oh, no. It'd spoil it."], ["Norb", "(He's twelve feet AWAY.)"],
				["Norb", "What about One? Have you met HIM?"], [a, "No one's met One. He hums, though. When he thinks nobody's on."], ["Norb", "Hums WHAT?"], [a, "The tender jingle. He does all the parts."], ["Norb", "...Well, it's a good JINGLE."],
				["Norb", "(Somebody ought to TELL these two.)"]])
			_crackle()
			await g.wait(0.4)
			await g.talk([[POCKET, "Copy that."], ["Norb", "I only THOUGHT it! I thought it QUIETLY!"]])
	sub()[k] = 1
	g.loose()
	Sides.found(g, SIDE.id, "Two, Three, Five and Six. And nobody's ever SEEN him. I've got to get One out in the open. By the statue." if asked() == 3 else
		{"five": "One wants a cone on somebody's HEAD. Nobody knows WHY.", "three": "Eleven pages of him. \"Aha.\" Forty TIMES.", "two": "He HUMS. When he thinks nobody's on."}[k])
	people(g.place)


## Where they stand when they've been sent for, and what they are.
const CROWD := {MOM: [93.4, 31.3], TWO: [94.8, 31.5], SIX: [96.0, 32.0], FIVE: [97.2, 32.5], THREE: [98.0, 33.5], FOUR: [98.5, 34.6]}
const HIM := [95.2, 33.3] # not on anybody's grass (the_line.gd)

static func _statue(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	if not has("out"):
		await g.talk([["Norb", "They got the cone UP there. He looks taller."], ["Norb", "One says a thing, and it HAPPENS. And nobody's ever seen him. So who IS he?"]])
		var i := await g.ask(WHO)
		g.hush()
		await g.talk(GUESS[i])
		await g.talk([["Norb", "But if he can hear ME, he can hear THIS."], ["Norb", "ONE! I want everybody who's in on this right HERE, by this statue, right NOW!"]])
		_crackle()
		await g.wait(0.4)
		await g.talk([[POCKET, "Copy that."]])
	await g.ui.fade(1.0, 0.4)
	_gather(g)
	g.ui.fade(0.0, 0.5)
	await g.wait(1.0)
	if not has("out"):
		await _orders(g)
		sub()["out"] = 1
	var n := await g.play(Quiet.new())
	if n <= 0.0:
		_scatter(p)
		g.cam_back()
		await g.talk([["Norb", "(Not yet. I've got something to SAY first.)"]])
		g.loose()
		return
	await _home(s, n)


static func _gather(g: Game) -> void:
	var p := g.place
	for k: String in WHERE: p.drop(k)
	Sides.aside(p, Vector3(96, 0, 32.5), 8.0, CROWD.keys())
	g.norb.position = p.nearest_free(Vector3(HIM[0], 0, HIM[1]))
	for k: String in CROWD:
		var q := p.nearest_free(Vector3(CROWD[k][0], 0, CROWD[k][1]))
		if k == MOM:
			p.person("Mom", q.x, q.z, 0, "stand", MOM)
			p.things["@" + MOM].name = "Mom"
		else: p.person(k, q.x, q.z, 0)
		g.face(p.folk[k], g.norb)
	g.norb.face_to(p.folk[SIX].position)
	g.cam(Vector3(95.8, 0.4, 33.2), 8.0)


static func _all(p: Place, pose: String) -> void:
	for k: String in CROWD: if p.folk.has(k): p.folk[k].pose = pose


static func _orders(g: Game) -> void:
	var p := g.place
	await g.talk([[FIVE, "Five. Reporting."], [THREE, "Three."], [FOUR, "Four, sir. I thought it was the Sheriff."], ["Mom", "Seven, hon."], ["Norb", "MOTHER?"], ["Mom", "It was in my apron. He's got such a nice voice. He reminds me of you."],
		[TWO, "Two."], [SIX, "Six."], [TWO, "...We've been told."], [SIX, "It was a good week."], [TWO, "It was. Over."],
		["Norb", "So where's ONE?"], [FOUR, "He said right now, sir."], ["Norb", "Then it's a TRAP. Nobody MOVE!"]])
	await g.wait(1.3)
	await g.talk([["Norb", "...Officer?"], [FOUR, "Can't, sir."], ["Norb", "Why NOT?"], [FOUR, "One said not to."], ["Norb", "WHEN?"], [FOUR, "Just now."], ["Norb", "..."], ["Norb", "Everybody point at something."]])
	_all(p, "point")
	Sound.play("whoosh", -10.0)
	await g.wait(1.1)
	await g.talk([["Norb", "..."], ["Norb", "Sit DOWN."]])
	_all(p, "sit")
	Sound.play("bonk", -10.0)
	await g.wait(1.1)
	await g.talk([["Norb", "...Get UP."]])
	_all(p, "stand")
	await g.wait(0.9)
	await g.talk([["Norb", "Oh, NO."]])
	await g.wait(0.6)
	await g.talk([["Norb", "It's ME. I'm ONE. I've been giving ORDERS. I've been giving them to MOTHER."], ["Mom", "I did wonder why One wanted tenders, hon."], ["Norb", "(They'll do ANYTHING I say.)"], ["Norb", "(I've got to be very, very RESPONSIBLE about this.)"]])
	var poked := false
	var spun := false
	for go in 6:
		var i := await g.ask(ORDERS)
		if g.robot: i = mini(go, 3)
		g.hush()
		if i == 3: break
		match i:
			0:
				_all(p, "cheer")
				Sound.play("good")
				await g.wait(1.4)
				await g.talk([["Norb", ["(That's the most anybody's ever...)", "(I should STOP. ...One more.)", "(It doesn't get old. I thought it would get OLD.)"][mini(go, 2)]]])
			1:
				for k: String in CROWD:
					g.face(p.folk[k], p.folk[SIX if k != SIX else TWO])
					p.folk[k].pose = "point"
				await g.wait(1.0)
				await g.talk([[SIX, "Which one?"], [TWO, "HIM."], [SIX, "I thought so."]] if not poked else [[TWO, "Still him."], [SIX, "It's been him for YEARS."]])
				poked = true
			2:
				for k: String in CROWD: p.folk[k].face_to(p.folk[k].position * 2.0 - g.norb.position)
				await g.wait(1.1)
				await g.talk([["Norb", "(I could just LEAVE.)"], ["Mom", "I can hear you thinking, hon."]] if not spun else [["Norb", "(I'm on TIPTOE.)"], [FIVE, "We know, hat."]])
				spun = true
		_all(p, "stand")
		for k: String in CROWD: g.face(p.folk[k], g.norb)
		await g.wait(0.5)
	await g.talk([["Norb", "As you WERE."], [FOUR, "As we were WHEN, sir?"], ["Norb", "...TUESDAY."], [FIVE, "You were singing, Tuesday."], ["Norb", "You HEARD that?"], ["Mom", "We all did, hon. I did the harmonies."]])
	var at := p.nearest_free(Vector3(92.0, 0, 33.0))
	p.person(KID, at.x, at.z, 0)
	g.face(p.folk[KID], g.norb)
	g.norb.face_to(at)
	await g.wait(0.4)
	await g.talk([[KID, "Are you guys done with my walkie talkies?"], ["Norb", "YOURS?"], [KID, "It's a set. Nobody'd play. So I put them in everybody's pockets."], ["Norb", "Then who's ONE?"], [KID, "There's no One. One's in the pond."],
		[KID, "The button's stuck on yours. It's always on."], ["Norb", "ALWAYS?"], [FIVE, "Always, hat."], ["Norb", "...What did I say on WEDNESDAY?"], [THREE, "Page four. \"Dear diary.\""], ["Norb", "DON'T."],
		[KID, "It's got to go back in its box. It's outside my house. Just don't say anything on the way, okay?"], ["Norb", "Why NOT?"], [FOUR, "Because we'll do it, sir."]])


static func _home(s: Story, n: float) -> void:
	var g := s.g
	var p := g.place
	await g.ui.fade(1.0, 0.4)
	p.drop(KID)
	var at := Vector3(BOX[0], 0, BOX[1])
	p.put("sd_ra_box", at.x - 0.95, at.z, 0, {}, {"id": "sd_ra_box", "name": "A box", "reach": 0.4, "free": true})
	g.norb.position = p.nearest_free(at)
	g.norb.turn(-PI / 2, true)
	for k: String in CROWD: if p.folk.has(k): p.folk[k].visible = false
	g.cam(at + Vector3(-1.2, 0.0, 1.1), 5.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.6)
	await g.talk([["Norb", "\"SPY TALK. SET OF EIGHT. AGES SIX AND UP.\""], ["Norb", "I'm thirty FOUR. That's still UP." if n > 0.6 else "And I only said a FEW things. They'll have forgotten about the siren."]])
	Sound.play("rustle")
	await g.wait(0.5)
	Sound.play("bonk", -8.0)
	await g.talk([["Norb", "In the box. Lid ON. ...And THAT'S the end of that."]])
	await g.wait(0.9)
	var i := 0
	for k: String in CROWD: # they've all come along behind him
		var q := p.nearest_free(at + Vector3(2.4 + i * 1.25, 0, 0.1 * (i % 2)))
		if p.folk.has(k):
			p.folk[k].position = q
			p.folk[k].visible = true
			p.folk[k].pose = "stand"
			p.folk[k].turn(-PI / 2, true)
		i += 1
	g.cam(at + Vector3(4.2, 0.3, 1.0), 9.0)
	await g.wait(1.0)
	await g.talk([["Everybody", "COPY THAT."]])
	await g.wait(1.0)
	await g.ui.fade(1.0, 0.4)
	Sides.finish(g, SIDE.id)
	_scatter(p)
	p.remove("sd_ra_box")
	_flock(p, 1)
	people(p)
	g.cam_back()
	g.ui.fade(0.0, 0.5)
	g.loose()
	Purse.earn(g, 15, "From the Petersons, both of them. \"For the singing.\"")


static func _scatter(p: Place) -> void:
	for k: String in CROWD: p.drop(k)
	p.drop(KID)
	Sides.back()
	for k: String in WHERE: sub().erase("in_" + k)
	SdTicket.people(p) # he may have been at his meter
	if Sides.on(SIDE.id): people(p)


# ================================================================ not saying anything

class Quiet extends Mini:
	## The walk home. Things he'd like to say come up from the left, and he's got one hand to put over his mouth. Whatever gets out, they do.
	const LANES := [84.0, 174.0, 264.0]
	const HAND := 636.0
	const THOUGHTS := [
		["That pigeon's STARING at me.", "Six people are staring at a pigeon."],
		["Somebody ought to paint that fence.", "Officer Tweed's gone to get a brush."],
		["I could go for some TENDERS.", "Mom's on it. Over."],
		["Who left THAT there?", "They've all owned up to it."],
		["This street's too QUIET.", "It isn't any more."],
		["Is that a SIREN?", "Officer Tweed's doing one. With his mouth."],
		["I should've worn a BIGGER hat.", "They're all sharing one. It's a tablecloth."],
		["DUCK!", "Five people duck. One's gone to GET one."],
		["What's that SMELL?", "They're sniffing. In order of size."],
		["Is it HOT, or is it me?", "\"It's you,\" says everybody."],
		["Is anybody LISTENING?", "\"Yes.\" \"Yes.\" \"Ten four.\" \"Yes, hon.\""],
		["That cloud's in the WRONG place.", "They're blowing on it."],
		["I'd like to see somebody TRY.", "The Petersons are trying. We don't know what."],
		["Let's call it a DAY.", "\"A day,\" says everybody."],
	]
	var hand := 1
	var y := 174.0
	var up: Array = [] # [which thought, lane, x, one of a pair]
	var next := 0.8
	var given := 0
	var missed := 0
	var held := 0
	var said := ""
	var so := 0.0
	var pop := 0.0
	var kind := 1.0
	var last := 1
	var tilt := false

	func helped() -> void: kind = 0.7
	func begin() -> void:
		if Settings.easy: kind = 0.75
		y = LANES[hand]

	func step(dt: float) -> void:
		if ended: return
		so = maxf(0.0, so - dt)
		pop = maxf(0.0, pop - dt)
		y = lerpf(y, LANES[hand], minf(1.0, dt * 16.0))
		next -= dt
		if next <= 0.0 and given < THOUGHTS.size():
			var l: int = (last + [1, 2, 1, 1, 2][given % 5]) % 3
			last = l
			var two := given in [3, 9] # he's only got the one hand, so one of these is getting out, and it isn't his fault
			up.append([given, l, -40.0, two])
			given += 1
			if two:
				up.append([given, (l + 1) % 3, -40.0, two])
				given += 1
			next = lerpf(1.7, 0.8, given / float(THOUGHTS.size())) / kind
		for q: Array in up: q[2] += dt * lerpf(230.0, 390.0, float(q[0]) / THOUGHTS.size()) * kind
		for q: Array in up.duplicate():
			if q[2] < HAND - 24.0: continue
			if hand == q[1] and q[2] < HAND + 40.0:
				up.erase(q)
				held += 1
				pop = 0.25
				Sound.play("tick", -8.0)
			elif q[2] > HAND + 70.0:
				up.erase(q)
				if not q[3]: missed += 1
				said = THOUGHTS[q[0]][1]
				so = 2.6
				Sound.play("bonk", -8.0)
		if given == THOUGHTS.size() and up.is_empty() and so <= 0.6 and is_inside_tree(): end(clampf(1.0 - missed / 10.0, 0.2, 1.0), 0.3)

	func auto() -> void:
		var l := up.filter(func(q: Array) -> bool: return q[2] < HAND + 40.0)
		if not l.is_empty(): hand = l[0][1]

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action_pressed("g_up"): hand = maxi(0, hand - 1)
		elif e.is_action_pressed("g_down"): hand = mini(2, hand + 1)
		elif e is InputEventMouseMotion:
			var at := mouse_at(e).y - area.position.y - 62.0
			hand = 0 if at < 129.0 else 1 if at < 219.0 else 2
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("DON'T SAY ANYTHING", "Get a hand in the way. (Up and down)")
		var a := area.position + Vector2(24, 62)
		draw_rect(Rect2(a, Vector2(832, 346)), Color("22303a"))
		for i in 3: draw_rect(Rect2(a + Vector2(0, LANES[i] - 36), Vector2(HAND + 40, 72)), Color(1, 1, 1, 0.045))
		_norb(a + Vector2(752, 190))
		for q: Array in up:
			var words: String = THOUGHTS[q[0]][0]
			var w := Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 34.0
			var at := a + Vector2(q[2], LANES[q[1]]) # its front end
			var left := maxf(at.x - w, a.x)
			if at.x <= a.x + 4.0: continue
			var c := Color("f4ecd8") if q[2] < HAND + 40.0 else Color("ffb08a")
			draw_rect(Rect2(left, at.y - 24, at.x - left, 48), c)
			draw_colored_polygon(PackedVector2Array([at + Vector2(-1, -13), at + Vector2(16, 0), at + Vector2(-1, 13)]), c)
			while words != "" and Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x > at.x - a.x - 24.0: words = words.substr(1) # the rest of it isn't here yet
			text(Vector2(at.x - 18.0 - Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x, at.y + 8), words, 24, Color("22201c"), Kit.hand)
		var h := a + Vector2(HAND + 4, y)
		var skin := Color("e8bc9c").lightened(pop)
		draw_line(h + Vector2(14, 10), a + Vector2(730, 330), Color("2a2a2e"), 26) # the sleeve it's on the end of
		draw_circle(h, 27, skin)
		for i in 4: draw_line(h + Vector2(-16 + i * 11, -14), h + Vector2(-20 + i * 13, -44 - (6 if i in [1, 2] else 0)), skin, 10)
		draw_line(h + Vector2(16, 4), h + Vector2(34, -14), skin, 10)
		draw_rect(Rect2(a + Vector2(0, 356), Vector2(832, 60)), Color("1c1f20"))
		if so > 0.0: text(a + Vector2(20, 394), "\"Copy that.\" " + said, 24, Color("ffb08a"), Kit.hand)
		else: text(a + Vector2(20, 394), "Kept in: %d.  Got out: %d." % [held, missed], 20, UI.TEXT, Kit.bold)

	## From the side, and holding his breath.
	func _norb(c: Vector2) -> void:
		draw_circle(c, 74, Color("e8bc9c"))
		draw_rect(Rect2(c + Vector2(-50, 74), Vector2(130, 82)), Color("2a2a2e"))
		draw_circle(c + Vector2(-74, 6), 13, Color("dca888"))
		draw_circle(c + Vector2(-34, 34), 17 + (4 if so > 0.0 else 0), Color("e09a86")) # a cheek
		draw_rect(Rect2(c + Vector2(-96, -58), Vector2(178, 12)), Color("1c1c20"))
		draw_rect(Rect2(c + Vector2(-56, -112), Vector2(122, 58)), Color("1c1c20"))
		draw_rect(Rect2(c + Vector2(-56, -70), Vector2(122, 12)), Color("8a2f38"))
		draw_circle(c + Vector2(-40, -14), 21, Color("f4f0e4"))
		draw_circle(c + Vector2(-40, -14), 21, Color("22201c"), false, 5)
		draw_circle(c + Vector2(-46, -14 + (y - 174.0) * 0.06), 6, Color("22201c"))
		draw_line(c + Vector2(-19, -16), c + Vector2(48, -20), Color("22201c"), 5)
		if so > 0.0: draw_circle(c + Vector2(-58, 44), 12, Color("5a2420"))
		else: draw_line(c + Vector2(-66, 46), c + Vector2(-44, 44), Color("5a2420"), 5)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ra_"): return false
	m.size = Vector3.ZERO
	var n := int(o.get("n", 0))
	match kind:
		"sd_ra_gnome":
			m.size = Vector3(0.5, 0.8, 0.5)
			m.soft(Vector3(0, 0.45, -0.72), Vector3(1.9, 0.9, 0.5), 0.16, Color("4a7a3e"))
			for i in 14: m.ball(Vector3(-0.85 + i * 0.13, 0.3 + (i * 5 % 7) * 0.09, -0.5), Vector3(0.09, 0.08, 0.05), Color("5a8c4a") if i % 2 == 0 else Color("3e6a34"))
			m.at(Vector3.ZERO, Vector3(0, 25 if n == 1 else 180, 0))
			m.cyl(Vector3.ZERO, 0.19, 0.14, 0.34, Color("4a6a94")).ball(Vector3(0, 0.41, 0.01), Vector3(0.135, 0.125, 0.125), Color("e0ae90"))
			m.cyl(Vector3(0, 0.17, 0.1), 0.025, 0.125, 0.21, Color("f4f0e6"), 0, 0, 7).cyl(Vector3(0, 0.47, -0.01), 0.15, 0.0, 0.4, Color("c23a32"), 0, 0, 9).ball(Vector3(0, 0.415, 0.145), Vector3(0.036, 0.036, 0.036), Color("d88a78"))
			for x: float in [-0.055, 0.055]: m.ball(Vector3(x, 0.45, 0.115), Vector3(0.016, 0.02, 0.012), Color("1a1a1a"))
			m.at()
		"sd_ra_cone":
			var y := 3.02 if o.has("up") else 0.0
			m.box(Vector3(0, y + 0.025, 0), Vector3(0.46, 0.05, 0.46), Color("e0662a")).cyl(Vector3(0, y + 0.05, 0), 0.17, 0.035, 0.62, Color("f07a30"), 0, 0, 12)
			m.cyl(Vector3(0, y + 0.27, 0), 0.128, 0.096, 0.14, Color("f6f2e8"), 0, 0, 12)
		"sd_ra_bird":
			var r := RandomNumberGenerator.new()
			r.seed = 8
			for i in n + 1:
				var at := Vector3.ZERO if i == 0 else Vector3(0.75, 0, 0.25) if n == 1 else Vector3((i % 8 - 3.0) * 0.82 + r.randf_range(-0.2, 0.2), 0, (i / 8 - 1.0) * 0.8 + r.randf_range(-0.2, 0.2))
				_bird(m, at, r.randf_range(-35, 35) if i > 0 else 20.0, r.randf_range(0.85, 1.1) if i > 0 else 1.0)
		"sd_ra_box":
			m.box(Vector3(0, 0.17, 0), Vector3(0.7, 0.34, 0.46), Color("d8b83a")).box(Vector3(0, 0.355, 0), Vector3(0.74, 0.05, 0.5), Color("c23a32"))
			m.say(Vector3(0, 0.17, 0.235), Vector3.ZERO, "SPY TALK", 0.13, Color("22201c"))
		_: return false
	return true


static func _bird(m: Kit.Mesher, at: Vector3, turn: float, k: float) -> void:
	var pink := Color("f07a9a")
	m.at(at, Vector3(0, turn, 0))
	for x: float in [-0.04, 0.05]: m.bar(Vector3(x, 0, 0) * k, Vector3(x, 0.46, 0) * k, 0.014, Color("4a4a4c"))
	m.ball(Vector3(0, 0.56, 0) * k, Vector3(0.13, 0.14, 0.23) * k, pink).bar(Vector3(0, 0.6, 0.18) * k, Vector3(0, 0.88, 0.27) * k, 0.036, pink).bar(Vector3(0, 0.88, 0.27) * k, Vector3(0, 0.84, 0.38) * k, 0.036, pink)
	m.bar(Vector3(0, 0.84, 0.38) * k, Vector3(0, 0.78, 0.44) * k, 0.026, Color("22201c")).at()


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the radio, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("somebody's got nowhere to stand")
		print("ROBOT nobody to report to")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for q: Array in [[GNOME[0], GNOME[1] + 0.8], BOX] + WHERE.values():
		if p.path(g.norb.position, p.nearest_free(Vector3(q[0], 0, q[1]))).is_empty(): bad.call("he can't get to %s" % [q])
	await s.use("sd_ra_gnome")
	if not Sides.on(SIDE.id): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	g.norb.position = p.nearest_free(Vector3(45, 0, 68))
	tick(g, 2.0)
	if not has("gnome"): bad.call("nobody turned him around")
	for k: String in [FIVE, THREE, SIX, TWO]:
		if not p.folk.has(k): return bad.call(k + " isn't there")
		note()
		g.norb.position = p.nearest_free(p.folk[k].position + Vector3(0.8, 0, 0.9))
		await s.use("@" + k)
		await s.use("@" + k)
	tick(g, 2.0)
	if not has("flock") or not p.things.has("sd_ra_top"): bad.call("an order wasn't carried out")
	if asked() != 3 or note().at != "statue": return bad.call("he hasn't reported to everybody")
	g.norb.position = p.nearest_free(p.things.statue.at + Vector3(0, 0, 1.6))
	TheLine.put_out(p) # five people in line, right where everybody's going to stand
	Sides.aside(p, Vector3(96, 0, 32.5), 8.0, [])
	if p.things["@Otis, in line"].reach > 0.0 or not p.folk["Otis, in line"].has_meta("aside"): bad.call("Otis is in the way")
	Sides.back()
	await s.use("statue")
	if p.things["@Otis, in line"].reach < 1.0 or p.folk["Otis, in line"].has_meta("aside"): bad.call("Otis hasn't come back")
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	for k: String in CROWD: if p.folk.has(k) and (k == MOM or p.folk[k].pose != "stand"): bad.call(k + " is still there")
	if p.things.has("sd_ra_top") or p.things.has("sd_ra_box"): bad.call("something's been left out")
	await s.use("sd_ra_gnome")
	await s.use("sd_ra_bird")
	if g.busy != 0: bad.call("he's stuck")
	for how in 3: # somebody a bit slow, somebody very slow, and somebody with his hands in his pockets
		var m := Quiet.new()
		m.robot = true
		m.begin()
		var late: Array = []
		while not m.ended and m.t < 90.0:
			var l: Array = m.up.filter(func(q: Array) -> bool: return q[2] < Quiet.HAND + 40.0)
			late.append(l[0][1] if not l.is_empty() else m.hand)
			var slow: int = [18, 45, 999999][how]
			if late.size() > slow: m.hand = late[-slow]
			m.t += 0.02
			if m.given == Quiet.THOUGHTS.size() and m.up.is_empty(): break
			m.step(0.02)
		if m.t >= 90.0: bad.call("he never gets there")
		if how == 0 and m.missed > 1: bad.call("somebody who's paying attention says %d things" % m.missed)
		if how == 2 and m.missed < 5: bad.call("he can keep quiet by doing nothing")
		print("ROBOT got out: ", m.missed)
		m.free()
	print("ROBOT copy that")
	G.extra.erase("sides")
