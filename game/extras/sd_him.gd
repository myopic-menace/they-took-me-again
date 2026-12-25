class_name SdHim
extends RefCounted
## Everybody But You-Know-Who. A note on the sidewalk: the whole town's doing something on Wednesday, and one man's not to hear about it. Norb goes
## around to everybody he's ever helped, and asks them who the poor guy is. It's what the other missions lead to: whoever he's helped is in it.
## It's only for after the last case (G.flags.party). They surprised him once. They've learned.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_him"): asked [who, in turn], knows (who it is), why (his theory), t (when he found that out), here (he's come out of the bush),
## met [whom he's talked to there], bell (it's rung), in (the chair's been turned around), k.

const SIDE := {"id": "sd_him", "n": 14, "ahead": true, "title": "Everybody But You-Know-Who", "sticker": "question",
	"lead": "\"WEDNESDAY, EIGHT O'CLOCK. EVERYBODY BUT YOU-KNOW-WHO. NOT A WORD TO HIM.\" I DON'T know who. And what did he DO?",
	"truth": "They held it without me, so I wouldn't have to come. I can't think of anything more POLITE. I've been trying since Wednesday."}
const FACTS := ["A secret's safe with three people. After that it's a NEWSLETTER.", "The best seat at a party is the one nearest the coats. Every spy knows that. So does every AUNT."]
const NEED := 3 # how many he's got to ask
const HOME := [15.4, 37.2]
const MID := Vector2(12.4, 37.0) # in Pocket Park, from its corner, as everything is here
const BUSH := Vector2(19.6, 41.9)
const CHAIR := Vector2(16.0, 42.3)
const FAR := 26.0 # any further off than this and he's left
const OUT := ", out for the evening"
const PENCIL := ["\"BRING: LIGHTS, FOR THE BIG TREE.\"", "\"BRING: BREAD. THERE'S SIX DUCKS.\"", "\"BRING: A SWEATER. THERE'S NO ROOF ON IT.\""] # on the back of the first three notes he's shown

