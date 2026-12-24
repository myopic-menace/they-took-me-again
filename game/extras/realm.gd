class_name Realm
extends RefCounted
## Everbrim Online: a small game that thinks it's a big one. He leads a guild of six, he's level 60, and there's one phone line.
## Hall is the page it opens on (raids, gear, the guild), and Raid is a fight. What's kept is in Extras.box("realm").
## Nothing in here is worth anything out in town, and nothing out in town waits for it.

const RAIDS := [
	{"id": "gate", "name": "The Gatekeeper Of The Stairs", "where": "THE STAIRS, LOWER", "hp": 1900, "tile": ["4a3a30", "433428"], "col": "b0763c", "moves": ["steps", "aim", "stomp", "line", "aim"], "gap": 2.9,
		"about": "It asks one thing: \"And WHERE are you going?\"", "tip": "Red floor's about to hurt. Don't be on it.",
		"says": ["AND WHERE ARE YOU GOING?", "WIPE YOUR FEET.", "ONE AT A TIME.", "HOLD THE RAIL."], "dies": "FINE. BUT BE BACK BY TEN.",
		"loot": ["rail", "mat"]},
	{"id": "lint", "name": "Queen Lint", "where": "BEHIND THE DRYER", "hp": 2250, "tile": ["3c3e50", "353748"], "col": "a8a8c0", "moves": ["bunnies", "puddle", "stomp", "bunnies", "aim", "puddle"], "gap": 2.8,
		"about": "Eleven years of sweaters. She remembers all of them.", "tip": "Dust bunnies only want him. Let them come, then keep hitting.",
		"says": ["ONE OF YOUR SOCKS WAS MY MOTHER.", "RISE, MY FLUFF.", "TUMBLE. DRY. KNEEL.", "I'M NINETY PERCENT COTTON."], "dies": "CHECK... YOUR... POCKETS...",
		"loot": ["sock", "crown"]},
	{"id": "lord", "name": "The Landlord", "where": "THE LEASE, PAGE 14", "hp": 2500, "tile": ["34443a", "2e3c33"], "col": "5a9a5a", "moves": ["rent", "ring", "cross", "aim", "ring"], "gap": 2.9,
		"about": "Two hundred years undead. Still won't fix the sink.", "tip": "When the rent's due, pick it up. When the edges go red, get in close.",
		"says": ["RENT'S DUE.", "THAT'S WEAR AND TEAR.", "NO PETS. NO WIZARDS.", "I'LL BE KEEPING THE DEPOSIT."], "dies": "THIS IS... COMING OUT... OF YOUR DEPOSIT...",
		"loot": ["key", "robe"]},
	{"id": "lag", "name": "Lag The Unmoving", "where": "SERVER ROOM B", "hp": 2650, "tile": ["2c2c4c", "262642"], "col": "c86ad8", "moves": ["aim", "line", "rain", "ring", "cross"], "gap": 3.2,
		"about": "He's been dead since 2004. The news hasn't reached him.", "tip": "Everything he does, he does twice. The second time's late.",
		"says": ["...HELLO?", "...HELLO?", "YOU'LL HAVE HEARD THIS IN A MINUTE.", "I HIT YOU YESTERDAY."], "dies": "...WHAT DO YOU MEAN, \"DEAD\"?",
		"loot": ["modem", "ghost"]},
	{"id": "out", "name": "The Outside", "where": "THE LAST DOOR", "hp": 3300, "tile": ["4c7a4c", "457045"], "col": "ffd860", "moves": ["beam", "bunnies", "wind", "ring", "rain", "beam", "aim"], "gap": 2.8,
		"about": "Nobody's ever beaten it. Nobody's been back to say so.", "tip": "Walk round ahead of the light. Lean into the wind.",
		"says": ["NICE DAY.", "HAVE YOU TRIED A WALK?", "WE SHOULD GET COFFEE SOMETIME.", "IS THAT A PHONE TAN?"], "dies": "WELL. THE DOOR'S ALWAYS OPEN.",
		"loot": ["sun", "cloak"]},
]

## [name, where it goes, what it does, how much, what it says]. In there, and nowhere else.
const GEAR := {
	"rail": ["Banister Of Reckoning", "hand", "hit", 0.08, "+8% damage. Splinters on both sides"],
	"mat": ["Welcome Mat Of Refusal", "back", "hp", 12, "+12 health. It says \"NO\" in cursive"],
	"sock": ["The Other Sock", "hand", "speed", 0.10, "+10% speed. It's been looking for you too"],
	"crown": ["Crown Of Static", "head", "hit", 0.08, "+8% damage. The hat goes UNDER it"],
	"key": ["Key To Every Unit", "hand", "speech", 0.25, "Speeches come 25% sooner. People have to listen"],
	"robe": ["Dressing Gown Of Ownership", "back", "hp", 20, "+20 health. It's got somebody else's initials on"],
	"modem": ["Helm Of The Handshake", "head", "phone", 1.0, "Back online 2 seconds sooner. It screams when worn"],
	"ghost": ["Cloak Of Being Elsewhere", "back", "speed", 0.10, "+10% speed. He's left already"],
	"sun": ["Hat Of Mild Tanning", "head", "hp", 25, "+25 health. SPF 60. Level 60. Coincidence?"],
	"cloak": ["Jacket (A Light One)", "back", "hit", 0.14, "+14% damage. She said he'd want one"],
}
const SLOTS := {"head": "HEAD", "back": "BACK", "hand": "HANDS"}

const MEDALS := {"re_one": ["World First", "Nobody'd done it before. Nobody'd TRIED, but still.", "Beat a raid in Everbrim Online."], "re_five": ["Went Outside", "And beat it.", "Beat all five raids."], "re_hero": ["Heroic", "All five. On the hard one. My hand's gone FLAT.", "Beat every raid on heroic."]}

## The guild. [name, job, what they're like, colour, how far out they stand]
const MATES := [
	["GusT", "Tank", "Types with one finger. Stands in things", "7aa84a", 84.0],
	["FirstGuy", "Rogue", "Goes in first. That's all he does", "d8b040", 96.0],
	["BelieverInSurface", "Healer", "Heals with BOTH hands, like everybody", "8ad8a0", 200.0],
	["k1ran", "Mage", "At work. If he stops, there's a customer", "c06a6a", 210.0],
	["SourceGuy", "Archer", "Reads out the patch notes while he shoots", "7a8ad0", 220.0],
]
const CHAT := {
	"GusT": ["is the red bit bad", "which one is me", "my dog says hi", "i got a pitchfork. from real life", "how do i sit down"],
	"FirstGuy": ["first", "first to hit it", "im already in there", "what do u mean \"wait\""],
	"BelieverInSurface": ["I AM HEALING WITH A NORMAL NUMBER OF HANDS", "WHAT IS A STAIR", "YOUR INSIDES ARE GOING BACK IN", "IN MY COUNTRY THIS IS A DOCUMENTARY"],
	"k1ran": ["brb customer", "back. he wanted slushie advice", "typing w my elbow", "if my manager comes im a spreadsheet"],
	"SourceGuy": ["Patch 4.1 says this should be impossible.", "That's a 3% drop. Source: page 88.", "Technically we're trespassing.", "I've read the wiki. I wrote the wiki."],
}
const MOVES := ["ty", "oh. thats why its red", "MOVING", "im moving im moving", "thanks boss"]
const DOWNS := {"GusT": "i died. is that bad", "FirstGuy": "first to die", "BelieverInSurface": "I HAVE STOPPED. THIS IS NORMAL", "k1ran": "worth it", "SourceGuy": "This was avoidable. I have a chart."}
const SPEECH := ["We didn't come here to have FRIENDS. We came here and had them ANYWAY.", "I've led this guild since dial-up. This IS dial-up. FORWARD.", "Somebody told me it's only a game. He's at WORK now. FORWARD.", "For the Knights! For the Basement! For whoever's paying the PHONE BILL!", "I'd rather die on my feet than live on the STAIRS."]

## Her on the stairs: asking, and what he shouts back.
const ASKS := ["NORBERT, I NEED THE PHONE!", "NORBERT? THE PHONE, HON!", "IT'S BEEN ELEVEN MINUTES, NORBERT!", "I ONLY NEED IT FOR A SECOND!", "HON, ARE YOU PAUSED? CAN YOU PAUSE IT?"]
const SHOUTS := ["ONE MINUTE, Mother!", "You can't PAUSE it, Mother! There are PEOPLE in here!", "TWO minutes! I'm a LEADER!"]
const LINES := ["\"Hello? ...No, it's screaming again.\"", "\"Yes, I'll hold. ...I'm holding.\"", "\"And which button's THAT, dear?\"", "\"B, A, R, B. No, all one word.\"", "\"Do I need a sword, or is there one there?\""]

const TOLD := [["SYSTEM", "Welcome back to EVERBRIM ONLINE! Players in the world right now: 6."], ["Norbius_the_Tall", "Level SIXTY. It doesn't go any higher. I've written to them."], ["GusT", "hey boss. we doin the stairs"], ["Norbius_the_Tall", "Knights Of The Basement! There are five raids nobody's ever cleared. Tonight, that changes."], ["k1ran", "u say that every nite"], ["Norbius_the_Tall", "And every night I MEAN it."]]
const MOTHER := [["SYSTEM", "BARB_55 (level 1, healer) would like to join the KNIGHTS OF THE BASEMENT."], ["Norbius_the_Tall", "Barb? Who's BARB?"], ["BARB_55", "IT'S YOUR MOTHER NORBERT"], ["Norbius_the_Tall", "...WHAT? How are you on? There's one LINE."], ["BARB_55", "I'M AT CAROL'S. SHE'S GOT THE CABLE"], ["Norbius_the_Tall", "So all those times you needed the phone..."], ["BARB_55", "IT WAS THE HELP LINE. A NICE BOY CALLED KEVIN. IT TOOK US FIVE WEEKS TO DO THE NAME"], ["GusT", "hi mrs p"], ["BARB_55", "YOU SAID IT WAS THE LAST ONE. I THOUGHT I'D BETTER COME. HAVE THEY ALL EATEN"]]
const ENDING := [["SYSTEM", "THE OUTSIDE has been defeated. World first. World ONLY."], ["FirstGuy", "first"], ["SourceGuy", "I'll have to change the wiki. Give me a moment. I'm not crying. Source: me."], ["BelieverInSurface", "WE BEAT THE SURFACE. I STILL LIKE IT"], ["Norbius_the_Tall", "Twenty years. Twenty YEARS, and we..."], ["Norbius_the_Tall", "What do we do NOW?"], ["BARB_55", "WELL I'M ONLY LEVEL TWO HON"], ["Norbius_the_Tall", "...Right. RIGHT. Everybody, back to the rats. We're leveling my MOM."]]

