class_name Proof
extends RefCounted
## SPOILERS. Naming somebody, and then showing the clue that proves it. From the third case on, a name isn't enough: whoever he's
## telling asks how he knows, and he picks one of the clues he's got. A wrong name or a wrong clue costs a little credibility. It never
## costs him a rank, closing the case always pays more, and he can always say he isn't sure yet.
##
## Which clue proves it is the one that gives the case away (clues.gd), unless PROVES says otherwise. What he hears when he shows one
## that doesn't is in NO. A case in extras/ can bring its own: "proves": [0, 2] on the case, and "no": "The line" on a stop.
##
## Extras.box("proof"): by case, what he's tried so far, {"names": [], "clues": [], "cost": 0, "rung": true}. It's gone once the case is closed.

const FROM := 2 # how many cases he's closed before he's asked for more than a name
const NAME_COSTS := 2
const CLUE_COSTS := 1
const MOST := 4 # in one case
const SHOWN := 4 # as many clues as there's room for
const FIRST_TIME := 2 # what it pays to show the right one straight off, in credibility
const LATER := "I'm not sure yet."
const FACTS := ["\"Proof\" is also how they measure rum. I've never been sure which kind people are asking me for.",
	"\"Exhibit A\" is just whatever they picked up first. Nobody tells you that."]

## Clues that do it, when it's more than the one that gives it away, or another one.
const PROVES := {
	"pie": [1, 2], "ducks": [1, 0], "deadair": [0, 1], "forecast": [2, 1], "carton": [0, 1, 2], "tenth": [6, 7], "todd": [1, 2], "butter": [2, 1],
	"spook": [1, 0], "asleep": [1, 0], "missed": [2, 0], "pages": [2], "over": [2, 1], "el1": [1, 2, 3], "el2": [1, 3], "roast": [2, 3],
	"suggest": [3, 2], "bump": [2, 1], "line": [2, 1], "steady": [2, 0], "metro": [2, 1], "orange": [2, 1],
	"ls2": [1, 4], "ls3": [3, 1], "onestar": [2, 3], "ew_piece": [1, 0]}

