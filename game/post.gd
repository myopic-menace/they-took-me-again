class_name Post
## SPOILERS. The Pudding Post: a front page for every case he closes, and one for each big night. The paper never quite
## gets it right. The pictures are his own (photos.gd), and the captions never match.

const PRICE := ["35 CENTS", "35 CENTS, OR A PIE", "FREE IF YOU'RE IN IT", "35 CENTS. PLEASE."]

## What's in it, by case: the headline, the line under it, and the story.
const TOWN := {
	"_first": ["LOCAL MAN SEES LIGHTS AGAIN", "Sheriff: \"Gas\"", "A local man, 34, has seen lights over his mother's house for the four thousandth time. The Post asked him for a photo. He sent us his thumb. It's a good thumb."],
	"_cows": ["COWS STACKED", "Farmer: \"Good for them\"", "Four cows were found stacked at Tillery Farm on Tuesday. The bottom cow declined to comment. The top cow had a lovely view. One man has filed a report."],
	"_bill": ["LEAGUE NIGHT TONIGHT", "Plunkett favored. Again.", "Pudding Lanes hosts the final tonight. Barb Plunkett has won it every year since 1989. \"I just throw the ball, hon,\" says Plunkett, whose ball was last serviced by nobody knows whom."],
	"_signs": ["LARGE SHADOW OVER TOWN", "Sheriff: \"Large gas\"", "A shadow the size of the county covered the county on Friday. Residents brought in their laundry. The Sheriff asks everyone to stay calm, and to stop calling him about it, Norbert."],
	"pie": ["DINER NOT MISSING A PIE", "\"I miscounted,\" says Wanda, of the last eleven weeks", "The Greasy Comet has taken back everything it said about a missing pie. Asked about the pie, the Sheriff said \"What pie,\" and wiped his chin."],
	"tenders": ["TENDER SHORTAGE \"OVER\"", "\"Don't look in the freezer,\" says woman, unprompted", "There are plenty of chicken tenders in Pudding Falls, a source at the diner told the Post. The source then stood in front of the freezer until we left."],
	"fedora": ["HAT SALES UP 9,000 PERCENT", "Shopkeeper: \"I've ordered a second shelf\"", "Everybody in town has bought a fedora. The Post asked forty residents why. Forty residents giggled. This reporter has also bought one, and would rather not discuss it."],
	"pump": ["GAS STATION \"HAS THREE PUMPS\"", "They're numbered one, two and four", "Readers have written in about Pump Three. There's no Pump Three. There's no Pump Four either, in quite a high voice, said an employee of the Gulp 'n' Go."],
	"mayor": ["MAYOR'S APPROVAL HITS 91 PERCENT", "\"He's a very good listener\"", "The mayor has again declined to turn around. Voters call him steady. They call him flat. One man leaned on him at the parade and says he \"gave a little\"."],
	"book": ["LIBRARY FINE REACHES $4,380", "Whole town \"has no idea what you mean\"", "A library book is six years late. Every resident the Post spoke to denied having it. Every resident was holding something behind their back."],
	"numbers": ["RADIO SPIES BUY EGGS", "Milk also suspected", "Foreign agents broadcasting over Pudding Falls each morning are believed to be planning an omelet. The town's mothers have been asked to stay alert. The town's mothers laughed."],
	"birds": ["PIGEON WINS CITIZEN OF THE MONTH", "Recharging for the ceremony", "Gerald, a pigeon, has been honored for nine years on the same wire. He accepted the award without moving. He was then taken in out of the rain, as he isn't rated for it."],
	"ducks": ["DUCKS STILL MISSING", "Tap water \"has more personality lately\"", "The search for forty ducks goes on. Residents say the water tower has begun to quack. The Water Company says that's normal, for a tower with ducks in it."],
	"bingo": ["BINGO HALL TO STAY SHUT", "Three and four still at large", "The hall can't reopen without its numbers, said the Sheriff, who was carrying balloons. The balloons are for another matter. There's no other matter."],
	"trilby": ["LOST HAT FOUND ON HEAD", "Owner \"had it on the whole time\"", "A hat missing since 1994 has been located, two sizes up, on a local man. It fits now. The Post doesn't usually do this, but we thought that was nice."],
	"tenderwar": ["TENDER WAR ENTERS EIGHTH YEAR", "Rival stands seen sharing one milkshake", "There's no peace in sight at the food court. Tammy threw a napkin. Hank kept it. Shoppers are advised to take cover, or a sample."],
	"santa": ["SANTA FREE TO GO AFTER 25 YEARS", "\"That's everybody,\" he says", "The mall's Santa has checked off the last name on his list. Witnesses say a grown man sat on his knee, and that the chair held. Santa went home on Sunday. He was back on Monday. He says his couch was the wrong shape."],
	"highscore": ["ARCADE HACKED BY \"M.O.M.\"", "Experts trace attack to a cardigan", "Every record at the arcade has fallen to a single player. Police want to speak to a woman in her sixties with fast thumbs. She's asked them to call back after dinner."],
	"solder": ["MAN BACK FROM HARDWARE STORE", "\"There was a line\"", "A Pudding Falls father who stepped out in 1994 has returned with solder. It was the wrong solder. He's been told he can go back in the morning. He's been told he can go back never."],
	"chain": ["CAROL NOT DISAPPOINTED", "Twenty year old email stands down", "The chain letter that has troubled the town since 1998 may be ignored, say experts. Carol, 71, says she was never disappointed in anyone. Well. One person."],
	"deadair": ["WPUD'S AUDIENCE DOUBLES", "To four", "The Basement Hour now follows Trash Days With Ida, the most popular show in the county. Asked how it feels to have an audience, the host asked who'd told us."],
	"squeeze": ["ACCORDION RECORD \"STUCK\"", "Thirty five years without a scratch", "WPUD regrets that it can't find anyone to turn the record over. The record says he's fine, thank you, and does take requests, if they're polkas."],
	"forecast": ["THIRTY FIVE YEARS OF SHOWERS ENDS", "Sprinkler \"never claimed to be the sky\"", "WPUD's forecast has been right every single day since 1983, for one lawn. The station has a new weatherman, who goes outside and looks. Asked about tomorrow, he said they'd never get away with it."],
	"hangup": ["PHONE BILL REACHES $9,000", "\"You pay it.\" \"No, YOU pay it.\"", "A couple have been on the phone since they met. The phone company has offered to end the call for them. They've asked it to go first."],
	"falls": ["FALLS VOTED COUNTY'S BEST", "\"You'd never know,\" says judge, not saying what", "Pudding Falls has won Best Natural Waterfall for the thirtieth time. The falls will be off on Thursday from two until four, for nature."],
	"hole9": ["HOLE NINE STILL EATS BALLS", "Six thousand and counting", "The mini golf's ninth hole goes down farther than the county has string for. Somebody at the bottom has sent up a note. It says \"SORRY.\" It's very neatly typed."],
	"drivein": ["DRIVE-IN SHOWS ART FILM", "Critics: \"It's a baby. In a bathtub.\"", "The mystery picture at the drive-in is a sensation. It has no plot, one actor, and a rubber duck. Nine stars. The leading man has asked us not to say who he is."],
	"truthcon": ["CONVENTION CALLED \"UNCANNY\"", "Forty men in one coat each", "Dozens of men with the same hat, the same coat and the same opinions filled the hotel on Saturday. One of them was angrier than the rest. We think he was the best one."],
	"room6": ["MOTEL ROOM 6 \"HAS A LEAK\"", "Skeptic seen buying telescope \"for a friend\"", "A light was seen in Room 6. Well known skeptic Brad says it was a lamp. The Post didn't ask. He'd been waiting by our door since six, to tell us."],
	"lane89": ["1989 CHAMPION WAS \"JUST OUT\"", "Trophy also just out", "The Post has printed a correction to its story of 1989, in which it said that a local mother had vanished. She was upstairs. She's always been upstairs. We're told it's worth a visit."],
	"human": ["HUMANS EXIST, SAYS NOBODY", "\"No reason to doubt it,\" adds human", "A reader has written to ask if human is real. The Post is a family paper, and doesn't take a side. If you're reading this, hello."],
	"knock": ["KNOCKING \"WAS PIPES\"", "Pipes request a thicker rug", "The noise under Maple Street has been looked into. It knocks three times for \"quiet\" and once for \"thank you\". The Water Company says pipes can be like that."],
	"gator": ["DRAINS \"NEVER BETTER\"", "New plumber works nights, takes no calls", "The town's pipes run clear for the first time in years. The plumber is green, twelve feet long, and very punctual. She's asked us to say it's floss that does it."],
	"metro": ["3:33 ARRIVES ON TIME", "Leaves on time. Arrives again.", "Pudding Falls has America's most reliable railroad, at ninety feet. A passenger rode to the end on Friday. He says it looks just like the start."],
	"hoa": ["LAWNS \"UP TO STANDARD\"", "Whose standard, nobody will say", "Every house on Maple Street has had a note about its roots. Gardeners are baffled. They'd all been worrying about the TOP of the lawn."],
	"lost": ["THIRTY LETTERS FOUND IN DRAIN", "Postmaster: \"They're not THAT late\"", "A bundle of party invitations has turned up after twenty five years. The Post understands that everyone would've come. We asked. Every one of them."],
	"dessie": ["NO MONSTER SEEN AGAIN", "Tourists delighted", "Nine hundred people came to Lake Disappointment last month not to see the monster. The new toilets are superb. Asked if the two are connected, a ranger dropped a wrench."],
	"brim": ["MEN SAY CLUB \"ISN'T ANYTHING\"", "Wives: \"We know. We made the sandwiches.\"", "Nineteen husbands who aren't in a secret society weren't in the woods again on Wednesday. They'd like it known that they had a lovely time not being there."],
	"todd": ["1986 GAME OF HIDE AND SEEK ENDS", "Todd wins", "The camp's missing counselor has been found, after 32 years, in a very good spot. He'd like to thank his mother, and moss. The seeker's been told he can stop counting."],
	"rustle": ["TENDER THEFT: NO SUSPECTS", "Suspects seen washing hands", "Two hundred tenders remain at large. Police describe the gang as short, masked and very polite. The Post asks readers to leave a plate out. No reason. Mondays."],
	"postcard": ["POSTCARD DELIVERED", "Only nineteen years, and one planet, late", "A postcard with no name and no address has reached the right person. The Post Office says that's what a stamp's for. Mrs. Hendershot had something in her eye. Both of them."],
	"smallstep": ["MOON LANDING \"REAL\", SAYS LOCAL MAN", "NASA relieved", "Forty nine years on, one of our own has confirmed the Moon landing. He says he's checked. He won't say how. He's got dust on his sandals, and he won't say how to that either."],
	"socks": ["SOCK PRICES STEADY", "Lonely sock \"has met somebody\"", "One sock in every pair goes missing. New research says it's fine. It's warm where they are, there's dancing, and nobody's asked them to match."],
	"loaf": ["MEATLOAF KEEPS ITS SECRET", "Contains one onion, one song", "The county lab has tested a slice of Barb Plunkett's meatloaf. It was going to test a second slice. There's no second slice. The lab would like the recipe."],
	"hatgnome": ["HAT A GNOME FINALLY WON", "By gnome's own hat, some say", "The fair's oldest stall has paid out for the first time since 1988. The winner threw his own hat, and won a hat. It's his hat. He's framed the ticket."],
	"contest": ["CARL EATS 61 AGAIN", "Raccoons \"very proud\"", "The champion has never been seen to chew. He leaves each contest with full pockets, and walks into the woods. He weighs the same coming out. So do the pockets, but less."],
	"butter": ["BUTTER STATUE \"COULD BE ANYONE\"", "Anyone with that hat", "The fair's committee won't name the local treasure it carved this year. It's got a neck, a coat, and an expression. One visitor stood in front of it for an hour. He'd gone a bit soft too."],
	"geese": ["GEESE BREAK 901st RECORD", "Fourth goose \"just wants to talk\"", "Three geese again ran as fast as geese have ever run, away from a fourth goose. Scientists call it training. The fourth goose has asked us to pass on his number."],
	"guess": ["MADAME OUNCE SEES ALL", "And does a lovely perm", "The fair's psychic knew this reporter's age, weight, and that he'd recently quarreled with his sister about a casserole dish. There's no explanation. There's a salon."],
	"spook": ["HAUNTED HOUSE \"TOO HAUNTED\"", "Guests to be quiet after ten", "The fair's haunted house has closed its doors to visitors, as somebody is trying to have a vacation in it. Five stars, up from four. \"Lovely chains,\" writes one family. \"Would die there again.\""],
	"wheel": ["BIG WHEEL ENTERS 16th YEAR", "Couple in car nine \"nearly done\"", "Vern and Ruthie went up in 2003 to settle something. Neither can remember what. The fair sends up a sandwich every time they pass. They split it. They ARGUE about it, and they split it."],
	"star": ["ALL YOU CAN EAT*", "*See page nine", "The buffet's owner denies that the star next to its offer means anything. Page nine has been bought by the buffet. It's blank, apart from a photo of Barb Plunkett, with a line through her."],
	"ranch": ["RANCH FOUND ON RANCH", "Whole county \"never thought to look\"", "It's written on the bottle. It's been written on the bottle this entire time. The Post has eaten here for sixty years, and has gone to lie down."],
	"crunch": ["TENDER CRITIC UNMASKED", "He cried at a drumstick. In 2011.", "The man behind four hundred tender reviews is a well known local doubter of everything else. \"I follow the evidence,\" he says. He had some on his chin."],
	"knows": ["WEBSITE KNOWS WHERE YOU ARE", "You're at home, Norbert. It's fine.", "Forty one residents admit to checking one web page before bed. It only says one of two things. They all say they sleep better after the second one."],
	"gasman": ["ONLINE EXPERT REVEALED", "It was gas", "The mystery man who's answered four thousand questions with one answer turns out to be somebody who had the day job for it. He's asked us not to print his name. He's asked us to print \"gas\"."],
	"snooze": ["TIME STILL MISSING", "One minute, last seen in a kitchen", "The nation's clocks are a minute short. The bank's looked. The army's looked. A woman on Maple Street had her feet up, and she says she hasn't seen it."],
	"shapes": ["NUGGET CODE CRACKED", "It says \"nugget\"", "Forty years of scholars have asked what the four shapes mean. The man who made them had four molds. He says he'd have done a horse, but the legs came off."],
	"crow": ["OHIO'S BEST DRESSED: A SCARECROW", "Runner up also a scarecrow", "The fashion pages salute a man who's never worn the same hat twice, or scared a bird once. His tailors, who wish to stay anonymous, left by the window."],
	"diploma": ["MAN, 34, FINISHES SCHOOL", "\"They'd put a chair out\"", "The class of 2002 has its last graduate. He was found where he'd been hiding, more or less. The band knew four bars. They played them until somebody found the switch for the lights."],
	"record": ["PERMANENT RECORD IS REAL", "Yours is fine. Mostly.", "The school has confirmed that everything you did went on your permanent record. One boy's runs to nine boxes. It's all questions. A teacher answered them, in pencil, just in case."],
	"carton": ["MILK MAN HAD BEEN HOME", "Picture found. Boy never lost.", "The boy on the carton turned up for breakfast, and asked for milk. The picture had been missing for twenty years. Everybody's very happy for the picture."],
	"vote": ["MAYOR FALLS OVER. GOOSE ELECTED.", "Goose \"already an improvement\"", "It was a gust of wind that ended it. The new mayor was sworn in at noon, and swore back. The runner up got 206 votes, more than he has friends, he says. We counted. It isn't."],
	"golden": ["GOLDEN TENDER: ALL FIVE FOUND", "Factory shut again. Factory was never open.", "Five lucky guests saw what's in the tenders on Friday. Four came home in a van. The fifth says he knows, and he'll never tell. Then he told us to finish our lunch."],
	"smallhat": ["THING UNDER BED \"NO TROUBLE\"", "Pays no rent, but dusts", "A Maple Street basement has had a tenant all along. He's small, he's got a hat, and he's got a very large number of left socks. References were excellent, if hard to reach."],
	"lasttender": ["LAST TENDER EATEN", "Detective \"closing in on himself\"", "The lights were out for nine seconds. When they came on there was no tender, six guests, and one detective with crumbs in his beard. He solved it in forty minutes. He looked devastated."],
	"notreal": ["TOWN IS REAL", "Checked by leaning", "A man has leaned on every tree in Pudding Falls, and they've all held. The Post never doubted it. We did have a page once that wouldn't load, but that was the printer."],
	"airport": ["AIRPORT VOTED BEST IN COUNTY", "No planes for ninth year running", "Travelers say they come out feeling like new people. They also come out with a part on the left. Asked where they'd been, one man said \"Nowhere. It was wonderful.\""],
	"decaf": ["TOWN NAPS THROUGH TUESDAY", "Post also napped", "There was no paper yesterday. We're told that one man stayed awake, and saved us all, with a water cannon. Nobody saw it. He's written us six letters about it. We believe him."],
	"goose": ["MAYOR HAS QUIET DAY", "Bites \"down slightly\"", "The mayor signed four papers, ate two, and opened a bench. He then sat by the pond until dark. A man in a coat sat with him. Neither of them said anything, and it went on for ages."],
	"dice": ["FOUR ADULTS PLAY PRETEND", "Man \"defeats\" three badgers", "There's no crime in it, says the Sheriff, who's got a wizard's hat on. A die was rolled at the library. This reporter saw it. It was a twenty. It was DEFINITELY a twenty."],
	"fedorajob": ["FEDORA HISTORY REWRITTEN", "It was a lady's hat. So was yours, sir.", "The museum's oldest hat has had its label changed. A princess wore it first. Men across the state are said to be standing very still, and thinking."],
	"tuesday": ["TUESDAY PASSES NORMALLY", "First time this week", "Yesterday was Tuesday. The day before was also Tuesday, and nobody at the Post is allowed to say why. We've been given a clipboard. We've been told our bit was very good."],
	"tenth": ["LOCAL MAN IS REGULAR", "He's got a card for it", "A Maple Street man has been taken from his own lawn ten times, on purpose, by appointment. \"He wipes his feet,\" said a neighbor, who has it written down. Asked what he learned up there, he said, \"They've got the same DOORS.\""],
	"people": ["CAT WALKS FREE", "Then sat down again", "The trial of the year ended on Thursday when the judge accused the judge. The fish is safe. The cat slept through his own verdict, and was carried out a hero, asleep."],
	"ohio": ["OHIO \"HAPPIEST STATE\"", "Which Ohio wasn't made clear", "A new brochure says Ohio's got nine moons, a lake of dip, and a cow for every man, woman and other cow. The Post has looked out the window. The kitchen's about right."],
	"sniper": ["HAT THEFTS \"JUST LAUNDRY\"", "Every one returned warm", "The town's hat thief has been named as a mother. The hats were brushed, steamed, and put back an inch to the left. The Post would like to know if she does coats."],
}

