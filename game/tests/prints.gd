extends Node
## How easy every print is to see: from where he'd read it, and from as far off as he'd first notice it.
## godot --rendering-driver vulkan res://tests/prints.tscn -- --window --out=/tmp/out [--part=0/4] [--only=ad-hat,mag-dip] [--hour=22]
## "shows" is how much of it isn't behind something, "stands out" is how different it is from the wall round it.

func _ready() -> void:
	Controls.set_up()
	var o := {"out": "/tmp", "part": "0/1", "only": "", "hour": "22"}
	for a in OS.get_cmdline_user_args():
		if "=" in a: o[a.get_slice("=", 0).substr(2)] = a.get_slice("=", 1)
	var st := Stage.new()
	add_child(st)
	var ids: Array = Prints.LIST.keys()
	if o.only != "": ids = Array(o.only.split(","))
	var now: Place = null
	var bad := 0
	for i in ids.size():
		if i * int(o.part.get_slice("/", 1)) / ids.size() != int(o.part.get_slice("/", 0)): continue
		var id: String = ids[i]
		var key: String = Prints.LIST[id][1]
		if now == null or now.key != key:
			now = Places.make(key)
			for dd in now.doors: dd.lock = ""
			now._mark_paths()
			st.show_place(now)
		var q: Dictionary = now.things["pr_" + id]
		var out: Vector3 = q.node.basis.z.normalized()
		var line := id
		for far: float in [0.8, 4.0]:
			var at := _stand(now, q, out, far)
			var norb := now.person("Norb", at.x, at.z, 180.0 if Prints.LIST[id][2] == "n" else 270.0)
			norb.show_through()
			now.enter(at)
			for k in 14: now.tick(0.1, at)
			st.light(float(o.hour))
			RenderingServer.global_shader_parameter_set("player_at", at)
			st.want_zoom = Game.ZOOM.get(key, 11.0); st.zoom = st.want_zoom; st.focus = at + Vector3(0, 0.8, 0)
			var sheet: MeshInstance3D = q.node.get_child(0)
			var with := await _take(st)
			with.save_png("%s/%s-%s.png" % [o.out, id, "near" if far <= 0.8 else "far"])
			sheet.visible = false
			var without := await _take(st)
			sheet.visible = true
			# where it ought to be on the picture
			var box := sheet.get_aabb().grow(0.05) # and the edge of the paper
			var pts := PackedVector2Array()
			for c: Vector3 in [Vector3(0, 0, 0.5), Vector3(1, 0, 0.5), Vector3(1, 1, 0.5), Vector3(0, 1, 0.5)]:
				pts.append(st.cam.unproject_position(sheet.global_transform * (box.position + box.size * c)))
			var r := Rect2(pts[0], Vector2.ZERO)
			for c in pts: r = r.expand(c)
			var all := 0
			var seen := 0
			var stands := 0.0
			for y in range(maxi(0, int(r.position.y)), mini(with.get_height(), int(r.end.y) + 1)):
				for x in range(maxi(0, int(r.position.x)), mini(with.get_width(), int(r.end.x) + 1)):
					if not Geometry2D.is_point_in_polygon(Vector2(x + 0.5, y + 0.5), pts): continue
					all += 1
					var a := with.get_pixel(x, y)
					var b := without.get_pixel(x, y)
					var d := absf(a.r - b.r) + absf(a.g - b.g) + absf(a.b - b.b)
					if d > 0.04:
						seen += 1
						stands += d / 3.0
			var shows := float(seen) / maxi(all, 1)
			stands /= maxi(seen, 1)
			line += "  | %.1fm shows %3d%% (%d dots) stands out %.2f" % [Vector2(at.x - q.at.x, at.z - q.at.z).length(), roundi(shows * 100), all, stands]
			if shows < 0.75 or stands < 0.1:
				line += " LOW"
				bad += 1
			now.drop("Norb")
		print("PRINT ", line)
	print("PRINTS DONE, %d low" % bad)
	get_tree().quit()


## The free spot nearest to that far in front of it, with nothing between him and it.
func _stand(p: Place, q: Dictionary, out: Vector3, far: float) -> Vector3:
	var best := Vector3.INF
	var want: Vector3 = q.at + out * far
	for z in range(maxi(p.z0 * 2, int(q.at.z * 2) - 10), mini((p.z0 + p.d) * 2, int(q.at.z * 2) + 11)):
		for x in range(maxi(p.x0 * 2, int(q.at.x * 2) - 10), mini((p.x0 + p.w) * 2, int(q.at.x * 2) + 11)):
			var at := Vector3(x * 0.5 + 0.25, 0, z * 0.5 + 0.25)
			if (at - q.at).dot(out) > 0.2 and not p.grid.is_point_solid(Vector2i(x, z)) and at.distance_to(want) < best.distance_to(want) and p.clear(at, q.at + (at - q.at).limit_length(0.1)): best = at
	return best


func _take(st: Stage) -> Image:
	for k in 3: await get_tree().process_frame
	await RenderingServer.frame_post_draw
	return st.view.get_texture().get_image()
