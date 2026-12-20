extends Node

#refrences to parent Yuki node
@onready var player:CharacterBody3D = get_parent()
@onready var camera: Camera3D = $"../Head/cam_slyph"
@onready var animator: AnimationPlayer = $"../Head/cam_slyph/Slyph/AnimationPlayer"

@export var updraftforce : float = 10
@export var updraftbursttime:float = 0.16

var updrafttimer: float= 0.0

#sfx
@onready var updraft: AudioStreamPlayer = $updraft

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	animator.play("rest")
	pass 

func _physics_process(delta: float) -> void:
	if not player.playing_slyph:
		SlyphClipboard.HasProcUpdraft = false
		return
	
	if Input.is_action_just_pressed("Ability2") and not SlyphClipboard.HasProcdash:
		if SlyphClipboard.Updraft_cd <= 0.0 and SlyphClipboard.energy >= 20.0:
			SlyphClipboard.energy -= 20.0
			SlyphClipboard.Updraft_cd = 13
			SlyphClipboard.HasProcUpdraft = true
			player.velocity.y = updraftforce
			updrafttimer = updraftbursttime
			animator.play("UpdraftAnim")
			updraft.play()
			
			get_tree().create_timer(0.25).timeout.connect(func():
				if is_instance_valid(self):
					SlyphClipboard.HasProcUpdraft = false
					if not SlyphClipboard.HasProcUpdraft:
						animator.play("rest")
			)

	if SlyphClipboard.HasProcUpdraft:
		camera.fov = lerp(camera.fov, 81.0 , 14 * delta)
	else:
		camera.fov = lerp(camera.fov, 75.0 , 10 * delta)
