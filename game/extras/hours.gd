class_name Hours
extends RefCounted
## The clock goes round, in between things: a whole day and a whole night, from the first case on, and people have places to be.
## Astir._furnish() puts them there. A step of the story that has a time of day in it gets it (HOLD, or it waits for it in the
## evening), and the ones that don't mind take whatever time it is. Nothing's ever shut, asleep or out that the story wants.

const DAY := 100.0 # seconds to an hour, while it's light
const NIGHT := 60.0
## Places where time goes by. Everywhere else has a time of its own.
const WHERE := ["pudding", "basement", "farm", "east", "mall", "under", "school", "longbox", "up_town", "bk_woods"]
## Steps of the story with a time of day in them.
const HOLD := ["cf_show", "post", "cows_look", "circle", "beds", "busride", "board", "bp_home", "bp_ask", "bp_glass", "tail", "bowl", "lane13", "signs"]
## Steps where the day goes all the way round. In the rest of them it waits in the evening, for what happens next.
const ROUND := ["pie", "parts", "tune", "sheriff", "camera", "ge_film", "photos", "cow_plan", "ge_felt", "suit", "ge_loupe", "after"]
## Steps that want the dark, and between when. If it's dark already, it stays as late as it is.
const LATE := {"post": [20.5, 5.0], "circle": [21.5, 4.5]}

