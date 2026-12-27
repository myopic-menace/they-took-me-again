class_name Sides
extends RefCounted
## Side missions around town. They've nothing to do with who runs Pudding Falls, and nothing else ever needs one. One new one
## turns up at a time, and it waits. If he doesn't come across it, there's another, up to three. Most have no arrow: what he knows so far is in the corner and in The Files, in his words.
##
## One mission, one file, sd_<name>.gd, hooked in by having these (all static). Plans and endings: docs/spoilers/sides-SPOILERS.md
##   const SIDE := {"id": "sd_x", "n": 1 (its turn, 2.7 comes between two and three), "title", "lead", "sticker", "truth"}, and "ahead" if it comes as soon as it can, "long" if it goes all over town: he can leave it half done, and it doesn't hold up the others
##   can(p) -> bool            whether everything it needs is on the map. Until then it isn't offered
##   note() -> Dictionary      what to do next: {"hint": words, "at": a thing's id if there's to be an arrow, "place": where}
##   got() -> Array            what he's found out, a line each, for its page
##   door(s, lot) -> bool      optional: he knocked at a house that doesn't open, while this one's on, or once it's over. True if it answered. It can await
##   first(s, id) -> bool      optional: he used something, or talked to somebody ("@Name"), of anybody's. True if this one's dealt with it
##   sketch(atlas)             optional: what he's drawn on his map of town (Atlas.spot says where)
##   a line in START below    optional: where it begins, so that somebody can send him there when he's wandering a long way from home. And one in WORD
##   frame() -> Vector3        optional: while he's following it, his map opens on x, z, this big (0: as usual)
## The mission puts its own things out in people(), by asking Sides.at("sd_x").
## In here it also needs a line in WORD (who goes by says where it is) and one in PASSING (what he says when he is about to walk past it).
##
## Extras.box("sides"): at {id: WAITING, ON or DONE}, next (when another can turn up), and a table for each mission under its id.

const NONE := 0
const WAITING := 1 # it's out there, and he hasn't come across it
const ON := 2
const DONE := 3
const REST := 200.0 # seconds from the end of one to the start of the next
const NEWS := {"sides": {"when": ["camera", 3], "in": "pudding", "say": ["Small things are going on", "Not cases. Just people. When I've picked one up, it's in The Files ({board}), under AROUND TOWN."], "c": "9ad0c8"}}
const MEDALS := {"sd_three": ["Good Neighbor", "I'm not helping. I'm investigating people until they feel better.", "See three things around town through to the end."]}
const FACTS := ["A good deed's the only crime with no motive. So I look into ALL of them.", "Every street's got somebody who takes in everybody's packages. That's not kindness. That's INTELLIGENCE.",
	"In the old days a town had one telephone, and one person who listened in. We've still got the person."]

