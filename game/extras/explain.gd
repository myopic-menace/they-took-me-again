class_name Explain
extends RefCounted
## Everything he explains when somebody's near enough, and quite a lot when nobody is. Hold the button and he goes on.
## He doesn't say anything twice until he's said the lot. About half the time it's to do with where he is, who he's
## explaining it to, the hour, or the weather.
##
## STANDING RULE: whatever you build, add a few lines here, or bring them in your own file:
##     const FACTS := ["A detective only follows one thing at a time. Two, and you're just BEHIND people.", "Bloodhounds can follow a trail that's twelve days old. I can follow one from 1994.", "...", ["@Wanda", "only near Wanda"], ["mall", "only at the mall"], ["night", "..."]]
## or, for longer ones, const EXPLAINS := {"any": [...], "@Wanda": [...], "pudding": [...], "night": [...], "rain": [...]}
## A line is text, or a list of texts that he says one after the other. Many of them are true. That's the worst part.
## Kept in Extras.box("explain"): "said" {a short number for the line: how many times}.

const KEEPS := ["explain"]
const MEDALS := {"ex_hundred": ["Guest Lecturer", "A hundred different things. Nobody's ASKED for one yet.", "Explain a hundred different things."], "ex_most": ["The Whole Encyclopedia", "I've run out of things I know. I've started on things I DON'T.", "Explain three hundred different things."]}
const TELL := 25

