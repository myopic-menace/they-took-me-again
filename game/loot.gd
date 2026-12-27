class_name Loot
## Going through other people's things: what's in the drawers, the hats, and the pages in his pockets that show them.

## id: [name, words, kind]. "food" can be eaten, "shiny" is money to a raccoon, the rest is for keeping.
const FINDS := {
	"tender": ["Pocket tender", "Cold. Still crisp. There's always one more.", "food"],
	"nugget": ["Decoy nugget", "A nugget. In a TENDER town. I'll eat it. We won't make eye contact.", "food"],
	"fizzcan": ["Half a Mountain Fizz", "It's flat. It's warm. It's mine now.", "food"],
	"cookie": ["Raisin cookie", "It let me believe it was chocolate. This is why I've got trust issues.", "food"],
	"jerky": ["Gas station jerky", "Best before a year that doesn't have enough numbers in it.", "food"],
	"lemonbar": ["Lemon bar", "Mom's. I'd know that zest in the dark.", "food"],
	"soup": ["Can with no label", "It's either peaches or dog. Tonight, we find out.", "food"],
	"cheese": ["Emergency cheese", "It's got a little door in the wrapper.", "food"],
	"grape": ["One grape", "THE grape. It's followed me here.", "food"],
	"moonpie": ["Moon cheese", "It's only cheddar. Don't tell the forum.", "food"],
	"goo": ["Snack goo, green", "It tastes like pink.", "food"],
	"bottlecap": ["Bottle cap", "\"SORRY, TRY AGAIN.\" It's been saying that to me my whole life.", "shiny"],
	"spoon": ["A nice spoon", "You can see yourself in it. Upside down. More accurate.", "shiny"],
	"button": ["Brass button", "Off a uniform. Whose? I've got nine theories. They're all Gary.", "shiny"],
	"key": ["Key to nothing", "I've tried it on everything. That's how I know it's important.", "shiny"],
	"nickel": ["Wet nickel", "It's very clean. Somebody's been WASHING it.", "shiny"],
	"bell": ["Bicycle bell", "Ding. ...It's the most power I've ever had.", "shiny"],
	"trophyarm": ["Arm from a trophy", "It's still trying to bowl.", "shiny"],
	"ring": ["Mood ring", "It's gone gray. It says \"INDOORS\".", "shiny"],
	"foilball": ["Ball of tinfoil", "Somebody's FORMER hat. I salute them.", "shiny"],
	"saucerkey": ["Keys to a saucer", "There's a rabbit's foot on them. It's got four toes and a thumb.", "shiny"],
	"lint": ["Museum quality lint", "Gray. Soft. It's got layers.", ""],
	"tape": ["Unmarked VHS tape", "It says \"DO NOT TAPE OVER\". Somebody's taped over it. With golf.", ""],
	"sock": ["Left sock", "They always leave the left one. It's a message.", ""],
	"coupon": ["Expired coupon", "\"ONE FREE ANYTHING.\" It ran out yesterday.", ""],
	"glove": ["One glove", "The other one's out there. Waving.", ""],
	"map": ["Map of a different town", "Same streets. Same names. No BOWLING ALLEY.", ""],
	"receipt": ["Eleven foot receipt", "For one pack of gum.", ""],
	"cassette": ["Mixtape: \"for B.\"", "Nine songs. They're all about casseroles.", ""],
	"dentures": ["Somebody's teeth", "They're smiling. They KNOW something.", ""],
	"password": ["A password", "\"password\". It's genius. Nobody'd ever THINK of it.", ""],
	"mousetrap": ["Mousetrap, sprung", "There's a tiny note in it. \"NICE TRY.\"", ""],
	"rubberband": ["Rubber band ball", "The size of a fist. The weight of a secret.", ""],
	"batterydead": ["Dead battery", "I put it in the radio. Nothing. I took my hat OFF to it.", ""],
	"diary": ["Page from a diary", "\"Saw N. outside today. He looked surprised too.\"", ""],
	"photo": ["Blurry photo", "It's a thumb. Or it's a very tall man, a long way away, who LOOKS like a thumb.", ""],
	"yoyo": ["Yo-yo", "It goes down. It doesn't come back. That's just a ROCK, on a string.", ""],
	"cdrom": ["900 free hours", "Of the internet. It's from 1996. That's how it all started.", ""],
	"stapler": ["Red stapler", "It's got somebody's name scratched off it.", ""],
	"spork": ["A spork", "Neither one thing nor the other. It gets asked to everything, and it's not the best at any of it. Hello.", ""],
	"manual": ["Manual: how to use manuals", "Chapter one's called \"STOP\".", ""],
	"whistle": ["Dog whistle", "I can hear it. I'm not going to think about why.", ""],
	"pog": ["A pog", "Do you know what this was WORTH, in 1995? Nothing. But we didn't know.", ""],
	"tie": ["Clip-on tie", "Dad wore these. He said a real one's just a leash with ambition.", ""],
	"candle": ["Birthday candle", "Half burnt. It smells like a wish.", ""],
	"balloon": ["Balloon, popped", "There are a LOT of these about lately.", ""],
	"glitter": ["Glitter", "I touched it once. I'll have it for the rest of my life.", ""],
	"horoscope": ["Torn out horoscope", "\"You'll be going on a long trip. Pack a jacket.\"", ""],
	"earplug": ["One earplug", "Used. Underneath, somebody's written \"NORB\", and a date.", ""],
	"flyer": ["Lost cat flyer", "\"LOST: CAT. ROUND.\" That's Commander Biscuits. He isn't lost. He's undercover.", ""],
	"golfpencil": ["Tiny pencil", "For a tiny secretary.", ""],
	"compass": ["Broken compass", "It only points at the bowling alley.", ""],
	"tooth": ["Very large tooth", "Cow. Or a cow's BIG BROTHER.", ""],
	"feather": ["A feather", "It's got a serial number.", ""],
	"instructions": ["Page 4 of 9", "\"...and that's how you put the sky back.\" What was on page three?", ""],
	"doll": ["Action figure of me", "It's a guy in a hat. It's from 1974. That's before I had the hat.", ""],
	"goowrench": ["Wrench, three handed", "You'd need a friend. Or a different body.", ""],
	"zcoupon": ["Vleem coupon", "\"BUY ONE HUMAN, GET ONE JACKET.\"", ""],
	"eyedrops": ["Eye drops, stalk size", "There's a straw in the box.", ""],
	"zbadge": ["Employee of the Eon", "It's Plorb. He's crying in the photo. Happy crying. I think.", ""],
	"dust": ["Moon dust", "It gets everywhere. It was in here before the POCKET was.", ""],
	"golfball": ["A very old golf ball", "Somebody hit this a LONG way.", ""],
	"beige": ["Something beige", "I don't know what it is. I've already forgotten it.", ""],
	"memo": ["Bureau memo", "\"PLEASE STOP TAKING THE MEMOS.\"", ""],
	"token": ["Metro token", "1961. Good for ninety feet.", "shiny"],
	"arrowhead": ["Arrowhead", "It says \"CAMP SOGGY BOTTOM\" on the back.", ""],
	"smore": ["Fossil s'more", "From 1986. It's load bearing.", "food"],
	"redyarn": ["Red yarn", "Thirty yards. I can implicate the bowling alley from here.", ""],
	"carbon": ["Carbon paper", "Mom wrote BUY MILK on it. I've got her saying it four times.", ""],
	"tripod": ["Tripod", "Three good legs, and absolutely no excuse for the photos.", ""],
	"lenscap": ["Lens cap", "Solved the eclipse.", "shiny"],
	"lenscloth": ["Lens cloth", "I took a whole civilization off the Moon with this.", ""],
	"sideb": ["Blank cassette", "Side A's blank. Side B's me, checking.", ""],
	"eggtimer": ["Kitchen timer", "It's counting down to something. I bought it running.", ""],
	"graphpaper": ["Graph paper", "One square for every square foot of basement. I'm out of paper.", ""],
	"spike": ["Receipt spike", "Wanda calls it filing. I call it a warning to the other receipts.", "shiny"],
	"voidstamp": ["Rubber stamp", "It says void. I've got the whole night free.", ""],
	"mildsauce": ["Mild sauce", "So mild I apologized to it.", "food"],
	"creamer": ["Coffee creamer", "Best before yesterday. How'd they know I'd be here today?", "food"],
	"trickcandle": ["Trick candle", "We buried it lit.", ""],
	"lunchbag": ["Lunch bag", "My name's on both sides. Mom knows I approach from the rear.", "food"],
	"felt": ["Felt samples", "Midnight, and Deeper Midnight. I can tell. Give me a minute.", ""],
	"hatmirror": ["Hat mirror", "It shows you the back of your own head. First time we've met.", "shiny"],
	"dresssock": ["Dress sock", "Black. For court.", ""],
	"cowbell": ["Cowbell", "No clapper. It's a stealth model.", "shiny"],
	"gatekey": ["Gate key", "Gus keeps it under a rock marked NO KEY.", "shiny"],
	"doorchain": ["Door chain", "It lets in exactly one eye and a sales pitch.", "shiny"],
	"housekey": ["House key", "It was under the fake rock. The fake rock was in the safe.", "shiny"],
	"libcard": ["Library card", "The photo's from before the hat. Good luck proving anything.", ""],
	"townmap": ["Map of this town", "\"YOU ARE HERE.\" I moved. It still says it.", ""],
	"dogflyer": ["Lost dog flyer", "Answers to \"Buddy\". So do I, if a guy sounds mad enough.", ""],
	"transfer": ["Bus transfer", "Good for one hour. The next bus is in seventy minutes.", ""],
	"phonebook": ["Page from a phone book", "Somebody's circled Plunkett. In my pencil. ...Oh.", ""],
	"onecamera": ["Disposable camera", "Twenty seven chances. Twenty six, if you want to know if it works.", ""],
	"taxes": ["Floppy disk", "I labeled it TAXES, so nobody'd open it. Please don't let it be taxes.", ""],
	"modem": ["Modem manual", "Page one says to go online for help. I'll wait here.", ""],
	"padlock": ["Padlock", "Still locked. They took the shed.", "shiny"],
	"comb": ["Beard comb", "It's got 31 teeth. It had 32 before the beard.", ""],
	"ketchup": ["19 ketchup packets", "I've got a system. One a month. I'm good till the summer after next.", "food"],
	"magnet": ["Fridge magnet", "I've had it on the fridge, the boiler, and one of Brad's fillings. It held.", "shiny"],
	"wingnut": ["Wing nut", "Righty tighty. I've been turning it since Thursday.", "shiny"],
	"deposit": ["Deposit slip", "Four dollars and eleven cents. Under \"purpose\", I'd put \"WAR CHEST\".", ""],
	"sardines": ["Can of sardines", "I've shaken it. There's six. They've got more room than I have.", "food"],
	"tidetable": ["Tide table", "For Ohio. It's just the word \"no\", 365 times.", ""],
	"ruler": ["Eleven inch ruler", "Somebody's got the other inch. And they're MEASURING with it.", ""],
}

