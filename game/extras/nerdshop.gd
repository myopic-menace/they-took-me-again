class_name NerdShop
extends RefCounted
## The Longest Box: a real comic shop, in the new part of town. Odette's sister Odile runs it, and she's LOUD. Comics and
## figures the truck hasn't got (comics.gd has them, as MORE and TOYS2), Big Heads in blind boxes that he can lift and shake,
## things for the lair (lair.gd, the THINGS with -4), a job looking for faults in comics, and a table to play Goblin Tax at.
## Kept in Extras.box("nerd"): "heads" {id: how many}, "games" {id: true}, "shelf" the boxes that are out, "know" what he's
## worked out about them, "goes", "won" {who: times}, "right" Barnaby's questions, "graded", "next" when there's more to grade.

const KEEPS := ["nerd"]
const AT := Vector2i(4, 8) # its corner in up_town
const NEWS := {"nerd": {"when": ["card", 12], "in": "up_town", "thing": "nd_door", "say": ["The Longest Box", "A whole BUILDING of comics. There's a table, and people sitting at it."], "c": "ffb070"}}
const NAMES := {"Odile": "ffb0c8", "Barnaby": "b8d0a0", "Tilly": "ffd86a"}
const LOOKS := {
	"Odile": {"skin": "8a5a3c", "hair": "d8d4d0", "hair_style": "bun", "top": "d83a6a", "coat": "e8b830", "legs": "4a2a5a", "belly": 0.15, "glasses": "e8b830"},
	"Barnaby": {"skin": "e0b090", "hair": "5e3420", "hair_style": "pony", "top": "2a2a30", "legs": "4a5058", "belly": 0.35, "beard": "full", "beard_c": "6a4a34", "jowl": 0.4},
	"Tilly": {"skin": "d89a70", "hair": "3a2a24", "hair_style": "long", "top": "3a8a5a", "legs": "3a5a9a", "tall": 0.72},
}
const HATS := [["nd_visor", "The Dealer's Visor", "Everything's green. I can see who's lying. It's everybody.", "won"]]
const MEDALS := {
	"nd_all": ["The Other Twenty Four", "Every one the shop's got. I've got no closure left.", "Collect every comic that only the shop sells."],
	"nd_heads": ["Head Of The Collection", "Twelve big heads. Thirteen, counting mine.", "Collect every Big Head."],
	"nd_tax": ["Goblin Accountant", "I've beaten a man, a child and a businesswoman. In THAT order of difficulty.", "Beat everybody at the table at Goblin Tax."],
	"nd_true": ["Verified", "Barnaby's put it in writing. It says \"He's all right.\"", "Answer eight of Barnaby's questions."],
}
const FACTS := [
	"Board games are older than writing. Somebody was losing before anybody could write DOWN that they were.",
	"A twenty sided die was found in Egypt. It's two thousand years old. Somebody rolled a ONE on it. You can tell.",
	"The two opposite sides of a die always add up to seven. I've checked every die in the house. It's one die.",
	"I don't have a favorite comic. I have a favorite, and forty seven that KNOW they aren't.",
	"If you shake a box and it's silent, it's either empty, or it's listening.",
	["@Odile", "You sell it cheaper on a Tuesday. I've got a chart. ...It's Tuesday every time I look at it."],
	["@Odile", "Technically, shouting's only talking, with confidence."],
	["@Barnaby", "You say \"actually\". I say \"technically\". There's a difference. Technically."],
	["@Barnaby", "A ponytail's a cape that's given up. I say that with respect."],
	["@Tilly", "In MY day, we had to lose at games in the snow."],
	["@Tilly", "Never play a child at dice. They've got nothing to lose. I've got a TENDER riding on it."],
	["up_town", "This street wasn't here. I'm not saying it's new. I'm saying nobody TOLD me."],
]
const EXPLAINS := {"@Barnaby": [["There are three kinds of fan. The ones who read it. The ones who've read it twice.", "And the ones who wrote in, to say that a cape can't DO that. I've had two replies."]]}

## Big Heads: [id, name, how heavy (0 to 2), what it does when it's shaken (0 to 3), colors, what he says]. No two are alike.
const HEADS := [
	["gary", "The Invisible Gary", 0, 0, ["8fb0a8", "f0ece0"], "It's an empty box. It's not a mistake. Read the lid."],
	["mom", "Moon Mom", 0, 1, ["e0b090", "8a4a2a"], "She's got a glass helmet. It's got a smudge. I'm not cleaning it. That'd be HER job."],
	["vex", "Captain Vex", 0, 2, ["e0b090", "e8c848"], "His head's bigger than his ship. It always was."],
	["duck", "Law Duck", 0, 3, ["f0e0a0", "f4f4f0"], "The wig comes off. I put it back. He'd want me to say I saw nothing."],
	["beige", "The Beige Avenger", 1, 0, ["d8c8a8", "a89878"], "I put it down, and I couldn't find it. It was in my hand."],
	["night", "Knight Shift", 1, 1, ["a8b0b8", "c83a34"], "The visor goes up. There's a tiny tired man in there."],
	["snail", "The Fastest Snail", 1, 2, ["c8a070", "d8483a"], "It's a big head on a snail. It's just a LARGER snail."],
	["horse", "Horse", 1, 3, ["a87850", "4a3428"], "He's looking past me. He's looking at something better."],
	["foot", "Bigfoot", 2, 0, ["7a5638", "c89a78"], "It's a big head on Bigfoot. His feet look normal. They've RUINED him."],
	["salt", "The Salt", 2, 1, ["f4f4f0", "9aa0a6"], "It's a salt shaker with a face. It's worse with a face."],
	["gramp", "Robot Grandpa", 2, 2, ["a8b0b8", "f0ece0"], "One of the bits that rattles isn't meant to. It's traditional."],
	["ham", "Detective Ham", 2, 3, ["e89aa0", "4a4850"], "A big head. On a ham. The ham was ALL head."],
	["norb", "...Him", 3, 4, ["e0b090", "2a2a30"], "It's me. It's got the coat. It's got the robe. Who's making these?"],
]
const WEIGHS := ["light", "middling", "heavy", "warm"]
const SOUNDS := ["nothing", "a clink", "a rattle", "a thud", "a HUM"]
const HEAD_COST := 5
## Real ones. [id, name, dollars, the box's colors, what it says on the front, what he says about it, and again]
const GAMES := [
	["envoy", "Envoy", 35, ["1c2a4a", "e8b870"], "TALK FIRST", ["Envoy. It's about going to other worlds, and being POLITE to them. I'd have to bring a manual.", "You win it by listening. I skipped that part. It turned out that was all the parts.", "I shook hands with a cloud. It took me nine tries. We're pen pals now."]],
	["fleet", "Fleet", 35, ["12181f", "5ad0ff"], "SPACE. WITH SHIPS IN IT", ["Fleet. You're in charge of ships. I've been in charge of a bathtub. I know what I'm doing.", "I've got to the first screen nine times. I just like the first screen.", "It's still in the wrap. Two of me are arguing about it. One of them's got scissors."]],
]
const PRICES := {"tall": 30, "bigdie": 25, "tapes": 25, "vexman": 30, "grail": 120}
const TITLES := {"nd_shelf": "The good shelf", "nd_games": "Boxed games"}


static func box() -> Dictionary: return Extras.box("nerd")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func num(k: String) -> int: return int(box().get(k, 0))
static func ready() -> bool: return G.did("files") and G.hero == "Norb" and G.special == ""
static func head(id: String) -> Array: return HEADS.filter(func(q: Array) -> bool: return q[0] == id)[0]
static func heads() -> int: return sub("heads").size()
static func spare() -> int: return sub("heads").values().reduce(func(n: int, v: Variant) -> int: return n + int(v) - 1, 0)
static func soon(k: String, longest: float) -> bool: return G.seconds < float(box().get(k, 0.0)) and float(box().get(k, 0.0)) < G.seconds + longest + 1.0


static func medal(id: String) -> bool:
	match id:
		"nd_all": return ComicBooks.books2() >= 24
		"nd_heads": return heads() >= HEADS.size()
		"nd_tax": return sub("won").size() >= 3
		"nd_true": return num("right") >= 8
	return false


static func left() -> Array:
	return [["The shop's comics", ComicBooks.books2(), 24, "The rack in The Longest Box changes every few minutes.", "There's a comic shop in the new part of town."], ["Big Heads", heads(), HEADS.size(), "Lift the box. Shake the box. Look at the chart.", "They're in little boxes, in the comic shop."]]


# ================================================================ where it is

