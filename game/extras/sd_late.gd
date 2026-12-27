class_name SdLate
extends RefCounted
## Sixteen Years Overdue. Somebody steps on his foot and runs, and there's a bookmark left. Ms. Quill has something for him, and he won't stand still
## for the library. So Norb has to catch him (chase.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_late"): quill (she's told him), got (he's been caught, and Norb has the book), lost, at.

const SIDE := {"id": "sd_late", "n": 1.55, "title": "Sixteen Years Overdue", "sticker": "print",
	"lead": "A teacher stepped on my foot and ran. All I did was say hello. With a library card.",
	"truth": "He had every page but the last one. Ms. Quill had the last one, and none of the others. They've both been stuck for sixteen years, two streets apart."}
const HIM := "Substitute Teacher"
const HER := "Ms. Quill"
const FIRST := Vector3(57.5, 0, 36.6)
const THEN := Vector3(180, 0, 68)
const GO := ["No running! ...That's for YOU! I'm on a break!", "Class dismissed!", "You're not on my list!"]
const NEAR := ["Eyes on your own paper!", "One at a time, please!", "There'll be a quiz on this!"]
const GONE := ["He went through a hedge. He said \"excuse me\" to it.", "Lost him. He'll be out of breath. I'm NEARLY out of breath.", "Gone. For a man in loafers, that's something."]
const SHOUTS := ["It's about the LIBRARY!", "Nobody's in TROUBLE!", "I've got an ENVELOPE!", "Sir! There's a hall pass for this!"]
const FACTS := ["The most overdue library book in the world was two hundred and eighty years late. They let him off. He'd died."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func out() -> bool: return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("quill") and not has("got")
static func day() -> bool: return G.hour >= 7.0 and G.hour < 21.0
static func can(p: Place) -> bool: return p.key == "pudding" and Streets.STAGE >= 1 and (not Pace.new_game() or G.chapter >= 3 or Cases.closed() >= 8 or Sides.at(SIDE.id) >= Sides.ON)


static func note() -> Dictionary:
	var p := Game.me.place
	if Chase.on(): return {"hint": "After him!", "at": "@" + HIM}
	if not has("quill"): return {"hint": "It's a library bookmark. Ms. Quill will know whose. She's at the library, on Maple Street.", "at": "@" + HER}
	if has("got"): return {"hint": "Take \"Death Takes The Stairs\" back to Ms. Quill, at the library. It's only sixteen years late.", "at": "@" + HER}
	return {"hint": "He's %s, out in the open. He'll run. So I'll have to run, too.%s" % [Chase.said(p, Chase.where(SIDE.id, THEN)) if p.key == "pudding" else "somewhere downtown", "" if day() else " (By day.)"], "at": "@" + HIM}


static func got() -> Array:
	var l: Array = ["A bookmark. \"DUE BACK: MARCH 3.\" It doesn't say of WHICH year."]
	if has("quill"): l.append("The book's \"Death Takes The Stairs\". She's torn up the fine. She's written to tell him so. She's called after him in the street.")
	if has("quill") and not has("got"): l.append("I've got an envelope for him. She says it isn't a bill. She won't say what it is.")
	if has("got"): l.append("It was page 312. It's the last page. He's been looking for it since the day he took the book out.")
	return l


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or not out() or not day():
		if p.key == "pudding" and Game.me != null and Game.me.busy == 0: Walks.let_go(p, HIM)
		return
	if Walks.taken.has(HIM) and p.folk.has(HIM): return
	var at := p.nearest_free(FIRST if Sides.at(SIDE.id) == Sides.WAITING else Chase.where(SIDE.id, Chase.rest_at(p, THEN)))
	Walks.take(p, HIM, at, 20.0)


static func tick(g: Game, _dt: float) -> void:
	if Chase.on() or g.place == null or g.place.key != "pudding" or not Sides.on(SIDE.id) or not out() or not g.place.folk.has(HIM) or not Walks.taken.has(HIM) or g.tied() or not Chase.clear(g): return
	var q: Person = g.place.folk[HIM]
	if q.position.distance_to(g.norb.position) > 9.0 or g.place.inside >= 0 or not g.place.clear(q.position, g.norb.position): return
	if Bike.on: Bike.get_off(g)
	Chase.run(g, {"id": SIDE.id, "how": "catch", "n": q, "go": GO, "near": NEAR, "gone": GONE, "shouts": SHOUTS, "then": func(_how: String) -> void: got_it(g)})


static func wants(id: String) -> bool:
	return id == "@" + HIM and Sides.at(SIDE.id) == Sides.WAITING or id == "@" + HER and Sides.on(SIDE.id) and (not has("quill") or has("got"))


static func use(s: Story, id: String) -> bool:
	if id != "@" + HIM or Sides.at(SIDE.id) != Sides.WAITING or not Walks.taken.has(HIM): return false
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([["Norb", "Good book?"], [HIM, "It gets good. I'm told it gets very good. ...Is that a library card? In your hat?"], ["Norb", "It's always in my hat."], [HIM, "I was never here. You were very quiet and you all did your reading."]])
	Sound.play("thump")
	var q: Person = p.folk[HIM]
	var far := Chase.curb(p, Chase.corner(p, q.position + Vector3(-30, 0, 0)), q.position)
	g.walk(q, far, 4.6)
	await g.talk([["Norb", "Ow! That was my foot. That was on purpose."], ["Norb", "He's dropped his bookmark. \"PUDDING FALLS LIBRARY. DUE BACK: MARCH 3.\""], ["Norb", "There's a coffee ring on it. There's a coffee ring on the coffee ring."]])
	Walks.let_go(p, HIM)
	Sides.begin(g, SIDE.id)
	g.loose()
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@" + HER or not Sides.on(SIDE.id): return false
	var g := s.g
	if not has("quill"):
		await g.talk([["Norb", "A teacher stepped on me and ran. He dropped this."], [HER, "That is our bookmark, Mr. Plunkett. That is \"Death Takes The Stairs\"."], ["Norb", "How late is it?"], [HER, "Sixteen years, in March."],
			["Norb", "What's the FINE on that?"], [HER, "I tore it up. I wrote to him to say so. I have said it to him in the street, at the top of my voice. He goes through hedges."],
			["Norb", "Why don't you go after him?"], [HER, "I have told two generations of children not to run, Mr. Plunkett. Somebody would see."],
			[HER, "Would you give him this? He has to open it himself. He won't stand still long enough to be handed an envelope."], ["Norb", "Is it a bill?"], [HER, "It is not a bill."], ["Norb", "You've gone a bit pink."], [HER, "Good afternoon, Mr. Plunkett."]])
		sub()["quill"] = true
		people(g.place)
		Sides.found(g, SIDE.id, "He's downtown, %s. I've got an envelope for him." % Chase.said(g.place, THEN))
		return true
	if not has("got"): return false
	await g.talk([["Norb", "\"Death Takes The Stairs\". It's got three hundred and eleven pages, and yours."], [HER, "..."], [HER, "It's in very good condition."], ["Norb", "Where did you GET page 312?"],
		[HER, "It was on the floor, under the return slot. The day he took it out. I picked it up. One reads what one picks up."], ["Norb", "So you've known who did it for sixteen years."], [HER, "It was the piano tuner."], ["Norb", "And?"],
		[HER, "I don't know what he DID, Mr. Plunkett."], ["Norb", "..."], [HER, "We close at eight."], [HER, "Today we are closing now."]])
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 11 + Chase.bonus(SIDE.id), "from Ms. Quill, out of the fines")
	return true


