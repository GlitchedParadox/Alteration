extends RayCast3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("im alive im real")
	collide_with_areas = true
	collide_with_bodies = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if is_colliding():
		var hit:=get_collider()
		if hit:
			print(hit)
			if hit.is_in_group('slyph') or hit.is_in_group('hephaestus') or hit.is_in_group('yuki'):
				playerspotted(hit , delta)
			

func playerspotted(player:Node3D, delta: float) -> void:
	restart()

	
	
func _get_clip(player : Node3D) -> Node:
	if player.is_in_group("hephaestus"): return HephaestusClipboard
	if player.is_in_group("yuki"): return YukiClipboard
	if player.is_in_group("slyph"): return SlyphClipboard
	return null

func restart() -> void:
	get_tree().change_scene_to_file("res://levels/level_2.tscn")
	pass
