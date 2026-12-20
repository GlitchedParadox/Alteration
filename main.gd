extends Node3D

@onready var opening_creds: Node3D = $opening_creds
@onready var fade_transition_2: ColorRect = $fade_transition2
@onready var animation_player: AnimationPlayer = fade_transition_2.get_node("fade")


func _ready() -> void:
	animation_player.play("fade_out")
	get_tree().change_scene_to_file("res://opening_creds.tscn")