const EXPLAINS := {
	"any": [
		"Every chair in town's got four legs. Three would do. Somebody's paying for the FOURTH one.",
		"You can't hum with your nose shut. Go on. So who's TAUGHT you that? Me. Just now.",
		"Music boxes only know one tune. So it had better be one you can live WITH.",
		"Geese remember a face for years. So be polite. You don't know which one you're TALKING to.",
		"People talk with their hands. Cover somebody's hands, and listen. You'll only get HALF of it.",
		"The coat rack's the only thing in the house that's always got its arms out. And we hang WET things on it.",
		"Benches are bolted down so they won't wander. Somebody must've SEEN one.",
		"A song gets stuck in your head because your brain wants the END. It'll wait. It's got nowhere to BE.",
		"There's a drawer in every kitchen with one key in it. Nobody knows the door. The DOOR knows.",
		"A sourdough starter gets fed every day, and it never leaves the house. Nobody calls IT a shut in.",
		"The first photograph of a person was of a man getting his shoes shined. Everybody ELSE had moved.",
		"A camera sees everything in front of it. That's its whole problem. It never says which bit to LOOK at.",
		"A remote control has two batteries so that each one can blame the OTHER.",
		"A street sign tells you where you are. It never says how it KNOWS.",
		"Hopscotch is a map. Nobody's ever told the KIDS where it goes.",
		"A sign-up sheet's only a sheet till the first name. Then it's a TREATY.",
		"Clouds have been seeded since 1946. They'll TELL you that. It's in the library. Nobody ever checks it out.",
		"Peas are never lonely. I find that very restful in a vegetable.",
		"Well, ACTUALLY, it's a trilby.", "A common misconception. Let me explain.", "There are fourteen kinds of saucer. One:", "First, some background on the Roswell filing system.",
		"You'd know this if you'd read my pamphlet.", "I'll keep it brief. It began in 1947.", "No, see, a tomato is legally a vegetable.", "It's pronounced \"jif\". I have a chart.",
		"Technically, Frankenstein was the landlord.", "I timed it. It's four minutes, if you hold your questions.", "Page one. There are sixty one pages.", "You're nodding. That's good. Keep NODDING.",
		"I'll do the short version. The long one's got an intermission.", "Napoleon was average height. His hat was SHORT.", "A strawberry isn't a berry. A banana IS. Sleep on THAT.",
		# animals
		"An octopus has three hearts, and two of them stop when it swims. So it mostly walks. That's not lazy. That's MEDICAL.",
		"A wombat runs into its hole, and it blocks the door with its behind. I've got a filing cabinet for that.",
		"A shrimp's heart is in its head. So's mine. That's why I'm so good at both.",
		"A flock of crows is a murder. ONE crow is only an attempt.",
		"Flamingos are gray. They're pink because of what they eat. I've been eating tenders for thirty years. Look at me.",
		"A woodpecker's tongue goes all the way around its brain. It's a SEAT BELT. For a job nobody MADE it do.",
		"A snail can sleep for three years. It's called a career.",
		"Sea otters hold hands so they don't drift apart. I tie my shoe to the bed.",
		"The army used pigeons to carry messages. One of them got a MEDAL. So don't tell me they don't work for ANYBODY.",
		"Butterflies taste with their feet. That's why they're so rude to stand on.",
		"A sloth can hold its breath longer than a dolphin. It's never had a reason to. It just CAN.",
		"Pigeons can tell a Monet from a Picasso. They've never said which one they'd BUY.",
		"There's a jellyfish that never dies. It just goes back to being a baby. It lives with its mother. It's the most advanced animal we've GOT.",
		"Horses can sleep standing up. They only lie down to dream. I do both on the couch, with my shoes ON.",
		"Male seahorses have the babies. Nobody gives them a card.",
		"A cat's got thirty two muscles in each ear, and it uses all of them to not listen.",
		"Bats always turn left when they leave a cave. I made that up in 2009. It's in two BOOKS now.",
		"A blue whale's heart weighs as much as a small piano. It only knows the one song.",
		"Crocodiles can't stick their tongues out. That's why they're so tense.",
		"The mantis shrimp punches so fast that the water boils. It's four inches long. I think about it before job interviews.",
		"A group of owls is called a parliament. It explains why nothing gets done till DARK.",
		"Ants don't have lungs. They've never SIGHED. That's how they get so much done.",
		"There are more chickens than people. Three to one. If they had a LEADER...",
		"Squirrels forget where they bury half of it. That's what a forest IS. It's a filing error, with a view.",
		"A goldfish remembers for MONTHS. The three seconds thing is a rumor. Somebody told a goldfish a secret, and PANICKED.",
		"Bees can count to four. After that it's just \"bees\".",
		"A giraffe's got the same number of neck bones as you. Seven. It's just made more of ITSELF.",
		"Koalas have fingerprints. They've been at crime scenes. They were ASLEEP at the crime scenes.",
		"A lobster's teeth are in its stomach. So it's got to say yes to lunch before it finds out what it IS.",
		"The loudest animal for its size lives in a pond. It's the water boatman. I won't say what it plays it WITH.",
		"Cows have best friends. They've measured it. Their hearts go slower when they're standing together. Nobody's measured MINE.",
		"A crow never forgets a face. It tells the other crows, too. I tip my hat to all of them. I can't afford a BAD REVIEW.",
		"Magpies don't steal shiny things. They checked the NESTS. It's just a RUMOR, and I'd like to know who started it.",
		"An albatross can go years without touching land. It's not lost. It's avoiding somebody.",
		"Rats laugh if you tickle them. It's too high to hear. So there's a man with a job, a rat and a very good MICROPHONE.",
		"Geese have teeth on their tongues. I didn't read that. I FOUND OUT.",
		"A duck's quack does echo. I went to a parking garage. I took a duck. We're not allowed back.",
		"Dogs' feet smell like corn chips. It's a natural yeast. Nobody's told the CORN CHIPS.",
		# food
		"Honey never goes bad. They found some in a tomb, and it was fine. They TASTED it. That's the part I'd investigate.",
		"Ketchup used to be sold as medicine. I've been in excellent health.",
		"A rabbit can see behind it without turning around. I'd never sit DOWN again.",
		"A cucumber's ninety six percent water. We're paying two dollars for a cold GLASS OF WATER, with a peel on.",
		"Peanuts aren't nuts. They're beans that didn't tell anybody.",
		"Bananas are slightly radioactive. So are you. So am I. I'm a bit more.",
		"There's a cheese that jumps. I'm not telling you WHY it jumps. You're about to have lunch.",
		"Sliced bread came out in 1928. So what was the best thing before THAT? I wrote to the library. It was wrapped bread.",
		"A sailor said he invented the donut hole. He stuck it on the ship's WHEEL, so he could steer. That's the best reason I've heard for anything.",
		"An apple floats. A pear sinks. That's why nobody bobs for PEARS. Somebody tried it once. They don't talk about it.",
		"The can came out in 1810. The can opener came out in 1858. That's forty eight years of men going \"HM\".",
		"Pretzels were invented by a monk. They're arms, folded in prayer. I've eaten so many tiny PRAYERS.",
		"White chocolate's got no chocolate in it. It's just standing NEAR the chocolate, hoping nobody asks for ID.",
		"You can't hum while you hold your nose. Go on. ...I'll wait. ...Yes. You've got that forever now.",
		"The sandwich was invented by an earl who didn't want to stop playing cards. He's the closest thing I have to a saint.",
		"Popcorn's five thousand years old. Movies are about a hundred. That's a long time to stand around holding a BUCKET.",
		"It takes three hundred and fifty squirts to milk a gallon. I'm told. By a man who'd COUNTED.",
		"The hole in a pasta measure is one portion. ONE. For who? A BIRD?",
		"Forks were a scandal. A princess brought one to Venice, and a priest said she already HAD fingers.",
		"Mustard's been around since Rome. They put it on dormice. I put it on everything EXCEPT dormice.",
		"A gravy boat has never been out to sea. It's a HARBOR boat, at best.",
		"A chicken tender's a real part of the chicken. It's under the breast. A nugget's just a RUMOR.",
		"Marshmallows used to be a root. You'd suck it for a sore throat. Now you set it on FIRE. That's progress.",
		"There's a jar at the back of every fridge that nobody bought. It came WITH the fridge. It's the LANDLORD.",
		["There are two kinds of ranch.", "There's the kind in the bottle.", "And there's the kind you've got to be INVITED to."],
		"Fish sticks have no wrong end. It's the only food you can trust from BOTH sides.",
		# space
		"It rains metal on Venus. On the mountains. So there's a planet that's PLATED.",
		"The footprints on the Moon will last a million years. That's why I'd want to be careful about my SHOES.",
		"It rains diamonds on Neptune. Nobody's picking them up. That's not weather. That's NEGLIGENCE.",
		"There's a cloud of alcohol out in space. It's hundreds of times bigger than the whole solar system. And there's no BAR.",
		"Space smells like burnt steak. The astronauts all say so. They all say so in the same WORDS.",
		"One teaspoon of a neutron star weighs as much as a mountain. That's why you don't get teaspoons in space.",
		"The Sun's white. It's only yellow from HERE. We've had the wrong CRAYON this whole time.",
		"Saturn would float in a bathtub. You'd need a big bathtub. You'd have a RING around it. ...That one's mine.",
		"There's a planet where it rains glass. Sideways. I've been to a barbecue like that.",
		"The Moon's getting farther away. An inch and a half a year. It thinks nobody's MEASURING.",
		"You're moving at sixty seven thousand miles an hour right now. Around the Sun. And you still can't get here on TIME.",
		"Jupiter's got ninety some moons. We've got ONE. And we lose it for half the day.",
		"If you fell into a black hole, you'd be stretched like spaghetti. The scientists called it spaghettification. They'd clearly not had lunch.",
		"Light from the Sun's eight minutes old. You've never seen the Sun. You've seen a RECORDING.",
		"A saucer's round so there's no wrong way to park it. It's the first thing you'd fix.",
		"They come from above because the traffic's better.",
		"There's no sound in space. So when they arrive, they'll be very surprised by US.",
		"The nearest star's four light years off. If you called and said \"I'm outside\", they'd have to wait four years to say \"NO, you're not\".",
		["It's never little green men.", "They're not little. We're far away.", "They're not green, either. They're BEIGE. Nobody wants to print that."],
		"Pluto got fired by a committee. On a show of hands. I wrote to them. I put \"c/o PLUTO\" on the back, so they'd know I was SERIOUS.",
		# history
		"Vikings didn't have horns on their helmets. An opera did that. It was a COSTUME DECISION.",
		"Cleopatra lived closer to the Moon landing than to the pyramids. She's nearly one of us.",
		"There was a war against emus. In Australia. In 1932. The army had machine guns. The emus won. I'd have liked to see the PARADE.",
		"In 1919 there was a flood of molasses in Boston. Thirty five miles an hour. So nobody gets to say \"slow as molasses\" to ME, Mother.",
		"The shortest war ever took thirty eight minutes. I've had longer arguments with a SHED.",
		"Oxford University's older than the Aztecs. So there's homework that's older than an EMPIRE. And it's still LATE.",
		"A Roman soldier got paid partly in salt. I'd have been RICH. I've got packets.",
		"There was a pope who put a dead pope on trial. The dead one LOST. He had a very poor lawyer.",
		"The Eiffel Tower gets six inches taller in summer. So do I. It's the shoes.",
		"The Great Wall's held together with sticky rice. That's true. So are my GLASSES.",
		"Before alarm clocks, there was a man with a long stick who knocked on your window. Who woke HIM? That's where I'd start.",
		"If I ever get dentures, I'm keeping the receipt. I want a PAPER TRAIL for my smile.",
		"Tug of war was in the Olympics. For twenty years. And then somebody let GO.",
		"The first computer mouse was made out of WOOD. So it was a block of wood on a string. That's a PET.",
		"Somebody sold the Eiffel Tower. Twice. The same man. For SCRAP. I'm not saying he was right. I'm saying he had a HAT.",
		"Shakespeare spelled his own name six different ways. I'd like to see how many LIBRARY CARDS he had.",
		"George Washington's teeth weren't wood. That's two hundred years of people not ASKING him.",
		"The Hundred Years' War went on for a hundred and sixteen. There's always one guy who won't leave the PARTY.",
		"Henry Ford once built a car out of soybeans. It smelled like a mortuary. That's what they SAID. Who took a mortuary for comparison?",
		"There was a parachute jacket. In 1912. A tailor tested it. Off the Eiffel Tower. Himself. ...It was a very good JACKET.",
		"In the middle ages, they put animals on trial. A pig, in France. It had a lawyer. It had a better lawyer than ME.",
		"They built the pyramids, and at the same time there were still mammoths. Nobody thought to ask the mammoths to HELP.",
		"A soldier in the jungle kept fighting for twenty nine years, because nobody'd told him it was over. I still haven't forgiven MARGARINE.",
		# words, numbers
		"\"Dreamt\" ends in M-T. Nothing else does. Well. \"Undreamt\". It's a small CLUB.",
		"The dot on an I is called a tittle. You can look that up. Do it QUIETLY.",
		"Nothing rhymes with \"month\". Don't sit there trying. You'll be there a... no.",
		"\"Nice\" used to mean foolish. So when Mom says I'm nice, I ask WHICH.",
		"There's a word for the smell of rain. It's petrichor. There's no word for the smell of a warm radio. I've sent the dictionary ELEVEN.",
		"SOS doesn't stand for anything. They picked it because it's easy to tap when you're frightened. That's the kindest thing in Morse.",
		"\"Set\" has over four hundred meanings. It's the junk drawer of WORDS. There's a tennis ball in there.",
		"A jiffy's a real amount of time. So when somebody says they'll be back in one, I TIME them.",
		"One hundred and eleven million, one hundred and eleven thousand, one hundred and eleven, times itself, is one to nine and back again. Go home. Try it. Tell NOBODY.",
		"If you shuffle a deck of cards, nobody's ever had them in that order before. EVER. So I've done at least one new thing.",
		"There are more ways to play a game of chess than there are atoms. And I've still lost in all of them.",
		"Eleven plus two is twelve plus one. It's the same LETTERS, too. Eleven plus two. Twelve plus one. I haven't trusted a dozen SINCE.",
		"A \"moment\" used to be ninety seconds. So \"just a moment\" is a CONTRACT.",
		"In a room of twenty three people, two of them have the same birthday. Probably. I've never been in a room with twenty three people. I'd need to be INVITED.",
		"Forty is the only number with its letters in order. I've checked them all. I haven't. But I WILL.",
		"The alphabet song and \"Twinkle, Twinkle\" are the same tune. You're singing one of them now. In your head. I can TELL.",
		"There's a street in every town called Main Street. It's never the main one. It USED to be. You can see it in its face.",
		# bodies
		"You can't tickle yourself. Your brain knows it's you. I've tried to surprise it. I've come up from BEHIND.",
		"Your nose never stops growing. That's not true. It just gives UP a bit.",
		"You're taller in the morning. By nearly half an inch. I do all my important things before ten. I've never been UP before ten.",
		"The smallest bone's in your ear. It's called the stirrup. There's no horse. I LOOKED.",
		"You blink about fifteen thousand times a day. That's how they move things.",
		"Your stomach makes a new lining every few days, or it'd eat itself. Mine's on its nine thousandth. It's TIRED.",
		"Humans glow. Very faintly. We can't see it. THEY can.",
		"Fingernails grow faster on the hand you use most. My left thumb's the fastest nail in the county. It's the REMOTE.",
		"Dogs catch a yawn off their owners. So if yours yawns first, ask yourself who's holding the LEASH.",
		"Goosebumps are from when we had fur. My body still thinks it's got a coat. My body's RIGHT.",
		"There's no such thing as a tongue map. The whole tongue does everything. They taught us that map in SCHOOL. What ELSE was on that wall?",
		"You've got more bacteria in you than you. So when I say \"we\", I'm being ACCURATE.",
		"The body has enough iron in it for one nail. They don't say what you'd HANG.",
		"A sneeze goes a hundred miles an hour. In a SCHOOL ZONE.",
		# things, machines
		"The \"close door\" button in the elevator doesn't do anything. It's there to give you something to do with your HATE.",
		"The microwave was invented when a man's candy bar melted in his pocket. He was standing by a radar. He didn't run. He got POPCORN.",
		"Bubble wrap was meant to be wallpaper. I'm the only man in the county who's finished the job.",
		"The inventor of the frisbee was turned INTO a frisbee. After he died. He asked them to. That's commitment.",
		"There's a light bulb in California that's been on since 1901. So don't tell me they can't make them. They WON'T.",
		"Every remote control in the world is under the same couch. I can't prove it. I can only LOOK.",
		"The QWERTY keyboard's laid out like that on purpose. Nobody agrees what the purpose WAS.",
		"The arrow by the gas gauge tells you which side the tank's on. Your car's been trying to talk to you for YEARS.",
		"Barcodes were inspired by Morse code. Somebody drew it on a beach. With his fingers. It was longer than that beach looked.",
		"The Leaning Tower took a hundred and ninety nine years to build, and it was leaning by the second floor. And they went \"keep GOING\".",
		"A pencil can draw a line thirty five miles long. I got as far as the bus stop. I had to SHARPEN.",
		"Every stapler has a second setting. It bends them outward. It's for when you're not sure about the RELATIONSHIP.",
		"The hole in a pen cap's there so you don't choke. They thought about ME. Somebody at the pen place thought about me.",
		"There's a stoplight in New York that's upside down. The green's on top. The Irish kept throwing stones at it till they fixed it. That's called a PETITION.",
		"A cassette's got two sides so there's somewhere for the TRUTH to go.",
		"The smell of a new book is glue. The smell of an old one is GRASS. Every library's a very quiet LAWN.",
		"Library books get stamped so they know when to come HOME. I'd have liked a stamp.",
		"There's a town in every state that says it's the capital of something. We're the capital of \"You must be thinking of the OTHER one\".",
		"The word \"button\" is older than buttons that DO anything. For hundreds of years, they only held up PANTS.",
		"There's a red button on everything important. It's red so you'll know not to WANT it.",
		"VCRs blink twelve because they're waiting. I don't know what for. I've never set mine. I'm not going to be the one who STARTS it.",
		# theories
		"Pigeons don't have babies. Have you ever seen one? They have PAPERWORK.",
		"There's no such thing as Nebraska. Have you BEEN? Has anybody you TRUST been?",
		"The post office reads the postcards. That's not a theory. That's just how postcards WORK.",
		"All mattress shops are the same mattress shop. You go in one and you come out of ANOTHER.",
		"Daylight saving. Where's it being SAVED? Who's got the key?",
		"Somebody decided socks come in twos. Nobody ever voted.",
		"It's not that they're hiding it. It's that nobody's ASKED. I asked. They said \"what?\" That's what somebody hiding it WOULD say.",
		"Every town's got one light that's always on. Find out who pays for it. Then find out WHY.",
		"The weatherman's never wrong. The weather's LATE.",
		"I don't believe in coincidence. I met another man who doesn't, on the same day, in the same HAT.",
		"You ever notice the moon's out in the daytime? Nobody TALKS about it. We all just drive to work.",
		"They put the milk at the back of the store so that you have to walk past the candy. My father went out for milk. That's a lot of CANDY.",
		"Terms and conditions. Paragraph nineteen. I'm the only man who's ever read it. It's a recipe for SOUP.",
		"The lizards don't run the world. They can't even run a bath. It's the COMMITTEES.",
		"Birds sit on power lines to charge. I used to think that was a joke. Then I bought a bird THERMOMETER.",
		"I've met four people called Gary. NEVER two at once.",
		"The third shelf down in any fridge is six degrees colder than it has to be. Something's being KEPT.",
		"There are only four different ladies who answer phones. I know them all by their breathing.",
		"If you play the dial tone backward, it's a dial tone. I did it for an hour, to be FAIR to it.",
		"I'm not saying it was aliens. I've got a whole separate EVENING where I say it was aliens.",
		"Do you know who invented the clipboard? No. NOBODY does. And they never question a man with a clipboard.",
		"The Bermuda Triangle's got no edges. It's an area. They just needed a name that sounded like it had a POINT.",
		["Follow the money, they say.", "I followed a dollar bill for two days once.", "It went to a laundromat. And then it went in a machine. And I got a very clean QUARTER."],
		["There's a pattern. Look at the first letters.", "Monday. Tuesday. Wednesday. Thursday.", "M. T. W. T.", "...It means something. I'm just waiting for the rest of the WEEK."],
		["Everybody asks who shot J.R.", "Nobody asks who shot K.R.", "He was RIGHT NEXT to him."],
		["You want to know the biggest secret in this town?", "So do I.", "Hm. I thought you were going to say yes."],
		# hats, him
		"A trilby's got a narrow brim. A fedora's got a wide one. A man who doesn't know the difference has got a CAP.",
		"The word \"fedora\" comes from a play. About a PRINCESS. I'm in touch with that.",
		"The hatter was mad because of the mercury. I'm just like this.",
		"You never put a hat on a bed. It's bad luck. Mine's got its own CHAIR.",
		"There are eleven ways to tip a hat. That was number four. It means \"I concede nothing\".",
		"I don't have a big head. I've got a small hat, and a lot to put under it.",
		"This coat's got nineteen pockets. I know what's in fourteen of them.",
		"I'm not unemployed. I'm between REVELATIONS.",
		"I've been wrong once. It was 1997. It turned out I'd been right, and I'd misread my own HANDWRITING.",
		"I don't get nervous. I get THOROUGH.",
		"I'm a visual learner. I learn it, and then I make you LOOK at it.",
		"I didn't drop out. I was finished early.",
		"I could've been a pilot. I've got the sunglasses. I've got the mustache. I don't have the LEGS for it.",
		"I'm fluent in four languages. English. Dwarvish. Printer. And cat, but only the insults.",
		"I speak a little Latin. \"E pluribus unum.\" Out of many, one. It's about nachos.",
		"I've got a photographic memory. I just haven't had them DEVELOPED.",
		"I once stayed awake for three days. By the end I could see Tuesday COMING.",
		"I'm told I've got resting lecture face.",
		"I brush the hat on Sundays. With the nap. A hat should always look like it's EXPECTED somewhere.",
		"A radio's hardly ever broken. It's only waiting for somebody with a screwdriver and no PLANS.",
		"I always say goodnight to the forum. Nobody's ever said it back. But somebody always turns their light OFF.",
		"People say I don't listen. At least, I assume that's what they were saying.",
		"My blood type's B positive. That's not medical. It was on a MUG.",
		# laws, etiquette, small rules
		"You can't be arrested if you're still talking. That's not the law. But they're usually too POLITE.",
		"Capital letters are a thousand years older than the small ones. People were shouting FIRST. The whispering came later.",
		"The very first crossword had the same answer in it twice. DOVE. And then DOVE. Nobody's ever explained the second DOVE.",
		"A man once read a book without moving his lips, and somebody wrote it DOWN. That's how odd it was. Everybody else did it out LOUD.",
		"The first license plates were made of LEATHER. You had to make your own. They were trusting people. It didn't last.",
		"A cow eats about a hundred pounds a day. EVERY day. Nobody's asking what she's getting READY for.",
		"If somebody stops to tie a slip-on, they know you're there. Wave. It confuses them.",
		"An inspector always starts with the thing that's humming. So hum somewhere ELSE.",
		"The five second rule's really four. They round it up so you feel SAFE.",
		"There's no law against staring at a building. I've got a letter that says so. I've got nine letters.",
		"It's illegal to sell a donut hole in Nebraska. Another thing they'd say, if it wasn't REAL.",
		"If you find a penny heads down, turn it over for the next person. Somebody did it for ME once. I'm still looking for them.",
		"You should always sit facing the door. That's what spies do. And waiters.",
		"A handshake was to show you weren't holding a sword. I never shake hands. Draw your own CONCLUSIONS.",
		"The bigger the font, the bigger the lie. That's why the small print's so TIRED. It's doing all the honest work.",
		"You've got to let a pizza rest. It's been in the dark, going around corners. It doesn't know WHERE it is.",
		"If a man says \"trust me\", don't. If a man says \"don't trust me\", he's got a point. I never say EITHER.",
		"Always read the last page first. Then you know who to be NICE to.",
		"Never argue with a goose. It brings you down to its level, and its level's your KNEE.",
		"When the wifi goes down, count to sixty. If it comes back before that, somebody was in there WITH you.",
		["Three things every man should carry.", "A flashlight. A pen. And a second, SMALLER flashlight.", "To find the first flashlight."],
		["There are two kinds of people.", "Those who finish their", "...You're waiting. You're one of the other kind."],
		["I've got a joke about a conspiracy.", "I can't tell you.", "That's not the joke. I'm not ALLOWED."],
		["Knock knock.", "...You didn't say anything. GOOD. That's how they get in."],
		["Picture a triangle.", "Now put an eye on it.", "Now put a hat on it. That's ME. I'm at the TOP."],
		["My top ten vegetables. Number ten.", "Corn. It's a grain. It lied to get on the list.", "Number nine. Also corn."],
	],
	"night": [
		"It's darkest just before dawn. It's also dark at eleven. It's mostly DARK.",
		"Moths aren't in love with the lamp. They think it's the Moon. We've all dated somebody like that.",
		"Half the stars you're looking at are dead. They just haven't been TOLD.",
		"The night's when the truth comes out. And raccoons. It's very hard to tell from BEHIND.",
		"You can hear better at night. The air bends the sound down. That's why I know about the Petersons.",
		"People used to sleep twice a night, with a break in the middle to visit the neighbors. The neighbors were UP. I was born in the wrong CENTURY.",
		"That's not a star. That's a plane. That's not a plane. ...That's a star.",
		"There's an owl up there who knows exactly what we are. He's said it four times.",
	],
	"morning": [
		"This is MORNING? People do this on PURPOSE?",
		"Birds sing in the morning to say they lived. That's all it is. \"I LIVED. I LIVED.\" I do it too.",
		"The early bird gets the worm. So what did the early WORM get? Exactly.",
		"Breakfast was invented by a cereal company. Before that, people just got UP and were sad.",
	],
	"rain": [
		"Rain isn't shaped like a teardrop. It's shaped like a hamburger bun. It's FOOD, falling, and we put up UMBRELLAS.",
		"You get wetter if you run. No. You get wetter if you walk. I did a study. I got wet both TIMES.",
		"A cloud weighs a million pounds. It's just up there. On NOTHING. And they want ME to calm down.",
		"It's rained fish. In Honduras. Every year. They've got a festival. We get WORMS.",
	],
	"fog": ["Fog's just a cloud that couldn't be BOTHERED.", "They say there's nothing out there. That's exactly how much I can SEE.", "In 1952 there was a fog so thick they had to stop an opera. The audience couldn't see the STAGE. They still clapped."],
	"alone": [
		"Good. Nobody's here. I can say it. ...No. I can HEAR somebody not being here.",
		"I practice when I'm by myself. The wall's a very good listener. It's got FOLLOW UP questions.",
		"I'm not talking to myself. I'm talking to whoever's LISTENING.",
		"And I'd like to thank the academy. For turning me DOWN.",
		"If a man explains in the woods, and nobody's there to hear it, he's STILL right.",
		"Any questions? No? You, at the back. The TREE.",
		"This one's just for me. I'm VERY good company. I laugh at the pauses.",
		"I'm recording this. In my head. For the documentary. I'm also playing the narrator.",
	],
	"basement": [
		"A basement stays at fifty five degrees all year round. That's the temperature of the EARTH. She doesn't charge me rent either.",
		"That mark was here when we moved in. It's shaped like Ohio. I've never ruled it OUT.",
		"This room's got no windows. So nobody can see in. So nobody knows how NICE I keep it.",
		"The Throne's not a gaming chair. It's a chair, and what I do in it isn't a GAME.",
		"The string on that board's all one piece. If you pull it, the whole town UNRAVELS. And I lose my place.",
		"Concrete never stops setting. This floor's still getting harder. It's working on itself. We both ARE.",
		"There's a draft down here. There's nowhere for it to come FROM. I've put it down as a roommate.",
		"The washing machine has a sock from every sock drawer I've ever owned. It's building a MAN.",
		"I'm four feet below the street. I hear shoes. I know everybody in this town by the HEEL.",
	],
	"pudding": [
		"Pudding Falls. There's no pudding, and the falls close at NINE. The rest of the sign's TRUE.",
		"Every house on this street faces the street. Nobody finds that suspicious but ME.",
		"That mailbox gets emptied at four. By a man. Who won't say where he TAKES it.",
		"There are eleven streetlights on Maple. Ten of them flicker in order. The other one's LOOKING at me.",
		"Grass isn't meant to be this short. It's meant to be up to your waist. We keep it down so we can see them COMING.",
		"The sidewalk ends by the bus stop. It doesn't say why. It just STOPS. Like it saw something.",
		"A cul-de-sac's just a trap with driveways.",
		"Gnomes used to be alive. In Germany. A rich man would hire a real one. To stand in the garden. That's a true JOB. I've sent letters.",
		"This town was founded in a year they've painted over. TWICE.",
	],
	"farm": [
		"A cow always lies facing north. Or south. They're COMPASSES. Big, wet compasses.",
		"Corn has an even number of rows. Always. Go and count. I've been asked to stop counting.",
		"You can't tip a cow. It's too heavy, and it knows your NAME.",
		"The scarecrow's the only man out here with a full time job.",
		"There's a silk for every kernel on the cob. That's hundreds of tiny WIRES. Going INTO it.",
		"Hay's for horses. Straw's for sleeping on. If you get them mixed up, everybody's POLITE about it. But they talk.",
		"Barns are red because of rust. They used to put rust in the paint. It kills the moss. It's the only thing the moss FEARS.",
	],
	"@Hank": [
		"Mayonnaise has never been warm and safe at the same time. Remember that. For dates.",
	],
	"east": [
		"This side of town gets the sun later. By about a second. It ADDS UP.",
		"The bus is a Number 9. There's no Number 8. Everybody's just fine with that.",
		"You can always tell a new building. It's got no idea what it's been BUILT on.",
	],
	"mall": [
		"Malls don't have clocks. You don't know how long you've been here. I've been here since AUGUST.",
		"They pump the pretzel smell in. There's a VENT. I found the vent. I live near the vent now.",
		"The escalator can't break down. It can only become STAIRS. We should all be so lucky.",
		"The music's slower when it's quiet, so you'll walk slower. I walk to my OWN beat. It's a shuffle.",
		"Mannequins used to have heads. Then one day, none of them did. And nobody in the whole mall said ANYTHING.",
		"The man who invented the mall ended up hating malls. He moved to Austria. They built a mall NEXT TO HIM. That's true. That's the saddest thing I know.",
	],
	"hill": [
		"A telescope isn't for looking at things. It's for looking at things a long time AGO. So's a yearbook.",
		"Everything's closer to space up here. By about ninety feet. I can FEEL it. It's mostly in the calves.",
		"A hill's a mountain that listened to its mother.",
	],
	"lake": [
		"You can't drown in quicksand. You'd float. It's the BOREDOM that gets you.",
		"A lake turns over. Twice a year. The bottom comes up to the top. And everybody just keeps FISHING.",
		"There's a monster in every lake. In the ones where there isn't, it's DUE.",
		"The big one always gets away. So they're all still down there. The BIG ones. ALL of them.",
		"Ducks have waterproof feathers. They put the oil on themselves, with their beaks. Every day. That's how you look after a COAT.",
	],
	"fair": [
		"The ring toss is an eighth of an inch from impossible. I MEASURED. They made me give the ring back.",
		"Cotton candy was invented by a dentist. That's not a theory. That's his JOB. He was drumming up BUSINESS.",
		"The Ferris wheel was built to beat the Eiffel Tower. It's the only argument that ever ended in a RIDE.",
		"The mirrors aren't funny. The mirrors are the only ones being HONEST.",
	],
	"ship": [
		"This is a Class Four. You can tell by the carpet. Class Fives have UNDERLAY.",
		"See how the corners are round? That's so nobody can be sent to stand in one.",
		"They've got no word for \"please\". They've got nine for \"form\".",
		"The hum's in B flat. So's a refrigerator. That's NOT a coincidence. That's a SUPPLIER.",
	],
	"home": ["Everything here's a bit too clean. It's like living in a TOOTH.", "In a place this beige, a hat's a REVOLUTION.", "I've explained parking to them. Four times. They CRIED."],
	"moon": ["One sixth gravity. I weigh forty eight pounds. I've never felt so much like a CHILD.", "There's no wind. So who's been moving the FLAG? Me. I moved it. It was CROOKED."],
	"concon": ["A convention's just a town where everybody's read the same book.", "That's not the original belt. The original's got a SCUFF. I could draw you the scuff.", "Technically, the captain never says that line. He says it with the words the other way AROUND."],
	"@Mom": [
		"Mother, a basement isn't \"downstairs\". It's SUBTERRANEAN.", "You don't have to separate the whites, Mother. The SOAP companies started that.", "I've worked out what you'd save if I didn't move out. It's in a SPREADSHEET.",
		"A crust's just bread that's seen some things. ...Yes. Cut them off anyway.", "Technically, Mother, I'm the man of the house. You're the rest of it.", "Thirty four's the new nineteen. I read it. I WROTE it, and then I read it.",
	],
	"@Wanda": ["Coffee isn't a bean, Wanda. It's a SEED. I'll give you a moment. With the menu.", "\"Bottomless.\" I tested that. There was a bottom. It was CLOSING TIME.", "The special isn't special if it's every day, Wanda. Then it's just the REGULAR.", "You carry those plates like a woman who's been to WAR. With plates."],
	"@Dot": ["\"Nine-tenths of a cent.\" That adds up, Dot. I've added it up. You owe me a BOAT.", "The hot dogs have been turning since last WEEK, Dot. They're not cooking. They're TRAINING.", "\"Gulp 'n' Go.\" That's the wrong order. For BOTH."],
	"@Sheriff Buckley": ["Swamp gas burns BLUE, Sheriff. What I saw was MAUVE.", "Your star's got five points, Sheriff. I've only heard you make TWO.", "I'm not loitering. Loitering's got no AGENDA."],
	"@Ms. Quill": ["The Dewey system's got no number for ME, Ms. Quill. I've checked. I'm between \"occult\" and \"soup\".", "It isn't overdue. It's under INVESTIGATION.", "Dewey spelled his own name D-U-I. He took out the letters he didn't need. That's how it STARTS, Ms. Quill.", "Shh isn't a word, Ms. Quill. It's a LEAK."],
	"@Kiran": ["Gold plated cables, Kiran. It's a DIGITAL signal. It doesn't know it's RICH.", "You don't lose the warranty if you never tell them, Kiran. That's what \"void\" MEANS.", "\"Extended.\" Extended to WHERE, Kiran?"],
	"@Gus": ["Gus, the crop's not \"coming in\". It's been out there the whole TIME.", "Cows can't go down stairs, Gus. So how did it get DOWN from there?", "You've got eight hundred acres, Gus, and you stand on the SAME bit."],
	"@Mrs. Hendershot": ["Binoculars work both ways, Mrs. Hendershot. If you turn them around. Then I'm very SMALL, and I can still see you.", "I'm not \"lurking\". I'm standing, with DEPTH.", "Your curtain moves fourteen times an hour, Mrs. Hendershot. I've got a GRAPH."],
	"@Regular Steve": ["People have TWO elbows, Steve. You've got to pick two.", "You don't \"drink\" a sandwich, Steve. ...You did very well with the crust.", "It's called weather, Steve. It's normal. It isn't AT you."],
	"@Town Mime": ["That isn't how you'd really be stuck in a box. I'll show you. You're too CALM.", "There's no wall there. There's no... Move. There IS a wall there.", "Mimes used to talk. In Rome. Then somebody ASKED them something."],
	"@Tammy": ["\"Teal\" isn't a color, Tammy. It's blue with a SECRET.", "A pretzel's only got three holes, Tammy. Count them. Now ask who's got the FOURTH."],
	"@Walt": ["You've bowled a two ninety nine, Walt. That's not one short. That's one HIDDEN.", "A bowling lane's sixty feet. The oil's on the first forty. The last twenty's just FAITH."],
	"@Ms. Toque": ["You can't toque about it. That isn't a fact. I've just been WAITING."],
	"@Little Brad": ["Santa's real, kid. It's the ELVES you want to look into.", "You're ten, kid. That's one in dog years. That's not how that works. ASK me how that works."],
	"@Agent": ["You're wearing sunglasses at night. That tells me two things. You're government. And you've just walked into a POLE.", "Your earpiece isn't plugged in to anything. Neither's mine. We've got that in COMMON.", "Beige has a hexadecimal number. I know it. I'm going to SAY it.", "You blink every four seconds. The REAL ones do it every five."],
}