## Twelve by eight, with the door at the front, in the middle. uptown.gd calls this, once there's ground to put it on.
static func build(p: Place, x := AT.x, z := AT.y) -> void:
	var u := func(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
	p.house("nd", x, z, 12, 8, {"c": "7a3a5a", "p": 13, "rc": "4a3a4a", "roof": "flat"})
	p.room("nd", "The Longest Box", x, z, 12, 8, Color("8a6a4a"), 1, Color("5a6a8a"), 8)
	p.door(x + 5, z + 8, 0, {"id": "nd_door", "name": "The Longest Box", "c": "e8b830"})
	p.window(x + 1, z + 8, 0, 3)
	p.window(x + 8, z + 8, 0, 3)
	p.window(x + 12, z + 3, 1, 3)
	p.put("board", x + 6.0, z + 8.1, 0, {"t": "THE LONGEST BOX", "w": 7.0, "c": "d83a6a", "tc": "ffe8a0", "glow": "ffc0d8"}, {"free": true})
	p.set_meta("nd_roof", p.put("nd_roof", x + 6.0, z + 8.2, 0, {}, {"free": true, "y": 3.05}))
	p.put("sign", x + 1.6, z + 10.2, 0, {"t": "THE TRUCK\nGREW UP", "w": 2.0, "h": 1.0, "px": 0.3, "c": "d83a6a"}, u.call("nd_sign", "Sign", "\"THE TRUCK GREW UP.\" Nobody asked the truck."))
	p.put("cx_rack", x + 1.5, z + 0.45, 0, {"n": 2}, u.call("nd_rack", "The shop's rack", "", {"reach": 1.7}))
	p.put("cx_rack", x + 3.7, z + 0.45, 0, {"n": 3}, u.call("nd_rack2", "The shop's rack", "", {"reach": 1.7}))
	p.put("nd_glass", x + 6.1, z + 0.45, 0, {}, u.call("nd_glass", "The tall glass", "", {"reach": 1.7}))
	p.put("nd_heads", x + 8.4, z + 0.45, 0, {}, u.call("nd_heads", "Big Heads", "", {"reach": 1.7}))
	p.put("nd_games", x + 10.5, z + 0.45, 0, {}, u.call("nd_games", "Boxed games", "", {"reach": 1.7}))
	p.put("nd_shelf", x + 0.45, z + 3.6, 90, {}, u.call("nd_shelf", "The good shelf", "", {"reach": 1.7}))
	p.put("nd_desk", x + 1.5, z + 6.4, 90, {}, u.call("nd_desk", "The grading desk", "", {"reach": 1.7}))
	p.put("nd_table", x + 5.2, z + 4.0, 0, {}, u.call("nd_table", "The table", "", {"reach": 1.9}))
	p.put("bar", x + 9.7, z + 5.4, 0, {"w": 2.6, "c": "d83a6a", "till": 1, "p": 1})
	p.put("cx_long", x + 8.4, z + 2.9, 90, {"n": 1}, u.call("nd_long", "A longbox", "It's just the lids. It's a longbox of lids. ...It's got a LID on."))
	p.put("tube", x + 3.5, z + 4.0, 0, {}, {"free": true})
	p.put("tube", x + 8.5, z + 4.0, 0, {}, {"free": true})
	p.spots.merge({"nerd": Vector3(x + 5.5, 0, z + 9.4), "nerdin": Vector3(x + 5.5, 0, z + 6.6)})


static func people(p: Place) -> void:
	if p.key == "basement" and p.things.has("lr_tall") and str(box().get("shown", "")) != on_shelf(): # there's somebody new on it
		box()["shown"] = on_shelf()
		var a: Array = Lair.sub("at").tall
		Lair._put(p, "tall", a[0], a[1], a[2])
	if not p.things.has("nd_table") or p.things.has("@Odile"): return
	var at: Vector3 = p.things.nd_table.at
	p.person("Odile", at.x + 4.5, at.z + 0.4, 0)
	p.person("Barnaby", at.x - 1.25, at.z - 0.1, 90)
	p.person("Tilly", at.x + 0.2, at.z - 0.95, 0)


## The big one over the door's in the way once he's inside.
static func tick(g: Game, _dt: float) -> void:
	if g.place == null or not g.place.has_meta("nd_roof") or g.norb == null: return
	var n: Node3D = g.place.get_meta("nd_roof")
	if is_instance_valid(n): n.visible = g.norb.position.z > n.position.z or absf(g.norb.position.x - n.position.x) > 6.2


static func on_shelf() -> String:
	return ",".join(ComicBooks.TOYS2.map(func(q: Array) -> String: return q[0]).filter(func(id: String) -> bool: return ComicBooks.sub("figs").has(id))) + ";" + ",".join(sub("heads").keys()) + ";" + ",".join(sub("games").keys())


static func verb(id: String) -> String:
	return {"nd_rack": "Look through the rack", "nd_rack2": "Look through the rack", "nd_glass": "Look at the figures", "nd_heads": "Shake the boxes", "nd_games": "Look at the games", "nd_shelf": "Look at the good shelf", "nd_desk": "Grade some comics", "nd_table": "Sit in on Goblin Tax", "lr_tall": "Look along the shelf", "lr_bigdie": "Roll it", "lr_vexman": "Salute", "lr_grail": "Breathe in"}.get(id, "")


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "nd_visor": return false
	m.at().cyl(Vector3(0, y - 0.04, 0), 0.19, 0.19, 0.05, Color("26262c"), 0, 0, 14).at(Vector3(0, y - 0.02, 0.2), Vector3(12, 0, 0)).soft(Vector3.ZERO, Vector3(0.32, 0.015, 0.2), 0.05, Color("3aa85a")).at()
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"@Odile": await _odile(s)
		"@Barnaby": await _barnaby(s)
		"@Tilly": await g.talk([["Tilly", _tilly()]])
		"nd_rack", "nd_rack2": await _comics(s, 0)
		"nd_glass": await _comics(s, 6)
		"nd_heads": await _heads(s)
		"nd_games": await _sell(s, true)
		"nd_shelf": await _sell(s, false)
		"nd_desk": await _grade(s)
		"nd_table": await _table(s)
		"lr_tall":
			if sub("heads").is_empty() and sub("games").is_empty() and ComicBooks.toys2() == 0: g.bark("It's very tall, and there's nothing on it. Like me.")
			else:
				var l: Array = []
				for k: String in sub("heads"): l.append(head(k)[5])
				for q: Array in GAMES: if sub("games").has(q[0]): l += q[5]
				for q: Array in ComicBooks.TOYS2: if ComicBooks.sub("figs").has(q[0]): l.append(q[6])
				g.bark(Fresh.of(l))
		"lr_bigdie":
			Sound.play("thud")
			var n := randi_range(1, 20)
			g.bark("A twenty. I'm done for the day." if n == 20 else ("A one. Of course. It's not a die, it's a biography." if n == 1 else ["%d. That's a pass. What was I TRYING to do?", "%d. I add my charm. ...%d.", "It's under the bed. I'm calling it %d."][n % 3] % ([n, n] if n % 3 == 1 else [n])))
		"lr_vexman": g.bark(Fresh.of(["He's cardboard. He's still the first one in this house to look me in the eye.", "At ease, Captain. ...He IS at ease. He's leaning.", "Mom said good morning to him. TWICE."]))
		"lr_grail":
			G.nerve = 1.0
			g.bark(Fresh.of(["Captain Vex, number one. The first printing. He's got the wrong number of fingers. They fixed it in the second.", "I don't touch it. I breathe NEAR it.", "It's signed. It's signed by the horse."]))
		_: return false
	return true


static func _tilly() -> String:
	return Fresh.of(["I'm nine. I've been nine for ages.", "I've got six dollars, and it's all his.", "You blink when you've got goblins. Everybody does. YOU do it with your whole coat.", "My mom thinks this is piano."])


static func _comics(s: Story, at: int) -> void:
	await _met(s)
	ComicBooks.box()["shop"] = true
	await ComicBooks._shop(s, at, "s_")


static func _met(s: Story) -> void:
	if box().has("met"): return
	box()["met"] = true
	await s.g.talk([["Odile", "WELCOME! To The Longest Box! Don't be shy! You've got the look of a man with a LIST!"], ["Norb", "...You look like the lady in the truck."], ["Odile", "That's Odette! My sister! She went to work in a museum, and I went to work in a CIRCUS!"], ["Norb", "And then you both sold comics."], ["Odile", "We both wanted to see people's FACES! She just doesn't want to hear them!"]])


static func _odile(s: Story) -> void:
	var g := s.g
	if not box().has("met"):
		await _met(s)
		return
	if await _swap(s): return
	var l: Array = [
		[["Odile", "I used to guess people's weight! For a dollar!"], ["Norb", "Don't."], ["Odile", "I wouldn't DREAM of it!"], ["Odile", "...It's mostly the coat, isn't it?"], ["Norb", "It's ENTIRELY the coat."]],
		[["Odile", "Odette says I'm bad for the paper! All the SHOUTING!"], ["Norb", "Is that true?"], ["Odile", "They curl a bit!"]],
		[["Norb", "Did you ever put your head in a lion?"], ["Odile", "Once! He was very good about it!"], ["Odile", "He had a cold!"]],
		[["Odile", "See that table? It's lost me nine hundred dollars! They sit there ALL DAY! They've bought ONE FIZZ!"], ["Norb", "Why don't you move them on?"], ["Odile", "Have you ever run a shop with nobody IN it?"]],
		[["Odile", "She sends me a card at Christmas! Odette! There's nothing written in it!"], ["Norb", "That's sad."], ["Odile", "It's in a bag! With a BOARD! That's how she says it!"]]]
	var n := num("chat")
	box()["chat"] = n + 1
	await g.talk(l[n % l.size()])


## Barnaby doesn't think anybody's read them. So he asks.
static func _barnaby(s: Story) -> void:
	var g := s.g
	var read: Array = ComicBooks.sub("own").keys().filter(func(id: String) -> bool: return int(ComicBooks.sub("own")[id]) > 0)
	if not box().has("barn"):
		box()["barn"] = true
		await g.talk([["Barnaby", "Oh, you like COMICS, do you?"], ["Norb", "I live in a basement."], ["Barnaby", "...All right. That's a start."], ["Barnaby", "I'll ask you one now and then. About things you SAY you've read."]])
	if read.size() < 4:
		await g.talk([["Barnaby", "How many have you read? To the end?"], ["Norb", "%d." % read.size()], ["Barnaby", "Four's the least I can work with. Come back when you're a person."]])
		return
	if soon("asked", 60.0):
		await g.talk([["Barnaby", Fresh.of(["I'm still thinking up the next one. It's going to hurt.", "Not now. I'm enjoying the last one.", "You can't just ask for another. This isn't a buffet."])]])
		return
	var id: String = read.pick_random()
	var k := id.left(-1)
	var ask: Array = []
	var right := ""
	var others: Array = (ComicBooks.ORDER + ComicBooks.MORE).filter(func(q: String) -> bool: return q != k)
	others.shuffle()
	var title: String = ComicBooks.STORY[k][int(id.right(1)) - 1][0]
	if randf() < 0.5:
		ask = ["Barnaby", "\"%s.\" Which comic's it from? No peeking." % title]
		right = (ComicBooks.SERIES[k][0] as String).capitalize()
		others = others.slice(0, 3).map(func(q: String) -> String: return (ComicBooks.SERIES[q][0] as String).capitalize())
	else:
		ask = ["Barnaby", "%s, number %s. What's it called?" % [(ComicBooks.SERIES[k][0] as String).capitalize(), id.right(1)]]
		right = title
		others = range(6).filter(func(i: int) -> bool: return i != int(id.right(1)) - 1).map(func(i: int) -> String: return ComicBooks.STORY[k][i][0])
		others.shuffle()
		others = others.slice(0, 3)
	var l: Array = others + [right]
	l.shuffle()
	g.lock()
	await g.say(ask[0], ask[1])
	var i := l.find(right) if g.robot else await g.ask(l)
	g.hush()
	g.loose()
	if i < 0 or i >= l.size(): return
	box()["asked"] = G.seconds + 60.0
	if l[i] != right:
		Sound.play("bonk", -8.0)
		await g.talk([["Barnaby", "\"%s.\" It was \"%s\". I'm not angry. I'm not even surprised." % [l[i], right]], ["Norb", "I read it in bad light."]])
		return
	box()["right"] = num("right") + 1
	Sound.play("ding")
	Traits.learn("explain", 1.0)
	var n := num("right")
	if n == 8:
		G.points += 1
		await g.talk([["Barnaby", "...Right. Again."], ["Barnaby", "I've been coming here for years. I've asked everybody. Nobody ever STAYS for eight."], ["Norb", "Nobody ever asked me eight."], ["Barnaby", "You're all right."], ["Norb", "Could I have that in writing?"]])
		g.ui.toast("Verified", "A Good Boy Point, for having read them.", Color("ffb070"))
	else: await g.talk([["Barnaby", ["...Correct. Technically.", "Lucky.", "Fine. FINE. That was an easy one.", "Hm. You move your lips when you remember.", "That's right. I don't like how fast that was.", "Yes. Don't let it go to your hat."][n % 6]]])
	G.save()


# ================================================================ the good shelf, and the games

static func _sell(s: Story, games: bool) -> void:
	var g := s.g
	await _met(s)
	var l: Array = GAMES.filter(func(q: Array) -> bool: return not sub("games").has(q[0])).map(func(q: Array) -> Array: return [q[0], q[1], q[2]]) if games else PRICES.keys().filter(func(id: String) -> bool: return not Lair.has(id)).map(func(id: String) -> Array: return [id, Lair.find(id)[1], PRICES[id]])
	if l.is_empty():
		g.bark(Fresh.of(GAMES.pick_random()[5]) if games else "There's a gap. It's my fault. It's a gap in the shape of my taste.")
		return
	g.lock()
	var again: bool = box().has("shelf_games" if games else "shelf")
	box()["shelf_games" if games else "shelf"] = true
	await g.say("Norb", ((Fresh.of(["I'm only looking.", "I can hear them. They're shrink-wrapped, and I can hear them.", "One more. For balance.", "I'm not opening them all. I'm opening them all slowly.", "Statistically, it's this one. I did the math on my hand."]) if again else "Real games. In boxes. You can smell the manual.") if games else Fresh.of(["The good shelf. It's still good.", "I'm just seeing if it's all still here.", "I've measured the basement. There's room.", "They've moved one an inch to the left. I've moved it back.", "I don't need anything. I'm visiting."]) if again else "This is the good shelf. I can tell. I stopped breathing.") + " (He's got $%d.)" % Purse.cash())
	var i := await g.ask(l.map(func(q: Array) -> String: return "%s: $%d%s" % [q[1], q[2], Purse.short(q[2])]) + ["(Keep his $%d)" % Purse.cash()])
	g.hush()
	g.loose()
	if i < 0 or i >= l.size(): return
	if not Purse.spend(l[i][2], l[i][1]):
		Sound.play("bonk", -8.0)
		await g.talk([["Odile", "You're $%d short, sweetheart! It'll wait! It's FURNITURE!" % (int(l[i][2]) - Purse.cash()) if not games else "You're $%d short, sweetheart! I'll keep it in the WRAP!" % (int(l[i][2]) - Purse.cash())]])
		return
	Sound.play("win")
	if games:
		sub("games")[l[i][0]] = true
		g.ui.toast(l[i][1], "It goes on The Tall Shelf, if he's got one." if not Lair.has("tall") else "It's on The Tall Shelf.", Color("ffb070"))
		g.bark(GAMES.filter(func(q: Array) -> bool: return q[0] == l[i][0])[0][5][0])
	else:
		Lair.sub("own")[l[i][0]] = true
		g.ui.toast(l[i][1], "It's in the basement. Place it with The Master Plan.", Color("ffb070"))
		g.bark(Lair.find(l[i][0])[8])
	G.save()


# ================================================================ Big Heads

static func _heads(s: Story) -> void:
	var g := s.g
	await _met(s)
	if not box().has("shown_heads"):
		box()["shown_heads"] = true
		await g.talk([["Odile", "BIG HEADS! Twelve to collect! You don't know which one's in the box!"], ["Norb", "That's gambling."], ["Odile", "It's five dollars! And you can lift it! And you can SHAKE it!"], ["Norb", "...That's science."]])
	var got: Array = []
	await g.play(Boxes.new({"got": got}))
	if got.is_empty(): return
	g.bark(head(got[-1])[5])
	if "norb" in got:
		await g.talk([["Norb", "It's me."], ["Odile", "Is it? OH! So it is!"], ["Norb", "There were meant to be TWELVE!"], ["Odile", "I get one of those in every crate! I thought it was a WIZARD!"]])
	if not Lair.has("tall") and not box().has("said_tall"):
		box()["said_tall"] = true
		await g.talk([["Odile", "You'll want The Tall Shelf for those! It's thirty dollars! It's on the good shelf! It IS a shelf!"]])
	await _swap(s)
	G.save()


## Three doubles for one he hasn't got.
static func _swap(s: Story) -> bool:
	var g := s.g
	var l: Array = HEADS.filter(func(q: Array) -> bool: return q[0] != "norb" and not sub("heads").has(q[0]))
	if spare() < 3 or l.is_empty(): return false
	l.shuffle()
	l = l.slice(0, 4)
	g.lock()
	await g.say("Odile", "You've got DOUBLES! Give me three, and you can point at one! No shaking!")
	var i := await g.ask(l.map(func(q: Array) -> String: return q[1]) + ["(Keep them. They're twins)"])
	g.hush()
	g.loose()
	if i < 0 or i >= l.size(): return false
	for n in 3:
		for k: String in sub("heads"):
			if int(sub("heads")[k]) > 1:
				sub("heads")[k] = int(sub("heads")[k]) - 1
				break
	sub("heads")[l[i][0]] = 1
	Sound.play("win")
	g.bark(l[i][5])
	G.save()
	return true


static func fresh() -> String:
	if not sub("heads").has("norb") and (heads() >= 12 or (heads() >= 8 and randf() < 0.12)): return "norb"
	return HEADS[randi() % 12][0]


## Five boxes, and always one at least that he hasn't got.
static func shelf() -> Array:
	if box().get("shelf", []).size() != 5:
		box()["shelf"] = range(5).map(func(_i: int) -> String: return fresh())
		box()["know"] = [0, 0, 0, 0, 0]
		box()["goes"] = 5
	if not soon("rest", 240.0):
		box()["rest"] = G.seconds + 240.0
		box()["goes"] = 5
	var l: Array = box().shelf
	if not l.any(func(id: String) -> bool: return not sub("heads").has(id)):
		var need: Array = HEADS.filter(func(q: Array) -> bool: return not sub("heads").has(q[0]) and q[0] != "norb")
		if need:
			var i := randi() % 5
			l[i] = need.pick_random()[0]
			box().know[i] = 0
	return l


# ================================================================ a job, and a table

static func _grade(s: Story) -> void:
	var g := s.g
	await _met(s)
	if soon("next", 300.0):
		g.bark(Fresh.of(["They're all done. She'll have more in a few minutes. People keep FINDING them.", "The desk's empty. I'll come back when there's something to be disappointed in."]))
		return
	if not box().has("graded"): await g.talk([["Odile", "You've got careful EYES! Look through five of these for me! Find what's wrong with them! Up to two dollars each!"], ["Norb", "You want me to stare at comics, for money?"], ["Odile", "And don't put your thumb where there's nothing! Then there IS something!"]])
	var out := {"pay": 0, "clean": 0, "done": 0}
	await g.play(Grade.new({"out": out}))
	if int(out.done) == 0: return
	g.fair_pay(out, 5)
	box()["graded"] = num("graded") + int(out.done)
	box()["next"] = G.seconds + 300.0
	if out.pay > 0: Purse.earn(g, out.pay, "For grading comics.")
	Traits.learn("detect", 1.0 + float(out.clean))
	g.bark(Fresh.of(["Five out of five. I've got the eyes of a hawk. A hawk that's disappointed in paper.", "I found everything. I found things that aren't THERE yet."]) if out.clean == 5 else (Fresh.of(["$%d. For looking. This is the job I was BORN for." % out.pay, "One got past me. I'll be thinking about it on my deathbed."]) if out.pay > 0 else "I put a thumb on every one of them. They're MINE now, in a way."))
	G.save()


static func _table(s: Story) -> void:
	var g := s.g
	await _met(s)
	if not box().has("taught"):
		box()["taught"] = true
		await g.talk([["Tilly", "It's Goblin Tax. You roll for gold. Three goblins, and they take the lot."], ["Norb", "And how do you stop them?"], ["Tilly", "You stop."], ["Barnaby", "It's a commentary on greed."], ["Tilly", "It's got goblins in it."]])
	g.lock()
	await g.say("Norb", "Who's going to lose to me first?")
	var who := ["Barnaby", "Tilly", "Odile"]
	var i := await g.ask(who.map(func(w: String) -> String: return "%s (%s)" % [w, {"Barnaby": "careful", "Tilly": "not careful", "Odile": "used to do this for a living"}[w]] + (", beaten %d time%s" % [int(sub("won")[w]), "" if int(sub("won")[w]) == 1 else "s"] if sub("won").has(w) else "")) + ["(Just watch)"])
	g.hush()
	g.loose()
	if i < 0 or i >= 3: return
	var out := {"won": false}
	await g.play(Goblins.new({"who": who[i], "out": out}))
	if out.won: await _won(s, who[i])
	elif out.has("lost"): await g.talk([[who[i], {"Barnaby": "It's just math. I'm sorry. I'm not sorry.", "Tilly": "You should see me at snap.", "Odile": "Same time tomorrow, sweetheart! Bring FRIENDS!"}[who[i]]], ["Norb", "The goblins knew me."]])


static func _won(s: Story, who: String) -> void:
	var g := s.g
	var first := not sub("won").has(who)
	sub("won")[who] = int(sub("won").get(who, 0)) + 1
	Sound.play("win")
	await g.talk([[who, {"Barnaby": "That's statistically very unlikely. I did it on a napkin.", "Tilly": "Best of nineteen?", "Odile": "HA! Forty years! Beaten by a man in a ROBE!"}[who]]] + ([[who, "Here. A Big Head. It's one you don't have. I had a look."]] if first and heads() < 12 else []))
	if first:
		var need: Array = HEADS.filter(func(q: Array) -> bool: return q[0] != "norb" and not sub("heads").has(q[0]))
		if need:
			var q: Array = need.pick_random()
			sub("heads")[q[0]] = 1
			g.ui.toast("Big Head: %s" % q[1], "%d of 12." % heads(), Color("ffb070"))
		if sub("won").size() == 3 and "nd_visor" not in G.owned: await s._new_hat("nd_visor")
	else: Traits.learn("explain", 0.5)
	G.save()


static func robot(g: Game) -> void:
	var s := g.story
	print("SHOP: the good shelf's $", PRICES.values().reduce(func(a: int, b: int) -> int: return a + b, 0), ", the comics $", ComicBooks.MORE.size() * 32, ", the figures $", ComicBooks.TOYS2.reduce(func(n: int, q: Array) -> int: return n + q[2], 0))
	if not g.places.has("up_town") and not Extras.table("PLACES").has("up_town"):
		push_error("ROBOT FAILED there's no up_town")
		return
	await g.go("up_town", "nerd")
	g.ui.fade(0.0, 0.0)
	for id: String in ["nd_rack", "nd_rack2", "nd_glass", "nd_heads", "nd_games", "nd_shelf", "nd_desk", "nd_table", "nd_long", "@Odile", "@Barnaby", "@Tilly"]:
		if not g.place.things.has(id):
			push_error("ROBOT FAILED no " + id)
			continue
		var to: Vector3 = g.place.things[id].at
		var way := g.place.path(g.norb.position, to)
		if way.is_empty() or way[-1].distance_to(to) > 1.85: push_error("ROBOT FAILED can't reach %s" % id)
	for a: Array in HEADS: for b: Array in HEADS: if a != b and a[2] == b[2] and a[3] == b[3]: push_error("ROBOT FAILED two heads are alike: %s and %s" % [a[0], b[0]])
	for i in 6: await use(s, "@Odile")
	var goes := 0
	while (ComicBooks.books2() < 24 or ComicBooks.toys2() < ComicBooks.TOYS2.size()) and goes < 40:
		goes += 1
		Purse.earn(g, 200)
		await _comics(s, 0)
		ComicBooks.box()["s_until"] = 0.0
	if not medal("nd_all") or ComicBooks.toys2() < ComicBooks.TOYS2.size(): push_error("ROBOT FAILED %d of the shop's comics, %d figures" % [ComicBooks.books2(), ComicBooks.toys2()])
	print("SHOP all bought after ", goes, " racks")
	# somebody sensible, who lifts and shakes, and buys what might be new
	goes = 0
	while not medal("nd_heads") and goes < 200:
		goes += 1
		Purse.earn(g, 10)
		box()["goes"] = 5
		var m := Boxes.new({"got": []})
		m.begin()
		m.sensible()
		m.free()
		if spare() >= 3: await _swap(s)
	print("SHOP every Big Head after ", goes, " boxes, $", goes * HEAD_COST)
	if goes >= 200: push_error("ROBOT FAILED only %d heads" % heads())
	Purse.earn(g, 400)
	for i in PRICES.size():
		s.right = 0
		await _sell(s, false)
	for i in GAMES.size():
		s.right = 0
		await _sell(s, true)
	for id: String in PRICES: if not Lair.has(id): push_error("ROBOT FAILED didn't get " + id)
	if sub("games").size() < GAMES.size(): push_error("ROBOT FAILED no games")
	await _grade(s)
	if num("graded") == 0: push_error("ROBOT FAILED nothing graded")
	for k in 4:
		var n := 0
		var was := Settings.level
		Settings.level = k
		for i in 400:
			var m := Goblins.new({"who": ["Barnaby", "Tilly", "Odile"][i % 3], "out": {}})
			m.begin()
			if m.whole_game(): n += 1
			m.free()
		Settings.level = was
		print("SHOP Goblin Tax, level ", k, ": a careful player wins ", n / 4, " in 100")
	# and for real, a tenth of a second at a time
	for who: String in ["Barnaby", "Tilly", "Odile"]:
		var out := {"won": false}
		var m := Goblins.new({"who": who, "out": out})
		g.ui.add_child(m)
		m.set_process(false)
		var took := 0
		while not m.ended and took < 9000:
			took += 1
			m.step(0.1)
			if m.turn == 0 and m.spin <= 0.0 and m.wait <= 0.0 and not m.ended:
				if m.caught: m.pay_off()
				elif m.dares("Odile"): m.throw()
				else: m.bank()
		if not m.ended or not (out.won or out.has("lost")): push_error("ROBOT FAILED Goblin Tax never ended")
		print("SHOP Goblin Tax with ", who, ": ", took / 10, " seconds, ", m.have)
		m.queue_free()
	var paid := {"pay": 0, "clean": 0, "done": 0}
	var desk := Grade.new({"out": paid})
	g.ui.add_child(desk)
	desk.set_process(false)
	for i in 2000:
		if desk.ended: break
		if desk.wait <= 0.0:
			var l: Array = desk.flaws.filter(func(f: Array) -> bool: return not f[2])
			if l:
				desk.lens = l[0][0]
				desk.mark()
			else: desk.send()
		desk.step(0.1)
	if paid.pay != 10 or paid.clean != 5: push_error("ROBOT FAILED a perfect grader got %s" % paid)
	desk.queue_free()
	for i in 3:
		s.right = i
		await _table(s)
		if not sub("won").has(["Barnaby", "Tilly", "Odile"][i]): await _won(s, ["Barnaby", "Tilly", "Odile"][i])
	if not medal("nd_tax") or "nd_visor" not in G.owned: push_error("ROBOT FAILED no visor")
	for id: String in ComicBooks.sub("own"): ComicBooks.sub("own")[id] = 1
	for i in 12:
		box()["asked"] = 0.0
		await _barnaby(s)
	s.right = -1
	if not medal("nd_true"): push_error("ROBOT FAILED Barnaby isn't convinced: %d" % num("right"))
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	for id: String in ["tall", "bigdie", "vexman", "grail", "tapes"]: await use(s, "lr_" + id)


# ================================================================ lifting and shaking
class Boxes extends Mini:
	## Five boxes. A look at the chart, a lift, a shake, and then five dollars.
	var at_ := 0
	var got: Array = []
	var said := "Which one's in which? The chart knows."
	var wobble := 0.0
	var opened := "" # what was in the last one
	var shelf: Scenery

	func _box(s_: Solid) -> void:
		var r := Rect2(Vector2(-spot(0).size.x / 2, -spot(0).size.y), spot(0).size)
		s_.deep = 46.0
		s_.draw_rect(Rect2(r.position + Vector2(0, 26), r.size - Vector2(0, 26)), Color("d83a6a"))
		s_.draw_rect(Rect2(r.position, Vector2(r.size.x, 27)), Color("e8b830"))
		s_.deep = 5.0
		s_._n += 1
		s_.disc(r.position + Vector2(48, 74), 33, Color("8a1a44"))
		s_.middle(r.position + Vector2(48, 91), "?", 50, Color("ffe8a0"))

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		got = o.got
		NerdShop.shelf()

	func know(i: int) -> int: return int(NerdShop.box().know[i])
	func goes() -> int: return int(NerdShop.box().get("goes", 0))
	func who(i: int) -> Array: return NerdShop.head(NerdShop.shelf()[i])

	## Whether that one could be in there, from what he knows. 1: he's lifted it, 2: he's shaken it.
	func could(q: Array, i: int) -> bool:
		var w := who(i)
		return (know(i) & 1 == 0 or q[2] == w[2]) and (know(i) & 2 == 0 or q[3] == w[3])

	func find_out(bit: int) -> void:
		opened = ""
		if know(at_) & bit: return
		if goes() <= 0:
			said = "\"That's enough FONDLING, sweetheart!\" He'll have to choose."
			Sound.play("bonk", -8.0)
			return
		NerdShop.box()["goes"] = goes() - 1
		NerdShop.box().know[at_] = know(at_) | bit
		wobble = 0.5
		var w := who(at_)
		if bit == 1:
			said = ["It's light. Like a thought.", "It's middling. It's the weight of a sandwich.", "It's heavy. There's something SERIOUS in there.", "It's... warm."][w[2]]
			Sound.play("thump", -10.0)
		else:
			said = ["Nothing. Not a sound. It's holding its breath.", "It clinks. Like a very small toast.", "It rattles. That's coming off.", "It thuds. It's all one piece, and the piece is cross.", "It's humming. It's humming a tune I hum."][w[3]]
			Sound.play(["paper", "ding", "rustle", "thud", "hum"][w[3]], -6.0)

	func buy() -> void:
		if not Purse.spend(NerdShop.HEAD_COST):
			said = "He's got $%d. They're five. She's not a charity." % Purse.cash()
			Sound.play("bonk", -8.0)
			return
		var q := who(at_)
		var new_ := not NerdShop.sub("heads").has(q[0])
		NerdShop.sub("heads")[q[0]] = int(NerdShop.sub("heads").get(q[0], 0)) + 1
		got.append(q[0])
		opened = q[0]
		said = q[5] if new_ else "%s. AGAIN. They'll have to share a room." % q[1]
		Sound.play("win" if new_ else "bonk", -4.0)
		NerdShop.box().shelf[at_] = NerdShop.fresh()
		NerdShop.box().know[at_] = 0
		NerdShop.box()["goes"] = mini(5, goes() + 2)
		NerdShop.shelf()

	## Lifts everything, shakes what might be new, and buys the likeliest.
	func sensible() -> void:
		var best := -1.0
		var pick := 0
		for i in 5:
			at_ = i
			if goes() > 0 and know(i) & 1 == 0: find_out(1)
		for i in 5:
			var l: Array = NerdShop.HEADS.filter(func(q: Array) -> bool: return could(q, i))
			var k := float(l.filter(func(q: Array) -> bool: return not NerdShop.sub("heads").has(q[0])).size()) / maxf(1.0, l.size())
			if k > best:
				best = k
				pick = i
		at_ = pick
		buy()

	func auto() -> void:
		Purse.earn(null, 5)
		buy()
		end()

	func step(dt: float) -> void: wobble = maxf(0.0, wobble - dt)

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(26 + i * 108, 74), Vector2(96, 130))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			for i in 5:
				if spot(i).has_point(mouse_at(e)):
					if i != at_:
						at_ = i
						opened = ""
					elif e is InputEventMouseButton: buy()
			return
		if e.is_action_pressed("g_right") or e.is_action_pressed("g_left"):
			at_ = posmod(at_ + (1 if e.is_action_pressed("g_right") else -1), 5)
			opened = ""
		elif e.is_action_pressed("g_prev"): find_out(1)
		elif e.is_action_pressed("g_next"): find_out(2)
		elif e.is_action_pressed("g_use"): buy()
		elif e.is_action_pressed("g_back"): end()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("BIG HEADS: %d of 12" % mini(12, NerdShop.heads()), "[%s]: lift it. [%s]: shake it. %s: buy it, $5. %s: that's all" % [Controls.key("prev"), Controls.key("next"), Controls.key("use"), Controls.key("back")])
		var a := area.position
		if shelf == null:
			shelf = Scenery.new(self, Vector2(556, 170), 160, {"tilt": 10.0})
			shelf.wall(Color("4a3a58"), 8)
			shelf.m.soft(shelf.wall_at(278, 150, 0.16), Vector3(7.4, 0.16, 0.34), 0.03, Color("7a5638"), 1)
		shelf.show(self, a + Vector2(14, 58))
		for i in 5:
			var r := spot(i)
			if i == at_: r.position += Vector2(sin(t * 40.0) * 5.0 * float(wobble > 0.0), -6)
			Solid.stand(self, "box", Vector2(r.get_center().x, r.end.y), 1.0, _box, {"size": Vector2(140, 170), "low": 14.0, "yaw": -9.0, "pitch": 8.0})
			middle(r.position + Vector2(48, 21), "BIG HEADS", 13, Color("2a1a24"), Kit.title)
			if i == at_: draw_rect(r.grow(4), UI.GREEN, false, 3)
			var k := know(i)
			middle(r.position + Vector2(48, 164 + 6 * int(i == at_)), NerdShop.WEIGHS[who(i)[2]] if k & 1 else "?", 18, UI.TEXT if k & 1 else UI.DIM, Kit.bold)
			middle(r.position + Vector2(48, 186 + 6 * int(i == at_)), NerdShop.SOUNDS[who(i)[3]] if k & 2 else "?", 18, UI.TEXT if k & 2 else UI.DIM, Kit.bold)
		text(a + Vector2(26, 308), "Lifts and shakes left:", 18, UI.DIM)
		for i in 5: draw_circle(a + Vector2(212 + i * 24, 302), 7, UI.GREEN if i < goes() else Color("3a4046"))
		text(a + Vector2(400, 308), "He's got $%d" % Purse.cash(), 20, Color("9ad07a"), Kit.bold)
		if opened != "":
			Solid.stand(self, "head " + opened, a + Vector2(80, 470), 1.5, func(s_: Solid) -> void: NerdShop.head_flat(s_, Vector2.ZERO, 1.0, NerdShop.head(opened)), {"size": Vector2(100, 110)})
			text(a + Vector2(160, 372), NerdShop.head(opened)[1], 26, UI.AMBER, Kit.bold)
		draw_multiline_string(Kit.hand, a + Vector2(160 if opened != "" else 26, 408 if opened != "" else 372), said, HORIZONTAL_ALIGNMENT_LEFT, 400 if opened != "" else 530, 23, 3, UI.TEXT)
		# the chart: how heavy across, what it does down
		var c := a + Vector2(590, 58)
		draw_rect(Rect2(c, Vector2(270, 432)), Color("efe8d4"))
		middle(c + Vector2(135, 26), "WHO'S IN THE BOX?", 21, Color("2a2420"), Kit.title)
		for w in 3: middle(c + Vector2(92 + w * 68, 48), NerdShop.WEIGHS[w], 16, Color("6a5a48"), Kit.bold)
		for y in 4:
			text(c + Vector2(6, 104 + y * 94), ["silent", "clink", "rattle", "thud"][y], 16, Color("6a5a48"), Kit.bold)
			for w in 3:
				var q: Array = NerdShop.HEADS[w * 4 + y]
				var r := Rect2(c + Vector2(60 + w * 69, 56 + y * 93), Vector2(65, 88))
				var fits := could(q, at_)
				var have := NerdShop.sub("heads").has(q[0])
				draw_rect(r, (Color("fff6d8") if not have else Color("d8e8c8")) if fits else Color("d8d0bc"))
				NerdShop.head_flat(self, r.position + Vector2(32, 70), 0.72, q, 1.0 if fits else 0.25)
				middle(r.position + Vector2(32, 84), "x%d" % int(NerdShop.sub("heads")[q[0]]) if have else "not yet", 14, Color("3a7a3a") if have else Color("a04a3a"), Kit.bold)
				if fits: draw_rect(r, Color("3a9a5a"), false, 2.5)


