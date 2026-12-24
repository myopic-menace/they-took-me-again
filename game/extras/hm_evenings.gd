class_name HmEvenings
extends RefCounted
## SPOILERS. Once Norb has minded a house well, the next evening there is an odd one. Two for each house, and each of
## them changes what he has to do about the same list. (hm_sits.gd runs the evening, and asks this what's different.)
##
## Extras.box("homes"): eve_<home>_<id> (an odd evening that came to two stars or more).

const FACTS := [["hm_court", "Most people hide the spare key within six feet of the door. I'm not saying that to be HELPFUL. I'm saying MOVE it."],
	["@Lady With A Leash", "A dog can tell what time you'll be home by how much of your smell is LEFT. You run out at about five thirty."],
	"One letter in every thirty goes to the wrong house. Somewhere out there, a man's got all my COUPONS.",
	"There was a parrot who called a cab. It CAME. Nobody's ever explained the tip.",
	"Lightning's hotter than the sun. For about as long as it takes to say \"ow\"."]
const HATS := [["matfedora", "The Welcome Mat", "It says WELCOME. There's a spare key under the brim. Everybody KNOWS there's a key under the brim.", "won"]]
const MEDALS := {"hm_evenings": ["Twelve Odd Evenings", "I've minded six houses on the WRONG night. Twice each. Nothing died. One plant's plastic.", "See everything that can be the matter with an evening on Teaspoon Court, and come out with two stars."]}

