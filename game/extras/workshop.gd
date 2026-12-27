class_name Workshop
extends RefCounted
## SPOILERS. Dad's notebook, on Dad's workbench. Six gadgets, built from what's in other people's drawers, and each one gets
## him in somewhere he's never been. There's a piece of the radio in every one of them, and somebody who's been minding it.
## The radio was for his tenth birthday, the week after Dad went out (October 1994; Norb turned five in 1989, see mom.gd). The places are in ws_places.gd, the props in ws_props.gd.
##
## Everything it remembers is in Extras.box("shop"): made_<gadget>, part_<gadget>, in_<gadget> (he's been), radio, can, and so on.

## What each gadget needs: three things, and any of a handful of finds will do for each.
const GADGETS := {
	"key": {"name": "The Key To Every Key", "place": "ws_stor", "at": "pudding", "gate": "wsg_key", "part": "The tuning knob",
		"dad": "EVERY LOCK IS JUST A DOOR\nTHAT'S SHY. BE NICE TO IT.\nI PUT ONE ACROSS THE ROAD\nFROM THE BOWLING, CHAMP.",
		"norb": "A key. Made of keys. Why's nobody DONE this?",
		"needs": [["A key, any key", ["key", "gatekey", "housekey", "saucerkey"], "garages, couches"], ["Something to grip it", ["rubberband", "wingnut", "padlock", "doorchain", "magnet"], "garages, kitchens"], ["Something flat", ["spoon", "spork", "nickel", "comb", "ruler", "golfpencil"], "kitchens, pockets"]]},
	"hook": {"name": "The Long Arm", "place": "ws_roof", "at": "pudding", "gate": "wsg_hook", "part": "The aerial",
		"dad": "NOBODY EVER LOOKS UP.\nSO THAT'S WHERE I PUT IT.\nTHERE'S A PIPE ON THE SIDE\nOF THE GAS STATION, CHAMP.",
		"norb": "I look up. It's ALL I do. ...He's right, though. I've never looked up at a gas station.",
		"needs": [["Something on a string", ["yoyo", "redyarn", "tie", "doorchain"], "boxes, closets"], ["Legs, or an arm", ["tripod", "trophyarm", "goowrench", "ruler", "stapler"], "boxes, garages, offices"], ["Something that sticks", ["magnet", "cheese", "mildsauce", "goo", "lemonbar", "creamer"], "kitchens"]]},
	"whistle": {"name": "The Good Ear", "place": "ws_dogs", "at": "pudding", "gate": "wsg_whistle", "part": "The loudspeaker",
		"dad": "THE DOGS KNOW WHERE IT IS.\nASK NICELY. THERE'S A HOLE\nIN THE HEDGE, IN THE PARK,\nBEHIND THE DINER.",
		"norb": "\"The dogs know.\" I've been SAYING that.",
		"needs": [["Something that goes \"DING\"", ["whistle", "bell", "cowbell"], "garages"], ["Something to listen with", ["earplug", "sideb", "cassette", "tape", "receipt"], "boxes, closets"], ["Something a dog would respect", ["sock", "jerky", "tooth", "dresssock", "glove", "nugget"], "closets, trash"]]},
	"goggles": {"name": "The Night Eyes", "place": "ws_cave", "at": "east", "gate": "wsg_goggles", "part": "The glass tube",
		"dad": "A WATERFALL IS JUST A CURTAIN.\nROUTE 9. GO AROUND THE BACK.\nTAKE A GROWN UP WITH YOU.\nA SHORT ONE.",
		"norb": "They let you see in the dark. Half of it, anyway.",
		"needs": [["Something to look through", ["lenscap", "hatmirror", "onecamera", "photo", "ring"], "couches, closets, shops"], ["Something soft around the edge", ["lenscloth", "felt", "lint", "sock", "glove", "dresssock"], "closets"], ["Something that glows, or did", ["candle", "trickcandle", "batterydead", "glitter", "dust"], "kitchens, garages, boxes"]]},
	"badge": {"name": "The Nobody Pass", "place": "ws_meet", "at": "mall", "gate": "wsg_badge", "part": "The transformer",
		"dad": "IF YOU LOOK LIKE NOBODY,\nYOU CAN WALK IN ANYWHERE.\nTHE MALL, THE BEIGE DOOR.\nDON'T PUT YOUR HAND UP.",
		"norb": "It's a badge that says nothing. I feel invisible. I feel like an accountant.",
		"needs": [["Something official", ["memo", "voidstamp", "libcard", "deposit", "coupon", "manual"], "offices, desks"], ["Something with no color in it", ["beige", "receipt", "carbon", "lint", "lunchbag", "creamer"], "offices, closets"], ["Something to go around a neck", ["tie", "redyarn", "doorchain", "rubberband"], "closets, garages"]]},
	"balloon": {"name": "The Up", "place": "ws_sky", "at": "hill", "gate": "wsg_balloon", "part": "The crystal",
		"dad": "YOU SAID YOU WANTED TO GO UP.\nSO DID I, WHEN I WAS TEN.\nTHE HILL WITH THE BIG MAST.\nHOLD ON WITH BOTH HANDS.",
		"norb": "It'll lift two hundred pounds. I'll take the hat off. ...No, I won't.",
		"needs": [["Something that goes up", ["balloon", "feather", "foilball", "whistle"], "trash, boxes"], ["Something to sit in", ["lunchbag", "glove", "sock", "felt", "pog"], "closets, trash"], ["Something to steer by", ["compass", "map", "townmap", "tidetable", "horoscope", "transfer"], "garages, desks"]]},
}
const ORDER := ["key", "hook", "whistle", "goggles", "badge", "balloon"]
const GATES := {"wsg_key": "ws_stor", "wsg_hook": "ws_roof", "wsg_whistle": "ws_dogs", "wsg_goggles": "ws_cave", "wsg_badge": "ws_meet", "wsg_balloon": "ws_sky"}
## Where he stands when he comes back out.
const OUTSIDE := {"wsg_key": Vector3(75.0, 0, 70.4), "wsg_hook": Vector3(39.4, 0, 54.6), "wsg_whistle": Vector3(3.8, 0, 47.4), "wsg_goggles": Vector3(77.4, 0, 7.6), "wsg_badge": Vector3(77.4, 0, 22.0), "wsg_balloon": Vector3(48.6, 0, 12.6)}
const PLACES := {
	"ws_stor": {"door": "in", "out": "ws_out", "zoom": 11.5, "notes": [[8, 13.5, "Fern"], [6.5, 5.5, "ONE"], [11.5, 5.5, "TWO"], [16.5, 5.5, "THREE"], [21.5, 5.5, "FOUR (nothing)"], [14, 13.5, "FIVE"], [20.5, 13.5, "SIX"]]},
	"ws_roof": {"door": "in", "out": "ws_out", "zoom": 13.0, "notes": [[8, 8, "somebody's FLAT"], [25, 8, "frisbees. ALL of them."], [43, 8, "over the bowling"]]},
	"ws_dogs": {"door": "in", "out": "ws_out", "zoom": 11.5, "notes": [[15, 9, "The committee"], [8.6, 15.5, "files (dirt)"]]},
	"ws_cave": {"door": "in", "out": "ws_out", "zoom": 10.5, "clock": "PAST BEDTIME", "notes": [[16, 18.5, "The falls. (behind)"], [6.5, 7, "SPIDERS"], [28.5, 13, "nothing. HONEST."], [16, 4, "CLUBHOUSE"]]},
	"ws_meet": {"door": "in", "out": "ws_out", "zoom": 11.0, "clock": "FIVE TO FIVE", "notes": [[9.4, 6.4, "THE MEETING"], [20.5, 6, "what they DID"]]},
	"ws_sky": {"door": "in", "out": "ws_out", "zoom": 11.5},
}
const HATS := [["tinkerfedora", "The Tinkerer", "It's got goggles on, a pencil, and one burn. Dad's had the same burn on his for thirty years.", "won"]]
const MEDALS := {"ws_open": ["Things Built", "Ten orders. Ten people. NOBODY'S been hurt.", "Build and deliver every order on the spike in the basement."],
	"ws_lots": ["Sold", "Sixteen units, and one Harold. I didn't get the last one. GOOD.", "Win every unit that was somebody's, at the Stor-Mor auctions."],
	"ws_ball": ["Good Boy", "It isn't provisional. It's in the minutes.", "Chair the dogs' committee until they find what they've been missing."]}
const NAMES := {"Buddy": "ffb870", "Princess": "ff9ad0", "Gravy": "c8a080", "Mr. Business": "a8c0ff", "The Clerk": "e0d090", "The Mime, off duty": "f0e8f0", "The Man, up a ladder": "d8b890"}
const LOOKS := {
	"Fern, front desk": {"skin": "c88a64", "hair": "3a2a24", "hair_style": "bun", "top": "e0803a", "legs": "4a4a54", "glasses": "2a4a6a", "badge": true, "tall": 0.95},
	"Harold": {"skin": "e6b498", "hair": "e8e4dc", "beard": "full", "top": "6a7a5a", "pat": 16, "legs": "5a4a3a", "shoes": "a8684a", "belly": 0.7, "tall": 1.0},
	"Maureen": {"skin": "e8bc9c", "hair": "c8c4bc", "hair_style": "bun", "top": "3a5a7a", "legs": "4a4a5a", "tall": 0.94},
	"Harold, Unit 1": {"skin": "e6b498", "hair": "e8e4dc", "beard": "full", "top": "6a7a5a", "pat": 16, "legs": "5a4a3a", "shoes": "a8684a", "belly": 0.7, "tall": 1.0},
	"A Third Peterson": {"skin": "e0b498", "hair": "4a3a2a", "hair_style": "short", "top": "7a90a8", "tie": "8a3a3a", "legs": "4a4438", "glasses": "2a2a2a", "tall": 1.0},
	"The Mime, off duty": {"skin": "f8f4f0", "hair": "1a1a1e", "hair_style": "short", "dress": "8a4a6a", "pat": 15, "shoes": "d890a8", "tall": 0.99},
	"The Man, up a ladder": {"skin": "a87450", "hair": "2a2422", "beard": "full", "top": "d8d0c0", "straps": "4a6a9a", "legs": "4a6a9a", "hat": "cap", "hat_c": "d8d0c0", "belly": 0.5, "tall": 1.03},
	"The Chair, 1978": {"skin": "d8b494", "hair": "8a7a5e", "beard": "tache", "top": "a87a4a", "coat": "8a6440", "legs": "8a6440", "tie": "c87a3a", "belly": 0.6, "glasses": "4a4030", "tall": 1.03},
	"Joan, minutes": {"skin": "e6b498", "hair": "c89a5a", "hair_style": "long", "dress": "c8883a", "pat": 4, "glasses": "a85a3a", "tall": 0.96},
	"Roger": {"skin": "a87450", "hair": "2a2422", "hair_style": "short", "top": "c8b070", "legs": "6a5a40", "tie": "6a3a2a", "tall": 1.0},
	"The Intern": {"skin": "ecc4aa", "hair": "c8c4bc", "hair_style": "spike", "top": "e8e0d0", "legs": "8a7a5a", "tie": "4a7a5a", "tall": 0.98},
	"Somebody's Husband": {"skin": "d8a07c", "hair": "4a3a2a", "beard": "neck", "top": "4a7a8a", "pat": 16, "legs": "3a4454", "belly": 0.8, "hat": "cap", "hat_c": "a83a32", "tall": 1.02},
	"Weatherman Dell": {"skin": "e0b498", "hair": "d8d4cc", "beard": "full", "top": "4a6a8a", "coat": "3a5272", "legs": "3a4454", "hat": "cap", "hat_c": "e8e4d8", "belly": 0.4, "hair_style": "tufts", "tall": 1.0},
	"Weatherman Nell": {"skin": "7a5038", "hair": "8a8684", "hair_style": "updo", "top": "4a6a8a", "coat": "3a5272", "legs": "3a4454", "glasses": "c8a040", "tall": 0.95},
}
## For the little picture by the words, like UI.FACES.
const FACES := {"Buddy": ["ws_dog_buddy", 0.72, 0.95], "Princess": ["ws_dog_princess", 0.4, 0.5], "Gravy": ["ws_dog_gravy", 0.68, 0.9], "Mr. Business": ["ws_dog_business", 0.45, 0.62], "The Clerk": ["ws_dog_clerk", 0.6, 0.8]}


static func medal(id: String) -> bool:
	return id == "ws_ball" and WsPack.done() or id == "ws_lots" and at("harold_out") > 0 or id == "ws_open" and WsOrders.given() == WsOrders.ORDERS.size()


