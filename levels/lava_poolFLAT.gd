extends StaticBody3D

@onready var mesh = $LavaMesh
@onready var hazard_area = $HazardArea3D

@onready var ice_patch_size: Vector3 = Vector3(2.8,0.25,2.8)
@onready var is_frozen:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("lava")
	hazard_area.body_entered.connect(onhazardentered)
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func onhazardentered(body:Node3D) -> void:
	if is_frozen:
		return
	if body.is_in_group('hephaestus') or body.is_in_group('yuki') or body.is_in_group('slyph'):
		get_tree().call_deferred('reload_current_scene')
	pass
	
func freeze_lava(hit_pos:Vector3) -> void:
	var ice_platform := StaticBody3D.new()
	var mesh_instance:= MeshInstance3D.new()
	var box_mesh := BoxMesh.new()
	box_mesh.size = ice_patch_size
	var mat:= StandardMaterial3D.new()
	mat.albedo_color = Color(0.273, 0.497, 1.0, 1.0)
	mat.emission_enabled = true
	mat.emission = Color(0.601, 0.659, 1.0, 1.0)
	mat.emission_energy_multiplier = 0.6
	box_mesh.material = mat
	mesh_instance.mesh = box_mesh
	
	var col := CollisionShape3D.new()
	var box_shape := BoxShape3D.new()
	box_shape.size = ice_patch_size
	col.shape = box_shape
	
	ice_platform.add_child(mesh_instance)
	ice_platform.add_child(col)
	get_tree().current_scene.add_child(ice_platform)
	
	ice_platform.global_position = Vector3(hit_pos.x,global_position.y , hit_pos.z)
	
	
	
