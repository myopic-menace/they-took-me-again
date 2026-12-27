class_name RealDays
extends RefCounted
## Norb's watch. In town it's always October, but his watch runs on the real date: whatever day it is for whoever's playing.
## On twenty four days of the year it beeps, he tells everybody what day it is, and they go along with it. At Christmas they
## get the lights out, and it snows. The days he's been up for are marked on a calendar between the radio and The Board.
## Kept in Extras.box("realdays"): "seen" {day: the year}, "said" {who: the date they last said something}, "gift" the year,
## "up" the last night he noticed how late it was out there.
## Nothing depends on any of it, and there's no medal and no hat: nobody should have to wait a year to finish something.

const KEEPS := ["realdays"]
const FACTS := [
	"There've been years with no February 30th in them. ALL of them. Except in Sweden. In 1712 they had one.",
	"In 1582 they skipped ten days. October 4th, then October 15th. Somebody's got my ten days.",
	"A day isn't 24 hours. It's four minutes short. They round it UP so you won't ask.",
	"The Romans had a month that was just leftovers. They'd put it in when February got tired.",
	["basement", "My watch came out of a cereal box. It's never been wrong. It's only ever been DISAGREED with."],
	"Every year has at least one Friday the 13th. Some have three. Nobody's been able to stop it.",
]
## In the order of the year: [id, when, what it's called]
const YEAR := [
	["newyear", "JAN 1", "New Year's Day"], ["groundhog", "FEB 2", "Groundhog Day"], ["valentine", "FEB 14", "Valentine's Day"], ["leap", "FEB 29", "Leap Day"],
	["pi", "MAR 14", "Pi Day"], ["pat", "MAR 17", "St. Patrick's Day"], ["fools", "APR 1", "April Fools' Day"], ["earth", "APR 22", "Earth Day"],
	["mom", "MAY, SUN", "Mother's Day"], ["dad", "JUN, SUN", "Father's Day"], ["longday", "JUN 21", "The Longest Day"], ["saucer", "JUL 2", "World UFO Day"],
	["fourth", "JUL 4", "The Fourth of July"], ["moonday", "JUL 20", "Moon Landing Day"], ["cats", "AUG 8", "Cat Day"], ["lefty", "AUG 13", "Left Handers' Day"],
	["pirate", "SEP 19", "Talk Like A Pirate Day"], ["hallow", "OCT 31", "Halloween"], ["clocks", "NOV, SUN", "The Clocks Go Back"], ["thanks", "NOV, THU", "Thanksgiving"],
	["eve", "DEC 24", "Christmas Eve"], ["xmas", "DEC 25", "Christmas Day"], ["lastday", "DEC 31", "New Year's Eve"], ["friday", "ANY", "Friday the 13th"],
]
const FIXED := {"01-01": "newyear", "02-02": "groundhog", "02-14": "valentine", "02-29": "leap", "03-14": "pi", "03-17": "pat", "04-01": "fools", "04-22": "earth",
	"06-21": "longday", "07-02": "saucer", "07-04": "fourth", "07-20": "moonday", "08-08": "cats", "08-13": "lefty", "09-19": "pirate", "10-31": "hallow",
	"12-24": "eve", "12-25": "xmas", "12-31": "lastday"}
## The ones that move: the month, which one of them (0 is Sunday), and how many of those into it.
const MOVES := {"mom": [5, 0, 2], "dad": [6, 0, 3], "clocks": [11, 0, 1], "thanks": [11, 4, 4]}

