class_name NwInn
extends NwShift
## SPOILERS. The night at the Restless Inn. Bells ring, and somebody behind a door wants something. There are ten rooms
## on the plan and eleven bells on the wall. The last is Mr. Hobb, who used to own the place. He'd ring down at night,
## and his wife would answer the desk. She's gone. He still rings.

const GOODS := {"towel": "towels", "pillow": "a pillow", "soap": "soap", "ice": "ice", "snack": "a snack", "book": "a phone book"}
## room, what's shouted through the door, what it means, what they say
const RINGS := [
	[3, "I'm WET! I'm just standing here being WET!", "towel", "Oh, that's soft. That's a towel with a PAST."],
	[6, "Bro! My soda's WARM! I'm on in five! I'm LIVE in five!", "ice", "You're a legend, bro. ...Wait. Norb?"],
	[1, "I need something for under my head! That isn't my ARM!", "pillow", "Bless you. My arm says thank you, too."],
	[5, "The bed's got a short LEG! I need something THICK, and BORING!", "book", "Perfect. It's stopped. It's a boat with no SEA."],
	[8, "I smell like the BUS!", "soap", "It's shaped like a shell! They've put a SHELL in it!"],
	[2, "I'm on a diet! I'm not on it NOW!", "snack", "You never saw me. I never saw you. Is that the CHEESE one?"],
	[7, "Don't come in! There's nobody here! Leave something COLD, for the... for the nobody!", "ice", "The nobody thanks you."],
	[4, "There's a man asleep on my side! He's ME, he's my husband, he's got them ALL!", "pillow", "Oh, that's better. I'll put it over his face. NEXT to his face."],
	[3, "It's me again! I'm wet AGAIN!", "towel", "I don't know how it keeps happening. I'm not even WASHING."],
	[5, "I ate the soap! I thought it was a MINT! I need another one, for the usual reason!", "soap", "It's not bad, is it? For a mint."]]

var open: Array = [] # {i, left}
var rung := 0
var served := 0
var gap := 2.0
var ghost := 0 # how many times eleven's rung
var last := false


func began() -> void:
	await say([["Norb", "They ring. You go. How hard can it BE? It's a bell. Dogs do it."], ["Norb", "There's eleven bells. There's eight doors, and a linen closet, and an ice machine. I'm not saying ANYTHING. I'm just saying it LOUDLY."]] if not again else [["Mr. Hobb", "Evening, son. I'll do the ringing."], ["Norb", "Go easy on me."], ["Mr. Hobb", "I won't."]])


func every(dt: float) -> void:
	for q: Dictionary in open:
		var was: float = q.left
		q.left -= dt
		if was > 12.0 and q.left <= 12.0:
			Sound.play("ding")
			Sound.play("ding", -6.0, 1.3)
		if q.left <= 0.0:
			slip("Room %d has gone to bed. Angry." % RINGS[q.i][0])
			open.erase(q)
			_count()
			break
	_sign()
	if last: return
	gap -= dt * (30.0 if fast else 1.0)
	if gap > 0.0 or open.size() >= (1 if rung < 2 else 2 if rung < 8 else 3) or rung >= RINGS.size(): return
	if open.any(func(q: Dictionary) -> bool: return RINGS[q.i][0] == RINGS[rung][0]): return
	open.append({"i": rung, "left": by(75.0, 46.0)})
	rung += 1
	gap = by(13.0, 8.0)
	Sound.play("ding")
	var q: Array = RINGS[rung - 1]
	g.ui.toast("Room %d" % q[0], "\"%s\"" % q[1], UI.AMBER)
	if rung in [4, 8] and not again: _eleven.call_deferred()


func _eleven() -> void:
	ghost += 1
	Sound.play("ding", -2.0, 0.6)
	await g.wait(0.6)
	if Nights.on == self: g.bark(["", "That's bell ELEVEN. There isn't an eleven. I've SEEN the doors.", "It's eleven again. It rang twice, and it stopped. Like it was CHECKING."][mini(ghost, 2)])


func _count() -> void:
	served += 1
	hours(served / float(RINGS.size()))
	if served == RINGS.size(): _end.call_deferred()


func _sign() -> void:
	if last: return
	var l := open.map(func(q: Dictionary) -> String: return "ROOM %d (%d)  \"%s\"" % [RINGS[q.i][0], ceili(q.left), RINGS[q.i][1]])
	if hand != "": l.append("I've got %s." % GOODS[hand])
	g.ui.banner("\n".join(PackedStringArray(l)), Color("ff8a6a") if open.any(func(q: Dictionary) -> bool: return q.left < 12.0) else UI.AMBER)


func word(id: String) -> String:
	if id.begins_with("nw_g_"): return "Take " + (GOODS[id.substr(5)] as String)
	if id == "nw_r11": return "Knock on the WALL" if last else "Look at the wallpaper"
	if id.begins_with("nw_r"): return "Room %s: hand over %s" % [id.substr(4), GOODS[hand]] if hand != "" else "Knock on Room " + id.substr(4)
	if id == "nw_bells": return "See who's ringing"
	return ""


func next(id: String) -> bool:
	return id == "nw_r11" and last or id.begins_with("nw_r") and open.any(func(q: Dictionary) -> bool: return hand == RINGS[q.i][2] and id == "nw_r%d" % RINGS[q.i][0])


