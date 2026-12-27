class_name CvTown
extends RefCounted
## City hall, the courthouse and its lockup, the fire station, the hospital, the bus station, the community center, the senior
## center, the power station, the water plant, four schools and a football field. What they look like is in cv_parts.gd.
##
## street() puts them where the map wants them. CvTown.build(p, "hall", x, z) puts one down, grounds and all: (x, z) is the north west corner of its plot, and the south edge of the
## plot is the sidewalk. How big the plots are is CvTown.PLOTS. It goes before p.finish().
##
## Five of them have a room he can go into, with somebody in it, and opening hours. All the rest of those is closed off, and so are
## the others, all day and all night (closed.gd). The schools are for children, and he stays on the sidewalk. The field's anybody's.
##
## Extras.box("civic"): t_<name> how far through what somebody says, k_<id> what he's said of a thing, form how many forms he's
## handed in, number his ticket at city hall, and turn when it comes up.

const PLOTS := {"hall": Vector2i(38, 18), "court": Vector2i(28, 15), "fire": Vector2i(20, 15), "hosp": Vector2i(28, 18), "bus": Vector2i(34, 14), "rec": Vector2i(24, 14), "old": Vector2i(13, 13),
	"water": Vector2i(32, 13), "power": Vector2i(32, 14), "elem": Vector2i(34, 20), "mid": Vector2i(28, 20), "high": Vector2i(42, 19), "pre": Vector2i(14, 14), "field": Vector2i(56, 23)}

## body: the building, inside its plot. room: the part he can go in, inside the building. doors: along its south side, from the plot's
## edge. windows: [from, how many]. stands: where whoever's there is, inside the building, and which way they face.
const INFO := {
	"hall": {"name": "City Hall", "body": [4, 2, 30, 10], "c": "d2c6a8", "p": 13, "room": [10, 3, 10, 7], "floor": ["b8ac94", 5], "paint": ["6a7a6a", 17], "doors": [14, 15], "door_c": "5a3a24", "windows": [[11, 2], [17, 2]],
		"who": {"Roberta": [15.0, 3.7, 0]}, "hours": [8, 17], "shut": "\"CITY HALL. 8 TO 5.\" The government goes home? Then who's got it at night?"},
	"hosp": {"name": "The hospital", "body": [1, 2, 26, 12], "c": "d4d6cc", "p": 14, "room": [5, 5, 10, 7], "floor": ["a8b8b4", 14], "paint": ["c0d0c8", 0], "doors": [9, 10], "door_c": "5a9a9a", "windows": [[6, 2], [12, 2]],
		"who": {"Nurse Ginny": [8.0, 6.0, 0]}, "hours": [0, 24], "shut": ""},
	"bus": {"name": "The bus station", "body": [1, 3, 22, 9], "c": "d8ccb0", "p": 14, "room": [3, 2, 12, 7], "floor": ["a89a88", 5], "paint": ["c8a878", 14], "doors": [8, 9], "door_c": "b04a3a", "windows": [[4, 3], [11, 3]],
		"who": {"Virgil": [5.4, 3.0, 0]}, "hours": [5, 24], "shut": "\"TERMINAL.\" It's shut. It said that on the DOOR and I still came."},
	"rec": {"name": "The Rec", "body": [1, 2, 22, 10], "c": "b8885c", "p": 2, "room": [1, 3, 10, 7], "floor": ["b0844e", 1], "paint": ["d0b888", 0], "doors": [5, 6], "door_c": "3a6a7a", "windows": [[2, 2], [8, 2]],
		"who": {"Lucille": [8.6, 5.4, 330]}, "hours": [9, 21], "shut": "\"THE REC. BACK AT NINE.\" There's a kayak class in there somewhere. In the dark."},
	"old": {"name": "Golden Hours", "body": [1, 1, 11, 8], "c": "c8b8a8", "p": 9, "rc": "6a5a6a", "roof": "gable", "room": [0, 0, 11, 8], "floor": ["9a7a5a", 4], "paint": ["d0b0a0", 8], "doors": [5], "door_c": "7a5a8a", "windows": [[1, 3], [7, 3]],
		"who": {"Morty": [2.1, 4.3, 90, "sit"], "Alma": [5.9, 4.3, 270, "sit"]}, "hours": [7, 20], "shut": "\"GOLDEN HOURS, 7 TO 8.\" They're all in bed. It's the only place in town that agrees with nobody but the sun."},
	"court": {"name": "The courthouse", "body": [1, 1, 25, 10]}, "fire": {"name": "Station 1", "body": [1, 1, 18, 10]},
	"water": {"name": "The water works", "body": [1, 1, 30, 10]}, "power": {"name": "Pudding Power & Light", "body": [1, 1, 29, 10]},
	"elem": {"name": "Tapioca Elementary", "body": [1, 1, 32, 10]}, "mid": {"name": "Crumble Middle", "body": [1, 2, 26, 10]}, "high": {"name": "The high school", "body": [2, 1, 38, 12]}, "pre": {"name": "Little Dippers", "body": [1, 1, 11, 8]},
}
## Whose ground each is on, and how far along.
const GROUND := {"hall": ["city_hall", 5], "hosp": ["hospital", 11], "court": ["courthouse", 8], "fire": ["fire", 2], "rec": ["community", 1], "old": ["senior", 1], "bus": ["buses", -10], "mid": ["middle", 16], "pre": ["preschool", 5],
	"water": ["water", 8], "power": ["power", 9], "elem": ["elementary", 13], "high": ["high", 9]}
const NAMES := {"Roberta": "e8b878", "Nurse Ginny": "8ad8d0", "Virgil": "e8907a", "Lucille": "a8d878", "Morty": "a8b8e8", "Alma": "e8a8d0"}
const LOOKS := {
	"Roberta": {"skin": "7a5038", "hair": "4a4448", "hair_style": "updo", "top": "8a5a3a", "pat": 4, "legs": "3a3634", "glasses": "c8a040", "tie": "e8dcc0", "jowl": 0.5, "tall": 0.95, "belly": 0.4},
	"Nurse Ginny": {"skin": "e0ac90", "hair": "8a4426", "hair_style": "updo", "dress": "5a9a9a", "badge": true, "tall": 0.97},
	"Virgil": {"skin": "c89070", "hair": "c8c4bc", "hair_style": "tufts", "beard": "tache", "top": "8a3a34", "legs": "2a2c38", "tie": "2a2c38", "belly": 0.6, "hat": "cap", "hat_c": "8a3a34", "jowl": 0.7, "tall": 1.0},
	"Lucille": {"skin": "a86a48", "hair": "1e1a1e", "hair_style": "tail", "top": "4a8a6a", "print": "ffe08a", "legs": "3a4a6a", "shoes": "f0f0f0", "tall": 0.96},
	"Morty": {"skin": "e6c0a6", "hair": "e0dcd6", "hair_style": "tufts", "top": "5a6a9a", "pat": 16, "legs": "8a7a5a", "glasses": "3a3a44", "belly": 0.5, "jowl": 0.8, "tall": 0.93},
	"Alma": {"skin": "c89a78", "hair": "e8e4e8", "hair_style": "curlers", "dress": "a85a8a", "pat": 4, "glasses": "e8c84a", "jowl": 0.6, "tall": 0.88}}

