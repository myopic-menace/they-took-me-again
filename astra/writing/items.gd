extends RefCounted

const ITEMS := {
	"pf_compass": [
		"Compass",
		"North. Even in here. How's it getting in?"
	],
	"pf_emergency_whistle": [
		"Emergency whistle",
		"For attracting attention. Still in the wrapper."
	],
	"pf_red_yarn": [
		"Red yarn",
		"Thirty yards. I can implicate the bowling alley from here."
	],
	"pf_thumbtack": [
		"Thumbtack",
		"Found it with my foot. Mark the spot."
	],
	"pf_carbon_paper": [
		"Carbon paper",
		"Mom wrote BUY MILK once. I have her saying it four times."
	],
	"pf_earplug": [
		"Earplug",
		"Left one. I sleep on the other ear. Saves a fortune."
	],
	"pf_tripod": [
		"Tripod",
		"Three good legs and absolutely no excuse for the photos."
	],
	"pf_lens_cap": [
		"Lens cap",
		"Solved the eclipse."
	],
	"pf_lens_cloth": [
		"Lens cloth",
		"Took a whole civilization off the moon with this."
	],
	"pf_blank_cassette": [
		"Blank cassette",
		"Side A is blank. Side B is me checking."
	],
	"pf_milk_crate": [
		"Milk crate",
		"Property of the dairy. Currently head of shelving."
	],
	"pf_folding_chair": [
		"Folding chair",
		"One leg's short. I sit suspiciously anyway."
	],
	"pf_extension_cord": [
		"Extension cord",
		"Goes out the window. Comes in the other window. Long story."
	],
	"pf_kitchen_timer": [
		"Kitchen timer",
		"Counts down to something. I bought it running."
	],
	"pf_pencil_stub": [
		"Pencil stub",
		"Just enough left to underline WHO."
	],
	"pf_graph_paper": [
		"Graph paper",
		"One square per square of basement. I'm out of paper."
	],
	"pf_paper_clip": [
		"Paper clip",
		"Bent into a key by a man who's seen keys."
	],
	"pf_receipt_spike": [
		"Receipt spike",
		"Wanda calls it filing. I call it a warning to the other receipts."
	],
	"pf_rubber_stamp": [
		"Rubber stamp",
		"Says VOID. I've got a whole night free."
	],
	"pf_return_envelope": [
		"Return envelope",
		"Postage paid by the enemy. Put a rock in it."
	],
	"pf_single_tender": [
		"Single tender",
		"Still hot. Whoever did this is close."
	],
	"pf_six_piece_box": [
		"Six piece box",
		"Six little dents in the breading where I counted twice."
	],
	"pf_family_bucket": [
		"Family bucket",
		"Feeds four. We don't have to tell them when."
	],
	"pf_honey_mustard": [
		"Honey mustard",
		"Yellow enough to see from space. I'll eat it under a towel."
	],
	"pf_mild_sauce": [
		"Mild sauce",
		"So mild I apologized to it."
	],
	"pf_hot_sauce": [
		"Hot sauce",
		"My ears can taste this."
	],
	"pf_crumb": [
		"Crumb",
		"Could be from any of nine lunches. Lab's backed up."
	],
	"pf_wet_wipe": [
		"Wet wipe",
		"Tear here. I've torn all around here."
	],
	"pf_spork": [
		"Spork",
		"Two jobs. Mom brings it up."
	],
	"pf_diner_napkin": [
		"Diner napkin",
		"A map on one side. The lake went through."
	],
	"pf_coffee_creamer": [
		"Coffee creamer",
		"Best before yesterday. How'd they know I'd be here today?"
	],
	"pf_sugar_packet": [
		"Sugar packet",
		"Wanda drew a heart on mine. Checking the other tables."
	],
	"pf_decaf": [
		"Decaf",
		"Somebody went to a lot of trouble to make brown water again."
	],
	"pf_soup_lid": [
		"Soup lid",
		"Little hole lets the smell out so you follow it home."
	],
	"pf_pickle_spear": [
		"Pickle spear",
		"Free with lunch. Eleven dollars if you count the lunch."
	],
	"pf_frozen_waffle": [
		"Frozen waffle",
		"An aerial view of a very organized town."
	],
	"pf_ice_tray": [
		"Ice tray",
		"One cube left. Somebody in this house knows the law."
	],
	"pf_foam_cup": [
		"Foam cup",
		"Bite marks match mine exactly. Keep looking."
	],
	"pf_trick_candle": [
		"Trick candle",
		"We buried it lit."
	],
	"pf_lunch_bag": [
		"Lunch bag",
		"My name on both sides. Mom knows I approach from the rear."
	],
	"pf_rain_fedora": [
		"Rain fedora",
		"Water rolls off the brim and down my neck. As advertised."
	],
	"pf_felt_samples": [
		"Felt samples",
		"Midnight and Deeper Midnight. I can tell. Give me a minute."
	],
	"pf_hat_stretcher": [
		"Hat stretcher",
		"Seven to seven and a half. Think bigger thoughts in stages."
	],
	"pf_brim_brush": [
		"Brim brush",
		"Gets dust off without disturbing the angle."
	],
	"pf_chin_cord": [
		"Chin cord",
		"For high winds and low doorframes."
	],
	"pf_hatbox": [
		"Hatbox",
		"Looks empty from above. I'm wearing the contents."
	],
	"pf_feather": [
		"Feather",
		"Too much, I thought. Then I saw myself in a car window."
	],
	"pf_hat_mirror": [
		"Hat mirror",
		"Shows the back of my head. First time we've met."
	],
	"pf_sweatband": [
		"Sweatband",
		"The only part of the operation turning a profit in salt."
	],
	"pf_price_tag": [
		"Price tag",
		"Leaving it on till I'm sure this is who I am."
	],
	"pf_clip_on_tie": [
		"Clip-on tie",
		"Comes off in a struggle. Also in a breeze."
	],
	"pf_dress_sock": [
		"Dress sock",
		"Black. For court."
	],
	"pf_white_socks": [
		"White socks",
		"Fresh from the dryer. I'm walking like a rich man."
	],
	"pf_sandal_buckle": [
		"Sandal buckle",
		"Little metal detector for the top of my foot."
	],
	"pf_spare_button": [
		"Spare button",
		"Sewn inside my coat where I can't use it without doing damage."
	],
	"pf_coat_belt": [
		"Coat belt",
		"I tie it behind me. Makes the coat look like it has hands."
	],
	"pf_poncho": [
		"Poncho",
		"One size fits most of me."
	],
	"pf_bowling_towel": [
		"Bowling towel",
		"Mom's initials. My fingerprints. Better get this back."
	],
	"pf_shoe_horn": [
		"Shoe horn",
		"Gets me into both shoes. Same end. Clever."
	],
	"pf_pocket_lint": [
		"Pocket lint",
		"Dryer missed a spot so I took it with me."
	],
	"pf_gate_key": [
		"Gate key",
		"Gus keeps it under a rock marked NO KEY."
	],
	"pf_hay_sample": [
		"Hay sample",
		"One straw. I got the whole stack looking for the needle."
	],
	"pf_cowbell": [
		"Cowbell",
		"No clapper. A stealth model."
	],
	"pf_fence_post": [
		"Fence post",
		"Both sides say KEEP OUT. Where do I stand?"
	],
	"pf_corn_silk": [
		"Corn silk",
		"Blond. Brad's got some explaining to do."
	],
	"pf_egg_carton": [
		"Egg carton",
		"Twelve holding cells. One escape tunnel. That's the handle."
	],
	"pf_barn_thermometer": [
		"Barn thermometer",
		"Reads FINE. Gus painted over a number."
	],
	"pf_garden_hose": [
		"Garden hose",
		"Runs cold for a minute, then hot, then a spider."
	],
	"pf_lawn_chair": [
		"Lawn chair",
		"Leaves a map on your legs. Get a pencil before you stand up."
	],
	"pf_birdbath_plug": [
		"Birdbath plug",
		"Turns out I bought a very small sink."
	],
	"pf_porch_bulb": [
		"Porch bulb",
		"Motion sensitive. I waved till it liked me."
	],
	"pf_welcome_mat": [
		"Welcome mat",
		"Reads WELCOME from out there. From in here it's in code."
	],
	"pf_door_chain": [
		"Door chain",
		"Lets in exactly one eye and a sales pitch."
	],
	"pf_house_key": [
		"House key",
		"Under the fake rock. Fake rock's in the safe."
	],
	"pf_storm_window": [
		"Storm window",
		"One pane between me and weather with a name."
	],
	"pf_paint_chip": [
		"Paint chip",
		"Basement Mist. They sell it upstairs for thirty dollars a gallon."
	],
	"pf_plunger": [
		"Plunger",
		"Has its own little room behind the toilet."
	],
	"pf_drain_hair": [
		"Drain hair",
		"Long. Brown. Tied back. Let's keep this in the family."
	],
	"pf_soap_sliver": [
		"Soap sliver",
		"Too thin to use. Too slippery to throw away."
	],
	"pf_bath_towel": [
		"Bath towel",
		"Found on the floor in the exact shape of a man getting yelled at."
	],
	"pf_library_card": [
		"Library card",
		"Photo taken before the hat. Good luck proving anything."
	],
	"pf_index_card": [
		"Index card",
		"SEE OTHER SIDE. I have. It's a hell of a system."
	],
	"pf_date_stamp": [
		"Date stamp",
		"I can make it Friday. I can't make anybody go home."
	],
	"pf_microfilm": [
		"Microfilm",
		"A whole year of local news. Fits under my thumbnail with room for sports."
	],
	"pf_bookmark": [
		"Bookmark",
		"Page twelve. I've been here so often it falls open in self-defense."
	],
	"pf_town_map": [
		"Town map",
		"YOU ARE HERE. I moved. Still says it."
	],
	"pf_parking_ticket": [
		"Parking ticket",
		"Eight minutes over. That's their version of the eight minutes."
	],
	"pf_crossing_flag": [
		"Crossing flag",
		"Traffic stops when I hold it. The power's awful."
	],
	"pf_lost_dog_flyer": [
		"Lost dog flyer",
		"Answers to Buddy. So do I if a guy sounds mad enough."
	],
	"pf_bus_transfer": [
		"Bus transfer",
		"Good for an hour. Next bus in seventy minutes."
	],
	"pf_quarter_roll": [
		"Quarter roll",
		"Laundry or one important phone call with twelve wrong numbers."
	],
	"pf_phone_book": [
		"Phone book",
		"Somebody circled Plunkett. In my pencil. Oh."
	],
	"pf_disposable_camera": [
		"Disposable camera",
		"Twenty seven chances. Twenty six if you want to know if it works."
	],
	"pf_flash_cube": [
		"Flash cube",
		"I can blind the whole intersection if I pace myself."
	],
	"pf_floppy_disk": [
		"Floppy disk",
		"Labeled TAXES so nobody opens it. Please don't let it be taxes."
	],
	"pf_mouse_ball": [
		"Mouse ball",
		"Removed for cleaning. I miss being able to point at things."
	],
	"pf_keyboard_spring": [
		"Keyboard spring",
		"From the space bar. I should've seen it coming."
	],
	"pf_modem_manual": [
		"Modem manual",
		"Page one says to go online for help. I'll wait here."
	],
	"pf_padlock": [
		"Padlock",
		"Still locked. They took the shed."
	],
	"pf_spare_key": [
		"Spare key",
		"Says IF FOUND CALL MOM. She'd like that even if I don't find it."
	]
}
