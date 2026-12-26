class_name ConCon
extends RefCounted
## ConCon: three days at the Expo Hall, a hat that isn't a fedora, and a badge with the wrong name on.
## It runs from the case "concon", from chapter two on. Afterwards the hall stays open, and every event can be played again.
## The small games are in concon_games.gd. What's remembered is in Extras.box("concon"): best (event -> score), wins (how far up the weekend pass he's got).

const ASIDES := ["cc"]
const TRENT := "Trent"
const KYLE := "Kyle"
const OTHER := "Other Kyle"
const CANE := "Kyle With A Cane"
const NAMES := {"Trent": "ff8a7a", "Kyle": "e8a08a", "Other Kyle": "e8b48a", "Kyle With A Cane": "d8908a", "Deb": "9ad0e8", "Linda": "ffc8e0", "Walt": "c8d8a0", "Hal Brandt": "ffd86a", "Lieutenant Colander": "c8d0d8", "Nacho Man": "ffb84a", "Swag Lady": "c8a0f0", "Doug": "d8a0ff", "Wing Lady": "d8e0ff", "A Knight": "b8c4d0", "The Dinosaur": "8ad87a", "Photographer": "e8e0c0", "An Elf": "a8e8b0"}
const LOOKS := {
	"Trent": {"skin": "e4bca4", "hair": "3a2a1c", "hair_style": "short", "beard": "tache", "top": "6a2f36", "coat": "1e1c24", "legs": "26242c", "tie": "c8a040", "hat": "fedora", "tall": 1.08},
	"Kyle": {"skin": "e8c0a8", "hair": "b87a3a", "hair_style": "short", "top": "4a3a4a", "legs": "2a2a34", "tie": "8a2f36", "hat": "fedora", "belly": 0.5, "tall": 0.92},
	"Other Kyle": {"skin": "b07a58", "hair": "1e1a1c", "hair_style": "pony", "top": "4a3a4a", "legs": "2a2a34", "tie": "8a2f36", "hat": "fedora", "glasses": "2a2a2a", "tall": 1.16},
	"Kyle With A Cane": {"skin": "e0b090", "hair": "5a4030", "beard": "neck", "top": "4a3a4a", "coat": "3a2a3a", "legs": "2a2a34", "tie": "c8a040", "hat": "fedora", "belly": 0.9, "tall": 0.98},
	"Deb": {"skin": "8a5c40", "hair": "c8c4c0", "hair_style": "bun", "top": "f0e4c8", "legs": "3a3a44", "lanyard": "ffd83a", "badge": true, "glasses": "3a6a9a", "belly": 0.4, "tall": 0.93},
	"Linda": {"skin": "e6b89c", "hair": "e87ab0", "hair_style": "curlers", "top": "5a4a8a", "pat": 16, "legs": "5a4a8a", "shoes": "f0a0c0", "belly": 0.5, "tall": 0.92},
	"Walt": {"skin": "d8a488", "hair": "d8d4cc", "beard": "full", "top": "3a6a5a", "print": "ffd86a", "legs": "7a6a50", "shorts": true, "socks": "e8e4d8", "hat": "cap", "hat_c": "2a3a6a", "belly": 0.8, "jowl": 0.7, "hair_style": "tufts", "tall": 0.96},
	"Hal Brandt": {"skin": "d8a078", "hair": "e8e4dc", "hair_style": "swan", "top": "c86a2a", "coat": "e87aa0", "legs": "2a2a3a", "tall": 1.04},
	"Lieutenant Colander": {"skin": "a8b0b8", "hair": "a8b0b8", "top": "a8b0b8", "legs": "8a929a", "hat": "colander", "tall": 0.9},
	"Nacho Man": {"skin": "b88462", "hair": "2a2220", "beard": "tache", "top": "e8c040", "legs": "3a3a44", "apron": "f0ece0", "hat": "cap", "hat_c": "e8802a", "belly": 0.6, "tall": 0.98},
	"Swag Lady": {"skin": "e8c0aa", "hair": "7a4ac0", "hair_style": "afro", "top": "e8e0d0", "print": "7a4ac0", "legs": "3a3a5a", "glasses": "7a4ac0", "tall": 0.95},
	"Doug": {"skin": "e0b090", "hair": "a8a49e", "hair_style": "tufts", "dress": "4a2a6a", "coat": "2a1a3a", "hat": "crown", "glasses": "2a2a2a", "belly": 0.7, "jowl": 0.6, "tall": 0.96},
	"Wing Lady": {"skin": "7a5038", "hair": "f0f0ff", "hair_style": "tower", "dress": "8ab0e8", "tall": 1.02},
	"A Knight": {"skin": "a8b0b8", "hair": "8a929a", "top": "98a0a8", "legs": "8a929a", "coat": "a8b0b8", "hat": "viking", "tall": 1.1},
	"The Dinosaur": {"skin": "5a9a4a", "hair": "4a8a3a", "hair_style": "spike", "dress": "5a9a4a", "belly": 1.0, "tall": 1.18},
	"Photographer": {"skin": "c89070", "hair": "4a3020", "hair_style": "long", "top": "6a6a5a", "legs": "4a4a40", "badge": true, "straps": "2a2a2a", "tall": 1.0},
	"An Elf": {"skin": "f0d0b8", "hair": "d8ac40", "hair_style": "long", "dress": "3a7a4a", "ears": true, "tall": 1.22},
}
const PLACES := {"concon": {"door": "curb", "zoom": 11.5, "clock": "CON TIME", "notes": [[33, 32, "Badges"], [33, 19, "The Floor"], [14, 19, "Ballroom B (no ball)"], [52, 19, "Hall of Quasar"], [51, 32, "Main Stage"], [19, 32, "Free chips"], [10, 32, "Room 214 (four of us)"], [33, 39, "THE LINE"]]}}
const HATS := [["cc_norm", "The Norm", "It's got a badge on the band. It says \"NORM\". I was the best Norm they've ever had.", "won"]]
const CASES := [
	{"id": "concon", "from": 2, "sticker": "visitor", "post": ["CONCON FILLS EXPO HALL", "Fire marshal attends, wins door prize", "The county's annual convention of conventions drew two thousand people and one working elevator. A local man was seen in the line, then in another line. \"His name was Norm,\" said everybody. \"He was wonderful.\" We have been unable to find a Norm."], "title": "The Line For The Line", "lead": "Two thousand people. Three days. One hall, and it used to be a CARPET warehouse. What are they all doing in there?",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran's packing a van, at Circuit Barn. He's packing it like a man who isn't telling me something.", "talk": [["Kiran", "I'm shut this weekend. It's ConCon."], ["Norb", "A convention for CON MEN?"], ["Kiran", "It's a convention for conventions. There's a costume contest. There's a man who sells one dice."], ["Norb", "Two thousand people, in one building, all wearing disguises. And nobody's asked WHY?"], ["Kiran", "I've got a spare pass, if you'll carry a box."], ["Norb", "...Is there a line?"], ["Kiran", "Norb. There's a line for the line."], ["Norb", "I'll get my folding stool."]], "story": "cc_line"}],
		"at": "cork", "place": "basement", "hint": "It all goes on The Board. The badge goes in the middle.", "talk": [["Norb", "Two thousand people. Three days. No windows, and the coffee's a kind of paint."], ["Norb", "I've got my notes. I've got a tote bag with a tote bag in it. So what's it really for?"]],
		"q": ["Recruiting an ARMY, one badge at a time", "The free pens", "Being a bit odd, NEXT to somebody"], "right": 2,
		"wrong": ["I saw them try to line up for a photograph. It took an hour. It's not an army.", "I've tried them. They're out of ink. They were ALWAYS out of ink.", ""],
		"after": [["Norb", "I kept looking for the secret room. With the secret people. In the secret hats."], ["Norb", "I FOUND it. It was six chairs and a blanket."], ["Norb", "And nobody in there asked me what I was supposed to be."], ["Norb", "..."], ["Norb", "They all said \"See you next year, Norm.\" I nearly told them. But he's got so many friends."]],
		"truth": "Two thousand people, and every one of them thought they were the only one. It takes about four hours, in a line, to find out.", "end": "Deb's got a clipboard of who's got the hall. After us there's a carpet sale. And then: \"TUESDAY. ONE BANNER, THIRTY FEET. COLLECT FROM LOADING BAY. N.P.\""},
]
## Who he plays on the weekend pass, one after the other: [who, their score out of three events, what they say first, and after]
const LADDER := [
	["Kyle", 1.35, "I'm going to go easy on you. I'm going to go easy on everyone. I've got a bad ankle.", "It's the ankle."],
	["Other Kyle", 1.65, "People say I'm the good one.", "Tell Kyle I beat you. Please. He'll be unbearable."],
	["Kyle With A Cane", 1.95, "Observe the cane.", "You didn't observe the cane."],
	["Trent", 2.3, "I've cleared my afternoon.", "Best of five. Best of nine. What are you doing next weekend?"],
	["Linda", 2.6, "I've been at this since before you had a hat, sweetheart.", "Well, now. I haven't lost since the carpet was new."]]
