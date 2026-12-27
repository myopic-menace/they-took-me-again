# The Basement Files

A comedy adventure for PC and Steam Deck. Norb Plunkett, 34, lives in his mother's basement and investigates
everything: the pies, the pigeons, the mayor, the tenders. Then the thing he was right about comes and gets him.

Made with Godot 4.8. The look is real 3D, drawn small and shown large. Every object, person, sound and tune
is made by code in this repository, apart from painted pictures and thirteen recorded sounds (`art/sounds`).

**Spoilers:** both mysteries are written down in `game/story.gd`, `game/cases.gd` and `docs/story-SPOILERS.md`.

## Where things are

| | |
|---|---|
| `game/story.gd` | the main story, as a list of steps: where, what to do, what changes |
| `game/wednesday.gd` | the Route 9 chapter of the story, and its pipe puzzle |
| `game/moon.gd` | the Moon chapter |
| `game/onair.gd` | the radio dial, The Basement Hour, and their small games |
| `game/camp.gd`, `game/places6.gd` | Lake Disappointment and its small games |
| `game/under.gd`, `game/places7.gd` | Underneath and its small games |
| `game/life.gd` | Passers-by, traffic, animals, and the odd things that happen |
| `game/loot.gd` | Everything that can be found in drawers, the hats, and the coat pages. Any prop kind in `Loot.KINDS` can be searched |
| `game/fair.gd` | The small games at the Harvest Fair. The rides that turn are at the end of `props11.gd` |
| `game/mayor.gd` | SPOILERS. A chapter that runs from the case `vote`, after the story |
| `game/ways.gd` | How each kind of Norb closes a case his own way, and what only he'd notice |
| `game/daily.gd` | The Conspiracy A Day calendar: one small case for every real day, dealt from the date |
| `game/extras/badges.gd` | Merit badges, for doing a mission well when it is played again |
| `game/extras/left.gd` | What is left to find, in the pause menu |
| `game/extras/perks.gd` | What the basement does for him, once it is done up: a step at a time, and a set at a time |
| `game/extras/plus.gd` | Again, From The Top: the story a second time, with cases that have changed |
| `game/settings.gd` | What the player likes, with `by(gentle, regular)`: every small game's numbers go through it, for the four challenge levels |
| `game/traits.gd` | Good points, known issues, and skills: the form at the start and what each one does |
| `game/tips.gd` | The Tip Line: the red phone, eighteen calls, and who gets the blame |
| `game/mom.gd` | SPOILERS. The chapter in 1989, played as Mom, from the case `lane89` (its place is in `places9.gd`) |
| `game/atlas.gd` | Norb's map: the place he's in, and everywhere |
| `game/kitchen.gd` | The dipping game and the bus line game |
| `game/zibs.gd`, `game/places5.gd` | the bonus chapter, played as somebody else |
| `game/chores.gd` | Mom's chart, and what the points buy |
| `game/cases.gd` | the town's conspiracies, and the page that lists them |
| `game/places*.gd`, `place.gd` | every map, and how a place works: walls, doors, sight, walking |
| `game/props*.gd`, `kit.gd` | every object, built from simple shapes |
| `game/person.gd`, `cast.gd` | how people are built and move, and who looks like what |
| `game/game.gd` | the game itself: walking, guards, photos, menus, and the verbs the story uses |
| `game/mini.gd`, `mini2.gd` | small games and full pages: radio, eye contact, bowling, computer, The Board, pockets |
| `game/filing.gd` | Paper: folders, sheets, photographs, stamps, tape and the reward stickers, for every page that is on paper |
| `game/ui.gd`, `stage.gd`, `shaders/` | panels and talking; camera, light and the pixel look |
| `game/sound.gd` | sounds and tunes |
| `art/src/build_audio.py` | makes every sound and tune |

Nobody speaks out loud: everything people say is read. Up to 0.35 there were recorded voices; the clips and the script
that made them are in the git history.

## Checking it

- `tools/play_through.sh`: a robot plays the whole story, every town case and every radio show.
- `godot --headless --fixed-fps 60 --path game res://tests/hands.tscn`: a pretend controller works the menus, small games, sneaking and saves.
- `godot --headless --fixed-fps 60 --path game res://tests/web.tscn`: reads every page and post on Norb's computer, a push at a time, and fails if one jumps.
- `godot --headless --path game -s res://tests/reach.gd`: everything on every map can be walked to.
- `godot --path game -- --robot --from=sneak1 --until=board --film=/tmp/pictures`: pictures of every scene. Step names are in `story.gd`.
- `godot --path game -- --from=arrive`: start playing at any step.

## Releasing

Raise the version in `game/project.godot` and `game/game.gd`, add `docs/changelog/<version>.md`, and merge to main.
The Release workflow builds the zip and publishes it once per version. `release/install-basement-files.sh` is the
installer that travels inside it.
