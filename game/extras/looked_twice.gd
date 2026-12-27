class_name LookedTwice
extends RefCounted
## What he says when he looks at the same thing again. Before this, everything had one line, for good. The first look's always the one that's
## written with the thing itself, and it comes around again after these, so nothing anybody needs to read gets lost.

## The first twenty letters of the line it's always had: what he says the next time, and the time after. A thing that says something else for
## now (a case, somebody who's come home) says only that.
const AGAIN := {
	"Commander Biscuits. ": ["He leaned into it. He'll deny that.", "I got the good spot, behind the ear. His leg saluted.", "That's enough, apparently. He's got a two pet limit, and he keeps count.", "He's purring. It's a low hum, about 25 hertz. I've written down what it says. It says \"more\"."],
	"The Commander's offi": ["He's dug a trench. He knows something's coming.", "It's been raked. I didn't rake it."],
	"Mom's Burdick. There": ["It's 215 now. She went to get stamps.", "There's a hat in the back window that isn't mine. It's crocheted. It's for the tissues."],
	"My array. Mom calls ": ["I moved it one inch to the left. That's a whole different galaxy.", "There's a sparrow in it. She's getting better reception than I am."],
	"There's one duck in ": ["He's turned around. He'd like to see who's asking.", "I made a wave. He rode it. He's done this before."],
	"It's still warm. The": ["There's one stripe. It's right down the middle. It's a runway.", "It's out of gas. So it's been somewhere."],
	"Six shirts. All the ": ["I counted again. Seven. One of them's a pillowcase, trying to blend in.", "The third one's got its arm around the fourth one. That's just the wind. That's nice, though."],
	"Somebody's camping. ": ["The zipper's stuck halfway. So whoever's in there has made up their mind.", "There's a map of the yard, with \"BATHROOM\" on it. It's an arrow to the house."],
	"There's a flashlight": ["The sandwich is gone. Good for them.", "Somebody's making a rabbit on the wall. With their hands. It's a very good rabbit."],
	"Six little gates, an": ["I went through all six. Nobody asked for my ticket.", "The red ball's in the flowerbed. It's been there a while. It's got a friend. It's a snail."],
	"There's a scorecard.": ["There's a second page. \"GRANDMA 52.\" They've stopped writing \"EVERYBODY ELSE\".", "The blue mallet's got tape on the handle, and a notch for every win. That'll be hers."],
	"One hole. With a win": ["I kicked a pebble at it. It went around the back and came out the front. That's a birdie.", "The windmill's stopped. There's a ball stuck in it. That's how you get a power cut."],
	"\"PAR 9.\" It's six fe": ["I walked it. It's six feet. I took nine steps, to be polite.", "There's a sand trap. It's a pie dish. It's working."],
	"Four stumps, and one": ["There's a stick with a name burned into it. \"DAD'S STICK.\" There's a rule on it, too. \"NO.\"", "I sat on the one with the cushion. I got up again. You could FEEL it wasn't mine."],
	"There's a marshmallo": ["It's still there. We're both being very strong about it.", "An ant's found it. I'm glad it's going to somebody who'll appreciate it."],
	"It goes out, and it ": ["It's on time. It's got one stop, and it's NEVER late. The bus should come and see this.", "There's a tunnel. It goes in, and I hold my breath. ...There it is."],
	"It's got a station. ": ["He's got a suitcase. It's a tooth. Somebody's painted a tooth to look like a suitcase.", "A lady's turned up. She's glued too. They're facing each other. I'm very happy for them."],
	"That's a big one. It": ["I knocked. You're supposed to knock. It sounded like it was thinking.", "It's wearing a sock on its stem. It's a cold patch, just there."],
	"There's a chart on a": ["Day 91. He's up a pound. He's the only one on this street who's pleased about it.", "Somebody's been reading to him. There's a bookmark in the vine."],
	"\"BY REQUEST.\" It doe": ["There's a stool, and a pair of earmuffs. The earmuffs are for the hedge.", "I hit the small one. It said \"tish\". A window shut. That's what they call a duet."],
	"I hit it. Once. ...E": ["I didn't hit it. I only looked at it. A curtain moved anyway.", "There's a practice pad in the mailbox. There's nine of them. They're all gifts."],
	"It's upside down. So": ["I knocked on it. Something knocked back. It was a very small knock. It was a frog, with a point to make.", "There's one paddle. So it only goes in circles. So it always gets home."],
	"It's called \"DRY RUN": ["There's a life jacket folded on top. It's ironed.", "It's seen more rain than river. It must think that's how you do it."],
	"It's all chalk and t": ["The bus has pulled ahead. It's making stops, and it's STILL winning.", "One of them's in the drain. There's a tiny flag at half mast."],
	"There's a pit stop. ": ["He's changed all four tires. The car's a block of cheese. He didn't ask questions.", "There's a crowd. They're bottle caps. They've all come from different drinks, and they get along."],
	"Somebody's cut a hed": ["It's got a bird in it. That makes it a hat with a feather. That's a dress hat.", "I stood under it. It was a bit big. I'll grow into it."],
	"It needs a trim. Alo": ["Three leaves fell off. That's about right for a man of its age.", "I straightened mine. It straightened nothing. It didn't need to."],
	"\"PLEASE KNOCK.\" On a": ["One came out to see what I wanted. I said I was only looking. She went back in and TOLD them.", "It's a hum in the key of A. They've been holding it all day. Nobody's taken a breath."],
	"Sixty thousand of th": ["One landed on my sleeve. She was off duty. We had a minute.", "They do a dance to say where the flowers are. I did one back. I think I've sent them to the bank."],
	"Somebody's turned th": ["\"BEEP,\" I said. It's only manners.", "There's a hatch in the back. There's a cookie in it, and a note. \"FUEL.\""],
	"\"BEWARE OF THE\". Tha": ["There's a bowl. It says \"THE\" on it.", "I'm still being wary. I just don't know what of."],
	"They're all facing t": ["They've shuffled up. There's a gap at the end. It's about my size.", "I looked through the hole. There's a gnome on the other side, looking back."],
	"It's half a birdhous": ["The bird's unpacked. He's hung a leaf up. He's decided to live with it.", "It's open plan. That's what they're calling it now."],
	"The Throne. The duct": ["It goes up and down. I keep it at down. I've got nothing to prove.", "It spins. I only do it when nobody's here. ...Nobody's here. Whee."],
	"Fourteen figures. Mi": ["The one on the end's leaning. I can't fix him without opening the box. It's been six years.", "They've each got a window, a stand, and a list of their powers on the back. I'd like a box."],
	"Eleven cans of Mount": ["I looked again. It's all the same. It was just nice to see everybody.", "The light goes off when I shut it. I've only got its WORD for that."],
	"\"They're out there.\"": ["One corner's come loose. It's waving at me. I waved back, to be safe.", "I bought it at the mall. So it was THEM who sold it to me. That's confidence."],
	"It's a twin. For my ": ["I sleep on the left. The right's for if anybody comes with news.", "There's a dip in it. It's the best portrait anybody's ever done of me."],
	"The Tip Line. Open t": ["It hasn't rung. I picked it up to check. Then I hung up FAST, in case somebody was trying to get through.", "It used to be beige. I painted it. Nobody ever told a beige phone anything."],
	"Load bearing pizza b": ["From over here it's a skyline. That one's the bank.", "I've got them in order of how sorry I was when they were finished."],
	"The floor drobe. It'": ["There's a shirt in there that I've never met.", "I know where everything is. It's there."],
	"Lifetime total: 0.4 ": ["It goes up to ten. I've seen it written.", "It's got a cup holder. That's when I knew they understood me."],
	"First issues, all of": ["You turn the page from the TOP corner. With a clean hand. You don't lick anything. We're not at the library.", "A man offered me forty dollars for all of them. I kept his number. I like to look at it and be angry."],
	"It walks across the ": ["There's a sock in the window, going around. He's having the time of his life.", "It got as far as the stairs once. I didn't have the heart to say anything."],
	"Dad's old workbench.": ["Everything's got an outline drawn around it. There's one outline with nothing in it. That's the iron.", "I dust it. I don't move anything. I just dust AROUND it."],
	"It hums in B flat. I": ["I hummed back. We did a whole verse.", "It's warm, it's always in, and it's never asked me what I'm doing with my life."],
	"A note from Mom: \"NO": ["There's another note under it. \"NEITHER IS THE HAMPER.\"", "It's empty. It's been empty since the note. We're both making a point."],
	"It's so stuffy, it's": ["Hello, Roland. ...He's thinking about it.", "I let him out once. He was back before I'd shut the door."],
	"Me, age nine, in a c": ["There's a thumb in the corner. That's Dad's. It's a good one of him.", "I remember that day. I'd just found out about Saturn."],
	"Plastic cover still ": ["I sat on it. It crackled. Mom said \"Norbert\", from another room.", "There's a spot on the plastic. So it's working."],
	"Mom's stories. Dr. L": ["Now he's got a twin. The twin's got amnesia as well. They've been introduced four times.", "It's an ad for mattresses. He looked right at me when he said \"tired\"."],
	"Mom's chair. I sat i": ["There's some knitting on it. It's a sweater. I've counted the sleeves twice.", "It's still warm. She's never far away. That's either love or surveillance."],
	"Rotary. The governme": ["I listened to the dial tone. It's two notes, an F and an A. It's been the same song since they put it in.", "The cord reaches all the way to the stove. She can stir, and KNOW things."],
	"Meatloaf, labeled \"N": ["There's another one, behind the milk. \"IF YOU'VE MOVED THE OTHERS.\"", "My drawing's still on the door. It's a saucer. It got a star."],
	"Set to 88:88. It has": ["Mom says it's got to be 88:88 somewhere.", "I've asked Kiran about it. He took his hat off. He doesn't WEAR a hat."],
	"Eleven cups. All min": ["There's one in there that isn't mine. It says \"BARB\". I'm not going to say a word. I'm going to enjoy it.", "I'll do them tomorrow. I've told them. They've heard it before."],
	"Something is simmeri": ["It went \"blup\". I said, \"Excuse me.\"", "I'm not allowed to lift the lid. I'm allowed to STAND here."],
	"She set two places. ": ["One leg's too short. There's a letter from my school folded up under it. It's finally doing some good.", "My place mat's a map of Ohio. I've corrected it."],
	"Hospital corners. Yo": ["There's a book. \"Space, And What To Do With It.\" ...It's about closets.", "There's a flashlight under the pillow. I've got one too. It runs in the family."],
	"The seat's got a cov": ["There's a crocheted lady on the spare roll. She's got a very big skirt. She doesn't know what she's sitting on.", "It's a toilet. Not everything's a clue."],
	"I nod. He nods. Ever": ["We did it again. He's gotten quicker.", "I turned around, fast. He was already facing me."],
	"Two rakes and one sp": ["I knocked. He's in. He's redecorating.", "One of the rakes has moved. I'm not saying it was the spider."],
	"Two mugs and a drain": ["I can see Mrs. Hendershot's very clearly. I can see her seeing ME very clearly.", "I found a new star. I named it. It was a streetlight. It's still got the name."],
	"I went through it on": ["The lid's on backward. It's round, and it's on backward.", "I drew a face on it once. Then I felt bad about the lid."],
	"It's an oil painting": ["He hasn't come around.", "It's signed. \"I. H.\" She put the disappointment in herself."],
	"One pillow. One blan": ["There's a second pair of binoculars. They're for guests.", "The alarm's set for 4:10. That's when the paperboy thinks nobody's looking."],
	"String, photos, arro": ["There's one of me, right in the middle. I'm taking the trash out. It's the nicest photo anybody's ever taken of me.", "Red string's for \"seen\". Blue string's for \"heard\". I'm in purple."],
	"He's facing the sky.": ["He's still at it. He's facing the sky a little more."],
	"This one has a name ": ["Klaus has got a chip out of his ear. He won't say how."],
	"Its little eyes foll": ["It's looking at my sandals. Everybody does."],
	"Ceramic. Or is that ": ["I knocked. It went \"tink\". I said, \"Sorry.\" It went \"tink\" again."],
	"Mrs. Hendershot's sp": ["It stops for a second when it gets to me. Every time.", "I've timed it. There's a gap of four seconds. I've never needed all four."],
	"\"WPUD SKYCAM 1.\" It'": ["I waved. It didn't wave back. I've sent them a letter about manners.", "If anything ever lands on that lawn, they'll have it. They'll only have its feet."],
	"It's full of batteri": ["I read the labels. \"D.\" \"DOUBLE A.\" \"BIRTHDAY.\"", "There's one lemon in there. It's got a wire in it."],
	"It's facing the wall": ["I turned it around for him. He thanked me. Then he turned it back.", "It's on. The wall's enjoying it."],
	"The price tag's on. ": ["I sat on it. He wrote down how.", "There's a tape measure on it, and a note. \"HOLDS HOW MANY HUMANS?\""],
	"Three lamps, in a li": ["One of them's turned its head. It's got a bendy neck. That's what they do.", "I asked if they were on a timer. He said they were on a break."],
	"It's the photo that ": ["There's another one behind it. It's the same photo. \"MY WIFE, LINDA, ON VACATION.\"", "She looks happy. She came with the frame, and she's made the best of it."],
	"He mows the lawn at ": ["It's got its name on the side. \"MOWER.\" He doesn't overthink it.", "There's grass in it. There's some DRIVEWAY in it, too."],
	"Self help. I don't n": ["\"I'm Fine, You're A Suspect.\" ...All right. I'll look at one.", "\"Letting Things Go.\" It's nine months overdue."],
	"Local history. Four ": ["There's a whole chapter on the falls. They're four feet tall. It's a short chapter.", "I'm in the index. \"Plunkett, N.: see Complaints.\""],
	"UFOs. Filed under Fi": ["I moved one to Nonfiction. She'd moved it back before I sat down.", "I've made notes in the margins. Somebody's made notes on my notes. They say \"Shh\"."],
	"Ten cents a page. I'": ["It's warm. Somebody was just here. What did they need TWO of?", "There's one left in the tray. It's half of my chin."],
	"212 files. Every one": ["I read the bicycle one. \"FOUND. DAMP. NO FURTHER QUESTIONS.\"", "There's one at the front with today's date on it, and nothing else. He's getting ahead."],
	"\"WANTED: A MAN.\" The": ["He's given him eyebrows. If I had eyebrows like that, I'd be in movies.", "Somebody's drawn a pipe on him. He looks INNOCENT now."],
	"It's decaf. In a POL": ["I gave it a stir. The spoon's still going around.", "There's a second pot, behind it. It says \"BACKUP\"."],
	"There's a pillow on ": ["There's a bumper sticker. \"MY OTHER CAR'S SLOWER.\"", "There's a box of donuts on the back seat. It's buckled in."],
	"Our founder. He disc": ["I looked where he's looking. It's the bank. Somebody ought to tell the bank.", "He's got one foot over the edge. Forever. He's never going to find out how it ends."],
	"Our mayor. He's neve": ["I told him about the pothole. He took it very well.", "He hasn't blinked. That's leadership."],
	"It's looking at me. ": ["I looked away first. That's one to the pigeon.", "I dropped it a crumb. That isn't surrender. That's a bribe."],
	"Diodes, 12 cents eac": ["There's a drawer marked \"MISC\". I've been asked not to open it on my own.", "I only came to see the capacitors. We don't need to talk."],
	"Blank tapes. Or are ": ["I got to the end of another one. Somebody coughed.", "I've put them in order. That end's the blankest."],
	"My booth. Reserved. ": ["There's a napkin. \"BACK SOON. N.\" I wrote that in June. It's still holding the table.", "From here I can see both doors, the pie, and the pie's reflection."],
	"Every song is \"Achy ": ["I put in a quarter for \"Surprise Me\". It was \"Achy Breaky Orbit\".", "B7's the same song, but she sounds like she's had enough."],
	"All I can eat? They'": ["I ate all I could, once. There was a meeting.", "There's something new under it, in small letters. \"WITHIN REASON.\""],
	"Every drink here is ": ["I stood here with the door open. Dot said I was letting the blue out.", "There's a grape one. It's blue. The grape on the can looks sorry."],
	"Corn Nuggets, Nugget": ["They're out of Corn. There's only the other corns.", "There's a bag at the back with my name on it. \"NO, NORBERT.\""],
	"$1.09. Yesterday it ": ["It hasn't moved. It knows I'm here.", "I watched it for an hour, once. One car came. He bought gum."],
	"Bumper sticker: \"DEB": ["There's a new one. \"HONK IF YOU'RE WRONG.\" I nearly honked.", "The air freshener's shaped like him."],
	"You can get all thre": ["One of those 7s is an L, upside down. She's only got the one box of letters."],
	"I hold the record. I": ["I went forward, and then I went back. Nothing ever gets settled on a swing.", "It's moving. There's a breeze. There's always a BREEZE, isn't there."],
	"\"PUDDING FALLS\". It'": ["There's a heart painted up there. \"D + ?\" I hope he found out.", "It's very quiet, for something that's holding up that much water."],
	"I've never been past": ["I put one foot over. It's the same out there. I thought they'd have CHANGED something.", "The other side says \"COME BACK SOON\". I haven't even left."],
	"The Number 9. It goe": ["There's a timetable. It just says \"YES\".", "I waited here once. I wasn't going anywhere. It was nice to be expected."],
}

