class_name Murder
extends RefCounted
## The Plumley Arms: dinner, and a murder. It runs from the case "murder", from chapter two on. Afterwards Kiran's van (bigdays.gd) goes there.
## Every night's worked out fresh by deal(), and it can always be solved: three clues fit two people, and one of those two has somebody to say where they were.
## The pages are in murder_games.gd. Extras.box("murder"): open, n (nights), solved, whole (who, with what and why), run, best (the longest run), quick (minutes left).

const ASIDES := ["ca"]
const INN := "ca_inn"
const NAMES := {"Mrs. Applegate": "ffc8a0", "Lester": "c8c8d8", "The Colonel": "e8a87a", "Lady Cordelia": "c8b0f0", "Dr. Bole": "a0d8c8", "Miss Thorn": "ff9ab8", "Baxter": "b8c4d8", "The Cook": "f0dca0"}
const LOOKS := {
	"Mrs. Applegate": {"skin": "e8c0a8", "hair": "b05a3a", "hair_style": "beehive", "dress": "3a6a5a", "glasses": "c8a040", "belly": 0.5, "tall": 0.93},
	"Lester": {"skin": "d8b098", "hair": "b8b0a8", "hair_style": "ring", "top": "f0ece4", "coat": "6a1f2a", "tie": "2a2228", "legs": "2a2a30", "belly": 0.4, "tall": 1.0},
	"The Colonel": {"skin": "e0a888", "hair": "e8e4dc", "beard": "tache", "top": "8a2a2a", "legs": "3a3a30", "badge": true, "belly": 0.9, "tall": 1.04},
	"Lady Cordelia": {"skin": "f0d8c8", "hair": "e0dcd8", "hair_style": "swan", "dress": "5a3a8a", "tall": 1.02},
	"Dr. Bole": {"skin": "8a5c40", "hair": "2a2224", "beard": "full", "coat": "3a5a52", "top": "e8e4d8", "tie": "8a6a2a", "legs": "2a3430", "glasses": "e0d8c0", "tall": 1.05},
	"Miss Thorn": {"skin": "c89070", "hair": "1c1618", "hair_style": "bun", "dress": "b02a4a", "tall": 0.96},
	"Baxter": {"skin": "e8c8b0", "hair": "2a2628", "hair_style": "short", "top": "f4f4f0", "tie": "1c1a1e", "coat": "1c1a20", "legs": "1c1a20", "tall": 1.08},
	"The Cook": {"skin": "d8a080", "hair": "c87a3a", "hair_style": "bun", "dress": "e8e4dc", "apron": "c84a3a", "hat": "toque", "belly": 0.9, "tall": 0.94}}