## What people say in passing once it's over, each of them once. Only for who's in Life.PASSING.
const ECHO := {
	"sd_pair": {"One Peterson": "We nearly entered. We couldn't agree on a leg.", "Lady With A Leash": "I've been tied to somebody for nine years, dear. He's a terrier.", "Paperboy": "COAT WINS DERBY! Read all about it!"},
	"sd_nightlog": {"One Peterson": "She's asked if we can do Fridays.", "Paperboy": "She's given me a pencil. She says I'm up early anyway.", "Man With A Ladder": "I'm in it. \"Up.\" And then, \"Still up.\""},
	"sd_tomorrow": {"One Peterson": "I read that I'd be out walking. So I went out walking.", "Paperboy": "I've got two weeks of papers, and they're all WRONG now!", "Man With A Ladder": "It said I'd be up this by noon. I thought, \"Well, I'd better.\""},
	"sd_bells": {"One Peterson": "Somebody knocked at ours. I thought, \"Who died?\"", "Paperboy": "I KNOCK now! My hand hurts!", "Man With A Ladder": "I've got one of those bells. Nobody's ever rung it. I found out it was off."},
	"sd_last": {"Jogging Man": "Had the last BANANA! Didn't even slow DOWN!", "Paperboy": "Man takes last cookie! Nobody HURT!", "Lady With A Leash": "I took the last biscuit, dear. Duchess won't look at me."},
	"sd_manager": {"Man With A Ladder": "I told Kenny I liked it. He held the door for me for ten minutes. I was already in.", "Lady With A Leash": "I thought it was gravy, dear. Duchess knew."},
	"sd_late": {"Some Kid": "Our substitute gave everybody an A. He said he'd finished his book.", "Lady With A Leash": "The library closed early, dear. The lights were on. I heard somebody say, \"The PIANO TUNER?\""},
	"sd_curb": {"Man With A Ladder": "The trash man was reading at the red light. It went green twice.", "Jogging Man": "Did he ever find the guy by the streetlight? ...Don't TELL me!"},
	"sd_steps": {"Jogging Man": "She kept up with me! With a CLIPBOARD!", "Some Kid": "She got second place. The volcano didn't follow anybody.", "Paperboy": "Hundred percent of the town's being followed! Page two! There's a CHART!"},
	"sd_left": {"One Peterson": "My left slipper drove itself home. It's been inspected.", "The Other Peterson": "Nobody took mine. I'm trying not to read into it."},
	"sd_dish": {"Man With A Ladder": "The dish came to us Monday. I put a meatloaf in it. My first.", "Lady With A Leash": "We had the dish last week, dear. Duchess had the corner piece.", "Jogging Man": "Had seconds! Out of the dish! Running it OFF!"},
	"sd_ducks": {"Some Kid": "I asked my teacher about the ducks. She had to sit down.", "Paperboy": "Six ducks! Page four! Count 'em YOURSELF!"},
	"sd_echo": {"Some Kid": "I shouted a bad word on Butter Street. It said, \"LANGUAGE!\"", "One Peterson": "I shouted at that echo, and HE answered. It was him. He'd been standing behind the sign."},
	"sd_hydrants": {"Lady With A Leash": "Duchess won't go near the hydrants now, dear. She thinks they're art."},
	"sd_knock": {"One Peterson": "Somebody on Biscuit Street's doing percussion. All night.", "The Other Peterson": "I tapped on our wall last night. He tapped back. We're not discussing it."},
	"sd_ticket": {"Jogging Man": "Can't stop! They TICKET you!", "Man With A Ladder": "I got a ticket for my ladder. Under \"make\", it says \"tall\"."},
	"sd_spare": {"Paperboy": "I've got you down for TWO papers. One of them goes to a storage unit."},
	"sd_ladles": {"Paperboy": "There's a chalk spoon on my own PORCH! What did I do?", "One Peterson": "I went to the supper. I sat next to him. By accident."},
	"sd_rungs": {"Paperboy": "The ladder man's on the LIBRARY! He's WAVING!", "Jogging Man": "Saw a man on a roof! He was just STANDING there!", "Lady With A Leash": "He waved to us from up there, dear. Duchess has never been looked down on before."},
	"sd_fork": {"Paperboy": "I threw the paper on Last Street, and a man came out and said it was a C SHARP!", "Lady With A Leash": "Duchess goes on tiptoe past that house, dear. It's only polite."},
	"sd_paper": {"The Other Peterson": "Have I got something on my back?", "Lady With A Leash": "Duchess has stripes, dear. It doesn't come out.", "Jogging Man": "Can't sit down! Don't TRUST it!"},
	"sd_lodge": {"Man With A Ladder": "I've painted that lodge twice. They never let me do the back room. They passed the paint in."},
	"sd_sender": {"Some Kid": "I mailed myself a frog.", "One Peterson": "I'm refusing all my mail now. It's very FREEING."},
	"sd_stand": {"Jogging Man": "Had the lemonade! I can't FEEL my knees!", "Man With A Ladder": "There was only one chair, so I got up the ladder. He says that's standing."},
	"sd_radio": {"Man With A Ladder": "Lorraine had my ladder. She said it was orders. I didn't ask whose.", "Lady With A Leash": "Forty flamingos, dear. Duchess tried to herd them.", "Paperboy": "Man sings Tuesday! Town harmonizes! Page ONE!"},
	"sd_boat": {"Lady With A Leash": "Duchess growled at the dentist's wall, dear. She LIKES walls.", "Man With A Ladder": "I hang all the pictures for City Hall. I never hung THAT one.", "Paperboy": "Lost! One bowl of fruit! Ask at the dentist's!"},
	"sd_four": {"One Peterson": "I dreamed we won it. I had the ball. HE wasn't in it at all.", "Jogging Man": "I'm running it back! The whole FIELD!"},
	"sd_slips": {"One Peterson": "I've been inspected. HE'S still pending.", "Lady With A Leash": "Duchess passed, dear. She's wearing the slip.", "Some Kid": "What did you give the rocket?"},
	"sd_acre": {"Man With A Ladder": "I sat in your shade on Sunday. It's a good coat, that.", "Jogging Man": "I got passed by a HOUSE!", "Paperboy": "I've got thirteen papers for Shady Acres, and they keep MOVING!"},
	"sd_awake": {"Jogging Man": "Best sleep of my LIFE! I don't know what you SAID!", "Lady With A Leash": "You were on the radio, dear. Duchess was out before the fly.", "Paperboy": "Whole town sleeps in! Nobody bought a PAPER!"},
	"sd_misprint": {"Paperboy": "No mistakes today! I read it TWICE! It's awful!"},
	"sd_key": {"Man With A Ladder": "I heard you've got the key to the city. Does it do gutters?"},
	"sd_whoever": {"Lady With A Leash": "Somebody left flowers on our step, dear. \"For whoever.\" We had a vote."},
	"sd_hour": {"Man With A Ladder": "I still owe them a volcano.", "Paperboy": "School bell rings on a SATURDAY! Nobody knows WHY!", "Some Kid": "Were you a bad kid? How bad? THAT bad?"},
	"sd_stood": {"The Other Peterson": "Somebody took my picture. I hope they got the side that ISN'T his."},
	"sd_career": {"Some Kid": "How do you know?", "Paperboy": "My little sister's got a NOTEBOOK now, mister. She's asking about the lunch lady."},
	"sd_inch": {"Man With A Ladder": "I've got a twelve foot ladder. I've never asked it.", "Jogging Man": "Ran a mile! Don't ask me WHOSE!", "Some Kid": "I'm four foot. Don't check."},
	"sd_sample": {"Man With A Ladder": "John Sample never paid me for his gutters. Turns out I'd never DONE them.", "Paperboy": "Extra! Man moves to town! Everybody already KNOWS him!", "Lady With A Leash": "Duchess likes the new man, dear. She says he smells of paper."},
	"sd_tour": {"Man With A Ladder": "I had a whole tour look up at me. The fella told them I was part of the gutter.", "Paperboy": "I sold TWELVE papers to one tour! They wanted the old ones!"},
	"sd_shovel": {"Some Kid": "I had a dollar offered to me. I said no. I still think about it.", "Man With A Ladder": "They did my walk for free. I've checked it twice for a catch."},
	"sd_likeness": {"Lady With A Leash": "Duchess won't walk past the snow Sheriff, dear. She thinks she's done something.", "Paperboy": "Snowman takes statement! Sheriff says it's INADMISSIBLE!"},
	"sd_nine14": {"One Peterson": "I was making a sandwich at 9:14. I had no idea HE was.", "The Other Peterson": "I'd only gotten up for a sandwich.", "Jogging Man": "I run during the commercials! That was ALL of us?"},
	"sd_cord": {"Lady With A Leash": "We had Duchess's blanket on that cord, dear. She's never slept so well.", "Man With A Ladder": "One of those nineteen cords is mine. I'm not asking for it back."},
	"sd_lent": {"Lady With A Leash": "They were both out there sawing, dear. The tree had been GONE for an hour.", "Some Kid": "They let me hold the leaf."},
	"sd_mine": {"Paperboy": "There's a mine in Pudding Falls, and there ISN'T! Page one!", "Man With A Ladder": "My dad was down that mine. Three years. He said the hours were good, and the rocks were always the same."},
	"sd_draw": {"Man With A Ladder": "I finally got to look at the roof of Bea's car. It's a different color.", "Paperboy": "Raffle DRAWN! Forty seven years late! Man wins a canoe, gives it BACK!"},
	"sd_eyes": {"Jogging Man": "They've got a camera on the lunch line now! I was in it TWICE!", "Paperboy": "Nobody breaks into water works! That's what it SAYS! Nobody did it!"},
	"sd_noon": {"Some Kid": "We get nine minutes extra at lunch. Don't TELL anybody. ...Did we?", "Jogging Man": "Passed you in the park! You were made of TIN!", "Lady With A Leash": "There's a little tin man on the sundial, dear. Duchess waits for him to finish."},
	"sd_desk": {"One Peterson": "We weren't together. It was the angle.", "Lady With A Leash": "Duchess has her picture up at home, dear. She doesn't think it's her.", "Paperboy": "Your name's in the paper! Down the SIDE! In tiny letters!"},
	"sd_limit": {"Jogging Man": "Saw a man swear he'd never met his MOTHER! Ran home! Called MINE!", "Man With A Ladder": "I saw you out with a lady. You want to hang on to that one. She carries snacks."},
	"sd_him": {"One Peterson": "I was at your party. By the dip. That was ME, not him.", "The Other Peterson": "If he says he was by the dip, that was me."},
	"sd_apron": {"Lady With A Leash": "They've put the rice back where it goes, dear. Duchess noticed first.", "Jogging Man": "Bought one banana! The boy asked if I'd found everything! I SAID, \"I'M STILL LOOKING!\""},
	"sd_sign": {"Paperboy": "City Hall ANSWERS letters now! Mine just says \"RECEIVED\"!", "Man With A Ladder": "I put in for a permit when I had hair. It came back stamped on Friday."},
	"sd_swarm": {"Paperboy": "Man in white clears lawn! Reporter runs FIRST!", "Lady With A Leash": "Duchess ate a bee once, dear. She was very quiet about it.", "Some Kid": "Do you still have the hat? Can I wear the hat?"},
	"sd_guard": {"Man With A Ladder": "I went by the box factory last night. I got saluted. Twice.", "Jogging Man": "I ran past the factory! A lady stopped traffic for me! There WASN'T any!"},
	"sd_hole": {"Lady With A Leash": "They've filled in that hole, dear. Duchess had plans for it.", "Jogging Man": "I've gone around that hole for six years! Now my route's too SHORT!", "One Peterson": "I'm washing my own shirts again. HE still smells of the sink."},
	"sd_guest": {"Paperboy": "Mystery man eats pie! Leaves! Page two!", "The Other Peterson": "I know that Mr. Pembroke. We go way back. He'd say the same."},
	"sd_duke": {"Lady With A Leash": "I hear you're a great reader, dear. Duchess likes a duke.", "Paperboy": "Library's got a waiting list! It's for BEATRICE!", "Some Kid": "Ms. Quill gasped. In the library. She had to shush herself."},
	"sd_toaster": {"Some Kid": "I got a toaster with a note on it. It said \"HE LIKES RYE\".", "Man With A Ladder": "They gave me a toaster when I bought a bulb. It said \"BE PATIENT WITH HIM\".", "Jogging Man": "Free toaster! Too heavy! Running ANYWAY!"},
	"sd_gutter": {"Man With A Ladder": "I had to get a bowling ball out of a ceiling. Nobody'd say whose.", "Lady With A Leash": "Those Petersons bowled a three and a two, dear. I've never seen two men so happy.", "Paperboy": "Petersons break RECORD! It's the wrong one!"},
	"sd_owls": {"Man With A Ladder": "I went by the square last night. That statue called my ladder a stepladder.", "Paperboy": "I was up at four! There's a guy who BAKES!", "Lady With A Leash": "Duchess slept right through, dear. We had the hospital on. A man was explaining gravel."},
	"sd_ward": {"Man With A Ladder": "I had a pudding at the hospital. I'm not sick. They didn't even ask.", "Some Kid": "My elbow hums too. Mom says it's not enough."},
}

