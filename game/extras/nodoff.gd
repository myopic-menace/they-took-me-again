class_name NodOff
extends RefCounted
## The Long Morning, in the middle of the main game. It starts once the case of the decaf is closed (decaf.gd), and never touches the story.
## Two ways: now and then half a street nods off while he's out on it, and he can wake them or walk away; and Wanda has an early
## shift for him, the whole of four till nine, whenever he likes. The sleepers themselves are Decaf.Night.

const ASLEEP := "@Sleeper"
const KEEPS := ["nodoff"]
const MEDALS := {"nd_many": ["Good Morning To You", "Forty people. And not ONE of them said good morning back.", "Wake up forty people who've nodded off in the street."],
	"nd_shift": ["The Early Shift", "I saw nine o'clock. From the WRONG SIDE.", "Get to breakfast on one of Wanda's early shifts."]}
const FACTS := ["You can't catch up on sleep. It's got a head start, and it isn't CARRYING anything.", "A nap's twenty minutes. Any longer and it's a LIFESTYLE.", "Coffee was found by a goat. It ate the berries and it wouldn't go to BED. I've never met a goat I didn't respect.",
	["@Wanda", "Decaf's still got some caffeine in it, Wanda. A bit. It's like a haunted house with ONE ghost."], ["morning", "People walk in their sleep. Nobody ever says where they were trying to GO."]]
## What's different about it, in turn. The first one's only people.
const KINDS := ["", "conga", "big", "", "joggers"]
const WHY := ["Somebody's been at the Goodnight Joe.", "The Goodnight Joe's in the wrong pot AGAIN.", "They've had the biscuit AND the Goodnight Joe.", "Somebody read the town the minutes of the last meeting.", "WPUD's played the whale song. ALL of it."]
const FIRST := 150.0 # seconds from closing the case till the first
const QUIET := 25.0 # this long with nobody woken up, and they all come to him
const LIMIT := 210.0

static var on := {} # the one that's going on. It isn't saved: they've all gone home by the time he's back


static func box() -> Dictionary: return Extras.box("nodoff")
static func num(k: String) -> int: return int(box().get(k, 0))
static func ready() -> bool: return G.hero == "Norb" and G.special == "" and int(G.cases.get("decaf", 0)) == -1


static func medal(id: String) -> bool: return num("woken") >= 40 if id == "nd_many" else num("shifts") > 0


static func left() -> Array:
	return [["Woken up", num("woken"), 40, "They nod off in the street, now and then. Wanda's got an early shift too.", "It takes a while before anybody nods off."]]


static func free_(g: Game) -> bool:
	return ready() and g.place.key == "pudding" and g.place.inside < 0 and g.story.cases_open() and Dreams.on == "" and Trouble.ev.is_empty() and g.guards.is_empty() \
		and not g.story.parting and not ["tick", "horde", "no_cases", "aside", "slow", "hints"].any(func(k: String) -> bool: return g.story.now.has(k)) and g.ui.toasts.get_child_count() == 0


static func tick(g: Game, _dt: float) -> void:
	if not on.is_empty() or g.robot or not ready(): return
	if not box().has("next") or float(box().next) > G.seconds + 4000.0: box()["next"] = G.seconds + FIRST # or the clock's been started over
	if G.seconds >= float(box().next) and free_(g) and not Pace.hush(g.story): start(g)


## Half a street of them, and enough coffee.
static func start(g: Game) -> void:
	var s := g.story
	var n := Decaf.Night.new(g)
	n.cap = 8
	n.cups = 8
	n.short = true
	var nth := num("times")
	on = {"n": n, "s": s, "was": s.now, "at": g.place, "all": 0, "up": 0, "kind": KINDS[nth % KINDS.size()]}
	var now: Dictionary = s.now.duplicate()
	now.merge({"among": true, "tick": _go.bind(g), "horde": func(id: String) -> void: n.shove(id), "slow": func() -> float: return n.drag(),
		"hints": func() -> String: return "%s coffee     %s shove     %s run" % [Controls.key("lecture"), Controls.key("use"), Controls.key("run")]}, true)
	s.now = now
	n.fell = _nodded.bind(g)
	var many := mini(5 + nth, 12)
	for i in many:
		var at := n._somewhere(g.norb.position, 7.0 + i * 0.5, 13.0 + i)
		if at != Vector3.INF: n.spawn(at)
	if on.kind != "": n.bring(on.kind)
	on["all"] = n.list.size()
	if n.list.is_empty(): return over(g)
	n.hud.many = on.all
	var pots := range(Decaf.POTS.size())
	pots.sort_custom(func(a: int, b: int) -> bool: return _far(g, a) < _far(g, b))
	for i: int in pots.slice(0, 3): # the nearest three, for as long as it lasts
		if not g.place.things.has("dc_pot%d" % i): g.place.put("dc_pot", Decaf.POTS[i][0], Decaf.POTS[i][1], 0, {}, Places.u("dc_pot%d" % i, "Hot coffee", "", {"reach": 1.5}))
	g.place._mark_paths()
	Sound.play("alert", -8.0)
	Sound.music("decaf")
	g.bark("They've gone. They're all ASLEEP. Standing UP." if nth == 0 else Fresh.of(["Not AGAIN.", "They're leaning. I can see them LEANING.", "I've got a thermos for this."]))
	g.ui.toast("Half the street's nodded off", "%s %s throws coffee, in the face. Or walk away. They'll be all right." % [WHY[nth % WHY.size()], Controls.key("lecture")], Color("ffb070"))
	box()["times"] = nth + 1


