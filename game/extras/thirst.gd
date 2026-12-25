class_name Thirst
extends RefCounted
## Where the next can comes from. The machines that only ever had a joke in them have a drink in them too, if he needs one,
## and the first time he runs low he remembers where they are.
##
## Extras.box("thirst"): "said" how often he's been told, "next" when he may be told again

const MACHINES := {
	"goovend": ["It wanted a feeling. I gave it mild dread. It's given me a can, and it's FIZZ. They've got FIZZ.", "Another feeling. I'm running out of the small ones. It's good, though."],
	"innvend": ["The tender won't move. But somebody's left a warm can on TOP. That's the motel's problem now.", "There's another warm can. Somebody's putting them there. I'm being FED."],
	"beigevend": ["\"Diet plain fizz.\" It tastes like a waiting room. It WORKS, though.", "Another beige one. I can feel my forms filling in."],
	"spacefood": ["Dried fizz. You add water. I added FIZZ. It's gone up like a VOLCANO.", "You put it on your tongue and you think of England. Then you can run."],
	"gumvend": ["Behind the gum there's a can. It's been there since the mall opened. So it's VINTAGE.", "Another vintage. A dry one. No, that's dust."],
	"n_vend": ["I pressed for an apple. I got a can. The apple's still in there. He WAVED.", "Same button. Same can. Thank you, old friend."],
	"metrovend": ["\"FIZZ, 1961.\" It's got a cork in it. It's got more fizz than anything they make NOW.", "One more from the sixties. I feel like I could land on something."],
	"jd_vend": ["\"MISTRIAL MIST.\" It's green. It's cold. The jury's IN.", "Another Mist. I'll allow it."],
}
const WHERE := {"basement": "Running low. There's a can in my mini fridge. There's ALWAYS a can in my mini fridge.", "home": "Running low. There's a can in my mini fridge, downstairs. If I can get to the stairs.",
	"pudding": "I'm nearly out of fizz. There's my fridge, and there's the machine outside Circuit Barn. It takes my dollar and gives me TWO."}
const AWAY := "I'm nearly out of fizz. If I stop for a minute it comes back a bit. Or there's vending machines. There's always a vending machine. THEY get thirsty too."
## He's said where the cans are, twice. After that it's only a grumble.
const LOW := ["Fizz. I need FIZZ.", "The tank's nearly empty. I can hear it echo."]
const FACTS := ["A human being is sixty percent water. I'm sixty percent FIZZ. I've had it looked at.", "The bubbles in soda were an accident. Somebody hung water over a beer vat, in 1767. And then he DRANK it. My people."]


static func box() -> Dictionary: return Extras.box("thirst")
static func dry() -> bool: return G.fizz < 0.6 and G.hero == "Norb" and G.special == ""
static func verb(id: String) -> String: return "Get a drink" if MACHINES.has(id) and dry() else ""


static func use(s: Story, id: String) -> bool:
	if not MACHINES.has(id) or not dry(): return false
	var had: int = box().get(id, 0)
	box()[id] = had + 1
	G.fizz = 1.0
	Sound.play("fizz")
	s.g.bark(MACHINES[id][0 if had == 0 else 1])
	return true


## He gets his breath back, standing about. Never all of it. That's what cans are for.
static func tick(g: Game, dt: float) -> void:
	if G.special != "" or G.hero != "Norb" or g.norb == null: return
	if g.norb.speed < 3.2 and G.fizz < 0.35: G.fizz = minf(0.35, G.fizz + dt * 0.012)
	if G.fizz < 0.2 and not g.robot and G.seconds >= float(box().get("next", 0.0)) and int(box().get("said", 0)) < 4 and g.guards.is_empty():
		var n: int = int(box().get("said", 0))
		box()["said"] = n + 1
		box()["next"] = G.seconds + 420.0
		g.bark(WHERE.get(g.place.key, AWAY) if n < 2 else LOW[n % LOW.size()])


static func robot(g: Game) -> void:
	for id: String in MACHINES:
		G.fizz = 0.1
		if verb(id) == "" or not use(g.story, id) or G.fizz < 1.0 or use(g.story, id): push_error("ROBOT FAILED thirst: %s" % id)
	G.fizz = 0.0
	for i in 300: tick(g, 0.1)
	if g.norb.speed < 3.2 and absf(G.fizz - 0.35) > 0.01: push_error("ROBOT FAILED thirst: he never gets his breath back, %.2f" % G.fizz)
	G.fizz = 1.0
