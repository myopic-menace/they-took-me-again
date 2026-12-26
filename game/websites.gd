class_name Websites
## What's on every page of the internet, and what each site looks like. Net.Browser lays a page out from its list of blocks:
##   ["h", words, color]  ["p", words]  ["c", words, color, size] (in the middle)  ["run", words]  ["hr"]  ["count", number]
##   ["pic", what, height] (webpics.gd)  ["a", words, where to] (a button)  ["top", height] (its name across the page, see top())
##   ["menu", [[what, how much], ...]]  ["ranks", [[what, out of ten], ...]]  ["says", who, words]
##   ["box", color, blocks]  ["cols", how much of it is on the left, blocks, blocks]: links go in only one of the two
## "Where to" is another page, "play:<game>" or "do:<thing>". A page has "bg" and "ink", and "btn": its buttons' color and their words'.


static func page(id: String) -> Dictionary:
	var ch := G.chapter
	match id:
		"marks":
			var b := [["top", 92]]
			for m: Array in Net.MARKS:
				if ch >= int(m[2]): b.append(["a", m[1], m[0], "" if Net.seen(m[0]) else "NEW"])
			return {"url": "file:///BOOKMARKS (DO NOT DELETE, MOTHER)", "bg": "f2efe2", "b": b}
		"home":
			var n := 14 + int(G.looked.get("web_home", 0))
			return {"url": "www.geoburrow.web/~truthhound88/index2_FINAL.html", "bg": "101038", "ink": "8affc8", "btn": ["ff6ad5", "1a0a20"], "run": ["c82a2a", "ffe040"], "b": [
				["top", 96], ["run", "THEY DON'T WANT YOU TO READ THIS SCROLLING TEXT    ***    IF YOU ARE \"THEY\", PLEASE STOP READING    ***    BEST VIEWED ALONE    ***"],
				["cols", 0.5, [["h", "ABOUT ME", "ff6ad5"], ["p", "Name: classified.\nReal name: Norbert.\nAge: old enough to know. Young enough to ask Mom for a ride.\nHeight: with hat.\nLikes: tenders, truth, string.\nDislikes: Dale."]],
					[["h", "MY PROOF", "ff6ad5"], ["pic", "blur", 190], ["c", "A craft. Or my thumb.", "a0a0ff"], ["c", "I've had it looked at. (The thumb.)", "a0a0ff"]]],
				["cols", 0.5, [["pic", "works", 150]], [["c", "Under construction since 1999.", "ff9a3a"], ["c", "You are visitor number", "8affc8"], ["count", n], ["c", "(they're all me. hello, me.)", "a0a0ff"]]],
				["a", "Sign the guestbook", "guest"]]}
		"everbrim":
			return {"url": "www.everbrim-online.web", "bg": "241a30", "ink": "e8dcc0", "btn": ["f0c860", "2a1a10"], "b": [
				["top", 190], ["c", "Est. 2003. Eleven races. One of them's Dwarf.", "a89fb4"],
				["a", "LOG IN as Norbius_the_Tall (level 60)", "play:realm"],
				["cols", 0.5, [["box", "38283f", [["h", "IN THE WORLD: 6", "ff9a8a"], ["p", "Thank you for your loyalty!\n\nReminder: the server lives in a closet in Dayton. If it goes quiet, somebody's hung a coat on it."]]]],
					[["box", "38283f", [["h", "NEWS", "f0c860"], ["p", "The last five raids have STILL never been beaten. We've stopped checking.\n\nThe horse has been fixed.\n\nThe horse has been unfixed."]]]]],
				["c", "HELP LINE: ask for Kevin. There's only Kevin.", "a89fb4"]]}
		"guest":
			var g := [["top", 84]]
			for q: Array in [["TruthHound_88", "First!"], ["TruthHound_88", "Great site. Very brave."], ["TruthHound_88", "I agree with the above."], ["MOM", "HOW DO I GET BACK TO THE RECIPES"], ["TruthHound_88", "MOM. This is a business."], ["Brad_Debunks", "lol nice counter"], ["BelieverInSurface", "HELLO. I AM A NORMAL GUEST. I LIKE YOUR THUMB."]]: g.append(["says"] + q)
			var s := int(G.looked.get("guest", 0))
			if s > 0:
				g.append(["says", "TruthHound_88", ["Still the best site I've ever visited.", "Whoever made this is probably very tall.", "I cried. In a TOUGH way."][s - 1]])
				g.append(["says", "MOM", "THAT'S LOVELY DEAR"])
			else:
				g.append_array([["a", "Sign it: \"Still the best site I've ever visited.\"", "do:guest1"], ["a", "Sign it: \"Whoever made this is probably very tall.\"", "do:guest2"], ["a", "Sign it: \"I cried. In a TOUGH way.\"", "do:guest3"]])
			g.append(["a", "Back to THE TRUTH", "home"])
			return {"url": "www.geoburrow.web/~truthhound88/guests.html", "bg": "101038", "ink": "c8f0ff", "btn": ["ff6ad5", "1a0a20"], "b": g}
		"town":
			var open := G.did("case_bingo")
			return {"url": "www.pudding-falls.web", "bg": "e8f0e0", "btn": ["2a6a3a", "ffffff"], "b": [
				["top", 116], ["pic", "statue", 210],
				["cols", 0.46, [["box", "ffffff", [["h", "This week", "2a6a3a"], ["menu", [["Monday", "Trash"], ["Tuesday", "Bingo's shut. Private" if not open else "Bingo. There's cake"], ["Wednesday", "Library. Shh"], ["Thursday", "Bowling. Curtains" if not open else "Bowling. Bring a dish"], ["Friday", "Fish"], ["The weekend", "See Monday"]]]]]],
					[["box", "ffffff", [["h", "The last council meeting", "2a6a3a"], ["p", "1. The mayor said nothing. Agreed.\n2. A resident (N.P.) asked for a \"sky budget\". Laughter.\n3. The falls. It was asked where they are. Moved to next month, for the 61st year.\n4. A resident (N.P.) asked for his microphone back on."]]]]],
				["h", "Questions people ask", "2a6a3a"], ["p", "Q: Are there lights over the town?\nA: Yes. They're called streetlights. There was a vote.\n\nQ: But above those?\nA: Have you tried the lake?"],
				["a", "Report something. (It prints at N. Plunkett's)", "report"]]}
		"report":
			return {"url": "www.pudding-falls.web/report", "bg": "e8f0e0", "btn": ["2a6a3a", "ffffff"], "b": [["top", 84],
				["box", "ffffff", [["h", "Report something", "2a6a3a"], ["cols", 0.42, [["p", "( ) A pothole\n( ) A dog\n( ) A pothole with a dog in it\n(o) Other"]], [["p", "Please describe \"Other\" in under ten words:\n\n\"IT CAME BACK AND THIS TIME IT WAVED AT MOTHER\""]]]]],
				["c", "Thank you, Norbert. That's 213.", "8a3a2a", 32], ["a", "Back", "town"]]}
		"comet":
			return {"url": "www.greasycomet.web/menu", "bg": "8a1f1a", "ink": "ffe8c0", "btn": ["ffd84a", "5a1410"], "b": [
				["top", 128], ["cols", 0.47, [["pic", "tenders", 220], ["c", "\"If it's gone, he's had it.\"", "ffe8c0"], ["c", "Wanda", "ffb890"]],
					[["box", "201c1e", [["c", "TODAY, AND ALWAYS", "ff8a6a", 28], ["menu", [["TENDERS (3)", "$4"], ["TENDERS (5)", "$6"], ["TENDERS (Norbert)", "$11"], ["PIE (see below)", "$3"], ["COFFEE", "$1"], ["SECOND coffee, UNTOUCHED", "$1"]]]]]]],
				["h", "ABOUT THE PIE", "ffd84a"], ["p", "We bake forty. If you know where the fortieth goes, ask for Wanda." if not G.did("case_pie") else "We bake forty one now. Don't ask about the forty first."],
				["h", "WHAT FOLKS SAY", "ffd84a"], ["says", "TruthHound_88", "I've eaten here 2,190 times. It's all right."], ["says", "GasMan_Dale", "Swamp gas in the chili."], ["says", "R. Steve", "I ATE THE LAMP. FIVE STARS."],
				["a", "See how we did on TenderRank", "tenderrank"]]}
		"tenderrank":
			var r := int(G.looked.get("review", 0))
			var b := [["top", 104], ["cols", 0.42, [["pic", "tenders", 200]],
				[["ranks", [["The Greasy Comet", 9.8], ["Pump & Pantry", 7.1], ["Food court, dead mall", 6.6], ["The Restless Inn", 2.0]]]]],
				["c", "\"They were corn.\"   \"Still warm. HOW.\"   \"That was soap.\"", "8a6a3a"], ["h", "YOUR REVIEW", "c86a10"]]
			if r == 0:
				b.append_array([["p", "Tonight's tenders, in one line, please:"], ["a", "\"Golden. Brave. Slightly to the left of perfect.\"", "do:review1"], ["a", "\"I closed my eyes. When I opened them, I'd forgiven someone.\"", "do:review2"], ["a", "\"Crunchy.\"", "do:review3"]])
			else:
				b.append_array([["says", "TruthHound_88", ["Golden. Brave. Slightly to the left of perfect.", "I closed my eyes. When I opened them, I'd forgiven someone.", "Crunchy."][r - 1]], ["p", "Helpful to: " + ["2 people. One was me.", "1 person. She's printed it out, and put it on the fridge.", "11,204 people. ELEVEN THOUSAND. For \"CRUNCHY\"."][r - 1]]])
			b.append_array([["h", "TOP REVIEWER", "c86a10"], ["says", "CrunchDaddy", "There is a moment, just before the bite, when the whole world holds its breath. The tender knows. You know. And then... thunder."], ["says", "TruthHound_88", "who IS this guy"], ["a", "The Code of Honor", "code"]])
			return {"url": "www.tenderrank.web", "bg": "fff4d8", "btn": ["f0a030", "3a1c08"], "b": b}
		"code":
			return {"url": "www.tenderrank.web/honor", "bg": "fff4d8", "btn": ["f0a030", "3a1c08"], "b": [["top", 104], ["box", "fffcf0", [["c", "THE CODE OF HONOR", "c86a10", 44], ["p", "I. A nugget is not a tender.\n\nII. A strip is a tender that's lost its way.\n\nIII. Never review hungry. Never review full. Review at the moment of truth.\n\nIV. One sauce per tender. Two is a cry for help. Three is Tuesday.\n\nV. If they're shaped like dinosaurs, you eat the head first. It's kinder."]]], ["a", "Back. With honor", "tenderrank"]]}
		"brimwatch":
			return {"url": "www.brimwatch.web", "bg": "e0dcd0", "btn": ["5a2a2a", "ffffff"], "b": [
				["top", 100], ["pic", "hats", 220],
				["p", "Is it a fedora? Is it a trilby? Is it a man standing in front of a lamp? 94% of the public can't tell. And they vote."],
				["a", "TAKE THE EXAM" + (". (Best: %d of 10)" % int(G.looked.get("brimbest", 0)) if G.looked.has("brimbest") else ""), "play:hats"],
				["h", "Recent sightings", "5a2a2a"], ["box", "f4f0e4", [["p", "Pudding Falls: one trilby, black. Rarely in daylight. Do not approach. He'll talk."]]], ["box", "f4f0e4", [["p", "Pudding Falls: a goose in a boater. Unconfirmed. Afraid."]]], ["box", "f4f0e4", [["p", "Cleveland: a hat. That's all we got. The spotter cried."]]],
				["a", "The Hat Owner's Pledge", "pledge"]]}
		"pledge":
			return {"url": "www.brimwatch.web/pledge", "bg": "e0dcd0", "btn": ["5a2a2a", "ffffff"], "b": [["top", 100], ["box", "f8f4e8", [["c", "THE PLEDGE", "5a2a2a", 44], ["p", "I will not call it a fedora.\nI will not let others call it a fedora.\nI will correct them gently.\nI will correct them again.\nI will correct them through the mail slot.\n\nI will take it off for funerals, swimming, and Mom."]]], ["a", "Tip out", "brimwatch"]]}
		"gascast":
			return {"url": "www.swampgas.gov.web", "bg": "dce8d0", "b": [
				["top", 108], ["cols", 0.5, [["pic", "gas", 240]],
					[["box", "f4f8ec", [["menu", [["TONIGHT", "Gas"], ["THURSDAY", "Heavy gas"], ["WEEKEND", "Gas, clearing"], ["LONG RANGE", "Always gas"]]], ["p", "Thursday's may be in the shape of a triangle. Curtains advised."]]]]],
				["h", "HOW TO TELL IT'S GAS", "4a6a2a"], ["p", "Does it glow? Gas.\nDoes it hum? Gas, in a pipe.\nDid it take your cow? Strong gas.\nDid it bring your cow back? Guilty gas."],
				["c", "Comments are off. (Norbert.)", "4a5a3a"]]}
		"mattress":
			return {"url": "www.mattress-kingdom.web", "bg": "5a2468", "ink": "f0d8f8", "btn": ["ffd84a", "4a1a58"], "run": ["ffd84a", "5a2468"], "b": [
				["top", 300], ["run", "EVERYTHING MUST GO    ***    IT NEVER DOES    ***    CLOSING DOWN SINCE 1961    ***"],
				["c", "Please don't click anywhere on this website.", "f0d8f8", 30], ["a", "Click anywhere on this website", "play:popups"],
				["c", "Best defense so far: %d closed." % int(G.looked.get("popbest", 0)) if G.looked.has("popbest") else "We're very proud of our special offers. All of them. At once.", "ffd84a"],
				["c", "Nine stores. One town. NO QUESTIONS.", "f0d8f8", 34]]}
		"skyeye":
			var k := int(G.looked.get("web_skyeye", 0)) % 6
			return {"url": "www.skyeye.web/gus", "bg": "0c1018", "ink": "c8d8e8", "btn": ["2a4a6a", "ffffff"], "b": [
				["top", 74], ["pic", "sky%d" % k, 250],
				["c", ["Nothing. Gus says it's \"mostly sky\".", "A cow. Where a cow SHOULDN'T be.", "It's Gus. He's cleaning the lens. He's using his tongue.", "Nothing again. A SUSPICIOUS amount of nothing.", "Three lights. In a triangle. And it's stopped to wave.", "There's a goose. It's looking right down the camera. It knows."][k], "ffe08a", 30],
				["a", "Look again", "skyeye"], ["c", "247 people are watching. Two of them blink sideways.", "8a9aaa"]]}
		"bidbarn":
			var won := func(k: String) -> String: return "WON" if G.looked.has("won_" + k) else ""
			return {"url": "www.bidbarn.web", "bg": "e8ecf8", "btn": ["ffffff", "1a2a8a"], "b": [
				["top", 104], ["cols", 0.6, [["h", "Closing soon", "2a4ac8"],
					["a", "HAT, 1954. One careful head", "play:bid0", won.call("hat54")], ["a", "Box of string. Some knots", "play:bid1", won.call("string")], ["a", "\"MOON ROCK\". (Got moss on it)", "play:bid2", won.call("rock")]],
					[["pic", "lots", 210]]],
				["box", "ffffff", [["h", "Your account: 61%", "2a4ac8"], ["says", "a seller", "Paid in tenders."], ["says", "Lamp Larry", "Asked if the lamp was listening."], ["says", "radios4u", "Sent it back because it was 'too quiet'."], ["says", "MOM_55", "Lovely boy. Nice manners."]]]]}
		"pet":
			var a := Net.age()
			var n := int(G.looked.get("pet", 0))
			var said: String = {"": "He's looking at you.", "feed": "He ate it. It was a smaller tender. I've told him it was a cracker.", "pat": "He's warm. He's left a little oil on the screen.", "talk": "You told him about the mattress stores. He went limp. He's a very good listener."}[G.looked.get("petdid", "")]
			var side := [["c", {"nugget": "Stage one: NUGGET", "tender": "Stage two: TENDER", "drumstick": "Stage three: DRUMSTICK", "retired": "RETIRED"}[a], "c86a10", 34], ["p", {"nugget": "He's just a baby.", "tender": "They grow up so fast.", "drumstick": "He slams doors now.", "retired": "He's bought a small hat, and moved to Florida."}[a]]]
			if a != "retired": side.append_array([["a", "Feed him", "do:feed"], ["a", "Pat him", "do:pat"], ["a", "Explain something to him", "do:talk"]])
			return {"url": "www.tendergarden.web/mine", "bg": "fff0d0", "btn": ["f0a030", "3a1c08"], "b": [["top", 88], ["cols", 0.55, [["pic", "pet_" + a, 260]], side],
				["c", said if a != "retired" else "He writes. Every week. It's mostly grease.", "4a3a2a", 28], ["ranks", [["Crispiness", clampf(n + 2, 1, 20) / 2.0]]]]}
		"gnomes":
			return {"url": "www.gnomespotters.web/ohio", "bg": "d8e8d8", "b": [
				["top", 104], ["pic", "gnome", 230], ["cols", 0.5, [["box", "f4faf0", [["c", "Today: NINE", "2a5a2a", 38], ["c", "Yesterday: NINE", "5a7a5a", 30], ["p", "They never go up. They never go down. That's discipline."]]]],
					[["box", "f4faf0", [["p", "Facing: up. Always up. One of them turned around in March. We don't discuss March."]]]]],
				["h", "Frequently Whispered Questions", "2a5a2a"], ["p", "Q: Do they move?\nA: Not while you're reading this.\n\nQ: Can I buy one?\nA: You can pay for one."]]}
		"debunk":
			return {"url": "www.debunkd.web/brad", "bg": "14202c", "ink": "e4eef6", "btn": ["e02020", "ffffff"], "run": ["ffd040", "1a1a1a"], "b": [
				["top", 100], ["cols", 0.6, [["pic", "brad", 270], ["c", "\"THE SKY: IS IT EVEN THERE? (NO)\"", "ffffff", 28], ["c", "41,882 comments. 41,000 of them are one guy.", "8ab0c8"],
					["a", "Read the comments" + (". (Best: %d)" % int(G.looked.get("flamebest", 0)) if G.looked.has("flamebest") else ""), "play:flame"]],
					[["h", "Top debunks", "4ac0ff"], ["p", "1. UFOs: birds.\n2. Birds: also birds.\n3. Norb's hat: it's a fedora, bro."], ["says", "TruthHound_88", "IT'S A TRILBY"], ["says", "TruthHound_88", "IT'S A TRILBY"], ["says", "TruthHound_88", "(hidden)"]]],
				["run", "SMASH THAT BUTTON    ***    THE MOON'S JUST FAR AWAY    ***    PROTEIN CODE: BRAD10    ***"]]}
		"lonely":
			var p := int(G.looked.get("profile", 0))
			var b := [["top", 96]]
			if p == 0:
				b.append_array([["pic", "heart", 170], ["p", "Let's build your profile, TruthHound_88! Finish this sentence:\n\n\"My perfect evening is...\""], ["a", "\"...long walks to the fridge.\"", "do:date1"], ["a", "\"...being right, in good company.\"", "do:date2"], ["a", "\"...nobody touching the dial.\"", "do:date3"]])
			else:
				b.append_array([["cols", 0.42, [["pic", "heart", 200]], [["h", "TruthHound_88", "c84a7a"], ["p", "\"My perfect evening is %s\"" % ["long walks to the fridge.", "being right, in good company.", "nobody touching the dial."][p - 1]]]], ["h", "YOUR MATCHES", "c84a7a"],
					["ranks", [[["The fridge", 9.9], ["Carl, 41", 1.2], ["Everyone else", 0.3]], [["TruthHound_88", 9.9], ["GasMan_Dale", 1.4], ["Brad", 0.0]], [["Lonesome Lou, 1280 AM", 9.9], ["A lighthouse", 2.1], ["Carol's niece", 0.4]]][p - 1]],
					["c", ["Carl: \"I also know a fridge.\"", "That's you. GasMan_Dale: \"Must like gas.\"", "Lou: \"I AM the dial.\" The niece: \"He seems tall.\""][p - 1], "6a3a4a"],
					["h", "ONE UNREAD MESSAGE", "c84a7a"], ["says", "somebody", "Hi! I liked your hat. Is it a trilby?"], ["p", "You've read it nine times. You've written four replies. You've sent none. You've told her about the BRIM in all of them."]])
				if not G.looked.has("said_hi"): b.append(["a", "Send one", "do:hi"])
				else: b.append_array([["says", "TruthHound_88", "Yes.\n\nThank you.\n\nNobody's ever asked."], ["p", "She's typing..."]])
			return {"url": "www.kindred-skies.web", "bg": "fbe4ea", "btn": ["c84a7a", "ffffff"], "b": b}
		"cow":
			return {"url": "www.grassreviews.web", "bg": "e4f0d4", "b": [
				["top", 100], ["cols", 0.5, [["pic", "cow", 250], ["c", "47. Herself.", "4a5a3a"]], [["box", "f8fcf0", [["h", "MONDAY", "3a7a2a"], ["p", "The north field. Notes of dew. A confident finish. Four stomachs up."]]], ["box", "f8fcf0", [["h", "TUESDAY", "3a7a2a"], ["p", "Went up again. The grass up there is purple, and tastes like birthdays. Three stomachs up. One's undecided."]]]]],
				["box", "f8fcf0", [["h", "WEDNESDAY", "3a7a2a"], ["p", "A man in a hat stood in my field for two hours. He explained the field to me."]]], ["box", "f8fcf0", [["h", "THURSDAY", "3a7a2a"], ["p", "Bowling. I keep score. I'm the only one who can."]]],
				["h", "Comments", "3a7a2a"], ["says", "46", "moo"], ["says", "TruthHound_88", "WHO IS TYPING THIS"], ["says", "47", "Who do you think, Norbert."]]}
		"humans":
			return {"url": "goo://surface.vl/top-humans", "bg": "2a1840", "ink": "f0c8ff", "b": [
				["top", 104], ["c", "Put into Human for you by a human (Professor Gloob)", "c08aff"],
				["cols", 0.52, [["box", "3c2458", [["p", "1. THE BARB. (Eleventh year.) She brought a casserole.\n\n2. DOLPHIN. (We're told this isn't one.)\n\n3. Gus. Soft hands. No complaints.\n\n4. The Hat One. He bit the lanyard.\n\n5. Whoever invented \"lamp\"."]]]],
					[["pic", "hatone", 300], ["c", "The Hat One. In the wild.", "c08aff"], ["c", "Being wrong about the hat.", "c08aff"]]],
				["h", "Comments", "8affc8"], ["says", "HumanFan", "HE IS SO TALL WITH IT ON"], ["says", "Blad", "humans are just birds that are close"], ["says", "TruthHound_88", "FOURTH?!"]]}
	return {"url": "www.404.web", "bg": "ffffff", "b": [["h", "404", "a02020"], ["p", "This page has been taken. Or I spelled it wrong."], ["a", "Bookmarks", "marks"]]}


