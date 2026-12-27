class_name Neighborhood
extends RefCounted
## Norb's own end of town: Butter, Syrup and Waffle Street, and Maple and Gravy west of his house. The back yards, the one maple on
## Maple Street with a treehouse in it, the people who've known him since he was small, and what's said behind the doors.
## The streets and the lots are in streets.gd, and everything here is measured from there.
##
## There's a club up the tree. He founded it. There's a chalk hat on each of the five streets with one word of the password by it,
## and they go from the top street to the bottom one. SPOILERS: docs/spoilers/neighborhood-SPOILERS.md
##
## Extras.box("nb"): m_<street> (he's got that word), up (he's been let in), t_<who> and a_<who> (how much they've said), d_<lot>

const OUT := Streets.STAGE > 0
const HATS := [["clubhat", "The Founder's Hat", "It's a newspaper. I folded it when I was seven. The headline's \"NOTHING HAPPENS\". They were covering.", "won"]] if OUT else []
const UPTHERE := "Somebody Up There"
const NAMES := {UPTHERE: "ffb060", "Mrs. Pruitt": "c8b8f0", "Craig From School": "a8d0e8", "Jogging Janice": "ff9ab0", "The Paper Kid": "ffe07a", "Man With A Leash": "b8d8a0"}
const LOOKS := {
	"Mrs. Pruitt": {"skin": "ecc4a8", "hair": "e0dcd8", "hair_style": "bun", "dress": "7a6aa8", "pat": 15, "glasses": "5a4a8a", "tall": 0.9},
	"Craig From School": {"skin": "d8a488", "hair": "5e3c26", "hair_style": "short", "top": "5a8aa8", "tie": "a84a3a", "legs": "4a4a52", "belly": 0.35, "tall": 1.02},
	"Jogging Janice": {"skin": "b87c58", "hair": "1e181a", "hair_style": "updo", "top": "e85a7a", "legs": "3a3a5a", "shorts": true, "shoes": "f0ece0", "tall": 0.98},
	"The Paper Kid": {"skin": "e8bc9c", "hair": "b8501e", "hair_style": "curl", "top": "e8c040", "legs": "4a5a8a", "shorts": true, "hat": "cap", "hat_c": "a83a2e", "tall": 0.68},
	"Man With A Leash": {"skin": "8a5a40", "hair": "b8b4ac", "hair_style": "tufts", "beard": "tache", "top": "6a8a5a", "legs": "5a5248", "belly": 0.4, "tall": 0.99}}
const FACTS := [
	"A maple's leaves are always red. It's the GREEN that goes away. They've been hiding it all year.",
	"The first password was \"halt\". The answer was a spear.",
	"A house has about sixty doors in it, if you include the cabinets. I've only got a KEY for one.",
	["@Craig From School", "They say school's the best days of your life, Craig. They say that while you're still IN it. It's a threat."],
	["@Man With A Leash", "A dog can hear a potato chip through three walls. So he heard you. He chose."],
	["@Jogging Janice", "Nobody jogged before 1960. If you were running, people wanted to know from what."],
]

## The street, the word, and where the hat's drawn: [x, z].
const CHALK := {"u": ["MOM", -104.0, -41.3], "y": ["SAYS", 45.0, -12.8], "w": ["FIVE", -47.6, 8.8], "m": ["MORE", -127.0, 43.2], "g": ["MINUTES", -79.0, 47.4]}

const ROUNDS := {
	"The Paper Kid": {"speed": 1.7, "wait": 1.6, "at": [[-40.0, -46.7], [-6.4, -46.7], [-6.4, -12.9], [-34.0, -12.9], [-62.9, -12.9], [-62.9, -46.7]]},
	"Jogging Janice": {"speed": 2.3, "wait": 0.6, "at": [[-30.0, 37.3], [-62.9, 37.3], [-62.9, 15.1], [-30.0, 15.1], [-6.4, 15.1], [-6.4, 37.3]]},
	"Man With A Leash": {"speed": 0.9, "wait": 3.4, "at": [[-20.0, 65.3], [-36.0, 65.3], [-54.0, 65.3], [-54.0, 71.1], [-20.0, 71.1]]},
}
const STAY := {"Mrs. Pruitt": [-30.6, 35.4, 20.0], "Craig From School": [-93.4, 35.4, -15.0]}
const PASSING := {
	"The Paper Kid": ["Paper!", "It's yesterday's. It's still good.", "Thirty one to go.", "Watch the gnome! ...Too late.", "I got one ON the mat today.", "If it's in the bush, it's still delivered."],
	"Jogging Janice": ["Last lap!", "Can't stop!", "This is the last one!"],
	"Man With A Leash": ["Heel.", "He's just up ahead.", "Good boy. Wherever you are.", "He'd like you.", "Drop it. ...I said that to the wind.", "He always did love this corner."],
	"Mrs. Pruitt": ["Stand up straight, Norbert.", "Is that a new hat?", "Shoelaces, Norbert.", "I can still name everybody on this street. And their mittens.", "Walk on the inside, dear."],
	"Craig From School": ["Hey! Norb! Basement Norb!", "Is it Saturday? It isn't Saturday.", "I've got a flashlight on me. In case.", "I thought about calling out, and then I did.", "Tell your mom hi. Tell her it's Craig. She'll know. Will she know?"],
}
const SAYS := {
	"Mrs. Pruitt": [
		[["Mrs. Pruitt", "Norbert. I had you in kindergarten."], ["Norb", "I remember, Mrs. Pruitt."], ["Mrs. Pruitt", "You asked who was watching the class pet. I said you were. You said, \"And who's watching ME?\""], ["Norb", "You never answered."]],
		[["Mrs. Pruitt", "You wouldn't nap. Twenty two children asleep, and one sitting up with a clipboard."], ["Norb", "Somebody had to."]],
		[["Mrs. Pruitt", "I kept your drawing. \"My Family And The Van Outside.\""], ["Norb", "Did you ever find out about the van?"], ["Mrs. Pruitt", "It was the milkman, dear."], ["Norb", "That's what it SAID on it."]],
		[["Mrs. Pruitt", "That's my old maple, down there. The children say it's got a club in it."], ["Norb", "I know. I STARTED it."], ["Mrs. Pruitt", "Then you'll know the password."], ["Norb", "...It's been a while."]],
		[["Mrs. Pruitt", "Say hello to your mother. And button that coat."]]],
	"Craig From School": [
		[["Craig From School", "Norb! We were lab partners. You set fire to the sink."], ["Norb", "It was already on fire. I just NOTICED it."]],
		[["Craig From School", "I've got a mortgage now. And a gutter guy."], ["Norb", "You've got a guy for gutters?"], ["Craig From School", "You've got to, with gutters."], ["Norb", "What do they know, Craig?"]],
		[["Craig From School", "You still in your mom's basement?"], ["Norb", "It's a headquarters."], ["Craig From School", "Is it warm?"], ["Norb", "It's by the boiler."], ["Craig From School", "...Man."]],
		[["Craig From School", "I never got into that club of yours. I stood under that tree for an hour."], ["Norb", "Did you say the password?"], ["Craig From School", "I said \"please\"."], ["Norb", "...That would've been a good one."]],
		[["Craig From School", "If you ever need somebody to hold a flashlight. I'm just saying. I'm free most of... all of it."]]],
	"Jogging Janice": [
		[["Jogging Janice", "Can't stop! Last lap!"], ["Norb", "You've stopped."], ["Jogging Janice", "I'm jogging on the INSIDE!"]],
		[["Norb", "How many laps is it?"], ["Jogging Janice", "One! It's always just one more!"], ["Norb", "That's how they GOT me. With tenders."]],
		[["Norb", "What are you running from?"], ["Jogging Janice", "My forties!"], ["Norb", "Are they gaining?"], ["Jogging Janice", "I'm fifty two! I've LAPPED them!"]],
		[["Jogging Janice", "There's a chalk hat on Waffle Street! I jump over it! Every lap!"], ["Norb", "What does it say?"], ["Jogging Janice", "I don't know! I'm always in the AIR!"]],
		[["Jogging Janice", "This is it! Last one! See you in nine minutes!"]]],
	"The Paper Kid": [
		[["The Paper Kid", "Paper, mister?"], ["Norb", "What's the news?"], ["The Paper Kid", "I just throw it."]],
		[["Norb", "I had this route. For a day."], ["The Paper Kid", "You're HIM? They still talk about you. You read everybody theirs. Through the mail slot."], ["Norb", "They needed to know."]],
		[["The Paper Kid", "You've got to watch number four. He throws it back."], ["Norb", "Every day?"], ["The Paper Kid", "We've got a real good rally going."]],
		[["The Paper Kid", "Some kid's drawn hats on the sidewalk. One on every street. They've got words by them."], ["Norb", "What words?"], ["The Paper Kid", "I'm in a hurry, mister. I read headlines."]],
		[["The Paper Kid", "Thirty one houses. Forty papers. I don't ask."]]],
	"Man With A Leash": [
		[["Norb", "There's nothing on the end of that."], ["Man With A Leash", "He's gone on ahead."], ["Norb", "How far?"], ["Man With A Leash", "It's a long leash. It WAS a long leash."]],
		[["Norb", "What's he called?"], ["Man With A Leash", "Stay."], ["Norb", "...So when you call him."], ["Man With A Leash", "I see it now. I didn't see it then."]],
		[["Man With A Leash", "He's not lost. He sends cards."], ["Norb", "Who writes them?"], ["Man With A Leash", "It's paw prints. I don't pry."]],
		[["Norb", "So why do you still walk him?"], ["Man With A Leash", "Well. The doctor says it's good for one of us."]],
		[["Man With A Leash", "If you see him, tell him it's bath day. That's why he left, but tell him."]]],
}
const AFTER := {
	"Mrs. Pruitt": [
		[["Norb", "I got IN, Mrs. Pruitt. They let me in."], ["Mrs. Pruitt", "To your own club."], ["Norb", "They've still got my chart up."], ["Mrs. Pruitt", "Well, of course they have. It's a very good chart. I gave it a star."]],
		[["Mrs. Pruitt", "A founder. In my class. Stand up straight, then."]]],
	"Craig From School": [
		[["Craig From School", "Is that the hat? From the club? You got in?"], ["Norb", "You're on the list, Craig."], ["Craig From School", "I'm on the... who put me on the list?"], ["Norb", "Me. Just now. I had a pen."]],
		[["Craig From School", "I told my gutter guy I'm in a club. He wants in."]]],
}

