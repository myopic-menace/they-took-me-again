extends SceneTree
## Checks that every spot and every thing in every place can be walked to. godot --headless --path game -s res://tests/reach.gd
var failed := false
func _init(): go.call_deferred()


## Walks to a thing along the way there, as wide as he is. Says where he got stuck, if he did.
func on_foot(p, from: Vector3, id: String) -> String:
	var t = p.things[id]
	var me: Vector3 = p.nearest_free(from)
	var far := 0.0
	var next := 0
	var l = p.path(me, t.at)
	if l.size() < 2 or l[-1].distance_to(Vector3(t.at.x, 0, t.at.z)) > t.reach + 0.4: return ""
	for i in range(1, l.size()): far += l[i - 1].distance_to(l[i])
	for i in int(far * 1.5 / 0.15) + 40:
		if Vector2(me.x - t.at.x, me.z - t.at.z).length() < t.reach + 0.4: return ""
		while next < l.size() - 1 and me.distance_to(l[next]) < 0.2: next += 1
		var to: Vector3 = l[next]
		var was := me
		me = p.slide(me, (to - me).limit_length(0.15))
		if me.distance_to(was) < 0.03: me = p.slide(me, (p.nearest_free(me) - me).limit_length(0.15)) # caught on the side of a door
	return "%s, stuck at %.1f, %.1f" % [id, me.x, me.z]


