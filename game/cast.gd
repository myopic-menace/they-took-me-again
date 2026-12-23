class_name Cast
## What everyone looks like. Change a colour here and it changes everywhere, portraits too.

const NORB := {"skin": "ecc4aa", "hair": "6a4a2c", "hair_style": "pony", "beard": "neck", "jowl": 1.0, "belly": 1.0, "top": "46505c", "print": "8affc8",
	"coat": "2b2a30", "legs": "8a7a58", "shorts": true, "socks": "e8e4d8", "sandals": true, "hat": "fedora", "glasses": "20202a", "tall": 0.98}
const LOOKS := {
	"Mom": {"skin": "e6b498", "hair": "a8a29c", "hair_style": "curlers", "dress": "b4687c", "pat": 16, "belly": 0.7, "shoes": "d890a8", "glasses": "a8527a", "apron": "e8dcc0", "tall": 0.9},
	"Mom, bowling": {"skin": "e6b498", "hair": "a8a29c", "hair_style": "bun", "top": "7a4aa0", "print": "ffd86a", "belly": 0.7, "legs": "3a3a44", "shoes": "d8d0c0", "glasses": "a8527a", "tall": 0.9},
	"Sheriff Buckley": {"skin": "d8a07c", "hair": "7a6a5a", "beard": "tache", "top": "a8946c", "legs": "6a5a40", "belly": 1.0, "badge": true, "tie": "3a3026", "hat": "sheriff", "tall": 1.04},
	"Mrs. Hendershot": {"skin": "e8c0aa", "hair": "d8d8dc", "hair_style": "bun", "dress": "5a7a8a", "pat": 4, "belly": 0.3, "glasses": "c8a040", "tall": 0.84},
	"Gus": {"skin": "c88a64", "hair": "b8b0a4", "beard": "full", "top": "a84a3a", "pat": 16, "straps": "3a4e78", "legs": "3a4e78", "belly": 0.6, "hat": "straw", "tall": 1.05},
	"Wanda": {"skin": "a87250", "hair": "2a1e1a", "hair_style": "bun", "dress": "5ab0a8", "apron": "f0ece0", "belly": 0.2, "tall": 0.96},
	"Kiran": {"skin": "a87450", "hair": "1e1a1c", "hair_style": "short", "top": "c8763a", "legs": "3a4050", "glasses": "2a2a2a", "badge": true, "tall": 0.98},
	"Ms. Quill": {"skin": "7a5038", "hair": "1c1818", "hair_style": "long", "top": "6a7a4a", "legs": "3a3630", "glasses": "a83a32", "tall": 1.0},
	"Brad": {"skin": "e8b898", "hair": "e0c070", "hair_style": "spike", "top": "e8e8ee", "print": "ff4a4a", "legs": "2a3444", "shoes": "f0f0f0", "sleeves": false, "tall": 1.03},
	"Dot": {"skin": "e0b090", "hair": "b83a3a", "hair_style": "long", "top": "3a5aa0", "pat": 16, "legs": "2a2a30", "belly": 0.4, "tall": 0.97},
	"Regular Steve": {"alien": true, "skin": "a48cc4", "coat": "b09a70", "hat": "bowler", "tache": true, "eyes": 2},
	"Plorb": {"alien": true, "skin": "a48cc4", "lanyard": "e8c84a", "tie": "c84a42", "eyes": 2},
	"Guard": {"alien": true, "skin": "7aa88c", "belt": true, "eyes": 1, "wide": 1.12, "tall": 1.12},
	"Zib": {"alien": true, "skin": "8ab0a0", "beard": true, "beard_c": "3a5a50", "hat": "fedora", "coat": "2b2a30", "eyes": 2, "wide": 1.1, "tall": 0.96},
	"Glorna": {"alien": true, "skin": "98b8a4", "apron": "d890a8", "eyes": 2, "hat": "wig", "wide": 1.15, "tall": 0.92},
	"Blurna": {"alien": true, "skin": "d8a07a", "apron": "e8e0d0", "eyes": 3, "wide": 1.25},
	"The Auditor": {"alien": true, "skin": "6a5a8a", "sash": "8a2f36", "tie": "1e1a24", "eyes": 3, "tall": 1.45, "wide": 0.85},
	"Vleem": {"alien": true, "skin": "b890b8", "lanyard": "5ac0b0", "eyes": 2, "spots": "8a5a90"},
	"Vleem 2": {"alien": true, "skin": "c8a870", "lanyard": "d86a8a", "eyes": 3},
	"Vleem 3": {"alien": true, "skin": "7a9ac4", "tie": "e8c84a", "eyes": 1},
	"Little Vleem": {"alien": true, "skin": "d8a0b8", "eyes": 2, "tall": 0.62},
	"Agent": {"skin": "d8b494", "hair": "8a7a5e", "hair_style": "short", "top": "b8a684", "legs": "a8966f", "tie": "9a8a66", "glasses": "4a4030", "tall": 1.02},
	"The Mattress King": {"skin": "d8b494", "hair": "8a7a5e", "hair_style": "short", "top": "b8a684", "legs": "a8966f", "tie": "8a2f36", "hat": "crown", "belly": 0.3, "tall": 1.0},
	"The Mattress Queen": {"skin": "dcb898", "hair": "9a8a6a", "hair_style": "bun", "dress": "b0a084", "hat": "crown", "glasses": "4a4030", "tall": 0.97},
	"Desmond": {"skin": "8a5c40", "hair": "5a5450", "hair_style": "ring", "beard": "tache", "top": "7a3a3a", "legs": "3a3430", "tie": "c8a040", "tall": 1.02},
	"Ranger Pip": {"skin": "e0ac88", "hair": "a85a2a", "hair_style": "pony", "top": "6a7a4a", "legs": "7a6a48", "badge": true, "hat": "sheriff", "tall": 0.9},
	"Carl": {"skin": "e4b49a", "hair": "c8c4bc", "hair_style": "ring", "top": "d8a0b0", "pat": 16, "legs": "e0dcc8", "belly": 0.9, "hat": "cap", "hat_c": "8a3a5a", "tall": 0.94},
	"Bird Man": {"skin": "e0b698", "hair": "3a2a20", "beard": "full", "top": "5a4a3a", "legs": "4a4a40", "hat": "foil", "tall": 1.06},
	"Soup Man": {"skin": "b88462", "hair": "2a2220", "beard": "tache", "top": "c87a3a", "legs": "3a3a44", "belly": 0.7, "glasses": "2a2a2a", "tall": 0.96},
	"Moon Lady": {"skin": "8a5a3e", "hair": "d8d4dc", "hair_style": "long", "dress": "3a3a6a", "glasses": "c8c4e0", "tall": 0.95},
	"Kevin": {"skin": "e6bca0", "hair": "e4e2de", "beard": "full", "top": "e6e6ea", "legs": "dcdce2", "badge": true, "hat": "cap", "hat_c": "2a3a7a", "belly": 0.2, "shoes": "c8c8d0", "tall": 1.0},
	"Reginald": {"skin": "e4bfa6", "hair": "9a9490", "beard": "tache", "top": "3a3040", "legs": "2a2630", "tie": "8a2f36", "hat": "tophat", "glasses": "c8a040", "tall": 1.06},
	"Tammy": {"skin": "e0ae90", "hair": "c86a2a", "hair_style": "bun", "top": "a83a2a", "legs": "3a3034", "apron": "f0ece0", "belly": 0.5, "tall": 0.94},
	"Hank": {"skin": "c89070", "hair": "3a2e28", "beard": "tache", "top": "d8a82a", "legs": "3a3034", "belly": 1.0, "hat": "cap", "hat_c": "c8982a", "tall": 1.03},
	"Santa": {"skin": "ecc0a8", "hair": "f0eeea", "beard": "full", "top": "b8322a", "legs": "b8322a", "belly": 1.0, "shoes": "2a2628", "glasses": "c8a040", "hat": "santa", "tall": 1.04},
	"Gary": {"skin": "b8805c", "hair": "2a2422", "beard": "tache", "top": "7a8aa0", "legs": "2a3040", "belly": 0.7, "badge": true, "hat": "cap", "hat_c": "2a3040", "tall": 0.99},
	"Dad": {"skin": "ecc4aa", "hair": "a8a098", "hair_style": "pony", "beard": "neck", "jowl": 1.0, "belly": 0.8, "top": "6a7a5a", "pat": 16, "legs": "7a6a50", "socks": "e8e4d8", "sandals": true, "hat": "fedora", "glasses": "3a3a44", "tall": 1.0},
	"Lonesome Lou": {"skin": "d8a486", "hair": "8a8078", "hair_style": "ring", "beard": "full", "top": "7a4a5a", "pat": 16, "legs": "4a4038", "belly": 0.8, "glasses": "2a2a2a", "tall": 1.0},
	"The Guru": {"skin": "c89a78", "hair": "d8d4cc", "hair_style": "long", "beard": "full", "dress": "c87a3a", "tall": 0.97},
	"June": {"skin": "e6bea6", "hair": "e4e0dc", "hair_style": "bun", "dress": "d8788a", "pat": 4, "glasses": "a83a32", "tall": 0.88},
	"Earl": {"skin": "7a5038", "hair": "c8c4c0", "hair_style": "ring", "beard": "tache", "top": "3a5a7a", "legs": "5a5040", "tie": "d8788a", "tall": 0.96},
	"Blad": {"alien": true, "skin": "c8a05a", "tie": "ff4a4a", "eyes": 1, "tall": 1.06, "wide": 0.95},
	"Professor Gloob": {"alien": true, "skin": "a8b8c8", "tache": true, "tie": "7a3a4a", "coat": "8a7a5a", "eyes": 3, "wide": 1.2, "tall": 0.94},
	"Costume seller": {"alien": true, "skin": "c88aa0", "apron": "f0d8a0", "hat": "wig", "eyes": 2},
	"Human Fan": {"alien": true, "skin": "8ac0a0", "hat": "fedora", "coat": "5a4a3a", "eyes": 1, "tall": 0.86},
	"Human Fan 2": {"alien": true, "skin": "b8a0d0", "hat": "bowler", "tie": "3a5a8a", "tache": true, "eyes": 2, "tall": 0.9},
	"Cow 47": {"cow": true},
}


static func look(who: String) -> Dictionary:
	if who == "Norb":
		return NORB
	return LOOKS.get(who, LOOKS["Agent"] if who.begins_with("Agent") else LOOKS["Vleem"])
