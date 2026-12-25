class_name HsIn4
extends RefCounted
## SPOILERS. Inside four small homes on the east side, for hs_homes.gd: sitter, lift, museum and weather.

const VERBS := {"hs_sitter_case": "Help unpack", "hs_lift_panel": "Going up", "hs_museum_case": "Take the tour", "hs_weather_map": "Give the forecast"}

const LOOKS := {
	"Cleo": {"skin": "a8704e", "hair": "2a201e", "hair_style": "bun", "top": "c86a4a", "legs": "3e4658", "shoes": "8a5a3a", "tall": 0.95},
	"Abner": {"skin": "e2b494", "hair": "dcd8d0", "hair_style": "short", "top": "7a2430", "tie": "d8b850", "legs": "2e2a34", "badge": true, "tall": 0.98, "belly": 0.2},
	"Lenore": {"skin": "ecc6aa", "hair": "9a9a9e", "hair_style": "long", "dress": "4a5a48", "shoes": "3a342e", "glasses": "8a3a3a", "tall": 0.96},
	"Otha": {"skin": "6e4632", "hair": "8a8684", "hair_style": "short", "beard": "tache", "top": "4a78a0", "tie": "e0a030", "legs": "4a4238", "tall": 1.02},
}
const NAMES := {"Cleo": "f0a888", "Abner": "e0a0a8", "Lenore": "b0d0a8", "Otha": "98c8f0"}
const FACTS := [
	["@Abner", "The brake came before the elevator. Somebody had to be willing to fall FIRST."],
	["@Otha", "A big raindrop falls at twenty miles an hour. That's under the LIMIT. It knows what it's doing."]]

# ---------------------------------------------------------------- what they've got to say

const CLEO := [
	[["Cleo", "Hi. I don't live here. I'm watching the house for the Hallorans."], ["Norb", "When do they get BACK?"], ["Cleo", "It was only for two weeks."], ["Norb", "When was that?"], ["Cleo", "Three years in April."]],
	[["Cleo", "I haven't touched anything. I've been using the left third of the couch."]],
	[["Norb", "What do they do, the Hallorans?"], ["Cleo", "They go away, mostly."]],
	[["Cleo", "There's a list of rules on the wall. I've added two. I wanted to be on the safe side."]]]
const CLEO_AFTER := [
	[["Cleo", "I used the whole couch last night. Both ends. I'd recommend it."]],
	[["Cleo", "I'm painting the hall in the spring. I asked myself, and I said yes."], ["Norb", "Did you get it in writing?"], ["Cleo", "It's on the list."]]]
const UNPACK := [ # [what she says first, what can come out of the suitcase, what she says to each]
	["I live out of that. It's fine. It's a big suitcase.", ["The slippers", "The alarm clock"], ["They look strange on a floor. ...No. They look like slippers.", "I'll put it by the couch. Facing out. So it isn't staring at anybody."]],
	["One thing. That's what we said. I've been thinking about it since.", ["The good mug", "The bathrobe"], ["It's next to one of theirs. They're getting along.", "There was a hook. It was just standing there, being a hook."]],
	["What's left is mostly sweaters. And this.", ["The framed picture", "The sweaters"], ["That's my sister. She keeps asking for my address. I keep telling her it's temporary.", "There's an empty drawer. I found it the first day. I closed it very quietly."]]]

const ABNER := [
	[["Abner", "Step in, please. Watch the doors."], ["Norb", "This is a LIVING ROOM."], ["Abner", "First floor. Living room. Going up?"]],
	[["Abner", "Forty three years at Hadley's, downtown. Four floors and a basement. Then they got the escalator."], ["Norb", "What's wrong with an escalator?"], ["Abner", "Nobody says good morning to it."]],
	[["Norb", "This house has only got one FLOOR."], ["Abner", "Then we'll have it to ourselves."]],
	[["Abner", "You always face the doors. It isn't a rule. People just do it. I had the back of every head in town."]]]
const ABNER_AFTER := [
	[["Abner", "Roof again, sir?"], ["Norb", "How did you KNOW?"], ["Abner", "You've got a roof look about you."]],
	[["Abner", "I go up there myself now, some nights. I tell myself to watch my step."]]]