## And what they say about one that's out there, if he hasn't come across it for a while. Where it is, and not what.
const WORD := {
	"sd_pair": "There's a sign-up sheet by the town square, for the Ankle Derby. Your name's on it.",
	"sd_nightlog": "Mrs. Hendershot's been staring at her own clipboard all morning. It's on the hook by her front door.",
	"sd_tomorrow": "Somebody's left a whole bundle of papers by the newspaper box on Maple Street. It says not to open it.",
	"sd_bells": "There's a flyer up on Waffle Street, the downtown end. They can't get any PEACE up there.",
	"sd_last": "Bruno's down to ONE sandwich. Prime Suspects, on Gravy Boulevard, downtown. There's a sign.",
	"sd_manager": "Somebody's been drawing on the manager. On the sign, outside Spoon & Save, downtown.",
	"sd_late": "There's a man reading on Maple Street, by himself. Every time a door opens, he hides the book.",
	"sd_curb": "Somebody's trash went out on Maple Street, right by your place. It's left a very clean square.",
	"sd_steps": "There's a pencil rolling around on Biscuit Street, by Colander Lane. It's got tooth marks.",
	"sd_left": "I went by your porch. There's one sandal on it. ONE.",
	"sd_dish": "There's a casserole dish on Maple Street, right by your place. Nobody's claimed it.",
	"sd_ducks": "Somebody's taped a letter over the duck sign. It's down past the west end of Biscuit Street.",
	"sd_echo": "There's a sign on Butter Street, up by Ladle Lane. You're supposed to SHOUT at it.",
	"sd_hydrants": "Have you SEEN the hydrant on Maple Street? The west end. Go and look.",
	"sd_knock": "There's a new sign up on Biscuit Street. The east end. It's got a tone.",
	"sd_ticket": "There's a ticket on that meter on Maple Street. There isn't a car.",
	"sd_spare": "There's a light on at Stow & Go, on Last Street. Under the second door.",
	"sd_ladles": "Somebody's been drawing on Gravy Boulevard. In chalk.",
	"sd_rungs": "That fella with the ladder's been standing by the library all day. He's just LOOKING at it.",
	"sd_fork": "There's a woman tiptoeing up and down her own lawn on Last Street. She's out there every evening.",
	"sd_paper": "There's some paper on the green bench by the statue. I didn't like to look.",
	"sd_lodge": "They're arguing at the lodge again. Something about 1904.",
	"sd_sender": "The mailman's left you a slip. It's on a stick, outside your house.",
	"sd_stand": "They've shut the lemonade stand. Maple Street, just west of you. There was a clipboard.",
	"sd_radio": "There's a gnome on Gravy Boulevard, and he's facing the wrong way.",
	"sd_boat": "Somebody's thrown out a painting on Maple Street. It's a boat.",
	"sd_four": "There's a man on his own at the football field. He's been there a while.",
	"sd_slips": "Somebody's left a chair on the sidewalk. Custard Street, out on the East Side. It's been measured.",
	"sd_acre": "Something's run over a flamingo, out at Shady Acres. It's off Skillet Road. They say it took a week.",
	"sd_awake": "There's a bed out on a lawn, on Syrup Street. The west end. It's made.",
	"sd_misprint": "There's still an old paper in that yellow box on Gravy Boulevard.",
	"sd_key": "Something's shining in the fountain at City Hall. It's not a dime.",
	"sd_whoever": "Has anybody looked in on Gunnar, at the flower shop? He's gone a bit pale.",
	"sd_hour": "The middle school's calling your name. Out loud. The far end of Last Street.",
	"sd_dog": "There's a dog waiting outside the pet shop. Maple Street, downtown. He looks like he's got a list.",
	"sd_stood": "Somebody's holding photographs up to the light, near Custard Street. The west end.",
	"sd_career": "They want a grown-up at the elementary school, out on Custard Street. They're not being picky.",
	"sd_inch": "Dot's put a strip of numbers on her door, at the Gulp 'n' Go. It's been upsetting people.",
	"sd_sample": "There's a FINAL notice up outside City Hall. It's somebody's fourth.",
	"sd_noon": "The sundial's broken, in Custard Park. There's a lady guarding it. She's got a bag of spoons.",
	"sd_mine": "There's a lady talking to a hole. It's off Skillet Road, by the old pudding works.",
	"sd_draw": "There's a car with a canoe on it, out front of the fire station. It's had it on for a while.",
	"sd_eyes": "Old Morris is out by the water works gate, on Skillet Road. They're letting him go on Monday. It's cameras.",
	"sd_duke": "There's a notice up outside the library, on Maple Street. It's got your NAME on it.",
	"sd_toaster": "Circuit Barn's giving toasters away. On Maple Street. They said please.",
	"sd_gutter": "One of the Petersons is standing outside the bowling alley. He says he isn't worried.",
	"sd_owls": "There's a man at the bus stop on Gravy Boulevard, after nine at night. The last bus has been. He was driving it.",
	"sd_desk": "There's a lady at the newspaper box, in the square. She keeps looking at people's hands.",
	"sd_limit": "Your mother's been going around buying ONE of everything. She didn't look happy about it.",
	"sd_him": "There's a note in Pocket Park. I'm not to say who it's about.",
	"sd_tour": "Mrs. Hendershot's been looking for you. She's got the log out. She's underlined something.",
	"sd_apron": "Geneva's looking for somebody. At Spoon & Save. She's got a clipboard, and it's all question marks.",
	"sd_sign": "Odessa's got a parcel at the post office that won't stay delivered.",
	"sd_swarm": "The honey lady's in a state. She's at the farmers' market. That's every other day, till three.",
	"sd_guard": "The Sheriff's been asking about the box factory. He never asks about boxes.",
	"sd_hole": "They're digging outside the laundromat again. Pickle Street. Poor Irma's got no water till nine.",
	"sd_guest": "Wanda's been staring at a pie since breakfast. Somebody sent it back.",
	"sd_ward": "They've run out of beds at the hospital. Nurse Ginny can't work out what anybody's got.",
	"sd_shovel": "Three kids are shoveling Maple Street, and they won't take any money. It's not natural.",
	"sd_likeness": "There's a snowman outside the Sheriff's. I told it about my neighbor. It was very patient.",
	"sd_nine14": "There's a truck from the power company on Maple Street, by Spoon Lane. There's a man next to it. He looks lost.",
	"sd_cord": "Somebody's got a LAMP on, over on Biscuit Street. The Sheriff's had forty calls.",
	"sd_lent": "There's a tree down on Custard Street, and a Peterson on each side of it. Neither of them's gone home.",
}
## What he says when he's about to walk past one that's waiting: the thing it starts with, and only what can be seen from there.
const PASSING := {
	"sd_pair": ["sd_pr_sign", "There's a sign-up sheet. And my NAME's on it."],
	"sd_nightlog": ["sd_nl_clip", "Mrs. Hendershot's left her clipboard out. I'm in it."],
	"sd_tomorrow": ["sd_to_bundle", "There's a bundle of papers. It's got tomorrow's DATE on it."],
	"sd_bells": ["sd_be_flyer", "There's a flyer on a stick. It's in a lot of different handwriting."],
	"sd_last": ["sd_lo_board", "\"ONE MEATBALL SANDWICH LEFT.\" One."],
	"sd_manager": ["sd_ma_sign", "Somebody's drawn on that man's face."],
	"sd_late": ["@Substitute Teacher", "He's reading. He looks around after every line."],
	"sd_curb": ["sd_cu_tape", "That's a very clean square. It's a very FAMILIAR size."],
	"sd_steps": ["sd_st_pencil", "That pencil's still rolling. So who dropped it?"],
	"sd_left": ["sd_le_mat", "I put TWO sandals there."],
	"sd_dish": ["sd_dish", "That's a dish. With nobody holding it."],
	"sd_echo": ["sd_ec_0", "What's that sign want? It says shout."],
	"sd_ducks": ["sd_ducks_letter", "Somebody's taped a letter to the duck sign."],
	"sd_hydrants": ["sd_hy0", "What have they done to that hydrant?"],
	"sd_knock": ["sd_kn_sign", "That's a new sign. That's a lot of capitals."],
	"sd_ticket": ["sd_ticket", "That meter's got a ticket. And no car."],
	"sd_spare": ["sd_sp_light", "There's a light on under that door. Who STORES a light?"],
	"sd_ladles": ["sd_la0", "Is that chalk? On a grown-up's wall?"],
	"sd_rungs": ["@Man With A Ladder", "He's brought a ladder to a ladder. He's on neither one."],
	"sd_fork": ["@Woman With A Basket", "She's tiptoeing. On her own lawn."],
	"sd_lodge": ["@Percy Ludlow", "I can hear arguing. They're trying to do it quietly."],
	"sd_sender": ["sd_se_slip", "There's a slip on a stick. It's on MY side."],
	"sd_slips": ["sd_sl_chair", "There's a chair on the sidewalk. FACING me."],
	"sd_paper": ["sd_pa_bench", "There's a paper on that bench. Face down."],
	"sd_acre": ["sd_ac_bird", "That flamingo's flat."],
	"sd_stand": ["sd_stand", "They've shut the lemonade?"],
	"sd_awake": ["sd_aw_bed", "There's a bed on that lawn. It's made."],
	"sd_four": ["@Delmar Fitch", "There's a man over there, looking at an empty field."],
	"sd_radio": ["sd_ra_gnome", "That gnome's got his back to me. On purpose."],
	"sd_misprint": ["sd_news0", "There's still a paper in that box. How OLD is it?"],
	"sd_boat": ["sd_bo0", "Somebody's thrown out a picture. It's a boat."],
	"sd_key": ["sd_key", "Something's shining in the fountain. It's not a dime."],
	"sd_dog": ["sd_dog", "That dog's waiting for somebody. He just checked the time."],
	"sd_stood": ["@Clement Abernathy", "He's holding a photograph up to the whole town."],
	"sd_career": ["@Ms. Whitlock", "There's a teacher over there. She's COUNTING us."],
	"sd_noon": ["@Hester Mott", "There's a lady by the sundial. She's holding spoons."],
	"sd_mine": ["@Hazel Grady", "There's a lady over there, looking down a hole."],
	"sd_draw": ["@Bea Lockhart", "There's a CANOE on that car. There's no lake for a mile."],
	"sd_eyes": ["@Morris Teague", "That's a night watchman. He's watching me already."],
	"sd_desk": ["@Josephine", "She's by the paper box, and she isn't buying a paper."],
	"sd_limit": ["@Mom", "She's got her coat out, and she's looking at me."],
	"sd_duke": ["sd_du_notice", "That notice has got my name on it. In red."],
	"sd_toaster": ["sd_to_sign", "Free toasters. That's how they get you."],
	"sd_gutter": ["@One Peterson", "One Peterson's reading the hours on a door. For a LONG time."],
	"sd_owls": ["@Bus Driver Off Duty", "The last bus has gone. He's still waiting for it."],
	"sd_him": ["sd_him_note", "Somebody's dropped a note. Or LEFT one."],
	"sd_tour": ["@Mrs. Hendershot", "She's got the log open. She's holding her place in it."],
	"sd_apron": ["@Geneva", "She's counting the shelves. She doesn't like what she's getting."],
	"sd_sign": ["@Odessa", "That parcel's got nine stamps on it. It's been places."],
	"sd_swarm": ["@Beekeeper", "She's only got half her bees. She keeps looking at the sky."],
	"sd_guard": ["@Sheriff Buckley", "Dale's drawing boxes in his notebook. Just boxes."],
	"sd_hole": ["sd_ho_hole", "Somebody's been digging here. It doesn't look like the first time."],
	"sd_guest": ["@Wanda", "She's got a whole pie there, and she's GLARING at it."],
	"sd_ward": ["@Nurse Ginny", "She's looking at three charts at once. She's turned one upside down."],
	"sd_shovel": ["sd_sh_sled", "Those kids are shoveling. For whom?"],
	"sd_likeness": ["sd_li_cop", "That's the Sheriff. No. That's snow."],
	"sd_nine14": ["sd_ni_truck", "That's the power company. He's reading the manual."],
	"sd_lent": ["st_tree_custard", "That tree was standing up yesterday."],
}
const SEES := 15.0 # meters
const SAYS_AGAIN := 900.0 # seconds till he says the same one again
const TIMES := 2 # and how often he says it, or hears about it in the street. After that it's only in what's left to do

