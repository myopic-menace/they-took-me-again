# People who come to him (extras/clients.gd, clean.gd, grill.gd, office.gd)

As his name gets around, people ask for him at the door and come down to the basement. One at a time, about ten minutes apart, by day, while he's home. If he says no, the case waits in The Files.

| Case | Who | Rank | What it was |
|---|---|---|---|
| A Dollar Too Much (`cl_dollar`) | Marlene | 2 (60) | There's too much in the bank's drawer. People are taking the pens and are too polite not to pay. |
| Not For Sale (`cl_sale`) | Enid | 2 (60) | Some Kid is using old FOR SALE signs to look for his tortoise. The tortoise is the rock in her petunias. |
| The Same Case Twice (`cl_twice`) | Both Petersons | 3 (120) | Each does the other's chores at night, because he thinks his brother has a bad back. Both of them hired Norb. |
| Number 14, Trivet Lane (`cl_street`) | Roberta | 4 (200) | A mapmaker made the street up, to catch copiers. The man at number 14 is Norb: nine years ago he wrote ten years of complaints in a week, and Mom still mails one a month. |
| The Last Second (`cl_polite`) | Brad, at the office | 4 | Ms. Quill corrects every video, because she thinks he could get better. |
| Forty Cold Ones (`cl_forty`) | The Sheriff, at the office | 5 (300) | Mrs. Hendershot took his forty unsolved cases home and solved them. Most of them were her own calls. |

They pay on top of the Post: $12, 14, 18, 22, 26 and 30, and half as much again for clean work.

**Clean work**: nobody caught him and he never named the wrong one. $2 more for a quick case, $6 for a long one. Nothing's taken away for the others.

**Questioning** (in four of the six): go easy, or push. What they do with their hands says which. Two misses and they clam up, and he has to say nothing for five seconds (not on Gentle). No misses at all: an extra clue on the case's page.

**The office**: the comic shop on Custard Street that shut after issue one. The terms go up in chapter six: the top rank (420), a letter from each of the four basement clients (he has it once their case is closed), and $1,200 in three parts (300, 400, 500, by the level). After the last one Marlene brings the key, and Mom's already in there. She's had NORB! painted on the counter. Eight walk-ins follow, one at a time, and the last is Mom: she's lost her son, and he'll be home for supper.

# The answering machine (extras/calls.gd)

It blinks when there's something on it. After six closed cases Mom gives him her old one, if he hasn't bought the $40 one. A message only ever talks about a case he has closed (`BACK`: twenty people calling back, once each), and two jobs come in by phone:

| Case | Who | Rank | What it was |
|---|---|---|---|
| The Usual Bench | Lyle, once "A Dollar Too Much" is closed | 2 | He and Marlene, from the bank, had been waiting for each other thirty feet apart. |
| It Rings At Two | Dot, once the pump case is closed | 3 | The phone company's machine has been calling the tarped pay phone since 1999, to ask if it's there. |

A job by phone has `"client": {who, rank, pay, after, call: [lines]}`. A follow-up is a row in `BACK`: the case, then who says what.