const TALK := {
	"Roberta": [
		[["Norb", "I'd like to speak to whoever's in charge."], ["Roberta", "Of what?"], ["Norb", "All of it."], ["Roberta", "That's Thursdays."]],
		[["Norb", "What's down that hallway?"], ["Roberta", "Zoning."], ["Norb", "It's dark."], ["Roberta", "It's residential."]],
		[["Roberta", "I've been at this window for thirty one years. I've seen nine flags."], ["Norb", "Who changes the flags?"], ["Roberta", "Wind, mostly."]],
		[["Norb", "The clock on the roof says twenty to twelve."], ["Roberta", "It's right twice a day."], ["Norb", "I've checked. It's right once. It's got no idea about the other one."], ["Roberta", "...There's a form for that."]]],
	"Nurse Ginny": [
		[["Nurse Ginny", "What seems to be the trouble?"], ["Norb", "Nothing. I came to see if YOU'RE all right."], ["Nurse Ginny", "...That's not on the form."], ["Norb", "And?"], ["Nurse Ginny", "My feet hurt."]],
		[["Norb", "How long's the wait?"], ["Nurse Ginny", "Are you sick?"], ["Norb", "No."], ["Nurse Ginny", "Then it's very long."]],
		[["Norb", "Do you get many people who've been taken?"], ["Nurse Ginny", "Taken sick?"], ["Norb", "Taken up."], ["Nurse Ginny", "We had a man fall off a roof."], ["Norb", "That's the wrong direction."]],
		[["Nurse Ginny", "You're the boy who swallowed the radio dial."], ["Norb", "I was six. It was for the reception."], ["Nurse Ginny", "Your mother still brings us a pie on the day."]]],
	"Virgil": [
		[["Virgil", "Where to?"], ["Norb", "Where does it go?"], ["Virgil", "Route 9."], ["Norb", "And from HERE?"], ["Virgil", "Oh, it doesn't stop here. You want the stop on Gravy Boulevard."], ["Norb", "Then what's THIS?"], ["Virgil", "This is the station."]],
		[["Norb", "Those two buses never move."], ["Virgil", "Those are the spares."], ["Norb", "There's only ONE bus. You've got more spares than buses."], ["Virgil", "That's what makes it reliable."]],
		[["Virgil", "Lost and found's in the back. We've got nine umbrellas and a left ski."], ["Norb", "Anybody ever come for the ski?"], ["Virgil", "Fella came in with the right one. Said it wasn't his."]],
		[["Virgil", "I drove the Number 9 for twenty two years. Then they gave me a chair."], ["Norb", "Do you miss it?"], ["Virgil", "I lean, on the corners."]]],
	"Lucille": [
		[["Lucille", "Hi! Are you here for beginners' kayak?"], ["Norb", "There's no water."], ["Lucille", "That's what makes it beginners'."]],
		[["Norb", "What have you got for somebody who doesn't like groups?"], ["Lucille", "There's a group for that. Thursdays."], ["Norb", "How many people go?"], ["Lucille", "None, so far. It's going really well."]],
		[["Lucille", "Do you have a skill you could teach?"], ["Norb", "I can tell what's wrong with a radio by the smell."], ["Lucille", "I'll put you down for \"Other\"."], ["Norb", "...Who else is in Other?"], ["Lucille", "A man who does owls."]],
		[["Lucille", "Your mom's in my Friday class."], ["Norb", "What class?"], ["Lucille", "\"Letting Go.\" It's pottery."], ["Norb", "...What's she making?"], ["Lucille", "A very big mug. She says you'll know."]]],
	"Morty": [
		[["Morty", "Don't tell me what she's got."], ["Norb", "I can't SEE what she's got."], ["Morty", "That's just what somebody would say who'd seen what she's got."]],
		[["Morty", "We've been playing this hand since March."], ["Norb", "Whose TURN is it?"], ["Morty", "If I knew that, son, I'd be winning."]],
		[["Morty", "I was in the navy."], ["Norb", "Did you ever see anything unexplained?"], ["Morty", "Ohio. From the sea."]]],
	"Alma": [
		[["Alma", "He's bluffing. He bluffs with his ears."], ["Norb", "...They're going up."], ["Alma", "That's three queens."]],
		[["Alma", "Sit down, dear, you're making the place look busy."], ["Norb", "I can't stay. I'm investigating."], ["Alma", "So was my husband. He was in the garage nine years."], ["Norb", "What did he find?"], ["Alma", "The garage."]],
		[["Alma", "You're Norbert. You used to sit outside the library and tell people it was shut."], ["Norb", "It WAS shut."], ["Alma", "It was, too. Nobody else would've told me, dear."]]]}

