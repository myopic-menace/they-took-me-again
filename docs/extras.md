# One feature, one file

A script in `game/extras/` hooks itself in. There's no list to add it to. Give it `extends RefCounted` and a unique `class_name`, and any of these, all static, all optional:

| Have this | And this happens |
|---|---|
| `const CASES := [{...}]` | Town cases, as in `cases.gd`, each with its own `"sticker"` (a name from `Art.STICKERS`) and `"post": ["HEADLINE", "Under it", "Story"]`, its front page |
| `const LOOKS := {"Name": {...}}` | How new people look, as in `cast.gd` |
| `const NAMES := {"Name": "ffd86a"}` | The colour of somebody's name when they talk |
| `const FACES := {"Buddy": ["xx_dog", 0.7, 0.9]}` | Somebody who's a prop: which one, how high its face is, and how close to look |
| `const ASIDES := ["xx"]` | The prefix of your mission's step ids, so The Files can play it again |
| `const PLACES := {"lot": {"door": "gate", "zoom": 12.0, "clock": "ON AIR", "notes": [[x, z, "Words on the map"]]}}` | New places. `door` is the spot he starts at. With `"out": "xx_door"`, that's the thing that leads back out, and arrows point to it. With `"cases": true`, town cases can have a stop there |
| `static func place(key: String, p: Place) -> void` | Builds a place. Do nothing unless the key is yours |
| `static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool` | Builds a prop, and says true if it was yours |
| `static func people(p: Place) -> void` | Every time a place fills up: put your things and people in it. It can run twice, so check `p.things.has(id)` |
| `static func use(s: Story, id: String) -> bool` | He used something, or spoke to somebody (`"@Name"`). True if it was yours. It can `await` |
| `static func caught(s: Story) -> bool` | A guard (`g.guard()`) saw him, outside a mission. True if that was in a place of yours, and you've put him somewhere else. It can `await` |
| `static func searched(s: Story, id: String) -> void` | He's gone through a drawer, a bin or a couch for the first time. It can `await` |
| `static func verb(id: String) -> String` | The words on the button. Empty if it isn't yours |
| `static func wants(id: String) -> bool` | True puts a marker over it |
| `static func hello(s: Story, who: String) -> bool` | What somebody says when he talks to them outside a mission. True if they were yours. It can `await` |
| `static func chat(s: Story, who: String) -> Array` | More to say to somebody: `[["Words on the button", func() -> void: ...]]`. Everybody's are in one list, so keep to one or two, and only when they make sense |
| `const HATS := [["id", "Name", "His words", "won"]]` and `static func hat(which: String, m: Kit.Mesher, y: float) -> bool` | Hats, as in `loot.gd` and `person.gd`. Give one with `s._new_hat("id")` |
| `const MEDALS := {"id": ["Name", "His words", "How to get it"]}` and `static func medal(id: String) -> bool` | Medals, and whether he has earned one |
| `static func steps(s: Story) -> Array` | A mission's steps, marked `"aside": true`, as in `court.gd` |
| `static func rows(g: Game) -> Array` | Rows for the title screen: `[["Words", func]]`. It's a short list: think twice |
| `static func modes(g: Game) -> Array` | Games beside the story, on the More to play page: `[["key", "Name", what opens it, "a few words"]]`. The key is the one in `tale`. Each gets eight saves, a list of them, and names; `Saves.scored("key", n)` keeps the best. A fifth thing in the row, `true`, means it has no saves and is opened straight away |
| `static func tale(which: String, s: Story) -> Array` | A game of its own, from a title row: the steps for `g.story.tell("yours")`, or nothing if it isn't yours. It gets its own save, `user://yours.save`. |
| `static func about(who: String) -> Array` | What he has found out about somebody by now, for their page in The Dossier: plain lines in his words, oldest first. Only what he's seen or been told, never what's still to come. Who has a page is in `folk.gd`, and `Dossier.met()` is who he knows |
| `static func left() -> Array` | Lines for "What's left to find", in the pause menu: `[["Raids", how many he's got, out of how many, "A nudge toward the next one", "Where to start, if he hasn't got any. No spoilers"]]`. Four words at most for the name, and one or two lines a file |
| `static func todo() -> Dictionary` | One thing for the list on his fridge (`today.gd`), which picks three a day: `{"id": "xx", "kind": "work", "home" or "town", "words": "Do the THING.", "at": "Where it is, in his words.", "n": how often he's done it (it only goes up), "can": whether he could go now, "to": [place, thing], "name": "what the arrow calls it", "mom": [[["Norb", "..."], ["Mom", "..."]], [another way]]}`. `mom` is what gets said about it over supper. Not for closing a case, which pays by itself |
| `const OVER := {"xx_thing": ["There's something odd on Noodle Street.", ["box", "key"], 2]}` | Something people send him to have a look at, from a street or two away, as in `pointed.gd`: what they say, the box and key that say he's been (`["", ""]` if going near is enough), and from which chapter |
| `const KEEPS := ["xx"]` | Boxes that come along when he starts the story again (plus.gd): collections and records, not story. Anything in them that's timed by `G.seconds` starts over with the clock |
| `const ALBUM := {"xx_id": {"on": "What's being said, word for word.", "past": "case_xx", "by": "a pigeon", "cap": "What Mom writes under it.", "note": "What he sticks on it.", "sticker": "hat"}}` | A picture for Mom's album (`album.gd`), taken by itself the first time somebody says `on`. About one for a long mission, none for a quick case. `past` is the flag that's there afterwards. `cap` is under 90 letters, `note` under 40 |
| `const NEWS := {"xx": {"when": ["card", 6], "in": "pudding", "thing": "xx_box", "say": ["Title", "A few words"], "c": "ffb070"}}` | The one notice that says it's there. See below |
| `static func tick(g: Game, dt: float) -> void` | Every frame that he's free to walk. Keep it tiny |
| `static func robot(g: Game) -> void` | A test. It runs as a part of `tools/play_through.sh`. `push_error("ROBOT FAILED ...")` if something's wrong |