## A tiny body, with a great big head on it. `at` is where it stands.
static func head_flat(m: Variant, at: Vector2, k: float, q: Array, a := 1.0) -> void:
	var c := Color(Color(q[4][0]), a)
	var d := Color(Color(q[4][1]), a)
	var ink := Color(Color("1c1a1e"), a)
	var v := func(x: float, y: float) -> Vector2: return at + Vector2(x, y) * k
	m.draw_rect(Rect2(v.call(-16, -2), Vector2(32, 5) * k), ink)
	if q[0] == "gary":
		m.draw_arc(v.call(0, -40), 24 * k, 0, TAU, 24, Color(Color("5a7a74"), a * 0.7), 2 * k)
		return
	m.draw_rect(Rect2(v.call(-9, -20), Vector2(18, 18) * k), d if q[0] not in ["foot", "horse", "salt"] else c.darkened(0.15))
	if q[0] in ["duck", "horse"]: m.draw_circle(v.call(0, -42), 23 * k, c)
	elif q[0] in ["gramp", "salt"]: m.draw_rect(Rect2(v.call(-22, -62), Vector2(44, 42) * k), c)
	else: m.draw_circle(v.call(0, -42), 25 * k, c)
	match q[0]:
		"mom":
			for i in 7: m.draw_circle(v.call(-cos(i * PI / 6) * 24, -48 - sin(i * PI / 6) * 18), 8 * k, d)
			m.draw_arc(v.call(0, -42), 33 * k, 0, TAU, 26, Color(1, 1, 1, 0.7 * a), 3 * k)
		"vex":
			m.draw_arc(v.call(0, -42), 26 * k, PI, TAU, 18, d, 9 * k)
			m.draw_line(v.call(0, -68), v.call(0, -82), d, 6 * k)
		"duck":
			for i in 6: m.draw_circle(v.call(-26 if i % 2 else 26, -54 + (i / 2) * 12), 8 * k, d)
			m.draw_arc(v.call(0, -44), 24 * k, PI, TAU, 14, d, 8 * k)
			m.draw_colored_polygon(PackedVector2Array([v.call(-10, -36), v.call(10, -36), v.call(0, -26)]), Color(Color("e8902a"), a))
		"beige": m.draw_rect(Rect2(v.call(-25, -52), Vector2(50, 15) * k), d)
		"night":
			m.draw_rect(Rect2(v.call(-19, -48), Vector2(38, 7) * k), ink)
			m.draw_line(v.call(0, -66), v.call(-14, -80), d, 9 * k)
			for x: float in [-8.0, 8.0]: m.draw_circle(v.call(x, -44.5), 2.4 * k, Color(1, 1, 1, a))
			return
		"snail": for x: float in [-10.0, 10.0]: m.draw_line(v.call(x, -62), v.call(x * 1.4, -80), c, 4 * k)
		"horse":
			m.draw_circle(v.call(0, -30), 15 * k, c.lightened(0.15))
			m.draw_line(v.call(0, -68), v.call(0, -50), d, 9 * k)
			for x: float in [-15.0, 15.0]: m.draw_line(v.call(x, -60), v.call(x * 1.2, -74), c, 8 * k)
			for x: float in [-5.0, 5.0]: m.draw_circle(v.call(x, -28), 2 * k, ink)
		"foot": m.draw_circle(v.call(0, -38), 17 * k, d)
		"salt": m.draw_rect(Rect2(v.call(-24, -74), Vector2(48, 13) * k), d)
		"gramp":
			m.draw_rect(Rect2(v.call(-15, -32), Vector2(30, 6) * k), d)
			m.draw_line(v.call(0, -62), v.call(0, -74), c.darkened(0.2), 4 * k)
		"ham":
			m.draw_rect(Rect2(v.call(-16, -78), Vector2(32, 16) * k), d)
			m.draw_line(v.call(-28, -62), v.call(28, -62), d, 6 * k)
		"norb":
			m.draw_arc(v.call(0, -42), 24 * k, 0.1, PI - 0.1, 16, Color(Color("8a5a34"), a), 10 * k)
			m.draw_rect(Rect2(v.call(-16, -80), Vector2(32, 16) * k), d)
			m.draw_line(v.call(-30, -64), v.call(30, -64), d, 6 * k)
			for x: float in [-9.0, 9.0]: m.draw_arc(v.call(x, -46), 8 * k, 0, TAU, 14, ink, 2 * k)
	for x: float in [-9.0, 9.0]: m.draw_circle(v.call(x, -46), 4.2 * k, ink)