## What he says about a blue ribbon: the first, the second, and so on.
const BLUES := ["It's blue. I've never had a blue one. I'm going to need a bigger coat.", "Two blues. That's a pattern. I know about patterns.", "Three. I've had to move the green ones around the back.", "Four. I rustle now, when I turn around.", "Five. Somebody asked if I was a PRIZE COW. I said \"best in show\".", "Six. The coat's leaning.", "All seven. I can't sit down. I can't bend. I'll have to be CARRIED home. It's the best day of my life."]
const MEDALS := {"cc_book": ["Twenty Two Famous People", "One of them's a dinosaur.", "Get everybody at ConCon to sign the autograph book."], "cc_reign": ["Best Of Nine", "Trent's asked for best of eleven.", "Defend the ConCon weekend pass three times running."]}
## Once he's the champion they come back for him, all of them, and they've been practicing.
const BACK := {
	"Kyle": ["I've had the ankle LOOKED at.", "It's the other ankle."],
	"Other Kyle": ["I've been training. With Kyle. Don't tell people it helped.", "He's going to be so nice about this. I can't bear it."],
	"Kyle With A Cane": ["I've brought the long cane.", "It was too long."],
	"Trent": ["Best of nine. You said. You didn't say no.", "Best of eleven."],
	"Linda": ["I've left the curlers in. That's how serious it is, sweetheart.", "Same time next week? I'll bring the soup."]}
## The things in the Hall of Quasar: [the name, what he reads out, which questions it settles]
const EXHIBITS := [
	["The bridge of the Adequate", "\"THE BRIDGE OF THE STARSHIP ADEQUATE.\" There's the crate. \"THE CRATE CONTAINED THE OTHER CRATE.\" ...I've wondered since I was seven.", ["ship", "crate"]],
	["The last script", "\"EPISODE ELEVEN, THE FINAL EPISODE.\" And at the end, like always: \"Not on MY shift.\" There's gravy on it. It's REAL gravy.", ["count", "words"]],
	["The robot's head", "\"LIEUTENANT COLANDER, LOYAL ROBOT. THE ACTOR ALSO PLAYED THE THEME TUNE, ON THE KAZOO.\" You can see the dent. From EPISODE FOUR.", ["robot", "tune"]],
	["The Emperor's throne", "\"EMPEROR DOUG RULED THE EVIL GALAXY ON WEEKDAYS.\" And there's a photo of the Planet of Glass. It's the back of a CARPET WAREHOUSE. ...It's the back of this carpet warehouse.", ["villain", "set"]],
	["The glove and the cape", "\"LEFT GLOVE. THE CAPTAIN LOST THE HAND IN A DOOR.\" \"CAPE. PINK FROM EPISODE TWO ON. SOMEBODY WASHED IT.\" They made it part of the story. That's art.", ["hand", "cape"]],
	["The Beast of Rigel", "\"THE BEAST OF RIGEL, PLAYED BY THE DIRECTOR'S DOG.\" He's holding a jar of gravy. \"GRAVY WAS IN EVERY SCENE, FOR LEGAL REASONS.\" That dog had such range.", ["dog", "gravy"]],
]
const SCRAPS := [["cc_got_cone", "Find a costume: something orange", "There's nobody on the floor. There's just me, and everything they've left behind.", "cc_cones"], ["cc_got_foil", "Find a costume: something shiny", "The nacho counter. Nobody counts the foil.", "cc_nachos"], ["cc_got_box", "Find a costume: something brown", "There's a heap of boxes behind the comics. Boxes are just armor that hasn't been asked.", "cc_heap"], ["cc_got_hoover", "Find a costume: something that hums", "They've left the vacuum out, by the door to the ballroom. It's looking at me.", "cc_hoover"]]
## What people say when there's nothing else going on. They take turns.
const TALK := {
	"Linda": [[["Linda", "Wednesday. I got here Wednesday. The doors weren't built."], ["Norb", "The doors weren't locked?"], ["Linda", "Built, sweetheart."]], [["Linda", "I don't go in. I've been in. It's all booths."], ["Norb", "Then what are you in line for?"], ["Linda", "The company."]], [["Linda", "You want thick socks, a hat, and somebody to hold your spot."], ["Norb", "I've got the hat."], ["Linda", "Then I'll be the somebody."]]],
	"Walt": [[["Walt", "I've been to thirty one of these. I met my wife in a line."], ["Norb", "Is she here?"], ["Walt", "She got in."]], [["Walt", "That's not a fedora, is it. That's a trilby."], ["Norb", "..."], ["Norb", "Can I SIT with you?"]]],
	"Deb": [[["Deb", "Badge?"], ["Norb", "It says Norm. My name isn't Norm."], ["Deb", "I can reprint it. There's a line."], ["Norb", "...Norm's fine."]], [["Deb", "The lost and found's a sword, a sword, a wing, and a grandfather."], ["Norb", "Whose is the wing?"]], [["Deb", "I sell insurance, the rest of the year. Nobody there has ever once hugged me in a cardboard hat."]]],
	"Nacho Man": [[["Nacho Man", "Cheese?"], ["Norb", "What KIND of cheese?"], ["Nacho Man", "Pump."]], [["Nacho Man", "Don't carry them across the hall, man. I've seen things. I've seen men come back with an empty tray."]]],
	"Swag Lady": [[["Swag Lady", "Take one. Take two. I'm not allowed to bring any home. My husband's put his foot down, and it was on a stress cube."]], [["Swag Lady", "The tote's free. The tote inside the tote is a surprise."]]],
	"Doug": [[["Doug", "KNEEL before Emperor Doug!"], ["Norb", "That's a very good Emperor Doug."], ["Doug", "Thanks. My name's Doug. It saved on the badge."]], [["Doug", "I rule the Evil Galaxy on weekdays. Weekends I've got the kids. That's them, in the asteroid."]]],
	"Wing Lady": [[["Wing Lady", "Did I just hit you?"], ["Norb", "Twice."], ["Wing Lady", "I'm so sorry. I'll turn around."], [null, "bonk"], ["Wing Lady", "Was that you too?"]], [["Wing Lady", "Four hundred hours. Every feather's a bank statement."]]],
	"A Knight": [[["A Knight", "Good morrow."], ["Norb", "Is that REAL metal?"], ["A Knight", "It's real metal, it's real hot, and I've really needed the bathroom since ten."]], [["A Knight", "I can't sit down. I mean I can. But then that's where I live."]]],
	"The Dinosaur": [[["The Dinosaur", "..."], ["Norb", "He's got a zipper. I'm not going to say anything. He KNOWS he's got a zipper."]], [["The Dinosaur", "Roar. Sorry. Is there a step? I can't see down."]]],
	"Photographer": [[["Photographer", "Can I get one of you? Great. Now one with the costume on."], ["Norb", "..."], ["Norb", "This is my coat."]], [["Photographer", "Look like you're not cold."]]],
	"An Elf": [[["An Elf", "Elen something something. I've only got the ears. I haven't read the book."]], [["An Elf", "I'm not supposed to be an elf. I'm supposed to be a TALL nurse. Everyone's been so nice about it."]]],
	"Hal Brandt": [[["Hal Brandt", "Eleven episodes, son. Forty years ago. And there's a man out there with my face on his calf."], ["Norb", "Which man?"], ["Hal Brandt", "...It's always the ones who ask."]], [["Hal Brandt", "I went into a door, that week. That's all it was. They had to write it in."], ["Norb", "And the smaller hand?"], ["Hal Brandt", "What smaller hand?"], ["Norb", "...I'll leave you a copy."]]],
	"Lieutenant Colander": [[["Lieutenant Colander", "Beep."], ["Norb", "He SAID it. He said it to me."]], [["Lieutenant Colander", "I had a line in episode six. They cut it. Do you want to hear it?"], ["Norb", "I've waited my whole life."], ["Lieutenant Colander", "\"Boop.\""]]],
	"Reginald": [[["Reginald", "I was invited to judge the hats. I've been here an hour. I may need a second monocle."], ["Norb", "What about mine?"], ["Reginald", "Yours is a trilby, Norbert. It's the only thing in this building I'm sure of."]]],
	"Kiran": [[["Kiran", "I've sold one cable. To the man at the next booth. I bought it back at lunch."]], [["Kiran", "Four of us in one room, and Steve doesn't lie down. He just stops."]]],
	"Regular Steve": [[["Regular Steve", "HELLO NORM. I AM HERE AS A HUMAN."], ["Norb", "That's... yeah. That's really good, Steve."], ["Regular Steve", "A CHILD ASKED WHERE I BOUGHT IT."]], [["Regular Steve", "EVERYBODY HERE IS WEARING A FACE. I HAVE NEVER FELT SO RELAXED."]]],
	"Ms. Quill": [[["Ms. Quill", "I run the panels. It's like the library, but they've all got opinions, and one of them's got a sword."], ["Norb", "How do you keep them quiet?"], ["Ms. Quill", "I take my glasses off."]]],
	"Some Kid": [[["Some Kid", "I'm a judge. They gave me a sticker."], ["Norb", "What are you looking for?"], ["Some Kid", "Lasers."]]],
	"Kyle": [[["Kyle", "M'lord."], ["Norb", "M'lord."], ["Kyle", "...This is going really well."]], [["Kyle", "I'm the first Kyle. People don't know that."]]],
	"Other Kyle": [[["Other Kyle", "I joined in March. There was already a Kyle."]], [["Other Kyle", "Do you want to know my last name?"], ["Norb", "What is it?"], ["Other Kyle", "It's Kyle."]]],
	"Kyle With A Cane": [[["Kyle With A Cane", "I don't need it. It's for pointing."]], [["Kyle With A Cane", "There's a sword in it."], ["Norb", "Is there?"], ["Kyle With A Cane", "There's a smaller cane."]]],
	"Trent": [[["Trent", "Norm."], ["Norb", "Trent."], ["Trent", "Fedora."], ["Norb", "TRILBY."], ["Trent", "...I look forward to this all year."]], [["Trent", "I've been reading up. There's a school of thought that says the brim's only a suggestion."], ["Norb", "Who SAID that?"], ["Trent", "Me. At a school."]]],
}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


