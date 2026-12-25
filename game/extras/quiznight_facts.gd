class_name QuizFacts
## What's on the cards at quiz night (quiznight.gd). Only things that are settled: if it's argued about, it isn't in here.
## A card that's been out goes to the bottom of the pile (QuizNight.deal), so he sees all of them before he sees one twice.

## True, Or Norb? What it says, and whether it's true. The rest are things he's said.
const NORB := [
	["An octopus has three hearts.", true], ["A banana is a berry. A strawberry isn't.", true], ["A day on Venus is longer than a year on Venus.", true],
	["Scotland's national animal is the unicorn.", true], ["A wombat's droppings are shaped like cubes.", true], ["Cleopatra lived nearer in time to the Moon landing than to the Great Pyramid.", true],
	["Oxford University is older than the Aztec Empire.", true], ["There were sharks before there were trees.", true], ["Butterflies taste things with their feet.", true],
	["A group of flamingos is called a flamboyance.", true], ["Hawaiian pizza was invented in Canada.", true], ["The dot on top of an \"i\" is called a tittle.", true],
	["Australia is wider than the Moon.", true], ["The Eiffel Tower gets taller in the summer.", true], ["Nintendo started out making playing cards.", true],
	["The fax machine was patented before the telephone.", true], ["There are more trees on Earth than stars in our galaxy.", true], ["An ostrich's eye is bigger than its brain.", true],
	["The shortest war in history lasted less than an hour.", true], ["Lightning is hotter than the surface of the Sun.", true], ["Venus spins the opposite way to the Earth.", true],
	["Russia has eleven time zones.", true], ["Bubble wrap was first meant to be wallpaper.", true], ["Ketchup used to be sold as a medicine.", true],
	["Koalas have fingerprints.", true], ["Polar bears have black skin.", true], ["A peanut isn't a nut.", true],
	["Abraham Lincoln is in the National Wrestling Hall of Fame.", true], ["A snail can have thousands of teeth.", true], ["The first computer mouse was made of wood.", true],
	["Some turtles can breathe through their bottoms.", true], ["There's a town in Norway called Hell. It freezes over.", true], ["Ohio has the only state flag that isn't a rectangle.", true],
	["Saturn is so light, for its size, that it would float in water.", true], ["Sea otters hold hands so they don't drift apart.", true],
	["A goldfish forgets everything after three seconds.", false], ["Bats are blind. It's why they're so rude.", false], ["Lightning never strikes the same place twice.", false],
	["You can see the Great Wall of China from the Moon.", false], ["We only use ten percent of our brains.", false], ["Bulls hate the color red.", false],
	["An ostrich buries its head in the sand when it's scared.", false], ["Vikings had horns on their helmets.", false], ["Cracking your knuckles gives you arthritis.", false],
	["If you shave, it grows back thicker. That's why I DON'T.", false], ["Gum stays in your stomach for seven years.", false], ["Dogs only see in black and white.", false],
	["A camel keeps water in its hump.", false], ["Bananas grow on trees.", false], ["A duck's quack doesn't echo. Nobody knows WHY.", false],
	["A penny off a skyscraper would go right through a man.", false], ["Einstein failed math at school. Like SOMEBODY else.", false], ["Your fingernails keep growing after you're dead.", false],
	["The far side of the Moon never gets any sun.", false], ["Lemmings jump off cliffs on purpose. It's a CULT.", false], ["Science says a bumblebee can't fly.", false],
	["A cloud doesn't weigh anything.", false], ["The fedora was invented by a man called Fred Dora.", false], ["Crop circles are done by deer, with a grudge.", false],
	["All birds go home to the one big nest.", false], ["Deja vu is when they've changed the channel.", false], ["The Moon's only there at night.", false],
	["Wednesdays used to be longer.", false], ["The Sun goes around the Earth. I've WATCHED it.", false], ["Ohio has its own moon. They don't talk about it.", false],
	["Dinosaurs died out because of dairy.", false], ["Thunder is two clouds having it out.", false], ["Quicksand pulls you all the way under.", false],
	["Humans and dinosaurs lived at the same time. I've seen the CARTOON.", false], ["Toilets flush the other way in Australia. All of them.", false]]

