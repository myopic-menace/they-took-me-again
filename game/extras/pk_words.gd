class_name ParkWords
extends RefCounted
## Who's in the parks, when, and what they've got to say. parks.gd walks them about.
##
## "in" is a park from Parks.AREAS, and everything else is measured from its north west corner. "hours" is when they're out.
## "at" is where they stay, with a turn, and "goes" is where they wander between.

const NAMES := {"Old Man At The Board": "d8c8a8", "Woman On Skates": "ff9ac0", "Man In A Teacup": "a8d8f0", "Tuba Player": "f0c860", "Man With A Triangle": "c8e0a0", "The Fourth One": "d0b8f0",
	"Woman With Three Leashes": "f0b080", "Man Walked By A Dog": "b0c8d8", "Park Keeper": "b8d090", "Man With His Arm Up": "f0d880", "Woman With A Leash": "e8b0c8", "Kid In A Cape": "ff8a7a", "Kid With A Clipboard": "9ad0ff",
	"Grandpa On A Bench": "d8d0c0", "Groundskeeper": "c0c8a0", "Woman With Daffodils": "f8e080", "Man With Two Cups": "c8d0e8", "Plot Seven": "a8e090", "Plot Eight": "f0a878", "Man With One Tomato": "ff9080",
	"Falls Painter": "a0d8d0", "Newlywed": "ffd0e0", "Other Newlywed": "d0e0ff", "Lady With A Full Cup": "f0b8c8", "Man In A Long Coat": "b8a890", "Saucer Counter": "c8c0f0"}

const LOOKS := {
	"Old Man At The Board": {"skin": "d8b098", "hair": "e8e4dc", "hair_style": "ring", "beard": "full", "top": "6a5a48", "pat": 16, "legs": "4a4a50", "glasses": "26242a", "tall": 0.96},
	"Woman On Skates": {"skin": "a87050", "hair": "1c181a", "hair_style": "tail", "top": "f05a8a", "legs": "3a4a8a", "shorts": true, "socks": "f8f4e8", "shoes": "f0c840", "tall": 1.0},
	"Man In A Teacup": {"skin": "ecc0a0", "hair": "a87a4a", "hair_style": "short", "beard": "tache", "top": "f4f0e4", "coat": "4a7a9a", "legs": "c8b890", "hat": "straw", "tall": 1.0},
	"Tuba Player": {"skin": "8a5c40", "hair": "2a2422", "hair_style": "bun", "top": "f4f0e4", "coat": "a83a3a", "legs": "2a2a34", "belly": 0.4, "tall": 0.95},
	"Man With A Triangle": {"skin": "e8b898", "hair": "c8843a", "hair_style": "short", "beard": "full", "top": "f4f0e4", "coat": "a83a3a", "legs": "2a2a34", "tall": 1.1},
	"The Fourth One": {"skin": "d0a080", "hair": "8a8a88", "hair_style": "short", "top": "f4f0e4", "coat": "a83a3a", "legs": "2a2a34", "glasses": "26242a", "tall": 1.0},
	"Woman With Three Leashes": {"skin": "e0ac8c", "hair": "c85a3a", "hair_style": "bun", "top": "6a8a5a", "coat": "8a9a5a", "legs": "5a4a3a", "tall": 0.98},
	"Man Walked By A Dog": {"skin": "c89878", "hair": "4a3a2e", "hair_style": "short", "top": "8ab0c8", "legs": "5a6070", "glasses": "26242a", "tall": 0.88},
	"Park Keeper": {"skin": "d8a080", "hair": "8a8680", "beard": "tache", "top": "e0d8b8", "coat": "5a6a3a", "legs": "6a5a3a", "hat": "straw", "badge": true, "belly": 0.4, "tall": 1.0},
	"Man With His Arm Up": {"skin": "e8a888", "hair": "d8c8a0", "hair_style": "pony", "beard": "full", "top": "e8a03a", "pat": 16, "legs": "8a7a5a", "shorts": true, "socks": "f4f0e4", "tall": 1.04},
	"Woman With A Leash": {"skin": "ecc8b0", "hair": "6a4a3a", "hair_style": "bun", "dress": "7a5a8a", "coat": "a88ab8", "tall": 0.94},
	"Kid In A Cape": {"skin": "a87050", "hair": "2a2020", "hair_style": "short", "top": "e84a4a", "coat": "e84a4a", "legs": "3a5aa8", "shoes": "f0c840", "tall": 0.6},
	"Kid With A Clipboard": {"skin": "f0c8a8", "hair": "d8a84a", "hair_style": "bun", "top": "5a9ad0", "legs": "e8e4d8", "shorts": true, "glasses": "c84a5a", "tall": 0.66},
	"Grandpa On A Bench": {"skin": "e0b498", "hair": "f0ece4", "hair_style": "ring", "top": "b8a888", "coat": "7a6a52", "legs": "5a5a60", "hat": "cap", "belly": 0.5, "tall": 0.95},
	"Groundskeeper": {"skin": "b88868", "hair": "3a3634", "hair_style": "short", "beard": "full", "top": "7a7a60", "coat": "4a5240", "legs": "4a4438", "shoes": "3a4a3a", "tall": 1.06},
	"Woman With Daffodils": {"skin": "d8b0a0", "hair": "d0ccc8", "hair_style": "curlers", "dress": "5a7a9a", "coat": "c8a060", "tall": 0.9},
	"Man With Two Cups": {"skin": "c89070", "hair": "c0bcb4", "hair_style": "short", "top": "4a5a7a", "coat": "3a4454", "legs": "3a3a40", "glasses": "8a7a5a", "tall": 1.0},
	"Plot Seven": {"skin": "8a5c40", "hair": "4a4442", "hair_style": "bun", "top": "e0b84a", "pat": 16, "legs": "4a6a4a", "shoes": "6a9a5a", "hat": "straw", "tall": 0.96},
	"Plot Eight": {"skin": "ecc0a0", "hair": "b85a3a", "beard": "tache", "top": "c86a4a", "legs": "4a5a7a", "shoes": "3a4a3a", "hat": "straw", "belly": 0.6, "tall": 1.02},
	"Man With One Tomato": {"skin": "e0ac8c", "hair": "3a3230", "hair_style": "short", "top": "f0ece0", "legs": "6a7a8a", "tall": 1.08},
	"Falls Painter": {"skin": "d0a080", "hair": "1e1a22", "hair_style": "updo", "top": "e8e4d8", "coat": "5a6aa8", "legs": "4a4a50", "tall": 0.97},
	"Newlywed": {"skin": "e8b898", "hair": "5a3a2a", "hair_style": "pony", "top": "f8f0f0", "legs": "5a7a9a", "tall": 0.95},
	"Other Newlywed": {"skin": "a87858", "hair": "2a2422", "hair_style": "short", "beard": "full", "top": "f8f0f0", "legs": "8a7a5a", "tall": 1.05},
	"Lady With A Full Cup": {"skin": "ecc8b0", "hair": "e8e4e0", "hair_style": "curlers", "dress": "c86a8a", "coat": "e0a8b8", "belly": 0.3, "tall": 0.9},
	"Man In A Long Coat": {"skin": "d0a080", "hair": "2a2422", "beard": "tache", "top": "3a3430", "coat": "6a5a44", "legs": "2a2624", "hat": "fedora", "hat_c": "4a4034", "tall": 1.05},
	"Saucer Counter": {"skin": "8a5c40", "hair": "9a9894", "hair_style": "short", "top": "e8e0f0", "coat": "5a4a8a", "legs": "3a3650", "glasses": "e8d070", "badge": true, "tall": 0.95}}

