class_name FolkHomes
extends RefCounted
## SPOILERS. Where the people he knows live, in among everybody else (hs_homes.gd builds the houses). Once the clock goes round
## they're really in them: up for a while, and then asleep. By day there's nobody in.
##
## Streets.LOTS says where, by name: "home:wanda". Without one on the map, nothing here happens, and wee_hours.gd puts them
## away as it did before. Five more ("folk:lyle") only have a name by the door and a voice behind it.

const INSIDES := {
	"kiran": {"style": "square", "paint": 6, "mat": "BEEP", "room": "Kiran's place", "f": ["5a5a66", 4], "w": ["8a94a8", 0]},
	"wanda": {"style": "cottage", "paint": 9, "mat": "SIT\nANYWHERE", "room": "Wanda's kitchen", "f": ["b8a890", 5], "w": ["d8b8a0", 8]},
	"dot": {"style": "salt", "paint": 7, "mat": "MAT: 5¢", "room": "Dot's front room", "f": ["7a6a4c", 1], "w": ["a8b4a0", 0]},
	"brad": {"style": "ranch", "paint": 2, "mat": "SMASH\nTHAT MAT", "room": "Studio B (for Brad)", "f": ["6a5a50", 4], "w": ["8a8a94", 0]},
	"marlene": {"style": "brick", "paint": 5, "mat": "NEXT,\nPLEASE", "room": "Marlene's main branch", "f": ["7a5a48", 5], "w": ["b8b090", 8]},
	"odell": {"style": "cape", "paint": 8, "mat": "WELCOME!\nWELCOME!", "room": "Odell's front room", "f": ["84684c", 1], "w": ["c8b890", 8]},
	"noreen": {"style": "bungalow", "paint": 3, "mat": "HAND\nWASH ONLY", "room": "Noreen's front room", "f": ["8a7a6a", 1], "w": ["a8b8c4", 0]}}

