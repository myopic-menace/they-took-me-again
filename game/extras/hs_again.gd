class_name HsAgain
extends RefCounted
## For when he's seen one of these before. There are more yards in town than there are kinds of flamingo, so Norb notices.

## What he says at the second yard with one of these in it, then the third, then the fourth. It goes by the order he finds them.
const YARDS := {
	"flamingos": ["More flamingos. Seven again. Somebody's supplying these in SEVENS.", "These point the same way as the others. That's how you'd find north, if you were UP there.", "Four yards of flamingos. It's a grid. Draw a line between them and it goes right through the MALL."],
	"boat": ["Another boat full of dirt. This one's called \"ALMOST\". They KNOW each other.", "That's three boats, and no water. What have they been told that I HAVEN'T?", "\"SOON.\" It's painted on the back. Four boats. I'm going to find out how high up we are."],
	"pool": ["Another one with a chair in it. Same chair. They must sell it as a SET.", "The marker on this one says \"5 IN.\" That's the DEEP end of town.", "Four pools. If you filled them all at once, the water company would notice. I'd want to be at the METER."],
	"tarp": ["That's another car nobody's allowed to see. Same sheet. What do they all DRIVE?", "Three of them, under sheets, on three streets. Somebody's got a FLEET.", "I'm writing down where these are. When all four sheets come off on the same day, I'll know what day it IS."],
	"birdhouses": ["More birdhouses. These have got a longer pole. That's the SUBURBS.", "One of these has a tiny satellite dish. It's a bottle cap. That's what it wants to LOOK like.", "Birds have got four neighborhoods now, and nobody's asked who's paying the MORTGAGES."],
	"well": ["Another well. It's got nine cents in it. Folks have BIGGER wishes over here.", "I wished for the same thing as last time. You've got to be consistent, or it goes to a different DEPARTMENT.", "Four wells. Somebody comes and collects those pennies. I've never seen them do it. That's how I know they're GOOD."],
	"veg": ["\"NOT SURE\" again. That's two gardens. Whatever it is, it's SPREADING.", "They've got the same three rows as everybody else. Who's handing out the SEEDS?", "Four gardens, and nobody's sure. I'd ask the seed company. I'd ask from a pay PHONE."],
	"swan": ["Another tire swan. That's a PAIR. They mate for life. It's about eighty thousand miles.", "Three swans. So there's a car somewhere with one tire left, and it's very NERVOUS.", "That's four. That's a whole car. Somebody's been taking it apart and hiding it in plain SIGHT."],
	"washing": ["It's the same shirt. It's a different HOUSE, and it's the same shirt.", "Five more. That's fifteen of that shirt. It isn't a shirt. It's a UNIFORM.", "I asked at the store about that shirt. They said they've never sold one. That's all I NEEDED."],
	"hoop": ["This one's too low as well. Somebody in this town owns a short TAPE MEASURE.", "Every hoop's the same foot too low. Either they're all wrong, or the ground's coming UP.", "Four hoops. I've made one shot at each. I'm having a very good SEASON."],
	"mower": ["ANOTHER half a lawn. The note says \"BACK SOON\". That's what the last one thought.", "That's three people who stopped at the exact same place. I'd check what time the SIREN goes.", "Four halves. That's two lawns. Somebody could finish this whole thing if they just got ORGANIZED."],
	"snowman": ["He's got a friend. Same hat. Same timer. They come on TOGETHER.", "Three snowmen, three plugs. That's a lot of power for somebody who doesn't MOVE.", "They all face the street. Four of them. I waved at this one. It seemed safer than NOT."],
	"chess": ["Same two gnomes. Same game. They're one move further AHEAD in this one.", "I know how this one ends. I've seen it two streets over. The blue one should've RESIGNED.", "Four boards. It's one long game, and they're sending each other the moves. That's how SPIES do it."],
	"ants": ["Another telescope, another lawn. Everybody's looking DOWN. Who told them to stop looking up?", "I tipped this one up at the sky, just for a second. Somebody's got to keep an EYE on it.", "Four telescopes, and not one pointed at the moon. That's what the moon would WANT."],
	"sale": ["\"ASK DON.\" He's here as WELL? How much of this town does Don know about?", "Don again. I've started looking for him. I don't know what he looks like. That's very CONVENIENT.", "Four yards, one Don. I asked at the post office. They went quiet. They said \"Which one?\""],
	"sandbox": ["Another trial. Different judge. Same triceratops. He's a repeat OFFENDER.", "The jury's all lizards. I'd have a word with his lawyer. ...His lawyer's a BUCKET.", "It's the appeal. There's a new witness, and it's a dump truck. This goes all the way UP."],
	"goose": ["Different yard, different raincoat, same EYES.", "This one's dressed for summer. They're getting regular deliveries of tiny CLOTHES.", "Concrete, all four of them. I tapped it. You've got to CHECK."],
	"vanes": ["More of them. They don't agree with the last ones. So one of those winds is a LIE.", "I drew an arrow for each one on the map. They all cross at the bank. Or the bakery. I need a sharper PENCIL.", "Sixteen weather vanes in this town, and the TV still gets it wrong. So he's not ALLOWED to say."],
	"bath": ["Another bath outdoors. There's nothing wrong with it. So what's wrong with their BATHROOMS?", "This one's got tulips. It's got the plug in as well, so they don't get AWAY.", "That's four baths. A truck brought them all on one day. I saw the truck. It said \"FLOWERS\"."],
	"cards": ["Same game, same four aces. That's eight aces. That's a very DIFFERENT deck.", "Whoever's playing always leaves right before I get here. Four chairs, all pushed back. Nobody finished their LEMONADE.", "I sat down at this one. I waited. If there's a fourth hand, somebody's supposed to be PLAYING it."],
	"phone": ["Another phone in a flowerbed. I bet it goes to the OTHER one.", "I said \"Norb again.\" You should always say who's CALLING.", "Four phones, no wires. The phone company says that can't work. They'd know. They'd be the ones LISTENING."],
	"boots": ["More boots in more leaves. These are a nine and a half. The last ones were a TEN.", "There's nobody in these either. That's three people walking around town in their SOCKS.", "I put my own foot next to it, for scale. Then I took it back out. FAST."],
	"trampoline": ["\"NO JUMPING\" again. Two families, one rule. Somebody's writing to them from the CITY.", "I looked under this one. It's just grass. It's very RESTED grass.", "They've got four of these, and not one kid in the air. Radar would pick it UP. That's why."],
	"kennel": ["This doghouse has a mailbox too. They've got their own ZIP CODE.", "There's a newspaper on the porch. It's been read. It was folded back up WRONG.", "I still haven't seen a dog. Four houses. Four mortgages. I think I'm looking at a TAX thing."],
	"rocks": ["It's a different family. There's a KEVIN in this one as well.", "\"GRANDMA.\" She's the biggest one. She's in the middle. They've got that exactly RIGHT.", "One of these has its back to the road. There's no name on it. Every family's got ONE."],
	"tie": ["He's got the same tie as the last one. They're from the same FIRM.", "That's three of them, all in office wear. I'd like to see what the crows are WEARING.", "Four men in ties, standing in yards, not saying anything. And folks say I'M seeing things."],
	"rocket": ["\"SATURN, OR GRANDMA'S.\" There's a second program. It's a RACE.", "This one's got a seat belt. They've learned from the FIRST one.", "Four rockets on one side of town. Any other country would've had a phone call by NOW."],
	"hose": ["This one's got eyes as well. And a little hat. They're getting CONFIDENT.", "I said \"morning\" to it. If I'm wrong, it costs me NOTHING.", "Four hoses with faces. The water runs through all of them. So they all know what I had for BREAKFAST. ...No. That's a reach."],
}