const QUIET := 240.0 # seconds that one waits, before anybody mentions it
const STALE := 900.0 # and after this long it doesn't hold up the next one


static func box() -> Dictionary: return Extras.box("sides")
static func waited(id: String) -> float: return G.seconds - float(box().get("since", {}).get(id, 0.0))
static func waiting() -> Array: return _sorted().map(func(f: GDScript) -> String: return f.SIDE.id).filter(func(k: String) -> bool: return at(k) == WAITING)


## Somebody's mentioned it: it's in what's left to do, from then on.
static func word() -> String:
	if not Pace.open("sides"): return ""
	for id: String in waiting():
		if waited(id) < QUIET or not WORD.has(id) or G.seconds - float(box().get("word", {}).get(id, -9999.0)) < STALE or _said("told", id) >= TIMES or not file(id).can(Game.me.place): continue
		if not box().has("word"): box()["word"] = {}
		box().word[id] = G.seconds
		_said("told", id, 1)
		return WORD[id]
	return ""


## The grass in a small game's picture, or a roof: under snow when the street he's standing in is.
static func ground(c: Color) -> Color: return Color("e4ebf2") if Game.me != null and Game.me.place != null and Seasons.white(Game.me.place) else c


## How often it's come up, of its own accord.
static func _said(which: String, id: String, more := 0) -> int:
	if not box().has(which): box()[which] = {}
	box()[which][id] = int(box()[which].get(id, 0)) + more
	return box()[which][id]


