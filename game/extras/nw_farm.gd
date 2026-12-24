class_name NwFarm
extends NwShift
## SPOILERS. The night at Tillery Farm. Twelve cows, and thirteen when you count them. He has to look at each and say
## which one isn't, three times over, because it gets away and gets better at it. It's Regular Steve. He can't sleep in
## a bed on his own. Where he grew up, everybody slept in a heap.

const COWS := ["She's got four legs. I've counted them twice. It's four BOTH times.", "She's chewing. She's been chewing the same thing since I got here. I RESPECT that.", "She looked at my hat. She looked at me. She looked at the hat again.", "She's leaning on another cow. The other cow's fine with it. I've never had that.", "There's grass on her nose. She's not going to do anything ABOUT it.", "She's asleep standing up. I've done that. I did that at a WEDDING.",
	"She breathed on me. It was like being hugged by a SHED.", "She's got a tag in her ear. It says \"PAULA\". That checks out.", "She's looking at the moon. Not like she knows anybody. Just LOOKING.", "She licked my badge. I haven't got a badge. ...I've got a clean PATCH.", "Her tail went. There's no flies. She's just keeping it LOOSE.", "She's got eyes like two wet plates. I told her about the lint. She LISTENED.", "She mooed. It went on a bit too long. That's how you know it's REAL.", "She's standing on my foot. She's a cow. She's ALL of a cow."]
## what gives it away, easy to begin with
const TELLS := [["She's got four legs. The front two are walking. The back two are FOLLOWING.", "She's wearing a wristwatch. It's over the hoof. It's set to a time I've never SEEN.", "She said \"moo\". She didn't moo. She SAID it. She said \"MOO.\""],
	["She's chewing. She's got no grass. She's just being POLITE.", "I looked at her, and she looked at the other cows, to see what THEY were doing.", "She's got a tag in her ear. It says \"COW\"."],
	["She nodded at the moon. Not a big one. How you'd nod at a NEIGHBOR.", "She's standing with the rest of them. She's standing a tiny bit too STRAIGHT.", "I patted her. She said thank you. Not out loud. But she'd clearly been brought UP."]]
const HERD := [Vector3(11.0, 0, 14.6), Vector3(14.6, 0, 12.0), Vector3(18.0, 0, 14.0), Vector3(22.8, 0, 12.4), Vector3(26.6, 0, 13.4), Vector3(29.6, 0, 15.6), Vector3(12.6, 0, 18.0), Vector3(16.6, 0, 17.4), Vector3(21.0, 0, 16.8), Vector3(25.0, 0, 17.6), Vector3(14.4, 0, 21.8), Vector3(24.4, 0, 21.4), Vector3(28.4, 0, 20.0)]

var round_ := -1
var him := 0
var tell := ""
var lines: Array = []
var feet: Array = [] # where each is off to
var seen := {}
var wrong := 0


static func herd(p: Place, n: int) -> void:
	for i in 13:
		var id := "nw_cow%d" % i
		if p.things.has(id): p.remove(id)
		if i < n: p.put("cow", HERD[i].x, HERD[i].z, (i * 83) % 360, {"c": ["d8d0c4", "b89070", "4a4038", "e4e0d8"][i % 4], "t": "T"}, {"id": id, "name": "A cow", "reach": 1.7})
	p._mark_paths()


func began() -> void:
	await say([["Norb", "Twelve cows. I'll count them. One, two, that's a trough, three..."], ["Norb", "..."], ["Norb", "Thirteen."], ["Norb", "One of these isn't a cow. One of these is somebody who WANTS me to think it's a cow. I've been waiting for this my whole LIFE."]] if not again else [["Norb", "One, two, three... thirteen. That's RIGHT now. But he's asked me to have a go anyway. He says it keeps him SHARP."]])
	await _deal()


func _deal() -> void:
	round_ += 1
	seen = {}
	if not fast: await g.ui.fade(1.0, 0.3)
	herd(g.place, 13)
	him = (him + 3 + randi() % 9) % 13
	tell = (TELLS[round_] as Array).pick_random()
	lines = COWS.duplicate()
	lines.shuffle()
	feet = []
	for i in 13: feet.append(Vector3.ZERO)
	g.norb.position = g.place.nearest_free(g.norb.position)
	Sound.play("moo")
	if not fast: await g.ui.fade(0.0, 0.3)
	g.ui.toast(["Which one ISN'T a cow?", "It's got away. It's mixed itself back IN", "One more time. It's getting GOOD at this"][round_], ["Look at them one by one. A cow's just a cow. If it's TRYING to be a cow, that's him.", "They've started to wander about. Keep track of who I've talked to.", "I'm not looking for what's odd. I'm looking for what's POLITE."][round_], UI.AMBER)
	_sign()


func _sign() -> void:
	g.ui.banner("COWS LOOKED AT: %d of 13" % seen.size(), UI.AMBER)


## From the second time on, nobody stands still.
func every(dt: float) -> void:
	if round_ < 1 or fast: return
	for i in 13:
		var q: Dictionary = g.place.things.get("nw_cow%d" % i, {})
		if q.is_empty(): continue
		var n: Node3D = q.node
		if feet[i] == Vector3.ZERO:
			if randf() < dt * by(0.05, 0.1):
				var to := n.position + Vector3(randf_range(-2.2, 2.2), 0, randf_range(-2.2, 2.2))
				to = Vector3(clampf(to.x, 9.6, 30.4), 0, clampf(to.z, 12.4, 24.4))
				if g.place.clear(n.position, to) and _room(i, to): feet[i] = to
			continue
		var d: Vector3 = feet[i] - n.position
		if d.length() < 0.1 or n.position.distance_to(g.norb.position) < 1.5 or not _room(i, n.position + d.limit_length(0.3)):
			feet[i] = Vector3.ZERO
			continue
		n.position += d.limit_length(0.5 * dt)
		n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), dt * 2.0)
		q.at = n.position


