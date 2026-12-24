extends RefCounted
class_name Odd
## Things that shouldn't be there, for the sandbox (sandbox.gd). How many there are of a morning is up to the strange slider.
## They're gone the next day, whatever he did about them, and nobody else mentions it.

## [id, what it's called, what it's made of: [prop, across, along, turn, options], what he says when he sees it,
## three things he could do: [the words, what happens, what it does], how the Post puts it].
## What it does: "fizz" or "nerve", up or down, "points", "find:x", "like" or "cross" (somebody saw), "" for nothing.
const LIST := [
	["bath", "A bathtub", [["tub", 0, 0, 0, {}]], ["It's a bathtub. In the street. It's FULL.", "It's warm. It's been run. For somebody."],
		[["Get in", ["It's exactly the right temperature. It's MY temperature.", "Somebody knows my temperature."], "nerve"], ["Pull the plug", ["It's gone down. All of it. There isn't a pipe. Where's it GOING?", "Somebody two streets away just said \"OI\"."], "cross"], ["Leave a towel", ["I've put a towel out. It's only polite.", "It's folded. I didn't fold it."], "like"]], "BATH FOUND, BATHER SOUGHT"],
	["gnomes", "Seven gnomes, in a ring", [["gnome", 0.9, 0, 270, {}], ["gnome", 0.56, 0.7, 220, {}], ["gnome", -0.2, 0.88, 170, {}], ["gnome", -0.81, 0.39, 115, {}], ["gnome", -0.81, -0.39, 65, {}], ["gnome", -0.2, -0.88, 10, {}], ["gnome", 0.56, -0.7, 140, {}]], ["Seven gnomes. In a ring. Six of them are looking in.", "The seventh one's looking at ME."],
		[["Stand in the middle", ["I'm in the middle. It's very quiet.", "I think I've been voted in."], "nerve"], ["Turn him round", ["There. Now he's looking in, like the others.", "...Now THAT one's looking at me."], "nerve-"], ["Read them the minutes", ["\"Item one. Me.\" They let me finish. Nobody's EVER let me finish."], "points"]], "GNOMES REACH AGREEMENT"],
	["door", "A door", [["dreamdoor", 0, 0, 0, {}]], ["It's a door. There's no house. There's just the DOOR.", "There's light coming under it."],
		[["Knock", ["Somebody knocked BACK.", "I said, \"Who is it?\" They said, \"Who is IT?\" We've left it there."], "nerve-"], ["Go through it", ["I'm on the other side. It's the same.", "It's the same, but I've got a dollar's worth more of a feeling about it."], "nerve"], ["Slide a pamphlet under", ["It's gone. It went in with a sort of a TUG.", "It's come back. They've corrected the spelling."], "find:manual"]], "DOOR \"NOT ONE OF OURS,\" SAY HOUSES"],
	["cones", "Nine cones, in a spiral", [["bp_cone", 0, 0, 0, {}], ["bp_cone", 0.5, 0.1, 0, {}], ["bp_cone", 0.5, 0.7, 0, {}], ["bp_cone", -0.2, 0.95, 0, {}], ["bp_cone", -0.95, 0.6, 0, {}], ["bp_cone", -1.2, -0.2, 0, {}], ["bp_cone", -0.8, -1.0, 0, {}], ["bp_cone", 0.1, -1.4, 0, {}], ["bp_cone", 1.1, -1.2, 0, {}]], ["Nine cones. In a spiral. That's not roadwork. That's ART. Or it's a landing."],
		[["Walk the spiral", ["Round. And round. And I'm in the middle.", "I've arrived. I don't know where. But I've ARRIVED."], "nerve"], ["Move one an inch", ["There was a noise. A long way up. It was a sort of \"tut\"."], "nerve-"], ["Add my hat", ["Ten. It looks finished. It hummed.", "I've taken my hat back. It's a bit warmer than it was."], "fizz"]], "CONES \"NOT US,\" SAYS COUNTY"],
	["throne", "A toilet, with a view", [["toilet", 0, 0, 0, {}]], ["A toilet. Outdoors. Facing west.", "I'm not saying it's art. I'm saying it's got the best view in TOWN."],
		[["Sit. Lid down. Just to sit.", ["I can see why. I can see for MILES. I can see why, for miles."], "nerve"], ["Flush it", ["The streetlight went off. The streetlight came back ON.", "I'm not touching that again. I've got one more in me. No."], "cross"], ["Leave a magazine", ["For whoever comes after. We've all got to look after each other out here."], "points"]], "\"BEST SEAT IN COUNTY\" DRAWS CROWD OF ONE"],
	["tv", "A TV, and a lawn chair", [["tv", 0, 0, 0, {}], ["lawnchair", 0.1, 1.5, 180, {}]], ["It's a TV. It isn't plugged in. It's ON.", "It's the back of somebody's head. He's watching TV. In a street. In a HAT."],
		[["Wave", ["He waved. He waved FIRST."], "nerve-"], ["Change the channel", ["Weather. It says it'll be exactly like this.", "It was RIGHT."], "nerve"], ["Sit down and watch", ["It's a good episode. I don't do much. But I've got something. I've got PRESENCE."], "fizz"]], "LOCAL MAN ENJOYS SHOW ABOUT LOCAL MAN"],
	["chairs", "Six chairs, and a better chair", [["chair", 0.0, -1.2, 0, {}], ["chair", 1.0, -0.5, 300, {}], ["chair", 1.0, 0.6, 240, {}], ["chair", -1.0, 0.6, 120, {}], ["chair", -1.0, -0.5, 60, {}], ["armchair", 0.0, 1.3, 180, {}]], ["Six chairs. In a circle. And one good one. It's a meeting.", "I wasn't INVITED to a meeting."],
		[["Take the good chair", ["\"Thank you all for coming.\"", "Nobody argued. It's the best meeting I've ever had."], "points"], ["Take a bad chair", ["I sat at the back. I listened. I learned a lot. I'm not going to say what."], "like"], ["Move one chair out", ["Now somebody hasn't got a chair.", "Two streets away, a man just sat down on nothing. I HEARD it."], "cross"]], "MEETING HELD. NO MINUTES TAKEN."],
	["slab", "A tall black slab", [["monolith", 0, 0, 0, {}]], ["It's black. It's smooth. It's one by four by nine. I haven't got my ruler. I just KNOW."],
		[["Touch it", ["It's cold. It's... I understand something. I understand... FORKS.", "It's gone. I had it. It was about forks."], "nerve"], ["Throw a bone at it", ["I haven't got a bone. I've thrown a spork. It went up. It came down.", "Something's CHANGED. I think it's the spork."], "find:spork"], ["Ask it who sent it", ["Nothing. It's either very wise, or it's a fridge."], "nerve-"]], "SLAB ARRIVES, SAYS NOTHING, LEAVES"],
	["mail", "Four mailboxes", [["mailbox", -0.9, 0, 0, {}], ["mailbox", -0.3, 0, 0, {}], ["mailbox", 0.3, 0, 0, {}], ["mailbox", 0.9, 0, 0, {}]], ["Four mailboxes. There's no houses. They've all got the same name on them.", "It's MY name."],
		[["Open the first one", ["It's a letter. \"Open the third one.\""], "find:receipt"], ["Open the third one", ["It's a letter. \"You didn't open the first one, did you?\"", "I'm going to go home and stand in the hall."], "nerve-"], ["Post myself a letter", ["\"Dear Norb. Keep going. Yours, Norb.\"", "I'll be so pleased. I never get anything NICE."], "points"]], "MAN RECEIVES MAIL"],
	["game", "An arcade cabinet, with a coin in it", [["arcade", 0, 0, 0, {}]], ["It says \"CONTINUE?\" There's a coin already in. It's counting down from nine.", "It's still on nine. It's WAITING."],
		[["Continue", ["I'm somebody called \"BOB\". I've got one life left, and I'm on a boat.", "I got him to land. He got OFF. I don't think it was a game."], "nerve"], ["Let it run out", ["Eight. Seven. ...It's gone back to nine. It believes in me."], "nerve-"], ["Take the coin", ["It's a token. It says \"GOOD FOR ONE\". One WHAT?"], "find:token"]], "HIGH SCORE SET BY \"BOB\""],
	["bigone", "A very large gnome", [["biggnome", 0, 0, 0, {}]], ["That's the one the others TALK about."],
		[["Bow", ["He didn't move. But he didn't move on PURPOSE."], "nerve"], ["Ask for a job", ["I've told him my strengths. I've told him my weaknesses. It's a longer list.", "He'll let me know."], "points"], ["Look behind him", ["There's a smaller door. There's a light on. Somebody's making TOAST."], "find:cheese"]], "GNOME \"BIGGER THAN USUAL\""],
	["piano", "A piano", [["piano", 0, 0, 0, {}]], ["It's a piano. In the open. It's playing one note. There's nobody AT it."],
		[["Play the next note", ["It played the one after that.", "We did a whole song. I've never BEEN in a band."], "nerve"], ["Close the lid", ["It's stopped. ...It's playing it QUIETER."], "nerve-"], ["Sing along", ["It's one note. I found it. I held it. Three dogs came."], "like"]], "PIANO PLAYS TO SMALL HOUSE"],
	["lamp", "A lamp", [["lamp", 0, 0, 0, {}], ["rug", 0, 0.2, 0, {}]], ["It's a standing lamp. It's standing. It's on. The cord goes into the GROUND."],
		[["Switch it off", ["It got dark. Everywhere. For about a second.", "I've put it back on. I'm not having that on my CONSCIENCE."], "nerve-"], ["Read under it", ["It's good light. I got through two pages. I felt like somebody's grandfather."], "nerve"], ["Follow the cord", ["It goes down. And it goes down. There's a tag on it. \"PLEASE LEAVE ON. P.S. THANK YOU.\""], "points"]], "LAMP \"DOING WELL\""],
	["spoon", "An enormous spoon", [["bigspoon", 0, 0, 0, {}]], ["It's a spoon. It's nine feet long. So there's a BOWL.", "There's a bowl, and I'm not in it. YET."],
		[["Try to lift it", ["I can't. I've hurt something. I've hurt something I didn't know I had."], "nerve-"], ["Look at my face in it", ["I'm upside down. I'm enormous. I look GOOD."], "nerve"], ["Salt it", ["If somebody's coming back for it, I want them to have a nice time."], "like"]], "SPOON FOUND. SOUP FEARED."],
	["washer", "A washing machine, going round", [["washer", 0, 0, 0, {}]], ["It's a washing machine. It's on SPIN. It isn't plugged in to anything except PURPOSE."],
		[["Wait for it to finish", ["Click. It's done. It's a sock. It's a left sock.", "It's one of MINE. It's from 2009. I've missed you."], "find:sock"], ["Add a sock", ["It's changed its tune. It's happier. It wanted company."], "nerve"], ["Press PAUSE", ["The birds stopped. The BIRDS stopped.", "I've pressed it again. We won't mention it."], "nerve-"]], "FREAK SPIN CYCLE HITS TOWN"],
	["pigeons", "Nine pigeons, in rows", [["pigeon", -0.7, -0.7, 0, {}], ["pigeon", 0.0, -0.7, 0, {}], ["pigeon", 0.7, -0.7, 0, {}], ["pigeon", -0.7, 0.0, 0, {}], ["pigeon", 0.0, 0.0, 0, {}], ["pigeon", 0.7, 0.0, 0, {}], ["pigeon", -0.7, 0.7, 0, {}], ["pigeon", 0.0, 0.7, 0, {}], ["pigeon", 0.7, 0.7, 0, {}]], ["Three rows of three. All facing the same way. That's not a flock. That's a FORMATION."],
		[["Stand at the front", ["They're waiting for me to say something.", "I said, \"At ease.\" They sat DOWN."], "points"], ["Join the back row", ["I'm in. I'm facing the way we face. I've never known what I'm doing, and been so SURE."], "nerve"], ["Drop a tender", ["All nine of them. At once. Not a crumb.", "They've gone back to their places. They're ONE of us."], "like"]], "PIGEONS PASS INSPECTION"],
	["hat", "A hat, under a light", [["hatstand", 0, 0, 0, {}]], ["It's a hat. It's on a little pillow. There's a light on it, from NOWHERE.", "It's a trap. It's a trap, and it's BEAUTIFUL."],
		[["Try it on", ["It fits. It's got a voice in it. It says, \"No, no. The other way round.\"", "...It was right."], "nerve"], ["Walk away", ["I did it. I walked away from a HAT.", "I want it written down that I was CRYING."], "points"], ["Introduce it to my hat", ["They're talking. I'm going to give them a minute."], "like"]], "HAT \"JUST LOOKING\""],
	["desk", "A school desk", [["schooldesk", 0, 0, 0, {}]], ["It's a school desk. There's a test on it. It's got my name on. It's got a pencil. It's got a CLOCK."],
		[["Take the test", ["Question one. \"Why?\"", "I put \"Because.\" I got a TICK."], "points"], ["Hide under it", ["It's how we were taught. It works on everything. It works on MONDAYS."], "nerve"], ["Look at the answers", ["Question one: \"You know.\" Question two: \"You KNOW.\"", "I do. I do know."], "nerve-"]], "TEST RESULTS: ONE PASS"],
	["box", "A beige box", [["beigebox", 0, 0, 0, {}]], ["It's beige. It's a box. I keep looking at it, and then I'm looking at something else."],
		[["Open it", ["It's got a smaller box in it. That's got a note in it. \"KINDLY CLOSE THE BOX.\""], "find:memo"], ["Sit on it", ["Nobody's looked at me for ten minutes. Two people walked round me. It's WONDERFUL."], "nerve"], ["Label it", ["I've written \"BOX\" on it. That's one less thing they've got on us."], "points"]], "NOTHING TO REPORT"],
	["case", "A suitcase, humming", [["suitcase", 0, 0, 0, {}]], ["It's a suitcase. It's got stickers from everywhere. Paris. Rome. \"INSIDE\".", "It's humming. It's the song I had stuck in my HEAD."],
		[["Open it a crack", ["It's vacations. It's just... it's a beach. There's a tiny umbrella.", "I've closed it. I've got sand in my beard."], "nerve"], ["Carry it to the bus stop", ["It said, \"Thank you.\" It got on the BUS."], "like"], ["Hum back", ["It stopped. It's thinking. It's come back in, on the HARMONY."], "fizz"]], "SUITCASE BACK FROM VACATION"],
	["tuba", "A tuba", [["tuba", 0, 0, 0, {}]], ["It's a tuba. It's pointing at the library.", "It's got rain in it. It hasn't RAINED."],
		[["Blow it", ["It went \"BWOMP\". Somebody's window went \"TWEEN\".", "It's a duet. It's a duet for tuba and glass."], "cross"], ["Tip the rain out", ["It's kept going for a minute and a half. There was a fish.", "He's in the pond now. He's called Oompah."], "like"], ["Look down it", ["There's a light at the other end. It's quite far. It's further than the TUBA."], "nerve-"]], "TUBA \"JUST PASSING THROUGH\""],
	["snowman", "A snowman", [["snowman", 0, 0, 0, {}]], ["It's sixty degrees. He isn't even DAMP.", "He's looking at me like I'M the one who's early."],
		[["Lend him my hat", ["He suits it. He suits it more than I do.", "I've had to ask for it back. It got AWKWARD."], "like"], ["Ask what he knows", ["He knows what's coming. He's DRESSED for it.", "I'm going home to find a sweater."], "nerve-"], ["Shake his hand", ["It's a stick. It's a firm stick. You can tell a lot from a stick."], "nerve"]], "SNOWMAN \"EARLY FOR ONCE\""],
	["madebed", "A bed, made", [["bed", 0, 0, 0, {}]], ["It's a bed. It's been MADE. The corner's turned down.", "There's a mint. There's a mint on the pillow."],
		[["Get in, just to check", ["It's the good side. It's got a good side, and I'm ON it.", "I've been asleep. It's only a minute. It was the best minute of my LIFE."], "fizz"], ["Eat the mint", ["It's a mint. It's just a mint. I checked by EATING it.", "It's a very GOOD mint."], "nerve"], ["Check underneath", ["There's a smaller bed. It isn't made. It's got crumbs in."], "find:cookie"]], "BED FOUND MADE. MOTHERS INSPIRED."],
	["hotline", "A red phone, ringing", [["redphone", 0, 0, 0, {}]], ["It's a red phone. It's RINGING. It isn't joined to anything.", "Nobody calls me. It can't be for me. It's for ME."],
		[["Pick it up", ["\"Is that you?\" I said, \"Who's asking?\" They said, \"Good. GOOD.\" They've hung up."], "nerve-"], ["Let it ring", ["Fourteen. Fifteen. It's stopped.", "It's sent me a TEXT. It hasn't got a screen."], "points"], ["Order a pizza", ["They said forty minutes. They didn't ask WHERE.", "It's here. It's half mushroom. I ONLY like half."], "fizz"]], "PHONE RINGS. MAN ANSWERS. PHONE SURPRISED."],
	["cold", "A fridge, with a note on", [["fridge", 0, 0, 0, {}]], ["It's a fridge. It's got a note on it. \"WHOEVER IS EATING MY YOGURT: I KNOW.\"", "I haven't. I've never. I don't even LIKE yogurt."],
		[["Look inside", ["There's one yogurt. It's got a name on. It's Norbert.", "It's not me. There's got to be another ONE."], "nerve-"], ["Write a note back", ["\"DEAR SIR. IT WASN'T ME. YOURS, NORBERT.\"", "I've read it again. It doesn't HELP."], "points"], ["Take a magnet", ["It's a pineapple. No. It's holding the note up. It's holding EVERYTHING up. I've left it, and taken the other one."], "find:magnet"]], "YOGURT THEFT: NEW NOTE"],
	["drums", "A drum kit", [["drumkit", 0, 0, 0, {}]], ["It's a drum kit. The sticks are still warm.", "Something was mid-SOLO."],
		[["Finish the solo", ["I've finished it. I finished it, and then I couldn't STOP finishing it.", "A dog's joined in. We're called Maple Street. We've split up."], "nerve"], ["One tap. Very quiet", ["Tss.", "That's jazz. I've done JAZZ."], "like"], ["Go \"ba dum tss\"", ["There wasn't a joke. I did it anyway. Two people LAUGHED."], "points"]], "DRUM SOLO \"STILL GOING\""],
	["oneleft", "A vending machine, with one thing in it", [["vending", 0, 0, 0, {}]], ["It's a vending machine. There's one thing in it. It's at B4.", "It costs a \"PROMISE\". There's no slot for a promise."],
		[["Promise", ["I promised. I didn't say what. It didn't ASK.", "It's dropped. It's a spoon. I'll keep it. The promise, too."], "find:spoon"], ["Press every other button", ["A7's a sigh. C2's a little cough. D9's somebody humming.", "It's got a whole OFFICE in there."], "nerve-"], ["Give it a hug", ["It's warm. It's got a hum. It's the right width.", "It gave me a nickel. I didn't put one IN."], "find:nickel"]], "MACHINE SELLS OUT OF ONE THING"],
	["music", "A jukebox, playing", [["jukebox", 0, 0, 0, {}]], ["It's a jukebox. It's playing my birthday. It isn't a SONG. It's a RECORDING.", "I'm six. I'm explaining the candles to everybody."],
		[["Listen to all of it", ["I was right about the candles.", "Mom said, \"That's lovely, sweetie.\" She said it eleven TIMES. ...I'm going to have to go and see her."], "nerve"], ["Pick another one", ["B12. It's tomorrow. It's mostly me saying \"huh\"."], "nerve-"], ["Dance", ["I've got one move. It's the elbows.", "It's still a good move. People have got their PHONES out."], "like"]], "JUKEBOX KNOWS ALL THE WORDS"],
	["speech", "A podium, and nobody at it", [["podium", 0, 0, 0, {}]], ["It's a podium. There's a mic. It's ON. Somebody's left it on.", "There's a card. It says \"SAY THE THING\"."],
		[["Say the thing", ["I said the thing. All of it. Even the bit about the ducks.", "One person clapped. It was slow. But it was CLAPPING."], "points"], ["Tap the mic", ["I said, \"Is this...\" It said \"YES\". I hadn't FINISHED."], "nerve-"], ["Thank my mother", ["I only thanked my mother. It took eight minutes.", "There's not a dry eye in the street. It's mostly MINE."], "nerve"]], "SPEECH RUNS LONG, SAY BIRDS"],
	["wavy", "A wavy man", [["tube_man", 0, 0, 0, {}]], ["He's waving. There's no wind. There's no FAN.", "He's not waving at everybody. He's waving at SOMEBODY."],
		[["Wave back", ["He's waving more. I'm waving more. We can't STOP.", "I've had to walk off backwards. I think I've got a pen pal."], "nerve"], ["Do what he's doing", ["It's not a dance. It's not a dance! It's DIRECTIONS.", "I've ended up facing the diner. He's got a point."], "fizz"], ["Look who's behind me", ["There's nobody behind me. That's what they WANT me to see."], "nerve-"]], "WAVY MAN \"SEEMS NICE\""],
	["copies", "A photocopier, going", [["copier", 0, 0, 0, {}]], ["It's a photocopier. It's copying something. It's done four hundred.", "It's a hat. It's MY hat. It's the top of my hat, from ABOVE."],
		[["Take one", ["It's good. It's flattering. I look like an eclipse."], "find:photo"], ["Copy my face", ["It's come out smiling. I wasn't SMILING."], "nerve-"], ["Hand them out", ["I've given one to everybody. I've signed a few.", "They're asking what it's for. It's for AWARENESS."], "like"]], "FOUR HUNDRED HATS, NO HEADS"],
	["stops", "Three stop signs", [["stop", -1.0, 0, 0, {}], ["stop", 0, 0, 0, {}], ["stop", 1.0, 0, 0, {}]], ["Stop. Stop. STOP.", "Once is a sign. Three times is a CONVERSATION."],
		[["Stop", ["I've stopped. It's nice. There's a bird I'd never have noticed.", "I'd been going since 1998."], "nerve"], ["Say \"or what\"", ["There's a fourth one now. It's behind me."], "nerve-"], ["Write \"please\" on one", ["That's all it needed. It's a different street. It's got MANNERS."], "like"]], "TRAFFIC STOPS, STOPS, STOPS"],
	["fortwo", "A table, laid for two", [["table", 0, 0, 0, {}], ["chair", 0, -1.1, 0, {}], ["chair", 0, 1.1, 180, {}]], ["It's a table. It's laid. It's for two. There's a card, and it says \"RESERVED\".", "It's either very romantic, or it's an AMBUSH."],
		[["Sit down", ["Nobody came. But I had a nice time. I talked mostly about swords.", "I've left a tip. I've left it to MYSELF."], "nerve"], ["Move the forks round", ["Fork on the right. Now it's a table for nobody. Now they'll have to REBOOK."], "cross"], ["Ask who it's for", ["\"It's for whoever sits down,\" somebody said. I didn't see who.", "That's the nicest trap I've ever BEEN in."], "points"]], "TABLE FOR TWO TAKEN BY ONE"],
	["trophy", "A trophy case, with my name on", [["trophycase", 0, 0, 0, {}]], ["It's a trophy case. They're all mine. \"NORBERT PLUNKETT, SECOND PLACE.\" All of them.", "I've never ENTERED anything. Who's been coming FIRST?"],
		[["Polish them", ["They've come up lovely. You can read who was first.", "It's Norbert Plunkett."], "nerve-"], ["Take a bow", ["I took it. I've been owed that. I've been owed that since the SPELLING BEE."], "points"], ["Take a piece home", ["It came off in my hand. It's an arm. It's waving."], "find:trophyarm"]], "MAN COMES SECOND, TWELVE TIMES"],
	["toast", "An enormous toaster", [["bigtoaster", 0, 0, 0, {}]], ["It's a toaster. It's taller than Mom. It's DOWN. It's been put down.", "So something's in there. Something's BROWNING."],
		[["Wait for it", ["It's popped. It went over the roof. It's landed two streets away.", "Somebody's shouted \"THANK YOU\"."], "like"], ["Turn it to six", ["Six is too many. Everybody knows it goes to six. Nobody's ever SEEN six.", "I could smell the future. It was a bit burnt."], "nerve-"], ["Warm my hands", ["It's nice. It's like a fire, but with a CRUST."], "nerve"]], "TOAST LANDS. BUTTER SOUGHT."],
	["row", "Four lawn chairs, facing a wall", [["lawnchair", -1.5, 0, 180, {}], ["lawnchair", -0.5, 0, 180, {}], ["lawnchair", 0.5, 0, 180, {}], ["lawnchair", 1.5, 0, 180, {}]], ["Four lawn chairs. In a row. They're watching something.", "There's nothing there. They're WATCHING it, though."],
		[["Sit and watch", ["It's slow to start. But there's a bit in the middle that got me.", "I'm not going to say what happens. I don't want to SPOIL it."], "nerve"], ["Ask who's winning", ["There was a \"shhh\". There were four \"shhh\"s."], "nerve-"], ["Bring snacks round", ["I've put a tender on each arm. When I looked again, they'd GONE.", "They've left a tip. It's a button."], "find:button"]], "NOTHING SHOWN TO FULL HOUSE"],
]
## Room for something: x, z. All in town, all out of doors, and none of them behind a roof.
const SPOTS := [[26.9, 60.8], [30.0, 41.0], [90.0, 37.4], [20.0, 68.0], [12.5, 48.2], [72.0, 41.0], [45.0, 68.0], [100.5, 37.0], [88.5, 41.2], [3.6, 39.0], [64.0, 67.6], [89.5, 48.0], [47.0, 57.0], [105.0, 41.0], [75.0, 68.0], [49.0, 41.2], [100.0, 63.4], [34.0, 64.4], [36.0, 47.4], [40.0, 40.6]]