## And whatever else there is to say about somebody's yard, once he's said that.
const YARDS_MORE := ["It's the same thing, looked at from the LEFT.", "I'm only looking. You're allowed to look from the SIDEWALK.", "I've drawn it. In case it's not here TOMORROW.", "Somebody was very happy the day they put that THERE.",
	"There's a curtain moving. I'm just a man, admiring a yard. NATURALLY.", "It hasn't moved. I'll check it again on the way BACK.", "There's nothing written underneath. I had to get down on one knee to be SURE.", "I'd have one of these. It'd have to go in the BASEMENT."]

## The voice behind this door was behind another one as well. He says it before they get a word in.
const VOICES := ["I know that voice. That's the voice from the OTHER house.", "Hold on. I've talked to you before, through a different DOOR.", "They've only got about fifty people doing all the voices. I KNEW it.", "How did you get here before ME?",
	"That's the same cough. I heard that cough on another STREET.", "You sound exactly like somebody I didn't meet EARLIER.", "Either there's a tunnel, or that's your COUSIN.", "Those are the same footsteps. I've got an EAR for footsteps."]

## When he knocks again straight away, and there was only one thing to hear at that door. What's in them is as in HsDoors.DOORS.
const KNOCKS := [["You just knocked!", "N: I'm being THOROUGH."], ["Same answer!", "N: I hadn't asked anything YET.", "Same answer!"], ["...", "N: They've stopped moving. They think I've GONE."], ["Is that the same person?", "N: ...No.", "It sounds like the same person!"],
	["We heard you the first time!", "N: Then you admit there WAS a first time."], ["Try next door!", "N: That's what next door SAID."], ["Who is it NOW?", "N: It's still me. Nothing's changed out here."], ["~creak", "N: That's somebody tiptoeing. You only tiptoe if you're IN."],
	["I'm not here!", "N: Then who's saying that?", "...The radio!"], ["Did you forget something?", "N: No. I remember EVERYTHING. That's the problem."]]

