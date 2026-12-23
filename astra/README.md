# The Basement Files · overnight shelf

![Driveway cover](covers/lift.webp)

These are optional assets. The overnight branch started from 3c6b3736, which contained only README.md and .gitignore. I used development snapshot bd94eb2e for the initial cast and checked the expanded roster, fifteen cases and chores on main at 5efe5ef9. No live game files are wired up. The project builds its visuals in code, so I chose standalone WebP illustrations for the new image material. Text banks use Godot 4.8 GDScript.

[README.md](README.md) is the index. [REVIEW.md](REVIEW.md) records file locations, triggers, evidence, proposed fixes and tests. The review and case pitches contain developer-only plot details.

## Writing

| File | Intended use |
|---|---|
| [writing/items.gd](writing/items.gd) | 100 unique pf_ IDs mapped to name and description like state.gd ITEMS. Use individual entries on inspectable scenery or in Mini.Bag. It draws sixteen slots. |
| [writing/forum.gd](writing/forum.gd) | 40 title/from/text dictionaries for Mini.Computer. Keep action posts on the original tab. |
| [writing/radio.gd](writing/radio.gd) | 40 three-line caller, host and caller exchanges for caption breaks between tuning attempts. These are scripts only. |
| [writing/notes.gd](writing/notes.gd) | 20 fridge slips for the kitchen or Mom's messages in Story._mail. |
| [writing/side-cases.md](writing/side-cases.md) | Ten optional deductions with three clues each. Keep separate from Cases.LIST so the existing completion check and final sequence remain intact. |
| [writing/reader.gd](writing/reader.gd) | Optional read-only adapter. Supply a page, day, call index or item key. |
| [writing/check.gd](writing/check.gd) | Isolated bank checks for counts, uniqueness, wrapping and mutable copies. |

Keep all six .gd files together. In a disposable Godot project with this folder at res://writing, run `godot --headless -s res://writing/check.gd`. The four banks loaded and reported WRITING PASSED in Godot 4.8. No autoloads required.

The PC list has fixed rows. A fourth tab can use `["Archive", Reader.archive(page)]` with pages 0 through 4, eight entries per visit. Use `Reader.mail(day)` for one extra inbox row. Display `Reader.transmission(index)` as subtitles so new handles don't fall through to the default alien portrait. `Reader.inspect_item("pf_compass")` returns a fresh pair for a prop tooltip.

## Covers

The wide compositions have different aspect ratios. Fit the full width and use separate UI text. Cropping to a standard frame can lose a character at the edge.

| Painting | Suggested placement |
|---|---|
| [covers/lift.webp](covers/lift.webp) | Driveway and tender, main banner |
| [covers/print.webp](covers/print.webp) | Sauce-cup fingerprint, case browser header |
| [covers/string.webp](covers/string.webp) | Basement cutaway, title screen |
| [covers/pasture.webp](covers/pasture.webp) | Field stakeout, loading screen |

## Dialogue portraits

Use the name as the lookup key in game/ui.gd at _set_face. These are static inset alternatives for conversations or a contacts page. Keep the procedural body, costume changes and animations in game/person.gd. The extended folder covers townsfolk added after the first pass.