## Behind the doors, by lot. They all know who he is.
const HEARD := {
	"u1": ["\"It's Norbert. From Maple Street.\" \"What does he want?\" \"He's just LOOKING at things.\"", "\"Don't stand at the curtain, Russ. He'll see the curtain.\"", "\"He's writing something down.\" \"Is it about us?\" \"...I HOPE so.\""],
	"u3": ["\"I said I'd fix it, and I'm fixing it.\" *a long crash* \"I'm fixing two of them.\"", "\"Where does this piece go?\" \"Which piece?\" \"The piece it needs.\""],
	"u4": ["\"And up, two, three. And down, two, three.\" \"I'm on the couch, Yvonne.\" \"I can tell.\"", "\"Feel the burn!\" \"That's the oven.\""],
	"u5": ["*thump* \"That's the paper.\" *thump* \"That's me throwing it BACK.\"", "\"Forty one, thirty eight. I'm winning.\""],
	"u7": ["\"We're not in.\" \"Don't SAY it, Roy.\"", "\"If it's Norbert, tell him the lights in the sky were our barbecue.\"", "\"...It was a big barbecue.\""],
	"u8": ["*a kazoo, played with great feeling*", "\"That's Beethoven.\" \"It's a kazoo, Elliott.\" \"He'd have WANTED one.\""],
	"u9": ["\"Seven across. \"Man who won't leave basement\". Four letters.\"", "\"It's a hobby, he says. He's got four thousand of them, he says. In MY bathtub.\""],
	"y1": ["\"Did you wind the clock?\" \"It's electric.\" \"Did you wind it anyway?\"", "\"It's five o'clock somewhere.\" \"It's five o'clock HERE, Irving.\" \"...Then it's true.\""],
	"y2": ["\"One lump or two?\" \"I'm the plumber.\"", "\"It's coming up through the sink again.\" \"What is?\" \"NEXT DOOR.\""],
	"y4": ["\"How do I get down?\" \"How did you get up?\" \"I was younger.\"", "\"I can see the bowling from here.\" \"Come down, Percy.\" \"Somebody got a spare.\""],
	"y5": ["\"I'm thinking of an animal.\" \"Is it an otter?\" \"...How do you always DO that?\"", "\"I'm thinking of another one.\" \"Is it the same otter?\""],
	"y6": ["\"Smile! ...Okay. One where nobody's crying.\"", "\"Everybody say cheese.\" \"Dad's allergic.\" \"Everybody say ham.\""],
	"y8": ["\"It's a very nice sweater, Grandma.\" \"It's got three arms.\" \"It's a very GENEROUS sweater.\"", "\"Try it on.\" \"I'm IN it.\" \"Then who's that?\""],
	"y9": ["\"We could move.\" \"We could.\" \"...We could move the couch.\"", "\"It looked better over there.\" \"It's BEEN over there.\""],
	"y10": ["\"I heard something in the woods.\" \"What did it say?\" \"It said 'hon, have you seen my rake'.\"", "\"This is the last house before the trees. We get everything first.\""],
	"w1": ["\"Butter, or syrup?\" \"That's where we USED to live.\"", "\"It's all squares, Diane. The whole street. I'm telling you. From above.\""],
	"w2": ["*a vacuum cleaner* \"I SAID, HE'S AT THE DOOR.\" *it stops* \"WHO'S AT THE...\"", "\"HE CAN PROBABLY HEAR US.\" \"WHAT?\""],
	"w3": ["\"Once upon a time there was a princess.\" \"Was she armed?\" \"...Once upon a time there was an ARMED princess.\"", "\"And they all lived.\" \"Happily?\" \"They all lived. Go to sleep.\""],
	"w5": ["\"That's not a mouse, that's a slipper.\" \"It's moving.\" \"...It's a slipper with a mouse in it.\"", "\"He's kind of cute.\" \"He's wearing it, Claudia. He's WEARING it.\""],
	"w7": ["\"There goes Janice.\" \"That's twelve.\" \"There goes Janice.\" \"That's thirteen.\"", "\"She waved!\" \"She waves every time.\" \"She waved different.\""],
	"m2": ["\"It's not a drum kit. It's a table, with ambitions.\"", "*drums* \"...I liked it better as a table.\""],
	"m3": ["\"He's out there again.\" \"Who?\" \"Craig. He's just standing on the lawn.\"", "\"Let him, Mom. It's his only time.\""],
	"m4": ["\"I know it's here. I put it somewhere safe.\" \"Where's safe?\" \"...I've put that somewhere safe too.\"", "\"Found it!\" \"Found what?\" \"I don't know! But I've FOUND it!\""],
	"m6": ["\"Class, eyes front.\" *a parrot* \"EYES FRONT.\"", "*a parrot* \"NORBERT. PUT THAT DOWN.\""],
	"g1": ["\"And it's a beautiful throw!\" *smash* \"...And that was Mother's.\"", "\"We'll glue it.\" \"We glued it LAST time.\" \"Then it knows what to do.\""],
	"g3": ["\"How do you spell 'sincerely'?\" \"Who's it to?\" \"The gas company.\" \"Then you don't.\"", "\"Dear Sirs. No. Dear SIR. There can't be two of them.\""],
	"g4": ["\"Did somebody draw a hat on our patio?\" \"It's a nice hat.\" \"I didn't say it wasn't a nice hat.\"", "\"It's under the awning. The rain never gets it.\" \"I've stopped sweeping there. It'd be rude.\""],
	"g5": ["\"He's home from the moon at last, folks, and his first words are...\" *click* \"I wanted to HEAR that.\"", "\"There's nothing on.\" \"There's SEVEN channels.\" \"There's nothing on seven times.\""],
	"g7": ["\"Is it the Comet I can smell?\" \"It's always the Comet.\" \"I'm not hungry.\" \"...I'm getting my coat.\"", "\"Two breakfasts?\" \"One's for the walk back.\""],
}
const NIGHTS := ["*snoring* \"...put it on the BLUE shelf...\" *snoring*", "\"What was that?\" \"It's Norbert.\" \"Oh. Good.\"", "*a TV, very low. somebody's laughing at it, very low.*", "\"It's got to be the hat. Who'd wear that hat at night?\""]

