extends SceneTree
## Run from an isolated scratch project with the whole writing directory.
const Reader = preload("reader.gd")

func _init() -> void:
	var titles := {}
	for p in 5:
		var rows := Reader.archive(p)
		assert(rows.size() == 8)
		for row in rows:
			assert(not titles.has(row.title))
			assert(not row.from.is_empty() and not row.text.is_empty())
			titles[row.title] = true
	assert(titles.size() == Reader.Threads.FORUM.size())
	assert(Reader.archive(5) == Reader.archive(0))
	var letters := {}
	for i in 20:
		var note := Reader.mail(i)
		assert(not note.text.is_empty())
		letters[note.title] = true
	assert(letters.size() == 20 and Reader.mail(20) == Reader.mail(0))
	var calls := {}
	for i in 40:
		var call := Reader.transmission(i)
		assert(call.size() == 3 and call[1][0] == "Host" and call[0][0] == call[2][0])
		for line in call:
			assert(line.size() == 2 and not line[1].is_empty())
		calls[call[0][1]] = true
	assert(calls.size() == 40 and Reader.transmission(40) == Reader.transmission(0))
	assert(Reader.Things.ITEMS.size() == 100)
	for id in Reader.Things.ITEMS:
		var pair := Reader.inspect_item(id)
		assert(id.begins_with("pf_") and pair.size() == 2 and not pair[1].is_empty())
		pair.clear()
		assert(Reader.inspect_item(id).size() == 2)
	assert(Reader.inspect_item("missing").is_empty())
	print("WRITING PASSED")
	quit()
