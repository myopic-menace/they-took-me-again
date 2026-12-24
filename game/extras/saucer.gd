class_name EdgeStreets
extends RefCounted
## The two streets at the ends of town, and what's between the buildings on them.
##
## Last Street, at the bottom, was sold as beachfront in 1962, and it's still waiting for the sea. It's got a pier, a lighthouse
## (Bernard's, from mlady.gd) and a beach, which is a sample. Saucer Street, at the end of Maple Street, is very serious about
## tea, and Norb takes everything he hears there the wrong way. Its teapot's the second largest in the world.
##
## There's one thing to find on each, and nothing points at either. How they go is in docs/spoilers/edge-SPOILERS.md.
## The roads and the lots are streets.gd's. Everything here finds its own room between them, and with no road there's none of it.
##
## Extras.box("edge"): n_<id> (times used), w_<name> (talks had), heard {line: 1}, l and s (how far through what's heard at doors),
## bottle, trunk, hat, horn, tea (he's in), due (the next cup), black (the next coffee).

const LAST := "l" # their rows in streets.gd. Everything here is measured from where those say the road and the lots are
const SAUCER := "s"
const HATS := [["seahat", "Keeper's Sou'wester", "It keeps the SEA off. It's three hundred miles away. So it's WORKING.", "won"],
	["teacozy", "The Cozy", "It was knitted for a teapot. There's a hole for the SPOUT. I'm keeping my options open.", "won"]]
const MEDALS := {"es_hat": ["Hat Of The Year", "It's nine feet across. I found it. I'm in the RECORD BOOK, if there's a book.", "Find what the last keeper buried on Last Street."],
	"es_tea": ["Second Largest Society", "I'm a MEMBER. We meet in a pot.", "Be let in at the teapot on Saucer Street."]}
const NAMES := {"Man With A Deck Chair": "f0c890", "Woman In Flippers": "8ad8d0", "Man On The Pier": "b8c8a0", "Lady With A Full Cup": "f0b8c8", "Man In A Long Coat": "b8a890", "Saucer Counter": "c8c0f0", "The Tube": "ffe0a0"}
const FACES := {"The Tube": ["es_tube", 1.25, 1.2]}
const LOOKS := {
	"Man With A Deck Chair": {"skin": "e8a888", "hair": "d8d4cc", "hair_style": "ring", "top": "f0e8d0", "pat": 16, "legs": "4a7a9a", "glasses": "26242a", "belly": 0.7, "tall": 0.98},
	"Woman In Flippers": {"skin": "c89070", "hair": "3a2a2a", "hair_style": "bun", "top": "2a8a9a", "legs": "1e4a5a", "glasses": "f0c040", "tall": 0.97},
	"Man On The Pier": {"skin": "d8a888", "hair": "8a8a88", "beard": "full", "top": "6a7a4a", "coat": "5a6242", "legs": "4a4438", "hat": "bucket", "hat_c": "7a8252", "tall": 1.0},
	"Lady With A Full Cup": {"skin": "ecc8b0", "hair": "e8e4e0", "hair_style": "curlers", "dress": "c86a8a", "coat": "e0a8b8", "belly": 0.3, "tall": 0.9},
	"Man In A Long Coat": {"skin": "d0a080", "hair": "2a2422", "beard": "tache", "top": "3a3430", "coat": "6a5a44", "legs": "2a2624", "hat": "fedora", "hat_c": "4a4034", "tall": 1.05},
	"Saucer Counter": {"skin": "8a5c40", "hair": "9a9894", "hair_style": "short", "top": "e8e0f0", "coat": "5a4a8a", "legs": "3a3650", "glasses": "e8d070", "badge": true, "tall": 0.95}}

## Who's out on them. "goes" is how far along from the west end, and which side: 0 the north sidewalk, 1 the south one.
const OUT := {
	"Man With A Deck Chair": {"row": LAST, "speed": 0.8, "with": "chair", "day": true, "goes": [[14, 0], [32, 1], [47, 0], [72, 1], [88, 0]]},
	"Woman In Flippers": {"row": LAST, "speed": 0.9, "with": "flippers", "day": true, "goes": [[28, 1], [44, 1], [64, 0], [84, 0]]},
	"Lady With A Full Cup": {"row": SAUCER, "speed": 0.65, "with": "cup", "day": true, "goes": [[6, 0], [24, 0], [40, 1], [60, 0]]},
	"Man In A Long Coat": {"row": SAUCER, "speed": 1.3, "goes": [[12, 1], [36, 1], [54, 0], [66, 1]]},
	"Saucer Counter": {"row": SAUCER, "speed": 1.1, "with": "board", "goes": [[18, 0], [34, 0], [48, 1], [70, 0]]},
}

const FACTS := [
	"There WAS a sea here. Eighty million years ago, right down the middle of the country. It LEFT. Nobody's ever asked why.",
	"The first man who saw flying saucers never said they LOOKED like saucers. He said they flew like one would, if you skipped it. The paper did the REST.",
	"The tea bag was an accident. It was a sample. People put the whole BAG in. That's how all the big decisions get made.",
	["@Bernard", "The first famous lighthouse stood for fifteen hundred years, Bernard. It took three EARTHQUAKES to talk it out of it."],
	["@Man On The Pier", "Some fish can climb trees. So you're not in the wrong place. You're EARLY."],
	["@Saucer Counter", "A saucer used to be for DRINKING out of. You'd pour it in to cool it. The cup was the spare."],
	["@Woman In Flippers", "Frogs drink through their skin. You could just STAND there, and see."],
]

const TALKS := {
	"Man With A Deck Chair": [
		[["Man With A Deck Chair", "You can't stand there. That's the high water mark."], ["Norb", "Where's the WATER?"], ["Man With A Deck Chair", "It's very low."]],
		[["Norb", "You keep MOVING it."], ["Man With A Deck Chair", "I was too close. You can hear it all night, if you're too close."], ["Norb", "Hear WHAT?"], ["Man With A Deck Chair", "My wife."]],
		[["Man With A Deck Chair", "I've had a towel down since 1962."], ["Norb", "To save your SPOT?"], ["Man With A Deck Chair", "There's been no trouble."]],
		[["Norb", "What if it comes in while you're ASLEEP?"], ["Man With A Deck Chair", "It's a deck chair. It'll be on a deck. I've thought it through."]],
		[["Man With A Deck Chair", "About the same today."], ["Norb", "I'll put it in the LOG."]]],
	"Woman In Flippers": [
		[["Norb", "Are you going IN?"], ["Woman In Flippers", "Not for an hour. I've just eaten."]],
		[["Norb", "It's been an HOUR."], ["Woman In Flippers", "I had a sandwich."], ["Norb", "...WHEN?"], ["Woman In Flippers", "I have one every hour."]],
		[["Norb", "What if the sea never COMES?"], ["Woman In Flippers", "Then I'll never drown. There's not many can say that."], ["Norb", "I can. I've got a basement. It's the OPPOSITE of a boat."]],
		[["Woman In Flippers", "I did a length this morning."], ["Norb", "Of WHAT?"], ["Woman In Flippers", "The street."], ["Norb", "...What was your TIME?"]],
		[["Woman In Flippers", "I'm in no hurry. I've got sandwiches."]]],
	"Man On The Pier": [
		[["Norb", "Any BITES?"], ["Man On The Pier", "One. In March."], ["Norb", "What WAS it?"], ["Man On The Pier", "A mole. I put him back."]],
		[["Norb", "What are you using for BAIT?"], ["Man On The Pier", "Patience."], ["Norb", "...Where do you BUY that?"]],
		[["Norb", "There was a sea here, you know. Eighty million years ago."], ["Man On The Pier", "Huh."], ["Man On The Pier", "I must have just missed it."]],
		[["Man On The Pier", "It's a good spot, this."], ["Norb", "You haven't caught ANYTHING."], ["Man On The Pier", "No. But there's nobody in my way."]],
		[["Man On The Pier", "Shh. He's thinking about it."], ["Norb", "WHO is?"], ["Man On The Pier", "The mole."]]],
	"Lady With A Full Cup": [
		[["Lady With A Full Cup", "Don't make me laugh, dear. It's full."], ["Norb", "I wasn't going to be FUNNY."], ["Lady With A Full Cup", "You weren't going to mean to."]],
		[["Norb", "How long have you been CARRYING that?"], ["Lady With A Full Cup", "Since 1988."], ["Norb", "It'll be COLD."], ["Lady With A Full Cup", "I'm not drinking it. I'm winning."]],
		[["Norb", "Winning WHAT?"], ["Lady With A Full Cup", "There were nine of us at the start, dear."], ["Norb", "What HAPPENED to them?"], ["Lady With A Full Cup", "Stairs, mostly."]],
		[["Norb", "What do you get, if you WIN?"], ["Lady With A Full Cup", "I get to put it down."]],
		[["Lady With A Full Cup", "Steady. That's me talking to the cup. You're doing fine."]]],
	"Man In A Long Coat": [
		[["Man In A Long Coat", "Psst. You look like a man who takes it black."], ["Norb", "Takes WHAT black?"], ["Man In A Long Coat", "Keep your voice down. This is a TEA street."]],
		[["Man In A Long Coat", "I've got decaf. I've got the other stuff."], ["Norb", "SHOW me."], ["Man In A Long Coat", "Not here. There's doilies."]],
		[["Norb", "What if they CATCH you?"], ["Man In A Long Coat", "They'd make me sit down. With a plate on my knee. For HOURS."]]],
	"Saucer Counter": [
		[["Saucer Counter", "Nine. That's all of them in."], ["Norb", "You COUNT them?"], ["Saucer Counter", "Every night. Some nights there's ten."], ["Norb", "Where does the TENTH one come from?"], ["Saucer Counter", "We don't ask. It's very good china."]],
		[["Norb", "What do you do, if you SEE one?"], ["Saucer Counter", "Wash it."], ["Norb", "...With WHAT?"], ["Saucer Counter", "Warm water. Never in the machine."]],
		[["Norb", "I've been looking for saucers for twenty YEARS."], ["Saucer Counter", "Where do you look?"], ["Norb", "UP."], ["Saucer Counter", "Oh, no. You want to look in the sink."]],
		[["Norb", "Do you keep RECORDS?"], ["Saucer Counter", "Four filing cabinets. Date, size, and what was on it."], ["Norb", "What was ON them?"], ["Saucer Counter", "Shortbread."], ["Norb", "That's the first real DATA anybody's ever given me."]],
		[["Saucer Counter", "All quiet. Two in the sink, one in the air."], ["Norb", "In the AIR?"], ["Saucer Counter", "My husband's juggling."]]],
}
const PASSING := {
	"Man With A Deck Chair": ["Tide's coming in.", "Mind the towel."],
	"Woman In Flippers": ["Flap. Flap. Flap.", "Don't let me near a sandwich."],
	"Man On The Pier": ["Shh.", "He's circling."],
	"Lady With A Full Cup": ["Milk goes in AFTER. Remember that, dear.", "Steady. STEADY.", "Don't bump me. I'm in the lead."],
	"Man In A Long Coat": ["Psst.", "Whatever you do, don't STIR hers.", "You didn't see me."],
	"Saucer Counter": ["Eleven sugars, for the old girl. Signed for.", "Seven. Eight. Where's nine?"],
	"Bernard": ["Mind the tide.", "Clear today."],
}

