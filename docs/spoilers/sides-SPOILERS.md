# Around town (game/extras/sides.gd, and one sd_*.gd for each)

Small things that are going on in the streets. Nothing else needs them, they aren't cases, and most have no arrow: what he knows
is in the corner and in The Files, under AROUND TOWN, in his words.

- One new one turns up 200 seconds or more after the last ended, or after 400 if he has not come across the one that is out (three at most).
  Nothing new while two are unfinished.
- To add one: a file with `const SIDE`, `can(p)`, `note()` and `got()` (see the top of sides.gd). `can` says no until everything it
  needs is on the map, so none can be begun that can't be finished. Give it the next `n`. Its robot plays it, and `sides` checks its page.
- `door(s, lot)`: a mission may answer a front door that doesn't open, before hs_lots.gd does.
- They pay $10 to $25, once, and no credibility. What he gets is something that stays in town.

## 1. Whose Dish Is This? (sd_dish.gd)
A casserole dish by his mailbox. Everybody it's been to knows who had it before them, by what's in their yard. Six doors, dealt from
the map as it is, each a street or two from the one before, none with something out front that anybody else on the street has. After
two wrong doors (one on Gentle) he works out which way it is, and how far.

It's been going around since October 1994, never once empty. It's Mom's. She made it for a neighbor with a bad back, the week Dad
went out for solder. He gives it back, not empty (three ways), and she sends it straight out again. From then on it's on somebody's
step, a different one every fifteen minutes.

## 2. Somebody's Painting The Hydrants (sd_hydrants.gd)
Six hydrants painted as a duck, a bee, an astronaut, a cat, a penguin and the Sheriff, all within a few minutes of home. The paint on
the road goes toward the nearest one he hasn't seen. Each is a dot on his map. The sixth opens the map, and the dots are a face with
one eye. The other eye goes on the plain hydrant on Butter Street, and nobody says so unless he's slow (45 seconds on Gentle, else 110).

The fourth one he finds is still wet, and he leaves a perfect handprint on it (`hand`). Gladys leaves it on, and Tansy saw him hide it.

He waits there till dark. It's Gladys, 91, the whole fire department. Tansy, 11, on Biscuit Street, came off a trampoline and has eight
weeks in bed by the window. Asked what she could see from it, she said "hydrants". Gladys's hand is stiff, so he paints the last (three to
pick from). In the morning he tells her "the Department" did it. She keeps a log, and he's in it. After that she has reports for
him, two knocks in three. The dots stay on his map, and the hydrants stay painted.

The places only make a face on his map, which is seen from the corner. The robot checks that they still do.

## 3. The Handle Points The Way (sd_ladles.gd)
Nine chalk ladles on the sidewalks, from Gravy Boulevard to Last Street. The handle points at the next one, a street or more off, and
there's something in every bowl. One has a pickle in it and is crossed out. At the end is the lodge, and the slot in its inside door
(landmarks.gd) asks two things: what goes in first (the onion), and what never does (the pickle). It's all on the mission's page, and
he can try again as often as he likes.

The Loyal Order of the Ladle gives supper to anybody who's short that week. It's at six, so if he's there at any other hour he waits for it. Under a banner nobody came. As a secret society, thirty
came the first week. He sees somebody he knows in there, and says he didn't see anybody, which is the oath. The door stays shut to him,
Percy Ludlow comes out. Afterwards every other knock on the slot is Percy's, and the rest are what they always were.

From the fifth ladle on somebody's behind him: a man with a spoon, then a woman with a napkin on, then a man with a bowl on his head. They walk
where he walked, and look at a hedge when he stops. He thinks they're the worst tail in the business. They need the supper, and they've
been walking past the ladles all week, waiting for somebody who looked like he knew where he was going.

## 4. A Stand For A Stand (sd_stand.gd)
Some Kid's lemonade stand on Maple Street has been shut for want of a permit, and he's under the table. City Hall (Roberta) wants the
hospital's stamp, the hospital (Nurse Ginny) wants a stop number from the bus station, and the bus station (Virgil) wants City Hall's
permit. He sees it goes in a circle once he's asked all three, in any order. Then each can be talked around, by one word on its form:
people don't STAND at it if there's a chair, it isn't SOLD if it's free with a jar next to it, and nobody WAITS if there's only one chair.
A wrong answer costs nothing. The stand opens, and stays: he can have a cup there, and the three from the offices have been by.
- The man with the clipboard comes back to watch, and Roberta, Nurse Ginny and Virgil all turn up at once. Two people standing still is a bus stop, so nobody may (`Moving`). Then he sits down.

