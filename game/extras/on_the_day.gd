class_name OnTheDay
extends RefCounted
## Lines in a case that are only said when they fit: [who, what, WHEN]. Story._case_talk leaves the others out.
## "box:lessons:how=2" is when a case has something kept in its own box, from an earlier choice of his. "!" for "=" is when it hasn't.
## "snow" is with snow on the ground, "eve" and "xmas" are those two days, and "not xmas" is on any other. "dad" is once he's home, and "not dad" till then.

static func fits(when: String) -> bool:
	if when.begins_with("box:"): return kept(when.substr(4))
	if when.begins_with("side:"): return Sides.at(when.substr(5)) == Sides.DONE
	if when.begins_with("shot:"): return SdDesk.shot(when.substr(5))
	var festive := RealDays.today() if RealDays.told() else ""
	match when:
		"snow": return Game.me != null and Game.me.place != null and Seasons.white(Game.me.place)
		"eve", "xmas": return festive == when
		"dad": return Verity.dad_home()
		"not dad": return not Verity.dad_home()
		"not xmas": return festive not in ["eve", "xmas"]
	return true


static func kept(q: String) -> bool:
	var no := "!" in q
	var k := q.get_slice(":", 1).get_slice("!" if no else "=", 0)
	return (int(Extras.box(q.get_slice(":", 0)).get(k, -1)) == int(q.get_slice("!" if no else "=", 1))) != no
