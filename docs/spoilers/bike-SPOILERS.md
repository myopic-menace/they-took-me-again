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