## What somebody says to a clue that doesn't prove it, by stop. When there's nobody to tell, it's what he thinks himself. -1 is for any of them.
const NO := {
	"pie": {0: "That says I don't lock up, hon. It doesn't say who came in."},
	"tenders": {0: "That's litter, hon. Nobody ever built anything out of litter.", 1: "That's a big shopper, sugar. Folks get hungry."},
	"fedora": {0: "That's one hat, man. On a statue.", 1: "I mean, that's a LOT of hats. It doesn't say whose."},
	"pump": {0: "Hoses go around the back, hon. That's where we keep the back."},
	"mayor": {0: "Some folks are just good with birds, Norbert.", 2: "That's a long lunch. There's no law against a long lunch. I've looked."},
	"book": {1: "That's two people, Mr. Plunkett. I've got a great many more than two people."},
	"numbers": {0: "Plenty of women have a voice, dear. I've got most of them written down.", 1: "That's my half of it, dear. You said \"they\"."},
	"birds": {0: "That says Gerald's lazy, dude. It doesn't say who he's being lazy about."},
	"ducks": {2: "That's where they went, hon. It isn't why."},
	"bingo": {0: "That says I've got big feet, son. They already know that at the shoe store."},
	"falls": {0: "Lots of things get turned off at nine. I do.", 1: "That says it's plumbing, hon. It doesn't say whose."},
	"hole9": {0: "He's only the way in. He's a clown. He doesn't want anything.", 2: "That's just the prize. The prize never took anybody's golf ball."},
	"drivein": {0: "That's who's in it, sweetie. It isn't who's watching.", 1: "That's somebody's car, hon. A lot of people have a car."},
	"truthcon": {0: "Four people isn't a plot, man. Four people's a carpool.", 1: "That just means two guys did it better."},
	"room6": {0: "Bro, that's camping stuff. The book came with the flashlight.", 1: "I'm hiding from YOU, bro."},
	"trilby": {0: "That's who made it, sir. I make a great many.", 1: "You'd be surprised how many gentlemen want room for wires, sir."},
	"tenderwar": {0: "I'd say that in church, sugar. It doesn't make me anybody's wife.", 2: "That says we've got the same freezer man. So does the hospital."},
	"santa": {0: "That's how long, son. It isn't who for.", 2: "I remember all of them. That's most of the job."},
	"highscore": {0: "Those are only letters, sweetie. It could be anybody's mom.", 1: "That's somebody with a casserole, hon. That's half the county."},
	"solder": {0: "That's what I went out for, champ. It isn't where I got to.", 1: "That says the store shut, champ. It doesn't say what I did about it."},
	"chain": {0: "That only goes back as far as Dot, sweetie.", 1: "And who sent it to Kiran, hon?", 2: "Everybody uses that computer, sweetie. There's a sign up sheet."},
	"squeeze": {0: "That says it's a good tune, son.", 1: "That says I'm untidy. It doesn't say where the music's coming from."},
	"forecast": {0: "That's the forecast, son. I stand by it.", 3: "So it's raining on somebody's lawn. That's what we call weather, son."},
	"hangup": {0: "Well, I'm parked, dear. That doesn't say where HE is."},
	"lane89": {0: "That's where you were, sweetie. It isn't what you were up to.", 1: "That was only your birthday, hon."},
	"diploma": {0: "That says you weren't in the picture, sweetie. It doesn't say where you were."},
	"record": {0: "That's where it went. It isn't why I wanted it."},
	"golden": {0: "That's how I got in. It isn't why I can't say."},
	"smallhat": {0: "That's what I did, hon. It isn't what they're up to."},
	"tenth": {-1: "That's one test out of ten. You can't tell what a quiz is for from one question."},
	"knock": {0: "That's a hatch. Plenty of people have a hatch.", 2: "That only proves you're loud."},
	"gator": {0: "Breathing isn't a job. I've got a cousin who thinks it is.", 1: "That's a sign. I'll put up a sign for anybody."},
	"metro": {0: "That says there is one, sir. It doesn't say how far it goes."},
	"hoa": {0: "You were fined for MOSS, Mr. Plunkett. Roots are a different form.", 1: "That's where we live. It isn't what we've had to put up with."},
	"lost": {0: "Anybody can run a counter, hon.", 2: "That's what you lost, hon. It isn't why I've got it."},
	"dessie": {0: "I'd put one up about the geese, if they could read.", 1: "That says she's hungry. It doesn't say what she's made of."},
	"brim": {0: "A man may bring a hat and say nothing for all kinds of reasons.", 1: "That's only manners. We're secret. We're not savages."},
	"todd": {0: "That's just how GOOD I am."},
	"rustle": {0: "Crumbs say where he went. They don't say what he wants.", 1: "That's who took them. It isn't why."},
	"postcard": {0: "That says I've got a son, dear. It doesn't say where I look for him."},
	"smallstep": {1: "That's where I'd been. It isn't what I did when I heard the engine."},
	"socks": {1: "That box is YOURS! That hasn't got anything to do with the socks!"},
	"loaf": {0: "That's a lovely thing to say, hon. It isn't evidence.", 1: "That's the ketchup, sweetie."},
	"hatgnome": {0: "Everybody tells me it was a perfect throw, pal."},
	"contest": {0: "I'm bigger on the inside.", 1: "I'm a tidy eater. My mother was very firm about it."},
	"butter": {0: "That says I'm good at moles, dear. It doesn't say who asked for them."},
	"geese": {0: "Somebody's got to come in last, son! That's how you know it's a RACE!", 1: "And there isn't! So that clears the BREAD!"},
	"guess": {0: "That says somebody told me. It doesn't say where they were sitting.", 1: "That's how I DON'T do it.", 2: "I listen to everybody, darling. It's a county fair."},
	"wheel": {0: "That says they WANT to be up there. It doesn't say why."},
	"star": {0: "That's where to look, hon. It isn't what at."},
	"ranch": {0: "That's a hungry fella in a coat. I've got cousins like that."},
	"sniper": {0: "That's a duck, sweetie. I'm not a duck.", 1: "Well, it's a big house, hon. There's an upstairs AND a downstairs."},
	"crunch": {0: "Everybody's local, bro. That's what local is.", 1: "So a guy likes salad. I respect that guy."},
	"knows": {0: "That tells you it's popular, Mr. Plunkett. It doesn't tell you where it's shelved.", 1: "That tells you who does the looking. It doesn't tell you what I do with it."},
	"gasman": {0: "That's just how you spell it, son.", 1: "That says I like it quiet."},
	"snooze": {1: "Kiran wasn't there, sweetie."},
	"shapes": {1: "That's one nugget. That's just good manners.", 2: "Then I made a lot of A's. I've got four molds, and a long day."},
	"crow": {0: "Anybody could pay in bottle caps. I've tried to.", 2: "That says they like him. It doesn't say they've been shopping."},
	"bi_job": {0: "That's how you lost it, sweetie.", 1: "That's where it was, hon. It isn't who put it there.", 2: "That's somebody with a plan, hon. Raccoons have plans.", 4: "It's a nice note, sweetie. It isn't signed.", 5: "Everybody liked that bicycle, hon."},
	"ch10": {0: "That's only a hole, sweetie.", 1: "That says there was one, hon. It doesn't say where it went.", 2: "That's just me, on a step."},
	"ch11": {0: "That's only what I packed, hon."},
	"forty": {0: "Mr. Hedge is a very private person.", 1: "Ms. Post works nights."},
	"ransom": {0: "Four dollars is four dollars, hon. Who doesn't want four dollars?", 1: "Cheese gets everywhere, hon. I've found it in the pumps.", 2: "Everybody OUGHT to ask about a bag. That's manners."},
	"holdthis": {0: "It's string. It's supposed to pull.", 1: "The Sheriff holds lots of things.", 2: "That man paid for his milk."},
	"missed": {1: "That says I'll buy a fella a coffee.", 3: "That's my name, son. It isn't what's in the envelope."},
	"klaus": {0: "Five people say so, dear. I'm not one of the five.", 1: "Those are the OTHER times, dear.", 2: "That was 2009, dear. He's been broken since."},
	"lakesays": {0: "That's what I wrote down. I said something, and it said something.", 1: "That's what makes it so interesting."},
	"pages": {0: "That's one book, Mr. Plunkett. Things happen to books.", 1: "That tells you somebody owns a pair of scissors. This is a library. I'd hope so.", 3: "That tells you who's read them. The Sheriff never asks for anything. Think about who DID the telling."},
	"over": {0: "It's only a letter. Letters get lost."},
	"el1": {0: "That's the internet, dude. It's got eleven hundred of everything."},
	"el2": {0: "Tall folks argue too, son.", 2: "Anybody can draw a man in a tie."},
	"el3": {0: "That's a light, hon. It doesn't say who it's on for.", 1: "That's a very careful friend, sweetie. It doesn't say who it's for."},
	"reserved": {0: "That's only you, hon. I've got a whole town that knows him.", 1: "Well, there you go. DOT'S met him.", 2: "So he shaved. People shave."},
	"roast": {0: "That's just how you do a bird, honey.", 1: "Half price is half price, honey."},
	"suggest": {0: "THAT IS GOOD SERVICE. IT COULD BE ANYBODY.", 1: "THE DOOR WAS LOCKED. I AM NORMAL. I USE THE DOOR."},
	"bump": {0: "That's only the score. I KNOW the score."},
	"line": {0: "Yeah, same. That's how I got here."},
	"plot": {0: "That's one stone, Norbert. One isn't a class.", 1: "That's how many, dear. It isn't who sits where."},
	"score": {0: "That's just the score, man.", 1: "That could be ANYBODY'S cereal."},
	"steady": {1: "So he's a slow reader, darling."},
	"clocks": {0: "That's Dot's clock, dear. I don't go by Dot.", 1: "That's Wanda's sign, dear. I don't go by Wanda.", 2: "That's my hose, dear. You haven't asked what I go by."},
	"stars": {0: "Right, and I'm at lunch at noon. So it isn't me. That's all that says.", 1: "So he's tall?", 2: "It's a stick, man. It's a windy town."},
	"orange": {0: "Nice pillow, hon. Anybody can own a pillow."},
	"mended": {0: "That says it got fixed, hon. It doesn't say who for.", 1: "That's paint, hon. It says where I walked. It doesn't say why."},
	"ls1": {0: "That's only good manners, sir. And the chalk's for tires.", 1: "I like to be exact, sir. Nobody has to ask me to.", 3: "That's a separate matter, sir. I've paid it."},
	"ls2": {0: "A lot of places are legal, sir. I made a list.", 2: "That was so I'd know where to put it back, sir.", 3: "That's how I got away, sir. It isn't where they went."},
	"ls3": {0: "That says one item, sir. It doesn't say which.", 2: "That's where I stood, sir. It isn't what I took."},
	"onestar": {0: "That's who it wasn't.", 1: "That's how he gets up there. It isn't how it gets written down."},
	"ew_frame": {0: "I've never owned a diner, sir. That only says who I'm not.", 1: "Two dollars, sir? For him? How very kind of her. But it doesn't say who he is."},
	"ew_glass": {0: "Lots of people have a paper bag, hon.", 2: "Oh, good. I mean, that could be anybody, sweetie."},
	"ew_lights": {0: "That says we ask after you, dear. It doesn't say why.", 1: "That's for tornadoes, dear."},
	"ew_piece": {2: "THAT IS A VERY REGULAR WAY TO WRITE. IT DOES NOT SAY WHY."},
	"aisle9": {0: "Signs come down. It's a store.", 1: "Tyler's a nervous boy. He's like that about the melons."},
}

