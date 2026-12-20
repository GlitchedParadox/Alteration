extends StaticBody3D

@onready var animplayer = $"../AnimationPlayer"
@onready var Collidablearea = $CollidableArea

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"



#True = On, False = off
@onready var OnOff:bool = true

@onready var PlayingAnim:bool = false
@onready var PlayingAnimDelay:float = 1.2

var hephaestus_interacted: bool = false
var yuki_interacted: bool = false
# Called when the node enters the scene tree for the first time.
func interact(player: Node3D) -> void:
	print(player,  " pulled me!")#if you need player specific you do the logic 4 it
	print("interacted with a switch")
	#twoway()
	
	if player.name == "Hephaestus":
		hephaestus_interacted = true
		yuki_interacted = false
		oneway()
		
	if player.name == "yuki":
		hephaestus_interacted = false
		yuki_interacted = true
		oneway()
	#Timedway(2)
	
##OnReady Checker
func _ready() -> void:
	if OnOff == true: 
		animplayer.play("IdleOn")
	elif OnOff == false:
		animplayer.play("IdleOff")
##ONE WAY GATE
@onready var hasbeenactivated:bool = false

@onready var gate_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var level_1_plat: Node3D = $"../.."
@onready var level_2: Node3D = $"../.."

# Called when the node enters the scene tree for the first time.



func oneway() -> void:
	print("this is a oneway this means it dies after one interact")
	if hasbeenactivated == false:
		hasbeenactivated = true
		if OnOff == true:
			PlayingAnim = true
			animplayer.play("OntoOff")
			OnOff = false
			await get_tree().create_timer(PlayingAnimDelay).timeout
			PlayingAnim = false
			#Put off logic here!
			if hephaestus_interacted:
					if level_1_plat.level1_playing:
						gate_player.play("gate down")
			
		elif OnOff == false:
			PlayingAnim = true
			animplayer.play("OfftoOn")
			OnOff = true
			await get_tree().create_timer(PlayingAnimDelay).timeout
			PlayingAnim = false
			#Put on logic here!
			#one way logic here
			
			
	
	return print("already activated")
	
	
func twoway() -> void:
	print("this is a twoway")
	if PlayingAnim == true:
		return
		
	if OnOff == true:
		PlayingAnim = true
		animplayer.play("OntoOff")
		OnOff = false
		await get_tree().create_timer(PlayingAnimDelay).timeout
		PlayingAnim = false
		#Put off logic here!
			
	elif OnOff == false:
		PlayingAnim = true
		animplayer.play("OfftoOn")
		OnOff = true
		await get_tree().create_timer(PlayingAnimDelay).timeout
		PlayingAnim = false
		#Put on logic here!
		
func Timedway(amount:int) -> void:
	print("this is a time wayed")
	if PlayingAnim == true:
		return
		
	if OnOff == true:
		PlayingAnim = true
		animplayer.play("OntoOff")
		await get_tree().create_timer(PlayingAnimDelay + amount).timeout
		animplayer.play("OfftoOn")
		await get_tree().create_timer(PlayingAnimDelay).timeout
		PlayingAnim = false
		#Put off logic here!,If you dont need this,dont put anything!
			
	elif OnOff == false:
		PlayingAnim = true
		animplayer.play("OfftoOn")
		await get_tree().create_timer(PlayingAnimDelay + amount).timeout
		animplayer.play("OntoOff")
		await get_tree().create_timer(PlayingAnimDelay).timeout
		PlayingAnim = false
		#Put on logic here!,if you dont need this,dont put anything!
	