## Who's where, and when: [from, till, x, z, turn, how he stands, [what he says as you pass], a few words if you stop].
const MORE := ["Regular Steve", "Brad", "Gus"] # and everybody in Astir.FOLK
const SHIFTS := {
	"Mrs. Hendershot": [
		[0, 5, 36.45, 27.95, 0, "lie", ["Zzz... four oh six. A cat. Not ours... zzz.", "Zzz... that's not your trash can, Norbert... zzz."], [["Mrs. Hendershot", "Zzz... who's THAT?"], ["Norb", "Nobody. A gnome."], ["Mrs. Hendershot", "...Which one? ...Zzz."]]],
		[5, 6, 34.0, 36.0, 0, "stand", ["Five oh two. The gnomes slept in.", "I'm drying the lawn, dear. Somebody has to."], [["Norb", "Is that a towel?"], ["Mrs. Hendershot", "It's dew, dear. It comes every night, and nobody ever does anything about it."], ["Norb", "...Who SENDS it?"], ["Mrs. Hendershot", "I've got a list."]]],
		[6, 8.5, 34.0, 36.0, 0, "stand", ["Good morning, gnomes. Good morning, gnome. Good morning, gnome.", "Six fourteen. The sun was late."], [["Norb", "Are you TALKING to them?"], ["Mrs. Hendershot", "It's roll call, dear."], ["Norb", "Do they answer?"], ["Mrs. Hendershot", "Eight of them do."]]],
		[21, 24, 31.0, 26.8, 180, "stand", ["Nine PM. Everybody's in. Except you, dear.", "Shh. I'm writing up Wednesday."], [["Mrs. Hendershot", "I write it up at night, while it's fresh."], ["Norb", "What happened today?"], ["Mrs. Hendershot", "You did, dear. Page four, and most of page five."]]]],
	"Sheriff Buckley": [
		[19, 21, 57.4, 37.0, 90, "stand", ["Evening, Norbert. Nothing to report. I've reported it.", "All quiet. I don't like to say it too loud."], [["Norb", "Night patrol?"], ["Sheriff Buckley", "I walk up to the library, and then I walk back."], ["Norb", "What are you looking for?"], ["Sheriff Buckley", "Bedtime, mostly."]]],
		[1, 4, 13.6, 56.0, 180, "stand", ["I'm not here, son. This isn't pie.", "It's... evidence. It's cherry evidence."], [["Sheriff Buckley", "Couldn't sleep."], ["Norb", "How's the pie?"], ["Sheriff Buckley", "What pie?"], ["Norb", "It's on your BADGE again, Dale."], ["Sheriff Buckley", "...It's very good. Sit down, if you want. There's two forks. I don't know why there's always two forks."]]]],
	"Ms. Quill": [
		[20, 23, 95.0, 34.6, 200, "stand", ["They're in no order. Look at them. Any old where.", "Shh. I'm reading the sky. It's overdue."], [["Norb", "You're STARGAZING?"], ["Ms. Quill", "I'm shelving, Mr. Plunkett. In my head. It's very relaxing."], ["Norb", "Where does the Big Dipper go?"], ["Ms. Quill", "Kitchenware."]]]],
	"Kiran": [
		[12, 13.2, 17.4, 58.2, 0, "stand", ["Lunch, man. It's grilled cheese. It's always grilled cheese.", "This jukebox only plays the B sides. I fixed it that way."], [["Norb", "Lunch again? You had it yesterday."], ["Kiran", "It's kind of a series, man."]]],
		[21, 24, 113.6, 27.6, 90, "stand", ["One more life. ONE more, man.", "The raccoon can smell fear."], [["Norb", "The store's shut."], ["Kiran", "The store is. The raccoon isn't."], ["Norb", "What's the high score?"], ["Kiran", "It says \"N.P.\", man. It's, like, haunted me for six years."], ["Norb", "...Wow. Whoever that is, he must be VERY good with his hands."]]]],
	"Wanda": [
		[5, 7, 22.0, 64.6, 180, "stand", ["Forty in, sugar. Ask me in the morning. It IS the morning.", "Best part of the day, hon. Nobody's hungry yet."], [["Norb", "You're up early."], ["Wanda", "Pies don't bake themselves, sugar. I've left them alone with the oven and everything."], ["Norb", "How early?"], ["Wanda", "I passed you going to bed."]]]],
	"Dot": [
		[21, 23, 37.6, 54.6, 200, "stand", ["Pump four's quieter at night. It's got nobody to show off to.", "Twenty five cents to stand there after nine."], [["Norb", "What are you DOING out here?"], ["Dot", "Tucking them in."], ["Norb", "The pumps?"], ["Dot", "They get cold. Then it's all ice, and then it's all complaints."]]]],
	"Mom": [
		[0, 6.5, 13.1, 25.6, 0, "lie", ["Zzz... two to one odds... zzz.", "Zzz... shoes, Norbert... zzz."], [["Mom", "Zzz... is that you, sweetie?"], ["Norb", "No."], ["Mom", "...That's nice... zzz."]]],
		[22, 24, 13.1, 25.6, 0, "lie", ["Zzz... he's his own brother... zzz.", "Zzz... there's meatloaf... zzz."], [["Mom", "Zzz... turn the light off, hon."], ["Norb", "In a minute."], ["Mom", "...Good boy... zzz."]]],
		[7, 9, 12.6, 36.4, 0, "stand", ["Norbert! It's MORNING! Are you coming or going?", "Look at that. The sun and everything."], [["Mom", "You're up with the birds, sweetie!"], ["Norb", "I haven't been to bed, Mother."], ["Mom", "Well, neither have the owls, and look how nice THEY are."]]],
		[19.5, 22, 10.4, 30.8, 0, "stand", ["Shh, hon. Dr. Lance is taking his mask off.", "It's a two parter, sweetie. Somebody's in the wrong body."], [["Norb", "What's happened?"], ["Mom", "He's woken up, and he's his own brother."], ["Norb", "AGAIN?"], ["Mom", "The other brother, sweetie."]]]],
	"Regular Steve": [
		[21, 24, 50.6, 36.8, 0, "stand", ["I AM ENJOYING THE LACK OF SUN. AS WE DO.", "THIS LAMP IS NOT MINE. I AM VISITING IT."], [["Norb", "Steve. It's the middle of the night. Why are you under a streetlight?"], ["Regular Steve", "IT WAS ON. I THOUGHT IT WAS LONELY."]]],
		[0, 5, 44.6, 35.8, 0, "stand", ["I AM ASLEEP. THIS IS HOW I SLEEP. GOOD NIGHT.", "SNORE. SNORE. HELLO, NORB HUMAN. SNORE."], [["Norb", "Are you sleeping STANDING UP?"], ["Regular Steve", "THE BOOK SAID \"UPRIGHT CITIZEN\"."]]]],
	"Brad": [
		[21, 24, 91.0, 35.8, 0, "point", ["What's UP, Debunkers! It's dark! It's fake dark!", "Night. Debunked. It's just day with the lights off."], [["Norb", "Who's WATCHING at this hour?"], ["Brad", "Night crew, bro. There's nine of them."], ["Norb", "Nine thousand?"], ["Brad", "...They're super engaged."]]]],
	"Gus": [
		[4, 6.5, 91.8, 37.0, 180, "stand", ["Mornin'. Nearly.", "Quiet. Even the cows ain't up."], [["Norb", "Gus? It's four in the morning."], ["Gus", "Yep. Slept in."]]]]}
