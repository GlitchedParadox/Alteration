extends Node

#Firewall Scene
const FirewallScene = preload("res://Assets/AbilityAssets/fireball.tscn")

#refrences to parent Hephaestus node
@onready var player:CharacterBody3D = get_parent()
@onready var camera: Camera3D = $"../Head/cam_Hephaestus"
@onready var animator: AnimationPlayer = $"../Head/cam_Hephaestus/Fireguy/AnimationPlayer"

#HandFireball(fake for visuals)
@onready var Fakefireball:Node3D = $"../Head/cam_Hephaestus/Fireguy/Armature/Skeleton3D/BoneAttachment3D/HandFireball"

var active_fireball: Area3D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animator.play("RestAction")
	Fakefireball.visible = false
	pass 


func _process(_delta: float) -> void:
	if not player.playing_hephaestus:
		return
	
	# 1. Prime FireSnap (requires off cooldown & at least 15 energy)
	if Input.is_action_just_pressed("Ability2") and not HephaestusClipboard.is_holding_fireball and active_fireball == null:
		if HephaestusClipboard.fireball_cd <= 0.0 and HephaestusClipboard.energy >= 15.0:
			HephaestusClipboard.is_holding_fireball = true
			Fakefireball.visible = true
			animator.play("FireSnap", 0.2)
	
	# 2. Press & HOLD LeftClick to launch and steer
	if HephaestusClipboard.is_holding_fireball and Input.is_action_just_pressed("LeftClick"):
		HephaestusClipboard.is_holding_fireball = false
		Fakefireball.visible = false
		animator.play("FireSnapLMB", 0.1)
		fireball()
	
	# 3. Release LeftClick OR run out of energy -> instant explosion!
	if is_instance_valid(active_fireball):
		if HephaestusClipboard.energy <= 0.0:
			active_fireball.explode()
			active_fireball = null
			HephaestusClipboard.isactivelyusingfireball = false
			HephaestusClipboard.fireball_cd = 7.0
			animator.play("RestAction", 0.25)
		elif Input.is_action_just_released("LeftClick") or Input.is_action_just_pressed("Ability1"):
			# If quick-tapped (just spawned), let it fly straight! Otherwise explode now.
			if active_fireball.age < active_fireball.straight_time:
				active_fireball.is_guided = false
				
			else:
				active_fireball.explode()
			active_fireball = null
			HephaestusClipboard.isactivelyusingfireball = false
			HephaestusClipboard.fireball_cd = 7.0
			animator.play("RestAction", 0.25)
	elif HephaestusClipboard.isactivelyusingfireball:
		HephaestusClipboard.isactivelyusingfireball = false
		HephaestusClipboard.fireball_cd = 2.0
		animator.play("RestAction", 0.25)


func _onanimation_finished(anim_name: StringName) -> void:
	if anim_name == "FireSnapLMB":		animator.play("RestAction", 0.25)

func fireball() ->void:
	var fb = FirewallScene.instantiate()
	get_tree().current_scene.add_child(fb)
	fb.global_transform = camera.global_transform
	fb.global_position += -camera.global_basis.z * 0.8 + camera.global_basis.x * 0.25
	fb.controller_cam = camera
	
	active_fireball = fb
	HephaestusClipboard.isactivelyusingfireball = true
	
