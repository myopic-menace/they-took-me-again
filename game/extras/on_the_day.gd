class_name OnTheDay
extends RefCounted
## Lines in a case that are only said when they fit: [who, what, WHEN]. Story._case_talk leaves the others out.
## "snow" is with snow on the ground, "eve" and "xmas" are those two days, and "not xmas" is on any other. "dad" is once he's home.

static func fits(when: String) -> bool:
	var festive := RealDays.today() if RealDays.told() else ""
	match when:
		"snow": return Game.me != null and Game.me.place != null and Seasons.white(Game.me.place)
		"eve", "xmas": return festive == when
		"dad": return Verity.dad_home()
		"not xmas": return festive not in ["eve", "xmas"]
	return true
