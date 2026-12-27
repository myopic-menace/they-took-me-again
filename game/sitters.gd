class_name Sitters
## Everybody has a picture (Everett, Dec 25 2026: "all or nothing"). Art.FACES has most of them. This is the rest.
## Somebody new: put a line in NEW and the painting in art/face-FILE.webp. tests/hands.tscn fails for anybody who has neither.

## Whoever is in NEW and hasn't been painted yet still has the drawn face. When they're all in, this goes to 0 and stays there.
const WAITING := 0

## The same person at another time, in other clothes or on the phone.
const SAME := {
	"Brad, Whispering": "Brad", "Brad, level one": "Brad", "Buckley, claus": "Sheriff Buckley", "Dot, claus": "Dot", "Gus, claus": "Gus",
	"Ida, claus": "Mrs. Hendershot", "Quill, claus": "Ms. Quill", "Steve, claus": "Regular Steve", "Wanda, claus": "Wanda", "Carl, fair": "Carl",
	"Man In Line": "Dad", "The Judge, on TV": "Judge Pike", "Deputy Dale, 1994": "Dale, 1989", "Ida, 1994": "Ida, 1989", "Wanda, 1994": "Wanda, 1989", "Mom, bowling": "Mom",
	"Mom, singing": "Mom", "Mom, version 1": "Mom", "Moss, coach": "Mr. Moss", "Moss, lunch": "Mr. Moss", "Moss, principal": "Mr. Moss",
	"Moss, teacher": "Mr. Moss", "Harold, Unit 1": "Harold", "The Man, up a ladder": "Man With A Ladder", "Norb, narrating": "Norb", "Plorb, Out": "Plorb",
	"The Triplet (Norb)": "The Twin (Norb)", "The goose": "Goose", "Guard 2": "Guard", "Zib, radio": "Zib", "Glorna, phone": "Glorna",
	"Cow 46": "Cow 47", "Hester Mott": "Mrs. Teagarden", "Hazel Grady": "Dolores", "Morris Teague": "Grandpa With A Thermos", "Bea Lockhart": "Mrs. Beem", "Cyril Budge": "Otha", "Jogging Man, in a bag": "Jogging Man", "Somebody else, in a bag": "Jogging Man"}

## Who's only heard. Whoever isn't here, and isn't anybody, is a speaker.
const HEARD := {
	"The Radio": "radio", "The Jukebox": "speaker", "The Trash Truck": "dark", "The Spoon": "radio", "Come Down": "radio", "Rex's Ma": "phone", "Wrong Number": "phone", "A note": "note", "Everybody": "crowd", "Everyone at home": "crowd",
	"Norbs": "crowd", "Another voice": "dark", "A voice from above": "dark", "Somebody": "dark", "Somebody else": "dark",
	"A Voice Under The Table": "dark", "Voice behind the curtain": "dark", "Somebody At The Door": "dark", "A human": "dark", "The hedge": "dark", "The tent": "dark", "The garage": "dark", "Across the street": "dark", "Two doors down": "dark", "Winston": "dark"}
const VOICES := ["speaker", "radio", "phone", "note", "crowd", "dark"]