## say: when the watch beeps. town: what people make of it, once each. note: what he's written on the calendar.
const DAYS := {
	"newyear": {"note": "New year. Same robe.", "say": ["The watch says January first. It's a whole new year.", "I've made one resolution. It's to stop making resolutions. I've already BROKEN it."],
		"town": {"Mom": "Happy New Year, sweetie! Did you make a resolution? I put \"air the basement\" down for you.", "Wanda": "New year, sugar? Then it's a new pie. It's the same pie. But it's got a new attitude.",
			"Sheriff Buckley": "Happy New Year, son. No arrests so far. It's my best year yet.", "Regular Steve": "HAPPY NEW YEAR. I ALSO WENT AROUND THE SUN. I DID NOT GET OUT.",
			"Mrs. Hendershot": "January first, is it? I'll need a new notebook. I've been saving one with a cat on it.", "Kiran": "Happy New Year, dude. I'm going to finish a game this year. Like, one.",
			"Dot": "New year. The hot dogs aren't. But the year is.", "Ms. Quill": "Happy New Year, Mr. Plunkett. Your fines have had a birthday.", "Gus": "Year's in.", "Brad": "New year, new me, bro. I'm keeping the old hair."}},
	"groundhog": {"note": "It saw its shadow. It also saw me.", "say": ["It's February second. There's a man in a top hat asking a rodent about the weather.", "And nobody's laughing. They're writing it down. And I'm the odd one."],
		"town": {"Mom": "Is it Groundhog Day? Did he see his shadow? You never see yours, hon, you've got to go OUT for that.", "Wanda": "Groundhog Day, sugar? Didn't you tell me that already? ...Didn't you tell me that already?",
			"Sheriff Buckley": "A groundhog's got a better record than the weather man. Mind you, so's my knee.", "Regular Steve": "THE SMALL MAN IN THE GROUND HAS SPOKEN. I THOUGHT WE WERE NOT MEANT TO MENTION HIM."}},
	"valentine": {"note": "One card. It was from Mom. It had a coupon in it.", "say": ["February fourteenth. It's the day everybody gets a card with a HEART on it.", "A heart doesn't look like that. I've seen the diagrams. Who are they protecting?"],
		"town": {"Mom": "I left you a card, sweetie. It says \"from a secret admirer\". It's from me. I didn't want you to worry.", "Wanda": "Happy Valentine's, sugar. That one's got a cherry in the middle. Don't read into it.",
			"Sheriff Buckley": "I got a card, son. It's not signed. I've dusted it. It's Wanda's. Don't say anything.", "Regular Steve": "I HAVE GIVEN MY WIFE A HEART. SHE ASKED WHOSE. IT WAS CHOCOLATE. WE LAUGHED, IN THE USUAL WAY.",
			"Ms. Quill": "Somebody has put a valentine in the returns slot. It's overdue, but I'll allow it.", "Mrs. Hendershot": "Eleven envelopes on this street this morning, Norbert. I know who sent nine."}},
	"leap": {"note": "The day that isn't there. I was IN it.", "say": ["February twenty ninth. It's not real! They only let it out once every four YEARS!", "Whatever happens today, nobody can prove it. The paperwork doesn't have the box."],
		"town": {"Mom": "A whole extra day! You could clean the basement, hon. It'd be like it never happened.", "Wanda": "Extra day, sugar? Nobody's paying me extra for it. I'll be sitting down for some of it.",
			"Sheriff Buckley": "My sergeant was born on the 29th. He retired at sixteen.", "Regular Steve": "THERE IS A SPARE DAY. WE HAVE A SPARE DAY ALSO. WE KEEP IT IN THE GARAGE."}},
	"pi": {"note": "3.14159. It goes on. Like me.", "say": ["March fourteenth. Three, fourteen. That's the number that never ends and never repeats.", "It's also what it's like asking Mother about her day."],
		"town": {"Wanda": "It's PIE day? Sugar, I've been getting ready for that my whole life.", "Mom": "Pie day! Well, isn't that nice. There ought to be one for meatloaf.",
			"Ms. Quill": "Pi Day, Mr. Plunkett. We have a book of it. It's just the digits. It's been borrowed twice. Both times by you.", "Regular Steve": "THREE POINT ONE FOUR. I KNOW THE REST. I AM TOLD IT IS NOT A THING TO SAY OUT LOUD."}},
	"pat": {"note": "Wore green. It was the robe. It's always been a bit green.", "say": ["It's March seventeenth. Everybody's wearing green, and they PINCH you if you don't.", "It's a uniform. With a penalty. I've read about places like that."],
		"town": {"Wanda": "Pie's green today, sugar. It's lime. It was lime yesterday too.", "Mom": "You've got green on, that's lovely. ...No, hon, don't scratch it.",
			"Sheriff Buckley": "I put green in the coffee, for St. Patrick's. It's gone gray. Don't drink it.", "Regular Steve": "TODAY EVERYBODY IS PRETENDING TO BE GREEN. I HAVE NEVER FELT SO RELAXED."}},
	"fools": {"note": "Trusted nobody. So, a Tuesday.", "say": ["April first. The one day of the year they ADMIT they're lying to you.", "I don't believe anything until midnight. That's the rule. I also don't believe that."],
		"town": {"Mom": "There's a spider on you! ...No there isn't. Oh, your face. No, there is, hold still.", "Wanda": "We're out of pie. ...April Fools, sugar! Breathe. BREATHE. It's right there.",
			"Sheriff Buckley": "You're under arrest, son. ...Got you. ...You put your hands up awful fast.", "Regular Steve": "I AM AN ALIEN. ...APRIL FOOLS. ...YOU ARE NOT WRITING THAT DOWN, ARE YOU.",
			"Brad": "Bro, your hat's on backwards. ...It's ROUND, bro.", "Mrs. Hendershot": "I haven't seen a thing all day, Norbert. APRIL FOOLS. I've got four pages."}},
	"earth": {"note": "It's nice. I live there.", "say": ["It's April twenty second. It's Earth Day.", "It's a day for the planet. Nobody else's planet's got a day. Or they have, and nobody's TOLD us."],
		"town": {"Mom": "Earth Day! I've turned a light off. It was yours. Were you using it?", "Wanda": "I'm saving the planet, sugar. I washed one napkin.",
			"Gus": "It's good dirt.", "Regular Steve": "HAPPY BIRTHDAY TO THE EARTH. IT DOES NOT LOOK FOUR BILLION. IT LOOKS THREE."}},
	"mom": {"note": "Got her flowers. She knew whose garden.", "say": ["It's Mother's Day. It says so. On my wrist.", "Mother does everything for me. I'm going to do something for her. I'm going to go upstairs."],
		"town": {"Mom": "Oh, sweetie. You came up. On your own. You don't need to get me a thing. ...Is that from Mrs. Hendershot's garden?", "Wanda": "Mother's Day, sugar. I've put a slice by for yours. You carry it flat.",
			"Mrs. Hendershot": "There's a tulip gone, Norbert. I'm putting it down as \"for a good cause\".", "Sheriff Buckley": "Have you called your mother? You LIVE there? Then have you gone up the stairs?"}},
	"dad": {"note": "Father's Day. I polished his workbench.", "say": ["It's Father's Day.", "I'm not going to make a thing of it. I'm just going to go and look at the workbench for a minute."],
		"town": {"Mom": "I know what day it is, hon. I've made his favorite. We'll have it anyway. It's meatloaf. It was always meatloaf.", "Wanda": "This one's on the house, sugar. No reason. Eat your pie.",
			"Gus": "Cards are three dollars now. For a dad.", "Regular Steve": "MY SON HAS GIVEN ME A TIE. I HAVE PUT IT WITH THE OTHERS. I DO NOT KNOW WHAT THEY ARE FOR, BUT THEY ARE FROM HIM."}},
	"longday": {"note": "The longest day. I slept through the first half.", "say": ["June twenty first. It's the longest day of the year.", "It isn't any longer. It's twenty four hours. It just doesn't get dark. It's a mower salesman's Christmas."],
		"town": {"Mom": "Longest day of the year! You could get some sun, hon. Just a bit. Just your hands.", "Wanda": "I've been on my feet since five, sugar. You don't have to tell ME it's the longest day.",
			"Mrs. Hendershot": "Fifteen hours of daylight, Norbert. I've had to start a second pen. There's just so much to see.", "Regular Steve": "THE SUN IS STAYING LATE. I HAVE OFFERED IT A SNACK."}},
	"saucer": {"note": "World UFO Day. Nobody else came. That we KNOW of.", "say": ["July second. World UFO Day. This is it. This is my Christmas.", "Everybody looks up today. One day a year I'm not strange. I'm festive."],
		"town": {"Mom": "Happy Saucer Day, sweetie! I got you a paper plate. You can draw the windows on.", "Wanda": "UFO Day, sugar? I've put an egg on the ceiling fan. That's about as good as I can do.",
			"Sheriff Buckley": "World Swamp Gas Day. Same to you, son.", "Regular Steve": "THERE IS NOTHING UP THERE TODAY. I CALLED AHEAD. I MEAN, I LOOKED.",
			"Mrs. Hendershot": "I've had the binoculars pointing UP all morning, Norbert. I've missed two arguments. I hope you're happy.", "Brad": "UFO Day. Cute. I've got nine debunks going out, bro. It's my Super Bowl."}},
	"fourth": {"note": "The Fourth. Loud. Free. Loud.", "say": ["It's the Fourth of July. Everybody goes outside after dark and looks at the sky.", "And that's the one night they fill it with smoke. You tell ME what they're covering up."],
		"town": {"Mom": "Happy Fourth, hon! I've got you a sparkler. You're allowed one. Remember the curtain.", "Wanda": "Red, white and blueberry, sugar. Two dollars. Freedom isn't free, and neither's the ice cream.",
			"Sheriff Buckley": "No fireworks in town limits. I've got them all in my trunk. It's a safety matter. Nine o'clock, behind the diner.", "Regular Steve": "HAPPY INDEPENDENCE. I ALSO LEFT SOMEWHERE."}},
	"moonday": {"note": "July 20, 1969. I've got notes.", "say": ["July twentieth. 1969. A man stepped on the moon.", "And it's been funny with us ever since."],
		"town": {"Mom": "I watched it with your grandmother. She said it needed dusting.", "Wanda": "Whole diner was in here for it, sugar. Before my time. They still talk about the pie.",
			"Sheriff Buckley": "They went. I saw it on TV. You saw it on TV as well, son. No. Don't start.", "Regular Steve": "ONE SMALL STEP. HE LEFT THE FLAG THERE. PEOPLE ARE ALWAYS LEAVING THINGS."}},
	"cats": {"note": "Told the cat. He knew.", "say": ["August eighth. It's International CAT Day.", "It isn't for them. It's by them."],
		"town": {"Mom": "I gave the Commander a whole can. He looked at me like it was about time.", "Wanda": "There's one asleep on the pie case, sugar. I'm not moving it. It's had a harder week than me.",
			"Mrs. Hendershot": "Five cats past the window before lunch, Norbert. In a line. I've written \"parade?\"", "Regular Steve": "I SALUTED A CAT. IT DID NOT SALUTE BACK. IT OUTRANKS ME."}},
	"lefty": {"note": "Left Handers' Day. The socks know.", "say": ["August thirteenth. It's Left Handers' Day.", "So it's one day for them. And three hundred and sixty four for the right. Who's keeping count? Somebody with a right hand."],
		"town": {"Mom": "You were left handed till you were four, hon. Then you just stopped using it.", "Wanda": "I pour with both, sugar. You try carrying six plates and see if you've got a favorite.",
			"Sheriff Buckley": "I'm left handed. The holster isn't. I've been lucky, son.", "Regular Steve": "WHICH ONE IS LEFT. I HAVE BEEN MEANING TO ASK SINCE I GOT THEM."}},
	"pirate": {"note": "Said \"arr\" once. By accident. I stubbed a toe.", "say": ["September nineteenth. It's Talk Like A Pirate Day.", "I won't be doing it. ...ARR. That was the stairs. That doesn't count."],
		"town": {"Mom": "Shiver me timbers, Norbert! Take the trash out! ...ARR.", "Wanda": "What'll it be, matey? There. That's all you're getting. I've got my pride.",
			"Sheriff Buckley": "No swords, no planks, and no parrots over ten pounds. Otherwise, arr.", "Regular Steve": "I ALSO HAVE A SHIP. ...A PIRATE ONE. IN THIS GAME WE ARE ALL PLAYING. ARR.",
			"Dot": "Arr. That's nine doubloons for the gas."}},
	"hallow": {"note": "Went as myself. Won second prize.", "say": ["My watch and the town agree. It's October. It's the thirty first. It's Halloween.", "One night a year I can walk down this street and people say \"nice costume\"."],
		"town": {"Mom": "I've got the big bowl out, hon. They're for the children. ...I counted them. I've got a number in my head.", "Wanda": "Nice costume, sugar. ...I know. I know. It gets me every year.",
			"Sheriff Buckley": "There's nine little sheriffs out there tonight. I had to go and stand behind the cruiser. One of them gave me a ticket.", "Regular Steve": "I AM DRESSED AS AN ALIEN. IT TOOK NO TIME AT ALL.",
			"Mrs. Hendershot": "Twenty six trick or treaters, Norbert. Two of them were tall. One was the Sheriff.", "Kiran": "Boo, dude. That's it. That's all I've got. It's been a long shift."}},
	"clocks": {"note": "I've had the same hour twice. I wasted both of them.", "say": ["The clocks went back. It was two in the morning, and then it was ONE in the morning.", "They took an hour in the spring. They kept it all summer. What did they use it for?"],
		"town": {"Mom": "I changed all the clocks, hon. Not the microwave. Nobody can do the microwave.", "Wanda": "Extra hour, sugar. I spent it asleep. Best tip I've had all year.",
			"Sheriff Buckley": "Somebody robbed the Gulp at 1:30 last night. Or they didn't yet. I've got two reports.", "Regular Steve": "I HAVE AN HOUR LEFT OVER. WHERE DOES IT GO. I HAVE PUT IT IN THE FREEZER."}},
	"thanks": {"note": "Seconds. Thirds. There's no word for the next one.", "say": ["It's Thanksgiving. It's always a Thursday. So the turkey's had warning.", "I'm thankful for the basement. And the door on it. And who's on the other SIDE of the door."],
		"town": {"Mom": "Happy Thanksgiving, sweetie! It's a turkey. I've SHAPED it like a turkey. It's meatloaf.", "Wanda": "I'm thankful for you, sugar. You're forty percent of the pie business.",
			"Sheriff Buckley": "I'm thankful it's quiet. ...Why'd you make that face, son? What have you done?", "Regular Steve": "I AM THANKFUL FOR EVERYTHING. I MADE A LIST. IT IS A LIST OF EVERYTHING.",
			"Mrs. Hendershot": "I'm thankful for sheer curtains, Norbert. And for you. You never close yours.", "Gus": "Turkeys got out.", "Dot": "We're open. We're always open. I'm thankful for the chair."}},
	"eve": {"note": "Christmas Eve. They put the lights up. I only MENTIONED it.", "say": ["My watch just beeped. It's December twenty fourth. It's Christmas Eve.", "The town's calendar says October. But the town's calendar's run by the town.", "I trust the watch. It came out of a CEREAL box. It's got nothing to gain."],
		"town": {"Mom": "Christmas Eve? Is it? Well, if your watch says so, sweetie. ...I'll get the boxes down. I'll call around and tell everybody.", "Wanda": "Your mom called, sugar. Christmas Eve, she says. I've put a hat on the pie.",
			"Sheriff Buckley": "I hear it's Christmas Eve. I've put the lights on the car, son. They were already on the car. But now they're festive.", "Regular Steve": "IT IS THE NIGHT THE FAT MAN COMES DOWN THE PIPE. I HAVE LEFT HIM A SANDWICH AND A WAY OUT.",
			"Mrs. Hendershot": "I had October down, Norbert. I've crossed it out. I used pen. I hope you're sure.", "Kiran": "Dude, it's Christmas Eve? I haven't gotten anybody anything. ...Do you want a cable?",
			"Dot": "Christmas Eve. That's when they all come in for batteries. I'd better find the batteries.", "Ms. Quill": "Merry Christmas Eve, Mr. Plunkett. You may talk at a normal volume. Until five.",
			"Gus": "Cows know. They've gone all quiet.", "Brad": "Christmas Eve? It's nowhere near, bro. ...Okay, it's snowing. I can explain the snow. Give me a minute."}},
	"xmas": {"note": "Christmas. There was one under the tree with my name on it.", "say": ["It's December twenty fifth. It's Christmas.", "I'm not getting excited. I'm thirty four. I'm just going to look under the tree. For SECURITY reasons."],
		"town": {"Mom": "Merry Christmas, sweetie! There's something under the tree down there. Go on. I'm not looking. I'm looking.", "Wanda": "Merry Christmas, sugar. Pie's free today. Don't tell the pie.",
			"Sheriff Buckley": "Merry Christmas, son. I got slippers. I'm wearing them. Don't look down.", "Regular Steve": "MERRY CHRISTMAS. I HAVE BEEN GIVEN A SWEATER WITH A DEER ON IT. I HAVE NAMED HIM. HE IS WARM.",
			"Mrs. Hendershot": "Merry Christmas, Norbert. Everybody's in. Every light on the street's on. I've written \"nice\".", "Kiran": "Merry Christmas, man. Everybody I sold a game to is calling me. It's ALL batteries.",
			"Dot": "Merry Christmas. Out of batteries.", "Ms. Quill": "Merry Christmas, Mr. Plunkett. I've forgiven one of your fines. You'll never know which.",
			"Gus": "Merry Christmas. Gave the cows a carrot. EACH.", "Brad": "Merry Christmas, bro. I got my mom a debunking. She cried. ...I'm going to go and get her something else."}},
	"lastday": {"note": "The last one. I stayed up. I'm ALWAYS up.", "say": ["It's December thirty first. It's the last day. Of the year.", "At midnight all the numbers change at once. One night they won't. And I'll be watching."],
		"town": {"Mom": "New Year's Eve! I'm going to stay up this year, hon. I'm going to see it in. ...What time does it start?", "Wanda": "Last pie of the year, sugar. I've been saying that since noon.",
			"Sheriff Buckley": "If you hear a bang at midnight, that's me. It's a party popper. Don't call me about it.", "Regular Steve": "THE YEAR IS RUNNING OUT. DO NOT WORRY. THEY ALWAYS HAVE ANOTHER ONE.",
			"Mrs. Hendershot": "I've filled the notebook, Norbert. On the last page. On the last day. I underlined the whole year.", "Kiran": "I'm watching the ball drop, dude. Nine TVs. Nine balls. It's a lot of ball.",
			"Dot": "I'm working midnight. I'll do the countdown. I've got a register, it's basically the same thing.", "Gus": "Going to bed at eight. It'll come without me."}},
	"friday": {"note": "Friday the 13th. Nothing happened. That's what WORRIES me.", "say": ["It's Friday the thirteenth. Nobody touch anything. Nobody walk under anything.", "I broke a mirror in 1997. I've been keeping count. I'm fairly sure I'm out."],
		"town": {"Mom": "Friday the thirteenth? Then be careful on the stairs, hon. ...Be careful on them anyway.", "Wanda": "I spilled the salt, sugar. I threw it over my shoulder. I hit Dale.",
			"Sheriff Buckley": "Black cat, ladder, and a cracked sidewalk, before my first coffee. I just went back and started again.", "Regular Steve": "THIRTEEN IS ONLY A NUMBER. IT IS NOT EVEN ONE OF THE DANGEROUS ONES."}},
}
## What he sees on his wrist, if whoever's playing ought to be in bed.
const LATE := ["My watch says %s. In the morning. And the sun's out. Somebody should LOOK into that.", "It's %s, out there. Whoever's watching this ought to go to bed. ...Who said that?", "%s. In the real world they're all asleep. That's when I do my best noticing.",
	"%s, by the watch. I've been up this late before. I met myself coming back.", "It's %s. Somebody's still up. I can FEEL them being up.", "%s AM. That's not late. That's early, with bad manners."]
