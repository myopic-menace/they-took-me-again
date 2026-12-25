# SPOILERS. The museum's plaques (extras/plaques.gd, box "pq")

Something small to do on Vleem once The Human Has Escaped is over. No case, no steps, nothing to get stuck in.

- Professor Gloob, by the cases in the Museum of Man, asks the expert to look over his plaques. Then every one of the six cases (`case0` to `case5`) can be written on.
- Three things to put on each: roughly the truth, the magic, and something of Norb's own. It goes up on the brass and under it.
- Somebody has always read it, and taken it seriously: Vleem (stapler), Vleem 3 (remote), Little Vleem (sock), Vleem 2 (plunger), Glorna (toaster), the Guard (pants). They say so when he talks to them on the plaza or in the museum. Changing a plaque gives them something new to say.
- When all six are up there's a seventh: "The Human, Soft". It's him. The Professor's only ever read about him. Three things to put, and it goes by the door (`pq_me`).
- Then the Guard says "Goodnight, human," and this time it's to Norb.
- Cap `pq_cap`, medal `pq_all`. The Guard and the Professor stay in the museum afterwards, with three things to say each.

Leans on: "Goodnight, human" (zibs.gd, escaped.gd), the pants Norb and Zib had been wearing of each other's (story.gd, meet_zib), and the soft parasites on the big plaque (places.gd).

## What they remember (RECALL in extras/afterwards.gd)

Fourteen answers Norb picks in chapters seven to eleven and the long episodes, brought up again by whoever he said it to (or about). One per person per answer, after everything else they've got to say and two ordinary hellos.
Glorna's three (left turn, the window, a cone) are only said before The Human Has Escaped is solved: they're early clues to where the mothers go on Thursdays.

## Where he lives (the last choice of chapter six)

He picks a place with Zib, his old room, or being the ambassador, and then every chapter after it finds him in the basement. Now it says why: a few lines in the first scene after the story (`_where_he_lives()` in story.gd), a sign by the stairs (`af_lives`), and something Mom says later.
With Zib: there was only room for the string. Upstairs: the window's too good, so he only sleeps down here. Ambassador: this is the embassy.
What he said humans are for (chapter six's form) comes back too, from Zib.
