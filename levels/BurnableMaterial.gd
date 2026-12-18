extends StaticBody3D

@export var required_item: String = "red_key"
@export var next_scene_path: String = "" 

func interact(player:Node3D)->void:
	var clip = _get_clip(player)
	if clip.inventory[required_item] <= 0:
		clip.inventory.erase(required_item)
	if next_scene_path != "":
		get_tree().change_scene_To_file(next_scene_path)
	else:
		var tween:= create_tween()
		tween.tween_property(self, "global_position:y:",global_position.y - 3.5,0.4)
		tween.tween_callback(queue_free)
func _get_clip(player:Node3D) -> Node:
	if player.is_in_group("hephaestus"):return HephaestusClipboard
	if player.is_in_group("yuki"): return YukiClipboard
	if player.is_in_group("slyph"): return SlyphClipboard
	return null
