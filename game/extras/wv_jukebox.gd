class_name WvJukebox
extends RefCounted
## The jukebox in The Greasy Comet: ninety nine buttons, and one song. Nobody's ever listened to all of it. He does, two lines at a
## time, and it's a story. How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_jukebox"): n (how many bits he's heard), told (Wanda knows how it goes).

const NAMES := {"The Jukebox": "ffae6a"}
const FACES := {"The Jukebox": ["jukebox", 1.15, 1.5]}
const SONG := [
	["\"She took the good skillet, she took the dog, too, so I bolted a truck to a rocket.\"", "\"And I'd have turned back, but the burning was through, and my keys were in somebody's pocket.\""],
	["\"Now I'm two hundred miles over Tulsa tonight, with a sandwich that won't stay together.\"", "\"And I wave when I'm passing. She looks at my light, and she thinks that it's only the weather.\""],
	["\"You can't cry up here, for it's nowhere to go. It just sits on your eye like a button.\"", "\"I've seen sixteen sunrises since breakfast, and so I've had sixteen cold breakfasts of mutton.\""],
	["\"Then the radio crackled. She said, 'Is that you? The dog's at the door, and he's howling.'\"", "\"'I've got your side empty. I've got the fries, too. And I'm sorry I said that thing, scowling.'\""],
	["\"So I aimed for the porch, and I let off the brake, and I came down as soft as a feather.\"", "\"And we had us a supper, and most of a cake, and we sat there and looked at the weather.\""],
	["\"But a house is a small place, and mornings are long, and we fought on account of a locket.\"", "\"She took the good skillet. The dog went along. And I went to the shed, for the rocket.\""]]
const MAKES := ["She took the dog. That wasn't in the part I knew. I only knew the \"OH\" part.", "It's a man in a truck in space. They've been playing this in a diner. In front of people.", "Sixteen sunrises a day. That's correct. That's exactly right. Somebody's been up there.",
	"She CALLED him. She kept the fries.", "He came down. They had cake. ...That's it, then. That's a good place to stop.", "..."]
const PICKED := ["B7.", "J41.", "88.", "The one with the gum on it.", "C3.", "99. The last one there is."]
const MEDALS := {"wv_song": ["The Whole Song", "I've heard all of \"Achy Breaky Orbit\". I'm the only one who has. It's a lot to carry.", "Hear every part of the song on the jukebox at The Greasy Comet, and tell Wanda how it goes."]}
const FACTS := [["@Wanda", "That jukebox has been on since 1988. She doesn't hear it any more. She hears it when it stops."], "The Space Station goes around once every ninety two minutes. That's about one long lunch. Somebody ought to wave."]


static func box() -> Dictionary: return Extras.box("wv_jukebox")
static func num(k: String) -> int: return int(box().get(k, 0))
static func told() -> bool: return box().get("told", false)
static func medal(id: String) -> bool: return id == "wv_song" and told()
static func left() -> Array: return [["Parts of the song", num("n"), SONG.size(), "The jukebox at The Greasy Comet. Every button starts it somewhere else.", "The jukebox at the diner."]] if num("n") > 0 else []
static func verb(id: String) -> String: return "Press a button" if id == "jukebox" and G.place == "pudding" and G.photos.has("jukebox") or id == "jukebox" and G.place == "pudding" and G.looked.has("jukebox") else ""


static var _off := 0.0 # till the place has its own tune back
static func tick(g: Game, dt: float) -> void:
	if _off <= 0.0: return
	_off -= dt
	if _off <= 0.0 or g.place and Vector2(g.norb.position.x - 15.0, g.norb.position.z - 59.0).length() > 11.0:
		_off = 0.0
		if Sound._playing == "ohio": Sound.music(g.tune())


static func use(s: Story, id: String) -> bool:
	if id != "jukebox" or G.place != "pudding" or G.special != "" or G.hero != "Norb" or not G.looked.has("jukebox"): return false # the first time, he only looks
	var g := s.g
	var n := num("n")
	Sound.play("clunk", -6.0)
	Sound.music("ohio")
	_off = 25.0
	if n < SONG.size():
		await g.talk([["Norb", PICKED[n]], ["The Jukebox", SONG[n][0]], ["The Jukebox", SONG[n][1]], ["Norb", MAKES[n]]])
		box()["n"] = n + 1
		G.save()
		if n + 1 < SONG.size():
			if n == 0: g.bark("It started in a different place. It's the same song, but it's farther along.")
			return true
		await g.talk([["Norb", "She took the good skillet. That's how it started."], ["Norb", "It isn't ninety nine copies. It's ONE song, and every button gets on at a different stop. And it hasn't got an end."], ["Norb", "It goes around. It's an orbit."]])
	if not told():
		if not g.place.folk.has("Wanda") or WeeHours.away(g.place.folk.Wanda):
			g.bark("Somebody ought to tell Wanda. She's been standing in the middle of this for THIRTY YEARS.")
			return true
		await _tell(s)
		return true
	var i := randi() % SONG.size()
	await g.talk([["The Jukebox", SONG[i][randi() % 2]]])
	g.bark(Fresh.of(["He's nearly home. I always want to tell him.", "It's come around again. So have I.", "This is the good part. It's ALL the good part, if you know what's coming.", "Somebody at the counter hummed it. They were in the wrong orbit."]))
	return true


static func _tell(s: Story) -> void:
	var g := s.g
	g.face(g.norb, g.place.folk.Wanda)
	await g.talk([["Norb", "Wanda. How does that song go?"], ["Wanda", "It goes on, sugar."], ["Norb", "But what happens?"], ["Wanda", "Some fella's sore about a skillet. Then I've got an order up."], ["Norb", "You've never heard the middle?"], ["Wanda", "I'm in the kitchen for the middle."],
		["Norb", "She calls him. On the radio. He comes DOWN, Wanda. She kept the fries. They have a cake."], ["Wanda", "..."], ["Wanda", "They have a cake?"], ["Norb", "Most of one."], ["Wanda", "Well, I'll be. All this time I thought he was just up there."]])
	box()["told"] = true
	G.save()
	Sound.play("win", -6.0)
	await g.talk([["Norb", "Then they fight about a locket, and he goes back up. Then she calls."], ["Wanda", "Every time?"], ["Norb", "Every four minutes. Since 1988."], ["Wanda", "Then I'll catch the next one, hon. Slice of pie. That's on him."]])
	G.fizz = minf(1.0, G.fizz + 0.15)
	Purse.earn(g, 4, "Wanda paid him for fixing the jukebox. It wasn't broken.")


static func robot(g: Game) -> void:
	var s := g.story
	await g.go("pudding", "diner")
	if not g.place.folk.has("Wanda"): g.place.person("Wanda", 12.4, 56.8)
	G.looked["jukebox"] = true
	for i in SONG.size() + 2: await s.use("jukebox")
	if not medal("wv_song"): push_error("ROBOT FAILED: Wanda still doesn't know")
	if g.busy != 0: push_error("ROBOT FAILED: he's stuck at the jukebox")
