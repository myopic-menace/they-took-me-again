class_name Daily
## The Conspiracy A Day calendar, on the basement wall. Every real day has its own page: a small thing that's wrong with the town,
## three places to look, and six possible culprits. Each clue says one thing about whoever it was, and all three together
## leave only one. The date decides everything, so it's the same one for everybody. A page he's started waits until he's done.

## [id, name, what it says when he's right]. Then what they're like, in the order of KINDS.
const WHO := [
	["moles", "THE MOLES", "It's the moles. They've had a MAP of us since 1940. We've only got a map of the top.", [0, 1, 0, 0]],
	["socks", "THE LEFT SOCKS", "The left socks. The ones that got out. They're living together somewhere, and they need furniture.", [0, 1, 0, 3]],
	["raccoons", "THE RACCOON UNION", "The raccoons. They've got a UNION now. This is what a strike looks like.", [0, 1, 0, 1]],
	["circus", "A VERY SMALL CIRCUS", "A circus. Very small, very late, and somebody was playing a tiny trumpet.", [0, 1, 1, 1]],
	["gnomes", "THE GNOMES' DAY SHIFT", "The gnomes. The ones who work days. Everybody watches the lawn at night. NOBODY watches it at noon.", [0, 0, 0, 0]],
	["pigeons", "THE PIGEONS", "Pigeons. In broad daylight. They looked right AT me, and one of them did a little walk.", [0, 0, 0, 1]],
	["geese", "THE GEESE", "The geese. I should've known by the volume.", [0, 0, 1, 2]],
	["toasters", "THE COOKIE SCOUTS", "The cookie scouts. Small, up early, and they can't keep quiet. There's probably a BADGE for this.", [0, 0, 1, 1]],
	["moon", "THE MOON PEOPLE", "Whoever runs the Moon. It's a big outfit. Nights only, not a word to anybody, and they track in the dust.", [1, 1, 0, 0]],
	["founder", "THE FOUNDER'S GHOST", "Ezekiel Pudding. He's a hundred and fifty years late, he's bronze, and he's on the move.", [1, 1, 1, 0]],
	["submarine", "A SUBMARINE", "A submarine. Don't tell me the pond's too shallow. That's what a submarine would say.", [1, 1, 0, 2]],
	["league", "A RIVAL BOWLING LEAGUE", "A rival bowling league. From out of town. They came at night, they spilled their sodas, and they high fived.", [1, 1, 1, 2]],
	["tender", "BIG TENDER", "Big Tender. Big, loud, in the daytime, crumbs everywhere. They're not even HIDING it.", [1, 0, 1, 1]],
	["post", "THE POST OFFICE", "The post office. Every day. In a uniform. In a truck. The quietest army in the world.", [1, 0, 0, 3]],
	["future", "ME, FROM THE FUTURE", "It was me. From the future. I've put on weight, and I still can't close a door. I left lint.", [1, 0, 1, 3]],
	["clouds", "THE CLOUD SEEDERS", "The cloud seeders. A big plane, in broad daylight, and everything under it's wet. That one's real. You can look it up.", [1, 0, 0, 2]],
]
const KINDS := [["SIZE", ["SMALL", "HUGE"]], ["WHEN", ["BY DAY", "AT NIGHT"]], ["NOISE", ["QUIET", "LOUD"]], ["LEFT BEHIND", ["DIRT", "CRUMBS", "WATER", "LINT"]]]
## What gives it away: KINDS, then which, then ways of saying it. %s is whatever he's looking at.
const SIGNS := [
	[["There's a handprint on the %s. It's the size of a stamp.", "Somebody stood on a thimble to reach this. The thimble's still here.", "It went under the %s. There's a gap of an inch and a half. It didn't even duck.", "There's a tiny ladder propped on the %s. It's got three rungs. Two of them are toothpicks.", "I found where it was sitting. It's a bottle cap. With a CUSHION on it."],
		["The %s has been leaned on. By something the size of a garage.", "Something blocked out the light here. There's a tan line on the ground.", "It stepped OVER the %s. It didn't even break its stride. I've measured the stride. I ran out of tape.", "There's a dent. I got in the dent. There was room for my mother.", "The %s has moved a foot to the left. Something squeezed past."]],
	[["There's a shadow still on the %s. It's from about noon. Shadows don't just leave.", "It had sunglasses. It's left them behind. They're folded.", "The %s was fine at breakfast, and wrong by lunch. I've got that window down to a sandwich.", "There's a parking ticket here. 2:15 PM. Whoever it was, they were out in broad daylight.", "There's half an ice cream. It melted. That's a DAYTIME crime."],
		["There's a candle stub by the %s. And a very small nightcap.", "The dew's been stepped in. BEFORE it was dew. This was three in the morning.", "There's a moth here who looks like he's seen something.", "Somebody drew a little moon on the %s, and checked it off.", "There's a thermos, a blanket, and a book called \"What To Do Till Dawn\"."]],
	[["Everything around the %s has been wrapped in felt. EVERYTHING.", "There's a sign, face down. \"SHHH.\" It was for the others.", "The cat next to it slept right through. I've asked him. He's ashamed.", "It oiled the hinge on the %s. It was thinking ahead.", "There's a pair of slippers. Whoever it was, they brought their slippers."],
		["Every dog for two streets has been up and asked to speak to a manager.", "The %s is still ringing. I put my ear on it. It's in F SHARP.", "There's a crack in the glass. It's the kind you get from a really good HIGH note.", "Somebody's written a complaint and taped it to the %s. It just says \"PLEASE\".", "There's a pair of cymbals. They didn't take the cymbals. They were done with the cymbals."]],
	[["There's DIRT on the %s. It isn't from around here. I've got samples of around here.", "A trail of dirt. It's in little piles. Somebody was being TIDY about it.", "There's grit in the corners. I've bagged some. I've labeled it \"GRIT (EVIDENCE)\"."],
		["CRUMBS. On the %s. I've identified most of them. One's not talking.", "There's crumbs in a line. It stops, and then there's a bigger crumb. That's where it sat down.", "Crumbs, right up to the edge. And then a napkin. UNUSED."],
		["The %s is wet. Nothing next to it is. Rain's never been that picky.", "There's a puddle. There's a ring in the puddle. Something was IN the puddle.", "Drips. All the way along. I followed them, and now one of my socks is a witness."],
		["LINT. On the %s. Gray. Soft. It's come a long way from a pocket.", "There's a ball of fluff. I thought it was alive. I've given it a name. It's still evidence.", "It snagged on the %s. There's a thread. I pulled it, and it's still coming."]],
]
## And when it's somebody who saw it: the same, in anybody's words.
const HEARD := [
	[["It was little. I nearly stepped on it. It said \"watch it\".", "Whatever it was, it went out through the keyhole."], ["It was big. I thought somebody'd parked.", "It had to go sideways to get past the church. The church moved over."]],
	[["It was the middle of the day. I was having my sandwich.", "Two in the afternoon. In front of everybody. Not a care in the world."], ["It was the middle of the night. I only got up for a glass of water.", "It was pitch dark. I saw it when it went past the streetlight. It nodded."]],
	[["That's what bothered me. It didn't make a sound.", "It was so quiet, I could hear myself not hearing it."], ["Oh, I HEARD it. My plates came off the wall.", "It was singing. If you can call it that. I called the Sheriff that."]],
	[["It left dirt all up my step. I've swept it twice.", "There was soil in the mailbox. A cupful. Quite good soil."], ["Crumbs. Everywhere. Who eats and walks?", "It'd been eating. I found crumbs in a hat I wasn't wearing."], ["It dripped. I had to put a bucket down, and then it drank the bucket.", "The floor was soaking. And it had put a little towel down, as if that helped."], ["It left fluff on everything. I've got enough for a pillow.", "It was sort of... fuzzy at the edges. There's a bit of it on the lampshade."]],
]
## [id, what's wrong, how the page puts it, where it starts, what it was really]. The page is a printed one: it's the calendar that's talking.
const PAGES := [
	["spoons", "Who Is Taking One Spoon?", "Count your spoons. Now count them again. There's ONE FEWER than there was at Christmas. This is happening in every home.", "sink", "Mom's been lending them out, one at a time. She calls it \"keeping in touch\"."],
	["mailflag", "The Flag On The Mailbox", "The little flag is up. You didn't put it up. Who is your mailbox signaling?", "mailbox", "It was the mailman. He puts it up to say hi. He's been doing it for six years, and nobody's ever waved back."],
	["bench", "The Bench Is Facing The Wrong Way", "Benches used to face the view. Look at one today. What is it looking at now?", "statue", "The Sheriff turned it around. The sun was in Mrs. Hendershot's eyes. He's never mentioned it, and neither has she."],
	["ducknum", "No Ducks. Says WHO?", "Count the ducks at your local pond. There are none. There is a SIGN about it. Who needs a sign for nothing?", "duckpond", "Somebody was tired of being asked. So they put it in writing."],
	["swings", "Somebody Tall Is Using The Swings", "Children do not wear out swings from the top. Think about it. Think about it all day.", "swing", "It's Ms. Quill. Every morning, before she opens. She goes very high. She'd like it kept out of the library."],
	["bins", "Why Is It Always The Same Trash Can?", "Every street has one trash can that is fuller than the rest. It's NOT YOURS. Is it? Go and look.", "normbin", "Mr. Kowalski's been putting his cans in ours. They're all prune juice. He didn't want the neighbors to know. We're the neighbors."],
	["pump3", "What Did The Vending Machine Give You LAST Time?", "Machines remember. They give the good snacks to the people who are kind. When did you last thank a machine?", "snacks", "Dot fills it by hand, from behind, and if she likes you, you get two. I've only ever had one. I've got some work to do."],
	["statuefoot", "The Statue's Foot Has Moved", "Take a photograph of your town's statue. Take another in a year. Compare the feet.", "statue", "Every kid in town sits on that foot. It's worn down on the left. It isn't walking. It's just been loved on one side."],
	["photocopy", "Page Two Of Everything", "Nobody has ever needed page two. So why does the copier keep MAKING it?", "copier", "Kiran's been copying his own hand, once a week, to see if it's growing. It is. Slightly."],
	["shelfgap", "The Gap On The Shelf", "Every library has a gap where no book has EVER been. What are they saving it for?", "libshelf1", "It's for mine. Ms. Quill's been leaving a gap for whenever I finish my book. It's a wide gap. She's read the notes."],
	["coffeering", "Rings On The Table", "Look at the rings on any diner table. Now look at Saturn. They are laughing at us.", "dinerfridge", "Wanda doesn't wipe that one. It's where her husband put his cup. It's a good ring."],
	["fourtwenty", "The Clock Is Four Minutes Fast", "Somebody in your town has set ONE clock four minutes fast. They are living in the future. They know what you're about to do.", "newsbox", "The Sheriff set it. So that Norb Plunkett'd be on time for once in his life. It's never worked. I was four minutes late to finding out."],
	["snackbell", "The Bell On The Shop Door", "It rings when you come in. It rings when you go out. Has it ever rung when nobody did either? Ask yourself WHO THAT WAS.", "snacks", "Dot rings it herself. When it's been quiet too long. She says, \"Hello, welcome to the Gulp 'n' Go,\" and then she feels better."],
	["gnomecount", "Lawn Ornaments: A Head Count", "Nobody BUYS the last one. It arrives.", "gnome2", "It was a present, with no name on it. Mrs. Hendershot's logged who she thinks it was. It says \"N. PLUNKETT? NO. SURELY NOT.\" ...It was a really good gnome."],
	["mayorshade", "Who Dusts The Mayor?", "Public officials do not stay clean by themselves.", "mayor", "It's a schedule. There's eleven people on it. There's a gap on Fridays. ...I've put my name down for Fridays."],
	["wrongtape", "The Tape That Isn't Labeled", "Every home has one tape with nothing written on it. Do not play it. Have you played it? What was ON it?", "tapes", "It's four hours of Kiran's grandmother telling him to eat something. He plays it when the shop's empty. He ate something."],
	["dumpsterlid", "The Lid Was Shut", "You left it open. Ask yourself who has the MANNERS to close a dumpster.", "dinerbin", "There's a man who walks around town at night, closing lids and picking up cans. It's Regular Steve. He thought it was the law."],
	["pencilback", "The Pencil On The String", "It's on a string. Because something keeps trying to take it home.", "microfilm", "It was me. In 1999. I've still got it. It's a really good pencil. I've put a dollar in the jar."],
	["birdsline", "They All Face East", "Look at the birds on the wire. All facing the same way. What's over there? What's coming?", "watertower", "The diner's vent. It blows warm at four thirty. They're not waiting for the end. They're waiting for the onion rings."],
	["laundry", "Your Laundry Has Been Folded", "Did YOU fold it? Think HARD.", "mailbox", "...It was Mom. It was very obviously Mom. I'd already taken his fingerprints."],
	["onewindow", "One Window, Lit, All Night", "In every town there is one light that never goes off. WHO'S AWAKE? AND WHY?", "swampfile", "It's mine. It's the basement window. The whole town can see it. Wanda says she looks for it on her way to work."],
	["cratewarm", "The Soda Is Coldest At The Back", "WHY is it coldest at the back? What is it so close to?", "snacks", "A freezer. It's next to a freezer. I wanted it to be more than that, and so did Dot."],
	["chalk", "Numbers On The Sidewalk", "One. Two. Three. And then a square. And then numbers that go up. What are they counting to?", "newsbox", "Hopscotch. I did the whole thing. In sandals. Two people clapped, and one of them was me."],
	["crosswalk", "The Button Does Nothing", "You press it. You wait. You cross. Did it change because you PRESSED it? Or because it knew you would?", "pump", "That one isn't a crosswalk. It's a doorbell somebody nailed to a post. It rings in the Sheriff's kitchen. He thought he had a lot of friends."],
	["napkins", "The Napkins Are Getting Smaller", "Measure a napkin. Write it down. Measure one in a year. Somebody is winning.", "dinerfridge", "Wanda cuts them in half. She's done it since 1996. She's saved enough for a cruise. She's never gone. She likes the napkins."],
	["echo", "The Echo Is Late", "Shout in your street. Count. Is that YOUR voice? Would you have said it like that?", "statue", "It's Lonesome Lou. He's up on the hill with a microphone. He thought somebody was lonely."],
	["keyhole", "There Is A Keyhole With No Door", "Look closely at any public building. Somewhere there is a keyhole that opens nothing. Who has the key? WHERE ARE THEY GOING?", "copier", "Ms. Quill drew it on. She did the shadow and everything. She wanted to see if I'd kneel."],
	["warmbench", "The Bench Was Warm", "You sat down. It was ALREADY warm. There was nobody there. There was nobody there when?", "newsbox", "It was me. I'd been sitting there. I got up to look at the bench."],
	["treecount", "The New Tree", "Count the trees. A tree does not MOVE IN. Or DOES IT?", "swing", "The Sheriff planted it. It's for a dog he had. He told me the dog's name, and I'm not writing it down."],
	["thirdtap", "Hot, Cold, And WHAT?", "Some sinks have a third handle. Nobody has ever turned it. YOU have been looking at it for years.", "sink", "It's soap. It's a soap thing. I turned it. I'm very clean, and I'm very let down."],
	["samecar", "The Same Car, Every Night", "It goes past at 9:15. Every night. SLOWLY. What does it know about your house?", "mailbox", "It's Wanda, going home. She slows down to see if the basement light's on. Then she goes home."],
	["ducksleft", "It Always Goes To The Left", "Pond water. Clockwise. ALWAYS. What is it WINDING UP?", "duckpond", "There's a rock on the right. The water goes around it. So would you."],
	["labelless", "The Can With No Label", "It's at the back of every cabinet. It has always been there. NOBODY WILL OPEN IT.", "snacks", "Peaches. They were really good peaches. Dot had some. We didn't say much."],
	["hum", "The Hum", "Stop. LISTEN. Under everything else, there is a hum. It is in B flat. It has been there since 1974.", "watertower", "It's the freezers at the Gulp 'n' Go. They've never been turned off. If they were, nobody'd sleep."],
	["bookmark", "Somebody Else's Bookmark", "It's in your book. On page 34. You never got to page 34. WHO DID?", "libshelf1", "Mom's been reading what I read. She's nearly caught up. She's got questions about the lizards."],
	["knock", "Three Knocks, Then Nothing", "It is not the pipes. They TOLD you it was the pipes. Who told the pipes?", "tapes", "It's Kiran's upstairs neighbor, dancing. She does three steps, and then she remembers she's seventy."],
	["lostglove", "One Glove On A Railing", "There is always one glove. There is never a hand. DO THE MATH.", "newsbox", "Somebody puts them there so they'll be found. It's been the same glove since March. It's Gus's. He's too shy to take it."],
	["stampface", "The Man On The Stamp Has Moved", "He used to look left. Get out an old letter. What did he hear?", "mailbox", "They're two different men. Brothers. They don't talk. I've put them on the same envelope."],
	["mapedge", "What Is Just Off The Map?", "Every map has an edge. Somebody DECIDED that. Somebody stopped, and folded it, and never said why.", "microfilm", "It's Route 9. It's more of Route 9. The man who drew it had run out of table."],
	["pumpnine", "The Nine-Tenths Of A Cent", "Gas has cost nine-tenths of a cent since BEFORE YOU WERE BORN. Where are the TENTHS? Who has the TENTHS?", "pump", "Dot keeps them in a jar. It's got four dollars in it. She says it's for emergencies, and to ask if I'm ever short."],
]
const FRESH := ["A new page. It's got my NAME on it. Not literally. ...Not yet.", "Today's is a good one. They're all good ones. Mother got it at a yard sale.", "One conspiracy a day. That's what the doctor didn't say, and I noticed.", "I've torn off yesterday. Yesterday can't hurt us now.",
	"It's in RED today. They only use red when somebody at the calendar company's worried.", "I read it standing up. Some pages you don't want to be sitting down for.", "There's a coffee ring on this one. So somebody's read it before me. And they had to stop for coffee.", "Whoever writes these has never met me. That's what makes it so personal."]
