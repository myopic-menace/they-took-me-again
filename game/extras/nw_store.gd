class_name NwStore
extends NwShift
## SPOILERS. The night at Bodkin's, which shut in 1984. Five watch boxes to turn a key in, and six dummies that only move
## when he isn't looking. Mr. Fabrice never left. He's still doing the windows, every season, and they've been
## bricked up since the day it closed.

const WEAR := [["a BONNET", "I'm in the office. I'm wearing a bonnet. I don't own a bonnet."], ["a cummerbund", "I've got a cummerbund on. It fits. How do they know my size?"], ["somebody's tie", "They've done my tie. I wasn't wearing a tie."], ["a price tag", "There's a tag on me. I've been reduced."]]

var turned := 0
var got := {}
var dolls: Array = [] # {n, at, path, think}
var clear_for := 2.0
var hits := 0


static func stand(p: Place) -> void:
	for i in NwPlaces.DUMMIES.size():
		if p.things.has("nw_dum%d" % i): p.remove("nw_dum%d" % i)
		p.put("nw_dummy", NwPlaces.DUMMIES[i].x, NwPlaces.DUMMIES[i].z, i * 70.0, {"c": ["7a4a6a", "4a6a7a", "8a6a3a", "5a7a4a", "8a4a3a", "4a4a7a"][i], "hat": i % 4}, {"id": "nw_dum%d" % i, "name": "A dummy", "reach": 1.3, "free": true})


func began() -> void:
	stand(g.place)
	for i in NwPlaces.DUMMIES.size(): dolls.append({"n": g.place.things["nw_dum%d" % i].node, "i": i, "home": NwPlaces.DUMMIES[i], "path": PackedVector3Array(), "think": 0.0})
	await say([["Norb", "Five watch boxes. Turn the key in every one. It tells the office you're awake."], ["Norb", "There's no office. This IS the office. I'm telling myself."], ["Norb", "\"They're fine when you're looking.\" That's just a thing people say. That's just Gary."], [null, "creak"], ["Norb", "...Who moved that one?"]] if not again else [["Norb", "Evening, everybody. I'm going to turn around now. BEHAVE."]])
	_sign()


func _sign() -> void:
	g.ui.banner("WATCH BOXES: %d of 5" % turned if turned < 5 else "There's a light on, in WINDOWS", UI.AMBER)


## Is he looking at it?
func watched(n: Node3D) -> bool:
	var to := n.position - g.norb.position
	to.y = 0.0
	if to.length() > 11.0: return false
	return g.norb.facing().angle_to(to) < 1.05 and g.place.clear(g.norb.position, n.position)


func every(dt: float) -> void:
	if turned >= 5: return
	clear_for -= dt
	if clear_for > 0.0 or fast: return
	for q: Dictionary in dolls:
		if q.i > turned + 1 and twist != "sale": continue # they wake up one at a time
		var n: Node3D = q.n
		if not is_instance_valid(n) or watched(n):
			q.path = PackedVector3Array()
			q.think = 0.35
			continue
		var gone := n.position.distance_to(g.norb.position)
		if gone > by(13.0, 19.0): continue
		if gone < 0.75:
			_got(q)
			return
		q.think -= dt
		if q.think <= 0.0:
			q.think = 0.8
			q.path = g.place.path(g.place.nearest_free(n.position), g.norb.position)
			if randf() < 0.3: Sound.play("creak", -14.0 - gone)
		if q.path.is_empty(): continue
		var d: Vector3 = q.path[0] - n.position
		d.y = 0.0
		if d.length() < 0.15: q.path.remove_at(0)
		else:
			n.position += d.limit_length(by(1.1, 1.7) * dt)
			n.rotation.y = atan2(g.norb.position.x - n.position.x, g.norb.position.z - n.position.z)
			g.place.things["nw_dum%d" % q.i].at = n.position


func _got(q: Dictionary) -> void:
	var w: Array = WEAR[hits % WEAR.size()]
	hits += 1
	g.lock()
	Sound.play("scream", -8.0)
	Sound.play("rustle")
	g.stage.shake = 0.15
	await g.ui.fade(1.0, 0.12)
	await g.wait(0.6)
	for d: Dictionary in dolls:
		d.n.position = d.home
		d.path = PackedVector3Array()
		g.place.things["nw_dum%d" % d.i].at = d.home
	g.norb.position = g.place.nearest_free(g.place.spots["in"])
	g.place.enter(g.norb.position)
	clear_for = 4.0
	await g.ui.fade(0.0, 0.5)
	g.loose()
	slip("I've been given %s." % w[0])
	g.bark(w[1])


func word(id: String) -> String:
	if id.begins_with("nw_k"): return "Turn the key" if not got.has(id) else "It's done. Leave it"
	if id == "nw_windows" and turned >= 5: return "Open it"
	if id == "@Mr. Fabrice": return "Say something"
	return ""


func next(id: String) -> bool:
	return id.begins_with("nw_k") and not got.has(id) or turned >= 5 and (id == "nw_windows" and nobody() or id == "@Mr. Fabrice")


func nobody() -> bool:
	return not g.place.folk.has("Mr. Fabrice")