## Who lives there, and what they do with it. bed: where they lie. up: from when till when they're about, where, which way they
## face and how they stand; the rest of the time that they're home, they're asleep. zzz: said without waking up. woken: said once
## he's woken them. say: one talk at a time, when they're up; the first only once.
const WHO := {
	"kiran": {"who": "Kiran", "bed": [6.8, 1.6], "up": [0, 1.5, 4.3, 1.5, 180, "stand"],
		"zzz": [["Kiran", "Zzz... press start, man..."], ["Norb", "He's asleep. He's still playing."], ["Kiran", "...Zzz... one more life."]],
		"woken": [["Kiran", "Whoa. Is this the store?"], ["Norb", "It's your house."], ["Kiran", "Okay. Then I'm off the clock, man. But, like, hi."]],
		"say": [[["Norb", "You live here?"], ["Kiran", "I mostly keep my microwaves here, man. I sleep where there's room."]],
			[["Norb", "Why FOURTEEN microwaves?"], ["Kiran", "One for each thing, man. That one's just gravy."]],
			[["Kiran", "You want popcorn? I can do fourteen bags at once. The lights go out, but, like, briefly."]],
			[["Kiran", "The high score's mine. The one under it's mine. I'm really worried about third."]]]},
	"wanda": {"who": "Wanda", "bed": [6.9, 1.6], "up": [23, 23.8, 2.3, 1.5, 180, "stand"],
		"zzz": [["Wanda", "Zzz... order up, hon..."], ["Norb", "I didn't order ANYTHING."], ["Wanda", "...Zzz... it comes with fries."]],
		"woken": [["Wanda", "What'll it be, sugar?"], ["Norb", "You're in BED, Wanda."], ["Wanda", "So I am. The kitchen's closed, then. What do you need?"]],
		"say": [[["Norb", "You're cooking. At home."], ["Wanda", "It's one egg, sugar. For me. I've waited all day to hear nobody send it back."]],
			[["Wanda", "Sit down. No, not there, that's section two. I'm not on section two."]],
			[["Norb", "There's a MENU."], ["Wanda", "I like to know what I'm having, hon. It's always the egg."]],
			[["Wanda", "You know what I tip myself? Nothing. I'm a terrible customer."]]]},
	"dot": {"who": "Dot", "bed": [7.8, 1.6], "up": [5, 5.7, 2.6, 1.05, 0, "sit"],
		"zzz": [["Dot", "Zzz... that's extra..."], ["Norb", "What is?"], ["Dot", "...Zzz... asking."]],
		"woken": [["Dot", "It's a dollar to wake me."], ["Norb", "I've got a BUTTON."], ["Dot", "...I'll take the button. What?"]],
		"say": [[["Norb", "There's a price on the couch."], ["Dot", "There's a price on everything, hon. That's just the one I'd take."]],
			[["Norb", "Has anybody ever bought anything?"], ["Dot", "My sister bought the lamp. She doesn't live here. It was a long visit."]],
			[["Dot", "You're standing on a two dollar rug. It isn't a charge. It's just nice to know."]],
			[["Dot", "I sold myself that armchair. I got it for less than I wanted."]]]},
	"brad": {"who": "Brad", "bed": [9.8, 1.6], "up": [0, 2, 3.0, 1.9, 0, "point"],
		"zzz": [["Brad", "Zzz... like and... zzz... subscribe..."], ["Norb", "To what?"], ["Brad", "...Zzz... Mom."]],
		"woken": [["Brad", "AAH! I mean. What's up, Debunkers."], ["Norb", "There's no camera, Brad."], ["Brad", "...There's always a camera, bro. Is it bad? Is my hair bad?"]],
		"say": [[["Norb", "Half this room's PAINTED on."], ["Brad", "It's called a set, bro. You only need the half that's in the shot."]],
			[["Brad", "Don't touch the books. It's one long book. It's a door, I think. It was in somebody's garage."]],
			[["Norb", "Who does the filming?"], ["Brad", "Me. I press it, and I run. I've done a whole season out of breath."]],
			[["Brad", "Between us? The night light's for the plant."], ["Norb", "The plant's plastic."], ["Brad", "Then he's really going to need it, bro."]]]},
	"marlene": {"who": "Marlene", "bed": [8.8, 1.6], "up": [18.2, 22, 6.2, 1.5, 180, "stand"], "home": [18.2, 7.7],
		"zzz": [["Marlene", "Zzz... insufficient funds..."], ["Norb", "She's dreaming about ME."], ["Marlene", "...Zzz... one dollar and twelve cents."]],
		"woken": [["Marlene", "The bank opens at eight, Mr. Plunkett."], ["Norb", "This is your BEDROOM."], ["Marlene", "Then you may skip the line. Yes?"]],
		"say": [[["Marlene", "Good {part}, and welcome to my house. Name?"], ["Norb", "You KNOW my name."], ["Marlene", "I do, Mr. Plunkett. But there's a line, and you're in it."]],
			[["Norb", "The piggy bank's got a time lock."], ["Marlene", "He's very well run. He's never lost a penny. He's never been given one."]],
			[["Marlene", "I count the spoons at night. There are twelve. It's nice to have something that comes out right."]],
			[["Norb", "What's in the filing cabinet?"], ["Marlene", "Receipts for the filing cabinet."]]]},
	"odell": {"who": "Odell", "bed": [7.8, 1.6], "up": [20.8, 22.5, 4.4, 4.6, 0, "stand"], "home": [20.8, 6.7],
		"zzz": [["Odell", "Zzz... welcome..."], ["Norb", "...Thank you."], ["Odell", "...Zzz... carts are on your left."]],
		"woken": [["Odell", "Welcome to... Oh. It's my own ceiling."], ["Norb", "I didn't mean to scare you."], ["Odell", "Son, at eighty four, I'm just glad somebody woke me."]],
		"say": [[["Odell", "Welcome to my house!"], ["Norb", "That was a GOOD one."], ["Odell", "That was a real one, son. I don't get to do many of those."]],
			[["Odell", "I say goodnight to the door. I say hello all day long. It ought to even out."]],
			[["Norb", "You've got a doorbell on the inside."], ["Odell", "So I can answer it. It's no fun if you know who's coming."]],
			[["Odell", "Sit down, son. Rest your knees. You've only got the two, and they don't restock."]]]},
	"noreen": {"who": "Noreen", "bed": [6.8, 1.6], "up": [21.8, 23.5, 2.7, 3.4, 180, "stand"], "home": [21.8, 6.7],
		"zzz": [["Noreen", "Zzz... gentle cycle..."], ["Norb", "I'm being as gentle as I can."], ["Noreen", "...Zzz... tumble low."]],
		"woken": [["Noreen", "Is something shrinking?"], ["Norb", "No. It's only me."], ["Noreen", "Same size as this morning, hon. Go on, then. What is it?"]],
		"say": [[["Norb", "Where's your washer?"], ["Noreen", "I look at them all day, hon. I'm not having one in the house."]],
			[["Noreen", "I do mine in the sink. It's quiet. Nobody's got a quarter stuck in a sink."]],
			[["Norb", "Is that MY sock?"], ["Noreen", "It's a left. Are you missing a left?"], ["Norb", "...I've said too much."]],
			[["Noreen", "You can tell a lot from a clothesline. I take mine down at dusk. There's no sense telling everybody."]]]}}