## The Key To The City (sd_key.gd)
A big key in the City Hall fountain, with a tag. It doesn't fit any shut door in town (he may try five, three on Gentle): it has no teeth,
and a square hole in the end. It fits a peg behind a little brass door in the wall of City Hall. Ansel, at the clock shop, knows it at
once: his father wound the clock with it every Sunday for forty-four years. The last time, he came home laughing and said he'd tell Ansel
why at breakfast, and there wasn't one. He'd thrown the key in with a wish by mistake. The wish was that Ansel would be on time.

Ansel's early, for once. Norb winds: twelve turns, not thirteen, counted in his head while Ansel says numbers (marks show after two misses,
or on Gentle). Then nobody knows what time to set it to, because every clock in town is set by another one. Norb does: the man on the
short wave. He'd thought it was a code. From then on the clock on City Hall is right, and strikes the hour if he's near.

## Sixty-Four Years (sd_lodge.gd)
Everett's ask, Dec 25 2026: the lodge as a source of conspiracy theories. It comes once the ladles are done. The supper's from 1968 and
the lodge is from 1904, so what were they doing for sixty-four years? Percy never asked. Three theories, in any order:
1. They don't get old: four portraits of the same man. Only the ladle changes. The Grand Ladle was never a man, it's the ladle.
2. They built the town: five brass studs, one to a street, in a line from the lodge to Maple Street. On the map it's a ladle with Norb's
   house in the bowl. Read in order, they're how to get home after the punch.
3. They're everywhere: things left in four of the nine hats. He asks people "What goes in first?" Pastor Faye, Virgil, Gunnar and Alma say
   "an onion". They all inherited the hat, and nobody told them what it's for.

Then the minutes. They'd agreed it was a secret, and Walter asked what the secret was, and they put it off for sixty-four years. In 1968
somebody said there were folks without supper, and Walter said, "Is that it, then?" Norb gets the tenth hat, on a nail. The last line is
about the door past the kitchen: "It likes it shut." **Nobody ever finds out what's behind it, and nothing should say.** After that Percy
hears a new theory each time (eight of them).

## Four Seconds Left (sd_four.gd)
Delmar Fitch sits on the bench at the football field. In 1972 the fog came in on the last play, at 0 to 61. He ran the ball in, nobody saw,
and they told him it was the weather. He left his lucky spoon in the ground two steps past a goalpost, and by Monday there was new grass on it. He doesn't know which end it was. Three people heard
him go by: Morty (back to the school, feet went to his right, so east), Roberta (on the scoreboard's ladder, the east end) and Darlene (on
the bleachers side, and it was the OTHER post that rang, so south). That leaves the southeast post, `sd_post3`. One wrong dig is free, then
he has to ask somebody. Then the kick after: line it up against the wind. The scoreboard says 7 to 61 with one second to go, for good.
Delmar won't have the last second played, so nobody's lost.