## what sort of thing is in what sort of place
const WHERE := {
	"kitchen": ["spoon", "soup", "cheese", "lemonbar", "spork", "coupon", "grape", "tender", "rubberband", "batterydead", "mousetrap", "candle", "eggtimer", "mildsauce", "creamer", "magnet", "sardines"],
	"clothes": ["sock", "glove", "tie", "lint", "button", "nickel", "ring", "receipt", "diary", "earplug", "lunchbag", "felt", "felt", "hatmirror", "dresssock", "comb"],
	"paper": ["receipt", "manual", "map", "password", "instructions", "diary", "horoscope", "photo", "golfpencil", "stapler", "flyer", "carbon", "lenscloth", "graphpaper", "voidstamp", "libcard", "townmap", "dogflyer", "phonebook", "modem"],
	"garage": ["key", "batterydead", "manual", "whistle", "compass", "tape", "bell", "rubberband", "mousetrap", "tooth", "redyarn", "tripod", "cowbell", "gatekey", "modem", "padlock", "wingnut"],
	"trash": ["bottlecap", "tender", "foilball", "jerky", "dentures", "sock", "balloon", "flyer", "receipt", "coupon", "mildsauce", "trickcandle", "lunchbag", "townmap", "dogflyer", "ketchup"],
	"couch": ["nickel", "nugget", "foilball", "lint", "fizzcan", "button", "pog", "key", "golfpencil", "cookie", "lenscap", "housekey", "libcard", "transfer", "deposit"],
	"junk": ["pog", "yoyo", "cdrom", "cassette", "tape", "trophyarm", "glitter", "doll", "dentures", "candle", "feather", "photo", "redyarn", "tripod", "lenscap", "sideb", "doorchain", "taxes", "tidetable"],
	"shop": ["bottlecap", "jerky", "coupon", "fizzcan", "glitter", "pog", "cookie", "ring", "receipt", "spike", "creamer", "onecamera", "ketchup"],
	"alien": ["goo", "goowrench", "zcoupon", "eyedrops", "zbadge", "saucerkey", "spork", "lint", "instructions", "wingnut"],
	"moon": ["dust", "moonpie", "golfball", "button", "saucerkey", "photo", "instructions", "lenscloth", "onecamera"],
	"bureau": ["beige", "memo", "stapler", "golfpencil", "password", "feather", "horoscope", "carbon", "voidstamp", "taxes", "ruler"],
	"woods": ["smore", "smore", "bottlecap", "whistle", "arrowhead", "compass", "smore", "tooth", "sock", "bell", "padlock", "sardines", "tidetable"],
	"below": ["token", "token", "token", "earplug", "glove", "nickel", "key", "lint", "map", "diary", "sideb", "transfer"],
}
const KINDS := {"fridge": "kitchen", "stove": "kitchen", "sink": "kitchen", "counter": "kitchen", "icebox": "kitchen", "tupper": "kitchen", "picnic": "kitchen",
	"dresser": "clothes", "locker": "clothes", "washer": "clothes", "bunk": "clothes", "bed": "clothes", "clothes": "clothes", "coatrack": "clothes", "tent": "clothes",
	"filing": "paper", "desk": "paper", "bigshelf": "paper", "recordshelf": "junk", "shelf": "junk", "mailbox": "paper", "workbench": "garage", "hay": "garage", "trough": "garage", "tractor": "garage",
	"bin": "trash", "bags": "trash", "dumpster": "trash", "pizza": "trash", "cans": "trash", "heap": "trash", "couch": "couch", "armchair": "couch", "waitbench": "couch", "booth": "couch", "showbed": "couch", "mattstack": "couch",
	"boxes": "junk", "crate": "junk", "partycrate": "junk", "gifts": "junk", "lostheap": "junk", "hatchback": "garage", "stall": "shop", "conbooth": "shop", "kiosk": "shop", "shoprack": "shop",
	"filepod": "alien", "goodesk": "alien", "nestbed": "alien", "blobseat": "alien", "cubicle": "bureau", "beigebox": "bureau", "canoerack": "woods", "rover": "moon", "lander": "moon"}
