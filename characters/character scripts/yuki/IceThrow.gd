extends Node

#IceCube Scene
const IceCube = preload("res://Assets/AbilityAssets/icecube.tscn")

#refrences to parent Yuki node
@onready var player:CharacterBody3D = get_parent()
@onready var camera: Camera3D = $"../Head/cam_yuki"
@onready var animator: AnimationPlayer = $"../Head/cam_yuki/Yukiblend/AnimationPlayer"

#HandFireball(fake for visuals)
@onready var FakeIceCube:Node3D = $"../Head/cam_yuki/Yukiblend/Armature/Skeleton3D/BoneAttachment3D/Cube"

var active_ic: Area3D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animator.play("rest")
	FakeIceCube.visible = false
	pass 


func _process(_delta: float) -> void:
	if not player.playing_yuki:
		return
	
	# 1. Prime FireSnap (requires off cooldown & at least 15 energy)
	if Input.is_action_just_pressed("Ability1") and not YukiClipboard.is_holding_iceskating and not YukiClipboard.is_holding_icethrow :
		if YukiClipboard.IceThrow_cd <= 0.0 and YukiClipboard.energy >= 15.0:
			YukiClipboard.is_holding_icethrow = true
			FakeIceCube.visible = true
			animator.play("IceHold", 0.2)
	
	# 2. Press & HOLD LeftClick to launch and steer
	if YukiClipboard.is_holding_icethrow and Input.is_action_just_pressed("LeftClick"):
		YukiClipboard.is_holding_icethrow = false
		
		#animator.play("FireSnapLMB", 0.1)
		animator.play("IceThrow", 0.25)
		await get_tree().create_timer(1.25).timeout
		spawniceprojectile()
		FakeIceCube.visible = false
		await get_tree().create_timer(0.15).timeout
		animator.play("rest")
		YukiClipboard.IceThrow_cd = 7
		
	
		


func _onanimation_finished(anim_name: StringName) -> void:
	if anim_name == "FireSnapLMB":		animator.play("RestAction", 0.25)

func spawniceprojectile() ->void:
	var fb = IceCube.instantiate()
	get_tree().current_scene.add_child(fb)
	fb.global_transform = camera.global_transform
	fb.global_position += -camera.global_basis.z * 0.8 + camera.global_basis.x * 0.25
	fb.controller_cam = camera
	active_ic = fb
