extends StaticBody3D

### AAAAAACCCCCCCCCCCIIIIIIIIIDDDDDDDDDDDDDDDDD
@onready var mesh = $LavaMesh
@onready var hazard_area = $HazardArea3D
@onready var col = $CollisionShape3D

@onready var ice_patch_size: Vector3 = Vector3(2.8,0.25,2.8)
@onready var is_frozen:bool = false
var is_hephaestus_standing: bool = false

@onready var freeze_duration:float = 7
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	col.disabled = false
	add_to_group("lava")
	hazard_area.body_entered.connect(onhazardentered)
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func onhazardentered(body:Node3D) -> void:
	print("DETECTED: ", body.name)
	print("triggered hazard")
	
	if body.is_in_group("hephaestus"):
		is_hephaestus_standing = true
		return
	if is_frozen == true:
		return
	else:
		print("not frozen")
		print(body)
		#body.is_in_group('hephaestus') or
		if  body.is_in_group('yuki') or body.is_in_group('slyph'):
			print("touching!")
			get_tree().call_deferred('reload_current_scene')
		pass



func freeze_lava(hit_pos:Vector3) -> void:
	if is_frozen:
		return
	is_frozen = true
	col.disabled = false
	#
#func hephaestus_standing() -> void:
	#if is_hephaestus_standing:
		#col.disabled = false

	
	#New Colors(Icey)
	var mat:= StandardMaterial3D.new()
	mat.albedo_color = Color(0.273, 0.497, 1.0, 1.0)
	mat.emission_enabled = true
	mat.emission = Color(0.601, 0.659, 1.0, 1.0)
	mat.emission_energy_multiplier = 0.6
	mesh.material_override = mat
	
	#Original COlors
	var origin_mat = mesh.get_active_material(0) as StandardMaterial3D
	var target_albedo: Color = origin_mat.albedo_color
	var target_emission:Color = origin_mat.emission
	
	
	var tween := create_tween()
		
	tween.tween_interval(max(0.5, freeze_duration - 1.2))
	
	tween.tween_property(mat, "albedo_color", target_albedo, 1.2)
	tween.parallel().tween_property(mat,"emission",target_emission,1.2)
	
	tween.tween_callback(func():
		is_frozen = false
		mesh.material_override = null
		col.disabled = true
		for body in hazard_area.get_overlapping_bodies():
			onhazardentered(body) 
	)
			


func _on_hazard_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Hephaestus":
		is_hephaestus_standing = true
	pass # Replace with function body.
	
func restart() -> void:
		get_tree().change_scene_to_file("res://levels/level_1.tscn")