static func at(k: String) -> int:
	return int(Extras.box("shop").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("shop")[k] = n


static func by(gentle: float, regular: float) -> float:
	return Settings.by(gentle, regular)


static func parts() -> int:
	return ORDER.filter(func(k: String) -> bool: return at("part_" + k) > 0).size()


## The pages he can make sense of so far. There's no use reading about a place he can't get to.
static func pages(s: Story) -> Array:
	return ORDER.filter(func(k: String) -> bool:
		var there: String = GADGETS[k].at
		return at("made_" + k) > 0 or there == "pudding" or there == "east" and s.at_least("beds") or there in ["mall", "hill"] and s.at_least("board"))


const NEWS := {"shop": {"when": ["card", 6], "in": "basement", "thing": "ws_book", "say": ["On Dad's workbench", "There's a notebook sticking out. It wasn't sticking out yesterday."]}}


static func ready(s: Story) -> bool:
	return G.did("files") and G.special == "" and G.hero == "Norb" and Pace.open("shop")


## Which of his things would do, the ones he has most of first. "" when he hasn't got any.
static func best(options: Array) -> String:
	var top := ""
	for k: String in options:
		if int(G.finds.get(k, 0)) > 0 and (top == "" or int(G.finds[k]) > int(G.finds[top])): top = k
	return top


## One thing for each slot, and never the same one twice.
static func pick(id: String) -> Array:
	var out: Array = []
	var used := {}
	for q: Array in GADGETS[id].needs:
		var k := best(q[1].filter(func(f: String) -> bool: return int(G.finds.get(f, 0)) > int(used.get(f, 0))))
		out.append(k)
		if k != "": used[k] = int(used.get(k, 0)) + 1
	return out


static func can_make(id: String) -> bool:
	return at("made_" + id) == 0 and "" not in pick(id)


## The tin on the bench has something new in it every ten minutes. It's best not to ask.
static func can_full() -> bool:
	return at("can") == 0 or G.seconds - float(Extras.box("shop").get("can", 0.0)) > 600.0


# ================================================================ where things are

static func people(p: Place) -> void:
	if ready(Game.me.story): WsOrders.set_up(p)
	var s := Game.me.story
	if PLACES.has(p.key):
		_folk(p)
		if p.key == "ws_dogs": WsPack.set_up(p)
		if p.key == "ws_stor": WsLots.set_up(p)
		return
	if not ready(s): return
	match p.key:
		"basement":
			if p.things.has("ws_book"): return
			p.put("ws_book", 12.02, 1.5, 6, {}, {"id": "ws_book", "name": "Dad's notebook", "free": true, "y": 0.93, "reach": 1.7})
			p.put("ws_can", 12.75, 1.35, 0, {}, {"id": "ws_can", "name": "Dad's can of bits", "free": true, "y": 0.93, "reach": 1.3})
			if at("radio") > 0: _radio(p)
		"pudding":
			if not p.things.has("wsg_key"):
				p.put("ws_gate", 75.0, 71.6, 0, {}, {"id": "wsg_key", "name": "Stor-Mor Storage", "reach": 1.9})
				for x: float in [71.9, 72.9, 77.1, 78.1]: p.put("chainlink", x, 71.6)
				p.put("ws_storsign", 72.1, 72.6, 0)
				p.put("ws_pipe", 38.25, 54.6, 90, {}, {"id": "wsg_hook", "name": "A drainpipe", "reach": 1.7})
				p.put("ws_hole", 3.8, 46.0, 0, {}, {"id": "wsg_whistle", "name": "A hole in the hedge", "reach": 1.7})
				p.put("hedge", 2.1, 46.0, 0)
				p.put("hedge", 5.5, 45.8, 0)
			if at("crew") == 2: # they came down
				p.person("Weatherman Dell", 21.6, 46.4, 160)
				p.person("Weatherman Nell", 23.2, 46.5, 200)
		"east":
			if p.things.has("wsg_goggles"): return
			p.put("ws_fallshole", 77.4, 9.2, 180, {}, {"id": "wsg_goggles", "name": "Something behind the falls", "reach": 1.8})
		"mall":
			if p.things.has("wsg_badge"): return
			p.put("ws_meetdoor", 77.4, 20.5, 0, {}, {"id": "wsg_badge", "name": "A beige door", "reach": 1.7})
		"hill":
			if p.things.has("wsg_balloon"): return
			p.put("ws_winch", 48.6, 11.2, 0, {}, {"id": "wsg_balloon", "name": "A winch", "reach": 1.7})


static func _radio(p: Place) -> void:
	if not p.things.has("ws_radio"):
		p.put("ws_radio", 12.4, 1.2, -8, {}, {"id": "ws_radio", "name": "My radio", "free": true, "y": 0.93, "reach": 1.5})


static func _folk(p: Place) -> void:
	match p.key:
		"ws_stor":
			p.person("Fern, front desk", 6.6, 12.1, 0)
			p.person("Harold, Unit 1", 6.0, 5.4, 0, "sit")
			p.person("A Third Peterson", 12.4, 5.0, 0)
			for i in range(1, 7):
				if at("unit%d" % i) > 0: p.unlock("ws_unit%d" % i)
			if at("part_key") > 0: p.remove("ws_tin")
		"ws_roof":
			p.person("The Mime, off duty", 8.2, 7.6, 60)
			if at("man_down") == 0: p.person("The Man, up a ladder", 44.4, 8.8, 20, "lie")
			for q: Array in [["ws_edge_e", "cross_e", 32.0, 33.5], ["ws_edge_w", "cross_w", 19.0, 17.5]]:
				if at(q[1]) == 0 and not p.things.has(q[0]):
					var n := p.put("ws_barrier", q[2], 8.95, 90, {}, u(q[0], "The plank", {"reach": 1.7}))
					p.block(Vector3(q[3], 0, 8.95), Vector3(3.4, 1, 1.4), 0.0, n)
			if at("part_hook") > 0 and p.things.has("ws_aerial") and not p.things["ws_aerial"].has("bare"):
				p.remove("ws_aerial")
				p.put("ws_aerial", 4.2, 5.4, 60, {"bare": true}, u("ws_aerial", "A television", {"reach": 1.7}))
				p.things["ws_aerial"].bare = true
		"ws_cave":
			if at("part_goggles") > 0: p.remove("ws_tin")
		"ws_meet":
			var up := at("adjourned") > 0
			p.person("The Chair, 1978", 5.6, 6.4, 90, "sit")
			p.person("Joan, minutes", 6.8, 4.9, 0, "sit")
			p.person("Roger", 9.4, 4.9, 0, "sit")
			p.person("The Intern", 12.0, 4.9, 0, "sit")
			p.person("Somebody's Husband", 12.0, 7.9, 180, "sit")
			if up: p.unlock("ws_meetarch")
			if at("part_badge") > 0: p.remove("ws_tin")
		"ws_sky":
			if at("crew") != 2:
				p.person("Weatherman Dell", 13.4, 7.6, 20)
				p.person("Weatherman Nell", 9.6, 9.8, 60)


static func u(id: String, name_: String, more := {}) -> Dictionary:
	return Places.u(id, name_, "", more)


static func wants(id: String) -> bool:
	if id == "ws_can" and at("ball") == 5 and at("ball_tin") == 0: return true
	if id == "ws_minutes": return WsPack.open() and (at("pack") == 0 or at("ball") == 5 and at("ball_tin") > 0)
	if id == "ws_lots": return WsLots.due() or WsLots.medal_won() and at("harold_out") == 0
	return id.begins_with("@") and G.special == "" and G.hero == "Norb" and not WsOrders.waiting(id.substr(1)).is_empty()


## Somebody who's ordered something. (ws_orders.gd)
static func hello(s: Story, who: String) -> bool:
	return await WsOrders.deliver(s, who)


static func verb(id: String) -> String:
	if not id.begins_with("ws_") and not GATES.has(id): return ""
	var p := Game.me.place
	match id:
		"ws_book": return "Read Dad's notebook"
		"ws_can": return "Look in the tin"
		"ws_spike": return "Go through the orders"
		"ws_lots": return "Go to the auction" if WsLots.due() else "Read the notice"
		"ws_kept": return "Look through it"
		"ws_radio": return "Turn my radio on"
		"ws_out": return "Go back out"
		"ws_edge_e", "ws_edge_w": return "Walk the plank"
		"ws_aerial": return "Look at the television"
		"wsg_key": return "Try the padlock"
		"wsg_hook": return "Look at the drainpipe" if at("made_hook") == 0 else "Climb up"
		"wsg_whistle": return "Look in the hole" if at("made_whistle") == 0 else "Crawl through"
		"wsg_goggles": return "Look in the hole" if at("made_goggles") == 0 else "Go behind the falls"
		"wsg_badge": return "Knock" if at("made_badge") == 0 else "Go into the meeting"
		"wsg_balloon": return "Look at the winch" if at("made_balloon") == 0 else "Go UP"
	if id.begins_with("ws_dog_"): return "Address " + p.things[id].name
	if id.begins_with("ws_unit"): return "Unlock " + p.things[id].name
	return "Look at: " + p.things[id].name


# ================================================================ using it all

static func say(s: Story, lines: Array) -> void:
	var g := s.g
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else:
			if g.place.folk.has(l[0]) and not g.place.folk[l[0]].pose in ["sit", "lie"]: g.face(g.place.folk[l[0]], g.norb)
			await g.say(l[0], l[1])
	g.hush()
	g.loose()


## Asks until he's right. [who, what] for each wrong one.
static func quiz(s: Story, options: Array, replies: Array, right: int) -> void:
	s.g.lock()
	while true:
		s.right = right
		var i := await s.g.ask(options)
		s.right = -1
		if i == right: break
		await s.g.say(replies[i][0], replies[i][1])
	s.g.hush()
	s.g.loose()


static func choose(s: Story, options: Array) -> int:
	s.g.lock()
	s.right = 0
	var i := await s.g.ask(options)
	s.right = -1
	s.g.hush()
	s.g.loose()
	return i


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("@"): return PLACES.has(g.place.key) and await _chat(s, id.substr(1)) or G.place == "pudding" and id.begins_with("@Weatherman") and await _chat(s, id.substr(1))
	if GATES.has(id):
		await _gate(s, id)
		return true
	if not id.begins_with("ws_"): return false
	match id:
		"ws_out":
			for k: String in GATES:
				if GATES[k] == g.place.key:
					var to: String = GADGETS[k.substr(4)].at
					g.get_place(to).spots[k] = OUTSIDE[k]
					await s._travel(to, k)
					break
		"ws_book": await _book(s)
		"ws_can": _can(s)
		"ws_spike": await WsOrders.spike(s)
		"ws_lots": await WsLots.notice(s)
		"ws_kept": await WsLots.kept(s)
		"ws_sign": g.bark("\"PLUNKETT & DAD. THINGS BUILT.\" The \"& DAD\"'s a different pen. ...It was already on the back.")
		"ws_radio": await _listen(s)
		_:
			if id.begins_with("ws_o_"): g.bark(["I made that. It's a one off. So am I.", "It's still going. I only used it wrong once.", "That's my solder. You can tell by the shapes."][_next("made", 3)])
			match g.place.key:
				"ws_stor": await _stor(s, id)
				"ws_roof": await _roof(s, id)
				"ws_dogs": await _dogs(s, id)
				"ws_cave": await _cave(s, id)
				"ws_meet": await _meet(s, id)
				"ws_sky": await _sky(s, id)
	G.save()
	return true


## Somebody who lives in one of these places. True if it was.
static func _chat(s: Story, who: String) -> bool:
	if not LOOKS.has(who): return false
	match who:
		"Fern, front desk": await _fern(s)
		"Harold", "Maureen": return await WsLots.chat_with(s, who)
		"Harold, Unit 1": await _harold(s)
		"A Third Peterson": await _third(s)
		"The Mime, off duty": await _mime(s)
		"The Man, up a ladder": await _man(s)
		"Weatherman Dell", "Weatherman Nell": await _crew(s, who)
		_: await _seat(s, who)
	G.save()
	return true


static func _next(k: String, n: int) -> int:
	var i := at("chat_" + k)
	put("chat_" + k, i + 1)
	return i % n


static func _gate(s: Story, id: String) -> void:
	var k := id.substr(4)
	var g := s.g
	if at("made_" + k) == 0:
		Sound.play("locked")
		g.bark({"key": "It's a padlock the size of a sandwich. There's a page about this in Dad's notebook. On the workbench.",
			"hook": "It goes up. I don't. Not without something longer. Dad's notebook's got a page about pipes.",
			"whistle": "I can hear them in there. They've gone quiet. They can hear me. There's a page about this in Dad's notebook.",
			"goggles": "It's behind the falls. It's as black as my good hat. I'd need to see in the dark. Dad's notebook might know how.",
			"badge": "\"MEETING IN PROGRESS.\" Somebody inside said, \"Is that anybody?\" I panicked. I need to look like nobody. Dad's notebook's got a page on it.",
			"balloon": "There's a wire. It goes up. It goes up as far as there is. Dad's notebook's got a page called \"UP\"."}[k])
		return
	if not s.cases_open():
		g.bark("Not now. I'm in the middle of something.")
		return
	var first := at("in_" + k) == 0
	if first:
		await say(s, {"key": [["Norb", "It's two keys, a grip, and a prayer."], [null, "key"], [null, "lock"], ["Norb", "It didn't open. It gave up. That's better."]],
			"hook": [["Norb", "All right. Arm out. Hook on. Weight on the good leg."], [null, "clunk"], ["Norb", "There isn't a good leg."]],
			"whistle": [["Norb", "Ear on."], ["Norb", "..."], ["Norb", "They're not barking. They're voting."]],
			"goggles": [["Norb", "Night Eyes, on."], [null, "beep"], ["Norb", "Everything's green. Everything's a lawn. I can see arrows."]],
			"badge": [["Norb", "I'm nobody. I'm nobody. I've got no opinions."], ["Norb", "...I've got one. It's about brims."], ["Norb", "I'm putting it away."]],
			"balloon": [["Norb", "Clip on. Hat on. Don't look down."], [null, "whoosh"], ["Norb", "I LOOKED DOWN."]]}[k])
	await s._travel(GATES[id], "in")
	if first:
		put("in_" + k)
		G.save()
		await say(s, {"key": [["Norb", "This is where things go when nobody can say goodbye to them."], ["Norb", "I'd like to live here."]],
			"hook": [["Norb", "I'm on a roof. I'm level with a bird."], ["Norb", "Somebody's chalked an arrow. It says \"HOLD A GROWN UP'S HAND\"."], ["Norb", "I AM a grown up. ...I'll hold my own."]],
			"whistle": [["Buddy", "Is there any other business?"], ["Gravy", "There is a man in the hedge."], ["Buddy", "Thank you, Gravy. We can all hear him whispering."]],
			"goggles": [["Norb", "It's a cave. Behind a waterfall. In Ohio."], ["Norb", "Somebody's painted the floor. For someone about four foot six."]],
			"badge": [["Norb", "Carpet. Coffee. A hum."], ["Norb", "There's a hook for my coat. There's a hook for my WILL TO LIVE."]],
			"balloon": [["Weatherman Dell", "Visitor!"], ["Weatherman Nell", "Is it Thursday?"], ["Weatherman Dell", "It's a man in a hat."], ["Weatherman Nell", "...Dell. It's him."]]}[k])


## A piece of the radio, and what to do with it.
static func _part(s: Story, k: String) -> void:
	put("part_" + k)
	Sound.play("win")
	var n := parts()
	s.g.ui.toast("%s (%d of 6)" % [GADGETS[k].part, n], "It's a piece of a radio. There's a sticker on it: \"FOR CHAMP\"." if n < 6 else "That's all of it. Take it to Dad's workbench.", UI.GREEN)
	G.points += 5
	G.save()


# ================================================================ the bench

static func _can(s: Story) -> void:
	if await WsPack.tin(s): return
	var g := s.g
	if not can_full():
		g.bark(Fresh.of(["Empty. It fills itself. I've never seen it happen. I've put a sock over it, to give it some privacy.", "Nothing yet. A watched tin never boils.", "I looked away for a second. Still nothing. It KNOWS I'm here.", "Empty. I said \"no hurry\". I don't want it to feel rushed.", "Nothing. I put the lid back on slowly, like you would for a cake."]))
		return
	var want: Array = []
	for k: String in pages(s):
		if at("made_" + k) == 0 and want.is_empty():
			var have := pick(k)
			for i in 3:
				if have[i] == "": want.append(GADGETS[k].needs[i][1])
	if want.is_empty() and WsOrders.open(): want = WsOrders.short_of()
	var got: String = want[0][0] if not want.is_empty() else ["wingnut", "nickel", "rubberband", "key"].pick_random()
	Extras.box("shop")["can"] = maxf(G.seconds, 1.0)
	G.finds[got] = int(G.finds.get(got, 0)) + 1
	Sound.play("item")
	g.ui.toast(Loot.FINDS[got][0], Loot.FINDS[got][1], UI.GREEN)
	g.bark(Fresh.of(["There's always one more thing at the bottom. Dad used to say that about soup.", "It was empty last time. I've stopped asking. It hasn't stopped giving.", "A tin that refills itself. I've started saying good MORNING to it.", "There's more. There's always more. Nobody's told it about rent.", "It's full again. I've stopped telling people. They look at my hat."]))
	G.save()


static func _book(s: Story) -> void:
	var g := s.g
	if at("book") == 0:
		put("book")
		await say(s, [["Norb", "It's Dad's. It's his handwriting. It's got a coffee ring on it from NINETEEN NINETY FOUR."], ["Norb", "\"THINGS TO BUILD WITH NORB. WHEN HE'S TEN.\""], ["Norb", "..."], ["Norb", "There's six pages. They're drawings. They're treasure maps, for somebody who never reads the instructions."], ["Norb", "He went out for solder the week before I was ten."],
			["Norb", "All right. I'm thirty four. I'll read SOME of it."]])
		g.ui.toast("The junk workshop", "Each page wants three things, from drawers, bins and boxes around town.", UI.AMBER)
		G.save()
	if parts() == 6 and at("radio") == 0:
		await _finish(s)
		return
	var b := Book.new({"pages": pages(s)})
	var k := await g.play(b)
	if k < 0.5 or b.chosen == "": return
	var id: String = b.chosen
	var with := pick(id)
	if "" in with: return
	await say(s, [["Norb", "\"%s.\" Right." % GADGETS[id].name], ["Norb", "%s. %s. %s." % with.map(func(q: String) -> String: return Loot.FINDS[q][0])]])
	await g.play(Solder.new({"title": (GADGETS[id].name as String).to_upper(), "bits": with.map(func(q: String) -> String: return Loot.FINDS[q][0])}))
	for q: String in with: G.finds[q] = maxi(0, int(G.finds.get(q, 0)) - 1)
	put("made_" + id)
	Traits.learn("rummage", 3.0)
	G.save()
	Sound.play("win")
	await say(s, [["Norb", GADGETS[id].norb]])
	var there: String = {"pudding": "Pudding Falls", "east": "Route 9", "mall": "Pudding Plaza", "hill": "WPUD Hill"}[GADGETS[id].at]
	g.ui.toast("Built: " + GADGETS[id].name, "%s. %s" % [there, {"key": "Across Gravy Boulevard from the bowling.", "hook": "The drainpipe on the side of the Gulp 'n' Go.", "whistle": "The hole in the hedge, in the park, behind the diner.", "goggles": "Around the back of the falls.", "badge": "The beige door, at the far end, past Glamour Zone.", "balloon": "The winch, by the mast."}[id]], UI.GREEN)


## All six, and thirty years.
static func _finish(s: Story) -> void:
	var g := s.g
	await say(s, [["Norb", "Knob. Aerial. Loudspeaker. Tube. Transformer. Crystal."], ["Norb", "There's a gap for every one of them. He'd CUT the gaps."], ["Norb", "And there's a last page. It's stuck down. \"THEN ALL IT WANTS IS SOLDER. BACK IN FIVE.\""], ["Norb", "...I've got solder, Dad. I'll do it."]])
	await g.play(Solder.new({"title": "NORB'S RADIO", "bits": ["The knob and the aerial", "The tube and the crystal", "The last wire"], "slow": true}))
	put("radio")
	_radio(g.place)
	G.save()
	await say(s, [[null, "clunk"], ["Norb", "It's on. The little light's on."], ["Norb", "It's just hiss. It's... no. There's a TAPE in it. It's playing a tape."], [null, "static"]])
	await _tape(s)
	await s._new_hat("tinkerfedora")
	await _dad(s)


static func _tape(s: Story) -> void:
	Sound.music("silent")
	await say(s, [["Dad", "Is it going? The little light's on. Say something, champ."], ["Little Norb", "Actually, it's RECORDING, Dad."], ["Dad", "...Right you are."], ["Little Norb", "IS ANYBODY OUT THERE?"], ["Dad", "Is that all you want to say?"], ["Little Norb", "That's all you NEED to say."],
		["Dad", "What if nobody answers?"], ["Little Norb", "Then I say it again. LOUDER."], ["Dad", "And what if somebody does?"], ["Little Norb", "..."], ["Little Norb", "Then they can have half my sandwich."],
		["Dad", "One wire's loose. I'll run out for solder. It'll be ready for your birthday, and we'll listen ALL night."], ["Little Norb", "How long will you be?"], ["Dad", "Five minutes, champ. Keep listening."], [null, "clunk"]])
	await say(s, [["Norb", "..."], ["Norb", "I did."], ["Norb", "I DID keep listening."]])
	Sound.music(s.g.place.tune)


## He's in the room, if the town's found him by now. If it hasn't, this keeps.
static func _dad(s: Story) -> void:
	if at("dad") > 0 or not s.g.place.folk.has("Dad"): return
	put("dad")
	await say(s, [["Dad", "You found all six, then."], ["Norb", "One of them was in a BALLOON, Dad."], ["Dad", "You liked balloons."], ["Norb", "I was four."], ["Dad", "Well. They let me up for eleven minutes. Nice couple."], ["Norb", "One of them was behind a waterfall. One of them was buried. By dogs."], ["Dad", "I'd planned a whole week of it. I had sandwiches costed."],
		["Dad", "Go on, then. It's your radio. Say it."], ["Norb", "..."], [null, "static"], ["Norb", "Is anybody out there?"], ["Dad", "..."], ["Dad", "I'm here, champ."]])
	Sound.play("good")
	G.nerve = 1.0
	G.save()


static func _listen(s: Story) -> void:
	if at("dad") == 0 and s.g.place.folk.has("Dad"):
		await _dad(s)
		return
	Sound.play("static", -10.0)
	var l := ["WPUD. It's Lou. He's on his ninety first minute of accordion. It comes in CLEARER on this.", "It's the Bureau. They're reading out a list of things that didn't happen. I'm fourth.", "It's a dog. ...It's an agenda.", "It's Mom's kitchen timer. This thing's picking up the kitchen.", "It's two people, a long way up. They're saying \"dark\". They're right."]
	s.g.bark(l[_next("radio", l.size())])


# ================================================================ Stor-Mor Storage

static func _fern(s: Story) -> void:
	if at("fern") == 0:
		put("fern")
		await say(s, [["Fern, front desk", "Welcome to Stor-Mor. Have you lost it, or are you leaving it?"], ["Norb", "I'm looking for something my dad left. In 1994."], ["Fern, front desk", "Name?"], ["Norb", "Plunkett."], ["Fern, front desk", "..."], ["Fern, front desk", "Which Plunkett?"], ["Norb", "There's more than one?"],
			["Fern, front desk", "I can't tell you what's in the units. I can't tell you who's in the units."], ["Norb", "Who's in the units?"], ["Fern, front desk", "I've said too much. There's six. Mind Unit 1. He's just had his lunch."]])
		return
	await say(s, [[["Fern, front desk", "We've had one theft in thirty years. Somebody broke in and left a couch."]], [["Fern, front desk", "People say, \"I'll be back for it in the spring.\" I never ask which."]], [["Fern, front desk", "I've got a unit myself. I go in on my break. I look at my old desk."]]][_next("fern", 3)])


static func _stor(s: Story, id: String) -> void:
	var g := s.g
	if id.begins_with("ws_unit"):
		var n := int(id.substr(7))
		if n == 5 and at("unit5") == 0:
			await say(s, [["Norb", "There's a page for this. \"TAKE HOW OLD YOU ARE. TAKE AWAY FIVE. IT'S MATH, CHAMP, BUT IT'S WORTH IT.\""], ["Norb", "That's twenty nine. There ISN'T a twenty nine. There's only six."], ["Norb", "..."], ["Norb", "Oh. He thought I'd be ten."]])
		put("unit%d" % n)
		Sound.play("lock")
		g.place.unlock(id)
		if n != 5: g.bark(Fresh.of(["It's open. The key's gone hot. It's ENJOYING itself.", "Open. I'm not breaking in. I'm being let in by an object.", "That's another one. I could do this for a living. ...I could do this for free."]))
		return
	match id:
		"ws_rota":
			await say(s, [["Norb", "\"MONDAY: A. TUESDAY: B. WEDNESDAY: C.\""], ["Norb", "There's a C. There's been a C this whole time."]])
		"ws_cones":
			if at("cones") == 0:
				put("cones")
				await say(s, [["Norb", "Traffic cones. There's got to be a hundred and eleven of them."], ["Norb", "They've all got a label. \"PROPERTY OF THE SHERIFF\"."], ["Norb", "He's only got four. He's told me about it. He's told me about it with a TEAR in his eye. What kind of a monster would..."],
					["Norb", "There's a rental card. \"UNIT 3. N. PLUNKETT. AGE 14.\""], ["Norb", "..."], ["Norb", "\"PURPOSE: IN CASE OF SAUCER.\""], ["Norb", "I was a very ORGANIZED teenager."]])
				var i := await choose(s, ["Leave them. Saucers could still come.", "Drop one off at the Sheriff's."])
				if i == 1:
					put("cone_back")
					await say(s, [["Norb", "I'll leave one outside his door. With no note. He'll think it came home."]])
				else: await say(s, [["Norb", "It's a strategic reserve. You don't touch a strategic reserve for sentimental reasons."]])
			else: g.bark("A hundred and ten cones. And one that got out." if at("cone_back") > 0 else "A hundred and eleven cones. In case of saucer.")
		"ws_visitors":
			await say(s, [["Norb", "\"UNIT 4. NOTHING. PLEASE SIGN IN.\" People rent this by the hour. To be somewhere there isn't anything."], ["Norb", "\"Barb P. Twenty minutes. Lovely.\""], ["Norb", "\"R. Steve. ONE HOUR. I SAT DOWN IN THE NORMAL WAY.\""], ["Norb", "\"Ms. Quill. Eight minutes. Too loud.\""], ["Norb", "\"Town Mime.\" And then it's just blank. He's drawn a BOX around it."]])
			if at("four") == 0:
				put("four")
				await say(s, [["Norb", "...I might sit down for a second."], [func() -> void: await g.wait(2.2)], ["Norb", "I hated that. I'm going to do it again."]])
				G.nerve = 1.0
		"ws_firstbed":
			if at("bed") == 0:
				put("bed")
				await say(s, [["Norb", "One mattress. In a case. There's a card. \"THE FIRST ONE I EVER SOLD. NOT FOR SALE.\""], ["Norb", "It's the Mattress King's. He's been paying to keep it since 1981."], ["Norb", "There's a receipt pinned to it. \"SOLD TO: ONE LADY. SHE BROUGHT IT BACK. SHE SAID SHE'D DO BETTER.\""], ["Norb", "..."], ["Norb", "And then she opened a shop. Next door. In a crown."], ["Norb", "That's not a price war. That's thirty years of flirting."]])
			else: g.bark("The first mattress. I'm not going to lie on it. Some things are holy.")
		"ws_tin":
			await say(s, [["Norb", "A tin. It's got a bow. It's got a lock on it, made of a clothespin."], ["Norb", "\"SECRET WORD: WHAT YOU SAY EVERY NIGHT, WHEN I TURN THE LIGHT OFF.\""]])
			await quiz(s, ["\"Goodnight, Dad.\"", "\"Actually, it's still LIGHT out.\"", "\"Is anybody out there?\""], [["Norb", "No. I never said that. I thought it'd let them know I was going to sleep."], ["Norb", "I did say that. In June. Not every night."], []], 2)
			await say(s, [[null, "clunk"], ["Norb", "It's open. There wasn't really a lock. It just wanted me to SAY it."], ["Norb", "It's a tuning knob. \"FOR CHAMP. ONE OF SIX.\""], ["Norb", "He hid the radio. He hid it in pieces. All over town. For my birthday."]])
			g.place.remove("ws_tin")
			_part(s, "key")


static func _harold(s: Story) -> void:
	if at("harold") == 0:
		put("harold")
		await say(s, [["Harold, Unit 1", "Oh! Is it spring?"], ["Norb", "...Do you live in here?"], ["Harold, Unit 1", "No, no. I'm being stored."], ["Norb", "By who?"], ["Harold, Unit 1", "My wife. We had the floors done. It was only going to be the weekend."], ["Norb", "When was that?"], ["Harold, Unit 1", "What color's the bridge now?"], ["Norb", "What bridge?"], ["Harold, Unit 1", "Then it's been a while."],
			["Norb", "Do you want me to get you out?"], ["Harold, Unit 1", "She comes on Sundays. She brings soup. We've never got on better."], ["Harold, Unit 1", "Eleven dollars a month. Dry. Quiet. Nobody asks me to look at the gutters."], ["Norb", "..."], ["Norb", "Have they got any others going?"]])
		return
	await say(s, [[["Harold, Unit 1", "I'm insured, you know. Up to four hundred dollars."]], [["Harold, Unit 1", "She turns me around once a month. So I don't fade on one side."]], [["Harold, Unit 1", "The man in Two's very quiet. All three of him."]]][_next("harold", 3)])


static func _third(s: Story) -> void:
	if at("third") == 0:
		put("third")
		await say(s, [["A Third Peterson", "Morning."], ["Norb", "PETERSON. ...Which one are you?"], ["A Third Peterson", "I'm the other one."], ["Norb", "I've MET the other one."], ["A Third Peterson", "You've met the other two."], ["Norb", "THERE'S THREE OF YOU?"], ["A Third Peterson", "Two on, one off. It's a lot of walking, being a Peterson."],
			["Norb", "So who came first?"], ["A Third Peterson", "I did. We agreed I wouldn't mention it."], ["Norb", "So one of them says HE did, and the other one says he's lying..."], ["A Third Peterson", "And I stay in here, on Wednesdays, and I think about it."], ["Norb", "I KNEW it. I had it down as two. I UNDERSHOT."]])
		s.g.ui.toast("The Petersons", "There's three. Don't tell the other two.", UI.AMBER)
		return
	await say(s, [[["A Third Peterson", "I'm on in twenty minutes. Is there anything on my tie?"]], [["A Third Peterson", "One of us got married. We don't bring it up."]], [["A Third Peterson", "If you see my brother, act like you only know of the one."]]][_next("third", 3)])


# ================================================================ over Gravy Boulevard

static func _roof(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"ws_chalk":
			await say(s, [["Norb", "\"THIS WAY, CHAMP. HOLD A GROWN UP'S HAND.\" It's an arrow. It's pointing over the bowling alley."], ["Norb", "He was going to bring a ten year old up here. Mom would've KILLED him. ...I think that was part of the plan. Not telling Mom."]])
		"ws_edge_e", "ws_edge_w":
			var east := id == "ws_edge_e"
			await say(s, [["Norb", "It's a plank. It's about as wide as one of me. There's ONE of me. That's fine."]] if at("cross_e") + at("cross_w") == 0 else [["Norb", "Another plank. I've done one. I'm basically a goat."]])
			await g.play(Balance.new({"title": "THE PLANK", "hint": "stay upright", "far": 9.0, "lines": ["Eyes front. Belly in. ...Belly mostly in.", "There's a pigeon watching. He's got wings. He's being smug.", "Don't look at the road. The road's looking at me."], "oops": "Whoa. WHOA. Back a bit."}))
			put("cross_" + ("e" if east else "w"))
			g.place.remove(id)
			g.place._mark_paths()
			g.norb.position = g.place.nearest_free(g.place.spots["east" if east else "west"])
			g.place.enter(g.norb.position)
			g.bark("I crossed it. I crossed a plank. I'd like that on my stone." if at("cross_e") + at("cross_w") == 1 else "Twice. That's not luck. That's a career.")
		"ws_iou":
			if at("iou") == 0:
				put("iou")
				await say(s, [["Norb", "It's got a bow on it. \"FOR CHAMP.\" This is it."], [null, "clunk"], ["Norb", "It's empty. There's a piece of paper."], ["Norb", "\"I.O.U. ONE AERIAL. IT WAS THE FINALS. I DIDN'T SAY THIS OUT LOUD.\""], ["Norb", "There's no name. It's just got a little drawing of a man, leaning on nothing."]])
				g.ui.toast("I.O.U. one aerial", "Somebody quiet borrowed it. There's another roof, the other way.", UI.AMBER)
			else: g.bark("Paid in full. I've kept the bow." if at("part_hook") > 0 else "\"I.O.U. ONE AERIAL.\" Signed by a man leaning on nothing.")
		"ws_aerial":
			g.bark("He's gone back to a coat hanger. I've told him. NINETY PERCENT of aerials are secretly that." if at("part_hook") > 0 else "It's a tiny television. It's got a really nice aerial on. There's a sticker on the aerial. \"FOR CHAMP.\"")


static func _man(s: Story) -> void:
	await say(s, [["The Man, up a ladder", "Don't come any closer. You'll tip it."], ["Norb", "It's a building."], ["The Man, up a ladder", "I went up a rung. Then I went up another one. Then there weren't any more, and I was here."], ["Norb", "How long have you been here?"], ["The Man, up a ladder", "What day is it?"], ["Norb", "I never know that."], ["The Man, up a ladder", "I saw the top of everything. The top of the bank. The top of a bus. There's a sandwich up there. On the bus."],
		["The Man, up a ladder", "I'm scared of heights. My dad was scared of heights. How do I get down?"]])
	await quiz(s, ["\"Look down. It's not that far.\"", "\"Jump. I'll catch you.\"", "\"Look at the ladder. You've carried it for years. Let it carry you.\""], [["The Man, up a ladder", "I looked. It's worse. There's more of it than there was."], ["The Man, up a ladder", "I've seen you catch things."], []], 2)
	await say(s, [["The Man, up a ladder", "..."], ["The Man, up a ladder", "It's only ever been over my shoulder. I've never been over its."], ["The Man, up a ladder", "All right. One rung. ...Two."], [null, "steps"], ["The Man, up a ladder", "HEY! I CAN SEE THE BOTTOM OF EVERYTHING!"], ["Norb", "That's just the ground."]])
	put("man_down")
	s.g.place.drop("The Man, up a ladder")
	s.g.ui.toast("He got down", "He's left you the view.", UI.GREEN)


static func _mime(s: Story) -> void:
	var g := s.g
	var M := "The Mime, off duty"
	if at("mime") == 0:
		put("mime")
		await say(s, [[M, "Oh, thank goodness. A person. Sit down. Don't sit there. Sit anywhere. Do you want tea? I've got a kettle. It's a real one. How are YOU? Don't answer, I'll go first."], ["Norb", "...You can talk?"], [M, "Can I talk? I've never stopped. I came out talking. My mother said the doctor had to go and lie down."],
			["Norb", "But you're the Mime."], [M, "It was that or prison."], ["Norb", "For what?"], [M, "Talking. In the library. For six days."], [M, "So it's eight hours in the box, not a word, and then I come up here, and I let it all out. I talk to the pigeons. I talk to the kettle. The pigeons have asked me to talk to the kettle."],
			["Norb", "Is the box real?"], [M, "I pay RENT on it."]])
	if at("part_hook") > 0:
		if await WsMime.offer(s): return
		await say(s, [[[M, "You won't tell anyone, will you? I've got a reputation. It's that I don't have one."]], [[M, "I did wind today. Nobody clapped. One man buttoned his coat. That's BETTER than clapping."]], [[M, "Do you know what's the hardest one? Doing a mime who's happy at work."]]][_next("mime", 3)])
		return
	if at("iou") == 0:
		await say(s, [[M, "Did you come by the plank? Have you been over the BOWLING ALLEY yet? Don't look in the tin. Forget I said tin. What tin? I'm going to put the kettle on."]])
		return
	await say(s, [["Norb", "You owe me an aerial."], [M, "...Ah."], [M, "It was the finals. It was ONE night. And then it was the semi finals of something else, and then it was 1996."], [M, "I'll tell you what. I've got a new act, and nobody to show it to. Guess all three, and it's yours. And I won't say a word. Watch me. This is me not saying a word. Starting now. Now. NOW."]])
	await say(s, [["Norb", "He's leaning on something. He's pushing. He's really pushing. He's stopped. He's reading something, at eye height. He's gone red. He's... pulling."]])
	await quiz(s, ["\"You're trapped in a box!\"", "\"It's a door that says PULL.\"", "\"You're moving a piano!\""], [["Norb", "He's shaken his head. He's done a face. The face said \"everybody says box\"."], [], ["Norb", "He's shaken his head. He's miming a much smaller piano, being disappointed in me."]], 1)
	await say(s, [["Norb", "He's got something up to his ear. He's nodding. He's nodding. He's put it down on the table. He's walked around the chair. He's made a sandwich. He's picked it up again. He's STILL nodding."]])
	await quiz(s, ["\"You're listening to the sea!\"", "\"That's your mother, on the phone.\"", "\"You've lost an earring.\""], [["Norb", "He's mimed the sea. It's quieter than whatever THAT was."], [], ["Norb", "He's pointed at his ears. He's got no earrings. He's got very expressive ears."]], 1)
	await say(s, [["Norb", "He's sat down. He's not moving. One finger's going click, click. His mouth's come open. He's pushed his glasses up. He doesn't have glasses. He's leaned in. He's typed one word. He's laughed at it. ALONE."], ["Norb", "..."]])
	await quiz(s, ["\"A scientist!\"", "\"A pianist, but sad?\"", "\"...That's ME. You're doing ME.\""], [["Norb", "He's made a \"sort of\" with his hand."], ["Norb", "He's nodded at \"sad\"."], []], 2)
	await say(s, [[M, "YES! Oh, it's my best one. It's the children's favorite."], ["Norb", "You do me for children?"], [M, "They cheer at the end. When he gets up."], ["Norb", "..."], ["Norb", "Do I get up every time?"], [M, "Every time. It wouldn't be an act if he didn't."], [M, "Here. It's a good aerial. There was a man, with a tie on. He came up with it in a tin. He asked if I'd keep an eye on it. I said I'd be QUIET about it."]])
	Sound.play("item")
	g.place.remove("ws_aerial")
	g.place.put("ws_aerial", 4.2, 5.4, 60, {"bare": true}, u("ws_aerial", "A television", {"reach": 1.7}))
	g.place.things["ws_aerial"].bare = true
	_part(s, "hook")


# ================================================================ the Hollow

static func _dogs(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"ws_minutes":
			if WsPack.open():
				var i := await choose(s, ["Take the chair." if at("ball") != 5 else "\"About THE BALL...\"", "Read the minutes.", "Leave it."])
				if i == 0: await WsPack.session(s)
				if i != 1: return
			await say(s, [["Norb", "It's a stump. It's all claw marks, in columns. I can read it. Why can I READ it?"], ["Norb", "\"ITEM 1. THE MAILMAN. HE CAME BACK. WE TOLD HIM. HE CAME BACK.\""], ["Norb", "\"ITEM 2. WHO IS A GOOD BOY. NO AGREEMENT WAS REACHED. ALL PRESENT CLAIMED IT.\""], ["Norb", "\"ITEM 3. THE VACUUM. WE RISE AT DAWN.\""]])
		"ws_lost":
			if at("asked") == 0: g.bark("A shoe. A remote control. Mom's remote control. She blamed me. She docked me two points.")
			elif at("part_whistle") > 0: g.bark("They've started burying it all again. It's the only filing system that's fun.")
			else: await _dig(s)
		_:
			if at("asked") == 0: await _agenda(s)
			elif at("part_whistle") == 0: await say(s, [["The Clerk", "It is in the dirt pile. By the hedge. We'd help, but then it wouldn't be buried."]])
			else: await _ask_dog(s, id)


static func _agenda(s: Story) -> void:
	var g := s.g
	await say(s, [["Buddy", "Order. ORDER. Sit. Everybody's sitting. Good."], ["Buddy", "Item one. The mailman."], ["Gravy", "He came back."], ["Buddy", "He always comes back."], ["Princess", "I told him. I told him EVERY DAY. I told him through the door."], ["Mr. Business", "Motion to keep telling him."], ["Buddy", "All those in favor?"], [null, "cheer"], ["Buddy", "Carried."],
		["Buddy", "Item two. There is a man in the hedge. He's got a hat on."], ["Princess", "I don't like him. I don't like his feet."], ["Gravy", "I like him. I like everybody. I like the hedge."], ["The Clerk", "He is on file. N. Plunkett. Indoor. House trained since 1995."], ["Norb", "I can hear every WORD of this."],
		["Buddy", "Then you'll know how it works. State your business. You'll be asked one question."], ["Norb", "My dad left something here. In 1994. For me."], ["The Clerk", "Man with a tie. He's in the minutes. My great, great, great, great, great grandmother took them."], ["The Clerk", "\"HE SMELLED LIKE SOLDER. HE THREW THE BALL UNTIL IT WAS DARK. MOTION TO KEEP HIM. HE SAID HE HAD TO GET HOME.\""],
		["Buddy", "Carried anyway, I believe."], ["The Clerk", "Unanimously."], ["Buddy", "The question, then. Think carefully. Nobody's ever got it right."], ["Buddy", "Who's a good boy?"]])
	await quiz(s, ["\"I am.\"", "\"You are, Buddy.\"", "\"You ALL are.\""], [["Princess", "He's not. Look at the feet."], ["Mr. Business", "Objection. OBJECTION. I'd like that struck from the stump."], []], 2)
	await say(s, [["Buddy", "..."], ["Gravy", "..."], ["Princess", "..."], ["Mr. Business", "All of us?"], ["Norb", "All of you."], ["Buddy", "We've had that on the agenda since 1974."], ["The Clerk", "Item two is closed. I need a minute."], ["Buddy", "What your father left is in the pile. We buried it. It was a MARK OF RESPECT."], ["Norb", "Whereabouts in the pile?"], ["Buddy", "We're dogs."]])
	put("asked")


static func _dig(s: Story) -> void:
	var g := s.g
	await say(s, [["Norb", "It's in here somewhere. I'll be methodical. I'll use a grid."], ["Gravy", "He's digging. He's one of us. He's one of US."]])
	await g.play(Dig.new({}))
	await say(s, [["Norb", "It's a loudspeaker. A little one. There's teeth marks around the edge. They're very GENTLE teeth marks."], ["Norb", "\"FOR CHAMP.\" It's got a sticker of a dog on it. The dog's got a hat on."], ["Buddy", "The committee would like to make you a Good Boy. Provisionally."], ["Norb", "Is there a certificate?"], ["Buddy", "There's a smell."], ["Princess", "I STILL don't like the feet."]])
	_part(s, "whistle")
	s.g.ui.toast("Good Boy (Provisional)", "Eleven generations have applied. It isn't transferable to Mom's chart.", Color("ff9ad8"))


## They know everything. Nobody's ever asked.
static func _ask_dog(s: Story, id: String) -> void:
	var l: Array = {
		"ws_dog_buddy": [[["Norb", "When you stare at the corner, and there's nothing there. What IS it?"], ["Buddy", "It's the corner."], ["Norb", "..."], ["Buddy", "It's a good corner."]], [["Buddy", "You throw it. We bring it. You throw it again. We've been meaning to ask if you're all right."]], [["Buddy", "The night you came home in the wrong pants, we ALL saw. We said nothing. We barked. You said \"shush\"."]]],
		"ws_dog_princess": [[["Princess", "I bit a tire. It was moving. Write that down."]], [["Norb", "Why do you hate my feet?"], ["Princess", "They're dogs. That's what people call them. They've got no right."]], [["Princess", "I'm nine inches tall. I've never lost. Not once. Ask the vacuum."]]],
		"ws_dog_gravy": [[["Gravy", "You're back! You're BACK! It's been... how long's it been?"], ["Norb", "I only turned around."], ["Gravy", "It felt like years."]], [["Gravy", "I ate a birthday card. It was for somebody. It tasted like a secret."], ["Norb", "Whose birthday?"], ["Gravy", "I can't read."]], [["Gravy", "What's my favorite food? This is it. This, now. Whatever it is."]]],
		"ws_dog_business": [[["Mr. Business", "I've got eleven bones in long term dirt. I don't touch the principal."]], [["Mr. Business", "Sticks are up. Balls are flat. I'm out of SQUIRRELS completely."]], [["Norb", "Where'd you get the tie?"], ["Mr. Business", "Where'd you get the hat?"], ["Norb", "...Fair."]]],
		"ws_dog_clerk": [[["The Clerk", "I follow the mime home sometimes. He never shuts up."]], [["The Clerk", "For the record, the gnomes don't move. We move them. It's a different committee."]], [["The Clerk", "Your cat is on file. We don't open the file."]]],
	}[id]
	await say(s, l[_next(id, l.size())])


# ================================================================ behind the falls

static func _cave(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"ws_paint1": g.bark("\"SPIDERS (NICE).\" That's what a spider would write.")
		"ws_paint2": g.bark("\"NOTHING. HONEST.\" The two most guilty words in the language. I'm going that way.")
		"ws_case1":
			put("case1")
			await say(s, [["Norb", "It's crayon. \"CASE 1. WHO TAKES THE SOCKS? THE DRYER. I SAT IN THERE AND WAITED.\""], ["Norb", "She sat in the dryer. For the truth. Whoever this is, I'd follow her into battle."]])
		"ws_case2":
			put("case2")
			await say(s, [["Norb", "\"CASE 2. WHY ARE THE FALLS SO SHORT? THE MAN WENT HOME FOR LUNCH.\""], ["Norb", "And he never came back. That's four feet of waterfall and one sandwich. It all fits."]])
		"ws_case3":
			put("case3")
			await say(s, [["Norb", "\"CASE 3. WHO IS UNDER MY BED? ME. IT'S NICE DOWN THERE.\""], ["Norb", "..."], ["Norb", "It IS nice down there."]])
		"ws_bboard":
			var known := "portrait" in G.clues or s.at_least("after")
			await say(s, [["Norb", "It's a board. It's got string. It's got the string in the right places. It's knitting wool. It's pink."], ["Norb", "\"THIS CLUBHOUSE BELONGS TO B. AGE 8. NO GROWN UPS. THIS MEANS YOU.\""], ["Norb", "And there's a list. \"THINGS I AM NOT SCARED OF. 1. THE DARK. 2. FROGS. 3. WHOEVER IS READING THIS.\""],
				["Norb", "B. \"B., the not scared.\" ...Barb the Unafraid."] if known else ["Norb", "B. Who's B.? She writes like a shopping list. I KNOW that shopping list."],
				["Norb", "She had a board. She had string, and a clubhouse, and nobody believed her about the dryer."] if known else ["Norb", "I'd have liked B. We'd have got NOTHING done."]])
			put("b")
		"ws_den": g.bark("A pencil. A candle. A jar, with holes in the lid, and a label: \"NOT A FROG\". She's thought of everything.")
		"ws_tin":
			if at("case1") + at("case2") + at("case3") < 3:
				await say(s, [["Norb", "It's locked. It's got a card on it. \"TO OPEN: SOLVE THREE CASES. THE ANSWERS ARE ON THE WALLS. ASK THE EXPERT.\""], ["Norb", "There's notes pinned up. I've found %d. One's by the spiders. One's where there's nothing, honest. One's in here." % (at("case1") + at("case2") + at("case3"))]])
				return
			await say(s, [["Norb", "\"WHO TAKES THE SOCKS?\""]])
			await quiz(s, ["The government.", "The dryer.", "The left foot. It's always been the LEFT foot."], [["Norb", "That's what I'd have said. It isn't my clubhouse."], [], ["Norb", "It didn't open. I still think I'm onto something."]], 1)
			await say(s, [["Norb", "\"WHY ARE THE FALLS SO SHORT?\""]])
			await quiz(s, ["Somebody stole the other half.", "They're tall falls, a long way off.", "The man went home for lunch."], [["Norb", "No. That's a different case. That's MY case."], ["Norb", "I'm standing under them. I've got one in my eye."], []], 2)
			await say(s, [["Norb", "\"WHO IS UNDER MY BED?\""]])
			await quiz(s, ["She is.", "A monster.", "Dad's other suitcase."], [[], ["Norb", "She'd have put him on the list. Under frogs."], ["Norb", "No. That's under MY bed."]], 0)
			await say(s, [[null, "clunk"], ["Norb", "It's a glass tube. It's wrapped in a sock. One sock. \"FOR CHAMP.\""], ["Norb", "And there's a note, from Dad. \"SHE SHOWED ME THIS PLACE THE SUMMER WE MET. YOU'RE HER ALL OVER. ASK HER ABOUT IT SOME TIME. ASK HER ANYTHING.\""],
				["Norb", "..."], ["Norb", "I've never asked her anything. I've asked her what's for dinner."] if "portrait" in G.clues or s.at_least("after") else ["Norb", "Ask who? He's left out the most important bit. That's just bad FILING, Dad."]])
			g.place.remove("ws_tin")
			_part(s, "goggles")


# ================================================================ the meeting

static func _meet(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"ws_weight": g.bark("It's a stapler. It's holding down the agenda. The agenda says \"HOLD DOWN THE AGENDA\".")
		"ws_motions": await say(s, [["Norb", "\"MOTION: THAT THE ESCALATOR ONLY GO UP. CARRIED.\""], ["Norb", "\"MOTION: THAT IT BE NOON. CARRIED.\" That's why it's always NOON in there."], ["Norb", "\"MOTION: LUNCH. TABLED.\" That's the saddest one."]])
		"ws_carried": await say(s, [["Norb", "\"1979: HOT DOG BUNS TO COME IN EIGHTS. HOT DOGS TO COME IN TENS.\" It was them."], ["Norb", "\"1983: THURSDAY TO FEEL LIKE FRIDAY. FAILED.\""], ["Norb", "\"1991: ONE SOCK.\" It doesn't say what ABOUT it."], ["Norb", "Everything I've ever been angry about was decided in this room. By people who wanted to go home."]])
		"ws_tin":
			await say(s, [["Norb", "\"FOR CHAMP.\" There's a page of minutes folded around it."], ["Norb", "\"OCTOBER 1994. A MR. W. PLUNKETT CAME IN BY MISTAKE. HE STAYED ELEVEN MINUTES. HE HAD A TIN WITH HIM.\""], ["Norb", "\"MOTION: THAT A BOY SHOULD HAVE A RADIO.\""], ["Norb", "\"CARRIED. NOBODY ABSTAINED. ROGER CRIED.\""], ["Norb", "..."], ["Norb", "It's a transformer. It's heavy. It's the heaviest one so far."]])
			g.place.remove("ws_tin")
			_part(s, "badge")


static func _seat(s: Story, who: String) -> void:
	var g := s.g
	if at("adjourned") > 0:
		await say(s, {"The Chair, 1978": [["The Chair, 1978", "We're not in a meeting. We're having a pause. It's completely different. Nobody's taking minutes."], ["Joan, minutes", "I'm taking a few."]], "Joan, minutes": [["Joan, minutes", "I went to the window. There's a parking lot. I've written it down. \"PARKING LOT.\""]],
			"Roger": [["Roger", "I called my wife. She said, \"You're early.\""]], "The Intern": [["The Intern", "I'm sixty four. I've had a performance review. They said I've got potential."]], "Somebody's Husband": [["Somebody's Husband", "I only came in to pick her up. In 1991. I've grown very fond of Roger."]]}[who])
		return
	if at("sat") == 0:
		put("sat")
		await say(s, [["The Chair, 1978", "Ah. You're from Upstairs."], ["Norb", "...Am I?"], ["The Chair, 1978", "He's from Upstairs. Joan, put that he's from Upstairs."], ["Joan, minutes", "\"A man came in. He's from Upstairs.\""], ["Norb", "What's the meeting about?"], ["Roger", "Oh, we can't get into that now."], ["The Chair, 1978", "It was called for nine o'clock. On a Monday. In 1978."], ["Norb", "Who called it?"], ["The Chair, 1978", "..."], ["Joan, minutes", "..."], ["The Intern", "We thought it was you."],
			["The Chair, 1978", "It can't end until every item's dealt with. That's the rule. Sit down. You'll need to nod when it's a nod, and you'll need to keep VERY still when anybody says \"volunteer\"."]])
	else: await say(s, [["The Chair, 1978", "Shall we pick it up from the top?"], ["Roger", "Let's."]])
	while true:
		var k := await g.play(Nod.new({}))
		if k >= 0.6 or g.robot: break
		await say(s, [["The Chair, 1978", "I'm sensing you've got a lot of energy."], ["Joan, minutes", "I've put him down for the bake sale. All of it."]] + ([["Somebody's Husband", "It's all right. Just do what Roger does. He nods with his WHOLE neck."]] if at("nods") > 0 else [["Norb", "Can we go from the top?"]]))
		put("nods", at("nods") + 1)
		if at("nods") >= 3: # they're nothing if not patient
			await say(s, [["The Chair, 1978", "You know what? Let's take that all as read."]])
			break
	await say(s, [["The Chair, 1978", "Well. That's everything on the list."], ["Joan, minutes", "That's... that's never happened."], ["The Chair, 1978", "There's just the one thing left. I have to ask it. I ask it every day. Somebody always says something."], ["The Chair, 1978", "Is there any other business?"]])
	await quiz(s, ["\"What about parking?\"", "\"Well, actually...\"", "\"...No.\""], [["Roger", "Oh, he's right. What ABOUT parking?"], ["Norb", "No. NO. Put it down, Norb. Put the finger down."], []], 2)
	await say(s, [["The Chair, 1978", "..."], ["Joan, minutes", "..."], ["Roger", "..."], ["The Intern", "He said \"no\"."], ["The Chair, 1978", "Then that's the end of the meeting."], [null, "door"], ["Joan, minutes", "I don't know how to write that down."], ["Somebody's Husband", "What do we do now?"], ["The Chair, 1978", "I believe people go home."], ["Roger", "..."], ["The Chair, 1978", "..."], ["Roger", "Same time tomorrow?"], ["The Chair, 1978", "Oh, thank God. Yes."],
		["The Chair, 1978", "There's something of yours in the back, sir. A man left it. We had a vote about it."]])
	put("adjourned")
	g.place.unlock("ws_meetarch")
	g.ui.toast("The meeting's over", "It ran forty years over. The door at the back's open.", UI.GREEN)


# ================================================================ the balloon

static func _crew(s: Story, who: String) -> void:
	var g := s.g
	if G.place == "pudding":
		await say(s, [[["Weatherman Dell", "It's very low down, isn't it? The ground."], ["Weatherman Nell", "I trod in some. It's soft."]], [["Weatherman Nell", "A man gave me a dollar, and told me to buy a pretzel. It's four dollars. What happened?"]], [["Weatherman Dell", "Is it always this loud? There's a man over there not saying anything. It's deafening."]]][_next("ground", 3)])
		return
	if at("crewmet") == 0:
		put("crewmet")
		await say(s, [["Norb", "Who are you?"], ["Weatherman Dell", "Weatherman Dell. Weatherman Nell. We're the weather balloon."], ["Norb", "..."], ["Norb", "The what?"], ["Weatherman Nell", "The weather balloon. Launched October, 1974. We were told to stay up till we heard. We haven't heard."], ["Weatherman Dell", "The radio's stuck. It only gets accordion."],
			["Norb", "Every time I saw a light. Every single time. The Bureau wrote back, and said it was a balloon."], ["Weatherman Dell", "That'd be us."], ["Norb", "They were telling the truth?"], ["Weatherman Nell", "Are you all right? You've gone the color of a cloud."], ["Norb", "I need to sit down. I need to sit down on the sky."],
			["Weatherman Dell", "Well, this is an honor. We've got a whole book about you."], ["Norb", "About me?"], ["Weatherman Dell", "It's on the desk."]])
		return
	if at("logs") == 0:
		await say(s, [["Weatherman Nell", "Have a look at the desk. Go on. It's our best work."]])
		return
	if at("part_balloon") == 0:
		await say(s, [["Weatherman Dell", "Your dad's tin? It's in with the ballast. It's been keeping us level."], ["Weatherman Nell", "You can have it. Only, we'll tip. You'll have to stand where it stood."]])
		return
	if at("crew") == 0:
		await say(s, [["Weatherman Dell", "Sir? You've got a radio, down there. You talk to people."], ["Weatherman Nell", "We've only ever wanted to ask. Are we meant to come down?"]])
		var i := await choose(s, ["\"Stay up. Somebody's got to watch.\"", "\"Come down. You've done it. It's done.\""])
		put("crew", i + 1)
		if i == 0: await say(s, [["Weatherman Nell", "Oh, I HOPED you'd say that."], ["Weatherman Dell", "We'd only be underfoot."], ["Weatherman Nell", "We'll keep an eye on you. We always have. You left your dish light on, last Tuesday. We didn't like to say."]])
		else: await say(s, [["Weatherman Dell", "..."], ["Weatherman Dell", "Down."], ["Weatherman Nell", "I left a pie in the oven, Dell."], ["Weatherman Dell", "We'll follow you. We'll just get our coats. Is there still a park?"], ["Norb", "It's got a pond in it. There's no ducks."], ["Weatherman Nell", "Then it's just how we left it."]])
		return
	await say(s, [[["Weatherman Dell", "Tonight: dark. Tomorrow: a bit of light, then dark."]], [["Weatherman Nell", "You wave at us sometimes. With a coat hanger. We always wave back."]], [["Weatherman Dell", "There's a sandwich on top of the bus. It's been there since spring. We're ROOTING for it."]]][_next("crew", 3)] if at("crew") == 1 else [["Weatherman Nell", "We're just getting our coats. It's been forty four years. They're under everything."]])


static func _sky(s: Story, id: String) -> void:
	var g := s.g
	match id:
		"ws_scope": await g.play(View.new({}))
		"ws_logs":
			if at("logs") == 0:
				put("logs")
				await say(s, [["Norb", "\"UNIDENTIFIED OBJECT, ON A LAWN. HAT ON. WAVING A WIRE.\""], ["Norb", "\"SAME OBJECT. IT'S SHOUTING. WE THINK IT'S FRIENDLY.\""], ["Norb", "\"OBJECT CAME OUT AT 2:14 AM. LOOKED UP. WENT IN. CAME OUT WITH A SANDWICH.\""], ["Norb", "There's hundreds of them. They're all me. I'm their UFO."],
					["Weatherman Nell", "You're the most reliable sighting we've got."], ["Norb", "So it was always you. I was looking up at you, and you were looking down at me. Every light I EVER saw. Two hundred and twelve reports."], ["Weatherman Dell", "Two hundred and one."], ["Norb", "What?"], ["Weatherman Dell", "We checked. Two hundred and one of those were us."], ["Norb", "..."], ["Norb", "What about the other eleven?"], ["Weatherman Nell", "Oh, we don't know WHAT those were."], ["Weatherman Dell", "We closed the curtain."], ["Norb", "YES!"]])
				G.cred += 1
			else: g.bark("Two hundred and one balloons. And eleven. I'm having \"ELEVEN\" printed on a shirt.")
		"ws_ballast":
			if at("part_balloon") > 0: g.bark("I've left them my other sandal. It's the right weight. It's a very serious sandal.")
			elif at("logs") == 0: g.bark("Sandbags. And one tin, with a bow on it. \"DO NOT MOVE. IT'S KEEPING US LEVEL. ASK FIRST.\"")
			else:
				await say(s, [["Norb", "There it is. \"FOR CHAMP.\" It's wedged in between two sandbags."], ["Weatherman Dell", "He came up on the wire. Man with a tie. He said, \"Would you mind something for my boy?\" We said we'd be up here anyway."], ["Weatherman Nell", "Right. When you lift it, we'll tip. Lean the other way till Dell's tied something on."], ["Norb", "I've trained for this. I've been leaning the other way my whole life."]])
				await g.play(Balance.new({"title": "HOLD HER LEVEL", "hint": "keep her level", "far": 11.0, "sky": true, "lines": ["There goes the kettle.", "That's my house. That's my house, but sideways.", "Dell! TIE FASTER!"], "oops": "OTHER way! The other way!"}))
				await say(s, [["Weatherman Dell", "Got it! What did you tie on, Nell?"], ["Weatherman Nell", "His shoe."], ["Norb", "...That's a sandal."], ["Norb", "It's a crystal. It's the size of a tooth. This is the bit that HEARS things."]])
				_part(s, "balloon")


# ================================================================ the small games

class Paper extends Mini:
	## Something that's written on paper, by hand.
	const INK := Color("2a3a6a")

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func sheet(r: Rect2, c := Color("efe6c8")) -> void:
		draw_rect(r.grow(6), Color(0, 0, 0, 0.45))
		draw_rect(r, c)

	func hand(p: Vector2, s: String, px: int, c := INK, w := -1.0, tall := 9999.0) -> void: # `tall`: how much room there is for it
		if tall < 9000.0: px = fit(Kit.hand, s, px, w, tall)
		draw_multiline_string(Kit.hand, p, s, HORIZONTAL_ALIGNMENT_LEFT, w, px, -1, c)


class Book extends Paper:
	## Dad's notebook. A drawing on the left, and what it needs on the right.
	var chosen := ""
	var n := 0
	var no := 0.0

	func begin() -> void:
		var l: Array = o.pages
		for i in l.size(): # open at one he can do something about
			if Workshop.can_make(l[i]):
				n = i
				return
		for i in l.size():
			if Workshop.at("made_" + l[i]) == 0:
				n = i
				return

	func auto() -> void:
		if Workshop.can_make(o.pages[n]): chosen = o.pages[n]
		end(1.0 if chosen != "" else 0.0)

	func step(dt: float) -> void:
		no -= dt

	func flip_to(way: int) -> void:
		n = posmod(n + way, o.pages.size())
		Sound.play("paper")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_right"): flip_to(1)
		elif e.is_action_pressed("g_left"): flip_to(-1)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and (mouse_at(e).x < area.position.x or mouse_at(e).x > area.end.x):
			flip_to(1 if mouse_at(e).x > area.end.x else -1)
		elif Mini.pressed(e):
			if Workshop.can_make(o.pages[n]):
				chosen = o.pages[n]
				Sound.play("good")
				end(1.0)
			else:
				no = 0.5
				Sound.play("bonk", -8.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(640)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var k: String = o.pages[n]
		var q: Dictionary = Workshop.GADGETS[k]
		var made: bool = Workshop.at("made_" + k) > 0
		var L := Rect2(area.position, Vector2(436, 500))
		var R := Rect2(area.position + Vector2(444, 0), Vector2(436, 500))
		sheet(L)
		sheet(R)
		for i in 15:
			for r: Rect2 in [L, R]: draw_line(r.position + Vector2(14, 74 + i * 28), r.position + Vector2(422, 74 + i * 28), Color(0.4, 0.55, 0.8, 0.22), 1.0)
		hand(L.position + Vector2(26, 46), "PAGE %d" % (Workshop.ORDER.find(k) + 1), 30)
		_sketch(k, L.position + Vector2(218, 190))
		var px := 27
		while px > 18 and Kit.hand.get_multiline_string_size(q.dad, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > L.size.x - 48.0: px -= 1 # he wrote right up to the fold
		hand(L.position + Vector2(26, 356), q.dad, px)
		hand(R.position + Vector2(24, 46), (q.name as String).to_upper(), 28, Color("8a2a2a"), 400)
		if made:
			hand(R.position + Vector2(24, 104), "Built it.", 30, Color("2a6a3a"))
			var got: bool = Workshop.at("part_" + k) > 0
			hand(R.position + Vector2(24, 156), ("It got me: " + (q.part as String).to_lower() + ".") if got else "Now to USE it.", 27, INK, 390)
			if not got: hand(R.position + Vector2(24, 206), {"key": "Across Gravy Boulevard from the bowling.", "hook": "The pipe, on the side of the Gulp 'n' Go.", "whistle": "The hedge, in the park, behind the diner.", "goggles": "Route 9. Behind the falls.", "badge": "Pudding Plaza. The beige door.", "balloon": "WPUD Hill. The winch by the mast."}[k], 27, INK, 390)
		else:
			var have := Workshop.pick(k)
			var y := 88.0
			for i in 3:
				var ok: bool = have[i] != ""
				var c := Color("2a6a3a") if ok else INK
				draw_rect(Rect2(R.position + Vector2(24, y), Vector2(22, 22)), c, false, 2.5)
				if ok: draw_polyline(PackedVector2Array([R.position + Vector2(27, y + 11), R.position + Vector2(34, y + 19), R.position + Vector2(50, y - 5)]), c, 4.0)
				hand(R.position + Vector2(60, y + 19), q.needs[i][0], 25, c, 350)
				var under: String = ("(" + Loot.FINDS[have[i]][0] + ")") if ok else "Try: " + str(q.needs[i][2]) + "."
				hand(R.position + Vector2(60, y + 47), under, 22, Color("6a6a7a") if not ok else c, 350)
				if not ok:
					var like: Array = q.needs[i][1].slice(0, 3).map(func(f: String) -> String: return (Loot.FINDS[f][0] as String).to_lower())
					hand(R.position + Vector2(60, y + 71), "Like: " + ", ".join(like) + ".", 20, Color("6a6a7a"), 350)
				y += 118.0
			if "" not in have: hand(R.position + Vector2(24, 470), "I've got all of it. I've got ALL of it.", 26, Color("2a6a3a"))
			elif no > 0.0: hand(R.position + Vector2(24, 470), "Not yet. Drawers. Bins. DRAWERS.", fit(Kit.hand, "Not yet. Drawers. Bins. DRAWERS.", 26, 366), Color("a8443a"))
		var can: bool = Workshop.can_make(k)
		middle(Vector2(area.get_center().x, area.position.y + 532), "%s: turn the page      %s%s: put it down" % [Controls.key("move"), (Controls.key("use") + ": BUILD IT      ") if can else "", Controls.key("back")], 22, UI.TEXT)

	func _sketch(k: String, c: Vector2) -> void:
		var i := INK
		var l := func(pts: Array, w := 3.0) -> void:
			var a := PackedVector2Array()
			for p: Vector2 in pts: a.append(c + p)
			draw_polyline(a, i, w)
		match k:
			"key":
				draw_arc(c + Vector2(-90, 0), 42, 0, TAU, 30, i, 4.0)
				draw_arc(c + Vector2(-90, 0), 20, 0, TAU, 20, i, 3.0)
				l.call([Vector2(-48, 0), Vector2(110, 0)], 5.0)
				for x in 4: l.call([Vector2(40 + x * 22, 0), Vector2(40 + x * 22, 24 + (x % 2) * 16)], 5.0)
				l.call([Vector2(-20, -30), Vector2(20, 30)])
				l.call([Vector2(20, -30), Vector2(-20, 30)])
			"hook":
				l.call([Vector2(-120, 80), Vector2(-20, 10), Vector2(40, 40), Vector2(110, -50)], 5.0)
				draw_arc(c + Vector2(110, -74), 24, -2.4, 1.6, 20, i, 5.0)
				for p: Vector2 in [Vector2(-20, 10), Vector2(40, 40)]: draw_circle(c + p, 8, i)
				l.call([Vector2(60, 100), Vector2(60, -110), Vector2(140, -110)], 2.0)
			"whistle":
				draw_arc(c + Vector2(20, 10), 46, 0, TAU, 30, i, 4.0)
				l.call([Vector2(-24, -6), Vector2(-110, -30), Vector2(-104, 6), Vector2(-24, 22)], 4.0)
				for s in 3: draw_arc(c + Vector2(76, -30), 24.0 + s * 20, -0.9, 0.6, 12, i, 3.0)
				l.call([Vector2(-60, 110), Vector2(-60, 80), Vector2(-20, 80), Vector2(-10, 64), Vector2(6, 80), Vector2(-6, 92), Vector2(-20, 92), Vector2(-20, 110)], 2.5)
			"goggles":
				for x: float in [-55, 55]:
					draw_arc(c + Vector2(x, 0), 46, 0, TAU, 30, i, 5.0)
					draw_arc(c + Vector2(x, 0), 14, 0, TAU, 16, i, 3.0)
				l.call([Vector2(-101, 0), Vector2(-150, -14)], 4.0)
				l.call([Vector2(101, 0), Vector2(150, -14)], 4.0)
				for x in 5: l.call([Vector2(-60 + x * 30, 70), Vector2(-66 + x * 30, 100)], 2.5)
			"badge":
				l.call([Vector2(-80, -40), Vector2(80, -40), Vector2(80, 70), Vector2(-80, 70), Vector2(-80, -40)], 4.0)
				l.call([Vector2(-40, -40), Vector2(0, -120), Vector2(40, -40)], 3.0)
				draw_arc(c + Vector2(-40, 10), 20, 0, TAU, 20, i, 3.0)
				for y in 3: l.call([Vector2(0, -10 + y * 22), Vector2(60, -10 + y * 22)], 2.5)
			"balloon":
				draw_arc(c + Vector2(0, -50), 62, 0, TAU, 36, i, 4.0)
				l.call([Vector2(-44, -6), Vector2(-26, 70), Vector2(26, 70), Vector2(44, -6)], 3.0)
				l.call([Vector2(-26, 70), Vector2(-26, 104), Vector2(26, 104), Vector2(26, 70)], 4.0)
				draw_arc(c + Vector2(-8, 62), 8, 0, TAU, 12, i, 3.0) # one tall, one small
				draw_arc(c + Vector2(12, 66), 5, 0, TAU, 12, i, 3.0)
				for s in 3: draw_arc(c + Vector2(-120 + s * 120, 110 + (s % 2) * 8), 18, PI, TAU, 10, i, 2.0)


class Solder extends Mini:
	## Hold it till it's hot enough, and let go before it's too hot. Three joints.
	var n := 0
	var heat := 0.0
	var on := false
	var said := ""
	var pause := 0.0
	var smoke: Array = []

	func low() -> float:
		return 0.62

	func high() -> float:
		return low() + Workshop.by(0.27, 0.19)

	func auto() -> void:
		n = 3
		end(1.0)

	func step(dt: float) -> void:
		for q: Array in smoke.duplicate():
			q[0] += Vector2(q[2], -60.0) * dt
			q[1] -= dt
			if q[1] <= 0.0: smoke.erase(q)
		if ended: return
		if pause > 0.0:
			pause -= dt
			heat = maxf(0.0, heat - dt * 1.4)
			if pause <= 0.0 and n >= 3: end(1.0, 0.2)
			return
		var held := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if not held and t < 0.3: return
		if held and t > 0.3:
			if not on: Sound.play("tick", -8.0)
			on = true
			heat += dt * Workshop.by(0.42, 0.62) * (1.0 + n * 0.16)
			if randf() < dt * 14.0: smoke.append([_joint(n), 0.9, randf_range(-14, 14)])
			if heat >= 1.0: _let_go()
		elif on: _let_go()

	func _let_go() -> void:
		on = false
		pause = 1.0
		if heat >= low() and heat <= high():
			n += 1
			said = ["That's a joint. That's a BEAUTIFUL joint.", "Shiny. You could eat off it. Don't.", "And that's the last one."][n - 1]
			Sound.play("good")
		elif heat > high():
			said = Fresh.of(["That's on fire. A bit.", "Too hot. That smell's either flux, or hat.", "Blow on it. BLOW on it."])
			Sound.play("fizz")
		else:
			said = "Not hot enough. Hold it on there longer."
			Sound.play("bonk", -8.0)

	func _joint(i: int) -> Vector2:
		return area.position + Vector2(200 + mini(i, 2) * 240, 236)

	var board: Scenery
	var blob: Scenery
	var iron: Scenery

	func _board() -> void:
		board = Scenery.new(self, Vector2(800, 312), 0, {"tilt": 76.0})
		board.ground(Color("7a5a40"), 1, 2.0)
		var s_ := sin(deg_to_rad(76.0))
		var at := func(x: float, y: float, h := 0.1) -> Vector3: return board.floor_at(x, y) + Vector3(0, h, 0)
		board.m.box(at.call(400, 160, 0.05), Vector3(9.4, 0.1, 3.5), Color("2f6a4a")).box(at.call(400, 160, 0.03), Vector3(9.5, 0.08, 3.6), Color("1c4430"))
		for i in 9: board.m.box(at.call(80 + i * 80, 160 + (i % 3) * 8), Vector3(0.05, 0.03, 2.4 / s_ - (i % 4) * 0.2), Color("c8a04a"))
		for i in 2: board.m.box(at.call(280 + i * 240, 174, 0.11), Vector3(3.2, 0.03, 0.09), Color("c8a04a"))
		for i in 3: board.m.cyl(at.call(160 + i * 240, 174, 0.1), 0.42, 0.42, 0.04, Color("b08a4a"), 0, 0, 24).cyl(at.call(160 + i * 240, 174, 0.13), 0.3, 0.3, 0.03, Color("4a4a50"), 0, 0, 24).bar(at.call(160 + i * 240, 174, 0.13), at.call(160 + i * 240, 174, 0.34), 0.05, Color("c8ccd0"))
		for q: Array in [[280, 100], [520, 246], [690, 96]]: # a chip, or something like one
			board.m.box(at.call(q[0], q[1], 0.22), Vector3(1.1, 0.2, 0.5), Color("22242a"))
			for i in 5: for z: float in [-0.3, 0.3]: board.m.box(at.call(q[0], q[1], 0.14) + Vector3(-0.44 + i * 0.22, 0, z), Vector3(0.06, 0.08, 0.14), Color("c8ccd0"))
		for q: Array in [[96, 90, "4a7ab8"], [280, 246, "c84a3a"], [400, 92, "4a7ab8"], [640, 250, "3a3a42"], [748, 230, "c84a3a"]]: board.m.cyl(at.call(q[0], q[1], 0.1), 0.17, 0.17, 0.5, Color(q[2]), 0, 0, 16).cyl(at.call(q[0], q[1], 0.6), 0.15, 0.15, 0.02, Color("c8ccd0"), 0, 0, 16)
		for q: Array in [[180, 250], [600, 92], [90, 246]]: # stripes
			board.m.bar(at.call(q[0] - 26, q[1], 0.2), at.call(q[0] + 26, q[1], 0.2), 0.09, Color("d8c090"), 0, 0, 10)
			for i in 3: board.m.bar(at.call(q[0] - 15 + i * 12, q[1], 0.2), at.call(q[0] - 11 + i * 12, q[1], 0.2), 0.095, [Color("a83a2a"), Color("4a3a8a"), Color("d8a030")][i], 0, 0, 10)
		blob = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.2, 0), Vector3(0.31, 0.2, 0.3), Color("d8dce0"), 0, 0.1).ball(Vector3(-0.1, 0.3, 0.16), Vector3(0.08, 0.06, 0.06), Color.WHITE, 0, 0.8).done()), Vector2(130, 70), {"tilt": 40.0})
		iron = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(0, 3.13, 0), Vector3(0, 2.9, 0), 0.02, Color("ffb060"), 0, 0.8, 10, 0.07).bar(Vector3(0, 2.9, 0), Vector3(0, 1.8, 0), 0.08, Color("a8b0b8"), 0, 0, 12).bar(Vector3(0, 1.8, 0), Vector3(0, 1.66, 0), 0.2, Color("2a2a30"), 0, 0, 14).bar(Vector3(0, 1.66, 0), Vector3(0, 0.3, 0), 0.17, Color("3a5a9a"), 0, 0, 14, 0.14).bar(Vector3(0, 0.3, 0), Vector3(0.1, -0.2, 0), 0.04, Color("2a2a30")).done()), Vector2(130, 260), {"tilt": 0.0})

	func _draw() -> void:
		frame(o.title, "Hold %s till it's in the green. Then let go." % Controls.key("use"))
		var b := Rect2(area.position + Vector2(90, 96), Vector2(700, 250))
		if board == null: _board()
		board.show(self, area.position + Vector2(40, 62))
		for i in 3:
			var p := _joint(i)
			var hot := heat if i == n else 0.0
			if i < n: blob.stand(self, p + Vector2(0, 25))
			else: draw_circle(p, 17, Color(Color("ff8a3a"), hot))
			var wide_ := Kit.ui.get_string_size(o.bits[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x + 16
			draw_rect(Rect2(p + Vector2(-wide_ / 2, -76), Vector2(wide_, 30)), Color(0.05, 0.12, 0.08, 0.85)) # over the tracks, or it can't be read
			middle(p + Vector2(0, -54), o.bits[i], 21, UI.TEXT if i <= n else UI.DIM)
		if n < 3: # the iron
			var tip := _joint(n) + (Vector2(6, 6) if on else Vector2(34, 40))
			draw_set_transform(tip, -0.74)
			iron.stand(self, Vector2(0, 246), Rect2())
			draw_set_transform(Vector2.ZERO)
			draw_circle(tip, 6, Color("ffb060"))
		for q: Array in smoke: draw_circle(q[0], 10.0 + (0.9 - q[1]) * 26.0, Color(0.8, 0.8, 0.85, q[1] * 0.22))
		var r := Rect2(area.position + Vector2(140, 384), Vector2(600, 34))
		draw_rect(r, Color("0a0c0d"))
		draw_rect(Rect2(r.position + Vector2(low() * 600, 0), Vector2((high() - low()) * 600, 34)), Color(0.3, 0.8, 0.5, 0.75))
		draw_rect(Rect2(r.position, Vector2(minf(heat, 1.0) * 600, 34)), Color(1.0, 0.6, 0.25, 0.75))
		draw_rect(r, UI.LINE, false, 2.0)
		if said != "" and (pause > 0.0 or ended): middle(Vector2(area.get_center().x, area.position.y + 462), said, 26, UI.TEXT, Kit.hand)


class Balance extends Mini:
	## He leans one way, and he has to lean the other. It can't be lost, only taken slowly.
	var lean := 0.0
	var push := 0.0
	var pull := 0.0
	var next := 0.0
	var way := 0.0
	var oops := 0.0

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended: return
		oops -= dt
		next -= dt
		if next <= 0.0:
			next = randf_range(0.9, 1.9)
			pull = randf_range(0.35, 1.0) * (1.0 if randf() < 0.5 else -1.0) * Workshop.by(0.42, 0.75)
		var s := Controls.stick().x
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): s = clampf((get_local_mouse_position().x - size.x / 2) / 160.0, -1.0, 1.0)
		push += (pull + lean * 0.9 + s * 2.5) * dt
		push *= 1.0 - minf(1.0, dt * 1.9)
		lean += push * dt
		if absf(lean) < 0.72: way += dt * (1.0 - absf(lean) * 0.6)
		if absf(lean) > 1.0:
			lean = signf(lean) * 0.25
			push = 0.0
			pull = 0.0
			way = maxf(0.0, way - 1.6)
			oops = 1.3
			Sound.play("creak")
		if way >= float(o.far):
			Sound.play("win")
			end(1.0, 0.6)

	var back_: Scenery
	var thing: Scenery # what's under him

	func _back(up: bool) -> void:
		var b := Kit.Mesher.new()
		if up: # the shed, a long way over the town
			back_ = Scenery.new(self, Vector2(832, 398), 0, {"tilt": 64.0, "night": true, "dim": 0.8, "aloft": true})
			back_.ground(Looker.ground(Color("36503e")), 6, 2.0)
			for y: float in [96.0, 300.0]: back_.m.box(back_.floor_at(416, y) + Vector3(0, 0.01, 0), Vector3(12, 0.03, 0.4), Color("3a3c48"), 7)
			back_.m.box(back_.floor_at(560, 200) + Vector3(0, 0.01, 0), Vector3(0.4, 0.03, 7), Color("3a3c48"), 7)
			for i in 27:
				var by := Looker.speck(i)
				var x := 26.0 + (i % 9) * 98.0 + (by.x - 0.5) * 30.0
				if absf(x - 560.0) < 44.0: continue
				var at := back_.floor_at(x, [40.0, 196.0, 372.0][i / 9] + (by.y - 0.5) * 26.0)
				var c: Color = [Color("8a9ab0"), Color("a88a80"), Color("8aa094"), Color("b0a088")][int(by.y * 97.0) % 4]
				var wide := 0.52 + 0.3 * by.x
				var tall := 0.28 + 0.16 * by.y
				back_.m.box(at + Vector3(0, tall / 2.0, 0), Vector3(wide, tall, 0.5), c).gable(at + Vector3(0, tall, 0), Vector3(wide + 0.1, 0.24, 0.62), Looker.ground([Color("6a4a4a"), Color("4a4a60"), Color("5a5046")][int(by.x * 89.0) % 3], 0.9), 0, c)
				if i % 3: back_.m.box(at + Vector3(0.1, 0.18, 0.26), Vector3(0.14, 0.14, 0.02), Color("ffd890"), 0, 1.6)
			for i in 60:
				var on := Looker.speck(i + 40) * Vector2(832, 398)
				if absf(on.y - 96.0) < 22.0 or absf(on.y - 300.0) < 22.0 or absf(on.x - 560.0) < 22.0: continue
				var big := 0.11 + 0.03 * (i % 4)
				back_.m.ball(back_.floor_at(on.x, on.y) + Vector3(0, 0.1, 0), Vector3(big, big * 1.2, big), Looker.ground(Color("2c4a38"), 0.6), 20, 0, 5, 7)
			b.box(Vector3(0, 0.3, 0), Vector3(5.1, 0.26, 1.6), Color("a87a48"), 1).box(Vector3(0, 0.44, 0), Vector3(5.3, 0.06, 1.8), Color("8a5e34"), 17)
			for x: float in [-1.0, 1.0]: b.bar(Vector3(x * 2.4, 0.46, 0.3), Vector3(x * 1.2, 3.45, 0), 0.035, Color("d8c8a0"), 15)
			for i in 7: b.ball(Vector3(-1.5 + i * 0.5, 3.62 + (i % 2) * 0.34, -0.2), Vector3(0.38, 0.46, 0.38), [Color("d85a5a"), Color("e8c04a"), Color("5aa8c8"), Color("7ab86a"), Color("b87ac8")][i % 5], 0, 0.1)
			thing = Scenery.alone(self, Kit.show(b.done()), Vector2(440, 400))
		else:
			back_ = Scenery.new(self, Vector2(832, 398), 400, {"sky": Looker.sky(Color("7aa0c8")), "tilt": 14.0})
			back_.open().ground(Looker.ground(Color("a8a294")), 13)
			for i in 6: back_.put(Scenery.shop(1.7, 1.1 + ((i * 47) % 80) / 60.0, [Color("a8705a"), Color("9a9080"), Color("8a9a8a"), Color("b08a68")][i % 4], [Color("c84a3a"), Color("3a7a5a"), Color("4a6a9a")][i % 3]), back_.floor_at(70 + i * 140, 396))
			b.box(Vector3(0, 1.55, 0), Vector3(1.0, 0.12, 6.0), Color("a87848"), 17).box(Vector3(0, 1.5, 0.0), Vector3(1.0, 0.1, 1.0), Color("8a6440"), 1)
			for x: float in [-0.42, 0.42]: b.bar(Vector3(x, -2.0, 0), Vector3(x, 1.5, 0), 0.06, Color("8a9298"))
			for i in 5: b.bar(Vector3(-0.42, -1.4 + i * 0.56, 0), Vector3(0.42, -0.9 + i * 0.56, 0), 0.03, Color("8a9298"))
			thing = Scenery.alone(self, Kit.show(b.done()), Vector2(160, 270), {"tilt": 12.0})

	func _draw() -> void:
		frame(o.title, "%s left and right: %s" % [Controls.key("move"), o.hint])
		var c := area.get_center() + Vector2(0, 70)
		var up: bool = o.get("sky", false)
		if up: c.y -= 14.0
		var box := Rect2(area.position + Vector2(24, 62), Vector2(832, 398))
		if back_ == null: _back(up)
		back_.show(self, box.position)
		var a := lean * 0.62
		draw_set_transform(c if up else Vector2(c.x, c.y), a if up else 0.0)
		if up:
			thing.stand(self, Vector2(0, 76))
		else:
			draw_set_transform(Vector2.ZERO)
			thing.stand(self, c + Vector2(0, 204), box)
		draw_set_transform(c + Vector2(0, 86 if not up else 40), a)
		Dolls.draw(self, "Norb", Vector2.ZERO, 1.05, {"walk": 0.0, "left": Vector2(-90, -74 - a * 60 + sin(t * 9) * 5), "right": Vector2(90, -74 + a * 60 - sin(t * 9) * 5), "gape": 0.8 if oops > 0.0 else 0.0})
		draw_set_transform(Vector2.ZERO)
		bar(area.position + Vector2(240, 76), 400, way / float(o.far), UI.GREEN)
		var l: Array = o.lines
		shout(Vector2(area.get_center().x, area.position.y + 488), o.oops if oops > 0.0 else l[int(t / 4.0) % l.size()], 25, UI.AMBER if oops > 0.0 else UI.TEXT, Kit.hand)


class Dig extends Mini:
	## Something's buried. Each hole smells like how far off it is.
	const W := 8
	const H := 4
	const JUNK := ["A stick.", "Another stick.", "One shoe. It's the Sheriff's.", "A ball. THE ball?", "The remote.", "A hot dog. It's been THROUGH things.", "More dirt. It's good dirt.", "A sock. A LEFT sock.", "A bone. I'm putting that back.", "A smaller hole."]
	var goal := Vector2i.ZERO
	var me := Vector2i(3, 1)
	var soil: Scenery
	var hole: Scenery
	var dug := {}
	var said := "It's in here somewhere. The further off it is, the colder it smells."
	var held := 0.0

	func begin() -> void:
		goal = Vector2i(randi() % W, randi() % H)
		if goal == me: goal.x += 2

	func auto() -> void:
		dug[goal] = 0
		end(1.0)

	func step(dt: float) -> void:
		held -= dt
		var s := Controls.stick()
		if s.length() < 0.4: held = minf(held, 0.0)
		elif held <= 0.0:
			held = 0.18
			me = (me + (Vector2i(int(signf(s.x)), 0) if absf(s.x) > absf(s.y) else Vector2i(0, int(signf(s.y))))).clamp(Vector2i.ZERO, Vector2i(W - 1, H - 1))
			Sound.play("tick", -16.0)

	func at_(p: Vector2i) -> Rect2:
		return Rect2(area.position + Vector2(76 + p.x * 92, 74 + p.y * 88), Vector2(86, 82))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if e is InputEventMouseMotion or e is InputEventMouseButton:
			for i in W * H:
				if at_(Vector2i(i % W, i / W)).has_point(mouse_at(e)): me = Vector2i(i % W, i / W)
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if dug.has(me): return
			var d := maxi(absi(me.x - goal.x), absi(me.y - goal.y))
			dug[me] = d
			if d == 0:
				said = "THERE. That's not a stick."
				Sound.play("win")
				end(1.0, 1.0)
			else:
				said = JUNK[(dug.size() * 3 + me.x) % JUNK.size()] + [" It's HOT around here.", " Warm.", " Cool.", " Cold. It's cold as a nose."][mini(d - 1, 3)]
				Sound.play("thud", -6.0)

	func _draw() -> void:
		frame("THE ARCHIVE", "%s: sniff about      %s: dig" % [Controls.key("move"), Controls.key("use")])
		if soil == null:
			soil = Scenery.new(self, Vector2(772, 376), 0, {"tilt": 62.0})
			soil.open().ground(Color("7a5a3c"), 12)
			for i in 90: # clods
				var q := Looker.speck(i)
				soil.m.ball(soil.floor_at(q.x * 772, q.y * 376), Vector3(0.05 + 0.07 * Looker.speck(i + 200).x, 0.05, 0.07), Color("8a6848").darkened(0.25 * Looker.speck(i + 300).x), 12, 0, 4, 8)
			for i in 40: soil.m.box(soil.floor_at(Looker.speck(i + 400).x * 772, [4.0, 372.0][i % 2]) + Vector3(0, 0.08, 0), Vector3(0.05, 0.16 + 0.1 * Looker.speck(i).x, 0.05), Color("6a8a42"))
		soil.show(self, area.position + Vector2(52, 60))
		for i in W * H:
			var p := Vector2i(i % W, i / W)
			var r := at_(p)
			if dug.has(p):
				if hole == null:
					var m := Kit.Mesher.new()
					m.cyl(Vector3.ZERO, 0.46, 0.46, 0.02, Color("2a1c12"), 0, 0, 24)
					for k in 13: m.ball(Vector3(cos(k * TAU / 13.0) * 0.48, 0.03, sin(k * TAU / 13.0) * 0.48), Vector3(0.15, 0.1 + 0.04 * (k % 3), 0.13), Color("8a6644").darkened(0.08 * (k % 2)), 12, 0, 6, 10)
					var it := Node3D.new()
					var ring := Kit.show(m.done())
					ring.position.y = 1.2 # there's as much of it in front as behind
					it.add_child(ring)
					hole = Scenery.alone(self, it, Vector2(130, 130), {"tilt": 62.0})
				hole.stand(self, r.get_center() + Vector2(0, 42))
				var d: int = dug[p]
				if d == 0:
					Solid.stand(self, "reel", r.get_center() + Vector2(0, 22), 1.0, func(k: Solid) -> void:
						k.disc(Vector2(0, -24), 24, Color("5a5a64"))
						k.disc(Vector2(0, -24), 16, Color("a0a0aa"))
						for z in 3: k.disc(Vector2(0, -24) + Vector2.from_angle(z * TAU / 3.0) * 10, 4, Color("2a2a30"))
						k.disc(Vector2(0, -24), 4, Color("2a2a30")), {"pitch": 34.0})
				else: middle(r.get_center() + Vector2(0, 10), str(d), 30, [Color("ff7a4a"), Color("ffc05a"), Color("a8d0e0"), Color("7aa0ff")][mini(d - 1, 3)], Kit.bold)
			if p == me: draw_rect(r.grow(2), Color(0.05, 0.05, 0.06, 0.75), false, 8.0); draw_rect(r.grow(2), UI.GREEN, false, 4.0)
		middle(Vector2(area.get_center().x, area.position.y + 470), said, 25, UI.TEXT, Kit.hand)


class Nod extends Mini:
	## Nod when it's a nod. Don't so much as blink when it's a volunteer.
	const LINES := [["Can we circle back to that?", true], ["I think we're all saying the same thing.", true], ["We'll need a VOLUNTEER for the minutes.", false], ["It is what it is.", true], ["Would anybody like to add to that?", false], ["Let's not boil the ocean.", true], ["WHO can stay late on Friday?", false], ["Going forward.", true], ["Somebody ought to look at the gutter.", false], ["That's a great question.", true]]
	const WHO := ["The Chair", "Roger", "Joan", "The Chair", "Roger", "The Intern", "The Chair", "Joan", "Roger", "The Chair"]
	var n := 0
	var clock := 0.0
	var nodded := false
	var right := 0
	var judged := false
	var said := ""
	var good := false
	var tip := 0.0

	func matters() -> int: return 1

	func long() -> float:
		return Workshop.by(3.6, 2.5)

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended: return
		tip = maxf(0.0, tip - dt * 4.0)
		clock += dt
		if not judged and (nodded or clock > long()):
			judged = true
			clock = 0.0
			good = nodded == LINES[n][1]
			right += 1 if good else 0
			said = ("\"Mm.\" PERFECT." if nodded else "Still as a filing cabinet. They've moved on.") if good else ("You've volunteered. You're on the bake sale." if nodded else "They're all looking at you. That was a nod.")
			Sound.play("good" if good else "bonk", -6.0)
		elif judged and clock > 1.2:
			judged = false
			nodded = false
			clock = 0.0
			n += 1
			if n >= LINES.size():
				n = LINES.size() - 1
				judged = true
				end(right / float(LINES.size()), 0.3)

	func _input(e: InputEvent) -> void:
		if ended or judged or clock < 0.25 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		nodded = true
		tip = 1.0

	var room: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(832, 340), 236, {"dim": 0.9})
		room.wall(Color("a89a7c"), 1, Color("6a4a30")).ground(Color("7a5a40"), 4)
		for i in 5: room.panel(Rect2(40 + i * 162, 132, 104, 8), Color("8a7450"), 1, 0.05)
		room.panel(Rect2(24, 110, 70, 86), Color("6a4a30"), 1, 0.06).panel(Rect2(32, 118, 54, 70), Color("c8b890"), 0, 0.08)
		for i in 5: room.m.soft(room.wall_at(96 + i * 160, 214, 0.2), Vector3(0.96, 1.2, 0.16), 0.08, Color("7a3a30"), 15)
		room.m.box(room.floor_at(416, 330) + Vector3(0, 0.62, 0), Vector3(11.6, 0.16, 3.4), Color("8a5a34"), 1)
		for i in 5: room.m.box(room.floor_at(96 + i * 160, 288) + Vector3(0, 0.71, 0), Vector3(0.66, 0.02, 0.5), Color("f0ece0")).cyl(room.floor_at(142 + i * 160, 284) + Vector3(0, 0.7, 0), 0.08, 0.09, 0.16, Color("e8e4d8"))

	func _draw() -> void:
		frame("ANY OTHER BUSINESS", "%s: nod. Never nod at work without a name on it." % Controls.key("use"))
		var c := area.get_center()
		if room == null: _room()
		room.show(self, area.position + Vector2(24, 62))
		for i in 5: # them
			var p := area.position + Vector2(120 + i * 160, 250)
			var speaking: bool = ["The Chair", "Joan", "", "Roger", "The Intern"][i] == WHO[n] and not judged
			var bob := sin(t * 3.0 + i) * 3.0 if judged else (absf(sin(t * 12.0)) * 4.0 if speaking else 0.0)
			if i == 2: bob = tip * 16.0
			Dolls.bust(self, ["The Chair, 1978", "Joan, minutes", "Norb", "Roger", "The Intern"][i], p + Vector2(0, bob - 14), 27.0, {"nod": tip * 0.5 if i == 2 else 0.0, "talk": speaking, "clip": Rect2(area.position + Vector2(24, 62), Vector2(832, 244))})
			if i == 2: draw_rect(Rect2(p + Vector2(-12, 34), Vector2(24, 16)), Color("e8e0c8"))
		draw_rect(Rect2(area.position + Vector2(24, 82), Vector2(832, 84)), Color(0.94, 0.91, 0.82, 0.86))
		middle(Vector2(c.x, area.position.y + 110), WHO[n] + ":", 21, Color("4a3a24"))
		middle(Vector2(c.x, area.position.y + 150), "\"%s\"" % LINES[n][0], 32, Color("1c1a20"), Kit.bold)
		if not judged: bar(area.position + Vector2(240, 174), 400, 1.0 - clock / long(), UI.AMBER)
		else: middle(Vector2(c.x, area.position.y + 442), said, 27, UI.GREEN if good else Color("ff6a5a"), Kit.bold)
		text(area.position + Vector2(700, 40), "%d of %d" % [mini(n + 1, LINES.size()), LINES.size()], 22, UI.DIM)


