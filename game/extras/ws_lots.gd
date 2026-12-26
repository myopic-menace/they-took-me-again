class_name WsLots
extends RefCounted
## SPOILERS. The auctions at Stor-Mor. When nobody's come back for a unit, Fern sells what's in it. Everybody gets a few
## seconds at the door with a flashlight, and then they bid. The others can be read: how somebody's standing says how much
## further they'll go. Three lots an evening, and a jar of forty five dollars that's his again every time.
##
## There are sixteen units that belonged to somebody, and each has one thing in it that's worth keeping. Those go in Unit
## 4, which used to be Nothing. When he's got them all, the last lot is Unit 1, with Harold in it. His wife's come to bid.
##
## Extras.box("shop"): lot_<id>, lost_<id> (how often somebody else got it), lots (how many evenings), lots_at (when the last was), lots_best, harold_out.

const FACTS := ["Somebody once bought a storage unit for a hundred dollars, and there was a SUBMARINE in it. It was a car. It was a car that was a submarine."]
const JAR := 45
const REST := 150.0 # seconds of play till there are more units to sell
## who: whose it was, says Fern. in: what it looks like in the dark, what it is, and what somebody would give him for it.
## keep: the thing that isn't for sale. two: there's two of something, and the Petersons are fond of that.
const LOTS := [
	{"id": "clown", "who": "A clown. He retired. He didn't tell the car.", "in": [["Big shoes", "Shoes. Size thirty one. The left one honks", 9], ["A suitcase", "It's full of a smaller suitcase", 3], ["Something striped", "A tent, for one. It's a very SAD size for a tent", 12], ["A bucket", "Confetti. He'd counted it", 2]], "keep": ["A flower that squirts", "It doesn't squirt. It thinks about it. It's the THREAT that's funny."]},
	{"id": "twin", "two": true, "who": "Twins. They fell out. They each stopped paying the other half.", "in": [["Two lamps", "Two lamps. One switch", 11], ["Two boxes", "One jigsaw. Half in each. They've each kept the sky", 6], ["Two chairs", "They're facing away from each other. You can turn them around. It takes both", 13], ["Bowling balls", "They've all got two sets of holes. They shared", 8]], "keep": ["Half a sandwich", "It's been cut very fairly. Neither of them would eat first."]},
	{"id": "map", "who": "A cartographer. He couldn't find his way back.", "in": [["Long tubes", "Maps. They're all of the parking lot. They're VERY good", 10], ["A globe", "It's got a town on it that isn't there. It's circled. \"LUNCH.\"", 14], ["A desk", "Every drawer's got a little sign with the distance to the next one", 9], ["A sack", "Pins. Loose. I found them with my hand", 1]], "keep": ["A compass that points at soup", "I've tested it twice. I've had two soups."]},
	{"id": "band", "who": "A one man band. The man left.", "in": [["A drum", "It's got a hole in it, the shape of an elbow", 5], ["A shiny thing", "A trumpet. Somebody's grown a fern in it. It's a GOOD fern", 12], ["A black case", "It's lunch. It's from a tour", 0], ["An accordion", "It all goes on at once. I've got it on. I can't get it off", 9]], "keep": ["The knee cymbals", "You can't sneak in them. You can't do ANYTHING in them, and still be sad."]},
	{"id": "tax", "who": "An accountant. He's not dead. He's just finished.", "in": [["Boxes, stacked", "Receipts, from 1971 to me. The last one's for this padlock", 2], ["A machine", "An adding machine. It only goes up", 15], ["A plant", "It's plastic. He claimed for the water", 4], ["Coats", "There's a ten in one of the pockets. There's a note on it. \"DECLARE THIS.\"", 10]], "keep": ["A very small trophy", "\"BEST AT TAX.\" It's from his mom. It's got a receipt with it."]},
	{"id": "sea", "who": "A sea captain. We're eight hundred miles from the sea. He was very lost.", "in": [["A wheel", "It's off a ship. He'd been steering the unit", 18], ["A barrel", "Rainwater. It's labeled by year", 3], ["Rope", "It's all one knot. I'm not touching it. It's LOAD BEARING", 5], ["A trunk", "Hats! Eleven hats! They've all got \"CAPTAIN\" on, in case", 13]], "keep": ["A bottle with a ship in it", "There's a tiny man on the deck. He's looking out. He's as confused as I am."]},
	{"id": "diet", "who": "A lady who was starting on Monday.", "in": [["Something with a belt", "A treadmill. It's done a quarter of a mile", 10], ["Weights", "They're papier mache. She fooled somebody", 1], ["A stack of books", "\"The Cabbage Way.\" All five volumes. The last one's an apology", 4], ["A cold box", "A freezer. It's plugged in. It's all tenders. Jackpot. JACKPOT", 21]], "keep": ["A scale that says \"FINE\"", "That's all it says. It's the best scale in the world."]},
	{"id": "magic", "who": "A magician. His last trick was the rent.", "in": [["A tall box", "Half a lady's. The other half's in a unit in Cleveland", 14], ["A crate", "There's a dove in it. There's a dove in everything", 3], ["A table", "It's got a false top. And a false bottom. It's all edge", 8], ["A hat", "I put my hand in. Something shook it. It was very polite", 12]], "keep": ["The other end of the scarf", "I've been pulling it for ten minutes. I'm going to need Unit 4 and Unit 5."]},
	{"id": "news", "who": "The man who wrote the horoscopes. He said he'd be back in March.", "in": [["A typewriter", "It only types \"MAYBE\"", 13], ["A telescope", "It's pointed at the wall. He could see everything he needed", 11], ["Newspapers", "Tomorrow's! ...No. They're just very OLD tomorrows", 2], ["A cat", "It's china. It moved. It's china", 7]], "keep": ["Next week's horoscope", "\"YOU WILL BID ELEVEN DOLLARS ON A BOX.\" I bid TWELVE. Nobody tells ME."]},
	{"id": "sci", "who": "A science teacher. The school said it was him or the volcano.", "in": [["A mountain", "It's the volcano. It's a good one. I've been told not to say the word \"vinegar\" near it", 14], ["Jars", "Things in jars. One of them's jam. I found out which", 6], ["A skeleton", "He's called Herman. He's got a hall pass", 16], ["A box of wires", "It's a potato. It's got a light on it. It's STILL GOING", 5]], "keep": ["Herman's tie", "He wore it to parent teacher night. He was the only one who listened."]},
	{"id": "love", "who": "Somebody who was going to propose. He was waiting for the right moment.", "in": [["Candles", "A hundred. He'd put them in the shape of a heart. It could also be a kidney", 5], ["Records", "It's one song. It's one song, thirty times, in case", 12], ["A tuxedo", "It's still pinned. He was never the right SIZE for it", 11], ["A big card", "\"WILL YOU\" and then he ran out of card", 1]], "keep": ["A speech, eleven pages", "Page one just says \"HELLO\". It's crossed out. It says \"HI\"."]},
	{"id": "golf", "two": true, "who": "Two dentists. They said it was a tax thing.", "in": [["Two bags", "Golf clubs. Two sets. They've never been outside", 17], ["A big chair", "It goes back. It goes back a lot further. I've had to sit and think, on the floor", 15], ["A chest", "Teeth. It's teeth. Why's it all teeth", 0], ["A little cart", "It's got two horns. One each", 12]], "keep": ["A mold of my own teeth", "It's got my NAME on it. I've never been to a dentist. That's not how I want to be remembered."]},
	{"id": "xmas", "who": "The town's Christmas things. The town forgot which unit.", "in": [["A little tree", "It's the top. The bottom's still at the mall", 6], ["A reindeer", "There's a lamp in him. He's got one good side", 13], ["Boxes, wrapped", "They're empty. They're for show. I opened all of them, to be sure", 1], ["A station wagon", "It's the SLEIGH. It's got a bell on it, and eleven parking tickets", 19]], "keep": ["The good star", "They've been using a colander since 2006. ...I'll tell them. In November. LATE November."]},
	{"id": "spy", "who": "I can't say. He said if anybody asked, it was a boat.", "in": [["A tarp", "It's a boat", 16], ["A briefcase", "Another tarp", 2], ["Three phones", "They're all connected to each other. He just wanted to chat", 9], ["A mirror", "I can see me. He can see me. I can't see him", 8]], "keep": ["A false mustache", "It's better than my real one. I'm not going to think about that."]},
	{"id": "bird", "who": "A lady who fed the birds. The birds have been paying.", "in": [["A little house", "It's empty. There's a note. \"WENT OUT. BACK LATER. (TWEET.)\"", 9], ["Sacks", "Birdseed. It's good. I mean it LOOKS good", 7], ["A bath", "It's a very little bath. It's got a very little mat", 10], ["A painting", "It's a pigeon, on a horse. He's won something", 15]], "keep": ["Eleven dollars, in seed", "It's in an envelope. It says \"RENT\". It's got a beak mark."]},
	{"id": "nap", "who": "A sleep scientist. He's not late. He's thorough.", "in": [["A mattress", "It's had one careful owner. He's drawn around himself", 11], ["Clocks", "They're all set to bedtime. In different countries", 12], ["The rain machine", "It makes the sound of rain. It leaks", 10], ["Pillows", "They're numbered. Seven's missing. Seven was the one", 6]], "keep": ["A jar labeled \"FIVE MORE MINUTES\"", "I'm not opening it. I'm saving it. It's for an emergency."]}]
