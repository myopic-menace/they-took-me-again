# SPOILERS: the whole story

Don't read this if you want to play the game first. Don't put any of it in pull requests, releases or pictures.

## The two mysteries

**The aliens.** Norb's mother, Barb, found the door behind Lane 13 in 1989 and brought a casserole. She and Glorna, a Vleem, have been best friends ever since. Both have a grown son in a basement who won't go outside. The abductions are playdates: "enrichment", sponsored by B.P. (Barb Plunkett).

**The town.** Every case ends with a loose end marked N.P. That's Norbert Plunkett. For six years the whole town has tried to throw him a surprise birthday party in the bingo hall, and he's never left the basement. It opens after the main story.

## Steps, in order (story.gd, wednesday.gd)

| Chapter | Steps | What happens |
|---|---|---|
| 1 | wake, pie, parts, tune, exam, waiting | First case, first signal, first abduction (eye contact) |
| 2 | pants, sheriff, camera, job, lecture, paid, buy, photos, post, trust, sneak1, sneak2 | Nobody believes him. A job, a camera, and the trust falls. He finds Mom's Tupperware aboard |
| 3 | cows_look, cow_plan, suit, circle, cow47, lanyard, records, snack | Gets taken on purpose, as a cow. Reads his file. Shares a sandwich with somebody behind a curtain |
| 3, Wednesday | card, plate, bus, beds, coat, blend, gas, reading, busride | The Bureau of Not Aliens, under the mattress stores. They make the swamp gas, and they love his reports |
| 4 | board, bill, tail, bowl, lane13 | Thursday. He follows Mom to the bowling alley |
| 5 | arrive, museum, mild, meet_zib, moms, alarm | The homeworld. Zib is the voice on the radio. The mothers explain. Earth's paperwork has run out |
| 5, the Moon | moonpark, moonlost, moonfuel, moonswitch, moonhome | Glorna's saucer runs out of gas. The Moon is a rest stop, its near side is plywood, and Kevin, left behind in 1972, has a switch for it. Norb turns off the Moon |
| 6 | signs, audit, finish, verdict, after | He goes outside and gets the town's signatures, then "well, ACTUALLY"s the Auditor |

## The Sub-Basement Files (zibs.gd)

Zib tells Norb how he found him, and you play it: z_wake, z_out, z_tube, z_suit, z_film, z_panel, z_stage, z_barb, z_wand, z_call. It opens from the case `human`, after the story. Zib goes to Human-Con (`con`), loses a Human Lookalike Contest to a coat rack, gets a coat hanger from Barb, steals two batteries from the Museum of Man, and makes the call from chapter one. A step with `"hero": "Zib"` is played as him.

## Cases (cases.gd)

Pudding Plaza opens with chapter four. Dad (Walt) has stood in line at Circuit Hut since 1994, and Mom brings him a casserole every Monday (`solder`). Closing that case brings him home: he's at his workbench, and at the party. Norb's hat was his (`trilby`). M.O.M. is Mom (`highscore`).

WPUD Hill opens with chapter four. The accordion record broke in 1983 and Lou has played live since (`squeeze`). Mrs. Hendershot is the pirate, "Ida At Night", with 400 listeners (`deadair`). Norb started the Carol chain letter himself, aged eight (`chain`). Earl and June are in the same car (`hangup`).

The Basement Hour (onair.gd): five shows, one each from chapters 2, 3 and 4 and two after the story. The last is live from WPUD, once `deadair` and `squeeze` are closed; the second listener was Zib all along.

Lake Disappointment (`lake`) opens with chapter four. The monster is Ranger Peg's 1974 parade float (`dessie`). The Order of the Brim is nineteen husbands having a sit down, led by Mr. Hendershot, who isn't dead (`brim`). After the story: Todd has been winning at hide and seek since 1986 (`todd`), and the raccoons only want a plate left out (`rustle`).

Underneath (`under`, through the hatch in the basement) opens with chapter two. Mr. Underhill is the downstairs neighbour and has complained since 1961 (`knock`). Linda the alligator is the town plumber (`gator`). The metro is ninety feet long (`metro`). The Lower Pudding homeowners want the roots trimmed (`hoa`). Lost Property holds the invitations to Norb's ninth birthday, never delivered (`lost`, after the story).