static func _far(g: Game, i: int) -> float: return Vector2(Decaf.POTS[i][0] - g.norb.position.x, Decaf.POTS[i][1] - g.norb.position.z).length()


static func _go(dt: float, g: Game) -> void:
	if on.is_empty(): return
	var n: Decaf.Night = on.n
	if g.place != on.at: return over(g)
	n.tick(dt)
	if on.is_empty() or n.over: return
	var asleep := n.list.filter(func(q: Dictionary) -> bool: return q.state != "up")
	if asleep.is_empty(): return _won(g)
	if n.woken != int(on.up):
		on.up = n.woken
		on["since"] = n.gone
	if asleep.size() <= 2 or n.gone - float(on.get("since", 0.0)) > QUIET: # so he needn't go looking for the last of them, or for any who've wandered off
		for q: Dictionary in asleep: q.sure = 4.0
	var near := asleep.any(func(q: Dictionary) -> bool: return q.p.position.distance_to(g.norb.position) < 45.0)
	if n.gone > LIMIT or not near:
		Astir.note("Half the street nodded off standing up. The sun got in their eyes, and they went home. Nobody's mentioned it.")
		g.bark("They'll wake up by themselves. PROBABLY." if not near else "The sun's got them. I softened them UP for it.")
		over(g)


static func _won(g: Game) -> void:
	var n: Decaf.Night = on.n
	var first := num("times") == 1
	var pay := 2 + mini(3, n.woken / 4)
	G.points += pay
	G.nerve = minf(1.0, G.nerve + 0.15)
	Astir.nudge("Wanda", 1)
	over(g)
	Sound.play("win")
	g.ui.toast("Everybody's up", "%d Good Boy Points. Nobody said thank you. One of them said \"Mom\"." % pay, UI.GREEN)
	if first: g.ui.toast("Wanda could use somebody like that", "She's got an early shift going, at the Greasy Comet. Four in the morning till nine.", UI.AMBER)


## Puts it all back as it was. The street, the story, the button.
static func over(g: Game) -> void:
	if on.is_empty(): return
	var was := on
	on = {}
	var n: Decaf.Night = was.n
	box()["woken"] = num("woken") + n.woken
	box()["next"] = G.seconds + randf_range(1300.0, 2100.0)
	n.stop()
	if is_instance_valid(was.at):
		for i in Decaf.POTS.size(): was.at.remove("dc_pot%d" % i)
	var s: Story = was.s
	if s.now.has("among"): s.now = was.was # unless the story's gone on without them
	if g.playing and g.place == was.at: Sound.music(g.tune())


## They got him. It's not the end of the world. It's a nap.
static func _nodded(g: Game) -> void:
	on.n.over = true
	g.lock()
	g.norb.pose = "lie"
	Sound.play("sleep")
	await g.wait(0.9)
	await g.ui.fade(1.0, 0.6)
	over(g)
	if not g.robot: await g.ui.title("YOU NODDED OFF", "Somebody Put A Coat On You. It Was Your Coat.", 1.8)
	g.norb.position = g.place.nearest_free(g.place.spots.porch)
	g.place.enter(g.norb.position)
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)
	g.norb.pose = "stand"
	Astir.note("You fell asleep in the street, with six people leaning on you. Mrs. Hendershot says you looked peaceful.")
	g.loose()
	await g.ui.fade(0.0, 0.6)
	g.bark("I wasn't asleep. I was UNDERCOVER.")