## Nearest Wins: what he's asked, the answer, the ends of the scale, and how far one press goes.
const NEAR := [
	["How many bones are there in a grown man?", 206, 100, 400, 2], ["How many keys are there on a piano?", 88, 40, 140, 1], ["What year did the Eiffel Tower open?", 1889, 1780, 1980, 1],
	["What year did the Titanic sink?", 1912, 1850, 1980, 1], ["What year did somebody first walk on the Moon?", 1969, 1930, 2000, 1], ["How high is Mount Everest, to the nearest thousand feet?", 29000, 10000, 60000, 500],
	["How many squares are there on a chess board?", 64, 16, 144, 1], ["How long is a marathon, to the nearest mile?", 26, 5, 60, 1], ["How many teeth should a grown man have?", 32, 12, 60, 1],
	["How many days does Mercury take to go around the Sun?", 88, 10, 400, 2], ["How many countries are there in Africa?", 54, 20, 90, 1], ["How many hours are there in a week?", 168, 100, 260, 2],
	["What year was the telephone patented?", 1876, 1780, 1960, 1], ["How many spots are there on a pair of dice?", 42, 20, 80, 1], ["How fast is sound, near enough, in miles an hour?", 767, 200, 1600, 10],
	["How tall is the Statue of Liberty, with what it stands on, in feet?", 305, 100, 900, 5], ["What year did the Berlin Wall come down?", 1989, 1950, 2010, 1], ["How many months is an elephant pregnant?", 22, 4, 40, 1],
	["How hot is boiling water, in Fahrenheit?", 212, 100, 400, 2], ["How many stripes are there on the American flag?", 13, 4, 40, 1], ["How many minutes does sunlight take to get here?", 8, 1, 40, 1],
	["How many letters are there in the Greek alphabet?", 24, 12, 44, 1], ["What year was Shakespeare born?", 1564, 1400, 1750, 2], ["How many years did the Hundred Years' War go on for?", 116, 60, 160, 1],
	["How much of the Earth's covered in water? In percent.", 71, 20, 100, 1], ["How many dominoes are there in a box?", 28, 10, 70, 1], ["How many bones are there in a giraffe's neck?", 7, 1, 40, 1],
	["How many states have a name with four letters?", 3, 0, 20, 1], ["What year was the first e-mail sent?", 1971, 1930, 2005, 1], ["How many legs has a lobster got? With the claws.", 10, 2, 30, 1],
	["How many cards are there in a deck, without the jokers?", 52, 20, 100, 1], ["How many years are there in four score and seven?", 87, 20, 140, 1], ["How many wives did Henry the Eighth have?", 6, 1, 20, 1],
	["How long can a blue whale get, near enough, in feet?", 100, 20, 300, 2], ["How many strings are there on a harp? A big one.", 47, 6, 100, 1]]

## Put Them In Order: how, and four things in the right one.
const ORDER := [
	["Oldest first", ["The Great Pyramid", "The Colosseum", "The Eiffel Tower", "The Sydney Opera House"]], ["Smallest first", ["Mercury", "Mars", "Earth", "Jupiter"]], ["Nearest the Sun first", ["Venus", "Earth", "Saturn", "Neptune"]],
	["Lightest first", ["A mouse", "A house cat", "A lion", "An elephant"]], ["Fewest legs first", ["A snake", "An ostrich", "A cow", "A spider"]], ["Invented first", ["The wheel", "The printing press", "The steam engine", "The light bulb"]],
	["Shortest first", ["An hour", "A day", "A fortnight", "A month"]], ["Slowest first", ["A snail", "A tortoise", "A horse", "A cheetah"]], ["Lowest first", ["Mount Fuji", "Kilimanjaro", "K2", "Mount Everest"]],
	["Smallest first", ["Vatican City", "Monaco", "Luxembourg", "France"]], ["Smallest first", ["Rhode Island", "Ohio", "Texas", "Alaska"]], ["Who was president first", ["George Washington", "Abraham Lincoln", "Franklin Roosevelt", "John F. Kennedy"]],
	["Fewest strings first", ["A violin", "A guitar", "A harp", "A piano"]], ["Shortest first", ["An inch", "A foot", "A yard", "A mile"]], ["Invented first", ["The telephone", "The airplane", "The television", "The microwave"]],
	["Coldest first", ["Melting ice", "A healthy person", "Boiling water", "A pizza oven"]], ["Which film came first", ["The Wizard of Oz", "Star Wars", "Jurassic Park", "Titanic"]], ["Fewest on the team first", ["Tennis singles", "Basketball", "Baseball", "Soccer"]],
	["Smallest first", ["An atom", "A virus", "A grain of sand", "A marble"]], ["Who was on the throne first", ["Henry the Eighth", "Elizabeth the First", "Victoria", "Elizabeth the Second"]], ["Which came first", ["The Stone Age", "The Bronze Age", "The Iron Age", "The Space Age"]],
	["Nearest the floor first", ["Ankle", "Knee", "Elbow", "Shoulder"]], ["Fewest first", ["A pair", "A dozen", "A score", "A gross"]], ["Fewest sides first", ["A triangle", "A pentagon", "A hexagon", "An octagon"]],
	["Who was around first", ["The Stegosaurus", "The Tyrannosaurus", "Cleopatra", "Mozart"]], ["Alphabetical, on the police radio", ["Bravo", "Foxtrot", "Tango", "Zulu"]], ["Lightest first", ["A feather", "An egg", "A brick", "A piano"]]]