const PLACES := {INN: {"door": "door", "zoom": 11.5, "clock": "DINNER IS AT EIGHT. MURDER'S AT NINE", "notes": [[19.5, 22, "The door"], [19.5, 17, "The hall"], [8, 8, "The library"], [19.5, 8, "The study"], [30, 8, "The conservatory"], [8, 19, "The parlor"], [31, 19, "The kitchen"]]}}
const MEDALS := {"ca_whole": ["J'Accuse", "Who, and what with, AND why. I pointed so hard I pulled something.", "Get all three right at the murder mystery dinner."], "ca_run": ["The Great Detective", "Five in a row. They've stopped offering me SOUP.", "Catch the murderer five times running."], "ca_quick": ["Before The Main Course", "I knew. I ALWAYS know. Usually it's wrong.", "Catch the murderer with four minutes left."]}
const HATS := [["ca_topper", "Lord Plumley's Hat", "It's got a dent in the back. It's where he gets MURDERED.", "won"]]
const CASES := [
	{"id": "murder", "from": 2, "needs": ["concon"], "sticker": "print", "post": ["SAME MAN MURDERED AGAIN", "\"Every Saturday,\" say neighbors", "Lord Plumley, of the Plumley Arms, was struck down at nine o'clock on Saturday for what is thought to be the two hundredth time. Police were called, and stayed for the pie."], "title": "Same Man, Murdered Again", "lead": "A man's been murdered at the Plumley Arms every Saturday for FOUR YEARS. It's the SAME MAN.",
		"stops": [
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff knows about it. He KNOWS, and he's doing NOTHING.", "talk": [["Norb", "Sheriff. There's a man being murdered at the Plumley Arms. EVERY SATURDAY."], ["Sheriff Buckley", "Yep."], ["Norb", "And you've done NOTHING?"], ["Sheriff Buckley", "I went once. It was the cook. I had the lamb."], ["Norb", "You let her GO?"], ["Sheriff Buckley", "It's a dinner, Norbert. With actors. Take a tie."], ["Norb", "That's what they'd WANT you to think. Over LAMB."]], "story": "ca_in"}],
		"at": "@Mom", "place": "pudding", "hint": "Mom's seen everything there is on television with a body in it. I'll ask Mom.", "talk": [["Mom", "Was it nice, honey? Did you have the lamb?"], ["Norb", "I solved a MURDER. And the dead man was CRYING, Mother. Under the sheet. I saw his shoes."], ["Mom", "Oh, the poor thing."], ["Norb", "He gets murdered every week. He says he LIKES it. So why's he crying?"]],
		"q": ["It's the ONIONS. He dies next to the kitchen", "He really IS dead", "Nobody's ever told him how it ends"], "right": 2,
		"wrong": ["They were out of onions, honey. It was on the board.", "He had soup, honey. You said he had soup.", ""],
		"after": [["Mom", "Well, he's under a sheet. And then they carry him out."], ["Norb", "And his script stops on page FOUR. \"He dies.\" That's all it says."], ["Mom", "Imagine only ever getting the start of a thing."], ["Norb", "Two hundred nights. He's never found out who did it."], ["Mom", "You could call him, honey. You like telling people things."], ["Norb", "..."], ["Norb", "I told him the whole thing. It took forty minutes. He GASPED, Mother. In the right place. Nobody's EVER gasped."]],
		"truth": "Lester gets murdered at five past nine, and carried out. In four years nobody had told him who did it.", "end": "He calls on Sundays now. He's got theories. They're all wrong. They're WONDERFUL."},
]
const WHO := ["The Colonel", "Lady Cordelia", "Dr. Bole", "Miss Thorn", "Baxter", "The Cook"]
const ROOMS := ["library", "study", "conservatory", "parlor", "kitchen"]
const SHOES := ["boots", "heels", "slippers"]
const HAND := ["left", "right"]
const SMELL := ["pipe smoke", "lavender", "onions"]
## What it might have been: what it's called, what kind of dent it makes, and where it is.
const THINGS := {"ca_poker": ["the poker", "long", "It's cold. It's DUSTY. Nobody's poked with this since the summer."], "ca_trout": ["the frozen trout", "long", "It's frozen right through. He looks SURPRISED. He's had time to get over it."],
	"ca_ball": ["the bowling ball", "round", "There's dust in the finger holes. All THREE."], "ca_melon": ["the melon", "round", "Not a mark on it. I've tapped it. It's RIPE."],
	"ca_candle": ["the candlestick", "square", "There's a cobweb on it, with somebody HOME."], "ca_phone": ["the telephone", "square", "It's got fingerprints all over it. OLD ones. In JAM."]}
const DENT := {"long": "Something long", "round": "Something round", "square": "Something square"}
## Why anybody would: the words in the casebook, and how somebody else puts it.
const WHYS := [["a debt", "lost a HORSE to him, at cards. The horse was very upset."], ["the will", "was in the will. And then, on Tuesday, WASN'T."], ["a letter", "wrote him a letter once. He read it out. At BREAKFAST."], ["a recipe", "gave him a recipe for pie. He told everybody it was HIS."], ["a hat", "had a new hat, and he laughed at it. In FRONT of people."], ["a secret", "has got a secret, and he knew it. He'd started to HUM about it."]]
const MANNER := {"The Colonel": "Now look here.", "Lady Cordelia": "How very tiresome.", "Dr. Bole": "Scientifically speaking...", "Miss Thorn": "Am I a suspect? How FUN.", "Baxter": "If I may, sir.", "The Cook": "I've got pies in."}
## What he asks them. It's the same two things, and he knows it.
const ASKS := [["Where were you at nine o'clock?", "And who'd want to hurt HIM?"], ["Nine o'clock. Where were you? Don't look at the others.", "Who didn't LIKE him?"],
	["I'm asking everybody this. So it isn't rude. Nine o'clock.", "And who'd he upset?"], ["You know what's coming. Nine o'clock.", "Everybody had a reason. Who had a GOOD one?"],
	["Nine o'clock. In your own words. I'll be checking them against OTHER words.", "And whose reason would you like to tell me about?"], ["I've saved you for last. Nine o'clock.", "If you had to point. Don't POINT. Just say."]]
## Where they say they were: with somebody, and on their own.
const CLAIMS := {"The Colonel": ["The {r}. With {w}. The whole evening.", "The {r}. Alone. Nobody came in. A man's allowed."],
	"Lady Cordelia": ["In the {r}, with {w}. I was being POLITE.", "In the {r}, on my own. It was the best part of the day."],
	"Dr. Bole": ["The {r}, with {w}. That's called a control.", "The {r}. By myself. I've noted it as a weakness."],
	"Miss Thorn": ["In the {r}, with {w}! Isn't that GOOD?", "In the {r}, all by myself. Oh, that sounds TERRIBLE."],
	"Baxter": ["In the {r}, sir, with {w}. All evening.", "In the {r}, sir. By myself. I dusted it. Twice."],
	"The Cook": ["The {r}. With {w}. All evening. Ask.", "The {r}. By myself. Nobody ever comes in."]}
const CAUGHT := {"The Colonel": "Dash it. I'd have got away with it, if it weren't for the FLOUR.", "Lady Cordelia": "Yes. And I'd do it again. In better shoes.", "Dr. Bole": "I had a hypothesis. I hypothesized him with it.", "Miss Thorn": "Oh, WELL done! Yes! I hit him ever so hard!", "Baxter": "Guilty, sir. Will there be anything else?", "The Cook": "He had it coming. He put ketchup on it. On ALL of it."}

static var night := {} # tonight's: who did it, what everybody's like, what they say, and what he's found out
static var _busy := false

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("murder")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return num("whole") > 0 if id == "ca_whole" else num("best") >= 5 if id == "ca_run" else num("quick") >= 4
static func steps(st: Story) -> Array: return Murder.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)
static func minutes() -> int: return int(night.get("min", 0))


# ================================================================ who did it

## A new murder. Two of them were together, so it wasn't them. Two say they were alone in the same room, so one of those is lying.
static func deal() -> void:
	var l := WHO.duplicate()
	l.shuffle()
	var did: String = l[0]
	var other: String = l[1] # was in the room that the murderer says they were in
	var pair := [l[2], l[3]]
	var rooms := ROOMS.duplicate()
	rooms.shuffle()
	var is_ := {did: [SHOES.pick_random(), HAND.pick_random(), SMELL.pick_random()]}
	is_[pair[0]] = is_[did].duplicate() # fits just as well, but was with somebody
	for who: String in l.slice(1):
		if is_.has(who): continue
		var q: Array = is_[did].duplicate()
		var at := randi() % 3
		q[at] = [SHOES, HAND, SMELL][at].filter(func(w: String) -> bool: return w != q[at]).pick_random()
		if randf() < 0.35: # and some don't fit at all
			var b := (at + 1) % 3
			q[b] = [SHOES, HAND, SMELL][b].pick_random()
		is_[who] = q
	var where := {did: rooms[1], other: rooms[1], pair[0]: rooms[0], pair[1]: rooms[0], l[4]: rooms[2], l[5]: rooms[3]}
	var with := {pair[0]: pair[1], pair[1]: pair[0]}
	var why := {}
	var w: Array = range(WHYS.size())
	w.shuffle()
	for i in WHO.size(): why[WHO[i]] = w[i]
	var tells := {} # everybody knows about somebody else
	var round_ := WHO.duplicate()
	round_.shuffle()
	for i in 6: tells[round_[i]] = round_[(i + 1) % 6]
	var min_ := int([13, 10, 9, 8][clampi(Settings.level, 0, 3)])
	night = {"did": did, "is": is_, "where": where, "with": with, "why": why, "tells": tells, "thing": THINGS.keys().pick_random(), "min": min_, "talked": [], "clues": [], "looked": [], "machine": {}, "picks": [0, 0, 0]}


## Who it could still be, going by what he's found out: 1 fits, -1 can't be, 0 no idea yet.
static func fits(who: String) -> int:
	if who not in night.talked: return 0
	var n := 0
	for i in 3:
		if ["shoe", "hand", "smell"][i] not in night.clues: continue
		if night.is[who][i] != night.is[night.did][i]: return -1
		n += 1
	if night.with.has(who) and night.with[who] in night.talked: return -1
	if night.machine.has(who) and not night.machine[who]: return -1
	return 1 if n > 0 else 0


