extends Node

#refrences to parent Yuki node
@onready var player:CharacterBody3D = get_parent()
@onready var camera: Camera3D = $"../Head/cam_slyph"
@onready var animator: AnimationPlayer = $"../Head/cam_slyph/Slyph/AnimationPlayer"

@export var dashspeed : float = 65.0
@export var dashbursttime:float = 0.16

var dashTimer: float= 0.0
var dashdir: Vector3 = Vector3.ZERO

#sfx
@onready var dash: AudioStreamPlayer = $Dash

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	animator.play("rest")
	pass 

func _physics_process(delta: float) -> void:
	if not player.playing_slyph:
		SlyphClipboard.HasProcdash = false
		return
	
	if Input.is_action_just_pressed("Ability1") and not SlyphClipboard.HasProcdash:
		if SlyphClipboard.Dash_cd <= 0.0 and SlyphClipboard.energy >= 30.0:
			SlyphClipboard.energy -= 30.0
			SlyphClipboard.Dash_cd = SlyphClipboard.DashMAXCD
			SlyphClipboard.HasProcdash = true
			dashTimer = dashbursttime
			animator.play("DashAnim")
			dash.play()
			
			var foward:= -camera.global_basis.z
			foward.y = 0.0
			dashdir = foward.normalized()
			
	if dashTimer > 0.0:
		dashTimer -= delta
		player.velocity.x = dashdir.x * dashspeed
		player.velocity.z = dashdir.z * dashspeed
		player.velocity.y = 0
		camera.fov = lerp(camera.fov, 84.0,18.0 * delta)
		if dashTimer <= 0.0:
			SlyphClipboard.HasProcdash = false
			animator.play("rest")
	else:
		camera.fov = lerp(camera.fov, 75.0,12.0 * delta)
