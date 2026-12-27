class_name Places8
## The Pudding Falls Harvest Fair, in a field past the end of the Number 9. Laid out like places.gd.

const DIRT := Color("8a7452")
const CLOTH := Color("b8453a")


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func fair(p: Place) -> void:
	p.size_up("fair", 80, 58, Color("5a6a38"), 6)
	p.tune = "fair"
	p.ground(0, 51, 80, 5, Color("55555c"), 7)
	for q: Array in [[4, 20, 70, 5], [35, 24, 6, 27], [6, 40, 68, 4], [31, 17, 14, 11], [52, 44, 18, 7], [10, 44, 24, 6], [54, 26, 14, 14], [16, 30, 4, 10]]:
		p.ground(q[0], q[1], q[2], q[3], DIRT, 12)
	_gate(p)
	_midway(p)
	_tents(p)
	_spook(p)
	_stage(p)
	_race(p)
	p.spots = {"bus": Vector3(38.0, 0, 49.4), "midway": Vector3(38.0, 0, 23.0), "stage": Vector3(60.4, 0, 45.6), "podium": Vector3(60.4, 0, 42.6), "tent": Vector3(28.6, 0, 35.0), "butter": Vector3(11.0, 0, 36.6), "spook": Vector3(12.0, 0, 18.6), "wheel": Vector3(62.0, 0, 20.4), "track": Vector3(22.0, 0, 42.4), "west": Vector3(6.0, 0, 22.4), "east": Vector3(71.0, 0, 22.4), "carousel": Vector3(56.0, 0, 38.6)}
	p.add_child(Props11.Ride.make("wheel"))
	p.get_child(-1).seat("Vern", 8, -1.0)
	p.get_child(-1).seat("Ruthie", 8, 1.0)
	p.add_child(Props11.Ride.make("carousel"))
	# trees round the edge
	var rng := RandomNumberGenerator.new()
	rng.seed = 88
	for i in 60:
		var at := Vector2(rng.randf_range(1.0, 79.0), rng.randf_range(0.8, 4.4)) if i % 3 else Vector2(1.6 if i % 2 else 78.0, rng.randf_range(4.0, 49.0))
		if at.y > 38.0 and at.y < 46.0:
			continue
		p.put("tree" if i % 4 else "pine", at.x, at.y, 0, {"n": i % 6, "s": rng.randf_range(0.9, 1.2)})


static func _gate(p: Place) -> void:
	p.put("fairgate", 38.0, 47.4, 0, {}, {"free": true})
	p.block(Vector3(34.9, 0, 47.4), Vector3(0.6, 1, 0.6))
	p.block(Vector3(41.1, 0, 47.4), Vector3(0.6, 1, 0.6))
	p.put("stop", 43.4, 50.0, 0, {}, u("fairbus", "Bus stop"))
	p.put("bench", 45.8, 49.8, 0)
	p.put("ticketbooth", 46.6, 46.4, 0, {}, u("fairtickets", "Ticket booth", "\"ADULTS $4. CHILDREN $2. NORBERT: FREE.\" ...Why? What do they want?", {"reach": 1.8}))
	p.put("cornstook", 33.6, 48.0)
	p.put("cornstook", 42.4, 48.0)
	p.put("pumpkins", 43.6, 47.4, 0, {}, u("fairpumpkins", "Pumpkins", "One of them's been carved to look like me. It's got better posture."))
	p.put("bin", 30.0, 49.4)
	for i in 9:
		if absf(5.0 + i * 8.5 - 38.0) > 6.0:
			p.put("rail", 5.0 + i * 8.5, 50.2)
			p.put("rail", 7.0 + i * 8.5, 50.2)
	Places.lampposts(p, 49.6, [14.0, 26.0, 50.0, 66.0])


