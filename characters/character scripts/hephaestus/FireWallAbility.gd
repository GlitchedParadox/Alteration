extends Node

#Firewall Scene
const FirewallScene = preload("res://Assets/AbilityAssets/firewall.tscn")

#refrences to parent Hephaestus node
@onready var player:CharacterBody3D = get_parent()
@onready var camera: Camera3D = $"../Head/cam_Hephaestus"
@onready var animator: AnimationPlayer = $"../Head/cam_Hephaestus/Fireguy/AnimationPlayer"

#HandFireball(fake for visuals)
@onready var Fakefirewall:Node3D = $"../Head/cam_Hephaestus/Fireguy/Armature/Skeleton3D/FireWallAttachment3d/FireWallVFX"

var active_firewall: Area3D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animator.play("RestAction")
	Fakefirewall.visible = false
	pass 


func _process(_delta: float) -> void:
	if not player.playing_hephaestus:
		return
	
	# 1. Prime FireWall (requires off cooldown & at least 15 energy)
	if Input.is_action_just_pressed("Ability1") and not HephaestusClipboard.is_holding_firewall and active_firewall == null:
		if HephaestusClipboard.firewall_cd <= 0.0 and HephaestusClipboard.energy >= 25.0:
			HephaestusClipboard.is_holding_firewall = true
			Fakefirewall.visible = true
			animator.play("FirewallBringout", 0.2)
			animator.play("FirewallIdle", 0.2)
	# 2. Press & HOLD LeftClick to launch and steer
	if HephaestusClipboard.is_holding_firewall and Input.is_action_just_pressed("LeftClick"):
		HephaestusClipboard.is_holding_firewall = false
		Fakefirewall.visible = false
		animator.play("FireWallRelease", 0.1)
		fireball()
	
	# 3. Release LeftClick OR run out of energy -> instant explosion!
	if is_instance_valid(active_firewall):
		if HephaestusClipboard.energy <= 0.0:
			active_firewall.decay()
			active_firewall = null
			HephaestusClipboard.isactivelyusingfirewall = false
			HephaestusClipboard.firewall_cd = 13.0
			animator.play("RestAction", 0.25)
		elif Input.is_action_just_released("LeftClick") or Input.is_action_just_pressed("Ability2"):
			# If quick-tapped (just spawned), let it fly straight! Otherwise explode now.
			if active_firewall.age < active_firewall.straight_time:
				active_firewall.is_guided = false
				
			else:
				active_firewall.decay()
			active_firewall = null
			HephaestusClipboard.isactivelyusingfirewall = false
			HephaestusClipboard.firewall_cd = 10.0
			animator.play("RestAction", 0.25)
	elif HephaestusClipboard.isactivelyusingfirewall:
		HephaestusClipboard.isactivelyusingfirewall = false 
		HephaestusClipboard.firewall_cd = 3.0
		animator.play("RestAction", 0.25)


func _onanimation_finished(anim_name: StringName) -> void:
	if anim_name == "FireWallRelease":		animator.play("RestAction", 0.25)

func fireball() ->void:
	var fw = FirewallScene.instantiate()
	get_tree().current_scene.add_child(fw)
	fw.global_transform = camera.global_transform
	fw.global_position += -camera.global_basis.z * 0.8 + camera.global_basis.x * 0.25
	fw.controller_cam = camera
	
	active_firewall = fw
	HephaestusClipboard.isactivelyusingfirewall = true
	
