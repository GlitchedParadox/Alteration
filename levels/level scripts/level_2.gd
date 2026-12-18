extends Node3D

#Characters
@onready var hephaestus: CharacterBody3D = $Hephaestus
@onready var yuki: CharacterBody3D = $yuki
@onready var slyph: CharacterBody3D = $Slyph

#Hephaestus
@onready var cam_hephaestus: Camera3D = hephaestus.get_node("Head/cam_Hephaestus")
@onready var HephaestusMenu: Sprite3D = hephaestus.get_node("Head/cam_Hephaestus/Menu")
@onready var HephaestusHands: Node3D = hephaestus.get_node("Head/cam_Hephaestus/Fireguy")
#Yuki
@onready var cam_yuki: Camera3D = yuki.get_node("Head/cam_yuki")
@onready var YukiMenu: Sprite3D = yuki.get_node("Head/cam_yuki/Menu")
@onready var YukiHands: Node3D = yuki.get_node("Head/cam_yuki/Yukiblend")
#Slyph
@onready var cam_slyph: Camera3D = slyph.get_node("Head/cam_slyph")
@onready var SlyphMenu: Sprite3D = slyph.get_node("Head/cam_slyph/Menu")
@onready var SlyphHands: Node3D = slyph.get_node("Head/cam_slyph/Slyph")


#Cameras
@onready var cam_transition: Camera3D = $cam_transition
var selected_camera: Camera3D

@onready var music: AudioStreamPlayer = $music
#@onready var menu: Node3D = $"../menu"

var base_pos: Vector3
#@onready var arm_mesh: MeshInstance3D = $cam_transition/arm_hephaestus/Skeleton3D/Cube


var TransitionTween: Tween
var TransitionZoomTween: Tween
var TransitionOffsetTween: Tween


func _ready() -> void:
	$fade_transition/AnimationPlayer.play("fade_out")
	selected_camera = cam_hephaestus
	cam_hephaestus.make_current()
	hephaestus.playing_hephaestus = true
	
	if Global.is_playing:
		music.play()
	
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("changing_pov"):
		if selected_camera == cam_hephaestus:
			
			HephaestusHands.visible = true
			HephaestusMenu.visible = false
			YukiHands.visible = true
			YukiMenu.visible = true
			SlyphHands.visible = true
			SlyphMenu.visible = false
			cam_yuki.make_current()
			hephaestus.playing_hephaestus = false
			yuki.playing_yuki = true
			slyph.playing_slyph = false
			selected_camera = cam_yuki
			
		elif selected_camera == cam_yuki:
			HephaestusHands.visible = true
			HephaestusMenu.visible = false
			YukiHands.visible = true
			YukiMenu.visible = false
			SlyphHands.visible = true
			SlyphMenu.visible = true
			cam_slyph.make_current()
			hephaestus.playing_hephaestus = false
			yuki.playing_yuki = false
			slyph.playing_slyph = true
			selected_camera = cam_slyph
			
			
		elif selected_camera == cam_slyph:
			HephaestusHands.visible = true
			HephaestusMenu.visible = true
			YukiHands.visible = true
			YukiMenu.visible = false
			SlyphHands.visible = true
			SlyphMenu.visible = false
			cam_hephaestus.make_current()
			hephaestus.playing_hephaestus = true
			yuki.playing_yuki = false
			slyph.playing_slyph = false
			selected_camera = cam_hephaestus


func _on_hazard_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "yuki":
		restart()


func restart() -> void:
	get_tree().change_scene_to_file("res://levels/level_2.tscn")
	pass # Replace with function body.