## What goes wrong between raids: [who, what, [answer, what comes back, spirits], ...]. Spirits are how quick they are on their feet.
const DRAMAS := [
	["FirstGuy", "i want to be called Vice Leader. its just a word", [["Vice Leader it is.", "first ever vice leader. im telling my cousin", 2], ["We don't have vices.", "we have like six", 0], ["You're the Leader's Second.", "second??? SECOND???", -1]]],
	["GusT", "boss i sold the guild sword. a man gave me a fish", [["Is it a good fish?", "its a real good fish", 2], ["That sword was a thousand years old, Gus.", "fish is fresh tho", 0], ["You're on probation.", "ok. does the fish count", -1]]],
	["k1ran", "cant raid tuesday. inventory", [["Real inventory or game inventory?", "real. i gotta count gum", 0], ["We'll wait for you.", "...nobody waits for me at work. thx", 2], ["The realm needs you more than GUM does.", "tell that to the gum", 0]]],
	["BelieverInSurface", "I HAVE SENT EVERYONE A GIFT. IT IS A PICTURE OF GRAVEL", [["It's beautiful gravel.", "I TOOK SEVENTY. THIS ONE LOOKED AT ME", 2], ["Why gravel?", "IT IS EVERYWHERE UP THERE AND NOBODY SAYS THANK YOU", 1], ["No gifts in raid chat.", "THE GRAVEL HEARD THAT", -1]]],
	["SourceGuy", "I've audited the guild bank. We have four gold and a receipt.", [["What's the receipt for?", "Five gold.", 1], ["We were ROBBED.", "By you. In March. You bought a cape.", 0], ["Money isn't why we're here.", "Agreed. But it's why we're not anywhere else.", 1]]],
	["FirstGuy", "gus is standing on my corpse again", [["Gus. Off.", "GusT: sorry. it was comfy", 1], ["It's a sign of respect.", "o. ok. thats kind of nice then", 2], ["Then don't be a corpse.", "wow", -1]]],
	["GusT", "my cow stepped on the keyboard. she did a quest", [["Which quest?", "the hard one", 2], ["Is she in the guild?", "can she be", 2], ["Cows can't quest, Gus.", "shes level 12", 0]]],
	["k1ran", "why do we pay dues", [["For the tabard fund.", "we have tabards??", 0], ["For FELLOWSHIP.", "so nothing", 0], ["You know what? No more dues.", "best guild. best guild ever", 2]]],
	["BelieverInSurface", "A RIVAL GUILD HAS OFFERED ME A HORSE", [["What kind of horse?", "THEY WOULD NOT SAY. THIS TROUBLED ME", 1], ["You're worth more than a horse.", "HOW MANY HORSES", 2], ["Go, then. See if I care.", "YOU ARE TYPING VERY LOUDLY FOR ONE WHO DOES NOT", -1]]],
	["SourceGuy", "Your guild rules contain rule 7 twice.", [["The second one's for EMPHASIS.", "That's not what a number's for.", 0], ["Fix it for me?", "I already have. I've waited all year for you to ask.", 2], ["There is no rule 7.", "There are two.", 0]]],
	["GusT", "whats a guild", [["It's us, Gus.", "oh. good", 2], ["You've been in it for eleven years.", "i thought this was the weather", 1], ["Read the charter.", "is it long", 0]]],
	["FirstGuy", "whos the best player here. be honest", [["You're the FIRST best.", "screenshotting this", 2], ["Mrs. P. She's never died.", "she plays??", 0], ["Me. Obviously.", "k", -1]]],
]


# ================================================================ keeping count

static func box() -> Dictionary:
	return Extras.box("realm")


static func open_() -> bool:
	return G.chapter >= 2


static func downs() -> Dictionary: # raid: the best there's been, 1 plain, 2 heroic
	var b := box()
	if not b.has("down"): b["down"] = {}
	return b["down"]


static func got() -> Array:
	var b := box()
	if not b.has("got"): b["got"] = []
	return b["got"]


static func worn() -> Dictionary:
	var b := box()
	if not b.has("worn"): b["worn"] = {}
	return b["worn"]


## How much of something he's wearing.
static func bonus(what: String) -> float:
	var n := 0.0
	for s: String in worn():
		var g: Array = GEAR.get(worn()[s], [])
		if not g.is_empty() and g[2] == what: n += float(g[3])
	return n


static func medal(id: String) -> bool:
	return downs().size() >= {"re_one": 1, "re_five": 5}.get(id, 5) and (id != "re_hero" or downs().values().all(func(n: Variant) -> bool: return int(n) >= 2))


static func spirits() -> int: # 0 to 10
	return clampi(int(box().get("spirits", 5)), 0, 10)


static func far() -> int: # how many of the five are there to be tried
	var n := 1
	for r: Dictionary in RAIDS:
		if downs().has(r.id): n += 1
	return mini(n, RAIDS.size())


## Whether it's been too long since anything went wrong.
static func drama() -> Array:
	var b := box()
	if int(b.get("due", 0)) <= 0: return []
	return DRAMAS[int(b.get("drama", 0)) % DRAMAS.size()]


# ================================================================ how it gets into the game

static func tick(g: Game, _dt: float) -> void:
	if not open_() or box().has("told") or not Forum.box().has("told") or g.place.key != "pudding" or not g.can_hurry(): return
	box()["told"] = 1
	g.ui.toast("The guild needs its leader", "Everbrim Online's in his bookmarks. On the Web. He's level 60 in there.", UI.AMBER)


# ================================================================ pictures, a letter to a square

const INK := {"k": "16141c", "w": "f4f0e4", "r": "c8403a", "g": "5aa84a", "b": "4a6ac8", "y": "f0c840", "o": "e08838", "p": "8a5ac0", "s": "f0c098", "d": "4a4a58", "l": "a8a8b4", "n": "7a5030", "t": "58c0b8", "e": "ff5a4a"}
## Only the left half. The right half's the same, the other way round. c is their own colour, and v is a darker one.
const LOOKS := {
	"norb": ["...kkk", "..kddd", "..krrr", "kkkkkk", "..ksss", "..kskk", "..knss", "..knnn", ".kvccc", "kvkccy", "ksskcc", ".kkvcc", "..kvcc", "..kvkv", "..kdkk", ".kkkk."],
	"tank": ["......", "...kkk", "..klll", ".kllll", ".klkkk", ".klssk", ".kllll", "kkcccc", "klcccc", "klcvcc", "kscccc", ".kvvvv", "..kccc", "..kcck", "..kddk", "..kkkk"],
	"rogue": ["......", "...kkk", "..kccc", ".kcccc", ".kcvvv", ".kcsks", ".kcvvv", "..kccc", ".kcccc", ".kcvcc", "lskccc", "l.kvvv", "..kccc", "..kcck", "..kddk", "..kkkk"],
	"healer": [".g....", "..g...", "..kggg", ".kgggg", "kggkgg", "kgkkkg", ".kgggg", "..kggg", ".kcccc", ".kcwcc", "kgcwww", ".kcwcc", ".kcccc", ".kcccc", ".kcccc", ".kkkkk"],
	"mage": ["......", "....kk", "...kcc", "...kcc", "..kccy", ".kcccc", "kkkkkk", "..ksks", "..ksss", ".kcccc", "kcvccc", "kscccc", ".kcccc", ".kcvcc", ".kcccc", ".kkkkk"],
	"archer": ["......", "...kkk", "..knnn", "..knnn", "..kwkw", "..ksss", "..kssk", ".kkccc", "n.kccc", "n.kcvc", "nskccc", "n.kvvv", "..kccc", "..kcck", "..kddk", "..kkkk"],
	"mom": ["...kkk", "..klll", ".klwll", ".kllll", ".klsss", ".klkks", "..ksss", "..kser", "..kccc", ".kcwww", ".kcwww", "kscwww", "..kwww", "..kccc", "..kssk", "..kkkk"],
	"bunny": ["......", "..kk..", ".klk..", ".klk..", ".kllkk", "..klll", ".kllll", ".klkll", ".kllll", ".kllle", "kvllll", "kvllll", "kvvlll", ".kvvvv", "..kkkk", "......"],
	"gate": ["kkk..kkk", "kck..kcc", "kckkkkcc", "kccccccc", "kcccvvvv", "kccvyyvc", "kccvykvc", "kcccvvcc", "kccccccc", "kccckkkk", "kcckwkwk", "kccckkkk", "kvcccccc", "kvvccccc", "kwwwwwww", "kvvccccc", "kvvccccc", "kwwwwwww", ".kvvcccc", ".kkkkkkk"],
	"lint": ["..y..y..", "..yy.yyy", "..kyyyyy", ".kkkkkkk", "kvcccccc", "vccccccc", "kcccwwcc", "vccwkkwc", "kccwkkwc", "ccccwwcc", "vccccccc", "kcccccck", "vccccckr", "kvcccccc", "vvcccccc", "kvvccccc", "vkvvcccc", ".vkvvvvv", "..kkkkkk", "........"],
	"lord": ["...kkkkk", "...kdddd", "...kdddd", "...kyyyy", ".kkkkkkk", "...kllll", "...klekl", "...kllll", "...kllwk", "....kllk", "..kkkccc", ".kcccwwc", "kccccwrw", "kcvccwrw", "kcvcccrc", "klkccccc", "yk.kcccc", "...kvvvv", "...kdddk", "...kkkkk"],
	"lag": [".kkkkkkk", "kccccccc", "kcckkkkk", "kckttttt", "kckttttt", "kckwtttt", "kckktttt", "kckttttt", "kckttkkk", "kckttttt", "kcckkkkk", "kccccccc", "kcyccccc", ".kkkkkkk", "....kvvv", "..kkkvvv", ".kcccccc", "kcwcwcwc", "kccccccc", "kkkkkkkk"],
	"out": ["y..y...y", ".y..y..y", "..y.yyyy", "y..yyyyy", ".yyyoooo", "..yooooo", "yyyookko", ".yyookko", "..yooooo", "yyyoeooo", "..yookoo", ".yyyookk", "y..yoooo", "..y.yyyy", ".y..y..y", "ggggnngg", "gggggggg", "wwwwwwww", "gwwgwwgw", "gggggggg"],
}
static var _pics := {}


