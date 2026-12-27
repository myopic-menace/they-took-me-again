# Disguises (SPOILERS)

`game/extras/disguise.gd` has the outfits and who they fool, `undercover.gd` is what the missions share, and each mission is a side mission of its own (`sd_*.gd`). An outfit is a whole set, one at a time, and he can only change where nobody sees him. People believe it till he does something that doesn't fit: running, sneaking, explaining, going through things, standing about. The bar fills, and then he's got a few seconds to walk off. After a minute away they've forgotten his face. On Gentle, running only gets him a remark.

Every painting of him is `art/face-norb-as-ID.webp`. Nothing's drawn on in code. A new outfit needs one.

| Mission | Outfit | Where it's from | How it ends |
|---|---|---|---|
| The Three O'Clock Departure (`sd_tour`) | tourist | given | Nearly everything on the tour's wrong. He wrote it himself, when he was nine. |
| Employees Only (`sd_apron`) | store clerk | given | The crew moves one woman's groceries to where she can find them, because she can't read the small tags. |
| Sign Here (`sd_sign`) | delivery man | Odessa gives it | City Hall can't receive anything without the "RECEIVED" stamp. The new stamp's in the parcel. They see the shorts and hide: plant, coats, desk. |
| Four Steps Back (`sd_swarm`) | beekeeper | the Beekeeper gives it, market days | He walks at people and they back off. Some Kid isn't afraid and follows him, so he's led out. Running or explaining brings one back. |
| Four Guards (`sd_guard`) | night guard | Leftover War | None of the four's a guard: a crossing guard, a man after a job, a substitute teacher, a bus driver. They slip when they think nobody's looking. |
| As Yesterday (`sd_hole`) | city worker | the hardware store | The first order was one drip, one day. It got late, they filled the hole in, the foreman wrote "AS YESTERDAY" and retired. The crew does exactly what it's told: Open the valve (he turns everything the wrong way), Catch the drip, Hold up the lamp. Then right, and "Shut the valve". Irma called in the drip herself, six years ago. |
| Table For Five (`sd_guest`) | black tie | the tailor | There's no Mr. Pembroke. The room's for five or more, and there were four. He has to remember what he told each of them. |
| Under Observation (`sd_ward`) | doctor | Nurse Ginny gives it | They come for the vanilla pudding. The right answer's always "Mm-hm." |

Tests: a robot in each file, `tests/portraits.tscn` (how he looks to talk to, in every outfit and hat), `tests/outfits.tscn` (in town) and `tests/jobs.tscn` (each mission's place).