static func people(_p: Place) -> void:
	if not on.is_empty() and Game.me.place != on.at: over(Game.me)


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("dc_pot") or on.is_empty(): return false
	on.n.fill(id)
	return true


# ================================================================ the early shift

static func chat(s: Story, who: String) -> Array:
	if who != "Wanda" or not ready() or num("times") == 0 or not on.is_empty() or not s.cases_open(): return []
	return [["About that early shift", func() -> void: await _ask(s)]]


static func _ask(s: Story) -> void:
	var best := num("best")
	await s.g.talk([["Wanda", "Four till nine, sugar. The whole town's in my window, and not one of them's got their eyes open."], ["Norb", "What does it PAY?"], ["Wanda", "Pie. And you did %d last time." % best if best > 0 else "Pie, hon. And points, if your mother asks me how you did."]])
	var rows: Array = Decaf.HARD.map(func(q: Array) -> String: return q[0])
	var i := await s.g.ask(rows + ["\"I'll be ASLEEP at four.\""])
	s.g.hush()
	if i >= rows.size(): return
	box()["hard"] = i
	G.flags.erase("nd_done")
	await s.g.ui.fade(1.0, 0.5)
	await s.go_aside("nd_shift")


static func steps(s: Story) -> Array: return Decaf.new(s).shift_steps()


## How a shift went. He's paid for getting further than he has before, so there's nothing to be had by doing it badly forty times.
static func shift_over(score: int, won: bool, woken: int) -> int:
	var was := num("rank")
	var now := Morning.Check.rank(score) + 1
	var pay := maxi(0, now - was) * 4 + (6 if won and num("shifts") == 0 else 0)
	box()["rank"] = maxi(was, now)
	box()["best"] = maxi(num("best"), score)
	box()["woken"] = num("woken") + woken
	if won: box()["shifts"] = num("shifts") + 1
	G.points += pay
	return pay


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	G.cases["decaf"] = -1
	for i in KINDS.size() + 1:
		if G.place != "pudding": await g.go("pudding", "square")
		g.ui.fade(0.0, 0.0)
		s.people("pudding")
		while g.busy > 0: await g.get_tree().process_frame
		var was: Dictionary = s.now
		var things: Array = g.place.things.keys().filter(func(k: String) -> bool: return not k.begins_with("@"))
		start(g)
		if on.is_empty():
			push_error("ROBOT FAILED nobody nodded off")
			continue
		var n: Decaf.Night = on.n
		if i == KINDS.size(): # and one where he leaves them to it
			await g.go("basement", "room")
		else:
			var t := 0
			while not on.is_empty() and t < 5000:
				t += 1
				if g.busy == 0 and not n.list.is_empty() and g.route.is_empty(): g.route = g.place.path(g.norb.position, n.list[0].p.position)
				await g.get_tree().process_frame
			print("NODDED OFF %d %s: %d woken in %d s" % [i, KINDS[i], n.woken, n.gone])
			if n.woken < 4: push_error("ROBOT FAILED they wouldn't wake up: %s" % KINDS[i])
			for k: String in g.place.things: # his own things. The town puts out signs and trucks as it likes
				if k not in things and (k.begins_with("dc_") or k.begins_with("nd_")): push_error("ROBOT FAILED still there: " + k)
			if s.now != was: push_error("ROBOT FAILED the story isn't back where it was")
		if not on.is_empty() or s.now.has("among"): push_error("ROBOT FAILED it never ended")
	await g.go("pudding", "square")
	var back: String = s.now.id
	box()["hard"] = 0
	G.flags.erase("nd_done")
	await s.go_aside("nd_shift")
	while s.now.id != back or s._busy_enter: await g.get_tree().process_frame
	if num("shifts") != 1 or not medal("nd_shift"): push_error("ROBOT FAILED the early shift didn't count")
	if g.place.things.has("dc_pot0"): push_error("ROBOT FAILED the coffee's still out")
	G.flags.erase("nd_done") # and once more, but he's had enough
	await s.go_aside("nd_shift")
	for i in 30: await g.get_tree().process_frame
	if s.now.id == "nd_shift": await s.now.leave[1].call()
	for i in 900:
		if s.now.id == back and not s._busy_enter: break
		await g.get_tree().process_frame
	if s.now.id != back or num("shifts") != 1 or g.place.things.has("dc_pot0"): push_error("ROBOT FAILED he can't walk out of the early shift")
