# The Basement Files — comedy and player-facing text edit

**SPOILERS BELOW.** For the writing/implementation team, not an unspoiled player.

Reviewed main at `7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0` (0.52.0). This is a source-based editorial pass, not a played or rendered Steam Deck session. I retrieved the complete scoped text-source corpus in game/ including game/extras/ (304 source/config/test/README files; 104,613 lines). I inspected candidate player-visible literals across scripts, then reviewed surrounding dialogue, cases, item/medal definitions, UI, hints, forum and web copy, sign text and relevant runtime branches. Non-player debug/test strings are not recommendations. Generated variants and words baked into binary art were not individually seen on screen. I have not independently fact-checked the game's entire trivia library; the continuity notes below compare the game's own text. Length judgments are conservative source-based editorial judgments, not measured clipping.

**110 proposed line edits, worst first.** Start with contradictions, real typos, and tone problems; then actionable hints, small-screen cuts, voice/repetition and US localization. The existing premise, plot outcomes, case answers, objects, unlocks, and save identifiers stay as they are. All entries are proposed text only. Each literal below is decoded plain text, not GDScript syntax; escape the quotation marks when applying. Apply entries sharing a source line together. Never globally replace an ID or a resource name. Keep uppercase emphasis, markers, and format placeholders intact. Some short hints grow by a few words to identify an action but should remain in the same display slot; check the actual wrap at 1280×800. Keep the intentionally long timed speech in the convention activity intact. No new activities or plot changes proposed.

### 1. [game/extras/trouble.gd:54](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/trouble.gd#L54)

- Current: `All there. The fish's has expired. I'll have to have a word.`
- Problem: Typo: a double possessive/verb in the permit reward. Keeping the fish-as-license-holder is the joke.
- Replace with: `All there. The fish's permit expired. I'll have a word.`

### 2. [game/post.gd:10](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/post.gd#L10)

- Current: `Four cows were found on top of each other at the Hargrove farm on Tuesday. The bottom cow declined to comment. The top cow had a lovely view. Nobody is asking who did it, except one man, and he's asking everybody.`
- Problem: Continuity: the actual farm is Tillery Farm (story.gd:2108; atlas.gd:43; places.gd:518). No separate Hargrove farm is established in this case. Trim the equally repetitive closing clause.
- Replace with: `Four cows were found stacked at Tillery Farm on Tuesday. The bottom cow declined to comment. The top cow had a lovely view. One man has filed a report.`

### 3. [game/story.gd:1664](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/story.gd#L1664)

- Current: `Nothing. Forty one thousand posts and not one of them says "you were right, Norbert".`
- Problem: Continuity/clarity: Norb's own output is eleven thousand (extras/tv.gd:20,390; mayor.gd:194; cases.gd:787). Distinguish total board traffic from his posts without changing the established count.
- Replace with: `Forty-one thousand posts on the board. Not one says "you were right, Norbert".`

### 4. [game/extras/live.gd:150](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/live.gd#L150)

- Current: `She comes in the back way, Norbert. My best friend. Thirty four years, she's come in by the mops.`
- Problem: Continuity: this duration since 1989 implies a date incompatible with Norb being five in 1989 (cases.gd:317) and currently 34 (story.gd:2505). The current town year deliberately wavers. Preserve the 1989 event and relationship, not the arithmetic.
- Replace with: `She's my best friend, Norbert. All these years, she's come in by the mops.`

### 5. [game/cases.gd:237](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L237)

- Current: `Dad went out for solder in 1994. "Back in five." I've been searching the sky for thirty years. Maybe I should've checked the RECEIPTS.`
- Problem: Continuity: 1994 departure is core canon; "thirty years" plus the age on the same story is muddy. Avoid setting a different year or age.
- Replace with: `Dad went out for solder in 1994. "Back in five." I've searched the sky ever since. Should've checked the RECEIPTS.`

### 6. [game/extras/support.gd:438](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/support.gd#L438)

- Current: `Mine was four minutes. In 1994. I've been running this for thirty years, on FOUR MINUTES.`
- Problem: Continuity: 1994 is the fixed case date; the thirty-year elapsed figure narrows the floating timeline unnecessarily (also says 1989 = age five while Norb is 34). Keep the length and longstanding group.
- Replace with: `Mine was four minutes. In 1994. I've run this group ever since, on FOUR MINUTES.`

### 7. [game/extras/left.gd:30](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/left.gd#L30)

- Current: `The Pudding Post. There's a box of them on Main.`
- Problem: Continuity and clarity: the interactable is in the town square (places.gd:351–362), not a road named Main.
- Replace with: `The Pudding Post. Newsbox in the town square.`

### 8. [game/onair.gd:326](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/onair.gd#L326)

- Current: `When Norbert was four he wore a *bonnet to the bank and he told the teller he was a *princess and then he did a *puddle on the good carpet so we wrapped him in a *tablecloth and he sang the *bathtub song to the whole police department with no *trousers on and the mayor said that is a very *small boy and he still has the *photograph in his *wallet`
- Problem: Tone: the bleep-game's childhood story relies on toilet accidents, exposed clothing and gender embarrassment. The gag should be Mom's unstoppable affection, not humiliation. Preserve nine starred words and their order as the game's bleep targets.
- Replace with: `When Norbert was four he wore a *cape to the bank and he told the teller he was a *detective and then he wrote *CLASSIFIED on the deposit slip so they gave him a *stamp and he led a *parade through the police department with a *magnifier and the mayor said that is a very *serious boy and he still has the *photograph in his *wallet`