## How he's asked for it, and what's said to the ones without a line of their own. Then the same when there's nobody but him.
const ASK := ["How do you know?", "And you can show me that?", "What have you got that says so?", "Go on, then. What gave it away?"]
const ASK_ME := ["I can't only THINK it. What have I got that shows it?", "It's no good without the evidence. Which one is it?", "That's who. Now, which one of these says so?"]
const NOT_IT := ["That's true. It doesn't prove it.", "That's something. It isn't that.", "I don't see how that gets you there.", "You must have something better than that."]
const NOT_IT_ME := ["No. That one's only interesting.", "That's a clue. It isn't THE clue.", "That says something happened. It doesn't say this did."]
const LEAVES := ["I'm still gathering.", "I'd like to be wrong in private first.", "I've got a feeling, and I don't trust it. I'm going for a walk.", "It's not ready. You can't rush a file."]
const SHOUTS := ["Regular Steve", "Gleeb"] # they've only got the one volume


static func box() -> Dictionary: return Extras.box("proof")


static func tried(id: String) -> Dictionary:
	if not box().has(id): box()[id] = {"names": [], "clues": [], "cost": 0}
	return box()[id]


## Whether a name isn't enough any more.
static func asked() -> bool: return Cases.closed() >= FROM


## The stops of a case by the number they've got in clues.gd, whichever order he did them in.
static func _slot(c: Dictionary, n: int) -> int: return int(c.stops[n].get("slot", n))