## What's in the back yards: what it's called, and what he says, a bit at a time.
const YARDS := {
	"nb_tent": ["A tent", ["Somebody's camping. Four yards from their own bed. That's the best kind.", "There's a flashlight on in there. And a sandwich. I'm not going to TELL anybody."]],
	"nb_train": ["A very small railroad", ["It goes out, and it comes back. Nobody gets on. Nobody gets off.", "It's got a station. \"WAFFLE STREET, NORTH.\" There's a man waiting. He's been waiting since they GLUED him."]],
	"nb_bees": ["Beehives", ["\"PLEASE KNOCK.\" On a BEEHIVE. ...I'm not going to.", "Sixty thousand of them, and they've all got a job. And they all know what it is."]],
	"nb_canoe": ["A canoe, upside down", ["It's upside down. So whatever's inside stays dry. And doesn't get out.", "It's called \"DRY RUN\". It's never been in the water. It's never been in the WAY of any."]],
	"nb_golf": ["A golf hole", ["One hole. With a windmill. I'd have started with the HOLE too.", "\"PAR 9.\" It's six feet. So something happens in the middle."]],
	"nb_fire": ["A fire pit", ["Four stumps, and one's got a cushion. So that's who's in charge.", "There's a marshmallow on a stick. Somebody LEFT it. I don't know what could make a person do that."]],
	"nb_topiary": ["A hedge. It's a hat", ["Somebody's cut a hedge into a fedora. I don't know who you are. But I know who you are.", "It needs a trim. Along the brim. ...I'm not going to touch it. You don't touch a man's hat."]],
	"nb_drums": ["A drum kit", ["\"BY REQUEST.\" It doesn't say who asked for it to be outside.", "I hit it. Once. ...Every curtain on the street moved."]],
	"nb_croquet": ["Croquet", ["Six little gates, and nothing's keeping anything in.", "There's a scorecard. \"GRANDMA 41. EVERYBODY ELSE.\" It just stops."]],
	"nb_pumpkin": ["A pumpkin", ["That's a big one. It's got its own blanket.", "There's a chart on a stick. \"HIM. DAY 90.\" They've stopped calling it a pumpkin."]],
	"nb_robot": ["A robot, out of boxes", ["He's cardboard. He's got a dial that goes from \"GOOD\" to \"BEDTIME\".", "Somebody's turned the dial. He's nearly at bedtime."]],
	"nb_cars": ["A race track", ["It's all chalk and toy cars. The bus is winning. The bus should NOT be winning.", "There's a pit stop. There's a very small man with a very small wrench."]],
}
const SMALL := [["bsc_line", {"n": 1}], ["bsc_veg", {"n": 1}], ["lawnchair", {}], ["bsc_pool", {}], ["birdbath", {}], ["bsc_line", {"n": 3}], ["gnome", {"c": "3a6ac8"}], ["bsc_veg", {"n": 4}], ["bbq", {}], ["lawnchair", {}]]
const FENCES := ["e8e4d8", "8a6a4a", "a8b8a0", "c8a878"]

static var _rest := 0.0
static var _in: Place
static var _doors := {}
static var _crown: MeshInstance3D # the leaves, which get out of the way like a roof does
static var _open := false


static func box() -> Dictionary: return Extras.box("nb")
static func num(k: String) -> int: return int(box().get(k, 0))
static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)
static func words() -> int: return CHALK.keys().filter(func(k: String) -> bool: return num("m_" + k) > 0).size()
static func left() -> Array: return [["The club up the maple", words() + mini(num("up"), 1), 6, "There's a chalk hat on every street west of the bowling. Butter, Syrup, Waffle, Maple, Gravy.", "There's one maple on Maple Street. It's west of home. There's somebody UP it."]] if OUT else []
## The middle of the trunk.
static func tree() -> Vector2: return Vector2(Streets.corner("m7")) + Vector2(7.0, 9.0)


# ================================================================ the yards

