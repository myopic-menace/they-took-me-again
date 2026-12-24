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