## And then there's what it really was, which he always goes back and finds out. How he comes round to it.
const FOOTNOTE := ["...I did go back and check, though.", "There's a footnote. It's in pencil. It isn't for the board.", "And then I went and ASKED somebody. That's always a mistake.", "That's the official version. Here's the other one.", "One more thing. I'm only telling the cat.", "...Okay. I looked into it a little longer than I needed to."]
const AFTER := ["That's today's. I could look at tomorrow's. That's how you go blind.", "Filed. One a day. It's like a vitamin, only it's true.", "Another page for the wall. The wall's starting to AGREE with me.",
	"I've stamped it. The stamp says \"PAID\". It's the only stamp I've got.", "That's one less thing out there. There's still QUITE a few things out there.", "Some people do the crossword. The crossword's never been any danger to anybody.", "I'll sleep tonight. I'll sleep facing the door, but I'll sleep."]
## Things about him that tell him one more thing about them: [which of KINDS, why]
const NOSE := {"stride": [0, "I paced it out."], "flat": [0, "I put my foot in its footprint."], "thick": [0, "I let it size ME up."], "Independent Researcher": [0, "It's in my research."],
	"beige": [1, "I was there. Nobody noticed."], "pale": [1, "My ear can tell what the sun was doing."], "Night Watchman (his own house)": [1, "It's in the night log."], "shy": [1, "I know when nobody's about. It's when I go."], "Between Things (11 years)": [1, "I've been here all day. And all night."],
	"soft": [2, "It takes one to know one."], "breather": [2, "I know what I can hear over myself."], "lecturer": [2, "I asked it a question, and I listened. It was horrible."], "mutter": [2, "I heard it answer me."], "Gifted Child (retired)": [2, "I have perfect pitch. There's a certificate."],
	"magpie": [3, "I've got some of it in my pocket."], "fussy": [3, "I'd know that TEXTURE anywhere."], "stomach": [3, "I know that crunch."], "camel": [3, "I notice what people spill."], "thirsty": [3, "I thought it was a drink. I looked twice."], "hathair": [3, "There's some in my hat."], "Forum Moderator (unpaid)": [3, "I've seen its posts. It leaves a mess."]}