# ================================================================ what's wrong with it?
class Grade extends Mini:
	## Five comics under the lamp, and a lens. Mark what's wrong with each, and send it on. A mark where there's nothing's a smudge.
	const KINDS := ["crease", "thumb", "crumb", "ring", "tear", "ink"]
	const PRAISE := {"crease": "A crease. Somebody sat.", "thumb": "A thumbprint. I hope they're happy.", "crumb": "A crumb. It's a cheese one.", "ring": "A coffee ring! On her FACE!", "tear": "It's torn. So am I.", "ink": "Somebody's drawn a mustache."}
	var ids: Array = []
	var n := 0
	var flaws: Array = [] # [where, what, found]
	var smudges: Array = []
	var lens := Vector2(145, 200)
	var clock := 0.0
	var wait := 0.0
	var said := "Look close. Some have got nothing wrong with them. That's the trap."
	var good := true
	const PAGE := Rect2(34, 62, 290, 410)

	func begin() -> void:
		clock = Settings.by(140.0, 95.0)
		for k: String in ComicBooks.ORDER + ComicBooks.MORE: ids.append(k + str(randi_range(1, 6)))
		ids.shuffle()
		deal()

	func deal() -> void:
		flaws = []
		smudges = []
		var many: int = [0, 1, 2, 2, 3, 3, 4][randi() % 7] if n > 0 else 2
		var kinds := KINDS.duplicate()
		kinds.shuffle()
		for i in many:
			for go in 30:
				var at := Vector2(randf_range(22, 268), randf_range(22, 388))
				if flaws.all(func(f: Array) -> bool: return f[0].distance_to(at) > 60.0):
					flaws.append([at, kinds[i], false])
					break

	func auto() -> void:
		o.out.merge({"pay": 7, "clean": 3, "done": 5}, true)
		end()

	func step(dt: float) -> void:
		if ended: return
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				n += 1
				if n >= 5: finish()
				else: deal()
			return
		clock -= dt
		lens = (lens + Controls.stick() * 330.0 * dt).clamp(Vector2.ZERO, PAGE.size)
		if clock <= 0.0: finish()

	func finish() -> void:
		o.out["done"] = maxi(n, 1)
		end(1.0 if o.out.pay > 0 else 0.0, 0.0 if robot else 0.4)

	func mark() -> void:
		for f: Array in flaws:
			if not f[2] and f[0].distance_to(lens) < Settings.by(34.0, 26.0):
				f[2] = true
				said = PRAISE[f[1]]
				good = true
				Sound.play("ding", -8.0)
				return
		smudges.append(lens)
		said = "There was nothing there. There IS now. It's a thumb."
		good = false
		Sound.play("splash", -8.0)

	func send() -> void:
		var missed := flaws.filter(func(f: Array) -> bool: return not f[2]).size() + smudges.size()
		var pay: int = [2, 1][missed] if missed < 2 else 0
		o.out.pay += pay
		good = missed == 0
		if missed == 0: o.out.clean += 1
		said = "Perfect. $2. I mean the job. The comic's a mess." if missed == 0 and flaws else ("There's nothing wrong with it. I checked twice. $2." if missed == 0 else ("One got away. $1." if missed == 1 else "Nothing. That one's going back in the box, and so am I."))
		Sound.play("win" if missed == 0 else ("item" if missed == 1 else "bonk"), -6.0)
		wait = 1.6

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion:
			lens = (mouse_at(e) - area.position - PAGE.position).clamp(Vector2.ZERO, PAGE.size)
			return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			if n > 0: finish()
			else: end(0.0)
			return
		if wait > 0.0: return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT: send()
		elif e.is_action_pressed("g_next"): send()
		elif e.is_action_pressed("g_use") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT): mark()
		else: return
		get_viewport().set_input_as_handled()

	func flaw(f: Array, at: Vector2, k: float, a: float) -> void:
		var z: float = f[0].x + f[0].y * 3.0 # so each is a bit different
		match f[1]:
			"crease":
				draw_line(at + Vector2(-15, -9 + fmod(z, 9.0)) * k, at + Vector2(15, 9) * k, Color(1, 1, 1, a * 0.75), 2.2 * k)
				draw_line(at + Vector2(-15, -7 + fmod(z, 9.0)) * k, at + Vector2(15, 11) * k, Color(0, 0, 0, a * 0.5), 1.6 * k)
			"thumb": for i in 4: draw_arc(at, (3.0 + i * 3.4) * k, z, z + 4.6, 14, Color(0.12, 0.08, 0.06, a * 0.6), 1.5 * k)
			"crumb": for i in 4: draw_circle(at + Vector2.from_angle(z + i * 1.9) * (3.0 + i * 2.2) * k, (3.4 - i * 0.6) * k, Color(0.95, 0.62, 0.2, a))
			"ring": draw_arc(at, 13 * k, z, z + 5.4, 22, Color(0.42, 0.26, 0.12, a * 0.75), 3.0 * k)
			"tear":
				draw_colored_polygon(PackedVector2Array([at + Vector2(-13, -3) * k, at + Vector2(-2, 1) * k, at + Vector2(12, -4) * k, at + Vector2(3, 5) * k, at + Vector2(-5, 4) * k]), Color(0.96, 0.94, 0.88, a))
			"ink":
				for x: float in [-1.0, 1.0]: draw_arc(at + Vector2(x * 7, -2) * k, 7 * k, 0.2, PI - 0.2, 10, Color(0.08, 0.1, 0.35, a), 2.6 * k)

	func _draw() -> void:
		if ids.is_empty(): return
		frame("THE GRADING DESK: %d of 5" % mini(5, n + 1), "%s: move the lens. %s: there! [%s]: that's all. %s: stop" % [Controls.key("move"), Controls.key("use"), Controls.key("next"), Controls.key("back")])
		var p := Rect2(area.position + PAGE.position, PAGE.size)
		Solid.table(self, Rect2(area.position + Vector2(18, 54), Vector2(352, 434)), Color("6a4c36"))
		Solid.table(self, p.grow(13), Color("3e5a50"), 15)
		ComicBooks.cover(self, p, ids[mini(n, 4)])
		var here := p.position + lens
		for f: Array in flaws:
			var d: float = f[0].distance_to(lens)
			if f[2]:
				flaw(f, p.position + f[0], 1.0, 1.0)
				draw_arc(p.position + f[0], 21, 0, TAU, 24, UI.GREEN, 3)
			elif wait > 0.0:
				flaw(f, p.position + f[0], 1.0, 1.0)
				draw_arc(p.position + f[0], 21, 0, TAU, 24, Color("ff5a4a"), 3)
			else: flaw(f, p.position + f[0], 1.35 if d < 58.0 else 1.0, 0.95 if d < 58.0 else Settings.by(0.3, 0.16))
		for q: Vector2 in smudges: for i in 4: draw_arc(p.position + q, 3.0 + i * 3.4, 0.5, 5.4, 14, Color("7a1a2a"), 2.0)
		if wait <= 0.0:
			draw_circle(here, 58, Color(1, 1, 0.9, 0.1))
			Solid.stand(self, "lens", here, 1.0, func(s_: Solid) -> void:
				s_.draw_line(Vector2(44, 44), Vector2(80, 80), Color("7a5030"), 14)
				s_.draw_arc(Vector2.ZERO, 60, 0, TAU, 24, Color("c8ccd0"), 7), {"size": Vector2(210, 210), "low": 100.0, "yaw": 0.0, "pitch": 0.0, "clip": Rect2(area.position + Vector2(18, 54), Vector2(352, 434))})
			draw_line(here - Vector2(6, 0), here + Vector2(6, 0), Color(0, 0, 0, 0.5), 2)
			draw_line(here - Vector2(0, 6), here + Vector2(0, 6), Color(0, 0, 0, 0.5), 2)
		var b := area.position + Vector2(400, 84)
		text(b, ComicBooks.title(ids[mini(n, 4)]).capitalize(), 24, UI.AMBER, Kit.bold)
		text(b + Vector2(0, 46), "What could be wrong with it", 18, UI.DIM)
		for i in KINDS.size():
			var at := b + Vector2(28 + (i % 3) * 150, 88 + (i / 3) * 62)
			draw_rect(Rect2(at - Vector2(24, 24), Vector2(48, 48)), Color("8a7a9a"))
			flaw([Vector2(40, 40), KINDS[i], false], at, 1.2, 1.0)
			var flaw_name: String = ["crease", "thumbprint", "crumbs", "coffee", "tear", "a pen"][i]
			text(at + Vector2(32, 6), flaw_name, fit(Kit.ui, flaw_name, 18, 84), UI.TEXT)
		text(b + Vector2(0, 232), "Found: %d" % flaws.filter(func(f: Array) -> bool: return f[2]).size(), 21, UI.TEXT, Kit.bold)
		text(b + Vector2(120, 232), "Smudges: %d" % smudges.size(), 21, Color("ff9a8a") if smudges else UI.DIM, Kit.bold)
		text(b + Vector2(290, 232), "Earned: $%d" % int(o.out.pay), 21, Color("9ad07a"), Kit.bold)
		bar(b + Vector2(0, 256), 440, clock / Settings.by(140.0, 95.0), UI.AMBER if clock > 20.0 else Color("ff5a4a"))
		var px := 25
		while px > 18 and Kit.hand.get_multiline_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, 440, px).y > 122.0: px -= 1 # three lines run into the hint with large text
		draw_multiline_string(Kit.hand, b + Vector2(0, 316), said, HORIZONTAL_ALIGNMENT_LEFT, 440, px, 3, UI.TEXT if good else Color("ff9a8a"))