## Everybody he can ask: which mission it was, what to talk to, where that is, what they say, whose note they've got, and what he's learned about him
const WHO := {
	"Some Kid": {"of": "sd_stand", "id": "sd_stand", "at": "sd_stand", "where": "the kid with the lemonade stand",
		"says": [["Some Kid", "NO."], ["Norb", "I haven't finished ASKING."], ["Some Kid", "It's not a party."], ["Norb", "I never said it was a party."], ["Some Kid", "GOOD. Because it isn't one."], ["Norb", "(\"Not... a... party.\" That rules out parties.)"],
			["Some Kid", "And there's no balloons at it! Because they go BANG, and he goes in the closet!"], ["Norb", "WHO does?"], ["Some Kid", "...We're closed."]],
		"own": [["Some Kid", "Mine's under the table! I'm sitting on it!"]], "got": "He doesn't do balloons. They go BANG, and he goes in the closet.", "short": "He goes in the closet if there's a balloon."},
	"Gunnar": {"of": "sd_whoever", "id": "@Gunnar", "at": "sh_fl_door", "where": "Gunnar, at the flower shop",
		"says": [["Gunnar", "You-know-who. Yes. A fine man."], ["Norb", "WHO is?"], ["Gunnar", "You know who."], ["Norb", "I DON'T."], ["Gunnar", "No. That is what is fine about him."], ["Norb", "Who are those flowers for? They're TINY."], ["Gunnar", "For a man who does not like a fuss. So, a small fuss. So he can say he didn't see it."],
			["Norb", "Is that HIM?"], ["Gunnar", "I have said nothing. In two languages."]],
		"own": [["Gunnar", "Mine is in the register. With the money. So it is serious."]], "got": "He doesn't like a fuss. So they've got him very SMALL flowers.", "short": "He doesn't like a fuss."},
	"Ansel": {"of": "sd_key", "id": "@Ansel", "at": "sh_ck_door", "where": "Ansel, at the clock shop",
		"says": [["Ansel", "You-know-who? Oh! That's... the clock."], ["Norb", "WHICH clock?"], ["Ansel", "He knows which."], ["Norb", "What's that one for? You've painted four minutes on it. In RED."],
			["Ansel", "Well, that's how long he stays, at a thing. Somebody rings a bell, and then he can go home, and no hard feelings."], ["Norb", "Who goes to a thing for FOUR MINUTES?"], ["Ansel", "I thought it was plenty. I'm generally not there yet."]],
		"own": [["Ansel", "Mine's here somewhere. I'd put it down as SEVEN. In pen."]], "got": "He stays four minutes. They're going to ring a BELL for him, so he can leave.", "short": "He never stays more than four minutes."},
	"Delmar Fitch": {"of": "sd_four", "id": "@Delmar Fitch", "at": "@Delmar Fitch", "where": "Delmar, at the football field",
		"says": [["Delmar Fitch", "That's a football play. You-know-who goes long."], ["Norb", "And who's THAT?"], ["Delmar Fitch", "Nobody ever knew. It was a confusing game."], ["Norb", "What are you doing with your HANDS?"], ["Delmar Fitch", "Practicing. He can't take clapping. It goes off all around him. So we don't clap. We do this. With the fingers."],
			["Norb", "(It's a whole man, wiggling his fingers at me, and there's no noise at all.)"], ["Norb", "(...It's actually very nice.)"]],
		"own": [["Delmar Fitch", "Mine's in my boot. It's where I keep what I can't lose."]], "got": "He can't take clapping. So they're all going to wiggle their FINGERS at him.", "short": "He can't stand being clapped at."},
	"Harlan": {"of": "sd_dog", "id": "@Harlan", "at": "cv_old_door5", "where": "Harlan, at Golden Hours",
		"says": [["Harlan", "Can't help you. Colonel. Don't look at him."], ["Norb", "The DOG knows?"], ["Harlan", "He's on the gate. But he's got an honest face, so I've told him to point it the other way."], ["Norb", "What's he guarding?"],
			["Harlan", "A chair. It goes right by the way out, and it faces the way out. Nobody sits in it but the one fella."], ["Norb", "What if he doesn't COME?"], ["Harlan", "He won't. It's still his chair."]],
		"own": [["Harlan", "Colonel's got ours. It's a bit damp."]], "got": "There's a chair for him. It faces the way OUT. Nobody else gets to sit in it.", "short": "He has to have the chair by the door."},
	"Clement Abernathy": {"of": "sd_stood", "id": "@Clement Abernathy", "at": "@Clement Abernathy", "where": "Clement, on his bench in the park",
		"says": [["Clement Abernathy", "You-know-who? I believe he moved away."], ["Norb", "WHO did?"], ["Clement Abernathy", "I'm a poor liar, young man. Estelle did the lying. Every birthday she'd tell me it was a surprise, and every birthday it was socks."], ["Norb", "You've got her CAMERA out."],
			["Clement Abernathy", "Just for the one picture. From a good long way off, with some town in front. He'd sooner not know he was in it."]],
		"own": [["Clement Abernathy", "Mine's in the camera case. Next to her shopping list."]], "got": "There'll be one photograph. From a long way OFF, so he doesn't mind.", "short": "He doesn't like having his picture taken."},
	"Ms. Whitlock": {"of": "sd_career", "id": "@Ms. Whitlock", "also": ["@Theo", "@Priya", "@Oscar"], "at": "cv_elem_gate", "where": "the kids at the elementary school (8 to 4)",
		"says": [["Ms. Whitlock", "Class? What do we say?"], ["Theo", "Never HEARD of him!"], ["Oscar", "He's got a HAT!"], ["Ms. Whitlock", "Oscar."], ["Norb", "What KIND of a hat?"], ["Priya", "We can't say. It's rule one. \"Nobody mention the hat.\""], ["Norb", "There's RULES?"], ["Priya", "How do you KNOW there's rules?"], ["Norb", "...That was very good. Who TAUGHT you that?"], ["Priya", "You did."]],
		"own": [["Ms. Whitlock", "Ours is on the board. We've put the map of Ohio over it."]], "got": "He's got a hat. It's rule ONE. Nobody's allowed to mention it.", "short": "Nobody's allowed to mention his hat."},
	"Percy Ludlow": {"of": "sd_ladles", "id": "@Percy Ludlow", "at": "@Percy Ludlow", "where": "Percy, at the lodge",
		"says": [["Percy Ludlow", "Never heard of him."], ["Norb", "You didn't even BLINK."], ["Percy Ludlow", "I've been on this door a long time. I could tell you it's a window."], ["Norb", "So you DO know him."], ["Percy Ludlow", "I know nobody of that name. I know nobody of any name. Would you like some stew?"], ["Norb", "What's in the BIG pot?"],
			["Percy Ludlow", "Ranch."], ["Norb", "That's a lot of ranch for one man."], ["Percy Ludlow", "That's what I told his mother. She said, \"More than that.\""]],
		"own": [["Percy Ludlow", "I've never seen one of those in my life. And mine's in the safe."]], "got": "He's got a mother, and he likes ranch. So he can't be all BAD.", "short": "He gets through a lot of ranch."},
	"Rosalind Tibbs": {"of": "sd_misprint", "id": "@Rosalind Tibbs", "at": "sv_nw_door", "where": "Rosalind, at the newspaper",
		"says": [["Rosalind Tibbs", "It's a printer's term. It's cheaper than a name. I charge by the letter."], ["Norb", "It's LONGER than a name."], ["Rosalind Tibbs", "That depends on the name."], ["Norb", "This is YOUR type. That's your E. It leans."], ["Rosalind Tibbs", "..."], ["Rosalind Tibbs", "I went over it nine times, that note. There isn't a hair out of place."], ["Norb", "Why nine?"], ["Rosalind Tibbs", "Because if he ever did see it, he'd check."]],
		"own": [["Rosalind Tibbs", "Mine's the first one off the press. It's in a frame."]], "got": "He checks things for MISTAKES. I think I'd get along with him.", "short": "He checks everything. Twice."},
	"Tansy": {"of": "sd_hydrants", "id": "", "at": "", "where": "Tansy, at her window on Biscuit Street",
		"says": [["Tansy", "COAT! I can't talk to you! I'm not even HERE!"], ["Norb", "Do you know him or DON'T you?"], ["Tansy", "He's in my log! He's in it more than ANYBODY!"], ["Norb", "What does he DO?"], ["Tansy", "He walks up and down, and he helps people, and then he says he WASN'T!"], ["Norb", "That's very suspicious."], ["Tansy", "It's the best bit of my whole DAY!"]],
		"own": [["Tansy", "Mine's in the LOG! It's page one!"]], "got": "He helps people, and then he says he WASN'T. What's his angle?", "short": "He goes around helping people, and then he denies it."},
}
const THEORY := ["They're VOTING on me", "They're moving the TOWN", "They've got a NEWER one"]
const THEORIES := [
	[["Norb", "There's going to be a show of HANDS."], ["Mom", "Nobody's voting on anybody, hon."], ["Norb", "Because it's not WEDNESDAY yet."]],
	[["Norb", "The whole town, forty feet to the left. And nobody wanted to be the one to SAY."], ["Mom", "Who'd carry the bank, sweetie?"], ["Norb", "...That's what I can't work OUT."]],
	[["Norb", "He's got the coat. He's got the hat. He's probably got all his BUTTONS."], ["Mom", "I'd have noticed, hon."], ["Norb", "Not if they did it GRADUALLY."]],
]
const ASK_MOM := ["Four minutes. I can do FOUR", "What if somebody TALKS to me?", "...Do I keep the hat on?"]
const MOM_SAYS := [
	[["Mom", "Then that's what it'll be. I'll mind the bush."]],
	[["Mom", "Then you say something back, hon. You've been doing it for weeks."]],
	[["Mom", "What hat?"]],
]

