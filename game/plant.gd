class_name Plant
extends RefCounted
## SPOILERS. The Golden Tender: five people win a tour of the place where the tenders come from.
## It runs from the case "The Golden Tender" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd. "aside" means the main story stands still while it's on.

const DRIFTS := [
	[[["Norb", "One. It's golden. It's got eight sides. It's the crumb I'd draw, if I could draw."]], true],
	[[["Norb", "That's a button. ...That's MY button. I lost that in March. How did it get in here?"]], false],
	[[["Norb", "Two. It's still settling. It's got a little PEAK on it. Like a mountain, for ants."]], true],
	[[["Norb", "A carrot. Two raisins. It's a man. The kid's made a breadman."], ["Norb", "He's got a better chin than me."]], false],
	[[["Norb", "Three. That's all of them. I could lie down in this. Nobody'd find me till spring."]], true]]
const SONG := [["Mr. Batterby", "Around the bend, and down the flume!"], ["Mr. Batterby", "Nobody's ever measured this room!"], ["Mr. Batterby", "Is it butter? Is it rain?"], ["Mr. Batterby", "Nobody's ever asked AGAIN!"],
	["Mr. Batterby", "Don't look left, and don't look right!"], ["Mr. Batterby", "That's the fryer! It's on all NIGHT!"], ["Mr. Batterby", "Row, row, row, and don't ask why!"], ["Mr. Batterby", "Everything's golden, by and by!"]]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


# ================================================================ who's still on the tour

func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


func folk() -> void:
	if G.place != "plant": return
	var id: String = s.now.id
	var p := g.place
	var fell: bool = G.did("gt_over")
	for n: String in p.folk.keys(): p.drop(n)
	match id:
		"gt_gate", "gt_river":
			if id == "gt_gate":
				_put("Mr. Batterby", 10.4, 28.6, 0)
				_put("Brad", 7.0, 33.8, 90)
				_put("Regular Steve", 13.8, 35.0, 270)
				_put("Some Kid", 8.4, 36.6, 45)
				_put("Mrs. Hendershot", 12.6, 37.4, 300)
			else:
				var x := 23.0 if fell else 0.0
				_put("Mr. Batterby", 22.8 + x, 31.6, 90)
				_put("Brad", 20.0 + x, 30.0, 90)
				_put("Regular Steve", 21.8 + x * 0.93, 36.6, 90)
				_put("Some Kid", 21.6 + x, 37.6, 90)
				_put("Mrs. Hendershot", 19.8 + x, 35.0, 90)
		"gt_crumbs":
			_put("Mr. Batterby", 64.2, 32.4, 250)
			_put("Brad", 50.8, 29.6, 30, "arms")
			_put("Some Kid", 57.6, 37.4, 200)
			_put("Mrs. Hendershot", 61.6, 38.8, 220)
		"gt_sauce":
			_put("Mr. Batterby", 73.0, 30.4, 0)
			_put("Brad", 69.4, 31.4, 60)
			_put("Mrs. Hendershot", 70.8, 36.6, 160)
		"gt_shapes":
			_put("Mr. Batterby", 73.6, 21.2, 300)
			_put("Mrs. Hendershot", 61.6, 13.4, 20)
		"gt_staff":
			_put("Mrs. Hendershot", 61.6, 13.4, 20)
		"gt_offer":
			_put("Mr. Batterby", 20.0, 11.2, 0)
	for d: Array in [["gt_d1", "gt_signed"], ["gt_d2", "gt_crossed"], ["gt_d3", "gt_perfect"], ["gt_d4", "gt_mixed"], ["gt_d5", "gt_toured"], ["gt_d6", "gt_knows"]]:
		if G.did(d[1]): p.unlock(d[0])


func _chat_on() -> Dictionary:
	return {
		"@Brad": func() -> void: await g.talk([["Brad", "It's flour, Norb. It's flour and marketing. I've got six minutes of footage, and it's all my own face."]]),
		"@Regular Steve": func() -> void: await g.talk([["Regular Steve", "I HAVE STUDIED THE TENDER. IT IS A SMALL BED FOR A CHICKEN."]]),
		"@Some Kid": func() -> void: await g.talk([["Some Kid", "I ate the ticket. They let me in anyway."]]),
		"@Mrs. Hendershot": func() -> void: await g.talk([["Mrs. Hendershot", "There's no handrail. I've counted the places there should be a handrail. Fifty three."]]),
		"@Mr. Batterby": func() -> void: await g.talk([["Mr. Batterby", "Keep up, keep up! Hands in! Tongues in!"]])}


func _on(more: Dictionary) -> Dictionary:
	var d := _chat_on()
	d.merge(more, true)
	return d


# ================================================================ the tour

func _next_drift() -> String:
	for i in DRIFTS.size():
		if DRIFTS[i][1] and not G.did("gt_p%d" % i): return "gt_drift%d" % i
	return "@Mr. Batterby"


func _drift(i: int) -> void:
	if G.did("gt_p%d" % i):
		g.bark("I've done that one. I've got crumbs where I didn't know I had where.")
		return
	g.lock()
	g.norb.pose = "hold"
	Sound.play("rustle", -4.0)
	await g.wait(0.7)
	g.norb.pose = "stand"
	g.loose()
	G.flags["gt_p%d" % i] = true
	await talk(DRIFTS[i][0])
	if DRIFTS[i][1]: Sound.play("item", -4.0)


func _next_look() -> String:
	for k: String in ["gt_hen", "gt_vat", "gt_orders"]:
		if not G.did(k): return k
	return ""