static var _rest: Array = [] # the rest of what he was saying
static var _wait := 0.0
static var _kept := -9 # the last frame that a scene had him talking to somebody (Story._keep_on). Then he only says what's in _rest


static func kept() -> void: _kept = Engine.get_process_frames()
static func _keeping() -> bool: return Engine.get_process_frames() - _kept < 3
static var _all := {}
static var _round := {} # what he's said since he last ran out


static func box() -> Dictionary: return Extras.box("explain")


static func said() -> Dictionary:
	if not box().get("said") is Dictionary: box()["said"] = {}
	return box()["said"]


static func num(line: Variant) -> String:
	return "%x" % (hash(line if line is String else line[0]) & 0xffffffff)


## Every file's lines, put together: subject -> lines.
static func all() -> Dictionary:
	if _all.is_empty():
		for f: GDScript in Extras.files():
			var d: Dictionary = f.get_script_constant_map().get("EXPLAINS", {})
			for k: String in d: _all[k] = (_all.get(k, []) as Array) + (d[k] as Array)
			for q: Variant in f.get_script_constant_map().get("FACTS", []): # the short way: a line, or [who or where, a line]
				var k: String = q[0] if q is Array else "any"
				_all[k] = (_all.get(k, []) as Array) + [q[1] if q is Array else q]
	return _all


