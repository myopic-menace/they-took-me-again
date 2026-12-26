class_name Overheard
extends RefCounted
## Two people having it out on a sidewalk, somewhere near him. He can walk past and get the gist, or stop, and be asked what he thinks.
## Five pairs here, five in overheard_more.gd and five in overheard_third.gd, three goes each: they turn up again another day, further along, and
## they remember whose side he took. Nobody has to be
## talked to: one that's been heard as he goes by carries on without him.
## Extras.box("overheard"): {pair: how many goes are over}, "<pair>_<go>" what he told them, "breath" when the next can start.

const GAP := 420.0
const FAR := 44.0
## "who": the two of them. "as": other names they go by, that time. "goes": what's heard, what's said if he stops ("was" first, going by
## what he told them the time before), what he can tell them, and how they take it. "again": if he won't leave them alone.
const PAIRS := {
	"couch": {"who": ["Boggs", "Rudy"], "prop": "couch", "again": [["Boggs", "We're on the clock, pal."], ["Rudy", "We've been on the clock since Friday. It's a good clock."]], "goes": [
		{"hear": [[1, "Is it this one?"], [0, "Does it look like this one?"], [1, "They all look like this one."], [0, "It says a green house."], [1, "That's green."], [0, "That's teal, Rudy. I'm not losing my job over a teal."]],
			"say": [["Norb", "That's a couch."], ["Rudy", "Since Friday."], ["Norb", "Whose IS it?"], ["Boggs", "Couldn't tell you. The name got wet. It's going to a green house in Pudding Falls."], ["Rudy", "There's six. We've done four."], ["Norb", "And the other two?"], ["Boggs", "One's my place. The other one's teal."]],
			"ask": ["Knock on EVERY door", "Put it down. Let it decide"], "then": [
				[["Boggs", "We did that on the last street. A lady gave us a second couch."], ["Norb", "Where's it NOW?"], ["Rudy", "In the truck. We've had to put them back to back."]],
				[["Rudy", "That's what I said."], ["Boggs", "That's how we lost the piano, Rudy."]]]},
		{"hear": [[1, "I'm only saying. It's a good couch."], [0, "We don't sit on the couch, Rudy."], [1, "You slept on it."], [0, "I was guarding it."], [1, "You had a pillow."]],
			"was": [[["Boggs", "You. We knocked on every door. One fella thought we were his sons. We stayed for lunch."]], [["Rudy", "We put it down, like you said. It's been deciding ever since."]]],
			"say": [["Boggs", "The paper's dried out. You can read some of it now."], ["Norb", "WELL?"], ["Boggs", "B. O. G. And then it's mustard."], ["Norb", "...The bog. It's for the bog."], ["Rudy", "What's a bog want with a couch?"], ["Norb", "Have you ever BEEN in one? There's nowhere to sit."]],
			"ask": ["Look for somebody who's standing", "Get the MUSTARD off"], "then": [
				[["Boggs", "That's everybody, pal."], ["Rudy", "That fella's leaning."], ["Boggs", "Write him down."]],
				[["Boggs", "Now THAT'S evidence."], ["Rudy", "That's my lunch."]]]},
		{"hear": [[0, "Read it again."], [1, "C. Boggs."], [0, "There can't be two of us, Rudy."], [1, "Well, who's the other one?"], [0, "That's what I'd like to know."]],
			"say": [["Boggs", "Somebody's going around with my name. He's bought himself a couch with it."], ["Norb", "And he lives in a GREEN house."], ["Boggs", "I live in a green house!"], ["Rudy", "He knows where you live, Boggs."], ["Norb", "...Did YOU ever order a couch?"], ["Boggs", "In March. It never came. I've left them nine messages. It's a terrible company."], ["Rudy", "...That's you? In the messages? You're very rude."]],
			"ask": ["Sit DOWN, Boggs. It's yours", "He'll have to SIGN for it"], "then": [
				[["Boggs", "..."], ["Boggs", "It's a good couch."], ["Rudy", "I've been saying."], ["Boggs", "It's five months late, though. I'm going to call them again."]],
				[["Boggs", "I'll need to see some identification."], ["Rudy", "You know who you are, Boggs."], ["Boggs", "It's policy."], ["Boggs", "..."], ["Boggs", "Yeah. That's him, all right."]]]}]},
	"lost": {"who": ["Darla", "Lamar"], "again": [["Darla", "We're fine, hon. We know exactly where we are. It's everything else."], ["Lamar", "Don't tell him that, Darla."]], "goes": [
		{"hear": [[0, "We're on a lake, Lamar."], [1, "We're not on a lake."], [0, "The map's got us on a lake."], [1, "That's coffee, Darla."], [0, "Then we're in the coffee."]],
			"say": [["Norb", "Where are you trying to get?"], ["Lamar", "Toledo."], ["Norb", "This is Pudding Falls."], ["Darla", "That's what they said in the last town."], ["Norb", "Which town was that?"], ["Lamar", "Pudding Falls."], ["Norb", "How many times?"], ["Darla", "We thought it was a chain."]],
			"ask": ["Go LEFT at the water tower", "Throw the map away"], "then": [
				[["Lamar", "We went right at it. Every time."], ["Darla", "I said left."], ["Lamar", "You said \"your other right\"."], ["Darla", "That's left, Lamar."]],
				[["Darla", "We can't, hon. It's rented."]]]},
		{"hear": [[1, "There's that water tower."], [0, "It's a different one."], [1, "It's got the same name on it."], [0, "It's a popular name, Lamar."]],
			"was": [[["Lamar", "We went left. It's very pretty, left."], ["Darla", "It comes back."]], [["Darla", "We gave the map back. They charged us for the lake."]]],
			"say": [["Darla", "We like this Pudding Falls better than the other four. The people are friendlier."], ["Norb", "It's me. I'm the SAME PERSON."], ["Darla", "See? The last one was nervous."], ["Norb", "I'm nervous."], ["Darla", "Not like him, hon."]],
			"ask": ["There's a BUS", "Try it BACKWARDS"], "then": [
				[["Lamar", "We were on the bus. We only got off to ask."]],
				[["Darla", "Backwards?"], ["Norb", "The road thinks you're coming. It lets you go."], ["Lamar", "...Get the mirror, Darla."]]]},
		{"hear": [[0, "A man asked me the way to the library."], [1, "What'd you tell him?"], [0, "Left at the pie."], [1, "Well, that's right."], [0, "I know it's right. We've been past it thirty times."]],
			"was": [[], [["Lamar", "We did it backwards. It worked. We waved at everybody we'd ever met."]]],
			"say": [["Norb", "You're STILL here."], ["Darla", "We got to Toledo, hon."], ["Norb", "And?"], ["Lamar", "Nobody knew us."], ["Darla", "So we came home. Well. We came here."], ["Lamar", "First time we've ever done it on purpose."]],
			"ask": ["Welcome to Pudding Falls. AGAIN", "What was in Toledo?"], "then": [
				[["Darla", "Now, that's nice. None of the others ever said that."]],
				[["Darla", "My sister. She'd moved."], ["Norb", "Where to?"], ["Lamar", "She left a map."], ["Darla", "It's got coffee on it."]]]}]},
	"fish": {"who": ["Ernie", "Mitch"], "again": [["Mitch", "Did I say it could whistle?"], ["Ernie", "You're scaring him, Mitch."]], "goes": [
		{"hear": [[0, "It was this big."], [1, "That's a bait. Mine was this big."], [0, "That's as far as your arms go."], [1, "That's why I stopped."]],
			"say": [["Norb", "How big IS this fish?"], ["Ernie", "Three foot."], ["Mitch", "Five. And it gave me a look."], ["Norb", "What kind of look?"], ["Mitch", "Like it knew my brother."]],
			"ask": ["I believe the THREE FOOT", "I believe the look"], "then": [
				[["Ernie", "Thank you. It was four."]],
				[["Mitch", "My brother's a mechanic. I think it was about a bill."]]]},
		{"hear": [[0, "Eight foot, nose to tail."], [1, "Mine didn't have a tail."], [0, "How'd it steer?"], [1, "It leaned."]],
			"was": [[["Ernie", "Here's the man who believes me. Tell him it was eight."]], [["Mitch", "You believed the look. I went back. It's still got it."]]],
			"say": [["Norb", "WHERE was this?"], ["Ernie", "The creek."], ["Norb", "The creek's FOUR FEET across."], ["Ernie", "It had to turn around in sections."], ["Mitch", "Mine had a hat."], ["Norb", "...What brim?"], ["Mitch", "About two inches."], ["Norb", "That's nearly a trilby."], ["Ernie", "You're not going to ask about my sections?"]],
			"ask": ["Show me the ROD", "Show me the HAT"], "then": [
				[["Ernie", "It ate the rod."], ["Mitch", "It ate mine first."], ["Ernie", "...Is yours blue?"], ["Mitch", "Is yours called Alan?"]],
				[["Mitch", "It went back for it."], ["Norb", "I'd have gone back for it too."]]]},
		{"hear": [[0, "I've never told anybody this."], [1, "Go on."], [0, "I can't swim. I don't go near the water."], [1, "I'm allergic to fish."], [0, "...So the eight foot one."], [1, "There was never any foot, Ernie."]],
			"say": [["Norb", "There's no fish?"], ["Ernie", "I was buying worms. For the garden. And he said, \"Are they biting?\""], ["Mitch", "I only wanted somebody to talk to. So I said five foot."], ["Norb", "..."], ["Norb", "I run a whole FORUM like that."]],
			"ask": ["Then keep TALKING", "It's still a good fish"], "then": [
				[["Ernie", "What about?"], ["Mitch", "..."], ["Mitch", "I saw a bird once."], ["Ernie", "How big?"], ["Mitch", "This big."]],
				[["Mitch", "It was, wasn't it?"], ["Ernie", "I'll miss him."], ["Norb", "I'd have known him anywhere. He had a hat."]]]}]},
	"papers": {"who": ["Glenda", "Norris"], "as": {1: ["Not Glenda", "Not Norris"]}, "again": [[0, "Would you ask him if he's Norris?"], [1, "Would you tell her I'm not?"]], "goes": [
		{"hear": [[0, "Are you Norris Dunphy?"], [1, "Never heard of him."], [0, "It's on your shirt."], [1, "It's his shirt."], [0, "Then where's he?"], [1, "Cold, I'd think."]],
			"say": [["Glenda", "Nine months I've been after this man. All I have to do is hand him an envelope."], ["Norris", "I'm only a fella in a shirt."], ["Norb", "Don't TAKE it. It's always an envelope. Nobody was ever ruined by a bag."], ["Norris", "See, he understands. Norris would've liked him."]],
			"ask": ["RUN, Norris", "What's IN the envelope?"], "then": [
				[["Norris", "I can't run. I'm not Norris, and I've got a knee."]],
				[["Glenda", "I'm not allowed to look. I'm allowed to wonder."], ["Norb", "What do you wonder?"], ["Glenda", "If I should've been a dentist."]]]},
		{"hear": [[0, "Nice weather, for a Norris."], [1, "I would not know. I am French."], [0, "Say something French."], [1, "Croissant."], [0, "...Oh, he's good."]],
			"say": [["Norb", "I know a disguise when I SEE one. You're Norris."], ["Not Norris", "Bonjour. We have never met. How's the hat?"], ["Norb", "It's fine, thank y... How do you know about the hat?"], ["Not Norris", "It is on you."], ["Not Glenda", "Would either of you gentlemen care for a free envelope?"]],
			"ask": ["NOBODY gives away envelopes", "What if Norris wants it?"], "then": [
				[["Not Glenda", "It's a promotion."], ["Not Norris", "What's the catch?"], ["Not Glenda", "You'd have to be Norris."], ["Not Norris", "There is always something."]],
				[["Not Norris", "He does not. He told me so himself. In French."]]]},
		{"hear": [[0, "I'm tired, Norris. I've got a blister."], [1, "I'm tired of being French."], [0, "Then take it."], [1, "Is it bad?"], [0, "I don't know. It's an envelope."]],
			"say": [["Norris", "Nine months. I've missed two birthdays. One of them was mine."], ["Norb", "...I've got a drawer of mail I never opened. I tell people it's evidence."], ["Norris", "What do you do about it?"], ["Norb", "I got a bigger drawer."]],
			"ask": ["Open it. We'll stand RIGHT HERE", "Give it here. I'LL read it"], "then": [
				[["Norris", "\"Dear Mr. Dunphy. In March, we charged you four dollars for a dog license. You do not have a dog.\""], ["Norris", "\"We are sorry. Here is four dollars.\""], ["Norb", "...That's IT?"], ["Glenda", "I've gone through two pairs of shoes."], ["Norris", "I've been living in a shed."], ["Norris", "Do you want a coffee? I've got four dollars."]],
				[["Norb", "\"Dear Mr. Dunphy. We charged you for a dog license. You don't have a dog. Here's four dollars.\""], ["Norris", "Is that all of it?"], ["Norb", "There's a P.S. \"WOULD you like a dog?\""], ["Norris", "..."], ["Norris", "You know, it's been a long nine months."], ["Glenda", "I know a dog, Norris."]]]}]},
	"after": {"who": ["Mrs. Teagarden", "Mr. Applewhite"], "again": [["Mr. Applewhite", "Don't let us keep you."], ["Mrs. Teagarden", "No, no. Don't let us keep you."]], "goes": [
		{"hear": [[1, "After you."], [0, "No, no. After you."], [1, "I insist."], [0, "I insisted first."], [1, "Then after your insisting."]],
			"say": [["Norb", "How long have you BEEN here?"], ["Mr. Applewhite", "Since the light changed."], ["Norb", "There ISN'T a light."], ["Mrs. Teagarden", "There was when we started, dear."]],
			"ask": ["On three. Both of you", "I'LL go first"], "then": [
				[["Norb", "One. Two. THREE."], ["Mrs. Teagarden", "..."], ["Mr. Applewhite", "..."], ["Mrs. Teagarden", "I thought I'd let you have the three."], ["Mr. Applewhite", "I was going to take the four."]],
				[["Mrs. Teagarden", "Well! Did you hear that? Straight out with it."], ["Mr. Applewhite", "Not so much as a \"may I\"."], ["Mrs. Teagarden", "He'll go far."]]]},
		{"hear": [[1, "Sandwich?"], [0, "Oh, you have it."], [1, "I brought it for you."], [0, "I brought you one."], [1, "Then nobody can start."]],
			"say": [["Mrs. Teagarden", "I missed my bus. I let a man on ahead of me, and he let a family on, and that was the bus."], ["Norb", "You could just walk."], ["Mr. Applewhite", "And leave her standing here?"]],
			"ask": ["One of you has to be rude", "Is anybody WAITING for you?"], "then": [
				[["Mrs. Teagarden", "I was rude once. In 1986."], ["Mr. Applewhite", "What happened?"], ["Mrs. Teagarden", "I got home on time."]],
				[["Mr. Applewhite", "I only went out for milk."], ["Norb", "..."], ["Norb", "Go home. Now. I mean it. Go around the OTHER way, if you have to."], ["Mr. Applewhite", "Is it that late?"], ["Norb", "It gets late fast."]]]},
		{"hear": [[0, "Well. I'll go, then."], [1, "You'll what?"], [0, "I'll go first. You did say."], [1, "...Just like that?"]],
			"was": [[], [["Mr. Applewhite", "I got the milk home. She'd kept my dinner warm. My mother. I'm sixty one."]]],
			"say": [["Mr. Applewhite", "She was going to cross. In front of me."], ["Mrs. Teagarden", "You said \"after you\"."], ["Mr. Applewhite", "I've said it four hundred times. You never took it personally."]],
			"ask": ["Go together. Hold on to something", "You two just like STANDING here"], "then": [
				[["Mrs. Teagarden", "His arm, do you mean?"], ["Mr. Applewhite", "..."], ["Mr. Applewhite", "After you."]],
				[["Mrs. Teagarden", "It is a very nice corner."], ["Mr. Applewhite", "I've written to the town about a bench."], ["Norb", "How wide?"], ["Mr. Applewhite", "I put \"two\"."]]]}]},
}
const NAMES := {"Boggs": "e8b078", "Rudy": "a8d0a0", "Darla": "ffb0c0", "Lamar": "b8c8e8", "Ernie": "d8d090", "Mitch": "a0d0d8", "Glenda": "d0b0e8", "Norris": "e0c0a0", "Not Glenda": "d0b0e8", "Not Norris": "e0c0a0", "Mrs. Teagarden": "e8c8d8", "Mr. Applewhite": "c0d8b8"}
const LOOKS := {
	"Boggs": {"skin": "e0b090", "hair": "5a4030", "hair_style": "short", "beard": "tache", "top": "3a6a8a", "legs": "3a4456", "shoes": "3a2a20", "hat": "cap", "hat_c": "3a6a8a", "belly": 0.6, "badge": true},
	"Rudy": {"skin": "8a5c40", "hair": "2a2020", "hair_style": "short", "top": "3a6a8a", "legs": "3a4456", "shoes": "3a2a20", "tall": 1.07},
	"Darla": {"skin": "e8bc9c", "hair": "d04a78", "hair_style": "curlers", "top": "f0d060", "print": "e86a8a", "legs": "f0ece0", "glasses": "e8e8f0", "belly": 0.4, "jowl": 0.6, "tall": 0.93},
	"Lamar": {"skin": "d8a888", "hair": "c8c4c0", "hair_style": "ring", "top": "7ab0c8", "print": "f0f0e0", "legs": "c8b890", "shoes": "8a6a4a", "hat": "bucket", "hat_c": "c8b890", "belly": 0.5},
	"Ernie": {"skin": "ecc4a4", "hair": "d8d8d4", "hair_style": "ring", "top": "a8483a", "pat": 16, "legs": "5a6a4a", "hat": "bucket", "hat_c": "5a6a4a", "belly": 0.4, "tall": 0.95},
	"Mitch": {"skin": "7a4e38", "hair": "3a3030", "hair_style": "short", "beard": "tache", "top": "4a7a6a", "legs": "6a5a48", "shoes": "4a5a3a", "tall": 1.05},
	"Glenda": {"skin": "c88a66", "hair": "3a2620", "hair_style": "bun", "top": "f0f0f0", "coat": "5a4a6a", "legs": "3a3040", "glasses": "2a2a2a", "tall": 0.97},
	"Norris": {"skin": "f0c8a8", "hair": "b87a4a", "hair_style": "short", "top": "e8e0c8", "badge": true, "legs": "6a6a72", "belly": 0.3},
	"Not Glenda": {"skin": "c88a66", "hair": "f0d878", "hair_style": "long", "top": "f06a9a", "coat": "e8c840", "legs": "3a3040", "glasses": "1a1a1a", "hat": "bucket", "hat_c": "f06a9a", "tall": 0.97},
	"Not Norris": {"skin": "f0c8a8", "hair": "2a2020", "hair_style": "short", "beard": "tache", "top": "f0f0f0", "print": "2a3a7a", "legs": "2a2a34", "glasses": "1a1a1a", "belly": 0.3},
	"Mrs. Teagarden": {"skin": "f0ccb4", "hair": "e8e4e0", "hair_style": "bun", "dress": "8a6a9a", "coat": "b8a0c0", "glasses": "c8a860", "tall": 0.88},
	"Mr. Applewhite": {"skin": "a8704e", "hair": "d8d4d0", "hair_style": "short", "top": "f4f0e4", "tie": "5a7a4a", "coat": "6a6a5a", "legs": "5a5a4e", "tall": 1.02}}
