extends Node3D

@onready var fire_wall_camera: StaticBody3D = $FireWallCamera
var ray = fire_wall_camera.get_node("CameraRay")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func laser() -> void:
	pass
