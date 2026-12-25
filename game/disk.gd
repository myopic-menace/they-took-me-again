class_name Disk
## Writes the files that matter: next to the old one first, read back, and only then in its place. So whatever goes wrong,
## a full disk or a dead battery, there's always a whole one. `whole` says whether what's in a file is all of it.

const SPARES := ["", ".new", ".bak"]
static var _kept := {} # path: what this game wrote there last, as a number. Going through a long save word by word takes a while, and
# he can feel it, so that's only done with a file from somewhere else.


## True if it's on the disk now. If not, what was there already still is.
static func write(path: String, text: String, whole: Callable) -> bool:
	var f := FileAccess.open(path + ".new", FileAccess.WRITE)
	if f == null: return false
	var all := f.store_string(text)
	f.close()
	if not all or FileAccess.get_file_as_bytes(path + ".new") != text.to_utf8_buffer():
		DirAccess.remove_absolute(path + ".new")
		return false
	var known: int = _kept.get(path, 0)
	if FileAccess.file_exists(path) and (known != 0 and FileAccess.get_file_as_string(path).hash() == known or whole.call(path)): # never let a broken one push out the last good one
		DirAccess.rename_absolute(path, path + ".bak")
	_kept.erase(path)
	if DirAccess.rename_absolute(path + ".new", path) != OK: return false
	_kept[path] = text.hash()
	return true


## The one to read: the file itself, or the best of its spares. "" if none of them's whole.
static func find(path: String, whole: Callable) -> String:
	for end: String in SPARES:
		if FileAccess.file_exists(path + end) and whole.call(path + end): return path + end
	return ""