static func _midway(p: Place) -> void:
	p.put("fairstall", 14.0, 17.6, 0, {"t": "HAT A GNOME", "c": "3a7a5a", "of": "gnomes"}, u("toss", "Hat A Gnome", "Six rings. Five gnomes. \"EVERYONE'S A WINNER.\" Nobody's ever won.", {"reach": 2.0}))
	p.put("hatcrate", 11.8, 19.0, 10, {}, u("hatcrate", "Crate of hats", "A CRATE of fedoras. This is what Heaven's got in the stock room."))
	p.put("fairstall", 20.0, 17.6, 0, {"t": "WIN A FISH", "c": "3a5a9a", "of": "fish"}, u("fishgame", "Win A Fish", "Forty goldfish in forty bowls. They're all looking at the same thing. ...It's me. They're looking at me.", {"reach": 2.0}))
	p.put("weighscale", 26.6, 17.6, 0, {}, u("weighscale", "The scale", "It goes up to \"OOF\"."))
	p.put("sign", 24.6, 17.2, 0, {"t": "I GUESS\nYOUR WEIGHT\nYOUR AGE\nYOUR SECRETS", "w": 1.7, "h": 1.7, "px": 0.26, "y": 0.4, "c": "5a2a5a", "tc": "ffe08a"}, u("guesssign", "Sign", "\"YOUR SECRETS\" is in much smaller letters."))
	p.put("fairstall", 46.6, 17.6, 0, {"t": "TENDER ON A STICK", "c": "a8432e", "of": "sticks"}, u("sticks", "Tender On A Stick", "It's a tender. On a stick. It's got a handle. This is the moon landing. The REAL one.", {"reach": 2.0}))
	p.put("fairstall", 52.0, 17.6, 0, {"t": "CANDY FLOSS", "c": "d87aa8", "of": "floss"}, u("floss", "Candy floss", "It's a cloud. They're selling clouds. ...It's gone. I put it in my mouth, and it's gone.", {"reach": 2.0}))
	p.put("cidertap", 38.0, 21.0, 0, {}, u("cider", "Cider barrel", "It's warm. It's brown. The sign says \"CIDER\". I've decided to believe the sign.", {"reach": 2.1}))
	for x: float in [32.6, 43.6]:
		p.put("picnic", x, 26.4, 0)
	p.put("stringlights", 38.0, 18.0, 0, {"w": 14.0}, {"free": true})
	for x: float in [10.0, 23.0, 50.0]:
		p.put("stringlights", x + 4.0, 19.6, 0, {"w": 12.0}, {"free": true})
	p.put("ferrisbase", 62.0, 13.0, 0, {}, u("ferris", "The Big Wheel", "It hasn't stopped since 2003. There's a man in car six who only wanted a QUICK go.", {"reach": 3.6}))
	p.put("ticketbooth", 55.6, 17.0, 0, {"t": "RIDES"})
	p.put("generator", 68.0, 12.0, 0, {}, u("generator", "Generator", "It runs on cooking oil. The whole wheel smells like onion rings."))
	p.put("carouselbase", 61.0, 32.6, 0, {}, u("carousel", "Merry-go-round", "They're all cows. One of them's a saucer. There's a LINE for the saucer.", {"reach": 4.6}))
	p.put("bench", 54.4, 27.0, 90)
	p.put("bench", 68.6, 33.0, 270)
	p.put("bigpumpkin", 47.0, 30.0, 20, {}, u("bigpumpkin", "The Big Pumpkin", "Nine hundred pounds. First prize, six years running. It's the same pumpkin. Nobody's checked.", {"reach": 2.2}))
	p.put("sign", 49.4, 31.4, 0, {"t": "1ST PRIZE\n(AGAIN)", "w": 1.2, "h": 0.8, "px": 0.22, "y": 0.6, "c": "2a4a8a", "tc": "ffe08a"})
	p.put("fairstall", 71.0, 17.6, 0, {"t": "KNIVES & SOCKS", "c": "6a6a72", "of": "gifts"}, u("knives", "Knives & Socks", "Why both? What happened to the last guy who only bought one?", {"reach": 2.0}))
	p.put("balloons", 34.0, 28.0, 0, {}, {"free": true})
	p.put("balloons", 57.0, 24.6, 60, {}, {"free": true})
	for q: Array in [[8.0, 25.6], [29.0, 25.6], [51.0, 25.6], [71.0, 25.6]]:
		p.put("bin", q[0], q[1])
	Places.lampposts(p, 25.8, [12.0, 25.6, 48.6, 69.0], 180)


