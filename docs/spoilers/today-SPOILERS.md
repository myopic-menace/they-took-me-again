# An ordinary day (today.gd, supper.gd, tabledays.gd, lance.gd, mile.gd)

A page of the pad is the clock for all of it: `Today.num("day")` goes up by one after each supper, never by itself, so nothing is
missed by staying away.

- **The pad** (`td_pad`): three things a page, one each for work, home and town, $4 apiece, crossed off by themselves. Any of them can
  be swapped. A file in `extras/` adds its own with `static func todo()` (docs/extras.md).
- **Supper**: once all three are crossed off. Sixteen menus, what Mom says about two of the three, $8 and a Good Boy Point. She puts one
  letter on the fridge each time, and they spell out a message to him. When she's out, there's a note.
- **The folding table** (`fd_table`, across from the Sheriff's): fourteen kinds of day (one has nobody at it), dealt so that none comes back before the rest have
  been. The last one, once he's seen all the others, is the table's own birthday. Lloyd's wife found it, and called it Linda.
- **Mom's stories** (`tv`, upstairs, with Mom in): twelve parts of Dr. Lance, Space Surgeon. He guesses how each one comes out, with
  something in it that gives it away, and the next one opens with the answer. $2 if he's right. The answers: the Captain's leg, the
  Baroness, the one who doesn't remember, the fern, a hotel, Lance and the salt, Lance, the tea cart, the twin, a patient, Nurse Vivian.
  She's his wife. She took the job so that he'd keep on meeting her. The last part has no right answer.
- **The treadmill**: a tenth of a mile a page, from 0.4. At one mile he gets a sweatband.

Tests: `--from=after --extra=today`, `tabledays`, `lance`, `mile`.