const OUT := {
	"Old Man At The Board": {"in": "big", "hours": [9, 17.5], "at": [72.4, 25.0, 90], "pose": "sit"},
	"Woman On Skates": {"in": "big", "hours": [8, 18], "speed": 2.7, "with": "skates", "goes": [[25, 27.6], [50, 27.4], [78, 28.0], [98, 27.6], [54, 37], [80, 9]]},
	"Man In A Teacup": {"in": "big", "hours": [10, 18], "at": [38.2, 22.9, 0], "pose": "sit", "up": 0.1},
	"Tuba Player": {"in": "big", "hours": [18, 21.5], "at": [59.0, 19.6, 10], "with": "tuba", "up": 0.2},
	"Man With A Triangle": {"in": "big", "hours": [18, 21.5], "at": [60.4, 19.5, 0], "with": "triangle", "up": 0.2},
	"The Fourth One": {"in": "big", "hours": [18, 21.5], "at": [61.7, 19.7, -15], "up": 0.2},
	"Lady With A Full Cup": {"in": "big", "hours": [8, 18], "speed": 0.65, "with": "cup", "goes": [[12, 26.6], [24.4, 17], [10, 30], [25.2, 30]]},
	"Man In A Long Coat": {"in": "big", "hours": [12, 26], "speed": 1.3, "goes": [[6, 9], [24.6, 8], [48, 27], [12, 32]]},
	"Saucer Counter": {"in": "big", "hours": [18, 31], "speed": 1.1, "with": "board", "goes": [[8.4, 17.6], [16, 23.6], [23.6, 14], [12, 26.8]]},
	"Woman With Three Leashes": {"in": "dogs", "hours": [7, 20], "at": [18.2, 6.4, 200], "with": "leads"},
	"Man Walked By A Dog": {"in": "dogs", "hours": [8, 19], "speed": 1.5, "goes": [[7.6, 8], [13.4, 12], [16, 9.6], [8.4, 6]]},
	"Park Keeper": {"in": "small", "hours": [7, 19], "speed": 0.8, "with": "rake", "goes": [[14.6, 33.4], [23, 36.6], [35, 32], [23, 20], [10, 21.4]]},
	"Man With His Arm Up": {"in": "small", "hours": [9, 20.5], "at": [15.4, 35.4, 205], "pose": "point"},
	"Woman With A Leash": {"in": "small", "hours": [10, 19], "at": [7.0, 35.4, 140]},
	"Kid In A Cape": {"in": "small", "hours": [9, 19], "speed": 2.6, "goes": [[8, 15], [20, 14.6], [30, 15.6], [38, 12], [27, 6]]},
	"Kid With A Clipboard": {"in": "small", "hours": [9, 19], "speed": 1.2, "goes": [[13, 15.4], [24, 13.6], [34, 14.4]]},
	"Grandpa On A Bench": {"in": "small", "hours": [9, 18.5], "at": [23.2, 17.6, 180], "pose": "sit"},
	"Groundskeeper": {"in": "rest", "hours": [6, 18.5], "speed": 0.8, "with": "rake", "goes": [[13, 24.3], [26, 24.3], [19.5, 31.3], [11.2, 11], [27.5, 13.9]]},
	"Woman With Daffodils": {"in": "rest", "hours": [9, 17], "at": [29.4, 22.8, 180], "with": "daffodils"},
	"Man With Two Cups": {"in": "rest", "hours": [17.5, 23], "at": [8.9, 30, 0], "pose": "sit", "with": "cups"},
	"Plot Seven": {"in": "plot", "hours": [7, 18.7], "at": [17.6, 14.0, 160], "with": "trowel"},
	"Plot Eight": {"in": "plot", "hours": [7, 20], "at": [21.6, 14.0, 200], "with": "trowel"},
	"Man With One Tomato": {"in": "plot", "hours": [9, 19], "at": [31.2, 6.8, 190], "with": "tomato"},
	"Falls Painter": {"in": "falls", "hours": [8, 21], "at": [79.4, 25.5, 180]},
	"Newlywed": {"in": "falls", "hours": [10, 21], "at": [71.0, 21.4, 150]},
	"Other Newlywed": {"in": "falls", "hours": [10, 21], "at": [71.9, 21.5, 200]},
}

