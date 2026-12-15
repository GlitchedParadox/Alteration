extends Node3D

@onready var menu: Node3D = $"."

func _ready() -> void:
	menu.hide()

func _input(event: InputEvent) -> void:
	pass
