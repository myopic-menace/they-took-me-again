class_name Wind
## His breath. He's a big man in sandals: he can run for a bit, and then he has to stop being chased by nobody.
## Running uses it up, walking gets it back, standing still gets it back twice as fast. Walking's never any slower for it (what does slow him is in extras/needs.gd).
## When there's something after him, or a clock on it, he doesn't notice he's tired (see `scared`), so nothing's lost for want of it.
## It isn't saved, and nothing but running reads it. The bar's in ui.gd (`breath`), and how he stands is in person.gd (`puffed`).

const SPENT := 0.5 # how much he has to get back, once it's all gone, before he'll run again
const SAY := ["Hold on. Hold ON. I've got a stitch. I've got several.", "Just... looking at... this bit of the ground.", "I'm not out of breath. I'm between breaths.", "Four minutes. That's what the gym teacher said. I've beaten it by three and a half the wrong way.",
	"The human body wasn't built for this. It was built for chairs.", "Nobody's chasing me. So why am I running?", "My coat got home before I did.", "My sandals are fine. It's the rest of me.", "Go on without me. I'll be right... no. Go on.", "I ran a whole block. Somebody should've been timing it.",
	"Is it always this much AIR out here?", "I've got my hands on my knees. That's how athletes rest.", "That's enough of that. That's enough of that for the year.", "It's the coat. It's the coat, and the legs, and the running.",
	"I could hear my own heart. It was asking what we were doing.", "I'm pacing myself. This is the slow part of the pace.", "Forty more steps. Then forty more. Then I'm a PLAQUE on this spot."]

static var left := 1.0
static var spent := false # out of it, till there's some back
static var _said := 0
static var _next := 0.0 # when he may say so again


static func reset() -> void:
	left = 1.0
	spent = false
	_said = 0
	_next = 0.0


## How many seconds he can run for.
static func lasts() -> float:
	return Settings.by(16.0, 12.0) * (0.85 if Traits.has("flat") else 1.0) * (1.0 + Traits.level("cardio") * 0.06) * Treats.soles() * Standing.breath() * Perks.k("breath")


## How many seconds it takes to get all of it back, standing still. Walking takes twice that.
static func back() -> float:
	return minf(Settings.by(4.0, 5.0), 6.0)


## Somebody after him, or a clock running: his legs don't ask him.
static func scared(g: Game) -> bool:
	if G.hero != "Norb" or G.special != "" or Dreams.on != "" or g.place == null: return true
	var now: Dictionary = g.story.now
	return g.alarm > 0.0 or Chase.on() or now.has("tick") or now.has("horde") or g.place.key == "moon" or Nights.on != null or HmSits.on != null or not Trouble.ev.is_empty() or not LockedRoom.live.is_empty() \
		or g.place.key == "hm_court" and g.place.inside_house != "" or Badges.sub("best").has(Badges.on()) # he's done this one before, and he's up against his own time


static func can(g: Game) -> bool: return not spent or scared(g)


## A bit under a run when it's a fine day and nobody's after him, and less towards the end of his breath. Always more than a walk.
static func pace(g: Game) -> float:
	return 1.0 if scared(g) else 0.93 * lerpf(0.84, 1.0, clampf(left / 0.35, 0.0, 1.0))


static func tick(g: Game, dt: float, running: bool) -> void:
	if g.norb == null: return
	if scared(g):
		left = minf(1.0, left + dt / 3.0)
		spent = false
	elif running:
		left = maxf(0.0, left - dt / lasts())
		if left <= 0.0 and not spent:
			spent = true
			if _said < 3 or G.seconds >= _next:
				g.bark(SAY[_said % SAY.size()])
				_said += 1
				_next = G.seconds + 240.0
	else:
		left = minf(1.0, left + dt / back() * (0.5 if g.norb.speed > 0.1 else 1.0))
		if left >= SPENT: spent = false
	g.norb.puffed = (spent or Needs.dry and not Needs.spared(g)) and G.hero == "Norb"
	g.ui.show_breath(left, spent, g.busy == 0 and not scared(g))