### 9. [game/extras/astir.gd:91](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/astir.gd#L91)

- Current: `Too much, sugar. But she spits in it for free.`
- Problem: Tone and character: Wanda's competitive warmth becomes an unpleasant accusation against Dot; the joke doesn't need contamination.
- Replace with: `Too much, sugar. She charges for the lid.`

### 10. [game/extras/mint.gd:297](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/mint.gd#L297)

- Current: `I can smell the ink. It's got LEAD in it. You can TASTE the lead.`
- Problem: Tone: tasting lead makes Norb's collector hobby disturbing rather than earnest; this is a repeat bark.
- Replace with: `I know that ink. Even the blue feels VINTAGE.`

### 11. [game/extras/mint.gd:297](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/mint.gd#L297)

- Current: `The gum's from 1989. I ate it. It ate BACK.`
- Problem: Tone: eating decades-old gum for a gross reversal. Keep the vintage-pack observation.
- Replace with: `The gum's from 1989. It's a historic landmark.`

### 12. [game/extras/trouble.gd:20](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/trouble.gd#L20)

- Current: `a clean pair of underpants`
- Problem: Tone: recurring goose event singles Norb out for an underwear humiliation; retain the existing rendered underwear prop and rescue interaction, but describe the laundry rather than laughing at his body. Pair with the next three replacements.
- Replace with: `a clean rocket-print garment`

### 13. [game/extras/trouble.gd:20](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/trouble.gd#L20)

- Current: `Sweetie! It's got your UNDERPANTS!`
- Problem: Tone: same event. Mom can be worried about the laundry, not humiliating him.
- Replace with: `Sweetie! It's got the LAUNDRY!`

### 14. [game/extras/trouble.gd:20](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/trouble.gd#L20)

- Current: `Those are the rocket ones. EVERYBODY can see the rocket ones.`
- Problem: Tone: insists on public exposure after the visual gag is already clear. Keep the rocket motif without shame.
- Replace with: `The rocket print! It's gone into ORBIT.`

### 15. [game/extras/trouble.gd:20](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/trouble.gd#L20)

- Current: `I'll wash them again, hon. Wave to the people, they've been worried.`
- Problem: Tone: the extended public embarrassment overplays Mom's helpfulness.
- Replace with: `Thanks, honey. I'll pin it on better.`

### 16. [game/places3.gd:34](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/places3.gd#L34)

- Current: `A rest stop. The Moon's a REST STOP. A quarter of a million miles of mystery, and it's a place to pee.`
- Problem: Tone: the cosmic rest-stop joke already lands at REST STOP; the bathroom punchline is low-value. Preserve place and scale.
- Replace with: `A rest stop. The Moon's a REST STOP. A quarter million miles of mystery, and there's a GIFT SHOP.`

### 17. [game/extras/concon.gd:73](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/concon.gd#L73)

- Current: `You want thick socks, a hat, and somebody to hold your spot while you pee.`
- Problem: Tone: the important kindness is saving a place in line. The bathroom detail is unnecessary.
- Replace with: `You want thick socks, a hat, and somebody to hold your spot.`

### 18. [game/extras/explain.gd:183](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/explain.gd#L183)

- Current: `The smell of a new book is glue breaking down. I've been huffing the library for twenty years. It's my only habit.`
- Problem: Tone: the glue/inhalant joke makes Norb needlessly unpleasant. Keep his book zeal without suggesting a habit.
- Replace with: `New books smell of glue. I like old books. All the opinions are ALREADY in them.`

### 19. [game/extras/explain.gd:122](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/explain.gd#L122)

- Current: `They used to put dead people's teeth in dentures. You could've been smiled at by somebody you'd BURIED.`
- Problem: Tone: corpse/denture body humor is a bad repeated lecture topic; the replacement remains comically pedantic without a new factual claim.
- Replace with: `If I ever get dentures, I want the receipt. I need a PAPER TRAIL for my smile.`

### 20. [game/extras/explain.gd:127](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/explain.gd#L127)

- Current: `George Washington's teeth weren't wood. It's much worse. I don't want to spoil your sandwich.`
- Problem: Tone: keep the existing subject but no revolting implication; insinuate paper bureaucracy instead.
- Replace with: `George Washington's teeth weren't wood. They should've put that on the DOLLAR.`

### 21. [game/extras/bigdays_facts.gd:118](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/bigdays_facts.gd#L118)

- Current: `Pencils don't have lead in them. They never did. We've been LICKING them for nothing.`
- Problem: Tone: no need to make an ordinary pencil fact disgusting. Keep its graphite/lead misconception.
- Replace with: `Pencils don't have lead in them. Never did. A whole school supply wrongly ACCUSED.`

### 22. [game/extras/smalltalk_town.gd:74](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/smalltalk_town.gd#L74)

- Current: `Somebody left a set of teeth on table four.`
- Problem: Tone: another repeat denture joke from Wanda (keep her table-number specificity). Paired response below.
- Replace with: `Somebody left a spoon on table four. A wooden one.`

### 23. [game/extras/smalltalk_town.gd:74](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/smalltalk_town.gd#L74)