## A minute gone, and what he got for it.
func spend(what := "") -> void:
	night.min = maxi(minutes() - 1, 0)
	if minutes() > 0:
		g.ui.toast(what if what != "" else "A minute gone", "%d minute%s till the gong." % [minutes(), "" if minutes() == 1 else "s"], UI.AMBER)
		return
	Sound.play("boom", -8.0)
	await talk([["Mrs. Applegate", "That's the GONG, everybody! Time's up! Who DID it?"]])


## Anybody he talks to while it's going on: a minute each. Where they were, what they're like, and something about somebody else.
func suspect(who: String) -> void:
	if who in night.talked:
		var l := ["Where WERE you?"]
		if minutes() > 0 and night.machine.is_empty(): l.append("Put your thumb in this machine")
		var i := await ask(l + ["That'll be all"])
		if i == 0: await talk([[who, claim(who)]])
		elif i == 1 and l.size() == 2: await machine(who)
		return
	if minutes() <= 0:
		await talk([[who, MANNER[who]], ["Norb", "No more questions. I've got to point at somebody."]])
		return
	night.talked.append(who)
	var ask_: Array = ASKS[(night.talked.size() - 1) % ASKS.size()]
	var is_: Array = night.is[who]
	var them: String = night.tells[who]
	await talk([[who, MANNER[who]], ["Norb", ask_[0]], [who, claim(who)], ["Norb", ask_[1]], [who, "%s %s" % [them, WHYS[night.why[them]][1]]], ["Norb", "%s. %s handed. And you smell like %s." % [is_[0].capitalize(), is_[1].capitalize(), is_[2]]]])
	await spend("In the casebook: %s" % who)


static func claim(who: String) -> String:
	return CLAIMS[who][0 if night.with.has(who) else 1].format({"r": night.where[who], "w": night.with.get(who, "").replace("The ", "the ")})


func machine(who: String) -> void:
	await talk([["Norb", "It's for blood pressure. I've IMPROVED it."], [who, "Is it plugged in?"]])
	var k: float = await g.play(MurderGames.Pulse.new({"who": who, "words": claim(who)}))
	if k >= 0.5:
		var lying: bool = who == night.did
		night.machine[who] = lying
		await talk([["Norb", "It's gone right off the PAPER. You're LYING." if lying else "...Flat as a pond. It's TRUE. You were really there."]])
	else: await talk([["Norb", "It's drawn some hills. And a boat. It's having a nicer time than any of us."]])
	await spend()


## The body, the flour, the glove, and six things somebody could be hit with.
func look(id: String) -> void:
	if minutes() <= 0 and id != "ca_book":
		g.bark("There's no more TIME. It's the casebook now.")
		return
	var did: Array = night.is[night.did]
	match id:
		"ca_body":
			if "hand" in night.clues:
				g.bark("%s, and from the %s. He's still dead. He's doing it very WELL." % [DENT[THINGS[night.thing][1]], did[1]])
				return
			night.clues.append("hand")
			await talk([["Norb", "%s. Right on the back of the hat." % DENT[THINGS[night.thing][1]]], ["Norb", "And it came from the %s. So it's somebody %s HANDED." % [did[1], did[1]]], ["Norb", "...Did he just BREATHE?"]])
		"ca_flour":
			if "shoe" in night.clues:
				g.bark("%s. In FLOUR. It's the only thing in here that's not been polished." % did[0].capitalize())
				return
			if await g.play(MurderGames.Print.new()) < 0.5:
				await talk([["Norb", "It could be any shoe. It could be a WAFFLE. I'll have to go again."]])
			else:
				night.clues.append("shoe")
				await talk([["Norb", {"boots": "That's a BOOT. That's somebody who stomps.", "heels": "Heels. In flour. That's a person in a HURRY.", "slippers": "SLIPPERS. Who does a murder in SLIPPERS? Somebody comfortable."}[did[0]]]])
		"ca_glove":
			if "smell" in night.clues:
				g.bark("%s. I've stopped sniffing it. Mostly." % did[2].capitalize())
				return
			night.clues.append("smell")
			await talk([["Norb", "Somebody dropped a glove. SNFF."], ["Norb", {"pipe smoke": "Pipe smoke. And a bit of cardigan.", "lavender": "Lavender. It's either a murderer or a DRAWER.", "onions": "Onions. My eyes are WATERING. It's not feelings."}[did[2]]]])
		_:
			if id in night.looked:
				g.bark("It's been WASHED. I've written it down." if id == night.thing else THINGS[id][2])
				return
			night.looked.append(id)
			await talk([["Norb", "It's WET. Somebody's just WASHED it. Who washes %s at NINE O'CLOCK?" % THINGS[id][0].replace("the ", "a ") if id == night.thing else THINGS[id][2]]])
	await spend("Written down")


## Everything he knows, on a page.
func pages() -> MurderGames.Casebook:
	var did: Array = night.is[night.did]
	var knows := func(k: String, w: String) -> String: return w if k in night.clues else "?"
	var things: Array = THINGS.keys()
	var clues := [["HIT WITH", knows.call("hand", DENT[THINGS[night.thing][1]])], ["WHICH HAND", knows.call("hand", did[1].capitalize())], ["SHOES", knows.call("shoe", did[0].capitalize())], ["THE GLOVE", knows.call("smell", did[2].capitalize())]]
	if night.thing in night.looked: clues[0][1] = THINGS[night.thing][0].capitalize().replace("The ", "") + "!"
	var rows: Array = WHO.map(func(w: String) -> Array:
		if w not in night.talked: return [w, "?", "?", known_why(w), 0]
		var lied: String = "" if not night.machine.has(w) else " LIES" if night.machine[w] else " TRUE"
		return [w, "%s, %s, %s" % [night.is[w][0], night.is[w][1], night.is[w][2]], ("%s, with %s" % [night.where[w], night.with[w].replace("The ", "").replace("Lady ", "").replace("Miss ", "").replace("Dr. ", "")] if night.with.has(w) else "%s, alone" % night.where[w]) + lied, known_why(w), fits(w)])
	return MurderGames.Casebook.new({"clues": clues, "rows": rows, "who": WHO, "with": things.map(func(k: String) -> String: return THINGS[k][0]), "why": WHYS.map(func(q: Array) -> String: return q[0]), "help": Settings.level <= 1, "last": minutes() <= 0, "picks": night.picks,
		"best": [WHO.find(night.did), things.find(night.thing), night.why[night.did]]})


