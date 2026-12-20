extends Node3D

@onready var hephaestus: CharacterBody3D = $Hephaestus

var button_type = null
var is_playing: bool = false

@onready var level_1: Node3D = $"../Level 1"
@onready var animation_player: AnimationPlayer = $AnimationPlayer



func _on_play_pressed() -> void:
	button_type = "play"
	Global.is_playing = true
	$fade_transition.show()
	$fade_transition/Fade_Timer.start()
	#hephaestus.playing_hephaestus = false

	

func _on_options_pressed() -> void:
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_fade_timer_timeout() -> void:
	if button_type == "play":
		#get_tree().change_scene_to_file("res://levels/level_3.tscn")
		#get_tree().change_scene_to_file("res://levels/level_2.tscn")
		get_tree().change_scene_to_file("res://levels/level_1.tscn")
		#get_tree().change_scene_to_file("res://levels/test_level.tscn") #--disable later

	pass # Replace with function body.


func _on_play_mouse_entered() -> void:
	animation_player.play("play_hovered")
	pass # Replace with function body.


func _on_play_mouse_exited() -> void:
	animation_player.play("play_not_hovered")
	pass # Replace with function body.


func _on_quit_mouse_entered() -> void:
	animation_player.play("exit_hovered")
	pass # Replace with function body.


func _on_quit_mouse_exited() -> void:
	animation_player.play("exit_not_hovered")
	pass # Replace with function body.