## What each of them says there, and where they stand: [how far across, how far down, which way they face].
const THERE := {
	"Mom": [11.0, 35.8, 20, [["Mom", "There's tenders. There's a lot of tenders."], ["Norb", "Who ORDERED all these?"], ["Mom", "Nobody ordered them, hon. I said bring a dish. Everybody brought the same dish."]]],
	"Some Kid": [14.6, 34.6, 0, [["Some Kid", "It's NOT a party."], ["Norb", "I can see that. It's on the banner."], ["Some Kid", "I painted it. So you wouldn't be scared."], ["Norb", "..."], ["Norb", "It's very clear LETTERING."]]],
	"Gunnar": [7.4, 36.4, 70, [["Gunnar", "Greta sends these. From the sofa."], ["Norb", "They're the smallest flowers I ever saw."], ["Gunnar", "You did not see them."], ["Norb", "See WHAT?"], ["Gunnar", "Good. She'll be very happy."]]],
	"Ansel": [16.2, 36.6, 250, [["Ansel", "I'm on the bell. You take all the time you want. I did."], ["Norb", "How long have I HAD?"], ["Ansel", "Two minutes. I've stopped it a couple of times. I've got the knack of that."]]],
	"Delmar Fitch": [8.4, 39.6, 120, [["Delmar Fitch", "How's this?"], ["Norb", "That's very good wiggling."], ["Delmar Fitch", "Forty-six years since the last time I had a crowd to do it with. I pulled something."]]],
	"Harlan": [18.0, 38.0, 300, [["Harlan", "He's off duty. He's said hello to everybody. Some of them twice."], ["Norb", "Did anybody get PAST him?"], ["Harlan", "Just the one fella. He had a hat on. Colonel says we're not to mention it."]]],
	"Clement Abernathy": [5.6, 38.6, 80, [["Clement Abernathy", "Don't turn around. I've got you just where I want you."], ["Norb", "Is it a GOOD one?"], ["Clement Abernathy", "You're about the size of a pea, and there's a whole town around you."], ["Clement Abernathy", "I've got plenty of you, young man."]]],
	"Ms. Whitlock": [13.4, 40.4, 170, [["Ms. Whitlock", "They've each brought one question. I've told them, just the one."], ["Norb", "Is it \"WHY\"?"], ["Ms. Whitlock", "It's nearly always \"why\"."]]],
	"Oscar": [12.4, 41.2, 150, [["Oscar", "Are you scared?"], ["Norb", "..."], ["Norb", "A bit. Yes."], ["Oscar", "You can hold on to the chair. I tried it. It's a good one."]]],
	"Priya": [14.4, 41.4, 190, [["Priya", "How do you KNOW it's for you?"], ["Norb", "It says \"you-know-who\". And everybody DID."], ["Priya", "That's good evidence."], ["Norb", "It's the best I've ever HAD."]]],
	"Percy Ludlow": [9.6, 34.8, 10, [["Percy Ludlow", "Good evening, nobody."], ["Norb", "Good evening, nobody."], ["Percy Ludlow", "We were forty-one at supper last night. I had to buy a second pot."], ["Norb", "Did any of them ask about the DOOR?"], ["Percy Ludlow", "One. I told him it's where we keep people who ask."]]],
	"Rosalind Tibbs": [6.8, 40.6, 100, [["Rosalind Tibbs", "Sixteen notes, and not one mistake in them. Except for leaving you off. And we meant that one."], ["Norb", "It's the nicest type I've ever been left OUT in."]]],
	"Tansy": [15.4, 39.0, 230, [["Tansy", "They let me OUT! For an hour! Dad brought me in the wheelbarrow!"], ["Norb", "You're very tall, for a window."], ["Tansy", "\"Coat. Four minutes past eight. CAME TO THE PARTY.\" I'm putting it in PEN."]]],
	"Gladys": [17.0, 34.6, 330, [["Gladys", "The Department thanks you for your service."], ["Norb", "I did ONE EYE."], ["Gladys", "That's one more than the county ever sent me."]]],
	"Roberta": [12.6, 33.9, 0, [["Roberta", "I got you a permit. It's for standing around."], ["Norb", "What's it good till?"], ["Roberta", "I left that bit blank. Thirty-one years, I've never left a bit blank. I had to go outside."]]],
	"Virgil": [5.8, 34.8, 60, [["Virgil", "We walked it. It's two miles, and I didn't stop once."], ["Alma", "He stopped at every corner. He was letting people on."], ["Virgil", "They looked like they were waiting."]]],
	"Alma": [4.8, 35.8, 60, [["Alma", "He's asked me to the movies on Saturday."], ["Norb", "Did he say WHERE to meet him?"], ["Alma", "He's written it down. He had Rosalind check it."]]],
	"Officer Tweed": [19.2, 40.0, 280, [["Officer Tweed", "You've been standing there for four minutes, sir."], ["Norb", "I'm IDLING."], ["Officer Tweed", "I can hear that. Carry on."]]],
	"Kip": [3.6, 38.0, 80, [["Kip", "I just happened to be going by."], ["Roxanne", "He's been ready since three. He ironed his pants."], ["Kip", "They were already ironed."]]],
	"Roxanne": [3.4, 39.6, 80, [["Roxanne", "I brought a pie. It's not for you. All right, it's for you. Don't make a face."], ["Norb", "This is my FACE."], ["Roxanne", "Well, put some pie in it."]]],
	"Odessa": [8.2, 42.8, 140, [["Odessa", "A fella named Rick sends his regards."], ["Norb", "..."], ["Norb", "I hear he's very BUSY."], ["Odessa", "He was a nice man. He never once corrected me."]]],
}
const OF := {"Oscar": "sd_career", "Priya": "sd_career", "Gladys": "sd_hydrants", "Roberta": "sd_stand", "Virgil": "sd_misprint", "Alma": "sd_misprint", "Officer Tweed": "sd_ticket", "Kip": "sd_knock", "Roxanne": "sd_knock", "Odessa": "sd_sender"} # the rest are in WHO


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func list(k: String) -> Array:
	if not sub().get(k) is Array: sub()[k] = []
	return sub()[k]


static func knows_him(who: String) -> bool: return Sides.at(WHO[who].of) == Sides.DONE
static func asked(who: String) -> bool: return who in list("asked")
static func pool() -> Array: return WHO.keys().filter(knows_him)
static func at(p: Place, q: Vector2) -> Vector3: return Parks.at(p, "small", [q.x, q.y])


## Who comes. Mom does, and everybody he's helped.
static func guests() -> Array:
	return THERE.keys().filter(func(w: String) -> bool: return w == "Mom" or Sides.at(OF[w] if OF.has(w) else WHO[w].of) == Sides.DONE)


