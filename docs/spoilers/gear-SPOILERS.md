# Things worth saving for (gear.gd, treats.gd)

Everything he can buy that makes him better at something. The stronger it is, the more it costs, and all the dollar prices go by the
challenge setting (75%, 100%, 115%, 130%: `Gear.price`). Points don't.

| What | Where | Price | What it does |
|---|---|---|---|
| Zinc for his nose | Pill Hill Drugs | $8 | the sun takes twice as long |
| "BUSY" cards | the post office | $20 | people tire him 30% less |
| Miner's lamp | Grommet & Daughter | $28 | finds in 25% more drawers |
| Felt overshoes | Leftover War | $32 | sneaks 25% faster, noticed from 20% closer |
| Half gallon thermos | Second Thoughts | $48 | fizz goes 35% slower |
| Jeweler's eyeglass | About Time | $50 | each case pays $2 and 3 credibility more |
| Telescoping pointer | Old News | $60 | explaining works 35% faster |

Mom's chart has the rest: soles 10 (runs a third longer), a packed lunch 10 (fills his fizz when he's nearly out), the coat taken up 12
(noticed from 15% closer), tires 14, a curtain 22 (skills go up a third faster).

## What the main story needs

Four steps, put in after others by `Gear.story` from `Story._all`. If he owns the thing already, there's a line about it and it goes on.
A save that's past one is never sent back. The words under the goal say what it costs, what he's got, and what pays.

1. `ge_film`, after the camera: film from Kiran, $8. Kiran says it's separate the first time he names a price.
2. `ge_felt`, after Gus's plan: the overshoes. Gus can hear him coming.
3. `ge_loupe`, after the license plate: the eyeglass, for the small print on the Bureau's card. Edith tells him to start saving when he buys the overshoes.
4. `ge_hem`, after the phone bill: Mom takes up his coat for 12 points, so that he can follow her in it.

That's $90 and 12 points by chapter four, where about ten cases, or six side missions, pay for it. The stores never shut on whoever's
been sent to one. Never a dead end: cases are open in all four steps.

`Gear.has(id)` is whether he owns it, `Gear.worn(id)` is whether it does anything, and `Gear.need(g, id)` says what's missing and where to buy it.

Test: `--from=after --extra=gear`, and the story from `buy` to `tail`.
