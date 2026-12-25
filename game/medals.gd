class_name Medals
## Medals he's awarded himself. Nobody else was going to. Each is [name, what it's for, a hint while it's still a secret].

## These would say what's going to happen, so they're quiet until he's been there: at the end of the story, or once there's
## been an ending to chapter nine.
const HUSH := ["taken", "mom", "zib", "party", "mayor", "grad", "cn_happy", "cn_sit", "fo_top", "fo_hundred", "endings", "np_twice", "np_hunch", "np_mixed", "np_other", "ry_map", "tookme"]


static func early(k: String) -> bool:
	if k == "endings": return (G.choices.get("endings", []) as Array).is_empty()
	return k in HUSH and not Game.me.story.at_least("after")


static func hint(k: String) -> String: return "Something I haven't gotten to yet." if early(k) else LIST[k][2]


const OWN_LIST := {
	"first": ["The Order Of The Outdoors", "For going outside. On PURPOSE.", "Leave the basement."],
	"case1": ["Detective, Third Class", "For closing a case. There were witnesses.", "Close a town case."],
	"case10": ["Detective, Second Class", "Ten cases. The Sheriff's closed none. I've checked.", "Close ten."],
	"case25": ["Detective, First Class", "Twenty five. I've had to buy more STRING.", "Close twenty five."],
	"case50": ["The Golden Trilby", "Fifty. There aren't any classes above First. I've MADE one.", "Close fifty."],
	"taken": ["The Purple Lanyard", "Wounded in the line of duty. By a HUG.", "Get abducted."],
	"moon": ["One Small Sandal", "For walking on the Moon in socks.", "Go somewhere with no weather."],
	"end": ["Savior Of Ohio", "And the rest of it. But mostly Ohio.", "Finish the story."],
	"tenders": ["The Crumbed Cross", "For eating a tender off the ground. With dignity.", "Eat something you found."],
	"hats5": ["Brim Bronze", "Five hats. One head. It's a START.", "Find five hats."],
	"hats15": ["Brim Silver", "Fifteen. I've had to number them.", "Find fifteen."],
	"hats25": ["Brim Gold", "Twenty five. Mom's lost the use of a closet.", "Find twenty five."],
	"hatsall": ["The Last Hatter", "Every hat there is. I can feel my NECK.", "Find every one."],
	"finds": ["Friend Of Drawers", "Forty different things, out of other people's drawers. I've put none back.", "Rummage."],
	"chores": ["The Good Boy Star", "Five chores. She put it on the FRIDGE.", "Help Mom."],
	"odd": ["Eyewitness", "Ten odd things. I saw them. Nobody asked. I'll TELL them.", "Keep your eyes open."],
	"dreams": ["The Horizontal Heart", "For valor, while asleep.", "Dream every dream."],
	"stars": ["Astronomer Royal", "Ten constellations. Eight of them are food or furniture.", "Name the whole sky."],
	"passing": ["Air Traffic Control", "Everything that goes by. Even the toast.", "Write down everything that passes over."],
	"brim": ["Doctor Of Hats", "Ten out of ten. I've changed my LETTERHEAD.", "Ace the BrimWatch exam."],
	"flame": ["The Last Word", "I had it.", "Win the comments."],
	"popup": ["No, Thank You", "I closed twenty six offers, and bought nothing.", "Defeat Mattress Kingdom."],
	"pet": ["Proud Father", "He was a nugget. Now he's in FLORIDA.", "Raise a tender."],
	"chat": ["Social Butterfly", "Ten whole conversations. I typed ALL of them.", "Chat to people. Online. Where it's safe."],
	"radio": ["Golden Dial", "Ten stations. One of them was just breathing.", "Listen to everything."],
	"photos": ["The Blurred Lens", "Ten photographs. Two of them are of something.", "Use the camera."],
	"sneak": ["The Quiet Sandal", "Master of sneaking. You didn't even know I'd DONE it.", "Get very good at sneaking."],
	"explain": ["The Well, Actually", "For explaining, above and beyond, and after they'd LEFT.", "Get very good at explaining."],
	"sit": ["The Order Of The Chair", "For sitting. Under pressure.", "Get very good at sitting."],
	"stakeout": ["The Folding Chair", "Twelve people, watched doing nothing at all. I've got it in WRITING.", "Sit in every lawn chair."],
	"noblink": ["The Open Eye", "A whole stakeout without missing a second. The Sheriff can't say that. He can't say much. He was ASLEEP.", "Don't blink."],
	"notices": ["Neighborhood Observer", "Four arguments, read to the end. Nobody won. Everybody WON.", "Read what people leave out for each other. Then come back."],
	"grad": ["Turned Up", "Mr. Moss carved the stamp himself.", "Finish school."],
	"mayor": ["Kingmaker", "I made a mayor. He bites.", "Run for office."],
	"mom": ["Son Of The Champion", "She bowled a three hundred. She'd have done it SOONER, but I was five.", "Find out where she went."],
	"zib": ["Ambassador", "For seeing it from HIS basement.", "See the other side."],
	"party": ["The One About Tuesday", "I'm not saying ANYTHING.", "Find out what's happening on Tuesday."],
	"paper": ["Well Read", "Twenty magazines, posters and ads. I didn't buy ONE.", "Read what's on the walls."],
	"paperall": ["The Periodical Table", "All of it. Every wall in town. And two that weren't.", "Read everything."],
	"post": ["Man Of Letters", "Twenty front pages. I'm in all of them, if you know where to LOOK.", "Read the Pudding Post."],
	"people": ["The Family Album", "Fifteen people, photographed. None of them posed. One of them RAN.", "Point the camera at people."],
	"manna": ["Manna", "Twenty nuggets, out of the sky, by mouth. I've been in TRAINING.", "Look up. Every time. One day it'll pay off."],
	"fog": ["It Was A Gnome", "Three strangers in the fog. None of them was anybody.", "Go for a walk in the fog. All three times."],
	"study": ["Frequent Flyer", "Ten stamps. The snack was a CRACKER.", "Fill in the card."],
	"daily": ["Employee Of The Day", "Seven pages. I tore them off MYSELF.", "Solve seven days of the calendar."],
	"dailyone": ["The Calendar Year (Abridged)", "Twenty pages, first guess. The calendar's afraid of ME now.", "Solve twenty days of the calendar, first try."],
	"ways": ["A Man Of Many Methods", "Ten cases closed MY way. There isn't a manual. I'd BE the manual.", "Close ten cases your own way."],
	"petty": ["The Petty Cross", "Ten small crimes. Somebody had to CARE.", "The Sheriff's got a drawer."],
	"streak": ["Never Wrong", "Five in a row, first try. I've told everyone. I've told STEVE.", "Name the right name, first time, five times running."],
	"medal": ["The Medal Medal", "For having every other medal. It's a picture of the other medals.", "Get the rest."],
}

