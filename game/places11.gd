class_name Places11
## Pudding Falls on the night before Christmas, for "The Claus File" (noel.gd).


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


## The same town, under a foot of snow. The snow itself is in the shader: it lies on whatever faces up.
static func town(p: Place) -> void:
	Places.pudding(p)
	p.key = "noel"
	p.name = "noel"
	p.snow = true
	p.tune = "carol"
	# his house
	p.put("hearth", 12.5, 28.32, 0, {}, u("hearth", "Fireplace", "It's a chimney with a room on the end."))
	p.put("bigtree", 14.3, 29.4, 0, {}, u("bigtree", "The tree", "It's a real one. It's from a FARM. They grow them in ROWS, like BATTERIES."))
	for q: Array in [[12.0, "NORBERT"], [12.42, "CAT"], [12.84, "RADIO"]]: p.put("stocking", q[0], 28.55, 0, {"who": q[1], "c": {"NORBERT": "b8322a", "CAT": "3a7a48", "RADIO": "3a5a9a"}[q[1]]}, {"free": true})
	p.put("nail", 13.25, 28.56, 0, {}, u("gapsock", "A nail", "There's a space at the end. With a nail in it. There's nothing on the nail.", {"free": true, "reach": 1.5}))
	p.put("cookieplate", 11.0, 30.3, 0, {}, u("noelplate", "A plate", "Two cookies and a glass of milk.", {"free": true, "y": 0.44}))
	p.put("present", 13.6, 30.3, 10, {"c": "3a6a9a", "p": true, "s": 0.3}, {"free": true})
	p.put("present", 14.6, 30.3, 50, {"c": "3a8a4a", "s": 0.26, "c2": "f0ece0"}, {"free": true})
	# lights: [middle, z of the wall, how wide, one color]
	for q: Array in [[14.0, 34.2, 12.6], [32.0, 34.2, 10.4], [46.0, 34.2, 8.4], [66.5, 35.2, 13.0, "ffe08a"], [82.0, 35.2, 10.0, "6ab0ff"], [15.0, 63.2, 14.0], [33.0, 61.2, 10.0, "7affa0"]]:
		p.put("eaves", q[0], q[1], 0, {"w": q[2], "out": 0.42, "all": q[3]} if q.size() > 3 else {"w": q[2], "out": 0.42}, {"free": true, "y": 0.05})
	for q: Array in [[12.5, 34.08], [30.5, 34.08], [79.0, 35.4]]: p.put("wreath", q[0], q[1], 0, {}, {"free": true})
	# snowmen, who all look like somebody
	p.put("snowman", 14.6, 36.6, 20, {"hat": "fedora", "scarf": "8a2f36"}, u("snowme", "Snowman", "Mom made it. It's got my HAT on. It's got my FIGURE. I don't know what she's trying to say."))
	p.put("snowman", 22.6, 34.4, 330, {"hat": "foil", "arms": -1.0}, u("snowfoil", "Snowman", "He's got foil on. He KNOWS."))
	p.put("snowman", 48.6, 36.2, 200, {"hat": "cone", "lean": 0.12}, u("snowsteve", "Snowman", "Steve's. It's facing the wall. It's got a wallet."))
	p.put("snowman", 86.0, 36.4, 0, {"hat": "bucket", "scarf": "3a5a9a", "lean": -0.14}, u("snowcop", "Snowman", "It's got a badge. It's done more this year than HE has."))
	p.put("flatsanta", 40.4, 36.0, 30, {}, u("flatsanta", "Inflatable Santa", "He's down. OFFICER down. There's a puncture. It could've been ANYBODY."))
	for q: Array in [[9.6, 36.2], [13.2, 36.2], [28.2, 36.2], [44.0, 36.2], [47.2, 36.6]]: p.put("candycane", q[0], q[1], 0)
	for q: Array in [[4.0, 30.0, 1.4], [23.6, 27.0, 1.2], [39.4, 31.0, 1.3], [57.0, 30.0, 1.6], [75.0, 31.0, 1.2], [92.4, 30.0, 1.4], [24.6, 58.0, 1.5], [41.0, 57.0, 1.3], [48.6, 50.0, 1.6], [60.0, 50.0, 1.5]]: p.put("drift", q[0], q[1], q[2] * 40, {"s": q[2]}, {"free": true})
	# what tonight's visitors have brought
	p.put("snowprints", 11.6, 34.5, 0, {"n": 4}, {"free": true})
	p.put("snowprints", 13.0, 37.0, 80, {"n": 8}, {"free": true})
	p.put("snowprints", 20.0, 37.4, 88, {"n": 9}, {"free": true})
	p.put("snowprints", 26.6, 37.3, 95, {"n": 8}, {"free": true})
	p.put("snowprints", 34.4, 37.0, 88, {"n": 10}, {"free": true})
	p.put("snowprints", 8.0, 40.8, 268, {"n": 7}, {"free": true})
	p.put("snowprints", 60.6, 37.4, 92, {"n": 14}, {"free": true})
	p.put("antlercow", 44.2, 36.9, 60, {}, u("antlercow", "Cow, in antlers", "She's got a red nose on. It lights up. She's looking at me like I'M the one."))
	p.put("sack", 34.5, 62.6, 0, {}, u("wandasack", "Sack", "It smells like pie. It's a sack of PIE."))
	p.put("shhsign", 68.6, 36.6, 0, {}, u("shhsign", "A sign", "It lights up. It says SHHH. It's the loudest thing I've ever SEEN."))
	p.put("gnome", 33.6, 36.5, 200, {"c": "8a4ac8"}, u("gnome10", "A new gnome", "Number ten. He's still got the sticker on."))
	p.spots.merge({"porch": Vector3(12.4, 0, 35.2), "hearthside": Vector3(12.5, 0, 29.6), "doorway": Vector3(14.4, 0, 31.4)}, true)