const TALKS := {
	"Old Man At The Board": [
		[["Old Man At The Board", "Sit down, if you like. It's your move."], ["Norb", "We're not playing."], ["Old Man At The Board", "Then it's a good time to start."], ["Norb", "...Knight to the one next to the horse."], ["Old Man At The Board", "That IS the horse."]],
		[["Old Man At The Board", "Your move."], ["Norb", "I'm thinking nine moves ahead."], ["Old Man At The Board", "There's only four moves left."], ["Norb", "So I'm well prepared."]],
		[["Norb", "Who do you play when I'm not here?"], ["Old Man At The Board", "Leroy. Thursdays. Fourteen years."], ["Norb", "It IS Thursday, sometimes."], ["Old Man At The Board", "He moved to be near his daughter."], ["Norb", "...Pawn forward. Take your time."]],
		[["Norb", "I've moved my castle."], ["Old Man At The Board", "Your king's wide open, son."], ["Norb", "IS he? Oh no. That's terrible for me."], ["Old Man At The Board", "Ha! Checkmate in two."], ["Norb", "You're too good."]],
		[["Old Man At The Board", "Same again tomorrow?"], ["Norb", "I'll have to check my schedule."], ["Norb", "...Yes."]],
		[["Old Man At The Board", "I wrote to Leroy. I told him I've got a new fella."], ["Norb", "What did he say?"], ["Old Man At The Board", "He says to watch your left side. Your move."]]],
	"Woman On Skates": [
		[["Woman On Skates", "Hi! I can't stop!"], ["Norb", "Is it an emergency?"], ["Woman On Skates", "No! I just never learned that part!"]],
		[["Norb", "How do you get home?"], ["Woman On Skates", "I live at the bottom of the hill!"], ["Norb", "How do you get back up?"], ["Woman On Skates", "I've got four houses!"]],
		[["Norb", "I could catch you."], ["Woman On Skates", "That's how I met my husband!"], ["Norb", "He caught you?"], ["Woman On Skates", "No! I caught HIM!"]],
		[["Woman On Skates", "I'm getting better! I turned LEFT yesterday!"], ["Norb", "On purpose?"], ["Woman On Skates", "Don't ruin it!"]]],
	"Man In A Teacup": [
		[["Man In A Teacup", "Ahoy. Could you throw me a line? I've been out here since lunch."], ["Norb", "You're four feet from the edge."], ["Man In A Teacup", "Is that all? It feels like more."]],
		[["Norb", "It's KNEE deep."], ["Man In A Teacup", "I've only got the one pair of knees."]],
		[["Norb", "Where are the oars?"], ["Man In A Teacup", "You're supposed to get a spoon. They were out of spoons."], ["Norb", "And you went anyway."], ["Man In A Teacup", "I'd paid."]],
		[["Man In A Teacup", "I've been thinking, out here. About my life."], ["Norb", "And?"], ["Man In A Teacup", "I should've gone before I got in."]],
		[["Man In A Teacup", "If I don't make it back, tell my wife. She's on that bench. She's waving."]]],
	"Tuba Player": [
		[["Tuba Player", "We're the Custard Three."], ["Norb", "There's more of you some nights."], ["Tuba Player", "It's a waltz. It's named after the beat."]],
		[["Norb", "Do you know anything faster?"], ["Tuba Player", "We know this one. We know it faster."]],
		[["Norb", "Which one's the tune?"], ["Tuba Player", "I'm the oom. He's the pah. We share the other pah."], ["Norb", "That's the best thing anybody's ever told me about teamwork."]],
		[["Tuba Player", "It's good to have somebody listening."], ["Norb", "I'm not listening. I'm monitoring."], ["Tuba Player", "You're tapping your foot, hon."]]],
	"Man With A Triangle": [
		[["Norb", "How long did it take you to learn that?"], ["Man With A Triangle", "Nineteen years."], ["Norb", "It's got ONE note."], ["Man With A Triangle", "It's got one note now."]],
		[["Man With A Triangle", "It's not the ding. It's all the times you don't."], ["Norb", "...I've got to write that down."]],
		[["Norb", "Three sides. Three players. THREE beats."], ["Man With A Triangle", "Huh."], ["Norb", "I'm only saying what everybody's thinking."], ["Man With A Triangle", "I've got a gap at one corner."], ["Norb", "That's how they get in."]],
		[["Man With A Triangle", "Shh. I'm on in nine bars."]]],
	"The Fourth One": [
		[["Norb", "What do YOU play?"], ["The Fourth One", "I'm the manager."], ["Norb", "What do you manage?"], ["The Fourth One", "Just about."]],
		[["The Fourth One", "I'm the reason we're called the Three."], ["Norb", "How?"], ["The Fourth One", "I did the sign."]],
		[["The Fourth One", "Requests are a dollar."], ["Norb", "What if I just want quiet?"], ["The Fourth One", "That's two."]]],
	"Lady With A Full Cup": [
		[["Lady With A Full Cup", "Don't make me laugh, dear. It's full."], ["Norb", "I wasn't going to be funny."], ["Lady With A Full Cup", "You weren't going to mean to."]],
		[["Norb", "How long have you been carrying that?"], ["Lady With A Full Cup", "Since 1988."], ["Norb", "It'll be cold."], ["Lady With A Full Cup", "I'm not drinking it. I'm winning."]],
		[["Norb", "Winning what?"], ["Lady With A Full Cup", "There were nine of us at the start, dear."], ["Norb", "What HAPPENED to them?"], ["Lady With A Full Cup", "Stairs, mostly."]],
		[["Norb", "What do you get, if you win?"], ["Lady With A Full Cup", "I get to put it down."]],
		[["Lady With A Full Cup", "Steady. That's me talking to the cup. You're doing fine."]]],
	"Man In A Long Coat": [
		[["Man In A Long Coat", "Psst. You look like a man who takes it black."], ["Norb", "Takes what black?"], ["Man In A Long Coat", "Keep your voice down. This is a TEA park."]],
		[["Man In A Long Coat", "I've got decaf. I've got the other stuff."], ["Norb", "SHOW me."], ["Man In A Long Coat", "Not here. There's doilies."]],
		[["Norb", "What if they catch you?"], ["Man In A Long Coat", "They'd make me sit down. With a plate on my knee. For hours."]]],
	"Saucer Counter": [
		[["Saucer Counter", "Nine. That's all of them in."], ["Norb", "You count them?"], ["Saucer Counter", "Every night. Some nights there's ten."], ["Norb", "Where does the TENTH one come from?"], ["Saucer Counter", "We don't ask. We dry it."]],
		[["Norb", "What do you do, if you SEE one?"], ["Saucer Counter", "Wash it."], ["Norb", "...With WHAT?"], ["Saucer Counter", "Warm water. Never in the dishwasher."]],
		[["Norb", "I've been looking for saucers for twenty years."], ["Saucer Counter", "Where do you look?"], ["Norb", "UP."], ["Saucer Counter", "Oh, no. You want to look in the sink."]],
		[["Norb", "Do you keep records?"], ["Saucer Counter", "Four filing cabinets. Date, size, and what was on it."], ["Norb", "What was on them?"], ["Saucer Counter", "Shortbread."], ["Norb", "That's the first real DATA anybody's ever given me."]],
		[["Saucer Counter", "All quiet. Two in the sink, one in the air."], ["Norb", "In the air?"], ["Saucer Counter", "My husband's juggling."]]],
	"Woman With Three Leashes": [
		[["Woman With Three Leashes", "That's Biscuit. That's Meringue. And that's Two."], ["Norb", "Why's he called two?"], ["Woman With Three Leashes", "There was a One."], ["Norb", "What happened to One?"], ["Woman With Three Leashes", "He's at home. He doesn't like parks."]],
		[["Norb", "Are they friendly?"], ["Woman With Three Leashes", "Two is. Biscuit's more than friendly. Meringue's got a lawyer."]],
		[["Woman With Three Leashes", "Throw something. They'll bring it back."], ["Norb", "The SAME thing?"], ["Woman With Three Leashes", "They'll bring something back."]],
		[["Norb", "The little white one's been staring at me."], ["Woman With Three Leashes", "She does that. She's deciding."], ["Norb", "Deciding what?"], ["Woman With Three Leashes", "You'd know if she'd decided."]]],
	"Man Walked By A Dog": [
		[["Man Walked By A Dog", "He's not mine. I'm his."], ["Norb", "Who feeds who?"], ["Man Walked By A Dog", "It's more of a partnership."]],
		[["Norb", "Why's he called Judge?"], ["Man Walked By A Dog", "Look at him."], ["Norb", "..."], ["Norb", "I've straightened my hat."]],
		[["Man Walked By A Dog", "We come here so he can think."], ["Norb", "What does he think about?"], ["Man Walked By A Dog", "He's never said. It's not about us."]],
		[["Man Walked By A Dog", "He let me choose the bench today. Big day."]]],
	"Park Keeper": [
		[["Park Keeper", "Evening. Or whatever it is."], ["Norb", "There's a CANOE in your tree."], ["Park Keeper", "There's a lot of things in my tree. Fifty years, I've never had the heart to pull one down."], ["Norb", "Why not?"], ["Park Keeper", "Somebody might come back for it."]],
		[["Norb", "How did half a SOFA get up there?"], ["Park Keeper", "There was a wind. There was a sofa."], ["Norb", "Where's the other half?"], ["Park Keeper", "That's the kind of question that'd spoil it."]],
		[["Park Keeper", "Some of it's still got a string on it. Runs right down the trunk and off through the grass."], ["Norb", "Where do they go?"], ["Park Keeper", "I don't pull. You never know who's on the other end of somebody's string."], ["Norb", "...I could just look."]],
		[["Park Keeper", "I count the ducks at noon. Six."], ["Norb", "Five of them are wood."], ["Park Keeper", "Keep your voice down. Lambert doesn't know."]],
		[["Park Keeper", "Best tree in the county. It's never once let anybody down."]]],
	"Man With His Arm Up": [
		[["Norb", "What are you POINTING at?"], ["Man With His Arm Up", "I'm not pointing. I'm about to catch it."], ["Norb", "Catch what?"], ["Man With His Arm Up", "It's the yellow one. 1977. Great throw."]],
		[["Norb", "Who threw it?"], ["Man With His Arm Up", "Homer."], ["Norb", "Where's Homer?"], ["Man With His Arm Up", "He's got grandchildren. He waves."]],
		[["Norb", "You could just get a new one."], ["Man With His Arm Up", "And let go of a throw like that?"], ["Norb", "...No. You're right. I withdraw the question."]],
		[["Man With His Arm Up", "It moved. It definitely moved. Any year now."]]],
	"Woman With A Leash": [
		[["Norb", "Is your dog in the tree?"], ["Woman With A Leash", "No, he's at home. It's the leash that's up there."], ["Norb", "You're HOLDING a leash."], ["Woman With A Leash", "This is the spare. I bring it so the other one can see it."]],
		[["Woman With A Leash", "It was a birthday present."], ["Norb", "For the dog?"], ["Woman With A Leash", "From him."]],
		[["Norb", "What kind of throw gets a leash up there?"], ["Woman With A Leash", "I was waving."]]],
	"Kid In A Cape": [
		[["Kid In A Cape", "I can fly."], ["Norb", "How high?"], ["Kid In A Cape", "About as high as jumping."], ["Norb", "...It's a good place to begin."]],
		[["Kid In A Cape", "What's YOUR power?"], ["Norb", "I notice things."], ["Kid In A Cape", "What did you notice?"], ["Norb", "Your cape's a towel."], ["Kid In A Cape", "WOW."]],
		[["Kid In A Cape", "You can go on the slide. There's no age limit. It's on the sign."], ["Norb", "What does it say?"], ["Kid In A Cape", "\"NO AGE LIMIT.\" I wrote it."]],
		[["Kid In A Cape", "The floor's lava on weekends."], ["Norb", "What is it the REST of the time?"], ["Kid In A Cape", "Hot."]]],
	"Kid With A Clipboard": [
		[["Kid With A Clipboard", "Name?"], ["Norb", "That's classified."], ["Kid With A Clipboard", "How do you spell it?"]],
		[["Kid With A Clipboard", "There's a line for the swings."], ["Norb", "There's nobody here."], ["Kid With A Clipboard", "Then you're next. See how well it works?"]],
		[["Norb", "What are you writing down?"], ["Kid With A Clipboard", "Everything."], ["Norb", "...Do you want a job? It doesn't pay. There's a badge. You'd have to make it."], ["Kid With A Clipboard", "Send me something in writing."]],
		[["Kid With A Clipboard", "The big duck's out of three stars. It's got four."], ["Norb", "That's NEVER been done."]]],
	"Grandpa On A Bench": [
		[["Grandpa On A Bench", "One of them's mine."], ["Norb", "Which ONE?"], ["Grandpa On A Bench", "I'll know when it's time to go. It'll be the one that's still here."]],
		[["Grandpa On A Bench", "I built that rocket. 1969. Me and six other fellas, and a lot of pipe."], ["Norb", "Did it ever go anywhere?"], ["Grandpa On A Bench", "Every day after school."]],
		[["Norb", "I used to hold the record on the swings."], ["Grandpa On A Bench", "For height?"], ["Norb", "For staying on them. Mom had to bring my dinner."]],
		[["Grandpa On A Bench", "Sit down any time. There's always room, and I've got all the names wrong already."]]],
	"Groundskeeper": [
		[["Groundskeeper", "Quiet bunch, these."], ["Norb", "Do you ever hear anything? At night?"], ["Groundskeeper", "Owls. A man with a thermos. A compliment, now and then."]],
		[["Groundskeeper", "There's five at the edges with nobody left to visit. The ivy gets there before I do."], ["Norb", "Nobody comes at all?"], ["Groundskeeper", "They don't complain."], ["Norb", "...Is it all right if I do some weeding?"]],
		[["Norb", "What's in the big one?"], ["Groundskeeper", "The Puddings. It's their own key, and it's on the inside."], ["Norb", "The inside."], ["Groundskeeper", "They were a private sort of family."]],
		[["Groundskeeper", "The angel's holding a cup of tea. It was meant to be a harp. The fella had never seen a harp."]],
		[["Groundskeeper", "Take care, now. No hurry, though. That's the thing about here."]]],
	"Woman With Daffodils": [
		[["Woman With Daffodils", "I'm just doing my Wilfred."], ["Norb", "I'm sorry."], ["Woman With Daffodils", "Oh, don't be. He's never been so easy to talk to."]],
		[["Norb", "Do you come every day?"], ["Woman With Daffodils", "I tell him the news. I leave out the weather. He used to worry about the gutters."]],
		[["Woman With Daffodils", "You're Barb's boy."], ["Norb", "How did you know?"], ["Woman With Daffodils", "You took your hat off at the gate, dear."]],
		[["Woman With Daffodils", "He'd have liked you. He'd have argued with you for an hour. That's how you could tell."]]],
	"Man With Two Cups": [
		[["Man With Two Cups", "Evening."], ["Norb", "Who's the other cup for?"], ["Man With Two Cups", "She likes to hold it. She never drank it, either."]],
		[["Man With Two Cups", "We had our first date on this bench. It was in the park then. She made them move it."], ["Norb", "They can do that?"], ["Man With Two Cups", "You never met her."]],
		[["Norb", "I'm up most nights. If you ever want..."], ["Norb", "...a second opinion. On anything."], ["Man With Two Cups", "That's kind, son. Scoot over. It's only cocoa."]],
		[["Man With Two Cups", "Clear tonight. She'd know what they were all called."], ["Norb", "That one's a satellite."], ["Man With Two Cups", "Ha. She'd have said that, too."]]],
	"Plot Seven": [
		[["Plot Seven", "That's a fine zucchini I've got coming. Not a word to Plot Eight."], ["Norb", "They're standing right there."], ["Plot Seven", "We don't speak."], ["Plot Seven", "...Tell Plot Eight I don't speak."]],
		[["Norb", "What do you FEED it?"], ["Plot Seven", "Encouragement. And what's in this bucket. Don't look in the bucket."]],
		[["Plot Seven", "Nine's nobody's. Been nobody's for years. Go ahead, there's seeds in the shed. It wants water, and then it wants leaving alone."], ["Norb", "I'm GOOD at being left alone."]],
		[["Plot Seven", "Somebody's been singing to my zucchini at night. In a beautiful voice. I'd know that voice anywhere."], ["Norb", "Whose is it?"], ["Plot Seven", "We don't speak."]]],
	"Plot Eight": [
		[["Plot Eight", "Did Seven say anything about me?"], ["Norb", "That you don't speak."], ["Plot Eight", "HA. Typical. Sixteen years."], ["Norb", "What happened?"], ["Plot Eight", "I won. By an inch."]],
		[["Norb", "Do you sing to vegetables?"], ["Plot Eight", "Who's been SAYING that?"], ["Norb", "Nobody. I DEDUCED it. There's a songbook in your wheelbarrow."]],
		[["Plot Eight", "I water Seven's bed when it's hot. If you tell anyone, I'll deny it."], ["Norb", "It stays with me. And a filing cabinet."]],
		[["Plot Eight", "Biggest thing I ever grew was that zucchini. Second biggest was a grudge. I'm not feeding it anymore."]]],
	"Man With One Tomato": [
		[["Man With One Tomato", "It's my first one."], ["Norb", "It's perfect."], ["Man With One Tomato", "I know. I can't eat it. I've named it."]],
		[["Norb", "What's it called?"], ["Man With One Tomato", "Tom."], ["Norb", "...That's the best one there is."]],
		[["Man With One Tomato", "I added it up. With the shed, and the fence, and the hose, it cost me four hundred and twelve dollars."], ["Norb", "What would it be at the store?"], ["Man With One Tomato", "It wouldn't. That's not Tom."]],
		[["Man With One Tomato", "We're going to the movies later."]]],
	"Falls Painter": [
		[["Falls Painter", "I've painted this waterfall every day for nineteen years."], ["Norb", "You must have hundreds."], ["Falls Painter", "One. I'm nearly done."]],
		[["Norb", "It keeps moving."], ["Falls Painter", "Nobody told me that until I'd bought the paint."]],
		[["Norb", "You've made it bigger."], ["Falls Painter", "I've made it how it feels."], ["Norb", "It feels like four feet."], ["Falls Painter", "Then stand closer."]],
		[["Falls Painter", "At nine o'clock it stops, and I get to do the rocks."]]],
	"Newlywed": [
		[["Newlywed", "We wanted Niagara."], ["Other Newlywed", "We got as far as the gas."], ["Norb", "This one's got shorter lines."]],
		[["Newlywed", "Would you take our picture?"], ["Norb", "I'm a trained observer. Say \"evidence\"."], ["Newlywed", "Evidence!"], ["Norb", "It's perfect. There's a thumb in it. It's a very STEADY thumb."]],
		[["Newlywed", "Is it always this small?"], ["Norb", "It's the BIGGEST one we've got."], ["Newlywed", "...That's so romantic."]]],
	"Other Newlywed": [
		[["Other Newlywed", "Do people go over it in a barrel?"], ["Norb", "The barrel's taller."]],
		[["Other Newlywed", "She cried when she saw it."], ["Norb", "Because it's beautiful?"], ["Other Newlywed", "She thought we'd parked in front of it."]],
		[["Other Newlywed", "We're coming back every year."], ["Norb", "I'll tell them to leave it on."]]],
}

