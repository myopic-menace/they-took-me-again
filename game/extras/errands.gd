class_name Errands
## Quests in Everbrim, for between the raids. No monsters: three choices each, with one of the guild along, and three ways it can end.
## Listening to whoever's come along is usually the trick. Kept on the Hall's ERRANDS tab (Realm.Hall).

## name, from: who wants it done. with: who comes along. ask: what's wanted.
## bits: three of [what's happening, [[what he does, what comes of it, 1 if it helped], ...]]. ends: badly, all right, and perfectly.
const ALL := [
	{"id": "rats", "name": "Ten Rats", "from": "A Farmer", "with": "GusT", "ask": "Kill ten rats. They're in my cellar. Everybody starts with the rats.",
		"bits": [
			["There are ten rats. They've got a little table. GusT says \"theyre having their dinner\".", [["WAIT till they've finished", "The oldest rat nods at him. He nods BACK.", 1], ["CHARGE", "He charges the table. The table's very low. So's he, now.", 0], ["Demand to see a LICENSE", "They've got one. It's framed. It's a tiny frame.", 0]]],
			["The oldest rat pushes a piece of cheese across the table. GusT says \"thats a offer\".", [["Count it for POISON", "It takes a while. It's a crumb. The rat's hurt.", 0], ["TAKE the cheese", "It's a contract. He's signed it with his teeth.", 1], ["Offer them RANCH", "Nobody's ever been sorry to be offered ranch.", 1]]],
			["The farmer shouts down: \"IS IT DONE?\"", [["\"There were NO rats.\"", "The rats put their paws over their mouths. It's going well.", 1], ["\"There are ELEVEN rats.\"", "There are now. She's called Susan.", 0], ["\"They've got a LEASE.\"", "They have, too. It's older than the farm.", 1]]]],
		"ends": ["The farmer does it himself, with a broom. The rats move into the guild hall. They've brought the table.", "The rats stay, on condition they're quiet after ten. They were always quiet after ten.", "The rats pay rent. It's cheese. The farmer cries, because nobody's ever paid him on time."]},
	{"id": "letter", "name": "A Letter For The King", "from": "A Tired Herald", "with": "FirstGuy", "ask": "Take this to the King. Don't read it. Don't let HIM read it either, if you can help it.",
		"bits": [
			["There's a fork in the road. FirstGuy's already down the left one. He's shouting that it's fine.", [["Follow FirstGuy", "It's fine. He's never been wrong about LEFT.", 1], ["Take the right one, on PRINCIPLE", "The right one's a painting of a road.", 0], ["Consult the MAP", "The map's of a different game.", 0]]],
			["The letter's come open. Nobody did it. FirstGuy says \"i didnt read it first\".", [["Read it. For SAFETY", "It says: \"Do not trust whoever brings this.\" He's outraged. Then he's worried.", 0], ["Seal it with RANCH", "It sets. It's better than wax. He's going to write to somebody.", 1], ["Look the other way", "He looks at a tree till it's shut. It's a decent tree.", 1]]],
			["The King puts out his hand.", [["Bow, and TIP the hat", "The King doesn't have a hat to tip. You can see it bothers him.", 0], ["Let FirstGuy hand it over", "First ever letter FirstGuy's delivered. He asks for a receipt, and he gets one.", 1], ["Read it out LOUD", "Everybody in the room now knows about the King's knee.", 0]]]],
		"ends": ["They're both in the dungeon. It's clean. FirstGuy says he was in there first.", "The King reads it, and sighs, and says \"leave it on the pile\". There's a pile.", "It was an apology, from his brother. The King reads it twice. He gives them a horse. It's FirstGuy's now."]},
	{"id": "ghost", "name": "The Haunted Stable", "from": "A Horse (Through An Interpreter)", "with": "BelieverInSurface", "ask": "Something in there says \"boo\". The horses don't mind the word. It's the TONE.",
		"bits": [
			["It's dark in there. Something says \"BOO\". BelieverInSurface says \"HELLO, BOO\".", [["\"HELLO, Boo.\"", "There's a long pause. \"...Hello,\" says the dark.", 1], ["\"BOO!\"", "The dark bursts into tears.", 0], ["Light a TORCH", "It's a stable. It's full of hay. The torch is put out by a horse, quickly.", 0]]],
			["It's a small ghost, on a bucket. It says nobody's come to its birthday for two hundred years.", [["Ask how OLD it is", "\"Two hundred,\" it says. BelieverInSurface sings. He's made up the song. It's about the ceiling.", 1], ["Explain that ghosts AREN'T REAL", "\"I've wondered,\" it says, and gets a bit thinner.", 0], ["Ask for its PAPERS", "It's got its death certificate. It's spelled wrong. It didn't like to say.", 0]]],
			["It would like a present. There's not a lot to hand.", [["The HAT", "He can't. He's holding it out, and he can't. The ghost says it's all right.", 0], ["A SUGAR LUMP", "It falls straight through. A horse has it. Everybody agrees it's the thought.", 1], ["A membership in the GUILD", "\"What do I have to do?\" \"Turn up.\" \"I can do that. It's all I DO.\"", 1]]]],
		"ends": ["It still says \"boo\". It says it sadly now. The horses have asked to be moved.", "It's stopped saying \"boo\". It says \"good evening\". That's worse, but it's POLITE.", "It's in the guild. It's never missed a meeting. Nobody can prove it's ever been to one."]},
	{"id": "door", "name": "The Riddling Door", "from": "Nobody. It's Just There", "with": "SourceGuy", "ask": "It asks three things of all who would pass. There's no wall on either side of it.",
		"bits": [
			["\"WHAT WALKS ON FOUR LEGS IN THE MORNING?\" SourceGuy says it's been asked before, in a play.", [["\"A MAN.\"", "\"...Everybody says that,\" says the door. SourceGuy gives it the page number.", 1], ["\"A TABLE.\"", "\"Tables don't walk.\" \"You haven't seen MINE.\" It isn't having it.", 0], ["Walk AROUND it", "He walks around it. He's on the other side. The door's still waiting. He comes back. It'd be RUDE.", 0]]],
			["\"WHAT HAVE I GOT IN MY POCKET?\" SourceGuy says that one isn't a riddle, technically.", [["\"You're a DOOR.\"", "\"Technically correct,\" says SourceGuy. The door opens a crack, to see who said that.", 1], ["\"A smaller DOOR.\"", "It's quiet. \"Who told you?\" says the door.", 1], ["\"RANCH.\"", "\"No,\" says the door. \"I wish.\"", 0]]],
			["\"WHAT DO YOU SEEK, BEYOND ME?\" There's a field beyond it. You can see the field.", [["\"The TRUTH.\"", "\"It's a field,\" says the door.", 0], ["\"I want to see if you'd LET me.\"", "\"Well,\" says the door. \"I'd like to have been asked.\"", 1], ["\"SOURCE?\"", "SourceGuy shakes his hand. He's never done that. It's dry, and very quick.", 1]]]],
		"ends": ["It stays shut. They go around. Nobody says anything about it.", "It opens. They go through. It's the same field, but they've EARNED it.", "It opens, and it asks if it can come too. It's hard work, carrying a door. It holds itself for people."]},
	{"id": "shift", "name": "Minding The Shop", "from": "A Shopkeeper Who'll Be Right Back", "with": "k1ran", "ask": "Sell nothing under six gold. Don't let the wizard touch the potions. I'll be five minutes.",
		"bits": [
			["A knight wants to return a sword. It's got a dragon's tooth in it. k1ran says \"dont let him. they always do this\".", [["\"No REFUNDS.\"", "k1ran puts his hand over his heart.", 1], ["Give him his MONEY", "There's a line now. They've all got swords.", 0], ["Offer STORE CREDIT", "The knight's furious, and then he's looking at the lamps.", 1]]],
			["The wizard's touching the potions.", [["Tell him it's been MOPPED", "\"Is it wet?\" \"It's always wet.\" The wizard leaves on tiptoe. k1ran's proud.", 1], ["Let him. He's a WIZARD", "He's a cat. He's a cat, and he owes six gold.", 0], ["Touch them FIRST", "He's got a blue hand. It's a strong look. It's also the wrong hand to have.", 0]]],
			["It's closing time. There's one lady left. She's just LOOKING.", [["Turn the lights off, SLOWLY", "She buys everything on the shelf nearest the door. k1ran says he's never seen it done so well.", 1], ["Ask if she needs HELP", "She does. It takes till Thursday.", 0], ["Look WITH her", "They look at a jug. It's a good jug. She puts six gold on the counter, and leaves it there.", 1]]]],
		"ends": ["The shopkeeper comes back after a month. There's no shop. There's a line, though.", "He's six gold down, and one cat up. The shopkeeper says he's had worse from family.", "Best day the shop ever had. k1ran's been offered the job. He's thinking about it. He says it's got windows."]},
	{"id": "dragon", "name": "A Very Old Dragon", "from": "The Village", "with": "GusT", "ask": "It burns our fields every autumn. Slay it. It's up that hill. Watch the gate.",
		"bits": [
			["The gate's shut. There's a sign that says PLEASE SHUT THE GATE.", [["SHUT it after him", "Somewhere up the hill, somebody says \"oh, thank you\". GusT says \"see\".", 1], ["Leave it OPEN, for a quick getaway", "There go the sheep.", 0], ["CLIMB it", "He's on top of the gate. GusT's opened it. He's still on it. It swings.", 0]]],
			["The dragon's in reading glasses. GusT says \"shes burnin stubble. you gotta. its good for the soil\".", [["\"PREPARE TO DIE.\"", "\"At my age you do,\" she says, and offers him a chair.", 0], ["Ask about the SOIL", "It's an hour and a half. GusT takes notes. He's drawn a turnip.", 1], ["Compliment the GLASSES", "They were her mother's. Her mother ate the man who made them. He'd been very good.", 1]]],
			["The village will want to hear something.", [["\"She's DEAD.\"", "She waves at them from the hill. She's got a very big wave.", 0], ["\"She's your FARMER.\"", "They look at the fields. They look at the hill. Somebody takes his hat off.", 1], ["\"There's no DRAGON.\"", "\"Who's that, then?\" \"That's a HILL.\" It works on about half.", 0]]]],
		"ends": ["The village has put up a statue of him. It's facing the wrong way, and it's on fire.", "They've agreed on Tuesdays. She burns, they bring the laundry in first.", "She does all the fields now, for a sheep a month. GusT still writes to her. It's mostly about turnips."]},
	{"id": "choir", "name": "The Choir Of The Deep", "from": "A Monk", "with": "BelieverInSurface", "ask": "Something's singing under the abbey. It's flat. We can't concentrate.",
		"bits": [
			["There's a hole, with stairs. BelieverInSurface says \"OH, THIS IS LIKE HOME. NOT MY HOME. A HOME\".", [["Let him go FIRST", "He knows where all the steps are. He says it's a coincidence. He says it four times.", 1], ["Shout DOWN it", "The singing stops. Then it does him, shouting. It's a good likeness.", 0], ["Pretend he didn't HEAR that", "He writes it down. He can't pretend. It's not in him.", 0]]],
			["There are eleven of them, in a cave, in robes. They've got one song. Nobody's ever told them it's flat.", [["TELL them", "Nobody's sung a note since. One of them's folding his robe.", 0], ["Sing the LOW part", "It wasn't flat. It was missing the low part. It's been missing it for a thousand years.", 1], ["CLAP", "They don't know what it is. BelieverInSurface tells them it's rain, for people you like.", 1]]],
			["They ask what's upstairs.", [["\"MONKS.\"", "\"What do THEY sing?\" \"The same one.\" \"...With the low part?\" \"No.\" They look at each other.", 1], ["\"Nothing. Stay DOWN here.\"", "BelieverInSurface goes quiet. He's quiet all the way home.", 0], ["\"The SKY. You'd hate it.\"", "\"DO NOT TELL THEM THAT,\" says BelieverInSurface. \"IT IS VERY GOOD. IT GOES ALL THE WAY UP.\"", 0]]]],
		"ends": ["It's silent down there. The monks can't concentrate for the quiet.", "They've moved it to Thursdays. The monks hum along. They don't think anybody's noticed.", "They're all up in the abbey now, twenty two of them. You can hear it from the next valley. It's got the low part."]},
	{"id": "thief", "name": "Who Stole The Pie", "from": "The Baker", "with": "FirstGuy", "ask": "It was on the sill. Now it's not. It's cherry. I want a NAME.",
		"bits": [
			["There's a trail of crumbs. It goes to FirstGuy. He says \"i was behind the crumbs. theyre in front of me\".", [["BELIEVE him", "\"thanks man,\" he says. \"nobody goes with that one.\"", 1], ["SEARCH him", "He's got a spoon. He says it's always been there. It has a K on it.", 0], ["TASTE a crumb", "Cherry. Also road.", 0]]],
			["There's a boy, a goose, and a judge. FirstGuy says \"check whos not hungry\".", [["Offer everybody a SANDWICH", "The boy has two. The goose has the plate. The judge says he couldn't possibly.", 1], ["Arrest the GOOSE", "It takes the four of them, and it takes till dark. It's got a lawyer. The lawyer's the judge.", 0], ["Shout \"CHERRY!\" and watch their faces", "The judge wipes his mouth. It's only habit. He's gone the color of the pie.", 1]]],
			["The judge asks, quietly, what it would take.", [["JUSTICE", "He sentences himself. He goes easy on himself. It's a disgrace.", 0], ["Another PIE", "He can't bake. He bakes all night. It's the worst pie there's ever been, and the baker keeps it in the window.", 1], ["\"Your HAT.\"", "It's a wig. He's got a wig now. He's sorry he asked.", 0]]]],
		"ends": ["They never prove it. The goose does eight months.", "The baker gets her name. She doesn't press charges. She presses the DOUGH, very hard, looking at him.", "The judge comes every Sunday now, and washes up. She's teaching him crust. FirstGuy gets the first slice."]},
	{"id": "wiki", "name": "The Book Of Everything", "from": "An Archivist", "with": "SourceGuy", "ask": "There's a mistake in it. One. It's eleven thousand pages. I can FEEL it.",
		"bits": [
			["SourceGuy's gone pale. He says it's all right. He says to start with the index, because nobody checks the index.", [["Start with the INDEX", "Under \"M\" it says \"Mistake, see page 804\". SourceGuy has to sit down.", 1], ["Start at page ONE", "It's very good. He's on page six. It's Wednesday.", 0], ["Look himself up", "He's in it. \"Norbius, the Tall. (Disputed.)\"", 0]]],
			["Page 804 is about ducks. It says there have always been ducks.", [["\"HAVE there?\"", "They look at each other. It's a small room, and it's gone very cold.", 1], ["Cross it OUT", "The archivist screams. A long way off, something quacks, and stops.", 0], ["Ask for a SOURCE", "There's a footnote. It says \"Look, just leave it.\" SourceGuy copies it out in his good pen.", 1]]],
			["The archivist asks what they found.", [["\"NOTHING. It's perfect.\"", "She sleeps that night. SourceGuy doesn't.", 0], ["\"Page 804. It needs a SECOND source.\"", "She writes \"(citation needed)\". It's the first one ever written. SourceGuy asks to hold the pen.", 1], ["\"You're not READY.\"", "She's been an archivist for fifty years. She hits him with volume two.", 0]]]],
		"ends": ["The mistake's still in there. So's his bookmark. It's a tender.", "It's fixed. There's another one now. There's always one. The archivist says that's the job.", "SourceGuy's got a chair in the archive, with his name on it. He's checked the spelling. He's checked who checked it."]},
	{"id": "door2", "name": "A Quiet Table", "from": "The Innkeeper", "with": "BARB_55", "ask": "There's a kid in the corner. Hood up. Been here since the game started. Won't order.",
		"bits": [
			["He says he's got a quest, if you're brave enough. He says it to the table. BARB_55 says \"HE'S SHAKING, NORBERT\".", [["\"I'm brave ENOUGH.\"", "\"Everybody is,\" he says. \"They never come back and tell me how it went.\"", 0], ["Get him some SOUP", "He says he can't, he's working. He has it in about a minute.", 1], ["Sit DOWN", "He's never seen anybody sit. They always stand there, and jump.", 1]]],
			["He's got one line. It's about wolves. He's said it eleven thousand times. BARB_55 says \"AND WHAT DO YOU LIKE, HON\".", [["Let him THINK", "It takes a long time. The fire goes down. \"...Boats,\" he says.", 1], ["Ask about the WOLVES", "He tells them about the wolves. You can see something in him sit back down.", 0], ["Answer FOR him", "\"He likes WOLVES, Mom.\" \"I DIDN'T ASK YOU, SWEETIE.\"", 0]]],
			["It's late. He asks if they've got to go now. They always go.", [["\"We'll be back TOMORROW.\"", "\"They all say that,\" he says. BARB_55 has already written it on the calendar.", 1], ["\"Come WITH us.\"", "He gets to the door. He's not made to go past the door. He has a good long look out of it, though.", 1], ["\"It's only a GAME, Mom.\"", "\"HE CAN HEAR YOU, NORBERT.\"", 0]]]],
		"ends": ["He's back to the wolves. He says it a bit quieter.", "He's got two lines now. The other one's about soup.", "He's got his hood down. People stop, and sit. He tells them about boats. Nobody's asked him about the wolves in weeks."]},
]

