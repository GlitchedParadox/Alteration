extends StaticBody3D

@onready var timer: Timer = $"../Timer"
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func interact(player: Node3D) -> void:
	animation_player.play("door open")
	timer.start(1.0)


func _on_timer_timeout() -> void:
	animation_player.play("door close")
	timer.stop()