**Whatever you make, add a few things for Norb to explain** (a standing rule: he never runs out). `const FACTS := ["A line.", ["@Wanda", "Only near Wanda."], ["mall", "Only at the mall."], ["night", "Only at night."]]` in any file here, or straight into `extras/explain.gd`. Besides people and places there's `alone`, `night`, `morning`, `rain` and `fog`. For something he says in two or three goes, use `const EXPLAINS := {"any": [["First this.", "Then THIS."]]}`. Under 120 letters if you can. No line may be there twice.

What has to be remembered goes in `Extras.box("yourname")`, a dictionary that's saved with everything else. Read it with `.get(key, default)`. After a save, whole numbers come back as 1.0 and keys as text.

A new find in `loot.gd` has to be good for something: food, a part in `Workshop.GADGETS`, or one of `WsOrders.SORTS`. If it's only to keep, give it a line in `Uses.FIDDLE`. A new thing in `G.ITEMS` needs one in `Uses.STORY`, saying what it's for in plain words. Something that's "in the coat" but kept in a box of your own goes in `Uses.carried()`, or he can't see it. The robot (`--extra=uses`) fails otherwise.

Anything he can eat or drink goes through `bites.gd`: `Bites.row(name, dollars)` is its line on a menu, `Bites.have()` ends the question with what he's got, and `Bites.give(g, dollars)` is him eating it, so a dollar buys the same Fizz everywhere. A counter with only a joke in it can be a row in `Bites.SPOTS`.

Nobody should only say "...". What people say once they've run out is in `smalltalk_town.gd`, and what people on a mission say when it's not about the mission is in `smalltalk_away.gd` (how to write it: `smalltalk.gd`). `tests/mute.tscn -- --part=0` (to 3) talks to everybody at every step and prints who's got nothing.

How somebody in town feels about him is `Astir.likes("Wanda")`, from -3 to 3, and `Astir.nudge("Wanda", 1)` changes it. `Astir.note("...")` puts a line in what Mrs. Hendershot tells him he missed. `Astir.seed_()` is this town's own number, to shuffle with. Something new that can happen to him in the street goes in `trouble.gd`; `tests/trouble.tscn -- --play` has somebody ordinary try each of them twenty times.

What he's working on is one thing at a time, and he picks it in The Files: `Track.pick("yourcase")` when he takes something on himself, never because he walked past it (`Track.on_story()` says he asked for the main story). A button worth knowing goes in `hints.gd`, which shows it while it's new.