static func pic(look: String, col: String) -> Texture2D:
	var k := look + col
	if _pics.has(k): return _pics[k]
	var rows: Array = LOOKS[look]
	var half: int = rows[0].length()
	var im := Image.create_empty(half * 2, rows.size(), false, Image.FORMAT_RGBA8)
	for y in rows.size():
		for x in half:
			var ch: String = rows[y][x]
			if ch == ".": continue
			var c := Color(col) if ch == "c" else Color(col).darkened(0.35) if ch == "v" else Color(INK[ch])
			im.set_pixel(x, y, c)
			im.set_pixel(half * 2 - 1 - x, y, c)
	_pics[k] = ImageTexture.create_from_image(im)
	return _pics[k]


# ================================================================ the guild hall
class Hall extends Mini.Computer:
	const TABS := ["RAIDS", "THE GUILD", "MY GEAR"]
	const GOLD := Color("f0c860")
	const STONE := Color("2a2630")
	var news := ""
	var heroic := false
	var scene: Array = []
	var upto := 0
	var reply := ""
	var filling := false

	func begin() -> void:
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		var b := Realm.box()
		b["told"] = 1
		row = Realm.far() - 1
		news = "Players in the world: %d. Leader: Norbius_the_Tall, level 60." % (7 if b.has("mom") else 6)
		if not b.has("met"):
			b["met"] = 1
			_scene(Realm.TOLD)
		elif Realm.far() == 5 and not b.has("mom"): _mother()

	func _scene(l: Array) -> void:
		scene = l
		upto = 1

	func _mother() -> void:
		Realm.box()["mom"] = 1
		Sound.play("ding")
		_scene(Realm.MOTHER)
		G.save()

	func auto() -> void:
		end()

	func _rows() -> int:
		if app == 0: return Realm.far()
		if app == 1: return 3 if not Realm.drama().is_empty() and reply == "" else 0
		return Realm.got().size()

	func _input(e: InputEvent) -> void:
		if ended or filling or t < 0.5: return
		var done := true
		if not scene.is_empty():
			if Mini.pressed(e) or e.is_action_pressed("g_back"): _on()
			else: done = false
		elif e.is_action_pressed("g_back"): end()
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_right"): _turn(1)
		elif e.is_action_pressed("g_prev") or e.is_action_pressed("g_left"): _turn(-1)
		elif e.is_action_pressed("g_down"): row = clampi(row + 1, 0, maxi(0, _rows() - 1)); Sound.play("key", -12.0)
		elif e.is_action_pressed("g_up"): row = maxi(row - 1, 0); Sound.play("key", -12.0)
		elif e.is_action_pressed("g_lecture") and app == 0: _harder()
		elif e.is_action_pressed("g_use"): _press()
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if shut().has_point(e.position): end()
			for i in TABS.size():
				if tab(i).has_point(e.position): _turn(i - app)
			if app == 0 and _hard().has_point(e.position): _harder()
			for i in _rows():
				if spot(i).has_point(e.position):
					row = i
					_press()
					break
		else: done = false
		if done and is_inside_tree(): get_viewport().set_input_as_handled()

	func _on() -> void:
		Sound.play("key", -6.0)
		upto += 1
		if upto > scene.size(): scene = []

	func _turn(by: int) -> void:
		if by == 0: return
		app = posmod(app + by, TABS.size())
		row = Realm.far() - 1 if app == 0 else 0
		reply = ""
		Sound.play("key", -8.0)

	func _harder() -> void:
		heroic = not heroic
		Sound.play("beep")
		news = "HEROIC. Same monsters, with an attitude." if heroic else "Regular. There's no shame in it. (Everybody can see.)"

	func _press() -> void:
		Sound.play("key", -4.0)
		if app == 0: _raid(row)
		elif app == 1:
			var d := Realm.drama()
			if reply != "" or d.is_empty() or row > 2: return
			var a: Array = d[2][row]
			reply = a[1] if ": " in a[1] else "%s: %s" % [d[0], a[1]]
			var b := Realm.box()
			b["spirits"] = clampi(Realm.spirits() + int(a[2]), 0, 10)
			b["drama"] = int(b.get("drama", 0)) + 1
			b["due"] = 0
			news = "Spirits are up. They'll be quicker on their feet." if int(a[2]) > 0 else "Spirits are down. They'll be slower. On PURPOSE." if int(a[2]) < 0 else "Nobody's better off. Nobody's worse. Leadership."
			Traits.learn("talk", 1.0)
			G.save()
		elif row < Realm.got().size():
			var id: String = Realm.got()[row]
			var s: String = Realm.GEAR[id][1]
			if Realm.worn().get(s, "") == id: Realm.worn().erase(s)
			else: Realm.worn()[s] = id
			Sound.play("item", -4.0)

	func _raid(i: int) -> void:
		var r: Dictionary = Realm.RAIDS[i]
		if heroic and not Realm.downs().has(r.id):
			news = "Heroic's for people who've done it once."
			Sound.play("bad", -8.0)
			return
		filling = true
		var score: float = await Game.me.play(Raid.new({"raid": i, "heroic": heroic}))
		filling = false
		t = 0.0
		if score < 0.0:
			news = "He's called it off. \"Tactical,\" he says."
			return
		var b := Realm.box()
		b["due"] = 1 # somebody'll have had a problem with something
		b["runs"] = int(b.get("runs", 0)) + 1
		if score > 0.0: _won(i)
		else:
			news = "Wiped. SourceGuy's written up what went wrong. It's eleven pages."
			b["spirits"] = maxi(2, Realm.spirits() - 1)
		G.save()

	func _won(i: int) -> void:
		var r: Dictionary = Realm.RAIDS[i]
		var was := int(Realm.downs().get(r.id, 0))
		var now := 2 if heroic else 1
		Realm.downs()[r.id] = maxi(was, now)
		var b := Realm.box()
		b["spirits"] = mini(10, Realm.spirits() + 1)
		var id: String = r.loot[now - 1]
		news = "%s is down. Again. For the look of it." % r.name
		if id not in Realm.got():
			Realm.got().append(id)
			if not Realm.worn().has(Realm.GEAR[id][1]): Realm.worn()[Realm.GEAR[id][1]] = id
			news = "NEW: %s. %s." % [Realm.GEAR[id][0], Realm.GEAR[id][4]]
		if was == 0:
			G.cred += 1
			row = Realm.far() - 1
			heroic = false
			if i == 4: _scene(Realm.ENDING)
			elif Realm.far() == 5 and not b.has("mom"): _mother()

	func spot(i: int) -> Rect2:
		var s := screen().position
		if app == 0: return Rect2(s + Vector2(28, 104 + i * 76), Vector2(600, 70))
		if app == 1: return Rect2(s + Vector2(28, 392 + i * 50), Vector2(984, 45))
		return Rect2(s + Vector2(28 + (i % 2) * 496, 214 + i / 2 * 72), Vector2(488, 66))

	func _hard() -> Rect2:
		return Rect2(screen().position + Vector2(660, 500), Vector2(352, 44))

	func _panel(r: Rect2, on := false) -> void:
		draw_rect(r, Color("4a4256") if on else Color("38323f"))
		draw_rect(r, GOLD if on else Color("5e5468"), false, 2)

	func _says(at: Vector2, w: float, l: Array, n: int, px := 25) -> void:
		var y := at.y
		for i in n:
			var c := GOLD if l[i][0] == "Norbius_the_Tall" else Color("ff9a8a") if l[i][0] in ["SYSTEM", "BARB_55"] else Color("8ad8ff")
			text(Vector2(at.x, y), l[i][0] + ":", px, c, Kit.pc)
			draw_multiline_string(Kit.pc, Vector2(at.x + 236, y), l[i][1], HORIZONTAL_ALIGNMENT_LEFT, w - 240, px, 3, Color("f0ece0"))
			y += Kit.pc.get_multiline_string_size(l[i][1], HORIZONTAL_ALIGNMENT_LEFT, w - 240, px, 3).y + 9

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color("0a0a0c"))
		var s := screen()
		draw_rect(s.grow(34), Color("a39c86"))
		draw_rect(s.grow(12), Color("3a372e"))
		draw_rect(s, STONE)
		draw_rect(Rect2(s.position + Vector2(8, 8), Vector2(s.size.x - 16, 28)), Color("5a2a3a"))
		text(s.position + Vector2(18, 30), "EVERBRIM ONLINE - <Knights Of The Basement>", 26, GOLD, Kit.pc)
		bevel(shut(), Color("bcb8ac"))
		middle(shut().get_center() + Vector2(0, 8), "x", 26, Color.BLACK, Kit.pc)
		for i in TABS.size():
			_panel(tab(i), i == app)
			middle(tab(i).get_center() + Vector2(0, 8), TABS[i] + (" (!)" if i == 1 and app != 1 and not Realm.drama().is_empty() else ""), 26, GOLD if i == app else Color("b8b0c0"), Kit.pc)
		text(Vector2(s.end.x - 236, s.position.y + 76), "%s/%s tabs   %s leaves" % [Controls.key("prev"), Controls.key("next"), Controls.key("back")], 21, Color("9a92a4"), Kit.pc)
		if not scene.is_empty():
			_says(s.position + Vector2(30, 130), 980, scene, mini(upto, scene.size()))
			text(Vector2(s.position.x + 30, s.end.y - 56), "%s goes on" % Controls.key("use"), 22, Color("9a92a4"), Kit.pc)
		elif app == 0: _raids(s)
		elif app == 1: _guild(s)
		else: _gear(s)
		text(Vector2(s.position.x + 20, s.end.y - 18), news, 24, Color("ffe8a8"), Kit.pc)

	func _raids(s: Rect2) -> void:
		for i in Realm.RAIDS.size():
			var r: Dictionary = Realm.RAIDS[i]
			var q := spot(i)
			var on := i < Realm.far()
			_panel(q, on and i == row)
			if not on:
				text(q.position + Vector2(84, 42), "(sealed)", 28, Color("7a7284"), Kit.pc)
				continue
			draw_texture_rect(Realm.pic(r.id, r.col), Rect2(q.position + Vector2(10, 5), Vector2(48, 60)), false)
			text(q.position + Vector2(76, 30), r.name, 29, Color("f4ecd8"), Kit.pc)
			text(q.position + Vector2(76, 56), r.where, 22, Color("a89fb4"), Kit.pc)
			var n := int(Realm.downs().get(r.id, 0))
			var w: String = ["NEVER BEATEN", "DOWN", "DOWN, HEROIC"][n]
			text(q.position + Vector2(590 - Kit.pc.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x, 56), w, 22, [Color("ff8a7a"), Color("8ad88a"), GOLD][n], Kit.pc)
		var r: Dictionary = Realm.RAIDS[mini(row, Realm.far() - 1)]
		var c := Rect2(s.position + Vector2(660, 104), Vector2(352, 384))
		_panel(c)
		draw_texture_rect(Realm.pic(r.id, r.col), Rect2(c.position + Vector2(96, 14 + sin(t * 2.0) * 3), Vector2(160, 200)), false)
		draw_multiline_string(Kit.pc, c.position + Vector2(16, 246), r.about, HORIZONTAL_ALIGNMENT_LEFT, 320, 25, 3, Color("f0ece0"))
		draw_multiline_string(Kit.pc, c.position + Vector2(16, 324), r.tip, HORIZONTAL_ALIGNMENT_LEFT, 320, 23, 3, GOLD)
		_panel(_hard(), heroic)
		middle(_hard().get_center() + Vector2(0, 8), "%s: HEROIC %s" % [Controls.key("lecture"), "ON" if heroic else "OFF"], 26, GOLD if heroic else Color("b8b0c0"), Kit.pc)
		text(Vector2(s.position.x + 30, s.position.y + 512), "%s: gather the guild, and go in" % Controls.key("use"), 24, Color("f0ece0"), Kit.pc)

	func _guild(s: Rect2) -> void:
		var l: Array = Realm.MATES.duplicate()
		if Realm.box().has("mom"): l.append(["BARB_55", "Healer", "Level %d. Asks everybody if they've eaten" % (2 if Realm.downs().has("out") else 1), "d87a9a", 0.0])
		for i in l.size():
			var at := s.position + Vector2(30 + (i % 2) * 496, 102 + i / 2 * 68)
			draw_texture_rect(Realm.pic(Realm.look(i), l[i][3]), Rect2(at, Vector2(42, 56)), false)
			text(at + Vector2(56, 24), "%s, %s" % [l[i][0], (l[i][1] as String).to_lower()], 26, Color("f4ecd8"), Kit.pc)
			text(at + Vector2(56, 49), l[i][2], 21, Color("a89fb4"), Kit.pc)
		text(s.position + Vector2(30, 330), "SPIRITS", 24, GOLD, Kit.pc)
		bar(s.position + Vector2(130, 314), 240, Realm.spirits() / 10.0, GOLD)
		var d := Realm.drama()
		if reply != "": draw_multiline_string(Kit.pc, s.position + Vector2(30, 410), reply, HORIZONTAL_ALIGNMENT_LEFT, 970, 30, 3, Color("f0ece0"))
		elif d.is_empty(): text(s.position + Vector2(30, 378), "Nobody's got a problem with anybody. Give it a raid.", 26, Color("a89fb4"), Kit.pc)
		else:
			text(s.position + Vector2(30, 378), "%s: %s" % [d[0], d[1]], 27, Color("8ad8ff"), Kit.pc)
			for i in 3:
				_panel(spot(i), i == row)
				text(spot(i).position + Vector2(16, 31), "> " + d[2][i][0], 27, Color("f0ece0"), Kit.pc)

	func _gear(s: Rect2) -> void:
		draw_texture_rect(Realm.pic("norb", "3a3a6a"), Rect2(s.position + Vector2(36, 98), Vector2(78, 104)), false)
		text(s.position + Vector2(136, 126), "Norbius_the_Tall, level 60", 29, GOLD, Kit.pc)
		text(s.position + Vector2(136, 154), "XP: full. It's been full since 2004.", 23, Color("a89fb4"), Kit.pc)
		bar(s.position + Vector2(136, 168), 400, 1.0, Color("8a5ac0"))
		if Realm.got().is_empty(): text(s.position + Vector2(30, 260), "One robe. Grey. It came with the account.", 26, Color("a89fb4"), Kit.pc)
		for i in Realm.got().size():
			var g: Array = Realm.GEAR[Realm.got()[i]]
			var on: bool = Realm.worn().get(g[1], "") == Realm.got()[i]
			_panel(spot(i), i == row)
			text(spot(i).position + Vector2(14, 28), g[0], 26, Color("c89aff") if i % 2 == 0 else Color("ffa84a"), Kit.pc)
			text(spot(i).position + Vector2(14, 53), g[4], 20, Color("b8b0c0"), Kit.pc)
			var w: String = ("ON: " if on else "") + str(Realm.SLOTS[g[1]])
			text(spot(i).position + Vector2(476 - Kit.pc.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x, 27), w, 21, GOLD if on else Color("7a7284"), Kit.pc)


