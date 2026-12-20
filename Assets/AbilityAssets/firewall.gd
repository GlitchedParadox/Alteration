extends Area3D

@onready var mainfirewallmesh:MeshInstance3D = $FireWallMESH
@onready var main_col:MeshInstance3D = $FireWallMESH

@export var speed: float = 8.5
@export var turn_speed: float = 9.0
@export var clonetime: float = 1
@export var straight_time: float = 0.15 # Flies dead-straight for 0.15s on spawn
@export var tap_lifetime: float = 1.5 # How long a quick-tap straight fireball flies before exploding
@export var fade_duration: float = 0.6
@export var linger_time: float = 5

var spawned_clones: Array[Area3D] = []

var controller_cam: Camera3D
var is_guided: bool = true
var age: float = 0.0
var distance_travelled: float = 0.0
var is_decaying: bool = false

@onready var firewall: AudioStreamPlayer = $firewall

func _ready() -> void:
	firewall.play()
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _physics_process(delta: float) -> void:
	if is_decaying:
		return
	
	global_position.y = HephaestusClipboard.PlrYvalue
	age += delta
	var step = speed * delta
	distance_travelled += step
	# Only start steering AFTER the initial straight-line launch window
	if is_guided and age >= straight_time and is_instance_valid(controller_cam):
		var target_dir := -controller_cam.global_basis.z
		target_dir.y = 0
		var current_dir := -global_basis.z
		current_dir.y = 0
		global_position.y = HephaestusClipboard.PlrYvalue
		if target_dir.length_squared() > 0.001 and current_dir.length_squared() > 0.001:
			current_dir = target_dir.normalized()
			current_dir = current_dir.normalized()
			var new_dir := current_dir.lerp(target_dir,turn_speed * delta).normalized()
			look_at(global_position+new_dir,Vector3.UP)
	# If the player quick-tapped LMB (unguided), fly straight until tap_lifetime expires
	if distance_travelled >= 0.35:
		var clone = duplicate()
		clone.set_script("res://Assets/AbilityAssets/firewallclone.gd")
		get_tree().current_scene.add_child(clone)
		spawned_clones.append(clone)
		clone.global_transform = global_transform
		distance_travelled = 0
	if not is_guided and age >= tap_lifetime:
		decay()
		return
	
	global_position += -global_basis.z * speed * delta

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("hephaestus"):
		return
	decay()

func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("fire_switch") and area.has_method("activate"):
		area.activate()
		decay()

func decay() -> void:
	if is_decaying:
		return
	is_decaying = true
	
	for clone in spawned_clones:
		if is_instance_valid(clone):
			start_decay(clone)
	start_decay(self)
	
func start_decay(segment:Area3D) -> void:
	var mesh: MeshInstance3D = segment.get_node("FireWallMESH")
	var colshape: CollisionShape3D = segment.get_node("CollisionShape3D")
	
	var mat := mesh.get_active_material(0).duplicate() as StandardMaterial3D
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mesh.material_override = mat
	
	var tween := segment.create_tween()
	tween.tween_interval(linger_time)
	
	tween.tween_property(mat , "albedo_color:a" , 0.5 , fade_duration * 0.5)
	tween.tween_callback(func(): colshape.disabled = true)
	tween.tween_property(mat, "albedo_color:a" , 0.0 ,fade_duration * 0.5)
	tween.tween_callback(segment.queue_free)
