class_name WsPack
extends RefCounted
## SPOILERS. The dogs' committee has made him a Good Boy, provisionally, so he can be put in the chair. Buddy's got a
## thing with his hip. Twelve motions a session, and it's carried or it isn't. Every one of them pleases somebody and
## upsets somebody. There are four dogs with a vote, and if one's tail stops, that's the session over.
##
## Once a session there's something about THE BALL. It went missing in 1994, and there's a notice up. Five good sessions,
## and they work it out: a man in a tie threw it till it was dark, and then he took it home by mistake. It's in his tin.
##
## Extras.box("shop"): pack (sessions), pack_stars (the best), ball (how far they've got, 6 when it's been thrown),
## pack_seen (motions he's had already).

const DOGS := ["Buddy", "Princess", "Gravy", "Mr. Business"]
const TAILS := ["LAW", "WAR", "SNACKS", "BONES"] # what each of them cares about
const HUES := ["ffb870", "ff9ad0", "c8a080", "a8c0ff"]
## Who's raised it, what it is, then what carrying it does to each tail and what's said, then the same for not.
const MOTIONS := [
	["Princess", "That we bark at the vacuum BEFORE it starts.", [-1, 2, 0, 0], "A first strike. I've waited my whole life.", [1, -2, 0, 0], "Then its blood's on YOUR paws. It doesn't have blood. It's got lint."],
	["Gravy", "That everything is food until proven otherwise.", [-1, 0, 2, -1], "I've already eaten the paper it was written on.", [1, 0, -2, 1], "Even the couch? ...Even the corner of the couch?"],
	["Mr. Business", "That a buried bone earns interest.", [0, 0, -1, 2], "In spring you'll dig up a bone and a quarter.", [0, 1, 1, -2], "Then what's in the ground is just... in the ground. I need to sit."],
	["Buddy", "That \"sit\" means sit. Not \"nearly\".", [2, -1, -1, 0], "It's a hard law. It's a very low law.", [-2, 1, 1, 0], "Then we're all just... hovering."],
	["Princess", "That the mailman be told in writing.", [1, -1, 0, 0], "He'll deliver it to himself. It's beautiful. I still want to use my mouth.", [-1, 1, 0, 0], "Good. Writing's for cats."],
	["Gravy", "That we forgive the sprinkler.", [0, -2, 2, 0], "It only ever wanted to play.", [0, 2, -1, 0], "It got me in the EAR, Gravy. It was aiming."],
	["Mr. Business", "That sticks over three feet be taxed.", [1, 0, -1, 1], "They can't get them through the gate, anyway.", [-1, 0, 1, -1], "It's chaos out there. There's a man with a branch."],
	["Gravy", "That nobody has to take a bath. Ever.", [-2, 1, 2, 0], "I'm going to roll in something, to celebrate. It's a fish.", [2, -1, -2, 0], "I'll go in the tub. But I won't LOOK at anybody."],
	["Princess", "That squirrels be tried in their absence.", [1, 1, 0, -1], "Guilty! All of them! I didn't even write down what FOR!", [-1, -1, 0, 1], "They're laughing at us. I can hear it. It's a clicking."],
	["Mr. Business", "That one tennis ball equals two regular balls.", [0, 0, 0, 2], "The market's up! Somebody's fetched it! It's gone OVER THE FENCE!", [0, 0, 1, -2], "Then I'm ruined. It was all in FUZZ."],
	["Buddy", "That circles be turned three times before lying down.", [2, 0, 0, -1], "Tradition. One for the bed, one for the dog, one for luck.", [-2, 0, 1, 1], "Two circles? What are we, HAMSTERS?"],
	["Gravy", "That we let the cat join.", [-1, -2, 1, 1], "She said no. She said it for a really long time.", [1, 2, -1, 0], "He only wanted to smell her head."],
	["Princess", "That thunder is a dog, and that we can take him.", [-1, 2, -1, 0], "COME DOWN HERE. SAY IT TO MY FACE.", [1, -1, 1, 0], "So nobody knows what it is. And we're all just FINE with that."],
	["Mr. Business", "That we sell the good spot in the park.", [-1, -1, -1, 2], "A poodle's bought it. He's put up a little rope.", [1, 1, 1, -2], "You can't eat a view. ...Gravy tried."],
	["Gravy", "That if you drop it, it's mine. If you don't drop it, it's also mine.", [-1, 0, 2, -1], "I've read this law with my mouth.", [1, 0, -1, 1], "What if I look at it really hard?"],
	["Buddy", "That a door may be scratched once. Politely.", [1, -1, 0, 0], "It's called a knock. We've invented the knock.", [-1, 1, 0, 0], "Then we scratch till there's no door."],
	["Princess", "That the one in the mirror be asked to leave.", [0, 1, 0, 0], "I told her. She told me at the SAME TIME.", [0, -1, 1, 0], "She's still in there. She's got my COLLAR on."],
	["Mr. Business", "That a treat promised is a treat owed.", [1, 0, 1, 1], "\"Who wants a treat\" is now a contract.", [-1, 0, -2, -1], "He said it. We HEARD him say it. And then he went to get his keys."],
	["Gravy", "That the car goes somewhere nice every time.", [0, 0, 1, 0], "The lake! It'll be the lake! It's going to be the LAKE!", [0, 1, -1, 0], "It was the vet. It said \"lake\" the whole way there."],
	["Buddy", "That whoever smelled it be thanked for their report.", [1, 0, 1, 0], "\"Received with thanks. Whose is it?\" Silence. It's a model of government.", [-1, 1, 0, 0], "Then I'm not going to say. But it was gravy."],
	["Princess", "That I'm big.", [-1, 2, 0, 0], "It's in the minutes. It's law. I'm big.", [1, -2, 0, 1], "I'm going to remember this. I'll remember it from up here."],
	["Mr. Business", "That newspapers be read before being carried.", [1, 0, -1, 1], "Page four. \"LOCAL DOG IS GOOD.\" That's a very balanced piece.", [-1, 0, 1, -1], "We're bringing them NEWS, and we don't even know if it's sad."],
	["Gravy", "That we howl at the siren, because it sounds lonely.", [0, 1, 1, -1], "It howled back. It went right past the house, howling back.", [1, -1, -1, 1], "It just goes by, all by itself. Every time."],
	["Buddy", "That a leash is for holding on to them, so they don't get lost.", [2, 0, 1, 0], "They do wander. Mine once stood in an aisle for twenty minutes.", [-1, 1, -1, 0], "Then who's got WHO?"],
	["Princess", "That bicycles stop being so smug.", [-1, 2, 0, -1], "One of them rang its bell at me. We're at WAR with the bell.", [1, -1, 0, 1], "Round and round and round. What are they hiding?"],
	["Mr. Business", "That bones be buried in somebody else's yard.", [-1, 0, 0, 2], "It's offshore. It's perfectly legal. It's next door.", [1, 0, 0, -1], "All of my bones in one yard. That's how dynasties end."],
	["Gravy", "That there's a second supper.", [-1, 0, 2, 0], "I told the other one in the house he hadn't fed me. He believed me. It works.", [1, 0, -2, 0], "Then what do I look forward to, after supper? TOMORROW?"],
	["Buddy", "That puppies be told gently about the moon.", [1, 0, 1, 0], "It isn't a ball. Nobody can throw it. We don't know who threw it.", [0, 1, -1, 0], "They'll sit out there all night, waiting for it to come down."],
	["Princess", "That feet under a blanket are fair game.", [-1, 2, 0, 0], "They were moving. I don't make the rules. I do now.", [1, -2, 0, 0], "Then what was ANY of it for?"],
	["Mr. Business", "That we invest in a hole.", [0, 0, 1, 1], "It's a big hole. It's mostly ours. We've got a guy at the bottom.", [0, 0, 0, -1], "Everybody'll have a hole, and we'll be standing here on FLAT GROUND."],
	["Gravy", "That we say hello to everybody twice.", [-1, 0, 1, 0], "Hello! Hello! ...That's one person. This is going to take all day.", [1, 0, -1, 0], "What if they weren't LOOKING the first time?"],
	["Buddy", "That the invisible fence be respected, since nobody can find it.", [1, -1, 0, -1], "It could be anywhere. It could be right here. Nobody move.", [-1, 1, 0, 1], "I walked through it. I didn't feel a thing. I'm lying. I felt all of it."],
	["Princess", "That fireworks apologize.", [0, 1, 0, 0], "They said it with a bang. I don't accept.", [0, -1, 1, 0], "They came to OUR sky. They were loud in our sky."],
	["Mr. Business", "That we take the cheese and ask later.", [-2, 0, 1, 1], "I'm asking now. Was that cheese important? It's a formality.", [1, 0, -1, 0], "By the time you've asked, it's a cracker."],
	["Gravy", "That the humans get a treat when they come back.", [0, -1, 1, 0], "I gave him my sock. It was his sock. He said \"good boy\". I was going to say that to him.", [0, 1, -1, 0], "But they came back. You've got to reward it, or they won't do it again."],
	["Buddy", "That howling be limited to three parts, in harmony.", [2, -1, -1, 0], "Princess has the top. Gravy's got the bit that goes \"oooo\".", [-1, 1, 1, 0], "It was a wall of sound. It was MOSTLY Gravy."]]