- Current: `Soup, hon. So that adds up.`
- Problem: Tone: change linked punchline to preserve the three-line exchange after replacing dentures.
- Replace with: `Soup, hon. Came prepared.`

### 24. [game/extras/hm_minis.gd:210](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/hm_minis.gd#L210)

- Current: `Somebody licked that. With LOVE.`
- Problem: Tone: recurring correct-sort bark, unnecessarily saliva-based.
- Replace with: `They used the GOOD stamp.`

### 25. [game/extras/comics.gd:53](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/comics.gd#L53)

- Current: `I've been sweating ever since. It's not nerves. It's a very serious HYGIENE matter.`
- Problem: Tone: a ham noir narrator already has a better refrigerator gag; replace the hygiene explanation with noir wordplay.
- Replace with: `I kept my cool. Briefly. It was a very long night.`

### 26. [game/extras/comics.gd:338](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/comics.gd#L338)

- Current: `I had a man in yesterday who licked one.`
- Problem: Tone: recurring comic vendor can be meticulous, not disgusted.
- Replace with: `A man tried to fold one yesterday. I stood UP.`

### 27. [game/extras/nw_inn.gd:19](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/nw_inn.gd#L19)

- Current: `I ate the soap! I thought it was a MINT! I need another one, for the usual reason!`
- Problem: Tone: eating soap is a weak gross/unsafe gag; the requested object must remain soap. Paired customer reply below.
- Replace with: `The soap's a shell! I set it on the windowsill. I need one to USE!`

### 28. [game/extras/nw_inn.gd:19](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/nw_inn.gd#L19)

- Current: `It's not bad, is it? For a mint.`
- Problem: Tone: keep the customer's delight, not a soap-eating suggestion (paired).
- Replace with: `This one's for the sink.`

### 29. [game/extras/littletown.gd:20](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/littletown.gd#L20)

- Current: `A complete copy of Pudding Falls, the size of a parking space, was opened to visitors this weekend. "We update it Thursdays," said the Society. Residents came to look for themselves. Several asked to be made thinner.`
- Problem: Tone: body-image joke sends attention away from the miniature town. Preserve press report and model changes.
- Replace with: `A complete copy of Pudding Falls, the size of a parking space, opened this weekend. "We update it Thursdays," said the Society. Residents found themselves. Several asked for better parking.`

### 30. [game/story.gd:1659](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/story.gd#L1659)

- Current: `From down here. The truth gives me a rash.`
- Problem: Tone: the opening needs Norb's proud perspective, not a bodily reaction.
- Replace with: `From down here. I've got the BEST angle.`

### 31. [game/extras/shower.gd:24](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/shower.gd#L24)

- Current: `I wash at the kitchen sink. Like a COWBOY. Mom's shut the kitchen. She's got a chart. I've been told there's something I have to do, and it's in the BATHROOM.`
- Problem: Tone and readability: the joke is Norb's distrust of change and charts, not an unhygienic caricature. Keep the bathroom goal.
- Replace with: `The kitchen sink is a perfectly good system. Mom's shut the kitchen. She's got a chart. She wants me in the BATHROOM.`

### 32. [game/extras/shower.gd:26](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/shower.gd#L26)

- Current: `I know, hon. You've been having it since the summer. I've got a colander to do.`
- Problem: Tone: Mom sounds warmer when she's negotiating shared space, not shaming him.
- Replace with: `I know, hon. You've claimed that sink since summer. I've got a colander to wash.`

### 33. [game/extras/shower.gd:269](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/shower.gd#L269)

- Current: `And I don't NEED a shower. I found Dad's old aftershave. "Stag At Dusk." It said to use a dab. I did a dab on EVERYTHING.`
- Problem: Tone: keep the product joke and plot-neutral excuse; remove the bodily-overapplication punchline.
- Replace with: `I found Dad's old aftershave, "Stag At Dusk." A dab. I'm now IDENTICAL to a woodland creature.`

### 34. [game/extras/smalltalk_town.gd:216](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/smalltalk_town.gd#L216)

- Current: `I put out a bird bath. Not one of them used soap.`
- Problem: Tone: move the joke from hygiene to an improbable accusation.
- Replace with: `No birds will confirm who funded the birdbath.`

### 35. [game/extras/smalltalk_town.gd:210](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/smalltalk_town.gd#L210)

- Current: `Somebody got a hole in one on six. I had to sit him down. He'd never been happy before.`
- Problem: Tone: avoid taking a swipe at somebody's life; instead celebrate the ridiculously formal witness demand.
- Replace with: `Somebody got a hole in one on six. I had to sit him down. He kept asking for WITNESSES.`

### 36. [game/extras/explain.gd:276](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/explain.gd#L276)

- Current: `A cloud weighs a million pounds. It's just up there. On NOTHING. And I'm the crazy one.`
- Problem: Tone: Norb's confusion is funnier pointed outward at an absurd bureaucracy than a mental-health label.
- Replace with: `A cloud weighs a million pounds. Up there, on NOTHING. Inspect that BUILDING PERMIT.`

### 37. [game/extras/explain.gd:292](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/explain.gd#L292)

- Current: `That stain was here when we moved in. We've BOTH grown.`
- Problem: Tone: another stain joke makes the setting feel gross; Norb would turn the spot into an official landmark.
- Replace with: `That spot on the wallpaper's a landmark. I marked it on the MAP.`

### 38. [game/extras/odd.gd:78](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/odd.gd#L78)