## Said behind doors nobody's going to open, and what he makes of it. The first three on Saucer Street are worth something.
const MURMUR := {
	"l": [
		["\"Is it in yet?\" \"No.\" \"...Is it in NOW?\"", "They're asking about the TIDE. I've lived three hundred miles from a tide all my LIFE."],
		["\"We paid for the view. I'm going to sit here till I see it.\"", "I respect that. I've got a chair like that."],
		["\"That's not waves, dear. That's the fridge.\"", "That's what the FRIDGE wants her to think."],
		["\"Did you lock up the beach?\"", "You can lock up a BEACH?"],
		["\"Shut that window. You'll let the sea in.\"", "It'd be a START."],
		["\"I'm not selling the boat. We've never even been OUT in it.\"", "It's never been IN, either. It's a boat with no ENEMIES."],
		["\"If it's not here by Thursday, I'm painting the fence.\"", "She's giving it till THURSDAY. That's a warning."],
		["\"There's sand in my shoe.\" \"There ISN'T.\" \"There is! There's a bit!\"", "They're CHEERING in there."],
	],
	"s": [
		["\"You put the milk in AFTER. She can always tell.\"", "WHO can tell?"],
		["\"Eleven sugars. Well, she's a big old girl.\"", "Eleven. Eleven SUGARS. Who are they FEEDING?"],
		["\"And nobody's to stir it! Not after last time.\"", "What happened LAST time?"],
		["\"She had nine of them out last night. In a row. On the lawn.\"", "NINE. In a ROW. I only ever get ONE."],
		["\"Has it landed? Is it level? Good. Send in the biscuits.\"", "\"Biscuits.\" That's the CREW."],
		["\"It flew over with my grandmother. In 1911.\"", "With her ON it?"],
		["\"He dropped one in 1988. We don't talk about it.\"", "1988. A crash. And a COVER UP."],
		["\"There are only six left in the whole world.\"", "SIX. I'm going to need to write bigger."],
		["\"The big one only comes out for company.\"", "I'M company!"],
		["\"That one's chipped. We can't send it up like that.\"", "They do their own REPAIRS."],
	]}
const LATE := {
	"l": [["\"Zzz. ...Is it in? ...Zzz.\"", ""], ["\"Leave the porch light on. It might come in the night.\"", "That's what I say. About something ELSE."]],
	"s": [["\"Zzz. ...One lump. ...Zzz.\"", ""], ["\"They're all in the rack, dear. Come to bed.\"", "All of them ACCOUNTED for. I sleep better, knowing that."]]}

static var _lamp: Node3D # what goes round at the top, at night
static var _puffs: Array = [] # steam
static var _rims: Array = [] # the lights round the big saucer, two lots of them
static var _in: Place
static var _t := 0.0
static var _hush := 4.0 # before anybody says anything else
static var _doors: Array = [] # [the door, which street, when it can be heard again]
static var _reply := ["", 0.0]
static var _walks := {} # name: {path, wait}
static var _said := {}
static var _whistle := 20.0


static func box() -> Dictionary: return Extras.box("edge")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: Variant) -> void: box()[k] = v
static func medal(id: String) -> bool: return id == "es_hat" and num("hat") > 0 or id == "es_tea" and num("tea") > 0


static func left() -> Array:
	if lots(LAST).is_empty() or lots(SAUCER).is_empty(): return []
	return [["The ends of town", mini(num("hat"), 1) + mini(num("tea"), 1), 2, "Talk to Bernard, on Last Street. Listen at the doors on Saucer Street.", "Follow Maple Street and Spoon Lane till they STOP."]]


# ---------------------------------------------------------------- where it goes

## Where the road starts.
static func road(k: String) -> int: return int(Streets.ROWS[k][1])
## The west end of the first lot. How far along everything is gets counted from there.
static func west(k: String) -> int: return Streets.corner(lots(k)[0]).x


## Its lots, from the west, or none if it isn't out yet.
static func lots(k: String) -> Array:
	var l: Array = Streets.LOTS.keys().filter(func(id: String) -> bool: return id[0] == k and Streets.out(id))
	l.sort_custom(func(a: String, b: String) -> bool: return Streets.corner(a).x < Streets.corner(b).x)
	return l


## The lot with nothing on it, where the landmark goes: its north west corner.
static func green(k: String) -> Vector2i:
	for id: String in lots(k):
		if Streets.LOTS[id] == "green": return Streets.corner(id)
	return Vector2i(-1, -1)


## Is there room for it? Not in a house, or on anything, or between a front door and the street.
static func _room(p: Place, r: Rect2) -> bool:
	if r.position.x < 1.0 or r.position.y < 1.0 or r.end.x > p.w - 1.0 or r.end.y > p.d - 1.0: return false
	for h: Dictionary in p.houses.values():
		if Rect2(h.rect).grow(0.3).intersects(r): return false
	for dd: Dictionary in p.doors:
		if dd.edge.z == 0 and Rect2(dd.at.x - 1.0, dd.at.z, 2.0, 5.0).intersects(r): return false
	for j in range(floori(r.position.y), floori(r.end.y) + 1):
		for i in range(floori(r.position.x), floori(r.end.x) + 1):
			if p.underfoot(Vector3(i + 0.5, 0, j + 0.5)) in [7, 13] and Rect2(i, j, 1, 1).intersects(r): return false
			for b: Array in p.blocks.get(Vector2i(i, j), []):
				if (b[0] as Rect2).grow(0.25).intersects(r): return false
	return true


## Puts something down as near to there as there's room for it. Nothing if there isn't any.
static func _lay(p: Place, kind: String, x: float, z: float, o := {}, use_ := {}, turn := 0.0) -> Node3D:
	var n := Kit.prop(kind, o)
	var s: Vector3 = n.get_meta("size")
	n.free()
	if absf(sin(deg_to_rad(turn))) > 0.7: s = Vector3(s.z, s.y, s.x)
	for i in 40:
		var at := Vector2(x + (i + 1) / 2 * 0.4 * (1 if i % 2 else -1), z)
		if _room(p, Rect2(at.x - s.x / 2, at.y - s.z / 2, s.x, s.z)): return p.put(kind, at.x, at.y, turn, o, use_)
	return null


## The lot that many along, or the next that's somebody's yard and not a store's.
static func _yard(l: Array, i: int) -> Vector2i:
	for k in l.size():
		var id: String = l[(i + k) % l.size()]
		if Streets.LOTS[id] in ["locked", "home"]: return Streets.corner(id)
	return Streets.corner(l[i % l.size()])


## Whatever the street put there by itself, gone.
static func _clear(p: Place, r: Rect2) -> void:
	for n: Node3D in p._still.get_children():
		if n.get_meta("kind", "") in ["tree", "pine", "bush", "bench", "flowerbed"] and r.has_point(Vector2(n.position.x, n.position.z)):
			p._trees.erase(n)
			p.unblock(n)
			p._still.remove_child(n)
			n.queue_free()


static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


static func street(p: Place) -> void: # with the map, before it's finished
	if green(LAST).x >= 0: _last(p)
	if green(SAUCER).x >= 0: _saucer(p)


static func _last(p: Place) -> void:
	var c := green(LAST)
	_clear(p, Rect2(c.x, c.y, 14, 14))
	p.put("es_light", c.x + 4.2, c.y + 4.4, 25, {}, u("es_light", "The lighthouse", ["It's a LIGHTHOUSE. It's three hundred miles from the sea. So either the map's wrong, or it knows something.", "Ninety four stairs. I looked at them. They looked at me. We LEFT it there.", "There's a plaque. \"IN CASE.\""], {"reach": 2.7}))
	for j in range(4, 13): # no grass coming up through it
		for i in range(5, 13):
			if Vector2(i + 0.5 - 9.0, j + 0.5 - 8.3).length() < 2.9: p.ground(c.x + i, c.y + j, 1, 1, Color("d8c08a"), 12)
	var sand := Kit.Mesher.new()
	var wob := FastNoiseLite.new()
	wob.seed = 4
	wob.frequency = 0.16
	BackPlaces._spot(sand, 0.006, Vector2(c.x + 9.0, c.y + 8.3), 3.5, Color("d8c08a"), 12, wob)
	var sheet := Kit.show(sand.done())
	sheet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	p.add_child(sheet)
	p.put("es_board", c.x + 4.6, c.y + 11.6, 0, {"t": "BEACH", "u": "(SAMPLE)"}, u("es_beach", "The beach", ["\"BEACH (SAMPLE).\" It's eleven feet across. There's a RULES board. It's bigger than the beach.", "\"NO RUNNING. NO DIVING. NO SURFING.\" They've all been VERY good.", "I built a sandcastle once. In the litter tray. We don't talk about it."]))
	p.put("es_anchor", c.x + 12.6, c.y + 12.6, 0, {}, u("es_anchor", "The anchor", ""))
	p.put("es_horn", c.x + 1.9, c.y + 9.6, 0, {}, u("es_horn", "The foghorn", ""))
	# along the street: [what, which lot from the west, how far across it, how far down it, options, what it is]
	var l := lots(LAST)
	var things: Array = [
		["es_board", 0, 1.4, 12.6, {"t": "OCEAN VIEW", "u": "ANY DAY NOW"}, u("es_sale", "The sign", ["\"LAST STREET. OCEAN VIEW. ANY DAY NOW.\" It's dated 1962. They sold ALL of them.", "There's small print. \"OCEAN NOT INCLUDED.\" They put it in WRITING. Nobody ever reads the small print. I ONLY read the small print."])],
		["es_boat", 1, 11.0, 12.4, {}, u("es_boat", "A rowboat, on bricks", ["It's called \"SOON\". It's painted on the back. It's been painted over \"SHORTLY\".", "It's got oars. It's got a flare. It's got a WASP. He's the captain."])],
		["es_ring", 2, 1.6, 12.8, {}, u("es_ring", "A life ring", "\"IN CASE OF SEA.\" It's hung up next to the hose. They've thought about it from BOTH sides.")],
		["es_peri", 5, 2.0, 12.5, {}, u("es_peri", "Something in the flowers", ["It's a PERISCOPE. It's coming up out of the begonias. I looked in the end. Something BLINKED.", "I looked again. It looked again. It's got very nice eyes. It's got READING GLASSES.", "I've put a note over the end. \"I SEE YOU TOO.\" It's gone back down. I feel BAD about it."])],
		["es_buoy", 7, 11.6, 12.3, {}, u("es_buoy", "A buoy", "")],
		["es_wheel", 6, 1.8, 12.7, {}, u("es_wheel", "A ship's wheel", ["It's on a post. I gave it a turn. The whole STREET went a bit to the left. I've put it back.", "Hard to starboard. ...The mailbox is coming RIGHT AT US.", "I'm steering a street. I've got more experience than MOST."])],
	]
	for q: Array in things:
		var at := _yard(l, q[1])
		_lay(p, q[0], at.x + q[2], at.y + q[3], q[4], q[5])
	_bath(p)
	for i: int in [3, 6, 7]: # chairs, all looking the same way
		if i < l.size(): for k in 2: _lay(p, "lawnchair", Streets.corner(l[i]).x + 11.2 + k, Streets.corner(l[i]).y + 12.6)
	# and the pier. It's flat enough to walk along, and it goes out into the grass
	var x := west(LAST) + PIER
	var z := road(LAST)
	_clear(p, Rect2(x - 4.5, z + 6, 9.0, 13.0))
	p.put("es_pier", x, z + 10.6, 0, {}, {"free": true})
	p.put("es_tide", x + 2.5, z + 7.1, 0, {}, u("es_tide", "The tide table", ["\"HIGH TIDE: PENDING. LOW TIDE: SEE HIGH TIDE.\" Somebody's initialed it every day since 1962.", "It's very REGULAR. I've never seen a tide this well behaved."]))
	p.put("lawnchair", x + 0.75, z + 14.4, 180, {}, {"free": true})
	p.put("es_float", x, z + 17.6, 0, {}, u("es_float", "The end of the pier", ["There's a line. There's a float. It's sitting in the CLOVER. It's perfectly still. That's how you know it's DEEP.", "\"DANGER. DEEP LAWN.\""], {"reach": 1.6, "free": true}))