const NEW := {
	"Merritt Crane": "merritt-crane", "Kenny": "kenny", "Wade Bixby": "wade-bixby",
	"A Builder": "a-builder", "A Knight": "a-knight", "A Lady": "a-lady", "A Lawyer From Toledo": "a-lawyer-from-toledo", "A Rancher": "a-rancher", "A Schoolboy": "a-schoolboy",
	"A Wealthy Man": "a-wealthy-man", "Abner": "abner", "Adele": "adele", "Agnes": "agnes", "Alvin": "alvin", "Ambrose": "ambrose",
	"An Elf": "an-elf", "Baker On The Early Shift": "baker-on-the-early-shift", "Balloon Lady": "balloon-lady", "Barb": "barb", "Barnaby": "barnaby", "Barney": "barney",
	"Baxter": "baxter", "Beekeeper": "beekeeper", "Beryl": "beryl", "Bettina": "bettina", "Bev": "bev", "Big Ron": "big-ron",
	"Birdwatcher": "birdwatcher", "Blad": "blad", "Blorb": "blorb", "Bo": "bo", "Boggs": "boggs", "Boom Mike": "boom-mike",
	"Bootie": "bootie", "Bored teenager": "bored-teenager", "Boy Selling Candy Bars": "boy-selling-candy-bars", "Brother Gerald": "brother-gerald", "Brother Len": "brother-len", "Bus Driver Off Duty": "bus-driver-off-duty",
	"Captain Drake": "captain-drake", "Chuck": "chuck", "Clarence": "clarence", "Cleo": "cleo", "Cliff": "cliff", "Clown On A Break": "clown-on-a-break",
	"Clyde": "clyde", "Commuter": "commuter", "Cornelius": "cornelius", "Costume seller": "costume-seller", "Cow 47": "cow-47", "Dad": "dad", "Dad, Hatless": "dad-hatless",
	"Dale, 1989": "dale-1989", "Darla": "darla", "Deb": "deb", "Definitely A Human": "definitely-a-human", "Different Lady": "different-lady", "Dinah": "dinah",
	"Director Vlan": "director-vlan", "Dog, unfinished": "dog-unfinished", "Dolores": "dolores", "Doris": "doris", "Doug": "doug", "Dr. Bole": "dr-bole",
	"Dr. Lance": "dr-lance", "Duane": "duane", "Duke": "duke", "Duncan": "duncan", "Dwight": "dwight", "Earl": "earl",
	"Elmer": "elmer", "Eloise": "eloise", "Ernie": "ernie", "Falls Painter": "falls-painter", "Fay": "fay", "Fern, front desk": "fern-front-desk",
	"First Guy": "first-guy", "Flower Farmer": "flower-farmer", "Francine": "francine", "Fry Vleem": "fry-vleem", "Gail": "gail", "Gate Guard": "gate-guard",
	"Gate Vleem": "gate-vleem", "Gavin The Auctioneer": "gavin-the-auctioneer", "Girl In Charge Of Prices": "girl-in-charge-of-prices", "Girl With A Clipboard": "girl-with-a-clipboard", "Gladys": "gladys", "Gleeb": "gleeb",
	"Glenda": "glenda", "Goldfish Winner": "goldfish-winner", "Goldie": "goldie", "Goose": "goose", "Gordy": "gordy", "Grandpa On A Bench": "grandpa-on-a-bench",
	"Grandpa With A Thermos": "grandpa-with-a-thermos", "Greg": "greg", "Hal Brandt": "hal-brandt", "Harold": "harold", "Hector": "hector", "Hitchhiker": "hitchhiker",
	"Howard": "howard", "Human Fan": "human-fan", "Human Fan 2": "human-fan-2", "Ice Cream Driver": "ice-cream-driver", "Ida, 1989": "ida-1989", "Ingrid": "ingrid",
	"Inspector Crisp": "inspector-crisp", "Joan, minutes": "joan-minutes", "June": "june", "Kid In A Cape": "kid-in-a-cape", "Kid With A Clipboard": "kid-with-a-clipboard", "Kid With A Yo-Yo": "kid-with-a-yo-yo",
	"King Argyle": "king-argyle", "Kip": "kip", "Kyle": "kyle", "Kyle With A Cane": "kyle-with-a-cane", "Lady Cordelia": "lady-cordelia", "Lady Maureen": "lady-maureen",
	"Lady With A Full Cup": "lady-with-a-full-cup", "Lamar": "lamar", "Lars": "lars", "Late Visitor": "late-visitor", "Late Vleem": "late-vleem", "Lawn Vleem": "lawn-vleem",
	"Len": "len", "Lenny": "lenny", "Lenore": "lenore", "Lester": "lester", "Lieutenant Colander": "lieutenant-colander", "Linda": "linda",
	"Line Vleem": "line-vleem", "Little Brad": "little-brad", "Little Norb": "little-norb", "Little Vleem": "little-vleem", "Little Zib": "little-zib", "Living Statue": "living-statue",
	"Lonnie": "lonnie", "Lorna": "lorna", "Lorraine": "lorraine", "Lost Dad": "lost-dad", "Lyle": "lyle", "Madame Ounce": "madame-ounce",
	"Mail Carrier": "mail-carrier", "Makeup Lady": "makeup-lady", "Man In A Long Coat": "man-in-a-long-coat", "Man In A Teacup": "man-in-a-teacup", "Man In An Interview Suit": "man-in-an-interview-suit", "Man Walked By A Dog": "man-walked-by-a-dog",
	"Man Walking Backwards": "man-walking-backwards", "Man With A Bowl": "man-with-a-bowl", "Man With A Clipboard": "man-with-a-clipboard", "Man With A Fiddle": "man-with-a-fiddle", "Man With A Ladder": "man-with-a-ladder", "Man With A Sandwich": "man-with-a-sandwich",
	"Man With A Spoon": "man-with-a-spoon", "Man With A Stopwatch": "man-with-a-stopwatch", "Man With A Triangle": "man-with-a-triangle", "Man With His Arm Up": "man-with-his-arm-up", "Man With One Tomato": "man-with-one-tomato", "Man With Too Many Radios": "man-with-too-many-radios",
	"Man With Two Cups": "man-with-two-cups", "Marcy": "marcy", "Marjorie": "marjorie", "Marjorie And Little Pete": "marjorie-and-little-pete", "Marlene": "marlene", "Marv": "marv",
	"Marvin": "marvin", "Master Doug": "master-doug", "Maureen": "maureen", "Mavis": "mavis", "Maxine": "maxine", "Melvin": "melvin",
	"Merle": "merle", "Merv": "merv", "Milo": "milo", "Miss Quill, 1994": "miss-quill-1994", "Miss Thorn": "miss-thorn", "Mitch": "mitch",
	"Mo": "mo", "Mom, 1994": "mom-1994", "Monty": "monty", "Mr. Applewhite": "mr-applewhite", "Mr. Elver": "mr-elver", "Mr. Hobb": "mr-hobb",
	"Mr. Olmstead": "mr-olmstead", "Mr. Pell": "mr-pell", "Mr. Pottle": "mr-pottle", "Mr. Pruitt": "mr-pruitt", "Mr. Stubbs": "mr-stubbs", "Mr. Underhill": "mr-underhill",
	"Mrs. Applegate": "mrs-applegate", "Mrs. Beem": "mrs-beem", "Mrs. Crisp": "mrs-crisp", "Mrs. Lumley": "mrs-lumley", "Mrs. Pell": "mrs-pell", "Mrs. Teagarden": "mrs-teagarden",
	"Ms. Toque": "ms-toque", "Ms. Whitlock": "ms-whitlock", "Murray": "murray", "Museum Guide": "museum-guide", "Nacho Man": "nacho-man", "Nadine": "nadine",
	"Nan": "nan", "Nan Darn": "nan-darn", "Neil": "neil", "Neville": "neville", "Newlywed": "newlywed", "Night Guard Bill": "night-guard-bill",
	"Night Guard Phil": "night-guard-phil", "Night Nurse": "night-nurse", "Night driver": "night-driver", "Norb #1": "norb-1", "Norb #2": "norb-2", "Norb #3": "norb-3",
	"Norb, Sixteen": "norb-sixteen", "Norb, nine": "norb-nine", "Noreen": "noreen", "Norris": "norris", "Not Glenda": "not-glenda", "Not Norris": "not-norris",
	"Not The Sheriff": "not-the-sheriff", "Nurse Vivian": "nurse-vivian", "Odell": "odell", "Odette": "odette", "Odile": "odile", "Officer Tweed": "officer-tweed",
	"Old timer": "old-timer", "Opal": "opal", "Opaline": "opaline", "Orval": "orval", "Oscar": "oscar", "Otha": "otha",
	"Other Kyle": "other-kyle", "Other Len": "other-len", "Other Newlywed": "other-newlywed", "Other Tourist": "other-tourist", "Otis": "otis", "Ozzie": "ozzie",
	"Pam": "pam", "Paula": "paula", "Pearl": "pearl", "Philippa": "philippa", "Photographer": "photographer", "Piano Tuner": "piano-tuner",
	"Pickle Maker": "pickle-maker", "Plot Eight": "plot-eight", "Plot Seven": "plot-seven", "Priscilla": "priscilla", "Priya": "priya", "Ralph": "ralph",
	"Ranger Peg": "ranger-peg", "Real Estate Agent": "real-estate-agent", "Retired Crossing Guard": "retired-crossing-guard", "Retired Pilot": "retired-pilot", "Rex Verity": "rex-verity", "Rhonda": "rhonda",
	"Ride Vleem": "ride-vleem", "Roger": "roger", "Roxanne": "roxanne", "Roz": "roz", "Rudy": "rudy", "Rufus": "rufus",
	"Ruthie": "ruthie", "Santa": "santa", "Second Sock": "second-sock", "Skip": "skip", "Skullcrusher": "skullcrusher", "Small Vleem": "small-vleem",
	"Smaller Vleem": "smaller-vleem", "Smallest Vleem": "smallest-vleem", "Snack Guy": "snack-guy", "Some Kid's Mom": "some-kids-mom", "Somebody Small": "somebody-small", "Somebody's Husband": "somebodys-husband",
	"Source Guy": "source-guy", "Sploosh": "sploosh", "Stargazer": "stargazer", "Stu": "stu", "Substitute Teacher": "substitute-teacher", "Superfan": "superfan",
	"Swag Lady": "swag-lady", "Swan Lady": "swan-lady", "Tall Paul": "tall-paul", "Tammy": "tammy", "Tanya": "tanya", "Tasha": "tasha",
	"Teenager": "teenager", "The Announcer": "the-announcer", "The Auditor": "the-auditor", "The Barmaid (Norb)": "the-barmaid-norb", "The Baroness": "the-baroness", "The Chair, 1978": "the-chair-1978",
	"The Colonel": "the-colonel", "The Cook": "the-cook", "The Dinosaur": "the-dinosaur", "The Driver": "the-driver", "The Fourth One": "the-fourth-one", "The Grand Brim": "the-grand-brim",
	"The Great Shower": "the-great-shower", "The Guard (Norb)": "the-guard-norb", "The Guru": "the-guru", "The Instructor": "the-instructor", "The Intern": "the-intern", "The Judge": "the-judge",
	"The Lurker": "the-lurker", "The Mattress Prince": "the-mattress-prince", "The Mime, off duty": "the-mime-off-duty", "The Navigator": "the-navigator", "The Old Man (Norb)": "the-old-man-norb", "The Parade": "the-parade",
	"The Stranger": "the-stranger", "The Tail": "the-tail", "The Tourist": "the-tourist", "The Town Crier (Retired)": "the-town-crier-retired", "The Troll (Norb)": "the-troll-norb", "The Twin (Norb)": "the-twin-norb",
	"The Voice": "the-voice", "The Whole Group": "the-whole-group", "Theo": "theo", "Third Sock": "third-sock", "Tilly": "tilly", "Toby": "toby",
	"Todd": "todd", "Tomato Grower": "tomato-grower", "Tour Guide": "tour-guide", "Tourist": "tourist", "Town Mime": "town-mime", "Trent": "trent",
	"Trish": "trish", "Tuba Player": "tuba-player", "Tube": "tube", "Tyler": "tyler", "Vern": "vern", "Vince": "vince",
	"Vleem": "vleem", "Vleem 2": "vleem-2", "Vleem 3": "vleem-3", "Walt, 1989": "walt-1989", "Wanda, 1989": "wanda-1989", "Wing Lady": "wing-lady",
	"Winnie": "winnie", "Wizard Keith": "wizard-keith", "Woman In A Hurry": "woman-in-a-hurry", "Woman In Gardening Gloves": "woman-in-gardening-gloves", "Woman Who's New Here": "woman-whos-new-here", "Woman With A Basket": "woman-with-a-basket",
	"Woman With A Cash Box": "woman-with-a-cash-box", "Woman With A Leash": "woman-with-a-leash", "Woman With A Napkin On": "woman-with-a-napkin-on", "Woman With A Petition": "woman-with-a-petition", "Woman With Daffodils": "woman-with-daffodils", "Woman With Three Leashes": "woman-with-three-leashes",
	"Woodrow": "woodrow", "Worried caller": "worried-caller", "Yolanda": "yolanda", "Young Len": "young-len", "Commander Biscuits": "commander-biscuits", "The Chair": "the-chair",
	"The Dragon (Norb)": "the-dragon-norb", "The Tutorial": "the-tutorial", "Maurice": "maurice", "Deborah": "deborah", "The Tender King": "the-tender-king", "The Crumb": "the-crumb",
	"The First Gnome": "the-first-gnome", "My Pants": "my-pants", "My Chair": "my-chair", "Dewey": "dewey", "The Buffer": "the-buffer", "The Tube": "the-tube",
	"Somebody With A Duster": "somebody-with-a-duster", "Buddy": "buddy", "Princess": "princess", "Gravy": "gravy", "Mr. Business": "mr-business", "The Clerk": "the-clerk",
	"Zib, as he comes": "zib-as-he-comes", "Norb in the fishbowl": "norb-fishbowl", "Norb as a cow": "norb-cow"}