class View extends Mini:
	## Everything he's ever been frightened of, from above. It's all got its lights on.
	const SPOTS := [[-900.0, "Tillery Farm. The cows have got their OWN light. Gus leaves it on for them."], [-560.0, "Mrs. Hendershot. There's a red light in the back room. It says ON AIR. ...No, it's a clock. It's probably a clock."],
		[-220.0, "That's our house. That's the kitchen. She's still up."], [-150.0, "And under it, there's one that's lower than all the others. Nobody else's light is lower than the ground. That's mine."], [180.0, "The library. It's shut. Ms. Quill's reading in there, with a flashlight. She's laughing at something."],
		[470.0, "The Greasy Comet. There's one car outside. There's one slice of pie, moving."], [780.0, "The bowling alley. The sign's off, but something in the back's still humming. I can SEE it hum."], [1080.0, "Route 9. Two crowns, on two roofs, both lit. Neither one'll turn theirs off first."]]
	var x := -220.0
	var seen := {}

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void:
		if t > 0.8: end(1.0)

	func step(dt: float) -> void:
		x = clampf(x + Controls.stick().x * dt * 420.0, -1000.0, 1180.0)

	func _input(e: InputEvent) -> void:
		if t < 0.3 or ended: return
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			end(1.0)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and e.button_mask & 1: x = clampf(x - e.relative.x * 1.4, -1000.0, 1180.0)

	var town: Scenery

	func _town() -> void:
		town = Scenery.new(self, size, size.y * 0.66, {"night": true, "sky": Color("0c1220"), "tilt": 34.0})
		var snow := Looker.white()
		town.m.box(Vector3(0, -0.06, 0), Vector3(70, 0.1, 40), Color("8a98b0") if snow else Color("36503e"), 0 if snow else 6)
		for i in 70: # the hills
			var hx := -2100.0 + i * 61.0
			town.m.ball(town.floor_at(size.x / 2.0 + hx, size.y * 0.52), Vector3(1.4, 0.7 + sin(i * 0.9) * 0.3, 0.8), Color("7a88a0") if snow else Color("2c4438"), 0, 0, 5, 9)
		for i in 150: # everybody's house
			var hx := size.x / 2.0 - 1500.0 + i * 21.0 + (i * 37) % 13
			var tall := (20.0 + (i * 29) % 34) / 75.0
			var at := town.floor_at(hx, size.y * 0.66 + 18 + (i * 53) % 90)
			var c: Color = [Color("6a7a90"), Color("7a6a80"), Color("5e7a78"), Color("80766a")][i % 4]
			town.m.box(at + Vector3(0, tall / 2.0, 0), Vector3(0.4, tall, 0.34), c, 9).gable(at + Vector3(0, tall, 0), Vector3(0.5, 0.24, 0.44), Color("b0bccc") if snow else Color("4a4a60"), 0, c)
			if i % 3 != 1: town.m.box(at + Vector3(0, tall * 0.62, 0.175), Vector3(0.13, 0.13, 0.02), Color("ffd890") if i % 4 else Color("a8d0ff"), 0, 1.5)
		for i in 40: town.m.cyl(town.floor_at(size.x / 2.0 - 1600.0 + i * 84.0, size.y * 0.66 + 10 + (i * 31) % 110), 0.17, 0.0, 0.62, Color("2a4a3a"), 0, 0, 7)

	func _draw() -> void:
		var h := size.y
		if town == null or town.size != size: _town()
		town.near(size / 2.0 + Vector2(x, 0), 1.0)
		town.show(self, Vector2.ZERO)
		for i in 90: draw_circle(Vector2(fposmod(Looker.speck(i).x * size.x - x * 0.15, size.x), Looker.speck(i).y * h * 0.38), 1.0 + (i % 3) * 0.6, Color(1, 1, 0.92, 0.35 + 0.3 * sin(t * 1.3 + i)))
		var y := h * 0.66
		for i in SPOTS.size():
			var sx: float = size.x / 2 + SPOTS[i][0] - x
			var low := 150.0 if i == 3 else 62.0
			draw_circle(Vector2(sx, y + low), 16.0 + sin(t * 2.0 + i) * 2.0, Color(1.0, 0.8, 0.45, 0.18))
			draw_circle(Vector2(sx, y + low), 6.0, Color("8affc8") if i == 3 else Color("ffe0a0"))
		var near := ""
		for q: Array in SPOTS:
			if absf(q[0] - x) < 60.0: near = q[1]
		# down the end of a tube
		var c := Vector2(size.x / 2, h * 0.5)
		var r := h * 0.44
		for i in 48:
			var a := TAU * i / 48.0
			var b := TAU * (i + 1) / 48.0
			draw_colored_polygon(PackedVector2Array([c + Vector2.from_angle(a) * Vector2(r * 1.5, r), c + Vector2.from_angle(b) * Vector2(r * 1.5, r), c + Vector2.from_angle(b) * size.x, c + Vector2.from_angle(a) * size.x]), Color("060708"))
		draw_rect(Rect2(0, h - 96, size.x, 96), Color(0, 0, 0, 0.6))
		middle(Vector2(c.x, h - 58), near, fit(Kit.hand, near, 25, size.x - 60), UI.TEXT, Kit.hand)
		middle(Vector2(c.x, h - 20), "%s: look along the town      %s: that'll do" % [Controls.key("move"), Controls.key("use")], 21, UI.DIM)