static func street(p: Place) -> void:
	var t := tree()
	p.ground(int(t.x) - 1, int(t.y) + 2, 2, 3, Color("b8a888"), 13)
	p.put("nb_maple", t.x, t.y, 0, {}, u("nb_maple", "The maple", "", {"reach": 2.6}))
	_crown = p.put("nb_crown", t.x, t.y, 0, {}, {"free": true}) as MeshInstance3D
	_open = false
	p.put("nb_rules", t.x + 3.0, t.y + 3.0, 0, {}, u("nb_rules", "The club rules", ["\"CLUB. PASSWORD ONLY. THE HATS KNOW IT. ONE ON EVERY STREET. READ THEM FROM THE TOP OF TOWN TO THE BOTTOM.\"", "\"NO TELLING. NO SHOES. BRING SNACKS.\" ...That's my spelling."]))
	for q: Array in [[-4.6, 2.4, 200.0], [4.6, 0.4, 250.0]]:
		if Biscuit._free(p, t.x + q[0], t.y + q[1], 0.7): p.put("bench", t.x + q[0], t.y + q[1], q[2])
	p.put("bsc_stone", CHALK.g[1], CHALK.g[2], 0, {"n": 0}, {"free": true, "s": 2.2})
	for k: String in CHALK:
		p.put("nb_chalk", CHALK[k][1], CHALK[k][2], 0, {"t": CHALK[k][0]}, {"id": "nb_chalk_" + k, "name": "A chalk hat", "reach": 1.1, "free": true, "y": 0.16 if k == "g" else 0.02})
	var i := 0
	for row: String in ["y", "w", "m", "g"]:
		for n in range(1, 11):
			var id := row + str(n)
			if not Streets.LOTS.has(id) or id == "m7" or not Streets.out(id): continue
			_yard(p, Streets.corner(id), id, i)
			i += 1


## One back yard. It's what's seen from the street behind, so none of it's tall.
static func _yard(p: Place, c: Vector2i, id: String, i: int) -> void:
	var kinds := YARDS.keys()
	var kind: String = kinds[i * 5 % kinds.size()]
	var flip := i % 2 == 1
	var said: Array = YARDS[kind][1].duplicate()
	if i >= kinds.size(): said.reverse()
	for by: float in [0.0, 0.8, -0.8, 1.6, -1.6, 2.4]:
		var at := Vector2(c.x + (9.8 if flip else 4.2) + by, c.y - 2.7)
		if _room(p, at, Vector2(1.5, 0.95)):
			p.put(kind, at.x, at.y, 0, {}, u("nb_y_" + id, YARDS[kind][0], said, {"reach": 1.9}))
			break
	var s: Array = SMALL[i * 3 % SMALL.size()]
	Biscuit._put(p, s[0], c.x + (3.6 if flip else 10.6), c.y - 2.7, 180 if s[0] == "lawnchair" else 0, s[1])
	if i % 3 == 2: return # not everybody's got a fence
	var a := [Vector2(c.x + 0.4, c.y - 4.4), Vector2(c.x + 13.6, c.y - 4.4)]
	var ok := ""
	for q: Array in _runs(): ok += "1" if _room(p, a[0] + q[0] + q[1] / 2, (q[1] as Vector2).abs() / 2 + Vector2(0.06, 0.06)) else "0"
	var f := p.put("nb_fence", a[0].x, a[0].y, 0, {"c": FENCES[i % 4], "ok": ok}, {"free": true})
	for j in 4:
		var q: Array = _runs()[j]
		var mid: Vector2 = a[0] + q[0] + q[1] / 2
		if ok[j] == "1": p.block(v(mid.x, 0, mid.y), v(maxf(q[1].x, 0.12), 0.8, maxf(q[1].y, 0.12)), 0.0, f)


## The four bits of a fence, from its north west corner: where each starts, and how far it goes. There's a way in at the middle.
static func _runs() -> Array:
	return [[Vector2(0, 0), Vector2(5.6, 0)], [Vector2(7.6, 0), Vector2(5.6, 0)], [Vector2(0, 0), Vector2(0, 3.0)], [Vector2(13.2, 0), Vector2(0, 3.0)]]


static func _room(p: Place, at: Vector2, half: Vector2) -> bool:
	var r := Rect2(at - half, half * 2)
	for h: Dictionary in p.houses.values():
		if Rect2(h.rect).grow(0.2).intersects(r): return false
	for j in range(floori(r.position.y), floori(r.end.y) + 1):
		for i in range(floori(r.position.x), floori(r.end.x) + 1):
			for b: Array in p.blocks.get(Vector2i(i, j), []):
				if (b[0] as Rect2).intersects(r): return false
	return true


