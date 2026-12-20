extends RigidBody3D

@export var forwardspeed: float = 13.5
@export var upwardboost:float = 4.2
@export var heavygravity: float = 1.2

var hasexploded: bool = false

#sfx
@onready var ice_throw: AudioStreamPlayer = $"ice-throw"
@onready var swoosh_throw: AudioStreamPlayer = $"swoosh-throw"

func _ready() -> void:
	
	print("IceCube spawned at: ", get_path())
	$Area3D.body_entered.connect(_onhit)
	$Area3D.area_entered.connect(_onhit)
	#launch foward
	gravity_scale = heavygravity
	get_tree().create_timer(6.0).timeout.connect(explode)
	
func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("yuki"):
		return
	explode()

func launch(cam: Camera3D) -> void:
	swoosh_throw.play()
	linear_velocity = (-cam.global_basis.z * forwardspeed) + (Vector3.UP * upwardboost)
	angular_velocity = Vector3(randf_range(-6.0,6.0),randf_range(-6.0,6.0),randf_range(-6.0,6.0),)

func _onhit(other: Node) -> void:
	if other.is_in_group("yuki") or other == self:
		return
	explode()

func explode() -> void:
	if hasexploded:
		return
	print("iceexploded")
	ice_throw.play()
	# 1. Detach ExplosionVFX into the level so it survives when the fireball deletes itself
	var vfx := $ExplosionVFX
	hasexploded = true
	
	vfx.reparent(get_tree().current_scene)
	vfx.visible = true
	
	
	# 3. Expand & fade out BlastSphere + BlastLight smoothly, then delete vfx
	var sphere: MeshInstance3D = vfx.get_node("BlastSphere")
	var blastVFX:GPUParticles3D = vfx.get_node("BlastVFX")
	var mat: StandardMaterial3D = sphere.material_override

	
	var tween := vfx.create_tween().set_parallel(true)
	tween.tween_property(sphere, "scale", Vector3(3.5, 3.5, 3.5), 0.25).set_ease(Tween.EASE_OUT)
	if mat:
		tween.tween_property(mat, "albedo_color:a", 0.0, 0.25)
	tween.chain().tween_callback(vfx.queue_free)
	
	blastVFX.emitting = true
	
	# 4. Puzzle interactions in blast radius

	var froze_any: bool = false
	
	for area in $Area3D.get_overlapping_areas():
		if area.is_in_group('lava') and area.has_method('freeze_lava'):
			area.freeze_lava(global_position)
			froze_any = true
		var parent = area.get_parent()
		if parent and parent.is_in_group("lava") and parent.has_method("freeze_lava"):
				parent.freeze_lava(global_position)
				froze_any = true
	
	for body in $Area3D.get_overlapping_bodies():
		if body.is_in_group("lava") and body.has_method("freeze_lava"):
			body.freeze_lava(global_position)
			froze_any = true
	
	if not froze_any:
		for lava in get_tree().get_nodes_in_group("lava"):
			if lava.global_position.distance_to(global_position) <= 3.5 and lava.has_method("freeze_lava"):
				lava.freeze_lava(global_position)
			