- Current: `BACK OF THE DINER, HON. IT'S GOT A SMELL. IT'S NOT THE PIE.`
- Problem: Tone and clarity: this chore brief can get its joke from Wanda's directness and make the cleaning target explicit.
- Replace with: `BACK OF THE DINER, HON. THE WALL NEEDS A WASH.`

### 39. [game/glances.gd:53](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/glances.gd#L53)

- Current: `It's full of hot tar. It's the only thing in town that's stickier than my keyboard.`
- Problem: Tone: in a repeat inspect bark, make the tar a matter of official procedure rather than filth.
- Replace with: `It's hot tar. Somebody's paving the town without my SIGNATURE.`

### 40. [game/glances.gd:83](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/glances.gd#L83)

- Current: `Empty boxes. New ones. You can't fake a grease stain. That takes YEARS.`
- Problem: Tone: Norb's obsessive filing habits make a better repeat joke than old stains.
- Replace with: `Empty boxes. New ones. They've got them filed by SIZE. I file by YEAR.`

### 41. [game/extras/lair.gd:10](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lair.gd#L10)

- Current: `From a children's meal. Mom kept it since 1991. It still fits. THAT'S the sad part.`
- Problem: Tone: the hat reward should reward his sentimental attachment, not make the player feel bad about him.
- Replace with: `From a children's meal. Mom kept it since 1991. I've kept the receipt. ROYAL DOCUMENTS.`

### 42. [game/extras/lair.gd:92](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lair.gd#L92)

- Current: `"We could not tell which part was the owner."`
- Problem: Tone: the magazine's cozy-room joke should target the excessive decor rather than the person.
- Replace with: `"We sat down. It took three of us to get up."`

### 43. [game/extras/smalltalk_town.gd:231](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/smalltalk_town.gd#L231)

- Current: `I dropped one on the floor. You know what I did? I put it on HIS tray.`
- Problem: Tone: rival business banter works without contamination or deliberately harming somebody's food.
- Replace with: `I dropped one. Know what I did? I billed HIS side of the counter.`

### 44. [game/cases.gd:97](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L97)

- Current: `He sits in the town square. He's been there since spring.`
- Problem: Clarity: names the place but not the interactable; the player needs the pigeon rather than an unidentified man.
- Replace with: `Inspect the pigeon in the town square. Same perch since spring.`

### 45. [game/cases.gd:167](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L167)

- Current: `Take a look at second place.`
- Problem: Clarity: the rank is not itself an object.
- Replace with: `Inspect the second-place mannequin.`

### 46. [game/cases.gd:201](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L201)

- Current: `Tender Is The Night, in the food court at Pudding Plaza.`
- Problem: Clarity: names the shop, not the conversation target.
- Replace with: `Talk to Tammy at Tender Is The Night, Pudding Plaza.`

### 47. [game/cases.gd:202](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L202)

- Current: `Hear the other side. Nugget Nation. Keep your hands visible.`
- Problem: Clarity: identify the person to approach while keeping the joke.
- Replace with: `Talk to Hank at Nugget Nation. Keep your hands visible.`

### 48. [game/cases.gd:242](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L242)

- Current: `Talk to the man in the line.`
- Problem: Clarity: specify the location without revealing the person's identity.
- Replace with: `Talk to the man waiting at Circuit Hut.`

### 49. [game/cases.gd:265](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L265)

- Current: `Go next door. Bring the map.`
- Problem: Clarity: next door relative to what? Give the player's home as anchor; retain the map.
- Replace with: `Go next door to your house. Bring the map.`

### 50. [game/cases.gd:276](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L276)

- Current: `Check the trash. It's always in the trash.`
- Problem: Clarity: the target is a particular bin, not every bin in town.
- Replace with: `Check the trash can at WPUD.`

### 51. [game/cases.gd:300](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L300)

- Current: `Talk to the gentleman.`
- Problem: Clarity: use the actual target's name.
- Replace with: `Ask Earl by the car.`

### 52. [game/cases.gd:301](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L301)

- Current: `Talk to the lady.`
- Problem: Clarity: distinguish the second target from other townspeople.
- Replace with: `Ask June by the car.`

### 53. [game/cases.gd:431](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L431)

- Current: `Debrief the brain. She's at the library.`
- Problem: Clarity: name the librarian; the epithet alone is ambiguous.
- Replace with: `Debrief Ms. Quill at the library.`

### 54. [game/cases.gd:448](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L448)

- Current: `It came in the mail. No stamp. It was STILL WARM.`
- Problem: Clarity: point to the mailbox, not merely the delivery method.
- Replace with: `Check the mailbox at home. No stamp on this one.`

### 55. [game/cases.gd:452](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L452)

- Current: `Six stamps. The mat's warm.`
- Problem: Clarity: the next action is standing on the lawn mat.
- Replace with: `Six stamps. Back to the lawn mat.`

### 56. [game/cases.gd:453](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L453)

- Current: `Seven stamps. You know where the mat is.`
- Problem: Clarity: a returning player may not remember the mat.
- Replace with: `Seven stamps. Back to the lawn mat.`

### 57. [game/cases.gd:454](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L454)

- Current: `Eight stamps. The mat's got a dent in it now. It's ME.`
- Problem: Clarity: keep the Norb joke but give the action.
- Replace with: `Eight stamps. Stand on the lawn mat. My DENT.`

### 58. [game/cases.gd:455](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L455)

