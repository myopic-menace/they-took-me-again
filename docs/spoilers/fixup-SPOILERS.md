# Fix up the town (game/extras/fixup.gd). SPOILERS

Six things around town are broken, each with a jar. He puts in money, or a find that fits ($3 each), over as many visits as he likes. Five
minutes after the last dollar, and only while he's away, it's repaired for good, with a plate on it that's meant to be anonymous.

| What | Where | From chapter | Price | Once it's repaired |
|---|---|---|---|---|
| Drinking fountain | the park on Maple Street | 2 | $12 | he can drink from it |
| Crossing signal | by the bus stop | 2 | $18 | it changes, and he can push the button |
| Streetlight | Biscuit Street, near Spoon | 3 | $25 | a lit corner at night |
| Lookout telescope | the falls | 4 | $35 | three views |
| Street piano | in front of City Hall | 4 | $50 | he plays the only song he knows |
| The Custard Park Railway | Custard Park | 5 | $75 | it goes around, and he can ride it |

- $215 in all. Nothing needs any of it, there are no boosts, and each gives 5 credibility, like one case. Agreed with the power-ups.
- If paying would leave him with less than `Gear.owed()`, which is what the story still wants from him in that chapter, he's asked first.
- It never offers a last find that a gadget or an order still needs.
- Nothing opens before the notice "Something's broken" (`NEWS`, card 5), except in saves from before there were notices.
- Pictures: `tests/look.tscn` with `--fix=0` (broken) or `--fix=1` (repaired). Test: `--robot --from=after --extra=fixup`.