static var _all := {}
## Every front page there is, with the ones that come with a case from extras/ ("post": [headline, under it, story]).
static var LIST: Dictionary:
	get:
		if _all.is_empty():
			_all = TOWN.duplicate()
			for c: Dictionary in Extras.lists("CASES"):
				if c.has("post"): _all[c.id] = c.post
		return _all


const CAPTIONS := ["The new library.", "Mayor, left. Thumb, right.", "Our food critic's lunch.", "Not a duck.", "The suspect, as seen by a man who was eating.", "Traffic, Tuesday.", "Lake Disappointment, looking its best.", "An artist's impression.", "The scene, moments before nothing.", "Page 6: our beautiful babies contest.", "The falls, seen from the wrong end.", "This isn't the photo we asked for."]
const WEATHER := ["Yes.", "Up.", "Same as last time.", "A shadow, clearing by lunch.", "Ask Ida.", "Some of it's coming down.", "Fine, if you're a duck.", "Beige, with a chance of meatloaf."]
const LOG := ["2:14 AM. Lights over Spoon Lane. Gas.", "Noise in woods. Raccoons. Very sorry about it.", "Man shouting at pigeon. Pigeon unhurt.", "Man explaining hat to statue. Moved along. The man.", "Cow in bank. Had an account.", "Report of a saucer. It was a saucer. It had a cup on it.", "Goose asked for my badge. Gave it.", "Quiet night. Suspicious. Gas.", "Caller says nobody believes him. Told him I do. He hung up.", "Gnome facing wrong way. Turned it back."]
const ADS := ["FOR SALE: one left bowling shoe. Will swap for right.", "WANTED: anyone who's seen the 3 or the 4.", "FREE TO GOOD HOME: nine brooms. Slightly banged.", "LOST: one minute. Sentimental value.", "ROOM FOR RENT. Do not ask about the room.", "FOR SALE: treadmill, 0.4 miles on the clock. Call before Mom does.", "HELP WANTED: scarecrow. Must hate birds.", "PIANO LESSONS. Also, for the neighbors, piano endings.", "SWAP: a very old meatloaf for a slightly less old one."]
const SORRY := ["Monday's paper said \"goose\". It was a goose.", "We said the Sheriff \"had no comment\". It was \"no comet\".", "The crossword had no 9 across. There's no 9 across.", "Last week's horoscope was for the week before. It did all happen.", "We called him a \"local crank\". He's written in. It's \"local TRUTH crank\".", "The photo on page 2 was upside down. So was the man."]