## Odd One Out: the odd one, the other three, and why.
const ODD := [
	["Robin", "Penguin", "Ostrich", "Emu", "It can FLY. The rest gave up."], ["Shark", "Dolphin", "Whale", "Seal", "It's a fish. The rest are us, but WET."], ["Spider", "Ant", "Bee", "Beetle", "It isn't an insect. Eight legs. SHOWING OFF."],
	["Trumpet", "Violin", "Cello", "Harp", "No strings. That's what they WANT you to think."], ["Pluto", "Mars", "Venus", "Neptune", "They took it off the list. They KNOW what they did."], ["Sydney", "Canberra", "Paris", "Cairo", "It isn't the capital. It just acts like it."],
	["Carrot", "Apple", "Pear", "Plum", "It's a vegetable. I can tell. I can always TELL."], ["Trilby", "Loafer", "Brogue", "Clog", "It's a HAT. It's the only one here that matters."], ["Nine", "Two", "Three", "Five", "It isn't a prime number. It's got threes in."],
	["Everest", "Nile", "Amazon", "Danube", "It's a mountain. They're rivers."], ["Brass", "Gold", "Iron", "Tin", "It's a MIXTURE. It isn't an element."], ["Bat", "Owl", "Eagle", "Wren", "It isn't a bird. It never SAID it was."],
	["Picasso", "Mozart", "Bach", "Beethoven", "He's the painter."], ["Cheddar", "Penne", "Rigatoni", "Fusilli", "It goes on TOP."], ["Kidney", "Femur", "Tibia", "Skull", "It isn't a bone. It's a BEAN."],
	["Circle", "Square", "Triangle", "Hexagon", "It doesn't have any corners. I don't TRUST it."], ["Frog", "Lizard", "Snake", "Crocodile", "It isn't a reptile. It's an amphibian. It's DAMP."], ["Dracula", "Hamlet", "Macbeth", "Othello", "Shakespeare didn't write that one. That one's REAL."],
	["Golf", "Tennis", "Squash", "Badminton", "There's no racket. There's a CART."], ["Tulip", "Oak", "Elm", "Birch", "It isn't a tree. It's trying."], ["Waltz", "Haiku", "Sonnet", "Limerick", "It's a dance. The rest are poems."],
	["Brazil", "Spain", "Italy", "Greece", "It isn't in Europe."], ["Jack", "Bishop", "Rook", "Knight", "He's off a playing card. He's WANDERED IN."], ["Denim", "Stilton", "Brie", "Gouda", "It's not a cheese. I've CHECKED."],
	["Banana", "Level", "Radar", "Kayak", "The rest are the same backwards. A banana's an ANANAB."], ["Mercury", "Io", "Europa", "Titan", "It's a planet. The rest are moons."], ["Penguin", "Polar bear", "Walrus", "Reindeer", "Wrong end of the planet. NO penguins at the north."],
	["Almond", "Basil", "Thyme", "Oregano", "It isn't a herb."], ["Saxophone", "Drum", "Cymbal", "Triangle", "You blow it. You don't HIT it. You shouldn't."]]

