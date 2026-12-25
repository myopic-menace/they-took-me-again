# Around town (game/extras/sides.gd, and one sd_*.gd for each)

Small things that are going on in the streets. Nothing else needs them, they aren't cases, and most have no arrow: what he knows
is in the corner and in The Files, under AROUND TOWN, in his words.

- One new one turns up at a time, when he comes into town, 200 seconds or more after the last ended. Never more than two unfinished.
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

The Loyal Order of the Ladle gives supper to anybody who's short that week. Under a banner nobody came. As a secret society, thirty
came the first week. He sees somebody he knows in there, and says he didn't see anybody, which is the oath. The door stays shut to him,
Percy Ludlow comes out. Afterwards every other knock on the slot is Percy's, and the rest are what they always were.

## 4. A Stand For A Stand (sd_stand.gd)
Some Kid's lemonade stand on Maple Street has been shut for want of a permit, and he's under the table. City Hall (Roberta) wants the
hospital's stamp, the hospital (Nurse Ginny) wants a stop number from the bus station, and the bus station (Virgil) wants City Hall's
permit. He sees it goes in a circle once he's asked all three, in any order. Then each can be talked around, by one word on its form:
people don't STAND at it if there's a chair, it isn't SOLD if it's free with a jar next to it, and nobody WAITS if there's only one chair.
A wrong answer costs nothing. The stand opens, and stays: he can have a cup there, and the three from the offices have been by.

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
