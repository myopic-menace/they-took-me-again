class_name Art
## The paintings: the title screen, places to look at on the way somewhere, and faces for the people who talk.
## They were painted by ChatGPT and picked by Everett. art/src/build_art.py and build_faces.py make them ready for the game.

const FACES := {"Norb": "norb", "Mom": "mom", "Sheriff Buckley": "sheriff-buckley", "Mrs. Hendershot": "mrs-hendershot", "Gus": "gus", "Wanda": "wanda", "Kiran": "kiran", "Ms. Quill": "ms-quill", "Brad": "brad", "Dot": "dot",
	"Regular Steve": "regular-steve", "Plorb": "plorb", "Guard": "guard", "Glorna": "glorna", "Blurna": "blurna", "Zib": "zib", "Desmond": "desmond", "Ranger Pip": "ranger-pip", "Carl": "carl", "Bird Man": "bird-man", "Soup Man": "soup-man",
	"Moon Lady": "moon-lady", "The Mattress King": "mattress-king", "The Mattress Queen": "mattress-queen",
	"Lonesome Lou": "lonesome-lou", "Some Kid": "some-kid", "Mr. Batterby": "mr-batterby", "Judge Pike": "judge-pike", "Jogging Man": "jogging-man", "Mr. Moss": "mr-moss", "Joyce": "joyce", "Pete": "pete", "Kevin": "kevin", "Curtis": "curtis",
	"One Peterson": "peterson", "The Other Peterson": "peterson", "A Third Peterson": "peterson", "Mr. Fabrice": "mr-fabrice", "Captain Marcel": "captain-marcel", "Weatherman Dell": "weatherman-dell", "Weatherman Nell": "weatherman-nell",
	"Lady With A Leash": "lady-with-a-leash", "Gordon": "gordon", "Walt": "walt", "King Randall": "king-randall", "Paperboy": "paperboy", "Professor Gloob": "professor-gloob", "Reginald": "reginald", "Lionel": "lionel", "Goblin Phil": "goblin-phil",
	"Big Lorraine": "big-lorraine", "Gary": "gary", "Sir Brenda": "sir-brenda", "Hank": "hank", "Mr. Paverly": "mr-paverly", "Leonard Pym": "leonard-pym",
	# the bigger town (build_town_faces.py)
	"Paulie": "paulie", "Juniper": "juniper", "Flo": "flo", "Otto": "otto", "Vivian": "vivian", "Fitz": "fitz", "Bunny": "bunny", "Juan": "juan",
	"Hattie": "hattie", "Amos": "amos", "Chalky": "chalky", "Slim": "slim", "Imogen": "imogen", "Anton": "anton", "Cal": "cal", "Mrs. Crimm": "mrs-crimm",
	"Roberta": "roberta", "Nurse Ginny": "nurse-ginny", "Virgil": "virgil", "Lucille": "lucille", "Morty": "morty", "Alma": "alma", "Dr. Iris": "dr-iris", "Josephine": "josephine",
	"Dr. Pawlowski": "dr-pawlowski", "Muriel": "muriel", "Terry": "terry", "Tess": "tess", "Chet": "chet", "Loretta": "loretta", "Mr. Merriweather": "mr-merriweather", "Bernadette": "bernadette",
	"Randy": "randy", "Dunk": "dunk", "Dutch": "dutch", "Gunnar": "gunnar", "Birdie": "birdie", "Rory": "rory", "Lloyd": "lloyd", "Candace": "candace",
	"Hollis": "hollis", "Augie": "augie", "Posy": "posy", "Moe": "moe", "Nora": "nora", "Luis": "luis", "Thelma": "thelma", "Miss Delphine": "miss-delphine",
	"Burt": "burt", "Enid": "enid", "Mortimer": "mortimer", "Ivy": "ivy", "Wendell": "wendell", "Mr. Foley": "mr-foley", "Arnie": "arnie", "Herb": "herb",
	"Cora": "cora", "Wilma": "wilma", "Stan": "stan", "Lyman": "lyman", "Ned": "ned", "Connie": "connie", "Gene": "gene", "Arlene": "arlene",
	"Welcome Basket Lady": "welcome-basket-lady", "Census Man": "census-man", "Biscuit Street Emmett": "biscuit-street-dale", "Custard Street Pam": "custard-street-pam", "Man With A Deck Chair": "man-with-a-deck-chair", "Woman In Flippers": "woman-in-flippers", "Man On The Pier": "man-on-the-pier", "Tansy": "tansy",
	"Percy Ludlow": "percy-ludlow", "Delmar Fitch": "delmar-fitch", "Rosalind Tibbs": "rosalind-tibbs", "Clement Abernathy": "clement-abernathy", "Harlan": "harlan",
	"Darlene": "darlene", "Bernadine": "bernadine", "Ansel": "ansel", "Marlow": "marlow", "Inez": "inez", "Winona": "winona", "Irma": "irma", "Tilda": "tilda",
	"Ramona": "ramona", "Roscoe": "roscoe", "Quincy": "quincy", "Edith": "edith", "Mabel": "mabel", "Juno": "juno", "Mr. Fenn": "mr-fenn", "Bruno": "bruno",
	"Odessa": "odessa", "Pastor Faye": "pastor-faye", "Geneva": "geneva", "Henrietta": "henrietta", "Rhoda": "rhoda", "Truman": "truman", "Floyd": "floyd", "Harriet": "harriet",
	"Cecil": "cecil", "Rosemary": "rosemary", "Sheldon": "sheldon", "Lady With A Cart": "lady-with-a-cart", "Man With A Tape Measure": "man-with-a-tape-measure", "Woman With A White Flag": "woman-with-a-white-flag", "Man With A Flashlight": "man-with-a-flashlight", "Bernard": "bernard",
	"Mrs. Pruitt": "mrs-pruitt", "Craig From School": "craig-from-school", "Jogging Janice": "jogging-janice", "The Paper Kid": "the-paper-kid", "Man With A Leash": "man-with-a-leash", "Dudley": "dudley", "Prue": "prue", "Howie": "howie",
	"John Sample": "leonard-pym", # he looks like somebody. He gets that a lot
	"Winslow": "winslow", "Eunice": "eunice", "Park Keeper": "park-keeper", "Groundskeeper": "groundskeeper", "Old Man At The Board": "old-man-at-the-board", "Saucer Counter": "saucer-counter", "Woman On Skates": "woman-on-skates"}