const MEDALS := {"overheard": ["The Honorable Norb", "Five arguments. I was right in ALL of them. I'd have been right the other way, too.", "Five pairs of people argue on the sidewalks. See every one of them through to the end."]}
const FACTS := ["Two people arguing on a sidewalk burn more calories than ONE person who's right.", "A couch goes through a door at an angle. Nobody's ever agreed on the angle.",
	["@Boggs", "\"Couch\" is from the French for \"lie down\", Boggs. The couch has been TELLING you."], ["@Lamar", "Mapmakers put in a town that isn't there, Lamar, to catch people copying. You may have been to it."],
	["@Mitch", "A fish keeps growing its whole life, Mitch. So does a STORY about one."], ["@Mr. Applewhite", "Penguins stand on the edge and wait for somebody else to go first, Mr. Applewhite. It isn't manners. It's seals."]]

const SETS := [PAIRS, OverheardMore.PAIRS, OverheardThird.PAIRS]
static var ALL := PAIRS.merged(OverheardMore.PAIRS).merged(OverheardThird.PAIRS)
static var _on := {} # the ones who are out: {"id", "n", "who": [names], "p": [people], "i": how much has been heard, "wait", "told", "place"}
static var _look := 0.0


static func box() -> Dictionary: return Extras.box("overheard")
static func at(id: String) -> int: return int(box().get(id, 0))
static func over(id: String) -> bool: return at(id) >= ALL[id].goes.size()
static func medal(id: String) -> bool: return id == "overheard" and PAIRS.keys().all(over) or id == "hearsay" and OverheardMore.PAIRS.keys().all(over) or id == "onrecord" and OverheardThird.PAIRS.keys().all(over)
static func names(id: String, n: int) -> Array: return ALL[id].get("as", {}).get(n, ALL[id].who)


