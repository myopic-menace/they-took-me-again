class_name Left
extends RefCounted
## What's left to find, for the pause menu. Everything the game counts, how much of it he's got, and a push toward the next
## bit. No spoilers: a thing he hasn't come across yet only says where to start looking, not what it is.
## A file in extras/ adds its own lines with `static func left() -> Array`. Each is [what it's called, how many he's got, out of how many, what to say about it, where to start if he's got none].

const FACTS := ["A list's never finished. Somebody just runs out of PAPER.", "A hundred percent of anything's suspicious. Ninety eight, I'd BELIEVE.",
	"There's a word for the last sock in the drawer. The word's EVIDENCE.", "Stamp collecting has a Latin name. So does everything they'd rather you didn't look into.",
	"You always find it in the last place you look. So I look there FIRST."]


## Everything there is to count.
static func all() -> Array:
	var s: Story = Game.me.story
	var tales := 0
	var told := 0
	for k: String in Neighbors.TALES:
		tales += Neighbors.TALES[k].parts.size()
		told += mini(Neighbors.at(k), Neighbors.TALES[k].parts.size())
	var badges := 0
	var missions := Cases.LIST.map(func(c: Dictionary) -> String: return Cases.mission(c.id).get_slice("_", 0)).filter(func(k: String) -> bool: return k != "")
	for k: String in missions: badges += Badges.of(k).size()
	var l := [
		["Town cases", Cases.closed(), Cases.LIST.size(), _case(), "Somebody in town always wants something looked into."],
		["Small crimes", mini(Petty.solved(), 30), 30, "There's always another one in the Sheriff's drawer.", "The Sheriff's got a drawer he doesn't like opening."],
		["Merit badges", Badges.total(), badges, _badge(missions), "Close a case that turns into a mission. Then look at its page in The Files."],
		["Hats", Loot.hats_found(), Loot.HATS.size(), "They're in drawers, in prizes, and once in a while on somebody else.", "Look in things. ANY things."],
		["Finds", G.finds.size(), Loot.FINDS.size(), "A drawer that's been empty for a while isn't always empty.", "Other people's drawers. Nobody's looking."],
		["Medals", Medals.won(), Medals.LIST.size(), _medal(), "He awards them to himself. Do ANYTHING."],
		["Front pages", _posts(), Post.LIST.size(), "Every case that's closed makes the paper. Read it at the newsbox.", "The Pudding Post. There's a box of them on Main."],
		["Calendar pages", (G.daily.get("pages", []) as Array).size(), Daily.PAGES.size(), "One a day, on the basement wall, by the radio.", "There's a calendar on the basement wall."],
		["Dreams", Dreams.dreamed(), Dreams.LIST.size(), "They only come to him in his own bed.", "He hasn't been sleeping. Try the bed."],
		["The night sky", NightSky.drawn() + NightSky.spotted(), NightSky.SHAPES.size() + NightSky.PASSING.size(), "Some of it's stars, and some of it's only passing. Wait for it.", "There's a telescope. It only works in the dark."],
		["Odd things, seen", Life.odd_count(), Life.ODD.size(), "Stand about. Something'll happen.", "Stand about outdoors for a while, and keep his eyes open."],
		["Stakeouts", Stakeout.done(), Stakeout.LIST.size(), "Look for a lawn chair with nobody in it.", "Somebody's left a lawn chair out."],
		["Things on walls", Prints.found(), Prints.LIST.size(), "Posters, ads, magazines. Even in places he only goes once.", "Read what's on a wall."],
		["Notices", Notices.settled(), Notices.LIST.size(), "People answer each other. Come back later.", "Two people in town are arguing, by notice."],
		["Radio stations", OnAir.found(), OnAir.STATIONS.size(), "Turn the dial slowly. Some of them are thin.", "There's a radio in the basement."],
		["Experiments", Study.learned(), Study.LIST.size(), "There's a mat on the lawn. It says WELCOME.", "It turns up on the lawn, later on."],
		["Neighbors' stories", told, tales, _tale(), "Stop and say hello to people. Then do it again another time."],
		["What the town built", Town.ASKS.filter(func(a: Dictionary) -> bool: return int(Town.box().get(a.id, 0)) >= 2).size(), Town.ASKS.size(), "Somebody'll ask him what he thinks. Give them time to build it.", "Sooner or later, somebody will ask him what he thinks."],
		["Snack recipes", Snacks.made(), Snacks.RECIPES.size(), "Three things in a bowl. The table's got clues.", "There's a table in the basement with a bowl on it."],
		["Things for the lair", Lair.THINGS.filter(func(q: Array) -> bool: return Lair.has(q[0])).size(), Lair.THINGS.size(), "Some are bought, some are on the curb, and some are from guests.", "People leave good furniture on the curb."],
		["Trading cards", Mint.found(), Mint.CARDS.size(), "They come in packs. The packs come in shops.", "The Gulp 'n' Go sells something by the register."],
		["Katana tapes", Blade.done(), Blade.TAPES.size(), "Doug's got more to say. He always has.", "There's a tape that came in the mail."],
		["Debates won", mini(Debate.beaten(), Debate.PEOPLE.size()), Debate.PEOPLE.size(), "Talk to somebody he hasn't corrected yet.", "Somebody in town is wrong. Talk to them."],
		["Forum ranks", Forum.rank(), Forum.RANKS.size() - 1, "Post. Be right. Be nodded at.", "There's a forum on the computer."],
		["Everbrim raids", Realm.downs().values().reduce(func(n: int, v: Variant) -> int: return n + mini(int(v), 2), 0), Realm.RAIDS.size() * 2, "Each one counts twice: once plain, and once heroic.", "It's in his bookmarks, on the Web."],
		["Private messages", Letters.WHO.keys().reduce(func(n: int, w: String) -> int: return n + Letters.said(w).size(), 0), Letters.WHO.size() * 4, "They write again if he writes back. Give them time.", "On the forum, people write to people with a rank."],
		["Everbrim errands", Errands.found(), Errands.ALL.size() * 3, "Each one can end three ways. One of them's on purpose.", "It's in Everbrim, between the raids."],
		["Gadgets", Workshop.ORDER.filter(func(k: String) -> bool: return Workshop.at("made_" + k) > 0).size(), Workshop.ORDER.size(), "The notebook's on Dad's workbench. The parts are in drawers.", "There's a notebook on Dad's workbench."],
		["Houses looked round", Homes.cards(), Homes.ORDER.size(), "There's a street full of people who are out.", "Somebody needs a house watched. It isn't his."],
		["Workbench orders", WsOrders.given(), WsOrders.ORDERS.size(), "There's a spike on Dad's workbench, with slips on it.", "Build something. Word gets round."],
		["Odd jobs", OddJobs.done(), OddJobs.JOBS.size(), "His card is up outside the Gulp 'n' Go. There are three slips at a time.", "He has not got a job. He has got a card."],
		["Motions carried", WsVote.carried(), WsVote.MOTIONS.size(), "There is a box in Meeting Room B, by the wall. It says A.O.B.", "Somebody has been in a meeting since 1978. They would like to go home first."],
		["Letters delivered", WsPost.got(), WsPost.LETTERS.size(), "There's a sack of them in the balloon. Mind the chimneys.", "Somebody's been writing to the whole town, and never had a stamp."],
		["The Mime's act", WsMime.got(), WsMime.ACTS.size(), "He's got twenty four of them. He does six at a time.", "Somebody up on the roofs has nobody to talk to."],
		["B.'s cases", WsBarb.done(), WsBarb.FILES.size(), "Look for pink wool. Then ask whoever was there.", "Somebody left a box behind the falls. It's older than he is."],
		["The Ball", mini(WsPack.at("ball"), 6), 6, "There's an empty chair behind the hedge. It's a stump.", "Something's been missing since 1994. Only some of the town knows."],
		["Units won", WsLots.won(), WsLots.LOTS.size(), "Watch how the others are standing. It says when they'll stop.", "The storage place sells what nobody comes back for."],
		["Watch reports", Homes.at("report"), HmReports.REPORTS.size(), "There's a log at Number 7, and it isn't always up to date.", "It starts once he's been in every house on one street."],
		["House keys", HmSits.good(), Homes.ORDER.size(), "Two stars or more, and it counts. The rack's at Number 7.", "Get to know the neighbors. All of them."],
		["Odd evenings", HmEvenings.seen(), HmEvenings.total(), "Mind a house he's already minded well. It won't be the same evening.", "It starts with six keys on a rack."],
		["Night work stars", Nights.ORDER.reduce(func(n: int, k: String) -> int: return n + Nights.stars(k), 0), Nights.ORDER.size() * 3, "A shift can be worked again, any night.", "There's a board by the lake with cards on it."],
		["Strange nights", Nights.twists(), Nights.all_twists(), "Go back to a job he's done before. It won't be the same night.", "Nobody works the same shift twice. Try it."]]
	if int(G.cases.get("ch9", 0)) < 0 or not (G.choices.get("endings", []) as Array).is_empty():
		l.insert(1, ["Endings", (G.choices.get("endings", []) as Array).size(), Live.ENDINGS.size(), "Chapter nine can be played again, from The Files.", ""])
	l.append(["Long Sit house rules", Knocks.RULES.keys().filter(func(k: String) -> bool: return Endless.best_of(k) >= 5).size(), Knocks.RULES.size(), "Five days counts. It's on the title screen, under More to play.", "There's another game, under More to play. It's mostly sitting."])
	l.append(["Snack stand stars", SnackStand.all_stars(), SnackStand.SHIFTS.size() * 3, "It opens whenever he does. Three stars a shift.", "He's got snacks. All he needs is customers."])
	l.append(["The weekend pass", int(ConCon.box().get("wins", 0)), ConCon.LADDER.size(), "Deb's still got the hall. Somebody in it wants a rematch.", "Kiran goes away some weekends. Ask him where."])
	l.append(["Autographs", (ConCon.box().get("book", []) as Array).size(), ConBook.PAGES.size(), "Everybody at ConCon wants something first.", "Somebody at the convention's got a pen."])
	l.append(["Swapped for, and kept", SwapMeet.shelf().size(), 20, "There's a different lot in that field every Saturday.", "There's a field where nothing costs money. Bring a spoon."])
	l.append(["Tiny things, on the layout", LittleTown.bits(), LittleTown.BITS.size(), "Get good at the jobs there, and more of it gets built.", "There's a town that's a good deal smaller than this one."])
	if Plus.on(): l.append(["Not how he remembers", mini(int(G.extra.plus.get("mixed", 0)), Plus.MIXED.size()), Plus.MIXED.size(), "Some of the cases have changed. Close them again.", "Close the cases he remembers. Some of them have changed."])
	for f: GDScript in Extras.having("left"): l += f.call("left")
	for q: Array in l: q[1] = clampi(int(q[1]), 0, int(q[2]))
	return l