## People who'd say something about it, and are in when he calls.
const FOLK := ["Mrs. Hendershot", "Ms. Quill", "Kiran", "Wanda", "Dot"]
## Places a clue could turn up. Always somewhere he's already been able to go.
const SPOTS := [["pudding", "statue"], ["pudding", "duckpond"], ["pudding", "swing"], ["pudding", "dinerbin"], ["pudding", "newsbox"], ["pudding", "copier"], ["pudding", "microfilm"], ["pudding", "watertower"], ["pudding", "pump"], ["pudding", "mailbox"], ["pudding", "normbin"], ["pudding", "alleycat"],
	["farm", "scarecrow"], ["farm", "silo"], ["east", "fork"], ["east", "icebox"], ["east", "dino"], ["mall", "mallfountain"], ["mall", "gumvend"], ["hill", "hillscope"], ["hill", "records"], ["lake", "canoes"], ["lake", "outhouse"], ["fair", "bigpumpkin"], ["fair", "cider"],
	# across town, farther with every chapter: which one it starts in, and how to find it on the map
	["pudding", "pk_oak", 2, "The big oak, in the little park, out west on Custard Street."], ["pudding", "cv_hall_fountain", 2, "The fountain, in front of City Hall, downtown."], ["pudding", "nk_snail", 2, "The snail, at the west end of Noodle Street."],
	["pudding", "cv_field_score", 3, "The scoreboard, at the football field, out west."], ["pudding", "nk_house", 3, "The long doghouse, on Noodle Street."], ["pudding", "es_tide", 3, "The tide table, on Last Street."], ["pudding", "es_boat", 3, "The rowboat on bricks, at the west end of Last Street."],
	["pudding", "pk_chess", 4, "The chess tables, in the big park."], ["pudding", "pk_sundial", 4, "The sundial, in the big park."], ["pudding", "cv_old_porch", 4, "The rocking chairs, in front of the senior center, on Custard Street."], ["pudding", "pk_scarecrow", 4, "The scarecrow, in the community garden, on the east side."],
	["pudding", "ld_vat", 5, "The vat, at the old works, by Skillet Road."], ["pudding", "ld_mail", 5, "The mailboxes, at the trailer park."], ["pudding", "cv_tower_gate", 5, "The other water tower, as far southeast as town goes."]]

