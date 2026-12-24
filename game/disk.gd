class_name Disk
## Writes the files that matter: next to the old one first, read back, and only then in its place. So whatever goes wrong,
## a full disk or a dead battery, there's always a whole one. `whole` says whether what's in a file is all of it.

const SPARES := ["", ".new", ".bak"]


## True if it's on the disk now. If not, what was there already still is.
static func write(path: String, text: String, whole: Callable) -> bool:
	var f := FileAccess.open(path + ".new", FileAccess.WRITE)
	if f == null: return false
	var all := f.store_string(text)
	f.close()
	if not all or not whole.call(path + ".new"):
		DirAccess.remove_absolute(path + ".new")
		return false
	if FileAccess.file_exists(path) and whole.call(path): # never let a broken one push out the last good one
		DirAccess.rename_absolute(path, path + ".bak")
	return DirAccess.rename_absolute(path + ".new", path) == OK


## The one to read: the file itself, or the best of its spares. "" if none of them's whole.
static func find(path: String, whole: Callable) -> String:
	for end: String in SPARES:
		if FileAccess.file_exists(path + end) and whole.call(path + end): return path + end
	return ""