## Whose turn it is: the pair that's had the fewest goes, out of the first five that aren't all over.
static func next() -> String:
	for five: Dictionary in SETS:
		var best := ""
		for id: String in five: if not over(id) and (best == "" or at(id) < at(best)): best = id
		if best != "": return best
	return ""


static func can() -> bool:
	return G.place == "pudding" and G.hero == "Norb" and G.special == "" and G.chapter >= 2 and Game.me.story.cases_open() and not G.flags.has("resume")


static func tick(g: Game, dt: float) -> void:
	if not _on.is_empty() and (_on.place != g.place or not _on.p.all(func(q: Variant) -> bool: return is_instance_valid(q))):
		if is_instance_valid(_on.place) and _on.place.things.has("ov_couch"): _on.place.remove("ov_couch") # he's left town, and it's kept as it was
		_on = {}
	if _on.is_empty():
		_look -= dt
		if _look > 0.0 or g.robot: return
		_look = 2.0
		if can() and g.place.inside < 0 and g.guards.is_empty() and g.hour > 8.0 and g.hour < 20.0 and G.seconds >= float(box().get("breath", 0.0)): _come(g)
		return
	var me := g.norb.position
	var far: float = _on.p[0].position.distance_to(me)
	if far > FAR or (g.hour > 21.5 or g.hour < 6.5) and Traffic.out_of_sight(g, _on.p[0].position, 60.0):
		_away(g)
		return
	_on.wait -= dt
	var hear: Array = ALL[_on.id].goes[_on.n].hear
	if _on.i >= hear.size() or _on.wait > 0.0 or far > 7.5 or _on.told or g.place.inside >= 0 or g.busy > 0: return
	var q: Array = hear[_on.i]
	g.bark(q[1], _on.p[q[0]])
	_on.i += 1
	_on.wait = 1.7 + q[1].length() * 0.055