static var _all_list: Dictionary = {}
## All of them, with the ones from extras/.
static var LIST: Dictionary:
	get:
		if _all_list.is_empty(): _all_list = OWN_LIST.merged(Extras.table("MEDALS"))
		return _all_list



static func closed() -> int:
	return Cases.closed()


static func count(start: String) -> int:
	return G.looked.keys().filter(func(k: String) -> bool: return k.begins_with(start)).size()


static func earned(id: String) -> bool:
	var s: Story = Game.me.story
	match id:
		"first": return G.did("daylight")
		"case1": return closed() >= 1
		"case10": return closed() >= 10
		"case25": return closed() >= 25
		"case50": return closed() >= 50
		"taken": return G.chapter >= 2
		"moon": return G.did("moon_left") or s.at_least("after")
		"end": return s.at_least("after")
		"tenders": return G.looked.has("ate")
		"hats5": return Loot.hats_found() >= 5
		"hats15": return Loot.hats_found() >= 15
		"hats25": return Loot.hats_found() >= 25
		"hatsall": return Loot.hats_found() >= Loot.HATS.size()
		"finds": return G.finds.size() >= 40
		"chores": return Chores.LIST.filter(func(c: Dictionary) -> bool: return int(G.cases.get(c.id, 0)) < 0).size() >= 5
		"odd": return Life.odd_count() >= 10
		"dreams": return Dreams.dreamed() >= Dreams.LIST.size()
		"stars": return NightSky.drawn() >= NightSky.SHAPES.size()
		"passing": return NightSky.spotted() >= NightSky.PASSING.size()
		"brim": return int(G.looked.get("brimbest", 0)) >= 10
		"flame": return int(G.looked.get("flamebest", 0)) >= 24
		"popup": return int(G.looked.get("popbest", 0)) >= 26
		"pet": return Net.age() == "retired"
		"chat": return count("im_") >= 10
		"radio": return count("st_") >= 10
		"paper": return Prints.found() >= 20
		"paperall": return Prints.found() >= Prints.LIST.size()
		"post": return count("post_") >= 20
		"people": return count("shot_") >= 15
		"photos": return G.photos.size() >= 10
		"sneak", "explain", "sit": return Traits.level(id) >= Traits.TOP
		"stakeout": return Stakeout.done() >= Stakeout.LIST.size() - 1
		"noblink": return G.looked.has("so_perfect")
		"notices": return Notices.settled() >= Notices.LIST.size()
		"grad": return G.did("case_diploma")
		"mayor": return G.did("case_vote")
		"mom": return G.did("case_lane89")
		"zib": return G.did("case_human")
		"party": return G.did("case_bingo")
		"manna": return int(G.looked.get("manna", 0)) >= 20
		"fog": return count("wx_shape_") >= 3
		"study": return Study.learned() >= Study.LIST.size()
		"daily": return Daily.done() >= 7
		"dailyone": return int(G.daily.get("clean", 0)) >= 20
		"ways": return count("way_") >= 10
		"petty": return Petty.solved() >= 10
		"streak": return int(G.petty.get("best", 0)) >= 5
		"medal": return won() >= LIST.size() - 1
	return Extras.medal(id)


static func won() -> int:
	return LIST.keys().filter(func(k: String) -> bool: return G.looked.has("medal_" + k)).size()