static func can(p: Place) -> bool:
	return p.key == "pudding" and Parks.has_(p, "small") and G.flags.has("party") and Sides.done() >= 5 and pool().size() >= NEED and p.nearest_free(at(p, BUSH)).distance_to(at(p, BUSH)) < 2.0


static func note() -> Dictionary:
	var g: Game = Game.me
	if has("here"):
		if has("bell"): return {"hint": "That's my four minutes. I can go whenever I LIKE. ...There's still some of them I haven't talked to. The chair's by the gate.", "at": "sd_him_chair"}
		return {"hint": "Four minutes. Walk around. If anybody talks, talk BACK. The chair's by the gate, if I need it."}
	if has("knows"):
		var slow := G.seconds - float(sub().get("t", 0.0)) > (40.0 if Settings.level == 0 else 100.0)
		return {"hint": "It's Wednesday TONIGHT. Eight o'clock. Where's there a big tree, and six ducks? I'm going to go and watch, from inside a BUSH." + (" There's a good one in Pocket Park, by the south gate." if slow else ""), "at": "sd_him_bush" if slow else ""}
	if list("asked").size() >= NEED: return {"hint": "I know everything about this guy but his NAME. Mother knows everybody. I'll ask HER.", "at": "@Mom"}
	var l := pool().filter(func(w: String) -> bool: return not asked(w))
	var best := ""
	var least := INF
	for w: String in l:
		var id := way(g.place, w)
		var far: float = g.place.things[id].at.distance_to(g.norb.position) if g.norb != null and g.place.things.has(id) else 900.0
		if far < least:
			least = far
			best = w
	return {"hint": "Who's you-know-who? I know people, now. I'll ask the ones I've HELPED. They wouldn't lie to me. %s, for one." % (WHO[best].where as String).left(1).to_upper().insert(1, (WHO[best].where as String).substr(1)), "at": way(g.place, best)}


## What the arrow points to: them, or their front door if they're not to be seen from here.
static func way(p: Place, who: String) -> String:
	if who == "Tansy": return "hs_k_" + SdHydrants.home(p) if p.key == "pudding" else ""
	var id: String = WHO[who].id
	return id if p.things.has(id) else WHO[who].at


static func got() -> Array:
	var l: Array = []
	for i in list("asked").size():
		l.append("Him: " + WHO[list("asked")[i]].got)
		if i < PENCIL.size(): l.append("On the back of theirs, in pencil: " + PENCIL[i])
	if has("knows"): l.append("It's ME. I'm him. I had it all written down, and I read it out loud.")
	return l


# ================================================================ where things are

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not Parks.has_(p, "small"): return
	if Sides.at(SIDE.id) == Sides.WAITING and not p.things.has("sd_him_note"):
		var q := p.nearest_free(Vector3(HOME[0], 0, HOME[1]))
		p.put("sd_him_note", q.x, q.z, 25, {}, {"id": "sd_him_note", "name": "Somebody's note", "reach": 1.4, "free": true, "y": 0.02})
	if Sides.on(SIDE.id) and has("knows") and not p.things.has("sd_him_bush"):
		var q := at(p, BUSH)
		p.put("sd_him_bush", q.x, q.z, 0, {}, {"id": "sd_him_bush", "name": "A very good bush", "reach": 1.7})
	if Sides.at(SIDE.id) == Sides.DONE: _chair(p)
	elif has("here"): _lay_out(p)


static func _chair(p: Place) -> void:
	if p.things.has("sd_him_chair"): return
	var q := at(p, CHAIR)
	p.put("sd_him_chair", q.x, q.z, 235 if has("in") else 55, {}, {"id": "sd_him_chair", "name": "A chair", "reach": 1.4})


## All of it: the lights, the banner, the table, and whoever he's helped.
static func _lay_out(p: Place) -> void:
	_chair(p)
	if p.has_meta("sd_him"): return
	var all := Node3D.new()
	p.add_child(all)
	p.set_meta("sd_him", all)
	for q: Array in [["sd_him_banner", 11.6, 33.0, 0], ["sd_him_table", 11.9, 37.6, 0], ["sd_him_lights", 12.0, 36.6, 0]]:
		var n := Kit.prop(q[0], {})
		n.position = at(p, Vector2(q[1], q[2]))
		n.rotation.y = deg_to_rad(q[3])
		all.add_child(n)
	p.block(at(p, Vector2(11.9, 37.6)), Vector3(2.2, 1, 0.9), 0.0, all)
	for w: String in guests():
		var t: Array = THERE[w]
		var q := at(p, Vector2(t[0], t[1]))
		p.person(w, q.x, q.z, t[2], "stand", w + OUT)
		p.things["@" + w + OUT].name = w
		p.things["@" + w + OUT].reach = 1.6
	if "Harlan" in guests():
		var n := Kit.prop("sd_dog", {"leash": 0})
		n.position = at(p, Vector2(18.9, 38.3))
		n.rotation.y = -1.0
		all.add_child(n)


static func _clear(p: Place) -> void:
	for w: String in THERE: p.drop(w + OUT)
	if p.has_meta("sd_him"):
		p.unblock(p.get_meta("sd_him"))
		p.get_meta("sd_him").queue_free()
		p.remove_meta("sd_him")


static func tick(g: Game, _dt: float) -> void: # he can just walk away from it
	if not Sides.on(SIDE.id) or not has("here") or g.busy > 0 or g.place == null or g.norb == null: return
	if g.place.key == "pudding" and g.place.has_meta("sd_him") and g.norb.position.distance_to(at(g.place, MID)) < FAR: return
	await _home(g, false)


static func verb(id: String) -> String:
	return {"sd_him_note": "Pick it up", "sd_him_bush": "Get in", "sd_him_chair": "Sit down" if Sides.at(SIDE.id) == Sides.DONE else "Look at the chair"}.get(id, "")
static func wants(id: String) -> bool:
	if id == "sd_him_note": return true
	if has("here"): return id.ends_with(OUT) and id.trim_suffix(OUT).substr(1) not in list("met")
	return Sides.on(SIDE.id) and id == "@Mom" and list("asked").size() >= NEED and not has("knows")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_him_note": await _found(s)
	elif id == "sd_him_bush":
		if has("here"): g.bark("It's a very good bush. It's keeping my place.")
		else: await _bush(s)
	elif id == "sd_him_chair": await _sit(s)
	elif id.ends_with(OUT): await _meet(s, id.trim_suffix(OUT).substr(1))
	else: return false
	return true