# ================================================================ things, built

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("nb_"): return false
	var bark := Color("5e4636")
	var wood := Color("a8804e")
	var white := Color("ece6d8")
	var steel := Color("8a9298")
	m.size = v(2.4, 0.9, 1.4)
	match kind:
		"nb_maple":
			m.size = v(1.7, 5.0, 1.5)
			m.bar(v(0, 0, 0), v(0.1, 5.4, -0.1), 0.72, bark, 1, 0, 11, 0.46)
			for i in 7: m.bar(v(cos(i * 0.9) * 0.4, 0.42, sin(i * 0.9) * 0.4), v(cos(i * 0.9) * 1.15, 0.0, sin(i * 0.9) * 1.0), 0.24, bark, 1, 0, 6, 0.08)
			for q: Array in [[-2.3, 6.6, -0.4], [2.4, 6.4, -0.3], [0.3, 7.6, -0.6], [-1.0, 4.6, 0.9], [1.2, 4.5, 0.9]]: m.bar(v(0.05, 3.6 if q[1] < 5.0 else 4.8, 0), v(q[0], q[1], q[2]), 0.24, bark, 1, 0, 6, 0.1)
			# the clubhouse
			m.box(v(0, 3.7, 0.95), v(3.0, 0.12, 1.9), wood, 1)
			m.box(v(0, 4.42, 0.75), v(2.3, 1.35, 1.3), Color("b88a52"), 1)
			m.box(v(-0.5, 4.5, 1.42), v(0.62, 0.52, 0.05), white).box(v(-0.5, 4.5, 1.45), v(0.5, 0.4, 0.04), Color("ffd070"), 0, 0.75)
			m.box(v(0.62, 4.26, 1.42), v(0.6, 1.0, 0.05), Color("7a3b38"), 1).box(v(0.8, 4.26, 1.46), v(0.06, 0.06, 0.05), Color("e8c05a"), 0, 0.2)
			m.at(v(0, 5.1, 0.75), v(0, 0, 7)).box(v(0, 0.06, 0.1), v(2.8, 0.1, 1.9), Color("6a7a8a"), 8).at()
			for x: float in [-1.4, -0.7, 0.0, 1.4]: m.box(v(x, 4.0, 1.86), v(0.07, 0.6, 0.07), wood, 1)
			m.box(v(-0.7, 4.28, 1.86), v(1.5, 0.07, 0.05), wood, 1)
			m.box(v(-0.72, 3.98, 1.92), v(1.1, 0.34, 0.04), white, 1).say(v(-0.72, 3.98, 1.95), v(0, 0, 0), "CLUB", 0.3, Color("a83a2e"), "hand")
			m.bar(v(1.0, 5.1, 0.2), v(1.0, 6.0, 0.2), 0.03, steel, 0, 0, 5).box(v(1.28, 5.82, 0.2), v(0.55, 0.32, 0.02), Color("d84a3a"))
			m.bar(v(1.35, 3.7, 1.7), v(1.35, 3.0, 1.7), 0.035, Color("d8c89a"), 0, 0, 5) # the rope, rolled up out of reach
			m.cyl(v(1.35, 2.75, 1.7), 0.2, 0.2, 0.26, Color("d8c89a"), 0, 0, 9)
			m.bar(v(-1.9, 6.0, 0.6), v(-1.9, 1.2, 0.6), 0.045, Color("d8c89a"), 0, 0, 5)
			for i in 12: # a tire, so there's a hole in it
				var a := i * TAU / 12.0
				var b := (i + 1.15) * TAU / 12.0
				m.bar(v(-1.9 + sin(a) * 0.36, 0.82 + cos(a) * 0.36, 0.6), v(-1.9 + sin(b) * 0.36, 0.82 + cos(b) * 0.36, 0.6), 0.11, Color("3a383e"), 0, 0, 6)
		"nb_crown":
			m.size = v(0, 0, 0)
			var rng := RandomNumberGenerator.new()
			rng.seed = 7
			for q: Array in [[0, 8.6, -0.8, 2.6], [-2.6, 7.3, -0.6, 2.1], [2.7, 7.2, -0.5, 2.1], [-1.4, 9.6, -0.7, 1.9], [1.5, 9.5, -0.7, 1.9], [0, 10.5, -0.8, 1.5], [-3.7, 6.3, -0.3, 1.3], [3.8, 6.2, -0.3, 1.3], [0.2, 7.0, -2.0, 1.9], [-1.5, 7.2, 0.7, 1.3], [1.7, 7.4, 0.6, 1.4]]:
				var c := [Color("c8502e"), Color("d8682e"), Color("b84028"), Color("e08a3a")][rng.randi() % 4] as Color
				m.ball(v(q[0], q[1], q[2]), v(q[3], q[3] * 0.8, q[3]), c, 6, 0, 6, 11)
			for i in 9: m.ball(v(-2.6 + i * 0.65, 6.05 - sin(i / 8.0 * PI) * 0.45, 1.75), v(0.07, 0.09, 0.07), Color("ffd880"), 0, 1.0, 4, 6)
		"nb_rules":
			m.size = v(0.9, 1.1, 0.2)
			m.bar(v(0, 0, -0.04), v(0, 1.1, -0.04), 0.05, bark, 1, 0, 6).box(v(0, 0.86, 0), v(0.95, 0.56, 0.05), wood, 1).say(v(0, 0.86, 0.04), v(0, 0, 0), "PASSWORD\nONLY", 0.18, white, "hand")
		"nb_chalk":
			m.size = v(0, 0, 0)
			var c := Color("f4f0e4")
			m.swept(v(0, -0.004, 0.08), 1.7, 1.5)
			m.box(v(0, 0.01, 0.1), v(0.8, 0.012, 0.07), c, 0, 0.12).box(v(-0.24, 0.01, -0.1), v(0.06, 0.012, 0.36), c, 0, 0.12).box(v(0.24, 0.01, -0.1), v(0.06, 0.012, 0.36), c, 0, 0.12).box(v(0, 0.01, -0.28), v(0.5, 0.012, 0.06), c, 0, 0.12).box(v(0, 0.01, -0.02), v(0.46, 0.012, 0.09), Color("e88a7a"), 0, 0.12)
			m.say(v(0, 0.02, 0.32), v(-90, 0, 0), o.get("t", ""), 0.24, c, "hand")
		"nb_fence":
			m.size = v(0, 0, 0)
			var c := Color(o.get("c", "e8e4d8"))
			for j in 4:
				if (o.get("ok", "1111") as String)[j] != "1": continue
				var q: Array = _runs()[j]
				var a := v(q[0].x, 0, q[0].y)
				var b := a + v(q[1].x, 0, q[1].y)
				var n := maxi(2, roundi((b - a).length() / 1.4))
				for i in n + 1: m.box(a.lerp(b, i / float(n)) + v(0, 0.42, 0), v(0.1, 0.84, 0.1), c, 1)
				for y: float in [0.34, 0.66]: m.box((a + b) / 2 + v(0, y, 0), v(maxf(q[1].x, 0.05), 0.1, maxf(q[1].y, 0.05)), c.darkened(0.06), 1)
		"nb_tent":
			var c := Color("d8783a")
			for s: float in [-1.0, 1.0]: m.at(v(0, 0.56, s * 0.36), v(s * 34, 0, 0)).box(v(0, 0, 0), v(2.0, 1.25, 0.05), c if s > 0 else c.darkened(0.12), 16).at()
			m.box(v(1.0, 0.4, 0), v(0.03, 0.7, 0.6), Color("ffe0a0"), 0, 0.4).bar(v(-1.1, 1.06, 0), v(1.1, 1.06, 0), 0.03, steel, 0, 0, 5)
			for x: float in [1.15, 1.35]: m.box(v(x, 0.07, 0.45), v(0.13, 0.12, 0.28), Color("3a4a6a"))
		"nb_train":
			m.size = v(2.6, 0.4, 1.6)
			for i in 22:
				var a := i / 22.0 * TAU
				m.at(v(cos(a) * 1.15, 0.04, sin(a) * 0.65), v(0, -rad_to_deg(atan2(cos(a) * 0.65, -sin(a) * 1.15)), 0)).box(v(0, 0, 0), v(0.34, 0.03, 0.16), Color("5a4a3a")).box(v(0, 0.03, 0), v(0.36, 0.03, 0.03), steel).at()
			for i in 3: m.box(v(-0.45 + i * 0.4, 0.2, 0.65), v(0.34, 0.24 if i else 0.3, 0.2), [Color("b83a2e"), Color("3a6a8a"), Color("d8b040")][i])
			m.cyl(v(-0.55, 0.34, 0.65), 0.04, 0.06, 0.14, Color("26242a"), 0, 0, 7)
			m.box(v(0.1, 0.18, -0.1), v(0.6, 0.32, 0.34), Color("e0d0a8"), 8).box(v(0.1, 0.38, -0.1), v(0.76, 0.08, 0.48), Color("8a4a3a"), 8).ball(v(0.6, 0.16, 0.1), v(0.05, 0.12, 0.05), Color("4a4a5a"), 0, 0, 4, 6)
		"nb_bees":
			for x: float in [-0.6, 0.6]:
				for i in 3: m.box(v(x, 0.3 + i * 0.27, 0), v(0.72 - i * 0.04, 0.25, 0.62), [Color("f0ece0"), Color("e8c860"), Color("a8c8d8")][(i + int(x > 0)) % 3], 1)
				m.box(v(x, 1.06, 0), v(0.8, 0.07, 0.7), steel).box(v(x, 0.22, 0.32), v(0.4, 0.05, 0.03), Color("26242a"))
				for s: float in [-0.25, 0.25]: m.box(v(x + s, 0.09, 0), v(0.09, 0.18, 0.5), bark, 1)
			m.box(v(0, 0.55, 0.45), v(0.62, 0.3, 0.04), white).say(v(0, 0.55, 0.48), v(0, 0, 0), "PLEASE\nKNOCK", 0.11, Color("26242a")).bar(v(0, 0, 0.42), v(0, 0.5, 0.42), 0.03, bark, 1, 0, 5)
		"nb_canoe":
			m.size = v(3.0, 0.9, 0.9)
			for x: float in [-0.9, 0.9]:
				for s: float in [-0.35, 0.35]: m.bar(v(x, 0.5, 0), v(x, 0, s), 0.04, wood, 1, 0, 5)
			m.ball(v(0, 0.58, 0), v(1.5, 0.36, 0.44), Color("3a7a5a"), 1, 0, 6, 14).box(v(0, 0.92, 0), v(2.0, 0.04, 0.06), white).say(v(0, 0.66, 0.44), v(-14, 0, 0), "DRY RUN", 0.2, white)
		"nb_golf":
			m.size = v(3.0, 0.9, 1.1)
			m.box(v(0, 0.05, 0), v(3.0, 0.1, 1.0), Color("8a5a3a"), 1).box(v(0, 0.08, 0), v(2.84, 0.08, 0.84), Color("4a9a5a"), 12)
			m.cyl(v(0, 0.1, 0), 0.32, 0.22, 0.75, white, 8, 0, 9).cyl(v(0, 0.85, 0), 0.27, 0.02, 0.24, Color("b83a2e"), 0, 0, 9).box(v(0, 0.22, 0.27), v(0.2, 0.22, 0.12), Color("26242a"))
			for i in 4: m.at(v(0, 0.78, 0.3), v(0, 0, 20 + i * 90)).box(v(0.24, 0, 0), v(0.46, 0.1, 0.02), Color("d8b040")).at()
			m.cyl(v(1.15, 0.115, 0), 0.08, 0.08, 0.012, Color("1a1a1e"), 0, 0, 10).bar(v(1.15, 0.1, 0), v(1.15, 0.85, 0), 0.015, white, 0, 0, 4).box(v(1.3, 0.76, 0), v(0.28, 0.17, 0.02), Color("d84a3a")).ball(v(-1.1, 0.16, 0.1), v(0.05, 0.05, 0.05), white, 0, 0, 4, 6)
		"nb_fire":
			m.size = v(2.2, 0.5, 1.7)
			for i in 11: m.ball(v(cos(i * TAU / 11) * 0.46, 0.1, sin(i * TAU / 11) * 0.46), v(0.15, 0.13, 0.15), Color("8a8680").darkened((i % 3) * 0.08), 0, 0, 4, 6)
			for i in 3: m.bar(v(cos(i * 2.1) * 0.3, 0.06, sin(i * 2.1) * 0.3), v(-cos(i * 2.1) * 0.1, 0.32, -sin(i * 2.1) * 0.1), 0.06, Color("3a2c24"), 1, 0, 6)
			m.ball(v(0, 0.1, 0), v(0.2, 0.07, 0.2), Color("ff8a3a"), 0, 0.8, 4, 8)
			for q: Array in [[-0.95, 0.35], [-0.5, -0.65], [0.55, -0.65], [0.95, 0.35]]: m.cyl(v(q[0], 0, q[1]), 0.2, 0.19, 0.36, bark, 1, 0, 10).cyl(v(q[0], 0.36, q[1]), 0.18, 0.18, 0.02, Color("c8a878"), 0, 0, 10)
			m.box(v(0.95, 0.42, 0.35), v(0.34, 0.09, 0.34), Color("b83a5a"))
		"nb_topiary":
			m.size = v(1.8, 1.1, 1.8)
			var g := Color("4c6a38")
			m.cyl(v(0, 0.24, 0), 0.95, 0.98, 0.16, g, 6, 0, 18).cyl(v(0, 0.4, 0), 0.56, 0.48, 0.66, g.lightened(0.05), 6, 0, 16).cyl(v(0, 0.42, 0), 0.585, 0.575, 0.16, Color("7a3b58"), 6, 0, 16).cyl(v(0, 0, 0), 0.14, 0.14, 0.26, bark, 1, 0, 7)
		"nb_drums":
			m.at(v(0, 0.42, 0), v(90, 0, 0)).cyl(v(0, -0.25, 0), 0.42, 0.42, 0.5, Color("a82e3a"), 0, 0.05, 16).cyl(v(0, 0.25, 0), 0.4, 0.4, 0.02, white, 0, 0, 16).at()
			m.say(v(0, 0.42, 0.29), v(0, 0, 0), "BY\nREQUEST", 0.15, Color("26242a"))
			for x: float in [-0.75, 0.75]: m.cyl(v(x, 0.45, 0.05), 0.25, 0.25, 0.26, Color("a82e3a"), 0, 0.05, 12).cyl(v(x, 0.71, 0.05), 0.24, 0.24, 0.02, white, 0, 0, 12).bar(v(x, 0, 0.05), v(x, 0.45, 0.05), 0.03, steel, 0, 0, 5)
			for x: float in [-1.05, 1.0]: m.bar(v(x, 0, -0.3), v(x, 1.05, -0.3), 0.02, steel, 0, 0, 4).at(v(x, 1.06, -0.3), v(14, 0, 8)).cyl(v(0, 0, 0), 0.32, 0.28, 0.03, Color("e0b84a"), 0, 0.1, 14).at()
			m.cyl(v(0, 0, -0.55), 0.18, 0.2, 0.46, Color("26242a"), 0, 0, 10)
		"nb_croquet":
			m.size = v(2.6, 0.3, 1.6)
			for i in 6:
				var x := -1.1 + i * 0.44
				var z := 0.4 if i % 2 else -0.4
				for s: float in [-0.12, 0.12]: m.bar(v(x + s, 0, z), v(x + s, 0.3, z), 0.018, white, 0, 0, 4)
				m.bar(v(x - 0.12, 0.3, z), v(x + 0.12, 0.3, z), 0.018, white, 0, 0, 4)
			for i in 4: m.ball(v(-0.9 + i * 0.55, 0.08, sin(i * 2.0) * 0.5), v(0.085, 0.085, 0.085), [Color("d84a3a"), Color("3a6ac8"), Color("e8c040"), Color("26242a")][i], 0, 0, 5, 8)
			m.bar(v(0.7, 0.06, 0.7), v(1.2, 0.06, 0.1), 0.025, wood, 1, 0, 5).at(v(0.7, 0.08, 0.7), v(0, 50, 0)).box(v(0, 0, 0), v(0.14, 0.14, 0.34), wood, 1).at()
		"nb_pumpkin":
			m.size = v(1.6, 1.0, 1.4)
			for i in 8: m.ball(v(cos(i * TAU / 8) * 0.34, 0.44, sin(i * TAU / 8) * 0.3), v(0.4, 0.46, 0.4), Color("d8782a").darkened((i % 2) * 0.08), 0, 0, 6, 9)
			m.bar(v(0, 0.8, 0), v(0.1, 1.05, 0), 0.08, Color("5a7a3a"), 0, 0, 6, 0.05).box(v(0, 0.03, 0), v(1.7, 0.05, 1.4), Color("6a8ab8"), 16)
			m.bar(v(0.95, 0, 0.4), v(0.95, 0.7, 0.4), 0.025, wood, 1, 0, 5).box(v(0.95, 0.72, 0.43), v(0.5, 0.34, 0.03), white).say(v(0.95, 0.72, 0.46), v(0, 0, 0), "HIM\nDAY 90", 0.13, Color("26242a"), "hand")
		"nb_robot":
			m.size = v(1.0, 1.1, 0.7)
			var c := Color("b89468")
			for x: float in [-0.18, 0.18]: m.box(v(x, 0.16, 0), v(0.2, 0.32, 0.24), c, 1)
			m.box(v(0, 0.56, 0), v(0.7, 0.5, 0.44), c.lightened(0.06)).box(v(0, 0.97, 0), v(0.44, 0.32, 0.34), c.lightened(0.1)).cyl(v(0.12, 0.6, 0.2), 0.09, 0.09, 0.05, Color("e8e4d8"), 0, 0, 10)
			for x: float in [-0.1, 0.1]: m.cyl(v(x, 0.98, 0.16), 0.06, 0.06, 0.04, Color("5ad0e8"), 0, 0.4, 8)
			for s: float in [-1.0, 1.0]: m.bar(v(s * 0.36, 0.7, 0), v(s * 0.6, 0.42, 0.12), 0.07, steel, 0, 0, 7)
			m.bar(v(0, 1.12, 0), v(0.06, 1.3, 0), 0.015, steel, 0, 0, 4).say(v(-0.14, 0.62, 0.225), v(0, 0, 0), "GOOD", 0.1, Color("26242a"), "hand")
		"nb_cars":
			m.size = v(0, 0, 0)
			for i in 20:
				var a := i / 20.0 * TAU
				for r: float in [0.72, 1.0]: m.at(v(cos(a) * 1.3 * r, 0.015, sin(a) * 0.8 * r), v(0, -rad_to_deg(atan2(cos(a) * 0.8, -sin(a) * 1.3)), 0)).box(v(0, 0, 0), v(0.3, 0.01, 0.04), white).at()
			for i in 4:
				var a := i * 0.5 + 0.7
				m.at(v(cos(a) * 1.12, 0.09, sin(a) * 0.69), v(0, -rad_to_deg(atan2(cos(a) * 0.8, -sin(a) * 1.3)), 0)).box(v(0, 0, 0), v(0.24 if i < 3 else 0.4, 0.1 if i < 3 else 0.2, 0.13), [Color("d84a3a"), Color("3a6ac8"), Color("4a9a5a"), Color("e8b83a")][i]).at()
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "clubhat": return false
	var paper := Color("e4dfd0")
	m.cyl(v(0, y - 0.01, 0), 0.27, 0.25, 0.03, paper, 0, 0, 8).cyl(v(0, y, 0), 0.165, 0.13, 0.15, paper.lightened(0.04), 0, 0, 7)
	for i in 5: m.box(v(0, y + 0.03 + i * 0.022, 0.158 - i * 0.004), v(0.17 if i else 0.2, 0.012 if i else 0.02, 0.012), Color("4a4848"))
	m.at(v(0.15, y + 0.12, 0.0), v(0, 0, -20)).box(v(0, 0, 0), v(0.015, 0.16, 0.05), Color("c8502e")).at()
	return true