## True if he's said who did it.
func book() -> bool:
	var things: Array = THINGS.keys()
	var m := pages()
	var got := {}
	m.over.connect(func(_k: float) -> void: got.merge({"said": m.said, "picks": m.picks.duplicate()}))
	await g.play(m)
	night.picks = got.get("picks", night.picks)
	if not got.get("said", false): return false
	await accuse(WHO[night.picks[0]], things[night.picks[1]], night.picks[2])
	return true


static func known_why(who: String) -> String:
	for w: String in night.talked: if night.tells[w] == who: return WHYS[night.why[who]][0]
	return "?"


func accuse(who: String, thing: String, why: int) -> void:
	var a: bool = who == night.did
	var b: bool = thing == night.thing
	var c: bool = why == int(night.why[night.did])
	Sound.play("alert")
	await talk([["Norb", "It was YOU, %s! With %s! Because of %s!" % [who.replace("The ", "the "), THINGS[thing][0], WHYS[why][0]]], ["Mrs. Applegate", "Ooooh!"]])
	var o := box()
	o["n"] = num("n") + 1
	if a:
		o["solved"] = num("solved") + 1
		o["run"] = num("run") + 1
		o["best"] = maxi(num("best"), num("run"))
		o["quick"] = maxi(num("quick"), minutes())
		if b and c: o["whole"] = num("whole") + 1
		if num("solved") <= 3: G.cred += 2
		Sound.play("cheer")
		await talk([[who, CAUGHT[who]], [who, "It was %s, though. I went to a lot of TROUBLE." % THINGS[night.thing][0] if not b else "And it was about %s, if you must know." % WHYS[night.why[who]][0] if not c else "With %s. All of it. How did you KNOW?" % THINGS[thing][0]],
			["Mrs. Applegate", "All THREE! Nobody gets all three!" if b and c else "He's got them! Pie, everybody!"]])
		if "ca_topper" not in G.owned and num("solved") >= 3:
			G.owned.append("ca_topper")
			g.ui.toast("Lord Plumley's hat", "He's got another one. It's in the closet.", UI.GREEN)
	else:
		o["run"] = 0
		Sound.play("groan")
		await talk([[who, "ME? I never TOUCHED him!"], [night.did, CAUGHT[night.did]], ["Mrs. Applegate", "It was %s all along! With %s!" % [night.did.replace("The ", "the "), THINGS[night.thing][0]]], ["Norb", Fresh.of(["I was CLOSE. I was in the right HOUSE.", "I knew that. I was testing the ROOM.", "It's always the one I didn't POINT at."])]])
	Flyer.tell("murder", {"won": a, "n": (1 if a else 0) + (1 if a and b else 0) + (1 if a and c else 0), "tens": minutes()})
	night = {}
	G.save()


## The lights go out.
func murder() -> void:
	_busy = true
	g.lock()
	Sound.play("thunder")
	await g.ui.fade(1.0, 0.2)
	deal()
	Sound.play("scream")
	if G.place == INN: people(g.place)
	await talk([["?", "AAAAAAAGH."], ["?", "Ow. I mean. ...AAAGH."]])
	await g.ui.fade(0.0, 0.5)
	await talk([["Mrs. Applegate", "Lord Plumley! He's been MURDERED! Again!"], ["Mrs. Applegate", "Nobody leave! The gong's in %d minutes, and somebody's got to say who did it!" % minutes()]])
	g.loose()
	_busy = false
	g.ui.toast("%d minutes till the gong" % minutes(), "Every question's a minute, and so's everything I look at. The casebook's in the hall.", UI.AMBER)


# ================================================================ the Plumley Arms