const FLOORS := [ # [what he calls out, what's said once the doors are open]
	["Second floor. Linens, luggage, ladies' gloves.", [["Norb", "It's the same ROOM."], ["Abner", "Look again, sir."], ["Norb", "...There's LAUNDRY. There wasn't any laundry on the first floor."]]],
	["Third floor. Toys, lamps, and the complaints window.", [["Norb", "The laundry's GONE. There's boxes. How are you doing this?"], ["Abner", "Forty three years, sir. You learn to move while they're looking at the numbers."]]],
	["Fourth floor. Garden furniture. Offices. This is as far as we go.", [["Norb", "There's a button over that one. It says \"R.\""], ["Abner", "Roof. That was for the staff."], ["Norb", "YOU were the staff."], ["Abner", "..."], ["Abner", "Going down."]]]]

const LENORE := [
	[["Lenore", "Welcome to the museum. It's free. There's a jar, but it's only for looking at."], ["Norb", "What's it a museum of?"], ["Lenore", "Wednesday."], ["Norb", "All of them?"], ["Lenore", "Oh, no. May the fourth, 1983."]],
	[["Lenore", "Please don't lean on the morning. It's the original."]],
	[["Norb", "Do you get a lot of visitors?"], ["Lenore", "The mailman came in once. He's in the collection. He didn't know what he was delivering."]],
	[["Lenore", "The county has a museum of the flood. It's very popular. I went. I was the only one who asked about the day before."]]]
const LENORE_AFTER := [
	[["Lenore", "I've had to make a new label. The case only had the one day in it."]],
	[["Lenore", "I'm thinking of opening a second room. For today."], ["Norb", "What happened today?"], ["Lenore", "You came by. We'll see what else."]]]
const TOUR := [ # what's in the case, one a visit
	[["Lenore", "This is a grocery receipt. 9:14 in the morning. Eggs, bread, a light bulb."], ["Norb", "What was the bulb for?"], ["Lenore", "A lamp had gone out. By 9:40 it was on again. That's as bad as it got."]],
	[["Lenore", "A library card, stamped. The book was about bridges. He brought it back the next week, and said it was good."], ["Norb", "And NOTHING happened? No lights? No low humming?"], ["Lenore", "A dog barked at noon. It was at another dog."]],
	[["Lenore", "The evening paper. Look at the front page."], ["Norb", "\"ROAD TO BE FINISHED.\" ...That's IT? That's the biggest thing they had?"], ["Lenore", "It was finished, too."]]]

const OTHA := [
	[["Otha", "Good evening. In here it's sixty nine degrees, with light from the lamp."], ["Norb", "Are you a WEATHERMAN?"], ["Otha", "Channel Six, for nineteen years. I only do the house now."]],
	[["Otha", "Fog in the bathroom until about 7:20. Then it lifts."]],
	[["Norb", "Do you ever do outside?"], ["Otha", "We've got a front moving in by the coat rack."]],
	[["Otha", "I've been right every day for four years. It's a small area."]]]
const OTHA_AFTER := [
	[["Otha", "I had the window open this morning. There's a lot of it out there."], ["Norb", "What's it going to do?"], ["Otha", "Change. I'd put money on that."]],
	[["Otha", "I told the lady next door to take an umbrella. She didn't need it. She thanked me anyway."]]]
const FORECASTS := [ # [what he wants called, what Norb can say, how it turns out]
	["You take the living room. Just stand to one side, and point.", ["A draft from the west", "Calm until bedtime"], ["That'll be the window. Look at that curtain. You've got a gift.", "Calm it is. I'll sit very still. We'll get this one right."]],
	["Now the kitchen. It's a tricky one. There's an oven in it.", ["Warm, with muffins", "Cold near the floor"], ["I'd better put some in, then. I'm not going to make a liar of you.", "Somebody left the icebox open. That was me. That's how fronts start."]],
	["That's the hall left. Nobody likes doing the hall.", ["Dark, clearing by the switch", "Fifty percent chance of coats"], ["Click. There. That's an accurate forecast.", "Two hooks, one coat. That's fifty percent on the nose."]]]