# ================================================================ the neighbors

static func people(p: Place) -> void:
	if p.key != "pudding" or not OUT: return
	if not Biscuit._out(Game.me):
		for who: String in LOOKS: p.drop(who)
		return
	for who: String in STAY:
		if p.folk.has(who): continue
		p.person(who, STAY[who][0], STAY[who][1], STAY[who][2])
	for who: String in ROUNDS:
		if p.folk.has(who): continue
		var from: Array = ROUNDS[who].at[0]
		var a := Biscuit.Amble.new()
		a.p = p.person(who, from[0], from[1], 90.0)
		a.round = ROUNDS[who]
		a.p.add_child(a)


static func hello(s: Story, who: String) -> bool:
	if not SAYS.has(who): return false
	var g := s.g
	var p: Person = g.place.folk.get(who)
	if p:
		p.speed = 0.0
		p.face_to(g.norb.position)
	var told: bool = num("up") > 0 and AFTER.has(who)
	var l: Array = AFTER[who] if told else SAYS[who]
	var k := ("a_" if told else "t_") + who
	var n := mini(num(k), l.size() - 1)
	box()[k] = mini(n + 1, l.size() - 1)
	await g.talk(l[n])
	return true


static func _find(p: Place) -> void:
	_in = p
	_doors = {}
	for id: String in HEARD:
		if p.things.has("hs_k_" + id): _doors[id] = p.things["hs_k_" + id]