- Current: `Nine stamps. The next one's FREE.`
- Problem: Clarity: preserve the reward joke and specify where to go.
- Replace with: `Nine stamps. Back to the mat. Next one's FREE.`

### 59. [game/cases.gd:456](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L456)

- Current: `Write it up. The world's got a right to KNOW.`
- Problem: Clarity: indicate the actual reporting interface and location.
- Replace with: `Report it on the basement PC. The world must KNOW.`

### 60. [game/cases.gd:728](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L728)

- Current: `The sign outside The Greasy Comet.`
- Problem: Clarity: make the objective an action, not a noun phrase.
- Replace with: `Inspect the sign outside The Greasy Comet.`

### 61. [game/extras/lockedroom.gd:18](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lockedroom.gd#L18)

- Current: `It goes on The Board. By the stairs.`
- Problem: Clarity: distinguish the basement corkboard from other boards.
- Replace with: `Use the corkboard in the basement.`

### 62. [game/extras/swapmeet.gd:25](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/swapmeet.gd#L25)

- Current: `It goes on The Board. With a raisin next to it.`
- Problem: Clarity: the raisin is a flavor joke, not an additional objective.
- Replace with: `Use the basement corkboard. With a raisin.`

### 63. [game/extras/cover.gd:16](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/cover.gd#L16)

- Current: `Something went wrong at the end. Take it to The Board.`
- Problem: Clarity: specify which board, not a vague destination.
- Replace with: `Review what happened on the basement corkboard.`

### 64. [game/extras/left.gd:38](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/left.gd#L38)

- Current: `Turn the dial slowly. Some of them are thin.`
- Problem: Clarity: distinguish narrow tuning bands from thin objects.
- Replace with: `Tune slowly. Some stations have narrow signals.`

### 65. [game/extras/left.gd:68](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/left.gd#L68)

- Current: `It opens whenever he does. Three stars a shift.`
- Problem: Clarity: explicitly name the activity and rating target.
- Replace with: `Work the snack stand. Three stars per shift.`

### 66. [game/extras/shower.gd:35](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/shower.gd#L35)

- Current: `Two pillars. Neither of them means what it SAYS.`
- Problem: Clarity: the fixture names are the actual targets.
- Replace with: `Try the hot and cold knobs. Neither tells the TRUTH.`

### 67. [game/extras/shower.gd:35](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/shower.gd#L35)

- Current: `It's up there. It's got two hundred EYES.`
- Problem: Clarity: name the fixture and retain the exaggerated suspicion.
- Replace with: `Look up at the showerhead. Two hundred EYES.`

### 68. [game/extras/left.gd:34](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/left.gd#L34)

- Current: `Stand about. Something'll happen.`
- Problem: Clarity and US voice: put the location and observation in the short hint, not only the longer help.
- Replace with: `Wait outdoors. Watch for odd sights.`

### 69. [game/extras/lair.gd:11](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lair.gd#L11)

- Current: `Get the basement as fresh as it goes.`
- Problem: Clarity: the award checks the actual freshness threshold of 10 or less (lines 263–275, 549); give the measurable goal.
- Replace with: `Get basement stuffiness to 10 or less.`

### 70. [game/extras/lair.gd:11](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lair.gd#L11)

- Current: `Impress everybody who comes to see the lair.`
- Problem: Clarity: the trigger is having all seven guests counted (lines 269–275), not a subjective impression.
- Replace with: `Impress all seven lair guests.`

### 71. [game/extras/lair.gd:422](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lair.gd#L422)

- Current: `It's in the basement. Put it somewhere, with The Master Plan.`
- Problem: Clarity: name the furnishing interface and the action as one instruction.
- Replace with: `It's in the basement. Place it with The Master Plan.`

### 72. [game/extras/left.gd:47](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/left.gd#L47)

- Current: `Post. Be right. Be nodded at.`
- Problem: Clarity: the rank progress depends on forum participation; the line is funny but not an instruction.
- Replace with: `Post on the forum. Earn nods to rank up.`

### 73. [game/extras/lockedroom.gd:414](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/lockedroom.gd#L414)

- Current: `So there's four puzzles. Each one's a color, and it gives you a number. The clues are, like, in the furniture. Then you type it in by the door. You've got till the clock stops.`
- Problem: Readability: reduce the instruction to its essential ordered steps, preserving colors, digits, location and timer.
- Replace with: `Four puzzles, four colors. Each gives a digit. Search the furniture, then enter the code by the door before time runs out.`

### 74. [game/extras/workshop.gd:749](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/workshop.gd#L749)

- Current: `It can't end until every item's dealt with. That's the rule. Sit down. You'll need to nod when it's a nod, and you'll need to keep VERY still when anybody says "volunteer".`
- Problem: Readability: preserve the two player inputs and the meeting requirement; remove repeated wording.
- Replace with: `We finish every item. Sit. Nod for approval; when they say "volunteer," keep VERY still.`

### 75. [game/petty.gd:306](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/petty.gd#L306)

- Current: `Look at where it happened. Have a word with folks. See what they've got on them, and who says they were with who. Then come and tell me a name.`
- Problem: Readability: keep the venue, evidence, alibis and reporting action in a short instruction.
- Replace with: `Check the scene. Compare what folks have on them and who backs their alibis. Bring me a name.`

### 76. [game/extras/workshop.gd:624](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/workshop.gd#L624)