static func _posts() -> int:
	return Post.LIST.keys().filter(func(k: String) -> bool: return G.looked.has("post_" + k)).size()


static func _case() -> String:
	var open_ := Cases.LIST.filter(func(c: Dictionary) -> bool: return Cases.is_open(c.id) and int(G.cases.get(c.id, 0)) >= 0)
	return "\"%s\" is still open. It's in The Files." % open_[0].title if not open_.is_empty() else "Nothing's open now. More turns up as the story goes on."


static func _badge(missions: Array) -> String:
	for c: Dictionary in Cases.LIST:
		var k := Cases.mission(c.id).get_slice("_", 0)
		if k not in missions or int(G.cases.get(c.id, 0)) >= 0: continue
		for b: String in Badges.of(k):
			if not Badges.won(k).has(b): return "\"%s\": %s" % [c.title, Badges.LIST[b][1]]
	return "One for every way of doing a mission well."


static func _medal() -> String:
	var l := Medals.LIST.keys().filter(func(k: String) -> bool: return not G.looked.has("medal_" + k))
	if l.is_empty(): return "All of them."
	l = l.filter(func(k: String) -> bool: return not Medals.early(k))
	return "One he hasn't got: \"%s\"" % Medals.LIST[l[int(G.seconds / 60.0) % l.size()]][2] if not l.is_empty() else "The rest come later on."