Never rename or reuse a step id, case id, flag, hat, prop or place. Start ids, flags and props with your own prefix.

Nothing new may turn up all at once. `pace.gd` tells him about one thing at a time, when he's free and it's been quiet, with minutes in between, so don't call `toast` to say that a feature exists: put it in `NEWS`. `when` is a step of the main story, or how many closed cases do instead, whichever comes first. `"moot": "step"` is the step from which the story has told him itself: then the notice never comes. Before that `Pace.open("xx")` is false, so ask it in your `ready()`. Leave `when` out if you've got a rule of your own. Everything with `"card"` opens one at a time, three minutes apart, in the order of its number, and up to three cases early when nothing new has turned up for seven minutes. `in` is the place he has to be in, `thing` is what has to be there to see, and `after` is `[box, key]`, something he has to have done. A save from before `pace.gd` has everything open, as it always did.

Something in the street that wants something of him (`trouble.gd`, `grapevine.gd`) has the yellow arrow over it, `Trouble._mark()`, and says what to do in the box in the corner for as long as it's there: a line in `Trouble.says()`. If there's somewhere to go, that's on the map, from `Trouble.spot()`. The robot fails on one that says nothing.

**Not everything opens.** Plenty of buildings never do, and in one that does, he doesn't get to see all of it. `closed.gd` does both, in any place, between its rooms and `finish()`:

- `Closed.area(p, "house id", Rect2i(x, z, w, d), {"door": [x, z, 0], "id": "xx_staff", "t": "STAFF", "says": ["A line.", "Another."]})` blacks out a part of a house. Put it to the north or the west of the room he's in, where the wall between is one he can see. With `"open": true` there's no wall, only the dark. It takes the tiles over, so don't make a room there yourself.
- `Closed.building(p, "xx_id", Rect2i(x, z, w, d), {"c": "8a5a4a", "p": 2, "roof": "flat", "windows": [[x, z, 0, 4]], "doors": [[x, z, 0, "xx_door", {...}]]})` is a building nobody gets into. `"tall"` is how high its walls are, 2.6 if you don't say and 5 at most, because it hides what's behind it.
- `Closed.door(p, "xx_door", x, z, 0, {...})` is a door on any wall, only for looking at. `"style"` is `steel` or `shutter`, `"bricked": true` is one that used to be a door, `"wide"` is how many tiles, and `"verb": "Knock"` with `"answer": [...]` is for when somebody's in.

There's no key to any of them, and nobody mentions one: `tests/reach.gd` fails if a line does, if anything he's meant to use is in there, or if there's a way in. A door that does have a key is an entry in `keys.gd`, and has a padlock.

A new case needs its clues written down, too: `"got": "A line"` on each stop, in his words, and `"tell": 1` on the case for which of them gives it away. They're on its page in The Files and beside the names when he has to say one, with a ring round that one after a wrong guess. Under 110 letters, and never the answer. The ones that were here before are in `clues.gd`. Use the whole town: `tests/travel.tscn` prints how far from home everything sends him, and it ought to get farther with each chapter. A case or a tip that goes more than 110 metres from his house pays by the distance (`Purse.fare`), so don't pay for the walk yourself. The Files put a case under Quick Cases, or under Long Episodes if a stop turns into a mission.

Not every stop should be "walk up to it and press the button". A stop can also have: `"find": {...}`, a small game from `finds.gd` (following somebody, a photograph, listening at a door) before the talk; `"hours": [20.9, 23.9], "wait": 21.0, "early": "What he says at the wrong time"`, and he can wait there (past midnight it goes on counting, `[22, 28]`); `"wet": true`, with an `"early"` too, for tracks that want mud or snow, and he can wait for rain (`waits.gd`: anything else with a time of its own asks `Waits.hold`, because he's always told what he's waiting for); `"amiss": {"thing": "What he says when it isn't that one"}`, other things in the same room it could be, with no arrow till he's been wrong twice; or `"either": {"talk": [...], "next": [...]}` on the first of two stops that can go in either order (what's said if he starts with the second one, and then at this one). A stop that has to be photographed has `"snap": true`: a small camera hangs over the thing, the button is on it close up, and the line in the corner says so (`aim.gd`). From a file of your own, `static func snaps(s: Story) -> Array` gives `[[thing id, [positions], how close in metres]]`, and `static func snapped(s: Story, id: String) -> void` comes after the picture. With `"zoom": [x, y, z]` as well it's a close-up of something on it that's too far or too high for the camera alone, and takes the zoom lens (`lens.gd`): he's told where that's sold, and what it costs. Nothing may need the camera without that sign. What a case pays when it's closed is in `standing.gd`, and so is credibility: add to `G.cred` and it counts.