static func _found(s: Story) -> void:
	var g := s.g
	g.place.remove("sd_him_note")
	Sound.play("paper")
	await g.talk([["Norb", "Somebody's dropped a note. It's PRINTED. It's folded in four."], ["Norb", "\"WEDNESDAY, EIGHT O'CLOCK. EVERYBODY BUT YOU-KNOW-WHO. NOT A WORD TO HIM.\""], ["Norb", "I DON'T know who."], ["Norb", "The whole town's in on it, and there's one guy who isn't. And he doesn't even KNOW."], ["Norb", "That poor GUY."],
		["Norb", "Somebody ought to find him. I've done things for people around here. They'll tell ME."]])
	Sides.begin(g, SIDE.id)


# ================================================================ who is it?

static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id) or has("knows"): return false
	if id == "@Mom" and list("asked").size() >= NEED:
		await _reads(s)
		return true
	for w: String in pool():
		if not asked(w) and id != "" and (id == WHO[w].id or id in WHO[w].get("also", [])):
			await _ask(s, w)
			return true
	return false


static func door(s: Story, lot: String) -> bool:
	if not Sides.on(SIDE.id) or has("knows") or asked("Tansy") or not knows_him("Tansy") or lot != SdHydrants.home(s.g.place): return false
	await _ask(s, "Tansy")
	return true


static func _ask(s: Story, who: String) -> void:
	var g := s.g
	var q: Dictionary = WHO[who]
	var n := list("asked").size()
	var lines: Array = [["Norb", ["Who's you-know-who?", "There's a guy in this town, and he's in some kind of TROUBLE.", "I need to find this guy before WEDNESDAY."][mini(n, 2)]]]
	lines += q.says + [["Norb", ["Is this yours? It was on our sidewalk.", "Did you drop this one?", "Then this isn't YOURS?"][mini(n, 2)]]] + q.own
	if n < PENCIL.size(): lines.append(["Norb", ["(There's pencil on the back of it. %s)", "(And there's pencil on THAT one. %s)", "(More pencil. %s)"][n] % PENCIL[n]])
	if n == 1: lines.append(["Norb", "(I like this guy. He sounds DIFFICULT. But he's got his reasons.)"])
	await g.talk(lines)
	list("asked").append(who)
	Sides.found(g, SIDE.id, "Him: " + q.got)
	if n + 1 == NEED: await g.talk([["Norb", "Three people, three STORIES. And they've all still got their notes. So who dropped MINE?"], ["Norb", "I need somebody who knows everybody. And can't say no to me."]])


static func _reads(s: Story) -> void:
	var g := s.g
	var l := list("asked")
	var lines: Array = [["Norb", "Mother. There's a man in this town, and everybody's hiding something from him."], ["Mom", "...Is there, hon?"],
		["Norb", "He's got no IDEA. I think it's TERRIBLE. Somebody ought to find that poor man, and sit him down, and TELL him."], ["Mom", "What's he like?"], ["Norb", "I've got it all written down."]]
	for i in 3: lines += [["Norb", WHO[l[i]].short]] + ([["Mom", "He sounds nice."]] if i == 1 else [])
	lines += [["Norb", "..."], ["Norb", "And they all know who he is. Everybody I've asked. Everybody in this whole town knows who, except..."], ["Norb", "..."], ["Norb", "Mother. This is ME."], ["Mom", "There you go."],
		["Norb", "I'm the POOR GUY."], ["Norb", "What did I DO?"], ["Mom", "Not a thing, hon. But I promised, so that's all you're getting."], ["Norb", "Then I'll have to work it out. There's only three things it could BE."]]
	g.lock()
	await g.talk(lines)
	var i := await g.ask(THEORY)
	g.hush()
	sub()["why"] = i
	await g.talk(THEORIES[i] + [["Mom", "I'd wear a sweater, though. If I was going to be anywhere near it."]])
	sub()["knows"] = true
	sub()["t"] = G.seconds
	g.loose()
	Sides.found(g, SIDE.id, "It's me. So it's not who they're keeping it FROM. It's what it IS.")
	people(g.place)


# ================================================================ Wednesday