static func place(key: String, p: Place) -> void:
	if key != INN: return
	p.size_up(INN, 40, 32, Color("2f3a34"), 6)
	p.tune = "cozy"
	p.house("ca", 4, 4, 32, 20, {"c": "5a4a4a", "p": 1, "rc": "3a3438", "roof": "flat"})
	p.room("ca", "The Library", 4, 4, 11, 9, Color("5a3a2a"), 1, Color("3a4a3a"), 0)
	p.room("ca", "The Study", 15, 4, 10, 9, Color("6a4a34"), 1, Color("5a3a34"), 0)
	p.room("ca", "The Conservatory", 25, 4, 11, 9, Color("a8b0a0"), 5, Color("6a8a7a"), 0)
	p.room("ca", "The Parlor", 4, 13, 10, 11, Color("7a4a4a"), 1, Color("6a3a4a"), 0)
	p.room("ca", "The Hall", 14, 13, 12, 11, Color("7a5a42"), 1, Color("4a3a5a"), 0)
	p.room("ca", "The Kitchen", 26, 13, 10, 11, Color("c8c0b0"), 5, Color("8a9a8a"), 0)
	p.gap(19, 13, 0, 2)
	p.gap(8, 13, 0, 2)
	p.gap(30, 13, 0, 2)
	p.gap(15, 8, 1, 2)
	p.gap(25, 8, 1, 2)
	p.gap(14, 18, 1, 2)
	p.gap(26, 18, 1, 2)
	p.door(19, 24, 0, {"id": "ca_door", "name": "The door", "c": "4a2a24"})
	for x: int in [6, 10, 28, 32]: p.window(x, 24, 0)
	p.ground(17, 24, 5, 8, Color("7a7468"), 7)
	p.spots = {"door": Vector3(19.5, 0, 22.4), "hall": Vector3(19.5, 0, 18.4), "kitchen": Vector3(30.4, 0, 19.4)}
	# the hall
	p.put("rug", 20.0, 17.0, 0, {"w": 5.0, "d": 3.4, "c": "7a2a34"})
	p.put("ca_lectern", 16.4, 15.2, 20, {}, u("ca_book", "The casebook", "", {"reach": 1.9}))
	p.put("ca_phone", 24.6, 14.0, 0, {}, u("ca_phone", "The telephone", "", {"reach": 1.8}))
	p.put("ca_gong", 15.2, 22.6, 60, {}, u("ca_gong", "The gong", "\"DO NOT.\" That's all it says. I've never wanted to do anything MORE."))
	p.put("ca_flour", 24.4, 20.4, 0, {}, u("ca_flour", "Something on the floor", "", {"reach": 1.9, "free": true}))
	p.put("plant", 25.2, 23.0)
	# the library
	for x: float in [5.6, 7.4, 9.2, 11.0]: p.put("shelf", x, 4.35, 0, {"of": "books", "n": int(x)})
	p.put("ca_candle", 13.4, 5.0, 0, {}, u("ca_candle", "The candlestick", "", {"reach": 1.8}))
	p.put("armchair", 6.0, 10.4, 60)
	p.put("armchair", 6.6, 7.4, 100)
	p.put("table", 5.0, 8.9, 90)
	p.put("rug", 9.0, 8.8, 0, {"w": 5.0, "d": 3.4, "c": "3a5a3a"})
	# the study
	p.put("desk", 18.0, 5.4, 0, {}, u("ca_desk", "Lord Plumley's desk", "There's a letter. \"To whom it may concern: I shall be dead by nine. Please move the car.\""))
	p.put("ca_ball", 23.4, 5.2, 0, {}, u("ca_ball", "The bowling ball", "", {"reach": 1.8}))
	p.put("filing", 15.7, 5.0, 0)
	p.put("armchair", 23.6, 10.8, 300)
	p.put("rug", 20.0, 8.6, 0, {"w": 4.4, "d": 3.0, "c": "3a4a5a"})
	p.put("picture", 21.2, 4.06, 0, {"n": 1})
	# the conservatory
	for q: Array in [[26.4, 5.2], [29.0, 5.0], [35.0, 5.4], [35.0, 11.6], [26.4, 11.6]]: p.put("plant", q[0], q[1])
	p.put("ca_melon", 32.4, 5.2, 0, {}, u("ca_melon", "The melon", "", {"reach": 1.8}))
	p.put("birdbath", 30.6, 7.4)
	p.put("bench", 34.6, 8.6, 270)
	p.put("flowerbed", 27.4, 8.8)
	# the parlor
	p.put("rug", 8.8, 18.2, 0, {"w": 5.2, "d": 3.8, "c": "8a6a4a"})
	p.put("couch", 7.6, 21.6, 180)
	p.put("armchair", 11.8, 16.6, 300)
	p.put("picture", 5.6, 13.06, 0, {"n": 2})
	p.put("hearth", 7.4, 13.7, 0)
	p.put("ca_poker", 9.8, 13.9, 0, {}, u("ca_poker", "The poker", "", {"reach": 1.8}))
	p.put("piano", 5.2, 19.6, 90, {}, u("ca_piano", "The piano", "The low D's gone. I'm not saying it MEANS anything. I'm saying it was the best one."))
	p.put("ca_glove", 11.0, 22.0, 0, {}, u("ca_glove", "A glove", "", {"reach": 1.9, "free": true}))
	# the kitchen
	p.put("stove", 28.0, 13.8, 0, {}, u("ca_stove", "The stove", "It's lamb. It smells INCREDIBLE. I'm here on BUSINESS."))
	p.put("ca_trout", 34.2, 14.0, 0, {}, u("ca_trout", "The frozen trout", "", {"reach": 1.8}))
	p.put("counter", 30.2, 13.7, 0)
	p.put("sink", 31.9, 13.7, 0)
	p.put("fridge", 35.2, 18.0, 270)
	p.put("stool", 29.6, 21.8)
	p.put("ca_ktable", 32.0, 20.6, 0, {}, u("ca_script", "Some papers", "", {"reach": 2.0}))
	for q: Array in [[9.0, 8.6], [20.0, 9.0], [30.6, 9.0], [9.0, 18.6], [20.0, 18.6], [31.0, 18.0]]: p.put("tube", q[0], q[1], 0, {"lc": "ffd8a0", "e": 0.9, "r": 7.5}, {"free": true})
	p.put("picture", 22.6, 13.06, 0, {"n": 3})
	p.put("ca_sign", 23.6, 26.4, 0)
	for x: float in [16.2, 22.8]: p.put("lamppost", x, 27.6)
	for q: Array in [[2.0, 28.4], [9.0, 28.8], [30.0, 28.6], [37.6, 28.0]]: p.put("tree", q[0], q[1], q[0] * 37.0)
	p.put("bd_van", 13.4, 28.8, 90, {}, {})


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("ca_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var wood := Color("5a3626"); var gold := Color("d8a83a"); var steel := Color("a8b0b8"); var dark := Color("1e1a1e"); var card := Color("efe6cf")
	if kind in ["ca_candle", "ca_ball", "ca_melon", "ca_trout", "ca_phone"]: # they're each on a little table
		m.size = v.call(0.9, 1.0, 0.7)
		m.box(v.call(0, 0.74, 0), v.call(0.9, 0.06, 0.7), wood, 1)
		for x: float in [-0.38, 0.38]:
			for z: float in [-0.28, 0.28]: m.box(v.call(x, 0.36, z), v.call(0.06, 0.72, 0.06), wood.darkened(0.15))
	match kind:
		"ca_candle":
			m.box(v.call(0, 0.81, 0), v.call(0.26, 0.08, 0.26), gold).bar(v.call(0, 0.84, 0), v.call(0, 1.2, 0), 0.045, gold).box(v.call(0, 1.0, 0), v.call(0.12, 0.05, 0.12), gold).cyl(v.call(0, 1.2, 0), 0.1, 0.1, 0.03, gold, 0, 0, 12).cyl(v.call(0, 1.22, 0), 0.04, 0.04, 0.2, card, 0, 0, 10).ball(v.call(0, 1.47, 0), v.call(0.025, 0.06, 0.025), Color("ffd070"), 0, 2.6)
			m.light(v.call(0, 1.5, 0.1), Color("ffd090"), 0.7, 4.0)
		"ca_ball": m.ball(v.call(0, 0.94, 0), v.call(0.18, 0.18, 0.18), Color("2a3a7a")).cyl(v.call(0, 0.76, 0), 0.12, 0.09, 0.04, gold, 0, 0, 14)
		"ca_melon": m.ball(v.call(0, 0.93, 0), v.call(0.24, 0.18, 0.18), Color("7aa04a"))
		"ca_trout": m.soft(v.call(0, 0.8, 0), v.call(0.86, 0.05, 0.4), 0.02, Color("d8ecf4")).ball(v.call(0.02, 0.88, 0), v.call(0.32, 0.08, 0.1), Color("8a9aa8")).box(v.call(-0.36, 0.88, 0), v.call(0.12, 0.2, 0.03), Color("6a7a88")).ball(v.call(0.22, 0.91, 0.08), v.call(0.025, 0.025, 0.015), dark)
		"ca_phone": m.soft(v.call(0, 0.84, 0), v.call(0.32, 0.14, 0.28), 0.04, dark).cyl(v.call(0, 0.9, 0.06), 0.08, 0.08, 0.02, gold, 0, 0, 14).bar(v.call(-0.22, 1.0, -0.04), v.call(0.22, 1.0, -0.04), 0.035, dark).ball(v.call(-0.22, 0.98, -0.04), v.call(0.06, 0.05, 0.06), dark).ball(v.call(0.22, 0.98, -0.04), v.call(0.06, 0.05, 0.06), dark)
		"ca_poker":
			m.size = v.call(0.5, 1.0, 0.4)
			m.cyl(z0, 0.2, 0.2, 0.05, dark, 0, 0, 14).bar(v.call(0, 0.05, 0), v.call(0, 0.85, 0), 0.02, steel).bar(v.call(-0.14, 0.7, 0), v.call(0.14, 0.7, 0), 0.02, steel).bar(v.call(0.13, 0.1, 0.05), v.call(0.13, 0.98, 0.0), 0.025, Color("4a4a50")).ball(v.call(0.13, 1.0, 0), v.call(0.05, 0.05, 0.05), gold)
			m.bar(v.call(-0.13, 0.1, 0.05), v.call(-0.13, 0.9, 0.0), 0.02, Color("4a4a50")).box(v.call(-0.13, 0.14, 0.05), v.call(0.16, 0.16, 0.03), Color("4a4a50"))
		"ca_lectern":
			m.size = v.call(0.8, 1.2, 0.6)
			m.cyl(z0, 0.3, 0.26, 0.07, wood, 0, 0, 14).bar(z0, v.call(0, 1.0, 0), 0.06, wood).at(v.call(0, 1.08, 0.02), v.call(24, 0, 0)).box(z0, v.call(0.76, 0.05, 0.54), wood, 1).box(v.call(-0.17, 0.045, 0), v.call(0.32, 0.03, 0.44), card).box(v.call(0.17, 0.045, 0), v.call(0.32, 0.03, 0.44), card)
			for i in 5: m.box(v.call(-0.17, 0.063, -0.15 + i * 0.07), v.call(0.24 - (i % 3) * 0.04, 0.004, 0.012), Color("6a5a4a")).box(v.call(0.17, 0.063, -0.15 + i * 0.07), v.call(0.2 + (i % 2) * 0.04, 0.004, 0.012), Color("6a5a4a"))
			m.at()
		"ca_gong":
			m.size = v.call(1.3, 1.7, 0.4)
			for x: float in [-0.6, 0.6]: m.bar(v.call(x, 0, 0), v.call(x, 1.65, 0), 0.05, wood).box(v.call(x, 0.04, 0), v.call(0.12, 0.08, 0.5), wood)
			m.bar(v.call(-0.7, 1.62, 0), v.call(0.7, 1.62, 0), 0.05, wood).at(v.call(0, 0.98, 0), v.call(90, 0, 0)).cyl(v.call(0, -0.03, 0), 0.46, 0.46, 0.05, gold, 0, 0, 24).cyl(v.call(0, 0.02, 0), 0.16, 0.12, 0.05, gold.lightened(0.2), 0, 0, 18).at()
		"ca_flour":
			m.size = v.call(1.3, 0.05, 1.0)
			for i in 9: m.cyl(v.call(sin(i * 2.4) * 0.4, 0.004 + i * 0.0006, cos(i * 2.4) * 0.3), 0.26, 0.26, 0.004, Color("f4f0e6"), 0, 0, 14)
			m.box(v.call(0.0, 0.014, 0.05), v.call(0.16, 0.004, 0.3), Color("a89a86")).box(v.call(0.0, 0.014, -0.2), v.call(0.13, 0.004, 0.1), Color("a89a86"))
		"ca_glove":
			m.size = v.call(0.5, 0.1, 0.5)
			m.soft(v.call(0, 0.04, 0), v.call(0.2, 0.06, 0.22), 0.03, Color("e8e4e0"))
			for i in 4: m.bar(v.call(-0.075 + i * 0.05, 0.04, 0.08), v.call(-0.1 + i * 0.066, 0.04, 0.25), 0.025, Color("e8e4e0"))
			m.bar(v.call(0.08, 0.04, 0.0), v.call(0.2, 0.04, 0.1), 0.028, Color("e8e4e0"))
		"ca_body": # a sheet, and two shoes
			m.size = v.call(0.9, 0.5, 2.0)
			m.soft(v.call(0, 0.02, 0.05), v.call(0.86, 0.04, 1.86), 0.015, Color("d4d2de")).ball(v.call(0, 0.12, -0.68), v.call(0.15, 0.16, 0.17), Color("eceaf0"))
			m.ball(v.call(0, 0.05, -0.16), v.call(0.31, 0.2, 0.42), Color("e4e2ea")).ball(v.call(0, 0.03, -0.12), v.call(0.38, 0.1, 0.5), Color("dedce6"))
			for x: float in [-0.13, 0.13]: m.ball(v.call(x, 0.04, 0.42), v.call(0.12, 0.13, 0.5), Color("e4e2ea"))
			for x: float in [-0.14, 0.14]: m.bar(v.call(x, 0.09, 0.85), v.call(x * 1.2, 0.1, 1.04), 0.06, Color("2a2a30")).soft(v.call(x * 1.25, 0.16, 1.1), v.call(0.13, 0.28, 0.1), 0.04, dark)
		"ca_sign":
			m.size = v.call(1.9, 1.9, 0.3)
			for x: float in [-0.8, 0.8]: m.box(v.call(x, 0.9, 0), v.call(0.1, 1.8, 0.1), wood, 1)
			m.box(v.call(0, 1.35, 0), v.call(1.9, 0.8, 0.08), Color("2a4a3a")).say(v.call(0, 1.52, 0.05), z0, "THE PLUMLEY ARMS", 0.17, Color("ffe0a0"), "title").say(v.call(0, 1.27, 0.05), z0, "DINNER. BED. MURDER.", 0.12, Color("e8e4d8")).say(v.call(0, 1.08, 0.05), z0, "no dogs", 0.1, Color("e8e4d8"), "hand")
		"ca_ktable":
			m.size = v.call(2.0, 0.9, 1.0)
			m.box(v.call(0, 0.8, 0), v.call(2.0, 0.08, 1.0), Color("c89a68"), 1)
			for x: float in [-0.88, 0.88]:
				for z: float in [-0.4, 0.4]: m.box(v.call(x, 0.38, z), v.call(0.09, 0.76, 0.09), Color("a87a4a"), 1)
			m.cyl(v.call(-0.5, 0.84, 0.05), 0.1, 0.17, 0.08, Color("f0ece4"), 0, 0, 16).cyl(v.call(-0.5, 0.9, 0.05), 0.15, 0.15, 0.012, Color("c8783a"), 0, 0, 16)
			for i in 3: m.at(v.call(0.35, 0.85 + i * 0.008, 0), v.call(0, 8 - i * 9, 0)).box(z0, v.call(0.32, 0.006, 0.44), card.darkened(i * 0.03)).at()
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "ca_topper": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.25, 0.25, 0.02, Color("1c1a22"), 0, 0, 24).cyl(Vector3(0, y, 0), 0.155, 0.165, 0.3, Color("24222c"), 0, 0, 22).cyl(Vector3(0, y + 0.02, 0), 0.162, 0.162, 0.05, Color("8a2a3a"), 0, 0, 22)
	m.box(Vector3(0.05, y + 0.2, -0.15), Vector3(0.16, 0.1, 0.05), Color("0e0d12")).bar(Vector3(-0.05, y + 0.28, 0.14), Vector3(0.08, y + 0.12, 0.17), 0.012, Color("e8c8b8")).bar(Vector3(0.06, y + 0.26, 0.15), Vector3(-0.05, y + 0.14, 0.17), 0.012, Color("e8c8b8"))
	return true


