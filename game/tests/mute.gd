extends Node
## Who has nothing to say, when he could talk to them? It goes to every step of everything, talks to everybody who hasn't got
## something particular to say there, and prints whoever only says "...". --part=0 to 3 does a quarter of it. About four minutes.

class Ears extends "res://tests/robot.gd":
	var heard: Array[String] = []
	func count(text: String) -> void: heard.append(text)

var g: Game


func _ready() -> void:
	Controls.set_up()
	g = Game.new()
	var ears := Ears.new()
	g._robot = ears
	add_child(g)
	g.add_child(ears)
	ears.set_process(false)
	g.robot = true # after it's looked at what it was started with
	for i in 10: await get_tree().process_frame
	var part := 0
	for a in OS.get_cmdline_user_args(): if a.begins_with("--part="): part = int(a.get_slice("=", 1))
	var ids := g.story.steps.map(func(s): return s.id)
	print("STEPS ", ids.size())
	for i in ids.size():
		if i % 4 != part: continue
		g.busy = 0
		G.wipe()
		g.story.jump(ids[i])
		g.playing = true
		g.busy = 0
		g.story.start()
		var w := 0
		var free := 0
		while w < 9000 and free < 45: # some of them open with a long scene, with gaps in it, and it can't be left halfway
			await get_tree().process_frame
			w += 1
			free = 0 if g.busy > 0 or g.story._busy_enter else free + 1
		if g.place == null or g.norb == null or g.busy > 0: continue # or it's still in the middle of a scene
		var no := []
		for who: String in g.place.folk.keys():
			var id := "@" + who
			if g.story.now.get("on", {}).has(id) or not g.place.things.has(id) or not g.story.usable(id) or g.story.case_at(id) != "": continue
			if g.story.now.has("horde") or ids[i] == "tail" and who == "Mom, bowling": continue # nobody gets near enough: she sees him first
			if not g.place.folk.has(who): continue
			ears.heard.clear()
			_talk(who)
			w = 0
			while w < 400 and (w < 3 or g.busy > 0):
				await get_tree().process_frame
				w += 1
			if ears.heard.all(func(t: String) -> bool: return t == "..."): no.append(who)
			var his: Array = Story.CHATS.get(who, [[]]).back()
			if G.hero in ["Barb", "Zib", "Goose"] and his.size() > 1 and ears.heard.any(func(t: String) -> bool: return t in his): print("MUTE %s in %s: %s talks to %s as if it's Norb: %s" % [ids[i], G.place, who, G.hero, ears.heard])
		if not no.is_empty(): print("MUTE %s in %s, as %s: %s" % [ids[i], G.place, G.hero, no])
	print("MUTED")
	Game.leave()


## The way the game does it: whoever has a file of their own is asked there first. (In the midnight line they all want an answer.)
func _talk(who: String) -> void:
	if not (G.hero == "Norb" and G.place != "mn_lot" and await Extras.use(g.story, "@" + who)): await g.story._hello(who)