## What each of them looks like, in the dark.
const SHAPES := {"Big shoes": "hm_shoes", "A suitcase": "suitcase", "Something striped": "tent", "A bucket": "mopbucket", "Two lamps": "lamp", "Two boxes": "boxes", "Two chairs": "chair", "Bowling balls": "ballrack",
	"Long tubes": "pipes", "A globe": "globe", "A desk": "desk", "A sack": "sack", "A drum": "drumkit", "A shiny thing": "trophycup", "A black case": "ws_case", "An accordion": "accordion",
	"Boxes, stacked": "boxes", "A machine": "copier", "A plant": "plant", "Coats": "coatrack", "A wheel": "valve", "A barrel": "bin", "Rope": "t_cable", "A trunk": "crate",
	"Something with a belt": "treadmill", "Weights": "ws_weights", "A stack of books": "rs_books", "A cold box": "icebox", "A tall box": "locker", "A crate": "crate", "A table": "table", "A hat": "hatstand",
	"A typewriter": "jd_steno", "A telescope": "scope", "Newspapers": "hm_mail", "A cat": "cat", "A mountain": "summit", "Jars": "ws_jars", "A skeleton": "skeleton", "A box of wires": "radio",
	"Candles": "ws_candles", "Records": "recordshelf", "A tuxedo": "mannequin", "A big card": "ws_card", "Two bags": "clubrack", "A big chair": "hp_seat", "A chest": "dresser", "A little cart": "ballcart",
	"A little tree": "xmas", "A reindeer": "antlercow", "Boxes, wrapped": "present", "A station wagon": "wagon", "A tarp": "ws_tarp", "A briefcase": "ws_case", "Three phones": "redphone", "A mirror": "hp_mirror",
	"A little house": "doghouse", "Sacks": "dc_sacks", "A bath": "birdbath", "A painting": "picture", "A mattress": "showbed", "Clocks": "clock", "The rain machine": "generator", "Pillows": "beanbag"}