static func file(who: String) -> String:
	who = SAME.get(who, who)
	if Art.FACES.has(who): return Art.FACES[who]
	return NEW.get(who, "voice-" + HEARD.get(who, "speaker"))


static func anybody(who: String) -> bool:
	return Art.FACES.has(SAME.get(who, who)) or NEW.has(SAME.get(who, who))


## The painting, or nothing if it isn't done.
static func pic(which: String) -> Texture2D:
	var at := "res://art/face-%s.webp" % which
	return load(at) if ResourceLoader.exists(at) else null


## Everybody there is who can turn up beside their own words and has neither a picture nor a line in NEW. It's empty, or hands.gd fails.
static func strangers() -> Array:
	var all: Array = Cast.LOOKS.keys() + UI.FACES.keys() + Extras.table("FACES").keys()
	var more: Dictionary = Extras.table("LOOKS")
	for who: String in more: # some files keep other things under that name
		if more[who] is Dictionary and more[who].has("skin"): all.append(who)
	return all.filter(func(who: String) -> bool: return not anybody(who) and not HEARD.has(who) and not who.begins_with("Agent"))


## The ones still to be painted.
static func unpainted() -> Array:
	var files: Array = NEW.values() + VOICES.map(func(v: String) -> String: return "voice-" + v)
	return files.filter(func(f: String) -> bool: return not ResourceLoader.exists("res://art/face-%s.webp" % f))