static var _hush := 0

## He notices one on his way past, so it's not only for whoever tries every single thing in town. It's in what's left to do, from then on.
static func notice(g: Game) -> bool:
	_hush -= 1
	if _hush > 0 or G.hero != "Norb" or G.special != "" or not Pace.open("sides"): return false
	var id := passing(g.place, g.norb.position)
	if id == "" or g.ui.barks.any(func(l: Array) -> bool: return l[0] == g.norb): return false # he's still saying something else
	_hush = 20
	for k: String in ["seen", "word"]:
		if not box().has(k): box()[k] = {}
		box()[k][id] = G.seconds
	_said("spotted", id, 1)
	Sound.play("clue", -12.0)
	g.bark(PASSING[id][1])
	return true


## The one that's waiting within a few yards of there, if he hasn't just said so.
static func passing(p: Place, from: Vector3) -> String:
	for id: String in waiting():
		if not PASSING.has(id) or G.seconds - float(box().get("seen", {}).get(id, -9999.0)) < SAYS_AGAIN or _said("spotted", id) >= TIMES: continue
		var t: Dictionary = p.things.get(PASSING[id][0], {})
		if not t.is_empty() and from.distance_to(t.at) < SEES and (PASSING[id][0][0] == "@" or p.clear(from, t.at)) and file(id).can(p): return id # an argument goes through a wall
	return ""


static func heard() -> Array: return waiting().filter(func(k: String) -> bool: return box().get("word", {}).has(k))


## What whoever's going by has to say about something he's finished, if they haven't said it yet.
static func echo(who: String) -> String:
	var news := word()
	if news != "": return news
	var said: Array = box().get("echo", [])
	for id: String in ECHO:
		if at(id) != DONE or not ECHO[id].has(who) or id + who in said: continue
		if not box().has("echo"): box()["echo"] = []
		box().echo.append(id + who)
		return ECHO[id][who]
	return Pointed.word(Game.me) # or about something odd that isn't far
static func files() -> Array: return Extras.files().filter(func(f: GDScript) -> bool: return f.get_script_constant_map().has("SIDE"))


static func sub(id: String) -> Dictionary:
	if not box().get(id) is Dictionary: box()[id] = {}
	return box()[id]


static func file(id: String) -> GDScript:
	for f: GDScript in _sorted():
		if f.SIDE.id == id: return f
	return null


static var _list: Array = []

static func _sorted() -> Array:
	if _list.is_empty():
		_list = files()
		_list.sort_custom(func(a: GDScript, b: GDScript) -> bool: return a.SIDE.n < b.SIDE.n)
	return _list


static func at(id: String) -> int: return int(box().get("at", {}).get(id, NONE))
static func on(id: String) -> bool: return at(id) == ON
static func mine(id: String) -> bool: return id.begins_with("sd_")
static func done() -> int: return _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == DONE).size()


static func put(id: String, how: int) -> void:
	if not box().has("at"): box()["at"] = {}
	box().at[id] = how
	if how == WAITING:
		if not box().has("since"): box()["since"] = {}
		box().since[id] = G.seconds


## He's come across it.
static func begin(g: Game, id: String) -> void:
	if at(id) >= ON: return
	put(id, ON)
	var q: Dictionary = file(id).SIDE
	Sound.play("clue")
	if G.follow == "" and not Track.on_story() or Cases.next(G.follow).is_empty() and not Track.on_story(): G.follow = id
	g.ui.toast("Around town: " + q.title, "It's in The Files. %s to track it." % Controls.key("board") if G.follow != id else q.lead, Color("9ad0c8"))
	G.save()


## A bit more of it. Said once, and it's on its page from then on.
static func found(g: Game, id: String, words: String) -> void:
	Sound.play("clue")
	g.ui.toast(file(id).SIDE.title, words, Color("9ad0c8"))
	G.save()


static func finish(g: Game, id: String) -> void:
	if at(id) == DONE: return
	put(id, DONE)
	box()["next"] = G.seconds + REST
	if G.follow == id: G.follow = Cases.unfinished()
	Sound.play("win")
	g.ui.toast("All done: " + file(id).SIDE.title, file(id).SIDE.truth, UI.AMBER)
	G.save()