## General Knowledge: what it's about, what he's asked, the right answer, and three wrong ones.
const KNOW := [
	["space", "Which is the biggest planet?", "Jupiter", "Saturn", "Earth", "Neptune"], ["space", "Which star is nearest to the Earth?", "The Sun", "The North Star", "Sirius", "Alpha Centauri"], ["space", "What was the first animal to orbit the Earth?", "A dog", "A monkey", "A mouse", "A cat"],
	["space", "What does a light year measure?", "Distance", "Time", "Brightness", "Weight"], ["space", "Which planet's called the Red Planet?", "Mars", "Venus", "Mercury", "Saturn"], ["space", "Which planet's tipped over on its side?", "Uranus", "Mars", "Jupiter", "Earth"],
	["space", "Which planet has the shortest year?", "Mercury", "Venus", "Mars", "Pluto"], ["space", "What's the galaxy we live in called?", "The Milky Way", "Andromeda", "The Big Dipper", "Orion"],
	["animals", "Which mammal lays eggs?", "The platypus", "The otter", "The sloth", "The bat"], ["animals", "What's a baby kangaroo called?", "A joey", "A kit", "A pup", "A cub"], ["animals", "What do you call a lot of crows?", "A murder", "A gang", "A parliament", "A pride"],
	["animals", "Which bird can fly backwards?", "The hummingbird", "The crow", "The swan", "The kiwi"], ["animals", "What do pandas eat, nearly all the time?", "Bamboo", "Fish", "Honey", "Eucalyptus"], ["animals", "Which continent doesn't have any ants?", "Antarctica", "Europe", "Australia", "Africa"],
	["animals", "How many arms has a squid got, not counting the tentacles?", "Eight", "Six", "Ten", "Four"], ["animals", "What's the fastest animal on land?", "The cheetah", "The lion", "The horse", "The ostrich"],
	["food", "What's hummus made of?", "Chickpeas", "Lentils", "Potatoes", "Beans"], ["food", "What's tofu made from?", "Soybeans", "Milk", "Rice", "Eggs"], ["food", "Which spice comes out of a crocus?", "Saffron", "Turmeric", "Paprika", "Cumin"],
	["food", "What was a prune, before?", "A plum", "A grape", "A fig", "A date"], ["food", "Which nut's in marzipan?", "The almond", "The walnut", "The pecan", "The cashew"], ["food", "Which pasta's name means \"little worms\"?", "Vermicelli", "Linguine", "Penne", "Ravioli"],
	["food", "What gives gin its taste?", "Juniper berries", "Pine cones", "Cucumbers", "Licorice"], ["food", "What's sauerkraut?", "Cabbage", "Turnip", "Onion", "Radish"],
	["history", "Who was the second president?", "John Adams", "Thomas Jefferson", "Benjamin Franklin", "James Madison"], ["history", "Which volcano buried Pompeii?", "Vesuvius", "Etna", "Krakatoa", "Fuji"], ["history", "Who painted the ceiling of the Sistine Chapel?", "Michelangelo", "Leonardo", "Raphael", "Rembrandt"],
	["history", "Who built Machu Picchu?", "The Inca", "The Aztecs", "The Maya", "The Romans"], ["history", "Who first flew alone across the Atlantic, without stopping?", "Charles Lindbergh", "Orville Wright", "Howard Hughes", "Louis Bleriot"], ["history", "Where was paper invented?", "China", "Egypt", "Greece", "Rome"],
	["history", "What did the Trojans find outside?", "A wooden horse", "A golden bull", "A big ship", "A pie"], ["history", "Which explorer has two continents named after him?", "Amerigo Vespucci", "Christopher Columbus", "Marco Polo", "Ferdinand Magellan"],
	["words", "What does a bibliophile love?", "Books", "Bibles", "Bells", "Bikes"], ["words", "Which language did \"robot\" come from?", "Czech", "Japanese", "Latin", "German"], ["words", "What's a word that's the same backwards?", "A palindrome", "A synonym", "An anagram", "An acronym"],
	["words", "Who wrote Frankenstein?", "Mary Shelley", "Bram Stoker", "Jane Austen", "Edgar Allan Poe"], ["words", "In the book, who's Frankenstein?", "The scientist", "The monster", "The castle", "The butler"], ["words", "Which street did Sherlock Holmes live on?", "Baker Street", "Downing Street", "Fleet Street", "Elm Street"],
	["words", "What's somebody with arachnophobia afraid of?", "Spiders", "Snakes", "Heights", "The dark"], ["words", "What do you call a word for a sound, like \"buzz\"?", "Onomatopoeia", "Alliteration", "A metaphor", "A pun"],
	["places", "What's the capital of Australia?", "Canberra", "Sydney", "Melbourne", "Perth"], ["places", "What's the capital of Canada?", "Ottawa", "Toronto", "Montreal", "Vancouver"], ["places", "Which country has the longest coastline?", "Canada", "Australia", "Chile", "Norway"],
	["places", "Which is the biggest ocean?", "The Pacific", "The Atlantic", "The Indian", "The Arctic"], ["places", "Which country's shaped like a boot?", "Italy", "Greece", "Portugal", "Chile"], ["places", "Which country's Timbuktu in?", "Mali", "Egypt", "Nepal", "Peru"],
	["places", "Which river goes through London?", "The Thames", "The Seine", "The Danube", "The Rhine"], ["places", "Which country are the pyramids of Giza in?", "Egypt", "Mexico", "Sudan", "Greece"],
	["shows", "What kind of fish is Nemo?", "A clownfish", "A goldfish", "A guppy", "An angelfish"], ["shows", "What's the dog called in The Wizard of Oz?", "Toto", "Lassie", "Rover", "Benji"], ["shows", "Who was the drummer in the Beatles?", "Ringo", "Paul", "John", "George"],
	["shows", "Who directed E.T.?", "Steven Spielberg", "George Lucas", "Ridley Scott", "James Cameron"], ["shows", "How many strings has a violin got?", "Four", "Five", "Six", "Eight"], ["shows", "Where does Superman work?", "A newspaper", "A bank", "A police station", "A school"],
	["shows", "How many dwarfs did Snow White live with?", "Seven", "Six", "Eight", "Twelve"], ["shows", "What does a conductor hold?", "A baton", "A bow", "A reed", "A grudge"],
	["things", "What does a barometer measure?", "Air pressure", "Height", "Heat", "How far it is"], ["things", "What's most of the air made of?", "Nitrogen", "Oxygen", "Carbon dioxide", "Helium"], ["things", "Which metal's a liquid, just sitting there?", "Mercury", "Lead", "Silver", "Tin"],
	["things", "How many sides has a stop sign got?", "Eight", "Six", "Seven", "Five"], ["things", "What's a diamond made of?", "Carbon", "Glass", "Quartz", "Salt"], ["things", "What makes bread go up?", "Yeast", "Salt", "Flour", "Optimism"],
	["things", "What does a sundial need?", "The Sun", "Batteries", "Winding up", "Water"], ["things", "What does a Geiger counter count?", "Radiation", "Money", "Steps", "Earthquakes"]]

