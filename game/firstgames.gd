class_name FirstGames
extends RefCounted
## SPOILERS. Small games that belong to one scene each in the first chapters of the story, and to nothing else.


static func play(which: String, with := {}) -> Mini:
	match which:
		"fall": return Fall.new()
		"snack": return Snack.new()
		"stories": return Stories.new()
		"bore": return Bore.new()
		"herd": return Herd.new(with)
		"cupboards": return Cupboards.new()
		"stairs": return Stairs.new()
		"rack": return Rack.new()
		"numberplate": return Numberplate.new()
		"mail": return Envelopes.new()
		"aloud": return Aloud.new(with)
		"likeness": return Likeness.new()
		"form": return Form12.new()
		"file": return HisFile.new()
		"duckpond", "stevebox", "gnome0": return Shot.new({"of": which})
	return Mini.new()


## Mom's in her chair for as long as the batteries are still in the remote.
static func her_show() -> bool: return G.step_id == "parts" and G.did("radio_dead") and not G.did("got_batteries")


## Somebody who was in a scene stays where it left them until Norb's a good way off. Then they go back to `home`, and to their day.
static func stay(who: Person, at: Vector3, turn: float, pose: String, home: Array) -> void:
	who.position = at
	who.turn(deg_to_rad(turn), true)
	who.pose = pose
	who.set_meta("home", home)
	who.set_meta("stays", true)
	var p := Game.me.place
	if p.things.has("@" + who.who): p.things["@" + who.who]["at"] = at


## Norb from the side, or the front, it's hard to tell. `foot` is where he stands and `tip` how far he's gone over.
static func norb(on: Mini, foot: Vector2, tip: float, shut := false, arms := 0.0, k := 1.25, o := {}) -> void:
	Dolls.draw(on, "Norb", foot, k * 0.92, {"tip": tip, "lids": 0.0 if shut else -1.0, "lift": clampf(arms, 0.0, 1.0), "turn": 14.0}.merged(o))


## What he makes of two clues that don't go together, before he works it out and after. He's nearly right about a good many.
const WRONG := {
	"signal pants": "So the voice on the radio's got my pants? ...No. That'd be INSANE.",
	"signal gnomes": "The gnomes are listening to my show. ...They've got the hats for it.",
	"signal cows": "Somebody asked if humans were real. Nobody's thought to ask the cows.",
	"signal apology": "\"Sorry, I have to go.\" \"Sorry about the cow.\" Everybody up there's sorry.",
	"signal tupperware": "\"IS HUMAN REAL?\" \"Is the LID real?\" ...I was onto something. It's gone.",
	"signal kindness": "It did have a nice voice. A bit nervous. It had to ask its MOTHER for the line.",
	"signal file": "One of them's asking if I'm real, and another one's got pages on me. They should talk.",
	"signal beige": "The Bureau's been in my radio. ...No. They'd have put the stations in order.",
	"pants gnomes": "Gnomes don't wear pants. ...Some of them do. Moving on.",
	"pants cows": "Did the COWS get the wrong pants? ...I'd have noticed.",
	"pants apology": "There's no sign about my pants. I'd like a sign.",
	"pants tupperware": "Whoever pressed these would burp a lid. ...So would half of Ohio.",
	"pants file": "\"Get him out of the house.\" In somebody else's pants? Where would I go?",
	"pants beige": "The Bureau doesn't do pleats. It'd be MEMORABLE.",
	"gnomes apology": "They're all looking up. The sign's on the ground. They don't even know who's sorry.",
	"gnomes tupperware": "There's a gnome in the Tupperware. ...No. I'd have heard it.",
	"gnomes kindness": "It's nicer for them, facing up. There's more to look at. ...Who'd think of THAT?",
	"gnomes file": "The gnomes haven't talked. If it was them, one of them would've cracked by now.",
	"gnomes beige": "Nine gnomes. Nine people in the Bureau. ...I'm not looking into that one at night.",
	"cows apology": "Four cows up, and only one apology. Somebody's behind on the paperwork.",
	"cows tupperware": "Beef. ...No. It's tuna. It's always been tuna.",
	"cows kindness": "Those cows did look rested.",
	"cows file": "\"Get him out of the house.\" I've met four cows and a farmer this week. Whatever it is, it's working.",
	"cows beige": "Where were the cows in 1989? Where was anybody?",
	"apology tupperware": "\"SORRY ABOUT THE COW.\" Not one word about the casserole.",
	"apology kindness": "Who invades a planet and LAMINATES something?",
	"apology file": "I'd like one of those in my file. \"SORRY ABOUT THE NORBERT.\"",
	"apology beige": "The Bureau would never say sorry. They only say \"no\".",
	"tupperware kindness": "So they're kind to me, and they've got Mom's dish. Who's ever been kind to me with a dish? ...I'm drawing a blank.",
	"tupperware beige": "That lid's from 1989. ...Lots of things are from 1989.",
	"kindness file": "Somebody's PAYING for this. For me to have a nice time. Who'd do that?",
	"kindness beige": "The Bureau clapped. The aliens share their chips. What kind of a conspiracy has manners?",
	"file beige": "\"Enrichment.\" \"Nothing happened.\" Two different people wrote those. One of them LIKES me.",
	"zib pants": "He had mine, and I had his. It was never a clue. It was laundry.",
	"zib kindness": "Behind the curtain. That was the best sandwich of my life.",
	"zib tupperware": "We grew up on the same casserole. We're practically cousins.",
	"zib file": "He's got one too. It says \"INDOORS\" on it. In nicer handwriting.",
	"zib portrait": "Her son, and her best friend's son. And they kept us in separate basements.",
	"steve signal": "\"IS HUMAN REAL?\" In Steve's case, the jury's out.",
	"steve trophy": "He says he's never bowled. He's got forty pairs of the shoes.",
	"steve cows": "Steve waved at a cow once. It waved back.",
	"steve pants": "His come up to his armpits. He says that's where humans KEEP them.",
	"steve lane13": "He's guarding a door in his own mustache. That's DEDICATION.",
	"phone signal": "She gets forty minutes, every Thursday. I got four seconds.",
	"phone file": "Somebody's on the phone to space about me. At LOCAL RATES.",
	"phone tupperware": "\"I'll bring the tuna.\" I thought she meant the church.",
	"phone lane13": "She calls ahead, and then she walks over. That's just good manners.",
	"trophy tupperware": "The Abductees. I bet nobody in that league ever went home hungry.",
	"portrait tupperware": "They hung her in a museum. In curlers. Over a dish.",
	"portrait file": "She's the First Friend of Vleem. I'm the ENRICHMENT.",
	"portrait trophy": "Same year. Same curlers. Same smile. How did I miss the smile?",
	"lane13 cows": "You'd never get a cow through it. I've measured the door. I've measured the cow.",
}


## And what he makes of something that isn't what he's looking for, once each. {step: {thing: what he says}}
const ODD := {
	"parts": {"couch": "Down the back: a dime, and a raffle ticket. \"PUDDING LANES. FIRST PRIZE: A TRIP.\" No batteries.",
		"phone": "No batteries in it. It runs on SOMEBODY ELSE'S power. That's the phone company all over.",
		"photo": "There's a wire holding this up. ...No. It's holding MOTHER up.",
		"fridge": "Some people keep batteries in the fridge. Mother keeps a list of who's borrowed lids.",
		"microwave": "It says 88:88. If there's a battery in there, it's seen some things.",
		"redphone": "The Tip Line takes four batteries. It's got NONE in. ...That explains the last six years.",
		"toys": "Fourteen figures, and nine of them light up. I couldn't. They're mint.",
		"treadmill": "There's a wire in there. It's attached to the part that makes you run. Forget it."},
	"bp_home": {"momchair": "Her crossword. Six letters: \"An old friend.\" She's put Glorna. That's not even a word. ...It fits.",
		"stove": "One plate. Foil on. It's got my NAME on it. That isn't evidence. That's just dinner.",
		"phone": "I dialed the last number she dialed. You can't. It's ROTARY. It doesn't remember. That's why she LIKES it.",
		"mombed": "Nothing under the bed. Not even dust. Who's got nothing under the bed? Somebody who KNEW I'd look.",
		"couch": "The plastic's still on. \"For guests\", she says. What guests? What kind of a guest needs to be WIPED DOWN?",
		"mirror": "You. Where were you on the night of... no. You were with me."},
	"cow_plan": {"scarecrow": "I could go as him. He's got the hat for it. ...They've never taken one, though. He's been waiting for years."},
	"suit": {"scarecrow": "Don't look at me like that. It's the COW they want."},
	"lanyard": {"ticket": "I took a number. With a hoof. That's the most believable thing I've done all day.",
		"magazines": "\"Probe Monthly.\" I'm a cow. I'll just look at the pictures.",
		"goovend": "It takes exact feelings. I put in what a cow would feel. It gave me grass."},
	"coat": {"fakeplant": "I could go as a plant. ...No. It feels like somebody's already DOING that one.",
		"beigesofa": "If I took off the cover, I could WEAR it. And then somebody would sit on me. That's how I'd go.",
		"bureausign": "I can't wear a sign. People would READ me."},
}


## He's in the middle of a step, and he's tried something that isn't it.
static func odd(s: Story, id: String) -> bool:
	var step: String = s.now.get("id", "")
	var said: String = ODD.get(step, {}).get(id, "")
	if said == "" or G.special != "" or G.hero != "Norb" or Track.now() != Track.STORY: return false
	if step == "parts" and not G.did("radio_dead"): return false
	if G.looked.has("odd_%s_%s" % [step, id]): return false
	G.looked["odd_%s_%s" % [step, id]] = true
	s.g.bark(said)
	return true


## Looked at again. He goes past the same things three or four times, and they don't always stay put. The last one's the one that stays.
const TWICE := {
	"slab": ["It's sunk in the middle. That's MY middle.", "There's a mint on the pillow. There wasn't a pillow."],
	"probe": ["Ninety eight point six. I'm keeping it off the record."],
	"duck": ["I squeezed it. Somebody down the hall squeaked back."],
	"cone": ["It's looking well. Better than on the interstate."],
	"scream": ["Somebody's written \"THANK YOU\" underneath. In the same handwriting."],
	"waitbench": ["Two dents. One's mine. The other one's about as wide as a traffic cone."],
	"alienplant": ["It's leaning on my shoulder. I've stopped moving. I don't want to be rude."],
	"magazines": ["\"Ten Ways To Tell If It's A Hat.\" I've read worse.", "I did the quiz. I'm \"MOSTLY DOME\"."],
	"labtable": ["Red's winning. There's nobody playing red."],
	"hand": ["...Fine. There. Nobody SAW that.", "It wants another one. I've started something."],
	"labgoal": ["Under it, small: \"OR A CONE, IF PUSHED.\""],
	"labconsole": ["It went up again. I only LOOKED at it."],
	"lamppod": ["Somebody's given it a little hat. Now I'm not sure either."],
	"gusreview": ["There's a second page. \"P.S. Better breakfast than the motel.\""],
	"hab_couch": ["I sat on it. It walked me closer to the TV."],
	"hab_tv": ["He's still there. He's got a snack now. It's MY snack."],
	"hab_stove": ["Somebody's basted it."],
	"hab_toilet": ["They've changed the flowers. They've put a CARD in."],
	"hab_fridge": ["I closed it. I opened it. Two grapes. I'm not doing that again."],
	"hab_pic": ["Left to right: Judy, me, Mop, Other Mop, Judy's sister. They've got us standing by height."],
	"slimebar": ["Regret's nearly empty. Corn hasn't been touched."],
	"yogurt": ["It's moved closer to the front."],
	"recdesk": ["I filled in the \"why\". I put \"why not\". It's been stamped."],
	"helm": ["\"APOLOGIZE\" is worn right down. \"GO\" still has the sticker on."],
	"globe": ["I gave it a spin. Everybody grabbed something. I put it back."],
	"lostfound": ["Somebody's paired up the shoes. By how they'd get along."],
	"gnomepod": ["He's facing me now. He was facing the wall."],
	"porthole": ["There's our street. There's one light on, in a basement. I LEFT it on. She'll have a fit."],
	"incident": ["It's gone up by one since I last looked. I was only STANDING here."],
	"mindland": ["Somebody's added \"SORRY\", in pencil. They've been talking to somebody."],
	"beigesofa": ["There's another man on it. No, that's the arm."],
	"dayssince": ["It still says ALL OF THEM. The eraser's warm."],
	"monitors": ["Mother's on number six. She's looking right at the camera. She's holding up a sandwich.", "They've got one just for Brad. It's on mute."],
	"boxkite": ["I knocked. Somebody said \"kite\"."],
	"boxkite2": ["It stopped humming when I got close. It's being polite."],
	"notgnome": ["He blinked. The label's changed. \"PROBABLY A GNOME.\""],
	"golfballs": ["One's got a name on it. \"KEVIN.\" Who's Kevin?"],
	"notme": ["He's got better posture than I have. They could've ASKED me to stand up."],
	"decaf": ["There's a petition to bring back regular. It's got one signature. It's been crossed out by the same pen."],
	"bfridge": ["The seventh one says \"THIS ONE IS A SANDWICH\". Nobody's touched it. It's obviously a trap."],
	"hangin": ["You can still tell it's hanging in there. You can tell from the branch."],
	"beigevend": ["I bought the diet ones. I ate one. I couldn't tell you when."],
	"trufflepic": ["There's a little card. \"Artist unknown.\" I SIGNED it."],
	"walknotice": ["I read it twice. That's too interesting. I'll walk on."],
	"tractor": ["It's a foot to the left of where it was."],
	"cow46": ["She blinked. ...I take it back. That was the other eye."],
	"silo": ["There's a scorch mark. That was 2011. I'd like to thank Gus for not mentioning it."],
	"cowstack": ["The top one's asleep. The bottom one's a saint."],
	"scarecrow": ["He's got my sleeves. He's got a better crow problem."],
	"mazesign": ["Under the four dollars: \"FIVE FOR NORBERT.\" That's for the search party."],
	"viewsign": ["Somebody's written \"parking was good\"."],
	"moonscope": ["She's still waving. ...I'll wave back. It'd be RUDE not to."],
	"mooncar2": ["It's an open juice box. On the Moon. Not one drop's gone anywhere. It doesn't know it can."],
	"mooncar3": ["There's a ticket on it. \"PARKED TOO WELL.\""],
	"moonbin": ["...No. It's a historic sandwich. It belongs to everybody."],
}


static func twice(id: String, first: String) -> String:
	if not TWICE.has(id) or first == "": return first
	var n := int(G.looked.get("tw_" + id, 0))
	G.looked["tw_" + id] = mini(n + 1, 9)
	return first if n == 0 else TWICE[id][mini(n, TWICE[id].size()) - 1]