static func look(i: int) -> String:
	return ["tank", "rogue", "healer", "mage", "archer", "mom"][i]


# ================================================================ a raid
class Raid extends Mini:
	## Stay off the red, stand near it, tell Gus to move. And she needs the phone.
	const FIELD := Vector2(770, 500)
	const REACH := 118.0
	var raid := {}
	var idx := 0
	var hard := false
	var p := Vector2(385, 400) # him
	var hp := 100.0
	var most := 100.0
	var falls := 0
	var lying := 0.0
	var boss := Vector2(385, 210)
	var boss_to := Vector2(385, 210)
	var life := 1.0
	var full := 1.0
	var mates: Array = [] # {n, look, col, p, hp, ang, out, told, slow, afk, down}
	var red: Array = [] # floor that's about to hurt: {k, c, r, d, w, t, full, linger, hurt, again}
	var beam := {}
	var coins: Array = []
	var due := 0.0
	var bunnies: Array = []
	var wind := Vector2.ZERO
	var blow := 0.0
	var peas: Array = [] # from her: {c, t}
	var pea_in := 9.0
	var next := 2.0
	var move_n := 0
	var speech := 0.0
	var yelled := 0.0
	var log_: Array = [] # [who, what]
	var said := "" # the big one, in the middle
	var said_t := 0.0
	var flash := 0.0
	var ouch := 0.0
	var clock := 0.0
	var over_ := 0 # 1 won, 2 lost
	var over_t := 0.0
	var stick := Vector2.ZERO
	var stuck := 0.0 # his feet, when it's Lag
	var ask := 0.0 # how long she'll wait
	var ask_most := 1.0
	var ask_in := 18.0
	var asked := 0
	var shouts := 0
	var off := 0.0 # the line's hers
	var off_most := 1.0
	var her := ""
	var chat_in := 3.0
	var nap := 0.0 # when k1ran's next customer comes in
	var soft := 1.0 # how much time there is to get off the red

	func begin() -> void:
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		idx = int(o.raid)
		raid = Realm.RAIDS[idx]
		hard = o.get("heroic", false)
		full = float(raid.hp) * (1.25 if hard else 1.0) / Settings.by(1.15, 1.0)
		life = full
		most = 100.0 + Realm.bonus("hp")
		hp = most
		soft = Settings.by(1.35, 1.0) * (0.85 if hard else 1.0)
		var l: Array = Realm.MATES.duplicate()
		if idx == 4: l.append(["BARB_55", "Healer", "", "d87a9a", 170.0])
		for i in l.size():
			var a := TAU * i / l.size() + 0.4
			mates.append({"n": l[i][0], "look": Realm.look(i), "col": l[i][3], "far": float(l[i][4]), "ang": a, "p": Vector2(385, 400) + Vector2.from_angle(a) * 60.0, "hp": 100.0, "told": 0.0, "slow": 0.0, "afk": 0.0})
		ask_in = randf_range(14.0, 20.0)
		nap = randf_range(12.0, 25.0)
		_big(raid.says[0])
		_log("Norbius_the_Tall", "KNIGHTS! Remember the plan!")
		_log("GusT", "whats the plan")

	func _log(who: String, what: String) -> void:
		log_.append([who, what])
		if log_.size() > 7: log_.pop_front()

	func _big(s: String) -> void:
		said = s
		said_t = 2.6

	func rate() -> float: # how good a mood does: a tenth, either way
		return 0.9 + Realm.spirits() * 0.02

	# ---------------------------------------------------------------- what it does

	func _red(k: String, c: Vector2, r: float, wait: float, more := {}) -> void:
		var d := {"k": k, "c": c, "r": r, "d": Vector2.RIGHT, "t": wait * soft, "full": wait * soft, "linger": 0.0, "again": idx == 3, "hurt": 24.0}
		d.merge(more, true)
		red.append(d)

	func inside(d: Dictionary, at: Vector2, extra := 0.0) -> bool:
		match d.k:
			"circle": return at.distance_to(d.c) < d.r + extra
			"line": return absf((at - d.c).dot((d.d as Vector2).orthogonal())) < d.r + extra
			"ring": return at.distance_to(d.c) > d.r - extra
		return false

	func _move() -> void:
		var m: String = raid.moves[move_n % raid.moves.size()]
		move_n += 1
		if move_n % 3 == 0: _big(raid.says[(move_n / 3) % raid.says.size()])
		match m:
			"stomp":
				_red("circle", boss, 150, 1.5)
				boss_to = Vector2(randf_range(200, 570), randf_range(140, 340))
			"aim":
				_red("circle", p, 66, 1.35)
				for q: Dictionary in _up().slice(0, 2 if not hard else 3): _red("circle", q.p, 58, 1.5)
			"steps":
				var side := randi() % 2
				for i in 4: _red("line", Vector2(385, 65 + ((i if side == 0 else 3 - i)) * 125.0), 52, 1.5 + i * 0.55)
			"line":
				var a := (p - boss).normalized()
				_red("line", boss, 46, 1.4, {"d": a})
				if hard: _red("line", boss, 40, 1.9, {"d": a.orthogonal()})
			"cross":
				var a := Vector2.from_angle(randf() * PI)
				for i in 3 if hard else 2: _red("line", boss, 40, 1.6, {"d": a.rotated(PI * i / (3.0 if hard else 2.0))})
			"ring": _red("ring", boss, 128 if not hard else 112, 1.9)
			"rain":
				for i in 7 if not hard else 10: _red("circle", Vector2(randf_range(40, 730), randf_range(40, 460)), 62, 1.2 + i * 0.14)
				_red("circle", p, 62, 1.6)
			"puddle":
				_red("circle", p, 74, 1.4, {"linger": 6.0, "hurt": 14.0})
				_red("circle", Vector2(randf_range(80, 690), randf_range(80, 420)), 80, 1.4, {"linger": 6.0, "hurt": 14.0})
			"bunnies":
				for i in 4 if not hard else 5: bunnies.append({"p": Vector2([20.0, 750.0][i % 2], randf_range(40, 460)), "hp": 1.0})
			"rent":
				coins = []
				for i in 4 if not hard else 5: coins.append(Vector2(randf_range(60, 710), randf_range(60, 440)))
				due = 7.0 * soft
				_big("RENT'S DUE.")
			"beam": beam = {"a": (boss - p).angle() + 0.6, "wait": 1.5 * soft, "t": 5.0, "way": 1.0 if randi() % 2 else -1.0}
			"wind":
				wind = Vector2.from_angle(randf() * TAU) * 118.0
				blow = 4.0
				for i in 4: _red("circle", Vector2(randf_range(80, 690), randf_range(80, 420)), 70, 1.6 + i * 0.7)
				_big("LOVELY BREEZE.")

	func _up() -> Array:
		var l := mates.filter(func(m: Dictionary) -> bool: return m.hp > 0.0)
		l.shuffle()
		return l

	func _hurt(n: float) -> void:
		if lying > 0.0 or over_ != 0: return
		hp -= n * Settings.by(0.7, 1.0) * (0.5 if off > 0.0 else 1.0)
		ouch = 1.0
		if hp <= 0.0:
			falls += 1
			hp = 0.0
			lying = 5.0
			bunnies = []
			Sound.play("groan", -4.0)
			_log("SYSTEM", "Norbius_the_Tall has died. (%d of 3)" % falls)
			if falls >= 3: _finish(2)

	func _finish(how: int) -> void:
		if over_ != 0: return
		over_ = how
		over_t = 0.0
		red = []
		beam = {}
		bunnies = []
		coins = []
		ask = 0.0
		off = 0.0
		Sound.play("cheer" if how == 1 else "bad")
		_big(raid.dies if how == 1 else "KNIGHTS OF THE BASEMENT: ALL DEAD")
		if how == 1: life = 0.0

	# ---------------------------------------------------------------- the phone

	func _shout() -> void:
		if ask <= 0.0 or over_ != 0: return
		if shouts >= 3:
			_drop(false)
			return
		_log("(him, at the stairs)", Realm.SHOUTS[shouts])
		ask = 0.0
		ask_in = [15.0, 10.0, 6.0][shouts]
		shouts += 1
		her = ["ALL RIGHT, HON", "THAT'S WHAT YOU SAID LAST MINUTE", "I'M PUTTING MY SHOES ON, NORBERT"][shouts - 1]
		Sound.play("thump", -8.0)

	func _drop(kind_: bool) -> void:
		ask = 0.0
		shouts = maxi(0, shouts - 1) if kind_ else 0
		off_most = maxf(1.5, (4.5 if kind_ else 8.0) - 2.0 * Realm.bonus("phone"))
		off = off_most
		her = Realm.LINES[asked % Realm.LINES.size()]
		asked += 1
		ask_in = randf_range(22.0, 28.0) if kind_ else randf_range(17.0, 22.0)
		Sound.play("static", -10.0)
		_log("SYSTEM", "Norbius_the_Tall has gone offline.")

	func _phone(dt: float) -> void:
		if idx == 4: return # she's on it
		if off > 0.0:
			off -= dt
			if off <= 0.0:
				_log(["GusT", "FirstGuy", "k1ran"].pick_random(), ["wb", "did ur mom need the phone", "wb boss"].pick_random())
				Sound.play("beepbeep", -10.0)
		elif ask > 0.0:
			ask -= dt
			if ask <= 0.0:
				_drop(false)
				_log("SYSTEM", "(She's picked it up herself.)")
		else:
			ask_in -= dt
			if ask_in <= 0.0:
				ask_most = 6.0
				ask = ask_most
				her = Realm.ASKS[(asked + shouts) % Realm.ASKS.size()]
				Sound.play("thump")

	# ---------------------------------------------------------------- the button

	func _button() -> void:
		if over_ != 0 or off > 0.0 or lying > 0.0: return
		var slow := _slow()
		if slow.is_empty() and speech >= 1.0:
			speech = 0.0
			life -= full * 0.07
			flash = 1.0
			for m: Dictionary in mates:
				if m.hp > 0.0: m.hp = minf(100.0, m.hp + 25.0)
				else: m.hp = 45.0
			hp = minf(most, hp + 18.0)
			_big(Realm.SPEECH.pick_random())
			Sound.play("horn" if ResourceLoader.exists("res://sounds/horn.ogg") else "win", -4.0)
		elif yelled <= 0.0 and not slow.is_empty():
			yelled = 0.5
			for m: Dictionary in slow: m.told = 1.6
			_log("Norbius_the_Tall", "%s, MOVE!" % (slow[0].n if slow.size() == 1 else "EVERYBODY"))
			if randf() < 0.6: _log(slow[0].n, Realm.MOVES.pick_random() if slow[0].n != "BelieverInSurface" else "I AM MOVING IN THE USUAL WAY")
			Sound.play("honk", -12.0)

	## Whoever's standing in it, and hasn't been told.
	func _slow() -> Array:
		return mates.filter(func(m: Dictionary) -> bool: return m.hp > 0.0 and m.told <= 0.0 and red.any(func(d: Dictionary) -> bool: return d.t > 0.0 and d.t < minf(d.full - 0.4, 1.4) and inside(d, m.p)))

	func _input(e: InputEvent) -> void:
		if ended: return
		var done := true
		if e.is_action_pressed("g_back"): end(1.0 if over_ == 1 else 0.0 if over_ == 2 else -1.0)
		elif over_ != 0:
			if Mini.pressed(e) and over_t > 1.2: end(1.0 if over_ == 1 else 0.0)
		elif e.is_action_pressed("g_use"): _button()
		elif e.is_action_pressed("g_lecture"): _shout()
		elif e.is_action_pressed("g_photo"):
			if ask > 0.0: _drop(true)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if ask > 0.0 and _said_button(0).has_point(e.position): _shout()
			elif ask > 0.0 and _said_button(1).has_point(e.position): _drop(true)
			else: _button()
		else: done = false
		if done and is_inside_tree(): get_viewport().set_input_as_handled()

	# ---------------------------------------------------------------- all of it, a moment at a time

	func auto() -> void:
		_think()

	func step(dt: float) -> void:
		if ended: return
		dt = minf(dt, 0.1)
		clock += dt
		flash = move_toward(flash, 0.0, dt * 2.0)
		ouch = move_toward(ouch, 0.0, dt * 3.0)
		said_t -= dt
		yelled -= dt
		if over_ != 0:
			over_t += dt
			if robot and over_t > 0.3: end(1.0 if over_ == 1 else 0.0)
			return
		if t < 0.6 and not robot: return
		_phone(dt)
		if off > 0.0: _him(dt, Vector2.ZERO)
		else: _him(dt, stick if robot else Controls.stick())
		boss = boss.move_toward(boss_to, 60.0 * dt)
		next -= dt
		if next <= 0.0:
			next = float(raid.gap) * (0.78 if life < full * 0.4 else 1.0) * (0.9 if hard else 1.0) * Settings.by(1.12, 1.0)
			_move()
		_floor(dt)
		_others(dt)
		if life <= 0.0: _finish(1)
		elif mates.all(func(m: Dictionary) -> bool: return m.hp <= 0.0): _finish(2)

	func _him(dt: float, go: Vector2) -> void:
		if lying > 0.0:
			lying -= dt
			if lying <= 0.0:
				hp = most * 0.6
				p = Vector2(385, 440)
				_log("Norbius_the_Tall", "I'm BACK. That was a TEST.")
			return
		if idx == 3: # his feet get the news late
			stuck -= dt
			if stuck < -5.0: stuck = 0.55
			if stuck > 0.0: go = Vector2.ZERO
		p += go.limit_length(1.0) * 205.0 * (1.0 + Realm.bonus("speed")) * dt
		if blow > 0.0: p += wind * dt
		p = p.clamp(Vector2(18, 24), FIELD - Vector2(18, 14))
		hp = minf(most, hp + (2.4 if mates[2].hp > 0.0 and mates[2].afk <= 0.0 else 0.5) * dt)
		for c: Vector2 in coins.duplicate():
			if p.distance_to(c) < 34.0:
				coins.erase(c)
				Sound.play("ding", -8.0)
		if off > 0.0: return
		var near: Array = bunnies.filter(func(b: Dictionary) -> bool: return b.p.distance_to(p) < 80.0)
		if not near.is_empty(): near[0].hp -= dt * 4.0
		elif p.distance_to(boss) < REACH + 14.0:
			life -= 13.5 * (1.0 + Realm.bonus("hit")) * dt
			speech = minf(1.0, speech + dt / 15.0 * (1.0 + Realm.bonus("speech")))
		bunnies = bunnies.filter(func(b: Dictionary) -> bool: return b.hp > 0.0)

	func _floor(dt: float) -> void:
		blow -= dt
		var more: Array = []
		for d: Dictionary in red:
			d.t -= dt
			if d.t <= 0.0 and not d.has("hit"):
				d["hit"] = true
				Sound.play("thud", -10.0)
				if inside(d, p, 4.0): _hurt(d.hurt * (1.2 if hard else 1.0))
				for m: Dictionary in mates:
					if m.hp > 0.0 and inside(d, m.p): _harm(m, d.hurt * 1.15)
				if d.again:
					var twice := d.duplicate()
					twice.again = false
					twice.erase("hit")
					twice.t = 1.3 * soft
					twice.full = twice.t
					more.append(twice)
			elif d.t <= 0.0 and d.linger > 0.0:
				d.linger -= dt
				if inside(d, p): _hurt(12.0 * dt)
				for m: Dictionary in mates:
					if m.hp > 0.0 and inside(d, m.p): _harm(m, 9.0 * dt)
		red = red.filter(func(d: Dictionary) -> bool: return d.t > -0.18 or d.linger > 0.0) + more
		if not beam.is_empty():
			if beam.wait > 0.0: beam.wait -= dt
			else:
				beam.t -= dt
				beam.a += beam.way * dt * (0.85 if hard else 0.7)
				if _lit(p): _hurt(34.0 * dt)
				if beam.t <= 0.0: beam = {}
		if due > 0.0 and not coins.is_empty():
			due -= dt
			if due <= 0.0:
				_big("LATE. THERE'S A FEE.")
				_hurt(9.0 * coins.size())
				for m: Dictionary in mates:
					if m.hp > 0.0: _harm(m, 7.0 * coins.size())
				coins = []
				Sound.play("stamp")
		for b: Dictionary in bunnies:
			if lying <= 0.0: b.p = b.p.move_toward(p, (74.0 if not hard else 82.0) * dt)
			if b.p.distance_to(p) < 22.0 and lying <= 0.0:
				b.hp = 0.0
				_hurt(8.0)
		if idx == 4:
			pea_in -= dt
			if pea_in <= 0.0:
				pea_in = 12.0
				peas.append({"c": (p + boss) / 2.0 + Vector2(randf_range(-90, 90), 60), "t": 7.0})
				_log("BARB_55", ["I'VE PUT SOME PEAS DOWN", "EAT SOMETHING, ALL OF YOU", "NORBERT. PEAS", "WHO'S THE THIN ONE. HERE, HON"].pick_random())
			for q: Dictionary in peas:
				q.t -= dt
				if p.distance_to(q.c) < 60.0: hp = minf(most, hp + 13.0 * dt)
				for m: Dictionary in mates:
					if m.hp > 0.0 and m.p.distance_to(q.c) < 60.0: m.hp = minf(100.0, m.hp + 8.0 * dt)
			peas = peas.filter(func(q: Dictionary) -> bool: return q.t > 0.0)

	func _lit(at: Vector2) -> bool:
		if beam.is_empty(): return false
		var d := Vector2.from_angle(beam.a)
		return (at - boss).dot(d) > 0.0 and absf((at - boss).dot(d.orthogonal())) < 26.0

	func _harm(m: Dictionary, n: float) -> void:
		m.hp -= n * Settings.by(0.8, 1.0)
		if m.hp <= 0.0:
			m.hp = 0.0
			_log(m.n, Realm.DOWNS.get(m.n, "I'M HAVING A LIE DOWN"))
			Sound.play("bonk", -10.0)

	func _others(dt: float) -> void:
		nap -= dt
		if nap <= 0.0:
			nap = randf_range(24.0, 36.0)
			mates[3].afk = 5.0
			_log("k1ran", "brb customer")
		chat_in -= dt
		if chat_in <= 0.0:
			chat_in = randf_range(4.5, 7.0)
			var l := _up()
			if not l.is_empty() and Realm.CHAT.has(l[0].n): _log(l[0].n, Realm.CHAT[l[0].n].pick_random())
		for m: Dictionary in mates:
			m.told = maxf(0.0, m.told - dt)
			m.afk = maxf(0.0, m.afk - dt)
			if m.hp <= 0.0: continue
			m.ang += dt * 0.12
			var to: Vector2 = boss + Vector2.from_angle(m.ang) * float(m.far)
			var fast := 90.0
			var out := Vector2.ZERO
			for d: Dictionary in red:
				if not inside(d, m.p, 14.0): continue
				# Gus doesn't notice. The rest do, sooner or later, depending on the mood
				var sees: bool = m.told > 0.0 or (m.n != "GusT" and m.afk <= 0.0 and d.t < d.full - 0.75 / rate() - fmod(m.ang * 7.0, 0.35))
				if sees: out += _away(d, m.p)
			if out != Vector2.ZERO:
				to = m.p + out.normalized() * 80.0
				fast = 200.0
			elif red.any(func(d: Dictionary) -> bool: return inside(d, to, 20.0)) and m.n != "GusT": to = m.p # not walking back into it
			if m.afk > 0.0 and m.told <= 0.0: continue
			m.p = (m.p as Vector2).move_toward(to, fast * dt).clamp(Vector2(18, 58), FIELD - Vector2(18, 14))
			if m.look not in ["healer", "mom"]: life -= 3.1 * rate() * dt
			m.hp = minf(100.0, m.hp + (1.3 if mates[2].hp > 0.0 else 0.0) * dt)

	## The quickest way off it.
	func _away(d: Dictionary, at: Vector2) -> Vector2:
		match d.k:
			"circle": return (at - d.c).normalized() if at.distance_to(d.c) > 1.0 else Vector2.DOWN
			"line":
				var n := (d.d as Vector2).orthogonal()
				var s := 1.0 if (at - d.c).dot(n) >= 0.0 else -1.0
				var end_: Vector2 = at + n * s * 110.0
				if not Rect2(Vector2(10, 10), FIELD - Vector2(20, 20)).has_point(end_): s = -s
				return n * s
			"ring": return (d.c - at).normalized()
		return Vector2.ZERO

	# ---------------------------------------------------------------- somebody sensible, for the test

	func _think() -> void:
		if over_ != 0: return
		if ask > 0.0:
			if shouts < 2: _shout()
			elif red.is_empty(): _drop(true)
		if clock > 1.0 and (speech >= 1.0 or not _slow().is_empty()) and randf() < 0.1: _button()
		# of all the places he could be in a moment, the best one
		var best := Vector2.ZERO
		var top := -INF
		for i in 17:
			var way := Vector2.ZERO if i == 16 else Vector2.from_angle(TAU * i / 16.0)
			var score := 0.0
			for far_: float in [30.0, 75.0]:
				var at := (p + way * far_).clamp(Vector2(18, 24), FIELD - Vector2(18, 14))
				for d: Dictionary in red:
					if inside(d, at, 12.0): score -= (6.0 if d.t < 1.0 else 3.0) * (1.0 if far_ > 50.0 else 0.6)
				if not beam.is_empty():
					var ahead: float = wrapf((at - boss).angle() - beam.a, -PI, PI) * beam.way
					if ahead > -0.35 and ahead < 0.9 and at.distance_to(boss) > 20.0: score -= 5.0
			var at2 := p + way * 60.0
			if not coins.is_empty():
				var c: Vector2 = coins[0]
				for q: Vector2 in coins: if q.distance_to(p) < c.distance_to(p): c = q
				score -= at2.distance_to(c) / 60.0
			elif not peas.is_empty() and hp < most * 0.6: score -= at2.distance_to(peas[0].c) / 70.0
			else: score -= maxf(0.0, at2.distance_to(boss) - 95.0) / 80.0
			if not Rect2(Vector2(20, 30), FIELD - Vector2(40, 50)).has_point(at2): score -= 0.5
			if score > top:
				top = score
				best = way
		stick = best

	# ---------------------------------------------------------------- drawing it

	func field() -> Rect2:
		return Rect2(size / 2 - Vector2(505, 286), FIELD)

	func _said_button(i: int) -> Rect2:
		return Rect2(size / 2 + Vector2(-170 + i * 340, 264), Vector2(330, 38))

	func _hat(at: Vector2, k: float, c: Color, w := 40.0) -> void:
		draw_rect(Rect2(at - Vector2(w / 2, 0), Vector2(w, 6)), Color(0, 0, 0, 0.7))
		draw_rect(Rect2(at - Vector2(w / 2 - 1, -1), Vector2((w - 2) * clampf(k, 0, 1), 4)), c)

	func _shape(f: Rect2, d: Dictionary) -> void:
		if d.t > 1.4 * soft and d.k == "line": return # one step at a time
		var k := 1.0 - clampf(d.t / d.full, 0.0, 1.0)
		var hit: bool = d.t <= 0.0 and d.t > -0.18
		var c := Color(1, 0.95, 0.8, 0.8) if hit else Color("8a6ac0", 0.45) if d.linger > 0.0 and d.t <= 0.0 else Color(0.9, 0.16, 0.12, 0.16 + 0.32 * k)
		var rim := Color(1, 0.35, 0.25, 0.9)
		match d.k:
			"circle":
				draw_circle(f.position + d.c, d.r, c)
				draw_arc(f.position + d.c, d.r, 0, TAU, 28, rim, 3)
				if d.t > 0.0: draw_arc(f.position + d.c, d.r * k, 0, TAU, 24, Color(rim, 0.6), 2)
			"line":
				var a: Vector2 = f.position + d.c
				var u: Vector2 = d.d
				var n: Vector2 = u.orthogonal() * d.r
				var poly := PackedVector2Array([a - u * 900 - n, a + u * 900 - n, a + u * 900 + n, a - u * 900 + n])
				var box_ := PackedVector2Array([f.position, f.position + Vector2(f.size.x, 0), f.end, f.position + Vector2(0, f.size.y)])
				for q: PackedVector2Array in Geometry2D.intersect_polygons(poly, box_):
					draw_colored_polygon(q, c)
					q.append(q[0])
					draw_polyline(q, rim, 3)
			"ring":
				# everything but the middle
				var out := PackedVector2Array([f.position, f.position + Vector2(f.size.x, 0), f.end, f.position + Vector2(0, f.size.y)])
				var mid: Vector2 = f.position + d.c
				for i in 24: # a wedge at a time
					var a0 := TAU * i / 24.0
					var a1 := TAU * (i + 1) / 24.0
					var wedge := PackedVector2Array([mid + Vector2.from_angle(a0) * d.r, mid + Vector2.from_angle(a0) * 1100, mid + Vector2.from_angle(a1) * 1100, mid + Vector2.from_angle(a1) * d.r])
					for q: PackedVector2Array in Geometry2D.intersect_polygons(wedge, out): draw_colored_polygon(q, c)
				draw_arc(mid, d.r, 0, TAU, 32, Color("9affa0"), 3)

	func _who(f: Rect2, at: Vector2, tex: Texture2D, name_: String, k: float, c: Color, flat := false) -> void:
		var q := f.position + at
		draw_circle(q + Vector2(0, 2), 13, Color(0, 0, 0, 0.3))
		if flat: draw_set_transform(q + Vector2(0, -4), PI / 2, Vector2.ONE)
		else: draw_set_transform(q + Vector2(0, -20 + absf(sin(t * 7.0 + at.x * 0.03)) * -2.0), 0.0, Vector2.ONE)
		draw_texture_rect(tex, Rect2(-18, -24, 36, 48), false, Color(0.5, 0.5, 0.55) if flat else Color.WHITE)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		if not flat: _hat(q + Vector2(0, -54), k, c)
		if name_ != "": middle(q + Vector2(0, 18), name_, 17, Color(1, 1, 1, 0.8), Kit.pc)

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color("0a0a0c"))
		var s := Rect2(size / 2 - Vector2(520, 330), Vector2(1040, 640))
		draw_rect(s.grow(34), Color("a39c86"))
		draw_rect(s.grow(12), Color("3a372e"))
		draw_rect(s, Color("1c1a22"))
		var f := field()
		# the floor
		for y in 10:
			for x in 16:
				var q := Rect2(f.position + Vector2(x * 48.125, y * 50), Vector2(48.125, 50))
				draw_rect(q, Color(raid.tile[(x + y) % 2]))
				if (x * 7 + y * 13) % 11 == 0: draw_rect(Rect2(q.position + Vector2(12, 18), Vector2(8, 4)), Color(raid.tile[0]).lightened(0.12))
		for q: Dictionary in peas:
			draw_circle(f.position + q.c, 60, Color("5ad85a", 0.35))
			for i in 9: draw_circle(f.position + q.c + Vector2.from_angle(i * 2.4) * (10 + i * 5), 5, Color("7af07a"))
		for d: Dictionary in red: _shape(f, d)
		if blow > 0.0:
			for i in 26:
				var at := Vector2(fposmod(i * 97.0 + wind.x * t * 3.0, FIELD.x), fposmod(i * 61.0 + wind.y * t * 3.0, FIELD.y))
				draw_line(f.position + at, f.position + (at + wind * 0.2).clamp(Vector2.ZERO, FIELD), Color(1, 1, 1, 0.4), 3)
		if not beam.is_empty():
			var u := Vector2.from_angle(beam.a)
			var on: bool = beam.wait <= 0.0
			var n := u.orthogonal() * 26.0
			var poly := PackedVector2Array([f.position + boss - n, f.position + boss + u * 1100 - n, f.position + boss + u * 1100 + n, f.position + boss + n])
			for q: PackedVector2Array in Geometry2D.intersect_polygons(poly, PackedVector2Array([f.position, f.position + Vector2(f.size.x, 0), f.end, f.position + Vector2(0, f.size.y)])):
				draw_colored_polygon(q, Color("fff0a0", 0.8) if on else Color("ff5a3a", 0.35))
			var way := u.rotated(beam.way * 0.28) * 190.0 # which way it's going round
			middle(f.position + (boss + way).clamp(Vector2(30, 30), FIELD - Vector2(30, 30)), "»" if (way - u * 190.0).x > 0 else "«", 40, Color("fff0a0"), Kit.pc)
		for c: Vector2 in coins:
			var q := f.position + c
			draw_circle(q, 17, Color("5a4410"))
			draw_circle(q, 14, Color("f0c840"))
			middle(q + Vector2(0, 8), "$", 24, Color("5a4410"), Kit.pc)
		# everybody, back to front
		var l: Array = [[boss.y + 40, "boss", {}], [p.y, "him", {}]]
		for m: Dictionary in mates: l.append([m.p.y if m.hp > 0.0 else 0.0, "mate", m])
		for b: Dictionary in bunnies: l.append([b.p.y, "bunny", b])
		l.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
		for q: Array in l:
			match q[1]:
				"boss":
					var at := f.position + boss
					var puff := 1.0 + sin(t * 2.4) * 0.02
					draw_circle(at + Vector2(0, 44), 52, Color(0, 0, 0, 0.28))
					var jump := Vector2.ZERO
					if idx == 3 and fmod(t, 2.3) < 0.2: jump = Vector2(26, 0)
					var lit := Color.WHITE.lerp(Color(3, 3, 3), flash)
					var r := Rect2(at + jump + Vector2(-60, 50 - 150 * puff), Vector2(120, 150 * puff))
					if over_ == 1: r = Rect2(r.position + Vector2(0, minf(1.0, over_t) * 110), Vector2(r.size.x, r.size.y - minf(1.0, over_t) * 110))
					draw_texture_rect(Realm.pic(raid.id, raid.col), r, false, lit)
				"him":
					if lying <= 0.0 and off <= 0.0: draw_arc(f.position + p + Vector2(0, 2), 17, 0, TAU, 20, Color("f0c860"), 2)
					_who(f, p, Realm.pic("norb", "3a3a6a"), "", hp / most, Color("5ad87a"), lying > 0.0)
					if off > 0.0: middle(f.position + p + Vector2(0, -62), "zzz (offline)", 20, Color("ff9a8a"), Kit.pc)
					elif stuck > 0.0: middle(f.position + p + Vector2(0, -62), "...", 28, Color("c86ad8"), Kit.pc)
				"mate": _who(f, q[2].p, Realm.pic(q[2].look, q[2].col), "afk" if q[2].afk > 0.0 and q[2].hp > 0.0 else q[2].n, q[2].hp / 100.0, Color("6ab0f0"), q[2].hp <= 0.0)
				"bunny": draw_texture_rect(Realm.pic("bunny", "6a6a88") if idx != 4 else Realm.pic("archer", "d8a040"), Rect2(f.position + q[2].p + Vector2(-17, -36 + absf(sin(t * 9.0 + q[2].p.x)) * -7), Vector2(34, 42)), false)
		if idx == 4 and not bunnies.is_empty(): middle(f.position + bunnies[0].p + Vector2(0, -44), "\"so what do you DO?\"", 18, Color.WHITE, Kit.pc)
		if not _slow().is_empty() and over_ == 0 and off <= 0.0:
			for m: Dictionary in _slow(): middle(f.position + m.p + Vector2(0, -62), "!", 36, Color("ff5a4a"), Kit.pc)
		if said_t > 0.0 or over_ != 0:
			var px := 30
			var ww := minf(700.0, Kit.pc.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x)
			var hh := Kit.pc.get_multiline_string_size(said, HORIZONTAL_ALIGNMENT_CENTER, ww + 6, px, 3).y
			var at := f.position + Vector2(f.size.x / 2 - ww / 2 - 14, 12)
			draw_rect(Rect2(at, Vector2(ww + 34, hh + 14)), Color(0, 0, 0, 0.72))
			draw_multiline_string(Kit.pc, at + Vector2(14, 32), said, HORIZONTAL_ALIGNMENT_CENTER, ww + 6, px, 3, Color("ffe8a8"))
		if not coins.is_empty(): middle(f.position + Vector2(f.size.x / 2, f.size.y - 14), "RENT: %d to go, %d seconds" % [coins.size(), ceili(due)], 26, Color("f0c840"), Kit.pc)
		if ouch > 0.0: draw_rect(f, Color(0.9, 0.1, 0.1, ouch * 0.35), false, 10)
		# if she's got the line, there isn't much to see
		if off > 0.0:
			draw_rect(f, Color(0.04, 0.05, 0.09, 0.55))
			middle(f.get_center() + Vector2(0, -20), "NO CARRIER", 60, Color("ff9a8a"), Kit.pc)
			middle(f.get_center() + Vector2(0, 26), "They're doing it without him.", 27, Color("f0ece0"), Kit.pc)
			bar(f.get_center() + Vector2(-140, 46), 280, 1.0 - off / off_most, Color("ff9a8a"))
		for q: Rect2 in [Rect2(s.position, Vector2(s.size.x, f.position.y - s.position.y)), Rect2(s.position.x, f.end.y, s.size.x, s.end.y - f.end.y), Rect2(s.position.x, f.position.y, f.position.x - s.position.x, f.size.y), Rect2(f.end.x, f.position.y, s.end.x - f.end.x, f.size.y)]:
			draw_rect(q, Color("1c1a22")) # nothing spills off the edge
		# the boss's name, and how it's doing
		text(s.position + Vector2(16, 30), raid.name + (" (Heroic)" if hard else ""), 27, Color("f0c860"), Kit.pc)
		var w := 400.0
		bar(Vector2(f.end.x - w, s.position.y + 16), w, life / full, Color("c8403a"))
		draw_rect(f, Color("5e5468"), false, 3)
		_side(s, f)
		_foot(s, f)
		if over_ != 0 and over_t > 1.2: middle(f.get_center() + Vector2(0, 200), "%s: back to the hall" % Controls.key("use"), 28, Color.WHITE, Kit.pc)

	func _side(s: Rect2, f: Rect2) -> void:
		var x := f.end.x + 14
		var w := s.end.x - x - 12
		var y := f.position.y + 8
		text(Vector2(x, y + 10), "KNIGHTS", 22, Color("f0c860"), Kit.pc)
		y += 22
		for m: Dictionary in mates:
			text(Vector2(x, y + 14), m.n, 19, Color("f0ece0") if m.hp > 0.0 else Color("8a5a5a"), Kit.pc)
			_hat(Vector2(s.end.x - 52, y + 6), m.hp / 100.0, Color("6ab0f0"), 76)
			y += 22
		y += 10
		draw_line(Vector2(x, y), Vector2(s.end.x - 12, y), Color("5e5468"), 2)
		var yy := f.end.y - 4
		for i in range(log_.size() - 1, -1, -1): # the newest at the bottom, for as far up as there's room
			var words: String = "%s: %s" % log_[i]
			var h := Kit.pc.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, w, 20, 4).y
			yy -= h + 5
			if yy < y + 6: break
			var c := Color("f0c860") if log_[i][0] == "Norbius_the_Tall" else Color("ff9a8a") if log_[i][0] == "SYSTEM" else Color("ffb8d0") if log_[i][0] == "BARB_55" else Color("c8d8e8")
			draw_multiline_string(Kit.pc, Vector2(x, yy + 16), words, HORIZONTAL_ALIGNMENT_LEFT, w, 20, 4, c)

	func _foot(s: Rect2, f: Rect2) -> void:
		var y := f.end.y + 10
		if ask > 0.0 or off > 0.0: # from the top of the stairs
			var r := Rect2(s.position.x + 8, y - 4, s.size.x - 16, 90)
			draw_rect(r, Color("4a2a3a"))
			draw_rect(r, Color("ff9aba") if fmod(t, 0.5) < 0.3 or off > 0.0 else Color("8a4a6a"), false, 3)
			text(r.position + Vector2(16, 28), "FROM THE STAIRS:" if ask > 0.0 else "UPSTAIRS, ON THE PHONE:", 21, Color("ffb8d0"), Kit.pc)
			text(r.position + Vector2(250, 28), her, 27, Color.WHITE, Kit.pc)
			if ask > 0.0:
				bar(r.position + Vector2(16, 52), 290, ask / ask_most, Color("ff9aba"))
				for i in 2:
					var b := _said_button(i)
					draw_rect(b, Color("6a3a52"))
					draw_rect(b, Color("ffb8d0"), false, 2)
					middle(b.get_center() + Vector2(0, 8), "%s: %s" % [Controls.key(["lecture", "photo"][i]), [("\"ONE MINUTE!\" (%d left)" % (3 - shouts)) if shouts < 3 else "(she's not having it)", "Let her have it (quicker)"][i]], 23, Color.WHITE, Kit.pc)
			return
		text(Vector2(s.position.x + 16, y + 22), "HIM", 22, Color("5ad87a"), Kit.pc)
		bar(Vector2(s.position.x + 100, y + 7), 230, hp / most, Color("5ad87a"))
		text(Vector2(s.position.x + 346, y + 22), "LIVES: %d" % (3 - falls), 22, Color("f0ece0"), Kit.pc)
		text(Vector2(s.position.x + 16, y + 51), "SPEECH", 22, Color("f0c860"), Kit.pc)
		bar(Vector2(s.position.x + 100, y + 36), 230, speech, Color("f0c860"))
		var can := "%s: MOVE!" % Controls.key("use") if not _slow().is_empty() else "%s: GIVE THE SPEECH" % Controls.key("use") if speech >= 1.0 else "Stand near it, and he'll do the rest"
		text(Vector2(s.position.x + 346, y + 51), can, 25, Color("ff8a7a") if not _slow().is_empty() else Color("f0c860") if speech >= 1.0 else Color("a89fb4"), Kit.pc)
		text(Vector2(s.position.x + 16, y + 80), raid.tip if clock < 14.0 else "%s moves him   %s: retreat" % [Controls.key("move"), Controls.key("back")], 22, Color("ffe8a8") if clock < 14.0 else Color("8a8294"), Kit.pc)