static func play(w: String) -> Mini:
	match w:
		"pack0", "pack1", "pack2": return WsPack.shown(int(w.right(1)))
		"auction": return WsLots.Auction.new({"lots": WsLots.LOTS.slice(5, 8)})
		"auction1", "auction2", "auction3", "auction4", "auction5": return WsLots.shown(int(w.right(1)))
		"shelf": return WsLots.Shelf.new({})
		"orders": return WsOrders.Bench.new({"slips": WsOrders.slips()})
		"book": return Book.new({"pages": ORDER})
		"solder": return Solder.new({"title": "THE KEY TO EVERY KEY", "bits": ["Key to nothing", "Rubber band ball", "A nice spoon"]})
		"plank": return Balance.new({"title": "THE PLANK", "hint": "stay upright", "far": 9.0, "lines": ["Eyes front. Belly in. ...Belly mostly in."], "oops": "Whoa."})
		"level": return Balance.new({"title": "HOLD HER LEVEL", "hint": "keep her level", "far": 9.0, "sky": true, "lines": ["There goes the kettle."], "oops": "OTHER way!"})
		"dig": return Dig.new({})
		"nod": return Nod.new({})
	return View.new({})


# ================================================================ up in the air: the hat, and a test

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "tinkerfedora": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.27, 0.25, 0.022, Color("6a4a30"), 15, 0, 20).cyl(Vector3(0, y, 0), 0.165, 0.14, 0.15, Color("6a4a30"), 15, 0, 16).cyl(Vector3(0, y + 0.01, 0), 0.169, 0.163, 0.035, Color("3a5a9a"), 0, 0, 16)
	for x: float in [-0.065, 0.065]: m.at(Vector3(x, y + 0.075, 0.145), Vector3(80, 0, 0)).cyl(Vector3.ZERO, 0.055, 0.05, 0.05, Color("d8a840"), 0, 0, 12).cyl(Vector3(0, 0.045, 0), 0.04, 0.04, 0.012, Color("8affc8"), 0, 0.7, 12).at()
	m.bar(Vector3(0.17, y + 0.04, 0.1), Vector3(0.15, y + 0.24, -0.06), 0.014, Color("e8c040")).ball(Vector3(-0.17, y - 0.005, 0.18), Vector3(0.035, 0.008, 0.03), Color("1c1210"))
	return true