## When every one of those has gone, there's still always something nobody's come back for.
const ODDS := ["A dentist, but for horses.", "He said \"one night\". It was a long time ago.", "It's in the name of \"Mr. Smith\". They all are.", "She said, \"If I'm not back by Tuesday, it's theirs.\" It's Tuesday.", "He paid in soup. We ran out of bowls.", "We don't know. There's just been a light under the door."]
const RIVALS := {
	"Harold": {"up": ["He's got his wallet out. It's got one thing in it.", "He's sitting up straight."], "low": ["He's thinking about his gutters.", "He's put his eleven dollars away."]},
	"A Third Peterson": {"up": ["He's straightened his tie. All three of them would've.", "He's looking for a second one."], "low": ["He's checking whose day it is.", "He's looking at the exit. So are his brothers."]},
	"Deb, from Route 9": {"up": ["She's chewing slowly.", "She's got her thumbs in her belt.", "She hasn't blinked."], "low": ["She's stopped chewing.", "She's looked at her truck.", "She's tapping her boot."]}}


static func at(k: String) -> int:
	return Workshop.at(k)


static func won() -> int:
	return LOTS.filter(func(q: Dictionary) -> bool: return at("lot_" + q.id) > 0).size()


static func due() -> bool:
	return at("part_key") > 0 and (at("lots") == 0 or G.seconds - float(Extras.box("shop").get("lots_at", -1000.0)) > REST)


static func medal_won() -> bool:
	return won() == LOTS.size()


static func set_up(p: Place) -> void:
	if at("part_key") > 0 and not p.things.has("ws_lots"):
		p.put("notice", 10.3, 11.08, 0, {"t": "AUCTION\nTONIGHT\n(BRING A BOX)", "w": 0.9, "h": 0.8, "px": 0.14, "c": "f0d878"}, {"id": "ws_lots", "name": "A notice", "free": true, "reach": 1.8})
	if p.things.has("ws_kept"): p.remove("ws_kept")
	if won() > 0: p.put("ws_kept", 20.6, 3.8, 0, {"n": won()}, {"id": "ws_kept", "name": "What used to be Nothing", "reach": 1.9})
	if at("harold_out") > 0:
		p.drop("Harold, Unit 1")
		if at("harold_out") == 1: p.person("Harold", 9.8, 18.0, 0)
		if at("harold_out") == 1: p.person("Maureen", 10.8, 18.0, 0)


static func kept(s: Story) -> void:
	await s.g.play(Shelf.new({"page": true}))


## Three lots, this evening. The ones that belonged to somebody come first.
static func tonight() -> Array:
	var l: Array = LOTS.filter(func(q: Dictionary) -> bool: return at("lot_" + q.id) == 0)
	l.shuffle()
	l = l.slice(0, 3)
	while l.size() < 3:
		var all: Array = []
		for q: Dictionary in LOTS: all += q.in
		all.shuffle()
		l.append({"id": "", "who": Fresh.of(ODDS), "in": all.slice(0, 4), "keep": []})
	return l


