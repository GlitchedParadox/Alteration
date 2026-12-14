extends Node3D

#Characters
@onready var hephaestus: CharacterBody3D = $Hephaestus
@onready var yuki: CharacterBody3D = $yuki

#Cameras
@onready var cam_hephaestus: Camera3D = hephaestus.get_node("Head/cam_Hephaestus")
@onready var cam_yuki: Camera3D = yuki.get_node("Head/cam_yuki")
@onready var cam_transition: Camera3D = $cam_transition

var selected_camera: Camera3D
<<<<<<< HEAD
=======
var base_pos: Vector3

@onready var arm_mesh: MeshInstance3D = $cam_transition/arm_hephaestus/Skeleton3D/Cube
>>>>>>> 61a6e586c8424bc57a56c9a2f99567c54c9505c1

var TransitionTween: Tween
var TransitionZoomTween: Tween
var TransitionOffsetTween: Tween

func _ready() -> void:
	selected_camera = cam_hephaestus
	cam_hephaestus.make_current()
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("changing_pov"):
		if selected_camera == cam_hephaestus:
			cam_yuki.make_current()
			hephaestus.playing_hephaestus = false
			yuki.playing_yuki = true
			selected_camera = cam_yuki
			
		elif selected_camera == cam_yuki:
			cam_hephaestus.make_current()
			hephaestus.playing_hephaestus = true
			yuki.playing_yuki = false
			selected_camera = cam_hephaestus



	
	
	
	
	
	
	
	
	
	
	