## The ones who don't ask him in: whose it is, and what they say through the door.
const SHUT := {
	"lyle": ["LYLE", ["I'm closed! It'll grow!", "Is it an emergency? Is it bangs?", "I can hear that hat from here!"]],
	"gladys": ["GLADYS", ["I'm in the tub, dear! I'm not, but I will be!", "Leave it with the pumpkins!", "If that's Norbert, stand up straight!"]],
	"rhonda": ["RHONDA", ["I manage people ALL day! Manage yourself!", "Is it about the cart?", "I'm on my own time! It's got a very strict schedule!"]],
	"barnaby": ["BARNABY\n(NO)", ["WHO goes there? And in which issue?", "I'm re-reading! It's a delicate time!", "The answer's in the bonus stories! It's always in the bonus stories!"]],
	"tilly": ["TILLY", ["It's a grading night! I can't open the door! There's AIR out there!", "You're a nine point two! Don't ruin it!", "Don't touch the bell! It's in mint condition!"]]}
const FACTS := [["@Wanda", "An egg's got seventeen thousand holes in it. It's a miracle they hold ANYTHING in."],
	["@Marlene", "Money's not paper. It's cotton. We've been trading shirts."],
	["@Noreen", "There's a sock older than America. It's in a museum. It's still only the one."],
	["night", "You can't know somebody till you've seen their lamp. I've got a list of lamps."]]


static func home_of(who: String) -> String:
	for k: String in WHO: if WHO[k].who == who: return k
	return ""


## Whether somebody's got a house on this map.
static func has(p: Place, who: String) -> bool:
	var k := home_of(who)
	return k != "" and not HsHomes.where(p, k).is_empty()


## From when till when somebody's at home who works in some other part of town. Whoever works on this map goes by WeeHours.HOME.
static func hours(p: Place, k: String) -> Array: return WHO[k].home if WHO[k].has("home") else WeeHours.HOME.pudding[WHO[k].who].slice(0, 2) if p.key != "pudding" else []


## What they're doing at home now, as Hours.at() has it: [x, z, turn, how they stand, what they say, a few words].
static func spot(p: Place, k: String) -> Array:
	var at: Vector2i = HsHomes.where(p, k).at
	var up: Array = WHO[k].up
	if WeeHours.between(up[0], up[1]): return [at.x + up[2], at.y + up[3], up[4], up[5], [], []]
	return [at.x + WHO[k].bed[0], at.y + WHO[k].bed[1], 0, "lie", [], WHO[k].zzz]


static func where_to(p: Place, q: Array) -> Vector3: return Vector3(q[0], 0.5, q[1]) if q[3] == "lie" else Vector3(q[0], 0, q[1]) if q[3] == "sit" else p.nearest_free(Vector3(q[0], 0, q[1]))


## Puts somebody where they ought to be in their own house.
static func put_in(p: Place, w: Person, k: String) -> void:
	var q := spot(p, k)
	w.position = where_to(p, q)
	w.pose = q[3]
	w.turn(deg_to_rad(q[2]), true)
	w.set_meta("fk", q[3])
	w.set_meta("out", q) # with this he's fast asleep, if he's lying down (person.gd)
	p.things["@" + w.who]["at"] = w.position
	p.things["@" + w.who]["reach"] = 1.4


static func put_out(w: Person) -> void:
	for m: String in ["fk", "out", "up"]: if w.has_meta(m): w.remove_meta(m)


## Keeps the ones who work in Upper Pudding coming home, and gets everybody to bed. Never where he can see it, unless he's only just come in.
static func settle(g: Game, now := false) -> void:
	var p := g.place
	if not p.has_meta("hs_homes"): return
	var hid := func(at: Vector3) -> bool: return now or at.distance_to(g.norb.position) > WeeHours.FAR and not p.seen(at)
	for k: String in WHO:
		if HsHomes.where(p, k).is_empty(): continue
		var who: String = WHO[k].who
		var w: Person = p.folk.get(who)
		var q := spot(p, k)
		var at_home: Array = hours(p, k)
		if not at_home.is_empty(): # she's only on this map when she's in her own house
			var due: bool = WeeHours.on() and WeeHours.between(at_home[0], at_home[1]) and not WeeHours.needed(g, who)
			if due == (w != null):
				pass
			elif due:
				if hid.call(where_to(p, q)): put_in(p, p.person(who, q[0], q[1]), k)
				continue
			else:
				if hid.call(w.position): p.drop(who)
				continue
		if w == null or not w.has_meta("fk"): continue
		if (w.get_meta("fk") != q[3] or w.pose != q[3]) and hid.call(w.position): put_in(p, w, k)