static func _saucer(p: Place) -> void:
	var c := green(SAUCER)
	_clear(p, Rect2(c.x, c.y, 14, 14))
	var mid := Vector3(c.x + 7.0, 0, c.y + 5.8)
	p.put("es_pot", mid.x, mid.z, 40, {}, {"free": true})
	for q: Array in [[8.6, 3.4], [7.0, 6.4], [3.6, 8.6]]: p.block(mid, Vector3(q[0], 1, q[1]))
	p.put("es_pottable", mid.x + 1.9, c.y + 11.2, 0, {}, u("es_plaque", "The plaque", ["\"WORLD'S SECOND LARGEST TEAPOT. ERECTED 1958.\" On a SAUCER. With LIGHTS on it. In MY town.", "I've walked all the way round it. There's no STRINGS. There's a spout. That's EXHAUST.", "\"SOCIETY MEETS DAILY. INSIDE.\" Inside WHAT?"]))
	p.put("es_tube", mid.x - 1.4, c.y + 11.3, 0, {}, u("es_tube", "A speaking tube", ""))
	var l := lots(SAUCER)
	var things: Array = [
		["es_watch", 0, 4.0, 12.8, {}, u("es_watch", "The sign", ["\"NEIGHBORHOOD SAUCER WATCH.\" ...", "\"THIS STREET LOOKS OUT FOR SAUCERS.\" I've been alone for TWENTY YEARS. They've had a SIGN.", "I took my hat off to it. I put it back on. It's a sign."])],
		["es_party", 0, 10.6, 11.9, {}, u("es_party", "A table, laid for eleven", ["Eleven cups. Eleven chairs. NOBODY. The tea's still hot. They didn't leave. They were COLLECTED.", "There's a name card at every place. They ALL say \"You\". I didn't sit down. That's how it STARTS.", "Somebody's taken a bite out of every sandwich. The SAME bite."])],
		["es_cups", 3, 2.4, 12.7, {}, u("es_cups", "The flower bed", "They've planted CUPS. In a row. One of them's come up.")],
		["es_sugar", 3, 11.4, 12.4, {}, u("es_sugar", "Sugar lumps", ["They're three feet across. It's a delivery. It says \"FOR THE OLD GIRL\".", "There's a line of ants. There's an ant at the front, looking at it. He's waited his whole LIFE for this. He's got no PLAN."])],
		["es_rack", 4, 2.6, 12.4, {}, u("es_rack", "The dish rack", ["Four dishes. Pointing at the SKY. I've got ONE. I had to climb on the roof. They just left theirs out to DRY.", "I tapped one. It went \"ting\". Something, a long way up, went \"ting\"."])],
	]
	for q: Array in things:
		var at := _yard(l, q[1])
		_lay(p, q[0], at.x + q[2], at.y + q[3], q[4], q[5])
	var from := Streets.corner(l[0]).x
	_lay(p, "es_hydrant", from + 15.6, road(SAUCER) - 2.8, {}, u("es_hydrant", "The hydrant", "Somebody's knitted it a SWEATER. It's got a bobble. It's ready for anything but a FIRE."))
	for i in 5: # spoons, for a fence. It's low, so it can go on the near side
		_lay(p, "es_spoons", from + 6.0 + i * 13.0, road(SAUCER) + 7.2)
	_lay(p, "es_stir", from + 26.0, road(SAUCER) + 8.6, {}, u("es_stir", "A hole, with a spoon in it", ["There's a hole. There's a spoon in it. It's as tall as ME, and most of it's UNDERGROUND. What are they STIRRING?", "I gave it one turn. A drain gurgled. In a different STREET."]))


static func _bath(p: Place) -> void:
	var l := lots(LAST)
	if l.is_empty(): return
	var at := Vector3(Streets.corner(l[l.size() - 1]).x + 11.8, 0, Streets.corner(l[0]).y + 12.2)
	if p.things.has("es_bath"):
		if p.things.es_bath.get("bottle", 0) == 1 - mini(num("bottle"), 1): return
		at = p.things.es_bath.at
		p.remove("es_bath")
		p.put("es_bath", at.x, at.z, 0, {"bottle": 1 - mini(num("bottle"), 1)}, {"id": "es_bath", "name": "A birdbath"})
	else: _lay(p, "es_bath", at.x, at.z, {"bottle": 1 - mini(num("bottle"), 1)}, {"id": "es_bath", "name": "A birdbath"})
	if p.things.has("es_bath"): p.things.es_bath["bottle"] = 1 - mini(num("bottle"), 1)


## What's sticking up out of the beach: [id, which, across, down, what's under it]. The first is ten steps from the anchor, going toward the light.
const DIGS := [
	["es_dig0", "bucket", 7.7, 7.8, ""],
	["es_dig1", "castle", 10.4, 6.3, "It's got a moat. It's got a flag. It's got a tiny DOOR. I knocked. I'm not digging up somebody's HOUSE."],
	["es_dig2", "towel", 7.3, 10.0, "Nothing. A sandwich crust, and a coin from a country that's got a different NAME now."],
	["es_dig3", "umbrella", 11.0, 10.2, "I dug. I found the bottom of the umbrella. It's the only thing holding it UP. I've put it back. We never MET."],
]


static func people(p: Place) -> void:
	if p.key != "pudding": return
	if _in != p: _start(p)
	if G.hero != "Norb":
		return
	var c := green(LAST)
	if c.x >= 0:
		_bath(p)
		for q: Array in DIGS:
			if not p.things.has(q[0]): p.put("es_dig", c.x + q[2], c.y + q[3], 0, {"k": q[1], "dug": num("n_" + q[0]) if num("bottle") and q[0] != "es_dig1" else 0}, {"id": q[0], "name": {"bucket": "A bucket, upside down", "castle": "A sandcastle", "towel": "A towel", "umbrella": "An umbrella"}[q[1]], "free": true, "reach": 0.95})
		if num("hat") and not p.things.has("es_bighat"): _hatted(p)
	if G.special != "": return
	if c.x >= 0:
		if not p.folk.has("Bernard"): p.person("Bernard", c.x + 7.2, c.y + 5.2, 20)
		if not p.folk.has("Man On The Pier"):
			var f := p.person("Man On The Pier", west(LAST) + PIER + 0.75, road(LAST) + 14.45, 0, "sit")
			_carry(f, "rod")
	_come_and_go(p)


static func _hatted(p: Place) -> void:
	var c := green(LAST)
	p.put("es_bighat", c.x + 4.2, c.y + 4.4, 0, {}, {"id": "es_bighat", "name": "A very big hat", "free": true, "y": TOP, "reach": 0.0})


## What moves by itself: the light, the steam, and the lights on the saucer.
static func _start(p: Place) -> void:
	_in = p
	_walks.clear()
	_doors = []
	_puffs = []
	_rims = []
	_lamp = null
	_reply = ["", 0.0]
	for k: String in [LAST, SAUCER]:
		for id: String in lots(k):
			if Streets.LOTS[id] != "locked": continue
			var r := Rect2(Vector2(Streets.corner(id)), Vector2(14, 14))
			for dd: Dictionary in p.doors:
				if dd.lock != "" and dd.edge.z == 0 and r.has_point(Vector2(dd.at.x, dd.at.z)):
					_doors.append([dd, k, 0.0])
					break
	var c := green(LAST)
	if c.x >= 0:
		_lamp = Node3D.new()
		_lamp.position = Vector3(c.x + 4.2, LIT, c.y + 4.4)
		p.add_child(_lamp)
		for side: float in [0.0, 180.0]:
			var n := MeshInstance3D.new()
			n.mesh = _ray()
			n.material_override = _thin(Color.WHITE)
			n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			n.rotation.y = deg_to_rad(side)
			_lamp.add_child(n)
		var s := SpotLight3D.new() # and where it falls
		s.light_color = Color("ffe8a8")
		s.light_energy = 5.0
		s.spot_range = 34.0
		s.spot_angle = 11.0
		s.light_specular = 0.0
		s.rotation = Vector3(deg_to_rad(-24.0), PI, 0)
		_lamp.add_child(s)
	c = green(SAUCER)
	if c.x >= 0:
		var mid := Vector3(c.x + 7.0, 0, c.y + 5.8)
		for i in 2:
			var n := p.put("es_rim", mid.x, mid.z, 0, {"n": i}, {"free": true})
			n.visible = false
			_rims.append(n)
		for i in 5:
			var b := SphereMesh.new()
			b.radius = 0.4
			b.height = 0.8
			b.radial_segments = 10
			b.rings = 5
			var n := MeshInstance3D.new()
			n.mesh = b
			n.material_override = _thin(Color(0.8, 0.84, 0.9, 0.1))
			n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			p.add_child(n)
			_puffs.append([n, i / 5.0, mid + SPOUT.rotated(Vector3.UP, deg_to_rad(40.0))])


## One arm of the light: thick at the lamp, and nothing at all by the end.
static func _ray() -> ArrayMesh:
	var t := SurfaceTool.new()
	t.begin(Mesh.PRIMITIVE_TRIANGLES)
	var ring := func(i: int, j: int) -> void:
		var far := i / 8.0
		var a := j * TAU / 14
		t.set_color(Color(1.0, 0.9, 0.6, 0.2 * (1.0 - far) * (1.0 - far)))
		t.add_vertex(Vector3(cos(a) * (0.25 + far * 1.7), sin(a) * (0.25 + far * 1.5) - far * 1.6, 0.95 + far * 23.0))
	for i in 8:
		for j in 14:
			for q: Vector2i in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 0), Vector2i(1, 1), Vector2i(0, 1)]: ring.call(i + q.x, j + q.y)
	return t.commit()