Kevin on the Moon is Mrs. Hendershot's son. She isn't nosy, she waves at the Moon every night at nine (`postcard`, after the story).

Each has a few stops, one question and a loose end. They open as chapters start (`from`) or after a step (`since`). The last one, Bingo Is Cancelled, only opens after the story, so the party is always the true ending.

Added in 0.9: `loaf` (the secret of the meatloaf is ketchup and Mom's hum), `star` (Barb once ate everything, pregnant with Norb), `ranch` (Gus's farm is a ranch), `gasman` (Sheriff Dale answers the phone so Norb isn't alone), `snooze` (Mom checks on him), `shapes` (the shapes say HELP WANTED), `crow` (the crows dress the scarecrow).

The Harvest Fair (`fair`, 0.10): `hatgnome` (the hats are for toddlers; he throws his own, and wins it), `contest` (Carl is a vegetarian, and the raccoons under the table get one each), `butter` (the town voted him Local Treasure), `geese` (they aren't racing, they're running away from Goose Four), `guess` (Madame Ounce does Mom's hair), `spook` (the haunted house is an alien vacation rental), `wheel` (Vern and Ruthie had a fight in 2003 about who would give up first).

Norb For Mayor (0.11, `mayor.gd`, steps `m_*`, from the case `vote` once `mayor` is closed): the cardboard mayor falls over, and by town law whoever knocks him over has to run. Rivals: Brad, and a goose. Agent Taupe offers him one true answer if he drops out, and he says no. The count is a tie, and the last blank vote is his. If he votes for himself he wins, finds the note in the drawer ("IT'S JUST POTHOLES"), and hands the job to the goose. Either way the goose is mayor, and stands in the square from then on.

The Tip Line (0.12, `tips.gd`, the red phone in the basement): a tip is a case with the id `tip`, made up from a list. Any culprit he names is right.

The Abductees (0.13, `mom.gd`, steps `b_*`, from the case `lane89`): Norb's fifth birthday, at the League Final. He's under a table. Barb bowls eleven strikes, goes to the car for his flashlight, and is taken by mistake: they wanted the car. She feeds the crew. Glorna, the boss, only wanted a human as a present for her own boy, who is under a table too. Barb fixes his banner with a stapler (now a god), gives little Zib the flashlight, and gets the crystal from his radio, which goes into Norb's. She throws the twelfth ball home through Lane 13. Little Norb had guessed: if she didn't come back he'd build a radio, find the aliens, and tell them to give her back. The answer to the case is that he was never looking for aliens. He was looking for Mom.

A Day In Office (0.18, `flock.gd`, steps `h_*`, from the case `goose` once `vote` is closed): you play the goose for a day while Norb hides in a bush (and a fern) with a tape recorder. Breakfast on the pond, good morning to four voters, a press conference, the budget, then Mr. Paverly comes to pave the pond, with a contract "signed" by the cardboard mayor. The goose sees off three men called Len, eats the contract, and Norb gets Paverly to fill the potholes instead. At dusk the three geese from the fair go over, heading south. The goose stays, and so does Norb. The bread every morning is from the Sheriff. Norb changes the sign to "NO DUCKS. ONE GOOSE."

The Golden Tender (0.19, `plant.gd`, steps `gt_*`, from the case `golden`, chapter two on): an "aside" (the main story waits at `flags.resume`). Five guests tour Batterby's: Norb, Brad, Regular Steve, Some Kid, Mrs. Hendershot. They drop out one by one: Steve falls in the batter and comes out coated, the kid stays with his breadman, Brad drinks Honest Mustard and admits he's seen three UFOs, Mrs. Hendershot takes over the line. The tenders never got shorter: Norb's thumb grew. There's no chicken in them, only turnip. The chickens are the staff, Batterby is only the face, and Doreen, under his hat, runs it. She offers Norb the factory, and he gives the key back and never tells anybody.

The Small Hat (0.20, `lint.gd`, steps `lt_*`, from the case `smallhat`, chapter three on): another "aside". Mom washed the fedora on hot, Norb leans in after it, the cat sits on the dial, and he's four inches tall. Behind the washer is Odd, a town of right socks: the lefts were picked up one night (by the Vleem, see Mount Sock on the Moon) and send postcards. The fedora is the town hall. King Argyle wants his wife back: Priscilla is the sock on Norb's own left foot. He wears one sock from then on (`looks.one_sock`). Under the bed: Maurice, the monster, who only ever wanted to say goodnight back, and Deborah, a spider who does hats. Mom vacuums on Thursdays. Hot shrinks, cold grows, and nobody in that house ever washed on cold.

Roll For Suspicion (0.25, `quest.gd`, steps `rs_*`, from the case `dice`, chapter three on): another "aside". Norb's lucky die, Old Twenty, is gone, so he gets the four suspects round the table for Basements And Badgers, because nobody can lie in character. The quest is made of what's on the table, and everybody in it who isn't a player is Norb. The Sheriff took it (to have it drilled for a birthday keyring), and can't say why. The dragon, an oven mitt, is killed by Mom putting down a plate of tenders. The last roll is a one, and all four of them swear it's a twenty. Old Twenty comes back: every side is a twenty, and Dad made it.

The Fedora Job (0.26, `heist.gd`, steps `fj_*`, from the case `fedorajob`, chapter two on): another "aside". Norb and a crew (Ms. Quill, Dot, Gus and a cow) break into the county museum to read the label in the First Fedora. The museum is open: it's Late Night Thursday, it's free, the front door was never locked, the guards have been trying to give him a map, and Mom has a key. The lasers are red wool on a motor, the combination is 1-2-3. The label (true): the fedora is named after Princess Fedora in an 1880s play, and was a ladies' hat first. The trilby comes from a play as well. He tries it on. An empty case in the Hall of Hats is reserved for "N.P. TUES."

It's Tuesday. Again. (0.27, `tuesday.gd`, steps `lo_*`, from the case `tuesday`, chapter three on): another "aside". Norb lives the same Tuesday morning five times and decides it's a time loop. It isn't: the town is rehearsing the morning of his surprise party, on chalk marks, with Ms. Quill directing from a bush. Day three he does whatever he likes (thirty six tenders, tells Brad off, drives the Sheriff's car into the pond, draws on the founder). Day five he's nice to everybody, because that's how the films end. On Sunday everyone remembers everything. They tell him it was a fire drill, and he's proud of them.

The People V. My Cat (0.29, `court.gd`, steps `jd_*`, from the case `people`, chapter four on): another "aside". A mounted bass is missing from the county courthouse and Commander Biscuits was asleep in its box. Norb defends him in front of a jury of twelve cats: Mrs. Hendershot wasn't wearing her glasses, Regular Steve saw "a cat" six feet tall in a long black dress, and Norb has to call himself to the stand as the alibi. During the recess the cat leads him to the judge's chambers. Judge Pike took the fish himself, to have it fitted with a speaker so it can sing at the birthday. The jury pushes GUILTY off the ledge.

The Happiest State (0.28, `ohio.gd`, steps `oh_*`, from the case `ohio`, chapter six on): another "aside". Ohioland is a theme park on the homeworld about Ohio, and it's all wrong: the traffic is a ride, the DMV line is the main attraction, the tenders are breaded remote controls. They take Norb for an actor playing Norb, and he comes fourth in the audition. At night he puts the replica of his own basement right, and finds Barb's kitchen next door, perfect. Glorna built the whole park, because Barb only comes on Thursdays. He chips the cup, like the real one. On opening day Barb puts the kettle on in front of two hundred people, and they clap.

The Decaf Incident (0.24, `decaf.gd`, steps `dc_*`, from the case `decaf`, chapter two on): another "aside". The town is asleep on its feet at dawn: Batterby's sent the diner decaf, because it was half price. Norb has the last real beans. Coffee in the face wakes people up. He, Wanda and Ms. Quill fill the big urn, hold the diner door, hook the urn to the fire hydrant, and it rains coffee. Everyone was so tired because they'd been up all night "bowling" (rehearsing the party). The Long Morning is the same thing as an endless-ish survival mode on the title screen, seven minutes from four to nine.

They Go In. They Come Out (0.23, `hair.gd`, steps `ap_*`, from the case `airport`, chapter two on): another "aside". Norb investigates the airport, where every line has two meanings. It is a HAIRPORT: the H blew off the sign in 1996 and has been in the hedge since. The gates are salon rooms, the engines are dryers, the heads are wig stands, the runway is a hair show. Captain Marcel cannot cut the ponytail ("load-bearing"). Norb leaves the H off for Mr. Olmstead, who has been waiting for Denver since 1996. The whole town has its hair done on Monday, for the party.

None Of This Is Real (0.22, `sim.gd`, steps `sm_*`, from the case `notreal`, chapter four on): another "aside", with a glitch look (`stage.glitch`, `glitch.gdshader`). Kiran has made a game about the town. Norb "takes off the headset" and finds the town unfinished: looped lines, a placeholder tree, a stuck car, a sideways cow. He squeezes out through a corner, meets Blorb (the first draft of himself, a cube in the hat), out-explains the Tutorial, and tries every slider in the Options Room. The twist: he only took off his glasses. He was in the game, stood in the shop, for nine hours. Blorb gets put in the finished game, with the good hat. The locked bingo hall was Mom asking Kiran not to show it.

The Last Tender (0.21, `noir.gd`, steps `nr_*`, from the case `lasttender`, chapter four on): another "aside", drawn in black and white (`stage.ink`, `ink.gdshader`; only red and gold are left in). A power cut on karaoke night. Norb plays detective, narrating out loud, and everyone can hear him. The city is the diner, its coat closet, its function room and the car wash next door. Four facts (nose, ranch, hat, a man and three quarters) lead to number three in the lineup, which is a mirror: Norb ate it himself, in the dark, by reflex. Everyone knew. The flag said "RESERVED. N.P.", because it was his anyway; Wanda says it stands for "Not Pork".

The Tenth One's Free (0.36, `study.gd`, steps `ex_*`, from the case `tenth`, chapter three on): Norb gets a stamp card for being abducted, three stamps on it already, and a mat on the lawn to book the rest. Seven experiments: laughter (he's only funny when he stops trying), restraint (don't reply to a wrong man online), manners (two people, one door), memory (why did I come in here), leaving (a Midwestern goodbye), hide and seek (Norb hides so well he thinks they've forgotten him; they were only bad at looking), and the free one, which isn't an experiment. The case's answer: they aren't studying weaknesses, they just want to know what it's like. The eleventh square is drawn on by hand for Tuesday. After the case, the mat plays any of them again (`Study.stand`).

