class_name ShCorn
extends RefCounted
## Honest Corn, the farm stand out past the edge of town. There's never anybody there: a table, a box for the money, and a note. If he
## writes something on the back, there's an answer the next time.
## In the shops' box: corn_n notes answered, corn_a what he wrote last, corn_next, corn_ate.

const MEDALS := {"sh_corn": ["Honest Corn", "We've never met. It's the best conversation I've had all YEAR.", "Answer every note at the farm stand."]}
const FACTS := ["There's one bit of silk for every bit of corn. EVERY one. It's all WIRED. I've been eating a switchboard.", "An honor box works because you think somebody's watching. Nobody IS. I looked for an hour."]
const NEWS := {"sh_corn": {"when": ["card", 16], "in": "pudding", "thing": "corn_box", "say": ["Somebody's selling corn", "There's a table at the far west end of Skillet Road. No people. Just corn, a box, and a NOTE."], "c": "f0d860"}}
## [the note, the two things he can write, what comes back]
const NOTES := [["CORN, $1. PUT IT IN THE BOX. WE TRUST YOU.", ["Who's WE?", "You shouldn't trust ANYBODY."], ["IT'S JUST ME. \"WE\" SOUNDED LIKE MORE CORN.", "TOO LATE. I'VE STARTED."]],
	["SOMEBODY PAID WITH A BUTTON. I LEFT THEM CHANGE.", ["What's the change from a BUTTON?", "It wasn't ME."], ["A SMALLER BUTTON.", "I KNOW. YOURS ARE ALL ON."]],
	["THE SCARECROW QUIT. I'M NOT UPSET. I'D JUST LIKE TO KNOW HOW.", ["Which way did he GO?", "Did he leave a NOTE?"], ["THE POST IS STILL HERE. SO, UP.", "YES, BUT IT WAS STRAW."]],
	["DO YOU LIKE THE CORN? NOBODY EVER SAYS.", ["It's very HONEST.", "It's the best corn in TOWN."], ["I'LL TELL IT.", "IT'S THE ONLY CORN IN TOWN. THANK YOU, THOUGH."]],
	["I'VE NEVER SEEN YOU. I SEE A HAT GO BY, OVER THE CORN.", ["What does the hat look LIKE?", "I've never seen you EITHER."], ["LIKE IT'S THINKING.", "LET'S KEEP IT LIKE THIS. IT'S GOING WELL."]],
	["THERE'S A DOLLAR TOO MANY IN THE BOX. WAS THAT YOU?", ["Yes.", "No. (It was.)"], ["THOUGHT SO. THERE'S A SPARE EAR UNDER THE TABLE. IT'S GOT A HAT ON.", "THAT'S WHAT YOU'D SAY IF IT WAS. THERE'S A SPARE EAR UNDER THE TABLE. IT'S GOT A HAT ON."]]]
const LAST := "YOU KNOW THE ONE WHO WAVES, FROM THE TRACTOR? THAT'S ME. YOU CAN WAVE BACK."


static func medal(id: String) -> bool: return id == "sh_corn" and Shops.num("corn_n") > NOTES.size()
static func left() -> Array: return [["Notes at the farm stand", Shops.num("corn_n"), NOTES.size() + 1, "The far west end of Skillet Road. The box on the table.", "There's a farm stand somewhere past the houses."]]


static func street(p: Place) -> void:
	if not Streets.out("farm_stand"): return
	var r: Rect2i = Streets.GROUNDS["farm_stand"][0]
	build(p, r.position.x + 10.0, r.end.y - 4.0)


static func build(p: Place, x: float, z: float) -> void:
	p.ground(int(x) - 4, int(z) - 2, 8, 5, Color("a88a5a"), 12)
	p.put("corn_stand", x, z, 0, {}, Shops.u("corn_stand", "The corn", "", 2.0))
	p.put("corn_box", x + 2.5, z + 0.3, 0, {}, Shops.u("corn_box", "The honor box"))
	p.put("corn_post", x - 3.4, z - 0.8, 0, {}, Shops.u("corn_post", "A post", "It's got a coat on it, and no scarecrow. The coat's been folded. He was very PROFESSIONAL about it."))
	p.spots["corn"] = Vector3(x + 1.6, 0, z + 1.6)


