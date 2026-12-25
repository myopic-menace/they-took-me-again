class_name Folk
extends RefCounted
## SPOILERS. What Norb has got written down about everybody, for the dossier. `first` is there once he's met them. The rest turns
## up as he finds it out: ["pie", "..."] is a closed case, [">7", "..."] is a chapter the story has got to, and "" is always there.
## Anybody else's file can add to it with a `static func about(who) -> Array` of its own.

const WHO := {
	"Mom": {"job": "My mother. Upstairs.", "at": ["pudding", "Home"], "first": "Barb Plunkett. Five foot two. Makes the meatloaf. Knocks AFTER she's come in.", "notes": [["", "Puts a sock in with my socks that isn't mine. Every week. Says it's \"a spare\"."], ["loaf", "The meatloaf's beef, onion, egg, ketchup, and a song. I've got the song written down."], ["highscore", "She's M.O.M. She's got every high score in the county. She lets me have the couch."], ["sniper", "She's been keeping my hats warm. That's where they go."], ["snooze", "The tenth minute's hers. She's been standing in the hall with a sandwich for thirty years."], ["lane89", "She bowled a three hundred. In front of everyone. In 1989. She never said."], ["star", "She's banned from the salad bar. For life. There's a star on the sign about her."]]},
	"Dad": {"job": "My father. He's back.", "at": ["basement", "By the workbench"], "first": "Went out for solder. There was a line. He's got the receipt.", "notes": [["trilby", "The hat was his. He got it two sizes up, so I'd grow into it."], ["solder", "Nobody took him. He let people go in front."]]},
	"Mrs. Hendershot": {"job": "Next door. The window.", "at": ["pudding", "The house with the gnomes"], "first": "Ida. Logs everything. She's got me down as \"SAME ROBE\" two thousand times.", "notes": [["", "Nine gnomes. She knows all their names. She doesn't know mine's not \"Norman\". She does. She's being funny."], ["numbers", "She reads her groceries out on the radio. It takes sixty feet of antenna. It's mostly eggs."], ["deadair", "She's got four hundred listeners. I've got the hour after her."], ["postcard", "She was never watching me. She was looking up. I was in the way."]]},
	"Sheriff Buckley": {"job": "The Law. It's always gas.", "at": ["pudding", "The Sheriff's office"], "first": "Says everything's swamp gas. There's no swamp.", "notes": [["", "He's got a drawer of crimes nobody wants. I get to work the cases."], ["pie", "He ate the fortieth pie. Wanda bakes him one on purpose now. He thinks she can't COUNT."], ["gasman", "He's GasMan_Dale. Eleven years. He's never been right, and he's never not answered."], ["dice", "He plays a thief called Not The Sheriff. He stole a loaf, and he left the money."]]},
	"Ms. Quill": {"job": "The library. All of it.", "at": ["pudding", "The library"], "first": "Can shush through a wall. I still owe her for \"Saucers And You\".", "notes": [["", "She's got a file on overdue books. She's got a file on ME. It's the same file."], ["book", "She started it. One book, going around the whole town. There's a waiting list. She stamped it."], ["fedorajob", "She drove the car. She did nineteen miles an hour. She used her turn signal."], ["record", "She kept every question I ever asked. In a box. With a ribbon."]]},
	"Kiran": {"job": "Circuit Barn. Assistant to nobody.", "at": ["pudding", "Circuit Barn"], "first": "Says \"man\" at the end of things. He's the only one who gives me the STAFF discount. It's four percent.", "notes": [["", "He talks to the microwaves. He says they're good listeners. They've got a door for it."], ["notreal", "He made a whole game, about this town. I'm in it. I'm the tutorial's problem."], ["dice", "His character's a chair. He's thought about it a lot."]]},
	"Wanda": {"job": "The Greasy Comet. Pie, tenders, truth.", "at": ["pudding", "The Greasy Comet"], "first": "Calls me \"sugar\". She calls the sugar \"sugar\", too. I've never asked which of us was first.", "notes": [["", "She's never written an order down. She's never got one wrong. She's got mine as \"the usual, and a chair\"."], ["pie", "She bakes forty one pies now. One's for the Sheriff. He's not to KNOW."], ["tenders", "Four hundred tenders in the freezer. She said, \"For a rainy day.\" It'd have to rain for a year."], ["lasttender", "She put a bell on the tender basket. It's for me. It's a nice bell."]]},
	"Dot": {"job": "The Gulp 'n' Go. The restroom key.", "at": ["pudding", "The Gulp 'n' Go"], "first": "The restroom key's on a hubcap. She'll charge you for looking at it.", "notes": [["", "Everything's fifty cents extra. Nobody knows what for. She calls it \"atmosphere\"."], ["pump", "Pump four's helium. She doesn't have a permit. She's got a very high VOICE, on Fridays."], ["falls", "The falls are a garden hose, and Dot pays the bill. She said if I told anybody she'd charge me for it."], ["fedorajob", "She kept the engine running. Four dollars. I've still not paid."]]},
	"Gus": {"job": "Tillery Farm. Forty seven cows.", "at": ["farm", "The barn"], "first": "Doesn't say much. He saw a cow go up. He said, \"Yep.\"", "notes": [["", "He numbers the cows. He knows them all by name anyway. He says the numbers are for guests."], ["dice", "He's a wizard. He knows one spell. It's \"wait\"."], ["ranch", "He says ranch comes from a ranch. It took me three days. He'd have told me. I didn't ask."]]},
	"Regular Steve": {"job": "A regular man. He says so.", "at": ["pudding", "The house with the lamps"], "first": "SHOUTS. Owns a great many lamps. Does not blink on Tuesdays.", "notes": [["", "He mows the lawn with scissors. He says it's \"MORE PERSONAL\"."], ["people", "He stood up in court and swore he saw a six foot cat. It was me. He's got excellent eyes, and no idea."], [">7", "When I got back, he cheered. He's still doing it. Somebody should tell him it's over."]]},
	"Brad": {"job": "Brad Debunks. Forty one thousand followers.", "at": ["pudding", "Wherever the light is"], "first": "Says \"fake\" at things. Says \"bro\" at people. Two of his followers are my mother.", "notes": [["", "He's got a ring light. He's got a SPARE ring light. He's scared of the dark."], ["crunch", "He's CrunchDaddy. He's given nine hundred tenders a rating. He cried at one."], ["room6", "He saw a light when he was nine. I told nobody. I'm telling my file."], ["dice", "He said my one was a twenty. He's never lied about anything else."]]},
	"Lonesome Lou": {"job": "WPUD. Forty minutes of accordion.", "at": ["hill", "The radio station"], "first": "He's on all night. He says it's for the listeners. There are eleven.", "notes": [["squeeze", "There's no record. He plays it by hand. Every night. So nobody has to sit in the quiet."], ["forecast", "His weather's one sprinkler. He lets me do it now. I look up."]]},
	"The Guru": {"job": "Wisdom. Parking validated.", "at": ["hill", "The rock"], "first": "Answers everything with a question. I asked him the time. He said, \"Is it?\""},
	"June": {"job": "Half of a phone call.", "at": ["hill", "The lookout"], "first": "She won't go first.", "notes": [["hangup", "She's never once hung up on Earl. That's not a code. That's a phone bill."]]},
	"Earl": {"job": "The other half.", "at": ["hill", "The lookout"], "first": "He won't go first either.", "notes": [["hangup", "He's been saying good night to June for longer than I've been up. He means it every time."]]},
	"Reginald": {"job": "Hats. At the mall.", "at": ["mall", "The hat shop"], "first": "He measured my head. He went quiet. He measured it again.", "notes": [["fedora", "He sold the whole town a fedora. In one morning. He wouldn't say why. He was giggling."]]},
	"Tammy": {"job": "Tammy's Tenders. Not Hank's.", "at": ["mall", "The food court, on the left"], "first": "Says Hank's are dry.", "notes": [["tenderwar", "She's married to Hank. She throws the sign at him. He throws it back. It's how they flirt."]]},
	"Hank": {"job": "Hank's Tenders. Not Tammy's.", "at": ["mall", "The food court, on the right"], "first": "Says Tammy's are damp.", "notes": [["tenderwar", "He's married to Tammy. He's never been happier. He's never been so covered in flour."]]},
	"Santa": {"job": "Santa. Still.", "at": ["mall", "The grotto"], "first": "It's not December. He's never left the chair.", "notes": [["santa", "He promised to stay until every kid had a turn. I was the last one. I asked for the truth. He gave me a truck."]]},
	"Gary": {"job": "Mall security. Nine years. No crimes.", "at": ["mall", "The fountain"], "first": "He's got a golf cart. It doesn't go. He makes the noise."},
	"The Mattress King": {"job": "Everything must go. It hasn't.", "at": ["east", "Mattress Kingdom"], "first": "Wears a crown. Sleeps in the window. Forty percent off, since his father's day."},
	"The Mattress Queen": {"job": "The other shop. Forty ONE percent off.", "at": ["east", "Mattress Queendom"], "first": "Doesn't speak to the King. They share a parking lot. And a last name."},
	"Desmond": {"job": "The motel desk. Forty rooms. Two rooms.", "at": ["east", "The motel"], "first": "He says checkout's at eleven. Nobody's ever told him what HAPPENS at eleven."},
	"Ranger Pip": {"job": "The falls. All four feet.", "at": ["east", "Pudding Falls"], "first": "Please don't feed the falls.", "notes": [["falls", "She knows it's a hose. She stands in front of the hose. She does it very well."], ["dessie", "Ranger Peg's her aunt. Peg got the lake. They don't talk about who won."]]},
	"Ranger Peg": {"job": "Lake Disappointment.", "at": ["lake", "The ranger's hut"], "first": "\"There's no monster.\" She said it before I'd asked.", "notes": [["dessie", "She drove the monster into the lake. In 1974. In reverse. It's paid for the toilets ever since."]]},
	"The Grand Brim": {"job": "Head of the Order. Bad back.", "at": ["lake", "The grove"], "first": "He's got a bigger hat than me. I'm not UPSET about it.", "notes": [["brim", "The Order's nineteen husbands, taking the weight off. I'm a member. By mail."]]},
	"Todd": {"job": "Camp counselor. Until 1986.", "at": ["lake", "The camp"], "first": "He's got a whistle. He says it's his turn to count, now.", "notes": [["todd", "He wasn't taken. He was hiding. Nobody told him it was over. He won."]]},
	"Carl": {"job": "Mini golf. Hole four's record holder.", "at": ["east", "The golf hut"], "first": "No refunds. No regrets. Nineteen, on a par three.", "notes": [["contest", "He's eaten sixty two tenders. He's never eaten one. They all went to the raccoons."], ["hole9", "Somebody in a tan suit pays him fifty a month for the balls. He's never asked. You don't, at fifty."]]},
	"Madame Ounce": {"job": "Guesses your weight. And the rest.", "at": ["fair", "The scales"], "first": "She guessed my weight. OUT LOUD. She guessed my mother's maiden name too.", "notes": [["guess", "She isn't psychic. She was my mother's hairdresser. Mom talks."]]},
	"Nan": {"job": "Butter. In the shape of things.", "at": ["fair", "The cold tent"], "first": "Sculpts. In butter. In MITTENS.", "notes": [["butter", "The theme was \"Local Treasure\". It was me. I've checked it for microphones. It's just butter."]]},
	"Chuck": {"job": "GOOSE RACES! HOURLY!", "at": ["fair", "The track"], "first": "HE CAN'T STOP SHOUTING, SIR.", "notes": [["geese", "It isn't a race. It's three geese leaving. Goose Four only wants to TALK to them."]]},
	"Mr. Underhill": {"job": "Lives under my basement. In a chair.", "at": ["under", "Directly below me"], "first": "He's been knocking for eleven years. With a broom.", "notes": [["knock", "He's on his ninth broom. I've put a rug down. He sent a thank you note, up the pipe."]]},
	"Odell": {"job": "Says hello at Oodlemart.", "at": ["up_town", "Oodlemart, by the door"], "first": "Eighty four. He retired for one afternoon.", "notes": [["", "He's paid to say \"welcome\". There's a man in Cleveland who counts them."], ["aisle9", "His knees hurt. A whole STORE noticed. They moved an aisle."]]},
	"Rhonda": {"job": "Runs Oodlemart. All of it.", "at": ["up_town", "Oodlemart"], "first": "She asked if I was finding everything. It's a very personal question.", "notes": [["aisle9", "She told Cleveland there was a flood. There wasn't a flood. There was a kettle."]]},
	"Tyler": {"job": "Beans.", "at": ["up_town", "Oodlemart, at the back"], "first": "He's got the shirt. He won't say more than that.", "notes": [["aisle9", "He carried a couch in at two in the morning. Under some beans. He's got a BACK like a horse."]]},
	"Lyle": {"job": "The barber. Dangerous.", "at": ["up_town", "The barber's"], "first": "He looked at my beard, and his hands started moving.", "notes": [["", "Thirty one years, and he's cut everybody in town but me. He says it's not over."]]},
	"Marlene": {"job": "The bank. Both halves.", "at": ["up_town", "First Pudding Savings"], "first": "There's one account. It's mine. It's a dollar twelve.", "notes": [["", "She keeps the money in her purse. The vault's a painting."]]},
	"Monty": {"job": "The Bijou. One film.", "at": ["up_town", "The Bijou"], "first": "Calls me \"sir\". I've started standing up straighter.", "notes": [["", "It's been the same film since 1961. He says it'd be rude to stop it."]]},
	"Noreen": {"job": "Spin Doctor. The laundry kind.", "at": ["up_town", "Spin Doctor"], "first": "She felt my collar, and told me the year.", "notes": [["", "She's got four hundred left socks. I haven't told her what I know. She'd want them back."]]},
	"Gladys": {"job": "The fire department. All of it.", "at": ["up_town", "The fire station"], "first": "Ninety one. She's got a pole. She's got no upstairs.", "notes": [["", "She's put out eleven fires. They were all birthday cakes."]]},
	"Otis": {"job": "Chess. Both sides.", "at": ["up_town", "The park, by the fountain"], "first": "He's lost four thousand games to himself. So he's unbeaten.", "notes": [["", "Black's gone for a sandwich. He's been gone since August."]]},
	"Marjorie": {"job": "Runs the homeowners' association. Under the homes.", "at": ["under", "The office"], "first": "She fined me for BREATHING at an angle.", "notes": [["hoa", "She only ever wanted somebody to trim the roots. Since 1983. Nobody'd asked."]]},
	"Duke": {"job": "The drains. Forty years.", "at": ["under", "The drains"], "first": "He can tell who's flushing. By ear.", "notes": [["gator", "He's got an alligator on the payroll. Linda. She does the Noodle Street clog. With her face."]]},
	"Clarence": {"job": "The railroad. Ninety feet of it.", "at": ["under", "The platform"], "first": "Calls me \"sir\". There's one train. It's never been late.", "notes": [["metro", "It's never been anywhere, either. He says that's how it's never late."]]},
	"Doris": {"job": "Lost and found.", "at": ["under", "The desk with the drawer"], "first": "\"Take a number.\" There's nobody else here. I took a number.", "notes": [["lost", "She had my invitations. The whole bundle. They came down when I was nine. She'd kept them dry."]]},
	"Plorb": {"job": "My examiner. Up there.", "at": ["ship", "The exam room"], "first": "He asked if the table was too TABLEY. He's sorry about all of it."},
	"Vleem": {"job": "Not from here.", "at": ["home", "The plaza"], "first": "Nice handwriting. For a tentacle."},
	"Glorna": {"job": "Somebody's mother. You can tell.", "at": ["home", "Mild Street"], "first": "She asked if I'd eaten. They're all the same. In every galaxy."},
	"Kevin": {"job": "The moon. He's got a desk.", "at": ["moon", "The front desk"], "first": "He works on the moon. He says the commute's murder.", "notes": [["smallstep", "He was there. In 1969. In his slippers. He wasn't saying goodbye."]]},
	"Zib": {"job": "My contact. On the outside.", "at": ["zib", "A basement"], "first": "He's got a radio, and a robe, and a mother upstairs. I've never felt so seen.", "notes": [["human", "He'd never been outside, either. He went because of a picture of me, getting the mail."]]},
	"Jogging Man": {"job": "Jogging.", "at": ["pudding", "Going past"], "first": "He's never stopped. He doesn't know what happens if he stops."},
	"Town Mime": {"job": "...", "at": ["pudding", "In a box"], "first": "He's in a box. I can't see it. That's how GOOD the box is."},
	"Lady With A Leash": {"job": "Walks Duchess. There's no Duchess.", "at": ["pudding", "On the end of a leash"], "first": "The dog's cloaked. She just SAID so. Finally."},
	"Some Kid": {"job": "Why?", "at": ["pudding", "Behind me"], "first": "Asks the right questions. All of them. In a row."},
}


## What he's found out about somebody so far.
static func about(who: String) -> Array:
	var l: Array = []
	for q: Array in WHO.get(who, {}).get("notes", []):
		if knows(q[0]): l.append(q[1])
	return l


static func total(who: String) -> int: return (WHO.get(who, {}).get("notes", []) as Array).size()


static func knows(k: String) -> bool:
	if k == "": return true
	if k.begins_with(">"): return G.chapter >= int(k.substr(1))
	return int(G.cases.get(k, 0)) < 0


static func robot(_g: Game) -> void:
	var ids := Cases.LIST.map(func(c: Dictionary) -> String: return c.id)
	for who: String in WHO:
		if not Cast.LOOKS.has(who) and not Extras.table("LOOKS").has(who): push_error("ROBOT FAILED: who's %s?" % who)
		for q: Array in WHO[who].get("notes", []):
			if q[0] != "" and not (q[0] as String).begins_with(">") and q[0] not in ids: push_error("ROBOT FAILED: %s: no case called %s" % [who, q[0]])
			G.cases[q[0]] = -1
		G.chapter = 7
		if about(who).size() != total(who): push_error("ROBOT FAILED: %s has something he can't find out" % who)