static func base(p: Place) -> void:
	Places.basement(p)
	p.key = "noelbase"
	p.name = "noelbase"
	p.tune = "carol"
	p.put("tinytree", 7.0, 4.4, 0, {}, u("noeltree", "My tree"))
	for q: Array in [[5.4, 1.2, 0, 8.0], [1.2, 5.4, 90, 8.0]]: p.put("eaves", q[0], q[1], q[2], {"w": q[3], "lc": "ffb0c8"}, {"free": true, "y": -0.25})
	p.put("santahat", 7.55, 1.5, 0, {}, {"free": true, "y": 1.95})


## On top of his own house.
static func roof(p: Place) -> void:
	p.size_up("noelroof", 22, 16, Color(0, 0, 0, 0), 0) # nothing past the edge
	p.tint = Color("5a6a9a")
	p.glow = 0.5
	p.tune = "carol"
	p.snow = true
	p.ground(5, 4, 12, 7, Color("5c4640"), 3)
	for q: Array in [[11, 3.5, 13, 1], [11, 11.5, 13, 1], [4.5, 7.5, 1, 9], [17.5, 7.5, 1, 9]]: p.block(Vector3(q[0], 0, q[1]), Vector3(q[2], 1, q[3]))
	p.put("houseside", 11.0, 7.5, 0, {}, {"free": true})
	p.put("below", 11.0, 8.0, 0, {}, {"free": true})
	p.put("chimney", 8.6, 6.0, 0, {}, u("chimney", "The chimney", "", {"reach": 2.0}))
	p.put("dish", 14.6, 5.2, 160, {}, u("dishy", "Backup dish"))
	p.put("weathercock", 15.8, 8.6, 30, {}, u("weathercock", "Weathercock"))
	p.put("roofladder", 13.0, 10.7, 0, {}, u("roofladder", "Ladder"))
	p.put("eaves", 11.0, 11.05, 0, {"w": 12.0}, {"free": true, "y": -2.45})
	p.put("eaves", 17.05, 7.5, 90, {"w": 7.0}, {"free": true, "y": -2.45})
	p.put("drift", 6.4, 9.6, 20, {"s": 0.9}, {"free": true})
	p.put("snowman", 6.2, 4.9, 40, {"hat": "bucket", "lean": 0.1}, u("roofman", "Snowman", "There's a snowman on the ROOF. Nobody made that. NOBODY MADE THAT."))
	for q: Array in [[3.0, -2.6, 5.0, "c0a888"], [11.4, -3.2, 5.0, "a8a8a0"], [19.6, -2.0, 4.0, "9a6a52"], [-1.4, 4.0, 4.0, "b8c4c4"], [-1.6, 11.0, 4.6, "a89a80"], [22.6, 4.0, 4.0, "c8c0a8"], [23.0, 11.0, 4.4, "9aa58c"], [5.6, 17.0, 5.0, "c0a888"], [14.6, 17.4, 5.6, "8a9aa8"], [-9.0, 7.6, 4.4, "8a9aa8"], [22.0, 18.4, 4.4, "c0a888"], [29.0, 8.0, 4.0, "a8a8a0"]]:
		p.put("sidelong", q[0], q[1], 0, {"w": q[2], "c": q[3]}, {"free": true, "y": -1.0})
	p.spots = {"ladder": Vector3(12.2, 0, 9.6)}


## Snow coming down, wherever he's looking.
class Flakes extends CPUParticles3D:
	func _init() -> void:
		amount = 800
		lifetime = 7.0
		preprocess = 7.0
		local_coords = false
		emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
		emission_box_extents = Vector3(17, 0.5, 17)
		direction = Vector3(0.25, -1, 0.1)
		spread = 14.0
		gravity = Vector3.ZERO
		initial_velocity_min = 1.1
		initial_velocity_max = 1.9
		scale_amount_min = 0.5
		scale_amount_max = 1.3
		var q := QuadMesh.new()
		q.size = Vector2(0.075, 0.075)
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.albedo_color = Color(0.92, 0.95, 1.0, 0.9)
		m.render_priority = 110 # after the outlines, which are drawn over everything
		q.material = m
		mesh = q
		cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

	func _process(_dt: float) -> void:
		var g := Game.me
		if g == null or g.stage == null: return
		if has_meta("crumbs"): # only in the one room, and they're not snow
			if amount != 260:
				amount = 260
				emission_box_extents = Vector3(8.4, 0.2, 7.4)
				spread = 6.0
				lifetime = 2.6
				preprocess = 2.6
				((mesh as QuadMesh).material as StandardMaterial3D).albedo_color = Color(0.95, 0.74, 0.36, 0.95)
				position = Vector3(57.0, 3.4, 34.0)
			var pl := get_parent() as Place
			visible = pl.inside >= 0 and pl.rooms[pl.inside].name == "The Crumb Room"
			return
		var to := g.stage.focus + Vector3(-1.5, 9.5, -0.6)
		var far := to.distance_to(global_position) > 14.0
		global_position = to
		if far: restart()
		var p := get_parent() as Place
		visible = p == null or p.inside_house == ""
