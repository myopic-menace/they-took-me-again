# Goings on (game/extras/goings.gd)

Twelve things that turn up in Pudding Falls, one at a time: a hole, a door in the park, pies that say sorry, a line, a sign, the
statue's knitting, a pay phone, an egg, a grandfather clock, a couch, a snowman and a missing poster. Each is told in three parts.

1. It turns up. Norb does one thing or another about it (two choices).
2. A few minutes later it's got bigger, and in a different way depending on what he did. Two clues lie about town, each in a place that goes with it (the news and the thing itself say where), and what they say
   depends on the town: there are two true stories for each, and `Goings.why()` picks from the save's own number. He can choose now,
   or find both clues first and then say the truth.
3. It's over, one of four ways: two for the choices, two for the truths. What's left of it stays in the street for good.

- Nothing changes while he's looking: `_unseen()`. If he takes no notice for 25 minutes (`LONG`) it settles itself.
- After all twelve it goes round again, first with whatever has endings he hasn't seen, and with the other truth.
- People gossip about it while it's on (`gossip`) and bring it up once afterward (`after`), by how it ended.
- Hats and medals: Man About Town (all twelve), There's Always A Reason (five truths).
- Test: `--from=after --extra=goings`. Pictures of every state: `tests/goings.tscn`.
