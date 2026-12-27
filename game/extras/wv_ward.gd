class_name WvWard
extends RefCounted
## The front desk at the hospital. Nurse Ginny's feet hurt, so Norb minds it while she sits down. People say what's the matter, and it isn't
## always what's the matter: he notices something, and sends them in to the doctor, to a seat, or home.
## How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_ward"): shifts, best, met (who's been, so nobody comes twice till everybody has).

const MEDALS := {"wv_ward": ["Head of Front Desk", "I looked at twenty four people and I said what was wrong with them. For once it was my job.", "Work the front desk at the hospital three times, and do it well."]}
const NEWS := {"wv_ward": {"when": ["bill", 5], "in": "pudding", "thing": "wv_desk", "say": ["Nurse Ginny's on her feet", "She's been on them all day. The stool behind the front desk is empty."], "c": "8ad8d0"}}
const FACTS := [["@Nurse Ginny", "She can tell who's really sick by how they shut the door. She won't say WHICH way."],
	"Hospital clocks are all set by one clock in the basement. Every hospital's got a basement."]
const DOORS := ["Doctor", "Sit down", "Go home"]
## What they say, what he notices, where they ought to go, and what came of it.
const PEOPLE := [
	["It's nothing. I only came in for directions.", "He's holding his elbow like it's somebody else's.", 0, "It was broken. He did want directions."],
	["I came in as I was. It's a mixing bowl.", "It's stuck. She's got her earrings on in there.", 0, "It took butter. She's asked for the bowl back."],
	["My brother's fine. He always breathes like that.", "The brother's shaking his head.", 0, "He needed the good inhaler. He's sent out a thumbs up."],
	["Could you hurry? I'm getting married at four.", "It's the ring. He tried it on, and his finger's purple.", 0, "It's off. Now he's got to go and put it back on."],
	["It only hurts when I stand on it.", "He's standing on it.", 0, "Two toes. He'd been bowling in sandals."],
	["I was showing my wife how I fell off the roof.", "He's got one good wrist. It's holding up the other one.", 0, "That was the second roof. They're keeping him away from windows."],
	["My son's eaten a chess piece.", "The son looks very pleased.", 0, "It was a bishop. He's allowed ice cream."],
	["It's only a bee sting. I feel silly.", "Her watch doesn't fit. It fit this morning.", 0, "Good catch. Ginny walked her in herself, in her socks."],
	["Is this where I wait for my sister?", "She's brought a balloon, and her own magazine.", 1, "Her sister's got a new knee. They've tied the balloon to it."],
	["I'm early. I'm always early.", "He's got a cushion with him.", 1, "He had forty minutes on the good bench."],
	["It's a cough. It comes and goes.", "It's gone. He's a little embarrassed.", 1, "It came back. He was so relieved."],
	["I'm only here to drive him home.", "She's already got the car keys out.", 1, "They left together. She'd warmed up the seat."],
	["It's a splinter. I can wait.", "She's drawn a circle around it, so nobody has to look.", 1, "Out in one. She's keeping the circle."],
	["My hiccups have stopped.", "They haven't.", 1, "The man on the bench told her what the parking costs. Cured."],
	["Is the baby here yet?", "He's got two left shoes on.", 1, "It's a girl. She got both shoes."],
	["I read an article. I think I've got scurvy.", "He's eating an orange.", 2, "He's gone home, with a second orange."],
	["There's a ringing. It won't stop.", "It's coming from her purse.", 2, "It was her sister. She'd been calling since noon."],
	["One of my legs has gotten shorter.", "He's only got one shoe on.", 2, "The other one was in the car."],
	["Everything's gone blurry.", "She's wearing two pairs of glasses. One of them's her husband's.", 2, "She can see. Now he can't. He's on his way."],
	["I've got a lump, here. It's as hard as a rock.", "It's in his shirt pocket. It's a walnut.", 2, "He offered me half."],
	["I can't turn my head.", "The hanger's still in the coat.", 2, "He's been looking at everything, all the way to the parking lot."],
	["I can't find my pulse.", "He's wearing a glove on that hand.", 2, "It was under the glove."],
	["My legs are turning blue.", "NEW jeans.", 2, "She'll wash them. The jeans."],
	["I woke up and I couldn't hear a thing.", "He's got earplugs in. Both sides. They're orange.", 2, "He says it's very loud out here."]]