## What the Sheriff says in the diner at night while nobody knows about the pie.
const BEFORE := [["I'm not here, son.", "Night patrol. It's a... slow patrol."], [["Norb", "Dale? It's the middle of the night."], ["Sheriff Buckley", "I'm on patrol, son."], ["Norb", "You're patrolling a diner?"], ["Sheriff Buckley", "Somebody's got to keep an eye on those pies."]]]
## What he makes of it, as it gets there: [from the hour of, till, the things he says].
const TURNS := [[5.5, 6.5, ["It's getting light. Who authorized this?", "The sun. It's found me again.", "Birds. That's the day shift. They'll be wanting my report."]],
	[12.0, 12.6, ["Noon. That's the middle of the NIGHT, where I'm from.", "Twelve o'clock. Breakfast."]],
	[19.5, 20.4, ["Here it comes. The good half.", "The sun's going down. I didn't even have to ask.", "Getting dark. My eyes have stopped shouting."]],
	[0.0, 0.8, ["Midnight. It's nobody's day at all.", "It's tomorrow. They changed it while I was looking right AT it."]],
	[2.0, 2.6, ["Two in the morning. Finally. Office hours.", "Two AM. The TRUTH keeps the same hours I do."]]]
const COUNT := ["NO", "ONE", "TWO", "THREE", "FOUR", "FIVE", "SIX", "SEVEN", "EIGHT", "NINE", "TEN", "ELEVEN", "TWELVE", "THIRTEEN", "FOURTEEN", "FIFTEEN", "SIXTEEN"]
const FACTS := ["A bus is only late if somebody's waiting. That's why I don't look at it.", "You can't look around a room. You can only look around IN it. Nobody's been able to tell me why.", "Snow falls on everybody's street at once. That takes a phone tree.", "A suspect's never first on the list. People know you check the first one.", "Most pens run out on the second to last letter. Watch for it. It's always the second to last.", "Noon used to be three in the afternoon. It moved. Nobody was ever charged.", "A sundial's never been wrong. It just won't discuss the evening.",
	"Midday's not at twelve. It's hardly ever at twelve. They ROUND it.", "There's no such thing as the crack of dawn. It doesn't crack. I've listened.", "The day's getting longer. By about two thousandths of a second every hundred years. I can feel it.",
	"Owls can't move their eyes. They've got to turn the whole head. I've got a chair like that.", "In the old days they slept in two goes, with a bit in the middle for visiting. I've kept that up. Nobody visits.", "Some flowers shut at night. So does the library. It's all the same people."]


static func box() -> Dictionary: return Extras.box("hours")


## Whether there's a night to get to, in this bit of the story.
static func whole() -> bool: return G.step_id in ROUND


## When the sun comes up and goes down.
static func sun() -> Array: return Seasons.day()


static func light(h: float) -> bool: return h > float(sun()[0]) and h < float(sun()[1])


## Real dark. It takes an hour, after the sun has gone.
static func dark(h: float) -> bool: return h >= float(sun()[1]) + 1.0 or h < float(sun()[0])


## How many midnights there have been.
static func days() -> int: return int(box().get("days", 0))


static func _midnight() -> void: box()["days"] = days() + 1


## The story's got to a step with an hour in it. What time that makes it: that one, or as late as it is already, if either will do.
static func due(s: Dictionary, h: float) -> float:
	var to := float(s.hour)
	if LATE.has(s.id): return h if WeeHours.between(LATE[s.id][0], LATE[s.id][1], h) else to
	if s.id not in ROUND or s.has("title") or s.has("spot"): return to
	return to if to >= h and to - h <= 5.0 and h >= 6.0 else h # a bit later on the same day, or not at all


## The hands go round to where the story wants them, and never backwards.
static func wind(h: float, to: float, dt: float) -> float:
	var gap := fposmod(to - h, 24.0)
	if gap > 22.0: return move_toward(h, to, dt * 1.6) if absf(to - h) < 3.0 else fposmod(h - dt * 1.6, 24.0)
	var on := h + minf(gap, dt * maxf(1.6, gap * 0.4))
	if on >= 24.0: _midnight()
	return to if absf(fposmod(on, 24.0) - to) < 0.01 else fposmod(on, 24.0)


## Whether time's going by just now.
static func going(g: Game) -> bool:
	if G.special != "" or G.hero != "Norb" or Dreams.on != "" or g.place == null or g.place.key not in WHERE or not g.story.cases_open(): return false
	if g.story.now.has("aside") or g.story.now.get("id", "") in HOLD or Extras.box("forum").has("was"): return false
	return absf(g.hour - g._light_to) < 0.02 # nobody else is moving it


## How late it can get before the story next says what time it is. It never has to go back.
static func _till(g: Game) -> float:
	for i in range(g.story.at_now() + 1, g.story.steps.size()):
		var q: Dictionary = g.story.steps[i]
		if q.has("hour"): return minf(19.0, float(q.hour)) if float(q.hour) > g.hour - 0.02 else 19.0 # or else it's another day
	return 19.0


