# What getting good at something opens (knacks.gd and the kn_ files)

Every skill has three things to do, at levels 2, 5 and 8. None of them is in the way of the main story. What he's done is in
`Extras.box("knacks")`. The coat page and the notice at a new level say what has opened, and a button he can't use yet says what it needs.

| Skill | 2 | 5 | 8 |
|---|---|---|---|
| Explaining | a talk at the microphone in Custard Park, 8 people | a harder one, 12 | the whole park, 18 |
| Sneaking | listens in on three whispering pairs, each names a can to find | through the window at Falls Box Co. | the back room there |
| Cardio | races the Jogging Man to the ice cream place | to the rec center | to the middle school |
| Rummaging | false bottoms in 14 of 100 drawers | 20, and up to $24 in all | 28, and things he hasn't got |
| Small Talk | Dot, Kiran, Ms. Quill | Wanda, Gus, Ida, the Sheriff | Steve, Mom |
| Snacking | Flo's paddle, Otto's heel | Paulie's square pie, Vivian's husband's bowl | Hattie's Sunday, Anton's tenders |
| Detecting | heel marks, a doormat, a clean spot | a handrail, dandelions, rice | a nail in a wall, which leads to a can |
| Sitting | the tomato, the kid, the full cup | the pilot, daffodils, the mime | Grandpa's office, the man in the long coat ($10) |

- **Falls Box Co.** makes the little tables out of pizza boxes. The Living Statue makes chairs for them in the back, one to every
  thousand boxes. Both end up on the pizza boxes in the basement. Whoever's seen starts again from the window, and loses nothing.
- **A talk**: before each of four parts somebody wants something. A wrong pick, and some of the crowd nod off. He can give it again.
- **A race**: no clock. He runs out of breath if he runs it all at once. Losing costs nothing. It ends if he gets on the bike.
- **Off the menu**: his Fizz goes down at 0.6 of its speed for 15 minutes of play.
- **Six cans** hold $38 between them. They're only there once somebody has said where.
- **Going over his notes** (Detecting 2 once a case, 8 twice) crosses out a clue that proves nothing. `KnEye.naming` gives the row, and it only
  works while `proof.gd` is there.
- **Well Rounded** is the medal for doing one thing from each skill.

Another way past something: `Knacks.can("sneak", 5)` and `Knacks.how("sneak", 5)` for the end of its button.

Test: `--from=after --extra=knacks`, and the same with kn_talks, kn_bench, kn_ears, kn_boxes, kn_race, kn_false, kn_words, kn_menu, kn_eye.