static func box() -> Dictionary: return Extras.box("concon")


## The weekend's over and the hall's his, whenever he likes.
static func open() -> bool: return box().get("open", false) or int(G.cases.get("concon", 0)) != 0 and G.did("cc_home")


static func best(id: String) -> float: return float(box().get("best", {}).get(id, 0.0))


## 0 nothing, 1 he came, 2 not bad, 3 best in show
static func ribbon(k: float) -> int: return 0 if k <= 0.0 else 3 if k >= 0.9 else 2 if k >= 0.65 else 1


func say(who: String, words: String) -> void:
	await s.say(who, words)


func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null:
			g.hush()
			Sound.play(l[1])
			await g.wait(0.5)
		else:
			var p: Person = g.place.folk.get(l[0])
			if p and l[0] != "Norb" and p.position.distance_to(g.norb.position) < 6.0:
				g.face(p, g.norb)
				g.face(g.norb, p)
			await say(l[0], l[1])
	g.hush()
	g.loose()


func _put(who: String, x: float, z: float, turn := 0.0, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


## One event. It keeps his best, and what's written on the ribbon.
func event(id: String, o := {}) -> float:
	o["known"] = known()
	o["pick"] = box().get("wore", [2, 0, 3, 1]).map(func(q: Variant) -> int: return int(q))
	var m := ConGames.play(id, o)
	var k: float = await g.play(m)
	if id == "costume": box()["wore"] = m.pick.duplicate()
	var b: Dictionary = box().get_or_add("best", {})
	var was := ribbon(best(id))
	if k > best(id): b[id] = snappedf(k, 0.001)
	if ribbon(k) > was: g.ui.toast("Ribbon: " + ["", "YOU CAME", "NOT BAD", "BEST IN SHOW"][ribbon(k)], [ "", Fresh.of(["It's green. Everybody gets a green one. Mine's GREENER.", "Green again. They're going to think it's my color."]), Fresh.of(["It's red. It's a real ribbon. It's got a SAFETY PIN.", "Red. That's the color of WARNINGS. They're warning the others.", "It's red, and it's only a bit chewed."]), BLUES[(ConGames.LIST.filter(func(q: Array) -> bool: return ribbon(best(q[0])) == 3).size() + 6) % 7] if ribbon(k) == 3 else ""][ribbon(k)], UI.AMBER)
	return k


## Him, in what he made. It comes off again with Game.norb_look().
static func suit() -> Dictionary:
	var w: Array = box().get("wore", [2, 0, 3, 1]).map(func(q: Variant) -> int: return int(q))
	var l := Game.norb_look()
	for k: String in ["coat", "print"]: l.erase(k)
	l.merge({"hat": ["colander", "cone", "pizzafedora", "antlers"][w[0]], "top": ["c8d0d8", "f08030", "a87a4a", "5aa860"][w[1]], "legs": ["9aa0a6", "8a7a58", "a87a4a", "8a7a58"][w[1]], "straps": ["e8f0f8", "f0f0a0", "c89a6a", "3a7a4a"][w[1]]}, true)
	if w[1] == 3: l["dress"] = "5aa860"
	if w[3] == 3: l["coat"] = "3a7a4a"
	return l


static func known() -> Array:
	var l: Array = []
	for i in EXHIBITS.size():
		if G.looked.has("cc_ex%d" % i): l += EXHIBITS[i][2]
	return l


# ================================================================ the hall

static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)


