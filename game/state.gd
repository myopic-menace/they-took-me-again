extends Node
## Everything the game remembers. Saved whole after each step of the story.

const ITEMS := {
	"batteries": ["AA batteries", "Liberated from the TV remote. Mom will be stuck on Channel 4."],
	"hanger": ["Coat hanger", "Wire. Bent. Ninety percent of all antennas are secretly this."],
	"camera": ["Instant camera", "The CrediBull 600. \"For when nobody believes you.\""],
	"torch": ["Flashlight", "It flickers when something's near. Or when the battery's low. Unclear."],
	"note": ["Note from yesterday's pants", "\"IT WASN'T A DREAM. ALSO BUY SOCKS.\" It's my handwriting. In crayon."],
	"cash": ["Eleven dollars", "Fair wages for unfair labor."],
	"cowsuit": ["Cow costume", "Rear half not included. Neither is dignity."],
	"lanyard": ["Vleem staff lanyard", "The photo looks nothing like me. It's an eel."],
	"phonebill": ["Phone bill", "One call. Every Thursday. Duration: 40 minutes. Distance: 4.3 light years."],
	"shoes": ["Bowling shoes", "Size: both."],
	"lid": ["Tupperware lid", "Masking tape: \"B. PLUNKETT\". Found on a spaceship."],
	"ticket": ["Waiting room ticket", "Number 812,556,071. Now serving: 4."],
	"disguise": ["Eyestalk headband", "$6.99 at the gift shop. \"LOOK LIKE A LOCAL!\""],
	"foil": ["Tinfoil hat", "Heavy duty. The store brand lets thoughts through."],
	"file": ["Subject file: NORBERT", "Purpose: ENRICHMENT. Sponsor: B.P. ...BIG PASTA?!"],
	"card": ["Laminated business card", "\"BUREAU OF NOT ALIENS. WE WEREN'T HERE.\""],
	"mouse": ["My mouse", "Returned. Cleaned. It smells like nothing, and it's never clicked better."],
	"meatloaf": ["Emergency meatloaf", "Mom packed it. It has a half-life."],
	"pumpkey": ["Pump key", "Found under forty thousand socks. It was on a hook the whole time. A SOCK hook."],
	"postcard": ["Kevin's postcard", "\"Running late.\" No stamp. It's from the Moon. How much IS that?"],
	"form": ["Form 88-B", "Five blank lines. It wants five residents who can stand me."], # and once they're filled in, see Uses.thing()
	"cellkey": ["Key to the cell", "It's got a tag. \"KEY TO THE CELL\". That's not a clue. That's a confession."],
	"libkey": ["Library key", "It was in a rock. It's due back in 1997."],
	"boothkey": ["Projection booth key", "It smells like corn. Just corn. No pop."],
	"transkey": ["Transmitter room key", "It hums. It's humming the ACCORDION one."],
	"barnkey": ["Circuit Barn key", "It was by the dish. It gets a better signal there."],
	"lylekey": ["Barber shop key", "There's one hair on it. It's not mine. I checked."],
	"washkey": ["Laundry key", "It's very clean."],
	"comickey": ["Comic shop key", "It's in a little plastic bag. With a little board behind it."],
}
const CLUES := {
	"signal": ["The voice on the radio", "Someone out there asked: \"IS HUMAN REAL?\""],
	"pants": ["Somebody else's pants", "They sent me back in the wrong pants. Neatly pressed."],
	"gnomes": ["Gnomes facing the sky", "All nine. Turned overnight."],
	"cows": ["Stacked cows", "Gus's cows, four high. Perfectly balanced."],
	"apology": ["\"Sorry about the cow\"", "A crop circle. With a polite sign."],
	"tupperware": ["Mom's Tupperware", "In the staff fridge. On a spaceship."],
	"kindness": ["The experiments are nice", "Eye contact. Trust falls. Small talk. What kind of torture is this?"],
	"file": ["My file: ENRICHMENT", "\"Goal: get him out of the house.\" Sponsor: B.P."],
	"steve": ["Regular Steve", "Human. Allegedly."],
	"beige": ["The Bureau's photo", "\"PUDDING LANES. A THURSDAY, 1989. NOTHING HAPPENED.\" Nothing's underlined. Twice."],
	"trophy": ["The 1989 league photo", "Team name: \"The Abductees\". Mom's in the front row."],
	"phone": ["Thursday phone calls", "4.3 light years, every Thursday, 40 minutes."],
	"lane13": ["Lane 13", "It isn't a bowling lane."],
	"portrait": ["Barb the Unafraid", "\"First Friend of Vleem, 1989.\""],
	"zib": ["Zib", "He lives in his mother's sub-basement. He's been looking for US."],
}
## Pairs on the board that make a thought. [clue, clue, thought id, the thought]
const THOUGHTS := [
	["gnomes", "cows", "tidy", "The gnomes, the cows. It's not an attack. They're tidying. Somebody up there likes things neat."],
	["pants", "kindness", "care", "Pressed pants, kind experiments. These are the politest kidnappers in the galaxy."],
	["tupperware", "file", "bp", "B.P. isn't Big Pasta. B.P. is on the tupperware. Barb. Plunkett."],
	["trophy", "phone", "thursday", "Thursday is bowling night. The calls are on Thursday. Mom isn't calling FROM the lanes. She's calling ahead."],
	["beige", "trophy", "nothing", "\"Nothing happened\" in 1989, and there's a team photo of it happening. Mom's in the front row."],
	["steve", "apology", "steveguy", "Same handwriting. Regular Steve made the \"sorry\" sign. Regular Steve is not regular."],
	["signal", "zib", "friend", "The voice on the radio was a guy in a basement. Looking for proof. All that time, we were each other's proof."],
	["portrait", "lane13", "door", "1989. Mom found the door behind Lane 13. And instead of telling anyone, she brought a casserole."],
]
const PATH := "user://save.json"