## Once a session, until it's found. Whatever he says, it's carried.
const BALL := [
	["The Clerk", "A standing item. THE BALL. Missing since October, 1994. Motion to keep looking.", "It wasn't just A ball. It was orange. It had a voice."],
	["The Clerk", "THE BALL. A witness has come forward. He's very old. He saw a man throw it. In a tie.", "\"HE THREW IT UNTIL IT WAS DARK.\" It's in the minutes. It's underlined. She underlined it with her teeth."],
	["The Clerk", "THE BALL. A smell's been found, on the stump. It's twenty four years old. It's solder. And sandwiches.", "...Norb? You've gone a funny color, for a man."],
	["The Clerk", "THE BALL. It got too dark to see it. He put his coat on. He put something in the pocket.", "He didn't steal it. We'd like that in the minutes. He forgot he was holding it. It happens to all of us."],
	["The Clerk", "THE BALL. Motion that somebody go and look in a certain tin, on a certain workbench.", "It's been on YOUR side of the hedge. All this time. We'd have asked, but you'd have had to understand us."]]


static func at(k: String) -> int:
	return Workshop.at(k)


static func open() -> bool:
	return at("part_whistle") > 0


static func done() -> bool:
	return at("ball") >= 6


static func session(s: Story) -> void:
	var g := s.g
	if at("ball") == 5:
		if at("ball_tin") == 0: g.bark("They've all stopped. They're all LOOKING at me. It's in Dad's tin. On the workbench. I've got to go home for it.")
		else: await _throw(s)
		return
	if at("pack") == 0:
		await Workshop.say(s, [["Buddy", "It's my hip. I can sit. I can't PRESIDE."], ["The Clerk", "The rules say the chair passes to the next Good Boy."], ["Mr. Business", "Which one of us is that?"], ["The Clerk", "All of you. It was in item two. So it's a tie. So it's him."], ["Princess", "HIM? He's got sandals on!"],
			["Norb", "What do I have to DO?"], ["Buddy", "They say a thing. You say it's carried, or it isn't. Somebody'll be upset. Try not to make it the same somebody."], ["Buddy", "Watch the tails. If a tail stops, go home."]])
	Workshop.put("pack", at("pack") + 1)
	var m := Session.new({"deck": deal(), "ball": at("ball")})
	var r := await g.play(m)
	var n := g.fair(int(r))
	Workshop.put("pack_stars", maxi(at("pack_stars"), n))
	if n == 0:
		Sound.play("bonk")
		await Workshop.say(s, [["Buddy", ["It happens. In '09 we lost the whole left side of the ring.", "They'll be back. They've left their bowls.", "I once lost a session on the first motion. It was \"hello\"."][Workshop._next("packlost", 3)]]])
	else:
		G.points += 1 + n
		G.nerve = 1.0
		Sound.play("win")
		if at("ball") < 5: Workshop.put("ball", at("ball") + 1)
		g.ui.toast("ADJOURNED. " + "★".repeat(n) + "☆".repeat(3 - n), ["", "One tail's hanging on. That's still a tail.", "Three good tails, and a so so one.", "Every tail's going. There's a breeze."][n], UI.GREEN)
		if at("ball") == 5: await Workshop.say(s, [["The Clerk", "The committee will wait. We're good at it. It's most of what we do."], ["Norb", "It's in the tin. It's on the bench. I've seen it. I thought it was a STRESS ball."], ["Gravy", "He's going to get the ball. He's going to get the BALL. HE'S GOING TO GET THE BALL."]])
	G.save()


