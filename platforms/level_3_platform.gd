extends Node3D

@onready var fire_wall_camera: StaticBody3D = $FireWallCamera
@onready var camera_ray: RayCast3D = $CameraRay
var current_scene = "res://levels/level_2.tscn"
var level2_playing = true
var level1_playing = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_scene = "res://levels/level_2.tscn"
	level2_playing = true
	level1_playing = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func laser() -> void:
	camera_ray.playerspotted
	pass


func _on_timer_timeout() -> void:
	
	pass # Replace with function body.