| Character | Portrait |
|---|---|
| Blurna | [cast/blurna.webp](cast/blurna.webp) |
| Brad | [cast/brad.webp](cast/brad.webp) |
| Dot | [cast/dot.webp](cast/dot.webp) |
| Glorna | [cast/glorna.webp](cast/glorna.webp) |
| Guard | [cast/guard.webp](cast/guard.webp) |
| Gus | [cast/gus.webp](cast/gus.webp) |
| Kiran | [cast/kiran.webp](cast/kiran.webp) |
| Mom | [cast/mom.webp](cast/mom.webp) |
| Mrs. Hendershot | [cast/mrs-hendershot.webp](cast/mrs-hendershot.webp) |
| Ms. Quill | [cast/ms-quill.webp](cast/ms-quill.webp) |
| Norb | [cast/norb.webp](cast/norb.webp) |
| Plorb | [cast/plorb.webp](cast/plorb.webp) |
| Regular Steve | [cast/regular-steve.webp](cast/regular-steve.webp) |
| Sheriff Buckley | [cast/sheriff-buckley.webp](cast/sheriff-buckley.webp) |
| Wanda | [cast/wanda.webp](cast/wanda.webp) |
| Zib | [cast/zib.webp](cast/zib.webp) |
| Agent | [extended/agent.webp](extended/agent.webp) |
| Bird Man | [extended/bird-man.webp](extended/bird-man.webp) |
| Carl | [extended/carl.webp](extended/carl.webp) |
| Desmond | [extended/desmond.webp](extended/desmond.webp) |
| The Mattress King | [extended/mattress-king.webp](extended/mattress-king.webp) |
| The Mattress Queen | [extended/mattress-queen.webp](extended/mattress-queen.webp) |
| Moon Lady | [extended/moon-lady.webp](extended/moon-lady.webp) |
| Ranger Pip | [extended/ranger-pip.webp](extended/ranger-pip.webp) |
| Soup Man | [extended/soup-man.webp](extended/soup-man.webp) |

## Pictures

Use the WebPs as inspectable inserts. Keep gameplay clues in localized UI labels, since miniature printed details are decorative.

| Files | Where to use them |
|---|---|
| [pictures/poster-corn.webp](pictures/poster-corn.webp) · [pictures/poster-fog.webp](pictures/poster-fog.webp) · [pictures/poster-lawn.webp](pictures/poster-lawn.webp) · [pictures/poster-moon.webp](pictures/poster-moon.webp) | Basement wall prints about lunar rent, corn, fog and lawns. |
| [pictures/photo-beam.webp](pictures/photo-beam.webp) · [pictures/photo-cart.webp](pictures/photo-cart.webp) · [pictures/photo-disk.webp](pictures/photo-disk.webp) · [pictures/photo-drain.webp](pictures/photo-drain.webp) · [pictures/photo-egg.webp](pictures/photo-egg.webp) · [pictures/photo-roof.webp](pictures/photo-roof.webp) · [pictures/photo-silo.webp](pictures/photo-silo.webp) · [pictures/photo-track.webp](pictures/photo-track.webp) | Eight snapshots for optional evidence cards. Keep staged photos separate from G.photos to preserve objectives. |
| [pictures/ad-dot.webp](pictures/ad-dot.webp) · [pictures/ad-gus.webp](pictures/ad-gus.webp) · [pictures/ad-hat.webp](pictures/ad-hat.webp) · [pictures/ad-wanda.webp](pictures/ad-wanda.webp) | Local classifieds for the garage, farm, hat repair and diner. |
| [pictures/box-cluck.webp](pictures/box-cluck.webp) · [pictures/box-crumb.webp](pictures/box-crumb.webp) · [pictures/box-dunk.webp](pictures/box-dunk.webp) · [pictures/box-orbit.webp](pictures/box-orbit.webp) | Four chicken tender carton fronts for the counter or freezer. |
| [pictures/catalog-drizzle.webp](pictures/catalog-drizzle.webp) · [pictures/catalog-dusk.webp](pictures/catalog-dusk.webp) · [pictures/catalog-formal.webp](pictures/catalog-formal.webp) · [pictures/catalog-gale.webp](pictures/catalog-gale.webp) | Four fedora order cards in the PC shop. |
| [pictures/avatar-corn.webp](pictures/avatar-corn.webp) · [pictures/avatar-mud.webp](pictures/avatar-mud.webp) · [pictures/avatar-sleuth.webp](pictures/avatar-sleuth.webp) · [pictures/avatar-ufo.webp](pictures/avatar-ufo.webp) | Square account badges beside forum handles. |
| [pictures/magazine-dip.webp](pictures/magazine-dip.webp) · [pictures/magazine-nerve.webp](pictures/magazine-nerve.webp) · [pictures/magazine-silo.webp](pictures/magazine-silo.webp) · [pictures/magazine-static.webp](pictures/magazine-static.webp) | Newsstand covers for the diner rack or library. |