## Twelve of them, the ones he hasn't had yet first.
static func deal() -> Array:
	var b := Extras.box("shop")
	var seen: Array = (b.get("pack_seen", []) as Array).map(func(v: Variant) -> int: return int(v))
	var all := range(MOTIONS.size())
	var l := all.filter(func(i: int) -> bool: return i not in seen)
	if l.size() < 12:
		seen = l.duplicate()
		var more := all.filter(func(i: int) -> bool: return i not in l)
		more.shuffle()
		l += more
	else: l.shuffle()
	l = l.slice(0, 12)
	l.shuffle()
	b["pack_seen"] = seen + l.filter(func(i: int) -> bool: return i not in seen)
	return l


## In the tin on the bench. True if that's what he found.
static func tin(s: Story) -> bool:
	if at("ball") != 5 or at("ball_tin") > 0: return false
	Workshop.put("ball_tin")
	Sound.play("item")
	await Workshop.say(s, [["Norb", "It's under the wingnuts. It's orange. It's got teeth marks in it. They're twenty four years old."], ["Norb", "It goes \"SQUEE\". It's still got its voice."], ["Norb", "He must've found it in his pocket, when he got in. And he put it somewhere safe. So he could take it back."]])
	s.g.ui.toast("THE BALL", "There are five dogs behind a hedge who'd like a word about this.", UI.AMBER)
	G.save()
	return true