static var _times := {} # how often he's looked, since the game was started


static func of(id: String, look: String) -> String:
	var more: Array = AGAIN.get(look.left(20), [])
	if more.is_empty(): return look
	var k := G.place + ":" + id
	var n: int = _times.get(k, 0)
	_times[k] = n + 1
	var i := n % (more.size() + 1)
	return look if i == 0 else more[i - 1]


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: looked_twice, " + t)
	var left := AGAIN.duplicate()
	var said := {}
	for k: String in AGAIN:
		for l: String in AGAIN[k]:
			if l.length() > 150: bad.call("too long: " + l)
			if said.has(l): bad.call("said twice: " + l)
			said[l] = 1
	for where: String in ["basement", "pudding"]:
		if g.place.key != where: await g.go(where, "porch")
		for id: String in g.place.things:
			var look: String = g.place.things[id].get("look", "")
			var more: Array = AGAIN.get(look.left(20), [])
			if more.is_empty(): continue
			left.erase(look.left(20))
			_times.clear()
			var heard := []
			for i in more.size() + 2: heard.append(of(id, look))
			if heard != [look] + more + [look]: bad.call("%s goes %s" % [id, heard])
	if not left.is_empty(): bad.call("nothing says these any more: " + str(left.keys()))
	print("ROBOT looked_twice: %d things, %d more to say" % [AGAIN.size(), said.size()])