static func _thin(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_color = c
	m.vertex_color_use_as_albedo = c == Color.WHITE
	m.render_priority = 110
	return m


# ---------------------------------------------------------------- who's out

static func _spot(who: String, i: int) -> Vector3:
	var w: Dictionary = OUT[who]
	var q: Array = w.goes[i % w.goes.size()]
	return Vector3(west(w.row) + q[0], 0, road(w.row) + (-1.3 if q[1] == 0 else 5.3))


static func _awake(who: String, hour: float) -> bool: return not OUT[who].get("day", false) or hour > 7.0 and hour < 21.0


## They come and go when he's not there to see it.
static func _come_and_go(p: Place) -> void:
	var g := Game.me
	var me := g.norb.position if g and is_instance_valid(g.norb) and g.place == p else Vector3(-99, 0, -99)
	for who: String in OUT:
		if green(OUT[who].row).x < 0: continue
		var up := _awake(who, G.hour)
		if p.folk.has(who):
			if not up and p.folk[who].position.distance_to(me) > 24.0:
				p.drop(who)
				_walks.erase(who)
		elif up:
			var i := randi() % 4
			var at := _spot(who, i)
			if at.distance_to(me) < 24.0: continue
			_carry(p.person(who, at.x, at.z, 90), OUT[who].get("with", ""))
			_walks[who] = {"path": PackedVector3Array(), "wait": randf() * 5.0, "said": 0.0}


static func _carry(who: Person, what: String) -> void:
	var m := Kit.Mesher.new()
	match what:
		"chair": # folded, under one arm
			for i in 7: m.box(v(0.42, 0.74 + i * 0.075, 0.0), v(0.05, 0.07, 0.62), Color("e06a5a") if i % 2 else Color("f4ecd8"))
			for z: float in [-0.33, 0.33]: m.bar(v(0.42, 0.6, z), v(0.42, 1.36, z), 0.022, Color("b08a5a"))
		"flippers":
			for x: float in [-0.12, 0.12]: m.box(v(x * 1.3, 0.035, 0.26), v(0.2, 0.04, 0.34), Color("f0c040")).box(v(x * 1.3, 0.05, 0.08), v(0.15, 0.07, 0.2), Color("d8a020"))
		"cup": cup(m, v(0.27, 0.98, 0.36), 0.75, Color("f4f0ea"), Color("b0703a"))
		"board": m.box(v(0.3, 1.0, 0.3), v(0.26, 0.34, 0.025), Color("8a5a38")).box(v(0.3, 0.99, 0.318), v(0.22, 0.28, 0.012), Color("f4f0e4"))
		"rod":
			m.bar(v(0.26, 0.7, 0.3), v(0.3, 1.75, 1.9), 0.018, Color("8a6a40"), 0, 0, 5, 0.008).bar(v(0.3, 1.75, 1.9), v(0.3, 0.02, 2.9), 0.005, Color("e8e8e0"), 0, 0, 3)
	if not m.v.is_empty(): who.add_child(Kit.show(m.done()))


static func _step(g: Game, dt: float) -> void:
	var p := g.place
	var me := g.norb.position
	for who: String in _walks:
		if not p.folk.has(who): continue
		var q: Person = p.folk[who]
		if q.position.distance_to(me) > 34.0:
			q.speed = 0.0
			continue
		var w: Dictionary = _walks[who]
		var near := q.position.distance_to(me)
		if w.path.is_empty():
			q.speed = 0.0
			w.wait -= dt
			if near < 2.2: q.face_to(me)
			if w.wait > 0.0: continue
			w.wait = randf_range(2.0, 8.0)
			w.path = p.path(q.position, _spot(who, randi() % 5))
			continue
		var d: Vector3 = (w.path[0] - q.position) * Vector3(1, 0, 1)
		if d.length() < 0.15:
			w.path.remove_at(0)
			continue
		if near < 1.3 and d.dot(me - q.position) > 0.0 or _car(g, q.position, d): # waits for him, or for a car
			q.speed = 0.0
			continue
		var pace: float = OUT[who].speed
		q.position += d.limit_length(minf(d.length(), pace * dt))
		q.speed = pace
		q.turn(atan2(d.x, d.z))


static func _car(g: Game, at: Vector3, d: Vector3) -> bool:
	if absf(d.z) < absf(d.x): return false
	return g.life.cars.any(func(c: Dictionary) -> bool: return c.n != null and is_instance_valid(c.n) and absf(c.n.position.x - at.x) < 6.0 and absf(c.n.position.z - at.z - signf(d.z) * 1.6) < 0.7)


# ---------------------------------------------------------------- every frame

static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p.key != "pudding" or _in != p: return
	var me := g.norb.position
	var last := green(LAST).x >= 0 and me.z > road(LAST) - 58
	var east := green(SAUCER).x >= 0 and me.x > west(SAUCER) - 36 and absf(me.z - road(SAUCER)) < 50.0
	if not last and not east: return
	_t += dt
	var dark := g.hour > 19.3 or g.hour < 6.3
	if _lamp:
		_lamp.visible = last and dark
		if _lamp.visible: _lamp.rotation.y = fmod(_t * 0.55, TAU)
	if east:
		for i in _rims.size(): _rims[i].visible = dark and int(_t * 1.6) % 2 == i
		_steam(g, dt)
	_step(g, dt)
	_hush = maxf(0.0, _hush - dt)
	if _reply[0] != "":
		_reply[1] -= dt
		if _reply[1] <= 0.0:
			g.bark(_reply[0])
			_reply[0] = ""
			_hush = 9.0
	if _hush > 0.0 or g.robot or g.norb.talking > 0.0 or not g.guards.is_empty() or p.inside >= 0: return
	if int(_t) % 6 == 0: _come_and_go(p)
	_hush = 0.4
	for who: String in PASSING:
		if not p.folk.has(who) or p.folk[who].position.distance_to(me) > 3.2 or _walks.get(who, {}).get("said", 0.0) > _t: continue
		if not _walks.has(who): _walks[who] = {"path": PackedVector3Array(), "wait": 1e9, "said": 0.0} # they stay where they are
		_walks[who].said = _t + randf_range(18.0, 34.0)
		_hush = 4.0
		g.bark(_next(who), p.folk[who])
		return
	for q: Array in _doors:
		if q[2] > _t or me.distance_to(q[0].at) > 5.2: continue
		listen(g, q)
		return


## They take turns at what they've got to say.
static func _next(who: String) -> String:
	_said[who] = int(_said.get(who, -1)) + 1
	return PASSING[who][_said[who] % PASSING[who].size()]


## What's going on behind that one.
static func listen(g: Game, q: Array) -> void:
	q[2] = _t + 45.0
	var k: String = q[1]
	var night := g.hour > 22.5 or g.hour < 6.0
	var l: Array = LATE[k] if night and num(k) % 3 else MURMUR[k] # the ones worth something can be heard at any hour
	var i := num(k) % l.size()
	put(k, num(k) + 1)
	if not box().get("heard") is Dictionary: box()["heard"] = {}
	box()["heard"][k + str(i)] = 1
	g.bark(l[i][0], q[0].leaf)
	_reply = [l[i][1], 1.8 + l[i][0].length() * 0.05]
	_hush = 10.0


static func _steam(g: Game, dt: float) -> void:
	_whistle -= dt
	var blow := _whistle < 0.0
	if _whistle < -2.6: _whistle = randf_range(70.0, 130.0)
	for q: Array in _puffs:
		q[1] = fmod(q[1] + dt * (0.7 if blow else 0.22), 1.0)
		var n: MeshInstance3D = q[0]
		n.position = q[2] + Vector3(-q[1] * 0.7 + sin(_t + q[1] * 5.0) * 0.12, q[1] * 2.6, 0)
		n.scale = Vector3.ONE * (0.35 + q[1] * (1.8 if blow else 1.2))
		n.transparency = q[1]
	if blow and _whistle + dt >= 0.0 and _puffs.size() > 0:
		var far: float = g.norb.position.distance_to(_puffs[0][2])
		if far < 26.0 and g.busy == 0: Sound.play("squeak", -8.0 - far * 0.6, 1.7)


# ---------------------------------------------------------------- what he can do

static func verb(id: String) -> String:
	match id:
		"es_light": return "Read the plaque"
		"es_horn": return "Sound the horn"
		"es_anchor": return "Take ten steps" if num("bottle") and not num("trunk") else "Look at the anchor"
		"es_bath": return "Look in the birdbath" if num("bottle") else "Take the bottle"
		"es_buoy": return "Ring it"
		"es_peri": return "Look in the end"
		"es_wheel": return "Take the wheel"
		"es_tube": return "Have a cup of tea" if num("tea") else "Speak into the tube"
		"es_stir": return "Give it a stir"
	if id.begins_with("es_dig"): return "Dig here" if num("bottle") and not num("trunk") else "Look at it"
	return ""


static func wants(id: String) -> bool: return id == "@Bernard" and num("trunk") > 0 and num("hat") == 0 and Game.me and Game.me.place and Game.me.place.key == "pudding"


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding": return false
	if id.begins_with("@"):
		var who := id.substr(1)
		if who == "Bernard": await _bernard(s)
		elif TALKS.has(who): await _chat(g, who)
		else: return false
		return true
	if not id.begins_with("es_"): return false
	var n := num("n_" + id)
	put("n_" + id, n + 1)
	match id:
		"es_horn": await _horn(g, n)
		"es_bath": await _bottle(g, n)
		"es_tube": await _tube(s, n)
		"es_buoy":
			Sound.play("bell")
			g.bark(["It's for telling boats where the rocks are. There's a ROCKERY. So it's ACCURATE.", "Somebody inside shouted \"LAND!\" I think they've been holding on to that."][n % 2])
		"es_anchor":
			if num("bottle") and not num("trunk"): await _pace(g)
			else: g.bark(["It's an anchor. It's stopping the street from floating off. It's never floated off. You can't ARGUE with it.", "It's chained to a mailbox. So one of them's going NOWHERE."][n % 2])
		_:
			if id.begins_with("es_dig"): await _dig(s, id)
			elif UpPlaces.says.has(id):
				var l: Array = UpPlaces.says[id]
				g.bark(l[n % l.size()])
			else: s.look(id)
	return true


static func _chat(g: Game, who: String) -> void:
	var n := num("w_" + who)
	put("w_" + who, n + 1)
	var p: Person = g.place.folk[who]
	p.speed = 0.0
	p.face_to(g.norb.position)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	Traits.learn("talk", 1.5)
	var l: Array = TALKS[who]
	if who == "Man In A Long Coat" and n >= l.size():
		if G.seconds < float(box().get("black", 0.0)):
			await g.talk([["Man In A Long Coat", "Not now. That curtain moved."]] if n % 2 else [["Man In A Long Coat", "Pace yourself. I've seen men twice your size. They can FEEL their teeth."]])
		else:
			put("black", G.seconds + 300.0)
			Sound.play("fizz")
			G.fizz = 1.0
			await g.talk([[["Man In A Long Coat", "First one's free."], ["Norb", "...This is just a THERMOS."], ["Man In A Long Coat", "That's right, officer. It's just a thermos."], ["Norb", "I can see through TIME."]],
				[["Man In A Long Coat", "Same again?"], ["Norb", "I don't know what you're TALKING about. ...Yes."]]][mini(n - l.size(), 1)])
	else: await g.talk(l[mini(n, l.size() - 1)])
	if _walks.has(who) and OUT.has(who):
		_walks[who].wait = 2.0
		_walks[who].path = PackedVector3Array()
	_hush = 8.0


# ---------------------------------------------------------------- Last Street

static func _bernard(s: Story) -> void:
	var g := s.g
	g.place.folk["Bernard"].face_to(g.norb.position)
	if num("trunk") and not num("hat"):
		await _crown(s)
		return
	var n := num("w_Bernard")
	put("w_Bernard", n + 1)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	var l: Array = [
		[["Bernard", "Mind the tide."], ["Norb", "WHAT tide?"], ["Bernard", "Exactly."], ["Norb", "...Is that a LIGHTHOUSE?"], ["Bernard", "Well, it's not for the moths. They think it is."]],
		[["Bernard", "She came with a hat, this lighthouse. It's on the paperwork. \"HAT, ONE.\""], ["Norb", "WHERE is it?"], ["Bernard", "Keeper before me buried it. To keep it safe. He wrote down where, and he put that in a bottle, and he put the bottle in the sea."], ["Norb", "There's no SEA."], ["Bernard", "Aye. So it'll not have got far."]],
		[["Norb", "How far IS the sea?"], ["Bernard", "Three hundred miles."], ["Norb", "Which WAY?"], ["Bernard", "That's never been settled."]],
		[["Norb", "What does it DO, if there's no ships?"], ["Bernard", "Nobody's ever hit us."], ["Norb", "That's a PERFECT record."], ["Bernard", "I don't like to boast."]],
		[["Bernard", "The bulb's called Leonard. He's up all night."], ["Norb", "So am I."], ["Bernard", "Aye. He's mentioned a light. In a basement."], ["Norb", "...Tell him I SAID hello."]]]
	if num("hat"): l = [
		[["Bernard", "She's stood up straighter, since."], ["Norb", "It's the BRIM. It does that."]],
		[["Bernard", "Truck stopped last night. Fella got out. He took his own hat off."], ["Norb", "That's just MANNERS."]],
		[["Bernard", "Wind got under it on Tuesday. She tipped it."], ["Norb", "At WHO?"], ["Bernard", "There was nobody there."], ["Norb", "That's when it COUNTS."]]]
	elif n >= l.size(): l = [[["Bernard", "Have you looked in the water, for that bottle?"], ["Norb", "WHAT water?"], ["Bernard", "Whatever there is."]], [["Bernard", "No ships."], ["Norb", "Good WORK."]]] if not num("bottle") else [[["Bernard", "Ten steps from the anchor. He'd short legs, mind."]], [["Bernard", "It'll be under the sand. That's what sand's for."]]]
	await g.talk(l[n % l.size()])
	_hush = 8.0


static func _bottle(g: Game, n: int) -> void:
	if num("bottle"):
		g.bark(["There's a bird in it. She's got a look on her face. She's been waiting for that bottle to MOVE.", "It's the biggest body of water on the street. It's got a WAITING list."][n % 2])
		return
	put("bottle", 1)
	Sound.play("pop")
	await g.talk([["Norb", "There's a bottle in it. It's gone round and round so long, it's worn a GROOVE."], ["Norb", "\"TO WHOEVER FINDS THIS. HER HAT'S WHERE IT'S DRY. STAND AT THE ANCHOR. TEN STEPS, STRAIGHT FOR THE LIGHT.\""], ["Norb", "\"P.S. SORRY ABOUT THE SEA.\""], ["Norb", "Somebody's buried a HAT. On PURPOSE. I've got to sit down. ...No. I've got to DIG."]])
	_bath(g.place)
	G.save()


## He counts them out loud, and it's for whoever's playing to see where he'd end up.
static func _pace(g: Game) -> void:
	await g.talk([["Norb", "Ten steps. STRAIGHT for the light."], ["Norb", "He'd have had smaller feet than me. EVERYBODY had smaller feet. So it's not far."], ["Norb", "If I stand right here, there's the light. So it's on the line BETWEEN us."]])


static func _dig(s: Story, id: String) -> void:
	var g := s.g
	var q: Array = DIGS[int(id.right(1))]
	if num("trunk"):
		g.bark("I've had what's under THIS beach. I'm leaving the rest for the public." if q[4] == "" else "It's somebody's day at the beach. It's been going since 1962.")
		return
	if not num("bottle"):
		g.bark(["It's a nice bit of sand. I'd need a REASON to dig in it.", "I could dig. I've got the hands for it. I haven't got the EVIDENCE."][num("n_" + id) % 2] if q[4] != DIGS[1][4] else "It's got a moat. It's got a flag. It's got better windows than MINE.")
		return
	Sound.play("rustle")
	if q[4] != "":
		if q[1] != "castle": _redig(g.place, q, 1)
		g.bark(q[4])
		return
	put("trunk", 1)
	_redig(g.place, q, 1)
	g.stage.shake = 0.3
	Sound.play("thud")
	await g.talk([["Norb", "Sand. Sand. More sand. A crab. It's a PLASTIC crab. Sand."], ["Norb", "CLUNK."], ["Norb", "It's a trunk. It's the size of a CAR. \"HAT, LIGHTHOUSE, ONE. DO NOT BEND.\""], ["Norb", "It's a trilby. It's nine feet ACROSS. It's got a silk band. It's got a little FEATHER."], ["Norb", "I'm not crying. It's sea AIR."]])
	G.save()


static func _redig(p: Place, q: Array, dug: int) -> void:
	if not p.things.has(q[0]): return
	var t: Dictionary = p.things[q[0]]
	var at: Vector3 = t.at
	var name_: String = t.name
	p.remove(q[0])
	p.put("es_dig", at.x, at.z, 0, {"k": q[1], "dug": dug}, {"id": q[0], "name": name_, "free": true, "reach": 0.95})


static func _crown(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "I've got something of HERS."], ["Bernard", "..."], ["Bernard", "Forty one years I've had her out in the wind."], ["Norb", "It's a size nine HUNDRED."], ["Bernard", "She's got a big lamp room."]])
	g.lock()
	await g.ui.fade(1.0, 0.4)
	put("hat", 1)
	if not g.place.things.has("es_bighat"): _hatted(g.place)
	Sound.play("creak")
	await g.ui.fade(0.0, 0.6)
	g.loose()
	Sound.play("win")
	await g.talk([["Bernard", "There."], ["Norb", "It SUITS her."], ["Bernard", "Aye. She's finished."], ["Bernard", "There's one came with it. It's a small. For whoever's keeping her company."]])
	await s._new_hat("seahat")
	Purse.earn(g, 40, "\"REWARD, LOST PROPERTY.\" The county's had it in an envelope since 1962.")
	G.save()