func steps() -> Array:
	var on_drifts := {}
	for i in DRIFTS.size(): on_drifts["gt_drift%d" % i] = _drift.bind(i)
	on_drifts["@Mr. Batterby"] = func() -> void:
		if _next_drift() != "@Mr. Batterby":
			await talk([["Mr. Batterby", "Three PERFECT crumbs, my boy! Not good. Not nice. Perfect! I've had men in here for a week."]])
			return
		await talk([["Norb", "Three crumbs. Here."], ["Mr. Batterby", "Let me get my glass."], [null, "cluck"], ["Mr. Batterby", "She says they're... I say they're perfect."], ["Norb", "Who's she?"], ["Mr. Batterby", "The glass. ...Oh. Oh, my. No cracks. No flat bits. You've done this before."], ["Norb", "Nine thousand tenders. No napkins."],
			["Some Kid", "I'm staying here. I live here now. This is Breadman. He's in charge."], ["Mr. Batterby", "He'll be fine. His mother's coming at four. She's bringing jam."], ["Norb", "That's two down. They're going one by one. I've seen this movie."]])
		s.done("gt_perfect")
	on_drifts["@Some Kid"] = func() -> void: await talk([["Some Kid", "It's SNOWING! It's snowing BREAD!"], ["Norb", "Don't eat the yellow... no. It's all yellow. Go ahead."]])
	return [
	{"id": "gt_gate", "aside": true, "no_cases": true, "place": "plant", "spot": "door", "turn": 180.0, "hour": 10.0, "title": ["BATTERBY'S FINE BREADED GOODS, 10 AM", "The Golden Tender"], "goal": "Sign the form", "sub": "It's on the desk. It's quite a LONG form.", "at": "gt_form", "need": ["gt_signed"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.0)
			await g.wait(0.9)
			await say("Norb", "Here it is. Batterby's. Every tender I've ever loved came out of that wall.")
			await say("Brad", "It's a chicken factory, guys. I'm here to debunk the gravy.")
			await say("Regular Steve", "I HAVE WON. I AM A WINNER. WHERE IS THE CHICKEN, SO THAT I MAY GREET IT.")
			await say("Mrs. Hendershot", "I found mine in a bag of peas. I'd like a word with somebody.")
			Sound.play("door")
			await say("Mr. Batterby", "Welcome! WELCOME! Nobody's come through that door since 1961!")
			var b: Person = g.place.folk["Mr. Batterby"]
			b.pose = "cheer"
			await g.wait(0.7)
			b.pose = "lie"
			Sound.play("slam")
			g.stage.shake = 0.5
			await g.wait(0.7)
			await say("Some Kid", "He's fallen over.")
			await say("Norb", "He's faking. I know how this goes. He's about to do a somersault.")
			await g.wait(1.0)
			await say("Mr. Batterby", "I'm not. That's my hip.")
			b.pose = "stand"
			await say("Mr. Batterby", "Right! Sign the form! Touch nothing, lick nothing, and if you hear any clucking: no, you didn't.")
			g.hush()
			g.loose(),
		"on": _on({"gt_form": func() -> void:
			await talk([["Norb", "\"I, THE UNDERSIGNED, WILL NOT ASK.\" Ask WHAT?"], ["Norb", "There's a second line. \"THAT'S ASKING.\""], ["Norb", "\"IN THE EVENT OF BREADING, THE GUEST AGREES TO BE DELICIOUS.\" ...Fine. That's fair."], [null, "stamp"], ["Mr. Batterby", "Marvelous! To the river!"], [null, "cluck"], ["Norb", "Your hat just CLUCKED."], ["Mr. Batterby", "It's new."], ["Norb", "It's got a DENT in it from the war."], ["Mr. Batterby", "It's new to you. Watch your cuffs!"]])
			s.done("gt_signed")})},

	{"id": "gt_river", "aside": true, "no_cases": true, "place": "plant", "back": "river", "goal": "Get in the gravy boat", "sub": "Through the double doors. Down the steps. Follow the smell.", "at": "gt_boat", "need": ["gt_crossed"],
		"cast": folk,
		"on": _on({"gt_boat": _sail})},

	{"id": "gt_crumbs", "aside": true, "no_cases": true, "place": "plant", "spot": "crumbs", "turn": 90.0, "goal": "Find three perfect crumbs", "sub": "The Crumb Room. They're in the drifts. Mr. Batterby will know.", "at": _next_drift, "need": ["gt_perfect"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.5)
			await g.wait(0.6)
			await talk([["Mr. Batterby", "The Crumb Room! It falls day and night! Every tender's rolled in it, by hand, by somebody who CARES!"], ["Norb", "By who? There's nobody here."], ["Mr. Batterby", "Look at the time! Three perfect crumbs, please! That's how I tell who's paying ATTENTION!"]]),
		"on": _on(on_drifts)},

	{"id": "gt_sauce", "aside": true, "no_cases": true, "place": "plant", "spot": "sauce", "turn": 90.0, "goal": "Mix a Number Seven", "sub": "The Sauce Vault. The pumps, in the middle.", "at": "gt_pumps", "need": ["gt_mixed"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.5)
			await g.wait(0.6)
			await talk([["Mr. Batterby", "The Sauce Vault! Four hundred and twelve sauces! Try any of them. Except Nineteen."], ["Norb", "What's nineteen?"], ["Mr. Batterby", "Honest Mustard. One drop, and you can't tell a lie for an hour. We made it by accident. It ended my marriage."], ["Mr. Batterby", "And two others."]]),
		"on": _on({"gt_pumps": _sauce,
			"gt_nineteen": func() -> void: await talk([["Norb", "\"19. HONEST MUSTARD.\" I'm not touching it. I've got secrets. I've got a drawer."]]),
			"@Brad": func() -> void: await talk([["Brad", "\"Honest mustard.\" It's a JAR, Norb. It's yellow stuff in a jar."]])})},

	{"id": "gt_shapes", "aside": true, "no_cases": true, "place": "plant", "spot": "shapes", "turn": 0.0, "goal": "Work the shape machine", "sub": "Up through the vault. It goes thump.", "at": "gt_stamper", "need": ["gt_toured"],
		"cast": folk,
		"on": _on({"gt_stamper": _shapes,
			"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "This whole line's running backwards. Who's in CHARGE here?"], ["Mr. Batterby", "Ida Hendershot. You haven't changed."], ["Mrs. Hendershot", "You've got flour on your chin, Crispin. It was there in 1961."]])})},

	{"id": "gt_staff", "aside": true, "no_cases": true, "place": "plant", "back": "staff", "goal": "Go through the door that isn't a door", "sub": "\"STAFF ONLY. NO, REALLY.\" He said it was a wall. It's got a handle.", "at": _next_look, "need": ["gt_hen", "gt_vat", "gt_orders", "gt_knows"],
		"cast": folk,
		"on": {"gt_hen": func() -> void:
				g.stage.want_zoom = 6.5
				await talk([["Norb", "...That's a chicken. That's a chicken at a desk."], [null, "cluck"], ["Norb", "She's got glasses. She's doing the payroll."]])
				g.stage.want_zoom = Game.ZOOM.plant
				_knows("gt_hen"),
			"gt_vat": func() -> void:
				await talk([["Norb", "The mix. The actual mix. It's orange. It's not pink. Why isn't it pink?"], ["Norb", "It's turnip. It's turnip, and butter, and some paprika. There's a sack."]])
				_knows("gt_vat"),
			"gt_orders": func() -> void:
				await talk([["Norb", "Orders. \"TAMMY, 200 BOXES. HANK, 200 BOXES. DOT, ALL OF THEM.\""], ["Norb", "\"ONE TENDER. SIX FEET LONG. TUESDAY. N.P.\" ...What's it for? Is it a bridge?"]])
				_knows("gt_orders"),
			"gt_hen2": func() -> void: await talk([["Norb", "She's answering the phone. She's not SAYING much. ...Neither would I."]]),
			"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "I'm staying on till five, dear. They had the DINOSAURS facing the wrong way."]])}},

	{"id": "gt_offer", "aside": true, "no_cases": true, "place": "plant", "spot": "office", "turn": 180.0, "goal": "See Mr. Batterby", "sub": "His office. Through the far door. Doreen wants a word.", "at": "@Mr. Batterby", "need": ["gt_offered"],
		"cast": folk,
		"on": {"@Mr. Batterby": _offer},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.0)
			if not g.robot:
				await g.ui.title("THE GOLDEN TENDER", "Four Out Of Four Chicken.", 2.8)
			g.loose()
			s.come_back()}]


func _knows(k: String) -> void:
	G.flags[k] = true
	if not (G.did("gt_hen") and G.did("gt_vat") and G.did("gt_orders")):
		return
	g.lock()
	await g.wait(0.6)
	await say("Norb", "Nine thousand tenders. There's no chicken in them. There's never BEEN a chicken in them.")
	await say("Norb", "The chickens are in accounts.")
	await say("Norb", "...")
	g.norb.pose = "panic"
	Sound.play("scream", -6.0)
	g.stage.shake = 0.4
	await say("Norb", "I'm a VEGETARIAN! I've been a vegetarian for TWENTY FIVE YEARS!")
	g.norb.pose = "stand"
	Sound.play("door")
	var b := _put("Mr. Batterby", 34.6, 15.4, 90)
	await g.wait(0.4)
	b.face_to(g.norb.position)
	g.norb.face_to(b.position)
	await say("Mr. Batterby", "...You weren't meant to see this.")
	await say("Norb", "That's a CHICKEN! In a CARDIGAN!")
	await say("Mr. Batterby", "They answered the ad, my boy. In 1961. \"CHICKENS WANTED.\" They'd all brought a resume. What was I going to do?")
	await say("Norb", "...")
	await say("Norb", "Were they good?")
	await say("Mr. Batterby", "They were excellent.")
	Sound.play("cluck")
	await say("Mr. Batterby", "Come through. Doreen wants a word.")
	await say("Norb", "Who's Doreen?")
	g.hush()
	g.loose()
	s.done("gt_knows")


func _sail() -> void:
	g.lock()
	await talk([["Mr. Batterby", "All aboard the gravy boat!"], ["Norb", "It's a GRAVY boat. It's an actual, giant..."], ["Mr. Batterby", "It was a wedding present. You steer, my boy. I sing."]])
	await g.play(Boat.new())
	await g.ui.fade(1.0, 0.3)
	G.flags["gt_over"] = true
	folk()
	g.norb.position = g.place.nearest_free(Vector3(44.6, 0, 34.0))
	g.norb.turn(0, true)
	g.place.enter(g.norb.position)
	g.ui.fade(0.0, 0.4)
	var st: Person = g.place.folk["Regular Steve"]
	await talk([["Regular Steve", "THE LIQUID IS CALLING TO ME. I SHALL LEAN."], [func() -> void:
		st.pose = "float"
		var tw := g.create_tween()
		tw.tween_property(st, "position", Vector3(39.6, -0.7, 36.4), 0.6)
		await tw.finished
		Sound.play("splash")
		st.visible = false],
		["Some Kid", "Steve's gone IN!"], ["Mr. Batterby", "Nobody panic! He'll come out at the fryer!"], ["Norb", "At the fryer?"], ["Mr. Batterby", "It's a Monday. It's lukewarm."], [null, "fizz"],
		[func() -> void:
		await g.wait(0.8)
		var l: Dictionary = Cast.look("Regular Steve").duplicate()
		for k: String in ["coat", "top", "legs", "skin", "shoes"]: l[k] = ["d8983a", "c8842e", "b87428", "e0a848", "a86a24"][["coat", "top", "legs", "skin", "shoes"].find(k)]
		l["pat"] = 12
		st.wear(l)
		st.position = Vector3(43.4, 0, 37.2)
		st.pose = "cheer"
		st.visible = true
		Sound.play("item")],
		["Regular Steve", "I HAVE BEEN COATED. IT IS FORMAL. I AM GOING HOME TO SHOW MY LAMPS."], ["Brad", "That's just... that's a guy in BREADCRUMBS."], ["Norb", "He looks amazing."]])
	g.loose()
	s.done("gt_crossed")


func _sauce() -> void:
	g.lock()
	await g.play(Mix.new())
	var br: Person = g.place.folk["Brad"]
	await talk([["Mr. Batterby", "That's it! That's a SEVEN! I haven't tasted a Seven like that since I had both hips!"], ["Brad", "Okay, this is ridiculous. \"Honest mustard.\" It's condiments, people. Watch. I'll debunk it live."],
		[func() -> void: br.pose = "hold"], [null, "munch"], ["Norb", "He drank the NINETEEN!"], [func() -> void: br.pose = "stand"], ["Brad", "See? Nothing. I feel completely... I've seen a UFO."], ["Norb", "What?"],
		["Brad", "I've seen three. One of them waved. I went home and made a forty minute video saying it was a bird. I cried the whole way through. I cut that bit."],
		["Brad", "I read all your posts, Norb. ALL of them. The one about the toaster was beautiful."], [func() -> void: br.pose = "panic"], ["Brad", "Why am I saying this? I've got lifts in my shoes! I don't know what \"debunk\" MEANS!"], [null, "whoosh"],
		[func() -> void:
		var tw := g.create_tween()
		br.speed = 5.0
		br.turn(PI)
		tw.tween_property(br, "position", Vector3(68.0, 0, 40.0), 0.9)
		await tw.finished
		g.place.drop("Brad")],
		["Norb", "Will he remember any of that?"], ["Mr. Batterby", "Every word."], ["Norb", "I'd like a small jar. To go."], ["Mr. Batterby", "No."], [null, "pop"], ["Norb", "An EGG just rolled out of your collar."], ["Mr. Batterby", "That's my lunch."], ["Norb", "It's warm."], ["Mr. Batterby", "I like a warm lunch."],
		["Norb", "He stops before he answers. EVERY time. He tips his head, like somebody's telling him. It's the hat. They're running him from the hat."]])
	g.loose()
	s.done("gt_mixed")


func _shapes() -> void:
	g.lock()
	await talk([["Mr. Batterby", "The Shape Room! Give her a thump when the dough goes under! Dinosaurs, stars, and the plain ones, for accountants!"]])
	await g.play(Belt.new())
	g.norb.face_to(g.place.folk["Mr. Batterby"].position)
	await talk([["Norb", "Mr. Batterby. I've got to say something. I've got charts."], ["Norb", "They're getting shorter. When I was nine, a tender was three thumbs long. I measured. Now it's two. Where's the other thumb?"],
		["Mr. Batterby", "That's the mold, right there. 1961. It's never been touched. Go on. Measure it."], ["Norb", "One thumb. Two thumbs. See? TWO."], ["Mr. Batterby", "And how big was your thumb, my boy? When you were nine?"],
		["Norb", "...Oh, no."], ["Norb", "I've got a nine part SERIES about this."], ["Mrs. Hendershot", "This line's a disgrace, Crispin. Give me that clipboard. I'm staying till five."],
		["Mr. Batterby", "Well! That's the tour! Mind the step! Don't go through that door."], ["Norb", "What's through that door?"], ["Mr. Batterby", "Nothing. It's a wall. It's a wall with a handle."], [null, "cluck"], ["Norb", "That was your HAT again."], ["Mr. Batterby", "No, my boy. That one was the wall."]])
	await g.ui.fade(1.0, 0.3)
	g.place.drop("Mr. Batterby")
	g.ui.fade(0.0, 0.4)
	g.loose()
	s.done("gt_toured")


func _offer() -> void:
	g.lock()
	var p := g.place
	var b: Person = p.folk["Mr. Batterby"]
	await say("Mr. Batterby", "Sit down, my boy. I expect you've worked it out. I'm only the face.")
	await say("Norb", "It's the hat. There's a RECEIVER in it. The government's been running you since 1961, and it's got a bird theme.")
	await say("Mr. Batterby", "That's very close. That's really very close.")
	await say("Mr. Batterby", "This is Doreen.")
	var l := Cast.look("Mr. Batterby").duplicate()
	l.erase("hat")
	l["hair_style"] = "ring"
	b.wear(l)
	g.stage.want_zoom = 7.0
	Sound.play("pop")
	var d := p.put("hen", 20.0, 11.2, 0, {"tie": 1}, {"free": true, "y": 1.82})
	await g.wait(0.8)
	Sound.play("cluck")
	await say("Norb", "There's a chicken under your hat.")
	await say("Mr. Batterby", "There's a chief executive under my hat.")
	Sound.play("cluck")
	await say("Mr. Batterby", "She says you're the first who ever got this far. The rest went home with a mug.")
	await say("Mr. Batterby", "She's tired, my boy. She'd like somebody to take it on. The river. The vault. Every tender you can eat, forever and ever.")
	await say("Norb", "Forever?")
	await say("Mr. Batterby", "You'd just have to live here. And never tell a soul what's in them. Here's the key.")
	if g._robot: s.right = 0
	var i := await g.ask(["Take the key", "\"This is going on the forum.\"", "\"I've got to get home.\""])
	s.right = -1
	match i:
		0:
			await say("Norb", "It's gold. It's heavy. It smells like paprika. I've dreamed about this. I've dreamed about THIS EXACT KEY.")
			await say("Norb", "...Who'd watch the Lights, though? Who'd do the RULES thread?")
			await say("Norb", "And Mom's doing the dino ones, Sunday. She does the faces in ketchup.")
		1:
			await say("Norb", "\"TENDERS: THE TRUTH.\" It'd be the biggest thread there's ever been. I'd be famous.")
			await say("Norb", "...There's a kid in there, making a breadman. He thinks it's the best place in the world.")
			await say("Norb", "It IS the best place in the world. Some files stay shut.")
		2:
			await say("Norb", "It's a really nice factory. It's the nicest one I've been in.")
			await say("Norb", "But I've got one at home. It's a toaster oven. It's got my name on it, in tape.")
	await say("Norb", "Tell her thank you. And tell her I won't tell. Nobody'd believe me, anyway. It's my whole thing.")
	Sound.play("cluck")
	await say("Mr. Batterby", "She says nobody's ever given her the key back.")
	Sound.play("cluck")
	await say("Mr. Batterby", "She says have a hat.")
	Sound.play("win")
	g.norb.pose = "cheer"
	await g.wait(1.0)
	g.norb.pose = "stand"
	await say("Norb", "...It's gold. Is it real gold?")
	await say("Mr. Batterby", "It's batter. Don't wear it in the rain.")
	g.hush()
	d.queue_free()
	g.stage.want_zoom = Game.ZOOM.plant
	g.loose()
	s.done("gt_offered")


# ================================================================ small games

static func play(which: String) -> Mini:
	return Boat.new() if which == "boat" else Mix.new() if which == "mix" else Belt.new()


class Boat extends Mini:
	## Down the batter, in a gravy boat, with four strangers and a man who won't stop singing.
	const LEN := 32.0
	var x := 0.0
	var things: Array = [] # [kind, x, y, met]
	var next := 1.2
	var hoops := 0
	var spill := 0.0
	var line := -1
	var shake := 0.0
	var said := ""
	var said_t := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func mid(y: float) -> float: # where the river goes
		return sin((y + t * 210.0) * 0.0042) * 120.0

	func step(dt: float) -> void:
		if ended: return
		shake = maxf(0.0, shake - dt * 2.0)
		said_t -= dt
		x += Controls.stick().x * 460.0 * dt
		x += (mid(80.0) - mid(0.0)) * dt * 1.2
		x = clampf(x, -330.0, 330.0)
		var bank := 178.0
		if absf(x - mid(0.0)) > bank:
			x = mid(0.0) + signf(x - mid(0.0)) * bank
			if shake <= 0.0: bump("That's the SIDE! That's not batter, that's PIPE!")
		var n := int(t / LEN * Plant.SONG.size())
		if n < Plant.SONG.size(): line = n
		next -= dt
		if next <= 0.0 and t < LEN - 2.5:
			next = maxf(0.62, 1.15 - t * 0.016) * Settings.by(1.35, 1.0)
			things.append(["ring" if randf() < 0.45 else ["lump", "spoon", "duck"].pick_random(), mid(520.0) + randf_range(-130, 130), 520.0, false])
		for q: Array in things:
			q[2] -= dt * 210.0
			if not q[3] and absf(q[2]) < 26.0 and absf(q[1] - x) < (44.0 if q[0] == "ring" else 58.0 * Settings.by(0.85, 1.0)):
				q[3] = true
				if q[0] == "ring":
					hoops += 1
					Sound.play("item", -6.0, 1.0 + hoops * 0.03)
				else: bump({"lump": "Lump! It's a LUMP!", "spoon": "Who left a SPOON in here?", "duck": "It's a duck. He's fine. He's crispy."}[q[0]])
		things = things.filter(func(q: Array) -> bool: return q[2] > -160.0)
		if t >= LEN:
			end(clampf(1.0 - spill * 0.1, 0.2, 1.0), 0.4)

	func bump(w: String) -> void:
		spill += 1.0
		shake = 0.7
		said = w
		said_t = 1.8
		Sound.play("splash", -4.0)

	var tiles: Scenery
	var slide: Node3D
	var afloat := {}

	func _tiles() -> void:
		tiles = Scenery.new(self, Vector2(840, 420), 210, {"tilt": 62.0})
		var b := Kit.Mesher.new()
		var deep := 60.0 / 75.0 / sin(deg_to_rad(62.0))
		for z in range(-7, 6): for x in 15: b.box(Vector3((x - 7) * 0.8, -0.05, z * deep), Vector3(0.8, 0.1, deep), Color("5a8a88") if (x + z + 20) % 2 else Color("4a7674"), 14)
		slide = tiles.put(Kit.show(b.done()), Vector3.ZERO)
		var o := {"tilt": 58.0}
		for q: Array in [["ring", Color("d8923a")], ["ring1", Color("ffe89a")]]:
			b = Kit.Mesher.new()
			for i in 20: b.bar(Vector3(cos(i * TAU / 20), 0.12, sin(i * TAU / 20)) * Vector3(0.62, 1, 0.62), Vector3(cos((i + 1) * TAU / 20), 0.12, sin((i + 1) * TAU / 20)) * Vector3(0.62, 1, 0.62), 0.13, q[1], 15, 0, 8)
			afloat[q[0]] = Scenery.alone(self, Kit.show(b.done()), Vector2(150, 120), o)
		b = Kit.Mesher.new()
		for i in 5: b.ball(Vector3(cos(i * 1.3) * 0.24, 0.05, sin(i * 1.3) * 0.17), Vector3(0.24, 0.17, 0.2), Color("d0a850").lightened(i * 0.05), 15)
		afloat.lump = Scenery.alone(self, Kit.show(b.done()), Vector2(150, 80), o)
		afloat.spoon = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(-0.62, 0.12, 0.1), Vector3(0.2, 0.05, 0), 0.05, Color("9aa2a8")).ball(Vector3(0.38, 0.05, -0.02), Vector3(0.26, 0.07, 0.18), Color("b8c0c8")).done()), Vector2(150, 80), o)
		var d := Scenery.duck(Color("d8923a"), Color("d8923a"))
		d.rotation_degrees.y = 60
		var hold := Node3D.new()
		hold.add_child(d)
		afloat.duck = Scenery.alone(self, hold, Vector2(150, 80), o)
		# the gravy boat, with everybody in it
		b = Kit.Mesher.new().ball(Vector3(0, 0.12, 0), Vector3(0.62, 0.34, 0.92), Color("f4f0e8"), 0, 0, 10, 18).ball(Vector3(0, 0.36, 0.02), Vector3(0.52, 0.16, 0.8), Color("5a3a24")).bar(Vector3(0, 0.35, -0.75), Vector3(0, 0.5, -1.15), 0.16, Color("f4f0e8"), 0, 0, 9, 0.1)
		for i in 8: b.bar(Vector3(cos(i * PI / 8) * 0.24, 0.28, 0.85 + sin(i * PI / 8) * 0.28), Vector3(cos((i + 1) * PI / 8) * 0.24, 0.28, 0.85 + sin((i + 1) * PI / 8) * 0.28), 0.06, Color("f4f0e8"))
		var boat := Kit.show(b.done())
		for q: Array in [[0.0, -0.42, "f4f0e8", "toque"], [-0.25, -0.08, "e0c070", ""], [0.25, -0.08, "e8e4e0", ""], [-0.2, 0.3, "3a6ac8", "cap"], [0.22, 0.32, "", ""]]:
			var p := Person.make("doll", Dolls.him() if q[2] == "" else Dolls.stranger(Color(q[2]).darkened(0.2), Color("e0ae90"), Color("8a6a4a"), q[3]))
			p.pose = "sit"
			p.scale *= 0.62
			p.position = Vector3(q[0], 0.1, q[1])
			p.rotation_degrees.y = 180
			boat.add_child(p)
		afloat.boat = Scenery.alone(self, boat, Vector2(170, 190), o.merged({"per": 72.0}))
		boat.position.z -= 0.75

	func _draw() -> void:
		frame("THE BATTER RIVER", "Left and right steer. Go THROUGH the onion rings. Go around everything else.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if tiles == null: _tiles()
		slide.position.z = fposmod(t * 210.0, 120.0) / 75.0 / sin(deg_to_rad(62.0))
		tiles.again()
		tiles.show(self, r.position)
		var cx := r.get_center().x
		var base := r.end.y - 90.0
		var pts := PackedVector2Array()
		var back := PackedVector2Array()
		for i in 29:
			var y := -90.0 + i * 15.0
			pts.append(Vector2(cx + mid(y) - 214, base - y))
			back.append(Vector2(cx + mid(y) + 214, base - y))
		back.reverse()
		var rim := pts.duplicate()
		for i in rim.size(): rim[i].x -= 14
		var rim2 := back.duplicate()
		for i in rim2.size(): rim2[i].x += 14
		rim.append_array(rim2)
		draw_colored_polygon(rim, Color("b8c4c0"))
		pts.append_array(back)
		draw_colored_polygon(pts, Color("e8c46a"))
		for side in 2: # it's thicker at the edges
			var bank := pts.slice(0, 29) if side == 0 else pts.slice(29)
			for k in 3:
				var l := bank.duplicate()
				for n in l.size(): l[n].x += (6 + k * 9) * (1.0 if side == 0 else -1.0)
				draw_polyline(l, Color("c89a40", 0.5 - k * 0.15), 9)
		for i in 22:
			var y := fmod(i * 73.0 + 9000.0 - t * 210.0, 420.0) - 90.0
			var px := cx + mid(y) + fmod(i * 131.0, 360.0) - 180.0
			if y < 320.0: draw_line(Vector2(px, base - y), Vector2(px + 34, base - y), Color("f4dc92"), 4)
		for q: Array in things:
			var c := Vector2(cx + q[1], base - q[2])
			if c.y < r.position.y + 30 or c.y > r.end.y - 20: continue
			match q[0]:
				"ring": afloat["ring1" if q[3] else "ring"].stand(self, c + Vector2(0, 60), r)
				_: afloat[q[0]].stand(self, c + Vector2(0, 24), r)
		var b := Vector2(cx + x, base) + Vector2(sin(t * 40.0) * 7.0 * shake, sin(t * 3.0) * 3.0)
		afloat.boat.stand(self, b + Vector2(0, 66), r)
		draw_rect(Rect2(area.position + Vector2(20, 58), Vector2(840, 3)), UI.LINE)
		draw_rect(Rect2(r.position + Vector2(0, 0), Vector2(840, 40)), Color(0, 0, 0, 0.72))
		if line >= 0: middle(r.position + Vector2(420, 28), "~ " + Plant.SONG[line][1] + " ~", 23, Color("ffe08a"))
		captioned(r.position + Vector2(18, 402), "Onion rings: %d" % hoops, 21, Color("fff0c0"), Kit.bold)
		bar(r.position + Vector2(660, 392), 164, t / LEN, UI.GREEN)
		if said_t > 0.0:
			shout(r.position + Vector2(420, 70), said, 22, UI.AMBER) # up here: down there it would be on top of the boat


class Mix extends Mini:
	## A pinch of red, a pinch of white. He doesn't measure. He KNOWS.
	const PUMPS := [["KETCHUP", "c8281e"], ["MUSTARD", "f0c020"], ["MAYO", "f8f2dc"], ["BROWN", "4a2814"]]
	const JOBS := [
		[[1, 0, 2, 0], "First, a Three. \"Pink. Polite. It's what a shrimp wears to a wedding.\""],
		[[0, 2, 1, 1], "Now a Five. \"Like a sunset, over a parking lot.\""],
		[[2, 1, 0, 2], "And the seven. \"Dark. Sweet. It knows what you did.\""]]
	var job := 0
	var got: Array[int] = [0, 0, 0, 0]
	var pick := 0
	var drip := 0.0
	var wait := 0.0
	var line := "A few pumps. Get my jar to look like his jar."
	var right := false
	var tries := 0

	func matters() -> int: return 1

	func auto() -> void:
		end()

	static func blend(n: Array) -> Color:
		var c := Vector3.ZERO
		var k := 0
		for i in 4:
			var q := Color(PUMPS[i][1])
			c += Vector3(q.r, q.g, q.b) * n[i]
			k += n[i]
		return Color("2a3438") if k == 0 else Color(c.x / k, c.y / k, c.z / k)

	func need() -> int:
		return JOBS[job][0].reduce(func(a: int, b: int) -> int: return a + b, 0)

	func have() -> int:
		return got.reduce(func(a: int, b: int) -> int: return a + b, 0)

	func step(dt: float) -> void:
		drip = maxf(0.0, drip - dt * 2.5)
		if ended or wait <= 0.0: return
		wait -= dt
		if wait <= 0.0:
			if right and job + 1 >= JOBS.size():
				end(clampf(1.0 - tries * 0.1, 0.3, 1.0))
				wait = 99.0
				return
			if right: job += 1
			right = false
			got = [0, 0, 0, 0]

	func squirt(i: int) -> void:
		if wait > 0.0 or ended: return
		got[i] += 1
		drip = 1.0
		Sound.play("ribbit", -9.0, 0.8 + i * 0.15)
		if have() < need(): return
		wait = 2.0
		if got == Array(JOBS[job][0], TYPE_INT, "", null):
			right = true
			line = ["That's a three. I'm a natural.", "FIVE. I can smell the parking lot.", "...That's it. That's the one from the dream."][job]
			Sound.play("good", -4.0)
		else:
			tries += 1
			var most := 0
			for k in 4:
				if JOBS[job][0][k] - got[k] > JOBS[job][0][most] - got[most]: most = k
			line = ["That's a 304. They paint ROOFS with that.", "That's a 211. It's banned in Belgium.", "That's a 90. That's just glue."][tries % 3] + " More %s." % PUMPS[most][0].to_lower()
			Sound.play("bonk", -5.0)

	func box(i: int) -> Rect2:
		return Rect2(area.position + Vector2(60 + i * 118, 118), Vector2(104, 210))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.4: return
		if e.is_action_pressed("g_left"): pick = (pick + 3) % 4
		elif e.is_action_pressed("g_right"): pick = (pick + 1) % 4
		elif e.is_action_pressed("g_use"): squirt(pick)
		elif e is InputEventMouse:
			for i in 4:
				if box(i).has_point(mouse_at(e)):
					pick = i
					if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: squirt(i)

	func jar(at: Vector2, c: Color, fill: float, name_: String) -> void:
		draw_rect(Rect2(at, Vector2(120, 170)), Color("c8dce0", 0.25))
		draw_rect(Rect2(at + Vector2(6, 164 - 150 * fill), Vector2(108, 150 * fill)), c)
		draw_rect(Rect2(at + Vector2(14, 20), Vector2(10, 130)), Color(1, 1, 1, 0.25))
		draw_rect(Rect2(at + Vector2(-4, -16), Vector2(128, 18)), Color("b8923a"))
		draw_rect(Rect2(at, Vector2(120, 170)), Color("d8e8ec", 0.8), false, 3)
		middle(at + Vector2(60, 198), name_, 20, UI.TEXT, Kit.bold)

	var vault: Scenery
	var tops: Array = []

	func _vault() -> void:
		vault = Scenery.new(self, Vector2(840, 420), 250, {"tilt": 18.0, "dim": 0.9})
		vault.wall(Color("6a4a5c"), 2).ground(Color("9a7a5a"), 1)
		for y in 2:
			vault.m.box(vault.wall_at(420, 48 + y * 50, 0.2), Vector3(11.4, 0.06, 0.4), Color("7a5638"), 1)
			for i in 46: # four hundred and twelve, more or less
				vault.m.cyl(vault.wall_at(14 + i * 18, 46 + y * 50, 0.2), 0.09, 0.09, 0.36, Color.from_hsv(fmod((i + y * 7) * 0.137, 1.0), 0.55, 0.7), 0, 0, 8).cyl(vault.wall_at(14 + i * 18, 46 + y * 50, 0.2) + Vector3(0, 0.36, 0), 0.07, 0.07, 0.05, Color("b8923a"), 0, 0, 8)
		for i in 4:
			var at := vault.wall_at(92 + i * 118, 224, 0.9)
			var col := Color(PUMPS[i][1])
			vault.m.cyl(at, 0.36, 0.36, 1.05, col, 0, 0, 18).cyl(at + Vector3(0, 0.35, 0), 0.37, 0.37, 0.36, Color("f4eee0"), 0, 0, 18).cyl(at + Vector3(0, 1.05, 0), 0.36, 0.12, 0.12, col, 0, 0, 18)
			tops.append(vault.put(Kit.show(Kit.Mesher.new().cyl(Vector3(0, -0.4, 0), 0.05, 0.05, 0.5, Color("c8ccd0")).cyl(Vector3(0, 0.08, 0), 0.24, 0.2, 0.13, Color("e8ecf0"), 0, 0, 14).bar(Vector3(0, 0.1, 0), Vector3(0, 0.02, 0.42), 0.05, Color("e8ecf0")).done()), Vector3(at.x, 0, at.z)))

	func _draw() -> void:
		frame("THE SAUCE VAULT", "Left and right choose. %s squirts. %d squirts to a jar." % [Controls.key("use"), need()])
		if vault == null: _vault()
		for i in 4: tops[i].position.y = vault.wall_at(0, 160, 0.9).y + Scenery.HIGH - (drip * 0.19 if i == pick else 0.0)
		vault.again()
		vault.show(self, area.position + Vector2(20, 60))
		for i in 4:
			var b := box(i)
			var on := i == pick and wait <= 0.0
			if on: draw_rect(b, Color(1, 1, 1, 0.1))
			draw_rect(Rect2(b.position + Vector2(2, 174), Vector2(100, 34)), Color(0.05, 0.05, 0.06, 0.75))
			middle(b.position + Vector2(52, 194), PUMPS[i][0], 18, UI.TEXT if on else UI.DIM, Kit.bold)
			draw_rect(b, UI.GREEN if on else UI.LINE, false, 2.0)
			for k in got[i]: draw_circle(b.position + Vector2(18 + k * 16, 16), 6, Color(PUMPS[i][1]))
		jar(area.position + Vector2(560, 140), Plant.Mix.blend(JOBS[job][0]), 0.9, "HIS")
		jar(area.position + Vector2(710, 140), Plant.Mix.blend(got), 0.9 * have() / need(), "MINE")
		draw_rect(Rect2(area.position + Vector2(20, 404), Vector2(840, 44)), Color(0.05, 0.05, 0.06, 0.8))
		draw_rect(Rect2(area.position + Vector2(20, 356), Vector2(840, 42)), Color(0.05, 0.05, 0.06, 0.8))
		middle(area.position + Vector2(440, 384), JOBS[job][1], 23, Color("ffe08a"))
		middle(area.position + Vector2(440, 434), line, 22, UI.GREEN if right else UI.TEXT)


class Belt extends Mini:
	## Thump. A dinosaur. Thump. A star. Thump. ...That wasn't dough.
	const N := 18
	const ODD := ["turnip", "shoe", "egg"]
	var things: Array = [] # [kind, x, done]
	var out := 0
	var next := 0.6
	var press := 0.0
	var good := 0
	var blank := 0 # thumps with nothing under them
	var combo := 0
	var best := 0
	var said := ""
	var said_t := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func pace() -> float:
		return (190.0 + out * 13.0) * Settings.by(0.75, 1.0)

	func step(dt: float) -> void:
		press = maxf(0.0, press - dt * 4.5)
		said_t -= dt
		if ended or t < 0.8: return
		next -= dt
		if next <= 0.0 and out < N:
			out += 1
			things.append([ODD.pick_random() if out % 5 == 4 else "dough", 900.0, ""])
			next = randf_range(0.75, 1.5) * 190.0 / pace() + 0.12
		for q: Array in things:
			q[1] -= dt * pace()
			if q[1] < 350.0 and q[2] == "":
				q[2] = "missed"
				if q[0] == "dough":
					combo = 0
					say_("That one's just going out as a blob.")
		things = things.filter(func(q: Array) -> bool: return q[1] > -60.0)
		if out >= N and things.is_empty(): end(clampf(float(good) / (N - 3) - maxf(0.0, blank - 3.0) * 0.05, 0.0, 1.0), 0.2)

	func say_(w: String) -> void:
		said = w
		said_t = 1.9

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or press > 0.15: return
		if e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			press = 1.0
			Sound.play("thud", -3.0)
			for q: Array in things:
				if q[2] == "" and absf(q[1] - 420.0) < 46.0:
					if q[0] == "dough":
						good += 1
						combo += 1
						best = maxi(best, combo)
						q[2] = ["dino", "star", "plain", "ufo", "hat"][good % 5]
						if absf(q[1] - 420.0) < 14.0: say_("PERFECT. Look at his little face.")
						if combo in [5, 9, 13]:
							Sound.play("win", -8.0)
							say_("%d in a row! I was BORN for this!" % combo)
					else:
						combo = 0
						q[2] = "flat"
						Sound.play("bonk", -4.0)
						say_({"turnip": "That was a turnip. Why's there a turnip?", "shoe": "That was a shoe. It's a left one. It's STILL a left one.", "egg": "That was an egg. ...Whose egg?"}[q[0]])
					return
			blank += 1
			say_("Nothing there. Just the belt. The belt's a star now.")

	func thing(c: Vector2, kind: String) -> void:
		if kind == "missed": kind = "dough"
		if not made.has(kind): made[kind] = Scenery.alone(self, _made(kind), Vector2(140, 90), {"tilt": 16.0})
		made[kind].stand(self, c + Vector2(0, 26))

	var floor_: Scenery
	var ram: Scenery # in front of what's on the belt
	var thump: Node3D
	var made := {}

	func _floor() -> void:
		floor_ = Scenery.new(self, Vector2(840, 420), 372, {"tilt": 14.0})
		floor_.wall(Color("6a9a96"), 14, Color("3a5a58")).ground(Color("8a9a98"), 13)
		floor_.m.box(floor_.wall_at(420, 317, 0.7), Vector3(12, 0.3, 0.9), Color("2a2a2e"))
		for i in 8: floor_.m.at(floor_.wall_at(52 + i * 106, 346, 0.9), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.21, 0.21, 0.24, Color("8a9296"), 0, 0, 14).at()
		for i in 5: floor_.m.box(floor_.wall_at(105 + i * 212, 366, 0.6), Vector3(0.16, 0.7, 0.4), Color("4a5a5a"))
		for x: float in [110.0, 730.0]: floor_.m.cyl(floor_.wall_at(x, 250, 0.3), 0.5, 0.5, 1.9, Color("b8c4c0"), 0, 0, 16).cyl(floor_.wall_at(x, 170, 0.3), 0.52, 0.52, 0.08, Color("8a9296"), 0, 0, 16)
		ram = Scenery.new(self, Vector2(840, 420), 372, {"tilt": 14.0, "clear": true})
		ram.m.box(ram.wall_at(420, 26, 0.7), Vector3(2.24, 0.74, 0.8), Color("d8a030"))
		thump = ram.put(Kit.show(Kit.Mesher.new().box(Vector3(0, 2.0, 0), Vector3(0.5, 3.6, 0.4), Color("c8ccd0")).box(Vector3.ZERO, Vector3(1.5, 0.5, 0.8), Color("a8492e")).box(Vector3(0, -0.24, 0), Vector3(1.54, 0.1, 0.84), Color("6a2a1a")).done()), Vector3.ZERO)

	func _made(kind: String) -> Node3D:
		var d := Color("e0b45a")
		var b := Kit.Mesher.new()
		match kind:
			"dough": b.ball(Vector3(0, 0.24, 0), Vector3(0.36, 0.26, 0.28), Color("f0dca0")).ball(Vector3(0.18, 0.2, 0.06), Vector3(0.25, 0.2, 0.22), Color("f4e4b0"))
			"dino":
				b.ball(Vector3(0, 0.3, 0), Vector3(0.27, 0.22, 0.17), d, 15).bar(Vector3(0.08, 0.36, 0), Vector3(0.32, 0.7, 0), 0.09, d, 15, 0, 8).ball(Vector3(0.38, 0.74, 0), Vector3(0.15, 0.11, 0.11), d, 15).bar(Vector3(-0.15, 0.3, 0), Vector3(-0.52, 0.18, 0), 0.1, d, 15, 0, 8, 0.03)
				for x: float in [-0.13, 0.13]: b.bar(Vector3(x, 0.22, 0.06), Vector3(x, 0.0, 0.06), 0.06, d, 15)
			"star":
				for i in 5: b.bar(Vector3(0, 0.38, 0), Vector3(cos(i * TAU / 5 + PI / 2) * 0.4, 0.38 + sin(i * TAU / 5 + PI / 2) * 0.4, 0), 0.17, d, 15, 0, 8, 0.03)
			"plain": b.bar(Vector3(-0.28, 0.17, 0), Vector3(0.28, 0.21, 0), 0.16, d, 15, 0, 9).ball(Vector3(-0.3, 0.17, 0), Vector3(0.19, 0.17, 0.17), d, 15).ball(Vector3(0.3, 0.21, 0), Vector3(0.2, 0.18, 0.17), d, 15)
			"ufo": b.ball(Vector3(0, 0.2, 0), Vector3(0.44, 0.13, 0.36), d, 15).ball(Vector3(0, 0.3, 0), Vector3(0.19, 0.17, 0.18), d.lightened(0.15), 15)
			"hat": b.cyl(Vector3.ZERO, 0.42, 0.42, 0.06, d, 15, 0, 16).cyl(Vector3(0, 0.05, 0), 0.24, 0.21, 0.36, d, 15, 0, 14).cyl(Vector3(0, 0.07, 0), 0.25, 0.245, 0.09, d.darkened(0.35), 0, 0, 14)
			"turnip": b.ball(Vector3(0, 0.27, 0), Vector3(0.3, 0.27, 0.28), Color("e8e0e0")).ball(Vector3(0, 0.38, 0), Vector3(0.25, 0.18, 0.24), Color("a04a8a")).bar(Vector3(0, 0.5, 0), Vector3(-0.12, 0.84, 0), 0.05, Color("5a8a3a"), 0, 0, 6, 0.09).bar(Vector3(0, 0.5, 0), Vector3(0.14, 0.8, 0), 0.05, Color("5a8a3a"), 0, 0, 6, 0.08)
			"shoe": b.soft(Vector3(0.06, 0.14, 0), Vector3(0.66, 0.22, 0.26), 0.08, Color("6a4428")).soft(Vector3(-0.13, 0.32, 0), Vector3(0.28, 0.34, 0.25), 0.07, Color("6a4428")).box(Vector3(0.06, 0.03, 0), Vector3(0.68, 0.06, 0.28), Color("2a1c14"))
			"egg": b.ball(Vector3(0, 0.33, 0), Vector3(0.25, 0.33, 0.25), Color("f4e8d8"))
			_: b.cyl(Vector3.ZERO, 0.46, 0.42, 0.08, Color("a8909a"), 15, 0, 16)
		return Kit.show(b.done())

	func _draw() -> void:
		frame("THE SHAPE ROOM", "%s to thump, when there's dough underneath. ONLY dough." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		var y := 300.0
		if floor_ == null: _floor()
		thump.position = ram.wall_at(420, 107 + sin(press * PI * 0.5) * 128.0, 0.7) + Vector3(0, Scenery.HIGH, 0)
		ram.again()
		floor_.show(self, r.position)
		for i in 16: draw_line(r.position + Vector2(fposmod(i * 56.0 - t * pace(), 840.0), y), r.position + Vector2(fposmod(i * 56.0 - t * pace(), 840.0), y + 26), Color("4a4a50"), 4)
		for q: Array in things:
			if q[1] > 40 and q[1] < 808: thing(r.position + Vector2(q[1], y - 24), q[2] if q[2] not in ["", "missed"] else q[0])
		ram.show(self, r.position)
		middle(r.position + Vector2(420, 36), "BATTERBY'S", 24, Color("5a2a14"), Kit.bold)
		for x: float in [8.0, 682.0]: draw_rect(Rect2(r.position + Vector2(x, 8), Vector2(150, 34)), Color(0.05, 0.05, 0.06, 0.7))
		text(r.position + Vector2(16, 32), "Made: %d" % good, 23, Color("fff0c0"), Kit.bold)
		text(r.position + Vector2(690, 32), "In a row: %d" % combo, 23, Color("fff0c0"), Kit.bold)
		if said_t > 0.0:
			draw_rect(Rect2(r.position + Vector2(120, 374), Vector2(600, 36)), Color(0, 0, 0, 0.8))
			middle(r.position + Vector2(420, 399), said, 22, UI.AMBER)