static func total() -> int:
	return all().values().reduce(func(n: int, l: Array) -> int: return n + l.size(), 0)


## What there is to say about right here, right now.
static func subjects(g: Game, to: Person) -> Array:
	var l: Array = []
	if to:
		if to.who == "Agent" or g.guards.any(func(q: Variant) -> bool: return q.p == to): l.append("@Agent")
		l.append("@" + to.who)
	else: l.append("alone")
	l.append(g.place.key)
	if g.hour >= 21.0 or g.hour < 5.0: l.append("night")
	elif g.hour < 10.0: l.append("morning")
	if g.weather and g.weather.kind in ["rain", "storm"]: l.append("rain")
	elif g.weather and g.weather.kind == "fog": l.append("fog")
	return l.filter(func(k: String) -> bool: return all().has(k))


static func pick(g: Game, to: Person) -> Variant:
	var fresh := func(k: String) -> Array: return (all()[k] as Array).filter(func(q: Variant) -> bool: return not _round.has(num(q)))
	# somebody he's got something to say to comes first, then the place and the hour, and then everything else
	var near: Array = []
	for k in subjects(g, to):
		var l: Array = fresh.call(k)
		if k.begins_with("@") and not l.is_empty() and randf() < 0.7: return l.pick_random()
		near += l
	if not near.is_empty() and randf() < 0.45: return near.pick_random()
	var any: Array = fresh.call("any")
	if any.is_empty():
		_round.clear()
		any = all()["any"]
	# what he's never said at all goes before what he said in another sitting
	var new_ := any.filter(func(q: Variant) -> bool: return not said().has(num(q)))
	return (new_ if not new_.is_empty() else any).pick_random()