## [id, what it's called, the P.S. on the note, what he makes of it, and what's said at the door]
const ODD := {
	"pet": [["sides", "WHO WENT FIRST", "\"P.S. HE SAYS I ALWAYS GET DONE FIRST. SO I'VE WRITTEN DOWN WHOSE TURN IT IS. DO THAT SIDE FIRST. HE CHECKS.\"", "It says LEFT, or it says RIGHT. I've got to start on the side it SAYS.",
			[["One Peterson", "Did he go first?"], ["Norb", "Half the time."], ["One Peterson", "Which half?"], ["Norb", "...The first half."], ["One Peterson", "I KNEW it."]]],
		["home", "ONE OF THEM STAYED IN", "\"P.S. I'M OUT. HE ISN'T. HE SAYS HE WON'T BE ANY TROUBLE. HE'S NEVER BEEN ANY TROUBLE. THAT'S WHAT'S WRONG WITH HIM.\"", "He's in. He's standing in front of things. If he's in the way, I'll have to ask him NICELY.",
			[["One Peterson", "Was he in your way?"], ["Norb", "He said \"after you\" eleven times. I said it twelve."], ["One Peterson", "He's never said it to ME."], ["The Other Peterson", "I've never been in FRONT of you."]]]],
	"cop": [["cans", "HE'S BEEN SAVING CANS", "\"P.S. I'VE PUT DOWN A FEW MORE CANS. I'VE BEEN HAVING A LOT OF PEACHES.\"", "That's not a few more. That's every can there IS. I'll have to go on tiptoe, the whole way.",
			[["Sheriff Buckley", "Find the cans all right?"], ["Norb", "I found SOME of them, Dale."], ["Sheriff Buckley", "A man rests easy, behind that many peaches."], ["Norb", "You could just get a better LOCK."], ["Sheriff Buckley", "I've got a lock. The peaches are for company."]]],
		["walk", "THE PRISONER'S WALKING", "\"P.S. HE WALKS IN HIS SLEEP. YOU MUSTN'T WAKE HIM. I DON'T KNOW WHY. IT'S IN THE MANUAL.\"", "He's up. His eyes are shut. He's on PATROL. I've got to keep out of his way. Or creep.",
			[["Sheriff Buckley", "Did he get far?"], ["Norb", "He did the whole house. Twice. He arrested the couch."], ["Sheriff Buckley", "What for?"], ["Norb", "Lying down in a public PLACE."], ["Sheriff Buckley", "...That's a good arrest."]]]],
	"qui": [["honest", "THE PARROT'S RIGHT", "\"P.S. DEWEY HAS EATEN THE LIST. I HAVE HAD A WORD. HE HAS PROMISED TO TELL THE TRUTH UNTIL ELEVEN.\"", "The list's all beak marks. I've got to do what the PARROT says. This is how it starts.",
			[["Ms. Quill", "Did he tell the truth?"], ["Norb", "Every word. It was HORRIBLE. He told me about my posture."], ["Dewey", "SHOULDERS!"], ["Ms. Quill", "He may go back to lying now."], ["Dewey", "THANK YOU, MR. PLUNKETT!"], ["Norb", "...Was that a lie?"]]],
		["wet", "THE VOWELS RAN", "\"P.S. I AM SORRY ABOUT THE NOTE. IT HAS BEEN IN THE RAIN. THE CONSONANTS WERE IN WATERPROOF INK. THE VOWELS WERE NOT.\"", "She's got two kinds of ink. The vowels have come OFF. That's all right. I read that way ANYWAY.",
			[["Ms. Quill", "You managed the note."], ["Norb", "I only got one wrong. I thought it said \"DUST THE RILE\"."], ["Ms. Quill", "And did you?"], ["Norb", "I dusted EVERYTHING. In case one of them was riled."]]]],
	"led": [["two", "THERE'S A FRIEND STAYING", "\"P.S. DUCHESS HAS A GENTLEMAN FRIEND STAYING. HE'S VERY WELL BEHAVED. YOU WON'T EVEN SEE HIM.\"", "There's two collars. There's TWO of them. One's in front of me. So where's... oh, he's BEHIND me.",
			[["Lady With A Leash", "Did they get on?"], ["Norb", "They took it in TURNS. One had the blanket, and the other one had my belt."], ["Lady With A Leash", "That's Baron. He's shy, hon."], ["Norb", "I'm holding my pants UP. How's that shy?"]]],
		["storm", "SHE DOESN'T LIKE THUNDER", "\"P.S. THERE'S A STORM COMING, HON. SHE'LL HIDE. SHE THINKS IF SHE CAN'T SEE IT, IT CAN'T SEE HER. DON'T TELL HER.\"", "She's INVISIBLE. And she's HIDING. I'll have to listen for the collar. It shakes when she does.",
			[["Lady With A Leash", "How was she in the storm?"], ["Norb", "She was under the bed. I said it was only weather. She put her chin on my foot."], ["Norb", "I don't like it either."], ["Lady With A Leash", "She knows, hon. That's why she let you find her."]]]],
	"jog": [["signs", "HE'S STARTED READING THE SIGNS", "\"P.S. I'M DOING WHAT THE SIGNS SAY TONIGHT! IT'S THE LAW! BUT I CAN ONLY GO LEFT! SO IF I RING, TELL ME HOW MANY LEFTS IT IS!\"", "It's just TURNING. You face a way, and you keep going left till you're facing the way you want.",
			[["Jogging Man", "I obeyed EVERY sign!"], ["Norb", "How many lefts is that?"], ["Jogging Man", "A hundred and six! I'm dizzy, and I'm LEGAL!"]]],
		["sort", "EVERYBODY ELSE'S MAIL", "\"P.S. THEY'VE STARTED SENDING ME THE NEIGHBORS' MAIL AS WELL! THERE WASN'T ANY ROOM FOR IT AT THEIRS! JUST PUT IT WITH WHOEVER IT SOUNDS LIKE!\"", "The addresses have rubbed off. I've got to work out whose it is from what it IS. That's not snooping. That's SORTING.",
			[["Jogging Man", "You sorted it!"], ["Norb", "I know things about this street, now. The Sheriff gets a magazine about FISH. It's got a letters page. He's ON it."], ["Jogging Man", "Is there one for me?"], ["Norb", "There's a postcard. It's from you. You're having a lovely TIME."]]]],
	"kid": [["opposite", "OPPOSITE NIGHT", "\"P.S. IT'S OPPOSITE NIGHT. IT'S BEEN OPPOSITE NIGHT SINCE BREAKFAST. I SAID HE COULDN'T. THAT WAS MY MISTAKE.\"", "Warm's cold. Cold's warm. If he says I'm FREEZING, I'm standing on it.",
			[["Some Kid", "I had a terrible time. You were terrible at it. Don't come back."], ["Norb", "..."], ["Norb", "I didn't like it either, kid."], ["Some Kid's Mom", "That's the nicest thing he's ever said to anybody."]]],
		["moves", "HE KEEPS MOVING THEM", "\"P.S. HE'S WORKED OUT HE CAN HIDE THINGS TWICE.\"", "He moves them. While I'm LOOKING. That's not in the rules. ...I'd have done it, though.",
			[["Some Kid", "You're good. I moved the rock four times."], ["Norb", "I know. I could hear you laughing."], ["Some Kid", "That was a decoy laugh."], ["Norb", "...It was a really good one."]]]]}