## Out they come, on a sidewalk that he can't see from here, a step apart.
static func _come(g: Game) -> void:
	var id := next()
	if id == "": return
	var w := Walks._somewhere(g)
	if w.is_empty(): return
	var apart := 1.5 if ALL[id].has("prop") else 0.75
	var way := Vector3(apart, 0, 0) if w.along else Vector3(0, 0, apart)
	for s: float in [-1.6, -1.0, -0.5, 0.5, 1.0, 1.6]: if g.place.hits(w.at + way * s, 0.4): return
	start(g, id, w.at, way)


static func start(g: Game, id: String, spot: Vector3, way: Vector3) -> void:
	var p := g.place
	var who := names(id, at(id))
	var l: Array = []
	for i in 2:
		var to: Vector3 = spot + way * (i * 2 - 1)
		l.append(p.person(who[i], to.x, to.z, rad_to_deg(atan2(way.x, way.z)) + 180.0 * i))
	if ALL[id].has("prop"):
		var thing: Array = ALL[id].get("thing", ["The couch", "It's got one cushion on it already. Somebody at the factory had hopes."])
		p.put(ALL[id].prop, spot.x, spot.z, 0.0 if way.x > 0.0 else 90.0, {"c": "b86a4a"}, Places.u("ov_couch", thing[0], thing[1]))
		p._mark_paths()
	_on = {"id": id, "n": at(id), "who": who, "p": l, "i": 0, "wait": 0.6, "told": false, "place": p}


