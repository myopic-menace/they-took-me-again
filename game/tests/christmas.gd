extends Control
## godot --headless --path game res://tests/christmas.tscn
## On Christmas Day it's white from the moment he gets somewhere, and it never turns white, or back, while he's out walking in it.

var bad := 0


func _ready() -> void:
	RealDays.now_ = "2026-12-25"
	Controls.set_up()
	G.wipe()
	var g := Game.new()
	add_child(g)
	for i in 4: await get_tree().process_frame
	g._title.queue_free()
	g.playing = true
	await _at(g, "wake")
	ok(not g.place.snow, "it's an ordinary October before any of it")
	await _at(g, "pants")
	ok(g.place.snow, "it's white when he lands the next morning")
	ok(Art.view("pudding", "gnomes", 7.5) == null, "with no painting of orange leaves on the way")
	ok(not RealDays.told(), "and his watch hasn't gone off yet")
	RealDays.people(g.place)
	ok(g.place.snow, "it stays when the street's gone over again")
	RealDays.sub("seen")["xmas"] = "2026"
	RealDays.people(g.place)
	ok(g.place.snow, "and once he's told everybody")
	G.flags.clear()
	RealDays.sub("seen").clear()
	RealDays.now_ = "2026-03-03"
	await _at(g, "sheriff")
	ok(not g.place.snow, "it's gone on an ordinary day")
	ok(Art.view("pudding", "gnomes", 7.5) != null, "and the painting's back")
	RealDays.now_ = "2026-12-25" # midnight, while he's out in it
	RealDays.people(g.place)
	ok(not g.place.snow, "it doesn't come down around him")
	print("CHRISTMAS ", "OK" if bad == 0 else "FAILED")
	get_tree().quit(1 if bad else 0)


func _at(g: Game, id: String) -> void:
	G.step = g.story.index(id)
	await g.go("pudding", "gnomes", 0.0, true)


func ok(yes: bool, what: String) -> void:
	print("ok    " if yes else "BAD   ", what)
	if not yes: bad += 1