## When he gets to town, there may be something new in it. One at a time, and never more than two he hasn't finished. One he hasn't found
## for a long while still waits, but it doesn't count.
static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or G.special != "" or not Pace.open("sides") or not Game.me.story.cases_open() or Chase.on(): return
	if G.seconds < float(box().get("next", 0.0)): return
	var l := _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) != DONE and f.can(p))
	for f: GDScript in l: # one that everything he's done so far leads to doesn't wait for the rest
		if f.SIDE.has("ahead") and at(f.SIDE.id) == NONE:
			put(f.SIDE.id, WAITING)
			box()["next"] = G.seconds + REST * 2.0
			f.call("people", p)
			return
	var out := l.filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == WAITING)
	if out.size() > 5 or out.filter(func(f: GDScript) -> bool: return waited(f.SIDE.id) < STALE).size() > 2 or l.filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == ON and not f.SIDE.has("long")).size() > 1: return
	for f: GDScript in l:
		if at(f.SIDE.id) == NONE:
			put(f.SIDE.id, WAITING)
			box()["next"] = G.seconds + REST * 2.0 # he hasn't come across it by then, so there's another, somewhere else
			if has(f, "people"): f.call("people", p) # it may have had its turn already
			return


static var _t := 0.0

## He may stay in town for an hour without going anywhere else. So a new one can also turn up while he's indoors, where he can't see it being put out.
static func _indoors(g: Game, dt: float) -> void:
	_t += dt
	if _t < 2.0: return
	_t = 0.0
	if g.busy > 0 or g.norb == null or G.place != "pudding" or g.place.inside < 0 or G.seconds < float(box().get("next", 0.0)): return
	var n := waiting().size()
	people(g.place)
	if waiting().size() == n: return
	g.place._find_writing() # or a sign shows through the wall
	g.place.hush(true)


## Where each of them begins, for when he's wandering a long way from home: [x, z]. One that isn't here only comes in its turn (the bed's only there at night).
const START := {"sd_duke": [68.3, 36.1], "sd_toaster": [106.9, 36.1], "sd_gutter": [65.2, 64.6], "sd_late": [57, 37], "sd_curb": [18, 37], "sd_steps": [228, 93], "sd_desk": [93, 37], "sd_pair": [99.4, 36.2], "sd_nightlog": [31.0, 34.5], "sd_tomorrow": [94.4, 36.0], "sd_bells": [168.9, 7.8], "sd_manager": [212.1, 145.9], "sd_last": [194.2, 61.9], "sd_ducks": [-25, 103], "sd_echo": [172, -42], "sd_hydrants": [-31, 37], "sd_ladles": [30, 71], "sd_knock": [88, 92], "sd_spare": [191, 201], "sd_lodge": [172, 199], "sd_boat": [76, 35], "sd_four": [-106, 151],
	"sd_misprint": [204, 149], "sd_key": [141, 91], "sd_hour": [339, 206], "sd_dog": [213, 37], "sd_stood": [-29, 108], "sd_career": [-100, 119],
	"sd_slips": [322, 127], "sd_acre": [6, 229], "sd_noon": [224, 232], "sd_mine": [293, 226], "sd_eyes": [211, 271], "sd_draw": [252, 92]}
const OUT := 95.0 # metres from his own front door that count as a long way
const NEAR := 100.0 # and how far off it can begin from where he's standing
const SIGHT := 22.0 # any closer, and he'd see it turn up
const EAR := 13.0
const AGAIN := 110.0 # seconds between one of them calling out and the next
const ALL_RIGHT := ["I'll look INTO it.", "Nobody ever tells the Sheriff.", "I was going that way anyhow.", "They came to ME with it. That's called a reputation.", "Noted. I've written down the time.", "I'll need to see that for myself."]
const HEDGE := ["That came over a hedge. \"%s\"", "Somebody's on the phone, by an open window. \"%s\"", "Two people, behind a fence. \"%s\" They've stopped. They've heard my shoes."] # there's nobody about, so he listens in
static var _look := 0.0
static var _out := 0
static var _answer := 0


## Out in the far streets, somebody always has something for him: whoever's near calls over about whatever's going on around there, and if nothing is, it starts now.
static func tick(g: Game, dt: float) -> void:
	_indoors(g, dt)
	_look -= dt
	if _look > 0.0: return
	_look = 1.0
	var p := g.place
	if g.robot or p == null or p.key != "pudding" or g.norb == null or g.tied() or p.inside >= 0 or not g.guards.is_empty() or Chase.on(): return
	if _answer > 0:
		_answer -= 1
		if _answer == 0: g.bark(Fresh.of(ALL_RIGHT))
	if notice(g): return # nobody has to call over about what he's looking at
	_out = _out + 1 if g.norb.position.distance_to(p.things.down.at) > OUT else 0
	if _out > 6 and call_over(g, _out > 25) != "": _answer = 5


## Which one it was about, if anybody did.
static func call_over(g: Game, alone := false) -> String:
	var p := g.place
	if G.hero != "Norb" or G.special != "" or not Pace.open("sides") or not g.story.cases_open() or g.story.now.has("tick") or G.seconds < float(box().get("called", -9999.0)) + AGAIN: return ""
	var id := around(p, g.norb.position)
	if id == "": return ""
	var who: Person = null
	for n: String in p.folk:
		var f: Person = p.folk[n]
		if f == g.norb or not f.visible or f.pose == "asleep" or f.talking > 0.0 or START_FOLK.has(n) or f.position.distance_to(g.norb.position) > (EAR if who == null else who.position.distance_to(g.norb.position)): continue
		if p.clear(f.position, g.norb.position): who = f
	if who == null and not alone: return ""
	if at(id) == NONE:
		put(id, WAITING)
		box()["next"] = maxf(float(box().get("next", 0.0)), G.seconds + REST)
		if has(file(id), "people"): file(id).call("people", p)
	if not box().has("word"): box()["word"] = {}
	box().word[id] = G.seconds
	box()["called"] = G.seconds
	Sound.play("clue")
	if who:
		who.face_to(g.norb.position)
		g.bark(WORD[id], who)
	else: g.bark(Fresh.of(HEDGE) % WORD[id])
	return id


const START_FOLK := {"Woman With A Basket": 1, "Josephine": 1, "Percy Ludlow": 1, "Delmar Fitch": 1, "Clement Abernathy": 1, "Ms. Whitlock": 1, "Hester Mott": 1, "Hazel Grady": 1, "Bea Lockhart": 1, "Morris Teague": 1, "Living Statue": 1} # they've each got their own to talk about


## The nearest one that's out there and that nobody's told him about. Or else the nearest that could be, if he hasn't got his hands full.
static func around(p: Place, me: Vector3) -> String:
	var got := ""
	var best := NEAR
	var full := _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == ON).size() > 1 or waiting().filter(func(k: String) -> bool: return waited(k) < STALE).size() > 4
	for how: int in [WAITING, NONE]:
		if how == NONE and (got != "" or full): break
		for id: String in START:
			var f := file(id)
			var d := Vector2(START[id][0] - me.x, START[id][1] - me.z).length()
			if d > best or at(id) != how or how == NONE and d < SIGHT or box().get("word", {}).has(id) or f == null or not f.can(p): continue
			got = id
			best = d
	return got