const HERE := ["basement", "pudding", "up_town"]
## Once Dad's back, it's a different day.
const HOME := {"note": "Father's Day. He's in.", "say": ["It's Father's Day.", "I know where he is. He's about fourteen feet from here. I'm going to go and STAND near him."],
	"town": {"Mom": "Happy Father's Day, hon! I've made his favorite. He's had two already.", "Dad": "You didn't have to get me anything, son. ...Is that solder? That's GOOD solder.", "Wanda": "Take him a slice, sugar. Tell him he owes me for twenty four years of them.",
		"Gus": "Good day for it.", "Regular Steve": "MY SON HAS GIVEN ME A TIE. I HAVE PUT IT WITH THE OTHERS. I DO NOT KNOW WHAT THEY ARE FOR, BUT THEY ARE FROM HIM."}}
const COUNT := ["TEN.", "NINE.", "EIGHT.", "SEVEN.", "SIX.", "FIVE.", "FOUR.", "THREE.", "TWO.", "ONE."]
## Along the front of the houses on Maple Street and round it: [middle, z of the wall, how wide, one color]
const LIGHTS := [[14.0, 34.2, 12.6], [32.0, 34.2, 10.4], [46.0, 34.2, 8.4], [66.5, 35.2, 13.0, "ffe08a"], [82.0, 35.2, 10.0, "6ab0ff"], [15.0, 63.2, 14.0], [33.0, 61.2, 10.0, "7affa0"]]

