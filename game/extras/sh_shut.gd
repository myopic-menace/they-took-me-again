class_name ShShut
extends RefCounted
## Two downtown that he never gets into: the bank, and the comic shop that moved up the hill. Only a front, and a door to knock on.

const BANK := {"c": "c8c0b0", "p": 2, "rc": "6a6a68", "roof": "flat", "tall": 3.4}
const COMICS := {"c": "6a5a8a", "p": 2, "rc": "3a3448", "roof": "flat"}
const FACTS := ["Banks shut at three so that they've got time to count it. If they counted FASTER, we'd all get home for dinner."]


static func build(p: Place, id: String, x: int, z: int) -> void:
	var r := Rect2i(x, z, 10, 8)
	p.ground(x - 1, z + 8, 12, 3, Places.WALK, 13)
	p.spots["sh_" + id] = Vector3(x + 5.5, 0, z + 9.4)
	if id == "bn":
		Closed.building(p, "sh_bn", r, BANK.merged({"windows": [[x + 1, z + 8, 0, 2], [x + 7, z + 8, 0, 2], [x + 10, z + 3, 1, 3]], "doors": [[x + 4, z + 8, 0, "sh_bn_door", {"wide": 2, "name": "First Pudding Savings", "c": "4a3a2a", "verb": "Knock",
			"says": ["\"BANKING HOURS: 10 TO 10:15.\" I got here at 10:16. The blind went DOWN.", "There's a line painted on the sidewalk. \"WAIT HERE.\" I waited. It's a very good LINE.", "It's got a time lock. So does my mother's cookie tin. I respect them both.", "\"YOUR MONEY IS SAFE WITH US.\" I haven't got any in there. So that's one LESS thing."]}]]}))
		p.put("sh_pillars", x + 5.0, z + 8.35, 0, {}, {"free": true})
		p.put("board", x + 5.0, z + 8.62, 0, {"t": "FIRST PUDDING SAVINGS", "y": 3.3, "h": 0.5, "w": 9.0, "c": "4a5a4a", "tc": "e8d8a0", "px": 0.34, "glow": "ffe8b0"}, {"free": true})
	else:
		Closed.building(p, "sh_cm", r, COMICS.merged({"windows": [[x + 1, z + 8, 0, 3], [x + 7, z + 8, 0, 2]], "doors": [[x + 5, z + 8, 0, "sh_cm_door", {"name": "Issue One", "c": "3a3448", "t": "MOVED", "says": ["\"WE'VE MOVED. SEE US AT THE LONGEST BOX, IN UPPER PUDDING.\" It's the same three guys. They've just got a longer BOX.",
			"There's one comic left in the window. The sun's gotten to it. He used to be RED.", "\"ISSUE ONE.\" It shut after issue one. That's what they CALLED it. Nobody can say they weren't warned."]}]]}))
		p.put("board", x + 5.0, z + 8.1, 0, {"t": "ISSUE ONE", "w": 5.0, "c": "4a4458", "tc": "a8a0b0", "px": 0.36}, {"free": true})
