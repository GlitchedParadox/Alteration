extends Node

#refrences to parent Yuki node
@onready var player:CharacterBody3D = get_parent()
@onready var camera: Camera3D = $"../Head/cam_yuki"
@onready var animator: AnimationPlayer = $"../Head/cam_yuki/Yukiblend/AnimationPlayer"

#HandFireball(fake for visuals)

#sfx
@onready var skating: AudioStreamPlayer = $skating

var active_ic: Area3D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animator.play("rest")
	pass 



func _process(delta: float) -> void:
	if not player.playing_yuki:
		return
	
	# 1. Prime FireSnap (requires off cooldown & at least 15 energy)
	if Input.is_action_just_pressed("Ability2") and not YukiClipboard.is_holding_iceskating and not YukiClipboard.is_holding_icethrow :
		if YukiClipboard.IceSkating_cd <= 0.0 and YukiClipboard.energy >= 35.0:
			YukiClipboard.isactivelyusingiceskating = true
			animator.play("IceHold", 0.2)
			skating.play()
	
	if YukiClipboard.isactivelyusingiceskating:
		if Input.is_action_pressed("Ability2") and YukiClipboard.energy > 0.0:
			camera.fov = lerp(camera.fov,60.0,10.0 * delta)
		else:
			stopiceskating()
			skating.stop()
	else:
		camera.fov = lerp(camera.fov,75.0,10.0 * delta)

func stopiceskating() -> void:
	YukiClipboard.isactivelyusingiceskating = false
	YukiClipboard.IceSkating_cd = 5
	animator.play("rest")
