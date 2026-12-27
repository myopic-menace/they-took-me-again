# The Bicycle Job

The case `bi_job`, from chapter two on, and everything else about the bicycle. `game/extras/bike.gd`.

The Sheriff has got to the bottom of his drawer: a bicycle, stolen thirty years ago, reported by Norb, in crayon. He was nine. He'd left it by the hedge at home and gone in for a popsicle. It's still in the hedge, which has grown round it. Somebody has taken off the front wheel, the chain and the seat, and left notes for "the thief" that say where each of them is: under some beans, round a gate, and under a gnome. The notes are in crayon, and the I's are dotted, and they're capitals. He decides that somebody has been studying him.

It was him. He'd read a book about bicycle thieves, so he took it to bits and hid it where nobody could find it. Then he had a popsicle, came back out, and couldn't find it. Mom has known all along. He'd made her sign something. Clause four: "If I forget, don't tell me. It means it's working."

He puts it back together at the hedge (three parts, a chain to wind on, a tire to pump up; there's no clock and no way to lose), and it's his from then on, whether or not he's asked Mom yet. It's called the Fact Finder.

## How it works

- A gets on, and the stick goes where it's pushed. The run button stands on the pedals, for as long as his breath lasts, the same breath as running. X is the bell. A or B gets off.
- It goes in the places in `RIDES`, which he can walk between, and it comes along when he does. It can't go on the bus.
- He's put down gently for anything that wants him: talking, going in anywhere, guards, trouble in the street, a clock, a mission (`why()`). It's left standing beside him, and never blocks anything.
- If he goes home without it, Mom has brought it back by the next time he's out. The map says where it is.
- If Chip's near when he gets on, she rides in the evidence crate, and falls out when he gets off.
- A thing called `bi_counter`, in a shop, sells paint and things to put on it.
- Where the parts are: a spot of the same name in the place (`bi_hedge`, `bi_wheel`, `bi_chain`, `bi_seat`, `bi_home`), or else `SPOTS`.

`tests/bike.tscn` takes pictures of all of it, `--extra=bike` rides it round town for six minutes without looking, and `tests/hands.tscn` rides it with a thumb.

## What it can have on it (`gearbox.gd`, `parcels.gd`, `shines.gd`)

Nine parts to buy at `bi_counter`, one basket, one lamp and one set of gears at a time. Paid for is paid for: swapping back is free. Each does something of its own (`Gearbox.LIST`, prices and when it's in the shop too).

- Baskets: parcels between shops, one a day ($18 wire, $30 wicker, where nothing breaks, $44 crate, two a day). They also let him carry more (`Gearbox.holds`: 4, 7 or 12 things) while the bike's with him.
- Lamps: twelve things that shine by the curb at night ($26 round, $34 lantern, light all around, also when it's parked, $46 twin, twice as many a night).
- Gears: $48 gold (fastest, and good on grass and in the rain), $60 stick (a quick start and a kick), $72 rainbow (it jumps, over low things only, and never anywhere he couldn't walk to).
- Nights in town are a third darker (`Gearbox.nights`), but not before the first lamp can be bought.
- Never more than 35% faster than it was (`MOST`), or it can't be steered.

## A flat tire (`flat.gd`)

After four to six kilometers of riding, from chapter four, and then every eight to thirteen. It only slows him down, never below a run on foot, and not at all in a chase. It never comes in a chase, with a parcel on, or in a mission that needs the bike. The wheel leans on Dad's workbench until he fixes it. What was in it is never a nail.