## Till it's dark.
static func _throw(s: Story) -> void:
	var g := s.g
	var was := G.hour
	await Workshop.say(s, [["The Clerk", "..."], ["Princess", "..."], ["Mr. Business", "..."], ["Gravy", "BALL."], ["Buddy", "Steady."], ["Gravy", "BALL. BALL. IT'S THE BALL."], ["Buddy", "Eleven generations. My father sat here. He used to tell us about the arc of it."], ["Norb", "Do you want me to..."], ["Buddy", "If it isn't any trouble."]])
	g.set_hour(17.0)
	var n := 0
	var said := ["Gravy's got it. Gravy's run right through the hedge with it. There's a Gravy shaped hole.", "Mr. Business brought it back. He wants a receipt.", "Princess can't get her mouth around it. She's PUSHING it. With her face. Nobody's allowed to say anything.", "The Clerk's got it. She's never run before. She's got ears. I didn't know she had ears.", "Buddy went. With the hip. He didn't even think about it.", "They've stopped having turns. It's just a lot of dog, coming at me, with a ball in it."]
	while true:
		Sound.play("whoosh")
		await g.wait(0.7)
		Sound.play("squeak")
		await Workshop.say(s, [["Norb", said[mini(n, said.size() - 1)]]])
		n += 1
		g.set_hour(minf(17.0 + n * 0.75, 21.4))
		if n >= 6: break
		if await Workshop.choose(s, ["Again.", "It's getting dark."]) == 1:
			await Workshop.say(s, [["Gravy", ["No it isn't.", "That's just the sky resting.", "I can see fine. That was a tree. I can see fine."][mini(n / 2, 2)]]])
	await Workshop.say(s, [["Norb", "I can't see it any more. I can only HEAR it."], ["Buddy", "He said that, too."], ["Norb", "..."], ["Norb", "My arm hurts. It's a really good kind of hurt. I bet his did."], ["Buddy", "Did he ever say anything? About us?"],
		["Norb", "He came home once with mud up to here. Mom asked where he'd been. He said, \"A meeting.\""], ["Buddy", "..."], ["The Clerk", "Let the minutes show it was a good one."], ["Norb", "I'll leave it here. On the stump. I won't put it in my pocket."], ["Buddy", "Same time tomorrow?"]])
	Workshop.put("ball", 6)
	G.cred += 3
	G.points += 8
	G.nerve = 1.0
	Sound.play("win")
	g.ui.toast("FOUND: THE BALL", "Good Boy. It isn't provisional any more.", Color("ff9ad8"))
	set_up(g.place)
	if not Hours.whole(): g.set_hour(was) # once days and nights go by, it just stays dark
	G.save()