# ---------------------------------------------------------------- what's in there

static func fit(home: String, r: HsHomes.Fit) -> void:
	match home:
		"sitter":
			r.put("bulb", 4.0, 3.2, 0, {"e": 1.4})
			r.put("rug", 4.0, 3.2, 0, {"w": 3.0, "d": 2.0, "c": "6a7a5a"}, "", "", "", {"free": true})
			r.put("couch", 5.6, 0.62, 0, {"c": "a08a6a"}, "couch", "The couch", "There's a pillow and a folded blanket, right on the edge. She's using about a THIRD of it.")
			r.put("poster", 2.2, 0.07, 0, {"t": "HOUSE RULES\n1. NO SHOES\n2. WATER IVY\n3. ENJOY!", "px": 0.13}, "rules", "The rules", "\"3. ENJOY!\" She's underlined that one. She's written \"HOW?\" next to it.")
			r.put("plant", 0.6, 0.7, 0, {}, "ivy", "The ivy", "It's enormous. It's the only one here that's really settled IN.")
			r.put("armchair", 7.2, 3.6, 270, {"c": "7a5a4a"}, "chair", "The good chair", "There's a ribbon across it. She put that there HERSELF.")
			r.put("dresser", 0.45, 3.6, 90, {}, "drawers", "A chest of drawers", "Every drawer's labeled \"THEIRS.\" The bottom one says \"EMPTY? (THEIRS.)\"")
		"lift":
			r.put("bulb", 4.5, 3.2, 0, {"e": 1.5, "lc": "ffe0b0"})
			r.put("rug", 4.5, 3.0, 0, {"w": 4.0, "d": 2.6, "c": "6a2430"}, "", "", "", {"free": true})
			r.put("stool", 6.4, 0.8, 0, {}, "stool", "His stool", "It folds. It's got a dent in it exactly the size of forty three YEARS.")
			r.put("coatrack", 0.5, 0.6, 0, {}, "coat", "His uniform", "There's another one just like it. It's pressed. There's still a day's worth of mints in the POCKET.")
			r.put("picture", 7.8, 0.07, 0, {"w": 0.9, "h": 0.6, "c": "b8a888"}, "photo", "A photograph", "It's everybody at the store, out front. He's at the end. You can only see his GLOVE.")
			r.put("couch", 0.65, 3.4, 90, {"c": "7a3a42"})
		"museum":
			for x: float in [2.8, 7.4]: r.put("bulb", x, 3.0, 0, {"e": 1.4})
			r.put("rug", 5.0, 3.6, 0, {"w": 5.0, "d": 1.4, "c": "7a2e38"}, "", "", "", {"free": true})
			r.put("poster", 2.2, 0.07, 0, {"t": "WEDNESDAY\nMAY 4, 1983", "px": 0.16}, "page", "A calendar page", "\"DENTIST (MOVED TO THURSDAY).\" So they even got out of THAT.")
			r.put("chair", 0.6, 2.4, 90, {}, "chair", "A chair, on display", "\"SAT IN, 4 P.M.\" It doesn't say who by. It says \"COMFORTABLY.\"")
			r.put("table", 8.8, 2.0, 90, {"w": 1.2, "d": 0.8, "set": true}, "supper", "Supper, 1983", "\"MEAT LOAF (REPLICA).\" It's plaster. Everybody had SECONDS, it says.")
			r.put("filing", 0.45, 4.6, 90, {}, "files", "The records", "\"PHONE CALLS, ORDINARY.\" \"WALKS.\" \"NAPS (2).\" That's better than the county's got on ME.")
			r.put("lamp", 9.3, 0.5, 0, {}, "lamp", "A lamp", "\"FIXED, 9:40 A.M.\" It's still going. That's a very good BULB.")
		"weather":
			r.put("bulb", 4.5, 3.2, 0, {"e": 1.6})
			r.put("rug", 4.6, 3.2, 0, {"w": 3.2, "d": 2.0, "c": "4a6a8a"}, "", "", "", {"free": true})
			r.put("coatrack", 0.5, 0.6, 0, {}, "coats", "The coat rack", "There's a little flag on it. It's a cold front. It's a very cold COAT.")
			r.put("tv", 0.5, 4.2, 90, {}, "tv", "The TV", "It's a tape of him. He's got more hair, and he's pointing at INDIANA.")
			r.put("shelf", 8.65, 2.2, 270, {"of": "books", "n": 4}, "logs", "The records", "\"KITCHEN, 1989 TO NOW.\" There was a spill in March. He saw it COMING.")
			r.put("armchair", 7.6, 4.6, 270, {"c": "4a6a7a"}, "chair", "His chair", "There's a thermometer on each arm. One's for WINTER.")
			r.put("plant", 8.4, 0.6)