## A second thing to say about what's in somebody's home, for whatever only had the one.
const INSIDE := {
	"hs_boxes_bed": "It's made up as a bed. It's got hospital CORNERS. On cardboard.",
	"hs_boxes_chair": "The cup holder's got mail in it. That's his OFFICE.",
	"hs_boxes_phone": "I listened. There's a dial tone. It's the only thing in here that's been HOOKED UP.",
	"hs_lava_couch": "I looked down the back. A crayon, a nickel, and a map of the way to the KITCHEN.",
	"hs_lava_tv": "The man on it says the last one went off without any warning. There's ALWAYS a warning.",
	"hs_lava_table": "It's got its own laws. They're in crayon. \"NO MOE.\"",
	"hs_hide_cups": "The 1990 one's still in its box, with a note. \"IF FOUND, PLEASE GIVE TO NORA.\"",
	"hs_hide_chair": "I checked it again. That's what she'd be COUNTING on.",
	"hs_hide_poster": "There's a phone number. It rings in the wardrobe.",
	"hs_table_stove": "It's spotless. You could eat off it. He'd bring you a PLATE, though.",
	"hs_table_book": "I'm in here, tonight. \"NORB, 1. NO ALLERGIES. LOOKS HUNGRY.\" I never gave him my NAME.",
	"hs_table_coats": "I patted my own coat, on the hook. You never know who's had a look at the POCKETS.",
	"hs_table_photo": "On the back it says \"DAY ONE.\" He's wearing the same apron NOW.",
	"hs_table_wait": "There's a magazine. It's a menu, from here. He's circled something.",
	"hs_lost_side0": "Somebody was sad about that for a whole afternoon. And she went and FOUND it.",
	"hs_lost_side1": "I held it up to the light. It says \"what if\". Then it's just mustard.",
	"hs_piano_tick": "It's speeding up. ...No. That's ME.",
	"hs_piano_books": "Somebody's drawn a little face on page nine. It looks just like HER.",
	"hs_piano_wait": "There's an answer scratched underneath. \"ANOTHER YEAR.\"",
	"hs_piano_sign": "I put my hands in my pockets. She nodded. She's in the other half of the ROOM.",
	"hs_piano_files": "There's a gold star on one. Just the ONE. I'd like to know what that kid's doing now.",
	"hs_heat_his": "There's a towel on it, from a motel. It's a motel in ALASKA.",
	"hs_heat_hers": "She's knitting a fifth one. She's using his fan to dry the WOOL.",
	"hs_heat_tv": "\"Mild.\" The man said \"mild\", and they both POINTED at him.",
	"hs_heat_drawers": "There's a scarf in his side. It's still got the tag on. It's from HER.",
	"hs_clocks_bench": "There's one cog left over. It's off in a little dish by itself. That's what keeps him UP.",
	"hs_clocks_dinner": "I lifted the lid. It's a clock. He's having a CLOCK.",
	"hs_plants_bath": "It's in there up to its neck. It's got a leaf over itself. I said I was SORRY.",
	"hs_show_books": "They're glued together. It's one long book, and it's all COVER.",
	"hs_show_photo": "I've seen that family. They're in every frame in the drugstore. How do they get AROUND?",
	"hs_show_tv": "I sat and watched it for a minute. Nobody tried to sell me anything. It's the best TV there IS.",
	"hs_show_sink": "I turned it off again. The flag went back in. That's better plumbing than MINE.",
	"hs_show_fruit": "There's teeth marks in the banana now. That wasn't me. That was NOT me.",
	"hs_show_price": "There's a smaller sign behind it. \"PLEASE STOP LIVING HERE.\" It's dated last WEEK.",
	"hs_show_plant": "It's got a new leaf. It's plastic, and it's got a NEW LEAF.",
	"hs_noises_shelf": "\"GRAVEL (WET).\" \"GRAVEL (SORRY).\" You think you know GRAVEL.",
	"hs_noises_crate": "I tried one. I sounded like a tall man leaving a BANK.",
	"hs_noises_couch": "I got up. It still didn't. He's writing something DOWN.",
	"hs_noises_radio": "Now it's rain. I looked out the window. That's how they'd DO it, you know.",
	"hs_ball_chart": "He's taped an extra sheet to the ceiling. He's PLANNING ahead.",
	"hs_ball_bands": "\"IF YOU ARE READING THIS, PLEASE PUT THEM BACK.\" That's a letter. From the POSTMASTER.",
	"hs_ball_bed": "There's a mark on the wall where it used to be. And one before that. It's been RETREATING.",
	"hs_ball_poster": "He took it down once, to dust. It took him the whole WEEKEND.",
	"hs_ball_bench": "\"NEWSPAPER.\" \"MAIL.\" \"UNKNOWN.\" I'd start with the UNKNOWN.",
	"hs_ball_couch": "I had a sit. You do start to ROOT for it.",
	"hs_polls_wchair": "I sat in it. You can see the whole road. I'm changing my VOTE.",
	"hs_polls_dchair": "I sat in this one as well. It's only FAIR.",
	"hs_polls_results": "\"SHOULD THERE BE FEWER POLLS: TIED.\" She's put a bookmark in that one.",
	"hs_polls_pencils": "I pulled one. Every pencil in the drawer moved. It's an alarm. It's a good ONE.",
	"hs_quiz_hers": "One of the bulbs is out. \"RHO A.\" She knows. She says it's part of the SET.",
	"hs_quiz_tv": "He knows the answer. You can see it in his neck. Let the man SPEAK.",
	"hs_quiz_tapes": "The one with no number says \"AUDITION\" on the other side. I put it back how I found it. BACKWARD.",
	"hs_jigsaw_boxes": "There's a sticker on \"FOG\". \"ONE MISSING.\" How would you KNOW?",
	"hs_jigsaw_photo": "It says \"ROUTE 9, 1951.\" There's a mailbag on the wing. It's got a seat belt on.",
	"hs_jigsaw_jacket": "There's a letter in the pocket, with a stamp on it. It isn't open. It isn't HIS. I think he's still going to deliver it.",
	"hs_letters_lamp": "He's kept the box. He's kept the letter he wrote about the BOX.",
	"hs_letters_replies": "\"DEAR FLOYD.\" They've all got his first name. There's one that starts \"DEAREST\". That's the BUCKETS.",
	"hs_letters_stamps": "They're all addressed already. The one on top says \"WHOEVER MADE THE MOON\". ...I'd like a copy of the REPLY.",
	"hs_paint_dresser": "She's painted behind it. Then she's painted around it. She's never going to move it BACK.",
	"hs_paint_cans": "One of them's called \"Ceiling.\" That's not a color. That's a PLACE.",
	"hs_paint_couch": "I lifted a corner of the sheet. It's white. It's a brand new COUCH under there.",
	"hs_paint_sticks": "\"Sunday Gray.\" \"Beige, Allegedly.\" There's a man somewhere with a desk who gets PAID for this.",
	"hs_fish_couch": "I sat down. Mr. Prentiss came over to the glass. I stood back UP.",
	"hs_fish_drawer": "The lease has got two signatures. One's just a wet SPOT. It's been notarized.",
	"hs_fish_aunt": "The fish is in the middle of the picture. She's sort of off to the SIDE. She knew who she was leaving it to.",
	"hs_fish_table": "There's a place card on the little one. \"MR. P.\" Cecil does the cooking. Mr. Prentiss does the LOOKING.",
	"hs_sitter_couch": "I looked under the cushion. There's an IOU for a nickel. It's from HER, to THEM.",
	"hs_sitter_rules": "\"4. ONE THING AT A TIME.\" \"5. DON'T ANSWER THE PHONE AS THEM.\" The last two are in different handwriting.",
	"hs_sitter_ivy": "It's got a foot in the kitchen. It didn't ask ANYBODY.",
	"hs_sitter_chair": "It looks very comfortable. I kept my hands behind my BACK.",
	"hs_sitter_drawers": "I knocked on the empty one. It's got a nice sound. It's READY.",
	"hs_lift_stool": "I sat on it. I said \"Third floor.\" It just comes OUT of you.",
	"hs_lift_coat": "The buttons say \"HADLEY'S.\" He shines them. The store's a parking lot now.",
	"hs_lift_photo": "I looked closer. He's holding the door for the PHOTOGRAPHER.",
	"hs_museum_page": "I had a dentist on a Thursday once. I bet I got theirs.",
	"hs_museum_chair": "I got down level with the seat. It DOES look comfortable. I can see how it made the news.",
	"hs_museum_supper": "There's only room for two of the plates. She's ironed all five NAPKINS.",
	"hs_museum_files": "\"THINGS LOST: ONE GLOVE. THINGS FOUND: ONE GLOVE.\" I read that twice.",
	"hs_museum_lamp": "I timed it. It's been on for years. And the power company's never said a WORD.",
	"hs_weather_coats": "It's moved a foot to the left. That's the jet stream. Or it's the CAT. He doesn't have a cat.",
	"hs_weather_tv": "He's just winked at somebody off to the side. That's Channel Six for \"RAIN.\"",
	"hs_weather_logs": "\"HALL: DARK. HALL: DARK. HALL: DARK.\" You can't say he isn't THOROUGH.",
	"hs_weather_chair": "Sixty nine on the left. Seventy on the right. There's a storm in the MIDDLE of that.",
	"hs_kiran_bed": "I looked under it. It's cables. It's cables all the way DOWN.",
	"hs_kiran_mw0": "One of them's set to tomorrow. I asked what's on. He said, \"Leftovers.\"",
	"hs_kiran_mw1": "There's a smaller sign. \"I MEAN IT, KIRAN.\" He lives by himself.",
	"hs_kiran_waves": "That's a lot of dishes, all pointed the same way. I stood off to the SIDE.",
	"hs_kiran_game": "I had one turn at it. I'm not on the list. I'm not on any LIST. Good.",
	"hs_kiran_shelf": "This one's for a toaster. The corner's folded down at \"Troubleshooting.\"",
	"hs_kiran_couch": "I tried the dent. It's Saturday in there.",
	"hs_kiran_tv": "One of the fish looked out. Then it went and told the others.",
	"hs_wanda_bed": "There's a card on the pillow. \"HOW WAS EVERYTHING?\" She's given herself a four.",
	"hs_wanda_fridge": "The egg's gone up to \"TABLE TWO.\" It's been a busy night.",
	"hs_wanda_stove": "I turned the sign around. \"OPEN.\" I turned it BACK. I'm not ready for that.",
	"hs_wanda_coffee": "The pot at the diner's got an orange handle. So has this one. I've been drinking that for YEARS.",
	"hs_wanda_booth": "I waited. Nobody came. I seated MYSELF. I feel like a criminal.",
	"hs_wanda_juke": "I put in a nickel. It rained. That's the best nickel I've spent since spring.",
	"hs_wanda_menu": "There's small print. \"NO SUBSTITUTIONS.\" That's a woman who's been HURT.",
	"hs_wanda_chair": "There's a little bell next to it. It's got tape on it, so nobody can ring it.",
	"hs_dot_bed": "There's a late fee. She's never been late. She sets two alarms to AVOID it.",
	"hs_dot_couch": "It's gone up again. \"$16.\" I only LOOKED at it.",
	"hs_dot_tv": "You get ten minutes for a quarter. She's never seen the end of anything.",
	"hs_dot_vend": "I pressed B7. It's the other half of the lamp.",
	"hs_dot_pump": "It's still counting. It's up to nine hundred dollars. Nobody's touching it.",
	"hs_dot_fridge": "There's a coupon on the door, for the egg. It's EXPIRED. The coupon. I hope.",
	"hs_dot_count": "She kept the penny. It's taped to the receipt. \"IN DISPUTE.\"",
	"hs_dot_plant": "I read the back of the tag. \"FREE. POT: $6.\" There it IS.",
	"hs_brad_bed": "It's got a dimmer. It's on \"BRAVE.\"",
	"hs_brad_set": "There's one real book. It's holding the painting up. It's about ALIENS.",
	"hs_brad_desk": "There's a drawer with my name on it. It's all printouts. He's underlined the good parts.",
	"hs_brad_cam": "The red light's on. The red light's always on. ...I fixed my hat. That's not for HIM.",
	"hs_brad_award": "It's a bowling trophy. She's glued a new plate over the old one. That's LOVE.",
	"hs_brad_fridge": "There's a note in it. \"EAT SOMETHING GREEN. NOT THE JUICE.\" I've got the same note.",
	"hs_brad_plant": "He's drawn a face on the pot. It's subscribed.",
	"hs_marlene_bed": "I tried the pen. It works. They NEVER work.",
	"hs_marlene_files": "\"SPOONS, BORROWED.\" It's one card. It's got a red STAMP on it.",
	"hs_marlene_pig": "I waved at the camera. It moved. The pig DIDN'T. That's professional.",
	"hs_marlene_rope": "I took the long way around, between the ropes. It'd be rude not to.",
	"hs_marlene_fridge": "Two signatures. One of them's a witness.",
	"hs_marlene_chair": "There's a slot in the arm for tickets. The last one says \"GOODNIGHT.\"",
	"hs_odell_bed": "There's a card in the vest pocket. \"HELLO. HOW ARE YOU TODAY?\" It's worn soft.",
	"hs_odell_chair": "There's a mirror by it, at an angle. He can see the driveway from there. That's just good TACTICS.",
	"hs_odell_chair2": "I sat in it again. I told him it's a good chair. It IS.",
	"hs_odell_fridge": "They've all got toothpicks in, with flags. It's like a very small UNITED NATIONS.",
	"hs_odell_cart": "I gave it a push. Straight as an arrow. Somebody at that store doesn't know what they LOST.",
	"hs_odell_bell": "I rang it again. I didn't answer. I wanted to see what I'd DO.",
	"hs_odell_pic": "There's a crowd behind him, and he's not looking at the camera. He's looking at who's next.",
	"hs_noreen_bed": "There's a spare sheet, folded. I couldn't find the end of it. I don't think it's GOT one.",
	"hs_noreen_sink": "There's one bubble left. It's been there the whole time. I think it's STAFF.",
	"hs_noreen_line": "I'd be between \"FAIR\" and \"THURSDAY.\" I didn't ask. I could just TELL.",
	"hs_noreen_iron": "I held it up to the lamp. I could read the newspaper through it. It was OLD news.",
	"hs_noreen_socks": "\"DRYER SIX: NOT TALKING.\" One dryer, all those socks. I've got a FILE on dryer six.",
	"hs_noreen_chair": "I watched the window for a minute. A car went around the block. She'd have enjoyed that.",
}


## What he says about somebody's yard. The first of a kind gets its own two lines, and any after that gets noticed.
static func yard(at: String, kind: String, times: int) -> String:
	var box := Extras.box("houses")
	var seen: Array = box.get_or_add("yard_" + kind, [])
	if at not in seen: seen.append(at)
	var nth := seen.find(at)
	var own: Array = HsYards.LIST[kind][1]
	if nth == 0: return own[times % own.size()]
	if times % 2 == 0 and nth <= YARDS[kind].size(): return YARDS[kind][nth - 1]
	return Fresh.of(YARDS_MORE)


## How many doors before this one had the same person behind them.
static func voice(at: String, who: String) -> int:
	var seen: Array = Extras.box("houses").get_or_add("met_" + who, [])
	if at not in seen: seen.append(at)
	return seen.find(at)


## The second time he looks at something in somebody's home, and every other time after that. "" when it's the first line's turn.
static func inside(t: Dictionary, id: String) -> String:
	if not INSIDE.has(id): return ""
	var n := int(t.get("again", 0))
	t.again = n + 1
	return INSIDE[id] if n % 2 else ""
