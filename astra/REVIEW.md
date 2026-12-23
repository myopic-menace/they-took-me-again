# The Basement Files review

Current findings use 5efe5ef9, the first playable main snapshot I checked after branching. The overnight branch itself starts at 3c6b3736, where there was no game code. No fixes applied.

## 1. Medium · Unlocked files run through the controls and off the panel

**Reproduced with the actual row function in Godot 4.8.** See game/cases.gd:234–244,262–269,279–295 and game/mini.gd:37–39,54–60.

Open Files with thirteen or more rows available. At 1280 × 800, the 540-pixel panel ends at y=670 and the hint baseline is 652. Calling Files.row with the centered area returns y=636–669 for row 13, right over the hint. Rows 14–16 start at 673, 710 and 747, outside the background. The mouse hit boxes follow those positions. The issue is overlap and contrast, not loss of keyboard access.

**Fix** — Window the list to twelve rows. Move the first visible index when selection wraps, draw just the current window and use the same offset for pointer input. Reserve footer space for the hint and page number. Check selection, tabs and clicking after wrapping both ways with sixteen entries.

## 2. Medium · Published photo list can contradict the player's evidence

**Confirmed by source, alternate route not replayed.** See game/game.gd:1017–1041 and game/story.gd:6–10,1055–1074.

During the three-photo objective, photograph the diner fridge, jukebox and mailbox. Each is a valid distinct oddity. The counter accepts any three. The next computer entry always lists the gnomes, mailbox and pond, including subjects the player may never have visited. The usual robot route masks this inconsistency.

**Fix** — Snapshot the three credited IDs when the objective completes and build the attachment captions from ODDITIES. Preserve that snapshot across saves. Test both the suggested route and three alternative subjects.

## 3. Low · Delayed wake-up can capture a freed actor

**Error reproduced, callback attribution unproven.** See game/game.gd:708–757. The all-cases robot logged “Lambda capture at index 0 was freed” twice, once just after entering the buy step and again during free play. It continued both times. The engine trace did not name a script.

To narrow it down, put a non-guard to sleep with the lecture action, then unload that actor within seven seconds. The timer captures the actor directly. The validity test inside the callback runs after Godot resolves its captures. Confirm with logging at timer registration and expiry before changing it.

**Suggested fix if confirmed** — Capture a WeakRef, resolve it inside the timeout and skip absent actors, or bind the timer to the actor's lifetime.

## Verification

On 5efe5ef9, Godot 4.8 stable reported REACH PASSED, HANDS PASSED and ROBOT DONE using these commands from the repository root in isolated test storage.

```sh
godot --headless --path game -s res://tests/reach.gd
godot --headless --fixed-fps 60 --path game res://tests/hands.tscn
godot --headless --fixed-fps 30 --path game -- --robot --cases
```

Scripts, scenes, fonts and shaders were staged for these runs. Voice files and audio were omitted. Missing-voice notices and dummy renderer shutdown warnings were not treated as gameplay defects. No visual or physical controller playtest.

An earlier read-only development snapshot bd94eb2e completed the normal route but stalled on the all-cases route at game/story.gd:341. A constant character dictionary was being modified directly. The newer snapshot already duplicates it at line 388 and completes that route. No further fix needed for that failure.