static func tick(g: Game, dt: float) -> void:
	if g.robot:
		if at_all_hours > 0.0: _late(g)
		return
	if going(g): pass_(g, dt)


## The robot can play the story with it always the same time, wherever it's his to choose (--hour=2.5): nobody that he's sent to has gone home.
static var at_all_hours := -1.0
static var _lost := 0
static func _late(g: Game) -> void:
	if not whole() or not going(g): return
	var h := at_all_hours
	for to: String in [g.story.goal_id(), g.story.case_id()]: # it's shut at that hour, and he's waited at the door
		var q := AfterHours.hours(AfterHours.behind(g.place, to)) if to != "" else []
		if not q.is_empty() and not (h >= float(q[0]) and h < float(q[1]) or h + 24.0 < float(q[1])): h = float(q[0]) + 0.5
	if absf(g.hour - h) > 0.1:
		g.set_hour(h, true)
		AfterHours.settle(g)
	var id: String = ([g.story.goal_id(), g.story.case_id()].filter(func(q: String) -> bool: return q.begins_with("@") and WeeHours.away(g.place.folk.get(q.substr(1)))) + [""])[0]
	_lost = _lost + 1 if id != "" else 0
	if _lost == 60: push_error("ROBOT FAILED: %s has gone home, in %s, following %s" % [id, G.step_id, G.follow]) # two seconds of it


static func pass_(g: Game, dt: float) -> void:
	var was := g.hour
	var h := was + dt / Tonight.slow(NIGHT if dark(was) else DAY)
	if not whole():
		var end := _till(g)
		if was >= end or was < 6.0: return
		h = minf(h, end) # it waits there for the story
	if h >= 24.0: _midnight()
	h = fposmod(h, 24.0)
	g.hour = h
	g._light_to = h
	G.hour = h
	if light(was) != light(h): g.retune()
	if dark(h) and not dark(was) and whole() and not box().get("told", false) and not Pace.sub("told").has("hours") and G.place == "pudding":
		box()["told"] = true
		Pace.later("It gets dark now", "Most places shut. The hours are by the door, and you can wait there. Lying down in the basement skips the night.", Color("8a9ae8"))
	for q: Array in TURNS:
		if h >= q[0] and h < q[1] and int(box().get("said", -1)) != int(q[0]):
			box()["said"] = int(q[0])
			if G.place not in ["basement", "under"] or q[0] in [0.0, 2.0]: g.bark(q[2][(int(G.seconds) / 7) % q[2].size()])


## The time in words, for a line that has it in: {clock} is 2:31 PM, {about} is two, {part} is morning, afternoon or evening.
static func fit(t: String) -> String:
	if "{" not in t: return t
	var h := int(G.hour) % 24
	var part_ := "morning" if h < 12 else "afternoon" if h < 18 else "evening"
	return t.replace("{clock}", "%d:%02d %s" % [(h + 11) % 12 + 1, int(fmod(G.hour, 1.0) * 60.0), "AM" if h < 12 else "PM"]) \
		.replace("{about}", ["one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve"][(h + 11) % 12]) \
		.replace("{Part}", part_.capitalize()).replace("{part}", part_)


## Which part of the day it is, for whoever has to be somewhere.
static func part() -> int: return int(G.hour * 2.0)


## Where they've got to be now, as [x, z, turn, how he stands, what he says, a few words], or nothing.
static func at(who: String) -> Array:
	if not whole() or SneakIn.busy(who) or SneakIn.sent_home(who): return []
	for q: Array in SHIFTS.get(who, []):
		if G.hour >= float(q[0]) and G.hour < float(q[1]): return q.slice(2, 6) + BEFORE if who == "Sheriff Buckley" and q[0] == 1 and not G.did("case_pie") else q.slice(2)
	return []


## It's that time, all at once. Whoever makes the clock jump forward goes through here, so that midnight's counted.
static func skip(g: Game, to: float) -> void:
	if to < G.hour: _midnight()
	g.set_hour(to, true)
	Astir.turn()


## Whether a place with those hours is open. In the parts of the story where the clock stands still, nobody shuts on him by day.
static func trading(from: float, till: float) -> bool:
	if not whole() and (G.special != "" or G.hour >= 6.5 and G.hour < 20.5): return true
	return G.hour >= from and G.hour < till or G.hour + 24.0 < till