static func box() -> Dictionary: return Extras.box("wv_ward")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "wv_ward" and num("shifts") >= 3
static func left() -> Array: return [["Shifts at the hospital's front desk", mini(num("shifts"), 3), 3, "The stool behind the desk. Go by what you notice.", "Nurse Ginny needs to sit down."]] if G.did("files") and num("shifts") > 0 else []
static func verb(id: String) -> String: return ("Look at the empty stool" if not box().get("in_", false) else "Work the front desk") if id == "wv_desk" else ""


static func use(s: Story, id: String) -> bool:
	if id != "wv_desk" or G.hero != "Norb": return false
	var g := s.g
	if not g.place.folk.has("Nurse Ginny") or WeeHours.away(g.place.folk["Nurse Ginny"]):
		g.bark("That's the NURSE'S stool. I'd have to ask the nurse.")
		return true
	if not box().get("in_", false):
		await g.talk([["Norb", "Whose stool is that?"], ["Nurse Ginny", "Mine. I've heard good things about it."], ["Norb", "You could sit down."], ["Nurse Ginny", "Then who'd stand here?"], ["Norb", "...I've been looking at people and wondering what's wrong with them since I was nine."],
			["Nurse Ginny", "Ten minutes. If it's broken, stuck or swollen, it's the doctor. If it'll keep, they sit. If there's nothing the matter, they go home. And don't go by what they tell you."], ["Norb", "I NEVER do."]])
		box()["in_"] = true
		G.save()
	var m := Desk.new({"met": box().get("met", []), "out": {"pay": 0, "good": 0, "done": 0, "met": []}})
	m.set_meta("once", true)
	await g.play(m)
	if int(m.o.out.done) < m.many(): return true
	var good := int(m.o.out.good)
	box()["met"] = m.o.out.met
	box()["best"] = maxi(num("best"), good)
	if good < m.need():
		G.save()
		await g.talk([Fresh.of([["Nurse Ginny", "The doctor's had a long talk with a man about his walnut, hon. And there was a broken arm in the parking lot. It's all right. I went and got him."], ["Nurse Ginny", "You sent a walnut in to surgery."] if "WALNUT" in str(m.sent_in) else ["Nurse Ginny", "Well, they've all been somewhere. Don't listen so hard. Look at them."]])])
		return true
	var n := num("shifts") + 1
	box()["shifts"] = n
	match n:
		1: await g.talk([["Nurse Ginny", "I sat down."], ["Norb", "How was it?"], ["Nurse Ginny", "I took off a shoe. I didn't want to go too fast."]])
		2: await g.talk([["Nurse Ginny", "Both shoes. And I found a cup of coffee I made this morning."], ["Norb", "Was it cold?"], ["Nurse Ginny", "It was mine, hon. I drank it sitting down."]])
		3:
			G.save()
			Sound.play("win", -6.0)
			await g.talk([["Nurse Ginny", "I fell asleep. I had a dream with a beach in it."], ["Norb", "Did anybody get stung?"], ["Nurse Ginny", "Nobody. I just stood there. ...I'll have to work on that."],
				["Nurse Ginny", "Here. It's the badge from when I started. It says \"TRAINEE\". You're the first one I've had."], ["Norb", "It's got a PIN on it. I'll carry it."]])
			G.fizz = minf(1.0, G.fizz + 0.15)
		_: await g.talk([Fresh.of([["Nurse Ginny", "Shoes off, feet up, and nobody died. That's a good ten minutes."], ["Nurse Ginny", "The doctor asked who's on the desk. I said \"a specialist\"."], ["Nurse Ginny", "Your mother brought a pie for the front desk. She wouldn't say which one of us."]])])
	Purse.earn(g, g.fair_wage(4 if n <= 3 else 2, n <= 3), "Ten minutes on the front desk.")
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	g.set_hour(11.0, true)
	await g.go("pudding", "cv_hosp_in")
	CvTown.people(g.place)
	if not g.place.things.has("wv_desk"):
		push_error("ROBOT FAILED: there's no stool at the front desk")
		return
	for i in 4: await s.use("wv_desk")
	if not medal("wv_ward"): push_error("ROBOT FAILED: three shifts, and she's still standing")
	var met: Array = [] # three shifts go by before anybody comes back
	var seen := {}
	for i in 3:
		var m := Desk.new({"met": met, "out": {"pay": 0, "good": 0, "done": 0, "met": []}})
		m.begin()
		for k: int in m.line_: seen[k] = 1
		for d in 3: if m.line_.filter(func(k: int) -> bool: return PEOPLE[k][2] == d).is_empty(): push_error("ROBOT FAILED: a shift with nobody for \"%s\"" % DOORS[d])
		met = m.o.out.met
		m.free()
	if seen.size() != PEOPLE.size(): push_error("ROBOT FAILED: only %d of them have been" % seen.size())