const STAND := {"The Colonel": [7.6, 16.6, 30], "Lady Cordelia": [30.6, 9.6, 330], "Dr. Bole": [20.4, 8.6, 20], "Miss Thorn": [9.4, 8.2, 60], "Baxter": [23.4, 17.4, 320], "The Cook": [29.4, 16.0, 40]}

static func people(p: Place) -> void:
	if p.key != INN: return
	for n: String in NAMES: if p.folk.has(n): p.drop(n)
	for n: String in STAND: p.person(n, STAND[n][0], STAND[n][1], STAND[n][2])
	p.person("Mrs. Applegate", 17.8, 16.4, 50)
	var dead := not night.is_empty() and G.step_id != "ca_kitchen"
	if dead and not p.things.has("ca_body"): p.put("ca_body", 20.4, 16.8, 50, {}, u("ca_body", "Lord Plumley", "", {"reach": 2.0, "y": 0.4}))
	elif not dead and p.things.has("ca_body"): p.remove("ca_body")
	if G.step_id == "ca_kitchen": p.person("Lester", 30.6, 21.4, 60)
	elif not dead: p.person("Lester", 21.6, 16.4, 320)
	p._mark_paths()


static func verb(id: String) -> String: return {"ca_door": "Ride home", "ca_book": "Open it", "ca_script": "Read them", "ca_glove": "Sniff it", "ca_flour": "Look closer", "ca_body": "Examine"}.get(id, "Examine" if THINGS.has(id) and not night.is_empty() else "")


