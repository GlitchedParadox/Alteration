extends StaticBody3D

@onready var timer: Timer = $"../Timer"
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var level_1_plat: Node3D = $".."
@onready var level_2: Node3D = $".."

# Called when the node enters the scene tree for the first time.
func interact(player: Node3D) -> void:
	if level_1_plat.level1_playing:
		animation_player.play("gate down")
	if level_2.level2_playing:
		animation_player.play("door open")
		timer.start(1.0)


func _on_timer_timeout() -> void:
	if level_2.level2_playing:
		animation_player.play("door close")
		timer.stop()