## What he says about things, one after the other: [what it's called, how near he has to be, the lines].
const SAYS := {
	"cv_hall_number": ["", 1.2, []], "cv_hall_clerk": ["", 1.2, []],
	"cv_hall_founders": ["Things made of brass", 1.8, ["It's a list of everybody who's ever given the town a bench. There's fourteen names, and nine benches.", "\"IN MEMORY OF THE FIRST CITY HALL. AND THE SECOND.\" They're not going to say what happened."]],
	"cv_hall_dark": ["A hallway", 2.6, ["There's no light on down there. I asked for the switch. She said there's a form.", "It just goes black. Either it's a very long hallway, or it's a very short one, painted."]],
	"cv_hall_fountain": ["The fountain", 3.0, ["It's a pudding, with water coming out of it. It's five feet high. That's a foot more than the actual falls.", "Thirty four cents, a button, and a token for a car wash. People want things. It's all in there."]],
	"cv_hall_out": ["City Hall", 2.4, ["Two floors, a dome, and six columns. Two of the columns aren't touching anything. I put my HAND in.", "Twenty to twelve. It's ALWAYS twenty to twelve. That's twenty minutes to lunch, forever. Somebody planned that."]],
	"cv_court_out": ["The courthouse", 2.6, ["People sit on those steps with a folder and look at their shoes. I brought a folder once, to fit in.", "\"JUSTICE FOR ALL, 9 TO 12.\" I'm a two o'clock person. There's nothing for me here.", "I got a jury letter once. I wrote back forty pages. They wrote back one word."]],
	"cv_court_jail": ["The lockup", 2.2, ["It's the county's. The Sheriff's got one cell. They've got a whole row. He's never said he's jealous.", "The windows are nine feet up. You can't see out. You can't see in. That's just a wall with ideas."]],
	"cv_court_park": ["No parking", 1.6, ["\"NO PARKING. THIS MEANS THE JUDGE.\" There's oil on the ground. There's a LOT of oil.", "It's the only sign in town with a second sign under it. The second one says \"REALLY\"."]],
	"cv_fire_out": ["The fire engine", 3.4, ["That's the engine. It's got a hose, a bell, and a hatchet. It doesn't have any firemen. Upper Pudding's got the fireman. She's got a bicycle.", "It's got its nose out the door, like a dog in a car. It wants to go.", "\"STATION 1.\" There isn't a two. I've asked where two is. They said, \"What two?\""]],
	"cv_fire_tower": ["The tall bit", 2.2, ["That's for drying the hoses. Forty feet of tower, for laundry. And they call ME odd.", "You could see my house from up there. You could see everybody's. They SAY it's hoses."]],
	"cv_hosp_out": ["The ambulance", 2.6, ["It says \"OW\" on it. Not \"AMBULANCE\". They had to pay by the letter.", "There's a plaid blanket in it. And a very small second blanket. I think they do cats."]],
	"cv_hosp_dark": ["The way to the rooms", 2.4, ["It's lights out down there. People are getting better. I'm going to stand here and be quiet about it.", "I was in there once, for a night. They woke me up at 5 a.m. to give me gelatin. I've never felt so LOOKED after."]],
	"cv_hosp_eyes": ["An eye chart", 1.8, ["E. F, P. T, O, Z. ...It's not a word. I've had people on it for years.", "I can read the bottom line. It says \"PRINTED IN OHIO\"."]],
	"cv_hosp_mag": ["Magazines", 1.6, ["The newest one's from 1994. \"WILL COMPUTERS CATCH ON?\" The crossword's done. In green.", "\"TEN SIGNS YOU MAY BE A HYPOCHONDRIAC.\" I've got nine. I'm not WORRIED about nine."]],
	"cv_bus_board": ["Departures", 2.2, ["\"9. ROUTE 9. LEAVES FROM: NOT HERE.\" At least they're honest.", "There's room for twelve buses on it. They've used one line. The rest is places they don't want us to go."]],
	"cv_bus_spares": ["The spare buses", 3.2, ["They're both the Number 9. Neither of them's the one I get. So there's THREE nines. That's twenty seven.", "They've got cobwebs on the wheels. The spider's got a bus. I don't have a bus."]],
	"cv_bus_clock": ["Two clocks", 1.8, ["\"HERE.\" \"THERE.\" They say the same time. So where's there?", "The one that says \"THERE\" has moved. By a minute. I'm writing down which minute."]],
	"cv_rec_board": ["Bulletin board", 1.8, ["\"MONDAY: KAYAK, DRY. THURSDAY: PEOPLE WHO DON'T LIKE GROUPS. SATURDAY: OWLS.\" That's three things I'd nearly go to.", "\"LOST: ONE YOGA. IF FOUND, STAY CALM.\"", "\"BEGINNERS' YODELING HAS MOVED. FURTHER AWAY.\""]],
	"cv_rec_kayak": ["A kayak, for beginners", 2.2, ["It's a rowboat. On a floor. There's tape around it, where the lake would be.", "Somebody's put a rubber fish by it. For the REALISM."]],
	"cv_rec_gym": ["The gym", 2.4, ["It's dark in there. I can hear a ball. ...It's stopped. Now it knows I'M here.", "Gyms. I know what goes on in gyms. ROPE goes on."]],
	"cv_rec_wall": ["A mural", 2.6, ["Six people, holding hands. The one on the end's got nobody to hold. I stood next to him for a bit.", "None of them have got faces. That's either ART, or the bell rang."]],
	"cv_old_tv": ["The television", 1.7, ["It's a show about people who fix up houses. Everybody in here's shouting at the grout.", "The volume goes up to forty. It's on forty one."]],
	"cv_old_puzzle": ["A jigsaw puzzle", 1.6, ["It's a thousand pieces, and it's all sky. I put one in. There was a gasp.", "There's one piece missing. Nobody's looking at anybody."]],
	"cv_old_porch": ["Rocking chairs", 1.8, ["Two chairs. They're both still going. There's nobody IN them. ...They only just went in. It's fine.", "You can see the whole street from here. I'd get a lot DONE on this porch."]],
	"cv_water_gate": ["The water works", 2.6, ["Everything we drink goes around in there, very slowly, being LOOKED at. I drink soda. I don't know who's watching that.", "There's a sign. \"CLEAR ENOUGH.\" I've never seen a sign SHRUG before.", "It's shut. It's always shut. At some point that stops being a door and it's just a wall with a handle."]],
	"cv_power_gate": ["The power station", 2.6, ["It hums. It's a B flat. So's the streetlight outside my window. They're talking.", "\"DANGER OF DEATH.\" You can't argue with that. That's just LIFE, on a sign.", "Three chimneys. Only two of them smoke. So what's the third one for? It's for balance. They TOLD me that. They told me quickly."]],
	"cv_tower_gate": ["The other water tower", 2.6, ["There's two. That one's for the water. So what's in the one by the bowling?", "It's got \"SPARE\" on it. Nobody's that worried about water."]],
	"cv_elem_gate": ["The elementary school", 2.4, ["I went here. It was bigger. EVERYTHING was bigger. I'm going to look at it from the sidewalk, like a normal person.", "They've put their pictures in the windows. It's all suns. With faces. They've noticed it too.", "It's shut to people my size. That's how it SHOULD be. I never liked it when somebody tall came in."]],
	"cv_mid_gate": ["The middle school", 2.4, ["Three years. I ate lunch with the school bell. Next to it. We had an understanding.", "\"CRUMBLE MIDDLE.\" It's named after Mr. Crumble. It's also a description.", "I'm not going in. There's nothing in there I left behind. There's a hat. They can KEEP it."]],
	"cv_high_gate": ["The high school", 2.6, ["It's shut. It's been shut for years. Nobody's told the football team.", "\"CLOSED. GO SPOONS.\" It's the only school I know with no students and a mascot."]],
	"cv_high_spoon": ["Spoony", 3.0, ["That's Spoony. He's the mascot. He's got FISTS. I don't know what cereal did to him.", "His eyes follow you. That's just good painting. ...He's got better eyebrows than me."]],
	"cv_pre_gate": ["The preschool", 2.2, ["\"LITTLE DIPPERS.\" There's eight stars up there. The Big Dipper's got seven. Somebody that small, and they've already found another one.", "They have a nap at two. All of them. On purpose. It's the best run place in town."]],
	"cv_field_score": ["The scoreboard", 3.6, ["\"SPOONS 0, THEM 61.\" They've never changed it. They say it's stuck. It's never been WRONG, either.", "Nobody's come close to that since. That's a record. They should be proud."]],
	"cv_field_mid": ["The fifty", 1.8, ["I've never been out here. It's a lot of lawn. You can hear yourself being looked at.", "I ran a yard. I did it in about a second. There's ninety nine more. I'll let somebody else have those."]],
	"cv_field_seat": ["The bleachers", 2.4, ["I came to one game. I'd brought a book. A man asked me who I was here for. I said the book.", "Four rows. There's gum under the third. It's older than Kiran."]]}

## What he hands in at city hall. [what it's called, what's said].
const FORMS := [
	["A request to see the sky budget", [["Roberta", "Number %d. ...That's you, hon. What have you got?"], ["Norb", "One request. To see the SKY budget."], ["Roberta", "Four dollars."], ["Norb", "To SEE it?"], ["Roberta", "No, hon. That's the budget."]]],
	["A complaint about a bird", [["Roberta", "Number %d."], ["Norb", "It's about a bird. It's been outside my window since April."], ["Roberta", "Is it doing anything?"], ["Norb", "That's the complaint."], ["Roberta", "I'll put \"loitering\"."]]],
	["A change of address", [["Roberta", "Number %d. Moving?"], ["Norb", "No. I want it to say \"Lower Level\". It says \"c/o his mother\"."], ["Roberta", "...Well, I can do \"Garden Suite\"."], ["Norb", "There's a garden?"], ["Roberta", "There's a window. That's how they do it in the city."]]],
	["A form asking for more forms", [["Roberta", "Number %d."], ["Norb", "I've run out of forms. This is a form for that."], ["Roberta", "Now, where did you get THIS one?"], ["Norb", "I'd kept it back."], ["Roberta", "Hon, I've worked with people for thirty years who couldn't think of that."]]],
	["A thank you letter", [["Roberta", "Number %d. What's this one?"], ["Norb", "It isn't a form. It's just a letter. It says you've been very fast."], ["Roberta", "..."], ["Roberta", "I've got to file that. I don't know where that goes."], ["Norb", "What do you usually do with them?"], ["Roberta", "I've never had one."], ["Roberta", "I'm putting it on the wall, hon."]]]]