static func verb(id: String) -> String: return {"corn_stand": "Buy some corn ($1)", "corn_box": "Read the note"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if G.hero != "Norb": return false
	if id == "corn_stand":
		if await Shops.pick(g, ["Norb", "One ear, one dollar. Nobody's looking. That's what makes it so SERIOUS. (He's got $%d.)" % Purse.cash()], ["Put a dollar in the box"], "(Leave the corn)") < 0: return true
		if not Purse.spend(1):
			g.bark("I haven't got a dollar. I told the box. I felt it should KNOW.")
			return true
		G.nerve = 1.0
		Sound.play("item", -6.0)
		g.bark(Fresh.of(["I ate it standing up, looking at where it came from. That's called being INFORMED.", "It's sweet. It's still warm from the SUN. I put the husk in the husk bucket. There's a BUCKET.", "Left to right, like a typewriter. My mother does it around and around. We don't discuss it at dinner."]))
		Shops.add("corn_ate")
		G.save()
		return true
	if id != "corn_box": return false
	var n := Shops.num("corn_n")
	if n > NOTES.size():
		g.bark(Fresh.of(["\"CORN, $1.\" And there's a little drawing of a hat.", "I heard a tractor. I WAVED. It went BEEP."]))
		return true
	if not Shops.rested("corn_next", 150.0):
		g.bark(Fresh.of(["No answer yet. It's got to get all the way to the TRACTOR.", "My note's still there. I read it again. It's good."]))
		return true
	if n: await g.talk([["A note", "\"%s\"" % NOTES[n - 1][2][Shops.num("corn_a")]]])
	if n == NOTES.size(): await g.talk([["A note", "\"%s\"" % LAST], ["Norb", "I thought that was a SIGNAL."], ["Norb", "...It was. It was \"hello\"."]])
	else:
		var i := await Shops.pick(g, ["A note", "\"%s\"" % NOTES[n][0]], NOTES[n][1], "(Put it back)")
		if i < 0:
			Shops.box()["corn_next"] = 0
			return true
		Shops.box()["corn_a"] = i
		Sound.play("item", -8.0)
	Shops.add("corn_n")
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	var key := "pudding" if g.get_place("pudding").things.has("corn_box") else "sh_row"
	Purse.earn(g, 10)
	await g.go(key, "corn")
	for t: String in ["corn_box", "corn_stand", "corn_post"]:
		var to: Vector3 = g.place.things[t].at
		var way := g.place.path(g.norb.position, to)
		if way.is_empty() or way[-1].distance_to(to) > float(g.place.things[t].reach) + 0.2: push_error("ROBOT FAILED: corn, he can't get to " + t)
		await s.use(t)
	for i in NOTES.size() + 2:
		Shops.box()["corn_next"] = 0
		s.right = i % 2
		await s.use("corn_box")
	if not medal("sh_corn"): push_error("ROBOT FAILED: corn, every note, and no medal")


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"corn_stand":
			m.size = v.call(3.4, 1.0, 1.0)
			m.box(v.call(0, 0.74, 0), v.call(3.4, 0.08, 1.0), ShProps.WOOD, 1).box(v.call(0, 0.4, 0.46), v.call(3.3, 0.6, 0.04), ShProps.WOOD.lightened(0.12), 1)
			for x: float in [-1.6, 1.6]:
				m.box(v.call(x, 1.1, -0.42), v.call(0.09, 2.2, 0.09), ShProps.WOOD.darkened(0.15), 1).box(v.call(x, 0.37, 0.4), v.call(0.09, 0.74, 0.09), ShProps.WOOD.darkened(0.15), 1)
			for i in 8: m.at(v.call(-1.58 + i * 0.451, 2.16, -0.1), v.call(16, 0, 0)).box(Vector3.ZERO, v.call(0.451, 0.05, 1.3), Color("e8c040") if i % 2 else ShProps.CREAM).at()
			for i in 21: # ears, some of them with their jackets on
				var at: Vector3 = v.call(-1.35 + (i % 9) * 0.32 + (i / 9) * 0.16, 0.84 + (i / 9) * 0.1, 0.02)
				m.bar(at + v.call(0, 0, 0.26), at + v.call(0, 0, -0.18), 0.05, Color("f0d040") if i % 4 else Color("90b050"), 0, 0.03, 5, 0.075).bar(at + v.call(0, 0, -0.08), at + v.call(0.03, 0.02, -0.32), 0.085, Color("80a848"), 0, 0.0, 4, 0.02)
			m.box(v.call(0, 0.42, 0.5), v.call(1.5, 0.44, 0.03), ShProps.CREAM).say(v.call(0, 0.42, 0.525), Vector3.ZERO, "CORN", 0.4, Color("5a7a2a"), "bold")
		"corn_box":
			m.size = v.call(0.4, 1.2, 0.4)
			m.box(v.call(0, 0.45, 0), v.call(0.1, 0.9, 0.1), ShProps.WOOD, 1).box(v.call(0, 1.02, 0), v.call(0.42, 0.34, 0.32), Color("a83a34"), 1).box(v.call(0, 1.2, 0), v.call(0.16, 0.02, 0.04), ShProps.DARK).box(v.call(0, 1.02, 0.17), v.call(0.26, 0.2, 0.01), ShProps.CREAM)
			for y in 3: ShProps.card(m, v.call(0, 1.08 - y * 0.05, 0.18), 0.18, 0.015, ShProps.DARK)
		"corn_post":
			m.size = v.call(0.4, 1.8, 0.4)
			m.box(v.call(0, 0.9, 0), v.call(0.09, 1.8, 0.09), ShProps.WOOD, 1).box(v.call(0, 1.4, 0), v.call(1.3, 0.08, 0.07), ShProps.WOOD, 1).soft(v.call(0.36, 1.22, 0.02), v.call(0.42, 0.5, 0.14), 0.05, Color("7a5a48"), 13, 0.0, 3, 8)
		_: return false
	return true