const PEACHES := [Vector3(26.0, 0, 12.6), Vector3(27.6, 0, 11.2), Vector3(29.6, 0, 11.6), Vector3(31.2, 0, 10.0), Vector3(29.4, 0, 10.0), Vector3(26.6, 0, 8.2), Vector3(26.4, 0, 6.8), Vector3(31.0, 0, 7.4), Vector3(30.8, 0, 6.6)]
const PATROL := [Vector3(28.5, 0, 12.0), Vector3(26.0, 0, 10.8), Vector3(26.4, 0, 7.4), Vector3(26.4, 0, 10.6), Vector3(30.2, 0, 11.4), Vector3(31.4, 0, 7.4), Vector3(31.6, 0, 10.6)]
## What the parrot says when he's telling the truth.
const TRUTH := {"hm_q_desk": "HER DIARY'S OPEN! SHUT IT!", "hm_q_shelf": "ONE BOOK'S IN BACKWARDS!", "hm_q_drums": "THE SNARE'S TOO TIGHT!", "hm_q_poster": "THE POSTER'S FALLING OFF!", "hm_q_rule": "THE RULE'S ALL DUSTY!", "hm_dewey": "ONE SEED! FOR DEWEY! THAT'S TRUE, TOO!"}
const DENS := {"hm_l_couch": "under the couch", "hm_l_bed": "under her own bed", "hm_l_tv": "behind the television", "hm_l_treats": "in the kitchen, by the jar"}
const SCARED := ["?den", "She's hiding. Listen for the collar.", "", "She's still under there. I can hear her being SMALL."]
## [what the sign says, how many lefts that is]
const SIGNS := [["\"It says NO LEFT TURN! RIGHT ONLY! How many lefts is a RIGHT?\"", 3], ["\"It says GO BACK! WRONG WAY! How many lefts till I'm facing BACK?\"", 2], ["\"It says LEFT LANE MUST TURN LEFT! That's me! How many is that?\"", 1], ["\"It says YOU ARE HERE! There's an arrow! It goes all the way ROUND!\"", 4], ["\"I turned left at a sign that said DON'T! How many MORE till I'm how I was?\"", 3], ["\"I went right! By ACCIDENT! I've never BEEN right! How do I undo it?\"", 1], ["\"I've done two lefts, and there's a cow! I want to be how I was before the COW!\"", 2]]
## [what it is, whose it is, and two people it isn't for]
const MAIL := [["\"FIFTY SHADES OF GRAY SHIRT. BUY ONE, GET THE SAME ONE.\"", "The Petersons", "Some Kid", "Miles"], ["\"PILLOW OF THE MONTH. THIS IS YOUR SEVENTH.\"", "Sheriff Buckley", "Ms. Quill", "The Petersons"], ["\"DRUMSTICKS (QUIET). ONE PAIR. PLAIN WRAPPER.\"", "Ms. Quill", "Sheriff Buckley", "Miles"], ["\"A PORTRAIT OF YOUR PET! WE'VE SENT THE FRAME. WE COULDN'T FIND THE PET.\"", "Lady With A Leash", "Some Kid", "The Petersons"], ["\"DEAR AGENT. HERE'S YOUR DECODER. EAT YOUR CEREAL.\"", "Some Kid", "Sheriff Buckley", "Lady With A Leash"], ["\"INSOLES. LEFT FOOT ONLY. EXTRA THICK.\"", "Miles", "The Petersons", "Ms. Quill"], ["\"FISH AND HOW TO TALK TO THEM. ISSUE 40. YOUR LETTER'S ON PAGE 6.\"", "Sheriff Buckley", "Lady With A Leash", "Some Kid"], ["\"TWO TWIN BEDS. FOR TWINS. SOLD AS A PAIR. BY A PAIR.\"", "The Petersons", "Miles", "Ms. Quill"], ["\"YOUR OVERDUE NOTICE IS OVERDUE.\"", "Ms. Quill", "Some Kid", "Miles"], ["\"SQUIRRELS! THE BOX SET. NO REFUNDS IF NOTHING'S WATCHING.\"", "Lady With A Leash", "The Petersons", "Sheriff Buckley"], ["\"YARN, RED, ONE MILE. FOR 'SCHOOL'.\"", "Some Kid", "Ms. Quill", "Lady With A Leash"], ["\"CONGRATULATIONS! YOU CAME FIRST! AGAIN! WAS ANYBODY ELSE THERE?\"", "Miles", "Sheriff Buckley", "Lady With A Leash"]]

