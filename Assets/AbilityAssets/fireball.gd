extends Area3D

@export var speed: float = 8.5
@export var turn_speed: float = 9.0
@export var straight_time: float = 0.15 # Flies dead-straight for 0.15s on spawn
@export var tap_lifetime: float = 1.5 # How long a quick-tap straight fireball flies before exploding

var controller_cam: Camera3D
var is_guided: bool = true
var age: float = 0.0

#sfx
@onready var fireball: AudioStreamPlayer = $fireball
@onready var burn: AudioStreamPlayer = $burn

func _ready() -> void:
	fireball.play()
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _physics_process(delta: float) -> void:
	age += delta
	
	# Only start steering AFTER the initial straight-line launch window
	if is_guided and age >= straight_time and is_instance_valid(controller_cam):
		var target_dir := -controller_cam.global_basis.z
		var current_dir := -global_basis.z
		var new_dir := current_dir.lerp(target_dir, turn_speed * delta).normalized()
		look_at(global_position + new_dir, Vector3.UP)
	
	# If the player quick-tapped LMB (unguided), fly straight until tap_lifetime expires
	if not is_guided and age >= tap_lifetime:
		explode()
		
		return
	
	global_position += -global_basis.z * speed * delta

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("hephaestus"):
		return
	explode()
	

func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("fire_switch") and area.has_method("activate"):
		area.activate()
		explode()
		

func explode() -> void:
	
	# 1. Detach ExplosionVFX into the level so it survives when the fireball deletes itself
	var vfx := $ExplosionVFX
	vfx.reparent(get_tree().current_scene)
	vfx.visible = true
	burn.play()
	
	
	
	# 3. Expand & fade out BlastSphere + BlastLight smoothly, then delete vfx
	var sphere: MeshInstance3D = vfx.get_node("BlastSphere")
	var mat: StandardMaterial3D = sphere.material_override
	var light: OmniLight3D = vfx.get_node("BlastLight")
	
	var tween := vfx.create_tween().set_parallel(true)
	tween.tween_property(sphere, "scale", Vector3(3.5, 3.5, 3.5), 0.25).set_ease(Tween.EASE_OUT)
	if mat:
		tween.tween_property(mat, "albedo_color:a", 0.0, 0.25)
	tween.tween_property(light, "light_energy", 0.0, 0.25)
	tween.chain().tween_callback(vfx.queue_free)
	
	# 4. Puzzle interactions in blast radius
	for node in get_tree().get_nodes_in_group("meltable"):
		if node.global_position.distance_to(global_position) <= 2.5:
			node.queue_free()
			
	
	for key in get_tree().get_nodes_in_group("hanging_key"):
		if key.global_position.distance_to(global_position) <= 2.5 and key.has_method("knock_down"):
			key.knock_down()
	
	queue_free()