## Word gets around about the story, too. [who, from this step, until this one, what's said], once each.
const WORD := [
	["Wanda", "sheriff", "paid", [["Wanda", "Ida says you came down in her begonias, sugar."], ["Norb", "From SPACE, Wanda."], ["Wanda", "Well, sit down, then. That's a long way on an empty stomach."]]],
	["Some Kid", "sheriff", "sneak1", [["Some Kid", "Did it have cup holders?"], ["Norb", "Did what have cup holders?"], ["Some Kid", "The ship."], ["Norb", "...I didn't look. I had ONE job, and I didn't look."]]],
	["Ms. Quill", "sheriff", "sneak1", [["Ms. Quill", "I've moved the books on flying saucers, Mr. Plunkett. They're at your height now."], ["Norb", "So you BELIEVE me."], ["Ms. Quill", "I believe you've been using the globe as a stepstool."]]],
	["Brad", "paid", "board", [["Brad", "Bro. How does it end?"], ["Norb", "How does what end?"], ["Brad", "The thing about the balloon. I was out before the end."], ["Norb", "It doesn't end, Brad. That's the POINT of it."], ["Brad", "...I've GOT to know, bro."]]],
	["Dot", "paid", "board", [["Dot", "I hear you had a job, hon. How was it?"], ["Norb", "It was a whole DAY, Dot."], ["Dot", "They do come like that."]]],
	["Wanda", "post", "board", [["Wanda", "Dale can't stop talking about your slides, sugar."], ["Norb", "Finally. Which one?"], ["Wanda", "The otter."], ["Norb", "The otter wasn't PART of it!"], ["Wanda", "I'd have opened with the otter, hon."]]],
	["Sheriff Buckley", "post", "board", [["Sheriff Buckley", "Your photographs went in the good drawer, son."], ["Norb", "And who's going to look at them in there?"], ["Sheriff Buckley", "Me. It's where I keep the forks."]]],
	["Mrs. Hendershot", "post", "board", [["Mrs. Hendershot", "I kept the chair, dear."], ["Norb", "That's OUR chair."], ["Mrs. Hendershot", "I know. I've got it written down."]]],
	["Kiran", "post", "board", [["Kiran", "How'd the presentation go, man?"], ["Norb", "They asked about the chairs."], ["Kiran", "Dude. They asked questions? That's huge."]]],
	["Some Kid", "post", "board", [["Some Kid", "Who won?"], ["Norb", "It was a press conference. It isn't a contest."], ["Some Kid", "My mom says it was the sausages."]]],
	["Gus", "card", "lane13", [["Gus", "You see Forty Seven, while you were up there?"], ["Norb", "She goes by DENISE now. She's got a parking spot."], ["Gus", "..."], ["Gus", "I always said she'd do well."]]],
	["Sheriff Buckley", "board", "lane13", [["Sheriff Buckley", "There's a smell out on Route 9, son. I've had six calls."], ["Norb", "It's swamp gas, Dale."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Is that what it's like, when I say it?"]]],
	["Wanda", "board", "lane13", [["Wanda", "We had two fellas in from out of town. Or one. I know I poured a coffee."], ["Norb", "What did they say?"], ["Wanda", "\"No.\" To everything. I asked if they'd like the check. They tipped lovely, though."]]],
	["Dot", "board", "lane13", [["Dot", "Man was in for lemon polish. Nine cans."], ["Norb", "What did he look like?"], ["Dot", "I rang him up, hon. I couldn't swear I was there."]]]]


static func word(s: Story, who: String) -> Array:
	for i in WORD.size():
		var q: Array = WORD[i]
		if q[0] != who or G.looked.has("word_%s_%s" % [q[1], who]) or not s.at_least(q[1]) or s.at_least(q[2]): continue
		G.looked["word_%s_%s" % [q[1], who]] = 1
		return q[3]
	return []


## What he turns over on the way from one part to the next, out loud, once each. He has to have been walking for a bit.
const MULLS := {
	"sheriff": ["I'm outdoors. In public. In another man's pants. This is what the TRUTH costs.", "Is it \"THEY'RE real\", or \"they're REAL\"? I'll only get one shot at it."],
	"camera": ["Swamp gas. Gas doesn't give you a NUMBER and a seat.", "In focus, he said. They won't hold still. That's not my thumb's fault."],
	"photos": ["A pond, a mailbox, and nine gnomes. Three points. That's a triangle.", "One for the Sheriff. One for the forum. One for the fridge."],
	"post": ["Don't run, Norbert. A man running home with a camera's got something to lose.", "They'll say, \"Where's the duck?\" And I'll say, \"EXACTLY.\""],
	"sneak1": ["The carpet's nicer than ours. I'm walking on the evidence."],
	"sneak2": ["\"B. PLUNKETT.\" In her own handwriting. They must've made her LABEL it."],
	"cow_plan": ["Carpets. Mattresses. Tupperware. They're not invading us. They're FURNISHING."],
	"suit": ["A barn's just a basement that's lost its nerve."],
	"circle": ["I'm half a cow, in the dark, in a maze. If Brad sees this I'll have to move.", "Moo. MOO. ...Moo? It's all in the middle."],
	"lanyard": ["Walk like a cow. Think like a cow. ...I've had the same thought for a whole minute. It works."],
	"records": ["My own file. I hope there's a photo. I hope they got the hat."],
	"bp_ask": ["B.P. Two letters. It could be anybody with a first name and a last name. That's MOST people.", "Everybody I ask gets a look on their face. It's the same look."],
	"bp_glass": ["One glass, one ceiling, one o'clock. I've had worse plans. I've had worse glasses."],
	"plate": ["She writes down every car that goes by. Some people call that nosy. I call it a DATABASE."],
	"bus": ["I haven't been past the lanes on PURPOSE since the dentist. I was eleven. I still don't know what he was looking for."],
	"beds": ["All these mattresses, and not one customer. Then who's it all for?"],
	"blend": ["A whole minute without explaining anything. My TEETH hurt."],
	"gas": ["Two hundred and twelve reports. They'll have given me a whole drawer. I hope it's a good drawer."],
	"reading": ["They all left in a line. They held the door for each other. That's the neatest panic I ever caused."],
	"arrive": ["A plaza, a shuttle, and a parking problem. It's Cleveland, with an extra moon."],
	"museum": ["Mom's somewhere on this planet with a hot dish. It'll be getting cold.", "They stand in line here. With gaps. We could learn from these people."],
	"mild": ["They've got a Mild Street. We've got a Gravy Boulevard. I'm in no position to judge.", "I should've brought something. You don't show up to a rescue EMPTY HANDED."],
	"signs": ["Eleven years I've been telling this town to look up. Now it's looking up, and I'd like it to stop.", "Five names. I've got six friends on the forum, and four of them are me. I'll have to try the REAL ones."],
	"moonpark": ["The Moon. And I'm in sandals."],
	"moonlost": ["One small step for a man. A whole lot of them for these knees."],
	"moonfuel": ["No wind, no neighbors, nobody at the door. I could live here. I'd need a longer extension cord."],
	"moonswitch": ["It's got an OFF switch. The forum's going to want to know who pays the bill."],
	"moonhome": ["It's only dark. I LIVE in the dark. I've got a lamp, but it's the same idea."],
}
const MULL_AT := [9.0, 34.0] # seconds on his feet


## A cold one: from the basement's own fridge, and from the machine.
const FIZZ := [
	["Mountain Fizz. I can hear colors again.", "Eleven left. There's always eleven left.", "That's breakfast.", "It went down the wrong way. It went down EVERY way.", "The grape's still in there. He's part of the fridge now.",
		"Cold. Loud. GREEN.", "One more, and I'll see the back of my own head.", "Best before... I've put my thumb over it.", "Ahh. My teeth are humming.", "Four of my five food groups. The fifth's tenders."],
	["It took my dollar and gave me two. Suspicious. Delicious.", "It's warm. It's from a COLD machine. Explain that.", "I pressed Lemon. It knew better.", "It hums when I pay. It's the only thing in town that's HAPPY to see my money.",
		"It rolled out before I'd pressed anything. We've got an understanding.", "Mountain Fizz. Now with more mountain.", "It tried to keep my dollar. I ironed it. The machine backed down.", "That one was dented. It's got a story. I drank the story."],
]
## A new hat: turned up in a search, or given to him by somebody.
const HATTED := [
	["A HAT. A hat I don't have.", "It fits. Hats always fit me. It's my one gift.", "Hello, gorgeous.", "This was in a drawer? Monsters.", "Somebody LEFT this. Somebody's walking around with an ordinary head.", "Come here. You're safe now. You're with a professional.", "I only came in to look. I'm leaving with a brim.", "It was just lying there. Being a hat. With nobody to be a hat on.", "That's a good one. I'm going to need a bigger Sunday."],
	["A HAT. For me.", "It fits. Hats always fit me. It's my one gift.", "I EARNED that. With my head.", "It's official. It's got a brim.", "I'd like to thank my head.", "I'll wear it on Sundays. And today.", "Somebody looked at a hat, and thought of me.", "I don't know what to say. I'll let the hat say it."],
]


static func mull(id: String, walked: float) -> String:
	var n := int(G.looked.get("mull_" + id, 0))
	if n >= MULLS.get(id, []).size() or walked < MULL_AT[n]: return ""
	G.looked["mull_" + id] = n + 1
	return MULLS[id][n]


static func wrong_pair(a: String, b: String) -> String:
	return WRONG.get(a + " " + b, WRONG.get(b + " " + a, ""))


## Mom, small, a long way off. `up` is for waving.
static func mom(on: Mini, foot: Vector2, k: float, up := false, dishes := 0) -> void:
	k *= 0.75
	var o := {"face": 0.6}
	if up: o = {"right": foot + Vector2(38 + sin(on.t * 7.0) * 7.0, -128) * k}
	elif dishes > 0: o = {"left": foot + Vector2(-16, -56) * k, "right": foot + Vector2(24, -56) * k}
	Dolls.draw(on, "Mom", foot, k, o)
	for i in dishes: # they've all got lids
		on.draw_rect(Rect2(foot + Vector2(-20, -64 - i * 13) * k, Vector2(48, 11) * k), Color("e8e4d8"))
		on.draw_rect(Rect2(foot + Vector2(-23, -66 - i * 13) * k, Vector2(54, 4) * k), Color("4a9ac8"))


# ================================================================ the trust fall

class Fall extends Mini:
	## Lean back, let go, and then the hard part: don't do anything. Whatever he presses on the way down is him grabbing the table.
	## Each round: [what it's called, how long he falls for, [[when, who, what's said]], when his nerve goes, what it says then]
	const ROUNDS := [
		["ONE: EYES OPEN", 3.2, [[0.0, "Plorb", "Right behind you."], [1.7, "Plorb", "Still right behind you."]], -1.0, ""],
		["TWO: HE MIGHT SNEEZE", 4.8, [[0.0, "Plorb", "Both arms out. Look at these arms."], [1.4, "Plorb", "Ah. AH. Aaah..."], [3.5, "Plorb", "...No. It went."]], 1.7, "HE'S GOING TO SNEEZE!  %s!  GRAB THE TABLE!"],
		["THREE: EYES SHUT", 6.8, [[0.0, "Plorb", "Both eyes, please. I can see that one."], [1.5, "Plorb", "Oh, is that where I left my pen?"], [3.0, "Norb", "(That was from over there. He's over THERE!)"], [5.0, "Plorb", "Mm? Yes, yes. Arms."]], 3.2, "LOOK!  %s!  JUST A QUICK LOOK!"]]
	const GRABBED := ["He grabbed the table. The table wasn't ready either.", "That was a sit. Plorb has written down \"sit\".", "He looked. Plorb was right there. Plorb looks hurt."]
	const CAUGHT := ["Caught. By somebody. On purpose.", "Caught. Bless you. \"I didn't sneeze.\" \"In advance.\"", "Caught. With a pillow. That's where he went. He went for a pillow."]
	var n := 0
	var lean := 0.0
	var fall := -1.0 # how long he's been going, or he's still holding on
	var rest := 0.0
	var said := ""
	var good := false
	var again := false
	var went: Array = []
	var wait_ := 0.0 # how long he's been thinking about it
	var tip := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func held() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		if rest > 0.0:
			rest -= dt
			if not good: tip = move_toward(tip, 0.0, dt * 3.0)
			if rest <= 0.0:
				if not good and not again: again = true
				else:
					went.append(good)
					again = false
					if n + 1 >= ROUNDS.size():
						end(went.count(true) / float(ROUNDS.size()), 0.2)
						return
					n += 1
				said = ""
				lean = 0.0
				tip = 0.0
				fall = -1.0
				wait_ = 0.0
			return
		if fall < 0.0:
			wait_ += dt
			if held(): lean = minf(1.0, lean + dt * 0.8)
			elif lean >= 1.0 or wait_ > 14.0: # Plorb gives him a nudge, in the end
				fall = 0.0
				Sound.play("whoosh", -10.0, 0.7)
			else: lean = maxf(0.0, lean - dt * 1.2)
			tip = lean * 0.2
			return
		fall += dt
		var k := clampf(fall / float(ROUNDS[n][1]), 0.0, 1.0)
		tip = 0.2 + 0.92 * (k * 0.55 + 0.45 * k * k * k)
		if fall > 0.4 and Controls.stick().length() > 0.6: _done(false)
		elif k >= 1.0: _done(true)

	func _done(ok: bool) -> void:
		good = ok
		said = CAUGHT[n] if ok else GRABBED[n]
		rest = 2.3
		Sound.play("win" if ok else "bonk")
		if ok: poof(area.position + Vector2(560, 250), "", UI.GREEN, 14, "star")

	func _input(e: InputEvent) -> void:
		if ended or fall < 0.4 or rest > 0.0: return
		var grab := Mini.pressed(e)
		for a: String in ["g_lecture", "g_run", "g_sneak", "g_photo"]:
			if InputMap.has_action(a) and e.is_action_pressed(a): grab = true
		if not grab: return
		get_viewport().set_input_as_handled()
		_done(false)

	func _plorb(c: Vector2) -> void:
		var off := fall > 0.0 and rest <= 0.0 and (n == 1 and fall > 1.4 and fall < 3.5) # that's a wink, or a sneeze
		var up := 26.0 if off else 0.0
		Dolls.draw(self, "Plorb", c, 1.35, {"face": -1.0, "turn": 24.0, "left": c + Vector2(-118 + up * 2.4, -98 - up * 2.0), "right": c + Vector2(-104 + up * 2.4, -72 - up * 2.0),
			"lids": 0.1 if off else -1.0, "gape": 1.0 if off else -1.0, "nod": -0.2 if off else 0.0})

	var room: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 420), 318, {"dim": 0.8})
		room.wall(Color("4a6474"), 10, Color("2c3a44")).ground(Color("6c7e8a"), 10)
		for i in 3: room.panel(Rect2(150 + i * 250, 84, 130, 74), Color("1a2830"), 0, 0.06).panel(Rect2(156 + i * 250, 90, 118, 62), Color("3a8a86"), 0, 0.08, 0.25)
		room.m.soft(room.floor_at(185, 356) + Vector3(0, 0.96, 0), Vector3(1.75, 0.1, 0.7), 0.04, Color("c8d4dc")) # the table he isn't to grab
		for x: float in [-0.75, 0.75]: room.m.box(room.floor_at(185, 356) + Vector3(x, 0.46, 0), Vector3(0.1, 0.92, 0.5), Color("8a98a4"))
		room.prop("cowpod", 758, 332)

	func _draw() -> void:
		var use := Controls.key("use")
		frame("EXPERIMENT 2: TRUST FALL", "Hold %s to lean back. Let go to fall. Then touch nothing." % use)
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if room == null: _room()
		room.show(self, r.position)
		draw_colored_polygon([r.position + Vector2(360, 0), r.position + Vector2(520, 0), r.position + Vector2(680, 356), r.position + Vector2(240, 356)], Color(0.8, 1.0, 0.9, 0.05))
		var foot := r.position + Vector2(330, 356)
		_plorb(foot + Vector2(232, 0))
		var shut := n == 2 and rest <= 0.0
		var up := smoothstep(2.3, 1.9, rest) if rest > 0.0 and good else 0.0 # scooped
		if up > 0.0 and n == 2: Net.Pic._oval(self, foot + Vector2(150, -76), Vector2(44, 20) * up, Color("f0ecdc")) # the pillow
		FirstGames.norb(self, foot + Vector2(34, -70) * up, tip + up * 0.3, shut, clampf(fall * 0.4, 0.0, 1.0) if fall > 0.0 else 0.0, 1.25, {"left": foot + Vector2(-80 + lean * 24, -78)} if fall < 0.0 and rest <= 0.0 else {}) # one hand on the table
		if shut and fall >= 0.0: draw_rect(r, Color(0.02, 0.02, 0.05, minf(0.97, fall * 2.4))) # they're shut
		draw_rect(r, UI.LINE, false, 2)
		text(r.position + Vector2(18, 32), ROUNDS[n][0], 22, UI.AMBER, Kit.bold)
		for i in ROUNDS.size():
			draw_circle(r.position + Vector2(760 + i * 26, 26), 9, Color("3a4650") if i >= went.size() else UI.GREEN if went[i] else Color("ff6a5a"))
		var line := ""
		var c := UI.TEXT
		if rest > 0.0:
			line = said
			c = UI.GREEN if good else Color("ff8a7a")
		elif fall < 0.0: line = "Now let go." if lean >= 1.0 and wait_ < 5.5 else "I AM letting go. This is what it looks like when I let go." if lean >= 1.0 else "Leaning. I'm leaning." if lean > 0.05 else "Again. Everybody gets another one." if again else "One hand on the table. For the TABLE'S sake."
		else:
			for q: Array in ROUNDS[n][2]:
				if fall >= float(q[0]):
					line = "%s: %s" % [q[1], q[2]] if q[1] != "Norb" else q[2]
					c = Color("c8b0e8") if q[1] == "Plorb" else UI.TEXT
			var from := float(ROUNDS[n][3])
			if from >= 0.0 and fall > from and fall < from + 1.7: # that's his nerve talking. It isn't an instruction
				var shake := Vector2(sin(t * 61.0), cos(t * 53.0)) * 3.0
				shout(r.position + Vector2(420, 118) + shake, str(ROUNDS[n][4]) % use, 27, Color("ffb03a"), Kit.title)
		draw_rect(Rect2(r.position + Vector2(0, 378), Vector2(840, 42)), Color(0, 0, 0, 0.75))
		middle(r.position + Vector2(420, 406), line, 23, c)


# ================================================================ half a sandwich each

class Snack extends Mini:
	## He cuts, and the hand behind the curtain picks. Then the other way round. And then there's one chip left, and two people with manners.
	const V := "The curtain"
	const PUSH := [["After you.", "No, no. After you."], ["I couldn't possibly.", "But I had the first pick of the sandwich."], ["You're the guest.", "...I thought YOU were the guest."]]
	var part := 0 # the sandwich, the pickle, the chip
	var x := 0.3 # the knife, or which half
	var tall: Array = [] # how thick it is, all the way along
	var cut := -1.0
	var took := -1 # the half that went behind the curtain
	var rest := 0.0
	var said := ""
	var who := ""
	var got := 0.0
	var reach := 0.0 # how far the hand's out
	var pushes := 0
	var power := 0.0
	var rise := 0.0
	var holding := false
	var chip := 0.0 # 0 is his side, 1 is the curtain
	var to := 0.0
	var back_ := false # it's on its way home
	var halves := 0.0
	var ready_ := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		var lump := randf_range(0.16, 0.3) if randf() < 0.5 else randf_range(0.7, 0.84)
		for i in 40:
			var q := i / 39.0
			tall.append(0.55 + 0.45 * exp(-pow((q - lump) / 0.13, 2.0)) + 0.06 * sin(i * 0.9))
		speak("", "It's thicker at one end. They've put all the FILLING at one end.")
		rest = 0.0

	func speak(w: String, words: String) -> void:
		who = w
		said = words

	## How much of it is to the left of here.
	func share(at: float) -> float:
		var a := 0.0
		var all := 0.0
		for i in tall.size():
			all += tall[i]
			a += tall[i] * clampf(at * tall.size() - i, 0.0, 1.0)
		return a / all

	func step(dt: float) -> void:
		if ended: return
		if rest > 0.0:
			rest -= dt
			if part < 2: reach = move_toward(reach, 1.0 if rest > 1.0 else 0.0, dt * 2.6)
			if halves > 0.0: halves = minf(1.0, halves + dt * 1.6)
			if rest <= 0.0: _next()
			return
		if not held(): ready_ = true
		match part:
			0:
				x = clampf(x + Controls.stick().x * dt * 0.42, 0.04, 0.96)
			1:
				if absf(Controls.stick().x) > 0.5: x = 0.25 if Controls.stick().x < 0 else 0.75
			2:
				if chip != to:
					chip = move_toward(chip, to, dt * maxf(0.12, absf(chip - to) * 2.6))
					if chip == to: _stopped()
				elif holding:
					rise += dt * Settings.by(0.6, 0.85)
					power = pingpong(rise, 1.0)
					if not held():
						holding = false
						to = clampf(power * 1.18, 0.05, 1.1)
						Sound.play("whoosh", -14.0, 1.3)
				elif held() and ready_:
					holding = true
					rise = 0.0
				elif Controls.stick().x < -0.7: _take()

	func held() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0: return
		if e is InputEventMouseMotion and part < 2:
			var q := (mouse_at(e).x - area.position.x - 160.0) / 560.0
			x = clampf(q, 0.04, 0.96) if part == 0 else (0.25 if q < 0.5 else 0.75)
		if part < 2 and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if part == 0: _cut()
			else: _choose()

	func _cut() -> void:
		cut = x
		var a := share(x)
		took = 0 if a > 0.5 else 1
		var off := absf(a - 0.5)
		Sound.play("tick")
		if off < Settings.by(0.07, 0.045):
			got += 1.0
			speak(V, "They're the same. I can't tell which one to be sorry about.")
			poof(area.position + Vector2(440, 220))
		elif off < 0.14:
			got += 0.5
			speak(V, "I took the big one. I panicked. I'm so sorry. It's very good.")
		else: speak(V, "Is that... all of it? For ME? You've only got a corner!")
		rest = 3.2

	func _choose() -> void:
		var left := x < 0.5 # the small end: the knife slipped
		took = 1 if left else 0
		Sound.play("item")
		if left:
			got += 1.0
			speak(V, "That's the small one. You... you know that's the small one?")
			poof(area.position + Vector2(300, 220))
		else:
			got += 0.4
			speak(V, "Good. You should have it. I've had pickle before. Once.")
		rest = 3.2

	func _next() -> void:
		took = -1
		cut = -1.0
		reach = 0.0
		ready_ = false
		part += 1
		if part == 1:
			x = 0.75
			speak(V, "My turn to cut. Sorry. My hand does this when there's people.")
		elif part == 2: speak("", "One chip left. The LAST chip. Nobody move.")
		else:
			end(clampf(got / 3.0, 0.0, 1.0), 0.2)
			part = 2
			halves = 1.0

	func _stopped() -> void:
		if back_:
			back_ = false
			ready_ = false
			if pushes >= PUSH.size(): _snap(false)
			return
		var ok := to > 0.78 and to < 1.0
		if ok: got += 1.0 / PUSH.size()
		Sound.play("good" if ok else "bonk", -6.0)
		speak(V, str(PUSH[pushes][1]) if ok else "OW. That's my elbow. ...After you." if to >= 1.0 else "It didn't reach. I'll meet it halfway. ...After you.")
		pushes += 1
		back_ = true
		get_tree().create_timer(1.7, false).timeout.connect(func() -> void: to = 0.0)

	func _take() -> void:
		Sound.play("item")
		_snap(true)

	## It comes to the same thing in the end.
	func _snap(mine: bool) -> void:
		halves = 0.01
		Sound.play("tick", 0.0, 0.6)
		speak(V, "No, that's fine. I'm not even hungry. (GRRRRRGL.)  ...Oh. HALF?" if mine else "It broke. We both had hold of it, and it... wait. That's TWO chips.")
		rest = 3.4

	func _hand(at: Vector2) -> void:
		var skin := Color("8ab0a0")
		draw_line(Vector2(at.x, area.position.y + 60), at, skin.darkened(0.12), 26)
		draw_circle(at, 19, skin)
		for q: float in [-1.0, 0.0, 1.0]: draw_line(at + Vector2(q * 10, 8), at + Vector2(q * 17, 40), skin, 9)

	var room: Scenery
	var drape: Node3D
	var board: Node3D

	func _room() -> void: # the table, from above, and a curtain so that nobody has to be looked at
		room = Scenery.new(self, Vector2(840, 366), 366)
		room.m.box(room.wall_at(420, 183, -0.05), Vector3(11.4, 5.6, 0.1), Color("7a6048"), 1)
		board = room.put(Kit.show(Kit.Mesher.new().soft(Vector3.ZERO, Vector3(8.53, 2.7, 0.2), 0.08, Color("d2a468"), 12).done()), room.wall_at(420, 229, 0.12))
		var cloth := Kit.Mesher.new()
		for i in 30: cloth.cyl(room.wall_at(i * 29.0, 78 + (i % 3) * 3, 0.2 + 0.09 * (i % 2)), 0.23, 0.2, 1.4, Color("c0547a").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
		drape = room.put(Kit.show(cloth.done()), Vector3.ZERO)

	func _draw() -> void:
		var use := Controls.key("use")
		frame("EXPERIMENT 3: SHARE A SNACK", ["Left and right, then %s to cut. They pick first." % use, "They cut, you pick. Left or right, then %s." % use, "Hold %s and let go to slide it over. Or push left to keep it." % use][mini(part, 2)])
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if room == null: _room()
		if drape.visible != (part < 2):
			drape.visible = part < 2
			board.visible = part < 2
			room.again()
		room.show(self, r.position)
		if part == 2: _chips(r)
		else: _food(r)
		draw_rect(r, UI.LINE, false, 2)
		draw_rect(Rect2(r.position + Vector2(0, 366), Vector2(840, 54)), Color(0, 0, 0, 0.75))
		middle(r.position + Vector2(420, 400), said if who == "" else "\"%s\"" % said, 23, UI.TEXT if who == "" else Color("a8e0cc"))

	func _food(r: Rect2) -> void:
		var o_ := r.position + Vector2(140, 230)
		var wide := 560.0
		var at := (cut if cut >= 0.0 else 1.0) if part == 0 else 0.3
		var apart := 0.0 if part == 0 and cut < 0.0 else 16.0
		for side in 2:
			var a := 0.0 if side == 0 else at
			var b := at if side == 0 else 1.0
			if b - a < 0.01 or took == side and rest < 1.2 and rest > 0.0: continue # it's gone
			var p := o_ + Vector2((apart if side == 1 else -apart), -reach * 26.0 if took == side and rest < 2.2 else 0.0)
			if part == 0: _sandwich(p, a, b, wide)
			else: _pickle(p, a, b, wide)
		if rest > 1.0 and took >= 0:
			var mid := (at / 2.0 if took == 0 else (1.0 + at) / 2.0) * wide
			_hand(o_ + Vector2(mid, -140 + reach * 90.0))
		if rest <= 0.0:
			if part == 0:
				var k := o_ + Vector2(x * wide, 0)
				draw_line(k + Vector2(0, -88), k + Vector2(0, 88), Color(1, 1, 1, 0.35), 2)
				draw_colored_polygon([k + Vector2(-4, -134), k + Vector2(5, -134), k + Vector2(5, -58), k + Vector2(0, -46), k + Vector2(-4, -58)], Color("e0e6ea"))
				draw_rect(Rect2(k + Vector2(-7, -180), Vector2(14, 48)), Color("3a2a20"))
			else:
				var b := Rect2(o_ + Vector2(-20, -58), Vector2(0.3 * wide + 8, 116)) if x < 0.5 else Rect2(o_ + Vector2(0.3 * wide + 12, -58), Vector2(0.7 * wide + 12, 116))
				draw_rect(b, UI.AMBER, false, 4)

	## A strip of it from a to b, between two heights that change along the way.
	func _strip(p: Vector2, a: float, b: float, wide: float, over: Callable, under: Callable, c: Color) -> void:
		var pts := PackedVector2Array()
		for i in 41: pts.append(p + Vector2(lerpf(a, b, i / 40.0) * wide, over.call(lerpf(a, b, i / 40.0))))
		for i in 41: pts.append(p + Vector2(lerpf(b, a, i / 40.0) * wide, under.call(lerpf(b, a, i / 40.0))))
		draw_colored_polygon(pts, c)

	func _sandwich(p: Vector2, a: float, b: float, wide: float) -> void:
		var fat := func(q: float) -> float: # how high the filling comes
			var k := clampf(q, 0.0, 1.0) * (tall.size() - 1)
			return lerpf(tall[int(k)], tall[mini(int(k) + 1, tall.size() - 1)], fmod(k, 1.0)) * 84.0 - 18.0
		var end_ := func(q: float) -> float: return 16.0 * pow(absf(q * 2.0 - 1.0), 10.0) # it's round at the ends
		_strip(p, a, b, wide, func(_q: float) -> float: return 26.0, func(q: float) -> float: return 58.0 - end_.call(q), Color("c08a4a"))
		_strip(p, a, b, wide, func(_q: float) -> float: return 26.0, func(_q: float) -> float: return 34.0, Color("f0d8a4"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 30.0 + sin(q * 90.0) * 5.0, Color("7ab04a"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 25.0 - fat.call(q) * 0.12, Color("e8a498"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 26.0 - fat.call(q) * 0.5, Color("d8584a"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 27.0 - fat.call(q) * 0.78 + sin(q * 70.0) * 3.0, Color("f0c850"))
		_strip(p, a, b, wide, func(q: float) -> float: return -8.0 - fat.call(q) + end_.call(q) * 1.4, func(q: float) -> float: return 28.0 - fat.call(q), Color("c8924e"))
		for i in 13: # the seeds
			var q := (i + 0.5) / 13.0
			if q > a and q < b: draw_circle(p + Vector2(q * wide, 4.0 - fat.call(q) + (i % 3) * 5), 2.5, Color("f6e6c0"))

	func _pickle(p: Vector2, a: float, b: float, wide: float) -> void:
		var h := func(q: float) -> float: return 44.0 * sqrt(maxf(0.0, 1.0 - pow(q * 2.0 - 1.0, 2.0))) + 0.5
		_strip(p, a, b, wide, func(q: float) -> float: return -h.call(q), func(q: float) -> float: return h.call(q), Color("6a9a3a"))
		_strip(p, a, b, wide, func(q: float) -> float: return -h.call(q) * 0.72, func(q: float) -> float: return -h.call(q) * 0.5, Color("8ab85a"))
		for i in 16:
			var q := (i + 0.7) / 17.0
			if q > a and q < b: draw_circle(p + Vector2(q * wide, h.call(q) * (0.55 if i % 2 else -0.1)), 4, Color("4a7a2a"))

	func _chips(r: Rect2) -> void:
		var from := r.position + Vector2(130, 210)
		var far := 560.0
		draw_rect(Rect2(from + Vector2(-60, -54), Vector2(far + 150, 108)), Color("6a5644"))
		draw_rect(Rect2(from + Vector2(0.78 * far, -54), Vector2(0.22 * far, 108)), Color(0.4, 0.9, 0.6, 0.16))
		for i in 7: draw_rect(Rect2(Vector2(from.x + far + 10 + i * 20, r.position.y), Vector2(20, 366)), Color("b04a6a").lightened(0.06 if i % 2 else 0.0)) # from the side
		draw_line(from + Vector2(-130, 26), from + Vector2(-66, 14), Color("ecc4aa"), 24)
		draw_circle(from + Vector2(-60, 12), 16, Color("ecc4aa"))
		var hand := from + Vector2(far + (6 if chip < 0.8 and not back_ else -10), 6)
		draw_line(hand + Vector2(60, 6), hand, Color("8ab0a0").darkened(0.12), 24)
		for q in 3: draw_line(hand, hand + Vector2(-32, -14 + q * 14), Color("8ab0a0"), 9)
		for side: float in ([0.0] if halves <= 0.0 else [-1.0, 1.0]):
			var c := from + Vector2(lerpf(chip * far, 0.0 if side < 0 else far - 40, halves) if halves > 0.0 else minf(chip, 1.02) * far, 0)
			var pts := PackedVector2Array()
			for i in 15:
				var a := i * TAU / 14.0
				var q := Vector2(cos(a) * 30, sin(a) * 24 + cos(a * 2) * 4)
				if side < 0.0: q.x = minf(q.x, sin(a * 5) * 3)
				elif side > 0.0: q.x = maxf(q.x, sin(a * 5) * 3)
				pts.append(c + q)
			draw_colored_polygon(pts, Color("f0c858"))
			draw_polyline(pts, Color("c8962e"), 3)
		if holding:
			bar(from + Vector2(-40, 96), 300, power, UI.GREEN if power * 1.18 > 0.78 and power * 1.18 < 1.0 else UI.AMBER)
		if pushes < PUSH.size() and not back_ and rest <= 0.0:
			text(from + Vector2(-60, -76), "\"%s\"" % PUSH[pushes][0], 22, UI.TEXT, Kit.hand)


# ================================================================ Mom's stories

class Stories extends Mini:
	## The batteries are in the remote, the remote's on the arm of her chair, and she's in the chair. She only looks around when
	## there's nothing on. So watch it: it's a good one.
	## Each line: [who, what they say, is she gripped, what Mom does when she isn't]
	const SHOW := [["Dr. Lance", "Nurse, this man's had nine operations. He's never paid for one.", true, ""], ["Nurse Vivian", "Somebody pays, Doctor. Every month. In cash.", true, ""],
		["The Announcer", "Is YOUR floor as clean as you've been telling people?", false, "\"I don't tell people, hon. They can see it.\""], ["Dr. Lance", "In cash? Then somebody's behind ALL of this.", true, ""], ["Nurse Vivian", "She made me promise. She said he must never find out.", true, ""],
		["Dr. Lance", "Hold my watch. Where's my watch?", false, "\"It's on your WRIST, sweetie. Norbert, tell him.\""], ["Nurse Vivian", "She only sends him in because she's worried about him.", true, ""], ["Dr. Lance", "Then I'll say it. I know who it is. It's...", true, ""],
		["The Announcer", "It's SOAP! New Lather Day! Now with a corner!", false, "\"They ALWAYS do that. Where's my clicker?\""], ["Nurse Vivian", "Doctor, he's waking up. He CAN'T see her here!", true, ""], ["Dr. Lance", "Quick! Into the closet! Not you, ma'am. Me.", true, ""],
		["The Announcer", "Later: a man with a very large fish.", false, "\"I like the fish man. Is that a draft?\""]]
	const JOBS := ["THE LITTLE HATCH", "BATTERY ONE", "BATTERY TWO"]
	var n := 0
	var on_ := 0.0
	var job := 0
	var k := 0.0
	var caught := 0
	var busted := 0.0
	var let := true # he's let go of it since she caught him
	var good := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func held() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func gripped() -> bool:
		return SHOW[n][2]

	func secs() -> float:
		return Settings.by(3.6, 3.0) if gripped() else 2.7

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		if busted > 0.0:
			busted -= dt
			if busted <= 0.0 and caught >= 3: end(0.34, 0.1)
			return
		on_ += dt
		if on_ > secs():
			on_ = 0.0
			n = (n + 1) % SHOW.size()
			Sound.play("tick" if gripped() else "ding", -14.0, 0.7)
		if not held(): let = true
		if held() and let:
			if not gripped() and on_ > Settings.by(0.75, 0.55):
				busted = 2.4
				let = false
				caught += 1
				k = 0.0
				Sound.play("bonk")
				return
			var was := k
			k += dt / 2.7
			if int(was * 6.0) != int(k * 6.0): Sound.play("tick", -12.0, 1.4)
			if k >= 1.0:
				k = 0.0
				job += 1
				Sound.play("item")
				if job >= JOBS.size():
					job = JOBS.size() - 1
					k = 1.0
					good = true
					end(1.0 - caught * 0.22, 0.5)
		else: k = maxf(0.0, k - dt * 0.12)

	var room: Scenery
	var arm: Scenery # the bit of her chair that's in front of her

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 336), 262, {"per": 150.0, "dim": 0.62})
		room.wall(Color("7a5e6c"), 8, Color("4a3430")).ground(Color("7a5844"), 1)
		room.m.soft(room.wall_at(209, 153, 0.05), Vector3(2.5, 1.86, 0.3), 0.06, Color("6a4428"), 1) # a big old one, in a cabinet
		room.m.box(room.floor_at(209, 262) + Vector3(0, 0.02, 0.1), Vector3(2.6, 0.1, 0.4), Color("4a2e1c"), 1)
		room.prop("rug", 560, 318, {"w": 3.2, "d": 1.3, "c": "6a4a72"})
		room.prop("armchair", 650, 310, {"c": "9a606c"}, -72.0, 1.6)
		room.panel(Rect2(480, 88, 74, 92), Color("5a3c26"), 1, 0.05).panel(Rect2(488, 96, 58, 76), Color("8aa0a8"), 0, 0.07)
		arm = Scenery.new(self, Vector2(150, 60), 44, {"per": 150.0, "dim": 0.62, "clear": true})
		arm.m.soft(arm.floor_at(75, 40) + Vector3(0, 0.08, 0), Vector3(0.8, 0.17, 0.2), 0.07, Color("9a606c").lightened(0.08), 15)

	func _draw() -> void:
		frame("MOM'S STORIES", "Hold %s to work on the remote. Let go when she stops watching." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if room == null: _room()
		room.show(self, r.position)
		var tv := Rect2(r.position + Vector2(44, 40), Vector2(330, 226))
		var watch := gripped() and busted <= 0.0
		var glow := Color("9ad0e8") if gripped() else Color("f0dc8a")
		draw_colored_polygon([tv.position + Vector2(330, 30), tv.position + Vector2(330, 200), r.position + Vector2(840, 360), r.position + Vector2(840, 10)], Color(glow, 0.06 + 0.02 * sin(t * 9.0)))
		draw_rect(tv, Color("22384a") if gripped() else Color("c8a83a"))
		draw_set_transform(tv.position + Vector2(165, 226))
		if gripped(): # two of them, very close to the camera
			for q: Array in [[-70.0, "e0b090", "2a2422", "f4f6f6", "Dr. Lance"], [70.0, "e8c0a8", "b05a3a", "f0c8d8", "Nurse Vivian"]]:
				var on: bool = SHOW[n][0] == q[4]
				var look := {"skin": q[1], "hair": q[2], "hair_style": "short" if q[0] < 0.0 else "waves", "top": q[3]}
				Dolls.bust(self, look, Vector2(q[0], -92), 36.0, {"face": -signf(q[0]), "turn": 16.0, "talk": on, "tint": Color.WHITE if on else Color(0.62, 0.62, 0.68), "clip": Rect2(-165, -226, 330, 226)})
				if q[0] < 0.0: draw_rect(Rect2(q[0] - 24, -88, 58, 24), Color("8ad8e8").darkened(0.0 if on else 0.35)) # he doesn't take it off for love, either
		elif SHOW[n][0] == "Dr. Lance": # just him, looking for it
			var x := sin(t * 3.0) * 60.0
			Dolls.bust(self, {"skin": "e0b090", "hair": "2a2422", "hair_style": "short", "top": "f4f6f6"}, Vector2(x, -92), 38.0, {"turn": 0.0, "gaze": Vector2(cos(t * 3.0) * 0.6, 0.3), "clip": Rect2(-165, -226, 330, 226)})
			draw_rect(Rect2(x - 27 + cos(t * 3.0) * 8.0, -84, 54, 25), Color("8ad8e8"))
		else:
			for i in 10: draw_line(Vector2(0, -110), Vector2(0, -110) + Vector2.from_angle(i * TAU / 10.0 + t * 0.6) * 100.0, Color(1, 1, 1, 0.3), 12)
			draw_rect(Rect2(-56, -140, 112, 66), Color("f8f4e8")); draw_rect(Rect2(-56, -140, 112, 18), Color("d8584a"))
		draw_set_transform(Vector2.ZERO)
		for i in 9: draw_line(tv.position + Vector2(0, 12 + i * 25), tv.position + Vector2(330, 12 + i * 25), Color(0, 0, 0, 0.1), 2)
		draw_rect(tv, Color.BLACK, false, 4)
		# the chair, and her in it, from the side
		var c := r.position + Vector2(640, 320)
		var lean := move_toward(0.0, 1.0, 1.0) * (18.0 if watch else -6.0)
		Dolls.draw(self, "Mom", c + Vector2(4, 6), 2.25, {"pose": "sit", "face": -1.0, "turn": 62.0, "bend": Vector3(lean * 0.012, 0, 0), "left": c + Vector2(-70, -100), "walk": 0.0,
			"gaze": Vector2(-0.1, 0.0) if watch else Vector2(0.85 + (0.0 if busted > 0.0 else sin(t * 4.0) * 0.2), 0.12), "gape": 0.25 if watch else -1.0, "talk": busted > 0.0})
		arm.show(self, c + Vector2(-110, -118))
		var rem := c + Vector2(-78, -116)
		draw_rect(Rect2(rem, Vector2(84, 20)), Color("2a2a30"))
		for i in 5: draw_circle(rem + Vector2(12 + i * 10, 10), 3, Color("8a8a94") if i else Color("d8584a"))
		if job == 0: draw_rect(Rect2(rem + Vector2(58 + k * 18.0, 3), Vector2(22, 14)), Color("44444e"))
		for i in 2:
			if job <= i + 1 and not (good and i == 1): draw_rect(Rect2(rem + Vector2(60, 3 + i * 8 - (k * 22.0 if job == i + 1 else 0.0)), Vector2(18, 6)), Color("d8a03a"))
		if held() and let and busted <= 0.0: # up from behind the chair
			draw_line(c + Vector2(110, 20), rem + Vector2(76, 26), Color("2b2a30"), 20)
			draw_circle(rem + Vector2(72, 22 + sin(t * 20.0) * 2.0), 13, Color("ecc4aa"))
		var hat := c + Vector2(150, 4 - (18.0 if held() and let else 0.0)) # somebody's hat, behind the chair
		Dolls.bust(self, "Norb", hat + Vector2(0, 22), 21.0, {"face": -1.0, "turn": 30.0, "lids": 1.0, "clip": Rect2(r.position, Vector2(840, 336))})
		draw_rect(r, UI.LINE, false, 2)
		text(r.position + Vector2(440, 34), JOBS[job], 20, UI.AMBER, Kit.bold)
		bar(r.position + Vector2(440, 44), 260, k, UI.GREEN)
		for i in 3: draw_circle(r.position + Vector2(736 + i * 28, 52), 9, Color("ff6a5a") if i < caught else Color("3a2e34"))
		draw_rect(Rect2(r.position + Vector2(0, 336), Vector2(840, 84)), Color(0, 0, 0, 0.78))
		middle(r.position + Vector2(420, 368), "%s: %s" % [SHOW[n][0], SHOW[n][1]], 23, Color("a8d8f0") if gripped() else Color("f0dc8a"))
		var line := ""
		if busted > 0.0: line = ["\"Norbert, are you touching my stories?\"", "\"Norbert. That's my CLICKER hand.\"", "\"Take them, sweetie. There's a whole drawer of them in the kitchen.\""][mini(caught, 3) - 1]
		elif not gripped(): line = SHOW[n][3]
		middle(r.position + Vector2(420, 402), line, 21, Color("f0b0c0"))


# ================================================================ Brad

class Bore extends Mini:
	## Anybody can bore a man to sleep by accident. The trick's to do it when he's rolling. Of the two things he could say next, only
	## one is dull enough.
	## Each: [the dull one, how it goes on, the other one, what Brad says to that]
	const PAIRS := [["How the brim of a hat is measured.", "There's the tape method. And there's the CALIPER method. I'll do both.", "The man who ate his own hat.", "He ATE it? Bro. Did he finish it?"],
		["Who prints our parking signs.", "It's a company in Dayton. They also do \"NO DIVING\".", "What's UNDER our parking signs.", "There's something UNDER them? Chat, are you hearing this?"],
		["The three kinds of string.", "There's twine. There's cord. And then there's string.", "The string that stopped a train.", "One string? A whole train?"],
		["My forum's rules, in order.", "Rule one. Rule one has four parts.", "The day I banned myself.", "You banned yourself? What did you DO?"],
		["Carpet tiles. A timeline.", "Before carpet tiles, there was only carpet.", "The carpet they won't let me describe.", "Okay, but like, what COLOR is it?"],
		["Which months have five Mondays.", "January does, some years. I've got a list of the years.", "The month they took out.", "They took out a month? Which one? Was it a good one?"],
		["My chair. Its measurements.", "Seat to floor, eighteen inches. Seat to CEILING, though...", "Who had my chair before me.", "Who had it? Bro. WHO HAD IT?"],
		["The proper way to wind a cable.", "Over, and under. Over, and under. Over...", "The cable that hums a tune.", "What tune? Hum it. Hum it into the mic."]]
	const TURNS := 7
	var deck: Array = []
	var n := 0
	var up := 0.8 # how far open his eyes are
	var row := 0
	var dull_left := true
	var show_ := 0.0
	var hit := false
	var line := ""
	var clock := 0.0
	var bored := 0
	var moved := false

	var booth: SubViewport
	var brad: Person
	var phone: Node3D
	var light: Node3D

	func matters() -> int: return 2

	## Wanda's, from across the table.
	func _booth() -> void:
		booth = SpyGames.world(self, Vector2i(420, 149), Vector3(0, 1.95, 5), Vector3(0, 1.36, 0), 1.3, Color("5a8a8e"))
		var m := Kit.Mesher.new()
		m.box(Vector3(0, 1.5, -1.2), Vector3(9, 4, 0.1), Color("8ab8bc"), 14)
		m.box(Vector3(0, 0.78, -1.13), Vector3(9, 0.16, 0.03), Color("e8e0d0"), 5)
		m.soft(Vector3(0, 1.0, -0.55), Vector3(2.7, 1.5, 0.3), 0.1, Color("b83a34"), 15)
		for i in 6: m.box(Vector3(-1.1 + i * 0.44, 1.05, -0.39), Vector3(0.02, 1.3, 0.03), Color("8a2a2a"))
		m.soft(Vector3(0, 0.84, 0.55), Vector3(3.0, 0.08, 0.8), 0.03, Color("ece4d4"))
		m.box(Vector3(0, 0.4, 0.3), Vector3(2.8, 0.82, 0.04), Color("a83a34"), 9)
		m.cyl(Vector3(-0.85, 0.88, 0.6), 0.27, 0.22, 0.03, Color("f4f0e8"), 0, 0, 16)
		for i in 4: m.cyl(Vector3(-0.85 + sin(i * 2.0) * 0.015, 0.91 + i * 0.04, 0.6), 0.18, 0.18, 0.038, Color("d89a4a").lightened(i * 0.04), 6, 0, 14)
		m.box(Vector3(-0.85, 1.085, 0.6), Vector3(0.07, 0.03, 0.07), Color("f6e08a"))
		m.cyl(Vector3(1.05, 0.88, 0.55), 0.055, 0.045, 0.2, Color("c83a2a")).cyl(Vector3(1.05, 1.08, 0.55), 0.03, 0.015, 0.05, Color("f0ece0"))
		m.cyl(Vector3(1.2, 0.88, 0.5), 0.05, 0.045, 0.17, Color("e8b83a"))
		SpyGames.stand(booth, Kit.show(m.done()), 0, 0)
		brad = Person.make("Brad", Cast.look("Brad"))
		SpyGames.stand(booth, brad, 0, -0.05, 6)
		m = Kit.Mesher.new()
		m.soft(Vector3.ZERO, Vector3(0.15, 0.29, 0.03), 0.012, Color("1a1a20")).ball(Vector3(0.04, 0.1, 0.016), Vector3(0.016, 0.016, 0.01), Color("6a6a7a"))
		var skin := Color(Cast.look("Brad").skin)
		m.soft(Vector3(0, -0.13, -0.02), Vector3(0.11, 0.1, 0.07), 0.04, skin).bar(Vector3(0, -0.15, -0.03), Vector3(-0.2, -0.36, -0.16), 0.05, skin)
		phone = SpyGames.stand(booth, Kit.show(m.done()), 0.52, 0.3, 10)
		light = Kit.show(Kit.Mesher.new().ball(Vector3(-0.045, 0.1, 0.018), Vector3(0.014, 0.014, 0.01), Color("ff3a3a"), 0, 2.0).done())
		phone.add_child(light)

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		deck = PAIRS.duplicate()
		deck.shuffle()
		dull_left = randf() < 0.5

	func secs() -> float:
		return Settings.by(12.0, 8.5)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				if up <= 0.02 or n + 1 >= TURNS:
					up = 0.0
					end(clampf(1.0 - (n + 1 - bored) * 0.2, 0.3, 1.0), 0.2)
					return
				n += 1
				clock = 0.0
				dull_left = randf() < 0.5
			return
		var x := Controls.stick().x
		if absf(x) > 0.5: row = int(x > 0.0)
		clock += dt / secs()
		if clock >= 1.0:
			hit = false
			line = "Brad: \"Bro? You froze. Is it buffering?\""
			up = minf(1.0, up + 0.15)
			show_ = 2.2
			Sound.play("bonk")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or show_ > 0.0: return
		if e is InputEventMouse:
			for i in 2: if _card(i).has_point(mouse_at(e)): row = i
		if not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		hit = (row == 0) == dull_left
		var q: Array = deck[n % deck.size()]
		if hit:
			bored += 1
			up = maxf(0.0, up - 0.21)
			line = "Norb: \"%s\"" % q[1]
			Sound.play("sleep")
		else:
			up = minf(1.0, up + 0.22)
			line = "Brad: \"%s\"" % q[3]
			Sound.play("bonk")
		show_ = 2.9

	func _card(i: int) -> Rect2:
		return Rect2(area.position + Vector2(30 + i * 420, 372), Vector2(400, 62))

	func _draw() -> void:
		frame("EXPLAINING", "Say the DULLER one. Left or right, then %s. Interesting wakes him up." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 298))
		if booth == null: _booth()
		var going := (1.0 - up) * 0.5 + (sin(t * 2.0) * 0.05 if up < 0.5 else 0.0)
		brad.nod = going
		brad.lids = up * 0.85 + 0.15 if up > 0.02 else 0.0
		if show_ > 0.0 and not hit: brad.talking = 0.1
		phone.position.y = 1001.31 - (1.0 - up) * 0.2 # it goes down as he does
		light.visible = int(t * 1.5) % 2 == 1
		Dolls.show(self, booth, r)
		var h := r.position + Vector2(420, 118 + going * 60.0)
		if up < 0.3: text(h + Vector2(66, -40 - fmod(t, 1.5) * 16.0), "Z z z", 24, Color("d8e8ff"), Kit.title)
		draw_rect(r, UI.LINE, false, 2)
		captioned(r.position + Vector2(18, 30), "AWAKE", 19, UI.TEXT, Kit.bold)
		bar(r.position + Vector2(84, 16), 170, up, Color("ff8a5a") if up > 0.5 else UI.GREEN)
		if show_ > 0.0: middle(area.position + Vector2(440, 412), line, 24, UI.GREEN if hit else Color("ff9a7a"))
		else:
			var q: Array = deck[n % deck.size()]
			for i in 2:
				var b := _card(i)
				draw_rect(b, Color("22303a") if i == row else Color("171b20"))
				draw_rect(b, UI.AMBER if i == row else UI.LINE, false, 3 if i == row else 2)
				middle(b.get_center() + Vector2(0, 8), "%s" % (q[0] if (i == 0) == dull_left else q[2]), 22, UI.TEXT if i == row else UI.DIM)
			draw_rect(Rect2(area.position + Vector2(30, 446), Vector2(820, 6)), Color("22262a")); draw_rect(Rect2(area.position + Vector2(30, 446), Vector2(820 * (1.0 - clampf(clock, 0, 1)), 6)), UI.AMBER)


# ================================================================ three photographs

class Shot extends Mini:
	## Take it again, properly. There's a thing he wants in it, and something else that keeps getting in it. And there's always
	## one more person in the picture. He never mentions her.
	const WHAT := {
		"duckpond": ["NO DUCKS", "Get the SIGN in the picture, and no ducks. Press %s.", ["That's a duck.", "Duck.", "Two ducks. They've brought a friend.", "He's POSING now."], "There. A pond, with absolutely nothing in it. CHILLING."],
		"stevebox": ["THE MAILBOX", "He leans in wherever you point. Lead him away, then whip back. Press %s.", ["AM I IN IT. I HOPED I WAS IN IT.", "I HAVE DONE MY BEST FACE. I HAVE THREE.", "THIS IS MY OUTDOOR FACE.", "SHALL I HOLD THE FLAG. I AM HOLDING THE FLAG."], "\"HUMAN.\" In his own handwriting. And no Steve in it."],
		"gnome0": ["NINE GNOMES", "It's dark under those hats. Hold %s and keep STILL till it clicks. Mind the sprinkler.", ["Water on the lens. It's the sprinkler.", "Now they're all smeared. They look like a parade.", "I moved. The gnomes didn't. That's how good they are.", "Drip. Drip."], "Nine gnomes. All looking up. Not ONE of them's told me why."]}
	const COLD := ["NINE GNOMES", "It's dark under those hats. Hold %s and keep STILL till it clicks. Mind the snow blower.", ["That's snow. It's the SNOW BLOWER.", "Now they've all got two hats. One's snow.", "I moved. The gnomes didn't. That's how good they are.", "It's gone down my collar. It's gone all the way down."], "Nine gnomes. All looking up. Not ONE of them's told me why."] # nobody waters a lawn in January
	var what: Array = []
	var view := Vector2(300, 210)
	var clk := 0.0 # it all stops for a photograph
	var of := ""
	var at := Vector2(420, 210) # the middle of what he's pointing at
	var it := Vector2.ZERO # what he wants
	var ducks: Array = []
	var steve := 420.0
	var spray := 0.0
	var hold := 0.0
	var misses := 0
	var rest := 0.0
	var said := ""
	var good := false
	var easy := false # they've given up getting in the way
	var snowy := Game.me != null and Game.me.place != null and Seasons.white(Game.me.place) # it's the same street he's standing in
	var ready_ := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		of = o.of
		what = COLD if of == "gnome0" and snowy else WHAT[of]
		it = {"duckpond": Vector2(300, 150), "stevebox": Vector2(280, 230), "gnome0": Vector2(420, 262)}[of]
		if of == "gnome0": view = Vector2(540, 220)
		at = Vector2(600, 200).clamp(view / 2, Vector2(840, 350) - view / 2)
		for i in 2: ducks.append(Vector2(randf_range(0.0, 3.0), 0.9 - i * 0.25))

	func held() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func duck(i: int) -> Vector2:
		var a: float = clk * ducks[i].y * Settings.by(0.75, 1.0) + ducks[i].x + i * 2.0
		return Vector2(380 + sin(a) * 270.0, 262 + sin(a * 1.7 + i) * 34.0 + i * 16.0) if not easy else Vector2(700 + i * 50, 296)

	func wet() -> bool:
		return not easy and absf(sin(clk * 0.9)) < 0.42 # it goes over, and it comes back

	func inside(p: Vector2, by: float) -> bool:
		return Rect2(at - view / 2, view).grow(by).has_point(p)

	func step(dt: float) -> void:
		if ended: return
		if rest <= 0.0: clk += dt
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				if good: end(clampf(1.0 - misses * 0.17, 0.3, 1.0), 0.1)
				elif misses >= 4: easy = true
			return
		at = (at + Controls.stick() * dt * 430.0).clamp(view / 2, Vector2(840, 350) - view / 2)
		if t > 40.0: easy = true
		if easy: steve = move_toward(steve, 780.0, dt * 200.0)
		else: steve = move_toward(steve, clampf(at.x + 30.0, 180.0, 720.0), dt * Settings.by(150.0, 190.0) * clampf(absf(at.x + 30.0 - steve) / 60.0, 0.15, 1.0))
		if not held():
			ready_ = true
			if hold > 0.25 and of == "gnome0": _miss()
			hold = 0.0
		elif of == "gnome0" and ready_ and t > 0.6:
			hold += dt / Settings.by(1.1, 1.4)
			if wet() and hold > 0.1 or Controls.stick().length() > 0.3 and hold > 0.2: _miss()
			elif hold >= 1.0:
				if inside(it, -40): _got()
				else: _miss()

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0: return
		if e is InputEventMouseMotion and hold < 0.1: at = (mouse_at(e) - area.position - Vector2(20, 60)).clamp(view / 2, Vector2(840, 350) - view / 2)
		if of == "gnome0" or t < 0.6 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		var clean := inside(it, -36)
		if of == "duckpond": clean = clean and not range(2).any(func(i: int) -> bool: return inside(duck(i), 6))
		else: clean = clean and absf(steve - at.x) > view.x / 2 + 34.0
		if clean: _got()
		else: _miss()

	func _got() -> void:
		good = true
		hold = 0.0
		said = what[3]
		rest = 2.6
		Sound.play("camera")
		Sound.play("clue")

	func _miss() -> void:
		hold = 0.0
		ready_ = false
		said = what[2][misses % 4]
		if of != "gnome0" and not inside(it, -36) and (of == "duckpond" and not inside(duck(0), 6) and not inside(duck(1), 6) or of == "stevebox"): said = "It isn't IN it. That's a very good picture of some grass."
		misses += 1
		rest = 1.9
		Sound.play("camera")
		Sound.play("bonk", -6.0)

	var yard: Scenery
	var birds: Array[Node3D] = []

	func _yard() -> void:
		yard = Scenery.new(self, Vector2(840, 350), 186.0 if of == "stevebox" else 190.0, {"per": 62.0, "sky": Looker.sky(Color("9acbe0")), "night": Looker.dark()})
		yard.open().ground(Looker.ground(Color("d6e0ec") if snowy else Color("7aa84e")), 0 if snowy else 6, 4.2 if of == "duckpond" else 1.0)
		match of:
			"duckpond":
				for i in 8: yard.prop("tree", 30 + i * 118, 112 + (i % 2) * 10, {"n": i, "s": 0.62, "c": Looker.ground(Color("4a7a3e") if i % 2 else Color("56884a"), 0.7).to_html(false)})
				var mid := yard.floor_at(400, 270)
				yard.m.at(mid, Vector3.ZERO, Vector3(1, 1, 0.55)).cyl(Vector3.ZERO, 6.1, 6.0, 0.03, Looker.ground(Color("a89878"), 0.62), 12, 0, 28)
				if snowy: yard.m.cyl(Vector3(0, 0.01, 0), 5.95, 5.95, 0.03, Color("d4e2ea"), 0, 0, 28) # there's ice round the edge of it
				yard.m.cyl(Vector3(0, 0.02, 0), 5.4 if snowy else 5.8, 5.4 if snowy else 5.8, 0.03, Looker.water(Color("66aecb")), 0, 0.12, 28).at()
				var s := yard.floor_at(299, 196)
				yard.m.box(s + Vector3(0, 0.5, 0), Vector3(0.14, 1.0, 0.1), Color("6a4a30"), 1).box(s + Vector3(0, 1.0, 0.08), Vector3(2.04, 1.1, 0.06), Color("6a4a30"), 1).box(s + Vector3(0, 1.0, 0.12), Vector3(1.94, 1.0, 0.04), Color("f0e8d0"))
				for q: Array in [["d8d0c0", "3a7a4a"], ["8a6a4a", "7a5a3e"]]: birds.append(yard.put(Scenery.duck(Color(q[0]), Color(q[1])), mid, 90.0, 1.7))
			"stevebox":
				_house(410, 178, 9.0, 3.0, Color("c8c0a8"), Color("7a5a5a"))
				yard.panel(Rect2(556, 72, 74, 108), Color("f0ece0")).panel(Rect2(562, 78, 62, 102), Color("6a4a3a"), 1, 0.06) # his door
				yard.panel(Rect2(324, 54, 142, 96), Color("f0ece0")).panel(Rect2(332, 62, 126, 80), Color("2a2a3a"), 0, 0.05) # the window's open
				var b := yard.floor_at(280, 304)
				yard.m.box(b + Vector3(0, 0.65, 0), Vector3(0.16, 1.3, 0.16), Color("6a4a30"), 1).soft(b + Vector3(0, 1.62, 0), Vector3(1.68, 0.74, 0.6), 0.14, Color("66666c"))
				yard.m.box(b + Vector3(0.75, 2.1, 0.2), Vector3(0.08, 0.5, 0.05), Color("d84a3a")).box(b + Vector3(0.88, 2.3, 0.2), Vector3(0.3, 0.2, 0.05), Color("d84a3a"))
			_:
				_house(675, 180, 3.7, 2.4, Color("d8ccb4"), Color("8a4a42")) # our house, next door
				yard.panel(Rect2(636, 88, 62, 92), Color("5a3a2e"), 1, 0.06)
				yard.m.ball(yard.far_at(130, 60, 6.0), Vector3(0.55, 0.55, 0.05), Color("ffe48a") if not Looker.white() else Color("eef0ec"), 0, 0.35)
				for i in 3: yard.prop("tree", 40 + i * 190, 178, {"n": i + 3, "s": 0.62, "c": Looker.ground(Color("56884a"), 0.7).to_html(false)})
				for i in 9: yard.put(_gnome([Color("a63a32"), Color("3a6aa6"), Color("4a8a4a"), Color("c8a03a")][i % 4]), yard.floor_at(190 + i * 58, 292 + (i % 3) * 14), 48.0)

	func _house(x: float, y: float, wide: float, tall: float, col: Color, roof: Color) -> void:
		var h := yard.floor_at(x, y)
		yard.m.box(Vector3(h.x, tall / 2.0, -1.0), Vector3(wide, tall, 2.0), col, 9)
		yard.m.gable(Vector3(h.x, tall, -1.0), Vector3(wide + 0.6, 1.2, 2.5), Looker.ground(roof, 0.9), 0 if snowy else 3, col)

	func _gnome(c: Color) -> Node3D: # his head's right back, and he's looking at the sky
		var b := Kit.Mesher.new().cyl(Vector3.ZERO, 0.26, 0.19, 0.56, c.darkened(0.25))
		for x: float in [-1.0, 1.0]: b.ball(Vector3(x * 0.1, 0.04, 0.2), Vector3(0.09, 0.06, 0.13), Color("2a2420")).bar(Vector3(x * 0.2, 0.46, 0.0), Vector3(x * 0.22, 0.22, 0.12), 0.06, c.darkened(0.15))
		b.at(Vector3(0, 0.62, 0.0), Vector3(-58, 0, 0)).ball(Vector3(0, 0.08, 0.02), Vector3(0.2, 0.2, 0.19), Color("e8c0a0")).ball(Vector3(0, -0.08, 0.14), Vector3(0.17, 0.2, 0.11), Color("f0ece0"))
		b.ball(Vector3(0, 0.08, 0.22), Vector3(0.055, 0.05, 0.045), Color("d89a80")).cyl(Vector3(0, 0.17, -0.02), 0.23, 0.0, 0.58, c, 0, 0, 10)
		for x: float in [-0.08, 0.08]: b.ball(Vector3(x, 0.14, 0.18), Vector3(0.026, 0.032, 0.022), Color("101010"))
		return Kit.show(b.at().done())

	func _draw() -> void:
		frame(what[0], what[1] % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 350))
		var a := r.position
		if yard == null: _yard()
		for i in birds.size():
			birds[i].position = yard.floor_at(duck(i).x, duck(i).y + 8.0) + Vector3(0, Scenery.HIGH + 0.05, 0)
			birds[i].rotation_degrees.y = -75.0 if duck(i).x < ducks_was(i) else 75.0
		if not birds.is_empty(): yard.again()
		yard.show(self, a)
		match of:
			"duckpond": _pond(a)
			"stevebox": _box(a)
			_: _gnomes(a)
		var v := Rect2(a + at - view / 2, view)
		var dim := Color(0.02, 0.03, 0.05, 0.5)
		draw_rect(Rect2(a, Vector2(840, v.position.y - a.y)), dim)
		draw_rect(Rect2(Vector2(a.x, v.end.y), Vector2(840, r.end.y - v.end.y)), dim)
		draw_rect(Rect2(Vector2(a.x, v.position.y), Vector2(v.position.x - a.x, view.y)), dim)
		draw_rect(Rect2(Vector2(v.end.x, v.position.y), Vector2(r.end.x - v.end.x, view.y)), dim)
		if rest > 0.0: draw_rect(v, Color(1, 1, 1, clampf((rest - (2.3 if good else 1.6)) * 3.0, 0.0, 1.0)))
		var c := UI.GREEN if good else UI.TEXT if rest <= 0.0 else Color("ff7a6a")
		for q: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]:
			var p := v.get_center() + q * view / 2
			draw_line(p, p - Vector2(q.x * 34, 0), c, 4); draw_line(p, p - Vector2(0, q.y * 34), c, 4)
		if hold > 0.0: draw_arc(v.get_center(), 26, -PI / 2, -PI / 2 + TAU * hold, 30, UI.GREEN, 6)
		draw_rect(r, UI.LINE, false, 2)
		var steve_talks := of == "stevebox" and rest > 0.0 and not good and said == said.to_upper()
		middle(area.position + Vector2(440, 446), ("Regular Steve: " if steve_talks else "") + said if rest > 0.0 or good else "" if misses == 0 else "All right. They've given up. Take it." if easy else "Again.", 24, UI.GREEN if good else Color("c8b0e8") if steve_talks else UI.TEXT)

	func _pond(a: Vector2) -> void:
		FirstGames.mom(self, a + Vector2(210 + fmod(clk * 9.0, 420.0), 140), 0.72, false, 4)
		for i in 2: draw_string(Kit.bold, a + Vector2(240, 135 + i * 25), ["DUCK POND", "NO DUCKS"][i], HORIZONTAL_ALIGNMENT_CENTER, 118, 21, Color("3a3026"))

	func ducks_was(i: int) -> float:
		clk -= 0.1
		var x := duck(i).x
		clk += 0.1
		return x

	func _box(a: Vector2) -> void:
		draw_line(a + Vector2(352, 144), a + Vector2(372, 118), Color("a48cc4"), 9) # that isn't Steve. He's out here
		for q in 3: draw_line(a + Vector2(372, 118), a + Vector2(380 + q * 5, 104 + q * 8), Color("a48cc4"), 5)
		FirstGames.mom(self, a + Vector2(430, 206), 0.95, false, 3)
		draw_string(Kit.bold, a + Vector2(226, 214), "HUMAN", HORIZONTAL_ALIGNMENT_CENTER, 104, 23, Color("f0f0e8"))
		var s := a + Vector2(steve, 318)
		var wave := sin(clk * 6.0) * 10.0
		Dolls.draw(self, "Regular Steve", s, 1.7, {"walk": 0.0 if absf(at.x + 30.0 - steve) < 12.0 else 1.6, "gaze": Vector2(clampf((at.x - steve) * 0.01, -0.8, 0.8), 0), "right": s + Vector2(72, -186 + wave), "gape": 0.5 if rest > 0.0 and not good else -1.0})

	func _gnomes(a: Vector2) -> void:
		FirstGames.mom(self, a + Vector2(600, 200), 0.9, true)
		draw_circle(a + Vector2(560 - fmod(clk * 6.0, 200.0), 26), 4, Color("f8fff8")) # and that's what she's waving at
		var on := 1.0 - clampf(absf(sin(clk * 0.9)) / 0.42, 0.0, 1.0) if not easy else 0.0
		var side := signf(cos(clk * 0.9))
		for i in 16:
			var k := (i + fmod(t * 3.0, 1.0)) / 16.0
			var x := lerpf(840.0, 60.0, k)
			if on > 0.0 and snowy: for q in 3: draw_circle(a + Vector2(x - q * 15, 320 - sin(k * PI) * 190.0 + (i * 7 + q * 11) % 19 - 9), 5.0 + (i + q) % 4, Color(0.97, 0.98, 1.0, on * 0.9))
			elif on > 0.0: draw_line(a + Vector2(x, 320 - sin(k * PI) * 190.0), a + Vector2(x - 26, 320 - sin(minf(1.0, k + 0.04) * PI) * 190.0), Color(0.85, 0.95, 1.0, on * 0.8), 4)
			else:
				var y := 326.0 - sin(k * PI) * 26.0
				draw_line(a + Vector2(840 - k * 130.0 * (1.0 + side * 0.4), y), a + Vector2(834 - k * 130.0 * (1.0 + side * 0.4), y + 5), Color(0.85, 0.95, 1.0, 0.5), 3)


# ================================================================ standing in a field, convincingly

class Herd extends Mini:
	## Four cows and a man. Whatever the first one does goes along the line, one at a time, and he's on the end of it. What he
	## does doesn't matter much. WHEN he does it does.
	const DOES := {"left": Vector2(-1, 0), "right": Vector2(1, 0), "up": Vector2(0, -1), "down": Vector2(0, 1)}
	const COWS := 4
	const WAVES := 12
	const WHERE := [150.0, 292.0, 434.0, 576.0, 722.0]
	const NAMES := ["12", "31", "8", "40"]
	var waves: Array = [] # [which way, when it began]
	var sent := 0
	var done_ := 0
	var hits := 0
	var clk := 0.0
	var next := 0.6
	var heads: Array = [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO] # where they're each looking
	var till: Array = [0.0, 0.0, 0.0, 0.0, 0.0]
	var stare := 0.0
	var said := "Watch the FIRST one. It comes down the line."
	var c_ := UI.TEXT
	var last := ""

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	## How long it takes to get from one to the next.
	func pass_() -> float:
		return Settings.by(0.62, 0.5) * (1.0 - 0.025 * done_)

	func wide() -> float:
		return Settings.by(0.36, 0.27)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if stare > 0.0:
			stare -= dt
			return
		clk += dt
		for i in 5:
			if clk > till[i]: heads[i] = Vector2.ZERO
		if sent < WAVES and clk > next:
			var ks := DOES.keys().filter(func(k: String) -> bool: return k != last)
			last = ks.pick_random()
			waves.append([last, clk, pass_(), 0])
			sent += 1
			next = clk + pass_() * ([5.6, 4.4, 5.0, 3.4][sent % 4] if sent > 3 else 6.0) # later on, there's another one before this one's done
		for w: Array in waves.duplicate():
			while w[3] < COWS and clk >= w[1] + w[3] * w[2]:
				heads[w[3]] = DOES[w[0]]
				till[w[3]] = clk + w[2] * 1.3
				w[3] += 1
				Sound.play("tick", -12.0, 0.6 + w[3] * 0.12)
			if clk > w[1] + COWS * w[2] + wide():
				waves.erase(w)
				_wrong("You've stopped. They've noticed you stopping.")
				return
		if done_ >= WAVES and waves.is_empty(): end(hits / float(WAVES), 0.3)

	func _wrong(why: String) -> void:
		done_ += 1
		said = why
		c_ = Color("ff9a7a")
		stare = 1.3
		Sound.play("bonk")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or stare > 0.0: return
		var way := ""
		for k: String in DOES:
			if e.is_action_pressed("g_" + k): way = k
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: # whichever side of his own nose
			var d := mouse_at(e) - area.position - Vector2(20 + WHERE[4], 60 + 190)
			way = ("left" if d.x < 0 else "right") if absf(d.x) > absf(d.y) else ("up" if d.y < 0 else "down")
		if way == "": return
		get_viewport().set_input_as_handled()
		heads[4] = DOES[way]
		till[4] = clk + 0.5
		if waves.is_empty() or waves[0][3] < 1: return # nobody minds a cow having a look about
		var w: Array = waves[0]
		var off: float = clk - (w[1] + COWS * w[2])
		if way == w[0] and absf(off) <= wide():
			waves.erase(w)
			hits += 1
			done_ += 1
			said = ["One of 'em's sighed. That's good.", "You're a cow.", "She's leanin' on you. Let her.", "That's it. Don't think."][hits % 4]
			c_ = UI.GREEN
			Sound.play("good", -8.0)
			poof(area.position + Vector2(20 + WHERE[4], 190), "", UI.GREEN, 6)
		elif off < -wide():
			waves.erase(w)
			_wrong("Too soon. A cow ain't never early.")
		else:
			waves.erase(w)
			_wrong("Other way. Now they're ALL lookin'.")

	var field: Scenery
	var cows: Array[Node3D] = []

	func _field(night: bool) -> void:
		var snow := Looker.white()
		field = Scenery.new(self, Vector2(840, 360), 230, {"sky": Color("1c2440") if night else Looker.sky(Color("9acbe0")), "night": night})
		field.ground(Color("8c9bb2") if night and snow else Color("5a6a48") if night else Looker.ground(Color("7aa84e")), 0 if snow else 6, 3.4)
		field.m.ball(field.far_at(720, 56, 6.0), Vector3(0.4, 0.4, 0.05), Color("f4f0d8") if night else Color("ffe48a"), 0, 0.35)
		if night: # in the corn
			for i in 26: field.m.box(field.far_at(Looker.speck(i).x * 840, 8 + Looker.speck(i).y * 90, 7.0), Vector3.ONE * 0.03, Color.WHITE, 0, 1.0)
			for i in 15:
				field.prop("corn", 10 + i * 59, 168, {}, i * 50.0, 1.0)
				field.prop("corn", 36 + i * 59, 180, {}, i * 70.0, 0.9)
		else:
			_barn(field.floor_at(125, 152), snow)
			for i in 15: field.m.box(field.floor_at(i * 60, 176) + Vector3(0, 0.3, 0), Vector3(0.1, 0.62, 0.1), Color("8a6a48"), 1)
			for y: float in [0.22, 0.46]: field.m.box(field.floor_at(420, 176) + Vector3(0, y, 0), Vector3(11.4, 0.08, 0.05), Color("9a7a54"), 1)
		for i in 5:
			var hide: Color = [Color("d8c8b0"), Color("f0ece4"), Color("c8a888"), Color("e8e4dc"), Color("e8e0d0")][i]
			cows.append(field.put(Scenery.cow(hide, Color("3a3230") if i != 2 else Color("8a5a3a"), i == 4), field.floor_at(WHERE[i], 296), 0.0, 1.3))

	func _barn(b: Vector3, snow: bool) -> void:
		field.m.box(b + Vector3(0, 0.75, 0), Vector3(1.9, 1.5, 1.4), Color("b03e34"), 9)
		field.m.gable(b + Vector3(0, 1.5, 0), Vector3(2.1, 0.8, 1.6), Color("e4ecf4") if snow else Color("5a4a48"), 0 if snow else 3, Color("b03e34"))
		field.m.box(b + Vector3(0, 0.44, 0.7), Vector3(0.6, 0.88, 0.03), Color("5a241e"), 1)
		for q: Array in [[-0.32, 0.45, 0.06, 0.9], [0.32, 0.45, 0.06, 0.9], [0.0, 0.9, 0.7, 0.06]]: field.m.box(b + Vector3(q[0], q[1], 0.72), Vector3(q[2], q[3], 0.04), Color("f0e8d8"))

	func _draw() -> void:
		frame("BE A COW", "Copy the cow next to you: %s, on your turn." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		var a := r.position
		var night: bool = o.get("night", false)
		if field == null: _field(night)
		for i in 5: # where they're looking
			var v := looks(i)
			var h: Node3D = cows[i].get_node("head")
			h.rotation = Vector3(v.y * 0.62 + sin(t * 2.0 + i) * 0.03, v.x * 0.85, 0)
			h.position = Vector3(v.x * 0.16, 1.22 - v.y * 0.13, 0.3 if i == 4 else 0.72)
		field.again()
		field.show(self, a)
		for i in 5: _cow(a + Vector2(WHERE[i], 190), i)
		if stare <= 0.0 and not waves.is_empty() and not ended: # his turn's coming
			var w: Array = waves[0]
			var off: float = clk - (w[1] + COWS * w[2])
			if off > -w[2]:
				ringed(a + Vector2(WHERE[4], 190), 74 + maxf(0.0, -off) * 70.0, 0, TAU, 40, UI.GREEN if absf(off) < wide() else Color(1, 1, 1, 0.6), 5 if absf(off) < wide() else 3)
		draw_rect(r, UI.LINE, false, 2)
		draw_rect(Rect2(a + Vector2(0, 318), Vector2(840, 42)), Color(0, 0, 0, 0.75))
		middle(a + Vector2(420, 346), said if c_ == UI.TEXT else "Gus: \"%s\"" % said, 23, c_)
		for i in WAVES: draw_circle(area.position + Vector2(282 + i * 28, 446), 8, Color("3a4650") if i >= done_ else UI.GREEN if i < hits else Color("ff6a5a"))

	func looks(i: int) -> Vector2: return heads[i] if stare <= 0.0 or i == 4 else Vector2(1, 0)

	## What's on her, and what he's giving off.
	func _cow(at: Vector2, i: int) -> void:
		var h := at + looks(i) * Vector2(26, 16) + Vector2(0, -4)
		if i == 4:
			if stare > 0.0: draw_rect(Rect2(h + Vector2(42, -34 + fmod(t * 20.0, 14.0)), Vector2(6, 9)), Color("8ad0f0"))
			return
		draw_rect(Rect2(h + Vector2(32, -14), Vector2(22, 17)), Color("f0c03a"))
		draw_string(Kit.bold, h + Vector2(32, 0), NAMES[i], HORIZONTAL_ALIGNMENT_CENTER, 22, 14, Color("3a3020"))


# ================================================================ the inspection

class Cupboards extends Mini:
	## Two dishes, five places to put them, and a very polite man who says where he's going to look next. In his own way.
	const AT := [["THE FRIDGE", ["I will begin with whatever is humming.", "Somewhere cold, I think.", "Where would one keep milk?"]],
		["THE OVEN", ["Somewhere with a knob on it.", "Something in here went \"ding\".", "Somewhere I will want a mitt."]],
		["UNDER THE SINK", ["I can hear a drip.", "Somewhere low. With a sponge.", "I should like to see the pipes."]],
		["THE CURTAIN", ["There is a draft. I will follow it.", "Something in this room is swaying.", "I will let in some light."]],
		["UNDER THE TABLE", ["I have dropped my pencil. How convenient.", "Somewhere with four legs.", "I will lift the cloth."]]]
	const FOUND := ["Glorna: \"That's a HAT, Mister Auditor. It's a tuna hat.\"", "Zib: \"I've never seen that dish. I've never seen ANY dish.\"", "Norb: \"That's... a drum.\"", "Mom: \"Oh, there it is! I was looking for that.\""]
	const LOOKS := 6
	var dishes: Array = [0, 1] # where they are, or -1 for in his hands
	var pick := 2
	var goes := 3 # where the man's going
	var riddle := ""
	var used: Array = []
	var clock := 0.0
	var n := 0
	var found := 0
	var show_ := 0.0
	var hit := false
	var said := ""
	var him := 420.0
	var moved := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		_next()

	func x_of(i: int) -> float:
		return 84.0 + i * 168.0

	func secs() -> float:
		return Settings.by(10.0, 7.5) - n * 0.35

	func _next() -> void:
		var full := dishes.filter(func(d: int) -> bool: return d >= 0)
		var to := range(5).filter(func(i: int) -> bool: return i != goes or n == 0)
		goes = full.pick_random() if not full.is_empty() and randf() < 0.72 else to.pick_random()
		var l: Array = AT[goes][1].filter(func(q: String) -> bool: return q not in used)
		riddle = l.pick_random() if not l.is_empty() else AT[goes][1][0]
		used.append(riddle)
		clock = 0.0
		said = ""

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				n += 1
				if n >= LOOKS:
					n = LOOKS - 1
					end(maxf(0.3, 1.0 - found / 4.0), 0.1)
				else: _next()
			return
		var want := x_of(goes) if clock > 0.86 else him + sin(t * 1.3) * 0.4
		him = move_toward(him, want, dt * 620.0)
		if clock <= 0.86 or absf(him - x_of(goes)) < 4.0: clock += dt / secs()
		moved = maxf(0.0, moved - dt)
		var s := Controls.stick().x
		if absf(s) > 0.5 and moved <= 0.0 and not Input.is_action_pressed("g_left") and not Input.is_action_pressed("g_right"):
			_go(int(signf(s)))
		if clock >= 1.0: _open()

	func _go(way: int) -> void:
		pick = clampi(pick + way, 0, 4)
		moved = 0.22

	func _open() -> void:
		hit = goes in dishes or -1 in dishes
		found += int(hit)
		if hit:
			said = "\"What have you got behind your back?\" \"My hands.\"" if -1 in dishes and goes not in dishes else FOUND[mini(found - 1, 3)]
			Sound.play("bonk")
			for i in 2: if dishes[i] == -1: _put_down(i)
		else:
			said = ["A spoon. Nothing irregular about a spoon.", "Nothing. How very ordinary.", "A sock. I will not ask.", "Dust. Undeclared, but dust.", "An onion. It has a permit.", "Nothing. I am almost disappointed."][n % 6]
			Sound.play("good", -6.0)
		show_ = 2.3

	func _put_down(i: int) -> void:
		dishes[i] = -2
		for k: int in [pick, pick + 1, pick - 1, pick + 2, pick - 2, 0, 1, 2, 3, 4]:
			if k >= 0 and k < 5 and k not in dishes:
				dishes[i] = k
				return

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or show_ > 0.0: return
		if e.is_action_pressed("g_left"): _go(-1)
		elif e.is_action_pressed("g_right"): _go(1)
		elif e is InputEventMouseMotion: pick = clampi(int((mouse_at(e).x - area.position.x - 20) / 168.0), 0, 4)
		if not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		var held: int = dishes.find(-1)
		var here: int = dishes.find(pick)
		if held >= 0 and here < 0:
			dishes[held] = pick
			Sound.play("item", -6.0)
		elif held < 0 and here >= 0:
			dishes[here] = -1
			Sound.play("tick")
		elif held >= 0: Sound.play("bonk", -12.0) # there's one in there

	func _dish(at: Vector2) -> void:
		draw_rect(Rect2(at + Vector2(-34, -20), Vector2(68, 24)), Color("e8e4d8"))
		draw_rect(Rect2(at + Vector2(-38, -27), Vector2(76, 8)), Color("4a9ac8"))
		draw_string(Kit.bold, at + Vector2(-34, -2), "B.P.", HORIZONTAL_ALIGNMENT_CENTER, 68, 17, Color("4a6a8a"))

	var room: Scenery
	var insides: Array[Node3D] = [] # what there is to see of each, when it's open
	var drape: Node3D
	var skirt: Node3D # of the tablecloth
	var opened := -1

	func _inside(i: int, n: Node3D) -> void:
		n.visible = false
		insides[i] = n

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 366), 206, {"per": 88.0})
		room.wall(Color("c2b6cc"), 8, Color("e4dce4")).ground(Color("9a8068"), 1)
		insides.resize(5)
		room.prop("fridge", x_of(0), 222, {"c": "9cc4ac"})
		var lit := Kit.Mesher.new().box(Vector3(0, 0.62, 0.4), Vector3(0.7, 1.1, 0.02), Color("e8f8ff"), 0, 0.7)
		for q in 3: lit.box(Vector3(0, 0.3 + q * 0.32, 0.42), Vector3(0.68, 0.02, 0.03), Color("9ab0b8"))
		lit.soft(Vector3(-0.15, 0.72, 0.43), Vector3(0.2, 0.18, 0.06), 0.03, Color("d86a5a")).cyl(Vector3(0.18, 0.63, 0.43), 0.05, 0.05, 0.24, Color("f4f0e8"))
		_inside(0, room.put(Kit.show(lit.done()), room.floor_at(x_of(0), 222)))
		room.prop("stove", x_of(1), 220, {}, 0.0, 1.2)
		_inside(1, room.put(Kit.show(Kit.Mesher.new().box(Vector3(0, 0.5, 0.45), Vector3(0.72, 0.5, 0.02), Color("ffb050"), 0, 1.2).done()), room.floor_at(x_of(1), 220)))
		room.prop("sink", x_of(2), 220, {"c": "7a90a8"}, 0.0, 1.2)
		var under := Kit.Mesher.new().box(Vector3(0, 0.5, 0.4), Vector3(1.1, 0.86, 0.02), Color("1c1c22"))
		under.bar(Vector3(0, 0.9, 0.43), Vector3(0, 0.55, 0.43), 0.04, Color("b8c0c8")).bar(Vector3(0, 0.55, 0.43), Vector3(0.35, 0.55, 0.43), 0.04, Color("b8c0c8")).soft(Vector3(-0.32, 0.15, 0.43), Vector3(0.24, 0.1, 0.06), 0.03, Color("e8d050"))
		_inside(2, room.put(Kit.show(under.done()), room.floor_at(x_of(2), 220)))
		room.panel(Rect2(x_of(3) - 62, 34, 124, 104), Color("ece4e0"), 0, 0.05).panel(Rect2(x_of(3) - 54, 42, 108, 88), Color("5a5296"), 0, 0.07, 0.2) # the window, and the moon in it
		room.m.ball(room.wall_at(x_of(3) + 26, 66, 0.1), Vector3(0.12, 0.12, 0.03), Color("f0e8c8"), 0, 0.6)
		room.m.bar(room.wall_at(x_of(3) - 72, 28, 0.24), room.wall_at(x_of(3) + 72, 28, 0.24), 0.025, Color("c8a050"))
		var cloth := Kit.Mesher.new()
		for q in 9: cloth.cyl(Vector3(-0.6 + q * 0.15, -2.1, 0.08 * (q % 2)), 0.1, 0.085, 2.1, Color("d87a94").darkened(0.08 * (q % 2)), 15, 0, 7)
		drape = room.put(Kit.show(cloth.done()), room.wall_at(x_of(3), 32, 0.24))
		room.prop("table", x_of(4) + 4, 246, {"w": 1.45, "d": 0.8})
		var on := room.floor_at(x_of(4) + 4, 246)
		var fold := Kit.Mesher.new().box(Vector3(0, 0.79, 0), Vector3(1.56, 0.025, 0.92), Color("f0d8a4"), 5)
		for q: float in [-0.3, 0.12]: fold.cyl(Vector3(q, 0.8, 0.1), 0.07, 0.06, 0.16, Color("f4f0e4"))
		room.put(Kit.show(fold.done()), on)
		skirt = room.put(Kit.show(Kit.Mesher.new().box(Vector3(0, 0.5, 0.45), Vector3(1.56, 0.6, 0.02), Color("e6cc96"), 5).done()), on)

	func _draw() -> void:
		frame("NOTHING TO DECLARE", "%s: pick up, put down. Keep both dishes away from where he looks next." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 366))
		var a := r.position
		if room == null: _room()
		var now := goes if show_ > 0.0 else -1
		if now != opened:
			opened = now
			for i in 3: insides[i].visible = i == now
			drape.scale.x = 0.35 if now == 3 else 1.0
			drape.position.x = room.wall_at(x_of(3) + (44 if now == 3 else 0), 0).x
			skirt.visible = now != 4
			room.again()
		room.show(self, a)
		for i in 5:
			var c := a + Vector2(x_of(i), 214)
			if i == 2: draw_rect(Rect2(c + Vector2(0, -98 + fmod(t * 26.0, 16.0)), Vector2(4, 6)), Color("8ad0f0"))
			for q in 2: # only Norb can see these
				if dishes[q] == i:
					draw_set_transform(c + Vector2(0, -6 if i < 4 else 20), 0.0, Vector2.ONE)
					_dish(Vector2.ZERO)
					draw_set_transform(Vector2.ZERO)
			if i == pick: draw_rect(Rect2(c + Vector2(-78, -184), Vector2(156, 240)), UI.AMBER, false, 3)
		FirstGames.norb(self, a + Vector2(x_of(pick) - 40, 356), 0.0, false, 0.0, 0.8)
		if -1 in dishes: _dish(a + Vector2(x_of(pick) - 40, 318))
		# him
		var m := a + Vector2(him + 40, 360)
		Dolls.draw(self, "The Auditor", m, 1.0, {"walk": 0.0, "gaze": Vector2(clampf((x_of(goes) - him) * 0.01, -0.9, 0.9) if clock > 0.86 else sin(t * 2.0) * 0.6, 0.05), "right": m + Vector2(28, -74)})
		draw_rect(Rect2(m + Vector2(24, -96), Vector2(26, 34)), Color("d8b070")); draw_rect(Rect2(m + Vector2(27, -90), Vector2(20, 25)), Color("f4f0e4"))
		for i in 5: # over everybody, so they can always be read
			draw_rect(Rect2(a + Vector2(x_of(i) - (82 if Settings.large else 72), 244), Vector2(164 if Settings.large else 144, 24)), Color(0.1, 0.09, 0.11, 0.82))
			middle(a + Vector2(x_of(i), 262), AT[i][0], 17, UI.AMBER if i == pick else Color("f0e8dc"), Kit.bold)
		draw_rect(r, UI.LINE, false, 2)
		var line := said if show_ > 0.0 else "The Auditor: \"%s\"" % riddle
		middle(area.position + Vector2(440, 454), line, 23, (Color("ff9a7a") if hit else UI.GREEN) if show_ > 0.0 else Color("c8b8f0"))
		draw_rect(Rect2(area.position + Vector2(20, 466), Vector2(840, 5)), Color("22262a")); draw_rect(Rect2(area.position + Vector2(20, 466), Vector2(840 * (1.0 - clampf(clock, 0, 1)), 5)), UI.AMBER)
		for i in LOOKS: draw_circle(a + Vector2(700 + i * 22, 18), 7, Color("5a5266") if i > n or i == n and show_ <= 0.0 else Color("c8b8f0"))