static var today_ := "" # for tests: pretend it's this day


static func today() -> String:
	return today_ if today_ != "" else Time.get_date_string_from_system()


static func ready() -> bool:
	return G.did("files") and G.special == "" and Pace.open("daily")


static func on() -> bool:
	return int(G.cases.get("daily", -1)) >= 0 and G.daily.has("page")


static func done() -> int:
	return int(G.daily.get("done", 0))


## There's a page he hasn't looked at.
static func fresh() -> bool:
	return ready() and not on() and G.daily.get("last", "") != today()


static func page(id: String) -> Array:
	for q: Array in PAGES:
		if q[0] == id: return q
	return []


static func who(id: String) -> Array:
	for q: Array in WHO:
		if q[0] == id: return q
	return []


## Deals out a day: {page, who, line (six of them), clues (three of KINDS), spots, says}. `places` are the ones he can get to.
static func deal(day: String, places: Array) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = ("a conspiracy a day " + day).hash()
	var p: Array = _page_on(day)
	while true:
		var kinds := [0, 1, 2, 3]
		_shuffle(kinds, rng)
		kinds = kinds.slice(0, 3)
		var l := WHO.duplicate()
		_shuffle(l, rng)
		l = l.slice(0, 6)
		var c: Array = l[rng.randi() % 6]
		if _left(l, c, kinds) != 1: continue
		if kinds.any(func(k: int) -> bool: return _left(l, c, kinds.filter(func(j: int) -> bool: return j != k)) < 2): continue # every clue has to matter
		var spots := [["pudding", p[3]]]
		var could := SPOTS.filter(func(q: Array) -> bool: return q[0] in places and q[1] != p[3] and (q.size() < 3 or G.chapter >= q[2]))
		var across := could.filter(func(q: Array) -> bool: return q.size() > 2)
		if not across.is_empty() and rng.randi() % 2 == 0: could = across # half the days it's across town, or they'd nearly all be on his own streets
		spots.append(could[rng.randi() % could.size()])
		spots.append(["pudding", "@" + FOLK[rng.randi() % FOLK.size()]])
		var says := []
		for i in 3:
			var from: Array = (HEARD if i == 2 else SIGNS)[kinds[i]][c[3][kinds[i]]]
			says.append(rng.randi() % from.size())
		return {"day": day, "page": p[0], "who": c[0], "line": l.map(func(q: Array) -> String: return q[0]), "clues": kinds, "spots": spots, "says": says}
	return {}


