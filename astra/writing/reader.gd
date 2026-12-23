extends RefCounted
## Keep beside the four writing banks. All indices are zero-based.
## These helpers return fresh rows so UI changes never mutate constant data.

const Threads = preload("forum.gd")
const Calls = preload("radio.gd")
const Notes = preload("notes.gd")
const Things = preload("items.gd")

# A separate PC tab fits eight rows. Existing story posts keep their positions.
static func archive(page: int) -> Array:
	var first := posmod(page, 5) * 8
	return Threads.FORUM.slice(first, first + 8).duplicate(true)

# One extra message for the Mail tab. The subject is also the read marker.
static func mail(day: int) -> Dictionary:
	var i := posmod(day, Notes.NOTES.size())
	return {"title": "On the fridge, #%02d" % (i + 1), "from": "Mom (from upstairs)", "text": Notes.NOTES[i]}

# Return captions, without sending an unknown caller through Cast.look().
static func transmission(index: int) -> Array:
	return Calls.RADIO[posmod(index, Calls.RADIO.size())].duplicate(true)

# Use for examining scenery without filling the sixteen coat slots.
static func inspect_item(id: String) -> Array:
	var pair: Array = Things.ITEMS.get(id, [])
	return pair.duplicate()