## The front page for how far the story's got.
static func night() -> String:
	var s := Game.me.story
	return "_signs" if s.at_least("signs") else "_bill" if s.at_least("bill") else "_cows" if s.at_least("cows_look") else "_first"


## Every front page so far, oldest first. New ones go to the end, with the photo that was newest that day.
static func issues() -> Array:
	var had: Array = G.looked.get("post", [])
	var known := had.map(func(q: Array) -> String: return q[0])
	for id: String in [night()] + G.cases.keys().filter(func(k: String) -> bool: return LIST.has(k) and int(G.cases[k]) == -1) + Crane.box().get("post", []) + SdDesk.papers():
		if id not in known:
			var l := (G.photos + Photos.own().slice(0, 3)).filter(func(k: String) -> bool: return Photos.tex(k) != null)
			had.append([id, id if id.begins_with("dk_") else l[had.size() % l.size()] if not l.is_empty() else ""]) # one he took for them goes with its own
	G.looked["post"] = had
	return had


## What's on one: from a case, with a picture he took for them (sd_desk.gd, those have a caption and a name of their own), or from the ones he and Merritt Crane both went after (crane.gd).
static func words(id: String) -> Array:
	if LIST.has(id): return LIST[id]
	return SdDesk.paper(id) if id.begins_with("dk_") else Crane.paper(id)


