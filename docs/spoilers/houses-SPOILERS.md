# SPOILERS: people's houses

The houses along the streets come from `game/extras/hs_*.gd`. A mat and a lit lamp by the door: he can go in. Otherwise he can knock.
Twenty two homes he can go into have nothing to do with the plot. `done_<home>` in `Extras.box("houses")` says he's seen the best of it.

| Home | Who | What | How it ends |
|---|---|---|---|
| boxes | Hollis | Moved in nine years ago, one box unpacked at a time (every four minutes) | The last box holds the lease. It's for the house next door |
| lava | Augie, Posy, Moe | The floor's lava. Cross to the cookie jar on cushions; fewer of them each time | After the third, he's officially fireproof, on a napkin |
| hide | Nora | County hide and seek champion. Somewhere else each time he comes in, and she can't help saying "warmer" | The eighth time she's behind him. After three wrong places, she says "Boo" |
| table | Luis | A restaurant with one table. Six dishes, seven minutes apart | He's a regular, and has a usual |
| lost | Thelma | Keeps what people lose. One mitten's his; three questions | He leaves it there, because it's looked after |
| piano | Miss Delphine | Find the bad note, three to a visit | After three visits she plays him the tune nobody's heard |
| heat | Burt, Enid | He breaks the tie over the thermostat. After two, the wire's behind the plant | It was never connected. He tells them (they start on the curtains) or doesn't |
| clocks | Mortimer | One of eight clocks is right: the one that says what the corner of the screen says | Three times running. They wait for you |
| plants | Ivy, Wendell | Five things lost behind five plants, one of them the mailman | It's a front room |
| show | Candace | A model home. The fridge, the couch and the oven have something real in them | She lives there. She sells it to herself |
| noises | Mr. Foley | Guess the noise, three a visit, nine in all | The one he never got is somebody in the next room |
| ball | Arnie | One rubber band a visit. It grows | At ten it won't go through the door, and it's called Norb |
| polls | Henrietta | Votes on things of no importance, five of them | He's all of the turnout. She'd put him down as likely |
| quiz | Rhoda | Three questions a visit, all of them true. First to three rounds | She was on the show once. She'd buzzed before the question. "Toaster" |
| jigsaw | Truman | Two thousand pieces of sky. Three to find by their shape | The last one's been on Norb's shoe since the first day |
| letters | Floyd | Writes to companies to say that things work. Norb picks a word | The third letter's to his brother. He writes back: "So is mine." |
| paint | Harriet | Can't settle on a color for the wall behind the dresser | It's where her son's heights are marked. She paints up to the edge |
| fish | Cecil | Pays rent to a goldfish. One question a visit | The house was left to a lawyer of the same name, who doesn't mind |
| sitter | Cleo | Has been watching somebody's house for three years, out of a suitcase. One thing unpacked a visit | They gave her the house long ago. She never got the first card |
| lift | Abner | Runs his front room as an elevator. One floor a visit | He'd never been told to get out at the roof. He's made it stars |
| museum | Lenore | A museum of one ordinary Wednesday. One exhibit a visit | Everybody she knew was home by six. Norb gives her something from today |
| weather | Otha | Forecasts the weather indoors. Norb does one room a visit | He got the parade wrong. He tries tomorrow: "Some." |

All of them go on having something to say afterwards.

Most of them have a door to a room that never opens (`"side"` in `HsHomes.HOMES`, done with `closed.gd`).

The houses that stay shut each have somebody behind the door (`hs_doors.gd`, 48 of them, three visits each and then the last two again), a noise
that can be heard going past, and something else to say, or nothing, once their windows have gone dark.
