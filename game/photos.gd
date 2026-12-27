class_name Photos
## His photographs, kept as real pictures: whatever was on the screen, with his thumb in the corner.
## Odd things are kept under their own name. The rest are "own" ones, and only the newest stay.

const KEEP := 12
const SKIN := Color("cf957b")

static var _kept := {} # pictures already read from the disk


## Each save has its own.
static func dir(n := 0) -> String:
	if n == 0: n = Saves.at("story")
	return "user://photos" if n == 1 else "user://photos-%d" % n


static func path(id: String) -> String:
	return "%s/%s.png" % [dir(), id]


static func forget() -> void:
	_kept.clear()


static func copy(from: int, to: int) -> void:
	if not DirAccess.dir_exists_absolute(dir(from)): return
	DirAccess.make_dir_recursive_absolute(dir(to))
	for f in DirAccess.get_files_at(dir(from)): DirAccess.copy_absolute(dir(from) + "/" + f, dir(to) + "/" + f)


## What the camera sees, as a small picture. Null when nothing is being drawn.
static func look(st: Stage, at: Vector3) -> Image:
	if DisplayServer.get_name() == "headless":
		return null
	var im := st.view.get_texture().get_image()
	if im == null or im.is_empty():
		return null
	var dot := st.view.size.y / st.zoom # dots to a metre
	var tall := mini(roundi(dot * 4.4), im.get_height())
	var s := Vector2i(mini(roundi(tall * 1.25), im.get_width()), tall)
	var mid := Vector2i(st.cam.unproject_position(at + Vector3(0, 0.7, 0)))
	im = im.get_region(Rect2i((mid - s / 2).clamp(Vector2i.ZERO, im.get_size() - s), s))
	if im.is_compressed():
		im.decompress()
	im.convert(Image.FORMAT_RGB8)
	if im.get_height() > 260:
		im.resize(roundi(260 * 1.25), 260, Image.INTERPOLATE_LANCZOS)
	return im


## It's always there. He's stopped seeing it.
static func thumb(im: Image, seed_: int) -> void:
	var w := im.get_width()
	var h := im.get_height()
	var left := seed_ % 2 == 0
	var tip := Vector2(w * (0.13 + seed_ % 5 * 0.012), h * (0.8 - seed_ % 7 * 0.012))
	var root := Vector2(-w * 0.05, h * 1.12)
	var fat := h * 0.115
	for y in range(int(h * 0.5), h):
		for x in int(w * 0.4):
			var p := Vector2(x, y)
			var d := p.distance_to(Geometry2D.get_closest_point_to_segment(p, tip, root)) / fat
			if d > 1.1: continue
			var c := SKIN.lightened(clampf((0.5 - d) * 0.22, 0.0, 1.0)).darkened(clampf((d - 0.55) * 0.5, 0.0, 0.6))
			var nail := (p - tip).rotated(-(root - tip).angle()) / fat
			if Vector2((nail.x - 0.05) / 0.62, (nail.y + 0.22) / 0.5).length() < 1.0:
				c = c.lerp(Color("f0c4b0"), 0.55)
			var px := w - 1 - x if left else x
			im.set_pixel(px, y, im.get_pixel(px, y).lerp(c, smoothstep(1.1, 0.85, d)))


static func keep(im: Image, id: String, clean := false) -> void:
	DirAccess.make_dir_recursive_absolute(dir())
	if not clean: thumb(im, absi(id.hash()))
	im.save_png(path(id))
	_kept.erase(id)
	if id.begins_with("own"):
		G.looked[id] = true
		for old: String in own().slice(KEEP):
			G.looked.erase(old)
			DirAccess.remove_absolute(path(old))
			_kept.erase(old)


## The ones of nothing much, newest first. The name says when, where and who.
static func own() -> Array:
	var l := G.looked.keys().filter(func(k: String) -> bool: return k.begins_with("own~"))
	l.sort()
	l.reverse()
	return l


static func own_name(where: String, who: String) -> String:
	return "own~%015d~%s~%s" % [int(Time.get_unix_time_from_system() * 1000.0), where, who.uri_encode()]


static func tex(id: String) -> Texture2D:
	if not _kept.has(id):
		var im: Image = Image.load_from_file(path(id)) if FileAccess.file_exists(path(id)) else null
		_kept[id] = ImageTexture.create_from_image(im) if im and not im.is_empty() else null
	return _kept[id]


