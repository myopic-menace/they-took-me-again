class_name HsYards
extends RefCounted
## What people leave in their front yards. One thing to a house, and no two houses the same. (hs_lots.gd)

const WOOD := Color("8a6440")
const WHITE := Color("ece6d8")
const BLACK := Color("26242a")
const STEEL := Color("8a9298")
const RED := Color("b04a40")
const LEAF := Color("55703a")

## [what it's called, what he says, a bit at a time]
const LIST := {
	"flamingos": ["Flamingos", ["Six of them face the road. One's facing the HOUSE. That's the one in charge.", "They've moved. ...Somebody's mowed around them. That's what they WANT me to think."]],
	"boat": ["A boat, with flowers in", ["It's a boat. It's full of dirt. The lake's four miles away. They got it THIS far, and they planted it.", "It's called \"NEARLY\". It's on the back."]],
	"pool": ["A kiddie pool", ["There's a chair IN the pool. You could do your taxes in there, and not mind.", "The water's four inches deep, and there's a depth marker. It says \"4 IN.\" They've been FAIR with me."]],
	"tarp": ["A car, under a sheet", ["It's been \"nearly done\" since 1979. There's a bird in the engine. He's nearly done as WELL.", "I looked under the sheet. There's another sheet."]],
	"birdhouses": ["Birdhouses", ["Nine birdhouses, on one pole. There's one with a balcony. That'll be the MAYOR.", "One of them's got a sign up. \"FOR RENT.\" One's got a sign that says \"NO GULLS\"."]],
	"well": ["A wishing well", ["Four cents and a button. The button's off MY robe. I wished for a button.", "It isn't deep. You can see the bottom. The bottom's a BUCKET."]],
	"veg": ["A vegetable patch", ["\"CARROTS.\" \"BEANS.\" And the last one says \"NOT SURE\". That's the honest one.", "The \"NOT SURE\"'s coming up beautifully."]],
	"swan": ["A swan. It's a tire", ["Somebody cut up a tire, and turned it inside out, and painted it, and got a SWAN. I can't even get a tire off a CAR.", "It's got forty thousand miles on it. For a swan, that's about right."]],
	"washing": ["Somebody's laundry", ["Five shirts. All the SAME shirt. Either he's a cartoon, or there's five of him.", "Still here. Still damp. It's always the same five. I've started a CHART."]],
	"hoop": ["A basketball hoop", ["It's a foot too low. Everybody who lives here thinks they're GOOD.", "I threw a pinecone in. From HERE. Nobody saw. It's fine. I saw."]],
	"mower": ["Half a mowed lawn", ["It stops HALFWAY. The mower's still there. So what happened to whoever was PUSHING it?", "There's a note on the handle. \"LUNCH.\" It's dated. It was in JUNE."]],
	"snowman": ["A plastic snowman", ["He's out all year. The other kind MELT. He's the only one on this street who's PREPARED.", "He's plugged in. He's on a timer. Somebody's worried he'll get lonely after eight."]],
	"chess": ["Two gnomes, and a chessboard", ["It's been the red one's move since April. You can see it in his SHOULDERS.", "The board's changed. ...The board's CHANGED."]],
	"ants": ["A telescope", ["It's a telescope. It's pointed at the LAWN. Somebody's watching the ANTS.", "I had a look. They're very busy. One of them's carrying a whole chip. That's a CAREER."]],
	"sale": ["A sign. Several signs", ["\"FOR SALE.\" \"NOT FOR SALE.\" \"ASK DON.\" I can't tell whose house it is. I can't tell if DON'S what's for sale.", "There's a phone number. It's got nine digits. Don's not even TRYING."]],
	"sandbox": ["A sandbox", ["There's a trial going on. It's all dinosaurs. The triceratops did it. LOOK at him.", "It's been adjourned. Somebody's put a leaf over the judge."]],
	"goose": ["A concrete goose", ["It's a goose, in a raincoat. It's got a BONNET. That goose has more clothes than me.", "It's looking at me the way they all look at me. But this one's CONCRETE. So I've got the edge."]],
	"vanes": ["Weather vanes", ["Four weather vanes. North, south, west, and one that just points at next door.", "They've all swung around to point at me. That's a coincidence. That's FOUR coincidences."]],
	"bath": ["A bathtub", ["A bathtub, with roses in it. I've had baths like that. I've had WORSE.", "The faucet's still on it. I turned it. ...Nothing. I don't know what I thought would come out. Roses."]],
	"cards": ["A card game", ["It's a giant wooden spool, with a card game on it. Somebody walked off holding four ACES. Or somebody walked off because of them.", "I looked at the other hand. It's four aces as well."]],
	"phone": ["A telephone, on a post", ["It's a telephone. In a FLOWERBED. It's not plugged into anything. ...I said hello anyway.", "I picked it up again. I just think somebody SHOULD."]],
	"boots": ["A pile of leaves", ["There's two boots sticking out of it. ...They're empty. I checked. I said \"excuse me\" first.", "The boots have moved. No. I moved them. That was ME."]],
	"trampoline": ["A trampoline", ["\"NO JUMPING.\" On a TRAMPOLINE. It's a test. I don't know what of.", "I put one foot on it. It said \"boing\". I said \"boing\" back."]],
	"kennel": ["A doghouse", ["That doghouse has got a porch, and a mailbox. There's MAIL in it.", "It's a letter from the bank. The dog's been APPROVED."]],
	"rocks": ["Painted rocks", ["Somebody's painted their whole family on rocks. \"MOM.\" \"DAD.\" \"KEVIN.\" \"OTHER KEVIN.\"", "There's a very small one, at the back. It's got a question mark on it. Congratulations to them."]],
	"tie": ["A scarecrow, in a tie", ["It's a scarecrow, with a briefcase. The crows have got an APPOINTMENT.", "I looked in the briefcase. It's a sandwich. He's had a BITE of it."]],
	"rocket": ["A rocket", ["\"MARS, OR SCHOOL.\" It's cardboard. It's got better seats than anything NASA'S got.", "There's a list taped inside. \"SANDWITCH. MAP. BLANKET. TELL MOM.\" Whoever it is, they've thought of everything."]],
	"hose": ["A garden hose", ["Somebody's put EYES on it. On a hose. I went around it. I went around it very WIDE.", "It's a hose. I KNOW it's a hose. It knows I know."]],
}


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func sign_(m: Kit.Mesher, x: float, y: float, z: float, w: float, words: String, px: float, c := WHITE, tc := BLACK) -> void:
	var lines := words.count("\n") + 1
	var h := lines * px * 1.25 + 0.1
	m.bar(v(x, 0, z - 0.04), v(x, y, z - 0.04), 0.035, WOOD, 1, 0, 5)
	m.box(v(x, y, z), v(w, h, 0.05), c, 1).say(v(x, y, z + 0.03), v(0, 0, 0), words, px, tc, "hand")