static var now_ := "" # for tests: pretend it's this day, "2026-12-24", and this time, "23:59:50"
static var clock_ := ""
static var _beat := 0.0
static var _counted := 99
static var _quiet := 0.0


static func box() -> Dictionary: return Extras.box("realdays")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## The real date. The robot hasn't got one, so that it plays the same game whatever day it is.
static func date(g: Game = Game.me) -> String:
	if now_ != "": return now_
	return "" if g == null or g.robot else Time.get_date_string_from_system()


static func clock() -> String: return clock_ if clock_ != "" else Time.get_time_string_from_system()


## What sort of day it is, or "" for an ordinary one.
static func which(d: String) -> String:
	if d.length() != 10: return ""
	var day := d.right(5)
	if FIXED.has(day): return FIXED[day]
	var q := Time.get_datetime_dict_from_datetime_string(d, true)
	for k: String in MOVES:
		if q.month == MOVES[k][0] and q.weekday == MOVES[k][1] and int((q.day - 1) / 7) + 1 == MOVES[k][2]: return k
	return "friday" if q.weekday == 5 and q.day == 13 else ""


static func today() -> String: return which(date())
static func day(k: String) -> Dictionary: return HOME if k == "dad" and int(G.cases.get("solder", 0)) < 0 else DAYS[k]


