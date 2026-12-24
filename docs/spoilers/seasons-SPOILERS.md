# Seasons (game/extras/seasons.gd)

- The year only moves while he's free to walk somewhere with weather. A season's a hundred minutes. It starts in late summer.
- Trees turn one by one (`own` in the shader), drop their leaves, stand bare, and come back; about a quarter of them blossom. Snow comes in
  patches that meet. In winter a shower or a storm is snow instead.
- **The front yard** (`sn_yard`): four visits a season, eight minutes apart, with a choice at the first that shows in how it looks and ends.
  Spring, a garden (a tender comes up as a sunflower). Summer, a paddling pool that Mom ends up in too. Autumn, a pile of leaves. Winter, a
  snowman, and then a second one in curlers, which Mom won't own up to. Each one gives a point. All four: a hat and a medal.
- People remark on each season once a year (`TALK`).
- Test: `--from=after --extra=seasons`.