## Every block of a page, out of whatever box it's in.
static func flat(l: Array) -> Array:
	var all := []
	for b: Array in l:
		all.append(b)
		for q: Variant in b.slice(1):
			if q is Array and b[0] in ["box", "cols"]: all.append_array(flat(q))
	return all


# ================================================================ what it's printed on
## `v` is the window, and `down` is how far the page has rolled.
static func paper(c: Mini.Sheet, id: String, v: Rect2, down: float, t: float) -> void:
	var o := v.position
	match id:
		"home", "guest", "skyeye":
			for i in 70:
				var q := Looker.speck(i)
				c.draw_rect(Rect2(o + Vector2(q.x * v.size.x, fposmod(q.y * v.size.y - down * 0.3, v.size.y)), Vector2(3, 3)), Color(1, 1, 1, 0.12 + 0.22 * absf(sin(t * 1.3 + i))))
		"comet":
			for i in 18: c.draw_rect(Rect2(o.x + i * 60, o.y, 30, v.size.y), Color(0, 0, 0, 0.07))
		"tenderrank", "code", "pet": _dots(c, v, down, Color("f4dca0"), 46.0, 5.0)
		"brimwatch", "pledge":
			for i in 12: c.draw_line(Vector2(o.x, o.y + fposmod(i * 44.0 - down, 528.0)), Vector2(v.end.x, o.y + fposmod(i * 44.0 - down, 528.0)), Color("d0caba"), 2)
		"bidbarn": _dots(c, v, down, Color("d4dcf4"), 40.0, 4.0)
		"mattress":
			var m := o + Vector2(v.size.x / 2, 200 - down)
			for i in 20: c.draw_colored_polygon([m, m + Vector2.from_angle(i * TAU / 20 + t * 0.25) * 900, m + Vector2.from_angle((i + 0.5) * TAU / 20 + t * 0.25) * 900], Color("6c2c7e"))
		"lonely":
			for i in 14:
				var q := Looker.speck(i)
				heart(c, o + Vector2(q.x * v.size.x, v.size.y - fposmod(t * (14 + i % 4 * 6) + q.y * 600, v.size.y + 40) + 20), 9.0 + i % 3 * 4, Color("f4c4d2"))
		"cow", "gnomes":
			for i in 60:
				var q := Looker.speck(i)
				var at := o + Vector2(q.x * v.size.x, fposmod(q.y * 900.0 - down, 900.0))
				for k in 3: c.draw_line(at, at + Vector2(-5 + k * 5, -9), Color("c4dcb4"), 2)
		"humans":
			for i in 9:
				var q := Looker.speck(i)
				c.draw_circle(o + q * v.size + Vector2(0, sin(t * 0.7 + i) * 14), 24 + i % 3 * 20, Color(0.55, 1.0, 0.8, 0.05))