static func _horn(g: Game, n: int) -> void:
	put("horn", num("horn") + 1)
	Sound.play("horn", 2.0, 0.55)
	g.stage.shake = 0.4
	for q: Array in _doors: if q[1] == "l" and q[0].at.distance_to(g.norb.position) < 30.0: g.bark("\"IS IT IN?!\"", q[0].leaf)
	await g.talk([
		[["Norb", "That's the loudest thing I've ever done on PURPOSE."], ["Bernard", "NOT YET!"], ["Norb", "...Every door on the street just SIGHED."]],
		[["Bernard", "NOT YET!"], ["Norb", "They got all the way to their COATS that time."]],
		[["Norb", "..."], ["Norb", "Something honked BACK. It was a long way off."], ["Bernard", "That'll be Nebraska."]],
		[["Bernard", "You'll wear it out."], ["Norb", "What HAPPENS if it wears out?"], ["Bernard", "Then we'd not know if it was foggy."]]][n % 4])
	_hush = 8.0


# ---------------------------------------------------------------- Saucer Street

## How she takes it: [what's asked, what he can say, which of them it is]
const ORDER := [
	["Milk?", ["First", "After", "Never. It's an INSULT"], 1],
	["And how many sugars?", ["Two", "Four", "Eleven", "None. I'm sweet ENOUGH"], 2],
	["And you'll give it a stir?", ["Once around", "Nobody's to STIR it", "Till it's DIZZY"], 1],
]


static func _tube(s: Story, n: int) -> void:
	var g := s.g
	if num("tea"):
		if G.seconds < float(box().get("due", 0.0)):
			await g.talk([["The Tube", "It's still in the pot, dear. We ARE the pot. Give us a minute."]])
			return
		put("due", G.seconds + 240.0)
		Sound.play("ding")
		G.nerve = 0.0
		G.fizz = minf(1.0, G.fizz + 0.35)
		await g.talk([
			[["The Tube", "One lump, dear, or eleven?"], ["Norb", "I'm trying to cut DOWN."], ["Norb", "...It's really good tea. I can hear COLORS. They're beige."]],
			[["Norb", "Any word? From the FIRST one?"], ["The Tube", "Nothing yet, dear. Have a biscuit."]],
			[["The Tube", "We've put your name on a cup, dear."], ["Norb", "It says \"NORMAN\"."], ["The Tube", "It was in the sale."]],
			[["Norb", "Do you ever come OUT?"], ["The Tube", "What for, dear? The tea's in here."], ["Norb", "...I've been trying to explain that to people for YEARS."]]][num("cups") % 4])
		put("cups", num("cups") + 1)
		return
	if n == 0:
		await g.talk([["Norb", "Hello? This is Norbert Plunkett. I come in PEACE."], ["The Tube", "How does she take it, dear?"], ["Norb", "How does WHO take it?"], ["The Tube", "...Not today, then."], ["Norb", "There's somebody IN there. There's somebody in there, and they've got STANDARDS."]])
		return
	var right := true
	g.lock()
	await g.talk([["The Tube", "How does she take it, dear?"]])
	for q: Array in ORDER:
		g.lock()
		await g.say("The Tube", q[0])
		var i := await g.ask(q[1])
		g.hush()
		if i != q[2]: right = false
	g.loose()
	if not right:
		Sound.play("bad")
		await g.talk([["The Tube", "Oh, no. No, dear. She'd be up all night."], ["Norb", "The whole STREET knows how she takes it. I can hear them, through the DOORS."]] if num("n_es_tube") % 2 else [["The Tube", "That's how you'd take it, dear. That's not how SHE takes it."]])
		G.save()
		return
	await _let_in(s)


static func _let_in(s: Story) -> void:
	var g := s.g
	put("tea", 1)
	put("due", G.seconds + 240.0)
	Sound.play("creak")
	g.stage.shake = 0.3
	await g.talk([["The Tube", "...Oh, come IN, dear. You've been ages."], ["Norb", "There's a hatch. There's a LIGHT. There's eleven of them in there. In a ring. They've got a biscuit TIN."], ["Norb", "\"World's Second Largest Teapot.\" So where's the FIRST?"], ["The Tube", "..."], ["The Tube", "It left, dear."], ["Norb", "I KNEW IT."], ["The Tube", "That's why we keep the lights on. In case it's looking for a saucer."], ["Norb", "I've got SO many questions."], ["The Tube", "Drink your tea, dear. And put this on. You'll catch your death."]])
	await s._new_hat("teacozy")
	g.ui.toast("Member number twelve", "The Second Largest Teapot Society. There's always a cup going.", Color("f0b8c8"))
	G.save()


## Walks to everything on both of them, uses it all, digs in the wrong places and the right one, and is let into the pot.
static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: at the ends of town, " + t)
	if green(LAST).x < 0 or green(SAUCER).x < 0:
		print("THE ENDS OF TOWN aren't out yet")
		return
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	var c := green(LAST)
	var from := Vector3(west(LAST) + 1.0, 0, road(LAST) - 1.0)
	var mine := p.things.keys().filter(func(id: String) -> bool: return id.begins_with("es_") or id in ["@Bernard", "@Man On The Pier"])
	for id: String in ["es_light", "es_horn", "es_anchor", "es_bath", "es_dig0", "es_dig3", "es_sale", "es_boat", "es_ring", "es_peri", "es_buoy", "es_wheel", "es_tide", "es_float", "es_tube", "es_plaque", "es_watch", "es_party", "es_cups", "es_sugar", "es_rack", "es_stir", "es_hydrant", "@Bernard", "@Man On The Pier"]:
		if id not in mine: bad.call("there's no " + id)
	for id: String in mine:
		var q := p.path(p.spots["porch"] if id == "es_tube" else from if p.things[id].at.z > road(LAST) - 20 else Vector3(west(SAUCER), 0, road(SAUCER) - 1.0), p.things[id].at)
		if q.is_empty() or q[-1].distance_to(p.things[id].at * Vector3(1, 0, 1)) > float(p.things[id].reach) + 0.3: bad.call("can't get to " + id)
	for who: String in OUT:
		if not p.folk.has(who) and _awake(who, G.hour): bad.call("%s isn't out" % who)
		for i in OUT[who].goes.size():
			if p.nearest_free(_spot(who, i)).distance_to(_spot(who, i)) > 1.0: bad.call("%s would walk into something at %d" % [who, i])
	# nothing's to be dug up before he knows about it
	await s.use("es_dig0")
	if num("trunk"): bad.call("he dug it up without being told")
	for i in 3: for id: String in mine: if id not in ["es_bath", "es_tube", "@Bernard"]: await s.use(id)
	for i in 6: await s.use("@Bernard")
	await s.use("es_bath")
	if not num("bottle") or verb("es_dig0") != "Dig here": bad.call("the bottle's no good")
	await s.use("es_anchor")
	for id: String in ["es_dig1", "es_dig2", "es_dig3"]: await s.use(id)
	if num("trunk"): bad.call("it's everywhere")
	await s.use("es_dig0")
	if not num("trunk") or num("hat") or not wants("@Bernard"): bad.call("it isn't there")
	G.extra["edge"] = JSON.parse_string(JSON.stringify(box())) # put down for the night, and picked up again
	people(p)
	await s.use("@Bernard")
	if not medal("es_hat") or not p.things.has("es_bighat") or "seahat" not in G.owned: bad.call("she's got no hat")
	for i in 4: await s.use("@Bernard")
	for id: String in ["es_dig0", "es_dig1", "es_bath", "es_anchor"]: await s.use(id)
	for i in 2: await s.use("es_tube")
	if not num("tea"): await _let_in(s)
	if not medal("es_tea") or "teacozy" not in G.owned: bad.call("they won't have him")
	for i in 5:
		put("due", 0.0)
		await s.use("es_tube")
	await s.use("es_tube")
	for who: String in TALKS:
		if not p.folk.has(who): continue
		for i in TALKS[who].size() + 3:
			put("black", 0.0)
			await s.use("@" + who)
	for q: Array in _doors:
		for i in 11: listen(g, q)
	var hour := g.hour
	for h: float in [12.0, 23.0]:
		g.hour = h
		for at: Vector3 in [Vector3(c.x + 7.0, 0, road(LAST) - 1.0), Vector3(west(SAUCER) + 30.0, 0, road(SAUCER) - 1.0)]:
			g.norb.position = p.nearest_free(at)
			for i in 200: tick(g, 0.05)
		if h > 20.0 and (_lamp == null or _rims.is_empty()): bad.call("it's dark")
	g.hour = hour
	# a map made after that's got the hat on it already
	var again: Place = Places.make("pudding")
	people(again)
	if not again.things.has("es_bighat") or again.things.es_bath.get("bottle", 1) != 0: bad.call("it's all been put back after a save")
	again.free()
	_in = null
	people(p)
	print("THE ENDS OF TOWN all right")