## What there is to look at on the way to each place. It takes turns.
const VIEWS := {"basement": ["spin-cycle"], "pudding": ["crossing"], "farm": ["fieldwork"], "ship": ["waiting-room", "zero-gravity"]}
## And for some spots in them.
const SPOTS := {"diner": "late-shift", "lanes": "kingpin", "staff": "kingpin"}

## Which sticker he's put on which case. They're on one sheet, six across.
const STICKERS := ["broadcast", "camera", "charge", "cow", "dish", "donut", "drumstick", "eye", "footprint", "gnome", "hat", "idea", "key", "locked", "pickle", "pin", "print", "pyramid", "question", "saucer", "slime", "television", "toaster", "visitor"]
const CASES := {"pie": "print", "tenders": "drumstick", "fedora": "hat", "pump": "key", "mayor": "eye", "book": "locked", "numbers": "broadcast", "birds": "camera", "ducks": "footprint", "bingo": "pin", "falls": "charge", "hole9": "pin", "drivein": "television", "truthcon": "pyramid", "room6": "key", "trilby": "hat", "tenderwar": "drumstick",
	"santa": "footprint", "highscore": "television", "solder": "charge", "chain": "locked", "deadair": "broadcast", "squeeze": "dish", "hangup": "broadcast", "human": "visitor", "lane89": "pin", "diploma": "idea", "record": "print", "carton": "eye", "vote": "print", "golden": "drumstick", "smallhat": "hat", "lasttender": "drumstick", "notreal": "television",
	"airport": "saucer", "dice": "question", "fedorajob": "hat", "tuesday": "toaster", "people": "print", "tenth": "saucer", "forecast": "dish", "ohio": "visitor", "decaf": "charge", "goose": "footprint", "knock": "question", "gator": "slime", "metro": "key", "hoa": "gnome", "lost": "key", "dessie": "eye", "brim": "pyramid", "todd": "footprint", "rustle": "drumstick", "postcard": "saucer",
	"smallstep": "footprint", "socks": "question", "loaf": "slime", "hatgnome": "gnome", "contest": "drumstick", "butter": "cow", "geese": "camera", "guess": "idea", "spook": "eye", "wheel": "question", "star": "pyramid", "ranch": "pickle", "sniper": "hat", "crunch": "drumstick", "knows": "eye", "gasman": "print", "snooze": "toaster", "shapes": "idea",
	"crow": "hat", "last": "pin", "tip": "broadcast", "petty": "pin", "hiding": "pin"}