func _room(i: int, to: Vector3) -> bool:
	for j in 13:
		if j != i and g.place.things.has("nw_cow%d" % j) and (g.place.things["nw_cow%d" % j].node as Node3D).position.distance_to(to) < 1.9: return false
	return to.distance_to(Vector3(20.0, 0, 11.0)) > 2.0


func word(id: String) -> String:
	return "Have a good LOOK at this one" if id.begins_with("nw_cow") else ""


func used(id: String) -> bool:
	if not id.begins_with("nw_cow"): return false
	var i := int(id.substr(6))
	seen[i] = true
	_sign()
	Sound.play("moo", -8.0, randf_range(0.8, 1.2))
	await say([["Norb", tell if i == him else lines[i]]])
	var a := (0 if i == him else 1) if fast else await choose(["\"GOTCHA!\"", "That's a cow."])
	if a == 1: return true
	if i != him:
		wrong += 1
		if wrong <= 2: slip("I've shouted at a COW.")
		await say([["Norb", ["GOTCHA! ...That's an udder. That's a real UDDER. I'm so sorry, ma'am.", "GOTCHA! ...No. She's crying. Is she CRYING? It's a fly. Oh, thank God.", "GOTCHA! ...She's a cow. She's a cow, and now she's a cow with a STORY."][wrong % 3]]])
		return true
	await _him()
	return true


func _him() -> void:
	Sound.play("alert")
	hours((round_ + 1) / 3.0)
	if round_ < 2:
		await say([["Norb", "GOTCHA!"], [null, "moo"], ["Norb", ["It's RUNNING! It's running on its BACK legs! It's gone in with the OTHERS!", "It curtsied. It CURTSIED, and it ran off. Cows don't CURTSY!"][round_]]])
		await _deal()
		return
	g.ui.banner("", Color.WHITE)
	if again:
		await say([["Norb", "Gotcha, Steve."], ["Regular Steve", "MOO. I WAS FURTHER FROM IT THIS TIME."], ["Norb", "You really were. It was the MANNERS."]])
		herd(g.place, 12)
		await Nights.finish("farm", slips)
		return
	await say([["Norb", "GOTCHA. And I've got your TAIL."], ["Norb", "..."], ["Norb", "It's come OFF."], [null, "pop"]])
	var at: Vector3 = g.place.things["nw_cow%d" % him].at
	g.place.remove("nw_cow%d" % him)
	var st := g.place.person("Regular Steve", at.x, at.z, 0)
	g.face(g.norb, st)
	await say([["Regular Steve", "HELLO, NORBERT. I AM A COW."], ["Norb", "STEVE?"], ["Regular Steve", "I AM ALSO STEVE. IT IS A COMMON NAME FOR A COW."], ["Norb", "What are you DOING here? Is it the milk? Are you doing something to the MILK?"], ["Regular Steve", "NO. I AM GOING TO SLEEP."], ["Norb", "You've got a house. You've got a BED. I've seen it through the window."],
		["Regular Steve", "THE BED IS VERY GOOD. IT IS FOR ONE."], ["Regular Steve", "WHERE I GREW UP, WE SLEPT IN A PILE. MY MOTHER. MY OTHER MOTHER. MY UNCLES. YOU COULD NOT TELL WHOSE ARM IT WAS."], ["Regular Steve", "HERE, EVERYBODY SAYS \"GOOD NIGHT\", AND SHUTS A DOOR."], ["Regular Steve", "I SHUT MINE. I LIE DOWN NORMALLY. IT IS SO QUIET. SO I COME HERE. THEY DO NOT MIND ABOUT ARMS."],
		["Norb", "..."], ["Norb", "I sleep under a VENT. So I can hear my mom's TV."], ["Regular Steve", "YES. YOU SEE."]])
	var i := await choose(["Give him an ear tag of his own. \"13\".", "\"I'll tell Gus it was the wind. Go back to bed, Steve.\" (and point at the cows)"])
	Nights.put("end_farm", i + 1)
	await say([["Regular Steve", "IT HAS A NUMBER. I AM ON THE LIST."], ["Norb", "Gus'll count thirteen. And he'll be RIGHT. It's better for everybody."], ["Regular Steve", "I DO NOT KNOW WHAT MY FACE IS DOING."], ["Norb", "It's smiling, Steve. It's nearly the right way UP."]] if i == 0 else [["Regular Steve", "THE WIND. YES. I AM OFTEN THAT."], ["Norb", "There's a gap next to that brown one."], ["Regular Steve", "THAT IS DEBORAH. SHE SAVED IT."]])
	g.place.drop("Regular Steve")
	g.place.person("Regular Steve", 12.4, 12.6, 150, "lie")
	await Nights.finish("farm", slips)


func tidy() -> void:
	herd(g.place, 12)


func mime() -> void:
	if round_ == 1 and fast: # let them wander about for a while
		fast = false
		for i in 900: every(0.1)
		fast = true
		for i in 13:
			if not Rect2(8, 9, 24, 17).has_point(Vector2(g.place.things["nw_cow%d" % i].at.x, g.place.things["nw_cow%d" % i].at.z)): push_error("ROBOT FAILED the nights: a cow's got out")
	if wrong == 0: # shout at a real one, once
		fast = false
		var i := (him + 1) % 13
		s.right = 0
		await say([["Norb", lines[i]]])
		wrong = 1
		slip("I've shouted at a COW.")
		fast = true
	await s.use("nw_cow%d" % ((him + 2) % 13))
	await s.use("nw_cow%d" % him)