static func _shuffle(l: Array, rng: RandomNumberGenerator) -> void:
	for i in range(l.size() - 1, 0, -1):
		var j := rng.randi() % (i + 1)
		var was: Variant = l[i]
		l[i] = l[j]
		l[j] = was


## How many of them it could still be, going by these.
static func _left(l: Array, c: Array, kinds: Array) -> int:
	return l.filter(func(q: Array) -> bool: return kinds.all(func(k: int) -> bool: return q[3][k] == c[3][k])).size()


static func _name(p: String, id: String) -> String:
	if Game.me == null: return "thing"
	return str(Game.me.get_place(p).things.get(id, {}).get("name", "thing")).to_lower()


## Today's page, laid out as a case (cases.gd).
static func now() -> Dictionary:
	if not G.daily.has("page"): return {}
	var p := page(G.daily.page)
	var c := who(G.daily.who)
	if p.is_empty() or c.is_empty(): return {}
	var stops: Array = []
	for i in 3:
		var k := int(G.daily.clues[i])
		var at: String = G.daily.spots[i][1]
		var place: String = G.daily.spots[i][0]
		var from: Array = (HEARD if i == 2 else SIGNS)[k][c[3][k]]
		var line: String = from[int(G.daily.says[i]) % from.size()]
		if i < 2:
			var it := _name(place, at) if "%s" in line else ""
			stops.append({"place": place, "at": at, "hint": ["It says to look here first.", "The trail goes on."][i] + " " + _where(place, at), "talk": [["Norb", line.replace("%s", it)]]})
		else:
			stops.append({"place": place, "at": at, "hint": "Somebody must have SEEN it. Ask %s." % at.substr(1), "talk": [["Norb", "\"%s\" That's what it says. What did you see?" % p[1]], [at.substr(1), line], ["Norb", "I'm going to need that in writing. I'll write it."]]})
	return {"id": "daily", "title": p[1], "lead": p[2], "stops": stops, "place": "basement", "at": "daycal", "hint": "That's three clues. Back to the calendar, on the basement wall. Name whoever it was.", "open": true, "tip": true, "daily": true}