**A case that goes on from another one** (`lessons.gd`, `one_star.gd`):

- `"rest": ["other", 6]` on a case, beside `"needs"`: it stays away till six more have been closed since `other`, or an hour and a half of play. In an old save, `other` was closed long ago. It isn't there at all in a second playthrough where `other` came out differently (`Plus.changed`).
- `"choose": "file:what"` on a stop, or on the case for after its encore, calls `static func choose(s: Story, what: String) -> int` in that extra. Ask him something there, and keep it in your box. What comes back is how many of the next stops to leave out.
- `"box:lessons:how1=2"` is a condition (and `!=` the other way about), as the third thing in a line of talk, as `"mini_if"` on a stop, or as a key in `"hints": {"box:lessons:how1=2": "Another hint."}`.
- `"door": "sh_po_door"` on a stop for somebody who's only there when their store's open and he's near: till then that's what he's sent to.
- `[null, "show:file:key"]` in the talk opens that extra's `play(key)`: something to look at, as big as it goes.
- `static func moved(s: Story, id: String) -> void` is called when a case has gone on a step, or closed. Put out what the next stop needs there.
- Play one with `--robot --case=ls2 --from=after --box=lessons:how1=2`, and look at what it puts out with `res://tests/look.tscn -- --cases=ls1=-1,ls2=2 --shots=...`.

A case that somebody brings to his door has `"client": {"who", "rank", "pay", "door": [what they tell him], "yes", "no"}` on it (`clients.gd`), and `"office": true` if they'd sooner be seen at the office. It isn't in The Files until he's been told. A stop can be a questioning (`grill.gd`): `Grill.new({...})` from your own `play()`, with `"extra"` on the case for the clue he gets if he never puts a foot wrong.

A new case waits its turn too: put its id in `Pace.ORDER`, small ones between big ones. Or put `"turn": 7` on the case itself: that's its place in the order, it isn't shuffled, and anything under 5 comes as soon as it opens. The next one in is whichever of the first five in line is least like the last ones: another small game, another person at the end, another end of town. The first dozen go by distance too, each a little farther from his house than the last, and nothing's across town until he's closed three (`Pace.reach` reads it from `known.gd`, so run `tests/known.tscn` with `--write` after moving or adding a stop). If it leads far from home to things that only turn up once it has begun, give it `"far": true`. In a new game only a handful he hasn't touched are there at a time, and the next few have a marker.

A small game opened with `Game.play()` waits 0.7 seconds before it takes a press, so nobody starts it by accident. A page, something to read rather than to win, sets `page_only = true` in its `_init()`: then it opens at once and the pause menu doesn't offer to skip it.

A title row can say what it is: `[label, what to do, 0, "a few words about it"]`. Under 150 letters, and no spoilers.

Write down how your story ends in a file of your own, `docs/spoilers/<name>-SPOILERS.md`. If everybody adds to the end of `story-SPOILERS.md`, every merge gets stuck.

## Sound

`Sound.play("door")` plays one of `game/sounds` once. Ask for 0.0 decibels unless it's further off or less important: `Sound.TRIM` has already evened them out. If something plays a tune of its own out in the town, call `Sound.aside(1.0)` every frame while it does, less from further away, and the town's tune makes way. Something that goes on and on beside a thing (water, a motor) is a line in `earshot.gd`. Anything that makes a noise by itself out there is played with `Sound.from(at, "bell", db, pitch)`, quieter the further off `at` is: it comes from its own side, so he can walk towards it. What he hears and might go looking for has to be somewhere he can get to, in plain sight when he does. `tests/ears.tscn` fails if a sound that's asked for isn't there, or if one gets stuck.