const PASSING := {
	"Old Man At The Board": ["Your move.", "Take your time. I do.", "I've got you in nine. Or you've got me.", "The horse is resting."],
	"Woman On Skates": ["Hi! Sorry! Hi!", "On your left! ...I think!", "I'm fine!", "Which one's the brake?", "I'm not falling! I'm turning DOWN!"],
	"Man In A Teacup": ["Ahoy!", "Is that land?", "She handles well, for a cup.", "Steady as she goes. Round, mostly."],
	"Tuba Player": ["And a one, two, three. One, two, three.", "Oompah. That was a big one.", "It's not heavy. It's just all in one place."],
	"The Fourth One": ["They're good, aren't they?", "That bit where they all stopped? That was me.", "I booked the grass. That was a month of phone calls."],
	"Lady With A Full Cup": ["Milk goes in after. Remember that, dear.", "Steady. STEADY.", "Don't bump me. I'm in the lead.", "Not a drop, dear. Not one drop.", "Is that a slope? Whose idea was a slope?"],
	"Man In A Long Coat": ["Psst.", "Whatever you do, don't STIR hers.", "You didn't see me.", "The biscuits know.", "I'm a tree. Keep walking."],
	"Saucer Counter": ["Fourteen sugars, for the old girl. Signed for.", "Seven. Eight. Where's nine?", "That's a chip. I'll have to start a new column.", "Nine cups went out. I've got ten back."],
	"Woman With Three Leashes": ["Two! TWO! ...No, just the one of you.", "Drop it. Whose is that?", "One of these is a jump rope.", "Left! LEFT! ...Fine. Right."],
	"Man Walked By A Dog": ["Coming, sir.", "He says hello. In his way.", "We're stopping, are we? We're stopping.", "He's got a meeting at the big tree."],
	"Park Keeper": ["Watch the strings.", "Six. All present.", "Off the grass, please. Except that bit. It's lonely.", "One of them's tugging today."],
	"Man With His Arm Up": ["Here it comes.", "I've GOT it.", "Any minute now. I can feel it.", "Don't stand there. That's where it lands."],
	"Kid In A Cape": ["WHOOSH!", "Up, up, and... wait there.", "I can't talk. I'm invisible.", "It's a towel. Don't tell anybody."],
	"Kid With A Clipboard": ["Walking. That's one check mark.", "Keep the line moving.", "No swinging sideways. That's a rule now.", "You didn't sign in."],
	"Grandpa On A Bench": ["Nice day. Whichever it is.", "You're letting the breeze out.", "I've got the pigeons for company. They don't say much. I like that."],
	"Groundskeeper": ["Morning, Mrs. Tuttle. Morning, Mr. Tuttle.", "No hurry.", "I've done your edges, Mr. Beamish.", "Nobody ever complains. It's a good crowd."],
	"Man With Two Cups": ["Evening, son.", "She always had that end.", "Still warm. She'll like that."],
	"Plot Seven": ["Grow. GROW.", "I can SEE you looking, Eight.", "Mine have got names, Eight.", "Is that a slug? That's one of his."],
	"Plot Eight": ["Tell Seven I'm not looking.", "La la la. ...Nothing.", "I bought a bigger trowel. No reason.", "Do beans gossip? Hers do."],
	"Man With One Tomato": ["Isn't he something?", "He had some sun this morning. He loved it.", "I'm not going to eat him. We've talked about it."],
	"Falls Painter": ["Hold still.", "Nearly. NEARLY.", "It keeps moving.", "I've run out of blue. I'm using up the brown."],
	"Newlywed": ["It's just like the postcard! It's the same SIZE!", "He's gone back for the camera! He's gone back TWICE!", "We're going to come every year! It doesn't take LONG!"],
}

