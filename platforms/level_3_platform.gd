extends Node3D

@onready var fire_wall_camera: StaticBody3D = $FireWallCamera
@onready var camera_ray: RayCast3D = $CameraRay

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func laser() -> void:
	camera_ray.playerspotted()
	pass


func _on_timer_timeout() -> void:
	
	pass # Replace with function body.