Forty Years Of Showers (0.36, the case `forecast` in `cases.gd`, chapter four on): Lonesome Lou's forecast is always showers because the station's one camera has slipped on its pole and has been looking at Mrs. Hendershot's sprinkler. He'd stopped going outside. Norb gets the job of weatherman, and from then on his own forecast comes up when the weather changes (`weather.gd`, FORECAST). The weather itself: `Weather.due()` decides, from the time played. The very rare kind is nuggets, which he can catch.

The Petty Drawer (0.37, `petty.gd`, the filing cabinet in the Sheriff's office, chapter two on): small crimes dealt out at random. Whoever did it fits both clues and nobody backs up their alibi; one in seven, later on, was nobody on the list (a goose, the wind, Norb). Kept in `G.petty`.

## Chapters seven to nine, after the ending (extras/tv.gd, cover.gd, live.gd)
7. Rex Verity, a TV man, comes to town with a truck and a fake saucer on fishing line. He has read all of Norb's posts. On camera Norb lets slip something true: there's a door behind Lane 13.
8. The town has one night to make the truth look dull: what's behind the lane, a parked saucer, Regular Steve, three tourists. It works, until Zib, who's seen himself called a hoax, walks out in front of the camera and says hello.
9. The live show. Rex lost his brother Greg to a light over a field, and has looked ever since; Greg has been happy on Vleem the whole time. Norb talks on air till Zib's safe, then picks: the truth, a hoax, Pam's box (Rex's own fakery), or the plug. Kept in `G.choices.ending`, and the town is different after each. It can be replayed from The Files; all endings seen are in `G.choices.endings`.

Neighbors (`extras/neighbors.gd`): five stories told a bit at a time by saying hello, about seven minutes of play between bits. Steve's pet potato Dog, who's buried and comes up as fourteen puppies; Wanda's soup is her mother's; Mrs. Hendershot cuts the hedge to see that Norb's light is on, and he builds her a gate; the Sheriff courts Dot in parking tickets; Ms. Quill has Norb read an overdue picture book to children.

The town asks him (`extras/town.gd`): six questions (a statue, the streetlights, the water, the birds, the motto, the week), three answers each. Whatever he says gets done and stays. Later somebody complains, and he stands by it or puts up a "sorry" card.