const FACTS := [
	"New York's biggest park isn't nature. They built it. Every hill. They dynamited it into looking natural.",
	"An oak can live a thousand years. It spends the first three hundred growing up. I'm ahead of schedule.",
	"A sunflower follows the sun when it's young. When it's older it picks a side and stays there. My grandfather did that, with a chair.",
	"A tomato's a fruit. The Supreme Court said it was a vegetable. In 1893. For taxes.",
	["@Groundskeeper", "They used to picnic in graveyards. Before there were parks. Whole families, with a ham."],
	["@Woman With Three Leashes", "Everybody goes around a park the same way. Nobody decided it. There's no sign. I went the other way once, and I met everybody."],
	["@Kid With A Clipboard", "The jungle gym was invented by a man who wanted kids to understand the fourth dimension. It's in the patent."],
	["@Man With One Tomato", "They thought tomatoes were poison for two hundred years. It was the plates."],
	["@Old Man At The Board", "The first chess machine beat everybody in Europe. There was a man inside it. There's ALWAYS a man inside it."],
	["@Falls Painter", "Niagara's been turned off. Twice. Once by ice, and once by the army."],
]

## On the stones. [shape, name, what it says]. One line of nine or ten letters fits; the rest he reads out.
const STONES := [
	[0, "WILFRED\nBEAMISH", ["\"WILFRED BEAMISH. HE FIXED IT.\" It doesn't say what. It's clean. There's fresh flowers.", "He's in good hands."]],
	[1, "THE\nTUTTLES", "\"MR. AND MRS. TUTTLE. STILL NOT TALKING ABOUT THE CAR.\" They've each got their own side."],
	[2, "PRUDENCE\nFOGG", "\"PRUDENCE FOGG. I WAS LOOKING FOR THAT.\" She's underneath a pair of glasses. They're stone."],
	[0, "CAPT. R.\nFISK", "\"CAPTAIN R. FISK. LOST AT SEA. FOUND AT SEA. RETIRED.\" You can't even smell it from here. He'd had enough."],
	[1, "MILFORD\nFINCH", "\"MILFORD FINCH. INVENTOR.\" There's a button on it. ...I'm not PRESSING it. ...I pressed it. It played a tune. It was a nice tune."],
	[3, "BUSTER", "\"BUSTER. GOOD BOY.\" It's the biggest one in the row. As it SHOULD be."],
	[0, "MISS\nWINTERS", "\"MISS WINTERS. SHE TAUGHT US ALL TO READ THIS.\"   ...That's a good one. That one got me."],
	[2, "E. GRUBB", "\"E. GRUBB. MAGICIAN.\" It's got a date. It's got a second date. Then it's got a THIRD one."],
	[1, "NOBODY", "\"RESERVED FOR NOBODY IN PARTICULAR.\" Everybody walks around it a little faster."],
	[0, "WANDA'S\nOVEN", "\"HERE LIES WANDA'S FIRST OVEN. 21 YEARS OF PIE.\" There's a little stone pie. People leave forks."],
]
## The ones with nobody left to visit: what he finds under the ivy.
const FORGOTTEN := [
	[0, "EDWINA\nMARSH", [["Norb", "\"EDWINA MARSH. RAN THE SWITCHBOARD. NEVER LISTENED IN.\""], ["Norb", "Forty years, and she never listened in. She's the best of us."]]],
	[1, "TOBIAS\nREED", [["Norb", "\"TOBIAS REED. LAMPLIGHTER.\""], ["Norb", "He walked this whole town every night, and left it brighter. And nobody's left a light on for him."], ["Norb", "...I'll have a word with the lantern."]]],
	[2, "PEARL\nOSGOOD", [["Norb", "\"PEARL OSGOOD. SHE SAW SOMETHING.\""], ["Norb", "..."], ["Norb", "I believe you, Pearl."]]],
	[1, "A. MOLE", [["Norb", "\"ALFRED MOLE. LIVED AT HOME. HAD A WONDERFUL TIME.\""], ["Norb", "Well, there you go."]]],
	[0, "A FRIEND", [["Norb", "It doesn't have a name. It just says \"A FRIEND\"."], ["Norb", "That'd do me."]]],
]