static func notice(s: Story) -> void:
	var g := s.g
	if won() == LOTS.size() and at("harold_out") == 0:
		await _harold(s)
		return
	if not due():
		g.bark("\"NEXT AUCTION: LATER.\" Fern's got to wait for some more people to not come back.")
		return
	if at("lots") == 0:
		await Workshop.say(s, [["Fern, front desk", "It's when nobody's come back. We open the door, everybody has a look, and then they say numbers."], ["Norb", "What's in them?"], ["Fern, front desk", "Somebody's whole life. Or a mop."], ["Norb", "And I just get to KEEP it?"], ["Fern, front desk", "If you say the biggest number. It's a very simple business."],
			["Norb", "I've got a jar. There's forty five dollars in it. It's for a new antenna."], ["Fern, front desk", "Watch the others. They've all got a face they make, just before they stop."]])
	Workshop.put("lots", at("lots") + 1)
	Extras.box("shop")["lots_at"] = G.seconds
	var m := Auction.new({"lots": tonight()})
	await g.play(m)
	var made := int(Extras.box("shop").get("lots_made", 0))
	var got: Array = Extras.box("shop").get("lots_got", [])
	var best := at("lots_best")
	Workshop.put("lots_best", maxi(best, made))
	Traits.learn("rummage", 0.6)
	G.points += clampi(made / 8, 0, 4) + got.size()
	G.nerve = minf(1.0, G.nerve + 0.3)
	Sound.play("win" if made > 0 else "bonk")
	g.ui.toast("The jar: %s$%d tonight" % ["+" if made >= 0 else "-", absi(made)], ("That's my best evening yet." if made > best and best > 0 else "I'm in the STORAGE GAME now." if made > 0 else "I'm in the storage game. I'm at the bottom of it."), UI.GREEN if made > 0 else UI.AMBER)
	if not got.is_empty(): g.ui.toast("For Unit 4: " + " and ".join(got), "%d of %d" % [won(), LOTS.size()], UI.AMBER)
	if won() == LOTS.size(): g.ui.toast("One more lot", "Fern's put up another notice. She's not looking at anybody.", UI.AMBER)
	set_up(g.place)
	G.save()


## Lot seventeen.
static func _harold(s: Story) -> void:
	var g := s.g
	await Workshop.say(s, [["Fern, front desk", "Last lot. Unit 1. One armchair, one lamp, one television, no plug. One Harold."], ["Norb", "You can't SELL him!"], ["Fern, front desk", "He's a month behind. It's in the terms. He signed them."], ["Harold, Unit 1", "I did. It's all quite fair. I'm in good condition."],
		["Norb", "I'll buy him. I'm buying him. ELEVEN DOLLARS."], ["Maureen", "Twelve."], ["Norb", "..."], ["Norb", "Who said that?"], ["Harold, Unit 1", "That's my wife."]])
	g.place.person("Maureen", 9.4, 13.6, 270)
	var n := 12
	while true:
		var i := await Workshop.choose(s, ["Bid thirteen." if n == 12 else "Bid %d." % (n + 1), "Look at her."])
		if i == 1: break
		n += 2
		await Workshop.say(s, [["Norb", "%d!" % (n - 1)], ["Maureen", "%d." % n]] + ([["Norb", "She's not even LOOKING at me."]] if n == 14 else [["Fern, front desk", "He only cost him eleven."]] if n == 16 else []))
		if n >= 18: break
	await Workshop.say(s, [["Norb", "She's got a purse. It's got a tissue in it, and a bus ticket. And some ones. She's got them all out, on the counter. She's been counting them."], ["Norb", "It's a RETURN ticket. It's for two."], ["Norb", "..."]])
	await Workshop.choose(s, ["Put the paddle down."])
	await Workshop.say(s, [["Norb", "Too rich for me."], ["Fern, front desk", "Going once. Going twice. Sold, to the lady in the good coat."], [null, "stamp"], ["Harold, Unit 1", "Are the floors done?"], ["Maureen", "They were done in October, Harold."], ["Harold, Unit 1", "Which October?"], ["Maureen", "I liked bringing the soup. I didn't know how to stop."], ["Harold, Unit 1", "...I liked the soup."],
		["Maureen", "Well, come and see the floors."], ["Norb", "He's insured. Up to four hundred dollars. I just thought you should know."]])
	Workshop.put("harold_out")
	G.cred += 3
	G.points += 8
	Sound.play("win")
	await g.ui.fade(1.0, 0.4)
	g.place.drop("Harold, Unit 1")
	g.place.drop("Maureen")
	set_up(g.place)
	await g.ui.fade(0.0, 0.6)
	g.ui.toast("SOLD: Harold", "He's outside. He's looking at the sky. He says it's got bigger.", UI.GREEN)
	G.save()