const MEDALS := {
	"er_best": ["Errand Boy", "Ten good deeds. NOBODY asked for a receipt but FirstGuy.", "Finish every errand in Everbrim perfectly."],
	"er_all": ["Every Ending", "I've done it right. I've done it WRONG. I've done it on fire.", "See all thirty endings to the errands in Everbrim."]}


static func medal(id: String) -> bool:
	return ALL.all(func(q: Dictionary) -> bool: return seen(q.id).has(2)) if id == "er_best" else found() >= ALL.size() * 3


## Which endings he's had out of one: 0, 1, 2, the best last.
static func seen(id: String) -> Array:
	return Extras.box("errands").get(id, []).map(func(n: Variant) -> int: return int(n))


static func found() -> int:
	var n := 0
	for q: Dictionary in ALL: n += seen(q.id).size()
	return n


## How many there are to pick from: three, and another two for every raid that's down. The last needs somebody who isn't there at first.
static func open() -> int:
	return mini(ALL.size() if Realm.box().has("mom") else ALL.size() - 1, 3 + Realm.downs().size() * 2)


static func finish(id: String, good: int) -> int: # which way it ends
	var how: int = [0, 0, 1, 2][clampi(good, 0, 3)]
	var l := seen(id)
	if how not in l:
		l.append(how)
		Extras.box("errands")[id] = l
	return how