static func set_up(p: Place) -> void:
	if done() and not p.things.has("ws_ball"): p.put("ws_ball", 15.0, 9.2, 0, {}, {"id": "ws_ball", "name": "THE BALL", "free": true, "y": 0.62, "reach": 0.0})


static func shown(k: int) -> Mini:
	var m := Session.new({"deck": [0, 6, 13, 20, 25, 30, 31, 32, 33, 34, 35, 1], "ball": 0})
	m.n = 4 if k == 1 else 0
	m.got = k == 2
	return m


class Session extends Mini:
	## The chair. Left's no, right's yes, and there are four tails to watch.
	var n := 0
	var tails: Array = [5.0, 5.0, 5.0, 5.0]
	var shown_: Array = [5.0, 5.0, 5.0, 5.0]
	var lean := 0.0 # which way he's leaning on it
	var pick := 0
	var got := false # the ball's been dealt with
	var said := "" # what they made of it
	var rest := 0.0
	var gone := -1 # whose tail stopped

	func teach() -> Array: return ["Say yes or no to each motion.", "Lean one way first. The dots show who it matters to.", "Keep all four tails going. If one stops, it's over."]

	func begin() -> void:
		tails = tails.map(func(v: float) -> float: return v + (1.0 if Settings.easy else 0.0))
		shown_ = tails.duplicate()

	func is_ball() -> bool:
		return n == 5 and not got and int(o.ball) < WsPack.BALL.size()

	func card() -> Array:
		return WsPack.MOTIONS[o.deck[n]]

	func auto() -> void: # whichever leaves the worst tail best off
		if rest > 0.0: rest = 0.0
		if n >= 12: return
		if is_ball():
			_say(1)
			return
		var low := func(d: Array) -> float: return range(4).map(func(i: int) -> float: return minf(tails[i] + d[i], 8.0)).min()
		_say(1 if low.call(card()[2]) > low.call(card()[4]) else -1)

	func _say(way: int) -> void:
		pick = 0
		lean = way * 1.0
		if is_ball():
			got = true
			said = WsPack.BALL[int(o.ball)][2]
			rest = 3.4
			Sound.play("clue")
			return
		var c := card()
		var d: Array = c[2] if way > 0 else c[4]
		said = c[3] if way > 0 else c[5]
		var hard := Settings.by(0.85, 1.08)
		for i in 4: tails[i] = clampf(tails[i] + (d[i] if d[i] > 0 else d[i] * hard) - 0.12, 0.0, 10.0)
		Sound.play("stamp" if way > 0 else "clunk", -4.0)
		rest = 2.6
		n += 1
		for i in 4:
			if tails[i] <= 0.0: gone = i
		if gone >= 0:
			Sound.play("bad")
			end(0.0, 0.1 if robot else 3.0)
		elif n >= 12:
			var low: float = tails.min()
			end(3.0 if low >= 4.0 else 2.0 if low >= 2.0 else 1.0, 0.1 if robot else 3.0)

	func step(dt: float) -> void:
		rest -= dt
		for i in 4: shown_[i] = move_toward(shown_[i], tails[i], dt * 4.0)
		if rest <= 0.0: lean = move_toward(lean, pick * 0.45, dt * 5.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if rest > 0.0: # a press moves it along
			if Mini.pressed(e) and rest < 2.2:
				rest = 0.0
				get_viewport().set_input_as_handled()
			return
		if n >= 12: return
		if e.is_action_pressed("g_left"): _lean(-1)
		elif e.is_action_pressed("g_right"): _lean(1)
		elif e is InputEventMouseMotion:
			pick = 0 if absf(mouse_at(e).x - size.x / 2) < 60.0 else 1 if mouse_at(e).x > size.x / 2 else -1
		elif Mini.pressed(e) and pick != 0: _say(pick)
		else: return
		get_viewport().set_input_as_handled()

	func _lean(way: int) -> void: # once to lean, and again to mean it
		if pick == way: _say(way)
		else:
			pick = way
			Sound.play("tick", -8.0)

	var bark: Scenery
	var view: SubViewport
	var pack: Array = []

	func _ring() -> void: # all four of them, waiting
		view = SubViewport.new()
		view.size = Vector2i(420, 76)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = 1.46
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1001.65, 4.0), Vector3(0, 1000.56, 0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("24381e")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("a0b0a0")
		we.environment.ambient_light_energy = 0.6
		view.add_child(we)
		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-50, 35, 0)
		sun.light_color = Color("ffe4c0")
		sun.light_energy = 1.2
		sun.shadow_enabled = true
		view.add_child(sun)
		var floor_ := Kit.prop("ws_ringfloor", {})
		floor_.position.y = 1000.0
		view.add_child(floor_)
		for i in 4:
			var d := Kit.prop("ws_dog_" + ["buddy", "princess", "gravy", "business"][i], {})
			d.position = Vector3(-2.72 + i * 1.8, 1000.0, 0)
			if i == 1: d.scale = Vector3.ONE * 1.25 # so she can be seen. She'd say she's always this big
			view.add_child(d)
			pack.append(d)

	func _wag() -> void: # the happier, the higher. At nothing he's got his back to you
		for i in 4:
			var v: float = shown_[i]
			var d: Node3D = pack[i]
			d.position.y = 1000.0 + absf(sin(t * (2.0 + v * 0.55) + i * 1.3)) * maxf(0.0, v - 2.0) * 0.014
			d.rotation.y = sin(t * (1.5 + v * 1.2) + i) * 0.02 * v + clampf(1.0 - v / 2.5, 0.0, 1.0) * PI

	func _draw() -> void:
		var a := area.position
		frame("THE COMMITTEE", "%s, twice: no          %s, twice: yes" % ["left", "right"] if rest <= 0.0 and not ended else "")
		text(a + Vector2(690, 40), "Motion %d of 12" % mini(n + 1, 12), 22, UI.DIM)
		var next_: Array = [0, 0, 0, 0]
		if pick != 0 and rest <= 0.0 and n < 12 and not is_ball(): next_ = card()[2 if pick > 0 else 4]
		if view == null: _ring()
		_wag()
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), Rect2(a + Vector2(20, 54), Vector2(840, 152)), false)
		for i in 4:
			var x := a.x + 45.0 + i * 212.0
			text(Vector2(x, a.y + 228), WsPack.DOGS[i], 20, Color(WsPack.HUES[i]), Kit.bold)
			text(Vector2(x + 154 - Kit.ui.get_string_size(WsPack.TAILS[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x, a.y + 227), WsPack.TAILS[i], 15, UI.DIM)
			bar(Vector2(x, a.y + 235), 154.0, shown_[i] / 10.0, UI.GREEN if shown_[i] >= 4.0 else UI.AMBER if shown_[i] >= 2.0 else Color("ff6a4a"))
			if next_[i] != 0: draw_circle(Vector2(x + 166, a.y + 243), 4.0 if absi(next_[i]) == 1 else 8.0, UI.TEXT) # it'll matter to them. It doesn't say which way
		# the motion, scratched on a bit of bark
		var c := a + Vector2(440 + lean * 90.0, 372)
		draw_set_transform(c, lean * 0.09)
		var r := Rect2(Vector2(-300, -106), Vector2(600, 208))
		draw_rect(Rect2(r.position + Vector2(6, 10), r.size), Color(0, 0, 0, 0.4))
		if bark == null:
			var m := Kit.Mesher.new()
			m.box(Vector3(0, 1.4, 0), Vector3(7.9, 2.66, 0.1), Color("c8a070"), 0)
			for i in 26: # the grain
				var q := Looker.speck(i)
				m.box(Vector3(-2.3 + q.x * 4.6, 0.2 + i * 0.094, 0.05), Vector3(0.8 + 2.2 * q.y, 0.02, 0.03), Color("b88e60"))
			for i in 2: for j in 16: m.soft(Vector3(-3.75 + j * 0.5, 0.06 + i * 2.68, 0.04 + 0.03 * (j % 3)), Vector3(0.56, 0.15 + 0.06 * Looker.speck(j + i * 20).x, 0.2), 0.05, Color("6a4a30").darkened(0.12 * (j % 2)), 1, 0, 3, 8)
			bark = Scenery.alone(self, Kit.show(m.done()), Vector2(616, 236), {"tilt": 0.0})
		bark.stand(self, Vector2(0, 108))
		var ink := Color("3a2414")
		if rest > 0.0 or n >= 12:
			var spoke := "The Clerk" if got and n == 5 and int(o.ball) < WsPack.BALL.size() and lean != 0.0 and said == WsPack.BALL[mini(int(o.ball), 4)][2] else ""
			draw_string(Kit.bold, Vector2(-276, -58), "NOTED." if spoke != "" else "CARRIED." if lean > 0 else "NOT CARRIED.", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("2a6a3a") if lean > 0 else Color("8a2a2a"))
			draw_multiline_string(Kit.hand, Vector2(-276, -16), said, HORIZONTAL_ALIGNMENT_LEFT, 552, fit(Kit.hand, said, 27, 552, 118), -1, ink)
		else:
			var m: Array = WsPack.BALL[int(o.ball)] if is_ball() else card()
			draw_string(Kit.bold, Vector2(-276, -58), str(m[0]).to_upper() + (" PROPOSES:" if not is_ball() else ":"), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("6a3a1a"))
			draw_multiline_string(Kit.hand, Vector2(-276, -16), m[1], HORIZONTAL_ALIGNMENT_LEFT, 552, fit(Kit.hand, m[1], 29, 552, 118), -1, ink)
			if pick != 0: draw_string(Kit.bold, Vector2(-276 if pick < 0 else 200, 88), "NO" if pick < 0 else "YES", HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color("8a2a2a") if pick < 0 else Color("2a6a3a"))
		draw_set_transform(Vector2.ZERO)
		if ended:
			middle(a + Vector2(440, 516), "%s has got up, and gone and sat in the hedge." % WsPack.DOGS[gone] if gone >= 0 else "That's supper. Meeting adjourned.", 27, Color("ff8a6a") if gone >= 0 else UI.GREEN, Kit.bold)