## Every photo there is, then every one there isn't.
static func all() -> Array:
	return G.photos + own() + Story.ODDITIES.keys().filter(func(k: String) -> bool: return k not in G.photos)


static func words(id: String) -> Array:
	if id.begins_with("own"):
		var q := id.split("~")
		var who := q[3].uri_decode() if q.size() > 3 else ""
		if who != "":
			return [who, WHO[absi(id.hash()) % WHO.size()]]
		return ["Nothing weird", PLAIN[absi(id.hash()) % PLAIN.size()]]
	if id in G.photos:
		return ["Oddity %d" % (G.photos.find(id) + 1), Story.ODDITIES.get(id, "")]
	return ["Something odd", rough(id)]


## What they say, with the flash still going.
const SAYS := {
	"Mom": "NORBERT. I don't have my face on.",
	"Wanda": "Make it a big one, sugar. I'll hang it by the pie.",
	"Dot": "Was that a flash? I sell those. They don't usually work.",
	"Sheriff Buckley": "Did you get the badge in, son? Get the badge in.",
	"Mrs. Hendershot": "I've got forty of YOU, Norbert. Alphabetical.",
	"Kiran": "tag me. wait, no. don't.",
	"Brad": "Get my good side, bro. It's all of them.",
	"Gus": "Do the cow. She's prettier.",
	"Ms. Quill": "That's a very loud camera, for a library.",
	"Regular Steve": "I WAS SMILING. WITH ALL OF MY TEETH. AS IS USUAL.",
	"Zib": "Are you going to put it on the forum? Can I be first?",
	"Plorb": "Oh! We don't have those. Is it still in there? Is it SMALL now?",
	"Lonesome Lou": "I've got a face for radio, friend. That's why I'm in it.",
	"Carl": "Quick. Before I have to pretend to eat something.",
	"Tammy": "Is Hank in it? Crop him out. ...No. Leave him.",
	"Hank": "Send one to Tammy. Don't say it's from me.",
	"Santa": "One picture's free. The second one's nine dollars.",
	"Kevin": "Nobody's taken my picture in a very long time.",
	"Ranger Peg": "Just me, is it? Nothing in the lake behind me? Good.",
	"Judge Pike": "Overruled.",
	"Some Kid": "You've got your thumb in it, mister.",
	"Paperboy": "That's thirty five cents.",
	"Doris": "If you lose that, dear, you know where it'll end up.",
	"Reginald": "One moment. The hat first. Now.",
	"Duke": "Get the bowling in.",
}
const WHO := ["They blinked. Or they were TOLD to blink.", "Acting natural. A little too natural.", "They said \"cheese\". Nobody asked them to say cheese.", "I said it was for a school project. I'm thirty four.", "Front view. I'll need the side, the back, and the back again.", "Taken from behind a mailbox. I was the mailbox.", "They waved. That's what you'd do.", "One of these days that'll be worth something. To them, probably.", "Nobody stands like that by accident."]
const PLAIN := ["For comparison.", "Look closely. No, closer. There. Nothing.", "Ordinary. On the surface.", "I'll know why I took it in about fifteen years.", "Mostly thumb. Some of my best work.", "Nothing happened here at 4:15. I can PROVE it.", "It's a picture of a day. I like to keep a few.", "There's a smudge. It's on the lens. ...It's on all of them.", "I'll file it under \"Before\". In case there's an \"After\"."]


static func rough(id: String) -> String:
	if id in ["gnome0", "duckpond", "stevebox", "dinerfridge", "jukebox", "stevetoilet", "momdresser"]:
		return "It's right here in town. Get close and press %s." % Controls.key("photo")
	if id in ["cowstack", "sorry", "cow46"]:
		return "It's on a farm, looking innocent."
	return "It isn't in town. It might not be in the county."


