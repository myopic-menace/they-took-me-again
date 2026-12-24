# Just A Town: how it works

Sandbox mode, under More to play. `game/extras/sandbox.gd` runs the days, `sandbox_odd.gd` has the strange things, `sandbox_says.gd`
what people say, `sandbox_who.gd` who's behind it.

- A save of its own. The town's number settles what's in the drawers, who's hiding what (`newtown.gd`, `secrets.gd`) and who's behind it all.
- **Strange**: one to four strange things a morning, 36 in all, three things to do with each. They're gone the next day.
- **Nosy**: how likely he is to be caught in a drawer (sneaking makes it a third as likely), how much people gossip and fall out.
- **Unlucky**: how often trouble turns up in the street (`trouble.gd`).
- Kinds of day: an ordinary one, everybody in a good mood, everybody cross, free tenders, new things in every drawer, flat Fizz, and so on. Two are never alike in a row.
- Three plans a day, never the ones he had yesterday, and only ones that can be done today. All three is a good day.
- **Who's behind it**: each strange thing says one thing about them. After three he can name them at The Board. He tells everybody (everybody likes him more) or shakes on it (they leave him something, most mornings). Two days later it's somebody else. Sixteen in all, the ones on the calendar.
- **Landmarks**: for every three strange things he looks into, he can ask one to stay. It's there for good. Eight at most.
- The front page is the biggest thing he did that day. The old ones are under the bed.
- Every seventh night there's a supplement: the week in numbers, what everybody thinks of him, and up to three points for good days.
- Medals: seven days, five good days, all 20 strange things, five landmarks.
- The main story, the town cases and the missions aren't in it.
