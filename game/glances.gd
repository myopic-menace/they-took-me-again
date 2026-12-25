class_name Glances
## What Norb says about a thing that only matters at one point in a mission, when he tries it before or after that. Without a line
## here it still gets an answer, only not one of its own. tests/silent.gd looks for anything that takes no notice of the button.

## Never anything to use, unless the story says so: light, lasers, and things that are only there to be looked at.
const SCENERY := ["fj_beam", "fj_posts", "fj_lights", "lo_balloon", "lo_tache", "yard", "bp_lamp", "bp_rug", "cf_", "jd_cup", "jd_cat2", "tt_c1", "tt_c2", "tt_c3", "tt_c4"]

const LINES := {
	# the airport
	"ap_board": "Departures. There's a lot of them. The arrivals board's just got a drawing of the DOOR.",
	"ap_bush": "It's a hedge. It's a hedge with a SHAPE in it. I'm not ready to talk about the shape.",
	"ap_engines": "They're off. They're still warm. That's what I'd be, too, if I were hiding something.",
	"ap_heads": "Heads. They're looking over my shoulder. I'm not turning around.",
	"ap_sign": "It's a big sign for a small word.",
	"ap_sweep": "Somebody swept that up and LEFT it. I'd like to know what they're saving it FOR.",
	# the museum
	"fj_cow": "She's in position. I don't talk to her on the job.",
	"fj_d6x": "\"PLEASE DO NOT TOUCH.\" There's nothing here TO touch. That's how they get you.",
	"fj_first": "The First Fedora. I can feel it from here. It's like standing next to a very old OVEN.",
	"fj_front": "The front door. Too easy. I haven't been in by a front door since 2009.",
	"fj_key": "A hook. For a key. I've got the principle of it.",
	"fj_ladder": "The ladder. That's the way in. I don't need it to be the way in AGAIN.",
	"fj_safe": "A vault. It's looking at me like I'm the one who's LOCKED.",
	"fj_model": "It's all there, to scale. I'm the cork.",
	# the court
	"jd_book": "The visitors' book. Everybody's signed it. Under \"purpose of visit\" somebody's put \"BENCH\".",
	"jd_box": "It's a box. It's evidence. It was a fish box, and now it's a CAREER.",
	"jd_cat0": "He's meditating. Or he's asleep. With him it's a legal gray area.",
	"jd_desk": "The judge's desk. It's very tidy. Nobody innocent's that tidy.",
	"jd_lost": "Eleven umbrellas and one glove. The glove's got more friends in there than I do.",
	"jd_plaque": "There used to be a fish there. Now there's only the IDEA of a fish.",
	"jd_robe": "A big black robe. I'd look INCREDIBLE. I'm not allowed. I've asked.",
	"jd_toolbox": "A toolbox. In a courthouse. I'll come back to that.",
	# the dryer town, the plant and the coffee
	"lt_deborah": "She's working. She's got pins in her mouth, and I don't know how many MOUTHS.",
	"lt_monster": "He's under the bed. He's where he belongs. So few of us ARE.",
	"gt_drift": "Crumbs. A drift of them. It's PANKO. It's what's left when a legend moves on.",
	"gt_drift3": "He's made of bread. He's not in a hurry. I respect both of those.",
	"gt_form": "It's nine pages. I initialed the part about my SOUL.",
	"gt_hen": "She's typing. She's only got the one key. She's getting a lot out of it.",
	"gt_hen2": "She's on hold. She's been on hold since she was an EGG.",
	"gt_orders": "Orders. From everywhere. I'm in there twice.",
	"gt_pumps": "Eleven pumps. Eleven sauces. I'd want to wash my hands first. That's how SERIOUS this is.",
	"gt_stamper": "It goes THUMP. I'm keeping my fingers. I need them for POSTING.",
	"gt_vat": "It's bubbling. I've had baths like that.",
	"dc_pot": "This one's had all it's getting. It needs a minute. So do I.",
	"dc_urn": "Forty gallons. It gurgled at me. I gurgled BACK.",
	"dc_kit": "It's coffee equipment. There's no going back once you own equipment.",
	# the mayor's morning, once it's Norb who's there
	"h_stake": "A stake. In the ground. There's always something at stake.",
	"h_stand": "Microphones. Down at BEAK height. I'd have to kneel. I don't kneel.",
	"h_sign": "\"COMING SOON.\" It doesn't say what. That's a THREAT.",
	"h_truck": "It's full of hot tar. Somebody's fixing the road, and nobody asked for my NOTES.",
	"nbush": "A bush. It's exactly my height. I don't trust it.",
	# the mystery in the rain
	"nr_boss": "He was big. He was wet. He wasn't in a mood to be looked at.",
	"nr_desk": "My desk. The bottle in the drawer was Mountain Fizz. It was nearly flat. So was I.",
	"nr_don": "The Don was eating a glove. You don't interrupt a man and his glove.",
	"nr_plate": "It was a plate. It was empty. It was that kind of town.",
	# the game
	"rs_table": "Everything's where I left it. The dice are facing the way they FELL. Nobody breathe.",
	"rs_books": "Ancient tomes. They're overdue. Everything ancient is.",
	"rs_broc": "The Great Green Oak. It's a bit soft at the bottom.",
	"rs_clearing": "A clearing. Nothing good's ever happened in a clearing.",
	"rs_disc": "The Mirror of Truth. It's scratched. The truth skips a bit.",
	"rs_dragon": "Mittens. She sleeps with one eye open. The other one's a BUTTON.",
	"rs_plate": "It's a coaster of ancient stone. I've been told to use them. By my MOTHER.",
	"rs_river": "It's brown, and it's fizzing. I wouldn't drink it. Not without ICE.",
	"rs_statue": "\"TO THE STRANGER.\" They've got my good side. They've got it on BOTH sides.",
	# Kiran's machine
	"sm_car": "It's a car. It's got four corners and no INSIDE.",
	"sm_cow": "There's something on that roof. I'll get to it.",
	"sm_norender": "It's a door. It's only a PICTURE of a door. My hand goes flat.",
	"sm_quit": "\"QUIT\". No. My mother didn't raise a quitter. She just raised me for a VERY long time.",
	"sm_s": "It's a slider. It's stuck. Somebody likes it how it IS.",
	"sm_tree": "A tree. It's the same tree as the last tree. I'm being fobbed off with TREE.",
	"sm_tutor": "He's got an exclamation mark over his head. I've had one of those for years.",
	# Ohio
	"oh_fbed": "It's my bed. It's MADE. Who'd do that to a man?",
	"oh_fcat": "It's a cat in a cat costume.",
	"oh_fchair": "It's my throne. It's never been sat in. You can tell. It's got no HISTORY.",
	"oh_fpc": "It's painted on. The forum's painted on. I've still got no replies.",
	"oh_fpizza": "Empty boxes. New ones. You can't fake a dented corner. That takes YEARS.",
	"oh_fposter": "It's my poster. It's straight. Mine's never been straight.",
	# and a Tuesday
	"lo_cart": "The tender cart. It's shut. A shut tender cart's the saddest shape there is.",
	"lo_x": "A chalk mark. With a name on. Somebody's meant to be standing there.",
	# here and there
	"bp_cup": "A glass, and a ceiling. She's not on the phone. I can only hear myself LISTENING.",
	"cow47": "A cow. In a corridor. In SPACE. She's chewing like she knows something.",
	"gasmachine": "It hums. It's got a gauge, and the gauge has got an OPINION. I'm not touching it.",
	"santacam": "A camera, for sitting on a lap in front of. I've had my picture taken. I blinked. On PURPOSE.",
	"tv_edit": "Nine screens. I'm on six of them. I look GUILTY on all six.",
	"tt_chair": "The fifth chair. It's a circle. There's no back row in a circle.",
}

const ANY := ["Nothing. I'll give it time.", "It's not doing anything. YET.", "I looked at it. It looked away first.", "Not now. It'll keep."]


## His own words for it, or for the lot of them ("gt_drift" does for gt_drift0 and all the others).
static func of(id: String) -> String:
	if LINES.has(id): return LINES[id]
	var most := ""
	for k: String in LINES:
		if id.begins_with(k) and k.length() > most.length(): most = k
	return LINES[most] if most != "" else ANY[absi(id.hash()) % ANY.size()]


static func scenery(id: String) -> bool:
	return SCENERY.any(func(k: String) -> bool: return id.begins_with(k))