## Whether anybody's heard about it yet. Nothing changes in town until he's told them.
static func told() -> bool:
	var k := today()
	return k != "" and str(sub("seen").get(k, "")) == date().left(4)


static func ready_(g: Game) -> bool:
	return G.special == "" and G.hero == "Norb" and Dreams.on == "" and g.place != null and g.place.key in HERE and g.story.at_least("sheriff") \
		and not g.story.now.get("no_cases", false) and not g.story.now.has("tick") and not g.story.now.get("aside", false) and g.guards.is_empty()


static func tick(g: Game, dt: float) -> void:
	_beat -= dt
	if _beat > 0.0: return
	_beat = 0.25
	var k := today()
	_midnight(g, k)
	if k == "" or told():
		_late(g)
		return
	# somewhere quiet, a few seconds after the last thing
	_quiet = _quiet + 0.25 if ready_(g) and g.norb.speed < 5.0 and g.ui.toasts.get_child_count() == 0 and Trouble.ev.is_empty() else 0.0
	if _quiet < 6.0: return
	if k in ["eve", "xmas"] and g.place.key == "pudding" and g.place.inside_house == "" and not _dressed(g.place, k): return # it snows while he's in somewhere, never while he's looking
	_quiet = 0.0
	await tell(g, k)


## The watch goes off.
static func tell(g: Game, k: String) -> void:
	sub("seen")[k] = date().left(4)
	Sound.play("beep", -6.0)
	await g.talk(day(k).say.map(func(w: String) -> Array: return ["Norb", w]))
	if k in ["eve", "xmas"] and not _dressed(g.place, k):
		var here := g.place
		var town := here.key == "pudding"
		g.lock()
		if town: await g.ui.fade(1.0, 0.6) # a whole town's snow doesn't come down between two steps
		if is_instance_valid(here) and g.place == here: people(here)
		if town: # and that place may be gone by now
			await g.get_tree().create_timer(0.4).timeout
			await g.ui.fade(0.0, 0.9)
		g.loose()
	G.save()