static func _where(p: String, id: String) -> String:
	for q: Array in SPOTS: if q.size() > 3 and q[1] == id: return q[3]
	var n: String = Game.me.get_place(p).things.get(id, {}).get("name", "It") if Game.me else "It"
	return "%s%s." % [n, {"farm": ", at Tillery Farm", "east": ", out on Route 9", "mall": ", at Pudding Plaza", "hill": ", up on WPUD Hill", "lake": ", at Lake Disappointment", "fair": ", at the Harvest Fair"}.get(p, ", in town")]


## What he knows so far: [which of KINDS, which it is, how he knows]. The last may be thanks to who he is.
static func known() -> Array:
	var l: Array = []
	if not G.daily.has("page"): return l
	var c := who(G.daily.who)
	var n := int(G.cases.get("daily", 0))
	for i in mini(n, 3): l.append([int(G.daily.clues[i]), c[3][int(G.daily.clues[i])], ""])
	if n >= 3:
		var rest: int = [0, 1, 2, 3].filter(func(k: int) -> bool: return not l.any(func(q: Array) -> bool: return q[0] == k))[0]
		for k: String in G.traits + [G.looks.get("job", "")]:
			if NOSE.has(k) and NOSE[k][0] == rest:
				l.append([rest, c[3][rest], "%s: %s" % [Ways.name_of(k), NOSE[k][1]]])
				break
	return l


## What that clue said, in two words, for anybody who was enjoying the joke.
static func noted(g: Game, n: int) -> void:
	var k := int(G.daily.clues[n])
	g.ui.toast("Clue %d of 3: %s" % [n + 1, KINDS[k][1][who(G.daily.who)[3][k]]], "That's all three. Back to the calendar." if n == 2 else "", UI.AMBER)


static func furnish(p: Place) -> void:
	if p.key != "basement" or G.special != "" or G.hero != "Norb": return
	if not p.things.has("daycal"):
		p.put("daycal", 4.55, 1.08, 0, {}, Places.u("daycal", "Conspiracy A Day calendar", "", {"reach": 1.7, "free": true}))
	if done() > 0 and fresh() and Game.me.story.cases_open() and G.daily.get("told", "") != today():
		G.daily["told"] = today()
		Game.me.ui.toast("The calendar's got a new page", "Today's: \"%s\"" % page(deal(today(), ["pudding"]).page)[1], Color("ff8a7a"))


static func verb() -> String:
	if on(): return "Name whoever it was" if int(G.cases.daily) >= 3 else "Look at today's page"
	return "Tear off a page" if fresh() else "Look through the old pages" if ready() else "The calendar"