## How many he hasn't seen.
static func fresh() -> int:
	return issues().filter(func(q: Array) -> bool: return not G.looked.has("post_" + q[0])).size()


## The front page, held in both hands. The last one first, and the older ones behind it.
class Page extends Mini:
	var at_ := 0
	var turned := 0.0
	var all: Array = []

	func begin() -> void:
		all = Post.issues()
		at_ = all.size() - 1
		for i in all.size(): # the oldest he hasn't read
			if not G.looked.has("post_" + all[i][0]):
				at_ = i
				break
		_read()

	func _read() -> void:
		G.looked["post_" + all[at_][0]] = true
		turned = 0.0

	func auto() -> void:
		for i in all.size():
			at_ = i
			_read()
		end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25:
			return
		var by := 0
		if e.is_action_pressed("g_next") or e.is_action_pressed("g_right"): by = 1
		elif e.is_action_pressed("g_prev") or e.is_action_pressed("g_left"): by = -1
		elif e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			if at_ < all.size() - 1 and not e.is_action_pressed("g_back"): by = 1
			else:
				end()
				return
		else:
			return
		get_viewport().set_input_as_handled()
		if at_ + by >= 0 and at_ + by < all.size():
			at_ += by
			Sound.play("paper", -6.0)
			_read()

	func step(dt: float) -> void:
		turned = minf(1.0, turned + dt * 5.0)

	func block(at: Vector2, w: float, head: String, words: String, tall := 5) -> float:
		var ink := Color("241f1a")
		draw_line(at, at + Vector2(w, 0), ink, 2)
		draw_string(Kit.post_bold, at + Vector2(0, 24), head, HORIZONTAL_ALIGNMENT_LEFT, w, 21, ink)
		var px := fit(Kit.post, words, 20, w, Kit.post.get_height(20) / Kit.large * tall)
		draw_multiline_string(Kit.post, at + Vector2(0, 49), words, HORIZONTAL_ALIGNMENT_LEFT, w, px, tall, ink)
		return at.y + 49 + Kit.post.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, w, px, tall).y

	## Before he's got a camera, he sends them these.
	func crayon(r: Rect2, which: int) -> void:
		draw_rect(r, Color("f4efe2"))
		var o_ := r.position
		draw_polyline(rub([Vector2(8, 252), Vector2(130, 246), Vector2(250, 256), Vector2(368, 248)], o_), Color("4a9a4a"), 9)
		match which:
			0: # it's over the house
				draw_polyline(rub([Vector2(40, 250), Vector2(40, 180), Vector2(85, 140), Vector2(130, 180), Vector2(130, 250)], o_), Color("a0522d"), 6)
				saucer(o_ + Vector2(240, 80), 1.0)
				man(o_ + Vector2(240, 190), Color("26262c"))
				note(o_ + Vector2(282, 196), "ME")
				note(o_ + Vector2(48, 224), "MOM'S")
			1: # they've got the cow
				saucer(o_ + Vector2(180, 66), 1.25)
				draw_polyline(rub([Vector2(145, 170), Vector2(215, 166), Vector2(214, 200), Vector2(146, 202), Vector2(145, 170)], o_), Color("26262c"), 6)
				for x: float in [152, 170, 192, 208]: draw_polyline(rub([Vector2(x, 202), Vector2(x - 2, 226)], o_), Color("26262c"), 5)
				draw_arc(o_ + Vector2(228, 166), 13, 0, TAU, 14, Color("26262c"), 5)
				note(o_ + Vector2(252, 170), "MOO??")
			2: # and who's behind it all
				man(o_ + Vector2(110, 180), Color("26262c"))
				note(o_ + Vector2(74, 120), "ME (BRAVE)")
				for i in 5:
					draw_polyline(rub([Vector2(216 + i * 30, 250), Vector2(228 + i * 30, 196), Vector2(240 + i * 30, 250)], o_), Color("d8322a"), 6)
					draw_circle(o_ + Vector2(228 + i * 30, 214), 5, Color("e8b89a"))
				note(o_ + Vector2(236, 176), "GNOMES")
				saucer(o_ + Vector2(300, 66), 0.6)

	func rub(l: Array, off: Vector2) -> PackedVector2Array:
		var out := PackedVector2Array()
		for i in l.size() - 1:
			for k in 6:
				var p: Vector2 = l[i].lerp(l[i + 1], k / 6.0)
				out.append(off + p + Vector2(sin(p.y * 0.9 + i), cos(p.x * 0.7 + i)) * 1.8)
		out.append(off + l[-1])
		return out

	func saucer(at: Vector2, k: float) -> void:
		draw_polyline(rub([Vector2(-22, 26) * k, Vector2(-46, 112) * k], at), Color("f0c840"), 5)
		draw_polyline(rub([Vector2(22, 26) * k, Vector2(46, 112) * k], at), Color("f0c840"), 5)
		draw_polyline(rub([Vector2(-66, 8) * k, Vector2(-30, -10) * k, Vector2(30, -10) * k, Vector2(66, 8) * k, Vector2(26, 24) * k, Vector2(-26, 24) * k, Vector2(-66, 8) * k], at), Color("7a5ac8"), 6)
		draw_arc(at + Vector2(0, -8) * k, 26 * k, PI, TAU, 12, Color("3aa0d8"), 5)
		for x: float in [-34, 0, 34]: draw_circle(at + Vector2(x, 8) * k, 5 * k, Color("d8322a"))

	func man(at: Vector2, c: Color) -> void:
		draw_arc(at + Vector2(0, -22), 14, 0, TAU, 14, c, 5)
		draw_polyline(rub([Vector2(-24, -34), Vector2(24, -36)], at), c, 6)
		draw_polyline(rub([Vector2(-12, -36), Vector2(-9, -52), Vector2(10, -53), Vector2(12, -37)], at), c, 6)
		draw_polyline(rub([Vector2(0, -8), Vector2(0, 34), Vector2(-14, 60)], at), c, 5)
		draw_polyline(rub([Vector2(0, 34), Vector2(14, 60)], at), c, 5)
		draw_polyline(rub([Vector2(-26, -8), Vector2(0, 8), Vector2(26, -10)], at), c, 5)

	func note(at: Vector2, words_: String) -> void:
		draw_string(Kit.hand, at, words_, HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("d8322a"))

	func _draw() -> void:
		var ink := Color("241f1a")
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.8))
		var on := 1.0 - pow(1.0 - clampf(t * 4.0, 0.0, 1.0), 3.0)
		var q: Array = all[at_]
		var it: Array = Plus.paper(q[0], Post.words(q[0]))
		var h := absi((q[0] as String).hash())
		var r := Rect2(size / 2 - Vector2(440, 364) + Vector2(0, (1.0 - on) * 80.0 + (1.0 - turned) * 6.0), Vector2(880, 690))
		draw_rect(Rect2(r.position + Vector2(8, 10), r.size), Color(0, 0, 0, 0.45))
		draw_rect(r, Color("e4dcc6"))
		draw_rect(Rect2(r.position + Vector2(r.size.x / 2 - 1, 0), Vector2(2, r.size.y)), Color(0, 0, 0, 0.05)) # the fold
		var p := r.position + Vector2(28, 0)
		var w := r.size.x - 56
		draw_string(Kit.black, p + Vector2(0, 62), "The Pudding Post", HORIZONTAL_ALIGNMENT_CENTER, w, 62, ink)
		draw_line(p + Vector2(0, 76), p + Vector2(w, 76), ink, 3)
		draw_string(Kit.post, p + Vector2(0, 96), "No. %s" % (4017 + at_), HORIZONTAL_ALIGNMENT_LEFT, w, 18, ink)
		draw_string(Kit.post_italic, p + Vector2(0, 96), "All the news that's any of our business", HORIZONTAL_ALIGNMENT_CENTER, w, 18, ink)
		draw_string(Kit.post, p + Vector2(0, 96), Post.PRICE[h % Post.PRICE.size()], HORIZONTAL_ALIGNMENT_RIGHT, w, 18, ink)
		draw_line(p + Vector2(0, 104), p + Vector2(w, 104), ink, 1)
		var big := 64
		while big > 34 and Kit.post_bold.get_string_size(it[0], HORIZONTAL_ALIGNMENT_LEFT, -1, big).x > w: big -= 2
		draw_string(Kit.post_bold, p + Vector2(0, 118 + big * 0.78), it[0], HORIZONTAL_ALIGNMENT_CENTER, w, big, ink)
		var y := 130.0 + big
		draw_string(Kit.post_italic, p + Vector2(0, y + 14), it[1], HORIZONTAL_ALIGNMENT_CENTER, w, 26, ink)
		y += 34
		# his photo, and what they've written under it
		var ph := Rect2(p + Vector2(0, y), Vector2(375, 300))
		var pic: Texture2D = Photos.tex(q[1]) if q[1] != "" else null
		draw_rect(ph, Color("b9b19c"))
		if pic: draw_texture_rect(pic, ph, false, Color(0.96, 0.9, 0.8))
		else:
			crayon(ph, at_ % 3)
		draw_rect(ph, ink, false, 2)
		draw_string(Kit.post_italic, Vector2(ph.position.x, ph.end.y + 20), it[3] if it.size() > 3 else Post.CAPTIONS[at_ * 5 % Post.CAPTIONS.size()] if pic else ["An artist's impression. The artist is 34.", "He didn't have a photo. He had crayons.", "Not to scale. We hope."][at_ % 3], HORIZONTAL_ALIGNMENT_LEFT, 400, 19, ink)
		if pic: draw_string(Kit.post, Vector2(ph.position.x, ph.end.y + 40), it[4] if it.size() > 4 else "Photo: a reader. Thumb: the same reader.", HORIZONTAL_ALIGNMENT_LEFT, 400, 16, Color(ink, 0.7))
		var x := p + Vector2(403, y)
		var body := fit(Kit.post, it[2], 26, 421, 230)
		draw_multiline_string(Kit.post, x + Vector2(0, 20), it[2], HORIZONTAL_ALIGNMENT_LEFT, 421, body, 9, ink)
		var down := x.y + 20 + Kit.post.get_multiline_string_size(it[2], HORIZONTAL_ALIGNMENT_LEFT, 421, body, 9).y
		down = block(Vector2(x.x, maxf(down, x.y + 236)), 421, "SHERIFF'S LOG", Post.LOG[(at_ * 3 + 5) % Post.LOG.size()], 2)
		var low := r.end.y - 108
		var third := (w - 40) / 3
		block(Vector2(p.x, low), third, "WEATHER", Post.WEATHER[at_ * 3 % Post.WEATHER.size()], 2)
		block(Vector2(p.x + third + 20, low), third, "SMALL ADS", Post.ADS[(at_ * 4 + 1) % Post.ADS.size()], 3)
		block(Vector2(p.x + (third + 20) * 2, low), third, "SORRY", Post.SORRY[(at_ * 5 + 4) % Post.SORRY.size()], 3)
		var foot := "Left and right turn to older and newer ones (%d of %d).  %s folds it up" % [at_ + 1, all.size(), Controls.key("back")] if all.size() > 1 else "%s folds it up" % Controls.key("use")
		middle(Vector2(size.x / 2, r.end.y + 32), foot, 21, UI.TEXT)