## Up past one in the morning, for real. Once a night, and only a word.
static func _late(g: Game) -> void:
	var d := date(g)
	if d == "" or str(box().get("up", "")) == d or not ready_(g): return
	var h := clock().get_slice(":", 0).to_int()
	if h < 1 or h > 4: return
	box()["up"] = d
	var n := int(box().get("nights", 0))
	box()["nights"] = n + 1
	var said := range(LATE.size()).filter(func(i: int) -> bool: return i > 0 or not Hours.dark(g.hour)) # the first is about the sun
	g.bark(LATE[said[n % said.size()]] % ("%d:%s" % [h, clock().get_slice(":", 1)]))


## The last ten seconds of the year.
static func _midnight(g: Game, k: String) -> void:
	if k != "lastday" and _counted == 99: return
	var c := clock()
	if k == "lastday":
		if not c.begins_with("23:59:5"): return
		var n := c.right(1).to_int()
		if n == _counted: return
		_counted = n
		g.bark(COUNT[n])
		Sound.play("tick", -4.0)
		return
	_counted = 99
	if not c.begins_with("00:0"): return
	Sound.play("win")
	for who: String in g.place.folk:
		var p: Person = g.place.folk[who]
		if is_instance_valid(p) and p != g.norb and p.pose == "stand": p.pose = "cheer"
	confetti(g)


static func confetti(g: Game) -> void:
	var here := g.place
	var l: Array = []
	for i in 60:
		var m := Kit.Mesher.new()
		m.box(Vector3.ZERO, Vector3(0.09, 0.01, 0.06), Color.from_hsv(randf(), 0.6, 0.95), 0, 0.2)
		var n := Kit.show(m.done())
		here.add_child(n)
		n.position = g.norb.position + Vector3(randf_range(-4, 4), randf_range(3, 8), randf_range(-4, 4))
		l.append(n)
	var t := 0.0
	while is_instance_valid(g) and is_instance_valid(here) and t < 7.0 and g.place == here:
		var dt := g.get_process_delta_time()
		t += dt
		for i in l.size():
			var n: Node3D = l[i]
			if n.position.y > 0.03:
				n.position += Vector3(sin(t * 2.0 + i), -1.6, cos(t * 1.7 + i)) * dt
				n.rotation += Vector3(3, 2, 4) * dt
		await g.get_tree().process_frame
	for n: Variant in l: if is_instance_valid(n): n.queue_free()
	if is_instance_valid(here):
		for who: String in here.folk:
			var p: Variant = here.folk[who]
			if is_instance_valid(p) and p is Person and p.pose == "cheer": p.pose = "stand"


## Everybody has one thing to say about it.
static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	if not told(): return false
	var l: Dictionary = day(today()).town
	if not l.has(who) or str(sub("said").get(who, "")) == date(): return false
	sub("said")[who] = date()
	s.g.face(s.g.place.folk[who], s.g.norb)
	await s.g.talk([[who, l[who]]])
	return true


# ================================================================ what's put out for it

static func people(p: Place) -> void:
	var g := Game.me
	if g == null: return
	if p.key == "basement" and G.special == "" and (g.story.at_least("sheriff") or g.robot): hang(p)
	if p.key != "basement" and p.key not in Weather.PLACES: return
	var k := today() if (told() or _dressed(p, today()) or p.key != "basement" and p.filling and g.story.at_least("pants")) and G.special == "" and G.hero == "Norb" and Dreams.on == "" else ""
	put_out(p, k if k in ["eve", "xmas"] else "")


## On the wall, between the radio and The Board.
static func hang(p: Place) -> void:
	if p.key == "basement" and not p.things.has("rd_cal"):
		p.put("rd_cal", 6.6, 1.08, 0, {}, Places.u("rd_cal", "The other calendar", "", {"free": true, "reach": 1.35, "s": 0.82, "y": 0.28}))


## Whether it's all out here already. It is when he gets somewhere, even if his watch hasn't gone off yet: then nothing has to
## turn white while he's walking about in it.
static func _dressed(p: Place, k: String) -> bool: return k != "" and str(p.get_meta("realday", "")) == k


