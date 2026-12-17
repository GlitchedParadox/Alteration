extends Area3D

@onready var player:CharacterBody3D = get_tree().get_first_node_in_group("Hephaestus")

@export var speed: float = 8.5
@export var turn_speed: float = 9.0
@export var clonetime: float = 1
@export var straight_time: float = 0.15 # Flies dead-straight for 0.15s on spawn
@export var tap_lifetime: float = 1.5 # How long a quick-tap straight fireball flies before exploding

var controller_cam: Camera3D
var is_guided: bool = true
var age: float = 0.0
var distance_travelled: float = 0.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _physics_process(delta: float) -> void:
	age += delta
	var step = speed * delta
	distance_travelled += step
	if is_instance_valid(player):
		var hephaestsus_y:float = player.global_position.y
		global_position.y = hephaestsus_y
	# Only start steering AFTER the initial straight-line launch window
	if is_guided and age >= straight_time and is_instance_valid(controller_cam):
		if is_instance_valid(player):
			var hephaestsus_y:float = player.global_position.y
		var target_dir := -controller_cam.global_basis.z
		target_dir.y = 0.0
		var current_dir := -global_basis.z
		current_dir.y = 0.0
		if target_dir.length_squared() > 0.001 and current_dir.length_squared() > 0.001:
			current_dir = target_dir.normalized()
			current_dir = current_dir.normalized()
			var new_dir := current_dir.lerp(target_dir,turn_speed * delta).normalized()
			look_at(global_position+new_dir,Vector3.UP)
	# If the player quick-tapped LMB (unguided), fly straight until tap_lifetime expires
	if distance_travelled >= 0.35:
		print('spawnclone')	
		var clone = duplicate()
		clone.set_script(null)
		get_tree().current_scene.add_child(clone)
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
	
	queue_free()