## Where the sort of place is too wide: what's really in this one. Nobody keeps a birthday candle in the fridge.
const ONLY := {
	"fridge": ["cheese", "lemonbar", "grape", "tender", "mildsauce", "creamer", "magnet", "batterydead"],
	"icebox": ["cheese", "grape", "tender", "creamer", "sardines"],
	"stove": ["tender", "lemonbar", "eggtimer", "mousetrap", "spoon"],
	"sink": ["rubberband", "mousetrap", "batterydead", "spoon", "eggtimer", "soup"],
	"counter": ["spoon", "spork", "coupon", "rubberband", "batterydead", "candle", "eggtimer", "soup", "sardines", "magnet"],
	"picnic": ["spork", "spoon", "cheese", "tender", "mildsauce", "grape", "sardines", "lemonbar", "candle"],
	"washer": ["sock", "button", "nickel", "lint", "glove", "receipt", "dresssock"],
	"dresser": ["sock", "glove", "tie", "button", "ring", "diary", "earplug", "felt", "hatmirror", "dresssock", "comb"],
	"bed": ["sock", "lint", "earplug", "diary", "nickel", "glove", "lunchbag", "dresssock", "hatmirror"],
	"bunk": ["sock", "lint", "earplug", "diary", "nickel", "glove", "lunchbag", "ring", "comb"],
	"clothes": ["sock", "glove", "tie", "lint", "button", "nickel", "receipt", "dresssock", "felt", "lunchbag", "comb", "ring"],
	"coatrack": ["glove", "button", "nickel", "ring", "receipt", "earplug", "comb", "lunchbag", "tie"],
	"bigshelf": ["manual", "map", "instructions", "townmap", "phonebook", "modem", "horoscope", "libcard", "graphpaper", "photo", "golfpencil", "lenscloth"],
	"mailbox": ["flyer", "dogflyer", "horoscope", "townmap", "phonebook", "instructions", "photo", "coupon", "receipt", "cdrom", "libcard"],
	"recordshelf": ["cassette", "sideb", "tape", "photo"],
	"hay": ["tooth", "cowbell", "whistle", "mousetrap", "gatekey", "key"],
	"trough": ["tooth", "cowbell", "key", "bell", "wingnut"],
	"tractor": ["key", "wingnut", "gatekey", "cowbell", "manual", "batterydead"],
	"workbench": ["key", "batterydead", "manual", "compass", "bell", "rubberband", "redyarn", "padlock", "wingnut", "tape", "tripod", "modem", "mousetrap"],
	"hatchback": ["tripod", "manual", "batterydead", "key", "whistle", "tape", "compass"],
	"pizza": ["tender", "mildsauce", "receipt", "coupon", "ketchup"],
	"cans": ["bottlecap", "foilball", "fizzcan"],
	"gifts": ["yoyo", "doll", "pog", "glitter", "ring", "cookie", "candle"],
	"lostheap": ["glove", "earplug", "dentures", "key", "ring", "doll", "yoyo", "button"],
}
## Rooms where whatever's on the shelves is for sale.
const SHOPS := ["Gulp 'n' Go", "Circuit Barn", "Oodlemart", "The Restless Inn", "Everything's $1.50"]
## Where somebody might really have left a hat.
const HATTY := ["dresser", "locker", "clothes", "bed", "bunk", "coatrack", "tent", "couch", "armchair", "waitbench", "boxes", "crate", "partycrate", "gifts", "lostheap", "shelf", "shoprack", "stall", "conbooth", "showbed", "hatchback",
	"washer", "filepod", "nestbed", "blobseat", "rover", "lander", "canoerack"]
const PLACE := {"ship": "alien", "home": "alien", "zib": "alien", "con": "alien", "moon": "moon", "bunker": "bureau", "lake": "woods", "under": "below"}
const CALLED := {"fridge": "Fridge", "stove": "Oven", "sink": "Under the sink", "counter": "Drawer", "bigshelf": "Shelves", "recordshelf": "Records", "waitbench": "Under the seats", "stall": "Under the stall", "conbooth": "Under the table", "shoprack": "Rack",
	"mattstack": "Between the mattresses", "showbed": "Under the pillow", "booth": "Under the cushions", "couch": "Down the back of the couch", "armchair": "Down the side of the chair", "bin": "Trash can", "bags": "Trash bags", "boxes": "Box", "cans": "Empty cans", "clothes": "Pile of clothes",
	"filepod": "File pod", "goodesk": "Desk drawer", "blobseat": "Under the seat", "beigebox": "Beige box", "heap": "Heap", "hatchback": "Trunk of a car", "bed": "Under the bed", "bunk": "Under the bunk", "gifts": "Gifts", "coatrack": "Coat pockets", "shelf": "Shelf"}