static func place(key: String, p: Place) -> void:
	if key != "concon": return
	p.size_up("concon", 66, 50, Color("55783c"), 6)
	p.tune = "airport"
	p.ground(0, 44, 66, 6, Color("4a4a52"), 7)
	p.ground(0, 36, 66, 8, Color("b0aca4"), 13)
	p.ground(0, 0, 66, 8, Color("55565c"), 7)
	p.house("hall", 6, 11, 54, 25, {"c": "b8a890", "p": 13, "rc": "6a6a72", "roof": "flat"})
	p.room("hall", "The Floor", 22, 11, 22, 16, Color("5a4a7a"), 4, Color("c8c0d0"), 0)
	p.room("hall", "Ballroom B", 6, 11, 16, 16, Color("7a3a42"), 4, Color("d8c8a8"), 8)
	p.room("hall", "The Hall of Quasar", 44, 11, 16, 16, Color("2e3656"), 5, Color("3a4270"), 0)
	p.room("hall", "Lobby", 24, 27, 18, 9, Color("a89a88"), 5, Color("d8d0c0"), 8)
	p.room("hall", "Main Stage", 42, 27, 18, 9, Color("3a3444"), 4, Color("4a3a5a"), 0)
	p.room("hall", "Free Chips", 15, 27, 9, 9, Color("6a8a7a"), 4, Color("e0d8b8"), 0)
	p.room("hall", "Room 214", 6, 27, 9, 9, Color("8a6a4a"), 4, Color("c8b090"), 8)
	for x: int in [32, 33]:
		p.door(x, 36, 0, {"id": "cc_front%d" % x, "name": "ConCon", "c": "3a6a9a"})
		p.gap(x, 27, 0)
	p.gap(22, 19, 1, 2)
	p.gap(44, 19, 1, 2)
	p.gap(42, 31, 1, 2)
	p.door(24, 31, 1, {"id": "cc_dchips", "name": "Free Chips", "c": "5a7a5a"})
	p.door(15, 31, 1, {"id": "cc_d214", "name": "Room 214", "c": "7a5638"})
	for x: int in [8, 11, 18, 27, 38, 46, 50, 55]: p.window(x, 36, 0)
	p.spots = {"curb": Vector3(33.0, 0, 42.0), "back": Vector3(6.0, 0, 39.6), "lobby": Vector3(33.0, 0, 33.4), "floor": Vector3(33.0, 0, 24.6), "ballroom": Vector3(18.6, 0, 20.0), "quasar": Vector3(47.6, 0, 20.0), "room": Vector3(12.0, 0, 32.4), "stage": Vector3(45.0, 0, 32.4), "wings": Vector3(51.0, 0, 29.8)}
	# ---- outside, where most of it happens
	p.put("cc_banner", 33.0, 36.1, 0, {}, {"free": true}).set_meta("wall", true)
	for i in 9: p.put("cc_rope", 4.5 + i * 3.0, 38.0, 0, {}, {"free": true})
	p.put("cc_tent", 29.0, 40.6, 0, {}, u("cc_tent", "A tent", "\"PLEASE KNOCK.\" There's a doormat. There's a mailbox. She's getting mail here."))
	p.put("cc_linesign", 5.2, 41.2, 30, {"t": "LINE FOR\nTHE LINE"}, u("cc_linesign", "A sign", "\"LINE FOR THE LINE.\" And underneath, smaller: \"FOR THE LINE FOR THE LINE, ASK WALT.\""))
	p.put("busstop", 45.0, 41.4, 0, {}, u("cc_bus", "The shuttle", "", {"reach": 2.2}))
	for q: Array in [[2.0, 47.0], [18.0, 48.4], [40.0, 48.4], [63.0, 40.0], [2.6, 24.0], [63.2, 22.0]]: p.put("tree", q[0], q[1], q[0] * 31.0) if q[1] < 30 else p.put("lamppost", q[0], q[1] - 4.0, 0)
	p.put("car", 14.0, 46.8, 90)
	p.put("car", 54.0, 46.8, 90, {"c": "7a4ac0"})
	# ---- the lobby
	p.put("cc_desk", 28.6, 29.6, 0, {}, u("cc_desk", "Registration", "\"BADGES: A TO M. N TO Z: SORRY.\""))
	p.put("cc_ribbons", 38.0, 27.5, 0, {}, u("cc_board", "The events board", "", {"reach": 2.0}))
	p.put("waitbench", 38.6, 34.8, 180)
	p.put("plant", 25.0, 34.8)
	p.put("plant", 41.0, 35.0)
	# ---- the floor
	p.put("cc_swag", 26.0, 13.2, 0, {}, u("cc_tote", "The free table", "", {"reach": 2.0}))
	p.put("cc_nacho", 41.0, 13.2, 0, {}, u("cc_nachos", "Nachos", "", {"reach": 2.0}))
	var stalls := [[31.0, 13.4, 0, "dice", "One dice", "He's only got one. It's twelve dollars. It's got SIX on it."], [35.6, 13.4, 0, "swords", "Foam swords", "\"PLEASE DON'T.\" It doesn't say don't what."], [27.4, 18.4, 0, "comics", "Comics", "\"ISSUE ONE.\" \"ISSUE ONE, AGAIN.\" \"ISSUE ONE (GRITTY).\""], [27.4, 22.6, 0, "hats", "Reginald's hats", "He's brought eleven hats and a chair for them."], [38.6, 18.4, 0, "figures", "Figures", "\"MINT.\" \"NEARLY MINT.\" \"HE'S BEEN LOVED.\" I'd like the last one."], [38.6, 22.6, 0, "cables", "Kiran's booth", "\"CABLES.\" He's alphabetized them. They're all under C."]]
	for q: Array in stalls: p.put("cc_stall", q[0], q[1], q[2], {"sort": q[3], "t": q[4].to_upper()}, u("cc_st_" + q[3], q[4], q[5]))
	p.put("cc_rocket", 33.0, 19.6, 0, {}, u("cc_rocket", "The Starship Adequate", "It's to scale. It's to the scale of the model."))
	p.put("cc_heap", 23.4, 25.4, 0, {}, u("cc_heap", "A heap of boxes", "They came with things in. The things are gone. The boxes are the good part."))
	p.put("cc_cones", 42.6, 25.6, 0, {}, u("cc_cones", "Traffic cones", "\"WET FLOOR.\" It isn't. I've checked, with my sock."))
	p.put("cc_hoover", 23.0, 16.6, 90, {}, u("cc_hoover", "A vacuum", "It's industrial. It's eaten somebody's tail."))
	for q: Array in [["CONCON", 33.0, 11.12, 5.0]]: p.put("clothbanner", q[1], q[2], 0, {"t": q[0], "w": q[3], "c": "5a3a9a", "px": 0.5}, {"free": true})
	# ---- the ballroom
	p.put("cc_panel", 14.0, 13.6, 0, {}, u("cc_panelt", "The panel table", "Three microphones, three waters, and a sign that says \"PLEASE DON'T ASK HAL ABOUT THE HAND\"."))
	p.put("seats", 10.2, 18.2, 0, {"rows": 6, "n": 7}, {"free": true})
	p.put("seats", 17.8, 18.2, 0, {"rows": 6, "n": 7}, {"free": true})
	p.put("micstand", 14.0, 17.0, 0, {}, u("cc_mic", "The question microphone", "", {"reach": 1.7}))
	p.put("clothbanner", 14.0, 11.12, 0, {"t": "QUASAR: THE LOST EPISODE", "w": 7.0, "c": "2a3a6a", "px": 0.36}, {"free": true})
	# ---- the hall of Quasar
	var where := [[46.4, 13.0], [50.4, 13.0], [54.4, 13.0], [58.0, 16.0], [58.0, 20.4], [58.0, 24.8]]
	for i in 6: p.put("cc_ex", where[i][0], where[i][1], 0 if i < 3 else 270, {"n": i}, u("cc_ex%d" % i, EXHIBITS[i][0], "", {"reach": 1.8}))
	p.put("cc_buzzers", 51.0, 22.0, 0, {}, u("cc_quiz", "The Quasar Quiz", "", {"reach": 2.0}))
	# ---- the stage
	p.put("cc_stage", 51.0, 28.9, 0, {}, {})
	p.put("cc_runway", 51.0, 32.2, 0, {}, u("cc_runway", "The runway", "", {"reach": 2.2}))
	p.put("seats", 46.4, 31.4, 90, {"rows": 2, "n": 3}, {"free": true})
	p.put("seats", 55.6, 34.0, 270, {"rows": 2, "n": 3}, {"free": true})
	# ---- the chips
	p.put("cc_chips", 19.4, 28.0, 0, {}, u("cc_chips", "Free chips", "It's a kiddie pool of chips. There's a shovel."))
	p.put("couch", 16.4, 33.2, 90, {"c": "8a6a9a"})
	p.put("vending", 22.8, 28.0, 0, {}, u("cc_vend", "A machine", "It only takes exact change. Nobody in this building has EVER had exact change."))
	# ---- the room
	p.put("bed", 7.4, 29.0, 0, {"c": "5a7a5a"}, u("cc_bed1", "Kiran's bed", "He's put a cable down the middle. That's my half, over there. There isn't one."))
	p.put("bed", 9.8, 29.0, 0, {"c": "8a5a5a"}, u("cc_bed2", "My bed", "It's a foldaway. It's folded away twice."))
	p.put("cc_sew", 13.4, 28.4, 0, {}, u("cc_sew", "Tape, scissors, glue", "", {"reach": 1.8}))
	p.put("boxes", 7.2, 34.6, 0)
	for q: Array in [[33, 15, "fff0d8", 0.9], [27, 21, "ffe8d8", 0.85], [39, 21, "ffe8d8", 0.85], [33, 25, "fff0d8", 0.6], [14, 14, "ffe0b0", 0.9], [14, 22, "ffd8b0", 0.7], [52, 15, "a8c0ff", 0.9], [52, 23, "c0b0ff", 0.9], [33, 31, "fff0d8", 0.9], [51, 31, "ffb0e8", 1.0], [19, 31, "f0ffe0", 0.8], [10, 31, "ffd8a0", 0.8]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 11.0}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("cc_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var dark := Color("26242c"); var steel := Color("9aa0a6"); var white := Color("f0ece0"); var gold := Color("d8a840"); var red := Color("c83a32"); var purple := Color("5a3a9a"); var card := Color("a87a4a"); var orange := Color("f08030")
	match kind:
		"cc_banner":
			m.size = z0
			m.box(v.call(0, 3.0, 0.1), v.call(9.0, 1.3, 0.1), purple).box(v.call(0, 2.36, 0.15), v.call(9.0, 0.08, 0.06), gold).box(v.call(0, 3.64, 0.15), v.call(9.0, 0.08, 0.06), gold)
			m.say(v.call(0, 3.12, 0.17), z0, "CONCON", 0.95, Color("ffe08a"), "title").say(v.call(0, 2.56, 0.17), z0, "THE CONVENTION ABOUT CONVENTIONS", 0.24, white)
			m.light(v.call(0, 2.6, 1.8), Color("ffe0a8"), 1.0, 7.0)
		"cc_rope":
			m.size = z0
			m.cyl(z0, 0.16, 0.16, 0.04, gold).cyl(z0, 0.03, 0.03, 0.95, gold).ball(v.call(0, 0.98, 0), v.call(0.055, 0.055, 0.055), gold)
			for i in 8: # a bit of a dip in the middle
				var a := i / 8.0; var b := (i + 1) / 8.0
				m.bar(v.call(a * 3.0, 0.9 - sin(a * PI) * 0.2, 0), v.call(b * 3.0, 0.9 - sin(b * PI) * 0.2, 0), 0.035, Color("a83a42"), 15, 0, 6)
		"cc_tent":
			m.size = v.call(2.6, 1.6, 2.2)
			for sx: float in [-1.0, 1.0]: m.quad(v.call(0, 1.6, -1.1), v.call(0, 1.6, 1.1), v.call(sx * 1.3, 0, 1.1), v.call(sx * 1.3, 0, -1.1), Color("e87ab0") if sx > 0 else Color("c85a90")).quad(v.call(0, 1.6, 1.1), v.call(0, 1.6, -1.1), v.call(sx * 1.3, 0, -1.1), v.call(sx * 1.3, 0, 1.1), Color("e87ab0"))
			m.box(v.call(0, 0.03, 0), v.call(2.6, 0.06, 2.2), Color("8a3a62")).box(v.call(0, 0.03, 1.5), v.call(0.9, 0.05, 0.5), Color("8a6a3a"), 15).say(v.call(0, 0.07, 1.5), v.call(-90, 0, 0), "HOME", 0.2, dark)
			m.cyl(v.call(1.5, 0, 1.0), 0.03, 0.03, 0.9, steel).box(v.call(1.5, 1.0, 1.0), v.call(0.24, 0.24, 0.4), Color("5a7a9a")).box(v.call(1.64, 1.1, 1.08), v.call(0.02, 0.18, 0.05), red)
			for i in 6: m.ball(v.call(-1.2 + i * 0.48, 1.2 - absf(i - 2.5) * 0.24 + 0.32, 1.13), v.call(0.05, 0.05, 0.05), [Color("ffd86a"), Color("8affc8"), Color("ff8ac0")][i % 3], 0, 1.6)
		"cc_linesign":
			m.size = v.call(0.9, 1.7, 0.2)
			m.bar(z0, v.call(0, 1.2, 0), 0.05, Color("7a5638")).box(v.call(0, 1.5, 0), v.call(1.3, 0.75, 0.06), white).say(v.call(0, 1.52, 0.04), z0, o.get("t", ""), 0.23, dark, "hand")
		"cc_desk":
			m.size = v.call(4.4, 1.05, 0.9)
			m.box(v.call(0, 0.5, 0), v.call(4.4, 1.0, 0.8), purple, 15).box(v.call(0, 1.02, 0), v.call(4.5, 0.05, 0.9), white).say(v.call(0, 0.6, 0.42), z0, "BADGES", 0.42, Color("ffe08a"), "title")
			for i in 12: m.box(v.call(-1.9 + (i % 6) * 0.26, 1.06, -0.12 + (i / 6) * 0.3), v.call(0.2, 0.02, 0.15), white).box(v.call(-1.9 + (i % 6) * 0.26, 1.072, -0.16 + (i / 6) * 0.3), v.call(0.2, 0.01, 0.05), [red, Color("4a90c8"), Color("5aa86a")][i % 3])
			m.box(v.call(0.9, 1.2, -0.1), v.call(0.6, 0.35, 0.45), Color("d8d0b8")).box(v.call(0.9, 1.2, 0.14), v.call(0.44, 0.05, 0.02), dark).box(v.call(1.75, 1.18, 0), v.call(0.4, 0.3, 0.3), Color("e8b03a"))
			for i in 5: m.bar(v.call(1.62 + i * 0.06, 1.3, 0), v.call(1.55 + i * 0.1, 1.62, 0.02), 0.012, [red, Color("4a90c8"), dark][i % 3])
		"cc_ribbons":
			m.size = v.call(3.0, 2.2, 0.3)
			m.box(v.call(0, 1.45, 0), v.call(3.2, 1.7, 0.1), Color("7a5638"), 1).box(v.call(0, 1.45, 0.055), v.call(3.0, 1.5, 0.02), Color("c89a5a"), 15).box(v.call(0, 2.1, 0.08), v.call(2.6, 0.3, 0.03), purple).say(v.call(0, 2.1, 0.1), z0, "EVENTS", 0.26, Color("ffe08a"), "title")
			for x: float in [-1.4, 1.4]: m.box(v.call(x, 0.35, 0), v.call(0.1, 0.7, 0.1), Color("7a5638"), 1)
			for i in 7:
				var at: Vector3 = v.call(-1.2 + i * 0.4, 1.62, 0.08); var c: Color = [Color("3a7ac8"), red, Color("4a9a5a")][i % 3]
				m.at(at, v.call(90, 0, 0)).cyl(z0, 0.13, 0.13, 0.03, c, 0, 0, 10).cyl(v.call(0, 0.03, 0), 0.07, 0.07, 0.01, white).at()
				for x: float in [-0.05, 0.05]: m.box(at + v.call(x, -0.24, 0), v.call(0.07, 0.28, 0.01), c)
			m.box(v.call(-0.7, 0.98, 0.075), v.call(1.2, 0.3, 0.01), white).box(v.call(0.7, 0.98, 0.075), v.call(1.2, 0.3, 0.01), Color("ffe8a0")).say(v.call(0.7, 0.98, 0.085), z0, "WEEKEND PASS", 0.14, dark).say(v.call(-0.7, 0.98, 0.085), z0, "SIGN UP HERE", 0.14, dark)
			m.light(v.call(0, 2.2, 1.0), Color("fff0d0"), 0.6, 3.5)
		"cc_swag":
			m.size = v.call(3.0, 0.9, 1.0)
			m.box(v.call(0, 0.42, 0), v.call(3.0, 0.84, 0.95), Color("7a4ac0"), 15).say(v.call(0, 0.45, 0.49), z0, "FREE", 0.5, white, "title")
			for i in 4: m.soft(v.call(-1.1 + i * 0.5, 1.02, 0.1), v.call(0.4, 0.4, 0.16), 0.04, [white, Color("e8b03a"), white, Color("5aa86a")][i], 15).bar(v.call(-1.2 + i * 0.5, 1.2, 0.1), v.call(-1.0 + i * 0.5, 1.34, 0.1), 0.012, card)
			for i in 10: m.box(v.call(0.75 + (i % 5) * 0.14, 0.9 + (i / 5) * 0.06, -0.1 + (i % 3) * 0.12), v.call(0.12, 0.1, 0.12), Color.from_hsv(fmod(i * 0.31, 1.0), 0.6, 0.85))
		"cc_nacho":
			m.size = v.call(2.8, 1.1, 1.0)
			m.box(v.call(0, 0.5, 0), v.call(2.8, 1.0, 0.95), orange).box(v.call(0, 1.02, 0), v.call(2.9, 0.06, 1.05), steel)
			for i in 9: m.box(v.call(-1.3 + i * 0.325, 0.5, 0.48), v.call(0.16, 1.0, 0.01), Color("ffd86a"))
			m.box(v.call(0.7, 1.5, -0.1), v.call(1.1, 0.9, 0.6), Color("ffe8a0"), 0, 0.5).box(v.call(0.7, 2.0, -0.1), v.call(1.2, 0.12, 0.7), red)
			for i in 12: m.ball(v.call(0.35 + (i % 4) * 0.23, 1.2 + (i / 4) * 0.12, 0.2), v.call(0.11, 0.07, 0.04), Color("f0b030"))
			m.cyl(v.call(-0.7, 1.05, 0), 0.2, 0.2, 0.4, Color("f0a020")).cyl(v.call(-0.7, 1.45, 0), 0.03, 0.03, 0.25, steel).say(v.call(0, 0.55, 0.5), z0, "NACHOS", 0.42, dark, "title").light(v.call(0.7, 1.7, 0.7), Color("ffd070"), 0.8, 4.0)
		"cc_stall":
			m.size = v.call(2.8, 1.0, 1.0)
			var c: Color = {"dice": Color("3a5a8a"), "swords": Color("8a3a3a"), "comics": Color("3a7a5a"), "hats": Color("4a2a3a"), "figures": Color("8a6a2a"), "cables": Color("c8763a")}[o.sort]
			m.box(v.call(0, 0.42, 0), v.call(2.8, 0.84, 0.95), c, 15).box(v.call(0, 0.86, 0), v.call(2.85, 0.04, 1.0), white)
			for x: float in [-1.35, 1.35]: m.bar(v.call(x, 0.8, -0.42), v.call(x, 2.3, -0.42), 0.03, steel)
			m.box(v.call(0, 2.15, -0.42), v.call(2.8, 0.42, 0.05), c.darkened(0.15)).say(v.call(0, 2.15, -0.385), z0, o.get("t", ""), 0.24, Color("ffe8b0"))
			match o.sort:
				"dice": m.soft(v.call(0, 1.05, 0), v.call(0.32, 0.32, 0.32), 0.05, white).ball(v.call(0, 1.05, 0.165), v.call(0.03, 0.03, 0.01), dark).cyl(v.call(0, 0.88, 0), 0.3, 0.3, 0.03, Color("6a2a3a"))
				"swords":
					for i in 7: m.bar(v.call(-1.1 + i * 0.36, 0.92, 0.2), v.call(-1.0 + i * 0.36, 1.75, -0.3), 0.06, [Color("4a90c8"), orange, Color("5aa86a"), Color("d85a90")][i % 4], 0, 0, 7).bar(v.call(-1.22 + i * 0.36, 1.06, 0.12), v.call(-0.95 + i * 0.36, 1.06, 0.12), 0.05, dark)
				"comics":
					for i in 5: m.box(v.call(-1.1 + i * 0.55, 1.0, 0), v.call(0.46, 0.26, 0.8), white)
					for i in 35: m.box(v.call(-1.1 + (i % 5) * 0.55, 1.14, -0.32 + (i / 5) * 0.105), v.call(0.4, 0.3, 0.02), Color.from_hsv(fmod(i * 0.37, 1.0), 0.55, 0.8))
				"hats":
					for i in 5: m.cyl(v.call(-1.1 + i * 0.55, 0.9, 0), 0.05, 0.05, 0.2 + (i % 2) * 0.2, card).cyl(v.call(-1.1 + i * 0.55, 1.1 + (i % 2) * 0.2, 0), 0.23, 0.23, 0.025, [dark, Color("8a6a4a"), Color("6a2f36"), Color("5a6a5a"), Color("d8c8a0")][i]).cyl(v.call(-1.1 + i * 0.55, 1.12 + (i % 2) * 0.2, 0), 0.14, 0.12, 0.16, [dark, Color("8a6a4a"), Color("6a2f36"), Color("5a6a5a"), Color("d8c8a0")][i])
				"figures":
					for i in 12: m.box(v.call(-1.15 + (i % 6) * 0.46, 1.08 + (i / 6) * 0.42, -0.15 - (i / 6) * 0.1), v.call(0.32, 0.4, 0.14), Color("4a90c8") if i % 3 else red).box(v.call(-1.15 + (i % 6) * 0.46, 1.06 + (i / 6) * 0.42, -0.075 - (i / 6) * 0.1), v.call(0.22, 0.28, 0.01), Color("d8f0ff"), 0, 0.3).ball(v.call(-1.15 + (i % 6) * 0.46, 1.1 + (i / 6) * 0.42, -0.065 - (i / 6) * 0.1), v.call(0.04, 0.05, 0.01), Color("ecc4aa"))
				"cables":
					for i in 8: m.at(v.call(-1.1 + i * 0.32, 0.93 + (i % 2) * 0.04, 0.1 - (i % 3) * 0.14)).cyl(z0, 0.15, 0.15, 0.05, [dark, Color("5a7a9a"), red, white][i % 4], 0, 0, 12).cyl(v.call(0, 0.03, 0), 0.08, 0.08, 0.03, c).at()
		"cc_rocket":
			m.size = v.call(2.4, 4.2, 2.4)
			m.cyl(z0, 1.3, 1.2, 0.3, Color("3a3a5a"), 0, 0, 20).cyl(v.call(0, 0.7, 0), 0.62, 0.8, 1.6, white, 0, 0, 18).cyl(v.call(0, 2.3, 0), 0.8, 0.5, 1.0, white, 0, 0, 18).cyl(v.call(0, 3.3, 0), 0.5, 0.04, 0.9, red, 0, 0, 18).cyl(v.call(0, 0.35, 0), 0.4, 0.6, 0.36, steel, 0, 0, 14)
			for i in 3: m.at(z0, v.call(0, i * 120, 0)).quad(v.call(0, 1.4, 0.7), v.call(0, 0.3, 1.25), v.call(0, 0.3, 0.6), v.call(0, 0.8, 0.66), red).quad(v.call(0, 0.8, 0.66), v.call(0, 0.3, 0.6), v.call(0, 0.3, 1.25), v.call(0, 1.4, 0.7), red).at()
			m.ball(v.call(0, 2.35, 0.72), v.call(0.26, 0.26, 0.1), Color("8ad8e8"), 0, 0.8)
			for i in 8: # painted on, so it goes round with the rocket
				var turn := deg_to_rad(45.0 + (i - 3.5) * 13.0)
				m.say(v.call(sin(turn) * 0.8, 1.72, cos(turn) * 0.8), v.call(0, rad_to_deg(turn), 0), "ADEQUATE"[i], 0.27, dark)
			m.light(v.call(0, 2.6, 1.6), Color("c8e8ff"), 0.8, 5.0)
		"cc_heap":
			m.size = v.call(1.6, 1.2, 1.4)
			for i in 6: m.at(v.call(-0.4 + (i % 3) * 0.42, 0.25 + (i / 3) * 0.42, 0.1 * (i % 2)), v.call(0, i * 23, 0)).box(z0, v.call(0.55, 0.42, 0.5), card.lightened((i % 3) * 0.07)).box(v.call(0, 0.215, 0), v.call(0.08, 0.01, 0.5), Color("d8c090")).at()
			for i in 3: m.bar(v.call(0.7 + i * 0.1, 0, 0.3), v.call(0.62 + i * 0.12, 1.4, 0.1), 0.05, card.darkened(0.1))
		"cc_cones":
			m.size = v.call(1.0, 0.9, 1.0)
			for q: Array in [[-0.28, 0.1], [0.3, -0.1], [0.05, 0.42]]: m.box(v.call(q[0], 0.03, q[1]), v.call(0.42, 0.05, 0.42), orange).cyl(v.call(q[0], 0.05, q[1]), 0.17, 0.04, 0.7, orange, 0, 0, 12).cyl(v.call(q[0], 0.33, q[1]), 0.12, 0.085, 0.16, white, 0, 0, 12)
		"cc_hoover":
			m.size = v.call(0.7, 1.1, 0.9)
			m.cyl(v.call(0, 0.1, 0), 0.3, 0.3, 0.6, steel, 0, 0, 14).ball(v.call(0, 0.72, 0), v.call(0.3, 0.16, 0.3), red).bar(v.call(0, 0.7, 0.2), v.call(0.3, 1.1, 0.45), 0.045, dark).bar(v.call(0.3, 1.1, 0.45), v.call(0.3, 0.06, 0.7), 0.035, steel).box(v.call(0.3, 0.05, 0.75), v.call(0.42, 0.08, 0.16), dark)
			for x: float in [-0.12, 0.12]: m.ball(v.call(x, 0.55, 0.28), v.call(0.05, 0.05, 0.03), white).ball(v.call(x, 0.55, 0.31), v.call(0.02, 0.02, 0.01), dark)
		"cc_panel":
			m.size = v.call(5.0, 0.9, 0.9)
			m.box(v.call(0, 0.42, 0), v.call(5.0, 0.84, 0.85), Color("2a3a6a"), 15).box(v.call(0, 0.86, 0), v.call(5.1, 0.05, 0.95), white).say(v.call(0, 0.45, 0.44), z0, "PLEASE HOLD YOUR COMMENTS", 0.26, Color("ffe08a"))
			for i in 3: m.bar(v.call(-1.6 + i * 1.6, 0.88, 0.1), v.call(-1.6 + i * 1.6, 1.16, -0.1), 0.015, steel).ball(v.call(-1.6 + i * 1.6, 1.18, -0.12), v.call(0.05, 0.05, 0.06), dark).cyl(v.call(-1.2 + i * 1.6, 0.88, 0.1), 0.05, 0.06, 0.16, Color("a8d8f0")).box(v.call(-1.6 + i * 1.6, 0.98, 0.32), v.call(0.6, 0.18, 0.02), white)
			for i in 3: m.say(v.call(-1.6 + i * 1.6, 0.98, 0.335), z0, ["HAL", "MS. QUILL", "BEEP"][i], 0.13, dark)
		"cc_ex":
			m.size = v.call(2.0, 1.9, 1.0)
			m.box(v.call(0, 0.35, 0), v.call(2.0, 0.7, 0.95), Color("1c2446")).box(v.call(0, 0.71, 0), v.call(2.06, 0.04, 1.0), gold).box(v.call(0, 0.42, 0.485), v.call(1.2, 0.24, 0.02), gold)
			for x: float in [-0.97, 0.97]:
				for z: float in [-0.44, 0.44]: m.bar(v.call(x, 0.7, z), v.call(x, 1.9, z), 0.018, gold)
			m.box(v.call(0, 1.92, 0), v.call(2.06, 0.05, 1.0), gold).light(v.call(0, 1.75, 0.3), Color("ffe8b8"), 0.7, 3.0)
			m.say(v.call(0, 0.42, 0.5), z0, ["THE BRIDGE", "THE SCRIPT", "THE HEAD", "THE THRONE", "THE GLOVE", "THE BEAST"][o.n], 0.16, dark)
			match int(o.n):
				0: m.box(v.call(0, 0.95, -0.2), v.call(1.4, 0.45, 0.3), steel).box(v.call(0.45, 0.88, 0.2), v.call(0.36, 0.3, 0.32), card).box(v.call(-0.3, 1.35, -0.3), v.call(0.9, 0.34, 0.03), Color("3a7ac8"), 0, 0.8)
				1: m.at(v.call(0, 1.05, 0), v.call(-55, 0, 0)).box(z0, v.call(0.75, 0.95, 0.05), white).say(v.call(0, 0.25, 0.03), z0, "EPISODE\nELEVEN", 0.13, dark).ball(v.call(0.2, -0.25, 0.02), v.call(0.14, 0.11, 0.01), Color("7a4a1e")).at()
				2: m.ball(v.call(0, 1.2, 0), v.call(0.36, 0.32, 0.36), steel).cyl(v.call(0, 0.98, 0), 0.4, 0.38, 0.08, steel).ball(v.call(-0.13, 1.18, 0.33), v.call(0.07, 0.07, 0.04), red, 0, 1.4).ball(v.call(0.13, 1.18, 0.33), v.call(0.07, 0.07, 0.04), red, 0, 1.4).bar(v.call(0, 1.5, 0), v.call(0, 1.75, 0), 0.015, steel)
				3: m.box(v.call(0, 0.98, 0), v.call(0.7, 0.14, 0.6), purple).box(v.call(0, 1.35, -0.26), v.call(0.7, 0.75, 0.1), purple).ball(v.call(-0.3, 1.76, -0.26), v.call(0.07, 0.07, 0.07), gold).ball(v.call(0.3, 1.76, -0.26), v.call(0.07, 0.07, 0.07), gold)
				4: m.bar(v.call(-0.5, 0.74, 0), v.call(-0.5, 1.2, 0), 0.08, white).ball(v.call(-0.5, 1.3, 0), v.call(0.12, 0.15, 0.08), white).box(v.call(0.35, 1.2, -0.1), v.call(0.7, 0.9, 0.08), Color("f0a0c0"), 15).box(v.call(0.35, 1.65, -0.08), v.call(0.74, 0.1, 0.12), gold)
				5: m.ball(v.call(0, 1.05, 0), v.call(0.26, 0.24, 0.42), Color("c8a060"), 15).ball(v.call(0, 1.4, 0.3), v.call(0.17, 0.17, 0.18), Color("c8a060"), 15).ball(v.call(0, 1.36, 0.48), v.call(0.07, 0.06, 0.09), Color("a88040")).ball(v.call(0, 1.38, 0.56), v.call(0.03, 0.025, 0.02), dark).bar(v.call(-0.12, 1.5, 0.28), v.call(-0.2, 1.72, 0.26), 0.03, Color("5aa86a")).bar(v.call(0.12, 1.5, 0.28), v.call(0.2, 1.72, 0.26), 0.03, Color("5aa86a")).cyl(v.call(0.55, 0.74, 0.2), 0.1, 0.1, 0.25, Color("7a4a1e"))
		"cc_buzzers":
			m.size = v.call(3.6, 1.1, 0.8)
			for x: float in [-1.2, 1.2]: m.box(v.call(x, 0.5, 0), v.call(0.9, 1.0, 0.7), Color("1c2c6a")).cyl(v.call(x, 1.0, 0), 0.2, 0.2, 0.06, steel).ball(v.call(x, 1.06, 0), v.call(0.15, 0.1, 0.15), red, 0, 1.0).say(v.call(x, 0.55, 0.36), z0, "?", 0.6, Color("ffe08a"), "title")
			m.box(v.call(0, 2.35, -0.3), v.call(3.4, 0.6, 0.1), Color("1c2c6a")).say(v.call(0, 2.35, -0.24), z0, "QUASAR QUIZ", 0.42, Color("ffe08a"), "title")
			for x: float in [-1.65, 1.65]: m.bar(v.call(x, 0, -0.3), v.call(x, 2.6, -0.3), 0.04, steel)
			m.light(v.call(0, 2.0, 0.9), Color("a0b8ff"), 0.9, 4.0)
		"cc_stage":
			m.size = v.call(12.0, 0.4, 2.6)
			m.box(v.call(0, 0.2, 0), v.call(12.0, 0.4, 2.6), Color("4a3a5a"), 1).box(v.call(0, 0.2, 1.31), v.call(12.0, 0.3, 0.03), gold)
			for i in 30: m.bar(v.call(-5.8 + i * 0.4, 0.4, -1.1), v.call(-5.8 + i * 0.4, 2.55, -1.1), 0.2, Color("7a2a8a").darkened(0.14 * (i % 2)), 15, 0, 7)
			m.say(v.call(0, 1.75, -0.84), z0, "COSTUME CONTEST", 0.62, Color("ffe08a"), "title")
			for i in 12: m.ball(v.call(-5.5 + i, 0.45, 1.2), v.call(0.08, 0.08, 0.08), Color("fff0c0"), 0, 2.0)
			m.light(v.call(-3.4, 2.2, 1.0), Color("ff90d8"), 1.1, 6.0).light(v.call(3.4, 2.2, 1.0), Color("90c0ff"), 1.1, 6.0)
		"cc_runway":
			m.size = v.call(2.6, 0.4, 3.6)
			m.box(v.call(0, 0.2, 0), v.call(2.6, 0.4, 3.9), Color("8a6aaa"), 1)
			for i in 5:
				for x: float in [-1.22, 1.22]: m.ball(v.call(x, 0.44, -1.6 + i * 0.8), v.call(0.07, 0.07, 0.07), Color("fff0c0"), 0, 2.2)
		"cc_chips":
			m.size = v.call(2.2, 0.5, 1.6)
			m.cyl(z0, 0.95, 1.05, 0.45, Color("3a8ac8"), 0, 0, 20).cyl(v.call(0, 0.36, 0), 0.98, 0.98, 0.04, Color("e8b84a"), 0, 0, 20)
			for i in 26: m.at(v.call(cos(i * 2.4) * (0.2 + (i % 5) * 0.16), 0.44, sin(i * 2.4) * (0.2 + (i % 5) * 0.16)), v.call(i * 37, i * 61, 0)).box(z0, v.call(0.16, 0.02, 0.13), Color("f0c860").darkened((i % 3) * 0.08)).at()
			m.bar(v.call(0.5, 0.4, 0.2), v.call(0.95, 1.1, 0.1), 0.03, red)
		"cc_sew":
			m.size = v.call(1.6, 0.9, 0.8)
			m.box(v.call(0, 0.76, 0), v.call(1.6, 0.06, 0.8), Color("8a6440"), 1)
			for x: float in [-0.7, 0.7]: m.box(v.call(x, 0.37, 0), v.call(0.06, 0.74, 0.7), Color("6a4a2c"), 1)
			m.at(v.call(-0.45, 0.82, 0), v.call(0, 0, 0)).cyl(z0, 0.15, 0.15, 0.09, steel, 0, 0, 14).cyl(v.call(0, 0.01, 0), 0.08, 0.08, 0.09, dark).at().cyl(v.call(-0.1, 0.79, 0.15), 0.06, 0.05, 0.2, white).cyl(v.call(-0.1, 0.99, 0.15), 0.04, 0.01, 0.08, orange).bar(v.call(0.2, 0.82, -0.1), v.call(0.5, 0.82, 0.15), 0.02, steel).bar(v.call(0.2, 0.82, 0.15), v.call(0.5, 0.82, -0.1), 0.02, steel).box(v.call(0.55, 0.85, 0.05), v.call(0.3, 0.14, 0.3), card)
			m.light(v.call(0, 1.5, 0.3), Color("ffd890"), 0.7, 3.0)
		"cc_mega": # what Trent's been building since March
			m.size = v.call(2.6, 3.0, 1.6)
			m.box(v.call(0, 1.5, 0), v.call(1.7, 1.5, 1.0), Color("8a8f98")).box(v.call(0, 1.6, 0.51), v.call(1.1, 0.7, 0.04), dark).box(v.call(0, 1.6, 0.54), v.call(0.9, 0.12, 0.02), red, 0, 1.6).box(v.call(0, 2.6, 0), v.call(0.9, 0.6, 0.8), Color("a8adb4")).box(v.call(0, 2.98, 0), v.call(1.7, 0.08, 1.3), dark).box(v.call(0, 3.18, 0), v.call(0.95, 0.36, 0.8), dark).box(v.call(0, 3.06, 0), v.call(1.0, 0.1, 0.85), Color("6a2f36"))
			for x: float in [-1.0, 1.0]: m.ball(v.call(x * 0.2, 2.62, 0.42), v.call(0.1, 0.07, 0.03), Color("ffd84a"), 0, 1.8).box(v.call(x * 1.15, 1.85, 0), v.call(0.6, 0.6, 0.8), Color("a8adb4")).box(v.call(x * 1.2, 1.1, 0.1), v.call(0.4, 1.0, 0.5), Color("8a8f98")).box(v.call(x * 0.45, 0.4, 0), v.call(0.5, 0.8, 0.7), Color("6a6f78"))
			m.say(v.call(0, 1.2, 0.52), z0, "MEGATRENT", 0.24, dark).light(v.call(0, 2.0, 1.0), Color("ff9080"), 0.6, 3.0)
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "cc_norm": return false
	m.cyl(Vector3(0, y - 0.015, 0), 0.27, 0.27, 0.025, Color("5a3a9a"), 15, 0, 20).cyl(Vector3(0, y, 0), 0.165, 0.14, 0.17, Color("5a3a9a"), 15, 0, 18).cyl(Vector3(0, y + 0.005, 0), 0.17, 0.165, 0.045, Color("ffd83a"), 0, 0, 18)
	m.box(Vector3(0, y + 0.1, 0.155), Vector3(0.17, 0.1, 0.02), Color("f0ece0")).box(Vector3(0, y + 0.135, 0.167), Vector3(0.17, 0.03, 0.005), Color("c83a32")).say(Vector3(0, y + 0.09, 0.17), Vector3.ZERO, "NORM", 0.06, Color("26242c"))
	return true


# ================================================================ who's about

## The line outside, and everybody inside. `empty` is after hours.
static func crowd(p: Place, step := "") -> void:
	for n: String in p.folk.keys(): p.drop(n)
	var night := step in ["cc_night", "cc_sew"]
	if night:
		if step == "cc_sew":
			p.person("Kiran", 7.4, 29.4, 0, "lie")
			p.person("Regular Steve", 13.6, 34.4, 200)
		return
	p.person("Linda", 31.2, 40.0, 40, "sit")
	p.person("Deb", 28.6, 28.6, 0)
	if step == "cc_line": # it goes back a long way
		var l := [["Doug", 26.6], ["Wing Lady", 24.0], ["A Knight", 21.4], ["The Dinosaur", 18.8], ["An Elf", 16.2], ["Photographer", 13.8], ["Regular Steve", 11.4], ["Walt", 8.8]]
		for q: Array in l: p.person(q[0], q[1], 39.4, 90)
		return
	p.person("Walt", 17.0, 33.2, 90, "sit")
	p.person("Swag Lady", 26.0, 12.2, 0)
	p.person("Nacho Man", 41.0, 12.2, 0)
	p.person("Reginald", 27.4, 21.6, 0)
	p.person("Kiran", 38.6, 21.6, 0, "bored")
	p.person("Doug", 34.8, 30.8, 200)
	p.person("Wing Lady", 30.6, 16.0, 60)
	p.person("A Knight", 36.0, 16.2, 330)
	p.person("The Dinosaur", 41.0, 19.8, 270)
	p.person("Photographer", 36.0, 24.4, 300)
	p.person("An Elf", 24.8, 20.4, 90)
	p.person("Regular Steve", 30.4, 24.0, 20)
	p.person("Ms. Quill", 14.0, 12.6, 0)
	p.person("Hal Brandt", 12.4, 12.6, 0)
	p.person("Lieutenant Colander", 15.6, 12.6, 0)
	p.person("Some Kid", 53.6, 34.6, 0)
	p.person(TRENT, 49.4, 24.2, 180)
	p.person(KYLE, 47.0, 24.6, 140)
	p.person(OTHER, 48.2, 25.2, 160)
	p.person(CANE, 54.6, 22.6, 220)
	if step == "cc_sunday":
		for q: Array in [["Reginald", 44.8, 29.2, 60], ["Ms. Quill", 57.4, 30.0, 300], ["Some Kid", 57.4, 31.6, 280], ["Hal Brandt", 44.2, 30.4, 90], ["Kiran", 45.4, 34.4, 60], ["Regular Steve", 47.0, 34.8, 50], ["Doug", 55.7, 35.4, 320], ["The Dinosaur", 58.4, 34.4, 300], ["An Elf", 57.0, 35.2, 310], ["Photographer", 53.8, 34.6, 330]]: p.person(q[0], q[1], q[2], q[3], "cheer" if q[0] == "Regular Steve" else "stand")
		for n: String in [TRENT, KYLE, OTHER, CANE]: p.drop(n)


static func people(p: Place) -> void:
	if p.key == "concon": crowd(p, G.step_id if G.step_id.begins_with("cc_") else "")
	elif p.key == "pudding" and open() and G.special == "" and not p.things.has("cc_flyer"):
		p.put("cc_linesign", 63.4, 65.6, 330, {"t": "CONCON\nEVERY WEEKEND"}, u("cc_flyer", "ConCon shuttle", "", {"reach": 1.8}))
		p._mark_paths()


static func verb(id: String) -> String:
	return {"cc_flyer": "Go to ConCon", "cc_bus": "Take the shuttle home", "cc_board": "Look at the events", "cc_tote": "Fill a tote", "cc_nachos": "Buy nachos", "cc_mic": "Ask a question", "cc_quiz": "Play the Quasar Quiz", "cc_runway": "Walk the runway", "cc_sew": "Make a costume", "cc_front32": "", "cc_ex0": "Read about it", "cc_ex1": "Read about it", "cc_ex2": "Read about it", "cc_ex3": "Read about it", "cc_ex4": "Read about it", "cc_ex5": "Read about it"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if not id.begins_with("cc_"): return false
	var c := ConCon.new(st)
	if id.begins_with("cc_ex"):
		await c.read(int(id.right(1)))
		return true
	var free: bool = not G.step_id.begins_with("cc_")
	match id:
		"cc_flyer": await st._travel("concon", "curb")
		"cc_bus":
			if free: await st._travel("pudding", "busstop")
			else: c.g.bark("It's the shuttle. It goes home. I've only just got here.")
		"cc_board", "cc_tote", "cc_nachos", "cc_mic", "cc_quiz", "cc_runway", "cc_sew":
			if free: await c.hub(id)
			else: c.g.bark({"cc_board": "\"TOTES. NACHOS. QUESTIONS. QUIZ. COSTUMES.\" It's my whole LIFE, in a list.", "cc_tote": "I've got a tote. It's got a tote in it.", "cc_nachos": "Not now. I'd only DROP them.", "cc_mic": "It's not on. I said \"hello\" into it. It didn't say anything back.", "cc_quiz": "The buzzers are locked. I pressed them anyway. I made the noise.", "cc_runway": "It's a small road, for clothes.", "cc_sew": "Tape. Scissors. Glue. That's three of the four things you need."}[id])
		_: return false
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != "concon" or not TALK.has(who): return false
	await ConCon.new(st).natter(who)
	return true


func natter(who: String) -> void:
	var l: Array = TALK[who]
	var n := int(G.looked.get("cc_t_" + who, 0))
	G.looked["cc_t_" + who] = n + 1
	await talk(l[n % l.size()])
	if open() and not G.step_id.begins_with("cc_"): await ConBook.ask(self, who)


## Everybody there, for a step in the story: `more` are the ones with something particular to say.
func folk(more := {}) -> Dictionary:
	var d := {}
	for who: String in TALK: d["@" + who] = func() -> void: await natter(who)
	d.merge(more, true)
	return d


func read(i: int) -> void:
	var new: bool = not G.looked.has("cc_ex%d" % i)
	G.looked["cc_ex%d" % i] = 1
	await talk([["Norb", EXHIBITS[i][1]]])
	if new:
		var n := known().size() / 2
		g.ui.toast("Quasar facts: %d of %d" % [n * 2, 12], "It'll rule out half the answers, in the Quiz." if n < 6 else "I know everything there is to know. It took fifteen minutes.", UI.GREEN)


# ================================================================ after the weekend

func hub(id: String) -> void:
	_hat()
	if id != "cc_board":
		var w: String = {"cc_tote": "tote", "cc_nachos": "nachos", "cc_mic": "comment", "cc_quiz": "quiz", "cc_runway": "runway", "cc_sew": "costume"}[id]
		await event(w)
		G.save()
		return
	while true:
		var i := int(await g.play(Board.new()))
		if i < 0: return
		if i == 99: await g.play(ConBook.Book.new())
		elif i < ConGames.LIST.size(): await event(ConGames.LIST[i][0])
		else: await weekend()
		G.save()
		if g.robot: return


## For beating all five of them.
func _hat() -> void:
	if int(box().get("wins", 0)) >= LADDER.size() and "cc_norm" not in G.owned and not Loot.words("cc_norm").is_empty(): s._new_hat("cc_norm")


## Three events out of the hat, one after the other, against somebody. There's always somebody better.
func weekend() -> void:
	var b := box()
	var n := int(b.get("wins", 0))
	var them := rival()
	var l: Array = ConGames.LIST.map(func(q: Array) -> String: return q[0])
	l.shuffle()
	g.face(g.norb, g.place.folk.get(them[0], g.norb))
	await talk([[them[0], them[2]]])
	var sum := 0.0
	for i in 3:
		await g.ui.title("EVENT %d OF 3" % (i + 1), ConGames.LIST.filter(func(q: Array) -> bool: return q[0] == l[i])[0][1], 0.1 if g.robot else 1.4)
		sum += await event(l[i])
	var need: float = them[1]
	b["pass"] = maxf(float(b.get("pass", 0.0)), snappedf(sum, 0.01))
	if sum < need:
		Sound.play("bad")
		if n >= LADDER.size():
			b["reign"] = 0
			b["next"] = (int(b.get("next", 0)) + 1) % LADDER.size()
		await talk([["Norb", "%d points. They got %d. I want a recount." % [roundi(sum * 100), roundi(need * 100)]], [them[0], "Same time in ten minutes?"]])
		return
	Sound.play("win")
	b["wins"] = n + 1
	Flyer.tell("pass", {})
	await talk([[them[0], them[3]], ["Norb", "%d to %d. Write it DOWN, Deb." % [roundi(sum * 100), roundi(need * 100)]]])
	G.cred += 2
	if n + 1 == LADDER.size():
		_hat()
		await talk([["Linda", "That's yours, sweetheart. We passed the hat. We've all been calling you it for so long."]])
	elif n + 1 < LADDER.size(): g.ui.toast("Weekend pass: %d of %d" % [n + 1, LADDER.size()], "Next up: %s. %d to beat." % [LADDER[n + 1][0], roundi(LADDER[n + 1][1] * 100)], UI.AMBER)
	else:
		b["reign"] = int(b.get("reign", 0)) + 1
		b["reigned"] = maxi(int(b.get("reigned", 0)), int(b.reign))
		b["next"] = (int(b.get("next", 0)) + 1 + randi() % 3) % LADDER.size()
		g.ui.toast("Still the champion: %d in a row" % int(b.reign), "Next up: %s. %d to beat." % [rival()[0], roundi(rival()[1] * 100)], UI.AMBER)


## Who's next on the pass, as in LADDER. When he's beaten them all they come back in any order, and ask for a bit more every time.
static func rival() -> Array:
	var b := box()
	var n := int(b.get("wins", 0))
	if n < LADDER.size(): return LADDER[n]
	var who: String = LADDER[int(b.get("next", 3)) % LADDER.size()][0]
	return [who, minf(2.4 + 0.05 * int(b.get("reign", 0)), 2.8), BACK[who][0], BACK[who][1]]


static func medal(id: String) -> bool: return ConBook.full() if id == "cc_book" else id == "cc_reign" and int(box().get("reigned", 0)) >= 3


static func play(_which: String, _o := {}) -> Mini: return Board.new()


## What's on, what he's got for it, and a way to sign up.
class Board extends Mini:
	var at_ := 0

	func auto() -> void: end(ConGames.LIST.size() if o.is_empty() else -1.0)

	func rolls() -> Array: return ["up", "down"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or (e is InputEventKey and e.echo): return
		var n := ConGames.LIST.size() + 1
		if e is InputEventMouseMotion:
			for i in n:
				if row(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_back"): end(-1.0)
		elif e.is_action_pressed("g_right") or e.is_action_pressed("g_left"): end(99.0)
		elif e.is_action_pressed("g_down"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_up"): at_ = (at_ + n - 1) % n
		elif pressed(e): end(at_)
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	func row(i: int) -> Rect2: return Rect2(area.position + Vector2(24, 60 + i * 52), Vector2(832, 47))

	func _draw() -> void:
		corner = false # there's something there already
		frame("WHAT'S ON", "%s to play   Left or right: the autograph book   %s to leave" % [Controls.key("use"), Controls.key("back")])
		draw_string(Kit.bold, area.position + Vector2(400, 40), "Autographs: %d of %d" % [ConCon.box().get("book", []).size(), ConBook.PAGES.size()], HORIZONTAL_ALIGNMENT_RIGHT, 456, 23, UI.AMBER)
		for i in ConGames.LIST.size() + 1:
			var r := row(i)
			var last := i == ConGames.LIST.size()
			draw_rect(r, Color(0.54, 1.0, 0.78, 0.16) if i == at_ else Color(1, 0.86, 0.4, 0.07) if last else Color(1, 1, 1, 0.04))
			draw_rect(r, UI.GREEN if i == at_ else UI.LINE, false, 1.5)
			if last:
				var them := ConCon.rival()
				text(r.position + Vector2(64, 31), "WEEKEND PASS", 24, UI.AMBER, Kit.bold)
				text(r.position + Vector2(270, 31), "Three events, against %s. %d to beat." % [them[0], roundi(them[1] * 100)], 20, UI.TEXT)
				if ConCon.box().has("pass"): text(r.position + Vector2(730, 31), "best %d" % roundi(float(ConCon.box().get("pass", 0.0)) * 100), 20, UI.DIM)
				continue
			var q: Array = ConGames.LIST[i]
			var k := ConCon.best(q[0])
			var c: Color = [Color("33363a"), Color("4a9a5a"), Color("c83a32"), Color("3a7ac8")][ConCon.ribbon(k)]
			for x: float in [-6.0, 6.0]: draw_rect(Rect2(r.position + Vector2(30 + x - 4, 24), Vector2(8, 20)), c)
			draw_circle(r.position + Vector2(30, 20), 14, c)
			if k > 0.0: draw_circle(r.position + Vector2(30, 20), 7, Color("f0ece0"))
			text(r.position + Vector2(64, 31), q[1], fit(Kit.bold, q[1], 24, 196), UI.TEXT, Kit.bold)
			text(r.position + Vector2(270, 31), q[2], fit(Kit.ui, q[2], 20, 450), UI.DIM)
			if k > 0.0: text(r.position + Vector2(730, 31), "best %d" % roundi(k * 100), 20, UI.AMBER)