static var _next := 0.0
## He's seen all there is to see in there, once he's had a look at everything.
static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 0.5
	var k := HsHomes.home_now(g)
	if not INSIDES.has(k) or HsHomes.num("done_" + k) > 0: return
	if g.place.things.keys().all(func(id: String) -> bool: return not id.begins_with("hs_%s_" % k) or G.looked.has(id)): HsHomes.done(k)


static func inside(home: String, r: HsHomes.Fit) -> void:
	r.put("bulb", 3.0, 3.4, 0, {"e": 1.3})
	match home:
		"kiran":
			r.put("bed", 6.7, 1.2, 0, {"c": "4a5a7a"}, "bed", "His bed", "The blanket's got a plug on it. It's not plugged in. I checked. It's a long way from the wall.")
			for i in 2: r.put("counter", 0.5, 1.2 + i * 1.02, 90, {"on": "microwave"}, "mw%d" % i, "Microwaves", ["They're all set to a different time. He's got the whole WORLD in here.", "This one says \"GRAVY ONLY.\" This is a man with RULES."][i])
			r.put("fk_waves", 0.4, 4.0, 90, {}, "waves", "More microwaves", "Twelve more. They all beep at once, at noon. It's how the neighbors know it's noon.")
			r.put("arcade", 4.3, 0.5, 0, {}, "game", "An arcade game", "The top ten's all him. Number ten's called \"KIRAN WHEN HE HAD A COLD.\"")
			r.put("shelf", 2.4, 0.3, 0, {"of": "books", "n": 3}, "shelf", "His shelf", "Manuals. For things he doesn't have. He says he likes the endings.")
			r.put("rug", 4.6, 3.8, 0, {"w": 2.6, "d": 1.8, "c": "3a4a6a"}, "", "", "", {"free": true})
			r.put("couch", 5.4, 5.7, 180, {"c": "5a4a6a"}, "couch", "The couch", "It's got a dent the shape of a weekend.")
			r.put("tv", 0.6, 5.9, 90, {}, "tv", "The TV", "It's a video of a fish tank. The fish have got a subscription.")
		"wanda":
			r.put("bed", 6.8, 1.2, 0, {"c": "d88a7a"}, "bed", "Her bed", "It's made like a napkin. There's a FOLD in it. There's a mint.")
			r.put("fridge", 0.5, 0.5, 0, {}, "fridge", "Her fridge", "One egg. It's got a ticket on it. \"TABLE ONE.\"")
			r.put("sink", 1.35, 0.4, 0)
			r.put("stove", 2.3, 0.45, 0, {}, "stove", "Her stove", "It's the cleanest stove I've ever seen. It's got a \"CLOSED\" sign on it.")
			r.put("counter", 3.3, 0.4, 0, {"on": "coffee"}, "coffee", "Coffee", "It's decaf. She's been keeping that very quiet.")
			r.put("booth", 0.85, 3.9, 0, {"c": "a04038"}, "booth", "A booth", "It's a booth. From the diner. There's a sign. \"PLEASE WAIT TO BE SEATED.\" She lives ALONE.")
			r.put("jukebox", 0.6, 6.1, 90, {}, "juke", "A jukebox", "It's only got one song in it. It's rain on a roof. It's six minutes long.")
			r.put("poster", 4.8, 0.07, 0, {"t": "TODAY'S\nSPECIAL:\nEGG", "px": 0.13, "c": "2e4a3a", "tc": "f0e8d0"}, "menu", "A menu", "\"TODAY'S SPECIAL: EGG.\" It's been an egg since 1998. You can see all the other eggs underneath.")
			r.put("armchair", 5.4, 5.8, 180, {"c": "b86a5a"}, "chair", "Her chair", "There's a footstool. There's a footstool for the footstool. She's earned both.")
		"dot":
			r.put("bed", 7.7, 1.2, 0, {"c": "6a7a5a"}, "bed", "Her bed", "\"$1 AN HOUR. $1.50 WITH PILLOW.\" That's very REASONABLE.")
			r.put("couch", 3.0, 0.7, 0, {"c": "8a7a4a"}, "couch", "The couch", "\"$14.\" It's been crossed out. \"$15.\" She must've had it cleaned.")
			r.put("tv", 3.0, 5.6, 180, {}, "tv", "The TV", "There's a coin slot. There's a jar of coins next to it. It's the same coins, over and over.")
			r.put("rug", 3.0, 3.6, 0, {"w": 3.0, "d": 1.8, "c": "7a4a3a"}, "", "", "", {"free": true})
			r.put("vending", 0.55, 1.2, 90, {}, "vend", "A vending machine", "It's in her LIVING room. It's got a lamp in it. B6. It's four dollars. It's the only lamp.")
			r.put("pump", 0.6, 4.2, 90, {}, "pump", "A gas pump", "Pump five. There's no pump five at the Gulp. I've asked. Now I know why she went quiet.")
			r.put("fridge", 5.2, 0.5, 0, {}, "fridge", "Her fridge", "Every egg's got a sticker on it. They've gone up a penny since they were laid.")
			r.put("counter", 6.1, 0.4, 0, {}, "count", "The counter", "A receipt. She sold herself a sandwich. She gave herself the wrong change.")
			r.put("plant", 8.4, 4.6, 0, {}, "plant", "A plant", "\"FREE.\" ...What's WRONG with it?")
		"brad":
			r.put("bulb", 8.4, 3.4, 0, {"e": 0.9})
			r.put("bed", 9.7, 1.2, 0, {"c": "3a4a5a"}, "bed", "His bed", "There's a night light. It's a little moon. I won't tell the Debunkers. He's got it on a timer.")
			r.put("fk_set", 3.0, 0.3, 0, {}, "set", "His bookshelf", "It's a PAINTING of books. \"SCIENCE.\" \"MORE SCIENCE.\" \"FACTS (SIGNED).\"")
			r.put("rug", 3.0, 2.2, 0, {"w": 2.6, "d": 1.6, "c": "7a3a3a"}, "", "", "", {"free": true})
			r.put("desk", 1.0, 1.3, 90, {}, "desk", "His desk", "One side of it's been polished. It's the side the camera sees. The other side's got a sandwich on it.")
			r.put("fk_cam", 3.0, 4.2, 180, {}, "cam", "His camera", "There's a list taped to it. \"SMILE. NOT LIKE THAT. SMILE LESS. BLINK.\"")
			r.put("lamp", 1.2, 4.6)
			r.put("lamp", 5.4, 2.6)
			r.put("trophies", 7.0, 0.5, 0, {}, "award", "A trophy", "\"WORLD'S BEST SON.\" It's from his mom. It's the only one he's DUSTED.")
			r.put("minifridge", 8.3, 0.5, 0, {}, "fridge", "A small fridge", "Protein. More protein. A juice box with \"BRAD\" on it, in somebody ELSE'S handwriting.")
			r.put("plant", 10.3, 3.4, 0, {}, "plant", "A plant", "It's plastic. It's facing the camera too. Everybody in here's trying so hard.")
		"marlene":
			r.put("bulb", 7.6, 3.4, 0, {"e": 0.9})
			r.put("bed", 8.7, 1.2, 0, {"c": "5a6a4a"}, "bed", "Her bed", "It's got a little chain on it, for the pen. There's a pen.")
			r.put("filing", 0.5, 0.5, 0)
			r.put("filing", 1.1, 0.5, 0, {}, "files", "Filing cabinets", "\"SPOONS, A TO F.\" She doesn't have any other KIND.")
			r.put("fk_pig", 2.4, 0.5, 0, {}, "pig", "A piggy bank", "He's got a lock on him. He's got a CAMERA on him. He's the safest pig in the county.")
			r.put("bar", 6.2, 0.8, 0, {"w": 2.4, "c": "6a4a34", "p": 17, "wood": 1, "till": 1}, "", "", "", {"free": false})
			r.put("fk_ropes", 4.4, 3.6, 0, {}, "rope", "Velvet ropes", "It goes to the kitchen. I've never lined up for a sink before.")
			r.put("fridge", 3.6, 0.5, 0, {}, "fridge", "Her fridge", "The milk's been signed for.")
			r.put("clock", 5.0, 0.07, 0)
			r.put("armchair", 1.2, 5.2, 90, {"c": "4a5a4a"}, "chair", "Her chair", "There's a number on it. It's number one. That's nice. She let herself go first.")
			r.put("plant", 9.4, 4.8)
		"odell":
			r.put("bed", 7.7, 1.2, 0, {"c": "4a6a9a"}, "bed", "His bed", "There's a vest on the bedpost. It's been ironed. It's got tomorrow's badge on it already.")
			r.put("armchair", 1.6, 1.4, 20, {"c": "4a5a7a"}, "chair", "His chair", "It faces the front door. All the chairs do. I think he's been waiting for somebody to come in.")
			r.put("rug", 2.6, 3.4, 0, {"w": 2.6, "d": 1.8, "c": "4a5a6a"}, "", "", "", {"free": true})
			r.put("armchair", 3.4, 1.4, -20, {"c": "6a5a4a"}, "chair2", "The other chair", "It's brand new. Nobody's ever used it. ...I sat in it. Just for a minute. For him.")
			r.put("fridge", 5.0, 0.5, 0, {}, "fridge", "His fridge", "It's all free samples. He's got nine kinds of cheese, and they're all very small.")
			r.put("stove", 5.9, 0.45, 0)
			r.put("up_cart", 0.8, 4.4, 90, {}, "cart", "A shopping cart", "It's got one wheel that doesn't stick. He's RETIRED it. It's in the good corner.")
			r.put("fk_bell", 0.03, 5.8, 90, {}, "bell", "A doorbell", "It's on the inside. I rang it. It said \"ding\". I said, \"Come in.\" I was already in.")
			r.put("picture", 3.4, 0.07, 0, {"w": 0.8, "c": "9a8a6a"}, "pic", "A photograph", "It's a front door. It's got a ribbon on it. \"OPENING DAY.\" He's the one holding it open.")
		"noreen":
			r.put("bed", 6.7, 1.2, 0, {"c": "9ab0c4"}, "bed", "Her bed", "The sheets are so white, I can hear them. I didn't touch it. I put my hands in my pockets.")
			r.put("sink", 2.7, 0.4, 0, {}, "sink", "The sink", "So this is the whole laundry. There's a little sign. \"MAX LOAD: ONE BLOUSE.\"")
			r.put("fridge", 0.5, 0.5, 0)
			r.put("stove", 1.6, 0.45, 0)
			r.put("fk_line", 3.6, 2.2, 0, {}, "line", "A clothesline", "It goes across the living room. It's in order. It starts at \"MONDAY\" and it ends at \"BEST\".", {"free": true})
			r.put("ironboard" if Kit.has_method("ironboard") else "table", 0.8, 3.6, 90, {"w": 1.2, "d": 0.5}, "iron", "Where she irons", "A dish towel. It's been ironed so many times you can see through it. It's the flattest thing I've ever met.")
			r.put("laundry", 4.6, 0.7, 0, {}, "socks", "A basket", "They're all lefts. They've each got a name tag. \"FOUND: DRYER SIX. SEEMS NICE.\"")
			r.put("armchair", 5.6, 5.8, 180, {"c": "6a8aa0"}, "chair", "Her chair", "It's got a window in front of it. She must miss watching things spin.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("fk_"): return false
	var gold := Color("d8b04a")
	match kind:
		"fk_plate":
			m.size = Vector3(0.7, 1.6, 0.05)
			m.box(Vector3(0, 1.45, 0), Vector3(0.78, 0.3, 0.04), gold.darkened(0.3)).box(Vector3(0, 1.45, 0.015), Vector3(0.72, 0.24, 0.03), Color("f0e8d0"))
			m.say(Vector3(0, 1.45, 0.04), Vector3.ZERO, o.get("t", ""), 0.12, Color("2a2620"))
		"fk_set": # a bookcase, painted on a flat, held up from behind
			m.size = Vector3(2.8, 2.0, 0.3)
			m.box(Vector3(0, 1.0, 0), Vector3(2.8, 2.0, 0.04), Color("5a4030"))
			for j in 4:
				m.box(Vector3(0, 0.12 + j * 0.48, 0.022), Vector3(2.7, 0.04, 0.01), Color("7a5a44"))
				for i in 17: m.box(Vector3(-1.24 + i * 0.155, 0.31 + j * 0.48 + (i % 3) * 0.02, 0.022), Vector3(0.12, 0.3 + (i % 3) * 0.04, 0.01), [Color("a84a3a"), Color("4a6a9a"), Color("5a8a5a"), Color("c8a04a"), Color("7a5a8a")][(i * 3 + j) % 5])
			for x: float in [-1.1, 1.1]: m.bar(Vector3(x, 1.4, -0.02), Vector3(x, 0, -0.2), 0.03, Color("b8966a"))
		"fk_waves": # twelve of them, on a rack
			m.size = Vector3(2.0, 1.7, 0.6)
			for j in 3:
				m.box(Vector3(0, 0.3 + j * 0.52, 0), Vector3(2.0, 0.04, 0.55), Color("6a6a70"))
				for i in 4:
					var at := Vector3(-0.73 + i * 0.487, 0.5 + j * 0.52, 0)
					m.box(at, Vector3(0.44, 0.34, 0.42), [Color("e4e0d6"), Color("c8c4bc"), Color("b0a48c"), Color("3a3a40")][(i + j * 2) % 4])
					m.box(at + Vector3(-0.05, 0, 0.215), Vector3(0.26, 0.24, 0.01), Color("16181c"))
					m.box(at + Vector3(0.15, 0.07, 0.215), Vector3(0.07, 0.05, 0.012), Color("5aff9a"), 0, 1.6)
			for x: float in [-0.98, 0.98]: for z: float in [-0.25, 0.25]: m.box(Vector3(x, 0.85, z), Vector3(0.04, 1.7, 0.04), Color("5a5a60"))
		"fk_cam":
			m.size = Vector3(0.6, 1.5, 0.6)
			for i in 3:
				var a := i * TAU / 3.0
				m.bar(Vector3(0, 1.15, 0), Vector3(cos(a) * 0.36, 0, sin(a) * 0.36), 0.022, Color("2a2a2e"))
			m.box(Vector3(0, 1.28, 0), Vector3(0.2, 0.2, 0.32), Color("3a3a40")).cyl(Vector3(0, 1.28, 0.0), 0.03, 0.03, 0.01, Color("2a2a2e"))
			m.at(Vector3(0, 1.28, 0.16), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.08, 0.09, 0.12, Color("1c1c20")).at()
			m.ball(Vector3(0.07, 1.4, 0.1), Vector3(0.02, 0.02, 0.02), Color("ff3a2a"), 0, 2.5)
		"fk_pig":
			m.size = Vector3(0.9, 1.3, 0.6)
			m.box(Vector3(0, 0.35, 0), Vector3(0.8, 0.7, 0.55), Color("5a4a3a"), 1)
			m.ball(Vector3(0, 0.98, 0), Vector3(0.3, 0.24, 0.22), Color("e89aa8")).ball(Vector3(0.27, 1.02, 0), Vector3(0.15, 0.15, 0.15), Color("e89aa8")).ball(Vector3(0.41, 0.99, 0), Vector3(0.05, 0.06, 0.07), Color("d87a8c"))
			for x: float in [-0.16, 0.16]: for z: float in [-0.1, 0.1]: m.cyl(Vector3(x, 0.7, z), 0.05, 0.05, 0.12, Color("d87a8c"))
			m.box(Vector3(-0.02, 1.215, 0), Vector3(0.14, 0.02, 0.03), Color("3a2a2a"))
			m.box(Vector3(-0.02, 0.98, 0.22), Vector3(0.15, 0.13, 0.05), gold)
		"fk_ropes":
			m.size = Vector3(3.2, 0.95, 0.12)
			for i in 3:
				var x := -1.5 + i * 1.5
				m.cyl(Vector3(x, 0, 0), 0.14, 0.14, 0.03, gold).cyl(Vector3(x, 0.03, 0), 0.025, 0.025, 0.86, gold).ball(Vector3(x, 0.92, 0), Vector3(0.05, 0.05, 0.05), gold)
				if i == 2: continue
				for j in 8:
					var a := j / 8.0
					var b := (j + 1) / 8.0
					m.bar(Vector3(x + a * 1.5, 0.84 - sin(a * PI) * 0.28, 0), Vector3(x + b * 1.5, 0.84 - sin(b * PI) * 0.28, 0), 0.03, Color("8a2a3a"))
		"fk_bell":
			m.size = Vector3(0.3, 1.5, 0.05)
			m.box(Vector3(0, 1.3, 0.02), Vector3(0.16, 0.26, 0.04), gold).ball(Vector3(0, 1.28, 0.05), Vector3(0.04, 0.04, 0.02), Color("fff0c0"), 0, 0.8)
		"fk_line":
			m.size = Vector3(4.2, 2.0, 0.3)
			m.bar(Vector3(-2.1, 1.9, 0), Vector3(2.1, 1.9, 0), 0.012, Color("d8d4c8"))
			for x: float in [-2.1, 2.1]: m.bar(Vector3(x, 0, 0), Vector3(x, 1.95, 0), 0.03, Color("9a8a6a"))
			for i in 6: m.box(Vector3(-1.6 + i * 0.64, 1.56, 0), Vector3(0.44, 0.62 - (i % 2) * 0.16, 0.02), [Color("e8e4d8"), Color("8ab0d0"), Color("e0a8a0"), Color("f0e0a0"), Color("a8c8a0"), Color("fafaf4")][i])
		_: return false
	return true


## Somebody's name goes up by a door that stays shut.
static func shut(p: Place, lot: String, who: String) -> void:
	if not SHUT.has(who) or not p.things.has("hs_k_" + lot): return
	var at: Vector3 = p.things["hs_k_" + lot].at
	p.put("fk_plate", at.x + 0.95, at.z - 0.14, 0, {"t": SHUT[who][0]}, {"free": true})
	var all: Dictionary = p.get_meta("fk_shut", {})
	all[lot] = who
	p.set_meta("fk_shut", all)


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("hs_k_"): return false
	var who: String = s.g.place.get_meta("fk_shut", {}).get(id.trim_prefix("hs_k_"), "")
	if who == "": return false
	var g := s.g
	var name_ := who.capitalize()
	var n := int(Extras.box("houses").get("fk_" + who, 0))
	g.lock()
	for i in 2:
		Sound.play("thud", -8.0, 1.5)
		await g.wait(0.18 if i == 0 else 0.7)
	if WeeHours.on() and not WeeHours.off("up_town", name_): await g.say("Norb", "Nobody's in. They'll be at work. In the daytime. Like it's nothing.")
	else:
		await g.say(name_, SHUT[who][1][n % 3])
		Extras.box("houses")["fk_" + who] = n + 1
	g.hush()
	g.loose()
	return true


static func hello(s: Story, who: String) -> bool:
	var p: Person = s.g.place.folk.get(who)
	if p == null or not p.has_meta("fk"): return false
	if p.pose == "lie":
		await s.g.talk([["Norb", Fresh.of(["Out like a light. I'll come back when the sun does.", "I won't wake anybody up. I know what THAT'S like.", "Asleep. With the door open. That's either trust, or a trap."])]])
		return true
	var k := home_of(who)
	if not HsHomes.LOOKS.has(who): s.g.face(p, s.g.norb)
	await s.g.talk(HsHomes.next("fk_" + k, WHO[k].say))
	return true


## The names go up once the houses are there (streets.gd says which lots).
static func street(p: Place) -> void:
	for id: String in Streets.LOTS:
		if (Streets.LOTS[id] as String).begins_with("folk:") and Streets.out(id): shut(p, id, Streets.LOTS[id].trim_prefix("folk:"))


static func robot(g: Game) -> void:
	var fail := func(ok: bool, why: String) -> void: if not ok: push_error("ROBOT FAILED: " + why)
	var were := 0
	for key: String in ["pudding", "zz_street"]:
		if key != "pudding" and not Extras.table("PLACES").has(key) or not g.get_place(key).has_meta("hs_homes"): continue
		for k: String in WHO:
			if HsHomes.where(g.get_place(key), k).is_empty(): continue
			were += 1
			var who: String = WHO[k].who
			for h: float in [WHO[k].up[0] + 0.1, 3.0, 13.0]:
				if who == "Dot" and h == 3.0: h = 7.0
				g.set_hour(h, true)
				await g.go(key, g.get_place(key).spots.keys()[0])
				var p := g.place
				var w: Person = p.folk.get(who)
				var r: Rect2i = p.houses[HsHomes.where(p, k).id].rect
				var home: bool = w != null and Rect2(r).has_point(Vector2(w.position.x, w.position.z))
				if WeeHours.needed(g, who): continue
				fail.call(home == (h != 13.0), "%s is%s at home at %d" % [who, "" if home else "n't", h])
				if not home: continue
				var by := p.nearest_free(w.position)
				var door := p.nearest_free(Vector3(r.position.x + r.size.x / 2.0 + HsHomes.where(p, k).plan.door, 0, r.end.y + 2.5))
				fail.call(by.distance_to(w.position) < 1.6 and not p.path(door, by).is_empty(), "nobody can get to %s at %d" % [who, h])
				g.norb.position = by
				p.enter(by)
				if w.pose == "lie":
					fail.call(h != WHO[k].up[0] + 0.1, "%s is still in bed" % who)
					fail.call(not await WeeHours.asleep(g.story, who), "%s wouldn't wake up" % who)
					fail.call(w.pose == "stand" and w.position.y < 0.1 and w.position.distance_to(g.norb.position) > 0.8, "%s isn't up" % who)
				else:
					for i in 5: fail.call(await hello(g.story, who), "%s has nothing to say" % who)
	print("FOLK HOMES: %d on the map" % were)
