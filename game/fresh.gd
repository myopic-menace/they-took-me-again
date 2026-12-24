class_name Fresh
## One of a list, and not one he's just heard: they all get a turn before any of them comes round again.
static var _left := {}


static func of(l: Array) -> Variant:
	if l.size() < 2: return l.pick_random()
	var k := "" # by how they end, because what's in the middle can change: "That's $4. In COINS."
	for t: Variant in l: k += str(t).right(9)
	var had: Array = _left.get_or_add(k, [])
	var can := range(l.size()).filter(func(i: int) -> bool: return i not in had)
	if can.is_empty():
		var last: int = had.back()
		had.clear()
		can = range(l.size()).filter(func(i: int) -> bool: return i != last)
	var i: int = can.pick_random()
	had.append(i)
	return l[i]
