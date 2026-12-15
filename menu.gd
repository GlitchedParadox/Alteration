extends Node3D

@onready var play_menu: VBoxContainer = $play_menu
@onready var hephaestus: CharacterBody3D = $"../Hephaestus"

var mouse_captured: bool = false
var playing_menu: bool = false

func _ready() -> void:
	play_menu.hide()

func show_menu() -> void: 
	if Global.is_playing:
		if playing_menu:
			release_mouse()
			play_menu.show()

			
func release_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	mouse_captured = false


func _on_continue_pressed() -> void:
	print("button pressed")
	playing_menu = false
	play_menu.hide()
	hephaestus.capture_mouse()
	



func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_1.tscn")
	pass # Replace with function body.
