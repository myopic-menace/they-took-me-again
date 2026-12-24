class_name Props40
## What the calendar and the rest of the reasons to come back need.


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, _o: Dictionary) -> void:
	match kind:
		"daycal": # a page for every day, and every page is wrong
			m.size = v(0, 0, 0)
			m.box(v(0, 1.55, 0.02), v(0.5, 0.72, 0.03), Color("7a1f1a"))
			m.box(v(0, 1.45, 0.055), v(0.42, 0.42, 0.05), Color("efe8d2")).box(v(0, 1.64, 0.084), v(0.42, 0.1, 0.006), Color("a83028"))
			m.say(v(0, 1.82, 0.04), v(0, 0, 0), "CONSPIRACY", 0.085, Color("ffe08a")).say(v(0, 1.75, 0.04), v(0, 0, 0), "A DAY", 0.07, Color("ffe08a"))
			m.say(v(0, 1.43, 0.085), v(0, 0, 0), "?", 0.34, Color("2a2420"))