## They've gone. If he heard them out, or stopped, it's got further by the next time.
static func _away(g: Game) -> void:
	var o := _on
	_on = {}
	for who: String in o.who: g.place.drop(who)
	if g.place.things.has("ov_couch"):
		g.place.remove("ov_couch")
		g.place._mark_paths()
	if o.told: return
	if o.i >= ALL[o.id].goes[o.n].hear.size(): _done(o.id, o.n)
	else: box()["breath"] = G.seconds + 60.0


static func _done(id: String, n: int) -> void:
	box()[id] = n + 1
	box()["breath"] = G.seconds + GAP


static func hello(s: Story, who: String) -> bool:
	if _on.is_empty() or who not in _on.who: return false
	var g := s.g
	var o := _on
	var t: Dictionary = ALL[o.id]
	var part: Dictionary = t.goes[o.n]
	for i in 2: g.face(o.p[i], g.norb)
	if o.told:
		await g.talk(t.again.map(func(q: Array) -> Array: return [q[0] if q[0] is String else o.who[q[0]], q[1]]))
		return true
	o.told = true
	var was := int(box().get("%s_%d" % [o.id, o.n - 1], -1))
	var l: Array = part.was[was] if part.has("was") and was >= 0 else []
	await s._case_talk(l + part.say)
	g.lock()
	var i := await g.ask(part.ask)
	g.hush()
	g.loose()
	box()["%s_%d" % [o.id, o.n]] = i
	await s._case_talk(part.then[i])
	_done(o.id, o.n)
	G.nerve = minf(1.0, G.nerve + 0.1)
	if over(o.id): G.cred += 2
	Sound.play("win" if over(o.id) else "clue", -8.0)
	G.save()
	return true