func used(id: String) -> bool:
	if id.begins_with("nw_g_"):
		hand = id.substr(5)
		Sound.play("item")
		return true
	if id == "nw_bells":
		g.bark("It's ELEVEN. It won't stop. It's coming from the far end. There's nothing up there but WALLPAPER." if last else "Nobody. That's worse. That means they're THINKING." if open.is_empty() else "It's room %d. It's still swinging." % RINGS[open[0].i][0])
		return true
	if id == "@Mr. Hobb" and last:
		await _hobb()
		return true
	if not id.begins_with("nw_r"): return false
	var n := int(id.substr(4))
	if n == 11:
		if not last: g.bark("There's a hinge in the wallpaper. Who puts a HINGE in wallpaper?")
		else: await _wall()
		return true
	for q: Dictionary in open:
		var r: Array = RINGS[q.i]
		if r[0] != n: continue
		var door: Node3D = g.place.things[id].node
		if hand == "": g.ui.bark(door, r[1], Color("e8d8b8"), 2.2)
		elif hand != r[2]:
			q.left = maxf(1.0, q.left - by(4.0, 8.0))
			g.ui.bark(door, ["What would I do with THAT?", "No! But I'll think about it!", "That's the OPPOSITE of what I said!"][randi() % 3], Color("ffb0a0"), 2.2)
			Sound.play("bonk", -6.0)
			hand = ""
		else:
			hand = ""
			Sound.play("good")
			g.ui.bark(door, r[3], Color("b8f0c0"), 2.2)
			open.erase(q)
			_count()
		return true
	g.ui.bark(g.place.things[id].node, ["We're FINE!", "Wrong door!", "(snoring)", "I didn't RING!"][n % 4], Color("e8d8b8"), 2.2)
	return true


func _end() -> void:
	g.ui.banner("", Color.WHITE)
	if again:
		await say([["Mr. Hobb", "That's ten. You've got a good pair of feet."], ["Norb", "I've got A pair."]])
		await Nights.finish("inn", slips)
		return
	last = true
	Sound.play("ding", 0.0, 0.6)
	await say([["Norb", "That's ten. That's everybody. I can sit DOWN."], [null, "ding"], ["Norb", "..."], [null, "ding"], ["Norb", "Eleven."], ["Norb", "It's not going to stop. Fine. FINE. There's no Room 11. So there's nobody in it. So there's nothing to be SCARED of."]])
	g.ui.banner("BELL 11 IS RINGING", Color("ff8a6a"))


func _wall() -> void:
	g.place.unlock("nw_r11")
	Sound.play("creak")
	if not g.place.folk.has("Mr. Hobb"): g.place.person("Mr. Hobb", 36.0, 6.6, 0)
	await say([["Norb", "Room service. For... for the wall."], [null, "creak"], ["Norb", "It OPENED. There's a man in there. He's in a cardigan. He's holding the CORD."]])


func _hobb() -> void:
	g.ui.banner("", Color.WHITE)
	await say([["Mr. Hobb", "Oh. You came."], ["Norb", "You RANG."], ["Mr. Hobb", "I ring every night. Nobody's ever come UP."], ["Norb", "There's no Room 11. It's not on the PLAN."], ["Mr. Hobb", "It wouldn't be. I drew the plan. It was only for us. Hobb's Inn, it was. Thirty eight years."],
		["Mr. Hobb", "She did nights, on the desk. I did days. So we were never up at the same time. I'd wake at three, and I'd pull this. And it'd ring, down there. And she'd pick up, and she'd say, \"Front desk.\""], ["Norb", "What did you want?"], ["Mr. Hobb", "Nothing. I'd say, \"Just checking.\" And she'd say, \"Still here.\""], ["Norb", "..."],
		["Mr. Hobb", "I sold up, after. But they never found this room. So I thought I'd stop on. I know she won't pick up. I'm not confused, son."], ["Mr. Hobb", "I just like to hear it RING."]])
	var i := await choose(["Go down to the desk. Pick up.", "\"Who's on the desk, days?\""])
	Nights.put("end_inn", i + 1)
	g.lock()
	if i == 0:
		await g.ui.fade(1.0, 0.4)
		g.norb.position = g.place.nearest_free(g.place.spots["in"])
		g.place.enter(g.norb.position)
		await g.ui.fade(0.0, 0.4)
		await say([[null, "ding"], ["Norb", "..."], ["Norb", "Front desk."], ["Mr. Hobb", "...Just checking."], ["Norb", "Still here."], ["Mr. Hobb", "..."], ["Mr. Hobb", "You're terrible at it. She used to sound BUSY."], ["Norb", "Come down and show me, then."]])
	else: await say([["Mr. Hobb", "A lad with a magazine."], ["Norb", "And nights?"], ["Mr. Hobb", "Nobody. That's why they put a CARD up."], ["Norb", "So there's a desk down there, with a phone on it. And people ringing it at three in the morning. And nobody to say \"Front desk\"."], ["Mr. Hobb", "..."], ["Mr. Hobb", "I'd want a proper chair."]])
	await g.ui.fade(1.0, 0.4)
	g.place.drop("Mr. Hobb")
	g.place.person("Mr. Hobb", 5.6, 8.2, 0)
	await g.ui.fade(0.0, 0.4)
	g.loose()
	await Nights.finish("inn", slips)


func mime() -> void:
	if last:
		await s.use("nw_r11")
		await s.use("@Mr. Hobb")
	elif not open.is_empty():
		var q: Array = RINGS[open[0].i]
		if open[0].i == 5 and slips == 0: # he's too slow, once
			open[0].left = 0.01
			return
		if open[0].i == 3: await s.use("nw_r%d" % q[0])
		await s.use("nw_g_" + (q[2] as String))
		await s.use("nw_r%d" % q[0])
