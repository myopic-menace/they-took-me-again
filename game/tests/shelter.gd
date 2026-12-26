extends Control
## Every house with an outside, walked into and out of through its own door: it keeps the weather out, and lets go again.
## godot --headless --fixed-fps 30 --path game res://tests/shelter.tscn
var g: Game
var bad := 0


func need(ok: bool, what: String) -> void:
	if ok: return
	bad += 1
	print("FAILED: ", what)


func frames(n: int) -> void:
	for i in n: await get_tree().process_frame


func _ready() -> void:
	Controls.set_up()
	G.wipe()
	g = Game.new()
	add_child(g)
	await frames(3)
	g._title.queue_free()
	G.chapter = 7
	G.step_id = "after"
	G.flags["files"] = true
	g.playing = true
	Weather.force = "storm"
	var houses := 0
	for key: String in ["pudding", "farm", "home", "east", "hill", "lake", "fair", "lanes89", "noel", "airport", "museum", "ohioland", "court"] + Extras.table("PLACES").keys():
		var p := g.get_place(key)
		if not p.sky: continue
		for id: String in p.houses:
			var r: Rect2i = p.houses[id].rect
			var bare := 0
			for z in range(r.position.y, r.end.y):
				for x in range(r.position.x, r.end.x):
					if p.room_at[z * p.w + x] < 0: bare += 1
			if bare > 0: print("  %s/%s has %d of %d metres with no room on them" % [key, id, bare, r.get_area()])
			houses += 1
			print("HOUSE ", key, "/", id)
			var where := "%s/%s" % [key, id]
			for q: Dictionary in p.rooms:
				if q.house != id: continue
				await g.go(key, Vector3(Rect2(q.rect).get_center().x, 0, Rect2(q.rect).get_center().y), 45.0, true)
				g.norb.position = Vector3(Rect2(q.rect).get_center().x, 0, Rect2(q.rect).get_center().y)
				await frames(3)
				need(g.stage.indoors == 1.0, "%s, %s: not indoors straight away (%.2f)" % [where, q.name, g.stage.indoors])
				need(p._writing.all(func(n: Variant) -> bool: return not is_instance_valid(n) or n.layers == 0), where + ": signs outside can still be read")
				g.lock() # as a scene does
				g.cam(Vector3(r.position.x - 6.0, 0, r.position.y - 6.0)) # a scene looks at something out of doors
				await frames(20)
				need(g.stage.indoors == 0.0, where + ": a scene outside is kept in the dark")
				g.cam_back()
				g.loose()
				await frames(20)
				need(g.stage.indoors == 1.0, where + ": not indoors again after a scene")
			for dd in p.doors: # out through the front door, a step at a time, and back in
				if dd.house != id: continue
				var k: Vector3i = dd.edge
				var way := Vector3(0, 0, 1) if k.z == 0 else Vector3(1, 0, 0)
				if p.room_of(dd.at + way * 0.5) >= 0: way = -way
				if p.room_of(dd.at + way * 0.5) >= 0 or p.room_of(dd.at - way * 0.5) < 0: continue
				for t: Array in [[way, 0.0, "out"], [-way, 1.0, "in"]]:
					var last := g.stage.indoors
					for i in 30:
						g.norb.position = dd.at - t[0] * 1.5 + t[0] * minf(i * 0.15, 3.0)
						await frames(1)
						need(absf(g.stage.indoors - last) < 0.2, where + ": it jumps on the way " + t[2])
						last = g.stage.indoors
					need(last == t[1], "%s: %.2f on the way %s" % [where, last, t[2]])
				break
	need(houses > 40, "only %d houses" % houses)
	print("SHELTER ", "OK" if bad == 0 else "FAILED", ", ", houses, " houses")
	get_tree().quit(1 if bad else 0)