static func use(st: Story, id: String) -> bool:
	var who := id.substr(1) if id.begins_with("@") else ""
	if who != "" and (not WHO.has(who) or G.place != INN or night.is_empty()): return false
	if who == "" and (not id.begins_with("ca_") or id not in ["ca_door", "ca_book", "ca_body", "ca_flour", "ca_glove", "ca_script"] and not THINGS.has(id)): return false
	if _busy: return true
	var c := Murder.new(st)
	if who != "":
		await c.suspect(who)
		return true
	var free := not G.step_id.begins_with("ca_")
	match id:
		"ca_door":
			if free:
				night = {}
				await st._travel("pudding", "circuit")
			else: c.g.bark("\"Nobody leave.\" She SAID. I've never been told to stay at a party before.")
		"ca_script":
			c.g.bark("It's the menu. Soup, lamb, MURDER, pie." if G.step_id != "ca_kitchen" else "It's Lester's script. I'll ask him first. It's only MANNERS.")
		_:
			if night.is_empty():
				c.g.bark({"ca_book": "It's blank. It's got a LOT of pages. They're expecting something.", "ca_flour": "Somebody's spilled some flour. The Cook says it's for LATER.", "ca_glove": "It's one glove. Who's got ONE glove? A PIRATE."}.get(id, "It's just sitting there. Like it's got nothing to HIDE."))
			elif id == "ca_book":
				if await c.book():
					if free:
						people(c.g.place)
						await c.over()
					else: st.done("ca_accused")
			else: await c.look(id)
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != INN or G.step_id.begins_with("ca_"): return false
	var c := Murder.new(st)
	var n := num("n")
	match who:
		"Mrs. Applegate":
			if not night.is_empty():
				await c.talk([["Mrs. Applegate", "%d minutes, my love! It's all in the casebook!" % minutes() if minutes() > 0 else "The CASEBOOK, my love! Who was it?"]])
				return true
			await c.talk([["Mrs. Applegate", ["You're just in time! He's about to be MURDERED!", "Oh, good, it's you. We've changed who did it.", "Sit anywhere! Not there. That's where he FALLS.", "Shh! The butler's asleep. It isn't the butler. Forget I said it.", "It's a different knife tonight. We lost the other one."][n % 5]]])
			if await c.ask(["Dim the lights", "I only came for the pie"]) == 0: await c.murder()
		"Lester": await c.talk([[["Lester", "Don't tell me. Tell me AFTER. I've got it down to two."]], [["Lester", "I do my own falling, you know."], ["Norb", "I've seen it. It's got a real thud."]], [["Lester", "I heard the whole thing last week. Through the sheet. It was the FISH."]]][n % 3])
		_:
			if not WHO.has(who): return false
			await c.talk([[who, MANNER[who]], [who, Fresh.of(["I didn't do it. It hasn't HAPPENED yet.", "I might do it tonight. We draw straws.", "I've done it four times. Never the same way twice."])]])
	return true


## Telling the dead man.
func over() -> void:
	await talk([["Lester", Fresh.of(["Well? WELL? Who was it?", "I'm dying to know. That's... I'm sorry. I say it every week."])], ["Norb", "Sit down, Lester. It starts with a footprint."], ["Lester", Fresh.of(["*gasp*", "In the FLOUR?", "Not the FISH."])]])


# ================================================================ how it goes

## Where to look next, on the first night.
static func next() -> String:
	if night.is_empty(): return "@Mrs. Applegate"
	if minutes() <= 0: return "ca_book"
	for q: Array in [["hand", "ca_body"], ["shoe", "ca_flour"], ["smell", "ca_glove"]]: if q[0] not in night.clues: return q[1]
	for w: String in ["Baxter", "Dr. Bole", "Miss Thorn", "The Colonel", "Lady Cordelia", "The Cook"]: if w not in night.talked: return "@" + w
	for k: String in THINGS: if k not in night.looked and THINGS[k][1] == THINGS[night.thing][1] and night.thing not in night.looked: return k
	return "ca_book"