static func find(id: String) -> Array:
	for q: Array in LIST:
		if q[0] == id: return q
	return []


static var _out := {} # id -> the pieces of it


static func clear(p: Place) -> void:
	for id: String in _out:
		if p.things.has(id): p.remove(id)
		for n: Variant in _out[id]:
			if is_instance_valid(n) and not n.is_queued_for_deletion(): n.queue_free()
	_out.clear()


## The ones he's asked to stay. They're where they were, for good.
static func settle(p: Place, stay: Array) -> void:
	for i in stay.size():
		var it := find(str(stay[i][0]))
		var id := "sb_stay%d" % i
		var at := Vector3(stay[i][1], 0, stay[i][2])
		if it.is_empty() or p.things.has(id) or p.things.keys().any(func(k: String) -> bool: return k.begins_with("sb_odd") and p.things[k].at.distance_to(at) < 0.5): continue
		var first := true
		for q: Array in it[2]:
			p.put(q[0], at.x + q[1], at.z + q[2], q[3], q[4].duplicate(), Places.u(id, it[1], "", {"reach": 2.3, "free": true}) if first else {"free": true})
			first = false


## Puts the day's things out. Somewhere clear, and never on top of anything.
static func furnish(p: Place, today: Array) -> void:
	for i in today.size():
		var it := find(str(today[i][0]))
		var id := "sb_odd%d" % i
		if it.is_empty() or p.things.has(id): continue
		var at := _clear(p, int(today[i][1]))
		var first := true
		_out[id] = []
		for q: Array in it[2]:
			var use := {"free": true}
			if first: use = Places.u(id, it[1], "", {"reach": 2.3, "free": true})
			var n := p.put(q[0], at.x + q[1], at.z + q[2], q[3], q[4].duplicate(), use)
			if not first: _out[id].append(n)
			first = false


static func _clear(p: Place, from: int) -> Vector3:
	for k in SPOTS.size():
		var q: Array = SPOTS[(from + k) % SPOTS.size()]
		var at := Vector3(q[0], 0, q[1])
		if p.nearest_free(at).distance_to(at) > 0.6: continue
		if p.things.values().any(func(t: Dictionary) -> bool: return t.at.distance_to(at) < 2.6): continue
		return at
	return p.nearest_free(Vector3(56, 0, 37))