## Builds the lot, goes everywhere, talks to everyone, and hears the tape.
static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the workshop: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	G.finds = {}
	Extras.box("shop").clear()
	G.cases["solder"] = -1
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	if not need.call(g.place.things.has("ws_book"), "no notebook"): return
	for k: String in ORDER:
		for i in 9: # nothing in his pockets, so it all comes out of the tin
			if can_make(k): break
			G.seconds += 700.0
			await s.use("ws_can")
		if not need.call(can_make(k), "the tin never had what " + k + " wants"): return
		await s.use("ws_book")
		if not need.call(at("made_" + k) == 1, "never built " + k): return
		var there: String = GADGETS[k].place
		await g.go(GADGETS[k].at, OUTSIDE["wsg_" + k])
		g.ui.fade(0.0, 0.0)
		if not need.call(g.place.path(g.place.nearest_free(g.place.spots.values()[0]), g.place.things["wsg_" + k].at).size() > 1, "no way to " + k): return
		if g._robot.film != "": await g._robot.snap("gate-" + k)
		await s.use("wsg_" + k)
		if not need.call(G.place == there, "not in " + there): return
		var first: Array = {"ws_roof": ["ws_edge_e", "ws_iou", "ws_edge_w"], "ws_sky": ["@Weatherman Dell", "ws_logs"], "ws_dogs": ["ws_dog_buddy", "ws_lost"], "ws_meet": ["@Roger"], "ws_cave": ["ws_tin"]}.get(there, [])
		var ids: Array = first + g.place.things.keys().filter(func(q: String) -> bool: return q not in first and q != "ws_out" and q != "ws_tin") + ["ws_tin"]
		if g._robot.film != "":
			for q: String in g.place.spots:
				g.norb.position = g.place.nearest_free(g.place.spots[q])
				g.place.enter(g.norb.position)
				await g._robot.snap("in-" + q)
		for round in 2:
			for id: String in ids:
				if not g.place.things.has(id): continue
				if g.place.things[id].has("door") and g.place.things[id].door.lock == "": continue
				await s.use(id)
				if not need.call(g.busy == 0 and G.place == there, "stuck on " + id): return
		if not need.call(at("part_" + k) == 1, "no part from " + there): return
		for id: String in g.place.things: # with everything opened, he can walk to all of it
			var q: Dictionary = g.place.things[id]
			var way := g.place.path(g.place.nearest_free(g.place.spots["in"]), q.at)
			if q.get("reach", 1.0) > 0.0 and not need.call(not way.is_empty() and way[-1].distance_to(q.at) < float(q.reach) + 1.2, "can't walk to %s in %s" % [id, there]): return
		await s.use("ws_out")
		if not need.call(G.place == GADGETS[k].at, "never got out of " + there): return
		print("GADGET ", k)
		await g.go("basement", "room")
		g.ui.fade(0.0, 0.0)
	await s.use("ws_book")
	if not need.call(at("radio") == 1 and at("dad") == 1 and "tinkerfedora" in G.owned, "the radio's not finished"): return
	await s.use("ws_radio")
	await s.use("ws_book")
	# and the chair, till they've found it
	await g.go("ws_dogs", "ring")
	g.ui.fade(0.0, 0.0)
	var lost := 0
	for i in 60:
		if at("ball") >= 5: break
		var was := at("ball")
		await WsPack.session(s)
		if at("ball") == was: lost += 1
	print("GADGET committee: ", at("pack"), " sessions, ", lost, " lost, best ", at("pack_stars"))
	if not need.call(at("ball") == 5, "never got to the bottom of the ball"): return
	await WsPack.session(s)
	if not need.call(await WsPack.tin(s) and wants("ws_minutes"), "no ball in the tin"): return
	await WsPack.session(s)
	if not need.call(medal("ws_ball") and g.place.things.has("ws_ball") and g.busy == 0, "never threw it"): return
	await WsPack.session(s)
	# and the auctions, till there's nothing left that was anybody's
	await g.go("ws_stor", "in")
	g.ui.fade(0.0, 0.0)
	for i in 60:
		if at("harold_out") > 0: break
		Extras.box("shop")["lots_at"] = -1000.0
		await s.use("ws_lots")
		if not need.call(g.busy == 0, "stuck at the auction"): return
	print("GADGET auctions: ", at("lots"), " for ", WsLots.won(), ", best ", at("lots_best"))
	if not need.call(medal("ws_lots") and WsLots.won() == WsLots.LOTS.size(), "never won it all"): return
	await s.use("ws_lots")
	await s.use("ws_kept")
	for who: String in ["Harold", "Maureen"]:
		for i in 3: await s.use("@" + who)
	# and then the orders come in
	G.finds = {"lint": 40, "nickel": 40, "jerky": 40}
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	if not need.call(g.place.things.has("ws_spike"), "no orders"): return
	for i in 60:
		if WsOrders.slips().is_empty(): break
		G.seconds += 700.0
		await s.use("ws_can")
		await s.use("ws_spike")
	if not need.call(WsOrders.slips().is_empty(), "stuck on order " + str(WsOrders.slips())): return
	for i in WsOrders.ORDERS.size():
		var q: Dictionary = WsOrders.ORDERS[i]
		put("built_" + q.id, 1 + i % 3)
		if not need.call(wants("@" + q.who), "nobody's waiting for " + q.id): return
		if not need.call(await hello(s, q.who) and at("given_" + q.id) == 1, "never delivered " + q.id): return
	for k: String in ["pudding", "east", "mall", "home", "basement"]:
		await g.go(k, g.get_place(k).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		for id: String in g.place.things.keys():
			if id.begins_with("ws_o_") or id == "ws_sign":
				await s.use(id)
				print("GADGET set up: ", id, " in ", k)
				if g._robot.film != "":
					g.norb.position = g.place.nearest_free(g.place.things[id].at + Vector3(0.8, 0, 0.8))
					g.place.enter(g.norb.position)
					await g._robot.snap(id)
	if not need.call(g.place.things.has("ws_sign") and medal("ws_open"), "no sign up"): return