## Hats to find: [id, name, words, where it is]
const OWN_HATS := [
	["dayfedora", "The Day Fedora", "Cream. For weddings, boats, and lying.", "pudding:momdresser"],
	["camofedora", "The Camo Fedora", "I put it down once. It took me a week.", "farm:"],
	["denimfedora", "The Denim Fedora", "It's got a pocket. On the hat.", "east:"],
	["doublefedora", "The Double Fedora", "A fedora, with a fedora on. For when one brim's not ENOUGH brim.", "mall:"],
	["leopardfedora", "The Leopard Fedora", "Somebody's aunt is missing this.", "hill:"],
	["hivisfedora", "The Safety Fedora", "You can see it from space. I asked.", "under:"],
	["tenderfedora", "The Breaded Fedora", "Buttermilk. Panko. Three hundred and fifty degrees. Do not wear near raccoons.", "lake:"],
	["pizzafedora", "The Corrugated Fedora", "Handmade, from one extra large pepperoni. It's still a bit warm.", "basement:"],
	["mothership", "The Mothership", "The lights go around. Mine is the only head with a landing pad.", "ship:"],
	["woolfedora", "The Knitted Fedora", "Mom made it. She says it's a hat, hon, not a \"statement\".", "pudding:"],
	["goofedora", "The Goo Fedora", "It's alive. It LIKES me.", "home:"],
	["moonfedora", "The Crater Fedora", "One small brim for man.", "moon:"],
	["beigefedora", "The Beige Fedora", "I forget I'm wearing it. So does everyone. That's how it works.", "bunker:"],
	["cone", "Traffic cone", "People drive around me now. It's a kind of respect.", "east:"],
	["colander", "Colander", "It lets the bad thoughts drain.", "con:"],
	["lampshade", "Lampshade", "I'm the life of the party. There's no party. I'm just the life.", "zib:"],
	["flossfedora", "The Candy Floss Fedora", "It's pink. It's sticky. I've got a wasp, and I've got style.", "fair:"],
	["operator", "The Operator", "It's got a headset. For taking calls. And for looking like I've got SOMEBODY to call.", "won"],
	["partyfedora", "The Fifth Birthday Fedora", "It's pointy. It's got a pompom. I'm thirty four, and I've EARNED this.", "won"],
	["gradfedora", "The Graduate", "It's a trilby with a mortarboard on. It's the most qualified hat I own.", "won"],
	["sleuthfedora", "The Small Print", "It's got a brim at the front, a brim at the back, and flaps. It's a fedora that's looked into things.", "won"],
	["rainfedora", "The Forecaster", "It's yellow. It's waterproof. It's the only hat I own that WANTS to go outside.", "won"],
	["duckfedora", "The Procedure", "There's a rubber duck on it. The duck's part of the procedure. Nobody will say which part.", "won"],
	["wigfedora", "The Barrister", "It's a fedora with a WIG in it. It's a hat that's got its own hair. It's further ahead than I am.", "won"],
	["cornfedora", "The Buckeye", "There's corn on it. It's from Ohioland. In real Ohio, that's just called a hat.", "won"],
	["loopfedora", "The Tuesday", "It's got a clock on it. It always says nine. Twice a day, it's a warning.", "won"],
	["ladyfedora", "The Princess", "It's a copy of the First Fedora. It's a ladies' hat. They're ALL ladies' hats.", "won"],
	["rollfedora", "The Basement Master's Fedora", "Purple. It's plus two to everything. I decided.", "won"],
	["beanfedora", "The Morning Fedora", "Brown. Warm. It smells like being on time.", "won"],
	["wingfedora", "The Frequent Fedora", "It's got wings on. I've been up three feet, and I've been DOWN again.", "won"],
	["cubefedora", "The First Fedora", "It's all corners. It doesn't fit any known head. It was made for a BETTER one.", "won"],
	["noirfedora", "The Private Fedora", "It's the same hat, but it's seen things. Mostly it's seen me.", "won"],
	["thimble", "The Fountain", "It's a thimble. They took it off the town square and gave it to me. It fits my thumb. I wear it on my head. I've earned that.", "won"],
	["goldfedora", "The Golden Fedora", "It isn't gold. It's batter. It's got a best before date. It's the best before date of my life.", "won"],
	["goosefedora", "The Aide's Fedora", "White felt. Blue band. One real feather. He gave it to me himself. He was biting me at the time.", "won"],
	["stratoliner", "The Stratoliner", "1958. One owner. Two heads, now. It smells like cedar, and other people's Christmases.", "won"],
	["spotter", "The Spotter's Cap", "It's got binoculars on it. For looking at OTHER hats.", "won"],
	["stakefedora", "The Stakeout Fedora", "It's got a branch on it. I've been a bush in four counties.", "won"],
	["hat54", "The Careful Hat", "\"One careful head.\" There's a note in the band. \"Good luck. It's yours now.\"", "won"],
	["pillow", "The Pillow Hat", "First prize for not buying a mattress. It's a small mattress.", "won"],
	["asbestos", "The Flameproof Fedora", "For the comments. It's rated up to three hundred replies.", "won"],
	["petder", "His Own Small Hat", "He sent it from Florida. He's doing well. He's very golden.", "won"],
	["clausfedora", "The Claus", "It was in the chimney. It's warm. It's ALWAYS warm.", "won"],
	["stargazer", "The Astronomer", "It's got the whole sky on. Dale's near the back.", "won"],
	["nightcap", "The Nightcap", "It's for sleeping in. I've gone to the STORE in it.", "won"],
	["boater", "The Campaign Boater", "Two hundred and six people voted for what's under this.", "won"],
	["raccoonhat", "The Don's Spare", "It's tiny. It's on an elastic. It's the greatest honor of my life.", "trade"],
]

static var _all_hats: Array = []
## All of them, with the ones from extras/.
static var HATS: Array:
	get:
		if _all_hats.is_empty(): _all_hats = OWN_HATS + Extras.lists("HATS")
		return _all_hats



static func words(id: String) -> Array:
	for h: Array in HATS:
		if h[0] == id:
			return h
	return []


static func hats_found() -> int:
	return HATS.filter(func(h: Array) -> bool: return h[0] in G.owned).size()


static func count(kind := "shiny") -> int:
	var n := 0
	for k: String in G.finds:
		if FINDS.has(k) and FINDS[k][2] == kind:
			n += int(G.finds[k])
	return n


## Is this a thing you could go through, and has he not yet?
static func full(p: Place, id: String) -> bool:
	return p.things.has(id) and p.things[id].has("kind") and not G.looked.has("got_%s_%s" % [p.key, id])


## What sort of place this drawer is. A shelf in a shop isn't a shelf in a library.
static func sort(p: Place, id: String) -> String:
	var kind: String = p.things[id].get("kind", "")
	if kind in ["bigshelf", "shelf"]:
		var r := p.room_of(p.things[id].at)
		if r >= 0 and p.rooms[r].name in SHOPS: return "shop"
	return KINDS.get(kind, "")


## Everything that might be in it, because it's the kind of thing that would be.
static func pool(p: Place, id: String) -> Array:
	var kind: String = p.things[id].get("kind", "")
	var in_ := sort(p, id)
	if in_ == "": return []
	var l: Array = (WHERE[in_] if in_ == "shop" else ONLY.get(kind, WHERE[in_]) as Array).duplicate()
	if PLACE.has(p.key): # somewhere with things of its own. Nobody keeps an arrowhead in a fridge, though
		l += WHERE[PLACE[p.key]].filter(func(k: String) -> bool: return kind not in ["fridge", "icebox", "stove"] or FINDS[k][2] == "food")
	return l