## The title screen has four, and they take turns.
const TITLES := ["curbside", "refrigeration", "sunset", "string"]

static var _turn := {}


static func pic(name_: String) -> Texture2D:
	return load("res://art/%s.webp" % name_)


## The painting of somebody. What they've got on that day doesn't matter: a picture's a picture. Null only while it's still being painted (sitters.gd).
static func face(who: String, look: Dictionary) -> Texture2D:
	if who.begins_with("Agent"): return pic("face-agent")
	if Sitters.SAME.get(who, who) == "Norb": return Sitters.pic(norb(look))
	if who == "Dad" and not look.is_empty() and not look.has("hat"): who = "Dad, Hatless"
	return Sitters.pic(Sitters.file(who))


## Norb painted whole, in a disguise ("as") or in a hat ("hat"). Everett, Dec 27 2026: paintings, not hats laid on a picture.
## Put art/face-norb-hat-ID.webp in and it's used, with nothing laid over it. Until then he's drawn the old way.
const PAINTED := "norb-%s-%s"
static var _has := {}
static func _painted(kind: String, id: String) -> String:
	var f := PAINTED % [kind, id]
	return f if _has.get_or_add(f, ResourceLoader.exists("res://art/face-%s.webp" % f)) else ""


## Which one of Norb. The ones called "bare" are without a hat, and ui.gd puts on whichever he's wearing.
static func norb(look: Dictionary) -> String:
	if look.is_empty(): return "norb"
	var hat := str(look.get("hat", ""))
	var top := str(look.get("top", ""))
	if hat in ["fishbowl", "cow"]: return "norb-" + hat
	if top == "5a78b0": return "norb-pajamas" # with the cap
	if look.has("outfit"):
		var whole := _painted("as", look.outfit)
		if whole != "": return whole
		return "norb-%s%s" % [look.outfit, "" if hat == "veil" else "-bare"] # extras/disguise.gd
	var which: String = {"b8a684": "-beige", "16161c": "-black"}.get(str(look.get("coat", "")), "")
	if which == "": which = {"c8d0d8": "-foil", "f08030": "-cone", "a87a4a": "-box", "5aa860": "-tree", "3a5a8a": "-shower"}.get(top, "")
	if which == "" and hat != "fedora" and _painted("hat", hat) != "": return _painted("hat", hat) # the paintings have his own coat on
	return "norb" + which + ("" if hat == "fedora" else "-bare")


static func sticker(case_: String) -> Rect2:
	var i := STICKERS.find(CASES.get(case_, Cases.find(case_).get("sticker", "question")))
	return Rect2(i % 6 * 192, i / 6 * 192, 192, 192)


## Little pictures next to people's names, online. Nobody else has worked out how.
const AVATARS := {"TruthHound_88": "sleuth", "BelieverInSurface": "ufo", "GusT": "corn", "GasMan_Dale": "mud"}

static var _kept := {}


static func avatar(from: String) -> Texture2D:
	var who := from.get_slice(",", 0)
	if not AVATARS.has(who):
		return null
	if not _kept.has(who): _kept[who] = pic("avatar-" + AVATARS[who])
	return _kept[who]


## A view for the way there, or nothing. The ones with a window or a sky in them only come up when it looks like that outside.
static func view(place: String, spot: String, hour: float) -> Texture2D:
	var day := Hours.light(hour)
	if place == "basement" and day: return pic("title-string") # no window in it
	if day and place in ["pudding", "farm"] and Game.me and Game.me.place and Seasons.white(Game.me.place): return null # they're painted in leaf, and it's all white out there
	if place == "pudding":
		if not day: return pic("go-" + SPOTS[spot]) if SPOTS.has(spot) else null
		return pic("go-crossing")
	if not VIEWS.has(place):
		return null
	var l: Array = VIEWS[place]
	_turn[place] = int(_turn.get(place, -1)) + 1
	return pic("go-" + l[_turn[place] % l.size()])
