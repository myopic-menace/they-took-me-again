class_name SvShut
extends RefCounted
## Three that never open, however he knocks: a row of storage units, the other barber, and the station WPUD moved out of. The barber who does cut
## hair is Lyle, up the hill, and the station itself is on WPUD Hill. These are only for walking past.


class Storage:
	const INFO := {"name": "Stow & Go", "sign": "STOW & GO", "wide": 5.0, "never": true, "size": [10, 8], "wall": "c8c0a8", "brick": 9, "trim": "e0803a", "roof": "6a6a70",
		"doors": [[0, 8, 0, "sv_unit1", {"style": "shutter", "wide": 2, "c": "e0803a", "t": "1", "name": "Unit 1", "verb": "Knock", "says": ["Nothing. That's what they'd WANT me to hear."], "answer": ["(Something in there falls over. It takes a long time.)", "(It's still falling over.)", "(It's stopped. It sounds embarrassed.)"], "who": "Unit 1"}],
			[3, 8, 0, "sv_unit2", {"style": "shutter", "wide": 2, "c": "e0803a", "t": "2", "name": "Unit 2", "says": ["\"NON PAYMENT.\" Whoever it was, they left in the middle of being ORGANIZED.", "There's a bit of rug sticking out from under it. It's a good rug. It nearly got AWAY."]}],
			[6, 8, 0, "sv_unit3", {"style": "shutter", "wide": 2, "c": "e0803a", "t": "3", "name": "Unit 3", "verb": "Knock", "says": ["Nobody."], "answer": ["\"Occupied.\"", "\"Still occupied.\"", "\"It's a very nice unit. There's no need to look at it.\""], "who": "Unit 3"}],
			[9, 8, 0, "sv_unit4", {"style": "shutter", "wide": 1, "c": "e0803a", "t": "3½", "name": "Unit 3½", "says": ["Three and a HALF. It's for people who aren't sure they've got enough stuff. Or for one very thin LAMP."]}]]}

	static func inside(p: Place, x: int, z: int) -> void: p.put("bin", x + 10.6, z + 8.6, 0, {}, {"free": true}) # nothing in it, so that it doesn't change where his hats are

	## The other fourteen of them, and room to turn a van round.
	static func yard(p: Place, r: Rect2i) -> void:
		p.ground(r.position.x, r.end.y - 3, r.size.x, 3, Places.ROAD.lightened(0.08), 7)
		p.ground(r.position.x + 11, r.position.y + 2, 4, r.size.y - 5, Places.ROAD.lightened(0.08), 7)
		var at := Rect2i(r.position.x + 15, r.end.y - 11, 32, 8)
		Closed.building(p, "sv_st_more", at, {"c": INFO.wall, "p": INFO.brick, "rc": INFO.roof, "roof": "flat"})
		p.put("sv_units", at.position.x + 16.0, at.end.y + 0.07, 0, {"n": 14, "from": 4}, Services.u("sv_units", "Units 4 to 18", "Four to eighteen. There's no THIRTEEN. They've gone straight from twelve to fourteen, and there's a very thick WALL.", 2.2).merged({"free": true})).set_meta("wall", true)


class Barber:
	const INFO := {"name": "A Little Off The Top", "sign": "A LITTLE OFF THE TOP", "wide": 8.4, "px": 0.33, "never": true, "size": [10, 8], "wall": "b8c8d0", "trim": "a83a3a", "roof": "4a4a54", "windows": [[1, 8, 0, 3], [7, 8, 0, 2]],
		"doors": [[5, 8, 0, "sv_brdoor", {"c": "a83a3a", "name": "The door", "verb": "Knock", "says": ["Snip. Snip snip. Somebody's in there. Somebody's PRACTICING."]}]]}

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("up_barber", x + 0.5, z + 8.5, 0, {}, Services.u("sv_brpole", "Barber's pole", "This one turns the OTHER way. If you stood both of them side by side, you'd get your hair back."))
		p.put("notice", x + 6.6, z + 8.1, 0, {"t": "BACK IN\n10 MINUTES", "w": 0.8, "h": 0.5, "px": 0.12}, Services.u("sv_brnote", "A note", "\"BACK IN 10 MINUTES.\" The tape's gone yellow. The corner's got a spider in it, and she's RAISED a family.", 1.3).merged({"free": true}))


class Radio_:
	const INFO := {"name": "The old WPUD", "sign": "WPUD", "wide": 3.4, "never": true, "size": [10, 8], "wall": "5a4a78", "trim": "3a2a6a", "ink": "ffe08a", "roof": "3a3450", "windows": [[1, 8, 0, 3]],
		"doors": [[5, 8, 0, "sv_radoor", {"c": "3a2a6a", "name": "The door", "verb": "Knock", "says": ["Nobody. The whole station's up the hill. This is where they USED to be. They left the light on."], "answer": ["\"We're not in. Leave a message after the accordion.\"", "\"(Accordion.)\"", "\"(It's still the accordion.)\""], "who": "The Door"}]]}

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sv_onair", x + 7.6, z + 8.1, 0, {}, Services.u("sv_raair", "The light", "\"ON AIR.\" It's a shut office with a light on. So is most of the GOVERNMENT.", 1.6).merged({"free": true}))
		p.put("sv_horn", x + 9.7, z + 8.5, 0, {}, Services.u("sv_rahorn", "A loudspeaker", "It plays the station out into the street, for anybody who's trying to get AWAY from it."))

	## The old mast.
	static func yard(p: Place, r: Rect2i) -> void:
		p.ground(r.position.x + 12, r.position.y - 2, 2, r.size.y, Places.WALK, 13) # the road's behind it
		p.ground(r.position.x + 5, r.end.y - 3, 9, 2, Places.WALK, 13)
		p.put("sv_mast", r.position.x + 17.0, r.position.y + 4.0, 0, {}, Services.u("sv_mast", "The old mast", "They built a taller one on the hill and left this one here. Nobody's told IT. It's still pointing.", 2.4))
		p.put("sv_dish", r.position.x + 14.5, r.end.y - 5.0, 0, {}, Services.u("sv_dish", "A dish", "It's full of leaves. If there was ever a message in there, it's COMPOST."))