- Current: `He's sat down. He's not moving. One finger's going click, click. His mouth's come open. He's pushed his glasses up. He hasn't got glasses. He's leaned in. He's typed one word. He's laughed at it. ALONE.`
- Problem: Readability: a timed or recognition-based gag needs every mime clue but not repeated sentence beginnings.
- Replace with: `He sits still. Click, click. Mouth open. Pushes up glasses he doesn't have. Leans in, types one word, laughs. ALONE.`

### 77. [game/extras/workshop.gd:622](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/workshop.gd#L622)

- Current: `He's got something up to his ear. He's nodding. He's nodding. He's put it down on the table. He's walked round the chair. He's made a sandwich. He's picked it up again. He's STILL nodding.`
- Problem: Readability: retain all the mime cues in shorter beats.
- Replace with: `Something to his ear. Nods. Sets it down, walks around the chair, makes a sandwich. Picks it up. STILL nodding.`

### 78. [game/extras/workshop.gd:620](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/workshop.gd#L620)

- Current: `He's leaning on something. He's pushing. He's really PUSHING. He's stopped. He's reading something, at eye height. He's gone red. He's... pulling.`
- Problem: Readability: keep the visual sequence and the final physical punchline.
- Replace with: `He's leaning. PUSHING. Stops to read something at eye level. Goes red. He's... pulling.`

### 79. [game/cases.gd:20](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L20)

- Current: `Since Marge left him he sits in that kitchen every night at two and has a slice and a cry. I bake one extra. I put thirty nine on the sign so he won't think he's been counted.`
- Problem: Readability and spelling: protect the emotional pivot, the exact time and the extra pie; hyphenate the number.
- Replace with: `Since Marge left, Dale comes in at two for a slice and a cry. I bake one extra. I put thirty-nine on the sign so he won't feel counted.`

### 80. [game/noir.gd:277](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/noir.gd#L277)

- Current: `Four facts. It breathes through its NOSE. It smells of ranch. It wears a hat. And it's a man and three quarters. Whoever's still standing when I'm done: that's him.`
- Problem: Readability: an actionable deduction should scan in short beats; retain all four clues.
- Replace with: `Four facts. Breathes through its NOSE. Smells of ranch. Wears a hat. A man and three quarters. Last one standing is him.`

### 81. [game/extras/nw_inn.gd:182](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/nw_inn.gd#L182)

- Current: `She did nights, on the desk. I did days. So we were never up at the same time. I'd wake at three, and I'd pull this. And it'd ring, down there. And she'd pick up, and she'd say, "Front desk."`
- Problem: Readability: preserve the sincere story and the repeated phrase without making the player wade through repeated conjunctions.
- Replace with: `She worked nights at the desk. I worked days. I'd wake at three, pull this, and hear her downstairs: "Front desk."`

### 82. [game/court.gd:142](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/court.gd#L142)

- Current: `Forty one pounds. Biggest bass this county ever caught. He's been over the judge's bench since 1961. And this morning there's no Dennis, and there's a cat asleep in his box.`
- Problem: Readability and spelling: hyphenate the compound number; preserve record, year, disappearance and cat clue.
- Replace with: `Forty-one pounds, county record. Above the judge's bench since '61. This morning Dennis is gone. A cat's asleep in his box.`

### 83. [game/extras/nights.gd:225](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/nights.gd#L225)

- Current: `I've never had a job. I've had "projects". But everything that happens in this town happens after midnight, and somebody's PAYING people to stand next to it.`
- Problem: Readability and voice: confident project-minded Norb, rather than flattening him to unemployment; retain what the work is.
- Replace with: `I have PROJECTS, not jobs. Everything happens after midnight. Now somebody's PAYING me to stand next to it.`

### 84. [game/extras/smalltalk_away.gd:24](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/smalltalk_away.gd#L24)

- Current: `Lost property's a trouser leg and a beard. If they're yours, don't tell me how.`
- Problem: US signage and voice: lost and found, pant leg. Keep the bizarre convention detritus.
- Replace with: `Lost and found has one pant leg and a beard. Don't tell me how.`

### 85. [game/extras/astir.gd:94](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/astir.gd#L94)

- Current: `I'm just popping round to Ida's, hon. She's got a new jigsaw.`
- Problem: US voice: Mom's natural neighborly phrase should be visiting, not popping round. Preserve the puzzle.
- Replace with: `I'm heading over to Ida's, hon. She's got a new puzzle.`

### 86. [game/extras/workshop.gd:468](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/workshop.gd#L468)

- Current: `There's one wire loose in here. I'll nip out for solder. We'll have it done for your birthday, and we'll stay up and listen ALL night.`
- Problem: US voice in Dad's memory; retain the exact errand and promise (plot-critical).
- Replace with: `One wire's loose. I'll run out for solder. It'll be ready for your birthday, and we'll listen ALL night.`

### 87. [game/extras/folk.gd:11](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/folk.gd#L11)

- Current: `He's got a drawer for the crimes nobody wants. He lets me have a go at it.`
- Problem: US voice, dossier summary. Clarify the existing drawer activity.
- Replace with: `He's got a drawer of crimes nobody wants. I get to work the cases.`

### 88. [game/extras/folk.gd:51](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/folk.gd#L51)

- Current: `The railway. Ninety feet of it.`
- Problem: US transit description; the tiny railroad is the joke.
- Replace with: `The railroad. Ninety feet of it.`