## The clues that do it, the best one first, as stops.
static func proves(c: Dictionary) -> Array:
	var id := str(c.id)
	var l: Array = [] if Plus.changed(id) else c.get("proves", PROVES.get(id, []))
	if l.is_empty(): return [Clues.tell(id)]
	return l.map(func(q: int) -> int:
		for i in c.stops.size(): if _slot(c, i) == q: return i
		return q)


## What he can show: the clues he's got that say something, no more than there's room for, in an order of this town's own.
static func can_show(c: Dictionary) -> Array:
	var id := str(c.id)
	if Clues.from_memory(id): return []
	var good := proves(c)
	var l: Array = range(Cases.clues(id).x).filter(func(i: int) -> bool: return Clues.line(id, i) != "")
	if l.all(func(i: int) -> bool: return i in good) or not l.any(func(i: int) -> bool: return i in good): return []
	var r := RandomNumberGenerator.new()
	r.seed = hash([NewTown.number(), "proof", id])
	for i in range(l.size() - 1, 0, -1):
		var n := r.randi() % (i + 1)
		var was: int = l[i]
		l[i] = l[n]
		l[n] = was
	while l.size() > SHOWN: # the best one always stays
		var out := l.filter(func(i: int) -> bool: return i != good[0])
		l.erase(out[-1])
	return l.filter(func(i: int) -> bool: return i not in tried(id).clues.map(func(q: Variant) -> int: return int(q)))


## What's said to a clue that doesn't prove it.
static func no(c: Dictionary, n: int, by: String) -> String:
	var own: Dictionary = {} if Plus.changed(str(c.id)) else NO.get(str(c.id), {})
	var k := _slot(c, n)
	var s: String = c.stops[n].get("no", own.get(k, own.get(-1, ""))) if not Plus.changed(str(c.id)) else ""
	return s if s != "" else _loud(by, Fresh.of(NOT_IT_ME if by == "Norb" else NOT_IT))


static func _loud(by: String, s: String) -> String: return s.to_upper() if by in SHOUTS else s


