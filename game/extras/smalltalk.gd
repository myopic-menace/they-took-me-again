class_name SmallTalk
extends RefCounted
## More to say. People in town have a few lines for each chapter (Story.CHATS, and Life.TALKS for the ones going by). Once he's
## heard those, they carry on with what's in smalltalk_town.gd, and nothing comes round again until all of it's been said. The
## people he only meets on a mission are in smalltalk_away.gd.
##
## One thing to say is a list of lines. They're the other person's, unless there's a ">" in front: those are Norb's. It can
## start with "#night", "#day", "#fair", "#rain" or "#busy" (he's closed eight cases), for one that only makes sense then. Add new ones at
## the end of somebody's list, because a save remembers which ones he's had by their number.

const FACTS := ["Small talk was invented so you'd have something to do while the kettle SPIES on you.", "You ask somebody how they are, they've got four seconds. Then it's a conversation.", "\"How are you?\" isn't a question. I answered it once. It took forty minutes, and he'd left.", "Two people in a parking lot can say goodbye for forty minutes. I've TIMED it. It was my mother.", ["@Wanda", "Never ask what's in the pie. Ask who's asking what's in the pie."]]
const WHEN := ["#night", "#day", "#rain", "#busy", "#fair"]


static func box() -> Dictionary: return Extras.box("smalltalk")


static func now(g: Game, when: String) -> bool:
	var night := g.hour >= 21.0 or g.hour < 5.0
	match when:
		"#night": return night
		"#day": return not night
		"#fair": return not night and not now(g, "#rain")
		"#rain": return g.weather != null and g.weather.kind in ["rain", "storm"] and g.weather.outside()
		"#busy": return Cases.closed() >= 8
	return true


## Everything somebody's got, wherever they are.
static func pool(s: Story, who: String) -> Array:
	if SmallTalkTown.PASSING.has(who): return SmallTalkTown.PASSING[who]
	for k: String in ["%s/%s" % [G.place, who], who, G.place + "/*"]:
		if SmallTalkAway.AWAY.has(k): return SmallTalkAway.AWAY[k]
	if G.hero == "Norb" and G.special == "" and s.cases_open(): return SmallTalkTown.NEIGHBORS.get(who, [])
	return []


## What somebody says next, ready for g.talk(): something new if there's any, and if not, whatever they said longest ago.
static func next(s: Story, who: String) -> Array:
	var all := pool(s, who)
	var can := range(all.size()).filter(func(i: int) -> bool: return now(s.g, all[i][0]))
	if can.is_empty(): return []
	var said: Array = box().get(who, []).map(func(i: Variant) -> int: return int(i)) # a save turns them into floats
	can.sort_custom(func(a: int, b: int) -> bool: return said.find(a) < said.find(b) or said.find(a) == said.find(b) and a < b)
	var i: int = can[0]
	said.erase(i)
	said.append(i)
	box()[who] = said
	return lines(who, all[i])


## Has he had everything they could say right now?
static func dry(s: Story, who: String) -> bool:
	var said: Array = box().get(who, []).map(func(i: Variant) -> int: return int(i))
	var all := pool(s, who)
	return range(all.size()).all(func(i: int) -> bool: return i in said or not now(s.g, all[i][0]))


static func lines(who: String, l: Array) -> Array:
	return l.filter(func(t: String) -> bool: return t not in WHEN).map(func(t: String) -> Array: return ["Norb", t.substr(1)] if t.begins_with(">") else [who, t])


# ================================================================ the robot

static func robot(g: Game) -> void:
	var seen := {}
	for d: Dictionary in [SmallTalkTown.NEIGHBORS, SmallTalkTown.PASSING, SmallTalkAway.AWAY]:
		for who: String in d:
			if d == SmallTalkTown.NEIGHBORS and not Story.CHATS.has(who) or d == SmallTalkTown.PASSING and not Life.TALKS.has(who): push_error("ROBOT FAILED small talk for nobody: " + who)
			for l: Array in d[who]:
				var said := lines(who, l)
				if said.is_empty(): push_error("ROBOT FAILED %s has nothing to say: %s" % [who, l])
				for q: Array in said:
					if q[1] == "" or q[1].begins_with("#") or q[1].length() > 150: push_error("ROBOT FAILED not a line: " + q[1])
					if q[1] != "..." and q[1].length() > 12 and seen.has(q[1]): push_error("ROBOT FAILED said twice: " + q[1])
					seen[q[1]] = 1
	var s := g.story
	box().clear()
	var had := {}
	while not dry(s, "Wanda") and had.size() < 50:
		var l := next(s, "Wanda")
		if l.is_empty() or had.has(l): push_error("ROBOT FAILED Wanda's said that: %s" % [l])
		had[l] = 1
	if had.size() < 5: push_error("ROBOT FAILED Wanda's run out: %d" % had.size())
	G.extra["smalltalk"] = JSON.parse_string(JSON.stringify(box())) # as it comes back out of a save
	if not dry(s, "Wanda") or next(s, "Wanda") != had.keys()[0]: push_error("ROBOT FAILED she's forgotten what she said")
	if g.place.folk.has("Mrs. Hendershot"): # and the real thing: past all her lines for this chapter
		for i in 8: await s._hello("Mrs. Hendershot")
		if box().get("Mrs. Hendershot", []).is_empty(): push_error("ROBOT FAILED she never got to the small talk")
	print("%d lines of small talk" % seen.size())