## The leaves go when he's behind them, the way a roof does.
static func _leaves(g: Game) -> void:
	if not is_instance_valid(_crown) or _crown.get_parent() == null: return
	var t := tree()
	var at := g.norb.position
	var open := absf(at.x - t.x) < 6.0 and at.z < t.y - 0.4 and at.z > t.y - 17.0
	if open == _open: return
	_open = open
	_crown.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY if open else GeometryInstance3D.SHADOW_CASTING_SETTING_ON


static func tick(g: Game, dt: float) -> void:
	if not OUT or g.place == null or g.place.key != "pudding" or g.norb.position.x > 52.0 or g.norb.position.z > 74.0: return
	_leaves(g)
	_rest -= dt
	if _rest > 0.0 or g.busy > 0 or g.robot or g.norb.talking > 0.0 or not g.guards.is_empty() or not Biscuit._out(g): return
	_rest = 0.25
	if _in != g.place: _find(g.place)
	for who: String in PASSING:
		var q: Person = g.place.folk.get(who)
		if q != null and q.position.distance_to(g.norb.position) < 3.2:
			g.bark(Fresh.of(PASSING[who]), q)
			_rest = randf_range(14.0, 24.0)
			return
	for id: String in _doors:
		if (_doors[id].at as Vector3).distance_to(g.norb.position) < 3.4 and hear(g, id):
			_rest = randf_range(10.0, 16.0)
			return


## What gets out through a door by itself. Knocking is hs_lots.gd's.
static func hear(g: Game, id: String) -> bool:
	if not is_instance_valid(_doors[id].node) or SdOwls.out_with_bags(): return false # they're asleep, or they're at the window
	var l: Array = NIGHTS if Hours.dark(g.hour) else HEARD[id]
	var n := num("d_" + id)
	box()["d_" + id] = n + 1
	g.bark(l[n % l.size()], _doors[id].node)
	return true