## How likely there's something in one that hasn't got anything he's bound to find. People keep junk in a box, and very
## little in an oven. How many have got something in is NewTown.SHARE, and this is which: the likelier ones go first.
const LIKELY := {"kitchen": 0.25, "clothes": 0.3, "paper": 0.2, "garage": 0.35, "trash": 0.35, "couch": 0.35, "junk": 0.4, "shop": 0.25, "alien": 0.3, "moon": 0.35, "bureau": 0.25, "woods": 0.35, "below": 0.35}
## What he says when there's nothing.
const NOTHING := {
	"kitchen": ["Nothing. Just kitchen things, being used.", "It's all plates. Not one SECRET plate.", "Oven mitts. A left and a left. Somebody's got a system.", "It's a whisk, and nothing to whisk. I know the feeling.", "Four measuring cups. They all agree with each other. That's rehearsed.", "There's a drawer liner. Under it, there's more drawer.", "Clean. All the way to the back. Mom would like these people."],
	"clothes": ["It's just clothes. They're folded. Who does that?", "Nothing in the pockets. I checked them twice.", "It smells like lavender. Somebody's hiding something, or somebody's tidy.", "Sweaters. They're in order. Light to dark. It's like a sunset that buttons.", "Everything in here has been ironed. Even the sleeves of the scarf.", "Hangers. All facing the same way. Like they're waiting.", "It's all beige. That's either no secrets or ONE secret."],
	"paper": ["It's bills. It's only bills. Poor guy.", "Nothing. It's in alphabetical order, and it's STILL nothing.", "A warranty. For a toaster. They kept the envelope.", "Blank paper. Or very, very faint writing. ...No. Blank.", "It's a folder marked \"MISC\". There's a smaller folder in it, marked \"MISC\".", "Rubber stamps. \"PAID.\" \"PAID.\" \"PAID.\" Good for them.", "Somebody's kept every receipt since they moved in. None of them's for anything good."],
	"garage": ["Just tools. And they're all where they go.", "Sawdust. Ordinary sawdust.", "Nails, by size. In baby food jars. This is the most honest man in town.", "An extension cord. Wound up properly. I closed it again, out of respect.", "There's an outline where a wrench goes. The wrench is in it. Nothing to see here.", "Half a can of white paint. I looked under it. It's a ring of white paint.", "Twine. A lot of twine. Not enough to be suspicious. I checked with my hands."],
	"trash": ["It's just trash. I've got standards.", "Somebody's already been through this. PROFESSIONALLY.", "It's been rinsed. They rinse their trash here.", "Newspaper. Yesterday's. The crossword's done, in pen. Show-off.", "A pizza box, folded flat. No clues. No pizza either.", "It's a new bag. Somebody got here before the evidence did.", "Junk mail. They didn't even open it. That's how you MISS things."],
	"couch": ["Crumbs. I'll leave them for the next guy.", "Nothing down there but springs.", "A cushion, and under it, the other side of the cushion.", "It's warm. I don't have any other findings.", "Somebody's vacuumed under here. Who VACUUMS under here?", "A zipper. It goes to more cushion.", "My hand went in up to the elbow. My hand came back. That's all I've got."],
	"junk": ["It's packing paper. All the way down.", "Empty. Somebody's keeping a box of nothing.", "It's a box for a lamp. There's no lamp. There's a drawing of a lamp.", "Bubble wrap. Every one's been popped. There's nothing left for anybody.", "It says \"FRAGILE\". It's air. It was very well protected.", "There's a smaller box inside. I got my hopes up. It's boxes from here on.", "Cables. They don't go to anything. I've got the same box at home."],
	"shop": ["It's all for sale. I'm not a thief.", "Just stock. In rows.", "There's a price on it. There's a price on ALL of it.", "It's the back of the shelf. The front was better.", "Eight of the same thing. The eighth one's facing the wall. I turned it around.", "Somebody's dusted. That's a store with nothing to hide, or a good duster.", "The one behind it is the same as the one in front. I went four deep."],
	"alien": ["Nothing. Or it's something, and I can't SEE it.", "Empty. Very clean. Suspiciously clean.", "It closed by itself. It was very polite about it.", "There's a hum in here. It stopped when I leaned in. It's shy.", "It's a drawer inside a drawer inside a drawer. The last one's too small for my hand.", "It lit up. It looked at me. It went off again. I've had dates like that.", "There's a label. It's just a shape. It's a very STERN shape."],
	"moon": ["Nothing. It's the Moon. It's MOSTLY nothing.", "Just more Moon.", "Dust. It's got one footprint in it. It's mine. Just now.", "It's a checklist. Everything's checked. They were very thorough about leaving.", "I opened it and nothing fell out. Nothing falls much, up here.", "A flag, folded. I folded it again. Tighter.", "It's cold, and it's empty, and it's got a great view. I've stayed in worse."],
	"bureau": ["It's empty. There's a form in it that says it's empty.", "Nothing. They're very good at nothing.", "There's a sheet that says who opened it last. It's blank. That's a LIE, as of now.", "Paper clips. They're chained together. Then they're chained to the drawer.", "It's a tab that says \"P\". There's nothing behind it. I tried \"N\" too.", "A ruler. It's got the numbers blacked out.", "Two identical ties. Neither one of them would talk."],
	"woods": ["Pine needles. I'm not falling for that.", "Nothing but a moth. He's got it nice in there.", "Acorns. In a row. Somebody small has got a plan.", "It's damp, and it smells like pencils. That's just wood. That's what wood smells like.", "A leaf. I held it up to the light. It's a leaf.", "There's a spider. We looked at each other. We both had other things to do.", "Somebody's swept it. In the woods. I'd like to meet them."],
	"below": ["Dust. And a bit of dark.", "Nothing. Somebody got here before me. In about 1961.", "A light bulb. It doesn't work. I put it back. It's got enough problems.", "It's a drip. I waited for the next one. It was the same drip.", "There's a chalk mark. It says \"CHECKED\". Well, now it's been checked twice.", "Nothing. But it echoes, so it sounds like more.", "A spare fuse box, for the fuse box. There's no spare fuse."]}


## Something to eat, or to build with. There's one of each in town to find, and after that they're rarer than the rest.
static func useful(k: String) -> bool:
	return FINDS[k][2] == "food" or WsOrders.SORTS.values().any(func(l: Array) -> bool: return k in l) or Workshop.GADGETS.values().any(func(q: Dictionary) -> bool: return q.needs.any(func(n: Array) -> bool: return k in n[1]))


static func nothing(p: Place, id: String) -> String:
	return Fresh.of(NOTHING.get(sort(p, id), NOTHING.junk))


## The same things are always in the same places, all through a game (newtown.gd). Mostly it's one thing or nothing: he
## isn't the first to have looked. The very first time there's always something, or he'd never know to look.
static func inside(p: Place, id: String) -> Array:
	var rng := RandomNumberGenerator.new()
	rng.seed = NewTown.drawer("%s/%s" % [p.key, id])
	var l := pool(p, id)
	var out: Array = []
	for h: Array in HATS:
		if h[0] not in G.owned and where(p, h) == id:
			out.append(h[0])
	var sure := NewTown.sure(p, id) # instead of as many of the others
	out += sure
	rng.randi() # how many there were, once. What's in it is still what it was
	var k: String = l[rng.randi() % l.size()] if not l.is_empty() else ""
	var more := (0.3 if Traits.has("magpie") else 0.0) + Traits.level("rummage") * 0.015 + Gear.drawers() + Stock.drawers()
	var there := false
	if NewTown.number() == 0:
		var odds: float = (LIKELY.get(sort(p, id), 0.3) if sure.is_empty() else 0.0) + more
		if k != "" and useful(k): odds *= 0.4
		there = rng.randf() < odds
	else:
		if k != "" and useful(k) and rng.randf() > 0.4: # something else, then, most of the time
			var rest := l.filter(func(q: String) -> bool: return not useful(q))
			if not rest.is_empty(): k = rest[rng.randi() % rest.size()]
		if k != "" and p.key == "pudding" and NewTown.good(k) != NewTown.afar(p, id) and rng.randf() > NewTown.KEEP: # the good ones are a walk away
			var rest := l.filter(func(q: String) -> bool: return NewTown.good(q) == NewTown.afar(p, id) and not useful(q))
			if not rest.is_empty(): k = rest[rng.randi() % rest.size()]
		there = NewTown.by_chance(p, id) or rng.randf() < more * (0.4 if k != "" and useful(k) else 1.0)
	if k != "" and k not in out and (there or out.is_empty() and not G.did("first_finds")): out.append(k)
	return out


static var _through := [null, 0, []] # the last place's things, how many, and which of them can be gone through

## Rooms he never gets into, whatever's in them.
const SHUT := {"ship": "Bridge"}
## Places he only goes to in the story. Once that's over, whatever he hasn't found there has turned up somewhere else.
const GONE := {"ship": "home", "bunker": "pudding"}

static func shut(p: Place, id: String) -> bool:
	return SHUT.has(p.key) and p.rooms.any(func(r: Dictionary) -> bool: return r.name == SHUT[p.key] and Rect2(r.rect).has_point(Vector2(p.things[id].at.x, p.things[id].at.z)))


static var still := false # for the test: as if it weren't over
static func over() -> bool: return not still and Game.me != null and Game.me.story != null and Game.me.story.at_least("after")