### 89. [game/post.gd:42](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/post.gd#L42)

- Current: `Pudding Falls has the most reliable railway in America, at ninety feet. A passenger rode to the end of the line on Tuesday. He says it hasn't changed since the start of the line.`
- Problem: US newspaper style, preserve the 90-foot gag.
- Replace with: `Pudding Falls has America's most reliable railroad, at ninety feet. A passenger rode to the end Tuesday. He says it looks just like the start.`

### 90. [game/cases.gd:532](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L532)

- Current: `There's a railway under Pudding Falls. It's ninety feet long. It's never been late, and it's never been anywhere.`
- Problem: US speaker voice, not a different location.
- Replace with: `There's a railroad under Pudding Falls. Ninety feet. Never late. Never been anywhere.`

### 91. [game/cases.gd:532](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L532)

- Current: `There's one line in red on the timetable. "TUESDAY, 8 PM. SPECIAL SERVICE. ONE HUNDRED PASSENGERS. LIGHTS OFF. NO WHISTLING. N.P."`
- Problem: US signage; preserve every plot clue, time and number.
- Replace with: `A line in red on the schedule. "TUESDAY, 8 PM. SPECIAL SERVICE. ONE HUNDRED PASSENGERS. LIGHTS OFF. NO WHISTLING. N.P."`

### 92. [game/story.gd:1023](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/story.gd#L1023)

- Current: `Read the timetable`
- Problem: US controller prompt, shorter.
- Replace with: `Read the schedule`

### 93. [game/petty.gd:64](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/petty.gd#L64)

- Current: `Somebody's changed the timetable. They've crossed out "9:00" and written "WHENEVER HE GETS HERE". Now he's ALWAYS on time.`
- Problem: US mystery wording. Same clue and quote.
- Replace with: `Somebody changed the schedule. Crossed out "9:00" and wrote "WHENEVER HE GETS HERE". Now he's ALWAYS on time.`

### 94. [game/places.gd:509](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/places.gd#L509)

- Current: `Closed. "BINGO CANCELLED, NUMBERS MISSING."`
- Problem: American spelling on a town sign; coordinate the case title and other reference.
- Replace with: `Closed. "BINGO CANCELED, NUMBERS MISSING."`

### 95. [game/cases.gd:117](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/cases.gd#L117)

- Current: `Bingo Is Cancelled`
- Problem: American spelling, title; preserve the case ID and dependency.
- Replace with: `Bingo Is Canceled`

### 96. [game/decaf.gd:224](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/decaf.gd#L224)

- Current: `Bingo's been cancelled for SIX YEARS.`
- Problem: American spelling, same recurring case reference.
- Replace with: `Bingo's been canceled for SIX YEARS.`

### 97. [game/hair.gd:127](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/hair.gd#L127)

- Current: `"3:00. BANGS. CANCELLED. SHE'D ONLY REGRET IT." ...That's a very HONEST airline.`
- Problem: American spelling, printed salon departure note. Joke is otherwise good.
- Replace with: `"3:00. BANGS. CANCELED. SHE'D ONLY REGRET IT." ...That's a very HONEST airline.`

### 98. [game/props21.gd:67](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/props21.gd#L67)

- Current: `CANCELLED`
- Problem: American spelling, drawn sign text rather than a source identifier.
- Replace with: `CANCELED`

### 99. [game/petty.gd:60](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/petty.gd#L60)

- Current: `The Mayor's Moustache`
- Problem: American spelling on a case title (not the artwork ID).
- Replace with: `The Mayor's Mustache`

### 100. [game/extras/homes.gd:713](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/homes.gd#L713)

- Current: `Your reports have been catalogued, Mr. Plunkett.`
- Problem: American spelling; keep librarian's methodical voice.
- Replace with: `Your reports have been cataloged, Mr. Plunkett.`

### 101. [game/extras/shower.gd:513](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/shower.gd#L513)

- Current: `Next door's filled a paddling pool.`
- Problem: American Ohio phrasing; this is clock-pressure text, not a joke to obscure.
- Replace with: `Next door filled a kiddie pool.`

### 102. [game/extras/concon.gd:249](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/concon.gd#L249)

- Current: `It's a paddling pool. It's a paddling pool of CHIPS. There's a spade.`
- Problem: American phrasing: kiddie pool/shovel, not paddling pool/spade.
- Replace with: `It's a kiddie pool of CHIPS. There's a shovel.`

### 103. [game/extras/cover.gd:197](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/cover.gd#L197)

- Current: `Look at them. The whole town. In their DRESSING gowns.`
- Problem: American phrasing; house robes fit what's visible.
- Replace with: `Look at them. The whole town. In BATHROBES.`

### 104. [game/extras/midnight.gd:31](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/midnight.gd#L31)

- Current: `People have been standing outside the big Circuit Barn since teatime. Asked what they were waiting for, one said "midnight". Asked what happens then, he said "shh".`
- Problem: American newspaper cadence rather than English teatime.
- Replace with: `People lined up outside the big Circuit Barn before dinner. Asked why, one said "midnight." Asked what happens then, he said "shh."`

### 105. [game/extras/realdays.gd:103](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/realdays.gd#L103)

- Current: `I'm thankful for net curtains, Norbert. And for you. You never close yours.`
- Problem: US voice; Ida is a precise American neighbor.
- Replace with: `I'm thankful for sheer curtains, Norbert. And for you. You never close yours.`

