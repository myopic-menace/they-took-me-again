class_name SvMore
extends RefCounted
## The services with less to do in them: a dentist's waiting room, a funeral home, a tattoo parlor, a used car lot and a car wash. The
## first three have a room to go into and a part that's blacked out. The last two are out in the open, beside a building nobody gets into.
## In the services' box: dn_on and cw_on (the day he last did), dn_got, fu_signed, tt_had {which: true}, tt_on (the one he's wearing),
## tt_day, us_on, us_right.

const NAMES := {"Loretta": "f8b8c0", "Mr. Merriweather": "c8c0e0", "Bernadette": "f09aa8", "Randy": "f0b050", "Dunk": "8ae0e8"}
const LOOKS := {
	"Loretta": {"skin": "e4b498", "hair": "e8d8b0", "hair_style": "beehive", "top": "f0a8b8", "legs": "e8e4f0", "glasses": "4a8a9a", "belly": 0.2, "tall": 0.92},
	"Mr. Merriweather": {"skin": "7a5038", "hair": "d8d4d0", "hair_style": "ring", "top": "2a2a34", "legs": "2a2a34", "tie": "8a7ab8", "tall": 1.1},
	"Bernadette": {"skin": "e8bca4", "hair": "e4e0dc", "hair_style": "bun", "top": "3a3038", "print": "f06a7a", "legs": "5a4a5a", "glasses": "c8a040", "belly": 0.6, "tall": 0.88},
	"Randy": {"skin": "e0a884", "hair": "4a3020", "hair_style": "spike", "beard": "tache", "top": "f0c040", "pat": 16, "legs": "6a5a4a", "tie": "2a6a8a", "belly": 0.4, "tall": 1.02},
	"Dunk": {"skin": "a87450", "hair": "2a2220", "hair_style": "short", "top": "3a9ab0", "legs": "2a4a5a", "hat": "cap", "hat_c": "3a9ab0", "tall": 1.06}}
const MEDALS := {"sv_tattoos": ["Not Permanent", "Six tattoos, and not one of them STAYED. I've never been so happy with a decision.", "Wear all six of the washable tattoos from Permanent Record."]}
const FACTS := ["Your teeth are the only bones you're allowed to SHOW people. They're not even bones. They're IMPOSTORS.", "They put fluoride in the water. For our TEETH, they said. Then they sold us the TOOTHPASTE.", "People used to tell the bees when somebody died. It was only polite. The bees KNEW.",
	"There's a car wash in this town that's never once been seen getting WET.", "A new car loses a tenth of its value when you drive it off the lot. So don't DRIVE it.", ["@Loretta", "She answers the phone \"Open Wide\". I did. On the PHONE. It was just manners."], ["@Mr. Merriweather", "He's the most cheerful man I've ever met. I asked him about it. He said, \"I've seen the alternative.\""],
	["@Bernadette", "She's done nine thousand hearts. She says the hard part's spelling \"FOREVER\"."], ["@Randy", "He told me the car was driven by a little old lady. He didn't say WHERE."], ["@Dunk", "He waves every car in with two fingers. It's how they land PLANES."]]