const WAIT := 45.0 # seconds till his number's up
const NEWS := {"civic": {"when": ["card", 8], "in": "pudding", "thing": "cv_hall_out", "say": ["City Hall", "It's got a dome and a waiting room. You can take a number."], "c": "e8b878"}}
const FACTS := ["Every city hall's got a clock on it, so that you know how long you've been waiting.", "There's more water in a water tower than in a cloud. That's why the tower's on legs. A cloud's only got to hold a bit.", "Firemen used to have horses. When there was a fire, the horses knew the way. They knew. Before anybody TOLD them.",
	"They took the word \"terminal\" and they put it on a BUILDING, and they told people to go and wait in it.", ["@Roberta", "She's got nine stamps. One of them just says \"HM\"."], ["@Virgil", "He's punched a hole in every ticket for ten years. Nobody's asked where the HOLES go."], ["@Nurse Ginny", "Nurses walk five miles a day. Indoors. They never get anywhere. It's the same as me."],
	["@Lucille", "A community center's just a basement with a sign."], ["@Morty", "There are more ways to shuffle a deck of cards than there are atoms in the world. And he's STILL got the same hand."]]
const PLACES := {"cv_row": {"door": "cv_hall", "notes": []}} # only for the tests: one of each, three streets of them


static func box() -> Dictionary: return Extras.box("civic")
static func num(k: String) -> int: return int(box().get(k, 0))
static func u(id: String, more := {}) -> Dictionary: return {"id": id, "name": SAYS[id][0], "look": SAYS[id][2][0], "reach": SAYS[id][1]}.merged(more, true)


# ================================================================ putting one down

static func build(p: Place, id: String, x: int, z: int, yard := Rect2i()) -> void:
	var here: Dictionary = p.get_meta("civic", {})
	here[id] = Vector2i(x, z)
	p.set_meta("civic", here)
	if INFO.has(id): _building(p, id, x + int(INFO[id].body[0]), z + int(INFO[id].body[1]))
	_grounds(p, id, x, z, yard)


