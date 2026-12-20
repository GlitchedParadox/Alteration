extends RayCast3D

@onready var level_2: Node3D = $"../.."
@onready var level_1_plat: Node3D = $"../.."
var scene:String

#sfx
@onready var lazer: AudioStreamPlayer = $"../lazer"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("im alive im real")
	collide_with_areas = true
	collide_with_bodies = true
	#if level_1_plat.level1_playing:
		#scene = level_1_plat.current_scene
	#if level_2.level2_playing:
		#scene = level_1_plat.current_scene
	scene = GlobalClipboard.levels[GlobalClipboard.currentlevel]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if is_colliding():
		var hit:=get_collider()
		if hit:
			print(hit)
			if hit.is_in_group('slyph') or hit.is_in_group('hephaestus') or hit.is_in_group('yuki'):
				playerspotted(hit , delta)
			

func playerspotted(player:Node3D, delta: float) -> void:
	lazer.play()
	GlobalClipboard.restart()
	

	
	
func _get_clip(player : Node3D) -> Node:
	if player.is_in_group("hephaestus"): return HephaestusClipboard
	if player.is_in_group("yuki"): return YukiClipboard
	if player.is_in_group("slyph"): return SlyphClipboard
	return null
