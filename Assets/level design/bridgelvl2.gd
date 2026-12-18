extends StaticBody3D


@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func interact(player: Node3D) -> void:
	animation_player.play("bridge down")
	
