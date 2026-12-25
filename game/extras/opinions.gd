class_name Opinions
extends RefCounted
## What Norb thinks of places that are just there. He says it to himself on the way past, now and then, or if he's standing about. None of it leads
## anywhere: there's no mission in it, nothing to find, and nothing's any different afterward. Each line's said once, and then never again.
##
## Extras.box("opinions"): said {a place: how many of its lines}.

const EVERY := 130.0 # seconds between one and the next, walking
## The bigger things (Streets.GROUNDS), and what's in the smaller buildings (the services' corners).
const OF := {
	"courthouse": ["Twelve people, picked out of a hat, and locked in a room till they AGREE. I've got a forum. I know how that goes.", "They swear you in on a book. Nobody's ever asked which PAGE."],
	"jail": ["The jail's smaller than the parking lot. So either there's no crime, or they're very OPTIMISTIC.", "There's one light on in there. That's either a guard, or somebody's reading."],
	"fire": ["They've got a pole. Between a room and another ROOM. Stairs were RIGHT THERE. Somebody just wanted a pole. I respect it.", "The truck's always clean. When do they have the TIME? ...There aren't many fires. That's good. That's what they WANT."],
	"hospital": ["You wait in one room, so you can wait in a smaller one. It's a FUNNEL.", "Every clock in there's a different time. It's so nobody can say how long they've been. I was born in there. They told my mother \"a while\"."],
	"community": ["A whole building for people to do things TOGETHER. On purpose. They've even got a sign-up sheet. Somebody's KEEPING that.", "There's a poster for a class called \"Balance\". It's fallen down."],
	"grocery": ["The milk's always at the BACK. So you've got to walk past everything else. That's not a store. That's a MAZE with a moo at the end.", "They water the lettuce, and there's a little THUNDER sound first. Who's that for? The LETTUCE?"],
	"market": ["On Saturdays it's a market. The rest of the week it's a parking lot. I don't trust anything with TWO jobs.", "A man once sold me a tomato here, and told me its name. I couldn't eat it. It's still the best SALE I've ever seen."],
	"motel": ["Every room's got the same painting. It's a boat. They've all got the same BOAT. Nobody's ever seen it leave.", "\"VACANCY.\" It's a sign that says there's nobody there. That's a sign I'd have expected to be more EMBARRASSED."],
	"farm_stand": ["\"HONOR SYSTEM.\" There's just a box, and you put money in it. And NOBODY'S watching. ...I put in extra. In case it was a test.", "They leave the corn out here with nobody to guard it. That's either trust, or it's BAIT."],
	"crops": ["It's as high as my hat. Something could be standing in there right now. It'd have to be very fond of CORN.", "It rustles when there's no wind. I rustled back. It STOPPED."],
	"factory": ["They make lids. I've asked what goes under them, and they said \"jars\". And who makes the JARS? ...They changed the subject. To SPORTS.", "That smoke's white. When they pick a new boss, it's a different white. I've got a color CHART."],
	"factory2": ["No sign, no windows, and a very nice lawn. Nobody mows a lawn that well unless they don't want you to look UP.", "I've walked around it. It took eleven minutes. There's a door on every side, and not one of them's got a HANDLE."],
	"old_works": ["This is where they made the pudding. It's been shut for years, and it still smells a bit like Sunday.", "The big letters are still up. \"PUDDING.\" It used to be an advertisement. Now it's just a WORD, over a fence. It's sort of beautiful."],
	"middle": ["Three years of my life went in there. I came out taller, and that's about ALL.", "They ring a bell, and everybody moves one room over. I've read about that. It's how you train PIGEONS."],
	"high": ["The whole place is shut, and somebody still comes and changes the letters on the sign. \"HAVE A GOOD SUMMER.\" It's been a very LONG one.", "I had locker 206. I've still got the combination. I'm saving it. It might open something ELSE."],
	"preschool": ["They've got a chart in there, with stars on it, for people who SHARED. I've been sharing for eleven years. Where's MY star?", "Little tiny chairs. I sat in one, at a yard sale. We both learned something."],
	"water_tower": ["It's a hundred feet up so the water can come DOWN. That's gravity. They're getting it for FREE. Somebody ought to look into that.", "I've been told it's full of water. I've been told that by the people who FILLED it."],
	"power": ["Everybody's lights come out of there. So they know when you go to bed. They know when you get up for a SNACK.", "My hat feels tight around here. That's either the electricity or the HAT."],
	"water": ["They put something in it. They SAY it's for your teeth. ...I do have very good teeth.", "All those pipes, and nobody's ever drawn me a map of where they GO. I asked. They said, \"Your house.\" That's exactly what they WOULD say."],
	"radio": ["Somebody used to sit in there all night, and talk to people who couldn't sleep. That was the JOB. I'd have been so good at it.", "The mast's still up. If you've got a mast up and nothing to say, you're LISTENING."],
	"trailers": ["Houses on WHEELS. That's not poor. That's PREPARED.", "Everybody here knows everybody. They've got a potluck, and no locks. It's either very nice, or it's a very good FRONT. ...It's very nice. I checked."],
	"church": ["The bell goes at noon, and it's always two minutes late. She says God's not in a HURRY.", "I went in once, to look for bugs. There weren't any. There was a CASSEROLE. They let me have it."],
	"garden": ["They all share the one hose. There's a sign-up sheet. I've seen wars start over LESS.", "Everybody's got a square of dirt, and they come and look at it every day. I've got a forum. It's the same THING."],
	"used_cars": ["\"ONE OWNER.\" They ALL had one owner. It's the second one that's the QUESTION.", "Those little flags don't mean anything. I looked them up. They're not any COUNTRY."],
	"car_wash": ["They wash it, and then they WAX it. You only wax a thing if you don't want something to STICK.", "It goes in dirty and comes out clean, and nobody sees what happens in the middle. I've got a WORD for that."],
	"storage": ["Forty doors, and they're all orange. It's a whole town, for THINGS. Nobody's ever asked the things.", "People pay every month so as not to throw out a chair. I understand that better than anybody."],
	"sv_fu": ["He's the only man in town who says \"no rush\" and means it.", "It's the nicest carpet in town. I've only been once. I was mostly looking at the CARPET."],
	"sv_dn": ["\"OPEN WIDE.\" And then they ask you a QUESTION. That's not a dentist. That's an INTERROGATION with a bib.", "They give you a new toothbrush every time. For FREE. I've got nineteen. What's in it for THEM?"],
	"sv_ey": ["\"Better one, or two?\" They never tell you if you got it RIGHT.", "The big E's always at the TOP. If the first one's that easy, they're after something else."],
	"sv_vt": ["There's a cat in the window with a cone on. It can pick up signals I've been after for YEARS.", "The dogs go in sad, and they come out with a biscuit. I'd go twice a week."],
	"sv_br": ["He's got a pole that goes up forever. It never GETS anywhere. I watched it for a whole haircut.", "He's cut the Sheriff's hair, the Mayor's and Mother's. If he ever put it all TOGETHER..."],
	"sv_tm": ["They'll send you to be somebody ELSE for a week. That's a job? I do that online for nothing.", "Everybody who works there is only there till Friday. So who's in CHARGE? Friday?"],
	"sv_tt": ["You pick a picture, and it's on you till you DIE. I can't even pick a DESKTOP.", "If I had one, it'd say \"I TOLD YOU SO\". I'd have it done early, so it had a date on it."],
	"sv_us": ["\"HOT DOGS\" on one of the vans. I've been in a van like that. There weren't any hot dogs. ...There WERE hot dogs. It was a hot dog van."],
}