static func chat_with(s: Story, who: String) -> bool:
	if who == "Harold": await Workshop.say(s, [[["Harold", "We come back on Sundays. For the soup. She says it tastes better here."], ["Norb", "It's the concrete."]], [["Harold", "They're lovely floors. I've been sliding."]], [["Harold", "I looked at the gutters."], ["Norb", "And?"], ["Harold", "They were only gutters."]]][Workshop._next("harold_o", 3)])
	elif who == "Maureen": await Workshop.say(s, [[["Maureen", "He talks in his sleep now. He tells me the opening hours."]], [["Maureen", "You could've gone to nineteen."], ["Norb", "I had thirty four left."], ["Maureen", "I know, dear. I had eighteen."]], [["Maureen", "I've put a little number on our front door. He likes a number."]]][Workshop._next("maureen", 3)])
	else: return false
	return true


# ================================================================ the auction

class Auction extends Mini:
	## Look, then bid, then see what it was.
	var n := 0 # which lot
	var part := "in" # in, look, bid, out, sum
	var jar := WsLots.JAR
	var worth := 0
	var clock := 0.0
	var beam := Vector2(440, 260)
	var price := 0
	var high := "" # who's got the highest bid
	var limit := {}
	var gone := {}
	var wait := 0.0
	var going := 0 # going once, going twice
	var patter := ""
	var got: Array = []
	var log_: Array = [] # a line for each lot, for the end
	var order: Array = [0, 1, 2, 3]
	var kick := 0.0

	func begin() -> void:
		_open()
		match int(o.get("at", 0)): # for the pictures
			1:
				_look()
				beam = _spot(1)
			2:
				_bids()
				_bid("Deb, from Route 9", 14)
				gone["Harold"] = true
				wait = 60.0
			3:
				_bid("Norb", 21)
				_sold()
				clock = 9.0
			4:
				_bid("Norb", 21)
				_sold()
				n = 2
				_on()

	func lot() -> Dictionary:
		return o.lots[n]

	func value() -> int:
		return lot().in.reduce(func(a: int, q: Array) -> int: return a + int(q[2]), 0)

	func _open() -> void:
		part = "in"
		clock = 0.0
		order.shuffle()
		price = 0
		high = ""
		going = 0
		gone = {}
		var hard := Settings.by(0.82, 1.0) * pow(0.85, WsLots.at("lost_" + lot().id)) # it's been up before. They've seen it
		limit = {"Harold": 11, "A Third Peterson": roundi(value() * (randf_range(1.0, 1.3) if lot().has("two") else randf_range(0.25, 0.6)) * hard), "Deb, from Route 9": roundi(value() * randf_range(0.45, 0.95) * hard)}

	func _look() -> void:
		part = "look"
		_fill()
		clock = Settings.by(11.0, 7.5)
		beam = Vector2(60, 200)
		Sound.play("door")

	func _bids() -> void:
		part = "bid"
		patter = "Who'll start me at one dollar?"
		wait = 1.4
		clock = 0.0

	func auto() -> void: # looks at what it's worth, and bids up to a bit less
		match part:
			"in": _look()
			"look": _bids()
			"bid":
				if high != "Norb" and price + 1 <= mini(jar, roundi(value() * 0.8)): _bid("Norb", 1)
			"out", "sum": _on()

	func step(dt: float) -> void:
		if ended: return
		if robot: dt *= 8.0
		clock += dt * (-1.0 if part == "look" else 1.0)
		kick = maxf(0.0, kick - dt * 3.0)
		if part == "look":
			beam = (beam + Controls.stick() * 520.0 * dt).clamp(Vector2(20, 90), Vector2(860, 470))
			if clock <= 0.0:
				Sound.play("slam")
				_bids()
		elif part == "bid":
			wait -= dt
			if wait <= 0.0: _next_bid()

	func _next_bid() -> void:
		var l: Array = []
		for who: String in limit:
			if gone.has(who) or who == high: continue
			if price + 1 > int(limit[who]):
				gone[who] = true
				continue
			l.append(who)
		if not l.is_empty() and going < 2:
			var who: String = l.pick_random()
			var room := int(limit[who]) - price
			_bid(who, 1 if room < 6 or randf() < 0.6 else randi_range(2, 4))
			return
		if high == "" and going == 0:
			patter = "Nobody? Not one dollar? It's got a DOOR on it."
		going += 1
		wait = Settings.by(1.7, 1.3)
		if going == 1: patter = "Going once. %s" % ("" if high == "" else "To %s, at %d." % ["the man in the hat" if high == "Norb" else high, price])
		elif going == 2: patter = "Going twice..."
		else: _sold()

	func _bid(who: String, more: int) -> void:
		price += more
		high = who
		going = 0
		kick = 1.0
		wait = randf_range(1.0, 1.9)
		if price == 1: patter = "One dollar. That's one more than nothing."
		else: patter = Fresh.of(["%d! I've got %d.", "%d. Do I hear %d? I just did.", "%d dollars. That's %d more than nothing."]) % [price, price]
		Sound.play("item" if who == "Norb" else "tick", -4.0, 1.0 + price * 0.012)

	func _sold() -> void:
		part = "out"
		clock = 0.0
		Sound.play("stamp")
		if high == "Norb":
			jar -= price
			worth += value()
			log_.append([lot().who, "-$%d, +$%d" % [price, value()], value() >= price])
			if lot().id != "":
				Workshop.put("lot_" + lot().id)
				got.append(str(lot().keep[0]))
			Sound.play("win" if value() >= price else "bonk", -4.0)
		else:
			if lot().id != "": Workshop.put("lost_" + lot().id, WsLots.at("lost_" + lot().id) + 1)
			log_.append([lot().who, "%s, $%d" % [high if high != "" else "nobody", price], false])

	func _on() -> void:
		if part == "sum":
			Extras.box("shop")["lots_made"] = jar + worth - WsLots.JAR
			Extras.box("shop")["lots_got"] = got
			end(1.0)
		elif n + 1 < o.lots.size():
			n += 1
			_open()
		else:
			part = "sum"
			clock = 0.0
			Sound.play("paper")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if part == "look" and e is InputEventMouseMotion:
			beam = (mouse_at(e) - area.position).clamp(Vector2(20, 90), Vector2(860, 470))
			return
		if part == "bid":
			var more := 5 if e.is_action_pressed("g_right") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT else 1 if Mini.pressed(e) else 0
			if more > 0 and high != "Norb":
				if price + more <= jar: _bid("Norb", more)
				else:
					patter = "You've got %s, hon. I can see it from here. It's in a jar." % Kit.count(jar, "dollar")
					Sound.play("bonk", -8.0)
			elif e.is_action_pressed("g_back") and high != "Norb": # he's out. No need to hang about
				wait = 0.0
			else: return
		elif Mini.pressed(e):
			if clock < 0.4 and part != "look": return
			match part:
				"in": _look()
				"look": _bids()
				_: _on()
		else: return
		get_viewport().set_input_as_handled()

	# ---- how it looks
	var door: Scenery
	var view: SubViewport
	var lamp: SpotLight3D
	var things: Node3D

	func _room() -> void:
		view = SubViewport.new()
		view.size = Vector2i(420, 195)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.fov = 34.0
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1002.0, 6.6), Vector3(0, 1000.95, 0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color.BLACK
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("6a7aa0")
		we.environment.ambient_light_energy = 0.09
		view.add_child(we)
		var room := Kit.prop("ws_unitroom", {})
		room.position.y = 1000.0
		view.add_child(room)
		lamp = SpotLight3D.new()
		lamp.position = Vector3(0, 1002.0, 6.2)
		lamp.spot_range = 14.0
		lamp.spot_angle = 9.5
		lamp.spot_attenuation = 0.4
		lamp.light_color = Color("ffe8b8")
		lamp.light_energy = 6.5
		lamp.shadow_enabled = true
		view.add_child(lamp)
		things = Node3D.new()
		things.position.y = 1000.0
		view.add_child(things)

	func _fill() -> void:
		if view == null: _room()
		for c in things.get_children(): c.free()
		for i in 4:
			var q: Array = lot().in[order[i]]
			var b := Kit.prop(WsLots.SHAPES[q[0]], {})
			var box := AABB()
			for m: Node in b.find_children("*", "MeshInstance3D", true, false) + ([b] if b is MeshInstance3D else []):
				var a: AABB = m.mesh.get_aabb() if m.mesh else AABB()
				box = a if box.size == Vector3.ZERO else box.merge(a)
			var k := minf(1.25 / maxf(box.size.x, 0.05), 1.55 / maxf(box.size.y, 0.05))
			k = clampf(k, 0.2, 3.0)
			b.scale = Vector3.ONE * k
			b.position = Vector3(-2.2 + i * 1.47, 0, -0.5 + 0.35 * (i % 2)) - Vector3(box.get_center().x, box.position.y, box.get_center().z) * k
			things.add_child(b)
			if (q[0] as String).begins_with("Two "):
				var twin := b.duplicate() as Node3D
				things.add_child(twin)
				for j in 2:
					var it: Node3D = [b, twin][j]
					it.position += Vector3(-0.32 + j * 0.64, 0, -0.35 * j)
					it.scale *= 0.7

	func _spot(i: int) -> Vector2: # where it is on the panel
		var cam: Camera3D = view.get_child(0)
		var p := cam.unproject_position(Vector3(-2.2 + i * 1.47, 1000.6, -0.5 + 0.35 * (i % 2)))
		return Vector2(20, 90) + p * 2.0

	func _unit() -> void:
		var a := area.position
		var cam: Camera3D = view.get_child(0)
		var at_ := (beam - Vector2(20, 90)) / 2.0
		lamp.look_at(cam.project_position(at_, 7.0))
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), Rect2(a + Vector2(20, 90), Vector2(840, 390)), false)
		for i in 4:
			var c := _spot(i)
			var near_ := clampf(1.7 - (beam - c).length() / 90.0, 0.0, 1.0)
			if near_ <= 0.3: continue
			var w: String = lot().in[order[i]][0]
			var wide := Kit.ui.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x + 20.0
			var y := 452.0
			draw_rect(Rect2(a + Vector2(c.x - wide / 2, y - 22), Vector2(wide, 30)), Color(0, 0, 0, 0.75 * near_))
			middle(a + Vector2(c.x, y), w, 21, Color(1, 0.95, 0.75, near_))

	func _draw() -> void:
		var a := area.position
		frame("LOT %d OF %d" % [n + 1, o.lots.size()] if part != "sum" else "THE JAR", {"in": "%s: up with the door" % Controls.key("use"), "look": "Point the flashlight. %s: seen enough" % Controls.key("use"), "bid": "%s: a dollar more     right: five more     %s: let it go" % [Controls.key("use"), Controls.key("back")], "out": "%s: next" % Controls.key("use"), "sum": "%s: take the jar home" % Controls.key("use")}[part])
		if part != "sum": text(a + Vector2(480, 40), "Jar: $%d" % jar, 26, UI.AMBER, Kit.bold)
		match part:
			"in":
				if door == null:
					door = Scenery.new(self, Vector2(840, 312), 262)
					door.wall(Color("c8c4b8"), 13).ground(Color("8a8a90"), 13)
					for x: float in [-60.0, 420.0, 900.0]:
						door.m.box(door.wall_at(x, 140, 0.04), Vector3(5.9, 3.35, 0.08), Color("8a5030"))
						for y in 13: door.m.at(door.wall_at(x, 32 + y * 18.5, 0.1), Vector3(0, 0, 90)).cyl(Vector3(0, -2.8, 0), 0.12, 0.12, 5.6, Color("e0803a"), 0, 0, 10).at()
						door.m.soft(door.wall_at(x, 244, 0.26), Vector3(0.6, 0.12, 0.08), 0.03, Color("3a3a3a"))
					for x: float in [180.0, 660.0]: door.m.box(door.wall_at(x, 130, 0.12), Vector3(0.36, 3.6, 0.24), Color("a8a498"), 13)
				door.show(self, a + Vector2(20, 126))
				middle(a + Vector2(440, 100), "\"%s\"" % lot().who, 23, UI.TEXT)
				middle(a + Vector2(440, 462), "Everybody gets one look. Nobody goes in.", 21, UI.DIM)
			"look":
				_unit()
				bar(a + Vector2(240, 66), 400.0, clock / Settings.by(11.0, 7.5), UI.AMBER)
			"bid":
				middle(a + Vector2(440, 122), patter, 25, UI.AMBER, Kit.bold)
				middle(a + Vector2(440, 212), "$%d" % price, 74 + int(kick * 18.0), UI.GREEN if high == "Norb" else UI.TEXT, Kit.bold)
				middle(a + Vector2(440, 246), "Nobody yet" if high == "" else "That's MINE" if high == "Norb" else high, 22, UI.GREEN if high == "Norb" else UI.DIM)
				var i := 0
				for who: String in limit:
					var r := Rect2(a + Vector2(24 + i * 282, 280), Vector2(268, 136))
					var out: bool = gone.has(who)
					draw_rect(r, Color("20282c") if who == high else Color("181a1e"))
					draw_rect(r, UI.AMBER if who == high else UI.LINE, false, 2.0)
					text(r.position + Vector2(14, 32), who, 21, UI.LINE if out else UI.TEXT, Kit.bold)
					var room := (int(limit[who]) - price) / maxf(1.0, float(limit[who]))
					var l: Array = WsLots.RIVALS[who]["up" if room > 0.3 else "low"]
					draw_multiline_string(Kit.hand, r.position + Vector2(14, 64), "Out." if out else l[(n + who.length()) % l.size()], HORIZONTAL_ALIGNMENT_LEFT, 240, fit(Kit.hand, l[(n + who.length()) % l.size()], 20, 240, 84), -1, UI.LINE if out else Color("ffd9a0") if room <= 0.3 else UI.DIM)
					i += 1
				middle(a + Vector2(440, 458), "I saw: " + ", ".join(lot().in.map(func(q: Array) -> String: return str(q[0]).to_lower())) + ".", 19, UI.DIM)
			"out":
				var mine := high == "Norb"
				middle(a + Vector2(440, 84), "SOLD! To the man in the hat, for $%d." % price if mine else "Sold to %s, for $%d." % [high, price] if high != "" else "Nobody wanted it. Fern's shut the door again.", 26, UI.GREEN if mine else UI.TEXT, Kit.bold)
				if not mine:
					middle(a + Vector2(440, 250), "I'll never know." if high != "" else "It's just going to sit there.", 23, UI.DIM)
					middle(a + Vector2(440, 290), "(It'll be back. Things come back to Stor-Mor.)" if lot().id != "" else "", 19, UI.DIM)
				else:
					for i in 4:
						if clock < 0.4 + i * 0.5 and not robot: break
						var q: Array = lot().in[order[i]]
						text(a + Vector2(40, 136 + i * 58), q[0], 21, UI.AMBER, Kit.bold)
						draw_multiline_string(Kit.ui, a + Vector2(250, 136 + i * 58), str(q[1]) + ".", HORIZONTAL_ALIGNMENT_LEFT, 510, 20, -1, UI.TEXT)
						text(a + Vector2(790, 136 + i * 58), "$%d" % int(q[2]), 24, UI.GREEN if int(q[2]) > 5 else UI.DIM, Kit.bold)
					if clock > 2.6 or robot:
						text(a + Vector2(40, 384), "Worth $%d. Paid $%d." % [value(), price], 24, UI.GREEN if value() >= price else Color("ff8a6a"), Kit.bold)
						if lot().id != "":
							text(a + Vector2(40, 424), "NOT FOR SALE: %s" % lot().keep[0], 22, Color("ffd9a0"), Kit.bold)
							draw_multiline_string(Kit.hand, a + Vector2(40, 454), lot().keep[1], HORIZONTAL_ALIGNMENT_LEFT, 800, 21, -1, UI.TEXT)
			"sum":
				for i in log_.size():
					draw_multiline_string(Kit.hand, a + Vector2(60, 110 + i * 66), "%d. %s" % [i + 1, log_[i][0]], HORIZONTAL_ALIGNMENT_LEFT, 540, 21, -1, UI.TEXT)
					text(a + Vector2(620, 110 + i * 66), log_[i][1], 21, UI.GREEN if log_[i][2] else UI.DIM)
				draw_line(a + Vector2(60, 316), a + Vector2(820, 316), UI.LINE, 2.0)
				var made := jar + worth - WsLots.JAR
				middle(a + Vector2(440, 380), "%s$%d" % ["+" if made >= 0 else "-", absi(made)], 60, UI.GREEN if made > 0 else Color("ff8a6a") if made < 0 else UI.TEXT, Kit.bold)
				middle(a + Vector2(440, 430), "In the jar. It's for an antenna." if made > 0 else "I didn't lose it. I STORED it." if made < 0 else "I've got exactly what I came with. That's a very quiet kind of winning.", 21, UI.DIM)