static func _tents(p: Place) -> void:
	# where the eating happens
	p.house("eat", 20, 29, 13, 10, {"c": "e0d4b8", "p": 15, "roof": "gable", "rc": "b8453a"})
	p.room("eat", "The Eating Tent", 20, 29, 13, 10, Color("9a8a58"), 12, Color("d8c8a8"), 15)
	p.gap(33, 33, 1, 2)
	p.gap(26, 39, 0, 2)
	p.put("riser", 26.4, 31.2, 0, {"w": 9.0, "d": 2.2})
	p.put("eattable", 26.4, 32.8, 0, {}, u("eattable", "The long table", "Forty tenders a plate. There's a bucket under each chair. The bucket isn't for bones.", {"reach": 2.6}))
	p.put("board", 26.4, 29.1, 0, {"t": "TENDER EATING, 8 PM", "w": 6.4, "y": 2.1, "h": 0.7, "px": 0.4, "c": "8a2f2a", "tc": "ffe08a"}, {"free": true})
	p.put("poster", 21.2, 29.08, 0, {"c": "f0e4c8", "t": "CHAMPION\n2017:\nCARL", "px": 0.17}, u("champ", "Champion's wall", "\"CARL. 61 TENDERS.\" Before him, twenty years of the same name. It's been scratched out. With a star.", {"reach": 1.4}))
	p.put("trophytable", 31.0, 30.2, 0, {}, u("eattrophy", "The Golden Tender", "It's a tender. It's gold. It weighs four pounds. I've never wanted ANYTHING before today."))
	p.put("crumbs", 23.6, 34.4, 30, {}, u("faircrumbs", "Crumbs", "Golden brown. Fresh. Somebody dropped these on purpose.", {"reach": 1.5, "free": true}))
	p.put("hay", 21.2, 36.6)
	for x: float in [23.4, 30.0]:
		p.put("bench", x, 36.6, 180)
	p.put("bulb", 24.0, 34.0, 0, {"lc": "ffd89a", "e": 1.6, "r": 8.0}, {"free": true})
	p.put("bulb", 30.0, 34.0, 0, {"lc": "ffd89a", "e": 1.6, "r": 8.0}, {"free": true})
	# where the butter is
	p.house("butter", 5, 28, 11, 9, {"c": "c8d8dc", "p": 9, "roof": "flat", "rc": "8a9aa0"})
	p.room("butter", "The Butter Room", 5, 28, 11, 9, Color("a8b8bc"), 5, Color("b8ccd4"), 14)
	p.door(11, 37, 0, {"id": "butterdoor", "name": "The Butter Room", "c": "e0c860"})
	p.window(7, 37, 0, 2)
	p.put("board", 11.4, 37.1, 0, {"t": "THE BUTTER ROOM", "w": 5.4, "c": "e0c860", "tc": "5a4010"}, {"free": true})
	p.put("butternorb", 10.4, 30.6, 0, {}, u("butternorb", "Butter sculpture", "It's me. In butter. They've been generous with the chin.", {"reach": 2.0}))
	p.put("buttercow", 6.8, 31.0, 30, {}, u("buttercow", "Butter cow", "Last year's cow. She's been licked."))
	p.put("fridge", 12.2, 28.5, 0, {"c": "d8e0e4"}, u("butterfridge", "Refrigerator", "Two hundred pounds of butter, in beige paper. BEIGE."))
	p.put("counter", 13.8, 28.4, 0)
	p.put("tube", 10.0, 33.0, 0, {"lc": "d8f0ff", "e": 1.8}, {"free": true})


static func _spook(p: Place) -> void:
	p.house("spook", 5, 7, 13, 9, {"c": "4a4058", "p": 17, "roof": "gable", "rc": "2a2634"})
	p.room("spook", "The Parlor Of Fear", 5, 7, 7, 9, Color("4a3a48"), 1, Color("5a4a6a"), 8)
	p.room("spook", "The Other Room Of Fear", 12, 7, 6, 9, Color("3a3440"), 1, Color("4a3a5a"), 8)
	p.door(9, 16, 0, {"id": "spookdoor", "name": "The Haunted House", "c": "6a3a8a"})
	p.gap(12, 12, 1, 1)
	p.window(6, 16, 0)
	p.window(14, 16, 0, 2)
	p.put("board", 9.1, 16.46, 0, {"t": "HAUNTED HOUSE (CLOSED: HAUNTED)", "w": 8.0, "c": "2a1a34", "tc": "8affc8", "px": 0.27}, {"free": true})
	p.put("skeleton", 6.4, 7.6, 0, {}, u("skeleton", "Skeleton", "Plastic. There's a price tag on his hip. He was reduced."))
	p.put("coffin", 10.0, 8.2, 0, {}, u("coffin", "Coffin", "Somebody's put a pillow in it. And a mint. On the pillow."))
	p.put("cobweb", 5.4, 7.2, 0, {}, {"free": true})
	p.put("cobweb", 17.4, 7.2, 90, {}, {"free": true})
	p.put("armchair", 7.0, 12.6, 90, {"c": "5a2a3a"})
	p.put("bed", 15.0, 8.6, 0, {"c": "4a6a5a"}, u("ghostbed", "A neat bed", "It's made. Hospital corners. The towels are folded into a swan.", {"reach": 1.7}))
	p.put("suitcase", 16.9, 11.0, 0, {}, u("suitcase", "Suitcase", "It's got stickers on it. \"I'VE BEEN TO THE MOON (IT'S CLOSED).\""))
	p.put("guestbook", 13.2, 13.6, 0, {}, u("guestbook", "A visitors' book", "\"LOVELY SCREAMING. VERY AUTHENTIC. BREAKFAST WAS A SPIDER. FIVE STARS.\""))
	p.put("bulb", 8.6, 11.6, 0, {"lc": "8affa0", "e": 3.0, "r": 9.0}, {"free": true})
	p.put("bulb", 15.0, 11.6, 0, {"lc": "c08aff", "e": 3.0, "r": 9.0}, {"free": true})