static var _letter := -1

var sit: HmSits
var id := "" # which one it is
var row: Array = []
var left := 6.0 # till the next odd thing
var at_ := 0 # where the sleepwalker's got to
var den := "" # what she's hiding under
var ding := 0.0
var still := 0.0
var heard := "" # the last thing the parrot said, for whoever was in the other room


static func been(k: String, which: String) -> bool:
	return Homes.at("eve_%s_%s" % [k, which]) > 0


static func seen() -> int:
	var n := 0
	for k: String in ODD: n += ODD[k].filter(func(q: Array) -> bool: return been(k, q[0])).size()
	return n


static func total() -> int:
	return ODD.size() * 2


static func medal(which: String) -> bool:
	return which == "hm_evenings" and seen() == total()


## What's different tonight, or null. An ordinary one has to have gone well first.
static func tonight(t: HmSits) -> HmEvenings:
	if HmSits.stars(t.k) < 2: return null
	var l: Array = ODD[t.k].filter(func(q: Array) -> bool: return not been(t.k, q[0]))
	if l.is_empty():
		var i := Homes.at("sat_" + t.k) % 3 # and after that, it could be either, or neither
		if i == 2: return null
		l = [ODD[t.k][i]]
	var e := HmEvenings.new()
	e.sit = t
	e.row = l[0]
	e.id = l[0][0]
	return e


func by(a: float, b: float) -> float:
	return Settings.by(a, b)


## The lights are still out. He hasn't come in yet.
func ready() -> void:
	var p := sit.g.place
	match id:
		"home": p.person("The Other Peterson", 16.2, 11.6, 0)
		"cans":
			for i in PEACHES.size(): p.put("hm_cans", PEACHES[i].x, PEACHES[i].z, i * 40.0, {}, {"id": "hm_peach_%d" % i, "name": "Cans", "free": true, "reach": 0.0})
		"walk": left = 4.0
		"two": Homes.ghost(p, "Baron", p.nearest_free(Vector3(15.0, 0, 27.4)), "4a8ae0")
		"storm": left = 9.0
		"moves": left = 10.0


func done() -> void:
	var p := sit.g.place
	for i in PEACHES.size():
		if p.things.has("hm_peach_%d" % i): p.remove("hm_peach_%d" % i)
	p.drop("Baron")


## It went well. That's one more off the rack.
func stamp(n: int) -> void:
	if n < 2 or been(sit.k, id): return
	Homes.put("eve_%s_%s" % [sit.k, id])
	G.points += 2
	sit.g.ui.toast("An odd evening: %s" % row[1], "%d of %d. They'll have thought of something else by TOMORROW." % [seen(), total()], UI.AMBER)
	if seen() == total(): await sit.s._new_hat("matfedora")