var path := PATH # which file, see saves.gd
var special := "" # a story of its own, told apart from the main one: "claus"
var chapter := 0 # which chapter the story is in, 7 after the end
var step := 0
var step_id := "" # its name, so a save still fits when the story grows
var flags := {}
var items: Array = []
var clues: Array = []
var thoughts: Array = []
var photos: Array = []
var looked := {}
var looks := {"hat": "fedora", "pants": ""}
var place := "basement"
var hour := 14.0
var stood: Array = [] # where he was standing, and which way he faced: [place, step, x, z, degrees]
var fizz := 1.0
var nerve := 1.0
var sun := 0.0
var clean := 0.35
var cred := 3
var seconds := 0.0
var cases := {} # case id: which stop is next, or -1 when closed
var points := 0 # Good Boy Points
var owned: Array = [] # what they bought
var traits: Array = [] # traits.gd: what he said about himself on the form, on his first trip up
var extra := {} # extras.gd: one dictionary for each of them
var choices := {} # what he decided. `ending` is how the story came out, `endings` is all the ways he has seen
var petty := {} # petty.gd: the Sheriff's small crimes, and the one he's on
var skills := {} # and what he has got better at
var finds := {} # what he has found in other people's drawers, and how many
var hero := "Norb" # who is being played
var listeners := 1 # to The Basement Hour. The first one is his mother
var follow := "" # the case the green arrow points to
var daily := {} # daily.gd: the calendar's page, and how many he's done


func wipe() -> void:
	due = false
	step = 0
	step_id = ""
	flags = {}
	items = []
	clues = []
	thoughts = []
	photos = []
	looked = {}
	looks = {"hat": "fedora", "pants": ""}
	place = "basement"
	hour = 14.0
	stood = []
	fizz = 1.0
	nerve = 1.0
	sun = 0.0
	clean = 0.35
	cred = 3
	seconds = 0.0
	cases = {}
	follow = ""
	points = 0
	owned = []
	listeners = 1
	hero = "Norb"
	finds = {}
	traits = []
	skills = {}
	daily = {}
	petty = {}
	extra = {}
	choices = {}


const KEPT := ["step", "step_id", "flags", "items", "clues", "thoughts", "photos", "looked", "looks", "place", "hour", "stood", "fizz", "nerve", "sun", "clean", "cred", "seconds", "cases", "follow", "points", "owned", "listeners", "hero", "finds", "traits", "skills", "petty", "daily", "extra", "choices"]


var _told := -INF # when he was last told it isn't saving


## A save that's waiting for a scene to be over. See save().
var due := false


## False if it couldn't be written. The one before is still there, then.
## While he's playing it waits till nothing's going on (Game._process writes it, and Game.midway() says when): in the middle of a scene,
## what he has done would be in it and what he gets for it wouldn't, and that would be gone for good if he quit there.
## "now" is for the start of a step, and for leaving.
func save(now := false) -> bool:
	if not now and Game.me and Game.me.playing and (due or not Game.me.at_a_page()):
		due = true
		return true
	due = false
	var at: Array = Game.me.standing() if Game.me and special == "" else []
	if not at.is_empty(): stood = at # in the middle of something, the last place he stood will do
	if Game.me and special == "": extra["way"] = Game.me.errand.duplicate()
	var d := {}
	for k: String in KEPT:
		d[k] = get(k)
	var kept := Disk.write(path, JSON.stringify(d), whole)
	var at_ := Time.get_ticks_msec() / 1000.0
	if kept: _told = -INF
	elif at_ - _told > 240.0:
		_told = at_
		if Game.me: Game.me.ui.toast("The game couldn't be saved", "The disk may be full. It keeps trying, and your last save is safe.", UI.AMBER)
	return kept


func whole(from: String) -> bool:
	return not _read(from).is_empty()


## A saved game, if there's a whole one in that file.
func _read(from: String) -> Dictionary:
	if not FileAccess.file_exists(from):
		return {}
	var j := JSON.new()
	if j.parse(FileAccess.get_file_as_string(from)) != OK:
		return {}
	if not j.data is Dictionary or not (j.data.get("step") is float or j.data.get("step") is int): return {}
	for k: String in ["flags", "looked", "cases"]: # one from an older version may not have them at all
		if j.data.has(k) and not j.data[k] is Dictionary: return {}
	return j.data


## The saved game. If that one's been damaged, the one before it.
func saved(from := path) -> Dictionary:
	var p := Disk.find(from, whole)
	return _read(p) if p != "" else {}


## Finished with it: the spares go too, or it would come back.
func forget(which := path) -> void:
	if which == path: due = false
	for end: String in Disk.SPARES:
		if FileAccess.file_exists(which + end):
			DirAccess.remove_absolute(which + end)


func restore() -> bool:
	var d := saved()
	if d.is_empty():
		return false
	wipe()
	for k: String in KEPT:
		if d.has(k):
			set(k, int(d[k]) if get(k) is int else d[k])
	return true


func has(id: String) -> bool:
	return id in items


func did(f: String) -> bool:
	return flags.get(f, false)
