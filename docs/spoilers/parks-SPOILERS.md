# Parks and outdoors (SPOILERS)

Files: `game/extras/parks.gd` (everything that happens), `pk_words.gd` (who's out, when, and what they say), `pk_props.gd` (how it looks), `pk_tea.gd` (the teapot). The ground is `Streets.GROUNDS`: big_park, small_park, dog_park, garden, graveyard. None of it touches a case or the story. Test: `-- --robot --from=after --extra=parks`. All of it stands together in a place called `pk_lab`, for pictures.

## The eight small things (medal `pk_all`)
- **Custard Park:** skip a stone, 5 or more. The best is kept. Off the end of the pond by the jetty.
- **The dog park:** throw a ball. The dogs bring something back, not always the ball.
- **Pocket Park:** all four rides (swing, slide, merry-go-round, big duck).
- **Pocket Park:** the oak has 50 years of lost things in it. Three strings come down. The third ends in a can: it's his own kite, from when he was seven, with a note to them on it, and his mom's answer on the back. It flies there afterward.
- **The graveyard:** clear the ivy off the five stones at the edges. The groundskeeper notices.
- **The garden:** plot nine is anybody's. Plant, water, come back (a few minutes). Turnip, sunflower, pumpkin, beans. The first goes on the free table.
- **The falls:** sign the guest book.
- **The teapot:** the speaking tube asks how she takes it. The people in the park say so as they pass: milk goes in after, fourteen sugars, and nobody stirs it. Then he's let in, and gets the tea cozy hat.

## The clearing
In the woods, past the mailbox at the end of the trail in the northeast, at about (95, 35). A ring of mushrooms, some spoons on a string, and a soft bit to lie down on. Fireflies after dark. It isn't on anybody's counter.

## Hours
Chess 9 to 17:30, skater 8 to 18, the trio plays 18 to 21:30, the saucer counter all night, the man in the coat noon to 2 AM, the man with two cups in the graveyard at dusk. Six at most in one park.

## For whoever needs a spot
`p.get_meta("parks")` is `{"big", "small", "dogs", "rest", "plot"}`, each its north west corner. Benches: `pk_sit_big`, `pk_sit_small`, `pk_sit_dogs`, `pk_sit_rest`, `pk_sit_plot`. Stones nobody's written on: `pk_row0` to `pk_row5`.