# ================================================================ while it's going on

func each(dt: float, out: bool) -> void:
	var g := sit.g
	left -= dt
	match id:
		"home": _stands(dt)
		"walk": _walks(dt)
		"storm": _storm(dt, out)
		"honest":
			if left <= 0.0 and not sit.want.is_empty():
				left = by(4.0, 5.5)
				tells()
		"moves":
			if left > 0.0: return
			left = by(13.0, 9.0)
			for q: Dictionary in sit.want:
				if sit.hand == q.what or g.place.things[q.from].at.distance_to(g.norb.position) < 2.4: continue
				var free := range(HmSits.NOOKS.size()).filter(func(i: int) -> bool: return not sit.want.any(func(o: Dictionary) -> bool: return o.from == "hm_n_%d" % i))
				q.from = "hm_n_%d" % free.pick_random()
				Sound.play("rustle")
				g.ui.bark(g.place.folk["Some Kid"], ["I've MOVED %s.", "Forget where you were looking for %s.", "Intel's old. %s's gone somewhere else."].pick_random() % q.what, Color("ffd080"))
				sit.bother = 2.5
				return


## The parrot, with the one that's most pressing.
func tells() -> void:
	var l := sit.want.duplicate()
	if l.is_empty(): return
	l.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.left < b.left)
	at_ += 1
	var q: Dictionary = l[at_ % l.size()]
	Sound.play("chitter", -6.0)
	heard = TRUTH[q.w[0]]
	sit.g.ui.bark(sit.g.place.things["hm_dewey"].node, heard, Color("a8e08a"), 2.1)


func _to(who: Person, to: Vector3, pace: float, dt: float) -> bool:
	who.speed = 0.0
	var way := sit.g.place.path(who.position, to)
	if way.size() < 2 or who.position.distance_to(to) < 0.4: return true
	var v := way[1] - who.position
	v.y = 0.0
	who.position += v.limit_length(pace * dt)
	who.speed = pace
	who.turn(atan2(v.x, v.z))
	return false


## He's in, and he's in front of it.
func _stands(dt: float) -> void:
	var p := sit.g.place
	var who: Person = p.folk["The Other Peterson"]
	p.things["@The Other Peterson"].reach = 0.0
	if left <= 0.0:
		left = by(11.0, 8.0)
		var l: Array = sit.want.map(func(q: Dictionary) -> String: return "hm_p_%s_b" % q.w[0])
		if l.is_empty() or randf() < 0.3: l = ["hm_p_couch_b", "hm_p_tv_b", "hm_p_bed_b"]
		den = l.pick_random()
	if den != "": _to(who, p.nearest_free(p.things[den].at + Vector3(0, 0, 0.7)), 1.7, dt)


func _walks(dt: float) -> void:
	var g := sit.g
	var who: Person = g.place.folk["Regular Steve"]
	if left > 0.0: # tucked in again. It won't last
		_to(who, g.place.nearest_free(Vector3(32.0, 0, 7.0)), 1.4, dt)
		return
	if _to(who, g.place.nearest_free(PATROL[at_ % PATROL.size()]), by(1.0, 1.3), dt): at_ += 1
	still -= dt
	if still <= 0.0:
		still = 5.0
		g.ui.bark(who, ["ZZZ. MOVE ALONG. ZZZ.", "ZZZ. NOTHING TO SEE. MY EYES ARE SHUT.", "ZZZ. LICENSE AND REGISTRATION, COUCH.", "ZZZ. I AM IN THE CORN."].pick_random(), Color("a8c0ff"))
	if who.position.distance_to(g.norb.position) < by(0.8, 1.0) and not g.norb.sneaking:
		left = by(13.0, 9.0)
		still = left
		Sound.play("bonk")
		g.ui.bark(who, ["I AM AWAKE. I DID IT. WHAT WAS IT.", "WHO PUT THIS HOUSE HERE. WAS IT ME."].pick_random())
		sit._again()


