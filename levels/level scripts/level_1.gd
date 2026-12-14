extends Node3D

#Characters
@onready var hephaestus: CharacterBody3D = $Hephaestus
@onready var yuki: CharacterBody3D = $yuki

#Cameras
@onready var cam_hephaestus: Camera3D = hephaestus.get_node("Head/cam_Hephaestus")
@onready var cam_yuki: Camera3D = yuki.get_node("Head/cam_yuki")
@onready var cam_transition: Camera3D = $cam_transition

var selected_camera: Camera3D

var TransitionTween: Tween
var TransitionZoomTween: Tween
var TransitionOffsetTween: Tween

func _ready() -> void:
	selected_camera = cam_hephaestus
	#cam_transition.global_transform = selected_camera.global_transform
	#cam_transition.fov = selected_camera.fov
	cam_hephaestus.make_current()
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("changing_pov"):
		if selected_camera == cam_hephaestus:
			_change_camera(cam_yuki)
		else:
			_change_camera(selected_camera)


func _change_camera(from: Camera3D, to:Camera3D, duration: float = 1.0) ->void:
	pass
	
	
	
	
	
	
	
	
	
	
	