## Hands out one, if there's one due. Called every few seconds, when nothing else is happening.
const APART := 45.0 # seconds between them
static var _at := -INF

static func give(g: Game) -> void:
	if not _first(g): _hand_out(g, LIST.keys().filter(_due))


static func _due(id: String) -> bool: return not G.looked.has("medal_" + id) and earned(id)


## What comes before any medal. True if there was something.
static func _first(g: Game) -> bool:
	if Settings.claus and "clausfedora" not in G.owned and G.did("daylight"):
		G.owned.append("clausfedora")
		Sound.play("win")
		g.ui.toast("New hat: The Claus", "It's in his coat. He doesn't know how it got there.", Color("ff8a7a"))
		return true
	return _recount(g)


static var _on := 0 # how far down the list he's got
static var _so_far: Array = []

## The same thing while he's out walking, a few of them to a frame: there are hundreds, and all of them at once is a hitch, every
## few seconds. True when he's been through them all.
static func some(g: Game) -> bool:
	if _on == 0:
		_so_far = []
		if _first(g): return true
	var l: Array = LIST.keys()
	var till := Time.get_ticks_usec() + 300
	while _on < l.size() and Time.get_ticks_usec() < till:
		if _due(l[_on]): _so_far.append(l[_on])
		_on += 1
	if _on < l.size(): return false
	_on = 0
	_hand_out(g, _so_far.filter(_due)) # it may be another save by now
	return true


static func _hand_out(g: Game, due: Array) -> void:
	if due.is_empty() or not g.robot and G.seconds >= _at and G.seconds - _at < APART: return # any more of them can wait, and come together
	_at = G.seconds
	if due.size() > 4: # a coat that's older than the medals are
		for k: String in due: G.looked["medal_" + k] = 1
		Sound.play("good")
		g.ui.toast("%d medals, self-awarded" % due.size(), "There's been a backlog. They're in his coat.", Color("ffd05a"))
		return
	if due.size() > 1:
		for k: String in due: G.looked["medal_" + k] = 1
		Sound.play("good")
		g.ui.toast("%d medals, self-awarded" % due.size(), ", ".join(due.map(func(k: String) -> String: return LIST[k][0])) + ". They're in the coat.", Color("ffd05a"))
		return
	for id: String in due:
		G.looked["medal_" + id] = 1
		Sound.play("good")
		g.ui.toast("Self-awarded: " + LIST[id][0], LIST[id][1], Color("ffd05a"))


## Up to 0.47.4, winning everything in one of the side games could hand out every medal in extras/ at once, earned or not.
## Once for each save: if that's what happened, the ones he hasn't earned go back. True if any did. The second time around
## he brings his old medals along, and there's no telling which those are, so they stay.
static func _recount(g: Game) -> bool:
	var b := Extras.box("medals")
	if b.has("counted"): return false
	b["counted"] = 1
	if Plus.on(): return false
	var not_his := Extras.table("MEDALS").keys().filter(func(k: String) -> bool: return G.looked.has("medal_" + k) and not earned(k))
	if not_his.size() < 20: return false
	for k: String in not_his: G.looked.erase("medal_" + k)
	Sound.play("paper")
	g.ui.toast("Medals: a recount", "%d of them weren't mine YET. It was a clerical error. I've spoken to the clerk. The clerk's ME." % not_his.size(), Color("ffd05a"))
	return true


static func icon(c: CanvasItem, at: Vector2, k: float, id: String, on: bool) -> void:
	var h := absi(id.hash())
	var rib := Color.from_hsv(fmod(h * 0.013, 1.0), 0.6, 0.75) if on else Color("33383c")
	var gold: Color = [Color("ffd05a"), Color("d8dce4"), Color("d08a4a")][h % 3] if on else Color("2a2e32")
	c.draw_colored_polygon([at + Vector2(-14, -30) * k, at + Vector2(-2, -30) * k, at + Vector2(6, -4) * k, at + Vector2(-6, -4) * k], rib)
	c.draw_colored_polygon([at + Vector2(14, -30) * k, at + Vector2(2, -30) * k, at + Vector2(-6, -4) * k, at + Vector2(6, -4) * k], rib.lightened(0.15))
	match h % 4:
		0: c.draw_circle(at + Vector2(0, 10) * k, 16 * k, gold)
		1:
			var p := PackedVector2Array()
			for i in 10: p.append(at + Vector2(0, 10) * k + Vector2.from_angle(-PI / 2 + i * TAU / 10) * (18.0 if i % 2 == 0 else 9.0) * k)
			c.draw_colored_polygon(p, gold)
		2: c.draw_colored_polygon([at + Vector2(0, -8) * k, at + Vector2(17, 10) * k, at + Vector2(0, 28) * k, at + Vector2(-17, 10) * k], gold)
		3: c.draw_colored_polygon([at + Vector2(-15, -4) * k, at + Vector2(15, -4) * k, at + Vector2(15, 12) * k, at + Vector2(0, 28) * k, at + Vector2(-15, 12) * k], gold)
	c.draw_circle(at + Vector2(0, 10) * k, 6 * k, gold.darkened(0.25))