# ================================================================ three goblins, and they take the lot
class Goblins extends Mini:
	## First to forty. Roll for gold as long as he dares. A goblin's kept, and the third one takes everything from this go.
	const GOAL := 40
	const FACES := [0, 1, 1, 2, 2, 3] # a goblin, and then gold
	var have := [0, 0]
	var pot := 0
	var kept := 0 # goblins, this go
	var turn := 0
	var dice: Array = [] # what's been rolled
	var spin := 0.0
	var wait := 0.0
	var bribe := [true, true]
	var caught := false # three of them, and he could still pay one off
	var said := ""
	var who := ""

	func teach() -> Array: return ["Roll as often as you dare. The gold goes in the pot.", "Stop, and what's in the pot is yours.", "Three goblins in one turn, and you lose the pot."]

	func begin() -> void:
		who = o.who
		have = [6 if Settings.level == 0 else 0, 0]
		have[1] = [0, 0, 4, 8][clampi(Settings.level, 0, 3)]
		said = "%s goes second. %s" % [who, "Three goblins, and you lose the pot."]
		if have[1] > 0: said += " %s's starting with %d." % [who, have[1]]

	func auto() -> void:
		o.out["won"] = true
		end()

	func roll() -> void:
		dice = []
		for i in 5 - kept: dice.append(FACES[randi() % 6])

	func count() -> void:
		for d: int in dice:
			pot += d
			if d == 0: kept += 1

	## What somebody at the table would do: true to roll again.
	func dares(w: String) -> bool:
		if pot == 0: return true
		if have[turn] + pot >= GOAL: return false
		var far: bool = have[1 - turn] >= GOAL - 9 # there may not be another go
		if far and kept < 2: return true
		match w:
			"Barnaby": return kept == 0 or (kept == 1 and pot < 8)
			"Tilly": return kept < 2 or pot < 7
		return kept == 0 or (kept == 1 and pot < 13) or (kept == 2 and pot < 4)

	## Everything at once, with somebody careful in his chair. For the robot.
	func whole_game() -> bool:
		for go in 200:
			pot = 0
			kept = 0
			while dares("Odile" if turn == 0 else who):
				roll()
				count()
				if kept >= 3 and bribe[turn] and pot >= 6:
					bribe[turn] = false
					kept = 2
					break
				if kept >= 3:
					pot = 0
					break
			have[turn] += pot
			if have[turn] >= GOAL: return turn == 0
			turn = 1 - turn
		return false

	func bank() -> void:
		have[turn] += pot
		said = "He takes %d, and he sits on it." % pot if turn == 0 else "%s takes %d." % [who, pot]
		Sound.play("item")
		if have[turn] >= GOAL:
			o.out["won"] = turn == 0
			if turn == 1: o.out["lost"] = true
			said = "He's DONE it!" if turn == 0 else "%s's got forty. That's that." % who
			Sound.play("win" if turn == 0 else "bonk")
			end(1.0 if turn == 0 else 0.0, 1.4)
			return
		over_()

	func over_() -> void:
		turn = 1 - turn
		pot = 0
		kept = 0
		caught = false
		dice = []
		wait = 1.3

	func throw() -> void:
		roll()
		spin = 0.55
		Sound.play("rustle", -4.0)

	func landed() -> void:
		var was := kept
		count()
		if kept > was: Sound.play("bonk" if kept >= 3 else "tick", -4.0)
		else: Sound.play("ding", -8.0)
		if kept < 3:
			said = "%d in the pot. %s" % [pot, ["No goblins. Yet.", "One goblin's sat down.", "TWO goblins. They're looking at each other."][kept]]
			if turn == 1: wait = 0.9
		elif bribe[turn] and pot > 0:
			caught = true
			said = "THREE goblins! He's got one bribe. There's %d in the pot." % pot if turn == 0 else "%s's got three goblins, and a bribe." % who
			wait = 0.9
		else: bust()

	func bust() -> void:
		said = "THREE goblins! They take it all: %d." % pot
		if turn == 1: said = "%s's lost %d to the goblins. HA." % [who, pot]
		Sound.play("thud")
		over_()
		wait = 1.8

	func pay_off() -> void:
		bribe[turn] = false
		kept = 2
		caught = false
		said = ("He slips one of them a dollar. It's gone out for a sandwich. " if turn == 0 else "%s pays one off. " % who) + "TWO goblins left."
		Sound.play("item")
		if turn == 1: wait = 1.0

	func step(dt: float) -> void:
		if ended: return
		if spin > 0.0:
			spin -= dt
			if spin <= 0.0: landed()
			return
		if wait > 0.0:
			wait -= dt
			return
		if turn == 0: return
		if caught:
			if pot >= 6: pay_off()
			else: bust()
		elif dares(who): throw()
		else: bank()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)
			return
		if turn == 1 or spin > 0.0 or wait > 0.0: return
		var click: int = e.button_index if e is InputEventMouseButton and e.pressed else 0
		if caught:
			if e.is_action_pressed("g_use") or click == MOUSE_BUTTON_LEFT: pay_off()
			elif e.is_action_pressed("g_next") or click == MOUSE_BUTTON_RIGHT: bust()
			else: return
		elif e.is_action_pressed("g_use") or click == MOUSE_BUTTON_LEFT: throw()
		elif (e.is_action_pressed("g_next") or click == MOUSE_BUTTON_RIGHT) and pot > 0: bank()
		else: return
		get_viewport().set_input_as_handled()

	func goblin(s_: Variant, at: Vector2, k: float) -> void:
		var c := Color("6ab04a")
		for x: float in [-1.0, 1.0]: s_.draw_colored_polygon(PackedVector2Array([at + Vector2(x * 12, -8) * k, at + Vector2(x * 34, -20) * k, at + Vector2(x * 14, 6) * k]), c.darkened(0.15))
		s_.draw_circle(at, 18 * k, c)
		for x: float in [-7.0, 7.0]:
			s_.draw_circle(at + Vector2(x, -4) * k, 5 * k, Color("ffe86a"))
			s_.draw_circle(at + Vector2(x, -3) * k, 2 * k, Color("1c1a1e"))
		s_.draw_arc(at + Vector2(0, 3) * k, 9 * k, 0.3, PI - 0.3, 10, Color("1c1a1e"), 2.4 * k)
		s_.draw_rect(Rect2(at + Vector2(-13, -26) * k, Vector2(26, 9) * k), Color("3a3a44"))
		s_.draw_line(at + Vector2(-19, -17) * k, at + Vector2(19, -17) * k, Color("3a3a44"), 4 * k)

	## One of the dice: a goblin, or some coins.
	func _die(s_: Solid, d: int) -> void:
		s_.deep = 40.0
		s_.draw_rect(Rect2(-38, -38, 76, 76), Color("f4ecd8") if d > 0 else Color("d8e8c0"))
		s_.deep = 6.0
		s_._n += 3
		if d == 0: goblin(s_, Vector2(0, 5), 1.05)
		else: for j in d: s_.disc(Vector2((j - (d - 1) / 2.0) * 21, 0), 9.5, Color("e8b830"))

	func _mat(s_: Solid) -> void: s_.disc(Vector2.ZERO, 28, Color("244534"))

	func _sat(s_: Solid) -> void:
		_mat(s_)
		s_._n += 4
		goblin(s_, Vector2.ZERO, 1.0)

	func _draw() -> void:
		frame("GOBLIN TAX: first to %d" % GOAL, ("%s: pay one off. [%s]: let them have it" % [Controls.key("use"), Controls.key("next")] if caught and turn == 0 else "%s: roll. [%s]: stop, and keep it. %s: get up" % [Controls.key("use"), Controls.key("next"), Controls.key("back")]))
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(20, 56), Vector2(840, 434)), Color("37694c"), 15, Color("7a5638"), 13.0)
		for i in 2:
			var b := a + Vector2(48 + i * 560, 84)
			draw_rect(Rect2(b, Vector2(224, 84)), Color("1c3a2a") if turn != i else Color("244f38"))
			if turn == i: draw_rect(Rect2(b, Vector2(224, 84)), UI.GREEN, false, 3)
			text(b + Vector2(12, 28), ["Norb", who][i], 22, UI.TEXT, Kit.bold)
			text(b + Vector2(160, 34), str(have[i]), 34, UI.AMBER, Kit.title)
			bar(b + Vector2(12, 44), 200, float(have[i]) / GOAL, UI.AMBER)
			text(b + Vector2(12, 78), "one bribe" if bribe[i] else "no bribes left", 16, UI.DIM)
		middle(a + Vector2(440, 108), "IN THE POT", 18, Color("a8d0b0"), Kit.bold)
		middle(a + Vector2(440, 160), str(pot), 54, Color("ffd86a"), Kit.title)
		for i in 3: # the goblins that have sat down
			var at := a + Vector2(340 + i * 100, 214)
			Solid.stand(self, "sat" if i < kept else "mat", at, 1.0, _sat if i < kept else _mat, {"size": Vector2(130, 90), "low": 34.0, "pitch": 14.0, "yaw": -10.0})
		for i in dice.size():
			var at := a + Vector2(440 + (i - (dice.size() - 1) / 2.0) * 100, 330)
			var d: int = dice[i]
			var up := 0.0
			var lean := (i * 37 % 11 - 5) * 0.022
			if spin > 0.0:
				d = FACES[int(t * 26 + i * 7) % 6]
				up = absf(sin(t * 13 + i)) * 26 * spin / 0.55
				lean = sin(t * 20 + i * 2) * 0.35
			draw_rect(Rect2(at + Vector2(-32, -26), Vector2(76, 76)), Color(0, 0, 0, 0.3))
			Solid.turned(self, "die %d" % d, at - Vector2(0, up), lean, 1.0, _die.bind(d), Rect2(a + Vector2(24, 60), Vector2(832, 426)), {"size": Vector2(150, 130), "low": 60.0, "pitch": 22.0, "yaw": -14.0})
		if dice.is_empty(): middle(a + Vector2(440, 336), "%s to roll" % ["Norb", who][turn], 26, Color("a8d0b0"), Kit.hand)
		draw_set_transform(Vector2.ZERO)
		middle(a + Vector2(440, 440), said, 25 if said.length() < 68 else 22, UI.TEXT, Kit.hand)