## Lying down till later: what it's called, and what time it is then.
static func nap() -> Array: return ["Lie here till the sun goes away", 21.0] if G.hour >= 5.0 and G.hour < 20.0 else ["Lie here till it's light. If I must", 8.0]


static func lie_down(g: Game) -> void:
	var to: float = nap()[1]
	g.lock()
	g.norb.position = Vector3(1.95, 0.5, 7.5)
	g.norb.turn(0.0, true)
	g.norb.pose = "lie"
	Sound.play("sleep")
	await g.wait(0.9)
	await g.ui.fade(1.0, 0.8)
	var lay := fposmod(to - G.hour, 24.0)
	skip(g, to)
	Needs.slept(lay)
	G.nerve = 1.0
	await g.wait(0.5)
	g.ui.fade(0.0, 0.8)
	await g.wait(0.5)
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(Vector3(3.2, 0, 7.2))
	g.loose()
	g.bark(Fresh.of(["Nine PM. Good morning.", "I slept through a whole afternoon. I hope it was a DULL one.", "Nine at night. The moon's already dressed.", "It's dark, and I'm rested. That's how owls feel.", "I didn't sleep. I PATROLLED, lying down.", "It's dark. I feel PRESENTABLE."]) if to > 12.0 else Fresh.of(["Eight AM. I've never seen it from this side.", "Morning. It smells like toast, and other people.", "I was awake the whole time. My eyes were just inside.", "Eight AM. The paper's still warm.", "I'm up. So's a rooster. We're not friends, but we're both up.", "That was a whole night, and nothing got me. I'll put it in the log.", "Morning. There's a bird out there with a LOT to say about it."]))


static func robot(g: Game) -> void:
	await g.go("pudding", "porch")
	var p := g.place
	if not whole(): push_error("ROBOT FAILED: there's no night")
	for id: String in ["card", "plate", "bus", "cf_ask"]: # he does cases in these, so the day goes by
		if id in HOLD: push_error("ROBOT FAILED: the clock stands still in " + id)
	for who: String in SHIFTS:
		if who not in Astir.FOLK and who not in MORE: push_error("ROBOT FAILED: nobody moves %s" % who)
		for q: Array in SHIFTS[who]:
			var to := Vector3(q[2], 0, q[3])
			var near := p.nearest_free(to)
			if near.distance_to(to) > (1.7 if q[5] == "lie" else 1.0) or p.path(g.norb.position, near).is_empty(): push_error("ROBOT FAILED: %s can't be at %s, at %s" % [who, to, q[0]])
			G.hour = float(q[0]) + 0.1
			if at(who).size() != 6: push_error("ROBOT FAILED: %s isn't due anywhere at %s" % [who, q[0]])
	var now_ := g.story.now
	g.story.now = g.story.steps[g.story.index("lecture")]
	var id_ := G.step_id
	var at_ := G.step
	G.step_id = "lecture"
	G.step = g.story.index("lecture")
	g.set_hour(8.0, true)
	for i in 900: pass_(g, 1.4)
	if g.hour > 13.01 or g.hour < 12.9: push_error("ROBOT FAILED: it's %s, and it ought to wait at one" % g.hour)
	g.story.now = now_
	G.step_id = id_
	G.step = at_
	var h0 := 14.0
	g.set_hour(h0, true)
	for i in 24 * 60: # a day and a night
		pass_(g, 1.4)
	if g.hour > 23.0 or g.hour < 6.0: push_error("ROBOT FAILED: it's got stuck at %s" % g.hour)
	for h: float in [2.0, 6.5, 12.5, 21.5]:
		g.set_hour(h, true)
		g.norb.position = Vector3(3.0, 0, 41.0)
		Astir._furnish(g)
		for who: String in SHIFTS:
			var q := at(who)
			var here: Person = p.folk.get(who)
			if q.is_empty() or here == null: continue
			if here.position.distance_to(Vector3(q[0], 0, q[1])) > 1.0 and Astir.off_duty(g, who) and here.position.distance_to(g.norb.position) > 15.0 and Vector3(q[0], 0, q[1]).distance_to(g.norb.position) > 15.0: push_error("ROBOT FAILED: %s isn't where he should be at %s" % [who, h])
			if here.has_meta("out"): await g.talk(here.get_meta("out")[5])
	g.set_hour(15.0, true)
	await g.go("basement", "room")
	await lie_down(g)
	if absf(g.hour - 21.0) > 0.3: push_error("ROBOT FAILED: he got up at %s" % g.hour)
	await lie_down(g)
	if absf(g.hour - 8.0) > 0.3: push_error("ROBOT FAILED: he got up at %s" % g.hour)
	g.set_hour(14.0, true)