## Which container a hat is in: the one it names, or else one picked for good. If he'd been through that one before the hat
## was in it (an older version kept hats in odder places), it's in the next one along.
static func where(p: Place, h: Array) -> String:
	var at: String = h[3]
	if h[0] not in G.owned and over() and GONE.has(at.trim_suffix(":")): at = GONE[at.trim_suffix(":")] + ":"
	if at.get_slice(":", 0) != p.key:
		return ""
	var id := at.get_slice(":", 1)
	if id != "" and NewTown.number() == 0:
		return id
	if not is_same(_through[0], p.things) or _through[1] != p.things.size(): # there are hundreds of them in town
		_through = [p.things, p.things.size(), p.things.keys().filter(func(k: String) -> bool: return k.begins_with("x_") and p.things[k].has("kind") and not p.pens.any(func(q: Dictionary) -> bool: return (q["in"] as Rect2).has_point(Vector2(p.things[k].at.x, p.things[k].at.z))))] # never in the cell
	var all: Array = _through[2].duplicate()
	var good: Array = all.filter(func(k: String) -> bool: return p.things[k].kind in HATTY)
	if good.is_empty(): good = all
	if good.is_empty(): return ""
	if h[0] not in G.owned: # not in the sheriff's cell, or anywhere else that's kept shut
		var out := func(k: String) -> bool: return not p.pens.any(func(q: Dictionary) -> bool: return (q["in"] as Rect2).has_point(Vector2(p.things[k].at.x, p.things[k].at.z)))
		if good.any(out): good = good.filter(out)
		if all.any(out): all = all.filter(out)
		if SHUT.has(p.key):
			good = good.filter(func(k: String) -> bool: return not shut(p, k))
			all = all.filter(func(k: String) -> bool: return not shut(p, k))
			if good.is_empty(): good = all
	good.sort()
	all.sort()
	var n := absi(NewTown.drawer(h[0]))
	if h[0] not in G.owned:
		for l: Array in [NewTown.placed(p, good, true), good, all]: # it's a walk to a good hat
			for i in l.size():
				if full(p, l[(n + i) % l.size()]): return l[(n + i) % l.size()]
	return good[n % good.size()]