## Every go of every pair, both ways: stopping to talk, and only walking by.
static func robot(g: Game) -> void:
	for id: String in ALL:
		for part: Dictionary in ALL[id].goes:
			for q: Array in part.hear: if q[1].length() > 90: push_error("ROBOT FAILED: too long to shout: " + q[1])
			if part.ask.size() != part.then.size(): push_error("ROBOT FAILED: %s has an answer with nothing after it" % id)
	await g.go("pudding", "square")
	box().clear()
	var turns := 0
	while next() != "" and turns < 60:
		var id := next()
		var n := at(id)
		start(g, id, g.place.nearest_free(g.norb.position + Vector3(3, 0, 0)), Vector3(1.5 if ALL[id].has("prop") else 0.75, 0, 0))
		var o := _on
		if (turns + n) % 3 == 1: # he only walks by
			for i in 60 * 40:
				if o.i >= ALL[id].goes[n].hear.size(): break
				tick(g, 1.0 / 30.0)
		else:
			await g.story.use("@" + str(o.who[turns % 2]))
			await g.story.use("@" + str(o.who[1]))
		_away(g)
		if at(id) != n + 1: push_error("ROBOT FAILED: %s stuck at %d" % [id, n])
		if g.place.folk.has(o.who[0]) or g.place.things.has("ov_couch"): push_error("ROBOT FAILED: %s didn't leave" % id)
		G.extra = JSON.parse_string(JSON.stringify(G.extra))
		turns += 1
	if not medal("overheard") or not medal("hearsay") or not medal("onrecord"): push_error("ROBOT FAILED: it doesn't end")
	# and by itself, wherever he happens to be
	box().clear()
	g.set_hour(14.0, true)
	var came := 0
	for spot: Vector3 in [Vector3(40, 0, 45), Vector3(-60, 0, 100), Vector3(200, 0, 99)]:
		g.norb.position = g.place.nearest_free(spot)
		for i in 60:
			if _on.is_empty(): _come(g)
		if not _on.is_empty():
			came += 1
			_away(g)
	print("OVERHEARD: %d turns, %d of 3 places" % [turns, came])
	if came < 2: push_error("ROBOT FAILED: there's no room for them")