# ================================================================ the way down

class Stairs extends Mini:
	## Three cows, standing on each other, and a flight of hay. A cow will follow a forkful of hay anywhere, as long as it's
	## near enough to want and too far to eat.
	const NAMES := ["DAISY", "PEARL", "BIG JUNE"]
	const FLOOR := 336.0
	const HIGH := 62.0
	const ASKS := ["That's Daisy. She'll go anywhere. Nice and steady.", "Pearl likes a look around. When she stops, YOU stop.", "Big June don't wait to be asked. If she drops her head, get it AWAY from her."]
	const ATE := ["She's ate it. Hold on, I've got more.", "That was the good hay.", "That's her breakfast. This is her lunch."]
	var k := 0 # which cow
	var at_ := 0.0 # how far along she is, and how far along the hay is
	var hay := 0.16
	var ate := 0
	var lost := 0
	var bored := 0.0
	var stop := 0.0 # she's looking at something
	var next := 2.0
	var lunge := 0.0
	var gone: Array = [] # the ones who're down
	var said := ""
	var c_ := UI.TEXT
	var hush := 0.0
	var rest := 0.0
	var took := 0.0
	var chew := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		said = ASKS[0]

	func near() -> float: return 0.055
	func far() -> float: return Settings.by(0.25, 0.2)

	## Where somebody's feet are, p of the way from the top of the stack to the grass.
	func path(p: float) -> Vector2:
		var h := 3 - k
		var x := 120.0 + p * 560.0
		var n := clampi(int((x - 180.0) / 105.0), 0, 9) # which step of the hay that is
		var up := maxf(0.0, h - n) * HIGH
		if n < 9 and x > 180.0: # and the edge of it's not a cliff
			var over := fposmod(x - 180.0, 105.0)
			if over > 80.0: up = lerpf(up, maxf(0.0, h - n - 1) * HIGH, (over - 80.0) / 25.0)
		return Vector2(x, FLOOR - up)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		hush = maxf(0.0, hush - dt)
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				k += 1
				if k >= 3:
					k = 2
					end(clampf(1.0 - ate * 0.09 - lost * 0.06, 0.3, 1.0), 0.1)
					return
				at_ = 0.0
				hay = 0.16
				bored = 0.0
				stop = 0.0
				lunge = 0.0
				next = 1.8
				took = 0.0
				said = ASKS[k]
				c_ = UI.TEXT
			return
		took += dt
		hay = clampf(hay + Controls.stick().x * dt * 0.26, 0.0, minf(1.12, at_ + 0.42)) # as far as his arm goes
		next -= dt
		if stop > 0.0: stop -= dt
		elif lunge > 0.0:
			lunge -= dt
			if lunge <= 0.0:
				if hay - at_ < 0.17: _eats()
				else: _say("Ha! Nope. Not today, June.", UI.GREEN)
				next = randf_range(2.6, 3.8)
		elif next <= 0.0:
			next = randf_range(2.4, 3.6)
			if k == 1:
				stop = Settings.by(1.3, 1.6)
				_say(Fresh.of(["She's seen a bird.", "She's lookin' at the barn. She LIVES in the barn.", "She's thinkin'. Let her."]), UI.AMBER)
			elif k == 2:
				lunge = Settings.by(1.0, 0.75)
				Sound.play("moo", -8.0)
		var gap := hay - at_
		chew = maxf(0.0, chew - dt)
		if stop <= 0.0 and lunge <= 0.0 and chew <= 0.0:
			if gap > near() and gap < far():
				at_ += dt * (0.14 if k == 0 else 0.16)
				bored = maxf(0.0, bored - dt * 2.0)
			elif gap <= near() and gap > -0.08: _eats()
			else: bored += dt
		if gap > far() + 0.12 or gap < -0.08: bored += dt * 0.6
		if took > 25.0: at_ += dt * 0.08 # she's got things to do today
		if bored > 1.8 and took <= 25.0:
			bored = 0.0
			lost += 1
			at_ = maxf(0.0, at_ - 0.12)
			_say("She's forgot what she was doin'. Bring it back to her.", Color("ff9a7a"))
			Sound.play("bonk", -6.0)
		if at_ >= 0.92:
			gone.append(k)
			rest = 1.7
			_say(["That's one. Look at her. She's tiny.", "That's two. Good girl, Pearl.", "And that's June. ...That last one ain't stacked, son. She's just STANDIN' there."][k], UI.GREEN)
			Sound.play("good")

	func _say(w: String, c: Color) -> void:
		said = w
		c_ = c
		hush = 2.2

	func _eats() -> void:
		_say(ATE[ate % 3], Color("ff9a7a"))
		ate += 1
		hay = minf(1.1, at_ + 0.1)
		chew = 0.9
		next = maxf(next, 2.0)
		Sound.play("munch")
		poof(area.position + Vector2(20, 60) + path(at_ + 0.05) + Vector2(20, -50), "", Color("e8c860"), 10)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouseMotion and e.button_mask & MOUSE_BUTTON_MASK_LEFT: hay = clampf(hay + e.relative.x / 900.0, 0.0, 1.12)

	var field: Scenery
	var cows: Array[Node3D] = []
	var bales: Array = [] # [which step, how high up, the bale]

	func _field() -> void:
		field = Scenery.new(self, Vector2(840, 360), 250, {"sky": Looker.sky(Color("f0c0a4"))})
		field.open().ground(Looker.ground(Color("7aa84e")), 0 if Looker.white() else 6, 2.0)
		field.m.ball(field.far_at(640, 128, 6.0), Vector3(0.6, 0.6, 0.05), Color("ffe2a0"), 0, 0.35)
		for i in 15: field.m.box(field.floor_at(i * 60, 216) + Vector3(0, 0.3, 0), Vector3(0.1, 0.62, 0.1), Color("8a6a48"), 1)
		for y: float in [0.22, 0.46]: field.m.box(field.floor_at(420, 216) + Vector3(0, y, 0), Vector3(11.4, 0.08, 0.05), Color("9a7a54"), 1)
		var tall := HIGH / field.per / cos(deg_to_rad(Scenery.TILT))
		for i in 3: for q in 3 - i:
			var b := Kit.Mesher.new().soft(Vector3(0, tall / 2.0, -0.1), Vector3(1.39, tall, 0.9), 0.04, Color("dcb450").darkened(0.05 * ((i + q) % 2)), 23)
			for x: float in [-0.38, 0.38]: b.box(Vector3(x, tall / 2.0, -0.1), Vector3(0.035, tall + 0.01, 0.92), Color("8a6a30"))
			bales.append([i, q, field.put(Kit.show(b.done()), field.over(232 + i * 105, FLOOR - q * HIGH, FLOOR))])
		for i in 4: cows.append(field.put(Scenery.cow([Color("f0ece4"), Color("d8c8b0"), Color("c8a888"), Color("e8e4dc")][i], Color("8a5a3a") if i == 2 else Color("3a3230")), Vector3.ZERO, 78.0, [0.6, 0.67, 0.74, 0.82][i]))

	## From the side, looking right. Big ones are lower down.
	func _side(f: Vector2, i: int, head := 0.0, look := 0.0, foot := FLOOR) -> void:
		var c := cows[i]
		c.position = field.over(f.x, f.y, foot) + Vector3(0, Scenery.HIGH, 0)
		var h: Node3D = c.get_node("head")
		h.rotation = Vector3(head * 0.7, -look * 0.9, 0)
		h.position.y = 1.22 - head * 0.2

	func _draw() -> void:
		frame("THE WAY DOWN", "%s holds the hay out. Close, but not close enough to eat." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		var a := r.position
		if field == null: _field()
		for l: Array in bales: l[2].visible = l[0] < 3 - k and l[1] < 3 - k - l[0] # the hay's a step lower for each one
		_side(Vector2(120, FLOOR), 3)
		for i in range(2, k, -1): _side(Vector2(120, FLOOR - (3 - i) * HIGH), i)
		for i: int in gone:
			if i != k: _side(Vector2(600 + i * 120, FLOOR + 14), i, 1.0, 0.0, FLOOR + 14)
		var f := path(at_)
		var bob := 0.0 if stop > 0.0 or lunge > 0.0 or chew > 0.0 else absf(sin(took * 9.0)) * 3.0
		_side(f + Vector2(0, -bob), k, 1.0 if lunge > 0.0 else 0.0, 1.0 if stop > 0.0 else 0.0)
		field.again()
		field.show(self, a)
		if lunge > 0.0: shout(a + f + Vector2(54, -92), "!", 44, Color("ff5a4a"), Kit.bold)
		if stop > 0.0: shout(a + f + Vector2(54, -86), "?", 36, UI.AMBER, Kit.bold)
		if rest <= 0.0:
			var w := path(hay) + Vector2(56, -54)
			w.y = path(at_).y - 52 + (hay - at_) * 60.0
			w.x = minf(w.x, 800.0)
			var gap := hay - at_
			draw_line(a + w, a + Vector2(minf(w.x + 90, 838), minf(w.y + 120, 358)), Color("8a6a48"), 6)
			for q in 9: draw_line(a + w, a + w + Vector2(cos(q * 0.7 + 2.0) * 21, sin(q * 0.7 + 2.0) * 21), Color("f0d060") if gap > near() and gap < far() else Color("b09848"), 4)
		draw_rect(r, UI.LINE, false, 2)
		middle(area.position + Vector2(440, 446), "Gus: \"%s\"" % said, 23, c_ if hush > 0.0 else UI.TEXT)


# ================================================================ something to hang things on

class Rack extends Mini:
	## The night shift comes in for lunch, and there's a man standing in the corner with his arms out. So they use him.
	const BRINGS := [["coat", -1], ["scarf", 1], ["umbrella", 1], ["coat", -1], ["lunchbox", -1], ["coat", 1], ["hat", -1]]
	## Halfway through, one of them stays behind. He's had a long night, and a rack's a good listener.
	const SAYS := ["\"Have we always had a coat rack?\" \"It's the new budget.\"", "\"How's he doing?\" \"He looked at Plorb. For ELEVEN SECONDS.\" \"No!\"",
		"\"Nice hat on it.\" \"That's a trilby.\"   Norb: (FINALLY.)", "\"She called again. No dairy after nine, she says.\"", "\"You all go on. I'll catch up.  ...You don't mind if I LEAN, do you, rack?\"",
		"\"I'm on the human tonight. He walks right into me. I've started looking FORWARD to it.\"", "\"Between you and me, I leave the pad switched on. She likes him home by breakfast.\""]
	const STAYS := 4 # which one it is
	var th := 0.12
	var v := 0.0
	var b := 0.0 # how much more's on one side than the other
	var on: Array = []
	var n := -1
	var clock := 0.0
	var drops := 0
	var down := 0.0
	var said := "(Arms out. Eyes shut. I'm furniture.)"
	var c_ := UI.TEXT

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.2: return
		if down > 0.0:
			down -= dt
			th = move_toward(th, 0.0, dt * 0.9)
			v = 0.0
			if down <= 0.0 and n >= STAYS: # he goes on where he was
				said = SAYS[n]
				c_ = Color("c8b8f0")
				if drops < 5: clock = minf(clock, 2.0)
			return
		clock += dt
		if clock > (3.6 if n < STAYS else 4.8) or n < 0:
			clock = 0.0
			n += 1
			if n >= BRINGS.size():
				n = BRINGS.size() - 1
				end(clampf(1.0 - drops * 0.18, 0.3, 1.0), 0.4)
				return
			said = SAYS[n]
			c_ = Color("c8b8f0")
		if on.size() <= n and clock > 1.3:
			on.append(BRINGS[n])
			b += BRINGS[n][1] * 0.42
			v += BRINGS[n][1] * Settings.by(0.11, 0.22)
			Sound.play("item", -10.0)
		var push := Controls.stick().x
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): push = clampf((get_local_mouse_position().x - area.position.x - 440.0) / 120.0, -1.0, 1.0)
		if n >= STAYS and on.size() > STAYS: v += sin(t * 1.5) * Settings.by(0.22, 0.42) * dt # he shifts about while he talks
		v += (b + sin(th) * Settings.by(1.3, 2.0) + push * 1.9) * dt
		v *= 1.0 - dt * Settings.by(1.6, 0.9)
		th += v * dt
		if absf(th) > 0.62:
			drops += 1
			down = 1.6
			b *= 0.3
			said = ["\"It's one of the WOBBLY ones.\"", "\"Somebody should bolt that down.\"", "\"It said 'ow'.\" \"They do that.\"", "\"That's coming out of somebody's paycheck.\""][drops % 4]
			c_ = Color("ff9a7a")
			Sound.play("thud")

	func _crew(p: Vector2, i: int, holding: String) -> void:
		var c: String = ["9a7ac8", "7ab0a8", "c88aa8", "8a9ad0"][i % 4]
		var look: Dictionary = Cast.look("Vleem").merged({"skin": c, "lanyard": "e8c84a", "tall": [0.9, 0.96, 0.86, 1.0][i % 4]}, true)
		Dolls.draw(self, look, p, 1.8, {"slot": i, "face": 0.4 if p.x < area.position.x + 440 else -0.4, "right": p + Vector2(18, -88), "left": p + Vector2(-18, -88)} if holding != "" else {"slot": i, "face": 0.4})
		if holding != "": _thing(p + Vector2(0, -92), holding, i)

	func _thing(p: Vector2, what: String, i := 0) -> void:
		match what:
			"coat":
				var c: Color = [Color("c06a4a"), Color("4a7ab0"), Color("6a9a5a"), Color("b0964a")][i % 4]
				draw_colored_polygon([p + Vector2(-16, 0), p + Vector2(16, 0), p + Vector2(24, 62), p + Vector2(-24, 62)], c)
				for q: float in [-1.0, 1.0]: for k in 2: draw_line(p + Vector2(q * 15, 5 + k * 14), p + Vector2(q * 30, 32 + k * 14), c.darkened(0.15), 9) # four sleeves
				draw_line(p + Vector2(0, 2), p + Vector2(0, 60), c.darkened(0.35), 2)
			"scarf":
				for q in 9: draw_rect(Rect2(p + Vector2(-9 + sin(t * 2.0 + q) * 2.0, q * 13), Vector2(18, 13)), Color("e8c84a") if q % 2 else Color("b84a6a"))
			"umbrella":
				draw_line(p, p + Vector2(0, 76), Color("2a2a34"), 5)
				draw_colored_polygon([p + Vector2(0, 74), p + Vector2(-13, 16), p + Vector2(13, 16)], Color("3a8a9a"))
				draw_circle(p + Vector2(0, 80 + fmod(t * 40.0, 34.0)), 3, Color("8ad0f0"))
			"lunchbox":
				draw_arc(p + Vector2(0, 12), 11, PI, TAU, 10, Color("8a8a90"), 4)
				draw_rect(Rect2(p + Vector2(-24, 12), Vector2(48, 32)), Color("d85a4a")); draw_rect(Rect2(p + Vector2(-24, 24), Vector2(48, 5)), Color("f0e0c0"))
			"hat":
				Net.Pic._oval(self, p + Vector2(0, 12), Vector2(30, 6), Color("6a8a5a")); draw_rect(Rect2(p + Vector2(-15, -8), Vector2(30, 19)), Color("6a8a5a"))

	var room: Scenery

	func _room() -> void: # where the night shift has its lunch
		room = Scenery.new(self, Vector2(840, 360), 278, {"per": 100.0})
		room.wall(Color("7c74a4"), 10, Color("3e3856")).ground(Color("8880a0"), 5)
		room.panel(Rect2(36, 36, 158, 82), Color("8a84a0"), 0, 0.03).panel(Rect2(40, 40, 150, 74), Color("2a2838"), 0, 0.05) # the menu
		room.prop("fridge", 730, 292, {"c": "c4bcdc"}, 0.0, 1.15) # and what he came for
		room.prop("table", 150, 296, {"w": 1.5, "d": 0.7, "c": "b0a4cc"})
		room.prop("alienplant", 610, 284)

	func _draw() -> void:
		frame("A PERFECTLY ORDINARY COAT RACK", "%s to stay upright." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		var a := r.position
		if room == null: _room()
		room.show(self, a)
		for q in 3: draw_string(Kit.bold, a + Vector2(52, 62 + q * 21), ["TODAY: GREEN", "ALSO: PINK", "NOT PINK"][q], HORIZONTAL_ALIGNMENT_LEFT, 130, 17, [Color("8ae0a0"), Color("f0a0c0"), Color("9a96a8")][q])
		var foot := a + Vector2(420, 338)
		var k := 2.1
		Net.Pic._oval(self, foot + Vector2(0, 4), Vector2(70, 14), Color(0, 0, 0, 0.18))
		FirstGames.norb(self, foot, th, true, 0.55, k)
		var spots := {-1: 0, 1: 0}
		for i in on.size():
			var side: int = on[i][1]
			var at := Vector2(side * (50.0 - spots[side] * 13.0), -66 + spots[side] * 3.0) * k
			spots[side] += 1
			draw_set_transform(Vector2.ZERO)
			_thing(foot + at.rotated(th), on[i][0], i)
		if n > STAYS or n == STAYS and clock > 1.2: # he's the one who hasn't gone
			_crew(a + Vector2(262 + sin(t * 1.5) * 9.0, 340), STAYS, "hat" if n == BRINGS.size() - 1 and on.size() <= n else "")
		if n >= 0 and n < BRINGS.size() and down <= 0.0 and not ended: # whoever's got the next thing
			var side: int = BRINGS[n][1]
			var from := 420.0 + side * 500.0
			var to := 420.0 + side * 185.0
			var x := lerpf(from, to, clampf(clock / 1.2, 0, 1)) if clock < 1.5 else lerpf(to, from, clampf((clock - 1.5) / 1.6, 0, 1))
			if n != BRINGS.size() - 1 and not (n == STAYS and clock > 1.2) and x > -20 and x < 860: _crew(a + Vector2(x, 340 - absf(sin(clock * 8.0)) * 5.0), n, BRINGS[n][0] if on.size() <= n else "")
		edges(r)
		draw_rect(r, UI.LINE, false, 2)
		draw_arc(area.position + Vector2(440, 330), 210, -PI / 2 - 0.62, -PI / 2 + 0.62, 24, Color(1, 1, 1, 0.12), 6)
		var tip := area.position + Vector2(440, 330) + Vector2(sin(th), -cos(th)) * 210
		draw_circle(tip, 9, UI.GREEN if absf(th) < 0.3 else UI.AMBER if absf(th) < 0.47 else Color("ff5a4a"))
		middle(area.position + Vector2(440, 450), said, 21, c_)


# ================================================================ a photo, a sketch, and a rubbing

class Numberplate extends Mini:
	## Three pieces of evidence, and none of them's got all of it. She's very thorough. She's just also got begonias.
	const HAS := [["M", "N", "H", "W"], ["8", "6", "0", "3"], ["7", "I", "T", "F"], ["4", "7", "1", "L"]]
	const IS := ["N", "0", "T", "1"]
	const NOPE := ["That's the milkman, dear.", "That's Harold's old car. He's not in it.", "No. I'd have remembered THAT one."]
	var on := 0
	var got := [0, 0, 1, 0]
	var tries := 0
	var said := "It's all there, dear. You only have to look at it properly."
	var c_ := UI.TEXT
	var rest := 0.0
	var won := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if rest > 0.0 and not ended:
			rest -= dt
			if rest <= 0.0: end([1.0, 0.85, 0.65, 0.4][mini(tries, 3)], 0.1)

	func _slot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(250 + i * 78 + (46 if i == 3 else 0), 336), Vector2(66, 78))

	func _turn(by: int) -> void:
		got[on] = posmod(got[on] + by, 4)
		Sound.play("tick", -6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5 or rest > 0.0: return
		if e is InputEventMouseButton:
			if not e.pressed or e.button_index != MOUSE_BUTTON_LEFT: return
			get_viewport().set_input_as_handled()
			for i in 4:
				if _slot(i).grow(5).has_point(mouse_at(e)):
					on = i
					_turn(1)
					return
			if Rect2(area.position + Vector2(620, 340), Vector2(180, 70)).has_point(mouse_at(e)): _say()
			return
		var hit := true
		if e.is_action_pressed("g_left"): on = posmod(on - 1, 4)
		elif e.is_action_pressed("g_right"): on = posmod(on + 1, 4)
		elif e.is_action_pressed("g_up"): _turn(1)
		elif e.is_action_pressed("g_down"): _turn(-1)
		elif Mini.pressed(e): _say()
		else: hit = false
		if hit: get_viewport().set_input_as_handled()

	func _say() -> void:
		var ok := 0
		for i in 4: ok += int(HAS[i][got[i]] == IS[i])
		if ok == 4:
			said = "Yes, dear. That's what I've got written down."
			c_ = UI.GREEN
			rest = 2.0
			Sound.play("good")
			return
		tries += 1
		c_ = Color("ff9a7a")
		Sound.play("bonk")
		if tries >= 3:
			for i in 4: got[i] = HAS[i].find(IS[i])
			said = "It's N, zero, T, dash, one, dear. I'll just TELL you."
			rest = 2.4
		else: said = ("%s %s" % [NOPE[(tries + ok) % 3], ["", "One of those is right.", "Two of those are right.", "Only one's wrong."][ok]]).strip_edges()

	func _plate(p: Vector2, w: float) -> void:
		draw_rect(Rect2(p, Vector2(w, 54)), Color("f0ead8"))
		draw_rect(Rect2(p, Vector2(w, 54)), Color("5a5648"), false, 3)

	func _draw() -> void:
		frame("WHAT MRS. HENDERSHOT SAW", "Read the plate off the pictures. %s picks and changes a letter. %s says it." % [Controls.key("move"), Controls.key("use")])
		var a := area.position + Vector2(20, 60)
		var ink := Color("2a2a30")
		Solid.table(self, Rect2(a, Vector2(840, 256)), Color("8a6248"))
		for q: Rect2 in [Rect2(11, 13, 270, 214), Rect2(298, 14, 252, 214), Rect2(574, 26, 246, 184)]: Solid.sheet(self, Rect2(a + q.position, q.size), Color("f6f2e8"))
		# the photo: there's a gnome in it
		var p := Rect2(a + Vector2(20, 22), Vector2(252, 196))
		draw_rect(p.grow(9), Color("f6f2e8"))
		draw_rect(p, Color("8ab0c0"))
		draw_rect(Rect2(p.position + Vector2(0, 116), Vector2(252, 80)), Looker.ground(Color("6a9a50")))
		draw_rect(Rect2(p.position + Vector2(14, 30), Vector2(224, 118)), Color("d8c8a4")); draw_rect(Rect2(p.position + Vector2(50, 36), Vector2(152, 38)), Color("9aa8a8"))
		_plate(p.position + Vector2(44, 86), 164)
		draw_string(Kit.bold, p.position + Vector2(52, 127), "N", HORIZONTAL_ALIGNMENT_LEFT, 40, 38, ink)
		draw_string(Kit.bold, p.position + Vector2(146, 127), "-", HORIZONTAL_ALIGNMENT_LEFT, 40, 38, ink)
		draw_circle(p.position + Vector2(112, 146), 25, Color("ecc4aa")); draw_colored_polygon([p.position + Vector2(80, 134), p.position + Vector2(144, 134), p.position + Vector2(112, 62)], Color("c8443a"))
		Net.Pic._oval(self, p.position + Vector2(112, 172), Vector2(22, 24), Color("f4f0e8"))
		for q in 7: draw_circle(p.position + Vector2(186 + cos(q * 0.9) * 19, 118 + sin(q * 0.9) * 19), 12, Color("e87aa0"))
		draw_circle(p.position + Vector2(186, 118), 9, Color("f0d060"))
		# the sketch: she's done the shoes beautifully
		var s := Rect2(a + Vector2(298, 14), Vector2(252, 214))
		draw_rect(s, Color("f4eed8"))
		for q in 2:
			var m := s.position + Vector2(48 + q * 46, 20)
			draw_circle(m, 11, ink, false, 2); draw_rect(Rect2(m + Vector2(-13, 13), Vector2(26, 52)), ink, false, 2)
			for z: float in [-6.0, 6.0]: draw_line(m + Vector2(z, 66), m + Vector2(z, 92), ink, 2); Net.Pic._oval(self, m + Vector2(z * 1.8, 95), Vector2(9, 5), Color("6a4a2c"))
		draw_string(Kit.hand, s.position + Vector2(140, 34), "very good", HORIZONTAL_ALIGNMENT_LEFT, 110, 22, Color("4a5a8a"))
		draw_string(Kit.hand, s.position + Vector2(140, 56), "SHOES", HORIZONTAL_ALIGNMENT_LEFT, 110, 22, Color("4a5a8a"))
		draw_rect(Rect2(s.position + Vector2(34, 136), Vector2(188, 60)), ink, false, 2)
		draw_string(Kit.hand, s.position + Vector2(92, 182), "0 T", HORIZONTAL_ALIGNMENT_LEFT, 90, 48, ink)
		for x: float in [58.0, 200.0]: # two cups of tea
			draw_circle(s.position + Vector2(x, 164), 27, Color("b08a58", 0.93)); draw_circle(s.position + Vector2(x, 164), 27, Color("8a6438"), false, 4)
		# the rubbing: the wrong way round, as they are
		var w := Rect2(a + Vector2(574, 26), Vector2(246, 184))
		draw_rect(w, Color("e8e4da"))
		draw_rect(Rect2(w.position + Vector2(8, 14), Vector2(120, 114)), Color("5e5e68"))
		for q in 34: draw_line(w.position + Vector2(8 + q * 6.8, 14), w.position + Vector2(2 + q * 6.8, 128), Color(0.2, 0.2, 0.25, 0.5 - q * 0.0145), 5)
		draw_set_transform(w.position + Vector2(232, 0), 0.0, Vector2(-1, 1))
		draw_string(Kit.bold, Vector2(118, 96), "- 1", HORIZONTAL_ALIGNMENT_LEFT, 120, 66, Color("f8f6ee"))
		draw_set_transform(Vector2.ZERO)
		draw_string(Kit.hand, w.position + Vector2(16, 154), "(that's when the", HORIZONTAL_ALIGNMENT_LEFT, 226, 22, Color("4a5a8a"))
		draw_string(Kit.hand, w.position + Vector2(16, 175), "crayon ran out)", HORIZONTAL_ALIGNMENT_LEFT, 226, 22, Color("4a5a8a"))
		draw_rect(Rect2(a, Vector2(840, 256)), UI.LINE, false, 2)
		# and what he makes of it
		draw_rect(Rect2(area.position + Vector2(236, 326), Vector2(388, 98)), Color("d8d0b8"))
		draw_rect(Rect2(area.position + Vector2(236, 326), Vector2(388, 98)), Color("6a6454"), false, 4)
		for i in 4:
			var q := _slot(i)
			draw_rect(q, Color("f4f0e0") if i != on else Color("fff0b8"))
			draw_rect(q, UI.AMBER if i == on else Color("a09880"), false, 4 if i == on else 2)
			draw_string(Kit.bold, q.position + Vector2(0, 60), HAS[i][got[i]], HORIZONTAL_ALIGNMENT_CENTER, 66, 56, ink)
		draw_rect(Rect2(area.position + Vector2(488, 371), Vector2(32, 8)), ink)
		middle(area.position + Vector2(440, 454), "Mrs. Hendershot: \"%s\"" % said, 22, c_)


# ================================================================ Mom's mail

class Envelopes extends Mini:
	## Evidence goes under the robe. Everything else goes back in the box, before she gets to the gate.
	const POST := [["THE ELECTRIC COMPANY", "\"Your bill is MINUS nine dollars. Again. Is everybody all right?\"", false, "That's classified."],
		["MATTRESS KING, ROUTE 9", "\"Dear Valued Customer. There's only one of you.\"", true, "She's a customer? She's THE customer?"],
		["BIG PASTA", "\"Buy one, get one. Buy two, get a bigger pot.\"", false, "Big Pasta. I owe you an apology. ...A small one."],
		["A POSTCARD", "A purple sky. Two moons. \"Bring the tuna. Can't wait. X\"", true, "That isn't branson."],
		["N. PLUNKETT", "From: N. Plunkett. I mail myself everything. It proves the date.", false, "Still sealed. GOOD."],
		["PUDDING LANES", "\"League fees for Thursday. Paid in full. In casserole.\"", true, "They take casserole?"],
		["CURRENT RESIDENT", "\"You may ALREADY be a winner!\"", false, "I've been a current resident for thirty four years. NOTHING."],
		["THE HAIRDRESSER", "\"You're down for Thursdays, Barb. You've been down for Thursdays since 1991. You only ever come Tuesdays.\"", true, "She TOLD me Thursdays."]]
	var order: Array = []
	var n := 0
	var clock := 0.0
	var show_ := 0.0
	var right := 0
	var ok := false
	var way := 0
	var x := 0.0
	var pushed := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		order = range(POST.size())
		order.shuffle()

	func secs() -> float: return Settings.by(46.0, 31.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		if show_ > 0.0:
			show_ -= dt
			x = move_toward(x, way * 620.0, dt * 1500.0)
			if show_ <= 0.0:
				n += 1
				x = 0.0
				if n >= order.size():
					n = order.size() - 1
					x = way * 620.0
					end(maxf(0.3, right / float(POST.size())), 0.1)
			return
		clock += dt / secs()
		var s := Controls.stick().x
		pushed = maxf(0.0, pushed - dt)
		x = lerpf(x, s * 26.0, dt * 9.0)
		if clock >= 1.0: end(maxf(0.3, right / float(POST.size())), 0.5) # she's here

	func _put(to: int) -> void:
		way = to
		ok = (to > 0) == bool(POST[order[n]][2])
		right += int(ok)
		if not ok: clock += 0.03
		show_ = 1.9
		Sound.play("paper")
		Sound.play("good" if ok else "bonk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or show_ > 0.0: return
		var to := 0
		if e.is_action_pressed("g_left"): to = -1
		elif e.is_action_pressed("g_right"): to = 1
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: to = -1 if mouse_at(e).x < area.position.x + 440 else 1
		if to == 0: return
		get_viewport().set_input_as_handled()
		_put(to)

	var yard: Scenery

	func _yard() -> void:
		var snow := Looker.white()
		yard = Scenery.new(self, Vector2(840, 366), 70, {"per": 48.0, "sky": Looker.sky(Color("8ec0dc")), "night": Looker.dark()})
		yard.open().ground(Looker.ground(Color("74a452")), 0 if snow else 6, 2.0)
		yard.m.box(yard.floor_at(425, 98) + Vector3(0, 0.01, 0), Vector3(16.6, 0.05, 0.9), Color("cfc4ac").lerp(Color("e6edf4"), 0.4 if snow else 0.0), 13) # the path, from the front door
		var h := yard.floor_at(764, 86)
		yard.m.box(h + Vector3(0, 1.5, -0.8), Vector3(2.9, 3.0, 1.6), Color("e8dcc0"), 9).box(h + Vector3(0, 0.62, 0.02), Vector3(0.75, 1.3, 0.06), Color("6a4030"), 1)
		for x: float in [-0.95, 0.95]: yard.m.box(h + Vector3(x, 0.85, 0.02), Vector3(0.6, 0.6, 0.05), Color("f4f0e4")).box(h + Vector3(x, 0.85, 0.04), Vector3(0.48, 0.48, 0.05), Color("8ab0c0"), 0, 0.2)
		yard.prop("mailbox", 40, 100, {}, 90.0, 1.0)
		for x: float in [180.0, 330.0, 560.0]: yard.prop("bush", x, 74, {"n": int(x)}, 0.0, 0.8)

	func _draw() -> void:
		frame("MOM'S MAIL", "%s, left or right. Is it evidence? Mom's on her way." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 366))
		var a := r.position
		if yard == null: _yard()
		yard.show(self, a)
		FirstGames.mom(self, a + Vector2(lerpf(752, 80, clampf(clock, 0, 1)), 100 - absf(sin(clock * 160.0)) * 3.0), 0.8)
		for q in 2: # where it can go
			var b := Rect2(a + Vector2(14 + q * 652, 150), Vector2(160, 180))
			var lit := show_ > 0.0 and (way > 0) == (q == 1)
			draw_rect(b, (Color("3a5a86") if q == 0 else Color("34343e")).lightened(0.15 if lit else 0.0))
			draw_rect(b, UI.AMBER if lit else Color(1, 1, 1, 0.25), false, 3)
			middle(b.position + Vector2(80, 70), ["BACK IN", "UNDER"][q], 24, Color.WHITE, Kit.bold)
			middle(b.position + Vector2(80, 98), ["THE BOX", "THE ROBE"][q], 24, Color.WHITE, Kit.bold)
			middle(b.position + Vector2(80, 132), ["junk", "EVIDENCE"][q], 19, Color("c8d4e4") if q == 0 else UI.AMBER)
		if not order.is_empty():
			var l: Array = POST[order[n]]
			var e := Rect2(a + Vector2(196 + x, 136), Vector2(448, 208))
			if x > -500 and x < 500:
				draw_rect(e, Color("f6f0e0")); draw_rect(e, Color("a89c80"), false, 3)
				for q in 18: draw_rect(Rect2(e.position + Vector2(q * 25, 0), Vector2(12, 6)), Color("c84a4a") if q % 2 else Color("4a6ac8"))
				draw_rect(Rect2(e.position + Vector2(384, 18), Vector2(46, 50)), Color("9a7ac0") if l[0] == "A POSTCARD" else Color("d0a860"))
				text(e.position + Vector2(20, 46), l[0], 24, Color("3a3428"), Kit.bold)
				var px := 26 # the hairdresser's got a lot to say
				while px > 18 and Kit.hand.get_multiline_string_size(l[1], HORIZONTAL_ALIGNMENT_LEFT, 408, px).y > 116.0: px -= 1
				draw_multiline_string(Kit.hand, e.position + Vector2(20, 98), l[1], HORIZONTAL_ALIGNMENT_LEFT, 408, px, 5, Color("2a3a6a"))
		draw_rect(Rect2(area.position + Vector2(0, 58), Vector2(20, 372)), Color("121416")); draw_rect(Rect2(area.position + Vector2(860, 58), Vector2(20, 372)), Color("121416"))
		draw_rect(r, UI.LINE, false, 2)
		if show_ > 0.0: middle(area.position + Vector2(440, 454), "Norb: \"%s\"" % (POST[order[n]][3] if ok else "...No. That one's the other one. FOCUS."), 22, UI.GREEN if ok else Color("ff9a7a"))
		else: middle(area.position + Vector2(440, 454), "%d of %d" % [n + 1, POST.size()], 20, UI.TEXT)


# ================================================================ reading one out loud

## The Reading Room. He reads a report the way he wrote it, and he picks which words get SAID. Two a line, that's all the breath he's got.
class Aloud extends Mini:
	## For each report, three lines: [the words, the ones they came for, who can't stand it, and what they say].
	const REPORTS := [
		[["There is a hum under Maple Street.", ["hum", "under"], "Taupe", "It's UNDER us?"],
			["I asked the road, and the road said nothing.", ["nothing."], "Beige", "That's what WE say."],
			["And that is exactly what a road would say.", ["exactly", "would"], "Taupe", "It is. It IS what it'd say."]],
		[["The mail carrier says he walks alone.", ["says", "alone."], "Taupe", "He says."],
			["But I found two sets of footprints in the snow.", ["two"], "Beige", "I've gone cold."],
			["And one of them was skipping.", ["skipping."], "Taupe", "WHO SKIPS?"]],
		[["Figure one is a perfectly ordinary duck.", ["ordinary", "perfectly"], "Beige", "It never is."],
			["Figure two is the same duck, from underneath.", ["same", "underneath."], "Taupe", "How did he get underneath?"],
			["I drew figure three while I was running.", ["running."], "Beige", "So THAT'S what the lines are."]]]
	const SMALL := ["the", "a", "is", "of", "and", "i", "in", "he", "but", "that", "from", "one", "there"]
	var line := 0
	var word := -1
	var clock := 0.0
	var said: Array = [[], [], []] # which words he leaned on, line by line
	var got: Array = [0.0, 0.0, 0.0]
	var show_ := 0.0
	var who := ""
	var remark := ""
	var lean := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func lines() -> Array: return REPORTS[clampi(int(o.get("n", 0)), 0, 2)]

	func words() -> PackedStringArray: return String(lines()[line][0]).split(" ")

	func secs() -> float: return Settings.by(0.95, 0.66)

	func breath() -> int: return 2 - said[line].size()

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				if line == 2:
					end(maxf(0.3, (got[0] + got[1] + got[2]) / 3.0), 0.1)
					return
				line += 1
				word = -1
				clock = 0.0
				remark = ""
			return
		clock += dt
		var w := words()
		# they can feel a good one coming
		var near := false
		for q in [word, word + 1]: near = near or (q >= 0 and q < w.size() and w[q].to_lower() in lines()[line][1])
		lean = move_toward(lean, 1.0 if near else 0.0, dt * 4.0)
		if clock < (secs() * 1.6 if word == -1 else secs()): return
		clock = 0.0
		word += 1
		if word >= w.size(): _hear_it()
		else: Sound.play("tick", -14.0)

	## What the two of them make of that one.
	func _hear_it() -> void:
		var l: Array = lines()[line]
		var w := words()
		var best := false
		var small := ""
		for q: int in said[line]:
			if w[q].to_lower() in l[1]: best = true
			elif w[q].to_lower().trim_suffix(".").trim_suffix(",") in SMALL: small = w[q].to_upper().trim_suffix(".").trim_suffix(",")
		got[line] = 1.0 if best else (0.5 if said[line].size() else 0.3)
		who = l[2]
		remark = l[3]
		if not best:
			who = "Taupe" if l[2] == "Beige" else "Beige"
			if small != "": remark = "He said \"%s\". Like it OWED him something." % small
			elif said[line].size(): remark = ["That isn't where I'd have put it. ...It's better.", "I've been reading that one all wrong.", "Nobody else would've gone for that word."][line]
			else: remark = ["He's holding back. There's something coming.", "So quiet. I can't bear it.", "He just let it lie there. What a professional."][line]
		show_ = Settings.by(2.8, 2.2)
		Sound.play("good" if best else "tick", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or show_ > 0.0 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		if word < 0 or word >= words().size() or word in said[line]: return
		if breath() <= 0:
			Sound.play("bonk", -12.0)
			return
		said[line].append(word)
		Sound.play("alert", -10.0)
		var at := _spots()[word] as Rect2
		poof(at.get_center(), "", UI.AMBER, 8)

	## Where every word goes. Each has room for itself in capitals, so nothing moves when he leans on one.
	func _spots() -> Array:
		var px := 36
		var gap := 15.0
		var w := words()
		var rows: Array = [[]]
		var long := 0.0
		for q in w.size():
			var wide := Kit.bold.get_string_size(w[q].to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
			if long + wide > 700.0:
				rows.append([])
				long = 0.0
			rows[-1].append([q, wide])
			long += wide + gap
		var l: Array = []
		l.resize(w.size())
		for r in rows.size():
			var sum := -gap
			for q: Array in rows[r]: sum += q[1] + gap
			var x := area.position.x + 440.0 - sum / 2.0
			for q: Array in rows[r]:
				l[q[0]] = Rect2(x, area.position.y + (104.0 if rows.size() == 1 else 82.0) + r * 46.0, q[1], 42)
				x += q[1] + gap
		return l

	func _agent(at: Vector2, side: float, talks: bool) -> void:
		var up := show_ > 0.0 and talks
		Dolls.draw(self, "Agent Taupe" if side < 0.0 else "Agent Beige", at + Vector2(0, 8), 1.2, {"pose": "sit", "face": side * 0.45, "walk": 0.0, "bend": Vector3(0.05 + lean * 0.28 + (sin(t * 22.0) * 0.03 if up else 0.0), 0, 0),
			"lids": 0.0 if lean > 0.4 or up else -1.0, "gape": 0.9 if up else -1.0, "gaze": Vector2(0.4, 0.0)})

	var room: Scenery

	func _room() -> void: # his reports, bound
		room = Scenery.new(self, Vector2(840, 366), 318, {"dim": 0.85})
		room.wall(Color("6a4434"), 1).ground(Color("7a3e38"), 4)
		for q in 3:
			room.m.box(room.wall_at(420, 190 + q * 60, 0.15), Vector3(11.4, 0.06, 0.3), Color("4a2a20"), 1)
			for i in 58:
				var tall := 0.5 + ((i * 7 + q * 5) % 9) * 0.016
				room.m.box(room.wall_at(7 + i * 14.6, 187 + q * 60, 0.13) + Vector3(0, tall / 2.0, 0), Vector3(0.165, tall, 0.22), Color("c8b088").darkened(0.13 * ((i * 5 + q) % 4)))
		for x: float in [22.0, 818.0]: room.m.box(room.wall_at(x, 210, 0.16), Vector3(0.12, 3.6, 0.32), Color("4a2a20"), 1)
		for x: float in [150.0, 690.0]: room.prop("armchair", x, 338, {"c": "7a3e36"}, 0.0, 1.35)
		room.m.box(room.floor_at(420, 352) + Vector3(0, 0.03, 0), Vector3(1.5, 0.06, 0.8), Color("8a5a3a"), 1)

	func _draw() -> void:
		frame("OUT LOUD", "%s on a word to SAY it. Two to a line. Pick the spooky ones." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 366))
		var a := r.position
		if room == null: _room()
		room.show(self, a)
		draw_rect(Rect2(a + Vector2(30, 8), Vector2(780, 112)), Color("f4eedc")); draw_rect(Rect2(a + Vector2(30, 8), Vector2(780, 112)), Color("a89c80"), false, 3)
		_agent(a + Vector2(150, 344), 1.0, who == "Beige")
		_agent(a + Vector2(690, 344), -1.0, who == "Taupe")
		var big: float = 1.0 if show_ <= 0.0 and word in said[line] else 0.0
		FirstGames.norb(self, a + Vector2(420, 352), sin(t * 2.0) * 0.03, false, big, 1.3)
		draw_colored_polygon([a + Vector2(384, 278), a + Vector2(420, 288), a + Vector2(456, 278), a + Vector2(456, 306), a + Vector2(420, 316), a + Vector2(384, 306)], Color("8a5a44")) # the book
		draw_line(a + Vector2(420, 288), a + Vector2(420, 316), Color("5a3428"), 2)
		var w := words()
		var l := _spots()
		for q in w.size():
			var on: bool = q in said[line]
			var b: Rect2 = l[q]
			if q == word and show_ <= 0.0: draw_rect(b.grow_individual(6, 0, 6, 2), Color("f0c050"))
			middle(Vector2(b.get_center().x, b.position.y + 33), w[q].to_upper() if on else w[q], 36, Color("b02418") if on else (Color("2a2a34") if q <= word else Color("6a6458")), Kit.bold)
		if remark != "":
			middle(area.position + Vector2(440, 454), "Agent %s: \"%s\"" % [who, remark], 22, UI.GREEN if got[line] >= 1.0 else UI.TEXT)
		else:
			for q in 2: draw_circle(area.position + Vector2(426 + q * 28, 447), 8, UI.AMBER if q < breath() else Color("3a3e44"))


# ================================================================ Form 12, and where it ends up

## What it asks, what he can put, and what the receptionist makes of each.
const FORM := [
	["visit", "REASON FOR YOUR VISIT", ["Kidnapped", "Business", "Pleasure"], ["Kidnapped. Is that one P or two?", "Which business? ...Never mind. I've put \"hat\".", "Oh! Nobody ever puts pleasure. You get a sticker."]],
	["enjoyed", "DID YOU ENJOY YOUR EXPERIMENT? (FROM ONE TO GREEN)", ["One", "Three", "Green"], ["One. Out of green. I'm so sorry. I'll be gentle with him.", "Three's a good solid number. It's got a top and a bottom.", "GREEN? Oh, Plorb's going to need a minute."]],
	["declare", "ANYTHING TO DECLARE?", ["A hat", "A duck", "The truth"], ["There's no box for a trilby. I'll draw one.", "So THAT'S where it went. Would you put it back, please?", "Is it more than three ounces of truth? You're allowed three ounces."]],
	["kin", "WHO SHOULD WE CALL, IF IT COMES TO THAT?", ["Mother", "The forum", "Nobody"], ["Yes. ...I mean, IS there one? I'll write that down. For the first time.", "Six people. And four of them live at your address.", "...I'll leave that one open, sir. In pencil."]]]
## And what somebody's added by the time it's in his file.
const FILED := {"visit": ["KIDNAPPPED.", "HAT.", "PLEASURE."], "enjoyed": ["ONE.", "THREE.", "GREEN."], "declare": ["TRILBY. (BOX DRAWN IN)", "DUCK. (PUT BACK)", "TRUTH. (OVER THE LIMIT)"], "kin": ["MOTHER.", "THE FORUM.", "NOBODY."]}
const NOTED := {"visit": ["(We asked around. It's three P's.)", "(It's a very good hat.)", "(He got a sticker!!)"], "enjoyed": ["(Plorb took the day off.)", "(Average. Out of what, nobody knows.)", "(Plorb's had this framed. This is a copy.)"],
	"declare": ["(Don't say fedora. He gets upset.)", "(Duck says it was a misunderstanding.)", "(He's still got most of it.)"], "kin": ["(YES. WE KNOW.)", "(We looked. It's mostly him.)", "(Not true. Not even a bit. Ask upstairs.)"]}


class Form12 extends Mini:
	var row := 0
	var pick := 0
	var show_ := 0.0
	var flick := 0.0

	func matters() -> int: return 0

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0: _on()
			return
		var s := Controls.stick().x
		flick = maxf(0.0, flick - dt)
		if absf(s) < 0.4: flick = 0.0
		elif flick <= 0.0:
			pick = clampi(pick + int(signf(s)), 0, 2)
			flick = 0.3

	func _on() -> void:
		show_ = 0.0
		row += 1
		pick = 0
		if row >= FORM.size():
			row = FORM.size() - 1
			end(1.0, 0.1)

	func _spot(r: int, q: int) -> Rect2: return Rect2(area.position + Vector2(56 + q * 176, 112 + r * 78), Vector2(166, 34))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		if show_ > 0.0:
			if show_ < 2.6: _on()
			return
		if e is InputEventMouseButton:
			var hit := -1
			for q in 3: if _spot(row, q).grow(5).has_point(mouse_at(e)): hit = q
			if hit < 0: return
			pick = hit
		G.choices[FORM[row][0]] = pick
		show_ = 3.2
		Sound.play("stamp")

	var room: Scenery
	var desk: Scenery # it's in front of them

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 366), 330, {"dim": 0.7})
		room.wall(Color("5e7498"), 10, Color("3a4a6a")).ground(Color("5a6a8a"), 11)
		room.panel(Rect2(606, 22, 212, 66), Color("22304a"), 0, 0.08).panel(Rect2(612, 28, 200, 54), Color("5ac8b8"), 0, 0.1, 0.25)
		for i in 5: room.m.box(room.wall_at(634 + i * 39, 55, 0.12), Vector3(0.22, 0.12 + (i * 3 % 4) * 0.12, 0.02), Color("d8fff4"), 0, 0.4) # it says something. Nobody's asked
		desk = Scenery.new(self, Vector2(260, 120), 52, {"clear": true, "dim": 0.8})
		desk.m.box(desk.floor_at(140, 44) + Vector3(0, -0.05, 0), Vector3(3.3, 0.1, 0.9), Color("8a72b8")).box(desk.floor_at(145, 54) + Vector3(0, -0.75, 0), Vector3(3.2, 1.4, 0.3), Color("6a5698"), 10)
		desk.m.cyl(desk.floor_at(44, 44), 0.1, 0.03, 0.08, Color("e8c84a")).ball(desk.floor_at(44, 44) + Vector3(0, 0.1, 0), Vector3(0.03, 0.03, 0.03), Color("e8c84a"))

	func _draw() -> void:
		frame("FORM 12", "%s picks one. %s puts a cross in it." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		if room == null: _room()
		room.show(self, a + Vector2(20, 60))
		draw_rect(Rect2(a + Vector2(38, 70), Vector2(562, 346)), Color("f2eedc")); draw_rect(Rect2(a + Vector2(38, 70), Vector2(562, 346)), Color("a8a088"), false, 3)
		for r in FORM.size():
			var on := r == row
			var ink := Color("2a2a34") if r <= row else Color("6a675c")
			text(_spot(r, 0).position + Vector2(0, -12), FORM[r][1], 19, ink, Kit.bold)
			for q in 3:
				var b := _spot(r, q)
				var put: bool = (r < row or (on and show_ > 0.0)) and int(G.choices.get(FORM[r][0], -1)) == q
				if on and q == pick and show_ <= 0.0: draw_rect(b, Color("f0c050"))
				draw_rect(Rect2(b.position + Vector2(8, 8), Vector2(18, 18)), ink, false, 2.5)
				if put:
					draw_line(b.position + Vector2(4, 4), b.position + Vector2(30, 30), Color("2a3a9a"), 4)
					draw_line(b.position + Vector2(30, 5), b.position + Vector2(5, 30), Color("2a3a9a"), 4)
				text(b.position + Vector2(36, 26), FORM[r][2][q], 25, ink, Kit.hand)
		# the receptionist, behind the desk
		var c := a + Vector2(730, 226)
		var up := show_ > 0.0 and show_ < 3.0
		Dolls.bust(self, "Vleem", c + Vector2(0, 34), 46.0, {"turn": -14.0, "talk": up, "gaze": Vector2(0.0, 0.01) if up else Vector2(-0.35, 0.3), "clip": Rect2(a + Vector2(609, 60), Vector2(251, 366))})
		desk.show(self, a + Vector2(600, 306))
		draw_rect(Rect2(a + Vector2(636, 362), Vector2(188, 38)), Color("1a1a24"))
		middle(a + Vector2(730, 387), "NOW SERVING: 4", 19, UI.AMBER, Kit.bold)
		draw_rect(Rect2(a + Vector2(20, 60), Vector2(840, 366)), UI.LINE, false, 2)
		if show_ > 0.0: middle(a + Vector2(440, 454), "Vleem: \"%s\"" % FORM[row][3][int(G.choices.get(FORM[row][0], 0))], 22, UI.GREEN)


## The front of his file. It's what he wrote himself, two abductions ago, and somebody's been going through it with a pencil.
class HisFile extends Mini:
	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if Mini.pressed(e) or e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(1.0)

	func _draw() -> void:
		frame("HUMANS, INDOORS", "%s turns it over." % Controls.key("use"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(20, 60), Vector2(840, 396)), Color("4a3a68"))
		draw_rect(Rect2(a + Vector2(44, 74), Vector2(210, 34)), Color("d8c088")); draw_rect(Rect2(a + Vector2(36, 100), Vector2(808, 346)), Color("d8c088"))
		text(a + Vector2(56, 97), "PLUNKETT, NORBERT", 19, Color("3a3020"), Kit.bold)
		draw_rect(Rect2(a + Vector2(54, 112), Vector2(772, 324)), Color("f4eedc"))
		draw_rect(Rect2(a + Vector2(70, 128), Vector2(190, 214)), Color("fffaf0")); draw_rect(Rect2(a + Vector2(80, 138), Vector2(170, 162)), Color("6a86a8"))
		FirstGames.norb(self, a + Vector2(165, 298), 0.06, false, 1.0, 1.12) # mid air, from the look of it
		middle(a + Vector2(165, 330), "On arrival. Lovely.", 20, Color("3a4a8a"), Kit.hand)
		draw_rect(Rect2(a + Vector2(142, 120), Vector2(46, 16)), Color(0.9, 0.85, 0.6, 0.8))
		var y := 140.0
		for q: Array in FORM:
			var said := int(G.choices.get(q[0], -1))
			text(a + Vector2(284, y), {"visit": "REASON FOR VISIT", "enjoyed": "ENJOYED IT", "declare": "DECLARED", "kin": "WHO TO CALL"}[q[0]], 17, Color("6a5a44"), Kit.bold)
			text(a + Vector2(432, y), FILED[q[0]][said] if said >= 0 else "(LEFT BLANK)", 22, Color("2a2a34"), Kit.bold)
			text(a + Vector2(432, y + 26), NOTED[q[0]][said] if said >= 0 else "(He was in a hurry.)", 23, Color("a03a4a"), Kit.hand)
			y += 58.0
		if int(G.choices.get("visit", -1)) == 2: # the sticker
			draw_circle(a + Vector2(780, 142), 21, Color("f0c040")); draw_circle(a + Vector2(773, 137), 3, Color("5a3a10")); draw_circle(a + Vector2(787, 137), 3, Color("5a3a10")); draw_arc(a + Vector2(780, 143), 11, 0.3, PI - 0.3, 12, Color("5a3a10"), 3)
		draw_line(a + Vector2(70, 366), a + Vector2(810, 366), Color("c8bca0"), 2)
		text(a + Vector2(70, 394), "STAFF NOTES: Screams politely. Stands near fridges. Explained lunch to a guard.", 19, Color("2a2a34"))
		text(a + Vector2(70, 422), "Keep.", 26, Color("a03a4a"), Kit.hand)


# ================================================================ a likeness

## The Sheriff's got a description from 1989, and he never got around to the drawing. Every word of it's Mom's.
class Likeness extends Mini:
	## [what it's for, what she said, what there is, which it is]
	const SAID := [["EYES", "Lovely big ones. She looked at me as if I was the interesting one.", ["Narrow", "Shades", "Big"], 2],
		["COLORING", "A soft green. You know. Like the good bathroom.", ["Green", "Pink", "Beige"], 0],
		["HAIR", "She had MY hair. I said, where did you get that? She said, just now.", ["A hat", "Mom's", "None"], 1],
		["MOUTH", "Such a nice smile. I don't think anybody'd told her how many teeth.", ["Stern", "None", "A smile"], 2],
		["WEARING", "My apron. Well, I'd said, if you're staying.", ["An apron", "A suit", "A cape"], 0]]
	const NO := ["Son, that's me.", "That's the fella from the bank.", "That's just a man. I've got a drawer of those.", "Your mother wouldn't have given that one a ride.", "Now it looks like it wants a loan."]
	var n := 0
	var pick := 0
	var on: Array = [0, 1, 0, 0, 1] # what's on the paper
	var miss := 0
	var show_ := 0.0
	var quip := ""
	var right := false
	var flick := 0.0

	func matters() -> int: return 0

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0: _on()
			return
		var s := Controls.stick().x
		flick = maxf(0.0, flick - dt)
		if absf(s) < 0.4: flick = 0.0
		elif flick <= 0.0:
			pick = clampi(pick + int(signf(s)), 0, 2)
			flick = 0.3
		on[n] = pick

	func _on() -> void:
		show_ = 0.0
		quip = ""
		if not right: return
		right = false
		n += 1
		if n >= SAID.size():
			n = SAID.size() - 1
			end(maxf(0.4, 1.0 - miss * 0.12), 0.1)
		else: pick = on[n]

	func _spot(q: int) -> Rect2: return Rect2(area.position + Vector2(376 + q * 154, 300), Vector2(144, 58))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		if show_ > 0.0:
			if show_ < 1.8: _on()
			return
		if e is InputEventMouseButton:
			var hit := -1
			for q in 3: if _spot(q).has_point(mouse_at(e)): hit = q
			if hit < 0: return
			pick = hit
		on[n] = pick
		right = pick == SAID[n][3]
		show_ = 2.4
		if right:
			quip = ["That's what I've got.", "I had a bathroom like that.", "I did wonder about that part.", "She did say it was a LOT of teeth.", "...Huh. That's just how I pictured her."][n]
			Sound.play("good", -6.0)
		else:
			quip = NO[miss % NO.size()]
			miss += 1
			Sound.play("bonk", -10.0)

	func _face(c: Vector2) -> void:
		var skin: Color = [Color("98b8a4"), Color("eab4a0"), Color("dcc8a4")][on[1]]
		match on[4]: # what's on them
			0:
				draw_colored_polygon([c + Vector2(-70, 150), c + Vector2(70, 150), c + Vector2(50, 78), c + Vector2(-50, 78)], Color("b4687c"))
				draw_rect(Rect2(c + Vector2(-32, 92), Vector2(64, 58)), Color("f0e4e8"))
				for q in 4: draw_circle(c + Vector2(-24 + q * 16, 92), 9, Color("f0e4e8"))
			1:
				draw_colored_polygon([c + Vector2(-84, 150), c + Vector2(84, 150), c + Vector2(56, 76), c + Vector2(-56, 76)], Color("4a4a56"))
				draw_colored_polygon([c + Vector2(-16, 76), c + Vector2(16, 76), c + Vector2(0, 126)], Color.WHITE)
				draw_line(c + Vector2(0, 84), c + Vector2(0, 124), Color("a03030"), 7)
			2:
				draw_colored_polygon([c + Vector2(-104, 150), c + Vector2(104, 150), c + Vector2(66, 48), c + Vector2(-66, 48)], Color("5a2030"))
				draw_colored_polygon([c + Vector2(-46, 150), c + Vector2(46, 150), c + Vector2(34, 78), c + Vector2(-34, 78)], Color("26242a"))
		draw_line(c + Vector2(0, 56), c + Vector2(0, 86), skin.darkened(0.08), 30)
		Net.Pic._oval(self, c, Vector2(68, 78), skin)
		match on[2]:
			0:
				Net.Pic._oval(self, c + Vector2(0, -58), Vector2(86, 13), Color("6a5030"))
				draw_rect(Rect2(c + Vector2(-46, -106), Vector2(92, 48)), Color("6a5030")); draw_rect(Rect2(c + Vector2(-46, -72), Vector2(92, 11)), Color("3a2c1c"))
			1:
				for q in 11: draw_circle(c + Vector2(cos(PI + q * PI / 10.0) * 66, -22 + sin(PI + q * PI / 10.0) * 62), 19, Color("a8a29c"))
				for q in 5: draw_circle(c + Vector2(-40 + q * 20, -74), 16, Color("b8b2ac"))
		for q: float in [-1.0, 1.0]:
			var e := c + Vector2(q * 28, -8)
			match on[0]:
				0: draw_line(e + Vector2(-14, 0), e + Vector2(14, 0), Color("20202a"), 6)
				1: draw_rect(Rect2(e + Vector2(-23, -13), Vector2(46, 26)), Color("20202a"))
				2:
					draw_circle(e, 25, Color("f6f3ea")); draw_circle(e, 25, Color("20202a"), false, 2.5)
					draw_circle(e + Vector2(0, 3), 12, Color("20202a")); draw_circle(e + Vector2(-4, -2), 4, Color.WHITE)
		if on[0] == 1: draw_line(c + Vector2(-10, -12), c + Vector2(10, -12), Color("20202a"), 5)
		match on[3]:
			0: draw_arc(c + Vector2(0, 56), 18, PI + 0.5, TAU - 0.5, 12, Color("5a2a24"), 5)
			2:
				draw_colored_polygon([c + Vector2(-38, 28), c + Vector2(38, 28), c + Vector2(24, 52), c + Vector2(-24, 52)], Color.WHITE)
				for q in 9: draw_line(c + Vector2(-32 + q * 8, 28), c + Vector2(-24 + q * 6, 52), Color("8a8a90"), 1.5)
				draw_polyline([c + Vector2(-38, 28), c + Vector2(38, 28), c + Vector2(24, 52), c + Vector2(-24, 52), c + Vector2(-38, 28)], Color("5a2a24"), 3)

	func _draw() -> void:
		frame("HAVE YOU SEEN THIS FRIEND?", "Draw what Mom said. %s tries one. %s keeps it." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(20, 60), Vector2(840, 366)), Color("7a5a40"))
		Solid.sheet(self, Rect2(a + Vector2(44, 72), Vector2(296, 342)), Color("f6f0de")); draw_rect(Rect2(a + Vector2(44, 72), Vector2(296, 342)), Color("a89c80"), false, 3)
		_face(a + Vector2(192, 214))
		draw_rect(Rect2(a + Vector2(44, 368), Vector2(296, 46)), Color("f6f0de"))
		middle(a + Vector2(192, 400), "1989. DO NOT APPROACH. SAY HI.", fit(Kit.bold, "1989. DO NOT APPROACH. SAY HI.", 20, 276), Color("3a3428"), Kit.bold)
		Solid.sheet(self, Rect2(a + Vector2(364, 72), Vector2(476, 342)), Color("e8d8a8"))
		text(a + Vector2(384, 108), SAID[n][0], 28, Color("3a3020"), Kit.bold)
		text(a + Vector2(384, 134), "In her own words:", 19, Color("6a5a44"))
		draw_multiline_string(Kit.hand, a + Vector2(384, 178), "\"%s\"" % SAID[n][1], HORIZONTAL_ALIGNMENT_LEFT, 440, fit(Kit.hand, "\"%s\"" % SAID[n][1], 29, 440, 140), 4, Color("2a3a7a"))
		for q in 3:
			var b := _spot(q)
			draw_rect(b, Color("f0c050") if q == pick else Color("fbf5e2")); draw_rect(b, Color("8a7a58"), false, 2)
			middle(b.get_center() + Vector2(0, 9), SAID[n][2][q], 24, Color("2a2a34"), Kit.bold)
		for q in SAID.size(): draw_circle(a + Vector2(566 + q * 24, 388), 6, Color("4a7a4a") if q < n or (q == n and right) else Color("b8a878"))
		if quip != "": middle(a + Vector2(440, 454), "Sheriff: \"%s\"" % quip, 22, UI.GREEN if right else Color("ff9a7a"))