func go():
	await process_frame
	var named := RegEx.create_from_string("Sound\\.play\\(\"(\\w+)\"\\s*[,)]")
	var beat := RegEx.create_from_string("\\[null, \"(\\w+)\"\\]")
	for dir in ["res://", "res://extras/"]: # a sound that isn't there makes no noise about it
		for f in DirAccess.get_files_at(dir):
			if f.ends_with(".gd"):
				for m in named.search_all(FileAccess.get_file_as_string(dir + f)):
					if not ResourceLoader.exists("res://sounds/%s.ogg" % m.get_string(1)): print(f, " plays a sound that isn't there: ", m.get_string(1)); failed = true
				for m in beat.search_all(FileAccess.get_file_as_string(dir + f)): # nor is one in the middle of what they're saying
					if not ResourceLoader.exists("res://sounds/%s.ogg" % m.get_string(1)): print(f, " has a sound that isn't there: ", m.get_string(1)); failed = true
	var asked := RegEx.create_from_string("(table|lists)\\(\"([A-Z_]+)\"")
	var kinds := {} # a name that's collected from every file in extras: is it a table in there, or a list?
	for dir in ["res://", "res://extras/"]:
		for f in DirAccess.get_files_at(dir):
			if f.ends_with(".gd"):
				for m in asked.search_all(FileAccess.get_file_as_string(dir + f)): kinds[m.get_string(2)] = TYPE_DICTIONARY if m.get_string(1) == "table" else TYPE_ARRAY
	for f in DirAccess.get_files_at("res://extras"): # one that isn't stops all the others from being heard
		if not f.ends_with(".gd"): continue
		var has = load("res://extras/" + f).get_script_constant_map()
		for k in kinds: if has.has(k) and typeof(has[k]) != kinds[k]: print(f, " uses the name ", k, " for something else"); failed = true
	print("NAMES ", kinds.keys())
	var P=load("res://places.gd")
	for n in ["ship","basement","pudding","farm","home","zib","audit","east","bunker","moon","mall","hill","con","lake","fair","office","lanes89","up_town","dream","school","under","noel","noelbase","noelroof","plant","lint","noir","sim","airport","quest","museum","ohioland","court"] + load("res://extras.gd").table("PLACES").keys():
		var p=P.make(n); root.add_child(p)
		if p.tune != "" and not ResourceLoader.exists("res://music/%s.ogg" % p.tune): print(n, " has no music: ", p.tune); failed = true
		for dd in p.doors: dd.lock=""
		for id in load("res://prints.gd").LIST: # pinned to a wall, and not across a door or a window
			var l = load("res://prints.gd").LIST[id]
			if l[1] == n and p.edges.get(Vector3i(l[3], l[4], 0 if l[2] == "n" else 1), {}).get("kind", "") not in ["wall", "board"]: print(id, " isn't on a wall"); failed = true
		for q in load("res://stakeout.gd").LIST: # his lawn chairs, all of them
			if q.place == n: p.put("lawnchair", q.chair[0], q.chair[1], q.chair[2], {}, {"id": "so_" + q.id, "free": true, "reach": 1.3})
		load("res://notices.gd").furnish(p)
		p._mark_paths()
		var start = p.spots.values()[0]
		# reachability
		var seen={}; var q=[p.cell(p.nearest_free(start))]
		if n == "dream": # islands: he's put down on each
			for s in p.spots: q.append(p.cell(p.nearest_free(p.spots[s])))
		if n == "plant": q.append(p.cell(p.nearest_free(p.spots.bank))) # the boat takes him over
		if n == "sim": # through the wall
			for s in p.spots: q.append(p.cell(p.nearest_free(p.spots[s])))
		if n == "ohioland": # they let him in
			for i in 2: p.remove("oh_rope%d" % i)
		if n == "court": # to look at, not to use
			for k in ["jd_cup", "jd_cat1", "jd_cat2"]: p.things.erase(k)
		if n == "museum": p.remove("fj_safe") # he opens it
		if n == "lint": # the gate opens, and then the cat's in the way
			p.remove("lt_gate")
			q.append(p.cell(p.nearest_free(p.spots.bed)))
		for c in q: seen[c]=1
		while q.size():
			var c=q.pop_back()
			for d in [Vector2i(1,0),Vector2i(-1,0),Vector2i(0,1),Vector2i(0,-1)]:
				var e=c+d
				if p.grid.is_in_boundsv(e) and not p.grid.is_point_solid(e) and not seen.has(e): seen[e]=1; q.append(e)
		var bad=[]
		for s in p.spots:
			if not seen.has(p.cell(p.nearest_free(p.spots[s]))): bad.append("spot "+s)
		var stuckc=0
		for c in seen:
			if p.hits(Vector3(c.x*.5+.25,0,c.y*.5+.25),0.24): stuckc+=1
		for id in p.things:
			var t=p.things[id]; var ok=false
			var r := int(ceilf((t.reach + 0.35) * 2)) + 1
			var mid := Vector2i(floori(t.at.x * 2), floori(t.at.z * 2))
			for i in (2 * r + 1) * (2 * r + 1): # the bits of floor round it
				var c := mid + Vector2i(i % (2 * r + 1) - r, i / (2 * r + 1) - r)
				if seen.has(c) and Vector2(c.x*.5+.25-t.at.x,c.y*.5+.25-t.at.z).length()<t.reach+0.35: 
					var a=Vector3(c.x*.5+.25,0,c.y*.5+.25)
					if t.has("door") or p.clear(a,t.at+(a-t.at).limit_length(t.get("near",.1))): ok=true;break
			if not ok:
				if id.begins_with("x_"): t.shut = true
				else: bad.append(id)
		for pen in p.pens: # and nobody's put down where they can't get out
			for j in range(int(pen["in"].position.y * 2), int(pen["in"].end.y * 2)):
				for i in range(int(pen["in"].position.x * 2), int(pen["in"].end.x * 2)):
					if pen.shut and not seen.has(p.cell(p.nearest_free(Vector3(i * .5 + .25, 0, j * .5 + .25)))): bad.append("shut in at %d, %d" % [i, j])
		bad.append_array(load("res://extras/closed.gd").wrong(p))
		var once := {} # two files each building the same place puts two of everything in it
		for r in p.rooms:
			if once.has([r.house, r.rect]): bad.append("two of the room " + r.name)
			once[[r.house, r.rect]] = true
		for k in p._still.get_children(): # bars and fences stop him
			if k.has_meta("kind") and k.get_meta("kind") in p.BARS and not p.hits(k.position, 0.1): bad.append("walks through " + k.get_meta("kind"))
		for h in load("res://loot.gd").HATS:
			if h[3].get_slice(":", 0) == n:
				var at = load("res://loot.gd").where(p, h)
				if at == "" or not p.things.has(at) or p.things[at].get("shut", false): bad.append("hat " + h[0] + " " + at)
				else: print("  ", h[0], " is in ", at)
		if n not in ["dream", "plant", "sim", "lint"]: # those are in pieces
			var ids = p.things.keys().filter(func(k): return not k.begins_with("x_") and k not in bad)
			for i in range(0, ids.size(), maxi(1, ids.size() / 4)):
				var lost := on_foot(p, start, ids[i])
				if lost != "": bad.append("on foot: " + lost)
		print(n, ": ", seen.size(), " cells, ", stuckc, " tight, cannot reach ", bad)
		if bad.size() + stuckc > 0:
			failed = true
	print("REACH FAILED" if failed else "REACH PASSED")
	quit(1 if failed else 0)
