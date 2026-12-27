class_name KnMenu
extends RefCounted
## Snacking (knacks.gd): six cooks who make something that isn't on the menu, for somebody who'd know what he was eating. It fills him up
## like anything that costs as much, and his Fizz goes down slower for a good while afterward. SPOILERS: docs/spoilers/knacks-SPOILERS.md

const LASTS := 900.0
const ASKS := "What isn't on the menu?"
const OFF := {
	"Flo": {"id": "menu_flo", "at": 2, "name": "The Paddle", "cost": 3, "ate": "It's all ten at once. It's like being introduced to a whole family in a hallway.", "talk": [["Flo", "Well, there's the paddle, sweetheart."], ["Norb", "What's the paddle?"],
		["Flo", "It's what's left on it, when I've made the day's. All ten, in no kind of order."], ["Norb", "Who gets it?"], ["Flo", "Me. In the back. With the light off."]]},
	"Otto": {"id": "menu_otto", "at": 2, "name": "The heel", "cost": 2, "ate": "It fought back. Then it was wonderful.", "talk": [["Otto", "Everyone asks for the middle."], ["Norb", "What's wrong with the end?"], ["Otto", "Nothing. The end was closest to the fire. It has seen things."],
		["Otto", "I tell people we throw it away."], ["Norb", "And do you?"], ["Otto", "...I tell people."]]},
	"Paulie": {"id": "menu_paulie", "at": 5, "name": "The square one", "cost": 4, "ate": "Four corners. Every bite's got somewhere to stand.", "talk": [["Paulie", "Three things. A square pie, a pie I'm proud of, and a mermaid."], ["Norb", "The square one."], ["Paulie", "How'd you know?"],
		["Norb", "You looked at the oven."], ["Paulie", "...My grandfather made it square. He only had the one box."]]},
	"Vivian": {"id": "menu_vivian", "at": 5, "name": "The one under the curtain", "cost": 4, "ate": "He cut the noodle by hand. It's got a wobble in it. I could tell he was nervous.", "talk": [["Vivian", "There's one my husband makes for himself. He won't come out. He'll pass it under the curtain."],
		["Norb", "Did he write a fortune for it?"], ["Vivian", "He does those himself, too."], ["Norb", "\"SORRY ABOUT THE WAIT. I SAW THE HAT, AND I STARTED OVER.\""]]},
	"Hattie": {"id": "menu_hattie", "at": 8, "name": "Grandmother's Sunday", "cost": 5, "ate": "It's warm milk that's been somewhere. I'd like to go there.", "talk": [["Hattie", "There's Grandmother's Sunday. Milk, nutmeg, and one thing I don't say out loud."], ["Norb", "Is it legal?"],
		["Hattie", "It's vanilla, baby. She owed a man for the vanilla."]]},
	"Anton": {"id": "menu_anton", "at": 8, "name": "Anton's basket", "cost": 6, "ate": "Five of them, on a doily. The third one's still my favorite. It always is.", "talk": [["Anton", "What is on the menu is already not for monsieur."], ["Norb", "What do YOU eat?"], ["Anton", "..."],
		["Anton", "There is a basket, monsieur. In the back. It is hot."], ["Norb", "Are those tenders?"], ["Anton", "It is chicken, monsieur, in the manner of a parking lot."]]},
}


## How fast his Fizz goes, for as long as it holds.
static func fed() -> float:
	var till := float(Extras.box("knacks").get("fed", 0.0))
	return 0.6 if G.seconds < till and till <= G.seconds + LASTS else 1.0


## Once they've said what they had to say.
static func offer(s: Story, who: String) -> void:
	if not OFF.has(who) or not Knacks.shown(s) or not s.g.place.folk.has(who): return
	var q: Dictionary = OFF[who]
	var g := s.g
	g.lock()
	var known := Knacks.did(q.id)
	s.right = 0
	var i := await g.ask([Bites.row(q.name, q.cost) if known else ASKS + Knacks.how("snack", q.at), "Bye"])
	s.right = -1
	g.hush()
	g.loose()
	if i != 0: return
	if not Knacks.can("snack", q.at):
		await g.talk([[who, "Everything's on the menu." if who != "Anton" else "Monsieur has a very quiet palate."]])
		return
	if not known: await s._case_talk(q.talk)
	if Purse.cash() < q.cost:
		g.bark(Fresh.of(["It's $%d. I'm $%d short. My stomach had already said yes." % [q.cost, q.cost - Purse.cash()], "I'm $%d short. That's worse, now that I know." % (q.cost - Purse.cash())]))
		return
	if not known:
		g.lock()
		s.right = 0
		var j := await g.ask([Bites.row(q.name, q.cost), "(Not now)"])
		s.right = -1
		g.hush()
		g.loose()
		if j != 0: return
	Purse.spend(q.cost)
	Sound.play("munch" if who != "Hattie" else "fizz")
	Bites.give(g, q.cost)
	Traits.learn("snack", 10.0 if not known else 2.0)
	Knacks.box()["fed"] = G.seconds + LASTS
	g.bark(q.ate)
	if Knacks.done(q.id): g.ui.toast(q.name, "He's full. Fizz lasts longer for a good while.", Color("6fbf5f"))
	G.save()


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: menu, " + t)
	Knacks.box().clear()
	G.chapter = maxi(G.chapter, 2)
	Purse.earn(g, 100)
	await g.go("pudding", "square")
	for who: String in OFF:
		var q: Dictionary = OFF[who]
		var k := Eats.who(who)
		if k == "" or Eats.info(k).who != who: bad.call(who + " doesn't run anything")
		var came := not g.place.folk.has(who)
		if came: g.place.person(who, g.norb.position.x + 1.0, g.norb.position.z)
		G.skills["snack"] = Traits.need(q.at - 1)
		await offer(g.story, who)
		if Knacks.did(q.id): bad.call(who + " gave in too soon")
		G.skills["snack"] = Traits.need(q.at)
		Knacks.box().erase("fed")
		var had := Purse.cash()
		G.fizz = 0.2
		await offer(g.story, who)
		if not Knacks.did(q.id) or Purse.cash() != had - q.cost or G.fizz <= 0.2 or fed() == 1.0: bad.call("%s: $%d, fizz %.2f" % [who, had - Purse.cash(), G.fizz])
		await offer(g.story, who)
		if Purse.cash() != had - q.cost * 2: bad.call(who + " won't make another")
		if came: g.place.drop(who)
	print("MENU: %d cooks" % OFF.size())