func _steps() -> Array:
	var cast := func() -> void: if G.place == INN: people(g.place)
	return [
	{"id": "ca_in", "aside": true, "no_cases": true, "place": INN, "spot": "door", "turn": 180.0, "hour": 20.0, "title": ["THE PLUMLEY ARMS, 8 PM.", "Same Man, Murdered Again"], "goal": "Find the victim before nine o'clock", "sub": "I've got an HOUR. I can save him. The lady in green looks like she's in charge.", "at": "@Mrs. Applegate", "need": ["ca_told"],
		"cast": cast,
		"run": func() -> void:
			night = {}
			people(g.place)
			g.ui.fade(0.0, 0.8)
			await talk([["Mrs. Applegate", "Good EVENING! Welcome to the Plumley Arms!"], ["Norb", "Where is he? The man who gets MURDERED?"]]),
		"on": {
			"@Mrs. Applegate": func() -> void:
				await talk([["Mrs. Applegate", "That's Lord Plumley, by the stairs. We don't have stairs. We say it for the mood."], ["Norb", "He's in TERRIBLE danger."], ["Mrs. Applegate", "At nine, my love. You've got time for soup."], ["Norb", "I'm going to stand by him. I'm not going to take my eyes off him."], ["Mrs. Applegate", "That's the spirit! Oh, is it nine?"]])
				await murder()
				s.done("ca_told"),
			"@Lester": func() -> void: await talk([["Norb", "Sir. You're going to be MURDERED."], ["Lester", "I say! What a beastly thing to say to a chap!"], ["Lester", "...About five past. Watch the rug, I need the rug."]])}},

	{"id": "ca_night", "aside": true, "no_cases": true, "place": INN, "back": "hall", "goal": "Find out who did it, before the gong", "sub": "The body, the flour, the glove. Then everybody. Every question's a minute. When I know, it's the casebook, in the hall.", "at": func() -> String: return next(), "need": ["ca_accused"],
		"cast": func() -> void:
			if G.place != INN: return
			if night.is_empty(): deal()
			people(g.place),
		"on": {"@Mrs. Applegate": func() -> void:
			await talk([["Mrs. Applegate", "%d minutes, my love. Two of them'll have been together. They always are. It's one of the OTHERS." % minutes()]])}},

	{"id": "ca_kitchen", "aside": true, "no_cases": true, "place": INN, "back": "hall", "goal": "Follow the body", "sub": "They've carried him into the kitchen. He sniffed. Under the sheet. DEAD MEN DON'T SNIFF.", "at": func() -> String: return "ca_script" if G.did("ca_lester") else "@Lester", "need": ["ca_lester", "ca_read"],
		"cast": cast,
		"on": {
			"@Lester": func() -> void:
				if G.did("ca_lester"):
					await talk([["Lester", "It's good soup. It's always good soup."]])
					return
				await talk([["Norb", "You're alive."], ["Lester", "Shh. I'm not supposed to be. Soup?"], ["Norb", "You're an actor."], ["Lester", "Lester. Two hundred nights. I fall down at five past nine, and they bring me in here."], ["Norb", "You were CRYING. Under the sheet."], ["Lester", "Was I? No. Bit of dust. It's an old sheet."], ["Lester", "...They sound like they're having a lovely time in there."], ["Norb", "You all are. It's a very good murder."], ["Lester", "Is it?"], ["Lester", "I've always thought it must be."]])
				s.done("ca_lester"),
			"ca_script": func() -> void:
				if not G.did("ca_lester"):
					g.bark("There's a dead man right THERE. I'll do the papers after.")
					return
				await talk([["Norb", "It's his script. It's four pages. \"PLUMLEY: I say! Who's there?\" \"He dies.\""], ["Norb", "And then it's blank. All of it. He's drawn a little door."], ["Norb", "I need to think about this. I need my mother."]])
				s.done("ca_read")},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. It goes to the Plumley Arms, any time I like. It's somebody else every Saturday.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			night = {}
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


# ================================================================ the robot

## How many it could be, if he'd found out everything there is.
static func left_over() -> Array:
	night.talked = WHO.duplicate()
	night.clues = ["hand", "shoe", "smell"]
	return WHO.filter(func(w: String) -> bool: return fits(w) >= 0)


static func robot(g: Game) -> void:
	var c := Murder.new(g.story)
	var got := {}
	for n in 400: # it can always be worked out, and never without asking
		deal()
		var alone := WHO.filter(func(w: String) -> bool: return night.is[w] == night.is[night.did])
		if alone.size() < 2: push_error("ROBOT FAILED: the clues give it away by themselves")
		if left_over() != [night.did]: push_error("ROBOT FAILED: it could be %s, and it's %s" % [left_over(), night.did])
		if WHO.map(func(w: String) -> String: return night.tells[w]).filter(func(w: String) -> bool: return w == night.did).size() != 1: push_error("ROBOT FAILED: nobody knows why")
		got[night.did] = true
	if got.size() != 6: push_error("ROBOT FAILED: it's never some of them")
	box()["open"] = true
	await g.go("pudding", "circuit")
	if not g.place.things.has("bd_van"): push_error("ROBOT FAILED: no van")
	night = {}
	await g.go(INN, "door")
	for n in 3:
		await c.murder()
		if not g.place.things.has("ca_body"): push_error("ROBOT FAILED: nobody's dead")
		var guard := 0
		while not night.is_empty() and guard < 40:
			guard += 1
			await g.story.use(next())
		if not night.is_empty(): push_error("ROBOT FAILED: it never ended")
		if n == 1: for k: String in ["best", "run", "n"]: box()[k] = float(num(k) + 2)
	if num("solved") != 3 or not medal("ca_whole") or not medal("ca_run") or "ca_topper" not in G.owned: push_error("ROBOT FAILED: three nights, and %s" % box())
	await c.murder()
	await g.story.use("@Baxter")
	await c.machine("Baxter")
	if night.machine.is_empty(): push_error("ROBOT FAILED: the machine says nothing")
	while minutes() > 0: await c.look("ca_flour" if "shoe" not in night.clues else "ca_body" if "hand" not in night.clues else THINGS.keys().filter(func(k: String) -> bool: return k not in night.looked)[0] if night.looked.size() < 6 else "ca_glove")
	await c.accuse(WHO.filter(func(w: String) -> bool: return w != night.did)[0], "ca_phone", 0)
	if num("run") != 0: push_error("ROBOT FAILED: it doesn't mind him being wrong")
	people(g.place)
	for who: String in g.place.folk.keys(): if who != "Mrs. Applegate": await hello(g.story, who)
	await g.story.use("ca_door")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck at the inn")
