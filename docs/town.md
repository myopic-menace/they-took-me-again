# The town, and how something new goes into it

Pudding Falls is one map (`"pudding"`). The old town hasn't moved: everything round it is in `game/streets.gd`, and what's west
and north of the old town is **below nought** (x from -136, z from -68). `Place.x0` and `z0` are its north west corner.

- `Streets.STAGE` says how much of it is out. It stays at 0 on a branch until a stage is ready, and only whoever keeps the map turns
  it up. In a copy of your own, set it to 3 to see everything. 1: Norb's neighborhood, Biscuit and Custard Street, the elementary
  school, the small park. 2: downtown. 3: the south, the north side and the east side.
- `Streets.ROWS` and `LANES` are the roads, `LOTS` what's on each lot, `GROUNDS` the bigger pieces: where, which stage, and the name on
  his map. Change your own line there, or ask. Read your place from there, never type it in.
- `Streets.out("b3")` or `Streets.out("hospital")`: whether it's there yet. Check it before you put anything down.

## Three ways in
1. **On a lot**: `"shop:hw"` calls `build(p, "hw", x, z)` in `extras/shops.gd`; `food:` goes to `eats.gd`, `service:` to `services.gd`. 10 wide, 8 deep (up to 10, to the north),
   door in the south wall, three clear tiles in front.
2. **On one of the GROUNDS**: a `static func street(p: Place)` in any file in `extras/`. It's called before the map is finished, so walls and doors work.
3. **People, and what changes with the hour or the day**: `people(p, g)` and the other hooks in `extras.md`.

## So that it stays fast
Leaving the basement builds the whole town, so everything counts.
- At most 20 ms to build one building, and about 25 props with the inside, 10 without one. What never moves and can't be used goes
  into ONE mesh (`Kit.Mesher`), at most about 1,500 triangles.
- Keep a mesh that's used more than once in a static dictionary.
- At most two people to a building and six to a park, all through `people()`. Nothing in `tick` for what's more than 40 metres from him.
- No lights of your own out of doors but a sign's. Signs: one short word, big.
- Measure it: `godot --headless --path game res://tests/bigtime.tscn`.

- Things that are all over town (trees, fences, lamps) go through `place._many(mesh, spots)`, which draws them in pieces of 24
  metres, so what's off the screen costs nothing. One MultiMesh for the whole town is drawn whole, always.
- Nothing goes over every thing or every person in town each frame. `g._about` has what's near him, `Life` only runs what's
  within 60 metres, and a `tick` starts with whatever sends it home soonest.
- `place.path()` is quick to anywhere now (8 ms at worst, was 300), but it isn't free: ask once and keep the way.
- When something's put down or taken away use `block` and `unblock`. `_mark_paths()` with nothing in it only
  goes over what has changed, so the change has to have gone through those two, or be a door's `lock`.
- Whether there's a roof over a spot is in `place.open_air()`. Don't make another.
- New pictures: WebP, `compress/mode=1` and `compress/lossy_quality=0.82` in the `.import` file, and no bigger than they're ever shown.
- `tests/ahead.gd` lists the shapes the town is made of when it's packaged, and `Kit.get_ahead()` makes them a few at a time
  behind the title. A prop that's new is picked up by itself. Somebody new who turns up while he's walking about has to be in a list
  that it reads: making a person in front of him is a hitch.
- A sign that's put up after the town is built: `place._note_writing(it)`. `_find_writing()` looks through all of town, 10 ms.
- `Extras.wants`, and the words by the button, are asked a few times a second, not every frame. What's put down shows at once.
- `tests/smooth.tscn` walks, rides and goes through doors, and says which frames took long enough to be felt, and where. Out in town
  none should be over 40 ms on the computer that checks it.

## What isn't built yet
A lot or one of the GROUNDS with nothing on it gets a plain front with one word on it (Streets.FRONTS and STANDING). A `BUILDERS` file has a
`static func all() -> Dictionary` with the keys it can build; once yours is in there, the plain front goes. One of the GROUNDS counts as built once
there's a house (`p.house` or `Closed.building`) inside it.

## So that it looks right
- Everything faces south, which is where it's seen from. Nothing taller than 1.2 within 4 metres of the south side of a street, and nothing tall
  just south of something he needs to see.
- A mat and a lit lamp by the door: he can go in, now or later. Without them it's shut for good, and all he can do is knock.
- What he can't get into is black, and nobody promises that it'll open. Plenty of it is only there.

## So that he can see behind it

A building he's behind, or that has something he can use behind it, goes down until it's only as high as `Place.LOW`, with a flat top, and comes up again when he's past (`Place._see_round()`, `building.gdshader`). It's still in his way: what's on the far side of it is dark (`Stage._far_side()`, `edges.gdshader`), and people, trees and lamp posts there aren't drawn (`Place.dark()`). Behind anything bigger than `Place.VAST`, City Hall say, that goes on as far as he can see. Behind a house it ends a few metres on (`Place._reach()`), and roofs and treetops stand out of it, or half the screen would be gone. Shadows and light stay as they were. Houses, shut lots, and big props such as trailers get all this by themselves. Trees don't go down.

When you build one:

- Whatever only stands on the roof (a chimney, a vent, a clock tower) goes between `m.loose = true` and `m.loose = false`, or it's a patch in the middle of the flat top. A small prop put above 2.4 m gets that by itself.
- What stands beside it in the same mesh, such as the tanks at the water works, goes between `m.yard = true` and `m.yard = false`, and the house gets a `body` without its yard.
- Something big that he sees past, or a truck, goes in `Place.AIRY`. Something he walks up to because it's tall goes in `Place.SIGHTS`, and stays whole.

`tests/behind.tscn` says which things he can use can't be seen from where he'd stand; `-- --before` lists what buildings would hide without it.

## A spot for a story

Something that has to turn up somewhere in the new streets gets a place in `Streets.SPOTS`, by its own name, and finds it as
`p.spots["its_name"]`. Nothing else goes there. `res://tests/reach.gd` fails if he can't walk to one.

## The landmarks
`extras/landmarks.gd`: the church, the lodge, the trailer park, the corn with the circles in it, and the three factories. `ON` says which of the GROUNDS each is on.
The factories, the trailers, the back of the church and the inside of the lodge never open, and there's nothing in the game that will. No case goes there.

## His map
`atlas.gd` gets the streets' names from `Streets.names()` and what's on them from `Streets.notes()`. `Atlas.address(place, at)` says where anything is
("Library, Maple Street"), and The Files and the line under the map use it. With the arrow turned off it's all he has to go by, so a case's hint mustn't
name a street that the thing isn't on: `addresses()` in `tests/hands.gd` checks. Pictures: `tests/mapshots.tscn`.

`game/known.gd` says where things are when town isn't built yet (The Files, opened in the basement). Nobody writes it by hand. After a new case, or when something a case goes to has moved, run `godot --headless --path game res://tests/known.tscn -- --write`. `hands.tscn` fails if it's out of date.