func _storm(dt: float, out: bool) -> void:
	var g := sit.g
	if left <= 0.0 and not out:
		left = by(22.0, 17.0)
		Sound.play("thunder")
		g.stage.shake = 0.12
		if sit.hand != "":
			g.bark("I JUMPED. I've dropped %s. It's gone back where it WAS. I don't ask how, in this house." % sit.hand)
			sit.hand = ""
		if den == "":
			den = (DENS.keys() as Array).pick_random()
			var w := SCARED.duplicate()
			w[0] = den
			w[2] = "She's %s. \"It's only WEATHER, Duchess.\" It's gone quiet. She's leaning on me." % DENS[den]
			sit._ask(w)
	if den != "" and not sit.want.any(func(q: Dictionary) -> bool: return q.w[1] == SCARED[1]): den = ""
	var d: Person = g.place.folk.get("Duchess")
	if d == null: return
	g.place.things["@Duchess"].reach = 0.0
	if den == "":
		_to(d, g.place.nearest_free(g.norb.position + Vector3(0.6, 0, 0.5)), 1.6, dt)
		return
	_to(d, g.place.nearest_free(g.place.things[den].at), 4.0, dt)
	ding -= dt
	if ding <= 0.0:
		ding = by(1.8, 2.6)
		Sound.play("ding", -14.0, 1.9)
		g.ui.bark(g.place.things[den].node, "(ding ding ding)", Color("ff9ac8"), 1.1)


# ================================================================ what it does to the list

## What's written for this one, on the note.
func written(q: Dictionary) -> String:
	match id:
		"sides": return q.w[1] if q.a != q.b else ("RIGHT: " if q.get("first", "a") == "b" else "LEFT: ") + q.w[1]
		"honest": return "(there's a beak mark here)"
		"wet":
			var out := ""
			for c: String in q.w[1]: out += "" if c.to_lower() in ["a", "e", "i", "o", "u"] else c
			return out
	return q.w[1]


## True if he can't get on with it.
func stops(q: Dictionary, thing: String) -> bool:
	var g := sit.g
	if id == "sides" and q.a == q.b and not thing.ends_with("_" + q.get("first", "a")):
		q.left -= 3.0
		Sound.play("bonk", -6.0)
		g.bark(["Wrong Peterson. He'd have been THRILLED. That's the problem.", "No. It's the OTHER one's turn. It says so.", "That's cutting in LINE. In his own HOUSE."].pick_random())
		return true
	if id == "home" and thing.ends_with("_b"):
		var who: Person = g.place.folk["The Other Peterson"]
		if who.position.distance_to(g.place.things[thing].at) < 1.5 and den == thing:
			g.ui.bark(who, ["Oh! Sorry. After you.", "Am I in the way? He always says I'm in the way.", "I was only looking at it."].pick_random(), UI.AMBER)
			den = ["hm_p_couch_b", "hm_p_tv_b", "hm_p_bed_b"].filter(func(o: String) -> bool: return o != thing).pick_random()
			left = by(9.0, 7.0)
			if q.a != q.b: q.pair += 3.0
			return true
	return false


## The mail's got to go to somebody.
func sorts() -> void:
	if _letter < 0: _letter = randi() % MAIL.size()
	_letter = (_letter + 1) % MAIL.size()
	var m: Array = MAIL[_letter]
	var l: Array = m.slice(1)
	l.shuffle()
	await Homes.say(sit.s, [["Norb", m[0]]])
	if l[await Workshop.choose(sit.s, l)] == m[1]: sit.g.bark(["That's them. That's them ALL over.", "Obviously. I'd know that person ANYWHERE.", "In the pile. That's what they get for having a PERSONALITY."].pick_random())
	else: _longer("It isn't, is it? It's for %s. I've got to go and get it BACK." % m[1])


