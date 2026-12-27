class_name Track
## What he's working on: the main story, or whichever case, mission or chore he picks in The Files. There's one at a time,
## it has the arrow, and the corner of the screen always says which it is. A case is G.follow. The main story is no
## case at all, and G.flags.track_story when he asked for it himself, so that nothing he walks into takes its place.

const STORY := "story" # its row in The Files


static func here() -> bool: return G.did("files") and G.special == "" and G.hero == "Norb" and Dreams.on == ""


## Whether the main story, or a mission he's in the middle of, has something for him to do.
static func story_goal() -> String:
	return str(Game.me.story.now.get("goal", "")) if Game.me and Game.me.story else ""


## He said the main story, and it still has something for him.
static func on_story() -> bool: return G.follow == "" and G.did("track_story") and story_goal() != ""


## What he's picked, as a row in The Files.
static func now() -> String: return G.follow if G.follow != "" else STORY if story_goal() != "" else ""


static func pick(id: String) -> void:
	if Game.me: Game.me.errand = []
	G.follow = "" if id == STORY else id
	if id == STORY: G.flags["track_story"] = true
	else: G.flags.erase("track_story")


## Whether he can put down what he's tracking. Only when there's nothing the arrow would go to in its place: he said to
## track this one, and not the main story, which has a row of its own.
static func can_stop() -> bool: return G.follow != "" and story_goal() == ""


static func stop() -> void:
	G.follow = ""
	G.flags.erase("track_story")


## Whether the case he picked is what the arrow is on. In the middle of a mission, that has it, and while a case has to
## wait (he's in space, and it isn't), the story does.
static func on_case() -> bool: return G.follow != "" and (Game.me.story.case_id() != "" or searching() or Sides.on(G.follow) and Game.me.story.cases_open()) # those have no arrow, only words


## He's in the room, looking for the one thing that's out of place: still on the case, and nothing points at it.
static func searching() -> bool:
	var s := Game.me.story
	return G.follow != "" and s.cases_open() and s.case_wait(G.follow) == "" and Cases.next(G.follow).has("amiss")


static func waiting() -> bool:
	var s := Game.me.story
	return G.follow != "" and s.cases_open() and s.case_wait(G.follow) != ""


## The place the next bit of it is in, if there is a next bit.
static func where(id: String) -> String:
	var n: Dictionary = Game.me.story.now if id == STORY else Cases.next(id)
	var at: Variant = n.get("at", "")
	if at is Callable: at = at.call()
	if str(at) == "": return ""
	return str(at).get_slice(":", 0) if ":" in str(at) else str(n.get("place", "pudding"))


## The place he's headed for: where he's asked the way to, or else the next bit of what he's tracking.
static func bound() -> String:
	if not Game.me.errand.is_empty(): return Game.me.errand[0]
	return where(G.follow if on_case() else STORY)


## The case that turned into the mission he's in the middle of.
static func _mission() -> Dictionary:
	var s := Game.me.story
	var mine := str(s.now.get("id", "")).get_slice("_", 0) # nothing yet, before the game starts
	for c: Dictionary in Cases.LIST:
		for q: Dictionary in c.get("stops", []):
			if str(q.get("story", "")).get_slice("_", 0) == mine: return c
	return {"title": "The mission I'm on"} if s.now.get("aside", false) else {}


static func title(id: String) -> String:
	if id != STORY: return Cases.find(id).get("title", "Who Runs Pudding Falls?")
	return _mission().get("title", "The Main Story")


## What sort of thing it is. A case is only a mission once he's got to that part of it.
static func kind(id: String) -> String:
	if id == STORY: return "MAIN STORY" if _mission().is_empty() else "MISSION"
	if Cases.find(id).has("chore"): return "CHORE"
	if Sides.mine(id): return "AROUND TOWN"
	return "MISSION" if Cases.next(id).has("story") else "CASE"


## Whether there's anything else he could pick.
static func choice() -> bool:
	if not here() or not Game.me.story.cases_open(): return false
	var n := 1 if story_goal() != "" and not Game.me.story.now.has("only_case") else 0
	for c: Dictionary in Cases.LIST:
		if Cases.is_open(c.id) and not Cases.next(c.id).is_empty(): n += 1
		if n > 1: return true
	return n + (1 if G.follow != "" and Cases.nth(G.follow) < 0 else 0) > 1


## These two have a notebook of their own, and it opens before The Files do. The Files are the next page.
static func book() -> bool: return Petty.on() and G.follow == "petty" or Secrets.on() and G.follow == "hiding"