static func put_out(p: Place, want: String) -> void:
	if str(p.get_meta("realday", "")) == want: return
	p.set_meta("realday", want)
	var old: Array = p.get_meta("realday_things", [])
	p._outdoors = p._outdoors.filter(func(q: Array) -> bool: return is_instance_valid(q[0]) and q[0] not in old)
	for n: Variant in old: if is_instance_valid(n): n.queue_free()
	for id: String in ["rd_tree", "rd_gift", "rd_square"]: p.remove(id)
	p.set_meta("realday_things", [])
	if p.key != "basement": _snow(p, want != "") # it isn't only on Spoon Lane
	if want == "" or p.key not in ["basement", "pudding"]: return
	var l: Array = p.get_meta("realday_things")
	if p.key == "basement":
		var at := p.nearest_free(Vector3(7.4, 0, 4.4))
		p.put("tinytree", at.x, at.z, 0, {}, Places.u("rd_tree", "My tree", "It's a foot and a half tall. So was I, once.", {"free": true}))
		l.append(p.put("eaves", 5.4, 1.2, 0, {"w": 8.0, "lc": "ffb0c8"}, {"free": true, "y": -0.25}))
		if want == "xmas" and str(box().get("gift", "")) != date().left(4):
			var by := p.nearest_free(at + Vector3(-0.8, 0, 0.5))
			p.put("present", by.x, by.z, 20, {"c": "3a6a9a", "c2": "e8c84a"}, Places.u("rd_gift", "A present", "", {"free": true}))
		return
	for q: Array in LIGHTS: l.append(p.put("eaves", q[0], q[1], 0, {"w": q[2], "out": 0.42, "all": q[3]} if q.size() > 3 else {"w": q[2], "out": 0.42}, {"free": true, "y": 0.05}))
	for q: Array in [[12.5, 34.08], [30.5, 34.08], [79.0, 35.4]]: l.append(p.put("wreath", q[0], q[1], 0, {}, {"free": true}))
	for n: Variant in l: if n is Node3D and n.has_meta("wall"): _over(p, n)
	p.put("bigtree", 92.0, 30.0, 0, {}, Places.u("rd_square", "The town tree", "They keep it in the fire station. It was up in nine minutes. They've been WAITING for somebody to say it.", {"free": true, "s": 1.5}))


## Along the front of a house, so it's gone while he's in there and the front is folded down, or it'd hang across the room.
static func _over(p: Place, n: Node3D) -> void:
	for id: String in p.houses:
		if not Rect2(p.houses[id].rect).grow(0.8).has_point(Vector2(n.position.x, n.position.z)): continue
		if p._outdoors.any(func(q: Array) -> bool: return is_same(q[0], n)): return
		p._outdoors.append([n, id])
		n.visible = id != p.inside_house
		return


## It lies on whatever faces up. (world.gdshader)
static func _snow(p: Place, on: bool) -> void:
	p.snow = on
	Seasons.water(p)
	if on:
		if p._white == null: p._white = _open_air(p)
		var f := Places11.Flakes.new()
		p.add_child(f)
		p.get_meta("realday_things").append(f)
	if Game.me and Game.me.place != p: return
	RenderingServer.global_shader_parameter_set("snow", 1.0 if on else 0.0)
	if on: RenderingServer.global_shader_parameter_set("snow_mask", p._white)


## Everywhere that hasn't got a roof on it.
static func _open_air(p: Place) -> ImageTexture:
	return p.open_air()


static func verb(id: String) -> String: return {"rd_cal": "Look at the calendar", "rd_gift": "Open it"}.get(id, "")
static func wants(id: String) -> bool: return id == "rd_gift"


static func use(s: Story, id: String) -> bool:
	match id:
		"rd_cal":
			await s.g.play(Year.new({}))
			return true
		"rd_gift":
			box()["gift"] = date().left(4)
			Sound.play("rustle")
			s.g.place.remove("rd_gift")
			await s.g.talk([["Norb", "\"To Norbert. Love, Mom.\" It's soft. It's not a bomb. It's not a GADGET, either."], ["Norb", "It's a calendar. For next year. She's filled it in."],
				["Norb", "Every Thursday, all the way down. \"Lunch? Mom x\" Fifty two of them."], ["Norb", "...There's eleven dollars taped to July."], ["Norb", "I'm not crying. It's the tree. I'm allergic to being thought about."]])
			Purse.earn(s.g, 11, "Taped to July")
			G.save()
			return true
	return false


static func left() -> Array:
	return [["Real days marked", sub("seen").size(), YEAR.size(), "His watch beeps on some days of the real year. They're on the other calendar, in the basement.", "His watch beeps on some days of the real year."]]


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "rd_cal": return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	m.box(v.call(0, 1.5, 0.02), v.call(0.62, 0.86, 0.025), Color("efe8d2")).box(v.call(0, 1.76, 0.036), v.call(0.56, 0.28, 0.01), Color("4a7a9a"))
	m.ball(v.call(0.14, 1.79, 0.042), v.call(0.05, 0.05, 0.008), Color("ffe08a"), 0, 0.4)
	for y in 4:
		for x in 6: m.box(v.call(-0.23 + x * 0.092, 1.52 - y * 0.1, 0.036), v.call(0.078, 0.085, 0.006), Color("fffaf0") if (x * 5 + y * 3) % 7 else Color("d8584a"))
	return true