## The Last Question. They're meant to be hard. The same as KNOW.
const LAST := [
	["space", "What's the biggest volcano in the solar system called?", "Olympus Mons", "Mauna Loa", "Tycho", "Pavonis Prime"], ["animals", "What color is a hippo's sweat?", "Red", "Blue", "White", "Green"], ["food", "What's the most expensive spice in the world, by weight?", "Saffron", "Vanilla", "Cardamom", "Cinnamon"],
	["history", "What was the first country to give women the vote?", "New Zealand", "The United States", "France", "Switzerland"], ["words", "What's the plastic bit on the end of a shoelace called?", "An aglet", "A ferrule", "A tassel", "A grommet"], ["places", "Which is the only country that borders Portugal?", "Spain", "France", "Morocco", "Andorra"],
	["shows", "What was the first full length computer animated film?", "Toy Story", "Shrek", "A Bug's Life", "Tron"], ["things", "What's the only letter that isn't in the name of any state?", "Q", "X", "Z", "J"], ["animals", "Which bird lays the biggest egg?", "The ostrich", "The emu", "The albatross", "The swan"],
	["space", "How many people have walked on the Moon?", "Twelve", "Two", "Six", "Twenty four"], ["history", "What was Istanbul, before that?", "Constantinople", "Carthage", "Babylon", "Troy"], ["words", "What do you call the hash sign, if you want to show off?", "An octothorpe", "An ampersand", "A pilcrow", "A hexagram"],
	["food", "What's the main thing in a black pudding?", "Blood", "Chocolate", "Prunes", "Molasses"], ["places", "What's the smallest state?", "Rhode Island", "Delaware", "Connecticut", "Hawaii"], ["things", "What's the lightest element?", "Hydrogen", "Helium", "Lithium", "Oxygen"],
	["shows", "How many notes are there in an octave, counting both ends?", "Eight", "Seven", "Twelve", "Ten"], ["words", "Which shape's a doughnut, to a mathematician?", "A torus", "A helix", "A sphere", "A prism"], ["history", "How many years was Rip Van Winkle asleep?", "Twenty", "A hundred", "Seven", "Forty"]]
