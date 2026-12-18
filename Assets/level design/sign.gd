extends Node3D

@onready var status_label: Label3D = $StatusLabel

@export var default_text: String = "Ready!"

func _ready() -> void:
	status_label.text = default_text

func set_score(score: int) -> void:
	status_label.text = "Score: %d" % score