static func use(s: Story) -> void:
	var g := s.g
	if not ready():
		g.bark("\"365 CONSPIRACIES. ONE A DAY.\" Mother got it at a yard sale. I'm saving it for when I'm qualified.")
		return
	if not s.cases_open():
		g.bark("Not now. I can only do one enormous thing at a time.")
		return
	if on():
		G.follow = "daily"
		if int(G.cases.daily) >= 3: await finish(s)
		else: await g.play(Page.new({"look": true}))
		return
	if not fresh():
		if s.g.busy > 0: return
		g.lock()
		await g.say("Norb", ["Today's is done. The next page's for tomorrow. I've held it up to the light. It didn't help.", "That's today's. But there's a pile. Nobody ever looked into the pile.", "There's a box of old ones. Every one of them's still going on."][int(G.daily.get("old", 0)) % 3])
		s.right = 0 if g.robot else -1
		var i := await g.ask(["Dig out an old page", "Leave the past alone"])
		s.right = -1
		g.hush()
		g.loose()
		if i == 0: await _start(s, a_day_gone())
		return
	await _start(s, today())


## Some day before today, any time in ten years. One with a page he hasn't had, for as long as there are any.
static func a_day_gone() -> String:
	var had: Array = G.daily.get("pages", [])
	var day := ""
	for i in 400:
		day = Time.get_date_string_from_unix_time(int(Time.get_unix_time_from_datetime_string(today())) - randi_range(1, 3650) * 86400)
		if _page_on(day)[0] not in had: break
	return day


## The pages go round in one order, so that no two are the same until he's had them all.
static func _page_on(day: String) -> Array:
	var n := int(Time.get_unix_time_from_datetime_string(day) / 86400.0)
	var order := range(PAGES.size())
	var mix := RandomNumberGenerator.new()
	mix.seed = n / PAGES.size() + 77
	_shuffle(order, mix)
	return PAGES[order[n % PAGES.size()]]


static func _start(s: Story, day: String) -> void:
	var g := s.g
	var places: Array = ["pudding"]
	var reach := Atlas.reach(s)
	for k: String in ["farm", "east", "mall", "hill", "lake", "fair"]:
		if reach.get(k, false) and G.did("been_" + k): places.append(k)
	var had := {"done": done(), "clean": int(G.daily.get("clean", 0)), "told": today(), "last": today(), "pages": G.daily.get("pages", []), "old": int(G.daily.get("old", 0))}
	G.daily = deal(day, places)
	G.daily.merge(had)
	if day != today(): G.daily["back"] = true # one from the pile
	G.cases["daily"] = 0
	G.follow = "daily"
	Sound.play("paper")
	G.save()
	await g.play(Page.new({"look": true}))
	g.bark(FRESH[done() % FRESH.size()])


## Six faces on a page, and one of them did it.
static func finish(s: Story) -> void:
	var g := s.g
	var tries: float = await g.play(Page.new({}))
	if tries <= 0.0: return # he's gone to think about it
	var p := page(G.daily.page)
	var c := who(G.daily.who)
	await s._case_talk([["Norb", c[2]], [null, "stamp"], ["Norb", AFTER[done() % AFTER.size()]],
		[null, "paper"], ["Norb", FOOTNOTE[(done() + int(G.daily.get("old", 0))) % FOOTNOTE.size()]], ["Norb", p[4]]])
	G.cases["daily"] = -1
	if G.follow == "daily": G.follow = Cases.unfinished()
	var old := bool(G.daily.get("back", false))
	G.daily.erase("back")
	if old: G.daily["old"] = int(G.daily.get("old", 0)) + 1
	else: G.daily["done"] = done() + 1
	var pages: Array = G.daily.get("pages", [])
	if p[0] not in pages: pages.append(p[0])
	G.daily["pages"] = pages
	G.daily.erase("page")
	G.cred += 2
	var first := tries > 0.9
	var pay := 1 if old or not first else 2
	G.points += pay
	if first and not old: G.daily["clean"] = int(G.daily.get("clean", 0)) + 1
	Traits.learn("detect", 6.0)
	Sound.play("win")
	g.ui.toast(("Old page, solved%s" % (" in one" if first else "")) if old else "Page %d, solved%s" % [done(), " in one" if first else ""], "+%d Good Boy Point%s" % [pay, "" if pay == 1 else "s"], UI.AMBER)
	G.save()