# ================================================================ the test

## For tests/minis.tscn: --only=realm:hall,realm:guild,realm:gear,realm:mom,realm:raid0,realm:phone,realm:off
static func play(w: String) -> Mini:
	G.extra.erase("realm")
	box().merge({"met": 1, "mom": 1, "due": 1, "spirits": 7, "drama": 6, "down": {"gate": 2, "lint": 1, "lord": 1, "lag": 1}, "got": ["rail", "sock", "crown", "robe", "modem"], "worn": {"hand": "rail", "head": "modem"}}, true)
	if w in ["hall", "guild", "gear", "mom"]:
		var h := Hall.new({})
		h.ready.connect(func() -> void:
			h.app = maxi(0, ["hall", "guild", "gear"].find(w))
			if w == "mom":
				h.scene = MOTHER
				h.upto = 9)
		return h
	var n := int(w.right(1)) if w.begins_with("raid") else 0
	var m := Raid.new({"raid": n, "heroic": false})
	m.ready.connect(func() -> void:
		m.robot = true
		for i in 60 * 11:
			m._think()
			m.step(1.0 / 30)
		m.robot = false
		m.t = 2.0
		m.move_n = [0, 3, 0, 2, 0][n]
		m._move()
		m._move()
		m.step(0.6)
		m.ask = 4.0 if w == "phone" else 0.0
		m.her = ASKS[0]
		m.off = 0.0
		if w == "off": m._drop(true))
	return m