static func got_it(g: Game) -> void:
	var q: Person = g.place.folk.get(HIM)
	if q == null: return
	g.lock()
	q.puffed = true
	g.face(q, g.norb)
	await g.talk([[HIM, "All right! All RIGHT. ...Hands on knees. In through the nose."], [HIM, "What do I owe? Is it a thousand? I've got a jar. I've been putting in a dollar a week."], ["Norb", "She tore up the fine! She WROTE to you."],
		[HIM, "I don't open things from the library!"], ["Norb", "Open this one. I've run a LONG way with it."]])
	q.puffed = false
	Sound.play("paper")
	await g.talk([[HIM, "It's a page. It's page three hundred and..."], [HIM, "It's THE page."], ["Norb", "What page?"],
		[HIM, "It stops at 311! They're all in the parlor. The inspector says, \"It was you,\" and he turns around, and there's no more book."], [HIM, "I couldn't take it back with a page gone. They'd think I did it. I've looked for it in every school in the county."]])
	var i := await g.ask(["So read it", "Who do you THINK it was?", "I'd have written my own"])
	g.hush()
	await g.talk([[[HIM, "I'm going to need everybody to be quiet for one minute."]], [[HIM, "The widow. I've been sure for nine years. Before that it was the other widow."]], [[HIM, "I did. I've got forty. In most of them it's the horse."]]][clampi(i, 0, 2)])
	await g.talk([[HIM, "..."], [HIM, "The PIANO TUNER?"], [HIM, "There wasn't a piano tuner! ...There's a piano tuner. Page nine. He says, \"That's a B flat.\""], [HIM, "He said it to the MURDER WEAPON."],
		[HIM, "Would you take it back for me? I don't think I could look at her. Tell her it was wonderful. Tell her I'm sorry about the coffee."], ["Norb", "Which one?"], [HIM, "All of them."]])
	sub()["got"] = true
	g.loose()
	people(g.place)
	Sides.found(g, SIDE.id, "I've got the book. It goes back to Ms. Quill, at the library.")


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: overdue, " + t)
	var s := g.story
	var was := Settings.level
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var p := g.place
	for level in 4:
		Settings.level = level
		G.extra.erase("sides")
		g.set_hour(11.0, true)
		G.hour = 11.0
		Sides.put(SIDE.id, Sides.WAITING)
		Sides.nip(g, FIRST + Vector3(2, 0, 0))
		if not wants("@" + HIM) or not p.folk.has(HIM): return bad.call("he isn't there")
		await s.use("@" + HIM)
		if not Sides.on(SIDE.id) or Walks.taken.has(HIM): bad.call("it didn't begin")
		if note().at != "@" + HER: bad.call("she isn't next")
		await first(s, "@" + HER)
		if not p.folk.has(HIM): bad.call("he isn't downtown")
		if p.path(p.nearest_free(p.spots.porch), p.folk[HIM].position).is_empty(): bad.call("he can't be reached")
		Sides.nip(g, p.folk[HIM].position + Vector3(5, 0, 0))
		tick(g, 0.0)
		if not Chase.on(): return bad.call("he doesn't run: %s" % [[g.tied(), g.busy, g.story.between(), g.story.parting, g.story.arriving, Chase.clear(g), g.guards.size(), g.story.now.keys(), Bike.on, g.place.clear(p.folk[HIM].position, g.norb.position), p.folk[HIM].position, g.norb.position]])
		if level == 1: # he stops to look at something, and they've gone
			var t := Chase.play(g, 0.0)
			if t < 0.0 or Chase.lost(SIDE.id) != 1 or Chase.on(): bad.call("he can't be lost: %.0f" % t)
			if note().hint.find("corner") < 0 or not p.folk.has(HIM): bad.call("nobody knows where he went")
			Sides.nip(g, p.folk[HIM].position + Vector3(4, 0, 0))
			tick(g, 0.0)
			if not Chase.on(): return bad.call("he doesn't run again")
			Chase.shout(g)
		var took := Chase.play(g, 0.97)
		for k in 900: if not has("got"): await g.get_tree().process_frame
		print("  level %d: caught in %.0f seconds" % [level, took])
		if took < 0.0 or took > 110.0 or not has("got"): bad.call("he can't be caught on level %d: %.0f" % [level, took]); break
		await first(s, "@" + HER)
		if Sides.at(SIDE.id) != Sides.DONE or Walks.taken.has(HIM): bad.call("it isn't over")
	Settings.level = was
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	print("ROBOT that's back on the shelf")