## Who gets to answer, in turn: what he's following, then whoever wants just the one door, then whoever has a word at every door in town.
static func at_doors() -> Array:
	var l := _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) >= ON and has(f, "door"))
	var turn := func(f: GDScript) -> int: return 0 if f.SIDE.id == G.follow else 2 if f.SIDE.has("any_door") else 1
	return range(3).reduce(func(got: Array, n: int) -> Array: return got + l.filter(func(f: GDScript) -> bool: return turn.call(f) == n), [])


## Somebody's front door, or a shut one (closed.gd). They ask before anybody in there says one of the usual things.
static func door(s: Story, lot: String) -> bool:
	for f: GDScript in at_doors():
		if await f.call("door", s, lot): return true
	return false


## Anything at all that he uses, and anybody he talks to, before anybody else has a say. For missions that need somebody else's people.
static func first(s: Story, id: String) -> bool:
	if G.special != "" or G.hero != "Norb": return false
	for how: int in [ON, DONE]: # whatever's still to do comes before the afterwards of something he's done
		for f: GDScript in _sorted():
			if at(f.SIDE.id) == how and has(f, "first"):
				if await f.call("first", s, id): return true
		if how == ON and await wanted(s, id): return true
	return false


## The ones that want this very thing: to begin with, or for what's next. It's theirs before it's anybody else's in town.
static func wanting(id: String) -> Array:
	if G.special != "" or G.hero != "Norb": return []
	var now: Dictionary = box().get("at", {})
	if not now.values().any(func(how: Variant) -> bool: return int(how) in [WAITING, ON]): return []
	return _sorted().filter(func(f: GDScript) -> bool: return int(now.get(f.SIDE.id, NONE)) in [WAITING, ON] and has(f, "wants") and f.call("wants", id))


static func wanted(s: Story, id: String) -> bool:
	for f: GDScript in wanting(id):
		if has(f, "use") and await f.call("use", s, id): return true
	return false


static func sketch(a: Atlas) -> void:
	for f: GDScript in _sorted():
		if has(f, "sketch"): f.call("sketch", a)


## When it's the whole of what he's drawn that matters, the map opens on that: x, z and how big. Nothing to do with it if z is 0.
static func frame() -> Vector3:
	var f := file(G.follow) if on(G.follow) else null
	return f.call("frame") if f != null and has(f, "frame") else Vector3.ZERO


static var _has := {} # it's asked all day long, and going through the whole list each time is slow

static func has(f: GDScript, what: String) -> bool:
	if not _has.has(f): _has[f] = f.get_script_method_list().map(func(m: Dictionary) -> String: return m.name)
	return what in _has[f]


# ================================================================ in The Files

static func now(id: String) -> Dictionary:
	var f := file(id)
	return {} if f == null else {"stops": [], "at": ""}.merged(f.SIDE)


static func next(id: String) -> Dictionary:
	return {"at": "", "place": "pudding"}.merged(file(id).call("note"), true) if file(id) != null and on(id) else {}


static func got(id: String) -> Array: return file(id).call("got") if file(id) != null and at(id) >= ON else []


## What goes on the list there: what he's on, and what he's seen through.
static func listed() -> Array: return _sorted().map(func(f: GDScript) -> String: return f.SIDE.id).filter(func(k: String) -> bool: return at(k) >= ON)


static func medal(id: String) -> bool: return id == "sd_three" and done() >= 3


static func left() -> Array:
	if not Pace.open("sides") or _sorted().is_empty(): return []
	return [["Around town", done(), _sorted().size(), "Somebody's got something small going on. Walk around." if heard().is_empty() else "Somebody told me: \"%s\"" % WORD[heard()[0]], "Have a look around town, on the way to somewhere else."]]


# ================================================================ for the missions

## Which way something is from here, and how far, the way he'd put it: "About sixty steps north and a bit west".
static func bearing(from: Vector3, to: Vector3) -> String:
	var d := Vector2(to.x - from.x, to.z - from.z)
	var ns := "north" if d.y < 0 else "south"
	var ew := "west" if d.x < 0 else "east"
	var far := maxi(10, int(roundf(d.length() / 0.75 / 10.0)) * 10)
	var way := "%s, and a bit %s" % [ns, ew] if absf(d.y) > absf(d.x) * 2.5 else "%s, and a bit %s" % [ew, ns] if absf(d.x) > absf(d.y) * 2.5 else ns + " " + ew
	return "about %d steps %s" % [far, way]


