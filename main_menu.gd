extends Node3D

var button_type = null
var is_playing: bool = false

@onready var level_1: Node3D = $"../Level 1"




func _on_play_pressed() -> void:
	button_type = "play"
	Global.is_playing = true
	$fade_transition.show()
	$fade_transition/Fade_Timer.start()
	$fade_transition/AnimationPlayer.play("fade_in")

	

func _on_options_pressed() -> void:
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_fade_timer_timeout() -> void:
	if button_type == "play":
		get_tree().change_scene_to_file("res://levels/level_1.tscn")

	pass # Replace with function body.