func used(id: String) -> bool:
	if id.begins_with("nw_dum"):
		g.bark(Fresh.of(["It's fiberglass. It's looking at my hat.", "\"STYLE 7. DO NOT DRESS IN HASTE.\"", "It's got no eyes. So why am I the one who blinked?"]))
		return true
	if id.begins_with("nw_k"):
		if got.has(id):
			g.bark("It's turned. It's green. It's the only one here on MY side.")
			return true
		if twist == "order" and int(id.right(1)) != turned + 1:
			got.clear()
			turned = 0
			Sound.play("ring")
			clear_for = 0.0
			_sign()
			g.bark("It's RINGING! I've done them out of order! It's put them all BACK!")
			return true
		got[id] = true
		turned += 1
		Sound.play("key")
		Sound.play("ding")
		hours(turned / 5.0)
		clear_for = by(2.5, 1.2)
		_sign()
		if turned < 5: g.bark(["", "One. That's one. Nobody's moved. Has anybody moved?", "Two. I'm not turning around. I'm going to turn around.", "Three. There were two by the coats. There's ONE by the coats.", "Four. Don't run. They can smell a refund."][turned])
		else: await _light()
		return true
	if id == "nw_windows" and turned >= 5:
		g.place.unlock("nw_windows")
		Sound.play("lock")
		if nobody(): g.place.person("Mr. Fabrice", 35.0, 20.4, 180)
		g.bark("Hello? I'm the NIGHT man. I've got a key, and a very loud scream.")
		return true
	if id == "@Mr. Fabrice" and turned >= 5:
		await _over()
		return true
	return false


func _light() -> void:
	for d: Dictionary in dolls: d.n.rotation.y = atan2(35.0 - d.n.position.x, 22.0 - d.n.position.z)
	await say([["Norb", "FIVE. That's all five. I'm done. I'm never buying a shirt again."], ["Norb", "..."], ["Norb", "They've all turned around. They're not looking at me. They're looking at that door. The one that says \"WINDOWS\"."], ["Norb", "There's a light on under it. It wasn't on before. And somebody's humming."]])


func _over() -> void:
	g.ui.banner("", Color.WHITE)
	if again:
		await say([["Mr. Fabrice", "Did they behave?"], ["Norb", ["One of them FIXED MY COLLAR.", "They've got my other shoe.", "Style 4 held the door for me. I said thank you. I said it to a door."][Workshop._next("nwstoreend", 3)]], ["Mr. Fabrice", "You're part of the staff, dear."]])
		await Nights.finish("store", slips)
		return
	await say([["Mr. Fabrice", "Pins, dear. The long ones. By your elbow."], ["Norb", "...Here."], ["Mr. Fabrice", "Thank you. You're not Winthrop."], ["Norb", "I'm Norbert. Who's Winthrop?"], ["Mr. Fabrice", "He used to bring the pins."],
		["Norb", "Sir, this store's been shut for forty years."], ["Mr. Fabrice", "Oh, they shut the doors. Nobody said a word to me about the windows. I do the windows. Spring, Summer, Back To School. I've never missed one."], ["Norb", "They're bricked up. There's a wall there. Nobody can SEE them."], ["Mr. Fabrice", "..."], ["Mr. Fabrice", "I know that, dear. I'm old. I'm not silly."],
		["Mr. Fabrice", "But you should have seen them stop. On a wet Tuesday, with their heads down. And they'd get to my window, and they'd stop. And they'd go off a bit taller."], ["Mr. Fabrice", "You can't just quit a thing like that. What if they come back?"], ["Norb", "And the dummies? They move. When you're not looking!"], ["Mr. Fabrice", "Well, I've only got the two hands, and there's six of them. I couldn't possibly tell you."], ["Norb", "...Is that a no?"], ["Mr. Fabrice", "It's a pin, dear. Hold it."]])
	var i := await choose(["\"Do one in town. In the open. I'll be the model.\"", "\"Do one of Maple Street. Everybody'd stop.\""])
	Nights.put("end_store", i + 1)
	await say([["Mr. Fabrice", "You?"], ["Mr. Fabrice", "Turn around. Hm. HM. The coat. The stoop. The terrible, terrible conviction."], ["Mr. Fabrice", "It's the best window I've ever seen, and it's just been standing about in a mall."]] if i == 0 else [["Mr. Fabrice", "The whole street?"], ["Norb", "There's a man who jogs. There's a lady with no dog. There's my mom. She'd stand there all day."], ["Mr. Fabrice", "...I'll need felt. I'll need so much felt."]])
	await say([["Mr. Fabrice", "There's no brick out there, you know. In town. It'd be just the glass."], ["Mr. Fabrice", "I'd forgotten you could have just the glass."]])
	await Nights.finish("store", slips)


func tidy() -> void:
	stand(g.place)


## Stands and looks at one, and it stays where it is. Turns his back, and it doesn't.
func _creep() -> void:
	var d: Node3D = dolls[0].n
	g.norb.position = g.place.nearest_free(d.position + Vector3(-3.0, 0, 0))
	g.place.enter(g.norb.position)
	fast = false
	clear_for = 0.0
	g.norb.turn(PI / 2, true)
	var was := d.position
	for i in 20: every(0.1)
	if d.position != was: push_error("ROBOT FAILED the nights: it moved while he was looking")
	g.norb.turn(-PI / 2, true)
	for i in 100:
		if hits == 0: every(0.1)
	if hits == 0: push_error("ROBOT FAILED the nights: it never got him")
	fast = true
	while g.busy > 0: await g.get_tree().process_frame


func mime() -> void:
	if hits == 0: await _creep()
	if twist == "order":
		await s.use("nw_k1")
		await s.use("nw_k4")
		if turned != 0: push_error("ROBOT FAILED the nights: any order would do")
	for i in 5: await s.use("nw_k%d" % (i + 1))
	await s.use("nw_windows")
	await s.use("@Mr. Fabrice")
