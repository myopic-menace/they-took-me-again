class_name Verity
extends RefCounted
## What chapters seven to nine share: the crew, and ways to talk. (extras/tv.gd, cover.gd, live.gd)

const REX := "Rex Verity"
const PAM := "Pam"
const MIKE := "Boom Mike"

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


## Dad's only back if he's closed the case that brings him. These chapters don't need it, so he may be there or he may not.
static func dad_home() -> bool: return int(G.cases.get("solder", 0)) < 0


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


## One question, and what he says for each answer. Which one it was is kept.
func pick(key: String, options: Array) -> int:
	g.lock()
	var i := await g.ask(options)
	g.loose()
	G.choices[key] = i
	return i


func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


## The three of them, wherever they've got to.
func crew(at: Array, face_: Vector3) -> void:
	for i in 3:
		var p := _put([REX, PAM, MIKE][i], at[i].x, at[i].z, 0, ["stand", "arms", "hold"][i])
		var d := face_ - p.position
		p.turn(atan2(d.x, d.z), true)