## The year, on one sheet: what he's been up for, and what he hasn't yet.
class Year extends Mini:
	const INK := Color("24304a")
	const RED := Color("a83028")
	const W := 6
	var at_ := 0

	func begin() -> void:
		page_only = true
		for i in YEAR.size():
			if YEAR[i][0] == RealDays.today(): at_ = i
		if RealDays.today() == "": for i in YEAR.size(): if RealDays.sub("seen").has(YEAR[i][0]): at_ = i

	func auto() -> void: end()

	func _spot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(24 + (i % W) * 139, 66 + (i / W) * 88), Vector2(133, 82))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if e is InputEventMouseMotion or e is InputEventMouseButton:
			var on := range(YEAR.size()).filter(func(i: int) -> bool: return _spot(i).has_point(mouse_at(e)))
			if not on.is_empty(): at_ = on[0]
			elif pressed(e): end()
			return
		var d := Vector2i(int(e.is_action_pressed("g_right")) - int(e.is_action_pressed("g_left")), int(e.is_action_pressed("g_down")) - int(e.is_action_pressed("g_up")))
		if d != Vector2i.ZERO:
			at_ = posmod(at_ + d.x + d.y * W, YEAR.size())
			get_viewport().set_input_as_handled()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			end()

	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		Filing.folder(self, area, 6.0)
		draw_rect(Rect2(area.position, Vector2(area.size.x, 10)), RED)
		for i in 2: Filing.tape(self, area.position + Vector2(90 + i * 700, 6), 0.05 - i * 0.09)
		text(area.position + Vector2(24, 48), "THE OTHER CALENDAR", 32, INK, Kit.bold)
		var seen: Dictionary = RealDays.sub("seen")
		var many := "%d of %d" % [seen.size(), YEAR.size()]
		text(area.position + Vector2(856 - Kit.bold.get_string_size(many, HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x, 46), many, 26, RED, Kit.bold)
		for i in YEAR.size():
			var r := _spot(i)
			var got := seen.has(YEAR[i][0])
			draw_rect(r, Color("fffaf0") if got else Color("ddd4ba"))
			draw_texture_rect(Filing.grain(), r, true)
			draw_rect(r, RED if i == at_ else Color("b0a588"), false, 4.0 if i == at_ else 1.5)
			text(r.position + Vector2(9, 27), YEAR[i][1], 21, INK, Kit.bold)
			if got: # he's put a ring round it, by hand
				draw_arc(r.position + Vector2(100, 52), 19, 0.3, 6.1, 20, RED, 3.0)
				draw_polyline(PackedVector2Array([r.position + Vector2(91, 52), r.position + Vector2(98, 60), r.position + Vector2(112, 41)]), RED, 3.5)
			if YEAR[i][0] == RealDays.today(): text(r.position + Vector2(9, 70), "TODAY", 20, RED, Kit.bold)
		var k: String = YEAR[at_][0]
		var y := area.position.y + 452
		text(Vector2(area.position.x + 26, y), YEAR[at_][2] if seen.has(k) else "Something happens. My watch'll know.", 25, INK, Kit.bold)
		text(Vector2(area.position.x + 26, y + 34), RealDays.day(k).note if seen.has(k) else "I haven't been up for that one yet.", 27, RED if seen.has(k) else Color("6a6450"), Kit.hand)
		middle(Vector2(area.get_center().x, area.end.y - 14), "%s: close" % Controls.key("back"), 20, Color("5a5442"))


## For the picture of it: tests/minis.tscn --only=realdays:year
static func play(_what: String) -> Mini:
	for k: String in ["newyear", "fools", "hallow", "eve"]: sub("seen")[k] = "2026"
	now_ = "2026-12-24"
	return Year.new({})


static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED real days: " + w)
	for q: Array in [["2026-12-24", "eve"], ["2026-11-26", "thanks"], ["2027-05-09", "mom"], ["2027-06-20", "dad"], ["2026-11-01", "clocks"], ["2026-11-13", "friday"], ["2028-02-29", "leap"], ["2026-12-26", ""], ["2027-08-13", "lefty"]]:
		if which(q[0]) != q[1]: bad.call("%s is \"%s\"" % [q[0], which(q[0])])
	var found := {}
	for n in 366 * 4: found[which(Time.get_date_string_from_unix_time(1798070400 + n * 86400))] = true
	for q: Array in YEAR:
		if not found.has(q[0]): bad.call("%s never comes" % q[0])
		if not DAYS.has(q[0]): bad.call("nothing for %s" % q[0])
	if date(g) != "": bad.call("the robot knows what day it is")
	if today() != "" or told(): bad.call("it's a day already")
	var face := g.place.key
	if face != "pudding": await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	for q: Array in YEAR:
		now_ = {"mom": "2027-05-09", "dad": "2027-06-20", "clocks": "2027-11-07", "thanks": "2027-11-25", "friday": "2026-11-13", "leap": "2028-02-29"}.get(q[0], "")
		for k: String in FIXED: if FIXED[k] == q[0] and now_ == "": now_ = "2026-" + k
		if today() != q[0]: bad.call("%s isn't %s" % [now_, q[0]])
		if await hello(g.story, "Wanda"): bad.call("Wanda knew before he said")
		await tell(g, q[0])
		if not told(): bad.call("he's told nobody about %s" % q[0])
		for who: String in DAYS[q[0]].town:
			if not g.place.folk.has(who): continue
			if not await hello(g.story, who): bad.call("%s has nothing to say on %s" % [who, q[0]])
			if await hello(g.story, who): bad.call("%s says it twice" % who)
	# Christmas, there and gone
	now_ = "2026-12-25"
	people(g.place)
	if not g.place.snow or not g.place.things.has("rd_square"): bad.call("no Christmas")
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	var had := Purse.cash()
	if not g.place.things.has("rd_gift"): bad.call("no present")
	else: await use(g.story, "rd_gift")
	if Purse.cash() != had + 11: bad.call("no eleven dollars")
	people(g.place)
	if g.place.things.has("rd_gift"): bad.call("two presents")
	await use(g.story, "rd_cal")
	now_ = "2026-12-26"
	people(g.place)
	if g.place.things.has("rd_tree"): bad.call("the tree's still up")
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	if g.place.snow: bad.call("still snowing")
	# the last ten seconds
	now_ = "2026-12-31"
	for n in 10:
		clock_ = "23:59:5%d" % n
		_midnight(g, today())
	now_ = "2027-01-01"
	clock_ = "00:00:00"
	_midnight(g, today())
	if _counted != 99: bad.call("it never stopped counting")
	now_ = "2026-12-28"
	clock_ = "02:14:00"
	_late(g)
	if str(box().get("up", "")) != now_: bad.call("he hasn't noticed the time")
	now_ = ""
	clock_ = ""