## The Misprint (sd_misprint.gd)
Five yellow boxes in five streets, each with one old paper with one wrong letter: S, O, R, R, Y. Rosalind Tibbs sets the type by hand. In
1961 she set an ad, "A. MEET ME AT THE BUS. SUNDAY, NOON. V.", as "BUST" (Ezekiel's statue was only a bust then). V. is Virgil, who waited at
the bus till Monday, so they had him drive it. A. is Alma, who waited by the bust in the rain. Norb sets a correction (type is backward).
They both read it, and each goes to where the other one was. He tells the first he finds to stay put, and fetches the other.

## Flowers For Whoever (sd_whoever.gd)
Greta's knee is bad, so Norb takes the Thursday flowers to the graveyard for Gunnar. The cards don't say who for. Harold Beem: poppies. Doris
Pell: daisies. Opal and Edie: ferns. J. Moss: sunflowers (it's sand from the beach). Bernard Baker: tulips. The sixth is for whoever, and goes
on the stone with no name, and he writes the card. Greta's paid for it for thirty years out of Gunnar's sandwich money. She never would say, till he asked her today, half asleep.

After five bunches, Harold's and Doris's are swapped behind his back. He puts them back, and they're swapped again at once, so he hides behind
the angel. It's Mrs. Beem (Harold's wife) and Mr. Pell (Doris's husband), next-door neighbors for thirty years, still fighting over a window box
and a roof. He settles it one of three ways. It won't stay settled. `sw` 0 to 4 is how far it's got; a save past the last bunch counts as 4.
- At the end there's a seventh bunch, which goes home with whoever carried the rest. "I'm WHOEVER."

## The Dog Knows The Way (sd_dog.gd)
Colonel walks himself, with the leash in his mouth: pet shop, butcher's (ten after ten, one bone), fire house, a bench with room left on it,
and the window at Golden Hours. The dog won't set off till ten, so the clock is put to ten when Norb begins. It's Harlan's walk. His hip went, and dogs can't live there. Norb signs Colonel in as a visitor.

## Where She Stood (sd_stood.gd)
Clement Abernathy, on the bench in Pocket Park, has five of his late wife's photographs, and she never took one of him. Each is made from the
real town by a second camera (`_take`), so it always matches. All five have a small man with a hand-painted yellow umbrella. Norb counts
them as one more spy each time (five men, one umbrella supplier, a training program), until the last one. It's Clement. They're all of him. If a building in SHOTS moves, move the shot with it.

## Career Day (sd_career.gd)
Ms. Whitlock needs somebody for Career Day, through the fence of the elementary school. He needs a slip signed by a parent or guardian. Three
children ask questions. Two of them ask "why?" until the only thing left is "I don't know". The third has been listening, and says yes, he
does know. From then on they give him reports.
- Then all three have something to report, and he has to pick a hand before it's forgotten (`Hands`).

## Everybody But You-Know-Who (sd_him.gd)
Only after the last case (`G.flags.party`), and five missions. It's a sequel to the surprise party: they surprised him once, and they've
learned. A note on the ground by his mailbox: "WEDNESDAY, EIGHT O'CLOCK. EVERYBODY BUT YOU-KNOW-WHO. NOT A WORD TO HIM." He asks three people he's helped, who are
all terrible liars, and writes down what this poor guy is like. He reads it out to his mother, and slows down as he hears it. It's him.
The place is in the pencil on the backs of the notes: Pocket Park. He hides in the bush. It's a thank-you, with a banner that says THIS IS
NOT A PARTY, and they're having it without him so that he won't have to come. There's a chair by the gate that he can turn around. He stays
four minutes, or more. The chair stays in the park for good.
Sixteen notes were printed and sixteen are accounted for. His is one over, and it says GO ON, in handwriting he doesn't know. **Nobody says
who.** `"ahead"` in SIDE lets it come out as soon as it's earned, before the wait for the next mission.

## Six Ducks, Please Count (sd_ducks.gd)
A farce, on purpose: nobody's lonely in it. The county's coming to count the ducks in Pocket Park at noon. Under six and it's a puddle, and they
send a man with a plug. Lambert's real, the other five are pine, and the Park Keeper has put down six since 1998. Norb's delighted: it's a real
cover-up, and he's in on it. He finds somebody who can quack (Mom, Wanda or Some Kid can; the Sheriff says he can't, and Mrs. Hendershot does an
owl). Then he sits in the reeds up to his hat and pulls the strings (`Strings`). Inspector Crisp has read everything about ducks and never seen
one. He counts seven: the seventh's Norb's hat. He puts a ring on Norb's thumb. His own cap blows in, he takes it for an inspector sent to check on
him, and salutes it. Lambert gets in the cap. (The first time he reads the sign afterward, there's an egg.) The sign says AND ONE LARGE for good, and Norb has to be there every spring.
**Number four bobs by itself, and its string never reached. Nobody ever explains it.** The game shows it: string four stops short.

## Left Standing (sd_ticket.gd)
The second farce. There's a parking ticket on a meter outside the library: "VEHICLE: LARGE. BLACK. MAKE: PLUNKETT." He stood there for two hours and
ten minutes. Only a vehicle can contest a parking ticket, so to prove he isn't a car he has to become one: Dot inspects him (`Inspection`), and
screws a plate to his coat. At City Hall Roberta has looked up who wrote this airtight law. It's the Plunkett Rule. He wrote in nineteen times,
about a van. Officer Tweed puts a boot on him in the lobby. The way out is the line he left himself ("unless its engine's running") and what's
on Dot's sheet: he idles a little high. He hums. He keeps the plate, for the drive-thru.
Then he looks at the meter. It's paid till 2041, in dimes. **Nobody ever says who.**

## Opinions (opinions.gd)
Two lines each about 34 places that are only there, said on the way past (at most one every 130 seconds) or standing about. Nothing to follow.

## And Then It Stops (sd_knock.gd)
A sign on Biscuit Street: "WHOEVER IS KNOCKING AT NIGHT: PLEASE FINISH IT." Every night somebody knocks "shave and a haircut" on the pipes, without the last two, and the whole street lies awake waiting.
- After 8:30 PM Brad's by the sign, whispering, for a video called "It's Only Pipes". He comes along, more scared than he says.
- It's played by ear. It only knocks while Norb stands still. The word for it (TOK) hangs on the side it came from, in capitals when it's near, in brackets when it's far, and Brad says whether it's louder or quieter than the last time. No arrow. After 100 seconds (45 on the easiest level) the hint says which way.
- It comes out of a bathtub in a yard. He knocks back (`Answer`: copy its rhythm, and at the end do the missing two). Then he does two, and they hear four: there are TWO of them. The sign had said so all along ("There ARE two more, a long way off." "You're dreaming, Nell.").
- The five: Roxanne, Biscuit Street, who talks too much. The two: Kip, Noodle Street, a terrible liar ("This is the machine. Beep."). They were next door neighbors and have been at war for six years. He moved four streets to get away from it, and still can't leave it unanswered. She can't hear him, thinks he's quit to spite her, and does it louder. Either can be found first.
- Kip comes along in his pajamas ("They're running pants"). At her door she does the five, and he can't not do the two. They shout. Norb makes a rule, one of three. "It's very quiet." "Sounds awful." "It's AWFUL." There's pie.
- Brad says there's nobody behind his own wall, only a garage. Norb knocks five on the spot, and Brad does two.
- In bed, Norb does the five on the pipe over his bed, as he does every night, and Mom does two on the floor. He'd always thought it meant turn it down. He does it again. Two from Mom, and then two more. "Mother? Was that YOU?" "The first one was, sweetie." The other two are never explained.
- $15 from the street, "FOR THE SLEEP". The sign says THANK YOU afterward, and "I TOLD YOU. NELL."

## Return To Sender (sd_sender.gd)
A slip by his own mailbox: a package, held at the post office for eighteen years, to N. Plunkett, from N. Plunkett. When he was sixteen he mailed it to himself, with a note: "DO NOT GIVE THIS TO ANYBODY CLAIMING TO BE ME. THEY'LL BE VERY GOOD."
- Why now: the note also says to send him a slip when he's thirty-four, he'll have it all figured out by then.
- Odessa goes by the note. So he can only have it if he's not him. He takes a false mustache off a wanted poster in there, has to go outside with it, and come back in.
- He'd thought of that, too. She reads out a list of wrong facts, and he mustn't correct one (`Tongue`: hold to keep it in, let go to breathe. The last is "Nice fedora."). Three goes at the most, and then he passes anyway.
- He passes. So he isn't Norbert Plunkett. So it isn't his package.
- The way out has been on the slip from the start: refused mail goes back to the sender. He refuses it, and then he's the sender. His notes don't say anything about the sender.
- In it there's a very rude questionnaire. Do we live at Mom's (then does she still do tenders on Fridays, then don't you dare move), do we have a car (lame), have we ever lost an argument ("YOU JUST LOST ONE TO A SIXTEEN YEAR OLD").
- He mails the next one to himself at fifty-two. Odessa puts it with the other one. There's one there already, in his own handwriting, only better: "YOU HAVEN'T SENT THIS YET. LEAVE IT ALONE." Never explained. $10, "FOR A CAB, IN CASE YOU'RE STILL HIDING".

## Somebody Took The Paper (sd_paper.gd)
On Maple Street, by the statue, by day. Norb won't pick up a piece of paper that's face down on a green bench, so he sits on it, and it's gone.
- It's stuck to his back, and so are four green stripes. Everybody he asks has seen the man who's got it: big, black coat, a hat. "He's dressed as ME."
- All three of them have stripes too. (The kid has three. He's only small.) It isn't an organization. The sign said WET PAINT, he walked off with it, and then
  everybody sat down.
- The small game (`Behind`) is getting the sign back to the bench with his front to whoever's looking.
- He leans on it, so as to look natural, and gets away with it: "There's not a MARK on me." It's printed on his coat, backward. Mom reads it out: "Who's Tew Tniap?"

## One Hour Owed (sd_hour.gd)
The middle school calls Norb's name over the loudspeaker. He still owes an hour of detention from seventh grade, for ringing the bell in the middle of a test. He never did.
- Mrs. Crisp, the vice principal, has five desks out on the grass. Brad, Officer Tweed and the man with the ladder owe an hour as well. Regular Steve saw the chairs, and felt guilty.
- He passes four notes (`Pass`: hold to pass it, let go when the chalk stops). There was a test, and nobody ever got it. Miss Frye went out at 10:02, and the bell rang
  at 10:10. Miss Frye married a Crisp.
- Then he puts his hand up. Blaming Brad or Steve gets an answer, and another try. It was her first week, and she'd left the test on the bus.
  She called him back because the old book has to be signed off, and she couldn't sign his line. She hoped somebody would put a hand up.
- So it's her hour. Somebody's got to sit with her while she does it. "Can I ring the bell?" "...ONE time."

## Copy That (sd_radio.gd)
Norb says somebody ought to turn a gnome around, and his coat pocket says "Copy that." There's a walkie talkie in there, with an 8 on it.
- There's an organization, and it takes orders from One, who nobody's ever seen. Five (Big Lorraine) minds a cone, Three (the Birdwatcher) writes down
  everything One says, and Two and Six (the Petersons) are best friends by radio, twelve feet apart. Any order, by day.
- Whatever Norb grumbles gets done: the gnome's turned around, the cone goes on the statue's head, the flamingo gets forty friends, and the Petersons get told.
- At the statue he sends for everybody, and says "Nobody MOVE", and nobody does. He's One. The button's stuck on his. They've heard everything since Tuesday, the singing too.
  The player can give a few orders.
- They're Some Kid's. Nobody'd play, so he put them in people's pockets. There's no One: One's in the pond.
- The small game (`Quiet`) is the walk home without saying anything. Whatever gets out, they do. The lid goes on. "And THAT'S the end of that." "COPY THAT."

## The Same Boat (sd_boat.gd)
A painting's been thrown out, near the library. There's a lantern on the boat in it, and it blinks. It's 1 of 5, "for waiting rooms".
- Post office: nearer, and seven people looking this way. One's waving. City Hall: suitcases, and a map. The dentist's: at the dock, and somebody's holding a card
  that says 300 MAPLE ST. ("It used to be a bowl of fruit," says Loretta.) In whatever order he goes: the picture's nearer in each one he looks at.
- The last one's in a private home: it's been over Norb's own couch his whole life. There's nobody in it. There are wet footprints, and they go off the edge.
- "Well, I hope they wiped their feet," says Mom. There are seven pairs of wet shoes on the mat. "Norbert? Did you use all the towels?"
- Nobody ever explains it, and nobody should. Look at the one at home a few times afterward.
- The small game (`Glass`) is a reading glass, moved over a dark painting.
## The Other Basement (sd_spare.gd)
There's a light on under Unit 2 at Stow & Go, and a bit of rug sticking out. It's his rug, with the burn on it. He follows it in, and he's in his basement.
- A place of its own, `sd_spare`. It has his wallpaper and floor, whatever he's done to the real one lately (Paint.now). He needs three of six things that are wrong
  with it: the tape's too neat, the grape's fresh, the label's in pencil, the bed's made, the poster was two for five dollars, and there's a blue cup he hasn't had since
  he was five. All six point at Mom: she writes in pencil, and somebody's always made his bed.
- Then he lays it over his own, in his head (`Same`: which one's different? No clock. After two misses, or a while, the right shelf glows).
- Somebody's coming, and there's a basement with no Norb in it, so he sits down and he's the spare Norb. She dusts him. "Sit up, hon. You'll crease."
- It's the spare. He lost a blue cup when he was five, and didn't drink anything till Friday, so ever since then she's bought one of everything to keep. "You think
  they're REAL?" "I think you'd want your chair." There's no spare of her. That one he'll have to look after.
- Home. Eleven cans, and one grape. It's a fresh one. "(Which one am I IN?)"
- He can go back in whenever he likes. The string on the spare Board joins the Moon to the pharmacy, by mistake. Nobody follows that up.
## Who's Asking? (sd_echo.gd)
Up in the northeast (Butter and Waffle Street, past Ladle Lane) there's a scenic echo, with three signs. He shouts "WHO'S THERE?" and it
says "WHO'S ASKING?" At each sign he picks something to shout, and then counts how late it comes back (`Late`): that's a circle on his
map. All three go through one house, Harriet's, on Waffle Street by Grater Lane. Out before that and playing fair: the sign gives the
echo's HOURS, there's a brush, celery and a telephone in it, and the brass horn is in her front room for anybody to see.

There never was an echo. It's flat out there. They put the signs up in 1931, people wanted their nickels back, and the town hired one. It
comes with dental. Norb was right, and she says so, twice. Her second coat's drying, so he does a shift on the horn (`Shift`): what they
say, for as long as they say it, and no facts. The last is Brad, and he has to agree with him. Then she goes out to hear it from the
front, he shouts back that the wall's still wet, and something farther out says "still wet" as well. It isn't her, and it isn't him.
Lou does weekends (so daily.gd's late echo stands), and Lou's at the dentist. Nobody ever finds out. The signs still work, with all three.

## Wide Awake (sd_awake.gd)
A bed on a lawn on Syrup Street (northwest). Only at night (9 to 5): Arnie's up because of a light that goes around, and every time it does he
puts a band on his ball (TWANG). Bernard at the lighthouse only turns it when he's up, and he's up because the phone rings: somebody wants to
know the tide, for his landlord, and there's bubbling. That's Cecil, on the far east side. The fish is up because of a typewriter. That's Floyd,
in the northeast, and he's up because of a noise that goes twang. Nobody started it. It's a circle around the whole town, and it's on his map.

They have to stop all at once, so he goes to the old radio station on Skillet Road and explains it on the air (`Chain`: each word starts with the
end of the last, and it comes back to LIGHTHOUSE). He means to wake them up to it, and he's put the whole town to sleep. One light's left, on
Maple Street: somebody who heard it all. It's his own basement window. He puts it out, can't sleep, puts it on again, and a long way off
something goes twang. The bed goes in, and the microphone stays.

## Inspected By 9 (sd_slips.gd)
A chair on the sidewalk on Custard Street, on the East Side, with a slip on it: INSPECTED BY 9. He sits on it, and then the slip's on him.
Three more, on Gravy Boulevard, Biscuit Street and Pickle Street, say 12, 4 (SORRY) and 9 again. He thinks there are twelve of them. It's the
Man With A Tape Measure, and nine isn't who, it's when: he likes to be done by nine. Twelve, he slept in. Four, there was a goose.

Norb gets the book: PASS or FAIL for any six of the 23 yards on the East Side, by a time (120 seconds). Late only means "ish". There's a reason
for and against every one (WHY). The tags stay, and whoever lives there writes back, once. He gets asked about the first he failed, and then
he inspects the inspector. His own slip says lean, fine, wobble, fine, and general attitude's been left blank.

## The Slowest Getaway (sd_acre.gd)
Shady Acres, in the southwest. He's looking at a flamingo that's been run over, slowly, and number five parks on his foot, and backs up. Three
doors own up: four inches a night, and don't tell the others. He stands on the empty lot with his back turned (`Backs`: turn around when a house
moves, and not for a curtain, a lamp or a cat), and it's all of them. But they aren't getting farther apart, they're getting closer.

Darlene shows him. They aren't running from anything. There's one bit of shade in the whole of Shady Acres, off the church steeple at ten to
four, and nobody wants to be rude, so they've all been sneaking up on it. Then they see the size of Norb's shadow. He's an acre, and he's a
clock. From then on there's an old coat and hat of his on a beach umbrella out there, and it's just like him, only it doesn't say anything.

## Quiet, Please (sd_fork.gd)
The woman with the basket is on tiptoe on her own lawn on Last Street, in the evening. Her husband's the piano tuner. It's thirty years tomorrow, she's
found the tuning fork he sold to buy her ring, and it's got to be in his piano before breakfast. She can't do it: he knows her step. Norb gets thick
wool socks (they go on over the sandals by themselves when he creeps, for good) and goes in around the back, past gravel and boards that creak.

Somebody's penciled crosses on the quiet boards by the piano, and there's a page in it already. It's the husband. He's sneaking about at night too, writing
down the sound of her coming in at the door, for her. Norb's in the closet while he finishes it. The fork goes in next to the page, neither of them finds
out before the other, and Norb tells her two things: open it together, and tonight, walk normal.

## Nine Rungs (sd_rungs.gd)
The man with the ladder has never been up one: he's scared of heights, and so was his dad. But his dad bolted yellow ladders to four buildings (the library,
the grocery store, the hospital, Consolidated Lid) and left a note: "It's written down. You'll have to go up." Norb goes. There's one word painted on each
roof, and an old paint bucket. In the right order it's SON, IT ISN'T THAT HIGH. Then the man asks Norb to hold the bottom, and goes up all nine.

## Until Noon (sd_noon.gd)
Needs: zinc ($8). The wind's had the pointer off the sundial in the big park. Hester Mott has to know where noon is before the new one goes on, and
noon's when a shadow's shortest, so somebody has to stand up on the dial in the sun, and not move, while she marks the end of his shadow with
spoons. Norb burns, so he can't without zinc. The small game (`Still`) is lost by playing it: everything it says he can press is a trick, the
"YOU DID IT!" as well. A slip costs the bit he's on, and after three at one bit it lets him through.

The old noon line's nine minutes early. A little boy stood in for the pointer in 1992, and he leaned, because there was something round and
shiny up there. It was the sun, and the boy was Norb. The school rings its lunch in by the dial and out by the clock, so everybody's had nine extra minutes since.
He picks: the new pointer goes on straight, or leaning. Either way it's a little tin Norb, traced from his shadow, for good (`hand` on pk_sundial).

## Nothing Down There (sd_mine.gd)
Needs: the miner's lamp ($28), and a crank he has to find. Hazel Grady's husband Wendell worked three years in a coal mine by the old pudding works,
and there's no coal in Pudding Falls. He's left her a note: lunchbox, locker 14. City Hall says there's no mine. Down there: a painted wall of
coal, coal made of newspaper, forty washed mugs, a ledger that's all "COAL: NONE. WAGES: FORTY. CHARGE IT TO ROADS", a tin of soot to put on before going
home, and a timetable of noises. The lockers are behind a gate with no crank. The tool board says Grady had it last, and he was on rocks: it's under all forty.

When the works shut in 1971, the mayor made up a mine so that forty families would still have a Friday, and swore them all to say nothing, because half
of them would've quit if anybody had called it charity. Hazel knew there was no coal, because his shirts were clean. She thought he'd lost his job
and sat in the park all day, and for forty four years she never said, so as not to embarrass him. He really was at work. She used to hear the mine
from her kitchen, and a whistle at ten to twelve. Norb goes back down and does all the noises (`Noises`). The whistle's in Wendell's own writing on
the sheet: "SO SHE KNOWS WHEN." The lunchbox still has the egg salad he said he ate.

## Nobody On The Tape (sd_eyes.gd)
Needs: the telescoping pointer ($60), and it's kinder to somebody with Sneaking 5, the overshoes and the coat taken up. Morris Teague has guarded
the water works for thirty one years, and on Monday it's five cameras and a floor that listens. If one person gets from the door to his chair and isn't
on the tape, they'll have to keep him. Three parts, and he's only ever put back to the start of the one he's in. The front hall: two cameras that swing,
and corners to stand in. The pumps: the floor hears him (`loud`), so he creeps, and stops; and the third camera has the way out and never moves, so he
pushes it round with the pointer. The long hall: two more. Worked out with a search over where and when: there's a way through from nearly any moment, walking or creeping, and none past the third camera till it's turned.

Morris is by the chair, with two coffees. He's heard him the whole way. The tape is twenty minutes of a hallway, and then a man pushing a cup of coffee across to nobody.
So somebody got in, the cameras didn't see him, and the council will want to talk to whoever did. That's only Morris.

## Nobody's Canoe (sd_draw.gd)
Three ways in. Bea Lockhart's car has had first prize in the 1971 firemen's raffle on its roof for forty seven years, because the drum jammed and nobody's
won it. She can't use a car wash. The drum's in the room over the fire station, and Cyril Budge, the committee, sits in front of the door. Norb can hand him a card
that says "BUSY" ($20, no game), talk (he invents answers for a form, and has to give the same ones when it's read back out of order; Small Talk 5 crosses one out and
gives more time), or hide in the coats while Cyril does his rounds (creep from one lot to the next; he hears a step). A failed try puts him back in the street, and he can try any of them again.

Inside the lid: "NO. 212. IT'S MINE. I PUT IT BACK." Cyril drew his own ticket in front of the whole fire department, and said it was jammed so they wouldn't talk. The ticket book
says Bea bought the other four he had to sell. She wanted the canoe. He gives it to her, and he's got the paddle.
## The Picture Desk (sd_desk.gd)
Josephine writes the whole Pudding Post by herself, and her camera fell in the press (it's on page four of every copy). So she puts a card on the
newspaper box in the square for every picture she needs, and Norb takes it. It begins after the three story photos are posted. There are ten, one
at a time, over most of the game (GATE: how many cases he's closed). Each card has three marks: two and she can print it, three and it pays double.
Both ways make a front page, with his own photo on it and his name spelled wrong.

What each wants of him: a pigeon on the statue (stand still and wait), both Petersons side by side (line them up from one end), a sunset (be there when it
touches the ground), City Hall with no line (stand by the door and one forms; from farther back it goes away), the Jogging Man (turn with him),
the kite in front of the sun (stand in its shadow), Duchess looking at the camera (explain something, and she looks round; nobody can see her, so it's a
leash and a collar), the motel sign (at night THE SECOND WIND flickers down to THE END), the water tower (all of it in), and himself (the timer: point,
press, run). On the last, if he stands still, Mom comes out and gets in it too. That's the only one where they spell his name right. It's on her shelf, laminated.

# The four chases (chase.gd)
Two on foot, two on the bicycle. Nobody can fail one for good: whoever gets away stops for a rest near a corner, the hint says which, and the next try is
a little easier (Chase.lost). They pay a dollar or two more for not losing them. No chase starts while something else is going on (Chase.clear).

## Sixteen Years Overdue (sd_late.gd, on foot, "catch")
The Substitute Teacher is reading on Maple Street. He sees the library card in Norb's hat, steps on his foot and runs. He's had "Death Takes The Stairs"
for sixteen years. It stops at page 311, and he thinks he'd be blamed. Ms. Quill has had page 312 all that time, from the floor under the return slot,
so she knows it was the piano tuner and not what he did. The envelope is the page. She closes early to read the rest.

## Do Not (sd_curb.gd, by bike, "truck")
Mom's put out his box about the streetlights. It said DO NOT THROW OUT, and the DO NOT fell off. The trash truck's driver has read every box she's put
out, on his breaks, and has to know who the man on Biscuit Street is, who does everything Norb does. It's his reflection in a store window.

## On A Scale Of One To Five (sd_steps.gd, on foot, "shake")
Small steps behind him that stop one step late. It's the Girl With A Clipboard, with a science fair project on whether people feel followed. It was four
percent until she started going after them for the last question. He gets away and comes up behind her, or she gets all three answers. The pencil isn't hers.

## The Left One (sd_left.gd, by bike, "tail")
A toy car drives off with his left sandal, and he follows it to three open houses. The Real Estate Agent's left shoe went down a storm drain, and she's
borrowing left shoes with her nephew's car until one fits. His does. She sells the house in it.

## Night People (sd_owls.gd, four nights, after nine)
A bus driver whose whole last bus looks left and smiles (it's Norb, in his own window), a living statue who has to go and sneeze (Norb gets on the box, and
mustn't correct anybody), a night nurse who has to be kept awake (facts put a whole ward to sleep), and a baker with squeaky shoes (three doorsteps, creeping). The
cinnamon roll on Norb's own step every week "from Nobody" is from his mother. Afterwards they take turns, one a night.

## On My Card (sd_duke.gd, chapter four on, a closed place)
Twelve overdue books on Norb's card, all about dukes. Ms. Quill did it: a librarian may only have five out, and he's the one person nobody'd ask. She reads
aloud in the library at night, with the voices. The ledger's under her counter. Key: the hollow rock.

## Robbed Backwards (sd_toaster.gd, chapter five on, a closed place)
There are more toasters in Circuit Barn every morning. The night man (the one with too many radios) mends what came back dead. They hired him to "watch the
TVs", and three of them didn't work. Kiran can't ask him, or head office comes to count and finds the hammock. Key: on a peg by the dish.

## The Worst Bowler In Town (sd_gutter.gd, chapter eight on, a closed place)
The Other Peterson practices missing in the dark, so that his brother wins by one every Thursday. One Peterson has been trying to lose to HIM since the spring.
The door's held by a rented shoe, midnight to half past four.

## The Sheriff's rounds (patrol.gd, after three cases, nine till one)
He asks what Norb's doing out. After four reasons he says why he drives around: it's quiet every night, and Norb's the only one who's ever out.

## Mom's Shelf (momshelf.gd)
In the front room, after the first finished side mission. Whatever he brings home goes through the wash in his coat, so Mom's put it out, with a card for each. She
knows more than he thinks (she'd signed the slip before he finished asking), and she never says so. A new mission needs a line in `THINGS` and a shape in `_thing`.
When all of them are on it there's a blank card with a pen by it. That one's his to write, and it's about her. She has it laminated.

## Limit One (sd_limit.gd)
The day out with Mom, and the only one there is. She's got coupons that are limit one per customer, and she's feeding forty people at bingo, so
she needs a man who isn't related to her. She takes Norb. They go to Grommet & Daughter and to Prime Suspects as strangers, in front of people
who've known them both for thirty years, and at Bruno's she can't leave him alone (the small game: let her fix him, and let go before Bruno looks up).
On the way he learns three things about her: the stair she won't have oiled, because it tells her he's home; the sideways chicken she always
takes, because somebody should; and the switchboard, where she joined people up with red cord. Then there's a coupon from 1994 at the back of the book: "ONE
BANANA SPLIT. MOTHER AND SON. BOTH MUST BE PRESENT." It never ran out. He's present. Wanda, who's been told all day that they've
never met, wants proof, and what he's learned is the proof. There's one cherry, and it's limit one per customer.
She goes home when the stores shut, and they carry on the next day. The picture for the album is taken on the line about the cherry. Pays $10.