### 106. [game/extras/littletown.gd:385](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/littletown.gd#L385)

- Current: `The holiday timetable. It doesn't END`
- Problem: American UI wording: holiday train schedule. Keep mode identity.
- Replace with: `Holiday schedule. It doesn't END`

### 107. [game/extras/littletown.gd:395](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/littletown.gd#L395)

- Current: `The holiday timetable: %d trains`
- Problem: American UI consistency; maintain numeric placeholder and mechanic.
- Replace with: `Holiday schedule: %d trains`

### 108. [game/extras/littletown.gd:401](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/littletown.gd#L401)

- Current: `I'm the STATION MASTER. There's a holiday timetable now.`
- Problem: American player voice, companion wording to mode label.
- Replace with: `I'm the STATION MASTER. There's a holiday schedule now.`

### 109. [game/extras/astir.gd:93](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/extras/astir.gd#L93)

- Current: `How long have you done?`
- Problem: Voice: the phrasing sounds unnatural for an American character.
- Replace with: `How long have you been out?`

### 110. [game/glances.gd:76](https://github.com/myopic-menace/they-took-me-again/blob/7ee4ca14487267eb6f8b8dcd57aa2c2b7e3f71d0/game/glances.gd#L76)

- Current: `A tree. It's the same tree as the last tree. I'm being fobbed off with TREE.`
- Problem: Voice: use American speech and give the replica complaint a crisp payoff.
- Replace with: `A tree. Same as the last one. They copied and pasted the whole FOREST.`

## Ten running jokes worth another payoff

These are optional one-time small-talk or inspection lines in already unlocked contexts, not new quests. Use each at most once; the originals work because the sincerity survives the absurdity. The suggested lines are new copy, not existing content.

1. **The trilby/fedora dispute** — Existing examples: game/net.gd:102–107,148; game/story.gd:854; game/extras/smalltalk_town.gd:224–228. At Reginald's, one optional exchange after the existing hat lesson: “I've labeled it TRILBY, sir. Underneath it says ‘no correspondence.’” Norb can simply nod. The satisfaction comes from someone finally being on his side.

2. **Sheriff Buckley's catch-all swamp gas** — Existing examples: game/story.gd:1438; game/extras/uptown.gd:141. On an ordinary clear evening, Buckley: “Nothing in the sky tonight, Norbert. I've filed it as gas on its day off.” One bark, no new investigation.

3. **Mrs. Hendershot records EVERYTHING** — Existing examples: game/extras/smalltalk_town.gd:29–39; game/story.gd:1439. After Norb has been helping neighbors, offer a single door-adjacent exchange: “10:04. You held the door for me. 10:05. Still holding. I've put down ‘very polite, slightly stuck.’”

4. **Regular Steve's literal human customs** — Existing examples: game/extras/smalltalk_town.gd:40–50. At a routine conversation with Steve: “I HAVE PURCHASED A COLD CASE. IT HAS SIX SODAS.” Norb can take this at face value. The pleasure is their compatible literalism.

5. **Mom's practical food-based affection** — Existing examples: game/extras/smalltalk_town.gd:6–17; game/story.gd:1437. One existing evening Mom small-talk slot: “I left your plate by the radio, honey. It's not evidence till it's cold.” Follow with a quiet thank-you, not a second punchline.

6. **Kiran's heroic retail indifference** — Existing examples: game/extras/smalltalk_town.gd:62–72; game/story.gd:1442. At the shop after established repeat visits: “Dude, the warranty says normal use. I called them. Apparently nobody's tried that.” Don't open another task.

7. **Gus answers the actual question and no more** — Existing examples: game/extras/smalltalk_town.gd:105–113; game/story.gd:1446. On a subsequent farm visit: Norb: “Did the cow see anything?” Gus: “Clouds.” Norb: “And?” Gus: “Kept looking.” Let the silence finish it.

8. **The board's string is a whole world model** — Existing examples: game/extras/explain.gd:295; game/extras/lair.gd:34. One later optional board inspect, after an existing case is closed: “I bought a second spool. It's not new evidence. It's INFRASTRUCTURE.” No new item or requirement.

9. **Eleven is ten plus care** — Existing examples: game/extras/onemore.gd:31–43; game/story.gd:1438–1439. After the existing number case resolves, optional Dot small talk: “Ten receipt copies. I kept an extra for your file.” Norb: “...Thank you, Dot.” Don't repeat the numeral loudly; let the player recognize it.

10. **Ms. Quill's precision vs Norb's perpetual lecture** — Existing examples: game/story.gd:1441; game/extras/smalltalk_town.gd:51–61. After Norb has solved cases and visits the library, Quill: “Somebody asked me to explain your filing system. I've given the index a day off.” A single understated response; don't follow with Norb explaining it again.

## Handoff guardrails

After applying selected edits, run the existing words/readability tests and the scripted dialogue/goal checks. Spot-check at 1280×800 with the controller, especially multi-line mime clues, the board hints, the radio bleep puzzle (nine targets), title/medal localization, and text with substitutions. Shorten before reducing type size. Do not change trivia answer strings, event ordering, item IDs or scoring logic. Check the newly reworded bleep story and compound case names against any exact-text expectations. The already-strong jokes that use real stakes or affection should be left alone, even when they are longer.