static func wheel(m: Kit.Mesher, p: Vector3, r: float, c := BLACK) -> void:
	m.at(p, v(0, 0, 90)).cyl(v(0, -0.09, 0), r, r, 0.18, c, 0, 0, 12).at()


static func build(kind: String, m: Kit.Mesher) -> bool:
	var q := kind.trim_prefix("hs_y_")
	if not LIST.has(q): return false
	m.size = v(1.6, 0.8, 1.0)
	match q:
		"flamingos":
			var pink := Color("e07a94")
			for i in 7:
				var x := -1.3 + i * 0.43
				var z := sin(i * 2.3) * 0.4
				m.at(v(x, 0, z), v(0, 180.0 if i == 4 else (i * 23 % 40) - 20.0, 0))
				for s: float in [-0.05, 0.05]: m.bar(v(s, 0, 0), v(s, 0.45, 0), 0.012, STEEL, 0, 0, 4)
				m.ball(v(0, 0.56, 0), v(0.1, 0.12, 0.2), pink, 0, 0, 5, 8).bar(v(0, 0.62, 0.14), v(0, 0.88, 0.24), 0.035, pink, 0, 0, 5).ball(v(0, 0.92, 0.26), v(0.05, 0.055, 0.07), pink, 0, 0, 4, 6).box(v(0, 0.89, 0.34), v(0.03, 0.03, 0.06), BLACK)
			m.at()
			m.size = v(2.9, 0.9, 1.0)
		"boat":
			m.size = v(2.6, 0.7, 1.1)
			var hull := Color("5a8098")
			for i in 5:
				var a := -1.0 + i * 0.5
				m.box(v(a, 0.3, 0), v(0.52, 0.5, 0.95 - absf(a) * 0.35), hull.darkened((i % 2) * 0.05), 1)
			m.at(v(1.36, 0.32, 0), v(0, 45, 0)).box(v(0, 0, 0), v(0.4, 0.5, 0.4), hull, 1).at()
			m.box(v(0, 0.56, 0), v(2.3, 0.06, 0.66), Color("5a4432"), 12).box(v(0, 0.53, 0.46), v(2.0, 0.07, 0.06), WHITE)
			for i in 16: m.ball(v(-1.05 + i * 0.14, 0.7 + (i * 5 % 3) * 0.05, sin(i * 4.1) * 0.22), v(0.1, 0.1, 0.1), [Color("d86a80"), Color("e8c850"), LEAF, Color("e8e4d8")][i % 4], 6, 0, 4, 6)
			m.say(v(-0.1, 0.32, 0.49), v(0, 0, 0), "NEARLY", 0.24, WHITE)
		"pool":
			m.size = v(2.1, 0.4, 2.1)
			m.cyl(v(0, 0, 0), 1.0, 1.05, 0.32, Color("4a90b0"), 0, 0, 18).cyl(v(0, 0.3, 0), 1.08, 1.08, 0.06, Color("e8d060"), 0, 0, 18).cyl(v(0, 0.33, 0), 0.94, 0.94, 0.045, Color("8ac8d8"), 0, 0.08, 18)
			for s: float in [-0.25, 0.25]: m.bar(v(s, 0.3, 0.3), v(s, 0.85, -0.25), 0.02, STEEL, 0, 0, 5).bar(v(s, 0.3, -0.3), v(s, 0.62, 0.3), 0.02, STEEL, 0, 0, 5)
			for i in 4: m.box(v(0, 0.58, 0.22 - i * 0.12), v(0.48, 0.02, 0.09), RED if i % 2 else WHITE)
			for i in 3: m.box(v(0, 0.68 + i * 0.13, -0.2 - i * 0.05), v(0.48, 0.09, 0.02), RED if i % 2 else WHITE)
			m.ball(v(0.6, 0.44, 0.35), v(0.12, 0.1, 0.14), Color("f0cc30"), 0, 0, 5, 8).ball(v(0.6, 0.56, 0.42), v(0.07, 0.07, 0.07), Color("f0cc30"), 0, 0, 5, 8)
		"tarp":
			m.size = v(3.9, 1.3, 1.7)
			var c := Color("8a9470")
			m.soft(v(0, 0.55, 0), v(3.9, 0.75, 1.7), 0.2, c, 4, 0, 6, 10).soft(v(-0.2, 1.02, 0), v(2.0, 0.6, 1.45), 0.24, c.lightened(0.04), 4, 0, 6, 10)
			for x: float in [-1.35, 1.35]: m.box(v(x, 0.12, 0.6), v(0.4, 0.24, 0.4), Color("9a948a"), 13).box(v(x, 0.12, -0.6), v(0.4, 0.24, 0.4), Color("9a948a"), 13)
			for i in 6: m.bar(v(-1.8 + i * 0.7, 0, 0.88), v(-1.75 + i * 0.7, 0.3 + (i % 3) * 0.08, 0.95), 0.03, LEAF, 6, 0, 4, 0.0)
		"birdhouses":
			m.size = v(0.5, 2.4, 0.5)
			m.bar(v(0, 0, 0), v(0, 2.2, 0), 0.06, WOOD, 1)
			for i in 9:
				var a := i * 2.1
				var at := v(cos(a) * 0.3, 0.8 + i * 0.17, sin(a) * 0.3)
				var c: Color = [RED, Color("5a80a0"), Color("d8b450"), Color("6a9060"), WHITE][i % 5]
				m.box(at, v(0.22, 0.24, 0.2), c, 1).at(at + v(0, 0.12, 0)).gable(v(0, 0, 0), v(0.34, 0.12, 0.3), c.darkened(0.3), 0, c, 0).at().ball(at + v(0, 0, 0.1), v(0.035, 0.035, 0.012), BLACK, 0, 0, 4, 6)
		"well":
			m.size = v(1.2, 1.7, 1.2)
			m.cyl(v(0, 0, 0), 0.58, 0.55, 0.6, Color("8f8a80"), 2, 0, 14).cyl(v(0, 0.58, 0), 0.62, 0.62, 0.08, Color("a09a8e"), 13, 0, 14).cyl(v(0, 0.63, 0), 0.44, 0.44, 0.045, Color("2a3a48"), 0, 0, 14)
			for s: float in [-1.0, 1.0]: m.box(v(s * 0.52, 1.1, 0), v(0.08, 1.0, 0.08), WOOD, 1)
			m.bar(v(-0.52, 1.35, 0), v(0.52, 1.35, 0), 0.05, WOOD, 1).bar(v(0.1, 1.35, 0), v(0.1, 0.95, 0), 0.012, WHITE, 0, 0, 4).cyl(v(0.1, 0.78, 0), 0.09, 0.11, 0.18, WOOD, 1, 0, 8)
			m.gable(v(0, 1.58, 0), v(1.5, 0.45, 1.1), Color("6a4a3e"), 3, WOOD, 1)
		"veg":
			m.size = v(2.6, 0.3, 1.5)
			m.box(v(0, 0.06, 0), v(2.6, 0.12, 1.5), Color("5a4432"), 12)
			for r in 3:
				for i in 7: m.ball(v(-1.0 + r * 1.0 + (0.12 if i % 2 else -0.12), 0.18, -0.6 + i * 0.18), v(0.11, 0.1 + r * 0.03, 0.11), [Color("6a9a4a"), Color("4a7a40"), Color("8a6aa0")][r], 6, 0, 4, 6)
				sign_(m, -1.0 + r * 1.0, 0.5, 0.66, 0.74, ["CARROTS", "BEANS", "NOT SURE"][r], 0.13)
		"swan":
			m.size = v(1.0, 0.9, 1.0)
			m.cyl(v(0, 0, 0), 0.42, 0.5, 0.34, WHITE, 0, 0, 14).cyl(v(0, 0.3, 0), 0.4, 0.4, 0.06, Color("5a4432"), 12, 0, 14)
			for s: float in [-1.0, 1.0]: m.at(v(s * 0.46, 0.36, -0.1), v(0, 0, s * -22)).soft(v(0, 0, 0), v(0.08, 0.42, 0.7), 0.04, WHITE, 0, 0, 4, 8).at()
			m.bar(v(0, 0.3, 0.42), v(0, 0.62, 0.62), 0.07, WHITE, 0, 0, 6).bar(v(0, 0.62, 0.62), v(0, 0.88, 0.5), 0.06, WHITE, 0, 0, 6).ball(v(0, 0.92, 0.54), v(0.08, 0.08, 0.11), WHITE, 0, 0, 5, 8).cyl(v(0, 0.88, 0.64), 0.03, 0.01, 0.04, Color("e08a30"))
			for i in 7: m.ball(v(cos(i * 0.9) * 0.24, 0.44, sin(i * 0.9) * 0.24), v(0.1, 0.12, 0.1), [Color("c8506a"), LEAF, Color("e8c850")][i % 3], 6, 0, 4, 6)
		"washing":
			m.size = v(3.0, 1.7, 0.3)
			for s: float in [-1.5, 1.5]: m.bar(v(s, 0, 0), v(s, 1.75, 0), 0.05, WOOD, 1, 0, 6).box(v(s, 1.7, 0), v(0.06, 0.06, 0.5), WOOD)
			m.box(v(0, 1.68, 0), v(3.0, 0.015, 0.015), WHITE)
			for i in 5:
				var x := -1.14 + i * 0.57
				var c := Color("b8604a")
				m.at(v(x, 1.68, 0), v(0, 0, (i % 3) - 1.0)).box(v(0, -0.3, 0), v(0.34, 0.56, 0.03), c, 16).box(v(-0.2, -0.13, 0), v(0.14, 0.2, 0.03), c, 16).box(v(0.2, -0.13, 0), v(0.14, 0.2, 0.03), c, 16).at()
		"hoop":
			m.size = v(0.3, 2.5, 0.3)
			m.bar(v(0, 0, 0), v(0, 2.0, 0), 0.05, STEEL).box(v(0, 2.2, 0.08), v(1.05, 0.75, 0.05), WHITE).box(v(0, 2.12, 0.11), v(0.42, 0.3, 0.01), RED).box(v(0, 2.12, 0.115), v(0.34, 0.22, 0.012), WHITE)
			for i in 10:
				var a := TAU * i / 10.0
				var b := TAU * (i + 1) / 10.0
				m.bar(v(cos(a) * 0.22, 1.92, 0.36 + sin(a) * 0.22), v(cos(b) * 0.22, 1.92, 0.36 + sin(b) * 0.22), 0.018, RED, 0, 0, 4).bar(v(cos(a) * 0.21, 1.92, 0.36 + sin(a) * 0.21), v(cos(a + 0.3) * 0.13, 1.58, 0.36 + sin(a + 0.3) * 0.13), 0.008, WHITE, 0, 0, 3)
			m.ball(v(0.7, 0.13, 0.4), v(0.13, 0.13, 0.13), Color("c8702a"), 0, 0, 6, 10)
		"mower":
			m.size = v(0.6, 0.9, 0.9)
			m.soft(v(0, 0.24, 0), v(0.56, 0.22, 0.66), 0.08, RED, 0, 0, 4, 8).cyl(v(0, 0.33, 0), 0.15, 0.13, 0.16, BLACK, 0, 0, 10)
			for s: float in [-1.0, 1.0]:
				wheel(m, v(s * 0.31, 0.12, 0.26), 0.12)
				wheel(m, v(s * 0.31, 0.12, -0.26), 0.12)
				m.bar(v(s * 0.2, 0.3, -0.26), v(s * 0.24, 0.95, -0.85), 0.018, STEEL, 0, 0, 4)
			m.bar(v(-0.24, 0.95, -0.85), v(0.24, 0.95, -0.85), 0.022, BLACK, 0, 0, 5).box(v(0, 0.9, -0.8), v(0.24, 0.18, 0.01), WHITE)
		"snowman":
			m.size = v(0.8, 1.4, 0.8)
			m.ball(v(0, 0.36, 0), v(0.42, 0.38, 0.42), Color("f0f0f0"), 0, 0.15, 7, 12).ball(v(0, 0.9, 0), v(0.3, 0.28, 0.3), Color("f0f0f0"), 0, 0.15, 7, 12).ball(v(0, 1.28, 0), v(0.2, 0.2, 0.2), Color("f0f0f0"), 0, 0.15, 7, 12)
			m.cyl(v(0, 1.44, 0), 0.24, 0.24, 0.03, BLACK, 0, 0, 12).cyl(v(0, 1.46, 0), 0.15, 0.14, 0.2, BLACK, 0, 0, 12).bar(v(0, 1.28, 0.18), v(0, 1.27, 0.38), 0.03, Color("e08030"), 0, 0, 5, 0.004).cyl(v(0, 1.08, 0), 0.23, 0.22, 0.08, RED, 0, 0, 12)
			for s: float in [-0.07, 0.07]: m.ball(v(s, 1.34, 0.18), v(0.025, 0.025, 0.02), BLACK, 0, 0, 4, 5)
			for i in 3: m.ball(v(0, 0.76 + i * 0.12, 0.28), v(0.025, 0.025, 0.02), BLACK, 0, 0, 4, 5)
			for i in 10: m.box(v(-0.4 - i * 0.16, 0.015, sin(i * 0.9) * 0.1), v(0.17, 0.02, 0.03), Color("3a7a4a"))
		"chess":
			m.size = v(1.5, 0.7, 0.6)
			m.cyl(v(0, 0, 0), 0.07, 0.07, 0.34, WOOD, 1, 0, 8).box(v(0, 0.36, 0), v(0.52, 0.05, 0.52), WOOD, 1)
			for i in 8:
				for j in 8: if (i + j) % 2: m.box(v(-0.21 + i * 0.06, 0.39, -0.21 + j * 0.06), v(0.06, 0.012, 0.06), WHITE)
			for i in 9: m.cyl(v(-0.2 + (i * 5 % 8) * 0.06, 0.39, -0.2 + (i * 3 % 8) * 0.06), 0.018, 0.012, 0.07, BLACK if i % 2 else RED, 0, 0, 6)
			for s: float in [-1.0, 1.0]:
				var c := RED if s < 0 else Color("4a70a0")
				m.cyl(v(s * 0.55, 0, 0), 0.17, 0.12, 0.34, Color("5a7a9a") if s < 0 else Color("6a8a5a"), 0, 0, 10).ball(v(s * 0.55, 0.42, 0), v(0.11, 0.11, 0.11), Color("e0b090"), 0, 0, 5, 8).cyl(v(s * 0.55, 0.48, 0), 0.12, 0.0, 0.3, c, 0, 0, 10).ball(v(s * 0.47, 0.36, 0), v(0.07, 0.11, 0.08), WHITE, 0, 0, 5, 8)
		"ants":
			m.size = v(0.7, 1.2, 0.7)
			for i in 3:
				var a := TAU * i / 3.0
				m.bar(v(cos(a) * 0.4, 0, sin(a) * 0.4), v(0, 0.95, 0), 0.025, WOOD, 1, 0, 5)
			m.bar(v(-0.32, 1.32, 0), v(0.42, 0.62, 0.1), 0.09, Color("d8d4c8"), 0, 0, 10, 0.11).bar(v(-0.42, 1.42, 0), v(-0.3, 1.3, 0), 0.05, BLACK, 0, 0, 8)
			for i in 9: m.ball(v(0.55 + i * 0.09, 0.02, 0.3 + sin(i * 1.3) * 0.06), v(0.02, 0.012, 0.012), BLACK, 0, 0, 3, 5)
			m.cyl(v(-0.55, 0, 0.3), 0.14, 0.14, 0.34, WOOD, 1, 0, 8)
		"sale":
			m.size = v(2.5, 1.1, 0.3)
			sign_(m, -0.85, 0.85, 0, 0.8, "FOR\nSALE", 0.24, RED, WHITE)
			sign_(m, 0.05, 0.7, 0.1, 0.8, "NOT FOR\nSALE", 0.18)
			sign_(m, 0.9, 0.6, 0.0, 0.7, "ASK\nDON", 0.18, Color("e8d480"))
		"sandbox":
			m.size = v(1.7, 0.3, 1.5)
			m.box(v(0, 0.08, 0), v(1.6, 0.16, 1.4), Color("d8c08a"), 12)
			for s: float in [-1.0, 1.0]: m.box(v(s * 0.8, 0.12, 0), v(0.12, 0.24, 1.5), RED, 1).box(v(0, 0.12, s * 0.7), v(1.7, 0.24, 0.12), RED, 1)
			for i in 6: # the jury
				m.ball(v(-0.55, 0.24, -0.45 + i * 0.17), v(0.05, 0.05, 0.08), Color("6a9a5a").darkened((i % 2) * 0.15), 0, 0, 4, 6).ball(v(-0.48, 0.32, -0.45 + i * 0.17), v(0.035, 0.035, 0.03), Color("6a9a5a"), 0, 0, 4, 5)
			m.box(v(0.1, 0.24, -0.45), v(0.3, 0.18, 0.12), WOOD, 1).ball(v(0.1, 0.42, -0.48), v(0.08, 0.11, 0.07), Color("b08a50"), 0, 0, 4, 6).ball(v(0.1, 0.55, -0.44), v(0.06, 0.05, 0.08), Color("b08a50"), 0, 0, 4, 6)
			m.ball(v(0.35, 0.26, 0.2), v(0.14, 0.09, 0.09), Color("8a90b0"), 0, 0, 5, 8).ball(v(0.22, 0.31, 0.2), v(0.07, 0.09, 0.09), Color("8a90b0"), 0, 0, 5, 8)
			for s: float in [-0.04, 0.0, 0.04]: m.bar(v(0.18, 0.33, 0.2 + s), v(0.08, 0.38, 0.2 + s), 0.012, WHITE, 0, 0, 4, 0.002)
		"goose":
			m.size = v(0.6, 0.9, 0.6)
			var y := Color("e8c43a")
			m.ball(v(0, 0.36, 0), v(0.22, 0.26, 0.32), y, 0, 0, 6, 10).cyl(v(0, 0.02, 0), 0.32, 0.16, 0.36, y, 0, 0, 12).bar(v(0, 0.5, 0.16), v(0, 0.86, 0.24), 0.07, WHITE, 0, 0, 7).ball(v(0, 0.92, 0.26), v(0.1, 0.1, 0.12), WHITE, 0, 0, 6, 9).box(v(0, 0.89, 0.4), v(0.07, 0.04, 0.1), Color("e08a30"))
			m.ball(v(0, 0.97, 0.21), v(0.125, 0.1, 0.12), y, 0, 0, 6, 9)
			for s: float in [-0.08, 0.08]: m.ball(v(s, 0.93, 0.33), v(0.018, 0.018, 0.018), BLACK, 0, 0, 3, 5).box(v(s, 0.01, 0.12), v(0.1, 0.03, 0.16), Color("e08a30"))
			for i in 3: m.ball(v(0, 0.26 + i * 0.12, 0.3), v(0.02, 0.02, 0.02), BLACK, 0, 0, 3, 5)
		"vanes":
			m.size = v(2.3, 1.5, 0.3)
			for i in 4:
				var x := -1.05 + i * 0.7
				var h := 1.15 + (i % 2) * 0.35
				m.bar(v(x, 0, 0), v(x, h, 0), 0.03, BLACK, 0, 0, 5).box(v(x, h * 0.75, 0), v(0.36, 0.025, 0.025), BLACK).box(v(x, h * 0.75, 0), v(0.025, 0.025, 0.36), BLACK)
				m.at(v(x, h, 0), v(0, [90, 270, 180, 20][i], 0)).bar(v(-0.28, 0.02, 0), v(0.28, 0.02, 0), 0.02, BLACK, 0, 0, 4).cyl(v(0.28, -0.04, 0), 0.07, 0.0, 0.12, BLACK, 0, 0, 4)
				m.ball(v(-0.02, 0.16, 0), v(0.13, 0.1, 0.03), [Color("c8703a"), WHITE, Color("8a8a90"), Color("d8b450")][i], 0, 0, 5, 8).ball(v(0.12, 0.27, 0), v(0.05, 0.06, 0.025), [Color("c8703a"), WHITE, Color("8a8a90"), Color("d8b450")][i], 0, 0, 4, 6).at()
		"bath":
			m.size = v(1.6, 0.8, 0.8)
			m.soft(v(0, 0.42, 0), v(1.55, 0.55, 0.76), 0.2, WHITE, 0, 0, 6, 12).box(v(0, 0.66, 0), v(1.3, 0.08, 0.52), Color("5a4432"), 12)
			for x: float in [-0.55, 0.55]:
				for z: float in [-0.25, 0.25]: m.ball(v(x, 0.09, z), v(0.07, 0.1, 0.07), Color("c8a850"), 0, 0, 4, 6)
			m.bar(v(-0.72, 0.66, 0), v(-0.72, 0.95, 0), 0.025, STEEL, 0, 0, 5).bar(v(-0.72, 0.95, 0), v(-0.54, 0.92, 0), 0.025, STEEL, 0, 0, 5)
			for i in 12: m.ball(v(-0.5 + i * 0.09, 0.8 + (i % 3) * 0.07, sin(i * 3.7) * 0.16), v(0.09, 0.09, 0.09), [Color("c84058"), LEAF, Color("d86a80")][i % 3], 6, 0, 4, 6)
		"cards":
			m.size = v(1.5, 0.7, 1.2)
			m.cyl(v(0, 0, 0), 0.5, 0.5, 0.08, WOOD, 1, 0, 14).cyl(v(0, 0.05, 0), 0.24, 0.24, 0.55, WOOD, 1, 0, 10).cyl(v(0, 0.56, 0), 0.56, 0.56, 0.08, WOOD.lightened(0.08), 1, 0, 16)
			for i in 8: m.at(v([-0.36, 0.36][i / 4] + (i % 4) * 0.05 - 0.07, 0.65 + (i % 4) * 0.004, 0.1 - (i % 4) * 0.03), v(0, (i % 4) * 14 - 20, 0)).box(v(0, 0, 0), v(0.1, 0.006, 0.15), WHITE).at()
			m.box(v(0, 0.67, -0.14), v(0.1, 0.06, 0.15), Color("4a6a9a"))
			for s: float in [-1.0, 1.0]: m.cyl(v(s * 0.85, 0, 0.1), 0.18, 0.18, 0.38, Color("6a7a5a"), 0, 0, 10)
		"phone":
			m.size = v(0.5, 1.2, 0.5)
			m.box(v(0, 0.5, 0), v(0.12, 1.0, 0.12), WOOD, 1).box(v(0, 1.04, 0), v(0.44, 0.05, 0.36), WOOD, 1).soft(v(0, 1.14, 0), v(0.3, 0.16, 0.26), 0.05, Color("5a9a8a"), 0, 0, 4, 8).cyl(v(0, 1.2, 0.03), 0.08, 0.08, 0.03, WHITE, 0, 0, 10).bar(v(-0.17, 1.28, -0.04), v(0.17, 1.28, -0.04), 0.035, Color("5a9a8a"), 0, 0, 6)
			for s: float in [-0.17, 0.17]: m.ball(v(s, 1.26, -0.04), v(0.055, 0.055, 0.055), Color("5a9a8a"), 0, 0, 4, 6)
			m.box(v(0, 0.05, 0), v(1.5, 0.1, 0.8), Color("5a4432"), 12)
			for i in 12: m.ball(v(-0.65 + i * 0.12, 0.2, 0.18 + sin(i * 2.9) * 0.16), v(0.08, 0.1, 0.08), [Color("e8c850"), LEAF, Color("8a70b8")][i % 3], 6, 0, 4, 6)
		"boots":
			m.size = v(1.6, 0.6, 1.3)
			for i in 13: m.ball(v(cos(i * 2.4) * (0.1 + i * 0.045), 0.42 - i * 0.025, sin(i * 2.4) * (0.1 + i * 0.035)), v(0.38, 0.28, 0.34), [Color("b8763a"), Color("a85a30"), Color("c89a48")][i % 3], 6, 0, 5, 8)
			for s: float in [-0.16, 0.16]: m.at(v(s, 0.16, 0.72), v(78, s * 60, 0)).cyl(v(0, -0.1, 0), 0.1, 0.11, 0.36, Color("5a4030"), 0, 0, 8).soft(v(0, 0.3, -0.08), v(0.17, 0.12, 0.34), 0.05, Color("5a4030"), 0, 0, 4, 8).at()
			m.bar(v(0.9, 0, -0.1), v(0.62, 1.2, -0.3), 0.025, WOOD, 1, 0, 5)
		"trampoline":
			m.size = v(2.4, 0.7, 2.1)
			m.cyl(v(0, 0.56, 0), 1.12, 1.12, 0.06, Color("3a6a9a"), 0, 0, 18).cyl(v(0, 0.58, 0), 0.92, 0.92, 0.06, BLACK, 0, 0, 18)
			for i in 6: m.bar(v(cos(i * TAU / 6) * 1.05, 0, sin(i * TAU / 6) * 1.05), v(cos(i * TAU / 6) * 1.05, 0.56, sin(i * TAU / 6) * 1.05), 0.03, STEEL, 0, 0, 5)
			m.box(v(0, 0.36, 1.12), v(1.0, 0.34, 0.03), WHITE).say(v(0, 0.36, 1.14), v(0, 0, 0), "NO JUMPING", 0.17, RED)
		"kennel":
			m.size = v(1.5, 1.2, 1.3)
			m.box(v(0, 0.42, -0.2), v(1.1, 0.84, 0.9), Color("a85a48"), 9).box(v(-0.15, 0.32, 0.255), v(0.42, 0.6, 0.02), BLACK).box(v(0.32, 0.5, 0.26), v(0.22, 0.22, 0.02), HsParts.PANE)
			m.gable(v(0, 0.84, -0.2), v(1.3, 0.42, 1.15), Color("5a5a62"), 3, Color("a85a48"), 9)
			m.box(v(0, 0.03, 0.5), v(1.1, 0.06, 0.5), WOOD, 1)
			for s: float in [-0.5, 0.5]: m.box(v(s, 0.4, 0.7), v(0.05, 0.75, 0.05), WHITE)
			m.quad(v(-0.6, 0.76, 0.78), v(0.6, 0.76, 0.78), v(0.6, 0.86, 0.24), v(-0.6, 0.86, 0.24), Color("5a5a62"), 3)
			m.box(v(0.85, 0.25, 0.55), v(0.05, 0.5, 0.05), WOOD).soft(v(0.85, 0.54, 0.55), v(0.13, 0.14, 0.24), 0.05, Color("5a80a0"), 0, 0, 4, 8).box(v(0.85, 0.54, 0.68), v(0.08, 0.06, 0.06), WHITE)
		"rocks":
			m.size = v(2.0, 0.4, 0.6)
			for i in 5:
				var r: float = [0.3, 0.27, 0.2, 0.2, 0.09][i]
				var x: float = [-0.85, -0.25, 0.3, 0.78, 1.08][i]
				var c: Color = [Color("c87a8a"), Color("6a88a8"), Color("8aa860"), Color("8aa860"), Color("e8d8a0")][i]
				m.ball(v(x, r * 0.75, 0), v(r, r * 0.9, r * 0.8), c, 0, 0, 6, 10)
				for s: float in [-0.35, 0.35]: m.ball(v(x + s * r, r * 1.0, r * 0.72), v(0.03, 0.035, 0.02), WHITE, 0, 0, 4, 5).ball(v(x + s * r, r * 1.0, r * 0.72 + 0.015), v(0.013, 0.016, 0.012), BLACK, 0, 0, 3, 5)
				m.box(v(x, r * 0.62, r * 0.78), v(r * 0.5, 0.02, 0.02), BLACK)
		"tie":
			m.size = v(0.7, 1.7, 0.4)
			m.bar(v(0, 0, 0), v(0, 1.3, 0), 0.05, WOOD, 1).bar(v(-0.6, 1.12, 0), v(0.6, 1.12, 0), 0.04, WOOD, 1)
			m.box(v(0, 0.92, 0), v(0.4, 0.6, 0.2), Color("4a5068"), 0).box(v(0, 0.98, 0.105), v(0.16, 0.44, 0.01), WHITE).box(v(0, 0.94, 0.115), v(0.06, 0.4, 0.012), RED)
			for s: float in [-1.0, 1.0]: m.box(v(s * 0.37, 1.12, 0), v(0.36, 0.14, 0.14), Color("4a5068")).box(v(s * 0.6, 1.1, 0), v(0.12, 0.05, 0.05), Color("d8b860"), 12)
			m.ball(v(0, 1.45, 0), v(0.17, 0.19, 0.16), Color("d0b078"), 4, 0, 6, 10).cyl(v(0, 1.56, 0), 0.27, 0.25, 0.03, Color("6a5a48"), 0, 0, 12).cyl(v(0, 1.58, 0), 0.15, 0.13, 0.14, Color("6a5a48"), 0, 0, 12)
			for s: float in [-0.06, 0.06]: m.ball(v(s, 1.48, 0.15), v(0.022, 0.022, 0.015), BLACK, 0, 0, 3, 5)
			m.box(v(0.6, 0.78, 0), v(0.44, 0.3, 0.1), Color("6a4a30")).box(v(0.6, 0.97, 0), v(0.14, 0.05, 0.03), BLACK)
		"rocket":
			m.size = v(1.0, 1.9, 0.9)
			var c := Color("b8935e")
			m.box(v(0, 0.75, 0), v(0.72, 1.3, 0.7), c).cyl(v(0, 1.4, 0), 0.5, 0.0, 0.62, RED, 0, 0, 4)
			for s: float in [-1.0, 1.0]: m.at(v(s * 0.5, 0.32, 0), v(0, 0, s * 18)).box(v(0, 0, 0), v(0.26, 0.6, 0.05), RED).at()
			m.cyl(v(0, 0.0, 0), 0.32, 0.24, 0.12, STEEL, 0, 0, 10).box(v(0.02, 0.62, 0.355), v(0.4, 0.75, 0.01), BLACK)
			m.say(v(0, 1.22, 0.36), v(0, 0, 0), "MARS, OR\nSCHOOL", 0.13, BLACK, "hand")
			m.at(v(0.36, 1.0, 0), v(0, 0, 90)).cyl(v(0, -0.02, 0), 0.16, 0.16, 0.03, Color("8ac0d8"), 0, 0.1, 12).at()
		"hose":
			m.size = v(0.9, 0.3, 0.9)
			var c := Color("4a8a4a")
			for r in 3:
				for i in 12:
					var a := TAU * i / 12.0
					var b := TAU * (i + 1) / 12.0
					var q0 := 0.42 - r * 0.09
					m.bar(v(cos(a) * q0, 0.05 + r * 0.08, sin(a) * q0), v(cos(b) * q0, 0.05 + r * 0.08, sin(b) * q0), 0.045, c.darkened((i % 2) * 0.1), 0, 0, 5)
			m.bar(v(0.24, 0.24, 0), v(0.3, 0.5, 0.16), 0.045, c, 0, 0, 6).bar(v(0.3, 0.5, 0.16), v(0.3, 0.52, 0.34), 0.05, Color("d0a848"), 0, 0, 7)
			for s: float in [-0.05, 0.05]: m.ball(v(0.3 + s, 0.57, 0.24), v(0.035, 0.035, 0.03), WHITE, 0, 0, 4, 6).ball(v(0.3 + s, 0.58, 0.265), v(0.015, 0.018, 0.012), BLACK, 0, 0, 3, 5)
	return true