# ================================================================ the dentist
class Teeth:
	const INFO := {"name": "Open Wide", "sign": "OPEN WIDE", "wide": 5.0, "who": "Loretta", "hours": [8, 17, "\"IT WON'T HURT TO ASK.\""], "stands": [7.4, 4.0, 0],
		"wall": "a8d0c8", "brick": 9, "trim": "3a7a8a", "floor": "d0d4cc", "floor_p": 5, "paint": "e8f0e8", "light": "f4fffa", "roof": "5a6a6a",
		"back": ["AAH", 2, ["There's somebody humming in there. And a little motor, humming the same TUNE.", "Somebody in there said \"aah\". Somebody else said \"mm-hm\". That's a whole CONVERSATION.", "I'm not going in there. I haven't got an appointment. I've made very SURE I haven't got an appointment."]],
		"shut": "Shut. The tooth in the window's still smiling. It's got nowhere else to BE.", "poor": "That's $%d more, sweetie.", "verbs": {"sv_brushes": "Take the free toothbrush", "sv_dnmags": "Read a magazine", "sv_dntank": "Look at the fish", "sv_dntooth": "Look at the big tooth"}}
	const HELLO := [["Loretta", "Open Wide!"], ["Norb", "..."], ["Loretta", "That's the name, sweetie. You can close it."], ["Norb", "I'm only here to LOOK."], ["Loretta", "That's what he says, too. Have you got an appointment?"], ["Norb", "No. And please write down that I WALKED in."], ["Loretta", "Take a toothbrush. They're free. One a day."]]
	const TALK := [
		[["Loretta", "Doctor's running late."], ["Norb", "How late?"], ["Loretta", "Well, he was due at nine, and it was a Thursday."]],
		[["Norb", "What do you do with the teeth?"], ["Loretta", "We give them back, sweetie. In a little box."], ["Norb", "And where did the BOX come from?"], ["Loretta", "...A catalog?"], ["Norb", "It's catalogs ALL the way down."]],
		[["Loretta", "Your mother says you brush for two whole minutes."], ["Norb", "I've got a TIMER. I do the hat after."], ["Loretta", "With the same brush?"], ["Norb", "I'm not a SAVAGE. The hat's got its own."]],
		[["Norb", "Is it true about fillings picking up the RADIO?"], ["Loretta", "We had a fella who got the ball game."], ["Norb", "I KNEW it!"], ["Loretta", "Turned out he had a radio, sweetie. In his shirt."]],
		[["Loretta", "People are scared of the chair. It's only a chair."], ["Norb", "It goes BACK."], ["Loretta", "So does a couch."], ["Norb", "A couch doesn't have a LIGHT on it."]]]
	const COLORS := ["blue", "green", "red", "yellow", "purple", "see through"]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 7.4, z + 5.2, 0, {"w": 2.4, "c": "3a7a8a", "wood": 1})
		p.put("sv_brushes", x + 4.6, z + 3.6, 0, {}, Services.u("sv_brushes", "Free toothbrushes"))
		p.put("fishtank", x + 0.6, z + 4.5, 90, {}, Services.u("sv_dntank", "The fish"))
		p.put("waitbench", x + 2.4, z + 7.2, 180)
		p.put("coffee", x + 2.4, z + 5.8, 0, {}, Services.u("sv_dnmags", "Magazines"))
		p.put("sv_dntooth", x + 9.3, z + 3.6, 0, {}, Services.u("sv_dntooth", "A very big tooth"))

	static func uses(s: Story, id: String) -> bool:
		match id:
			"sv_brushes":
				if Services.num("dn_got") > 0 and Services.num("dn_on") == Services.day():
					s.g.bark(["One a day. I've had today's. She's got a CHART.", "I reached for it. Loretta cleared her throat. It was a very clean sound."].pick_random())
					return true
				Services.box()["dn_on"] = Services.day()
				var n := Services.add("dn_got")
				Sound.play("item")
				s.g.bark(["It's blue. It's FREE. So what do they want? ...They want me to have nice teeth. I've checked that from every side.", "A %s one. That's %d. Mom's running out of cups." % [COLORS[(n - 1) % 6], n], "A %s one. I gave the last one to the radio. It's never had cleaner DIALS." % COLORS[(n - 1) % 6], "%d of them. I've got one for every day of the week, and one for the hat." % n][0 if n == 1 else 3 if n == 8 else 1 + n % 2])
				G.save()
			"sv_dnmags": Services.mull(s, "dnmags", ["\"MODERN MOLAR.\" The centerfold's an X-RAY.", "\"SPOT THE DIFFERENCE.\" Somebody's circled the date on both pages. They were here a long TIME.", "Somebody's torn out a recipe. For CARAMEL. In a DENTIST'S. That's a man who thinks ahead."])
			"sv_dntank": Services.mull(s, "dntank", ["They're here to keep you calm. Who needs me calm? What's it FOR, after that?", "Six fish. There's a sign: \"PLEASE DON'T TAP. HE'S NEXT.\"", "There's a little castle. It's got a light in it that BLINKS. It's the pump. I looked up the part number."])
			"sv_dntooth": Services.mull(s, "dntooth", ["It's a tooth the size of a chair. I'd like to know what it came OUT of.", "It's got a face. It's smiling. With what? With its OWN teeth? Where does it END?"])
			_: return false
		return true


