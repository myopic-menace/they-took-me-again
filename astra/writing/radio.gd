extends RefCounted

const RADIO := [
	[
		[
			"Gus",
			"That thing over my field is back. Could you play something slow?"
		],
		[
			"Host",
			"You scared, Gus?"
		],
		[
			"Gus",
			"No, it's trying to land. You're giving it a hell of a beat."
		]
	],
	[
		[
			"Wanda",
			"Who's got the blue sedan with the lights on?"
		],
		[
			"Host",
			"You're live across the county."
		],
		[
			"Wanda",
			"Good. Now who's got the blue sedan with the lights on?"
		]
	],
	[
		[
			"Norb",
			"I'm calling anonymously from a secure location."
		],
		[
			"Host",
			"Your mother wants to use the phone."
		],
		[
			"Norb",
			"She can wait. No she can't. Bye."
		]
	],
	[
		[
			"Dot",
			"I'd like to sell a ladder. Twelve feet."
		],
		[
			"Host",
			"Condition?"
		],
		[
			"Dot",
			"I'm calling you from a tree."
		]
	],
	[
		[
			"Brad",
			"I can prove anybody can fake a sighting. Look west."
		],
		[
			"Host",
			"I see two of them."
		],
		[
			"Brad",
			"Two?"
		]
	],
	[
		[
			"Mrs. Hendershot",
			"Your weather man says it's spitting out."
		],
		[
			"Host",
			"Light rain, yes."
		],
		[
			"Mrs. Hendershot",
			"Tell him I washed that window and I saw his face."
		]
	],
	[
		[
			"Kiran",
			"Someone keeps calling the store asking if we carry a current."
		],
		[
			"Host",
			"Do you?"
		],
		[
			"Kiran",
			"I said yes and he screamed LET IT GO."
		]
	],
	[
		[
			"Buckley",
			"Please quit calling in the suspicious van on Maple."
		],
		[
			"Host",
			"Undercover?"
		],
		[
			"Buckley",
			"It's my van. I'm trying to sell it. Mention the seats fold down."
		]
	],
	[
		[
			"Ms. Quill",
			"I found a love letter in the copier."
		],
		[
			"Host",
			"Read it!"
		],
		[
			"Ms. Quill",
			"I can't. Somebody copied the back. It's just two sweaty hands."
		]
	],
	[
		[
			"Dale",
			"You hear that low moan every night at ten?"
		],
		[
			"Host",
			"Yes."
		],
		[
			"Dale",
			"That's me getting out of the recliner. Sorry about the valley."
		]
	],
	[
		[
			"Lou",
			"First time caller. What do I win?"
		],
		[
			"Host",
			"You get to pick a song."
		],
		[
			"Lou",
			"Oh. Put me back in the drawing."
		]
	],
	[
		[
			"Gus",
			"Can a cow enter the talent show?"
		],
		[
			"Host",
			"What's she do?"
		],
		[
			"Gus",
			"Well, up till you answered she was playing the phone."
		]
	],
	[
		[
			"Barb",
			"I'd like to dedicate this next one to my son."
		],
		[
			"Host",
			"What's the occasion?"
		],
		[
			"Barb",
			"He's doing dishes. Keep it long."
		]
	],
	[
		[
			"Norb",
			"A white beam scanned my room and settled on a single sock."
		],
		[
			"Host",
			"What happened next?"
		],
		[
			"Norb",
			"Mom said that one too and turned the hall light off."
		]
	],
	[
		[
			"Wanda",
			"Anybody know a six letter word for a man who won't leave?"
		],
		[
			"Host",
			"Linger?"
		],
		[
			"Wanda",
			"N O R B E R. I'm short a box."
		]
	],
	[
		[
			"Earl",
			"I got a voice in my fillings asking me to turn left."
		],
		[
			"Host",
			"Are you driving?"
		],
		[
			"Earl",
			"I'm flossing. He sounds terrified."
		]
	],
	[
		[
			"Dot",
			"Cancel my ladder ad."
		],
		[
			"Host",
			"You got down?"
		],
		[
			"Dot",
			"No. Got a better offer on the tree."
		]
	],
	[
		[
			"Kiran",
			"We're recalling the glow in the dark alarm clocks."
		],
		[
			"Host",
			"Bad paint?"
		],
		[
			"Kiran",
			"They go off when the lights go out. We made roosters."
		]
	],
	[
		[
			"Brad",
			"Big news. I got my first sponsor."
		],
		[
			"Host",
			"Congratulations!"
		],
		[
			"Brad",
			"You have to say it again. I forgot to turn the camera on."
		]
	],
	[
		[
			"Mrs. Hendershot",
			"There's a man in my hedge with binoculars."
		],
		[
			"Host",
			"Call the sheriff."
		],
		[
			"Mrs. Hendershot",
			"I did. He wants his binoculars back."
		]
	],
	[
		[
			"Norb",
			"Play the tape backwards. You can hear a man asking for help."
		],
		[
			"Host",
			"That was our intern."
		],
		[
			"Norb",
			"Then HELP HIM."
		]
	],
	[
		[
			"Gus",
			"What's the going rate for crop circles?"
		],
		[
			"Host",
			"You got one?"
		],
		[
			"Gus",
			"Got an estimate. Seems high for just laying down corn."
		]
	],
	[
		[
			"Ms. Quill",
			"Please announce that quiet hour has been extended."
		],
		[
			"Host",
			"Till when?"
		],
		[
			"Ms. Quill",
			"Till whoever's listening to this in the stacks finds his headphones."
		]
	],
	[
		[
			"Ruth",
			"My husband and I saw the same shooting star and made the same wish."
		],
		[
			"Host",
			"How romantic."
		],
		[
			"Ruth",
			"We're both at the airport. Separate gates."
		]
	],
	[
		[
			"Buckley",
			"A reminder. You can't reserve a parking spot with a traffic cone."
		],
		[
			"Host",
			"Even an official one?"
		],
		[
			"Buckley",
			"Especially an official one. We're down to a hat and a carrot."
		]
	],
	[
		[
			"Wanda",
			"Who's doing your traffic reports?"
		],
		[
			"Host",
			"My nephew."
		],
		[
			"Wanda",
			"Tell him the backup on Spoon Lane is six men waiting for toast. I'm doing my best."
		]
	],
	[
		[
			"Dale",
			"It's swamp gas."
		],
		[
			"Host",
			"We haven't taken a question yet."
		],
		[
			"Dale",
			"I've got a dentist appointment. Can you put that where it goes?"
		]
	],
	[
		[
			"Norb",
			"I've invented a sauce you can eat in total darkness."
		],
		[
			"Host",
			"Can't you do that with any sauce?"
		],
		[
			"Norb",
			"Please don't run this call."
		]
	],
	[
		[
			"Barb",
			"Looking for a doubles partner. Must own shoes and know when to let something go."
		],
		[
			"Host",
			"Mixed league?"
		],
		[
			"Barb",
			"It was until last Thursday."
		]
	],
	[
		[
			"Kiran",
			"There's a line of people outside waiting for a midnight release."
		],
		[
			"Host",
			"Which game?"
		],
		[
			"Kiran",
			"I locked myself in. They're waiting for me."
		]
	],
	[
		[
			"Dot",
			"Can you say 'you're almost there' real soft?"
		],
		[
			"Host",
			"You're almost there."
		],
		[
			"Dot",
			"Thanks. That got the bolt loose."
		]
	],
	[
		[
			"Lou",
			"How far does your signal go?"
		],
		[
			"Host",
			"Clear to the county line."
		],
		[
			"Lou",
			"I'll keep walking. Tell me when I cut out."
		]
	],
	[
		[
			"Gus",
			"Somebody left a big silver disk in the north pasture."
		],
		[
			"Host",
			"Any markings?"
		],
		[
			"Gus",
			"Says SIDE B. Flip it over with me after work?"
		]
	],
	[
		[
			"Brad",
			"People say I only do good things when somebody's watching."
		],
		[
			"Host",
			"How do you answer that?"
		],
		[
			"Brad",
			"Hang on, there's a lady with groceries. Are we still live?"
		]
	],
	[
		[
			"Mrs. Hendershot",
			"That wasn't thunder. I dropped my button tin."
		],
		[
			"Host",
			"For twenty minutes?"
		],
		[
			"Mrs. Hendershot",
			"I have stairs."
		]
	],
	[
		[
			"Norb",
			"I keep hearing my own voice seven seconds in the future."
		],
		[
			"Host",
			"Turn your radio down."
		],
		[
			"Norb",
			"I knew you'd say that. Hang on. There it is."
		]
	],
	[
		[
			"Wanda",
			"I'd like to thank the gentleman who tipped me a gold coin."
		],
		[
			"Host",
			"Real gold?"
		],
		[
			"Wanda",
			"Real chocolate. I needed that more."
		]
	],
	[
		[
			"Buckley",
			"Whoever took the speed display off Maple, put it back."
		],
		[
			"Host",
			"Any leads?"
		],
		[
			"Buckley",
			"A man called wanting to know if nine is good for a throw."
		]
	],
	[
		[
			"Barb",
			"Can I get a recording of yesterday's show?"
		],
		[
			"Host",
			"Which part?"
		],
		[
			"Barb",
			"My boy called. He laughed like he did when he was little."
		]
	],
	[
		[
			"Lou",
			"I'm at the county line. Can you hear me now?"
		],
		[
			"Host",
			"Clear as a bell."
		],
		[
			"Lou",
			"Well I'm glad one of us knows what's going on."
		]
	]
]