What a whole place sounds like is in `ambience.gd`: a new house gets a line in `HOUSES` by its id or by how its id begins (`sh_` is a shop, `et_` somewhere to eat, a lot in town is a home), and a room that isn't like the rest of its building one in `ROOMS`. Out of doors it goes by what's standing there, the hour and the season, by itself. A small game sounds like the room he's in; one that's set somewhere else gets its name in `GAMES`, and one where he has to listen goes under `""`. Some props make a noise wherever they're put: `Earshot.KINDS`. Nothing in the background may sound like something he'd go and look for (a doorbell, a telephone, steps, a voice).

## Looking through the camera
`await Finder.shoot(g, {...})` (finder.gd) shows the town through his eyes, with a card beside it: what's wanted, and three marks that light up
as he moves. Two make a picture that'll do, three make a good one. Its header explains every option, and `Finder.fills`, `whole` and `sees` answer the usual
questions about what's in it. The sign over what to photograph is aim.gd's (`snaps`). A front page with his own photo on it goes through `Post.words`.

## The time of year

`seasons.gd` turns the year over: about seven hours of walking about, from late summer. `Seasons.now()` is "spring", "summer", "autumn" or
"winter", `Seasons.at()` goes from 0.0 (spring begins) to 4.0 and round again, and `Seasons.day()` is when the sun comes up and goes down.
Hold it still for tests and pictures with `Seasons.hold = 2.7`.

- The look is in the world shader, so it costs nothing extra however big the place is. It's on in every place in `Weather.PLACES`, unless the
  place has a snow of its own (`p.snow`) or he's in another story.
- Greenery from `Props` ("tree", "bush", "flowerbed", "tuft") joins in by itself, and so does ground with pattern 6. For leaves of your own use
  pattern 20 for ones that fall and 22 for petals. The paint's alpha says how far they draw in when they're gone, in half metres: a ball
  0.3 across the middle is `Color(green, 0.15)`. Pattern 6 stays green all year, for hedges and pines.
- In winter pattern 19 (water) freezes over and stays free of snow, so a pond he can't cross can always be seen: use it for all water. Ground that
  isn't grass shows through the snow, so give a path a pattern of its own (12, 13, 14). Pattern 23 is corn: green, and then straw.
- Anything small and flat, or white, is lost in the snow: put `m.swept(mid, wide, deep)` under it, a bare patch that's only there while there's snow, and give
  the thing itself a glow of 0.02 or more, which snow doesn't settle on. `Seasons.white(place)` says whether there's any about.
  Paint roads with pattern 7 whichever way they go: the ground works out which way the tire tracks run.
- Nothing he needs should wait for one season, and nobody says what month it is: some cases do, and they'd disagree.

Anything that makes Norb slower goes through `needs.gd`: a row in `Needs.SLOW` and a line in `Needs.has`. The worst one counts and they never add up, so he's never slower than the smallest number there. What makes him faster stays in `Traits.pace`.

What weather does is in `chill.gd`, sleep, meals and Mom's curfew in `needs.gd`, and loose finds in `heavy.gd`. `Needs.ate(hours)` is a real meal, and meals and sleep don't multiply: the better one counts. `static func holds(g) -> int` in any file here adds to what he can carry.

## Showing how he knows

From the third case on, Norb names somebody and is then asked which of his clues proves it (`game/extras/proof.gd`). The choices are the
lines from `Clues.line`, only for stops he's finished, so a line must be true to what its stop showed him.

- The clue that proves a case is the one `Clues.tell` gives. If others are as good, the case says so: `"proves": [1, 3]`, by stop, from 0.
- A stop's `"no": "line"` is what he's told when he shows that clue and it doesn't prove it. Say what the clue does show, not only "no".
- It costs a little credibility to be wrong, never on Gentle, never in the main story, and never enough to lose a rank.
- `static func naming(s: Story, id: String) -> Array` in any extras file adds choices to both questions: rows of `[words, callable]`.
  `Proof.rule_out(id)` crosses out one wrong clue, and `Proof.spare(id)` says whether there's one left to cross out.

## False leads

In some cases one of the things he's told isn't so, and before he names anybody he crosses it out (`game/extras/leads.gd`). It's instead of
showing the clue that proves it. A case brings its own with `"false": {"stop": 1, "against": 2, "talk": [...], "line": "...", "right": [...]}`.

- It's something a person says, never something he sees, and he's there when it's said. One of his other clues (`"against"`) must make it
  impossible, in words that are on his list. If he can only guess, it isn't fair.