# ================================================================ what it's made of
static func big(m: Kit.Mesher, at: Vector3, id: String, k := 1.0) -> void:
	var q := head(id)
	var c := Color(q[4][0])
	var d := Color(q[4][1])
	var v := func(x: float, y: float, z: float) -> Vector3: return at + Vector3(x, y, z) * k
	m.cyl(at, 0.06 * k, 0.06 * k, 0.015 * k, Color("26262c"), 0, 0, 10)
	if id == "gary": return
	m.box(v.call(0, 0.06, 0), Vector3(0.07, 0.09, 0.05) * k, d if id != "foot" else c)
	if id in ["gramp", "salt"]: m.box(v.call(0, 0.2, 0), Vector3(0.17, 0.17, 0.15) * k, c)
	else: m.ball(v.call(0, 0.2, 0), Vector3(0.1, 0.1, 0.095) * k, c)
	for x: float in [-0.04, 0.04]: m.ball(v.call(x, 0.21, 0.085), Vector3(0.016, 0.02, 0.012) * k, Color("1c1a1e"))
	match id:
		"vex", "night": m.ball(v.call(0, 0.245, -0.01), Vector3(0.106, 0.075, 0.1) * k, d if id == "vex" else c.darkened(0.15)).bar(v.call(0, 0.31, 0), v.call(0, 0.37, -0.03), 0.018 * k, d)
		"mom", "duck": m.ball(v.call(0, 0.25, -0.02), Vector3(0.11, 0.075, 0.1) * k, d)
		"ham", "norb": m.cyl(v.call(0, 0.28, 0), 0.12 * k, 0.12 * k, 0.012 * k, d).cyl(v.call(0, 0.29, 0), 0.07 * k, 0.065 * k, 0.07 * k, d)
		"beige": m.box(v.call(0, 0.21, 0.02), Vector3(0.205, 0.05, 0.155) * k, d)
		"horse", "snail": for x: float in [-0.05, 0.05]: m.bar(v.call(x, 0.27, 0), v.call(x * 1.3, 0.35, 0), 0.016 * k, c)
		"salt": m.box(v.call(0, 0.31, 0), Vector3(0.18, 0.05, 0.16) * k, d)
		"foot": m.ball(v.call(0, 0.19, 0.045), Vector3(0.07, 0.065, 0.06) * k, d)