static func _stage(p: Place) -> void:
	p.put("bandstand", 60.4, 40.8, 0, {}, {"free": true})
	p.put("board", 60.4, 39.22, 0, {"t": "PUDDING FALLS HARVEST FAIR", "w": 8.6, "y": 2.4, "h": 0.8, "px": 0.44, "c": "2a4a3a", "tc": "ffe08a"}, {"free": true})
	p.put("podium", 60.4, 41.8, 180, {}, u("fairpodium", "Podium", "There's a mic. It's on. Anybody could say anything.", {"reach": 1.7}))
	for z: float in [46.0, 48.0]:
		for x: float in [55.6, 58.8, 62.0, 65.2]:
			p.put("baleblock", x, z)
	p.put("speaker", 55.4, 41.0, 20)
	p.put("speaker", 65.4, 41.0, -20)
	p.put("stringlights", 60.4, 43.6, 0, {"w": 14.0}, {"free": true})


static func _race(p: Place) -> void:
	p.put("racetrack", 22.0, 46.4, 0, {}, {"free": true})
	p.block(Vector3(22.0, 0, 46.6), Vector3(21.0, 1, 4.2))
	p.put("sign", 11.2, 42.6, 0, {"t": "GOOSE RACING\nNO REFUNDS\nNO BREAD", "w": 2.2, "h": 1.3, "px": 0.28, "y": 0.7, "c": "3a5a7a"}, u("racesign", "Goose racing", "Four geese. Forty yards. One of them's under investigation."))
	p.put("bettingbox", 32.0, 43.4, 0, {}, u("race", "The betting window", "\"MINIMUM BET: ONE SHINY THING.\" ...This is a RACCOON operation.", {"reach": 1.8}))
	p.put("goosepens", 8.4, 46.6, 0, {}, u("goosepens", "Goose pens", "Four little beds. Three of them have locks. On the inside.", {"reach": 2.4}))
	p.put("bench", 16.0, 43.6, 180)
	p.put("bench", 26.0, 43.6, 180)


# ================================================================ the mayor's office
static func office(p: Place) -> void:
	p.size_up("office", 16, 13, Color("1a1a1e"), 0)
	p.sky = false
	p.tint = Color("c8b088")
	p.glow = 0.4
	p.tune = "audit"
	p.house("hall", 2, 2, 12, 9, {"roof": "none", "c": "141210", "p": 0})
	p.room("hall", "The Mayor's Office", 2, 2, 12, 9, Color("6a2a2e"), 15, Color("5a4030"), 1)
	p.put("rug", 8.0, 7.0, 0, {"c": "8a6a2a"})
	p.put("mayordesk", 8.0, 5.0, 0, {}, u("mayordesk", "The mayor's desk", "There's a drawer in it. There's a LOCK on the drawer. There's my whole life in that lock.", {"reach": 2.0}))
	p.put("oldmayors", 4.6, 2.1, 0, {}, u("oldmayors", "Mayors of Pudding Falls", "Eleven of them. The last one's got a price sticker.", {"reach": 1.9}))
	p.put("holemap", 11.4, 2.1, 0, {}, u("holemap", "A map with pins in it", "Pins. STRING. ...Whoever worked in here, I'd have liked them.", {"reach": 1.9}))
	p.put("townflag", 6.0, 3.0, 0, {}, u("townflag", "The town flag", "It's a pudding, falling. It's the only flag that makes you feel hungry."))
	p.put("townflag", 10.0, 3.0, 0, {})
	p.put("bigshelf", 2.6, 5.4, 90, {}, u("lawbooks", "Law books", "\"ORDINANCE 9: PERSONS KNOCKING OVER THE MAYOR.\" It's worn out. It's got a BOOKMARK in it."))
	p.put("armchair", 3.4, 8.6, 60, {"c": "4a5a3a"})
	p.put("plant", 13.2, 9.6)
	p.set_meta("goose", p.put("goosemayor", 5.2, 8.0, 40, {}, u("officegoose", "The other candidate", "He's been here longer than me. He's already got a chair.")))
	p.put("sandwich", 12.6, 5.6, 0, {}, u("oldsandwich", "A sandwich, under glass", "\"MAYOR DOBBS'S LUNCH, 1996. UNCLAIMED.\" It's still got a better crust than me."))
	p.put("lamp", 13.2, 3.0, 0)
	p.put("bulb", 8.0, 6.0, 0, {"lc": "ffd8a0", "e": 1.8, "r": 9.0}, {"free": true})
	p.spots = {"door": Vector3(8.0, 0, 9.4)}