static func robot(g: Game) -> void:
	G.extra.erase("realm")
	for d: Array in DRAMAS:
		if d[2].size() != 3 or not d[2].any(func(a: Array) -> bool: return int(a[2]) > 0): push_error("ROBOT FAILED: no right answer for " + d[1])
	for k: String in LOOKS:
		for r: String in LOOKS[k]:
			if r.length() != LOOKS[k][0].length(): push_error("ROBOT FAILED: a crooked picture: %s, %s" % [k, r])
	for r: Dictionary in RAIDS:
		if pic(r.id, r.col) == null or not GEAR.has(r.loot[0]) or not GEAR.has(r.loot[1]): push_error("ROBOT FAILED: nothing to look at, or nothing to win: " + r.id)
	# every one of them, plain and heroic, by somebody sensible: mostly won, and never endless
	var was := Settings.level
	for q: Array in [[0, false], [1, false], [2, false], [3, false], [1, true], [3, true]]:
		Settings.level = q[0]
		var hard: bool = q[1]
		for i in RAIDS.size():
			var won := 0
			var long := 0.0
			var fell := 0
			for n in 3:
				var m := Raid.new({"raid": i, "heroic": hard})
				m.robot = true
				m.begin()
				var c := 0
				while m.over_ == 0 and c < 9000:
					c += 1
					if c % 4 == 0: m._think()
					m.step(1.0 / 30)
				if m.over_ == 1: won += 1
				fell += m.falls
				long = maxf(long, m.clock)
				if m.over_ == 0: push_error("ROBOT FAILED: it never ends: " + raid_name(i))
				m.free()
			print("REALM level %d %s%s: won %d of 3, %d falls, longest %d seconds" % [q[0], raid_name(i), " heroic" if hard else "", won, fell, long])
			if won < (0 if q[0] == 3 else 1 if hard or q[0] == 2 else 2): push_error("ROBOT FAILED: too hard: " + raid_name(i))
	Settings.level = was
	# and through the hall, all the way to the end
	g.lock()
	var h := Hall.new({})
	g.ui.over.add_child(h)
	await g.get_tree().process_frame
	while not h.scene.is_empty(): h._on()
	for hard: bool in [false, true]:
		for i in RAIDS.size():
			if not hard and far() != i + 1: push_error("ROBOT FAILED: %d open, not %d" % [far(), i + 1])
			h.heroic = hard
			h._won(i)
			while not h.scene.is_empty(): h._on()
			box()["due"] = 1
			h.app = 1
			h.row = randi() % 3
			h._press()
			h.reply = ""
			h.app = 2
			h.row = got().size() - 1
			h._press()
			h._press()
			h.app = 0
	if got().size() != GEAR.size() or not box().has("mom"): push_error("ROBOT FAILED: %d things won" % got().size())
	for id: String in MEDALS:
		if not medal(id): push_error("ROBOT FAILED: no medal: " + id)
	h.queue_free()
	g.loose()
	print("REALM done, ", got().size(), " things, spirits ", spirits())


static func raid_name(i: int) -> String:
	return RAIDS[i].name