## What the forum makes of each one, once he's posting them. Six people, and one of them's his mother.
const REPLIES := {
	"gnome0": ["They're all facing the same way. ALL of them. Why.", "GasMan_Dale: nice gnomes", "SourceGuy: Source?", "TruthHound_88: The lawn.", "BelieverInSurface: WHICH ONE IS THE LEADER"],
	"duckpond": ["What's missing from this picture?", "FirstGuy: first", "GusT: ducks", "TruthHound_88: Thank you, Gus. THANK you.", "Brad_Debunks: ducks aren't missing bro. they're just somewhere else"],
	"stevebox": ["What kind of person labels their mailbox \"HUMAN\"?", "BelieverInSurface: A NORMAL ONE", "GusT: my cousin labels his. he's got four", "TruthHound_88: Four mailboxes?", "GusT: four cousins"],
	"dinerfridge": ["Count the pies.", "FirstGuy: 39", "SourceGuy: 39. Confirmed.", "GasMan_Dale: 39. dont count them again", "TruthHound_88: You SEEM nervous, Dale."],
	"jukebox": ["Ninety nine buttons. They all play the same song. Who's it a message for?", "MOM_55: I LOVE THAT SONG", "Brad_Debunks: it's just broken dude", "TruthHound_88: That's what a jukebox would WANT you to think."],
	"stevetoilet": ["I found this in a local man's bathroom. Note the fork.", "SourceGuy: How did you get in his bathroom?", "TruthHound_88: That's not the question.", "SourceGuy: It's my question.", "BelieverInSurface: I SEE NOTHING WRONG HERE"],
	"momdresser": ["A bowling glove. Three fingers. Whose HAND is this?", "MOM_55: NORBERT IS THAT MY DRESSER", "TruthHound_88: This account's been compromised.", "MOM_55: PUT THE DRAWER BACK HON"],
	"cowstack": ["Cows. Four high. Explain it with gas.", "GasMan_Dale: light gas", "GusT: that's daisy on top. she's always wanted that", "Brad_Debunks: perspective. they're just far away in an upwards way"],
	"sorry": ["Somebody burned an apology into a field, and then LAMINATED it.", "GusT: it's held up great in the rain", "SourceGuy: Sorry for what?", "GusT: they didn't say. it was nice to get one"],
	"cow46": ["Look at her eyes. She knows.", "GusT: she does the crossword", "FirstGuy: first cow", "GusT: forty sixth", "TruthHound_88: Where are the other forty five, Gus?"],
	"duck": ["Recovered from an examination room. It squeaks in a language I don't know.", "Brad_Debunks: that's a bath toy", "TruthHound_88: It's MEDICAL GRADE, Brad.", "BelieverInSurface: THAT IS A VERY GOOD DUCK. PLEASE GIVE IT BACK"],
	"hab_tv": ["This is footage of a man watching footage of a man. Who's watching HIM?", "FirstGuy: me", "SourceGuy: Also me.", "MOM_55: IS THAT WHAT YOU WORE", "TruthHound_88: I've stopped sleeping."],
	"cow47": ["Cow 47. Last seen in a corridor, going faster than a cow should.", "GusT: GIRL", "GusT: that's my girl", "GusT: is she eating", "TruthHound_88: She's eating the CARPET, Gus.", "GusT: that's my GIRL"],
	"lostfound": ["Every left shoe in town. In one room. In orbit.", "GasMan_Dale: is there a brown one, size 11", "TruthHound_88: I thought it was GAS, Dale.", "GasMan_Dale: gas took my shoe"],
	"gnomepod": ["It's a pod. For a gnome. It says \"SMALL GENERAL\".", "BelieverInSurface: SO THERE IS A LEADER", "Brad_Debunks: cute. where'd you buy it", "TruthHound_88: I didn't buy it. I was held there. For NINE MINUTES."],
	"museumcar": ["According to this plaque, this is a human. It's a station wagon.", "SourceGuy: Source?", "TruthHound_88: The plaque.", "FirstGuy: looks like my uncle", "GusT: good mileage on him"],
	"idol": ["They worship a stapler. I've been to the temple. I've seen the staples.", "Brad_Debunks: ok that one's from an office", "BelieverInSurface: DO NOT SAY THAT ABOUT HIM", "TruthHound_88: See? There's a FEELING about it."],
	"shoestall": ["Left shoes. Half price. If you know, you know.", "GasMan_Dale: brown? size 11?", "TruthHound_88: Forty dollars, Dale. It's a seller's market."],
	"zcat": ["This cat has six legs, and he looked at me like I'D got it wrong.", "MOM_55: OH HE'S LOVELY. IS HE EATING", "BelieverInSurface: HE IS THE BEST CAT. I HAVE HEARD", "Brad_Debunks: two cats", "TruthHound_88: ONE HEAD, BRAD."],
	"ztoys": ["Mint. Boxed. A \"Regional Manager\". I've never wanted anything more.", "BelieverInSurface: IT IS NOT FOR SALE", "TruthHound_88: Who SAID anything about sale?", "BelieverInSurface: NOBODY. I DO NOT KNOW WHOSE IT IS"]}