# ================================================================ the funeral home
class Rest:
	const INFO := {"name": "Rest Assured", "sign": "REST ASSURED", "wide": 5.6, "px": 0.32, "who": "Mr. Merriweather", "hours": [9, 20, "\"NO RUSH.\""], "stands": [8.2, 4.6, 340],
		"wall": "e4dcd0", "brick": 9, "trim": "4a4468", "floor": "5a4a68", "floor_p": 4, "paint": "b8b0c0", "paint_p": 8, "light": "ffe0b8", "glow": "ffdca8", "roof": "4a4854",
		"back": ["PRIVATE", 2, ["No. That one's not a mystery. That one's just somebody's private business.", "I held my hat, on the way in. It seemed like the thing to do.", "It's very quiet in there. It's a GOOD quiet. I'll leave it be."]],
		"shut": "Shut. There's a lamp in the window, all the same. Somebody always leaves a LAMP.", "poor": "$%d short. Please don't give it a thought.", "verbs": {"sv_book": "Sign the visitors' book", "sv_organ": "Play the organ, quietly", "sv_lilies": "Smell the lilies", "sv_fupew": "Sit a minute"}}
	const HELLO := [["Mr. Merriweather", "Good DAY to you, sir! Come in out of the weather!"], ["Norb", "...Are you allowed to be this HAPPY?"], ["Mr. Merriweather", "Somebody ought to be. May I ask, is it for yourself?"], ["Norb", "I'm only LOOKING."], ["Mr. Merriweather", "Best way to visit. Folks mostly leave it till the last minute."],
		["Mr. Merriweather", "Stay all afternoon, if it suits you. There's butterscotch. There's a book to sign. Nobody will sell you anything."], ["Norb", "...I'm holding my hat. I don't know WHEN I did that."], ["Mr. Merriweather", "It's the carpet, sir. It has that effect."]]
	const TALK := [
		[["Norb", "Doesn't it make you SAD?"], ["Mr. Merriweather", "Every day, sir. And then somebody tells a story about their uncle and a canoe, and the whole room's laughing."], ["Norb", "What happened with the CANOE?"], ["Mr. Merriweather", "It wasn't his."]],
		[["Mr. Merriweather", "We've a gentleman who comes in to cry for us, when it's a small crowd."], ["Norb", "You PAY him?"], ["Mr. Merriweather", "We tried to stop. He kept coming."]],
		[["Norb", "Do people ever come BACK?"], ["Mr. Merriweather", "Only for their umbrellas."]],
		[["Mr. Merriweather", "People ask me what folks wish they'd done more of."], ["Norb", "What do they SAY?"], ["Mr. Merriweather", "Well, they're not in a position to, sir. But the families mostly say, \"called\"."], ["Norb", "..."], ["Norb", "I live with my mother. I'll go UPSTAIRS more."]],
		[["Norb", "I've got a theory about where we go."], ["Mr. Merriweather", "I'd like to hear it."], ["Norb", "...Really? People usually have to be SOMEWHERE."], ["Mr. Merriweather", "I've got till eight."]]]
	const LINES := ["I signed it. \"N. Plunkett. Just looking.\" The one above me says that too. It's in very old INK.", "There's a page where somebody only wrote, \"She'd have liked the sandwiches.\" I read it twice.", "I wrote, \"Nice carpet.\" It's TRUE. It's important to leave something true.", "Somebody's drawn a small dog. There isn't a name. There doesn't need to be.", "I signed for Steve, too. He'd want to have BEEN."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("rug", x + 5.5, z + 6.4, 0, {"w": 1.6, "d": 2.8, "c": "7a5a88"}, {"free": true})
		p.put("sv_organ", x + 6.2, z + 3.6, 0, {}, Services.u("sv_organ", "The organ"))
		p.put("sv_lilies", x + 0.7, z + 3.8, 0, {}, Services.u("sv_lilies", "Lilies"))
		p.put("sv_lilies", x + 4.3, z + 3.6, 0, {})
		p.put("sv_book", x + 8.4, z + 6.2, 0, {}, Services.u("sv_book", "The visitors' book"))
		p.put("pew", x + 2.2, z + 5.4, 180)
		p.put("pew", x + 2.2, z + 6.8, 180, {}, Services.u("sv_fupew", "A pew"))
		p.put("lamp", x + 9.5, z + 7.4)

	static func uses(s: Story, id: String) -> bool:
		match id:
			"sv_book":
				Services.add("fu_signed")
				Services.mull(s, "book", LINES)
			"sv_organ":
				Sound.play("chime", -10.0)
				Services.mull(s, "organ", ["I only pressed ONE. It went on longer than I'd planned.", "It's got a pedal marked \"SOFTER\". And one marked \"SOFTER STILL\". It's the kindest machine in town.", "I know the start of something. I don't know the rest. It sounded all right without it."])
			"sv_lilies": Services.mull(s, "lilies", ["They're real. They change them on Mondays. He says it's just nicer.", "They smell like somebody else's Sunday."])
			"sv_fupew": Services.mull(s, "fupew", ["I sat. Nobody wanted anything. I didn't have a single THEORY, for nearly a minute.", "A lot of people have sat right here. Everybody picks the end. So there's room for one more.", "There's a hymn book. It falls open at the same page. It's the one everybody KNOWS."])
			_: return false
		return true


# ================================================================ the tattoo parlor
class Ink_:
	const INFO := {"name": "Permanent Record", "sign": "PERMANENT RECORD", "wide": 7.6, "px": 0.34, "who": "Bernadette", "hours": [12, 24, "\"THINK ABOUT IT. NOW THINK ABOUT IT AT SIXTY.\""], "stands": [7.4, 4.0, 0],
		"wall": "3a3440", "trim": "c83a4a", "floor": "2e2a34", "floor_p": 5, "paint": "6a3a48", "paint_p": 8, "light": "ffd8d0", "glow": "ff90a0", "roof": "2a2830",
		"back": ["BZZ", 2, ["Bzzzz. \"Ow.\" Bzzzz. \"Ow.\" \"You asked for a big one, hon.\"", "There's a man in there getting his wife's name. He's asked how it's spelled. TWICE.", "It's a curtain and a door. That's two kinds of \"no\"."]],
		"shut": "Shut till noon. It's an evening sort of DECISION.", "poor": "$%d short, love. They only stick on if they're paid for.",
		"verbs": {"sv_flash": "Pick one that washes off", "sv_ttbook": "Look through the book", "sv_ttchair": "Look at the chair"}}
	const HELLO := [["Bernadette", "Hello, love. What are we having?"], ["Norb", "NOTHING. Nothing permanent. I've changed my mind about SOCKS twice this week."], ["Bernadette", "Very wise. My first husband's on my left arm. He's a rose now."], ["Norb", "You turned him into a ROSE?"], ["Bernadette", "He'd got the ears for it."],
		["Bernadette", "I've got some that wash off. Two dollars. It's how I start the nervous ones."], ["Norb", "I'm not nervous. I'm keeping my skin AVAILABLE."]]
	const TALK := [
		[["Norb", "What's the most popular one?"], ["Bernadette", "Hearts. Then names. Then roses, over the names."]],
		[["Bernadette", "Fella wanted a map of the town on his back."], ["Norb", "That's BRILLIANT."], ["Bernadette", "He gets lost and he has to find a mirror."]],
		[["Norb", "Did you ever spell one WRONG?"], ["Bernadette", "Once. \"NO REGERTS.\""], ["Norb", "What did he DO?"], ["Bernadette", "He went and changed his name to Regert. We still get a card."]],
		[["Bernadette", "I knit, in the slow hours. It's the same job. You just can't undo this one."], ["Norb", "My mother knits."], ["Bernadette", "I know, love. She's been in. ...No. I can't tell you which arm."]],
		[["Norb", "Does it HURT?"], ["Bernadette", "Only the first one. After that, you only notice what you paid."]]]
	## [which, what's on the button, what he says once it's on, how it goes with Mom]
	const PICS := [
		["eye", "An eye", "It's an eye. It's on my wrist. I've finally got somebody watching my BACK. If I hold it right.", [["Mom", "Norbert. What's that on your arm?"], ["Norb", "It SEES, Mother."], ["Mom", "Can it see your laundry?"], ["Norb", "...It's looking the other way."]]],
		["tender", "A chicken tender", "It's a chicken tender. It's life size. I've already tried to pick it UP.", [["Mom", "Oh, hon. Is that a banana?"], ["Norb", "It's a TENDER."], ["Mom", "It's very well done, sweetie."], ["Norb", "It's GOLDEN, Mother. It's not well done."]]],
		["saucer", "A flying saucer", "A saucer. On my left arm. They'll see it coming in to land. They'll know I'm a REGULAR.", [["Mom", "That's nice. Is it a hat?"], ["Norb", "It's a SAUCER."], ["Mom", "Well, it'd make a lovely hat."], ["Norb", "...I can't unsee that."]]],
		["cat", "A small cat", "It's a cat, sitting down. It didn't ask to be here. It's settled in ANYWAY.", [["Mom", "Oh! Who's THAT?"], ["Norb", "He hasn't got a name. He's only here till tomorrow."], ["Mom", "That's what you said about the last three, hon."]]],
		["mom", "\"MOM\", in a heart", "It says \"MOM\". It's got a heart round it. It was the only one left. It WASN'T. I'm just saying it was.", [["Mom", "Norbert. What does that say?"], ["Norb", "It's an ABBREVIATION."], ["Mom", "What's it short for?"], ["Norb", "...\"Mother.\""], ["Mom", "Come here, you."]]],
		["string", "Red string", "It goes around my whole arm. It's a piece of red string. I'm CONNECTED.", [["Mom", "Is that so you'll remember something?"], ["Norb", "It's so I'll remember EVERYTHING."], ["Mom", "Did you remember the milk?"], ["Norb", "It's a very LONG string, Mother."]]]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 7.4, z + 5.2, 0, {"w": 2.4, "c": "c83a4a", "till": 1, "wood": 1})
		p.put("sv_flash", x + 4.8, z + 3.12, 0, {}, Services.u("sv_flash", "The wall of pictures", "", 2.0).merged({"free": true}))
		p.put("sv_ttchair", x + 1.8, z + 5.4, 90, {}, Services.u("sv_ttchair", "The chair"))
		p.put("sv_ttbook", x + 9.2, z + 7.1, 180, {}, Services.u("sv_ttbook", "The big book"))

	static func wearing() -> int:
		return Services.num("tt_on") if Services.box().has("tt_on") and Services.num("tt_day") == Services.day() else -1

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"sv_flash":
				if wearing() >= 0:
					g.bark("I've got one ON. It's got to have the arm to itself. Tomorrow.")
					return true
				var l := []
				for i in PICS.size(): l.append(i)
				l.sort_custom(func(a: int, b: int) -> bool: return int(Services.sub("tt_had").has(PICS[a][0])) * 10 + a < int(Services.sub("tt_had").has(PICS[b][0])) * 10 + b)
				l = l.slice(0, 3) # three at a time, the ones he hasn't had first
				var i := await Shops.pick(g, ["Bernadette", "They come off in the bath, love. Two dollars. Which arm?"], l.map(func(k: int) -> String: return PICS[k][1] + ": $2"), "(Keep my arms the way they are)")
				if i < 0 or await Services.short(s, "tt", 2): return true
				await put_on(s, l[i])
			"sv_ttbook": Services.mull(s, "ttbook", ["Anchors. Four pages of anchors. We're six hundred miles from a SHIP.", "There's one that's just a barcode. I asked what it scans as. She said, \"Ham.\"", "\"CUSTOMERS, 1971 TO NOW.\" There's the Sheriff. There's... That's PRIVATE. I've shut it. It was a duckling."])
			"sv_ttchair": Services.mull(s, "ttchair", ["It's got armrests. They're very WORN. Those aren't from resting.", "There's a jar of lollipops next to it. For after. They're all for GROWN MEN."])
			_: return false
		return true

	static func put_on(s: Story, i: int) -> void:
		Services.box()["tt_on"] = i
		Services.box()["tt_day"] = Services.day()
		Services.box().erase("tt_mom")
		var new: bool = not Services.sub("tt_had").has(PICS[i][0])
		Services.sub("tt_had")[PICS[i][0]] = true
		var n: int = Services.sub("tt_had").size()
		Sound.play("item")
		if new and n == PICS.size(): G.points += 1
		if new: s.g.ui.toast("%s, on his arm" % PICS[i][1], "%d of %d. It comes off tomorrow.%s" % [n, PICS.size(), " A Good Boy Point, for not getting a real one." if n == PICS.size() else " Mom hasn't seen it yet."], Color("f09aa8"))
		s.g.bark(PICS[i][2])
		G.save()

	static func chat(s: Story, w: String) -> Array:
		if w != "Mom" or wearing() < 0 or Services.box().has("tt_mom") or G.hero != "Norb": return []
		return [["Show her my arm", func() -> void:
			Services.box()["tt_mom"] = true
			await s.g.talk(PICS[clampi(wearing(), 0, PICS.size() - 1)][3])]]

	static func test(s: Story, bad: Callable) -> void:
		for i in PICS.size():
			await put_on(s, i)
			var l := chat(s, "Mom")
			if l.size() != 1: bad.call("he can't show Mom his arm")
			else: await l[0][1].call()
			if not chat(s, "Mom").is_empty(): bad.call("he shows her the same one twice")
		if not Services.medal("sv_tattoos"): bad.call("six tattoos, and no medal")
		Services.add("day")
		if wearing() >= 0: bad.call("it doesn't wash off")


# ================================================================ used cars
class Cars:
	const INFO := {"name": "Runs Mostly", "sign": "RUNS MOSTLY", "wide": 3.7, "px": 0.3, "who": "Randy", "hours": [9, 21, "\"NO REASONABLE OFFER UNDERSTOOD.\""], "stands": [1.7, 7.4, 20], "yard": true, "size": [4, 5],
		"wall": "e8c870", "brick": 9, "trim": "c84a2a", "roof": "7a4a34", "windows": [[1, 5, 0, 1]], "doors": [[2, 5, 0, "sv_us_office", {"c": "c84a2a", "name": "The office", "says": ["That's his office. There's a phone in there. The cord just stops. I can see the END of it.", "\"MANAGER.\" He keeps going in to ask the manager. There's nobody in there. He comes out looking SAD."]}]],
		"verbs": {"sv_deal": "Hear about a car", "sv_car1": "Kick the tires", "sv_car2": "Look at the clean one", "sv_wavy": "Wave back"}}
	const HELLO := [["Randy", "There he is! There's the man! What's your name?"], ["Norb", "I'm not giving you that."], ["Randy", "Smart! I LIKE that! You look like a man who needs a car."], ["Norb", "I don't drive. I've seen who's in charge of the LIGHTS."],
		["Randy", "Ha! Listen, do me a favor. I say three things about every car, and one of them's... optimistic."], ["Norb", "You mean it's a LIE."], ["Randy", "I mean it's optimistic. If a fella in a robe can spot it, so will a customer. Two bucks every time you catch me."]]
	const TALK := [
		[["Norb", "What does \"runs mostly\" MEAN?"], ["Randy", "It means the parts that run are most of it."]],
		[["Randy", "I sold a car to a man last week, and he brought it back to thank me."], ["Norb", "He brought it BACK."], ["Randy", "To thank me. He was yelling it."]],
		[["Norb", "Have you got anything that isn't being TRACKED?"], ["Randy", "Friend, I've got three that can't even be found by their owners."]],
		[["Randy", "Let me go ask my manager."], ["Norb", "I didn't ask for anything."], ["Randy", "..."], ["Randy", "He says no."]],
		[["Norb", "What's your best car?"], ["Randy", "The one I came in on."], ["Norb", "Which is that?"], ["Randy", "The Number 9."]]]
	## Three things he says about a car, the lie first, and what gave it away.
	const PATTER := [
		["The brown one", "\"It's never been in the rain.\"", "\"It's had one owner.\"", "\"The radio works.\"", "There's a tide mark on the DOOR. There's a very small boat in the glove box."],
		["The long one", "\"It was a doctor's.\"", "\"You could sleep in it.\"", "\"It starts first time.\"", "It says \"HOT DOGS\" on the side. Under the paint. In very big letters."],
		["The green one", "\"Those are the original tires.\"", "\"It turns left.\"", "\"It's good on gas.\"", "They're four different SIZES. One of them's off a cart."],
		["The quiet one", "\"It's an electric.\"", "\"You won't hear it coming.\"", "\"It's cheap to run.\"", "It hasn't got an engine. It's only quiet because there's nothing in it to make a NOISE."],
		["The red one", "\"It's a convertible.\"", "\"The seats are leather.\"", "\"It's been in a parade.\"", "I can see SAW marks. Somebody made that decision themselves."],
		["The one with a hat on it", "\"That's a roof rack.\"", "\"It's got a full tank.\"", "\"A lady only drove it on Sundays.\"", "It's a SOMBRERO. It's been varnished on."],
		["The little one", "\"It seats five.\"", "\"It's easy to park.\"", "\"It comes with the mop.\"", "It seats two, if they've already met."],
		["The gray one", "\"It's just had an oil change.\"", "\"Everything on it is steel.\"", "\"It's done forty thousand miles.\"", "There's a bird living in the oil part. She's got EGGS. She's not been changed in weeks."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("car", x + 6.0, z + 4.4, 0, {"c": "4a7a5a"}, Services.u("sv_car1", "A car, for sale", "", 2.4))
		p.put("sv_price", x + 6.0, z + 7.2, 0, {"t": "$400\nOR WHAT\nYOU'VE GOT"}, {"free": true})
		p.put("car", x + 9.0, z + 4.4, 0, {"c": "a83a34"}, Services.u("sv_car2", "The clean one", "", 2.4))
		p.put("sv_price", x + 9.0, z + 7.2, 0, {"t": "DON'T\nTOUCH.\nWET"}, {"free": true})
		p.put("sv_bunting", x + 5.4, z + 1.2, 0, {}, {"free": true})
		p.put("sv_deal", x + 4.1, z + 7.3, 0, {}, Services.u("sv_deal", "Today's special"))
		p.put("tube_man", x + 0.6, z + 6.6, 0, {"c": "e84a7a"}, Services.u("sv_wavy", "A man made of air"))

	## The rest of the lot, when there's room for one: what nobody's bought.
	static func yard(p: Place, r: Rect2i) -> void:
		p.ground(r.position.x, r.position.y, r.size.x, r.size.y, Places.ROAD.lightened(0.06), 7)
		for q: Array in [[8.4, 3.0, 5, 3], [14.0, r.size.y - 4.6, 3, 0]]:
			var at := Vector3(r.position.x + q[0], 0, r.position.y + q[1])
			p.put("sv_unsold", at.x, at.z, 0, {"n": q[2], "from": q[3]}, {"free": true})
			for i: int in q[2]: p.block(at + Vector3(i * 3.0, 0, 0), Vector3(1.8, 1.4, 4.0))
		p.put("sv_bunting", r.position.x + 13.0, r.end.y - 7.8, 0, {}, {"free": true})
		p.put("sv_bunting", r.position.x + 18.2, r.end.y - 7.8, 0, {}, {"free": true})
		p.put("sv_price", r.position.x + 17.0, r.end.y - 1.8, 0, {"t": "NO\nREFUNDS.\nNO FUNDS"}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		match id:
			"sv_deal": await deal(s)
			"sv_car1": Services.mull(s, "car1", ["I kicked it. It said \"ow\". No, that was ME.", "I kicked it, and the horn went. Then the other horn went. It's got TWO.", "I didn't kick it this time. We just looked at each other. I think it was grateful."])
			"sv_car2": Services.mull(s, "car2", ["It's still wet. The paint. I've got a red ELBOW.", "It's the cleanest car I've ever seen. There's no dust, no mud, no steering wheel."])
			"sv_wavy": Services.mull(s, "wavy", ["I waved. He waved. I waved. We could do this all DAY. He HAS to.", "He bowed. I bowed. He fell over. I didn't go that FAR.", "He's the only salesman here who's admitted he's full of air."])
			_: return false
		return true

	static func deal(s: Story) -> void:
		var g := s.g
		if not g.place.folk.has("Randy"):
			g.bark("\"TODAY'S SPECIAL: ASK RANDY.\" There's no Randy. So nothing's special. That's a sad SIGN.")
			return
		if Services.box().has("us_on") and Services.num("us_on") == Services.day():
			await g.talk([["Randy", "One a day, friend. I've got to think of three more things."]])
			return
		var q: Array = PATTER[Services.num("us_n") % PATTER.size()]
		var l := [1, 2, 3]
		l.shuffle()
		await g.talk([["Randy", "%s, over there. Beautiful. %s %s %s" % [q[0], q[l[0]], q[l[1]], q[l[2]]]]])
		s.right = l.find(1) # for the robot
		var i := await Shops.pick(g, ["Norb", "One of those is a LIE. My HAT knows."], l.map(func(k: int) -> String: return q[k]), "(I'll think about it)")
		if i < 0: return
		Services.box()["us_on"] = Services.day()
		Services.add("us_n")
		if l[i] == 1:
			Services.add("us_right")
			await g.talk([["Norb", q[4]], ["Randy", "...You're GOOD. Here. And leave the bird out of it." if "bird" in q[4] else "...You're GOOD. Here. Two bucks. We never spoke."]])
			Purse.earn(g, 2, "For catching Randy being optimistic.")
		else:
			Sound.play("bonk", -8.0)
			await g.talk([["Randy", "HA! No sir! That one's true! I'm as surprised as you are!"], ["Norb", "Then it was %s" % q[1]], ["Randy", "Couldn't say, friend. Come back tomorrow."]])
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for i in PATTER.size():
			Services.box()["us_on"] = Services.day() - 1
			var had := Services.num("us_n")
			await deal(s)
			if Services.num("us_n") != had + 1: bad.call("Randy's run out")


# ================================================================ the car wash
class Wash:
	const INFO := {"name": "Suds", "sign": "SUDS", "wide": 3.0, "px": 0.44, "who": "Dunk", "hours": [7, 22, "\"IF IT ROLLS, WE'LL WASH IT.\""], "stands": [4.4, 7.4, 0], "hours_at": 5.1, "yard": true, "size": [10, 5],
		"wall": "7ac8d0", "brick": 9, "trim": "2a6a9a", "roof": "e8f0f0", "glow": "c0f0ff", "doors": [[1, 5, 0, "sv_cwin", {"style": "shutter", "wide": 2, "c": "3a8ab0", "t": "IN", "says": ["It's dark in there, and it's DRIPPING. It's the only cave with a price list.", "It uses four hundred gallons a car. The town's water bill hasn't gone up ONCE. I've read the minutes."]}], [7, 5, 0, "sv_cwout", {"style": "shutter", "wide": 2, "c": "3a8ab0", "t": "OUT", "says": ["\"OUT.\" I've seen cars come out. I've never seen the same car go IN. I'd need to be here all day. I might be.", "There's steam coming from under it. It smells of lemons that have never met a lemon."]}]],
		"verbs": {"sv_onfoot": "Go through it, on foot: $1", "sv_vac": "Look at the vacuum", "sv_pines": "Smell the paper trees"}}
	const HELLO := [["Dunk", "Pull forward. Little more. Little more. Stop. ...Where's your car?"], ["Norb", "I haven't GOT one."], ["Dunk", "Huh. You came in real straight."], ["Norb", "Can people go through it?"], ["Dunk", "Sign says, \"If it rolls.\""], ["Norb", "I can ROLL."], ["Dunk", "...A dollar. Keep your arms in. Don't tell the brushes you're ticklish."]]
	const TALK := [
		[["Dunk", "Folks think it's the soap. It's not the soap. It's the waiting."], ["Norb", "That's what they say about BRISKET."]],
		[["Norb", "What's the strangest thing you ever washed?"], ["Dunk", "A cow. She was on a trailer. She came out, looked at me, and got back in line."]],
		[["Dunk", "It's half price when it rains."], ["Norb", "Does anybody COME when it rains?"], ["Dunk", "One guy. We don't talk about it. I think it's how he copes."]],
		[["Norb", "Where does all the WATER go?"], ["Dunk", "Down that drain."], ["Norb", "And where does THAT go?"], ["Dunk", "Man, I just do the waving."]],
		[["Dunk", "I had a guy lose his hubcaps, his mirror and his temper in there."], ["Norb", "Did you find them?"], ["Dunk", "Two out of three. He came back for it Monday."]]]
	const TRIPS := [
		["Something large and soft has just asked me how I'm doing.", "Warm wind. From EVERY side. It's like being whispered at by a barn.", "The hat's fluffed up. It's twice the size. I look like a DANDELION."],
		["The blue foam's first. Then the pink foam. They don't mix. There's a HISTORY there.", "The big brush went right past me. We nodded.", "I got the wax. I've got a SHINE on me. A bird's just looked at itself in my elbow."],
		["There's a light in here that says \"NEUTRAL\". I've never BEEN neutral.", "It's very loud, and nobody needs anything from me. It's the best meeting I've ever been to.", "I squeak now. When I turn. I'm a very clean SECRET."],
		["I kept my eyes open this time. There's a door halfway. It's marked \"PUMP\". It's just a pump. I'm nearly disappointed.", "The dryer took my hat off, dried under it, and put it BACK.", "I smell like a lemon's idea of a lemon. I'll take it."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sv_onfoot", x + 3.7, z + 6.0, 0, {}, Services.u("sv_onfoot", "The price list"))
		p.put("sv_vac", x + 9.6, z + 7.0, 0, {}, Services.u("sv_vac", "A vacuum"))
		p.put("sv_pines", x + 6.5, z + 5.7, 0, {}, Services.u("sv_pines", "Paper trees"))

	static func yard(p: Place, r: Rect2i) -> void:
		p.ground(r.position.x, r.end.y - 10, r.size.x, 10, Places.ROAD.lightened(0.1), 7)
		p.put("sv_unsold", r.position.x + 3.0, r.position.y + 4.6, 0, {"n": 1, "from": 6}, {"free": true}) # it's been waiting to go in for some time
		p.block(Vector3(r.position.x + 3.0, 0, r.position.y + 4.6), Vector3(1.8, 1.4, 4.0))

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"sv_onfoot":
				if not g.place.folk.has("Dunk"):
					g.bark("\"WASH, WAX, WONDER.\" There's nobody here to wave me in. I'm not going in there UNWAVED.")
					return true
				if await Shops.pick(g, ["Norb", "\"WASH: $1. WAX: $1. WONDER WHY YOU BOTHER: FREE.\" (He's got $%d.)" % Purse.cash()], ["Go through it: $1"], "(Stay dusty)") < 0: return true
				if not Purse.spend(1):
					await g.talk([["Dunk", "Costs a dollar, man. The brushes have a union."]])
					return true
				var q: Array = TRIPS[(Services.add("cw_n") - 1) % TRIPS.size()]
				g.lock()
				await g.ui.fade(1.0, 0.5)
				Sound.play("fizz", -6.0)
				await g.say("Norb", q[0])
				await g.say("Norb", q[1])
				g.hush()
				var c: Vector2i = g.place.get_meta("services").cw
				g.norb.position = Vector3(c.x + 8.0, 0, c.y + 6.0)
				await g.ui.fade(0.0, 0.6)
				g.loose()
				g.bark(q[2])
				G.save()
			"sv_vac": Services.mull(s, "vac", ["It takes quarters. It's taken a sock, a mitten, and somebody's HOMEWORK. I can see it in the window.", "\"DO NOT PUT NEAR FACE.\" So somebody HAS."])
			"sv_pines": Services.mull(s, "pines", ["They're trees. They're made of trees. They smell like DIFFERENT trees.", "\"NEW CAR\" smell. \"OLD CAR\" smell. \"SOMEBODY ELSE'S CAR.\" That one's behind the COUNTER."])
			_: return false
		return true
