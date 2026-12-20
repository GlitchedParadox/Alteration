extends Node3D

@onready var fade_transition: ColorRect = $fade_transition
@onready var animation_player: AnimationPlayer = fade_transition.get_node("fade")
@onready var fade_timer: Timer = $fade_transition/Fade_Timer
@onready var timer: Timer = $fade_transition/Timer

var change:bool = false

func _ready() -> void:
	animation_player.play("fade_out")
	fade_timer.start()


func _process(_delta: float) -> void:
	change_scenes()
	

func _on_fade_timer_timeout() -> void:
	animation_player.play("fade_in")
	change = true
	timer.start()
	


func change_scenes() -> void:
	if change:
		get_tree().change_scene_to_file("res://menu/main_menu.tscn")
	

func _on_timer_timeout() -> void:
	change_scenes()