## A ring round the one that matters, beside the names and the clues.
static func ring(id: String) -> void: tried(id)["rung"] = true


## The ones that could be crossed out: they prove nothing, and he'd still have two to choose from.
static func _spares(id: String) -> Array:
	var c := Cases.find(id)
	if Leads.told(id): # it's the false one he's after, so it's the true ones that can go
		var all := Leads.choices(id) if Leads.on(id) else []
		return [] if all.size() < 3 else all.filter(func(i: int) -> bool: return i >= 0 and i != Leads.stop(c, int(Leads.of(id).against)) and int(c.stops[i].get("slot", i)) not in Leads.of(id).get("or", []))
	var l := can_show(c)
	return [] if l.size() < 3 else l.filter(func(i: int) -> bool: return i not in proves(c))


static func spare(id: String) -> bool: return asked() and not _spares(id).is_empty()


## Crosses out a clue that proves nothing. False if there isn't one to spare.
static func rule_out(id: String) -> bool:
	var l := _spares(id)
	if l.is_empty(): return false
	tried(id).clues.append(l[0])
	return true


## Where the clue from one stop is on his list.
static func at(id: String, n: int) -> int: return Clues.got(id).find(Clues.line(id, n))


## He was wrong. It costs what it can, and never a rank. Not on Gentle, not in the main story, and not while he's still learning.
static func costs(c: Dictionary, much: int) -> int:
	if Settings.level == 0 or not asked() or Cases.part(str(c.id)) == 0: return 0
	var t := tried(str(c.id))
	var n := mini(much, mini(MOST - int(t.cost), G.cred - int(Standing.RANKS[Standing.rank()][0])))
	if n <= 0: return 0
	t.cost = int(t.cost) + n
	G.cred -= n
	return n


static func _missed(s: Story, c: Dictionary, much: int) -> void:
	var t := tried(str(c.id))
	t["missed"] = int(t.get("missed", 0)) + 1
	Clean.wrong(str(c.id))
	if int(t.missed) >= (2 if Settings.level > 0 and asked() else 1): ring(str(c.id))
	var n := costs(c, much)
	if n == 0: return
	var told := box().has("told")
	box()["told"] = 1
	s.g.ui.toast("-%d credibility" % n, "" if told else "Solving it will more than earn it back.", Color("ff8a7a"))


## Any more he could do about it that isn't an answer, from whoever's got something: [[words, func]]. He's asked again after.
static func _more(s: Story, id: String) -> Array:
	var l: Array = []
	for f: GDScript in Extras.having("naming"): l += f.call("naming", s, id)
	return l


## Who did it, and how he knows. {"done": he's got it, "first": the right name straight off, "proof": the right clue straight off}
static func solve(s: Story, c: Dictionary) -> Dictionary:
	var g := s.g
	var id := str(c.id)
	var by := str(c.at).substr(1) if str(c.at).begins_with("@") else "Norb"
	var t := tried(id)
	var deal := Cases.dealt(c).filter(func(n: int) -> bool: return n not in t.names.map(func(q: Variant) -> int: return int(q))) # which of them is on each line. One he's tried comes off
	var out := {"done": false, "first": t.names.is_empty(), "proof": false}
	var sorted := Leads.told(id) # one of his clues wasn't so, and seeing that is as good as showing the one that proves it
	if Leads.on(id) and not await Leads.sort(s, c): return out
	while not t.has("named"):
		if not t.names.is_empty() or not Clues.from_memory(id): g.ui.note(Clues.got(id), at(id, proves(c)[0]) if t.has("rung") else -1)
		var own := Ways.options(c).slice(c.q.size()) if deal.size() > 2 else [] # there may be something only he'd think of. It rules one out, and he still has to say
		var more := _more(s, id)
		s.right = deal.find(int(c.right))
		var said := await g.ask(deal.map(func(n: int) -> String: return c.q[n]) + own + more.map(func(q: Array) -> String: return q[0]) + ([LATER] if asked() else []))
		s.right = -1
		if said >= deal.size() + own.size() + more.size():
			await _later(s)
			return out
		if said >= deal.size() + own.size():
			await more[said - deal.size() - own.size()][1].call()
			continue
		if said >= deal.size():
			var off: int = deal.filter(func(n: int) -> bool: return n != int(c.right))[0]
			await Ways.solve(s, c, off)
			deal.erase(off)
			continue
		var i: int = deal[said]
		if i == int(c.right): break
		out.first = false
		deal.remove_at(said)
		t.names.append(i)
		await s.say(by, c.wrong[i])
		_missed(s, c, NAME_COSTS)
		var then := await Otherwise.wrong(s, c)
		if then == "told":
			out.done = true
			_shut(id)
			return out
		if then == "back":
			_shut(id)
			g.hush()
			g.loose()
			return out
	t["named"] = 1
	if sorted: out.proof = not t.has("off")
	elif asked() and not can_show(c).is_empty():
		if not await _show(s, c, by): return out
		out.proof = not t.has("off")
	out.done = true
	_shut(id)
	return out


