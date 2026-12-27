# What money and Good Boy Points are for (purse.gd, treats.gd)

- **Dollars** buy about $3,000 of things: comics and figures (about $950), the lair (about $1,450 with paint), spy gear ($245), presents and
  the bicycle ($210), games ($70). Everything that pays only once comes to about $1,800 by a rough count,
  and the rest comes from jobs that keep turning up, so there's always something next.
- **Saving up**: whatever he last couldn't afford is kept in `Extras.box("purse").want`, and every payment says how far along he is. Give
  `Purse.spend(n, "its name")` a name for anything over a few dollars. Small change needs none.
- **Good Boy Points** used to run out of things to buy at 65 points, after about 25 cases. The chart now goes on: an allowance and a raise
  (today's list pays $6, then $8), new soles (a third more breath), a packed lunch, his coat taken up, air in the bicycle's tires (15% faster), a curtain (skills go up faster), three scenes with Mom (cards,
  cocoa, a cake), about 150 points in all. After that the jar: 5 points for $5, for good.
- **Closing a case** pays $4 (a quick one) or $8 (a long one, or the main story's), $2 more for a right first try, and for how far across
  town it went (Purse.fee and Purse.fare): up to $30, $10 for anywhere outside town. Before, only the distance paid, which came to nothing
  for 79 of the 118 cases, so a test game had $30 to its name with eight cases closed. An old save gets the difference once, up to $60.
  It's all on the card. **A tip** pays $3 and the distance, and one of the Sheriff's small crimes $4 or $2.
- **Odd jobs**: $4 or $8 more for going to see whoever wants it done, by how far that is from the card.

Test: `--from=after --extra=treats`.