# ================================================================ the club

static func verb(id: String) -> String: return "Read it" if id.begins_with("nb_chalk") else "Shout up" if id == "nb_maple" else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("nb_chalk_"):
		var k := id.trim_prefix("nb_chalk_")
		var first := num("m_" + k) == 0
		box()["m_" + k] = 1
		if first: Sound.play("item")
		var n := words()
		g.bark("It's a hat. In chalk. And a word. \"%s\"." % CHALK[k][0] + ("" if not first else " That's all five. Now they need putting in order." if n == 5 else " That's %s of five." % ["one", "two", "three", "four"][n - 1]))
		if first: G.save()
		return true
	if id != "nb_maple": return false
	await _shout(s)
	return true


static func _shout(s: Story) -> void:
	var g := s.g
	if num("up") > 0:
		var n := num("again")
		box().again = n + 1
		await g.talk([[["Norb", "It's the founder."], [UPTHERE, "We know. We can see the hat."]], [[UPTHERE, "We voted. You can come to meetings."], ["Norb", "When are they?"], [UPTHERE, "Bedtime."]], [["Norb", "Anything to report?"], [UPTHERE, "Bird."], ["Norb", "Good work."]]][n % 3])
		return
	var n := words()
	if n == 0:
		var t := num("tried")
		box().tried = t + 1
		await g.talk([[["Norb", "Hello? That's MY tree."], [UPTHERE, "Password."], ["Norb", "I BUILT that. I was seven."], [UPTHERE, "That's not it."]], [[UPTHERE, "Password."], ["Norb", "I'm thinking."], [UPTHERE, "It's on the hats. It says on the sign."]]][mini(t, 1)])
		return
	if n < 5:
		var got := CHALK.keys().filter(func(k: String) -> bool: return num("m_" + k) > 0).map(func(k: String) -> String: return CHALK[k][0])
		await g.talk([[UPTHERE, "Password."], ["Norb", "\"%s\". And there's more. I don't have the rest." % "... ".join(got)], [UPTHERE, "That's %s out of five. That's an F." % ["one", "two", "three", "four"][n - 1]]])
		return
	await g.talk([[UPTHERE, "Password."]])
	g.lock()
	var pick := await g.ask(["\"Five more minutes, Mom says.\"", "\"Mom says five more minutes.\"", "\"More Mom! Says five minutes!\""])
	g.loose()
	if pick != 1:
		await g.talk([[UPTHERE, "Those are the words. That's not the password."], ["Norb", "It goes by streets. Butter's at the top."]])
		return
	box().up = 1
	Sound.play("item")
	await g.talk([[UPTHERE, "..."], [UPTHERE, "That's... that's it."], ["Norb", "I WROTE it."], [UPTHERE, "Are you the founder? There's a picture of him. He's got a colander on."], ["Norb", "It's a helmet."]])
	g.lock()
	await g.ui.fade(1.0, 0.6 if not g.robot else 0.01)
	Sound.play("step", -4.0, 0.7)
	g.loose()
	await g.talk([["Norb", "It's smaller than it was. ...No. It's EXACTLY the same. I measured it."],
		["Norb", "My chart's still up. \"SUSPICIOUS THINGS SEEN. BIRD. BIRD. OTHER BIRD.\" Somebody's carried it on. There's nine hundred birds."],
		["Norb", "And the list of members. It just said \"NORB\", when I left it. It's covered the whole WALL now."],
		[UPTHERE, "It's thirty years of us. You're at the top. Founders get the hat. It's in the rules."],
		["Norb", "Who wrote the rules?"], [UPTHERE, "YOU did."]])
	g.lock()
	await g.ui.fade(0.0, 0.6 if not g.robot else 0.01)
	g.loose()
	await s._new_hat("clubhat")
	G.save()


# ================================================================ checks

static func robot(g: Game) -> void:
	if not OUT:
		print("ROBOT NEIGHBORHOOD it isn't there yet")
		return
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: Neighborhood, " + t)
	var s := g.story
	var t := tree()
	await g.go("pudding", Vector3(t.x, 0, t.y + 5.0))
	var p := g.place
	_find(p)
	for id: String in HEARD:
		if not _doors.has(id): bad.call("%s doesn't have a door to knock at" % id)
	if _doors.has("u1") and not hear(g, "u1"): bad.call("nothing's heard through a door")
	for id: String in Streets.LOTS:
		if id[0] in ["u", "y", "w", "m", "g"] and id.length() < 4 and Streets.LOTS[id] == "locked" and Streets.corner(id).x < 52 and not HEARD.has(id): bad.call("nobody's in at " + id)
	var from := p.cell(p.nearest_free(Vector3(t.x, 0, t.y + 5.0)))
	var yards := 0
	for id: String in p.things:
		if not id.begins_with("nb_"): continue
		if id.begins_with("nb_y_"): yards += 1
		var near := false
		for dx in range(-6, 7):
			for dz in range(-6, 7):
				var at: Vector3 = p.things[id].at + Vector3(dx * 0.5, 0, dz * 0.5)
				var c := p.cell(at)
				if not near and at.distance_to(p.things[id].at) < p.things[id].reach + 0.3 and p.grid.is_in_boundsv(c) and not p.grid.is_point_solid(c): near = not p.grid.get_id_path(from, c).is_empty()
		if not near: bad.call("he can't get to " + id)
	if yards < 26: bad.call("only %d yards have got anything in" % yards)
	for who: String in ROUNDS: # nothing in their way
		var l: Array = ROUNDS[who].at
		for i in l.size():
			var a := Vector2(l[i][0], l[i][1])
			var b := Vector2(l[(i + 1) % l.size()][0], l[(i + 1) % l.size()][1])
			for k in int(a.distance_to(b) * 4.0):
				var at := a.lerp(b, k / (a.distance_to(b) * 4.0))
				if p.hits(Vector3(at.x, 0, at.y), 0.2):
					bad.call("%s walks into something at %.1f, %.1f" % [who, at.x, at.y])
					break
	for who: String in LOOKS:
		if not p.folk.has(who): bad.call("no " + who)
		else:
			for i in SAYS[who].size() + 1: await s.use("@" + who)
	for i in 2: await s.use("nb_maple")
	for k: String in CHALK:
		await s.use("nb_chalk_" + k)
		if words() < 5: await s.use("nb_maple")
	if num("up"): bad.call("they let him in without the password")
	for i in 40:
		if num("up") == 0: await s.use("nb_maple")
	if num("up") != 1 or "clubhat" not in G.owned: bad.call("he couldn't get in")
	for i in 3: await s.use("nb_maple")
	for who: String in AFTER:
		for i in 3: await s.use("@" + who)
	for id: String in p.things.keys():
		if id.begins_with("nb_y_") or id == "nb_rules":
			for i in 2: await s.use(id)
	print("ROBOT NEIGHBORHOOD done, %d yards" % yards)
