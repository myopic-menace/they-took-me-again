class_name KnFind
extends RefCounted
## Something small that somebody's told him about, or that he heard about (knacks.gd). It isn't there till he knows, and then the arrow's on
## it. Extras.box("knacks"): "find_x" is 1 while it's there to be found, and 2 once it has been.

## "where" is for whoever plays without the arrow. "by" is what it's beside in Pudding Falls, and "off" is how far from it.
const LIST := {
	"cards": {"name": "A can of postcards", "where": "by the bus stop", "by": "busstop", "off": [2.4, 0.5], "c": "3a6a8a", "cash": 4, "say": [["Norb", "\"WISH YOU WERE HERE. LOVE, FRANK.\" There's nineteen of them."], ["Norb", "And four dollars, with a note. \"FOR FRANK'S STAMPS.\" ...I'll buy the next few. He'll never know which ones were me."]]},
	"pens": {"name": "A can of pens", "where": "outside the library", "by": "library", "off": [2.0, 0.6], "c": "c8a02a", "cash": 3, "find": "golfpencil", "say": [["Norb", "Thirty one pens, and one very small pencil. That's for the people who aren't sure."], ["Norb", "There's three dollars under them. \"FOR INK.\" I'll sign it. I'll sign it in the big pen."]]},
	"fork": {"name": "A can with a hum in it", "where": "by the diner", "by": "dinerbin", "off": [0.0, 2.2], "c": "6a4a8a", "cash": 6, "say": [["Norb", "It's a tuning fork. It says \"A\" on it."], [null, "chime"], ["Norb", "..."], ["Norb", "I've been humming the boiler wrong my whole life. I'm putting it back."], ["Norb", "He's left six dollars. \"FOR THE FLUTE.\" The flute's been paid."]]},
	"dot": {"name": "A coffee can", "where": "by pump four", "by": "pump4", "off": [1.6, -1.0], "c": "8a3a2a", "cash": 7, "say": [["Norb", "It's change. Seven dollars, in dimes and buttons."], ["Norb", "And a slip of paper. \"TAKE A SEAT.\" ...She's written that to herself."]]},
	"steve": {"name": "A can marked GIFT", "where": "by Steve's mailbox", "by": "stevebox", "off": [1.1, 0.7], "c": "4a8a5a", "cash": 10, "say": [["Norb", "\"TO: WHOEVER ASKED. FROM: A NORMAL MAN.\""], ["Norb", "It's ten dollars, and a receipt for the ten dollars. He bought it at the bank."]]},
	"club": {"name": "A can with a string on it", "where": "by the hardware store", "by": "sh_hw", "off": [3.2, 0.8], "c": "b8b4a8", "cash": 8, "say": [["Norb", "\"IF YOU'VE FOUND THIS, THE CLUB IS CLOSED. WE GREW UP. SORRY.\""], ["Norb", "And the dues. Eight dollars. They never spent it."], ["Norb", "...Hello? ...Hello?"], ["Norb", "It was worth a try."]]},
}


static func state(id: String) -> int: return Knacks.num("find_" + id)


static func at(p: Place, id: String) -> Vector3:
	var q: Dictionary = LIST[id]
	var by: Variant = p.things[q.by].at if p.things.has(q.by) else p.spots.get(q.by, p.spots.values()[0])
	return p.nearest_free(by + Vector3(q.off[0], 0, q.off[1])) * Vector3(1, 0, 1)


## It's there from now on, and the arrow goes to it, unless he's following something.
static func hide(g: Game, id: String) -> void:
	if state(id) > 0: return
	Knacks.box()["find_" + id] = 1
	if g.place != null and g.place.key == "pudding": people(g.place)
	if g.errand.is_empty() and not Track.on_case(): g.errand = ["pudding", "kn_f_" + id, "%s, %s" % [LIST[id].name, LIST[id].where]]
	g.ui.toast("Something to look for", "%s, %s." % [LIST[id].name, LIST[id].where], Color("9ad0ff"))
	G.save()


static func people(p: Place) -> void:
	if p.key != "pudding": return
	for id: String in LIST:
		if state(id) != 1 or p.things.has("kn_f_" + id): continue
		var to := at(p, id)
		p.put("kn_can", to.x, to.z, 0, {"c": LIST[id].c}, Places.u("kn_f_" + id, LIST[id].name, "", {"free": true, "reach": 1.2}))


static func verb(id: String) -> String: return "Look in the can" if id.begins_with("kn_f_") else ""
static func wants(id: String) -> bool: return id.begins_with("kn_f_")


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("kn_f_"): return false
	var k := id.trim_prefix("kn_f_")
	if state(k) != 1: return true
	var q: Dictionary = LIST[k]
	Sound.play("rustle")
	await s._case_talk(q.say)
	Knacks.box()["find_" + k] = 2
	s.g.place.remove(id)
	if not s.g.errand.is_empty() and s.g.errand[1] == id: s.g.errand = []
	Purse.earn(s.g, q.cash, q.name)
	if q.has("find"): G.finds[q.find] = int(G.finds.get(q.find, 0)) + 1
	G.save()
	return true


## The robot goes and gets it.
static func check(g: Game, id: String, bad: Callable) -> void:
	if state(id) != 1 or not g.place.things.has("kn_f_" + id): return bad.call(id + " isn't there to be found")
	var to: Vector3 = g.place.things["kn_f_" + id].at
	if g.place.path(g.place.spots.square, to).is_empty() or to.distance_to(g.place.spots.square) > 300.0: bad.call("can't walk to " + id)
	var had := Purse.cash()
	await g.story.use("kn_f_" + id)
	if state(id) != 2 or Purse.cash() != had + LIST[id].cash or g.place.things.has("kn_f_" + id): bad.call(id + " wasn't picked up")