static func _game(m: Kit.Mesher, at: Vector3, id: String, k := 1.0) -> void:
	var q: Array = GAMES.filter(func(r: Array) -> bool: return r[0] == id)[0]
	var c := Color(q[3][0])
	var d := Color(q[3][1])
	m.box(at + Vector3(0, 0.21, 0) * k, Vector3(0.32, 0.42, 0.07) * k, c)
	m.say(at + Vector3(0, 0.33, 0.038) * k, Vector3.ZERO, (q[1] as String).to_upper(), 0.095 * k, d, "title")
	if id == "envoy": m.ball(at + Vector3(0, 0.14, 0.034) * k, Vector3(0.075, 0.075, 0.006) * k, d).box(at + Vector3(0, 0.055, 0.037) * k, Vector3(0.3, 0.05, 0.004) * k, Color("3a5a8a"))
	else: for i in 3: m.box(at + Vector3(-0.08 + i * 0.08, 0.1 + i % 2 * 0.07, 0.037) * k, Vector3(0.09, 0.026, 0.004) * k, d).box(at + Vector3(-0.1 + i * 0.08, 0.12 + i % 2 * 0.07, 0.037) * k, Vector3(0.03, 0.03, 0.004) * k, d)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var pink := Color("d83a6a")
	var gold := Color("e8b830")
	var wood := Color("7a5638")
	var dark := Color("26262c")
	var S := ComicBooks.SERIES
	match kind:
		"nd_roof": # the longest box there is
			m.size = v.call(6.4, 0, 1.0)
			m.box(v.call(0, 0.55, 0), v.call(6.4, 1.1, 1.0), Color("f0ece0")).box(v.call(0, 0.98, 0), v.call(6.5, 0.12, 1.1), Color("d8d0bc")).say(v.call(0, 0.5, 0.51), Vector3.ZERO, "COMICS A TO Z", 0.62, pink, "title")
			for i in 14: m.at(v.call(-2.9 + i * 0.446, 1.25, 0), v.call(0, 0, (i * 5) % 7 - 3)).box(Vector3.ZERO, v.call(0.05, 0.62, 0.8), Color(S[(ComicBooks.ORDER + ComicBooks.MORE)[i % 12]][1 + i % 3])).at()
		"nd_glass":
			m.size = v.call(2.2, 2.2, 0.6)
			m.box(v.call(0, 0.25, 0), v.call(2.2, 0.5, 0.56), pink).box(v.call(0, 2.16, 0), v.call(2.2, 0.08, 0.56), pink).box(v.call(0, 1.33, -0.26), v.call(2.2, 1.6, 0.03), Color("3a2a4a"))
			for i in 2: m.box(v.call(0, 0.52 + i * 0.78, 0), v.call(2.16, 0.03, 0.5), Color("d8e8f0"))
			for i in 9: ComicBooks.small(m, v.call(-0.85 + (i % 5) * 0.42 + 0.2 * (i / 5), 0.54 + (i / 5) * 0.78, 0.04), ComicBooks.TOYS2[i][0], 1.35)
			for x: float in [-1.08, 1.08]: m.box(v.call(x, 1.33, 0.26), v.call(0.04, 1.6, 0.04), gold)
			m.light(v.call(0, 1.7, 0.5), Color("ffe0f0"), 0.9, 2.6)
		"nd_heads": # a tower of little boxes
			m.size = v.call(1.6, 2.0, 0.6)
			m.box(v.call(0, 0.95, -0.24), v.call(1.6, 1.9, 0.06), gold).box(v.call(0, 0.08, 0), v.call(1.6, 0.16, 0.54), gold)
			for y in 3:
				m.box(v.call(0, 0.5 + y * 0.45, 0), v.call(1.56, 0.03, 0.46), Color("fff0c0"))
				for i in 5: m.at(v.call(-0.6 + i * 0.3, 0.64 + y * 0.45 - (0.45 if y == 0 and i % 2 else 0.0), 0.04), v.call(0, (i * 7 + y * 5) % 9 - 4, 0)).box(Vector3.ZERO, v.call(0.2, 0.25, 0.2), pink).box(v.call(0, 0.1, 0), v.call(0.205, 0.05, 0.205), gold).ball(v.call(0, -0.02, 0.1), v.call(0.065, 0.065, 0.01), Color("8a1a44")).at()
			m.box(v.call(0, 2.06, 0), v.call(1.6, 0.36, 0.1), dark).say(v.call(0, 2.05, 0.055), Vector3.ZERO, "BIG HEADS $5", 0.25, Color("ffe8a0"), "title")
			big(m, v.call(-0.55, 1.42, 0.16), "ham", 1.0)
			big(m, v.call(0.55, 1.42, 0.16), "vex", 1.0)
		"nd_games":
			m.size = v.call(1.8, 1.9, 0.5)
			m.box(v.call(0, 0.95, -0.2), v.call(1.8, 1.9, 0.06), wood, 1).box(v.call(0, 0.1, 0), v.call(1.8, 0.2, 0.46), wood, 1)
			for y in 3:
				m.box(v.call(0, 0.32 + y * 0.52, 0), v.call(1.76, 0.03, 0.42), wood.lightened(0.12), 1)
				for i in 5:
					if y == 1 and i in [1, 3]: _game(m, v.call(-0.7 + i * 0.35, 0.34 + y * 0.52, 0.05), "envoy" if i == 1 else "fleet")
					else: m.at(v.call(-0.7 + i * 0.35, 0.34 + y * 0.52 + 0.17, 0), v.call(0, (i * 5 + y * 3) % 7 - 3, 0)).box(Vector3.ZERO, v.call(0.27, 0.34, 0.06), Color.from_hsv(fposmod(i * 0.17 + y * 0.29, 1.0), 0.4, 0.55)).box(v.call(0, 0.09, 0.032), v.call(0.2, 0.06, 0.004), Color("f0ece0")).at()
			m.light(v.call(0, 1.4, 0.5), Color("fff0d8"), 0.5, 2.0)
		"nd_shelf": # what's on it is what's for sale
			m.size = v.call(2.6, 1.9, 0.6)
			m.box(v.call(0, 0.95, -0.24), v.call(2.6, 1.9, 0.06), wood, 1)
			for y: float in [0.1, 0.95, 1.86]: m.box(v.call(0, y, 0), v.call(2.6, 0.06, 0.54), wood, 1)
			_die(m, v.call(-0.75, 0.42, 0.02), 0.27)
			for i in 6: m.at(v.call(0.3 + (i % 3) * 0.32, 0.22 + (i / 3) * 0.15, 0), v.call(0, i * 3 - 6, 0)).box(Vector3.ZERO, v.call(0.3, 0.14, 0.32), Color(["26262c", "3a3a44"][i % 2])).box(v.call(0, 0, 0.165), v.call(0.24, 0.07, 0.004), Color("f0ece0")).at()
			m.box(v.call(-0.7, 1.36, -0.1), v.call(0.6, 0.72, 0.05), gold).box(v.call(-0.7, 1.36, -0.07), v.call(0.46, 0.58, 0.02), Color("c83a4a")).box(v.call(-0.7, 1.56, -0.055), v.call(0.46, 0.14, 0.01), gold)
			m.box(v.call(0.5, 1.34, -0.05), v.call(0.36, 0.7, 0.03), Color("c83a4a")).ball(v.call(0.5, 1.66, -0.05), v.call(0.11, 0.12, 0.03), Color("e0b090"))
			m.light(v.call(-0.7, 1.5, 0.5), Color("ffe8b0"), 0.8, 2.2)
		"nd_desk":
			m.size = v.call(1.5, 0.95, 0.8)
			m.box(v.call(0, 0.78, 0), v.call(1.5, 0.06, 0.8), wood, 1)
			for x: float in [-0.68, 0.68]: m.box(v.call(x, 0.38, 0), v.call(0.07, 0.76, 0.7), wood.darkened(0.15), 1)
			m.box(v.call(0, 0.82, 0.02), v.call(0.7, 0.02, 0.55), Color("2a4a3a")).box(v.call(0, 0.84, 0.02), v.call(0.26, 0.015, 0.38), Color("c83a4a")).box(v.call(0, 0.852, -0.1), v.call(0.26, 0.006, 0.08), gold)
			for i in 5: m.box(v.call(-0.52, 0.83 + i * 0.022, 0.05), v.call(0.26, 0.018, 0.38), Color(S[ComicBooks.ORDER[i]][1]))
			m.cyl(v.call(0.55, 0.81, -0.2), 0.09, 0.09, 0.03, dark).bar(v.call(0.55, 0.84, -0.2), v.call(0.4, 1.25, -0.15), 0.015, Color("9aa0a6")).bar(v.call(0.4, 1.25, -0.15), v.call(0.12, 1.18, 0.0), 0.015, Color("9aa0a6")).cyl(v.call(0.12, 1.1, 0.0), 0.12, 0.05, 0.1, Color("3a8a5a")).light(v.call(0.1, 1.05, 0.05), Color("fff0c8"), 0.9, 1.8)
		"nd_table":
			m.size = v.call(1.5, 0.8, 1.1)
			m.box(v.call(0, 0.72, 0), v.call(1.5, 0.07, 1.1), wood, 1).box(v.call(0, 0.765, 0), v.call(1.3, 0.015, 0.9), Color("2f5a42"))
			for x: float in [-0.65, 0.65]: for z: float in [-0.45, 0.45]: m.box(v.call(x, 0.35, z), v.call(0.08, 0.7, 0.08), wood.darkened(0.15), 1)
			for i in 5: m.at(v.call(-0.2 + (i % 3) * 0.17, 0.8, 0.12 - (i / 3) * 0.17), v.call(0, i * 34, 0)).box(Vector3.ZERO, v.call(0.07, 0.07, 0.07), Color("f4ecd8") if i % 3 else Color("8ac06a")).at()
			for i in 9: m.cyl(v.call(0.42 + (i % 3) * 0.06, 0.775 + (i / 3) * 0.012, 0.25), 0.03, 0.03, 0.012, gold, 0, 0, 8)
			m.cyl(v.call(-0.5, 0.775, -0.25), 0.035, 0.035, 0.13, Color("3aa85a")).cyl(v.call(0.5, 0.775, -0.3), 0.12, 0.14, 0.05, Color("c8483a")).ball(v.call(0.5, 0.83, -0.3), v.call(0.11, 0.05, 0.11), Color("e8902a"))
		"lr_tall": # figures, big heads and boxes
			m.size = v.call(1.3, 2.1, 0.45)
			m.box(v.call(0, 1.05, -0.2), v.call(1.3, 2.1, 0.04), Color("4a3a4a"))
			for x: float in [-0.63, 0.63]: m.box(v.call(x, 1.05, 0), v.call(0.04, 2.1, 0.42), pink)
			for y: float in [0.04, 0.55, 0.98, 1.41, 2.08]: m.box(v.call(0, y, 0), v.call(1.26, 0.035, 0.42), pink)
			var on: PackedStringArray = str(o.get("on", ";;")).split(";")
			if on.size() < 3: on = PackedStringArray(["", "", ""])
			var n := 0
			for id: String in on[2].split(",", false):
				_game(m, v.call(-0.3 + n * 0.6, 0.06, 0.04), id, 1.0)
				n += 1
			n = 0
			for id: String in on[1].split(",", false):
				big(m, v.call(-0.5 + (n % 7) * 0.168, 0.57 + (n / 7) * 0.43, 0.06 - 0.07 * (n % 2)), id, 0.9)
				n += 1
			n = 0
			for id: String in on[0].split(",", false):
				ComicBooks.small(m, v.call(-0.5 + (n % 9) * 0.125, 1.43, 0.06 if n % 2 == 0 else -0.08), id, 0.9)
				n += 1
			m.light(v.call(0, 1.3, 0.45), Color("ffe0f0"), 0.7, 2.2)
		"lr_bigdie":
			m.size = v.call(0.7, 0.65, 0.7)
			_die(m, v.call(0, 0.33, 0), 0.34)
		"lr_tapes":
			m.size = v.call(0.6, 1.5, 0.4)
			for i in 11: m.at(v.call((i * 7 % 5 - 2) * 0.012, 0.08 + i * 0.13, 0), v.call(0, (i * 5) % 11 - 5, 0)).box(Vector3.ZERO, v.call(0.5, 0.12, 0.3), dark if i % 3 else Color("4a3a34")).box(v.call(0, 0, 0.152), v.call(0.4, 0.07, 0.004), Color(["f0ece0", "e8b830", "a8d0e0", "e89aa0"][i % 4])).at()
			m.say(v.call(0, 0.6, 0.165), Vector3.ZERO, "DO NOT TAPE OVER", 0.045, dark)
		"lr_vexman": # he's flat
			m.size = v.call(0.9, 1.9, 0.3)
			var red := Color("c83a4a")
			var blue := Color("2a3a7a")
			for x: float in [-0.13, 0.13]: m.box(v.call(x, 0.42, 0), v.call(0.2, 0.84, 0.03), blue).box(v.call(x, 0.12, 0.018), v.call(0.22, 0.24, 0.01), gold)
			m.box(v.call(0, 0.95, -0.02), v.call(0.8, 1.1, 0.015), gold.darkened(0.25)).box(v.call(0, 1.1, 0), v.call(0.52, 0.6, 0.03), red).say(v.call(0, 1.15, 0.02), Vector3.ZERO, "V", 0.36, gold, "title")
			m.bar(v.call(-0.28, 1.32, 0), v.call(-0.42, 1.0, 0), 0.05, red).bar(v.call(-0.42, 1.0, 0), v.call(-0.24, 0.86, 0), 0.05, red).bar(v.call(0.28, 1.32, 0), v.call(0.42, 1.0, 0), 0.05, red).bar(v.call(0.42, 1.0, 0), v.call(0.24, 0.86, 0), 0.05, red)
			m.ball(v.call(0, 1.6, 0), v.call(0.17, 0.2, 0.025), Color("e0b090")).ball(v.call(0, 1.69, 0.004), v.call(0.19, 0.13, 0.026), gold).box(v.call(0, 1.86, 0), v.call(0.05, 0.14, 0.03), gold).box(v.call(0, 1.52, 0.028), v.call(0.1, 0.025, 0.006), Color.WHITE)
			for x: float in [-0.06, 0.06]: m.ball(v.call(x, 1.59, 0.026), v.call(0.018, 0.022, 0.006), dark)
			m.box(v.call(0, 0.02, 0), v.call(0.6, 0.04, 0.3), Color("b88a5a")).bar(v.call(0, 0.9, -0.03), v.call(0, 0.03, -0.14), 0.03, Color("b88a5a"))
		"lr_grail":
			m.size = v.call(1.0, 0, 0.12)
			m.box(v.call(0, 1.75, 0.03), v.call(0.96, 1.2, 0.06), gold, 0, 0.12).box(v.call(0, 1.75, 0.065), v.call(0.8, 1.04, 0.01), Color("26262c")).box(v.call(0, 1.75, 0.075), v.call(0.6, 0.84, 0.01), Color("2a3a7a"))
			m.box(v.call(0, 2.07, 0.083), v.call(0.6, 0.18, 0.008), gold).say(v.call(0, 2.06, 0.09), Vector3.ZERO, "CAPTAIN VEX", 0.12, Color("1c1a1e"), "title").box(v.call(0, 1.6, 0.083), v.call(0.2, 0.3, 0.008), Color("c83a4a")).ball(v.call(0, 1.82, 0.085), v.call(0.075, 0.085, 0.01), Color("e0b090")).box(v.call(0, 1.88, 0.09), v.call(0.16, 0.06, 0.008), gold)
			m.say(v.call(-0.22, 1.9, 0.09), Vector3.ZERO, "1", 0.13, Color("f4ecd8"), "title").light(v.call(0, 2.1, 0.5), Color("ffe8a0"), 0.9, 2.2)
		_: return false
	return true


## A twenty sided one, near enough: three rings of flat faces.
static func _die(m: Kit.Mesher, at: Vector3, r: float) -> void:
	var c := Color("7a3ab0")
	m.cyl(at + Vector3(0, -r * 0.92, 0), r * 0.35, r * 0.98, r * 0.62, c.darkened(0.2), 0, 0, 5)
	m.cyl(at + Vector3(0, -r * 0.3, 0), r * 0.98, r * 0.98, r * 0.6, c, 0, 0, 5)
	m.cyl(at + Vector3(0, r * 0.3, 0), r * 0.98, r * 0.35, r * 0.62, c.lightened(0.12), 0, 0, 5)
	m.say(at + Vector3(0, 0, r * 1.0), Vector3.ZERO, "20", r * 0.75, Color("ffe8a0"), "title")