static func _dots(c: Mini.Sheet, v: Rect2, down: float, col: Color, every: float, r: float) -> void:
	for y in int(v.size.y / every) + 2:
		for x in int(v.size.x / every) + 1: c.draw_circle(v.position + Vector2((x + (y % 2) * 0.5) * every, y * every - fposmod(down, every * 2.0)), r, col)


static func heart(c: CanvasItem, at: Vector2, r: float, col: Color) -> void:
	for s: float in [-0.5, 0.5]: c.draw_circle(at + Vector2(s * r, -r * 0.25), r * 0.58, col)
	c.draw_colored_polygon([at + Vector2(-r * 1.02, 0), at + Vector2(r * 1.02, 0), at + Vector2(0, r * 1.15)], col)


# ================================================================ its name, across the top
static func _mid(c: CanvasItem, at: Vector2, s: String, px: int, col: Color, shade := Color.TRANSPARENT) -> void:
	var f := Kit.pc
	while px > 20 and f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 960.0: px -= 2
	var p := at - Vector2(f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, 0)
	if shade.a > 0.0: c.draw_string(f, p + Vector2(4, 4), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, shade)
	c.draw_string(f, p, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, col)


## `r` goes from one side of the window to the other.
static func top(c: Mini.Sheet, id: String, r: Rect2, t: float) -> void:
	var o := r.position
	var m := o.x + r.size.x / 2
	match id:
		"marks":
			c.draw_rect(r, Color("23306e"))
			_mid(c, Vector2(m, o.y + 50), "THE INTERNET", 50, Color("ffe08a"), Color("101a48"))
			_mid(c, Vector2(m, o.y + 80), "Everything on it that's worth looking at. I've checked.", 26, Color("d4dcf4"))
			for s: float in [-1.0, 1.0]: # a world on either side of it, going round
				var at := Vector2(m + s * 440, o.y + 46)
				c.draw_circle(at, 32, Color("3a7ac8"))
				for i in 4:
					var x := fposmod(t * 14.0 + i * 24.0, 96.0) - 48.0
					if absf(x) < 26.0: c.draw_rect(Rect2(at + Vector2(x - 6, -20 + i * 10), Vector2(12.0, 9)), Color("5aa84a"))
				c.draw_arc(at, 32, 0, TAU, 28, Color("0c1440"), 3)
		"home":
			var s := "~*~ WELCOME TO THE TRUTH ~*~"
			var x := m - Kit.pc.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 48).x / 2
			for i in s.length(): # every letter's got a mind of its own
				c.draw_string(Kit.pc, Vector2(x, o.y + 60 + sin(t * 3.0 + i * 0.5) * 7), s[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 48, Color.from_hsv(fposmod(i * 0.045 - t * 0.2, 1.0), 0.5, 1.0))
				x += Kit.pc.get_string_size(s[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 48).x
		"guest": _mid(c, Vector2(m, o.y + 56), "GUESTBOOK", 52, Color("ff6ad5"), Color("40104a"))
		"everbrim":
			WebPics.draw(c, "keep", r, t)
			_mid(c, Vector2(m, o.y + 84), "EVERBRIM ONLINE", 78, Color("ffd870"), Color("1a0a10"))
		"town", "report":
			c.draw_rect(r, Color("2a6a3a"))
			_mid(c, Vector2(m, o.y + 58), "PUDDING FALLS, OHIO", 56, Color.WHITE, Color("12381c"))
			if id == "town":
				c.draw_rect(Rect2(o.x, r.end.y - 34, r.size.x, 34), Color("1c4c28"))
				_mid(c, Vector2(m, r.end.y - 9), "\"Nothing's going on.\"", 27, Color("d8f0c8"))
			for s: float in [-1.0, 1.0]: # what there ought to be falls of
				for i in 7: c.draw_rect(Rect2(m + s * 420 - 30 + i * 9, o.y + 12 + fposmod(t * 60 + i * 23, 50.0), 5, 16), Color("8ad0f0", 0.8))
		"comet":
			for k in 2:
				for i in ceili(r.size.x / 30.0): c.draw_rect(Rect2(o.x + i * 30, r.end.y - 36 + k * 15, minf(30, r.end.x - o.x - i * 30), 15), Color("f4ece0") if (i + k) % 2 else Color("1c1a1c"))
			_mid(c, Vector2(m, o.y + 68), "THE GREASY COMET", 74, Color("fff6e0"), Color("d8a020"))
			for s: float in [-1.0, 1.0]:
				var q := Vector2(m + s * 416, o.y + 46)
				for k in 9: c.draw_rect(Rect2(q + Vector2(-8 - k * 7, -4 - (int(t * 8 + k) % 2) * 3), Vector2(8, 8)), Color("ff9a3a").lerp(Color("8a1f1a"), k / 9.0))
				c.draw_circle(q, 13, Color("ffe08a"))
		"tenderrank", "code":
			c.draw_rect(r, Color("c86a10"))
			_mid(c, Vector2(m, o.y + 56), "TenderRank", 60, Color("fff4d8"), Color("6a3206"))
			_mid(c, Vector2(m, o.y + 90), "The only tender review site with a CODE OF HONOR", 27, Color("ffe0a0"))
			for i in 8: tender(c, Vector2(m + [-450, -370, -290, -210, 210, 290, 370, 450][i], o.y + 36 - 9.0 * maxf(0.0, sin(t * 4.0 - i * 0.7))), 0.5)
		"brimwatch", "pledge":
			c.draw_rect(r, Color("5a2a2a"))
			_mid(c, Vector2(m, o.y + 56), "BRIMWATCH", 58, Color("f4ecd8"), Color("2a1010"))
			_mid(c, Vector2(m, o.y + 86), "Spotting hats in the wild since 2003", 26, Color("e0c8a8"))
			for s: float in [-1.0, 1.0]: Net.Pic.hat(c, Vector2(m + s * 380, o.y + 66 - absf(sin(t * 1.6)) * 12), 0.95, "trilby", Color("1c1a22"))
		"gascast":
			c.draw_rect(r, Color("4a6a2a"))
			_mid(c, Vector2(m, o.y + 54), "SWAMP GAS FORECAST", 54, Color("f0f8d8"), Color("22340e"))
			_mid(c, Vector2(m, o.y + 88), "An official website of the gas. Kept up by GasMan_Dale", 27, Color("d0e4a8"))
			for i in 10: c.draw_circle(Vector2(m + (-1 if i % 2 else 1) * (400 + i * 9), r.end.y - fposmod(t * (12 + i * 2) + i * 31, r.size.y)), 5 + i % 3 * 3, Color(0.75, 1.0, 0.5, 0.35))
		"mattress":
			_mid(c, Vector2(m, o.y + 74), "MATTRESS KINGDOM", 80, Color("ffd84a"), Color("3a1044"))
			var p := Rect2(m - 230, o.y + 92, 460, 200)
			WebPics.draw(c, "bed", p, t)
			c.draw_rect(p, Color("ffd84a"), false, 5)
			WebPics.draw(c, "crown", Rect2(m - 470, o.y + 108 + sin(t * 3.0) * 8.0, 200, 160), t)
			var at := Vector2(m + 350, o.y + 190)
			var star := PackedVector2Array()
			for i in 32: star.append(at + Vector2.from_angle(i * TAU / 32 + t * 0.4) * (100.0 if i % 2 else 80.0))
			c.draw_colored_polygon(star, Color("c8281a") if int(t * 3) % 2 else Color("b04a10"))
			c.middle(at + Vector2(0, -6), "NO", 44, Color.WHITE)
			c.middle(at + Vector2(0, 28), "QUESTIONS", 33, Color.WHITE)
		"skyeye":
			_mid(c, Vector2(m, o.y + 48), "SKYEYE", 50, Color("ff6a5a"))
			var eye := Vector2(m - 130, o.y + 32)
			c.draw_circle(eye, 20, Color("e8f0f4"))
			c.draw_circle(eye + Vector2(sin(t * 0.9) * 8, 0), 9, Color("101820"))
			c.draw_circle(Vector2(m + 122, o.y + 32), 9, Color("ff3a2a") if fmod(t, 1.0) < 0.6 else Color("5a1a14"))
		"bidbarn":
			c.draw_rect(r, Color("b8322a"))
			for q: Array in [[-1.0, 0], [1.0, 0]]: # barn doors
				var d := Rect2(m + q[0] * 420 - 60, o.y + 10, 120, r.size.y - 20)
				c.draw_rect(d, Color("7a1c18"))
				c.draw_rect(d, Color.WHITE, false, 5)
				c.draw_line(d.position, d.end, Color.WHITE, 5)
				c.draw_line(Vector2(d.end.x, d.position.y), Vector2(d.position.x, d.end.y), Color.WHITE, 5)
			_mid(c, Vector2(m, o.y + 60), "BidBarn", 66, Color.WHITE, Color("5a1410"))
			_mid(c, Vector2(m, o.y + 91), "One man's trash is this man's basement", 26, Color("ffe0d0"))
		"pet":
			c.draw_rect(r, Color("f0a030"))
			_mid(c, Vector2(m, o.y + 60), "MY TENDER", 60, Color("fffaf0"), Color("8a4a08"))
			for i in 6: heart(c, Vector2(m + [-420, -340, -260, 260, 340, 420][i], o.y + 42 + sin(t * 3 + i) * 6), 14, Color("e84a5a"))
		"gnomes":
			c.draw_rect(r, Color("2a5a2a"))
			_mid(c, Vector2(m, o.y + 64), "GNOMESPOTTERS OF OHIO", 54, Color("f0f8e0"), Color("10300e"))
			for i in 9: # and it's always one of them that's moved
				var g := Vector2(o.x + 60 + i * (r.size.x - 120) / 8.0, r.end.y - 4)
				c.draw_colored_polygon([g + Vector2(-9, 0), g + Vector2(9, 0), g + Vector2(0 if i != int(t) % 9 else 6, -24)], Color("d8483a"))
		"debunk":
			c.draw_rect(r, Color("1a7ac8"))
			_mid(c, Vector2(m, o.y + 64), "DEBUNK'D! with Brad", 60, Color.WHITE, Color("08345c"))
			for s: float in [-1.0, 1.0]:
				var b := Rect2(m + s * 420 - 44, o.y + 22, 88, 56).grow(3.0 * sin(t * 5.0))
				c.draw_rect(b, Color("e02020"))
				c.draw_colored_polygon([b.get_center() + Vector2(-12, -16), b.get_center() + Vector2(18, 0), b.get_center() + Vector2(-12, 16)], Color.WHITE)
		"lonely":
			_mid(c, Vector2(m, o.y + 54), "KINDRED SKIES", 58, Color("c84a7a"), Color("ffffff"))
			_mid(c, Vector2(m, o.y + 86), "Meet someone else who's up at 3 AM", 27, Color("6a3a4a"))
		"cow":
			c.draw_rect(r, Color("5a9a3a"))
			_mid(c, Vector2(m, o.y + 56), "GRASS: A BLOG", 58, Color("fffff0"), Color("264a14"))
			_mid(c, Vector2(m, o.y + 87), "By 47", 27, Color("e4f4d0"))
			for i in ceili(r.size.x / 11.0):
				var x := o.x + i * 11.0
				if absf(x - m) > 330: c.draw_line(Vector2(x, r.end.y), Vector2(x + sin(t * 1.5 + i * 0.4) * 5, r.end.y - 20 - i * 7 % 13), Color("2c5a1c"), 4)
		"humans":
			_mid(c, Vector2(m, o.y + 66), "TOP HUMANS THIS MOON", 58, Color("8affc8"), Color("4a1a70"))
			for i in 9: c.draw_circle(Vector2(o.x + 60 + i * (r.size.x - 120) / 8.0, r.end.y - 12 - 6.0 * absf(sin(t * 2.0 + i))), 5, Color("c08aff"))


static func tender(c: CanvasItem, at: Vector2, k: float, turn := 0.0) -> void: Net.Pic._tender(c, at, k, turn)