## However many lefts it is.
func turns() -> void:
	var q: Array = SIGNS[Workshop._next("signs", SIGNS.size())]
	Sound.play("beep")
	await Homes.say(sit.s, [["Jogging Man", q[0]]])
	var i := await Workshop.choose(sit.s, ["\"One left, Miles.\"", "\"Two lefts, Miles.\"", "\"Three lefts, Miles.\"", "\"Four lefts, Miles.\""])
	if i + 1 == q[1]: sit.g.bark(["He's done it. I heard him LEAN.", "That's right. I mean it's LEFT. You know what I mean.", "He says thank you. He's saying it going round a CORNER."].pick_random())
	else: _longer("That was %d, wasn't it? He's facing a HEDGE. He says it's a very nice hedge." % q[1])


func _longer(why: String) -> void:
	sit.clock = maxf(0.0, sit.clock - 6.0)
	Sound.play("bad", -6.0)
	sit.g.bark(why)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "matfedora": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.28, 0.28, 0.03, Color("a87a44"), 4, 0, 20).cyl(Vector3(0, y + 0.01, 0), 0.165, 0.15, 0.12, Color("a87a44"), 4, 0, 16)
	m.cyl(Vector3(0, y + 0.012, 0), 0.171, 0.168, 0.05, Color("3a2a1e"), 0, 0, 16)
	m.box(Vector3(0, y + 0.036, 0.168), Vector3(0.2, 0.05, 0.012), Color("f0e4c8"))
	for i in 7: m.box(Vector3(-0.078 + i * 0.026, y + 0.036, 0.175), Vector3(0.014, 0.03, 0.004), Color("3a2a1e"))
	m.at(Vector3(0.19, y - 0.045, 0.2), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.028, 0.028, 0.012, Color("f0c850"), 0, 0.4, 12).at()
	m.box(Vector3(0.19, y - 0.115, 0.206), Vector3(0.014, 0.09, 0.012), Color("f0c850"), 0, 0.4).box(Vector3(0.204, y - 0.145, 0.206), Vector3(0.026, 0.012, 0.012), Color("f0c850"), 0, 0.4)
	return true


## Every odd evening there is, minded well, and one more after that.
static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the odd evenings: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	for k: String in Homes.ORDER + ["sev"]:
		for q: String in ["open_", "done_"]: Homes.put(q + k)
	for k: String in ["cell", "padded", "hq", "log", "sits", "seventh"]: Homes.put(k)
	Homes.put("home", 2)
	Homes.put("report", HmReports.REPORTS.size())
	for k: String in Homes.ORDER:
		Homes.put("sit_" + k, 2)
		Homes.put("sat_" + k)
	await g.go("hm_court", "sev")
	g.ui.fade(0.0, 0.0)
	for n in 13:
		var k: String = Homes.ORDER[n / 2 % 6]
		var was := seen()
		await HmSits.start(s, k)
		var t := HmSits.on
		if not need.call(t != null and g.place.inside_house == k and (t.odd != null or n == 12), "an ordinary evening at " + k): return
		var name_ := t.odd.id if t.odd else "ordinary"
		t.long = 50.0
		var i := 0
		while HmSits.on != null or g.busy > 0:
			i += 1
			if g._robot.film != "" and i in [240, 700]: await g._robot.snap("odd-%s-%s-%d" % [k, name_, i])
			if g.busy == 0 and HmSits.on != null and i % 120 == 0: await HmSits.on.mime()
			await g.get_tree().process_frame
			if not need.call(i < 20000, "never finished minding %s (%s)" % [k, name_]): return
		if not need.call(g.busy == 0 and G.place == "hm_court" and seen() == mini(was + 1, total()), "%s (%s) didn't count" % [k, name_]): return
		if not need.call(not g.place.folk.has("Baron") and not g.place.things.has("hm_peach_0"), "something's been left behind at " + k): return
		print("EVENING ", k, " ", name_)
	need.call(medal("hm_evenings") and "matfedora" in G.owned, "only %d odd evenings" % seen())
