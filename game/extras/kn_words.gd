class_name KnWords
extends RefCounted
## Small Talk (knacks.gd): a question he'd never have got around to asking, for nine people he's known for years. Once each. A couple of
## them tell him where something is. SPOILERS: docs/spoilers/knacks-SPOILERS.md

const ASK := {
	"Dot": {"id": "word_dot", "at": 2, "say": "Ask about her feet", "find": "dot", "talk": [["Norb", "How are your feet?"], ["Dot", "Flat. Why?"], ["Norb", "You're on them all day."], ["Dot", "..."], ["Dot", "Nineteen hours, Saturday."], ["Norb", "You should have a stool."],
		["Dot", "Had one. Sold it."], ["Norb", "Who to?"], ["Dot", "A fella who looked tired."], ["Dot", "There's a can out back, by pump four. Change folks left. Take it before I count it."]]},
	"Kiran": {"id": "word_kiran", "at": 2, "say": "Ask what he thinks about all day", "talk": [["Kiran", "Lids, man."], ["Norb", "Lids?"], ["Kiran", "Like, everything's got a lid. Cup. Jar. My car's got a lid."], ["Norb", "That's a roof."],
		["Kiran", "Roof's the lid of a house, dude."], ["Norb", "...So what's the lid of a basement?"], ["Kiran", "The house, man."], ["Norb", "..."], ["Kiran", "You've got a really good lid."]]},
	"Ms. Quill": {"id": "word_quill", "at": 2, "say": "Ask what she's reading", "talk": [["Ms. Quill", "A mystery, Mr. Plunkett. I am on page two hundred and twelve."], ["Norb", "Who did it?"], ["Ms. Quill", "The gardener. A patron wrote it on page nine, in pencil."],
		["Norb", "Somebody wrote in the ending?"], ["Ms. Quill", "I have his handwriting. I have his card. I know his shoes."], ["Norb", "What are you going to do to him?"], ["Ms. Quill", "He has reserved the sequel."], ["Ms. Quill", "I have been through it with a pencil."]]},
	"Wanda": {"id": "word_wanda", "at": 5, "say": "Ask what SHE'D order", "talk": [["Wanda", "Me? Hon, I'm the one who brings it."], ["Norb", "If somebody brought it to you."], ["Wanda", "..."], ["Wanda", "Grilled cheese. Burnt on one side."], ["Norb", "Why only one?"],
		["Wanda", "So you'd know they got to talking to you, and forgot."], ["Norb", "I could burn one side."], ["Wanda", "I know you could, sugar."]]},
	"Gus": {"id": "word_gus", "at": 5, "say": "Ask something he can't say \"yep\" to", "talk": [["Norb", "What's the best tractor you ever had?"], ["Gus", "Red one."], ["Norb", "What was so good about it?"], ["Gus", "Started."], ["Norb", "And what's the worst one?"], ["Gus", "Red one."],
		["Norb", "The same one?"], ["Gus", "Later."]]},
	"Mrs. Hendershot": {"id": "word_ida", "at": 5, "say": "Ask what she left OUT of the log", "talk": [["Mrs. Hendershot", "I put everything in the log, dear."], ["Norb", "Everything?"], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "March ninth. 5:14 AM. My front walk was shoveled."],
		["Norb", "Who by?"], ["Mrs. Hendershot", "A large man in a robe. He did the steps, and he put the shovel back."], ["Norb", "It could've been anybody."], ["Mrs. Hendershot", "That's what I put, dear."]]},
	"Sheriff Buckley": {"id": "word_dale", "at": 5, "say": "Ask how the car's running", "talk": [["Sheriff Buckley", "She pulls to the left, son."], ["Norb", "You could get it fixed."], ["Sheriff Buckley", "I could."], ["Norb", "What's on the left?"], ["Sheriff Buckley", "The doughnuts."],
		["Norb", "What's on the right?"], ["Sheriff Buckley", "...The gym."]]},
	"Regular Steve": {"id": "word_steve", "at": 8, "say": "Ask how he's settling in", "find": "steve", "talk": [["Regular Steve", "I HAVE ALWAYS BEEN HERE."], ["Norb", "I know. But how is it?"], ["Regular Steve", "..."], ["Regular Steve", "THE CHAIRS ARE GOOD. THE WEATHER TOUCHES YOU."],
		["Regular Steve", "WHERE I AM FROM, WHICH IS HERE, NOBODY ASKS HOW YOU ARE. THEY KNOW."], ["Norb", "That sounds easier."], ["Regular Steve", "IT IS. I LIKE BEING ASKED."], ["Regular Steve", "THERE IS A CAN BY MY MAILBOX. IT WAS FOR THIS."]]},
	"Mom": {"id": "word_mom", "at": 8, "say": "Ask about her day", "talk": [["Mom", "Oh, I did the beds. Then I did the towels."], ["Norb", "No. The whole thing. I've got time."], ["Mom", "..."], ["Mom", "I saw a cardinal, hon."], ["Norb", "Where?"],
		["Mom", "On the wire. I had my hands full, so I said, \"Well, look at you.\""], ["Norb", "What did he do?"], ["Mom", "He stayed till the towels were up."]]},
}
const NOT_YET := ["I had a question ready. Then she looked at me. They always LOOK at you.", "I opened my mouth, and I said \"nice weather\". I'll need more practice.", "I got as far as \"So\". It was a good \"So\"."]
const NOT_HIM := ["I had a question ready. Then he looked at me. They always LOOK at you.", "I opened my mouth, and I said \"nice weather\". I'll need more practice.", "I got as far as \"So\". It was a good \"So\"."]


static func chat(s: Story, who: String) -> Array:
	if not ASK.has(who) or Knacks.did(ASK[who].id) or not Knacks.shown(s): return []
	var q: Dictionary = ASK[who]
	if not Knacks.can("talk", q.at): return [["Ask something else" + Knacks.how("talk", q.at), func() -> void: s.g.bark(Fresh.of(NOT_YET if who in ["Dot", "Ms. Quill", "Wanda", "Mrs. Hendershot", "Mom"] else NOT_HIM))]]
	return [[q.say, func() -> void: await ask(s, who)]]


static func ask(s: Story, who: String) -> void:
	var q: Dictionary = ASK[who]
	await s._case_talk(q.talk)
	Knacks.done(q.id)
	Astir.nudge(who, 1)
	G.nerve = 1.0
	Traits.learn("talk", 10.0)
	if q.has("find"): KnFind.hide(s.g, q.find)
	else: Sound.play("clue", -8.0)


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: words, " + t)
	await g.go("pudding", "square")
	Knacks.box().clear()
	G.chapter = maxi(G.chapter, 2)
	for who: String in ASK:
		var q: Dictionary = ASK[who]
		G.skills["talk"] = Traits.need(q.at - 1)
		var l := chat(g.story, who)
		if l.size() != 1 or not ("Needs Small Talk %d" % q.at) in l[0][0]: bad.call("%s doesn't say what it needs" % who)
		else: await l[0][1].call()
		if Knacks.did(q.id): bad.call(who + " answered too soon")
		G.skills["talk"] = Traits.need(q.at)
		l = chat(g.story, who)
		if l.size() != 1 or l[0][0] != q.say: bad.call(who + " can't be asked")
		else: await l[0][1].call()
		if not chat(g.story, who).is_empty(): bad.call(who + " can be asked twice")
		if q.has("find"): await KnFind.check(g, q.find, bad)
	print("WORDS: %d answers" % ASK.size())