## While he's holding the button. `first` is the moment he presses it.
static func go(g: Game, to: Person, dt: float, first: bool) -> void:
	_wait -= dt
	if _wait > 0.0 and (not first or _keeping()): return # in short goes, it all adds up
	if _rest.is_empty() and _keeping(): return
	var line: String
	if not _rest.is_empty(): line = _rest.pop_front()
	else:
		var q: Variant = pick(g, to)
		var n := num(q)
		var new_ := not said().has(n)
		said()[n] = int(said().get(n, 0)) + 1
		_round[n] = true
		if q is Array:
			_rest = (q as Array).duplicate()
			line = _rest.pop_front()
		else: line = q
		var many := said().size()
		if new_ and many % TELL == 0 and many <= total():
			Traits.learn("explain", 2.0)
			g.ui.toast("Things explained: %d of %d" % [many, total()], "Nobody asked. That's what makes it a GIFT.", Color("ffd86a"))
	_wait = 1.5 + line.length() * 0.05
	g.bark(line)


static func medal(id: String) -> bool:
	return said().size() >= 300 if id == "ex_most" else id == "ex_hundred" and said().size() >= 100


static func left() -> Array:
	return [["Things explained", mini(said().size(), total()), total(), "Hold %s, and he keeps going. Try different people, and different places." % Controls.key("lecture"), "Hold %s near somebody. Or near nobody." % Controls.key("lecture")]]


static func robot(g: Game) -> void:
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var seen := {}
	for k: String in all():
		if k != "any" and not k.begins_with("@") and k not in ["night", "morning", "rain", "fog", "alone"] and g.get_place(k).spots.is_empty(): push_error("ROBOT FAILED lines for a place that isn't there: " + k)
		for q: Variant in all()[k]:
			if seen.has(num(q)): push_error("ROBOT FAILED said twice: %s" % [q])
			seen[num(q)] = true
			for t: String in (q if q is Array else [q]): if t.length() > 175: push_error("ROBOT FAILED too long to read: " + t)
	var was := ""
	for i in total() * 3:
		_wait = 0.0
		var before := said().size() + _rest.size()
		go(g, null, 0.0, true)
		if _rest.is_empty() and said().size() == before and was == "": was = "at %d" % i
	print("EXPLAIN ", total(), " lines, ", said().size(), " of them said by himself on the porch, first repeat ", was)
	if said().size() < (all()["any"] as Array).size(): push_error("ROBOT FAILED there's something he never gets to say")
	if not medal("ex_hundred"): push_error("ROBOT FAILED a hundred things isn't a hundred things")