# ================================================================ the page itself
class Page extends Mini:
	var at_ := 0
	var out := {} # who it can't be: he's tried them
	var said := ""
	var look := false

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func begin() -> void:
		look = o.get("look", false)

	func auto() -> void:
		if look: end()
		else: _pick(G.daily.line.find(G.daily.who))

	func card(i: int) -> Rect2:
		return Rect2(area.position + Vector2(24 + (i % 3) * 281, 226 + (i / 3) * 122), Vector2(270, 112))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or look and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			end(0.0)
			return
		if look: return
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % 6
		elif e.is_action_pressed("g_left"): at_ = (at_ + 5) % 6
		elif e.is_action_pressed("g_down") or e.is_action_pressed("g_up"): at_ = (at_ + 3) % 6
		elif e.is_action_pressed("g_use"): _pick(at_)
		elif e is InputEventMouseMotion:
			for i in 6:
				if card(i).has_point(mouse_at(e)): at_ = i
			return
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 6:
				if card(i).has_point(mouse_at(e)):
					at_ = i
					_pick(i)
					break
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -14.0)

	func _pick(i: int) -> void:
		var id: String = G.daily.line[i]
		if out.has(id): return
		if id == G.daily.who:
			Sound.play("slam")
			end([1.0, 0.6, 0.4][mini(out.size(), 2)], 0.5)
			return
		out[id] = true
		Sound.play("bonk")
		var q := Daily.who(id)
		for k: Array in Daily.known():
			if q[3][k[0]] != k[1]:
				said = "It can't be. Whoever did this %s. I've got it written down." % [["is SMALL", "is HUGE"], ["came BY DAY", "came AT NIGHT"], ["was QUIET", "was LOUD"], ["left DIRT", "left CRUMBS", "left WATER", "left LINT"]][k[0]][k[1]]
				return

	func _draw() -> void:
		frame("A CONSPIRACY A DAY", "%s: on with it" % Controls.key("use") if look else "%s: that's who it was. %s: think about it" % [Controls.key("use"), Controls.key("back")])
		var p := Daily.page(G.daily.page)
		var ink := Color("2a2420")
		var red := Color("a83028")
		var r := Rect2(area.position + Vector2(24, 58), Vector2(832, 156))
		Filing.sheet(self, r, Filing.PAPER.darkened(0.07), 0.006) # tomorrow, underneath
		Filing.sheet(self, r)
		draw_rect(Rect2(r.position, Vector2(118, r.size.y)), red)
		var d: PackedStringArray = str(G.daily.day).split("-")
		middle(r.position + Vector2(59, 40), ["JAN", "FEB", "MAR", "APR", "MAY", "JUNE", "JULY", "AUG", "SEPT", "OCT", "NOV", "DEC"][clampi(int(d[1]) - 1, 0, 11)], 28, Color("f4efdc"), Kit.bold)
		middle(r.position + Vector2(59, 106), str(int(d[2])), 68, Color("f4efdc"), Kit.title)
		middle(r.position + Vector2(59, 140), "SOLVED: %d" % Daily.done(), 17, Color("f4efdc", 0.8), Kit.bold)
		var px := 30
		while Kit.bold.get_string_size(p[1], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 690: px -= 1
		text(r.position + Vector2(136, 38), p[1], px, ink, Kit.bold)
		draw_multiline_string(Kit.hand, r.position + Vector2(136, 70), p[2], HORIZONTAL_ALIGNMENT_LEFT, 684, fit(Kit.hand, p[2], 23, 684, 104), 4, Color("23407a"))
		var known := Daily.known()
		for i in 6:
			var q := Daily.who(G.daily.line[i])
			var c := card(i)
			var on := i == at_ and not look
			var gone := out.has(q[0])
			draw_rect(c, Color("24352d") if on else Color("1b1e20"))
			draw_rect(c, UI.GREEN if on else UI.LINE, false, 2.0 if on else 1.0)
			var size_ := 21
			while Kit.bold.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, size_).x > 248: size_ -= 1
			text(c.position + Vector2(11, 26), q[1], size_, Color(UI.TEXT, 0.35) if gone else UI.AMBER, Kit.bold)
			for k in 4:
				text(c.position + Vector2(11 + (k % 2) * 118, 58 + (k / 2) * 38 - 9), Daily.KINDS[k][0], 13, Color(UI.DIM, 0.8), Kit.bold)
				text(c.position + Vector2(11 + (k % 2) * 118, 58 + (k / 2) * 38 + 9), Daily.KINDS[k][1][q[3][k]], 19, Color(UI.TEXT, 0.35) if gone else UI.TEXT)
			if gone:
				draw_line(c.position + Vector2(8, 8), c.end - Vector2(8, 8), Color(red, 0.8), 4)
				draw_line(c.position + Vector2(c.size.x - 8, 8), c.position + Vector2(8, c.size.y - 8), Color(red, 0.8), 4)
		var y := area.position.y + 226 + 244 + 14
		if look and known.is_empty():
			middle(Vector2(area.get_center().x, y), "Find three clues." + ("" if Settings.arrow else " They're on the map."), 21, UI.TEXT)
		elif said != "": middle(Vector2(area.get_center().x, y), said, 21, Color("ff8a7a"))
		else:
			var bits := PackedStringArray()
			for k: Array in known: bits.append(Daily.KINDS[k[0]][1][k[1]] + ("" if k[2] == "" else "  (%s)" % k[2]))
			middle(Vector2(area.get_center().x, y), "WHAT I KNOW:  " + ",  ".join(bits), 21, UI.GREEN)