- None of his other clues can be doubtful too, or that stop goes in `"or"`. It should make a wrong name look better, not only be odd.
- Whoever says it has a reason: they're hiding something, they were fooled, or they were half asleep.
- Not in the main story, and keep it to a few cases, or he'll stop believing anybody.

## Against the clock

A few cases end at half past nine tonight (`game/extras/tonight.gd`). A row in `Tonight.WORDS` puts a case on the clock: what he says when he's
missed it, why it's still on tomorrow, halfway there, and near the end.

- It's the town's own clock. `Tonight.note(id)` ends the line in the corner with when it goes and what time it is, so he always knows.
- It starts at his first clue. With less than an hour and a half left it's tomorrow night instead. While he's on it the hours go by more slowly,
  so there are always at least the minutes in `LASTS`, by how hard he likes it. Once he's near whoever he's come for at the end, it stops.
- Missing it only moves it to the next night, and he keeps his clues. There has to be a reason, and it's never his fault.
- Only one at a time: give each a `"rest"` after the one before. Everybody in one has to be out at any hour (`WeeHours`, or `Walks.take`).

## Getting caught

`game/extras/nabbed.gd`. Being seen in a step with a `"caught"` goes through `Nabbed.by` first.

- A new step with guards needs a row in `Nabbed.EXCUSES`: one for each time he can talk his way out, with what he's asked and three things
  to say, the one that works first. Which one works must be something he can tell from who's asking. Two rows is enough.
- Its `"caught"` says a line and then does `await Nabbed.back(s, "spot")`: back to the last place nobody could see him, or to the spot if
  there isn't one. Don't use `g.go` for that, because it starts the place over.
- `Nabbed.sharp()` is how hard they're looking (0 to 2, always 0 on Gentle), and `Nabbed.held(id)` whether they've got a thing of his.
- `static func takeable() -> Array`, `hold(id, on)` and `name_of(id)` in an extras file are things that could be held on to. He always gets
  them back when that part's over. Never offer anything that part needs.

**Sneaking.** What gives him away, and what gets him out of it. Each has a class of its own, and any place can use them:

- `Racket` (racket.gd): `Racket.board(p, x, z, turn)` is a board that creaks, and ground laid with `p.ground(x, z, w, d, Racket.STONE, Racket.GRAVEL)` crunches. A guard within earshot comes to see. Creeping halves how far it carries, and the wool socks nearly stop a board. Whoever has `"deaf": true` in his guard options doesn't hear. Leave a way around that's quiet, and one that can be seen.
- `Tucked` (tucked.gd): `Tucked.put(p, "closet" | "bush" | "bin", "hide_xx", x, z, turn)` is somewhere to hide, and it needs nothing else. It's no use if somebody watched him get in. Put it down after `size_up`, in the same function, or it's wiped.
- `MomRide` (mom_ride.gd): `await MomRide.fetch(s, "what the Sheriff tells her")` has Mom pick him up and take the long way home. It ends in his front hall, an hour later. Only if `MomRide.third(place)` says so, or `MomRide.ready()` and you've counted yourself. It never takes anything from him.
- `Rooftops` (rooftops.gd): a row in `ROOFS` is a flat roof with a yellow ladder on its east side. Up there, `Place.aloft` is where he can walk, and only things with `"aloft": true` can be used. `Rooftops.on()` says whether he is. Whatever scene gets hold of him, he's put back on the ground first.
- `SneakIn` (sneak_in.gd): a shop in town at night, with somebody still in there. A side mission says who and where in `const SNEAK`, and `sneaky()` says whether there's any reason to go in. The rest comes by itself: the rounds, shelves he can't be seen through, what they ask when they catch him. `SneakIn.check(g, file, things)` is for its robot
- `Patrol` (patrol.gd): the Sheriff's rounds. `if await Patrol.pinched(s, "what the Sheriff tells his mother")` is for anybody else who has the law called on him. True if she's been to fetch him
- `LunchRush` (lunch.gd): noon to one, a line at the diner or one of two more places, one place at a time. `LunchRush.rush()` is whether it's on, `LunchRush.crowded()` whether he's in the middle of enough people to follow somebody unseen, and to be seen sneaking. A follow that `Tail` runs gets its crowd by itself. He never has to wait in the line