## It's over, so what he tried doesn't matter any more.
static func _shut(id: String) -> void:
	box().erase(id)
	Leads.box().erase(id)


## The right name. Now, the clue. False if he'd sooner think about it.
static func _show(s: Story, c: Dictionary, by: String) -> bool:
	var g := s.g
	var id := str(c.id)
	var good := proves(c)
	if not box().has("shown"):
		box()["shown"] = 1
		g.ui.toast("Now show how you know", "Pick the clue that proves it.", UI.AMBER)
	await s.say(by, _loud(by, Fresh.of(ASK_ME if by == "Norb" else ASK)))
	while true:
		var l := can_show(c)
		if tried(id).has("rung"): g.ui.note(Clues.got(id), at(id, good[0]))
		var more := _more(s, id)
		for i in l.size(): if l[i] in good: s.right = i
		var said := await g.ask(l.map(func(i: int) -> String: return Clues.line(id, i)) + more.map(func(q: Array) -> String: return q[0]) + [LATER])
		s.right = -1
		if said >= l.size() + more.size():
			await _later(s)
			return false
		if said >= l.size():
			await more[said - l.size()][1].call()
			continue
		Sound.play("paper")
		if l[said] in good: return true
		tried(id).clues.append(l[said])
		tried(id)["off"] = true
		await s.say(by, no(c, l[said], by))
		_missed(s, c, CLUE_COSTS)
	return false


static func _later(s: Story) -> void:
	await s.say("Norb", Fresh.of(LEAVES))
	s.g.hush()
	s.g.loose()
	G.save()


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(w: String) -> void: push_error("ROBOT FAILED proof: " + w)
	for i in FROM: G.cases[Cases.LIST[i].id] = -1
	for c: Dictionary in Cases.LIST:
		if not c.has("q"): continue
		var id := str(c.id)
		var was: Variant = G.cases.get(id)
		G.cases[id] = c.stops.size()
		var l := can_show(c)
		var good := proves(c)
		if c.stops.size() > 1 and l.is_empty() and good.size() < c.stops.size(): bad.call("nothing to show in " + id)
		for i: int in good: if i < 0 or i >= c.stops.size(): bad.call("no clue %d in %s" % [i, id])
		for i in c.stops.size():
			if i in good or c.stops.size() == 1: continue
			if not c.stops[i].has("no") and not NO.get(id, {}).has(i) and not NO.get(id, {}).has(-1): bad.call("nothing's said to clue %d of %s" % [i, id])
		for i: int in NO.get(id, {}): if i in good or i >= c.stops.size(): bad.call("a line nobody hears: %d of %s" % [i, id])
		if not l.is_empty() and l.size() > 2 and not rule_out(id): bad.call("nothing to cross out in " + id)
		if not l.is_empty() and (can_show(c).size() < 2 or not can_show(c).any(func(i: int) -> bool: return i in good)): bad.call("the right one's gone from " + id)
		box().erase(id)
		if was == null: G.cases.erase(id)
		else: G.cases[id] = was
	# and what it costs
	var c := Cases.find("numbers")
	var level := Settings.level
	Settings.level = 1
	G.cred = 63
	if costs(c, 2) != 2 or costs(c, 2) != 1 or costs(c, 2) != 0 or G.cred != 60: bad.call("he's lost a rank: %d" % G.cred)
	box().erase("numbers")
	G.cred = 100
	if costs(c, 2) + costs(c, 2) + costs(c, 2) + costs(c, 1) != MOST: bad.call("it costs too much")
	box().erase("numbers")
	Settings.level = 0
	if costs(c, 2) != 0: bad.call("it costs something on Gentle")
	Settings.level = level
	if s.right != -1: bad.call("an answer's been left lying about")