# ---------------------------------------------------------------- what it's all made of

const PIER := 37.0 # how far along the street it is
const LIT := 7.75 # how high the lamp is
const TOP := 9.0 # and where a hat would go
const SPOUT := Vector3(-3.75, 4.55, 0)
const WHITE := Color("f0eadc")
const RED := Color("c8483a")
const WOOD := Color("8a6a4a")
const GREY := Color("8c9296")
const BRASS := Color("d0a040")
const CHINA := Color("f2eee6")
const ROSE := Color("d8607a")
const NAVY := Color("2a4a6a")


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func cup(m: Kit.Mesher, at: Vector3, s: float, c: Color, tea := Color("a8642e")) -> void:
	m.cyl(at, 0.13 * s, 0.17 * s, 0.025 * s, c, 0, 0, 14).cyl(at + v(0, 0.025, 0) * s, 0.05 * s, 0.105 * s, 0.12 * s, c, 0, 0, 12).cyl(at + v(0, 0.138, 0) * s, 0.09 * s, 0.09 * s, 0.01 * s, tea, 0, 0, 12)
	m.bar(at + v(0.1, 0.12, 0) * s, at + v(0.155, 0.09, 0) * s, 0.012 * s, c, 0, 0, 5).bar(at + v(0.155, 0.09, 0) * s, at + v(0.08, 0.045, 0) * s, 0.012 * s, c, 0, 0, 5)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which == "seahat":
		var c := Color("f0c030")
		m.cyl(v(0, y, 0), 0.17, 0.12, 0.15, c, 0, 0.05, 14).ball(v(0, y + 0.15, 0), v(0.12, 0.05, 0.12), c, 0, 0.05)
		m.cyl(v(0, y - 0.03, 0), 0.24, 0.165, 0.045, c.darkened(0.06), 0, 0.05, 18)
		m.at(v(0, y - 0.035, -0.2), v(24, 0, 0)).box(v(0, 0, -0.05), v(0.28, 0.02, 0.2), c.darkened(0.06), 0, 0.05).at() # longer at the back
		return true
	if which == "teacozy":
		for i in 5: m.cyl(v(0, y - 0.03 + i * 0.045, 0), 0.178 - i * i * 0.006, 0.178 - (i + 1) * (i + 1) * 0.006, 0.046, [ROSE, WHITE, Color("8ac0b0")][i % 3], 15, 0, 16)
		m.ball(v(0, y + 0.23, 0), v(0.06, 0.055, 0.06), WHITE, 15)
		m.cyl(v(0.165, y + 0.03, 0.03), 0.045, 0.04, 0.02, Color("3a3036"), 0, 0, 10) # that's for the spout
		return true
	return false


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("es_"): return false
	match kind:
		"es_light":
			m.size = v(3.9, 9.0, 3.9)
			m.cyl(v(0, 0, 0), 2.1, 2.0, 0.4, Color("a8a49a"), 13, 0, 24)
			for i in 6: m.cyl(v(0, 0.4 + i * 1.02, 0), 1.6 - i * 0.1, 1.5 - i * 0.1, 1.02, RED if i % 2 else WHITE, 13, 0, 24)
			m.box(v(0, 1.4, 1.55), v(1.05, 2.0, 0.16), WHITE).box(v(0, 1.36, 1.62), v(0.84, 1.84, 0.08), NAVY, 1).ball(v(0.3, 1.3, 1.68), v(0.05, 0.05, 0.04), BRASS)
			m.box(v(0, 0.24, 2.1), v(1.4, 0.24, 0.5), Color("a8a49a"), 13)
			m.box(v(1.0, 1.7, 1.24), v(0.5, 0.3, 0.05), BRASS)
			for q: Array in [[3.4, 0.0], [5.3, 0.0], [3.9, 90.0]]: m.at(Vector3.ZERO, v(0, q[1], 0)).box(v(0, q[0], 1.62 - q[0] * 0.095), v(0.44, 0.6, 0.12), WHITE).box(v(0, q[0], 1.69 - q[0] * 0.095), v(0.3, 0.46, 0.03), Color("ffe0a0"), 0, 0.55).at()
			m.cyl(v(0, 6.5, 0), 1.2, 1.55, 0.2, NAVY, 0, 0, 24) # where you'd stand, to look for ships
			for i in 14:
				var a := i * TAU / 14
				m.bar(v(cos(a) * 1.46, 6.7, sin(a) * 1.46), v(cos(a) * 1.46, 7.25, sin(a) * 1.46), 0.025, NAVY, 0, 0, 4)
				m.bar(v(cos(a) * 1.46, 7.25, sin(a) * 1.46), v(cos(a + TAU / 14) * 1.46, 7.25, sin(a + TAU / 14) * 1.46), 0.03, NAVY, 0, 0, 4)
			m.cyl(v(0, 6.7, 0), 0.92, 0.92, 0.4, NAVY, 0, 0, 20).cyl(v(0, 7.1, 0), 0.8, 0.8, 1.2, Color("ffe8a8"), 0, 1.1, 20)
			for i in 8:
				var a := i * TAU / 8
				m.bar(v(cos(a) * 0.83, 7.1, sin(a) * 0.83), v(cos(a) * 0.83, 8.3, sin(a) * 0.83), 0.035, NAVY, 0, 0, 4)
			m.cyl(v(0, 8.3, 0), 1.08, 0.3, 0.7, RED, 0, 0, 20).ball(v(0, 9.05, 0), v(0.16, 0.16, 0.16), BRASS)
			m.light(v(0, 7.7, 2.0), Color("ffdf98"), 1.6, 9.0)
		"es_bighat":
			m.size = v(0, 0, 0)
			var c := Color("4a3a32")
			m.at(v(0, -0.62, 0), v(4, 0, -5))
			m.cyl(v(0, 0, 0), 1.55, 1.6, 0.09, c, 15, 0, 28).cyl(v(0, 0.09, 0), 1.0, 0.86, 1.0, c, 15, 0, 24).cyl(v(0, 0.1, 0), 1.03, 1.0, 0.24, Color("a83a3a"), 0, 0, 24)
			m.ball(v(0, 1.08, 0), v(0.86, 0.16, 0.86), c, 15).box(v(0, 1.2, 0.1), v(0.2, 0.12, 1.1), c.darkened(0.3))
			m.bar(v(1.0, 0.2, 0.25), v(1.25, 1.1, 0.0), 0.09, Color("6ac0a0"), 0, 0, 5, 0.02).at()
		"es_horn":
			m.size = v(0.7, 1.2, 0.9)
			m.box(v(0, 0.35, 0), v(0.6, 0.7, 0.6), RED, 1).cyl(v(0, 0.7, 0), 0.12, 0.12, 0.25, GREY)
			m.bar(v(0, 1.0, -0.4), v(0, 1.05, 0.15), 0.08, BRASS, 0, 0, 10).bar(v(0, 1.05, 0.15), v(0, 1.12, 0.65), 0.1, BRASS, 0, 0, 14, 0.34).bar(v(0, 1.121, 0.64), v(0, 1.122, 0.66), 0.28, Color("3a2a1a"), 0, 0, 14)
			m.bar(v(0.32, 0.6, 0.1), v(0.42, 0.95, 0.2), 0.025, GREY).ball(v(0.42, 0.98, 0.2), v(0.06, 0.06, 0.06), RED)
			m.say(v(0, 0.4, 0.305), v(0, 0, 0), "FOG\nONLY", 0.15, WHITE)
		"es_anchor":
			m.size = v(1.3, 1.5, 0.5)
			var c := Color("4a5660")
			m.at(v(0, 0.1, 0), v(-8, 0, 12))
			m.bar(v(0, 0.1, 0), v(0, 1.5, 0), 0.085, c, 0, 0, 8).bar(v(-0.4, 1.28, 0), v(0.4, 1.28, 0), 0.06, c)
			for i in 10: m.bar(v(cos(i * TAU / 10) * 0.13, 1.63 + sin(i * TAU / 10) * 0.13, 0), v(cos((i + 1) * TAU / 10) * 0.13, 1.63 + sin((i + 1) * TAU / 10) * 0.13, 0), 0.035, c, 0, 0, 5)
			for x: float in [-1.0, 1.0]:
				m.bar(v(0, 0.12, 0), v(x * 0.42, 0.25, 0), 0.09, c).bar(v(x * 0.42, 0.25, 0), v(x * 0.62, 0.62, 0), 0.08, c, 0, 0, 7, 0.04)
				m.bar(v(x * 0.44, 0.5, 0), v(x * 0.68, 0.7, 0), 0.03, c, 0, 0, 5, 0.09)
			m.at()
			for i in 7: m.ball(v(0.3 + i * 0.13, 0.05, 0.3 + sin(i * 1.3) * 0.08), v(0.075, 0.035, 0.05), c.lightened(0.15), 0, 0, 4, 6)
		"es_dig":
			m.size = v(0, 0, 0)
			var sand := Color("d8c08a")
			if int(o.get("dug", 0)) > 0:
				m.cyl(v(0, 0.008, 0), 0.5, 0.42, 0.012, Color("7a6440"), 12, 0, 16)
				m.ball(v(0.55, 0.02, 0.1), v(0.35, 0.22, 0.32), sand, 12).ball(v(-0.5, 0.02, -0.2), v(0.25, 0.13, 0.22), sand, 12)
			else: m.ball(v(0, 0, 0), v(0.5, 0.11, 0.45), sand.lightened(0.05), 12)
			var x := 0.55 if int(o.get("dug", 0)) else 0.0
			var y := 0.2 if int(o.get("dug", 0)) else 0.09
			match o.get("k", ""):
				"bucket": m.cyl(v(x, y, 0), 0.19, 0.14, 0.28, Color("4a9ad8"), 0, 0.05, 14).cyl(v(x, y + 0.02, 0), 0.2, 0.2, 0.03, Color("3a80b8"), 0, 0, 14).bar(v(x + 0.25, y - 0.05, 0.12), v(x + 0.4, y + 0.4, 0.05), 0.025, Color("f0c040"))
				"castle":
					m.box(v(0, 0.2, 0), v(0.55, 0.26, 0.45), sand, 12)
					for q: Array in [[-0.27, 0.22], [0.27, 0.22], [-0.27, -0.22], [0.27, -0.22]]: m.cyl(v(q[0], 0.05, q[1]), 0.12, 0.1, 0.42, sand.lightened(0.06), 12, 0, 10).cyl(v(q[0], 0.47, q[1]), 0.12, 0.0, 0.16, sand.lightened(0.1), 12, 0, 10)
					m.box(v(0, 0.16, 0.23), v(0.12, 0.18, 0.02), Color("6a5030")).bar(v(0, 0.3, 0), v(0, 0.72, 0), 0.01, WOOD, 0, 0, 4).box(v(0.08, 0.67, 0), v(0.16, 0.1, 0.01), RED)
				"towel":
					for i in 6: m.box(v(-0.05, 0.12, -0.5 + i * 0.2), v(0.62, 0.025, 0.2), [Color("e8705a"), WHITE, Color("5aa8c8")][i % 3])
				"umbrella":
					m.bar(v(x * 0.4, 0, 0), v(x * 0.4 + 0.12, 1.95, -0.05), 0.03, WHITE)
					for i in 12:
						var a := i * TAU / 12
						var b := (i + 1) * TAU / 12
						var top := v(x * 0.4 + 0.12, 2.0, -0.05)
						m.tri(top, top + v(cos(a) * 0.95, -0.42, sin(a) * 0.95), top + v(cos(b) * 0.95, -0.42, sin(b) * 0.95), v(cos(a) * 0.4, 1, sin(a) * 0.4), v(cos(a) * 0.4, 1, sin(a) * 0.4), v(cos(b) * 0.4, 1, sin(b) * 0.4), Color("f0c040") if i / 2 % 2 else WHITE, Vector2.ZERO, Vector2.ONE, Vector2.RIGHT, Vector2.ZERO)
						m.tri(top - v(0, 0.02, 0), top + v(cos(b) * 0.95, -0.44, sin(b) * 0.95), top + v(cos(a) * 0.95, -0.44, sin(a) * 0.95), Vector3.DOWN, Vector3.DOWN, Vector3.DOWN, Color("a89048"), Vector2.ZERO, Vector2.ONE, Vector2.RIGHT, Vector2.ZERO)
		"es_bath":
			m.size = v(0.8, 0.95, 0.8)
			m.cyl(v(0, 0, 0), 0.24, 0.1, 0.72, Color("a8a69a"), 13).cyl(v(0, 0.7, 0), 0.16, 0.42, 0.14, Color("a8a69a"), 13, 0, 16).cyl(v(0, 0.81, 0), 0.36, 0.36, 0.04, Color("6fa4b8"), 19, 0, 16)
			if o.get("bottle", 0): m.at(v(0.05, 0.89, 0.05), v(0, 35, 82)).cyl(v(0, -0.18, 0), 0.075, 0.075, 0.24, Color("4a9a6a"), 0, 0.25, 10).cyl(v(0, 0.06, 0), 0.07, 0.03, 0.07, Color("4a9a6a"), 0, 0.25, 10).cyl(v(0, 0.13, 0), 0.03, 0.03, 0.09, Color("4a9a6a"), 0, 0.25, 8).cyl(v(0, 0.21, 0), 0.035, 0.035, 0.05, Color("b08a5a")).cyl(v(0, -0.14, 0.03), 0.055, 0.055, 0.17, WHITE).at()
		"es_board":
			m.size = v(1.9, 1.5, 0.25)
			for x: float in [-0.75, 0.75]: m.bar(v(x, 0, 0), v(x, 1.5, 0), 0.05, WOOD, 1, 0, 6)
			m.box(v(0, 1.08, 0.03), v(1.85, 0.8, 0.06), Color("e8f0f0"), 1).box(v(0, 0.75, 0.065), v(1.85, 0.14, 0.02), Color("4a9ab8"))
			m.say(v(0, 1.22, 0.07), v(0, 0, 0), o.get("t", ""), 0.27, NAVY).say(v(0, 0.95, 0.07), v(0, 0, 0), o.get("u", ""), 0.16, RED)
		"es_boat":
			m.size = v(2.8, 0.9, 1.2)
			for x: float in [-0.8, 0.8]: m.box(v(x, 0.13, 0), v(0.35, 0.26, 0.7), Color("9a5a48"), 2)
			for side: float in [-1.0, 1.0]:
				for i in 6: # her sides come in at the ends
					var a := -1.3 + i * 0.433
					var w0 := 0.52 * sqrt(maxf(0.0, 1.0 - pow(a / 1.36, 4)))
					var w1 := 0.52 * sqrt(maxf(0.0, 1.0 - pow((a + 0.433) / 1.36, 4)))
					m.quad(v(a, 0.3, side * w0 * 0.6), v(a + 0.433, 0.3, side * w1 * 0.6), v(a + 0.433, 0.78, side * w1), v(a, 0.78, side * w0), Color("4a8aa8"), 1)
					m.quad(v(a + 0.433, 0.3, side * w1 * 0.6), v(a, 0.3, side * w0 * 0.6), v(a, 0.78, side * w0), v(a + 0.433, 0.78, side * w1), Color("a8845a"), 1)
					m.bar(v(a, 0.79, side * w0), v(a + 0.433, 0.79, side * w1), 0.035, WHITE, 0, 0, 5)
			m.box(v(0, 0.33, 0), v(2.3, 0.05, 0.6), Color("a8845a"), 1)
			for x: float in [-0.6, 0.45]: m.box(v(x, 0.62, 0), v(0.24, 0.05, 0.92), WOOD, 1)
			m.bar(v(-1.0, 0.84, 0.2), v(1.15, 0.86, 0.34), 0.03, Color("d8b880")).box(v(1.2, 0.86, 0.345), v(0.4, 0.03, 0.15), Color("d8b880"))
			m.say(v(0.1, 0.57, 0.475), v(-22, 0, 0), "SOON", 0.24, WHITE)
		"es_ring":
			m.size = v(0.9, 1.5, 0.25)
			m.bar(v(0, 0, -0.06), v(0, 1.5, -0.06), 0.05, WOOD, 1)
			for i in 16:
				var a := i * TAU / 16
				var b := (i + 1) * TAU / 16
				m.bar(v(cos(a) * 0.3, 1.1 + sin(a) * 0.3, 0.06), v(cos(b) * 0.3, 1.1 + sin(b) * 0.3, 0.06), 0.085, RED if i % 4 == 0 else WHITE, 0, 0, 7)
			m.box(v(0, 0.55, 0.0), v(0.7, 0.24, 0.04), NAVY).say(v(0, 0.55, 0.025), v(0, 0, 0), "IN CASE OF SEA", 0.1, WHITE)
		"es_peri":
			m.size = v(1.3, 1.1, 0.7)
			m.box(v(0, 0.06, 0), v(1.3, 0.12, 0.7), Color("5a4432"), 12)
			for i in 12: m.ball(v(-0.55 + (i % 6) * 0.22, 0.22 + (i % 3) * 0.03, 0.18 if i < 6 else -0.2), v(0.08, 0.07, 0.08), [ROSE, Color("f0a0a8"), Color("e8c050")][i % 3], 0, 0.05, 4, 6).bar(v(-0.55 + (i % 6) * 0.22, 0.1, 0.18 if i < 6 else -0.2), v(-0.55 + (i % 6) * 0.22, 0.2, 0.18 if i < 6 else -0.2), 0.03, Color("4f7a43"), 0, 0, 4)
			m.cyl(v(0, 0.1, 0), 0.09, 0.09, 0.86, GREY, 0, 0, 12).soft(v(0, 1.02, 0.05), v(0.2, 0.2, 0.32), 0.07, GREY).ball(v(0, 1.02, 0.2), v(0.075, 0.075, 0.03), Color("8ad8f0"), 0, 0.8)
		"es_buoy":
			m.size = v(1.1, 2.0, 1.1)
			m.at(v(0, 0.05, 0), v(0, 0, -9))
			m.cyl(v(0, 0, 0), 0.35, 0.58, 0.3, RED, 0, 0, 16).cyl(v(0, 0.3, 0), 0.58, 0.45, 0.22, RED, 0, 0, 16)
			for i in 4: m.bar(v(cos(i * PI / 2) * 0.4, 0.5, sin(i * PI / 2) * 0.4), v(cos(i * PI / 2) * 0.13, 1.6, sin(i * PI / 2) * 0.13), 0.035, WHITE)
			m.cyl(v(0, 0.95, 0), 0.19, 0.08, 0.26, BRASS, 0, 0, 14).cyl(v(0, 1.6, 0), 0.17, 0.12, 0.07, WHITE).ball(v(0, 1.76, 0), v(0.1, 0.12, 0.1), Color("60ff90"), 0, 1.6).at()
			m.light(v(0.3, 1.9, 0.3), Color("80ffa0"), 0.5, 3.0)
		"es_wheel":
			m.size = v(1.1, 1.7, 0.4)
			m.bar(v(0, 0, -0.1), v(0, 1.1, -0.1), 0.08, WOOD, 1).bar(v(0, 1.05, -0.12), v(0, 1.05, 0.08), 0.1, BRASS, 0, 0, 10)
			for i in 16: m.bar(v(cos(i * TAU / 16) * 0.38, 1.05 + sin(i * TAU / 16) * 0.38, 0.03), v(cos((i + 1) * TAU / 16) * 0.38, 1.05 + sin((i + 1) * TAU / 16) * 0.38, 0.03), 0.045, WOOD.lightened(0.1), 1)
			for i in 8: m.bar(v(0, 1.05, 0.03), v(cos(i * TAU / 8) * 0.56, 1.05 + sin(i * TAU / 8) * 0.56, 0.03), 0.026, WOOD, 1)
		"es_pier":
			m.size = v(0, 0, 0)
			for i in 21: m.box(v(sin(i * 7.0) * 0.04, 0.035, -4.6 + i * 0.46), v(3.0, 0.05, 0.42), WOOD.lightened(0.12 + (i * 5 % 4) * 0.04), 1)
			for x: float in [-1.55, 1.55]:
				for i in 5:
					m.cyl(v(x, 0, -4.4 + i * 2.25), 0.11, 0.1, 0.62, WOOD.darkened(0.2), 1, 0, 8)
					if i < 4: m.bar(v(x, 0.5, -4.4 + i * 2.25), v(x, 0.36, -3.275 + i * 2.25), 0.03, Color("d8c8a0"), 0, 0, 5).bar(v(x, 0.36, -3.275 + i * 2.25), v(x, 0.5, -2.15 + i * 2.25), 0.03, Color("d8c8a0"), 0, 0, 5)
		"es_tide":
			m.size = v(0.9, 1.15, 0.2)
			m.bar(v(0, 0, -0.04), v(0, 1.1, -0.04), 0.05, WOOD, 1).box(v(0, 0.8, 0.02), v(0.85, 0.62, 0.05), NAVY).say(v(0, 0.98, 0.05), v(0, 0, 0), "TIDES", 0.17, WHITE).say(v(0, 0.72, 0.05), v(0, 0, 0), "HIGH: PENDING\nLOW: SEE HIGH", 0.095, Color("a8d8e8"))
		"es_float":
			m.size = v(0, 0, 0)
			m.ball(v(0.3, 0.12, 0), v(0.09, 0.1, 0.09), WHITE).ball(v(0.3, 0.17, 0), v(0.085, 0.07, 0.085), RED).bar(v(0.3, 0.2, 0), v(0.3, 0.34, 0), 0.012, RED)
			m.bar(v(-1.0, 0, 0), v(-1.0, 0.85, 0), 0.035, WOOD).box(v(-1.0, 0.8, 0.03), v(0.8, 0.34, 0.04), Color("f0c040")).say(v(-1.0, 0.8, 0.055), v(0, 0, 0), "DANGER\nDEEP LAWN", 0.12, Color("26242a"))
		"es_pot": # five yards of it, on a saucer
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0.12, 0), 2.6, 4.3, 0.55, CHINA, 0, 0, 36).cyl(v(0, 0.67, 0), 4.3, 4.3, 0.06, Color("d8a848"), 0, 0.1, 36).cyl(v(0, 0.69, 0), 4.12, 3.0, 0.05, CHINA.darkened(0.06), 0, 0, 36)
			m.cyl(v(0, 0.7, 0), 1.6, 1.75, 0.3, Color("d8a848"), 0, 0.1, 28)
			m.ball(v(0, 2.9, 0), v(2.55, 2.1, 2.55), CHINA, 0, 0.03, 14, 30)
			m.cyl(v(0, 4.55, 0), 1.45, 1.3, 0.16, Color("d8a848"), 0, 0.1, 28).ball(v(0, 4.68, 0), v(1.28, 0.55, 1.28), CHINA, 0, 0.03, 8, 24).ball(v(0, 5.4, 0), v(0.32, 0.34, 0.32), ROSE, 0, 0.08)
			for q: Array in [[-2.1, 2.3, -3.0, 2.9, 0.62, 0.42], [-3.0, 2.9, -3.45, 3.9, 0.42, 0.3], [-3.45, 3.9, -3.8, 4.4, 0.3, 0.26]]: m.bar(v(q[0], q[1], 0), v(q[2], q[3], 0), q[4], CHINA, 0, 0.03, 14, q[5])
			m.ball(v(-3.0, 2.9, 0), v(0.44, 0.44, 0.44), CHINA, 0, 0.03).ball(v(-3.45, 3.9, 0), v(0.31, 0.31, 0.31), CHINA, 0, 0.03).bar(v(-3.76, 4.34, 0), v(-3.82, 4.43, 0), 0.29, Color("d8a848"), 0, 0.1, 14)
			var h: Array = [[2.2, 4.0], [3.0, 4.3], [3.65, 3.9], [3.8, 3.1], [3.4, 2.3], [2.4, 1.9]]
			for i in 5:
				m.bar(v(h[i][0], h[i][1], 0), v(h[i + 1][0], h[i + 1][1], 0), 0.24, CHINA, 0, 0.03, 12)
				m.ball(v(h[i][0], h[i][1], 0), v(0.24, 0.24, 0.24), CHINA, 0, 0.03)
			for i in 7: # roses, all round the front of her
				var a := -0.5 + i * 0.43
				var at := v(sin(a) * 2.42, 3.35 + sin(i * 2.4) * 0.22, cos(a) * 2.42)
				m.ball(at, v(0.27, 0.27, 0.27), ROSE, 0, 0.1).ball(at + v(sin(a), 0.1, cos(a)) * 0.16, v(0.15, 0.15, 0.15), Color("f0a0b0"), 0, 0.1).ball(at + v(0.28, -0.14, 0), v(0.17, 0.09, 0.14), Color("5a9a5a"))
			for x: float in [-1.0, 1.0]: # somebody's in
				m.ball(v(x * 1.05, 2.35, 2.2), v(0.34, 0.34, 0.16), Color("d8a848"), 0, 0.1).ball(v(x * 1.05, 2.35, 2.28), v(0.26, 0.26, 0.14), Color("ffd890"), 0, 1.1)
			m.ball(v(0, 1.85, 2.18), v(0.5, 0.6, 0.12), Color("d8a848"), 0, 0.1).ball(v(0, 1.85, 2.23), v(0.42, 0.52, 0.12), ROSE.darkened(0.25))
			m.ball(v(0.24, 1.85, 2.36), v(0.05, 0.05, 0.05), BRASS)
			for i in 4: m.box(v(0, 0.12 + i * 0.16, 4.75 - i * 0.55), v(1.15, 0.24 + i * 0.32, 0.55), WOOD.lightened(i * 0.05), 1)
			m.light(v(0, 2.2, 3.6), Color("ffd890"), 1.0, 6.0)
		"es_rim":
			m.size = v(0, 0, 0)
			for i in 12:
				var a := (i * 2 + int(o.get("n", 0))) * TAU / 24
				m.ball(v(cos(a) * 4.3, 0.72, sin(a) * 4.3), v(0.17, 0.13, 0.17), [Color("ff6a7a"), Color("ffd05a"), Color("6affc0")][i % 3], 0, 2.4, 4, 8)
			m.light(v(3.0, 1.2, 3.4), Color("ffc0a0") if o.get("n", 0) else Color("a0ffd8"), 0.9, 6.0)
		"es_tube":
			m.size = v(0.5, 1.3, 0.5)
			m.box(v(0, 0.08, 0), v(0.5, 0.16, 0.5), Color("a8a49a"), 13).bar(v(0, 0.1, 0), v(0, 1.05, 0), 0.06, BRASS, 0, 0, 10).bar(v(0, 1.05, 0), v(0, 1.2, 0.12), 0.06, BRASS, 0, 0, 10).bar(v(0, 1.2, 0.12), v(0, 1.28, 0.32), 0.07, BRASS, 0, 0, 14, 0.2)
			m.bar(v(0, 1.279, 0.31), v(0, 1.281, 0.325), 0.16, Color("3a2a1a"), 0, 0, 14).box(v(0, 0.6, 0.08), v(0.46, 0.24, 0.03), CHINA).say(v(0, 0.6, 0.1), v(0, 0, 0), "SPEAK\nNICELY", 0.09, ROSE.darkened(0.3))
		"es_pottable":
			m.size = v(1.3, 1.0, 0.4)
			m.box(v(0, 0.4, 0), v(0.9, 0.8, 0.28), Color("a8a49a"), 13).at(v(0, 0.86, 0.06), v(-35, 0, 0)).box(v(0, 0, 0), v(1.25, 0.6, 0.06), BRASS).say(v(0, 0, 0.035), v(0, 0, 0), "WORLD'S\nSECOND LARGEST\nTEAPOT", 0.13, Color("3a2a1a")).at()
		"es_watch":
			m.size = v(1.4, 1.9, 0.2)
			m.bar(v(0, 0, -0.04), v(0, 1.9, -0.04), 0.05, GREY).box(v(0, 1.35, 0.01), v(1.35, 1.0, 0.05), WHITE).box(v(0, 1.72, 0.04), v(1.35, 0.26, 0.02), Color("5a4a8a"))
			m.say(v(0, 1.72, 0.055), v(0, 0, 0), "NEIGHBORHOOD", 0.15, WHITE).say(v(0, 1.0, 0.045), v(0, 0, 0), "SAUCER WATCH", 0.17, Color("5a4a8a"))
			m.ball(v(0, 1.34, 0.045), v(0.34, 0.07, 0.02), Color("5a4a8a")).ball(v(0, 1.42, 0.045), v(0.16, 0.1, 0.02), Color("8a7ab8"))
		"es_party":
			m.size = v(3.4, 0.9, 1.5)
			m.box(v(0, 0.72, 0), v(3.0, 0.06, 0.8), WHITE, 16).box(v(0, 0.6, 0.41), v(3.0, 0.24, 0.02), WHITE, 16).box(v(1.51, 0.6, 0), v(0.02, 0.24, 0.8), WHITE, 16)
			for x: float in [-1.35, 1.35]: for z: float in [-0.33, 0.33]: m.bar(v(x, 0, z), v(x, 0.7, z), 0.04, WOOD)
			for i in 5:
				cup(m, v(-1.2 + i * 0.6, 0.75, 0.24), 0.9, [CHINA, Color("f0c8d0"), Color("c8e0e8")][i % 3])
				cup(m, v(-1.2 + i * 0.6, 0.75, -0.24), 0.9, [Color("c8e0e8"), CHINA, Color("f0c8d0")][i % 3])
				for z: float in [-0.68, 0.68]: m.cyl(v(-1.2 + i * 0.6, 0.38, z), 0.16, 0.16, 0.05, ROSE, 0, 0, 12).bar(v(-1.2 + i * 0.6, 0, z), v(-1.2 + i * 0.6, 0.38, z), 0.03, WOOD)
			cup(m, v(1.36, 0.75, 0), 0.9, CHINA)
			m.ball(v(0, 0.88, 0), v(0.16, 0.13, 0.16), ROSE).bar(v(-0.12, 0.86, 0), v(-0.28, 0.96, 0), 0.03, ROSE).ball(v(0, 1.02, 0), v(0.03, 0.03, 0.03), WHITE)
		"es_cups":
			m.size = v(2.6, 0.5, 0.6)
			m.box(v(0, 0.05, 0), v(2.6, 0.1, 0.6), Color("5a4432"), 12)
			for i in 5:
				var at := v(-1.0 + i * 0.5, 0.1, sin(i * 2.0) * 0.08)
				if i == 3: # that one's taken
					m.bar(at, at + v(0.02, 0.42, 0), 0.02, Color("4f7a43")).ball(at + v(0.12, 0.2, 0), v(0.1, 0.03, 0.05), Color("4f7a43"))
					cup(m, at + v(0.02, 0.42, 0), 1.0, Color("f0a8b8"))
				else: cup(m, at, 1.4, [CHINA, Color("c8e0e8"), Color("f0e0b0")][i % 3], Color("5a4432"))
		"es_sugar":
			m.size = v(1.8, 1.5, 1.1)
			for q: Array in [[-0.42, 0.4, 0.0, 6.0], [0.44, 0.4, 0.05, -4.0], [0.02, 1.16, 0.0, 14.0]]: m.at(v(q[0], q[1], q[2]), v(0, q[3], 0)).soft(v(0, 0, 0), v(0.78, 0.76, 0.78), 0.07, Color("f8f4ec"), 13).at()
			for i in 9: m.ball(v(-0.85 + i * 0.19, 0.025, 0.72 + sin(i * 1.1) * 0.06), v(0.04, 0.025, 0.022), Color("2a2022"), 0, 0, 4, 6)
		"es_rack":
			m.size = v(2.2, 1.4, 0.8)
			for z: float in [-0.3, 0.3]: m.bar(v(-1.05, 0.3, z), v(1.05, 0.3, z), 0.03, GREY)
			for x: float in [-1.05, 1.05]: for z: float in [-0.3, 0.3]: m.bar(v(x, 0, z), v(x, 0.6, z), 0.03, GREY)
			for i in 4: m.at(v(-0.84 + i * 0.56, 0.78, 0), v(58, 38, 0)).cyl(v(0, 0, 0), 0.24, 0.42, 0.09, [CHINA, Color("c8e0e8")][i % 2], 0, 0.02, 20).cyl(v(0, 0.092, 0), 0.33, 0.33, 0.004, ROSE if i % 2 else Color("5a8ab8"), 0, 0, 20).cyl(v(0, 0.098, 0), 0.28, 0.28, 0.004, CHINA, 0, 0.02, 20).at()
		"es_spoons":
			m.size = v(2.4, 0.95, 0.15)
			for i in 8:
				var x := -1.05 + i * 0.3
				m.bar(v(x, 0, 0), v(x, 0.66, 0), 0.022, Color("b8c0c4"), 0, 0.02, 6).ball(v(x, 0.8, 0), v(0.085, 0.14, 0.03), Color("c8d0d4"), 0, 0.03, 6, 10)
			m.bar(v(-1.15, 0.45, -0.02), v(1.15, 0.45, -0.02), 0.02, ROSE)
		"es_stir":
			m.size = v(0.9, 1.15, 0.9)
			for i in 12: m.ball(v(cos(i * TAU / 12) * 0.42, 0.05, sin(i * TAU / 12) * 0.42), v(0.13, 0.09, 0.1), Color("9a968c"), 13, 0, 4, 7)
			m.cyl(v(0, 0.01, 0), 0.38, 0.38, 0.03, Color("7a4a26"), 19, 0, 16).bar(v(0, 0, 0), v(0.22, 1.0, -0.1), 0.05, Color("b8c0c4"), 0, 0.02, 8).ball(v(0.24, 1.06, -0.11), v(0.09, 0.12, 0.05), Color("c8d0d4"), 0, 0.03)
		"es_hydrant":
			m.size = v(0.5, 0.9, 0.5)
			for i in 5: m.cyl(v(0, 0.06 + i * 0.11, 0), 0.2, 0.2, 0.11, [ROSE, WHITE, Color("8ac0b0")][i % 3], 15, 0, 14)
			m.cyl(v(0, 0, 0), 0.23, 0.23, 0.07, RED).cyl(v(0, 0.61, 0), 0.2, 0.1, 0.14, ROSE, 15, 0, 14).ball(v(0, 0.82, 0), v(0.09, 0.09, 0.09), WHITE, 15)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.18, 0.44, 0), v(x * 0.29, 0.44, 0), 0.075, RED, 0, 0, 10)
	return true