class Shelf extends Workshop.Paper:
	## Unit 4. It was Nothing. All of it on the left and right, and what he thinks of one of them underneath.
	var n := 0

	func _at(i: int) -> Rect2:
		return Rect2(area.position + Vector2(24 + i % 2 * 420, 44 + i / 2 * 46), Vector2(412, 42))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var all := WsLots.LOTS.size()
		if e.is_action_pressed("g_right") or e.is_action_pressed("g_left"): n ^= 1
		elif e.is_action_pressed("g_down", true): n = (n + 2) % all
		elif e.is_action_pressed("g_up", true): n = (n + all - 2) % all
		elif e is InputEventMouseMotion:
			for i in all:
				if _at(i).has_point(mouse_at(e)): n = i
		elif Mini.pressed(e) or e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(1.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var r := Rect2(area.position + Vector2(0, -20), Vector2(880, 570))
		sheet(r)
		hand(r.position + Vector2(28, 44), "UNIT 4. (IT USED TO BE NOTHING.)", 29, Color("8a2a2a"))
		for i in WsLots.LOTS.size():
			var has := WsLots.at("lot_" + WsLots.LOTS[i].id) > 0
			var q := _at(i)
			if i == n:
				draw_rect(q, Color(0.55, 0.42, 0.25, 0.2))
				draw_rect(q, Color("c8842a"), false, 2.0)
			hand(q.position + Vector2(12, 29), WsLots.LOTS[i].keep[0] if has else "?", 24, Color("2a6a3a") if has else Color("a89c80"), 392)
		draw_line(r.position + Vector2(28, 446), r.position + Vector2(852, 446), Color(0.4, 0.3, 0.2, 0.4), 2.0)
		var l: Dictionary = WsLots.LOTS[n]
		var got := WsLots.at("lot_" + l.id) > 0
		hand(r.position + Vector2(28, 480), l.who if got else "Somebody's. I haven't won it yet.", 19, Color("6a5a4a"), 824)
		if got: hand(r.position + Vector2(28, 514), l.keep[1], 23, INK, 824)
		middle(Vector2(area.get_center().x, r.end.y + 34), "%s: put it back" % Controls.key("use"), 21, UI.DIM)


## For the pictures. (tests/minis.gd)
static func shown(k: int) -> Mini:
	var m := Auction.new({"lots": LOTS.slice(5 if k != 5 else 0, 8), "at": 1 if k == 5 else k})
	return m