static func _tale() -> String:
	for k: String in Neighbors.TALES:
		if Neighbors.at(k) > 0 and not Neighbors.over(k): return "Somebody he's been listening to hasn't finished. Say hello again."
	return "There's somebody who hasn't started yet. Say hello to everyone."


## All of it, out of a hundred. Every kind of thing counts the same. It's only a hundred when it's ALL of it.
static func percent(l: Array) -> int:
	var k := 0.0
	for q: Array in l: k += float(q[1]) / float(q[2])
	return mini(100, floori(k / l.size() * 100.0 + 0.0001))


# ================================================================ the page

class Page extends Mini:
	var at_ := 0
	var list: Array = []
	var share := 0
	var more := 0 # how many kinds of thing he's no idea about, past the few that are on the page
	var back := Callable()
	const SOON := 6

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func begin() -> void:
		back = o.get("back", Callable())
		var l := Left.all()
		share = Left.percent(l)
		var none := l.filter(func(q: Array) -> bool: return q[1] == 0)
		list = l.filter(func(q: Array) -> bool: return q[1] > 0) + none.slice(0, SOON)
		more = maxi(0, none.size() - SOON)

	func auto() -> void:
		end()

	## Two columns of these to a page. Any more, and nobody could read it from a couch.
	const HALF := 13
	const TALL := 27.5

	func pages() -> int: return ceili(list.size() / float(HALF * 2))
	func page() -> int: return at_ / (HALF * 2)

	func half() -> int: return HALF if pages() > 1 else maxi(7, ceili(list.size() / 2.0))

	func cell(i: int) -> Rect2:
		var k := i % (HALF * 2)
		return Rect2(area.position + Vector2(24 + (k / half()) * 421, 60 + (k % half()) * TALL), Vector2(411, TALL - 1.5))

	func _input(e: InputEvent) -> void:
		if ended or get_index() != get_parent().get_child_count() - 1: return
		var n := list.size()
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_up"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_right"): at_ = mini(at_ + half(), n - 1) if at_ / half() < (n - 1) / half() else at_ % half() # round to the front again
		elif e.is_action_pressed("g_left"): at_ = at_ - half() if at_ >= half() else mini(at_ + (n - 1) / half() * half(), n - 1)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			Sound.play("pick", -10.0)
			if back.is_valid():
				ended = true
				back.call()
			else: end()
			return
		elif e is InputEventMouseMotion:
			for i in range(page() * HALF * 2, mini(n, (page() + 1) * HALF * 2)):
				if cell(i).has_point(mouse_at(e)): at_ = i
			return
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -14.0)

	func _draw() -> void:
		corner = false # there's something there already
		frame("WHAT'S LEFT TO FIND", "%s: close" % Controls.key("back"))
		var words := "%d%% of everything" % share
		text(Vector2(area.end.x - 24 - Kit.bold.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x, area.position.y + 39), words, 26, UI.AMBER, Kit.bold)
		var px_ := 18
		if pages() > 1: middle(Vector2(area.get_center().x, area.position.y + 38), "%s  %d of %d  %s" % [Controls.key("left"), page() + 1, pages(), Controls.key("right")], 20, UI.DIM, Kit.ui)
		for i in range(page() * HALF * 2, mini(list.size(), (page() + 1) * HALF * 2)):
			var q: Array = list[i]
			var r := cell(i)
			var full: bool = q[1] >= q[2]
			var new: bool = q[1] == 0
			if i == at_:
				draw_rect(r, Color("24352d"))
				draw_rect(r, UI.GREEN, false, 1.5)
			text(r.position + Vector2(8, TALL / 2 + 5.5), "?  ?  ?" if new else q[0], px_, UI.DIM if new else UI.AMBER if full else UI.TEXT, Kit.bold)
			var b := Rect2(r.position + Vector2(206, TALL / 2 - 5), Vector2(118, 10))
			draw_rect(b, Color("2a2e34"))
			draw_rect(Rect2(b.position, Vector2(b.size.x * q[1] / float(q[2]), b.size.y)), UI.AMBER if full else UI.GREEN)
			var n := "" if new else "%d of %d" % [q[1], q[2]]
			text(Vector2(r.end.x - 8 - Kit.ui.get_string_size(n, HORIZONTAL_ALIGNMENT_LEFT, -1, px_ - 1).x, r.position.y + TALL / 2 + 5.5), n, px_ - 1, UI.DIM if not full else UI.AMBER)
		if more > 0: middle(Vector2(area.get_center().x, area.end.y - 90), "And %d more kind%s of thing he hasn't even heard of." % [more, "" if more == 1 else "s"], 17, UI.DIM, Kit.ui)
		var q: Array = list[at_]
		var say: String = q[4] if q[1] == 0 else "That's all of them. ALL of them. He'd like somebody to say something." if q[1] >= q[2] else q[3]
		var px := 23
		while px > 16 and Kit.hand.get_string_size(say, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > area.size.x - 60: px -= 1
		middle(Vector2(area.get_center().x, area.end.y - 54), say, px, UI.TEXT, Kit.hand)


# ================================================================ the robot

## For tests/minis.tscn: --only=left:page
static func play(_w: String) -> Mini:
	return Page.new()


## With nothing, with everything there is to have in a save like this one, and one step at a time in between.
static func robot(g: Game) -> void:
	var l := all()
	if l.size() < 20 or l.any(func(q: Array) -> bool: return int(q[2]) <= 0 or str(q[3]) == "" or str(q[4]) == "" and q[1] == 0): push_error("ROBOT FAILED a line that says nothing: %s" % [l])
	var was := percent(l)
	for c: Dictionary in Cases.LIST: G.cases[c.id] = -1
	for k: String in Medals.LIST: G.looked["medal_" + k] = 1
	for h: Array in Loot.HATS: G.owned.append(h[0])
	l = all()
	if percent(l) <= was: push_error("ROBOT FAILED it doesn't add up")
	for q: Array in l:
		if q[0] in ["Town cases", "Medals", "Hats"] and q[1] != q[2]: push_error("ROBOT FAILED not all of them: %s" % [q])
	var m := Page.new()
	m.set_deferred("size", Vector2(1280, 800))
	for q: Array in l:
		for words: String in [q[3], q[4]]:
			if Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x > 820: push_error("ROBOT FAILED too long: " + words)
	m.free()
	await g.play(Page.new())
	print("%d things to count, %d%% to %d%%" % [l.size(), was, percent(l)])
