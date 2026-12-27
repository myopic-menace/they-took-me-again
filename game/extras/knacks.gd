class_name Knacks
extends RefCounted
## What getting good at something opens. Every skill in traits.gd has three things, at levels 2, 5 and 8, and each is something he
## can do or somebody he can talk to, not a number. None of it's in the way of the main story. SPOILERS: docs/spoilers/knacks-SPOILERS.md
##
## For a way past something that leans on a skill: Knacks.can("sneak", 5), and Knacks.how("sneak", 5) for the end of the button. Five
## for something in the middle of the story, eight for something late. Always show the button, and say what it needs.
##
## The parts: kn_talks (Explaining), kn_ears and kn_boxes (Sneaking), kn_race (Cardio), kn_false (Rummaging), kn_words (Small Talk),
## kn_menu (Snacking), kn_eye (Detecting), kn_bench (Sitting). What he's done is in Extras.box("knacks"), as {id: 1}.

const AT := [2, 5, 8]
## What opens, in the order of AT: in the coat, and when he gets there. Keep it under 60 letters, it's a small page.
const OPENS := {
	"explain": ["A crowd will stop for him in Custard Park.", "A bigger crowd, and a harder talk.", "The whole park will come."],
	"sneak": ["Up on tiptoe, he can listen in on whispers.", "He could get in that window at Falls Box Co.", "He could get to the back room at Falls Box Co."],
	"cardio": ["The Jogging Man will race him.", "A longer race, and a faster Jogging Man.", "The long one. All the way across."],
	"rummage": ["Some drawers have a false bottom.", "More false bottoms, and some have cash.", "He finds the best false bottoms."],
	"talk": ["Dot, Kiran and Ms. Quill will tell him more.", "Wanda, Gus, Ida and the Sheriff will tell him more.", "Steve will tell him more. So will Mom."],
	"snack": ["Flo and Otto make things that aren't on the menu.", "Paulie and Vivian make things off the menu, too.", "So do Hattie and Anton."],
	"detect": ["He notices small things around town.", "He notices more, on more streets.", "He notices things that lead somewhere."],
	"sit": ["It works on park benches now, with people he's never met.", "More people will sit down next to him.", "Even the shy ones will sit down."]}
const NAMED := {"explain": "Explaining", "sneak": "Sneaking", "cardio": "Cardio", "rummage": "Rummaging", "talk": "Small Talk", "snack": "Snacking", "detect": "Detecting", "sit": "Sitting"}
const KEEPS := ["knacks"]
const NEWS := {"knacks": {"when": ["card", 5], "say": ["He's getting good at things", "Each skill opens something new at 2, 5 and 8. It's in his coat, under Himself."]}}
const MEDALS := {"kn_all": ["Well Rounded", "Eight things I'm good at. I had to use both sides of the card.", "Do something that each of the eight skills opens."]}
const FACTS := ["It takes ten thousand hours to get good at something. I've sat for seventy.", "A sommelier's a man who got good at drinking, and then got a pin for it.",
	["@Jogging Man", "The first marathon had a man in it who took a car for the middle part. He still waved."], "Most mazes come out if you keep a hand on one wall. It's also how I go to the kitchen."]


static func box() -> Dictionary: return Extras.box("knacks")
static func num(k: String) -> int: return int(box().get(k, 0))
static func can(skill: String, level: int) -> bool: return G.hero == "Norb" and Traits.level(skill) >= level
## The end of a button for something he can't do yet, and nothing once he can.
static func how(skill: String, level: int) -> String: return "" if can(skill, level) else " (Needs %s %d)" % [NAMED[skill], level]
static func did(id: String) -> bool: return num(id) > 0


## The first time for something. True if it was.
static func done(id: String) -> bool:
	if did(id): return false
	box()[id] = 1
	G.save()
	return true


## Whether a button may turn up before he can use it. Not on his first day: he's got enough to read.
static func shown(s: Story) -> bool: return G.hero == "Norb" and G.special == "" and s.cases_open() and (G.chapter >= 2 or Cases.closed() >= 3)
## Whether he's out by himself, with nothing going on and nobody after him.
static func out(g: Game, where := "pudding") -> bool:
	return g.place != null and g.place.key == where and G.hero == "Norb" and G.special == "" and g.busy == 0 and g.guards.is_empty() and g.story.cases_open() and not G.flags.has("resume") and Dreams.on == ""


## What a skill has just opened, for the notice that he's gone up. Nothing, on most levels.
static func up(skill: String, level: int) -> String: return OPENS[skill][AT.find(level)] if level in AT else ""


## For the coat: what it's opened, and when the next one is.
static func page(skill: String) -> String:
	var out := PackedStringArray()
	for i in AT.size():
		if can(skill, AT[i]): out.append(OPENS[skill][i])
	if out.size() > 2: out = out.slice(-2) # it's a small page
	if skill == "detect" and KnEye.notes() and can(skill, 2): out.append("Going over his notes rules a clue out.")
	for i in AT.size():
		if not can(skill, AT[i]):
			out.append("Something new at %d." % AT[i])
			break
	return "\n".join(out)


## Everything there is to do, by skill.
static func all() -> Dictionary:
	return {"explain": KnTalks.LIST.map(func(q: Dictionary) -> String: return q.id), "sneak": KnEars.LIST.map(func(q: Dictionary) -> String: return q.id) + ["box_5", "box_8"],
		"cardio": KnRace.LIST.map(func(q: Dictionary) -> String: return q.id), "rummage": ["false_2", "false_5", "false_8"], "talk": KnWords.ASK.values().map(func(q: Dictionary) -> String: return q.id),
		"snack": KnMenu.OFF.values().map(func(q: Dictionary) -> String: return q.id), "detect": KnEye.SPOTS.keys(), "sit": KnBench.LIST.map(func(q: Dictionary) -> String: return q.id)}


static func medal(id: String) -> bool: return id == "kn_all" and all().values().all(func(l: Array) -> bool: return l.any(did))


static func left() -> Array:
	var l: Array = []
	for q: Array in all().values(): l += q
	return [["Skills put to use", l.filter(did).size(), l.size(), "The coat says what each skill has opened.", "Get any skill to 2. The coat says what it opens."]]


## The numbers have to hold, the words have to fit, and a skill that's gone up has to say so.
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: knacks, " + t)
	var was := G.skills.duplicate()
	for q: Array in Traits.SKILLS:
		if not OPENS.has(q[0]) or NAMED[q[0]] != q[1]: bad.call("nothing opens for " + q[0])
		for t: String in OPENS[q[0]]: if t.length() > 60: bad.call("too long: " + t)
		for n in 11:
			G.skills[q[0]] = Traits.need(n)
			if can(q[0], 5) != (n >= 5) or (how(q[0], 5) == "") != (n >= 5): bad.call("%s is wrong at %d" % [q[0], n])
			if Kit.ui.get_multiline_string_size(Traits.does(q[0]), HORIZONTAL_ALIGNMENT_LEFT, 296, 22).y > Kit.ui.get_height(22) * 8.5: bad.call("the coat's page for %s is too long at %d" % [q[0], n])
		G.skills[q[0]] = Traits.need(2) - 0.5
		Traits.learn(q[0], 2.0)
		if Traits.level(q[0]) != 2: bad.call(q[0] + " didn't go up")
	G.skills = was
	print("KNACKS: %d things to do" % left()[0][2])