static func fill(home: String, r: HsHomes.Fit) -> void:
	match home:
		"sitter":
			r.person("Cleo", 4.9, 2.4, 330)
			_case(r)
		"lift":
			r.person("Abner", 5.4, 1.4, 0)
			_floor(r)
		"museum":
			r.person("Lenore", 6.9, 1.7, 330)
			_show(r)
		"weather":
			r.person("Otha", 6.0, 1.3, 330)
			_map(r)


static func go(s: Story, id: String) -> bool:
	match id:
		"hs_sitter_case": await _unpack(s)
		"hs_lift_panel": await _ride(s)
		"hs_museum_case": await _tour(s)
		"hs_weather_map": await _forecast(s)
		_: return false
	G.save()
	return true


static func meet(s: Story, who: String) -> bool:
	match who:
		"Cleo": await s.g.talk(HsHomes.next("cleo2", CLEO_AFTER) if HsHomes.num("done_sitter") else HsHomes.next("cleo", CLEO))
		"Abner": await s.g.talk(HsHomes.next("abner2", ABNER_AFTER) if HsHomes.num("done_lift") else HsHomes.next("abner", ABNER))
		"Lenore": await s.g.talk(HsHomes.next("lenore2", LENORE_AFTER) if HsHomes.num("done_museum") else HsHomes.next("lenore", LENORE))
		"Otha": await s.g.talk(HsHomes.next("otha2", OTHA_AFTER) if HsHomes.num("done_weather") else HsHomes.next("otha", OTHA))
		_: return false
	return true


## Whether there's something new to do. If not, it says so, in one of these ways.
static func _ready_for(s: Story, who: String, k: String, wait: Array) -> bool:
	if HsHomes.num("t_" + who.to_lower()) == 0: await meet(s, who)
	if not HsHomes.rested(k, 240.0):
		await s.g.talk([[who, Fresh.of(wait)]])
		return false
	HsHomes.now(k)
	return true


# ================================================================ only for two weeks