## For the robots: he goes and stands somewhere. Plenty of people only come out once he's near.
static func nip(g: Game, at: Vector3) -> void:
	g.norb.position = g.place.nearest_free(at)
	Extras.people(g.place)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: sides, " + t)
	var seen := {}
	for f: GDScript in _sorted():
		var q: Dictionary = f.SIDE
		if not mine(q.id) or seen.has(q.id) or seen.has(q.n): bad.call("two of %s" % q.id)
		seen[q.id] = true
		seen[q.n] = true
		if q.lead.length() > 190 or q.truth.length() > 190: bad.call("%s has too much to say" % q.id)
		if at(q.id) != NONE: bad.call("%s has begun already" % q.id)
	G.extra.erase("sides")
	await g.go("pudding", "porch")
	var offered := func() -> Array: return _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == WAITING)
	if offered.call().size() > 1: bad.call("they all turned up at once")
	people(g.place)
	if offered.call().size() > 1: bad.call("another turned up on top")
	for f: GDScript in _sorted(): # each on its page, on and then done
		var id: String = f.SIDE.id
		if not f.can(g.place): continue
		put(id, ON)
		if id not in Cases.Files.new().ids(): bad.call("%s isn't in The Files" % id)
		if Cases.next(id).get("hint", "") == "": bad.call("%s doesn't say what's next" % id)
		put(id, DONE)
		if not Cases.next(id).is_empty(): bad.call("%s won't shut" % id)
	for f: GDScript in _sorted(): put(f.SIDE.id, ON if f.can(g.place) else NONE)
	if done() + listed().size() > 0: await g.play(Cases.Files.new())
	for f: GDScript in _sorted():
		if not WORD.has(f.SIDE.id): bad.call("nobody would mention %s" % f.SIDE.id)
		elif not f.can(g.place): continue
		G.extra.erase("sides")
		put(f.SIDE.id, WAITING)
		if word() != "" and G.seconds > QUIET: bad.call("they can't wait to tell him")
		box().since[f.SIDE.id] = G.seconds - QUIET - 1.0
		if word() != WORD[f.SIDE.id] or word() != "" or heard().size() != 1: bad.call("nobody mentions %s, or they never stop" % f.SIDE.id)
	G.extra.erase("sides")
	for i in 5: # he never finds a thing, and there's still something new
		for f: GDScript in _sorted(): if at(f.SIDE.id) == WAITING: box().since[f.SIDE.id] = G.seconds - STALE - 1.0
		box()["next"] = 0.0
		people(g.place)
	if waiting().size() != 5: bad.call("the ones he can't find hold up the rest: %d" % waiting().size())
	G.extra.erase("sides")
	for id: String in ECHO:
		if file(id) == null: bad.call("nobody knows what %s is" % id)
		for who: String in ECHO[id]:
			if not Life.PASSING.has(who): bad.call("%s never goes by" % who)
			put(id, DONE)
			if echo(who) == "" or echo(who) == ECHO[id][who]: bad.call("%s doesn't say it once" % who)
	G.extra.erase("sides")
	var was := G.hour
	for f: GDScript in _sorted(): # he notices each of them as he goes by, and says so once
		var id: String = f.SIDE.id
		if not WORD.has(id): bad.call("nobody going by ever says where %s is" % id)
		if not PASSING.has(id) or not f.can(g.place): continue
		put(id, WAITING)
		for h: float in [11.0, 22.0]:
			g.set_hour(h)
			f.call("people", g.place)
			if g.place.things.has(PASSING[id][0]): break
		var t: Dictionary = g.place.things.get(PASSING[id][0], {})
		if t.is_empty(): bad.call("%s isn't there to be noticed: %s" % [id, PASSING[id][0]])
		elif passing(g.place, t.at + Vector3(1, 0, 1.5)) != id: bad.call("he walks right past %s" % id)
		elif passing(g.place, t.at + Vector3(300, 0, 300)) == id: bad.call("he sees %s from across town" % id)
		if (PASSING[id][1] as String).length() > 62: bad.call("%s is a lot to say on the way past" % id)
		put(id, NONE)
	g.set_hour(was)
	for id: String in START: # it begins where it says, and somebody a street away can send him there
		var f := file(id)
		if f == null or not f.can(g.place): continue
		G.extra.erase("sides")
		put(id, WAITING)
		if has(f, "people"): f.call("people", g.place)
		var spot := Vector2(START[id][0], START[id][1])
		var is_it := func(k: String, v: Vector3) -> bool: return has(f, "wants") and f.call("wants", k) and Vector2(v.x, v.z).distance_to(spot) < 6.0
		if not g.place.things.keys().any(func(k: String) -> bool: return is_it.call(k, g.place.things[k].at)): bad.call("%s doesn't begin where START says" % id)
	G.extra.erase("sides")
	G.extra.get_or_add("pace", {})["new"] = false
	g.norb.position = g.place.nearest_free(Vector3(190, 0, -18))
	var by := g.place.person("Lady With A Leash", g.norb.position.x + 2.0, g.norb.position.z, 0)
	if call_over(g) != "sd_echo" or at("sd_echo") != WAITING: bad.call("nobody calls over, up in the hills")
	if call_over(g) != "": bad.call("they won't leave him alone")
	if by == null: bad.call("there wasn't anybody there")
	print("ROBOT %d side missions, %d of them on the map" % [_sorted().size(), _sorted().filter(func(f: GDScript) -> bool: return f.can(g.place)).size()])
	G.extra.erase("sides")
	await _begins(g, bad)


const BY := {"sd_apron": "sh_gr_in", "sd_sign": "sh_po_in", "sd_hole": "sh_la_in", "sd_whoever": "sh_fl_in"} # whoever asks is indoors

## What begins each of them really does, when it's used the way a player uses it. Another file may think that the thing's his.
static func _begins(g: Game, bad: Callable) -> void:
	var was := [G.extra.duplicate(true), G.flags.duplicate(), G.cases.duplicate(), G.chapter, Disguise.picked.duplicate(), G.hour]
	var left: Array = _sorted().filter(func(f: GDScript) -> bool: return has(f, "wants") and f.SIDE.id not in ["sd_cord", "sd_likeness", "sd_nine14", "sd_shovel", "sd_lent"]) # those wait for the weather, and their own checks begin them
	for hour: float in [11.0, 18.5, 23.5]:
		await g.go("pudding", "porch")
		for f: GDScript in left.duplicate(): # everything else is done
			var id: String = f.SIDE.id
			G.extra.erase("storm")
			G.extra.erase("sides")
			G.flags["party"] = true
			G.chapter = 9
			if not Disguise.picked.has(SdTour.FIT): Disguise.picked.append(SdTour.FIT)
			for c: Dictionary in Cases.LIST: G.cases[c.id] = -1
			for q: GDScript in _sorted(): put(q.SIDE.id, DONE)
			put(id, WAITING)
			g.guards.clear()
			if g.place.key != "pudding": await g.go("pudding", "porch")
			g.set_hour(hour, true)
			Shops.sub("met")["fl"] = 1
			if BY.has(id): await g.go("pudding", BY[id])
			if not f.can(g.place): continue
			if id == "sd_swarm" and not g.place.folk.has(SdSwarm.KEEPER): g.place.person(SdSwarm.KEEPER, SdSwarm.gate(g.place).x, SdSwarm.gate(g.place).z, 0, "stand", SdSwarm.KEEPER) # it's every other day
			if has(f, "people"): f.call("people", g.place)
			var l := g.place.things.keys().filter(func(k: String) -> bool: return f.call("wants", k))
			if l.is_empty(): continue
			g.norb.position = g.place.nearest_free(g.place.things[l[0]].at)
			await g.ui.fade(0.0, 0.01) # so that a door that leaves him in the dark shows
			for i in 20: # whoever he has not met says hello first, and he may say not today
				if at(id) == WAITING and g.place.key == "pudding" and f.call("wants", l[0]): await g.story.use(l[0])
			if at(id) != WAITING or g.place.key != "pudding": left.erase(f)
	for f: GDScript in left: bad.call("nothing he does begins %s" % f.SIDE.id)
	G.extra = was[0]
	G.flags = was[1]
	G.cases = was[2]
	G.chapter = was[3]
	Disguise.picked = was[4]
	if g.place.key != "pudding": await g.go("pudding", "porch")
	g.set_hour(was[5], true)


static var _aside: Array = [] # whoever's standing where a scene's going to be, out of the way till it's over

## Everybody else within so many meters goes out of sight, so that nobody's standing in anybody. back() when it's done.
static func aside(p: Place, at_: Vector3, r: float, keep: Array) -> void:
	for who: String in p.folk.keys():
		if who in keep or not p.things.has("@" + who) or p.folk[who].position.distance_to(at_) > r: continue
		_aside.append([p, who, p.folk[who], p.things["@" + who].reach])
		p.folk[who].visible = false
		p.folk[who].set_meta("aside", true)
		p.things["@" + who].reach = -9.0


static func back() -> void:
	for q: Array in _aside:
		if not is_instance_valid(q[2]) or not is_instance_valid(q[0]) or q[0].folk.get(q[1]) != q[2]: continue
		q[2].remove_meta("aside")
		q[0].things["@" + q[1]].reach = q[3]
	_aside.clear()
