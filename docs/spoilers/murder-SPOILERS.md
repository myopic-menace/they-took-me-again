# The Plumley Arms: how it works, and how it goes

Files: `game/extras/murder.gd` (the inn, the case, the whodunit) and `murder_games.gd` (the footprint, the machine, the casebook).

**The whodunit** is worked out fresh each time by `deal()`, and can always be solved:

- Three clues (the body says which hand, the flour which shoes, the glove which smell) fit exactly two of the six suspects.
- One of those two was with somebody, who says so too. The other says they were alone, in a room somebody else was really alone in. That's the one.
- The machine tells whether one person is lying. It's one reading a night.
- What with: the body says what shape. There are two things of each shape, and the right one has just been washed.
- Why: everybody knows somebody else's reason, so somebody at the inn knows the murderer's.
- Every question and every look is a minute: 13, 10, 9 or 8 of them, by challenge level. The robot deals 400 of them and checks that each has one answer.

**The case:** the dead man is Lester, an actor. He's been struck down at five past nine two hundred times and carried to the kitchen, and his script stops where he dies. He cries under the sheet because nobody has ever told him how it ends. Norb rings him up and tells him everything.

Afterwards the van goes there any time. Lord Plumley's hat comes with three murderers caught.