## His photo threads, newest first. The first three went up together, in the big one.
static func threads() -> Array:
	var l := []
	if G.did("posted"):
		for id: String in G.photos.slice(3):
			if REPLIES.has(id):
				var q: Array = REPLIES[id]
				l.push_front({"title": "[PHOTO] " + String(Story.ODDITIES[id]).trim_suffix("."), "from": "TruthHound_88, %d replies" % (q.size() - 1), "photos": [id], "text": q[0] + "\n\n> " + "\n\n> ".join(q.slice(1))})
	return l


## A white card with the picture on it, turned a little.
static func card(c: CanvasItem, at: Vector2, w: float, id: String, turn := 0.0, back := false) -> void:
	var s := Vector2(w, w * 0.8)
	var b := w * 0.05
	c.draw_set_transform(at, turn)
	c.draw_rect(Rect2(-s / 2 - Vector2(b, b) + Vector2(b, b) * 0.6, s + Vector2(b * 2, b * 4)), Color(0, 0, 0, 0.35))
	c.draw_rect(Rect2(-s / 2 - Vector2(b, b), s + Vector2(b * 2, b * 4)), Color("efe9dc") if not back else Color("3a3d3f"))
	var t := tex(id)
	if t and not back:
		c.draw_texture_rect(t, Rect2(-s / 2, s), false)
	else:
		c.draw_rect(Rect2(-s / 2, s), Color("1d2022"))
	c.draw_set_transform(Vector2.ZERO)


## They dry on a line along the basement wall, over the desk.
static func line(p: Place) -> void:
	var old := p._still.get_node_or_null("photo_line")
	if old:
		old.name = "gone"
		old.queue_free()
	var l := (G.photos + own()).filter(func(id: String) -> bool: return tex(id) != null).slice(0, 20)
	if l.is_empty():
		return
	var n := Node3D.new()
	n.name = "photo_line"
	n.position = Vector3(1.4, 0, 1.11)
	n.set_meta("size", Vector3(8.2, 2.5, 0.05))
	n.set_meta("wall", true)
	p._still.add_child(n)
	var red := StandardMaterial3D.new()
	red.albedo_color = Color("c03028")
	red.roughness = 1.0
	var white: StandardMaterial3D = red.duplicate()
	white.albedo_color = Color("e6dfd0")
	var sag := func(x: float) -> float: return 2.42 - 0.12 * sin(fmod(x, 2.75) / 2.75 * PI)
	for i in 32:
		var a := Vector3(i * 0.2578, sag.call(i * 0.2578), 0)
		var b := Vector3((i + 1) * 0.2578, sag.call((i + 1) * 0.2578), 0)
		var m := MeshInstance3D.new()
		var q := BoxMesh.new()
		q.size = Vector3(a.distance_to(b), 0.02, 0.012)
		m.mesh = q
		m.material_override = red
		m.position = (a + b) / 2
		m.rotation.z = (b - a).angle_to(Vector3.RIGHT) * signf(b.y - a.y)
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		n.add_child(m)
	for i in l.size():
		var x := 0.25 + i * 0.4
		var tilt := sin(i * 5.1) * 0.09
		var y: float = sag.call(x) - 0.19
		for k in 2: # the card, then what's on it
			var m := MeshInstance3D.new()
			var q := QuadMesh.new()
			q.size = Vector2(0.37, 0.35) if k == 0 else Vector2(0.33, 0.264)
			m.mesh = q
			if k == 0: m.material_override = white
			else:
				var pic := StandardMaterial3D.new()
				pic.albedo_texture = tex(l[i])
				pic.roughness = 1.0
				pic.metallic_specular = 0.0
				m.material_override = pic
			m.position = Vector3(x, y + (0.02 if k else 0.0), 0.006 + k * 0.006)
			m.rotation.z = tilt
			m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			n.add_child(m)


## One of them, held up to the light.
class Page extends Mini:
	func auto() -> void:
		end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25:
			return
		if e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			end()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.8))
		var on := 1.0 - pow(1.0 - clampf(t * 4.0, 0.0, 1.0), 3.0)
		Photos.card(self, Vector2(size.x / 2, size.y / 2 - 50.0 + (1.0 - on) * 60.0), 680.0, o.id, -0.015)
		middle(Vector2(size.x / 2, size.y / 2 + 286.0), Photos.words(o.id)[1], 25, Color("2a2420"), Kit.hand)
		middle(Vector2(size.x / 2, size.y / 2 + 350.0), "%s puts it back" % Controls.key("use"), 21, UI.DIM)