static func _building(p: Place, id: String, x: int, z: int) -> void:
	var i: Dictionary = INFO[id]
	var w: int = i.body[2]
	var d: int = i.body[3]
	var h := "cv_" + id
	if i.has("room"):
		var r: Array = i.room
		p.house(h, x, z, w, d, {"c": i.c, "p": i.p, "rc": i.get("rc", "5a5854"), "roof": i.get("roof", "flat")})
		p.room(h, i.name, x + r[0], z + r[1], r[2], r[3], Color(i.floor[0]), i.floor[1], Color(i.paint[0]), i.paint[1])
		if r[1] > 0: Closed.area(p, h, Rect2i(x, z, w, r[1]))
		if r[0] > 0: Closed.area(p, h, Rect2i(x, z + r[1], r[0], d - r[1]))
		if r[0] + r[2] < w: Closed.area(p, h, Rect2i(x + r[0] + r[2], z + r[1], w - r[0] - r[2], d - r[1]))
		for q: int in i.doors: p.door(x + q, z + d, 0, {"id": h + "_door%d" % q, "name": i.name, "c": i.door_c})
		for q: Array in i.windows: p.window(x + q[0], z + d, 0, q[1])
		if id == "old": p.window(x + w, z + 2, 1, 3)
		var mid: float = x + (i.doors[0] + i.doors[-1] + 1) / 2.0
		p.spots[h] = Vector3(mid, 0, z + d + 1.0)
		p.spots[h + "_in"] = Vector3(mid, 0, z + d - 1.2)
		for q: float in ([0.28, 0.72] if r[2] > 9 else [0.5]): p.put("tube", x + r[0] + r[2] * q, z + r[1] + r[3] * 0.5, 0, {"lc": "fff0d8", "e": 1.4}, {"free": true})
		_inside(p, id, x, z)
	else: # nobody's getting in, and nobody's seeing through it
		p.houses[h] = {"rect": Rect2i(x, z, w, d), "o": {"roof": "none"}, "lines": [], "roof": null} # for his map
		if id == "water": p.houses[h].o["body"] = Rect2i(0, 0, 9, 7) # the rest of it's yard
		if id == "power": p.houses[h].o["body"] = Rect2i(0, 2, 16, 8)
		var solid: Array = {"court": [[0, 0, 16, 10], [16, 1, 9, 8]], "water": [[0, 0, 9, 7], [11, 1, 19, 9]], "power": [[0, 2, 16, 8], [17, 3, 12, 6]], "elem": [[0, 0, 32, 9]], "high": [[0, 0, 24, 11], [24, 0, 14, 12]]}.get(id, [[0, 0, w, d]])
		for q: Array in solid:
			var see: bool = q[0] > 0 and id in ["water", "power"] # tanks and wires
			p.block(Vector3(x + q[0] + q[2] / 2.0, 0, z + q[1] + q[3] / 2.0), Vector3(q[2], 1, q[3]))
			if see: continue
			for a: int in q[2]:
				for k: int in [q[1], q[1] + q[3]]: p.edges[Vector3i(x + q[0] + a, z + k, 0)] = {"kind": "wall", "house": ""}
			for a: int in q[3]:
				for k: int in [q[0], q[0] + q[2]]: p.edges[Vector3i(x + k, z + q[1] + a, 1)] = {"kind": "wall", "house": ""}
			p.set_meta("closed", p.get_meta("closed", []) + [Rect2i(x + q[0], z + q[1], q[2], q[3])])
	var n := p.put("cv_house", x, z - 0.4, 0, {"b": id}, {"free": true, "y": CvParts.UP})
	var lit := Kit.prop("cv_lit", {"b": id}) # goes where the building goes
	lit.visible = false
	(lit as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	n.add_child(lit)
	p.set_meta("cv_lamps", p.get_meta("cv_lamps", []) + [lit])


static func _post(p: Place, x: float, z: float, r := 0.5) -> void: p.block(Vector3(x, 0, z), Vector3(r, 1, r))


static func _inside(p: Place, id: String, x: int, z: int) -> void:
	match id:
		"hall":
			p.put("cv_glass", x + 15.0, z + 4.6, 0, {"w": 9.8, "c": "6a4a34"}, {"id": "cv_hall_clerk", "name": "Clerk's window", "reach": 1.3})
			p.things.cv_hall_clerk.at = Vector3(x + 15.0, 0, z + 5.1)
			p.put("cv_dark", x + 12.2, z + 3.06, 0, {"t": "ZONING"}, u("cv_hall_dark", {"free": true}))
			p.put("board", x + 17.6, z + 3.06, 0, {"t": "NOW SERVING", "w": 2.6, "h": 0.5, "y": 2.2, "px": 0.26, "c": "26282e", "tc": "ff9a5a"}, {"free": true})
			p.put("cv_wall", x + 17.2, z + 8.8, 0, {}, {"id": "cv_hall_number", "name": "Take a number", "reach": 1.2})
			p.put("picture", x + 10.08, z + 6.4, 90, {}, u("cv_hall_founders", {"free": true}))
			Closed.door(p, "cv_hall_mayor", x + 10, z + 7, 1, {"name": "The mayor's office", "t": "MAYOR", "c": "5a3a24", "says": ["\"MAYOR. PLEASE KNOCK.\" I knocked. He didn't say \"come in\". He's never said anything.", "That's just the door they SHOW people."]})
			p.put("pew", x + 12.6, z + 9.3, 180)
			p.put("plant", x + 19.4, z + 9.4)
			p.put("plant", x + 10.7, z + 9.4)
		"hosp":
			p.put("bar", x + 8.0, z + 7.0, 0, {"w": 3.4, "c": "5a9a9a"})
			p.put("stool", x + 10.4, z + 6.4, 0, {}, {"id": "wv_desk", "name": "The stool behind the desk", "reach": 1.3})
			p.put("cv_dark", x + 12.4, z + 5.06, 0, {"t": "WARDS", "c": "5a9a9a"}, u("cv_hosp_dark", {"free": true}))
			p.put("notice", x + 5.08, z + 8.0, 90, {"t": "E\nF P\nT O Z", "px": 0.24, "w": 0.8, "h": 1.0}, u("cv_hosp_eyes", {"free": true}))
			p.put("waitbench", x + 13.6, z + 9.0, 270)
			p.put("waitbench", x + 7.0, z + 11.3, 180)
			p.put("coffee", x + 11.6, z + 8.6, 90, {}, u("cv_hosp_mag"))
			p.put("vending", x + 5.6, z + 10.0, 90, {"c": "3a6a8a"}, {"id": "bt_hosp", "name": "Vending machine", "look": "Crackers, gum, and a get well card. The card's sold out."})
			p.put("plant", x + 14.5, z + 11.4)
		"bus":
			p.put("cv_glass", x + 5.4, z + 3.9, 0, {"w": 4.4, "c": "8a3a34"})
			p.put("notice", x + 10.6, z + 2.06, 0, {"w": 3.4, "h": 1.1, "c": "1c1e24", "tc": "ffb050", "px": 0.3, "t": "9  ROUTE 9\nNOT HERE", "f": "pc"}, u("cv_bus_board", {"free": true}))
			p.put("clock", x + 13.2, z + 2.0, 0, {}, u("cv_bus_clock", {"free": true}))
			p.put("clock", x + 14.0, z + 2.0, 0, {}, {"free": true})
			for q: float in [5.0, 6.6]: p.put("pew", x + 12.2, z + q, 180)
			p.put("pew", x + 5.0, z + 7.6, 180)
			p.put("suitcase", x + 13.9, z + 6.6, 20)
			p.put("vending", x + 3.6, z + 6.0, 90, {"c": "b04a3a"}, {"id": "bt_bus", "name": "Vending machine", "look": "Somebody's scratched \"B7 LIES\" on the glass. There isn't a B7."})
			p.put("drinker", x + 8.6, z + 2.4, 0)
		"rec":
			p.put("cork", x + 2.6, z + 3.06, 0, {}, u("cv_rec_board", {"free": true}))
			p.put("cv_dark", x + 9.8, z + 3.06, 0, {"t": "GYM"}, u("cv_rec_gym", {"free": true}))
			p.put("desk", x + 7.0, z + 4.6, 0)
			p.put("rowboat", x + 3.4, z + 6.0, 90, {}, {"id": "wv_kayak", "name": "A kayak, for beginners", "reach": 2.2})
			p.put("chair", x + 9.8, z + 8.6, 270)
			p.put("chair", x + 9.8, z + 7.4, 270)
			p.put("drinker", x + 5.6, z + 3.4, 0)
			p.put("plant", x + 1.6, z + 9.4)
		"old":
			p.put("tv", x + 8.4, z + 0.5, 0, {}, u("cv_old_tv"))
			p.put("armchair", x + 7.4, z + 2.9, 180, {"c": "8a5a6a"})
			p.put("armchair", x + 9.4, z + 2.9, 180, {"c": "5a7a6a"})
			p.put("chair", x + 2.1, z + 4.3, 90)
			p.put("chair", x + 5.9, z + 4.3, 270)
			p.put("cv_cards", x + 4.0, z + 4.3, 0, {}, {"id": "wv_table", "name": "The card table", "reach": 1.4})
			p.put("chair", x + 4.0, z + 3.2, 0)
			p.put("table", x + 9.4, z + 5.6, 0, {"w": 1.6, "d": 1.0}, u("cv_old_puzzle"))
			p.put("piano", x + 2.4, z + 0.6, 0)
			p.put("bigshelf", x + 5.2, z + 0.5, 0, {"w": 1.2, "of": "books", "n": 2, "c": "6a4a34"})
			p.put("plant", x + 0.6, z + 7.4)


# ---------------------------------------------------------------- what's round them

static func _fence(p: Place, x0: float, z0: float, x1: float, z1: float, o := {}) -> void:
	var n := maxf(absf(x1 - x0), absf(z1 - z0))
	p.put("cv_fence", (x0 + x1) / 2, (z0 + z1) / 2, 0 if z0 == z1 else 90, {"n": n}.merged(o))


static func _hedge(p: Place, x: float, z: float, n: float) -> void: p.put("hs_fence", x, z, 0, {"kind": "hedge", "n": n, "c": "45613a"})


## Fenced all the way around, with a spot at the gate to look in from. The two by Skillet Road are looked at from the north.
static func _yard(p: Place, id: String, x: int, z: int, more := {}, all := Rect2i()) -> void:
	var q: Vector2i = PLOTS[id]
	var north := id in ["water", "power"]
	_fenced(p, Rect2(x, z, q.x, q.y) if all.size.x == 0 else Rect2(all), Vector3(x + q.x / 2.0, 0, z - 0.8 if north else z + q.y + 0.8), more)
	p.put("cv_spot", x + q.x / 2.0, z - 0.1 if north else z + q.y + 0.1, 0, {}, u("cv_%s_gate" % id, {"free": true}))
	p.spots["cv_" + id] = Vector3(x + q.x / 2.0, 0, z - 0.9 if north else z + q.y + 0.9)


static func _fenced(p: Place, r: Rect2, out: Vector3, more := {}) -> void:
	var a := r.position + Vector2(0.2, 0.3)
	var b := r.end - Vector2(0.2, 0.3)
	for k: float in [a.y, b.y]: _fence(p, a.x, k, b.x, k, more)
	for k: float in [a.x, b.x]: _fence(p, k, a.y, k, b.y, more)
	p.pens.append({"in": r, "out": out, "shut": true})


static func _grounds(p: Place, id: String, x: int, z: int, yard := Rect2i()) -> void:
	var w: int = PLOTS[id].x
	var d: int = PLOTS[id].y
	var walk := Places.WALK
	match id:
		"hall":
			p.ground(x, z + 12, w, d - 12, walk, 14)
			p.ground(x + 15, z + 12, 8, d - 12, walk.lightened(0.1), 13)
			for i in 6: _post(p, x + 14.0 + i * 2.0, z + 13.3)
			p.put("cv_fountain", x + 7.4, z + 15.0, 0, {}, u("cv_hall_fountain"))
			p.put("cv_flag", x + 28.4, z + 15.0)
			p.put("bench", x + 31.6, z + 13.2, 0)
			p.put("bench", x + 35.0, z + 13.2, 0)
			for k: float in [2.0, 36.2]: p.put("tree", x + k, z + 14.4, 0, {"n": int(k) % 7, "s": 0.85})
			for k: float in [6.4, 31.6]: p.put("flowerbed", x + k, z + 12.6, 0, {"w": 3.0})
			p.put("cv_spot", x + 25.4, z + 13.6, 0, {}, u("cv_hall_out", {"free": true}))
		"court":
			p.ground(x, z + 11, w, d - 11, walk, 14)
			for i in 4: _post(p, x + 5.3 + i * 2.467, z + 12.3)
			p.put("cv_spot", x + 9.0, z + 11.5, 0, {}, u("cv_court_out", {"free": true}))
			p.put("cv_spot", x + 21.5, z + 10.3, 0, {}, u("cv_court_jail", {"free": true}))
			p.put("sign", x + 18.0, z + 13.8, 0, {"t": "NO PARKING", "w": 1.9, "h": 0.6, "y": 1.1, "px": 0.3, "c": "a83a30"}, u("cv_court_park"))
			p.put("bush", x + 2.4, z + 12.0)
			p.put("bush", x + 15.6, z + 12.0)
			p.put("car", x + 24.0, z + 12.8, 90, {"c": "d8d4c4", "police": 1})
			p.spots["cv_court"] = Vector3(x + 9.0, 0, z + 14.0)
		"fire":
			p.ground(x, z + 11, w, d - 11, Color("8a8780"), 13)
			for k: float in [2.0, 6.6, 11.6]: p.ground(x + int(k), z + 11, 3, d - 11, Color("a8a49a"), 13)
			p.block(Vector3(x + 8.4, 0, z + 11.8), Vector3(2.4, 1, 1.9))
			p.put("cv_spot", x + 8.4, z + 13.0, 0, {}, u("cv_fire_out", {"free": true}))
			p.put("cv_spot", x + 17.4, z + 11.6, 0, {}, u("cv_fire_tower", {"free": true}))
			p.put("hydrant", x + 1.0, z + 14.0)
			p.put("bench", x + 13.8, z + 11.7, 0)
			p.spots["cv_fire"] = Vector3(x + 11.0, 0, z + 14.0)
		"hosp":
			p.ground(x, z + 14, w, d - 14, Color("7c7a74"), 7)
			p.ground(x + 6, z + 14, 10, d - 14, walk, 13)
			for k: float in [6.9, 15.1]: _post(p, x + k, z + 16.6, 0.4)
			p.put("cv_ambulance", x + 24.0, z + 16.0, 90, {}, u("cv_hosp_out"))
			p.put("bush", x + 2.0, z + 15.0)
			p.put("bush", x + 4.0, z + 15.0)
			p.put("bench", x + 17.8, z + 14.9, 0)
		"bus":
			p.ground(x, z + 12, w, d - 12, walk, 13)
			p.ground(x + 23, z, w - 23, d, Color("4a4a4e"), 7)
			for k: float in [25.0, 29.6]: p.put("bus", x + k, z + 9.0, 0, {}, u("cv_bus_spares") if k > 26 else {})
			p.put("cv_spot", x + 25.0, z + 13.4, 0, {}, {"id": "wv_bus", "name": "The spare bus with its door open", "reach": 1.6, "free": true})
			for k: float in [26.0, 32.4]: _post(p, x + k, z + 5.8, 0.4)
			p.put("bench", x + 20.0, z + 12.7, 0)
			p.put("newsbox", x + 6.0, z + 12.6)
		"rec":
			p.ground(x, z + 12, w, d - 12, walk, 13)
			p.put("cv_spot", x + 18.0, z + 12.5, 0, {}, u("cv_rec_wall", {"free": true}))
			p.put("bench", x + 11.4, z + 12.6, 0)
		"old":
			p.ground(x, z + 9, w, d - 9, Color("66793f"), 6)
			p.ground(x + 6, z + 9, 1, d - 9, walk, 13)
			p.put("cv_rocker", x + 9.0, z + 10.0, 0, {}, u("cv_old_porch"))
			p.put("cv_rocker", x + 10.4, z + 10.0, 0, {"c": "a8b8a8"})
			p.put("flowerbed", x + 3.4, z + 9.7, 0, {"w": 3.0})
			p.put("sign", x + 1.7, z + 12.2, 0, {"t": "GOLDEN\nHOURS", "w": 1.9, "h": 1.0, "y": 0.9, "px": 0.42, "c": "7a5a8a"})
			p.put("mailbox", x + 7.8, z + 12.4, 0, {"c": "7a5a8a"})
			p.put("bush", x + 4.6, z + 11.6, 0, {"flowers": "d87a9a"})
		"water", "power":
			p.ground(x, z, w, d, Color("84807a") if id == "power" else Color("8c8c84"), 13)
			_yard(p, id, x, z, {"sharp": 1})
			p.put("sign", x + w - 5.0, z - 0.5, 0, {"t": "DANGER" if id == "power" else "KEEP OUT", "w": 1.7, "h": 0.6, "y": 1.0, "px": 0.34, "c": "a83a30"})
		"elem":
			p.ground(x, z + 10, w, d - 10, Color("6e8a48"), 6)
			p.ground(x + 15, z + 10, 4, d - 10, walk, 13)
			p.ground(x + 21, z + 12, 10, 6, Color("5a5a5e"), 7)
			_yard(p, id, x, z, {"c": "7a9ab0"}, yard)
			p.put("cv_flag", x + 12.6, z + 14.0, 0, {"c": "3a6a9a"})
			p.put("cv_court", x + 22.0, z + 14.0, 0, {}, {"free": true})
			p.put("swing", x + 4.6, z + 15.4, 0, {"bare": 1})
			p.put("hoop", x + 30.0, z + 12.6, 0)
			p.put("bench", x + 9.0, z + 12.0, 0)
			for k: float in [2.0, 8.6]: p.put("tree", x + k, z + 17.4, 0, {"n": int(k), "s": 0.8})
		"mid":
			p.ground(x, z + 12, w, d - 12, Color("748f4c"), 6)
			p.ground(x + 12, z + 12, 5, d - 12, walk, 13)
			_yard(p, id, x, z)
			p.put("cv_letters", x + 7.0, z + 17.0, 0, {"t": "NO RUNNING\nNO STANDING", "px": 0.34})
			p.put("bench", x + 20.0, z + 14.0, 0)
			p.put("bench", x + 22.9, z + 14.0, 0)
			for k: float in [3.0, 25.6]: p.put("tree", x + k, z + 15.0, 0, {"n": int(k) % 7, "s": 0.9})
		"high":
			p.ground(x, z + 12, w, d - 12, Color("6a8446"), 6)
			p.ground(x + 11, z + 12, 6, d - 12, walk, 13)
			p.ground(x + 26, z + 13, 14, d - 13, walk, 13)
			p.put("cv_letters", x + 7.4, z + 16.0, 0, {"t": "CLOSED\nGO SPOONS", "px": 0.44})
			p.put("cv_spot", x + 14.0, z + 13.0, 0, {}, u("cv_high_gate", {"free": true}))
			p.put("cv_spot", x + 30.3, z + 13.8, 0, {}, u("cv_high_spoon", {"free": true}))
			p.put("cv_flag", x + 19.6, z + 15.6, 0, {"c": "8a3a34"})
			for k: float in [2.6, 23.4]: p.put("tree", x + k, z + 15.2, 0, {"n": int(k) % 7})
			for k: float in [6.0, 21.6]: _hedge(p, x + k, z + 12.9, 6.0)
			p.put("bench", x + 36.6, z + 13.8, 0)
			p.spots["cv_high"] = Vector3(x + 14.0, 0, z + 17.0)
		"pre":
			p.ground(x, z + 9, w, d - 9, Color("7a9a4e"), 6)
			p.ground(x + 6, z + 9, 2, d - 9, Color("d8b878"), 14)
			for q: Array in [[x + 0.4, x + 5.9], [x + 8.1, x + w - 0.4]]: p.put("hs_fence", (q[0] + q[1]) / 2, z + d - 0.35, 0, {"kind": "picket", "n": q[1] - q[0], "c": "e8e0d0"})
			for k: float in [0.4, w - 0.4]: p.put("hs_fence", x + k, z + 11.4, 90, {"kind": "picket", "n": 4.5, "c": "e8e0d0"})
			p.put("hs_fence", x + 7.0, z + d - 0.35, 0, {"kind": "picket", "n": 2.0, "c": "4a8a6a"})
			p.pens.append({"in": Rect2(x, z + 9, w, d - 9), "out": Vector3(x + 7.0, 0, z + d + 0.8), "shut": true})
			p.put("hs_y_sandbox", x + 3.2, z + 11.6)
			p.put("slide", x + 10.6, z + 11.4, 90)
			p.put("cv_spot", x + 7.0, z + d + 0.1, 0, {}, u("cv_pre_gate", {"free": true}))
			p.spots["cv_pre"] = Vector3(x + 7.0, 0, z + d + 0.9)
		"field": _field(p, x, z)


## A hundred yards of it, more or less. Mostly less.
static func _field(p: Place, x: int, z: int) -> void:
	p.ground(x, z, 56, 23, Color("6a8446"), 6)
	for i in 10: p.ground(x + 8 + i * 4, z + 5, 4, 14, Color("6f9348") if i % 2 else Color("5f8440"), 6)
	for k: int in [4, 48]: p.ground(x + k, z + 5, 4, 14, Color("9a4a3a"), 6)
	p.put("cv_pitch", x, z, 0, {}, {"free": true})
	p.put("cv_goal", x + 3.4, z + 12.0)
	p.put("cv_goal", x + 52.6, z + 12.0)
	for k: float in [18.6, 28.0, 37.4]: p.put("bleachers", x + k, z + 2.0, 0, {"w": 9.0}, u("cv_field_seat") if k == 28.0 else {})
	p.put("cv_score", x + 47.0, z + 2.4, 0, {}, u("cv_field_score"))
	for k: float in [8.0, 43.4]: p.put("cv_mast", x + k, z + 1.6)
	p.put("cv_spot", x + 28.0, z + 12.0, 0, {}, u("cv_field_mid", {"free": true}))
	p.put("bench", x + 24.0, z + 20.6, 180)
	p.put("bench", x + 32.0, z + 20.6, 180)
	p.spots["cv_field"] = Vector3(x + 28.0, 0, z + 14.0)


## In town. Where each of them goes on the ground it's been given (Streets.GROUNDS), from the north west corner of that. What's left over
## is lawn, trees and parking.
static func street(p: Place) -> void:
	for id: String in ["hall", "hosp", "court", "fire", "rec", "old", "bus", "mid", "pre", "water", "power", "elem", "high"]:
		var name_: String = GROUND[id][0]
		if not Streets.out(name_): continue
		var r: Rect2i = Streets.GROUNDS[name_][0]
		_round(p, id, r)
		var at := Vector2i(r.position.x + int(GROUND[id][1]), r.end.y - PLOTS[id].y)
		build(p, id, at.x, at.y, r if id == "elem" else Rect2i())
		if id == "high": build(p, "field", r.position.x + 2, r.position.y)
	if Streets.out("water_tower"): _tower(p, Streets.GROUNDS.water_tower[0])


## What's beside it and behind it.
static func _round(p: Place, id: String, r: Rect2i) -> void:
	var x := r.position.x
	var z := r.position.y
	var s := r.end.y
	match id:
		"hall":
			for k: float in [2.4, 45.4]: p.put("tree", x + k, s - 6.0, 0, {"n": int(k) % 7})
		"hosp": # somewhere to leave a car
			p.ground(x + 39, z + 2, 11, 16, Color("4a4a4e"), 7)
			for k: float in [4.6, 10.6]: p.put("car", x + 45.0, z + k, 90, {"c": "a84a3a" if k < 5 else "c8b878"})
			for k: float in [2.6, 7.6]: p.put("tree", x + k, s - 5.0, 0, {"n": int(k)})
			p.put("bench", x + 5.0, s - 2.6, 0)
		"court":
			for k: float in [2.4, 6.0]: p.put("tree", x + k, s - 5.0, 0, {"n": int(k) + 2, "s": 0.9})
			var y := Rect2(x + 36, s - 14, 13, 11) # the yard the lockup's got
			p.ground(x + 36, s - 14, 13, 11, Color("8a867c"), 13)
			_fenced(p, y, Vector3(y.get_center().x, 0, s - 1.6), {"sharp": 1})
			p.put("hoop", x + 42.4, s - 12.4, 0)
			p.put("bench", x + 46.0, s - 8.0, 270)
		"fire": p.put("tree", x + 23.4, s - 8.0, 0, {"n": 3})
		"elem": # behind it, where they play kickball
			p.ground(x + 1, z + 1, r.size.x - 2, r.size.y - 2, Color("6e8a48"), 6)
			p.put("cv_diamond", x + 12.0, z + 12.0, 0, {}, {"free": true})
			for q: Array in [[4.0, 40.0], [50.0, 38.0], [56.0, 30.0], [52.0, 12.0], [28.0, 5.0], [5.0, 28.0]]: p.put("tree", x + q[0], z + q[1], 0, {"n": int(q[0]) % 7})
		"mid":
			for q: Array in [[4.0, 9.0], [10.0, 14.0], [49.0, 13.0], [55.0, 8.0]]: p.put("tree", x + q[0], z + q[1], 0, {"n": int(q[0]) % 7})
			p.put("bench", x + 7.0, s - 2.0, 0)
		"pre":
			for q: Array in [[4.0, 6.0], [12.0, 9.0], [20.0, 5.0], [21.6, 20.0]]: p.put("tree", x + q[0], z + q[1], 0, {"n": int(q[0]) % 7, "s": 0.9})
		"high":
			for q: Array in [[3.0, 40.0], [55.0, 38.0]]: p.put("tree", x + q[0], z + q[1], 0, {"n": int(q[0]) % 7})


## The other water tower. The one everybody knows is in the old town.
static func _tower(p: Place, r: Rect2i) -> void:
	var mid := Vector3(r.get_center().x, 0, r.end.y - 9.0)
	var y := Rect2(mid.x - 6, mid.z - 5, 12, 10)
	p.ground(int(y.position.x), int(y.position.y), 12, 10, Color("8c8c84"), 13)
	p.put("cv_tower", mid.x, mid.z)
	_fenced(p, y, Vector3(mid.x, 0, y.end.y + 0.8), {"sharp": 1})
	p.put("cv_spot", mid.x, y.end.y + 0.1, 0, {}, u("cv_tower_gate", {"free": true}))
	for q: Array in [[2.4, 6.0], [17.6, 9.0], [3.0, 23.0]]: p.put("tree", r.position.x + q[0], r.position.y + q[1], 0, {"n": int(q[0])})
	p.spots["cv_tower"] = Vector3(mid.x, 0, y.end.y + 0.9)


## One of each, for the tests.
static func place(key: String, p: Place) -> void:
	if key != "cv_row": return
	p.size_up("cv_row", 134, 114, Places.GRASS, 6)
	for q: Array in [[24, ["hall", "court", "fire", "hosp"]], [46, ["bus", "rec", "old", "pre", "water"]], [78, ["elem", "mid", "high"]], [114, ["field", "power"]]]:
		if q[0] < 114: p.ground(0, q[0] - 4, p.w, 2, Places.WALK, 13)
		var x := 3
		for id: String in q[1]:
			build(p, id, x, q[0] - 4 - PLOTS[id].y)
			x += PLOTS[id].x + 3
	_tower(p, Rect2i(104, 82, 20, 28))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("cv_"): return false
	if kind in ["cv_house", "cv_lit"]:
		CvParts.build(o.b, m, kind == "cv_lit")
		return true
	return CvParts.small(kind, m, o)


# ================================================================ opening hours

## In the first chapters the story says what time it is, so nobody shuts on him.
static func open(id: String) -> bool:
	if not Hours.whole(): return true
	return G.hour >= float(INFO[id].hours[0]) and G.hour < float(INFO[id].hours[1])


static func _within(p: Place, id: String, at: Vector3) -> bool:
	var i: Dictionary = INFO[id]
	var c: Vector2i = p.get_meta("civic")[id]
	return Rect2(c.x + i.body[0] + i.room[0], c.y + i.body[1] + i.room[1], i.room[2], i.room[3]).grow(0.5).has_point(Vector2(at.x, at.z))


## Locks up or opens up. Nobody's ever locked in: they wait till he's gone.
static func _see_to(p: Place, id: String, here: Vector3) -> void:
	var i: Dictionary = INFO[id]
	var c: Vector2i = p.get_meta("civic")[id]
	var in_ := open(id) or _within(p, id, here)
	for who: String in i.who:
		var q: Array = i.who[who]
		if in_ and not p.folk.has(who):
			p.person(who, c.x + i.body[0] + q[0], c.y + i.body[1] + q[1], q[2], q[3] if q.size() > 3 else "stand")
			if id == "hall": p.things["@" + who].reach = 1.9 # through the hole in the glass
			if id in ["bus", "hosp"]: p.things["@" + who].reach = 1.7
		elif not in_ and p.folk.has(who): p.drop(who)
	if in_ == p.has_meta("shut_cv_" + id):
		for q: int in i.doors:
			if in_: p.unlock("cv_%s_door%d" % [id, q])
			else: p.lock("cv_%s_door%d" % [id, q], i.shut)
		if in_: p.remove_meta("shut_cv_" + id)
		else: p.set_meta("shut_cv_" + id, true)


static func people(p: Place) -> void:
	if not p.has_meta("civic") or G.hero != "Norb": return
	var here := Vector3.INF if Game.me == null or Game.me.norb == null or Game.me.place != p else Game.me.norb.position
	for id: String in p.get_meta("civic"):
		if INFO.has(id) and INFO[id].has("who"): _see_to(p, id, here)
	_lights(p)


static func _lights(p: Place) -> void:
	for n: Node3D in p.get_meta("cv_lamps", []): n.visible = G.hour >= 17.5 or G.hour < 6.8


static var _next := 0.0
static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0 or g.place == null or not g.place.has_meta("civic") or g.norb == null or G.hero != "Norb": return
	_next = 1.0
	for id: String in g.place.get_meta("civic"):
		if not INFO.has(id) or not INFO[id].has("who"): continue
		var c: Vector2i = g.place.get_meta("civic")[id]
		if Vector2(g.norb.position.x - c.x, g.norb.position.z - c.y).length() < 60.0: _see_to(g.place, id, g.norb.position)
	_lights(g.place)


# ================================================================ what goes on

static func verb(id: String) -> String:
	if id == "cv_hall_number": return "Take a number" if num("number") == 0 else "Look at the machine"
	if id == "cv_hall_clerk": return "Hand in a form" if num("number") > 0 else "Look through the glass"
	return ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if G.hero != "Norb": return false
	if id.begins_with("@"):
		var who := id.substr(1)
		if not TALK.has(who): return false
		if who == "Roberta" and num("number") > 0 and _up(): await _form(s)
		else:
			await g.talk(Regulars.says(who, TALK[who], int(num("t_" + who)) + 1))
			box()["t_" + who] = num("t_" + who) + 1
		return true
	if id == "cv_hall_number":
		if num("form") >= FORMS.size():
			g.bark(["I've got no more forms. I've been heard. It's a strange feeling.", "I could take a number. Just to HAVE one."][num("k_" + id) % 2])
			box()["k_" + id] = num("k_" + id) + 1
		elif num("number") > 0: g.bark("I've got one. %d. I'm next. I'm always next. That's how they KEEP you." % num("number") if not _up() else "It's %d! That's ME! I'm UP!" % num("number"))
		else:
			box()["number"] = 88 + num("form") * 11
			box()["turn"] = G.seconds + WAIT
			Sound.play("paper", -6.0)
			g.bark("%d. \"NOW SERVING %d.\" There's nobody ELSE here." % [num("number"), num("number") - 1])
			G.save()
		return true
	if id == "cv_hall_clerk":
		if num("number") == 0: g.bark("There's a machine. I need a number. I'm not an animal.")
		elif not g.place.folk.has("Roberta"): g.bark("There's nobody there. The number's still counting. It's counting nobody.")
		elif _up(): await _form(s)
		else: await g.talk([["Roberta", "Number?"], ["Norb", "%d." % num("number")], ["Roberta", "I'm on %d, hon." % (num("number") - 1)], ["Norb", "WHERE?"], ["Roberta", "Have a seat."]])
		return true
	if SAYS.has(id):
		var l: Array = SAYS[id][2]
		g.bark(l[num("k_" + id) % l.size()])
		box()["k_" + id] = num("k_" + id) + 1
		G.looked[id] = true
		return true
	return false


## The clock in a new game starts over, and he'd wait for ever.
static func _up() -> bool:
	var t := float(box().get("turn", 0.0))
	return G.seconds >= t or t > G.seconds + WAIT + 1.0


static func _form(s: Story) -> void:
	var g := s.g
	var n := mini(num("form"), FORMS.size() - 1)
	var l: Array = FORMS[n][1].duplicate(true)
	l[0][1] = l[0][1] % num("number")
	await g.talk(l)
	Sound.play("stamp" if ResourceLoader.exists("res://sounds/stamp.ogg") else "thud", -4.0)
	box()["form"] = n + 1
	box()["number"] = 0
	g.ui.toast("Filed", "%s. That's %d of %d." % [FORMS[n][0], n + 1, FORMS.size()], Color("e8b878"))
	G.save()


static func left() -> Array: return [["City Hall forms", num("form"), FORMS.size(), "Take a number at City Hall, look around, and hand it in when it's his turn.", "There's a City Hall downtown. You can take a number."]] if Game.me and Game.me.place and (num("form") > 0 or Streets.out("city_hall")) else []


static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: civic, " + t)
	var key := "pudding" if g.get_place("pudding").has_meta("civic") else "cv_row"
	for at: String in [key] if key == "cv_row" else [key, "cv_row"]:
		g.set_hour(10.0, true)
		await g.go(at, "cv_" + str(g.get_place(at).get_meta("civic").keys()[0]))
		var p := g.place
		people(p)
		for id: String in p.get_meta("civic"):
			var to: Vector3 = p.spots["cv_" + id]
			if p.nearest_free(to).distance_to(to) > 0.8 or p.path(g.norb.position, to).is_empty(): bad.call("he can't get to " + id)
			if not INFO.has(id) or not INFO[id].has("who"): continue
			var i: Dictionary = INFO[id]
			var c: Vector2i = p.get_meta("civic")[id]
			var in_: Vector3 = p.spots["cv_%s_in" % id]
			var way := p.path(to, in_)
			if way.is_empty() or way[-1].distance_to(in_) > 0.8: bad.call("he can't get into " + id)
			for who: String in i.who:
				if not p.folk.has(who):
					bad.call("nobody's in at " + id)
					continue
				for n in Regulars.turns(who, TALK[who]) + 1: await s.use("@" + who)
			if i.hours[1] - i.hours[0] >= 24: continue
			g.set_hour(fposmod(i.hours[1] + 0.5, 24.0), true)
			_see_to(p, id, in_)
			if not p.folk.has(i.who.keys()[0]): bad.call("they left him in the dark at " + id)
			_see_to(p, id, Vector3(c.x - 5, 0, c.y))
			if Hours.whole() and p.folk.has(i.who.keys()[0]): bad.call(id + " never shuts")
			g.set_hour(10.0, true)
			_see_to(p, id, Vector3(c.x - 5, 0, c.y))
			if not p.folk.has(i.who.keys()[0]) or p.doors.any(func(q: Dictionary) -> bool: return q.id.begins_with("cv_" + id) and q.lock != ""): bad.call(id + " never opens again")
		for id: String in p.things.keys():
			if id.begins_with("cv_") and not id.contains("_door"):
				await s.use(id)
				await s.use(id)
	for n in FORMS.size():
		box()["number"] = 0
		box()["form"] = n
		await s.use("cv_hall_number")
		if num("number") == 0: bad.call("no number")
		await s.use("cv_hall_clerk")
		if num("form") != n: bad.call("he was served before his turn")
		box()["turn"] = G.seconds - 1.0
		await s.use("cv_hall_clerk")
		if num("form") != n + 1 or num("number") != 0: bad.call("a form went nowhere")
	if g.busy != 0: bad.call("he's stuck")