static func _bush(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([["Norb", "One big tree. Six ducks, and a sign about it. No roof. It's HERE."], ["Norb", "And this is a very good bush."]])
	var in_ := await g.ask(["Get in, and wait for eight o'clock", "Not yet"])
	g.hush()
	if in_ == 1:
		g.loose()
		return
	await g.ui.fade(1.0, 0.6)
	g.set_hour(20.05, true)
	g.stage.light(20.05)
	sub()["here"] = true
	_lay_out(p)
	g.norb.position = p.nearest_free(at(p, BUSH) + Vector3(0.9, 0, 0.7))
	g.norb.pose = "sneak"
	g.norb.turn(-2.4, true)
	p.drop("Mom" + OUT)
	g.cam(at(p, MID + Vector2(0.6, -0.4)), 11.0)
	Sound.music("cozy")
	g.ui.fade(0.0, 1.0)
	await g.wait(1.2)
	await g.talk([["Norb", "(It's THEM. It's all of them. They've put lights in the tree.)"], ["Norb", "(There's a banner. \"THIS IS NOT A PARTY.\")"], ["Norb", "(Nobody's shouting. There's no balloons. They're just standing around, being NICE. It's the best not a party I've ever seen.)"], ["Norb", "(And there's one chair, and nobody's in it. It's facing the way out.)"], ["Norb", "(...It's facing ME.)"]])
	var by := p.nearest_free(at(p, BUSH) + Vector3(2.0, 0, 0.9))
	p.person("Mom", by.x, by.z, 260, "stand", "Mom" + OUT)
	g.cam(at(p, BUSH) + Vector3(0.6, 0.2, 0.4), 6.5)
	await g.wait(0.6)
	g.face(g.norb, p.folk["Mom" + OUT])
	await _say(g, [["Mom", "Evening, hon."], ["Norb", "I'm not HERE."], ["Mom", "I know you're not. You're not invited."], ["Norb", "I SAW. It's in PRINT."], ["Mom", "It's for you, you know."], ["Norb", "What is?"], ["Mom", "All of it. It's to say thank you."], ["Norb", "Then why aren't I..."],
		["Mom", "Well, we surprised you once, sweetie. It was lovely, and you slept for two days. So we thought we'd have it for you, and you wouldn't have to come."], ["Norb", "..."], ["Norb", "You threw me a party, and you left me out of it. On PURPOSE."], ["Mom", "Everybody was very careful about it."], ["Norb", "..."], ["Norb", "That's exactly what I'd have WANTED."],
		["Mom", "I'll bring you out a plate. You can stay in there as long as you like."], ["Mom", "There's a chair, that's all. It's by the gate. It's just for four minutes, and somebody's got a bell."]])
	var i := await g.ask(ASK_MOM)
	g.hush()
	await _say(g, MOM_SAYS[i])
	g.norb.pose = "stand"
	await g.ui.fade(1.0, 0.4)
	_mom(p)
	g.norb.position = p.nearest_free(at(p, CHAIR) + Vector3(1.0, 0, -0.6))
	g.norb.turn(-2.2, true)
	for w: String in guests(): if p.folk.has(w + OUT): p.folk[w + OUT].pose = "cheer"
	g.cam(at(p, MID + Vector2(1.0, 0.4)), 11.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(1.4)
	await g.talk([["Norb", "(They're all wiggling their FINGERS at me.)"], ["Norb", "(It's completely SILENT.)"], ["Norb", "...Hello."]])
	for w: String in guests(): if p.folk.has(w + OUT): p.folk[w + OUT].pose = "stand"
	g.cam_back()
	g.loose()
	G.save()


static func _mom(p: Place) -> void:
	var q := at(p, Vector2(THERE.Mom[0], THERE.Mom[1]))
	p.person("Mom", q.x, q.z, THERE.Mom[2], "stand", "Mom" + OUT)
	p.things["@Mom" + OUT].name = "Mom"
	p.things["@Mom" + OUT].reach = 1.6


## The same as talk, but whoever's here is here under another name, so their usual selves can stay where they are.
static func _say(g: Game, lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		var n: Person = g.place.folk.get(l[0] + OUT)
		if n: n.talking = 0.3 + (l[1] as String).length() / 45.0
		await g.say(l[0], l[1])
		if n and is_instance_valid(n): n.talking = 0.0
	g.hush()
	g.loose()


static func _meet(s: Story, who: String) -> void:
	var g := s.g
	var p := g.place
	if not THERE.has(who): return
	g.face(p.folk[who + OUT], g.norb)
	if who in list("met"):
		g.bark(Fresh.of(["They're having a nice time. I'm having a nice time NEAR them.", "I've said mine. I'd only be REPEATING myself.", "Somebody's put a tender in my pocket. I didn't see WHO."]))
		return
	await _say(g, THERE[who][3])
	list("met").append(who)
	if list("met").size() >= mini(4, guests().size()) and not has("bell"):
		var on := "Ansel" if "Ansel" in guests() else "Mom"
		Sound.play("bell")
		sub()["bell"] = true
		await _say(g, [[on, "That's your four, son. No hard feelings." if on == "Ansel" else "That's four minutes, hon. You did very well."], ["Norb", "..."], ["Norb", "I could GO. Nobody'd mind. That's the whole point of it."], ["Norb", "...There's some of them I haven't got to YET."]])
		Sides.found(g, SIDE.id, "That was the bell. The chair's by the gate, when I want to go.")
	elif list("met").size() == guests().size(): await g.talk([["Norb", "That's all of them. I STARTED some of those."]])
	G.save()


# ================================================================ the chair

static func _sit(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		g.bark([["It's still here. It's still got my sign on it. \"RESERVED. NO RUSH.\"", "Somebody's put a cushion on it. It's a small one. I didn't SEE it.", "Six ducks. I did the count. One of them wiggled."], ["It's still facing the way out. That's fine. It's a very good way OUT.", "\"RESERVED. NO RUSH.\" They've left it out here. In case there's another Wednesday.", "I sat in it, on my own, for four minutes. It's shorter than I THOUGHT."]][0 if has("in") else 1][k % 3])
		return
	if not has("bell"):
		await g.talk([["Norb", "\"RESERVED. NO RUSH.\" It's right by the gate, and it's facing the gate. I could be home in two hundred and ten steps."], ["Norb", "It's the best seat I've ever been GIVEN. I'm going to hold on to the back of it for a second."]])
		return
	g.lock()
	var i := await g.ask(["Turn the chair around", "Go home", "Not just yet"])
	g.hush()
	if i == 2:
		g.loose()
		return
	if i == 0:
		var p := g.place
		var n: Node3D = p.things.sd_him_chair.node
		sub()["in"] = true
		g.cam(at(p, CHAIR), 6.5)
		await g.talk([["Norb", "It's facing the wrong WAY."]])
		Sound.play("creak", -6.0)
		var t := g.create_tween()
		t.tween_property(n, "rotation:y", deg_to_rad(235), 0.05 if g.robot else 0.9).set_trans(Tween.TRANS_SINE)
		await t.finished
		g.norb.position = n.position
		g.norb.turn(deg_to_rad(235), true)
		g.norb.pose = "sit"
		g.cam(at(p, MID + Vector2(2.4, 1.4)), 9.0)
		await g.wait(1.0)
		await _say(g, [["Norb", "There."], ["Mom", "Comfortable, hon?"], ["Norb", "There's a lot of people."], ["Mom", "There are, aren't there?"], ["Norb", "..."], ["Norb", "I'll have that plate now."]])
		await g.wait(0.8)
	g.loose()
	await _home(g, i == 0)


## Later on, by the mailbox. What's left over is one note.
static func _home(g: Game, sat: bool) -> void:
	if not Sides.on(SIDE.id): return
	g.lock()
	await g.ui.fade(1.0, 1.0)
	var many := list("met").size()
	var long := 4 if not has("bell") else 4 + maxi(1, many - 3) * 6 + (31 if sat else 0)
	if not g.robot: await g.ui.title("HE STAYED FOR %d MINUTES" % long, "Nobody mentioned the hat", 2.8)
	if g.place.key != "pudding":
		sub().erase("here")
		await g.go("pudding", Vector3(HOME[0], 0, HOME[1]), 0.0)
	_clear(g.place)
	var p := g.place
	p.remove("sd_him_bush")
	g.norb.pose = "stand"
	g.norb.position = p.nearest_free(Vector3(HOME[0], 0, HOME[1]))
	var by := p.nearest_free(g.norb.position + Vector3(-1.5, 0, -0.5))
	p.person("Mom", by.x, by.z, 90, "stand", "Mom" + OUT)
	g.face(g.norb, p.folk["Mom" + OUT])
	g.set_hour(22.3, true)
	g.stage.light(22.3)
	Sound.music(g.tune())
	g.cam(g.norb.position, 6.5)
	g.ui.fade(0.0, 0.8)
	await g.wait(1.0)
	await _say(g, [["Mom", "Was it awful, hon?"], ["Norb", "It was LOUD. There were people on all SIDES." if sat else "I did my four. I did all FOUR of them."], ["Mom", "I know."], ["Norb", "...When's the next one I'm not invited to?"], ["Mom", "I couldn't say, sweetie. It'd spoil it."], ["Mom", "I'll leave the porch light on."]])
	await g.ui.fade(1.0, 0.4)
	p.drop("Mom" + OUT)
	g.ui.fade(0.0, 0.4)
	await g.wait(0.6)
	Sound.play("paper")
	await g.talk([["Norb", "There were sixteen notes. That's what it says in the corner. \"16 PRINTED.\" And everybody's still got THEIRS. Mother's is on the refrigerator."], ["Norb", "So who dropped this one?"], ["Norb", "It's got pencil on the back, too. It's very small."], ["Norb", "\"GO ON.\""], ["Norb", "..."], ["Norb", "I know everybody's handwriting. I've got samples."], ["Norb", "I don't know THIS one."]])
	g.cam_back()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 16, "They passed a hat around. Not MINE. Nobody mentioned mine.")
	people(p)
	g.loose()


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_him_"): return false
	m.size = Vector3.ZERO
	var white := Color("f4f0e4")
	match kind:
		"sd_him_note":
			m.swept(Vector3(0.03, 0.004, 0), 1.1, 1.0)
			m.box(Vector3(0, 0.02, 0), Vector3(0.34, 0.012, 0.26), white, 0, 0.03)
			m.box(Vector3(0.1, 0.05, 0.02), Vector3(0.15, 0.012, 0.25), white.darkened(0.06), 0, 0.03)
			for i in 3: m.box(Vector3(-0.08, 0.029, -0.07 + i * 0.06), Vector3(0.14, 0.004, 0.018), Color("5a5650"))
		"sd_him_bush":
			m.size = Vector3(1.3, 1.0, 0.8)
			var c := Color("4a7a44")
			for q: Array in [[-0.55, 0.42, 0.52], [0.5, 0.4, 0.5], [0.0, 0.62, 0.6], [0.1, 0.35, 0.55], [-0.2, 0.3, 0.5]]: m.ball(Vector3(q[0], q[1], 0.12 * sign(q[0])), Vector3(q[2], q[2] * 0.85, q[2]), c.darkened(q[1] * 0.2), 6, 0, 5, 8)
		"sd_him_chair":
			m.size = Vector3(0.5, 0.9, 0.5)
			var c := Color("b8644a")
			m.soft(Vector3(0, 0.46, 0), Vector3(0.48, 0.07, 0.46), 0.03, c)
			m.soft(Vector3(0, 0.8, -0.21), Vector3(0.46, 0.34, 0.05), 0.02, c)
			for x: float in [-0.2, 0.2]:
				m.bar(Vector3(x, 0, 0.2), Vector3(x, 0.45, -0.18), 0.018, Color("8a929a"))
				m.bar(Vector3(x, 0, -0.22), Vector3(x, 0.95, -0.21), 0.018, Color("8a929a"))
			m.box(Vector3(0, 0.82, -0.18), Vector3(0.36, 0.17, 0.012), white)
			m.say(Vector3(0, 0.82, -0.17), Vector3.ZERO, "RESERVED\nNO RUSH", 0.075, Color("3a3a40"))
			m.box(Vector3(0, 0.82, -0.242), Vector3(0.36, 0.17, 0.012), white)
			m.say(Vector3(0, 0.82, -0.252), Vector3(0, 180, 0), "RESERVED\nNO RUSH", 0.075, Color("3a3a40"))
		"sd_him_banner":
			for x: float in [-3.3, 3.3]: m.cyl(Vector3(x, 0, 0), 0.05, 0.04, 2.7, Color("a88a60"), 0, 0, 6)
			m.box(Vector3(0, 2.2, 0), Vector3(6.4, 0.72, 0.02), white)
			m.say(Vector3(0, 2.19, 0.03), Vector3.ZERO, "THIS IS NOT A PARTY", 0.5, Color("c84a3a"))
		"sd_him_table":
			for x: float in [-0.95, 0.95]: m.box(Vector3(x, 0.36, 0), Vector3(0.06, 0.72, 0.6), Color("8a6a48"))
			m.box(Vector3(0, 0.74, 0), Vector3(2.2, 0.05, 0.86), Color("d8dce0"))
			m.box(Vector3(0, 0.6, 0.435), Vector3(2.2, 0.28, 0.01), Color("d8dce0"))
			for i in 5: # everybody brought the same dish
				var x := -0.86 + i * 0.36
				m.soft(Vector3(x, 0.8, -0.12), Vector3(0.3, 0.07, 0.4), 0.03, [Color("5a86a8"), Color("a85a4a"), Color("6a9a5a"), Color("c8a040"), Color("8a6aa0")][i])
				for k in 5: m.soft(Vector3(x - 0.08 + (k % 2) * 0.15, 0.85, -0.26 + k * 0.065), Vector3(0.14, 0.05, 0.06), 0.02, Color("c88a3a").darkened((k % 3) * 0.08))
			m.cyl(Vector3(0.92, 0.77, 0.05), 0.15, 0.17, 0.26, Color("8a929a"), 0, 0, 10).cyl(Vector3(0.92, 1.025, 0.05), 0.15, 0.15, 0.012, white, 0, 0, 10) # more than that
			for i in 6: m.cyl(Vector3(-0.7 + i * 0.22, 0.77, 0.26), 0.04, 0.05, 0.1, Color("c84a3a"), 0, 0, 7)
		"sd_him_lights":
			var hang := [[Vector3(-1.2, 3.4, -5.6), Vector3(-6.4, 2.6, 1.6)], [Vector3(-1.2, 3.4, -5.6), Vector3(6.4, 2.6, 1.8)], [Vector3(-1.2, 3.4, -5.6), Vector3(-0.6, 2.6, 4.8)], [Vector3(-6.4, 2.6, 1.6), Vector3(-0.6, 2.6, 4.8)], [Vector3(-0.6, 2.6, 4.8), Vector3(6.4, 2.6, 1.8)]]
			for q: Vector3 in [Vector3(-6.4, 0, 1.6), Vector3(6.4, 0, 1.8), Vector3(-0.6, 0, 4.8)]: m.cyl(q, 0.045, 0.035, 2.65, Color("a88a60"), 0, 0, 6)
			var k := 0
			for h: Array in hang:
				var was: Vector3 = h[0]
				for i in range(1, 11):
					var f := i / 10.0
					var now: Vector3 = (h[0] as Vector3).lerp(h[1], f) - Vector3(0, sin(f * PI) * 0.55, 0)
					m.bar(was, now, 0.012, Color("2a2a30"), 0, 0, 3)
					if i < 10: m.ball(now - Vector3(0, 0.07, 0), Vector3(0.065, 0.085, 0.065), [Color("ffd88a"), Color("ff9a7a"), Color("9ad8ff"), Color("b8f09a")][k % 4], 0, 1.3, 4, 6)
					was = now
					k += 1
			m.light(Vector3(-3.0, 2.3, 0.6), Color("ffd8a0"), 1.5, 7.5)
			m.light(Vector3(3.2, 2.3, 0.8), Color("ffd8a0"), 1.5, 7.5)
			m.light(Vector3(0, 2.4, -3.0), Color("ffc890"), 1.1, 6.0)
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: not a word to him, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	var was: bool = G.flags.has("party")
	G.flags["party"] = true
	if can(p): bad.call("he hasn't helped anybody")
	for w: String in WHO:
		if Sides.file(WHO[w].of) == null: bad.call("there's no mission called " + WHO[w].of)
		Sides.put(WHO[w].of, Sides.DONE)
		if way(p, w) == "": bad.call("nobody knows where %s is" % w)
	G.flags.erase("party")
	if can(p): bad.call("it comes before they've surprised him")
	G.flags["party"] = true
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no park for it")
		print("ROBOT he has to wait for the park")
		return
	for turn in 4: # different people each time, and then hardly any of them
		var few := turn == 3
		Sides.box().erase(SIDE.id)
		Sides.put(SIDE.id, Sides.NONE)
		if few: for w: String in WHO.keys().slice(3): Sides.put(WHO[w].of, Sides.NONE)
		if few: Sides.put("sd_lodge", Sides.DONE); Sides.put("sd_dish", Sides.DONE)
		if few and not can(p): bad.call("it isn't enough to have helped three of them")
		G.hour = 11.0
		g.set_hour(11.0, true)
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		if not p.things.has("sd_him_note"): return bad.call("there's no note")
		await s.use("sd_him_note")
		if not Sides.on(SIDE.id): return bad.call("it doesn't begin")
		G.follow = SIDE.id
		var l := pool()
		for i in NEED:
			var w: String = l[(turn * 3 + i) % l.size()]
			if note().hint == "" or note().at == "": bad.call("no hint")
			if w == "Tansy": await door(s, SdHydrants.home(p))
			else: await first(s, WHO[w].id)
			if not asked(w): bad.call("he can't ask " + w)
		if note().at != "@Mom": bad.call("he isn't sent to Mom")
		await s.use("@Mom")
		if not has("knows"): return bad.call("Mom doesn't tell him")
		if turn == 1: # quits, and comes back
			await g.go("home", "stairs" if g.get_place("home").spots.has("stairs") else g.get_place("home").spots.keys()[0])
			await g.go("pudding", "porch")
			p = g.place
		if not p.things.has("sd_him_bush"): return bad.call("there's no bush")
		if p.path(g.norb.position, p.nearest_free(at(p, BUSH) + Vector3(0, 0, 1.2))).is_empty(): bad.call("he can't walk to the bush")
		for n in 20: if not has("here"): await s.use("sd_him_bush")
		if not has("here") or g.busy != 0: return bad.call("he's not at the party: %s, busy %d" % [sub(), g.busy])
		await s.use("sd_him_chair")
		var n := 0
		for w: String in guests():
			if not p.folk.has(w + OUT): bad.call("%s isn't there" % w); continue
			if p.path(g.norb.position, p.nearest_free(p.folk[w + OUT].position + Vector3(0, 0, 0.9))).is_empty(): bad.call("he can't get to " + w)
			if turn == 2 and n >= 4: break
			await s.use("@" + w + OUT)
			n += 1
		if not has("bell"): bad.call("nobody rang the bell")
		print("  %d people came, and he talked to %d" % [guests().size(), list("met").size()])
		if turn == 2: # he just walks off
			g.norb.position = p.nearest_free(at(p, MID) + Vector3(0, 0, 40))
			tick(g, 0.1)
			for i in 900:
				if Sides.at(SIDE.id) == Sides.DONE and g.busy == 0: break
				await g.get_tree().process_frame
		else: for k in 30: if Sides.on(SIDE.id): await s.use("sd_him_chair")
		if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
		if p.folk.keys().any(func(w: String) -> bool: return w.ends_with(OUT)) or p.has_meta("sd_him"): bad.call("they've left something in the park")
		if not p.things.has("sd_him_chair"): bad.call("they've taken his chair")
		else: for i in 3: await s.use("sd_him_chair")
		if g.busy != 0: bad.call("he's stuck")
		p.remove("sd_him_chair")
	if not was: G.flags.erase("party")
	G.extra.erase("sides")
	print("ROBOT he stayed")