# ================================================================ going through it
class Rummage extends Mini:
	## One thing at a time, with commentary.
	var list: Array = []
	var shown := 0
	var clock := 0.0
	const EACH := 0.55

	func begin() -> void:
		list = o.list

	func step(dt: float) -> void:
		if ended or shown >= list.size():
			return
		clock += dt
		if fmod(clock, 0.18) < dt:
			Sound.play("step", -18.0, randf_range(1.1, 1.5))
		if clock > EACH:
			clock = 0.0
			shown += 1
			Sound.play("clue" if list[shown - 1] not in Loot.FINDS else "pick")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or not (Mini.pressed(e) or e.is_action_pressed("g_back")):
			return
		get_viewport().set_input_as_handled()
		if shown < list.size():
			shown = list.size()
			Sound.play("pick")
		else:
			Sound.play("item")
			end()

	func _draw() -> void:
		var h := 124.0 + list.size() * 92.0
		grow(h + 40)
		var r := Rect2(size / 2 - Vector2(330, h / 2), Vector2(660, h))
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.45))
		draw_rect(r, Color("121416"))
		draw_rect(r, UI.LINE, false, 2.0)
		text(r.position + Vector2(22, 38), (o.name as String).to_upper(), 28, UI.GREEN, Kit.bold)
		for i in list.size():
			var q := Rect2(r.position + Vector2(20, 58 + i * 92), Vector2(620, 84))
			draw_rect(q, Color("1b1e20"))
			if i < shown:
				var hat := Loot.words(list[i])
				var it: Array = [hat[1], hat[2], "hat"] if not hat.is_empty() else Loot.FINDS[list[i]]
				PocketPics.draw(self, q.position + Vector2(42, 42), list[i])
				text(q.position + Vector2(86, 28), it[0], 23, UI.AMBER if it[2] != "hat" else Color("ff9ad8"), Kit.bold)
				if it[2] != "hat": # what sort of thing it is, the same word as in the coat
					var kind: String = Uses.of(list[i]).kind
					text(Vector2(q.end.x - 12 - Kit.bold.get_string_size(kind, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x, q.position.y + 26), kind, 17, Color(Uses.KINDS[kind][1]), Kit.bold)
				draw_multiline_string(Kit.ui, q.position + Vector2(86, 51), it[1], HORIZONTAL_ALIGNMENT_LEFT, 524, 19, 2, UI.TEXT)
			elif i == shown:
				bar(q.position + Vector2(86, 36), 460, clock / EACH, UI.DIM)
		middle(Vector2(r.get_center().x, r.end.y - 18), ("%s takes it all." % Controls.key("use")) if shown >= list.size() else "Going through it...", 20, UI.DIM)


# ================================================================ his pockets
class Pockets extends Mini:
	## Seven pages: what the story gave him, what he's found, every hat, his medals, himself, everything he's read, and his photos.
	const ENDS := 66.0 # room at each end of the tabs for the buttons that turn them
	const PAGES := ["POCKETS", "FOUND THINGS", "HATS", "MEDALS", "HIMSELF", "PAPER", "PHOTOS"]
	var page := 0
	var at_ := 0
	var top := 0
	var said := ""
	var sheet: Texture2D = Art.pic("prints")
	var filling := false # in the form about himself
	var _sorted: Array = []
	var _known := -1
	var off: Array = [] # where he's taking something, once this is shut: see Game.lead()

	func begin() -> void:
		page = int(o.get("page", 0))

	func auto() -> void:
		end()

	func list() -> Array:
		if page == 0:
			return G.items + Uses.carried()
		if page == 3:
			return Medals.LIST.keys()
		if page == 5: # what he's found comes first
			return Prints.LIST.keys().filter(func(k: String) -> bool: return G.looked.has("pr_" + k)) + Prints.LIST.keys().filter(func(k: String) -> bool: return not G.looked.has("pr_" + k))
		if page == 6:
			return Photos.all()
		if page == 4:
			return Traits.SKILLS.map(func(q: Array) -> String: return q[0]) + G.traits + (["dreams"] if Dreams.dreamed() > 0 else []) + (["study"] if Study.learned() > 0 else [])
		if page == 1:
			if _known != G.finds.hash(): # it's asked for every frame
				_known = G.finds.hash()
				_sorted = Uses.sorted()
			return _sorted
		return Disguise.owned().map(func(k: String) -> String: return "df_" + k) + Chores.REWARDS.filter(func(r: Array) -> bool: return r[4] == "hat" and r[0] in G.owned).map(func(r: Array) -> String: return r[0]) + Loot.HATS.map(func(h: Array) -> String: return h[0])

	func _input(e: InputEvent) -> void:
		if ended or filling:
			return
		var n := maxi(1, list().size())
		var was := at_
		if e.is_action_pressed("g_next") or e.is_action_pressed("g_prev"):
			turn(posmod(page + (1 if e.is_action_pressed("g_next") else -1), PAGES.size()))
		elif e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_down"): at_ = mini(at_ + 4, n - 1)
		elif e.is_action_pressed("g_up"): at_ = maxi(at_ - 4, 0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for k in PAGES.size():
				if tab(k).has_point(mouse_at(e)): turn(k)
			if does() != "" and does_at().has_point(mouse_at(e)): choose()
			for i in 16:
				if spot(i).has_point(mouse_at(e)) and i + top * 4 < list().size():
					if at_ == i + top * 4: choose()
					at_ = i + top * 4
		elif e.is_action_pressed("g_use"): choose()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_bag"):
			end()
		else:
			return
		get_viewport().set_input_as_handled()
		if at_ != was and list().size() == n: said = "" # it was about the last one, unless he has just eaten it
		top = clampi(top, at_ / 4 - 3, at_ / 4)

	func turn(k: int) -> void:
		page = k
		at_ = 0
		top = 0
		said = ""
		Sound.play("tick")

	func choose() -> void:
		said = ""
		var l := list()
		if at_ >= l.size():
			return
		var id: String = l[at_]
		if does() == "Show me the way":
			off = Uses.thing(id).to if page == 0 else Uses.of(id).to
			end()
			return
		if page == 0:
			if id.begins_with("gear:"):
				filling = true
				await Game.me.play(Lining.new())
				filling = false
				return
			if id == "torch":
				G.flags["torch_on"] = not G.did("torch_on")
				Sound.play("tick")
			return
		if page == 5:
			if not G.looked.has("pr_" + id):
				said = "I haven't read that one. I can FEEL it."
				return
			filling = true
			await Game.me.play(Prints.Page.new({"id": id}))
			filling = false
			return
		if page == 6:
			if Photos.tex(id) == null:
				said = "It never came out. I'd better take another." if id in G.photos else "Don't have it. YET."
				return
			filling = true
			await Game.me.play(Photos.Page.new({"id": id}))
			filling = false
			return
		if page == 3:
			said = "I pinned it on myself. There was a ceremony." if G.looked.has("medal_" + id) else "I've already picked the ribbon."
			return
		if page == 4:
			if G.traits.is_empty():
				filling = true
				await Game.me._form()
				filling = false
			return
		if page == 1:
			if Loot.FINDS[id][2] != "food":
				said = Uses.fiddle(id)
				Sound.play("item", -8.0)
				return
			if G.fizz > 0.98 and G.nerve > 0.98:
				said = "I couldn't. I'm full. It can wait in there with the others."
				return
			G.finds[id] = int(G.finds[id]) - 1
			G.fizz = minf(1.0, G.fizz + 0.35 * Traits.food())
			G.nerve = minf(1.0, G.nerve + 0.35 * Traits.food())
			Traits.learn("snack", 3.0)
			Sound.play("fizz")
			said = Fresh.of(["Crunch.", "I regret nothing.", "It's got a second flavor. Under the first one.", "That's the best thing I've ever eaten standing up.", "It needed salt. I found some. It was already ON there.", "I'd planned to save half. I saved the wrapper.", "That was meant for later. It's later now.", "I chewed it forty times. A man on the radio said to. He sounded thin."])
			at_ = clampi(at_, 0, maxi(0, list().size() - 1))
		elif id.begins_with("df_"): said = Disguise.change(Game.me, id.substr(3))
		elif Disguise.wearing() != "": said = "It'd spoil the outfit."
		elif id in G.owned:
			G.looks["pick"] = "" if G.looks.get("pick", "") == id else id
			Sound.play("item")
			Game.me.dress("pick", G.looks["pick"])
			if G.looks.get("hat", "fedora") != "fedora":
				said = "Not over THIS hat. Later."
		else:
			Sound.play("bonk", -10.0)

	## What A does with what he's picked, if it does anything.
	func does() -> String:
		var l := list()
		if at_ >= l.size(): return ""
		var id: String = l[at_]
		match page:
			0:
				if id == "torch": return "Turn it off" if G.did("torch_on") else "Turn it on"
				if id.begins_with("gear:"): return "Choose his gear"
				return "Show me the way" if Game.me.leads(Uses.thing(id).to) else ""
			1:
				var u := Uses.of(id)
				return "Eat" if u.kind == "EAT" else "Show me the way" if Game.me.leads(u.to) else "Have a look at it"
			2: return ("Take off" if Disguise.box().get("on", "") == id.substr(3) else "Wear") if id.begins_with("df_") else "" if id not in G.owned else "Take off" if G.looks.get("pick", "") == id else "Wear"
			4: return "Fill in the form" if G.traits.is_empty() else ""
			5: return "Read" if G.looked.has("pr_" + id) else ""
			6: return "Look" if Photos.tex(id) != null else ""
		return ""

	func does_at() -> Rect2: return Rect2(area.position + Vector2(562, 308 if page < 2 else 440), Vector2(296, 34))

	func tab(k: int) -> Rect2:
		# each as wide as its word needs, and together as wide as the page
		var wide := PAGES.map(func(t: String) -> float: return Kit.bold.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x)
		var room: float = (area.size.x - 2 * ENDS - (PAGES.size() - 1) * 3.0 - wide.reduce(func(q: float, w: float) -> float: return q + w)) / PAGES.size()
		var x := ENDS
		for i in k: x += wide[i] + room + 3.0
		return Rect2(area.position + Vector2(x, 57), Vector2(wide[k] + room, 30))

	func spot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(28 + (i % 4) * 128, 98 + (i / 4) * 98), Vector2(120, 92))

	## A name, on as many lines as it takes to fit.
	func cut(name_: String) -> PackedStringArray:
		var out: PackedStringArray = []
		var line := ""
		for w in name_.split(" "):
			if line != "" and Kit.ui.get_string_size(line + " " + w, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x > 108.0:
				out.append(line)
				line = w
			else:
				line = (line + " " + w).strip_edges()
		out.append(line)
		return out

	func label(r: Rect2, name_: String, c: Color, base := 76.0) -> void:
		var out := cut(name_)
		for i in out.size():
			middle(r.position + Vector2(60, base - (out.size() - 1 - i) * 17), out[i], 17, c)

	## What it looks like, over its name. A long name leaves less room.
	func pictured(r: Rect2, x: float, id: String, name_: String, c: Color) -> void:
		var small := cut(name_).size() > 2
		PocketPics.draw(self, r.position + Vector2(x, 20 if small else 28), id, 0.66 if small else 1.0)
		label(r, name_, c, 84.0)

	func _draw() -> void:
		var l := list()
		frame("HIS COAT", "")
		out_at("%s Close" % Controls.key("back"))
		text(area.position + Vector2(20, 80), Controls.key("prev"), 21, UI.TEXT)
		text(area.position + Vector2(860 - Kit.ui.get_string_size(Controls.key("next"), HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x, 80), Controls.key("next"), 21, UI.TEXT)
		var doing := does()
		if doing != "":
			draw_rect(does_at(), Color("24352d"))
			draw_rect(does_at(), Color(UI.GREEN, 0.6), false, 1.0)
			text(does_at().position + Vector2(8, 24), "%s %s" % [Controls.key("use"), doing], 21, UI.TEXT)
		for k in PAGES.size():
			draw_rect(tab(k), Color("24352d") if k == page else Color("1b1e20"))
			middle(tab(k).get_center() + Vector2(0, 7), PAGES[k], 17, UI.GREEN if k == page else UI.DIM, Kit.bold)
		var deep := ceili(l.size() / 4.0)
		if deep > 4: # there's more of it further down
			draw_rect(Rect2(area.position + Vector2(541, 98), Vector2(4, 386)), Color(1, 1, 1, 0.08))
			draw_rect(Rect2(area.position + Vector2(541, 98 + 386.0 * top / deep), Vector2(4, 386.0 * 4 / deep)), UI.GREEN)
		for i in 16:
			var r := spot(i)
			var j := i + top * 4
			draw_rect(r, Color("1b1e20") if j != at_ else Color("24352d"))
			draw_rect(r, UI.GREEN if j == at_ else Color(1, 1, 1, 0.12), false, 2 if j == at_ else 1)
			if j >= l.size():
				continue
			var id: String = l[j]
			if page == 5:
				Prints.small(self, sheet, Rect2(r.position + Vector2(4, 4), r.size - Vector2(8, 8)), id, G.looked.has("pr_" + id))
			elif page == 6:
				Photos.card(self, r.position + Vector2(60, 43), 88.0, id, sin(j * 5.1) * 0.05, Photos.tex(id) == null)
				if Photos.tex(id) == null: middle(r.position + Vector2(60, 52), "?", 30, UI.DIM, Kit.bold)
			elif page == 3:
				var has := G.looked.has("medal_" + id)
				Medals.icon(self, r.position + Vector2(60, 26), 0.62, id, has)
				label(r, Medals.LIST[id][0] if has else "?", UI.TEXT if has else UI.DIM, 82.0)
			elif page == 4 and id == "dreams":
				label(r, "%d of %d" % [Dreams.dreamed(), Dreams.LIST.size()], Color("c0a8ff"), 28.0)
				label(r, "DREAMS", UI.TEXT, 60.0)
			elif page == 4 and id == "study":
				label(r, "%d of %d" % [Study.learned(), Study.LIST.size()], Color("c8a8ff"), 28.0)
				label(r, "FINDINGS", UI.TEXT, 60.0)
			elif page == 4:
				var sk := j < Traits.SKILLS.size()
				label(r, Traits.SKILLS[j][1] if sk else Traits.find(id)[1], UI.TEXT if sk else (UI.GREEN if int(Traits.find(id)[2]) > 0 else UI.AMBER), 46.0 if sk else 60.0)
				for p in Traits.TOP if sk else 0:
					draw_rect(Rect2(r.position + Vector2(11 + p * 10, 64), Vector2(8, 12)), Color("9ad0ff") if p < Traits.level(id) else Color("33383c"))
			elif page == 0:
				pictured(r, 60.0, id, Uses.thing(id).name, UI.TEXT)
			elif page == 1:
				pictured(r, 66.0, id, Loot.FINDS[id][0], UI.TEXT)
				var kind: String = Uses.of(id).kind
				text(r.position + Vector2(6, 19), kind, 15, Color(Uses.KINDS[kind][1]), Kit.bold)
				if int(G.finds[id]) > 1: text(r.position + Vector2(92, 22), "x%d" % int(G.finds[id]), 17, UI.AMBER)
			else:
				var mine: bool = id in G.owned or id.begins_with("df_")
				if mine: pictured(r, 60.0, id, name_of(id), UI.GREEN if G.looks.get("pick", "") == id or "df_" + Disguise.wearing() == id else UI.TEXT)
				else: label(r, "?", UI.DIM, 60.0)
		var x := area.position + Vector2(562, 122)
		if l.is_empty(): draw_multiline_string(Kit.ui, x, "Lint. High quality lint." if page == 0 else "Nothing yet. Try other people's drawers.", HORIZONTAL_ALIGNMENT_LEFT, 296, 22, 4, UI.TEXT)
		if at_ < l.size() and page < 2: # what it is, and what to do with it
			var id: String = l[at_]
			var u := Uses.of(id) if page == 1 else Uses.thing(id)
			var kind: Array = Uses.KINDS[u.kind] if page == 1 else []
			x.y = para(x, Loot.FINDS[id][0] if page == 1 else u.name, 26, UI.AMBER, 2, Kit.bold) + 6
			if page == 1: x.y = para(x, kind[0], 21, Color(kind[1]), 1, Kit.bold)
			if u.say != "": para(x, u.say, 21, UI.TEXT, Uses.LINES)
			para(Vector2(x.x, does_at().end.y + 30), said if said != "" else Loot.FINDS[id][1] if page == 1 else u.words, 21, UI.GREEN if said != "" else UI.DIM, 5)
		elif at_ < l.size():
			var it: Array
			var id: String = l[at_]
			if page == 5: it = [Prints.LIST[id][0], ""] if G.looked.has("pr_" + id) else ["Something to read", Prints.rough(id)]
			elif page == 6: it = Photos.words(id)
			elif page == 3: it = [Medals.LIST[id][0], Medals.LIST[id][1]] if G.looked.has("medal_" + id) else ["Not yet", Medals.hint(id)]
			elif page == 4 and id == "dreams": it = ["Dream journal", "\n".join(Dreams.LIST.filter(func(d: Dictionary) -> bool: return G.looked.has("dream_" + d.id)).map(func(d: Dictionary) -> String: return d.title.replace("The One ", "... ")))]
			elif page == 4 and id == "study": it = ["\"Humans: A First Draft\"", "\n".join(range(Study.LIST.size()).filter(Study.known).map(func(k: int) -> String: return Study.LIST[k][2]))]
			elif page == 4 and at_ < Traits.SKILLS.size(): it = ["%s: %d" % [Traits.SKILLS[at_][1], Traits.level(id)], Traits.does(id)]
			elif page == 4: it = [Traits.find(id)[1], Traits.find(id)[3] + "\n\n" + Traits.find(id)[4]]
			elif id in G.owned or id.begins_with("df_"): it = [name_of(id), words_of(id)]
			else: it = ["A hat I don't have", hint(id)]
			draw_multiline_string(Kit.bold, x, it[0], HORIZONTAL_ALIGNMENT_LEFT, 296, 26, 2, UI.AMBER)
			if said == "" and it[1] != "": whole(x + Vector2(0, 66), it[1], UI.TEXT, doing)
		if said != "" and page > 1:
			whole(x + Vector2(0, 66), said, UI.GREEN, doing)
		var tally: String = {1: "%d of %d found. Carrying %d of %d" % [G.finds.size(), Loot.FINDS.size(), Heavy.load_(), Heavy.room(Game.me)], 2: "%d of %d hats" % [Loot.hats_found(), Loot.HATS.size()], 3: "%d of %d medals" % [Medals.won(), Medals.LIST.size()],
			5: "%d of %d read" % [Prints.found(), Prints.LIST.size()], 6: "%d of %d oddities" % [G.photos.size(), Story.ODDITIES.size()]}.get(page, "") # what this page counts. "What's left to find" has the rest
		if tally != "": text(area.position + Vector2(562, 502), tally, 20, UI.DIM)

	## All of it, a bit smaller if it has to be, down to the button or the tally.
	func whole(at: Vector2, s: String, c: Color, doing: String) -> void:
		var room := (area.position.y + 474.0 if doing == "" else does_at().position.y - 6.0) - at.y
		var px := 22
		while px > 14 and Kit.ui.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, 296, px).y - Kit.ui.get_ascent(px) > room: px -= 1
		draw_multiline_string(Kit.ui, at, s, HORIZONTAL_ALIGNMENT_LEFT, 296, px, -1, c)

	## Words over as many lines as they need. Where the next ones go.
	func para(at: Vector2, s: String, px: int, c: Color, most: int, f: Font = null) -> float:
		var ff := f if f else Kit.ui
		draw_multiline_string(ff, at, s, HORIZONTAL_ALIGNMENT_LEFT, 296, px, most, c)
		return at.y + minf(ff.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, 296, px).y, ff.get_height(px) * most)

	func name_of(id: String) -> String:
		if id.begins_with("df_"): return Disguise.WHAT[id.substr(3)][0]
		for r: Array in Chores.REWARDS:
			if r[0] == id: return r[1]
		return Loot.words(id)[1]

	func words_of(id: String) -> String:
		if id.begins_with("df_"): return Disguise.WHAT[id.substr(3)][1]
		for r: Array in Chores.REWARDS:
			if r[0] == id: return r[3]
		return Loot.words(id)[2]

	func hint(id: String) -> String:
		return {"pudding": "Somewhere in town. Somebody's drawer.", "farm": "Somewhere on a farm.", "east": "Somewhere on Route 9.", "mall": "Somewhere in a mall with no shops.", "hill": "Somewhere up on a hill.", "fair": "Somewhere with bunting.", "under": "Somewhere underneath.",
			"lake": "Somewhere damp.", "basement": "Somewhere very close to home.", "ship": "Somewhere you can't walk to.", "home": "Somewhere purple.", "moon": "Somewhere with no weather.", "bunker": "Somewhere very beige.", "con": "Somewhere I'm the costume.", "zib": "Somewhere just like home. But not.", "won": "You can't find this one. You've got to EARN it.", "trade": "Somebody with tiny hands has it. He likes shiny things."}[(Loot.words(id)[3] as String).get_slice(":", 0)]