static var _next := 40.0


static func said() -> Dictionary:
	var b := Extras.box("opinions")
	if not b.get("said") is Dictionary: b["said"] = {}
	return b.said


## Which of them he's beside, if he's still got something to say about it.
static func beside(p: Place, at: Vector3) -> String:
	if p == null or p.key != "pudding": return ""
	var q := Vector2(at.x, at.z)
	var best := ""
	var near := 4.5
	for k: String in OF:
		if int(said().get(k, 0)) >= (OF[k] as Array).size(): continue
		var r: Rect2
		if k.begins_with("sv_"):
			if not p.has_meta("services") or not p.get_meta("services").has(k.trim_prefix("sv_")): continue
			r = Rect2(Vector2(p.get_meta("services")[k.trim_prefix("sv_")]), Vector2(11, 9))
		elif Streets.out(k): r = Rect2(Streets.GROUNDS[k][0])
		else: continue
		var d := q.distance_to(q.clamp(r.position, r.end))
		if d < near:
			near = d
			best = k
	return best


## His next one about where he is, or nothing.
static func here(p: Place, at: Vector3) -> String:
	var k := beside(p, at)
	if k == "": return ""
	var n := int(said().get(k, 0))
	said()[k] = n + 1
	return OF[k][n]


static func tick(g: Game, dt: float) -> void:
	if g.busy > 0 or g.robot or G.hero != "Norb" or G.special != "" or g.norb == null or g.place == null or g.place.key != "pudding" or g.place.inside_house != "": return
	_next -= dt
	if _next > 0.0 or not g.story.cases_open(): return
	_next = 3.0
	if g.norb.speed < 0.5 or g.norb.speed > 5.0: return
	var t := here(g.place, g.norb.position)
	if t == "": return
	_next = EVERY
	g.bark(t)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: opinions, " + t)
	for k: String in OF:
		if not k.begins_with("sv_") and not Streets.GROUNDS.has(k): bad.call("there's nowhere called " + k)
		for t: String in OF[k]: if t.length() > 175: bad.call("he goes on about %s for %d letters" % [k, t.length()])
	G.extra.erase("opinions")
	await g.go("pudding", "porch")
	var p := g.place
	var n := 0
	for k: String in OF:
		var at := Vector2.INF
		if k.begins_with("sv_"):
			if p.has_meta("services") and p.get_meta("services").has(k.trim_prefix("sv_")): at = Vector2(p.get_meta("services")[k.trim_prefix("sv_")]) + Vector2(5, 10)
		elif Streets.out(k): at = Vector2(Streets.GROUNDS[k][0].get_center().x, Streets.GROUNDS[k][0].end.y + 0.5)
		if at == Vector2.INF: continue
		if here(p, Vector3(at.x, 0, at.y)) == "": bad.call("he's got nothing to say beside " + k)
		n += 1
	for i in 200: here(p, Vector3(258, 0, 65))
	if beside(p, Vector3(258, 0, 65)) != "": bad.call("he says it all over again")
	print("ROBOT he's got an opinion on %d places" % n)
	G.extra.erase("opinions")