# ================================================================ the desk
class Desk extends ShJob:
	var line_: Array = []
	var sent_in: Array = []
	const SKIN := ["e8b898", "c89070", "8a5c40", "f0c8a8", "6a4632"]
	const TOPS := ["5a7a9a", "9a5a4a", "6a8a5a", "8a6a9a", "b08a4a", "4a6a6a"]

	func many() -> int: return 8
	func need() -> int: return int(Settings.by(5, 6))
	func box_(i: int) -> Rect2: return Rect2(60 + i * 260, 384, 240, 74)

	func begin() -> void:
		wide = 3
		count = 3
		at_ = 1
		var met: Array = o.get("met", []).map(func(k: Variant) -> int: return int(k))
		if met.size() >= WvWard.PEOPLE.size(): met = []
		for d: int in [0, 1, 2]: # some of each, and three shifts of them before anybody's back. The rest are whoever's left over
			var l := range(WvWard.PEOPLE.size()).filter(func(k: int) -> bool: return WvWard.PEOPLE[k][2] == d and k not in met)
			l.shuffle()
			line_.append_array(l.slice(0, ceili(l.size() * 8.0 / (WvWard.PEOPLE.size() - met.size()) - 0.5)))
		var others := range(WvWard.PEOPLE.size()).filter(func(k: int) -> bool: return k not in met and k not in line_)
		others.shuffle()
		while line_.size() < many() and not others.is_empty(): line_.append(others.pop_back())
		line_.shuffle()
		line_ = line_.slice(0, many())
		o.out.met = met + line_
		super()

	func auto() -> void:
		o.out.merge({"pay": 4, "good": many(), "done": many()}, true)
		end()

	func deal() -> void: said = ""

	func choose() -> void:
		var p: Array = WvWard.PEOPLE[line_[n]]
		var right: int = p[2]
		if at_ == 0 and right != 0: sent_in.append(p)
		if at_ == right: served(1, p[3], true)
		else: served(0, ["That was one for the doctor. Ginny ran after them.", "They only had to sit. " + p[3], "There was nothing the matter. " + p[3]][right], false)

	var hall: Scenery
	var top_: Scenery

	func _draw() -> void:
		frame("THE FRONT DESK", "%s: pick   %s: send them   %s: leave" % [Controls.key("move"), Controls.key("use"), Controls.key("back")] if wait <= 0.0 else "%s: next" % Controls.key("use"))
		var i := mini(n, many() - 1)
		var k: int = line_[i]
		var p: Array = WvWard.PEOPLE[k]
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 300))
		if hall == null:
			hall = Scenery.new(self, r.size, 236)
			hall.wall(Color("c8dcd8"), 0, Color("8ab0ac"))
			hall.m.box(hall.wall_at(416, 168, 0.02), Vector3(11.8, 0.14, 0.04), Color("5a9a9a"))
			hall.prop("plant", 250, 236).position.z -= 0.1
			for x: float in [34.0, 212.0]: hall.prop("waitbench", x, 236)
			hall.prop("clock", 214, 236).position = hall.wall_at(214, 170, 0.05) + Vector3(0, Scenery.HIGH, 0)
			top_ = Scenery.new(self, Vector2(832, 70), 14, {"clear": true})
			top_.m.box(Vector3(0, -0.5, -0.2), Vector3(11.8, 1.0, 0.4), Color("5a9a9a")).box(Vector3(0, 0.02, -0.16), Vector3(11.8, 0.09, 0.62), Color("f0ece0"))
		hall.show(self, r.position)
		_who(r.position + Vector2(140, 120), k)
		top_.show(self, r.position + Vector2(0, 230))
		var say_ := Rect2(290, 82, 540, 78)
		draw_rect(Rect2(area.position + say_.position, say_.size), Color("fbf8ee"))
		words(say_.grow_individual(-18, -12, -18, -8), "\"%s\"" % p[0], 27, Color("2a2c30"), Kit.bold)
		var see := Rect2(290, 178, 540, 90)
		draw_rect(Rect2(area.position + see.position, see.size), Color("23282c"))
		if wait <= 0.0:
			text(area.position + see.position + Vector2(18, 26), "What he notices", 17, UI.DIM)
			words(Rect2(see.position + Vector2(18, 32), see.size - Vector2(36, 38)), p[1], 23, Color("ffe6b0"))
		else: words(see.grow_individual(-18, -14, -18, -10), said, 24, OK if fine else NO)
		text(area.position + Vector2(44, 340), "%d of %d" % [i + 1, many()], 20, Color("163030"), Kit.bold)
		var right_ := "Right so far: %d" % int(o.out.good)
		text(area.position + Vector2(836 - Kit.bold.get_string_size(right_, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x, 340), right_, 20, Color("163030"), Kit.bold)
		for d in 3:
			var b := box_(d)
			draw_rect(Rect2(area.position + b.position, b.size), [Color("3a6a8a"), Color("7a6a3a"), Color("4a6a4a")][d])
			middle(area.position + b.get_center() + Vector2(0, 11), WvWard.DOORS[d], 30, Color.WHITE, Kit.bold)
			if d == at_ and wait <= 0.0: ring(b)

	## Whoever it is, drawn from their number, so that the same person looks the same the next time.
	func _who(c: Vector2, k: int) -> void:
		var skin := Color(SKIN[k * 7 % 5])
		var hair := Color(["3a2a22", "8a8480", "b86a3a", "26242a", "d8b070"][k * 3 % 5])
		var she: bool = WvWard.PEOPLE[k][1].contains("She") or WvWard.PEOPLE[k][1].contains("Her") or WvWard.PEOPLE[k][1].contains("PURSE") or WvWard.PEOPLE[k][1].contains("jeans")
		var bob := sin(t * 2.0) * 2.0
		Dolls.bust(self, {"skin": skin.to_html(false), "hair": hair.to_html(false), "hair_style": ["long", "bun", "waves"][k % 3] if she else ["short", "messy", "ring"][k % 3], "beard": "" if she or k % 2 else "tache", "top": TOPS[k % 6], "belly": [0.0, 0.5, 0.3][k % 3]},
			c + Vector2(0, bob), 35.0, {"gaze": Vector2(sin(t * 0.7) * 0.12, 0), "clip": Rect2(c + Vector2(-150, -120), Vector2(300, 236))})
		_prop(c + Vector2(0, bob), k, skin)

	## The thing that gives them away.
	func _prop(c: Vector2, k: int, skin: Color) -> void:
		match k:
			0: # one arm in the other hand
				draw_line(c + Vector2(56, 68), c + Vector2(6, 100), Color(TOPS[k % 6]).lightened(0.15), 20.0)
				draw_circle(c + Vector2(6, 100), 11, skin)
			1:
				draw_circle(c + Vector2(0, -14), 46, Color("d8dce0"))
				draw_rect(Rect2(c + Vector2(-54, -14), Vector2(108, 9)), Color("a8b0b8"))
			3: draw_circle(c + Vector2(48, 96), 12, Color("8a5aa0"))
			7: draw_circle(c + Vector2(-50, 98), 19, skin.lerp(Color("d85a4a"), 0.4))
			8:
				draw_line(c + Vector2(62, 90), c + Vector2(76, -20), Color("4a4a50"), 1.5)
				draw_circle(c + Vector2(76, -44), 26, Color("d8483a"))
			15: draw_circle(c + Vector2(34, 60), 14, Color("ff9a2a"))
			16:
				draw_rect(Rect2(c + Vector2(28, 74), Vector2(44, 30)), Color("8a3a4a"))
				for i in 2: draw_arc(c + Vector2(50, 70), 24 + i * 9 + fmod(t * 20.0, 9.0), -PI * 0.8, -PI * 0.2, 12, UI.AMBER, 3.0)
			18:
				for y: float in [0.0, -17.0]: for x: float in [-14.0, 14.0]: draw_arc(c + Vector2(x, y), 12, 0, TAU, 18, Color("2a2c30") if y < 0 else Color("a83a40"), 3.0)
			19: draw_circle(c + Vector2(26, 72), 9, Color("a87a48"))
			20:
				draw_line(c + Vector2(-58, 48), c + Vector2(0, 34), Color("c8a868"), 6.0)
				draw_line(c + Vector2(58, 48), c + Vector2(0, 34), Color("c8a868"), 6.0)
				draw_arc(c + Vector2(0, -54), 10, -PI, PI * 0.5, 14, Color("9aa0a6"), 4.0)
			21: draw_circle(c + Vector2(44, 96), 15, Color("3a3a44"))
			23: for x: float in [-41.0, 41.0]: draw_circle(c + Vector2(x, 2), 8, Color("ff8a2a"))