static func _case(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("unpacked")
	if not HsIn3._again(r, "case", n): return
	r.put("hs_in_suitcase", 3.2, 1.3, 15, {"left": 3 - mini(n, 3), "shut": n > 3}, "case", "Her suitcase", "", {"reach": 1.4})
	r.p.things["hs_sitter_case"].n = n


static func _unpack(s: Story) -> void:
	var g := s.g
	var n := HsHomes.num("unpacked")
	if n > 3:
		g.bark(Fresh.of(["It's empty. It's going up in the attic. HER attic.", "There's a tag on it, with an address. It's THIS one."]))
		return
	if not await _ready_for(s, "Cleo", "unpacked", ["That's enough for now. I need to get used to it being out.", "Give me a few minutes. I keep looking at it.", "One thing at a time. That's my rule. It's number four."]): return
	if n < 3:
		var q: Array = UNPACK[n]
		await Workshop.say(s, [["Cleo", q[0]]])
		var i := await Workshop.choose(s, q[1])
		HsHomes.put("unpacked", n + 1)
		_case(HsHomes.at_home(g.place, "sitter"))
		await Workshop.say(s, [["Cleo", q[2][i]]])
		return
	await Workshop.say(s, [["Cleo", "A postcard came. It's from them. I haven't read it. Would you?"], ["Norb", "\"Dear Cleo. We bought a boat. We're not coming back.\""], ["Norb", "That's what somebody would MAKE them write."], ["Cleo", "Is there any more?"],
		["Norb", "\"We told you in the first card. Didn't you get the first card? The house is yours. It's been yours since JUNE.\""], ["Cleo", "..."], ["Cleo", "Which June?"], ["Norb", "..."], ["Norb", "There's a PS. \"Please sit in the good chair.\""]])
	HsHomes.put("unpacked", 4)
	_case(HsHomes.at_home(g.place, "sitter"))
	await Workshop.say(s, [["Cleo", "I think I'll take my shoes off."], ["Cleo", "No. I think I'll leave them ON."]])
	HsIn3._won(s, "sitter", "House rules", "I checked the postmark. It's a real boat. They looked HAPPY about it.")


# ================================================================ going up

static func _floor(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("floor")
	if not HsIn3._again(r, "panel", n): return
	r.put("hs_in_lift", 4.0, 0.2, 0, {"at": mini(n, 4)}, "panel", "The controls", "", {"reach": 1.6})
	r.p.things["hs_lift_panel"].n = n
	if r.has("goods"): r.gone("goods")
	match n: # whatever they sell on that one
		1: r.put("laundry", 7.9, 3.4, 0, {}, "goods", "Linens", "They're his towels. They've got PRICES on.")
		2: r.put("boxes", 7.9, 3.4, 0, {}, "goods", "Toys", "One's a jack in the box. He's got it facing the wall, so it's not a SHOCK.")
		3: r.put("plant", 7.9, 3.4, 0, {}, "goods", "Garden", "It's one plant. He says the rest of the garden's on ORDER.")
		4: r.put("hs_in_stars", 4.5, 0.06, 0, {}, "goods", "The sky", "They're cut out of foil. He's got the Dipper the right way UP. I'd know.")


static func _ride(s: Story) -> void:
	var g := s.g
	var n := HsHomes.num("floor")
	if n > 3:
		g.bark(Fresh.of(["\"ROOF.\" We're already here. I can feel the ALTITUDE.", "The hand's all the way over. He's polished that end of the dial."]))
		return
	if not await _ready_for(s, "Abner", "floor", ["Next car in a few minutes, sir.", "We're holding for the lobby. It's a busy lobby.", "She needs to rest between floors. So do I."]): return
	await Workshop.say(s, [["Abner", ["Going up. Watch your coat.", "Going up. Face the doors, please.", "Going up. Top floor.", "Lobby again. Where to?"][n]]])
	if n == 3: await Workshop.say(s, [["Norb", "R."], ["Abner", "That's for the staff, sir."], ["Norb", "What's up there?"], ["Abner", "I couldn't say. I took forty people an hour to every floor there was. Nobody ever told me to get out and look."], ["Norb", "..."], ["Norb", "I'm telling you NOW."]])
	g.lock()
	Sound.play("whoosh", -14.0, 0.6)
	g.ui.fade(1.0, 0.5)
	await g.wait(1.3)
	HsHomes.put("floor", n + 1)
	_floor(HsHomes.at_home(g.place, "lift"))
	Sound.play("ding", -8.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.6)
	g.loose()
	if n < 3:
		await Workshop.say(s, [["Abner", FLOORS[n][0]]] + FLOORS[n][1])
		return
	await Workshop.say(s, [["Abner", "Roof."], ["Norb", "..."], ["Norb", "You made STARS."], ["Abner", "I made them the first week. I never had anybody who wanted to go."], ["Norb", "That one's MOVING."], ["Abner", "That's a moth, sir."], ["Norb", "..."], ["Norb", "It's a very good roof."], ["Abner", "It is, isn't it? You can see the whole store."]])
	HsIn3._won(s, "lift", "Top floor", "One floor, five stops. And not ONE of them was the basement. I'd have said good morning.")


# ================================================================ an ordinary Wednesday

static func _show(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("tour")
	if not HsIn3._again(r, "case", n): return
	r.put("hs_in_vitrine", 5.0, 1.2, 0, {"new": HsHomes.num("gift") if n > 3 else 0}, "case", "The collection", "", {"reach": 1.6})
	r.p.things["hs_museum_case"].n = n


static func _tour(s: Story) -> void:
	var g := s.g
	var n := HsHomes.num("tour")
	if n > 3:
		g.bark(Fresh.of(["\"GIFT OF N. PLUNKETT.\" I'm in a MUSEUM. And I'm not even missing.", "They've put mine next to the receipt. It's in very good COMPANY."]))
		return
	if not await _ready_for(s, "Lenore", "tour", ["The next tour's in a few minutes. You're all of it.", "I'm dusting the afternoon. One moment.", "Let that one sink in. There's a chair. Not that chair."]): return
	if n < 3:
		await Workshop.say(s, TOUR[n])
		HsHomes.put("tour", n + 1)
		return
	await Workshop.say(s, [["Norb", "Why THAT day? Nothing happened. I looked it up. I've got files on that whole YEAR."], ["Lenore", "Yes. I looked for a long time."], ["Lenore", "Everybody I knew was home by six. All of them. I set the table for five, and I didn't think a thing about it."], ["Norb", "..."],
		["Norb", "You should have one for TODAY. In case it turns out to be one of those."], ["Lenore", "I don't have anything from today."]])
	HsHomes.put("gift", 1 + await Workshop.choose(s, ["Give her a pencil", "Give her a bus ticket", "Give her a coat button"]))
	HsHomes.put("tour", 4)
	_show(HsHomes.at_home(g.place, "museum"))
	await Workshop.say(s, [["Lenore", "..."], ["Lenore", "Should the label say what it was for?"], ["Norb", "Say I was HERE. Say it was fine."]])
	HsIn3._won(s, "museum", "On permanent display", "Someday somebody's going to look at that and say, \"Nothing HAPPENED.\" And I'll have been there.")


# ================================================================ the weather in here

static func _map(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("forecast")
	if not HsIn3._again(r, "map", n): return
	r.put("hs_in_map", 4.4, 0.07, 0, {"up": mini(n, 4)}, "map", "The weather map", "", {"reach": 1.7})
	r.p.things["hs_weather_map"].n = n


static func _forecast(s: Story) -> void:
	var g := s.g
	var n := HsHomes.num("forecast")
	if n > 3:
		g.bark(Fresh.of(["There's a sun on it, outside the house. It's a little bit CROOKED. He put it up fast.", "\"TOMORROW: SOME.\" That's the best forecast I've ever READ."]))
		return
	if not await _ready_for(s, "Otha", "forecast", ["We'll be back after these messages.", "Let that one move through first. Give it a few minutes.", "Conditions are holding. You can't rush conditions."]): return
	if n < 3:
		var q: Array = FORECASTS[n]
		await Workshop.say(s, [["Otha", q[0]]])
		var i := await Workshop.choose(s, q[1])
		HsHomes.put("forecast", n + 1)
		_map(HsHomes.at_home(g.place, "weather"))
		await Workshop.say(s, [["Otha", q[2][i]]])
		return
	await Workshop.say(s, [["Norb", "There's a lot of map left over. All AROUND the house. It's blank."], ["Otha", "..."], ["Otha", "I said sunny, for the Fourth of July parade. I said it on the air. I smiled."], ["Norb", "What happened?"], ["Otha", "Forty tubas. They filled right up."],
		["Norb", "..."], ["Norb", "I've predicted the end of the world. NINE times. I had a chart. You just move the date, and you keep LOOKING."], ["Otha", "..."], ["Otha", "Open that window."], [func() -> void: Sound.play("whoosh", -12.0)], ["Otha", "Tomorrow. For the whole town. There's going to be..."], ["Otha", "Some."]])
	HsHomes.put("forecast", 4)
	_map(HsHomes.at_home(g.place, "weather"))
	await Workshop.say(s, [["Norb", "That's the first one I've ever BELIEVED."]])
	HsIn3._won(s, "weather", "Outlook: some", "He's never worked for the government. I ASKED. He just likes the sky.")
