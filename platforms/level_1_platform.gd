extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

#door signals
var Hephaestus_entered: bool = false
var yuki_entered: bool = false
var current_scene = "res://levels/level_1.tscn"
var level2_playing = false
var level1_playing = true

#sfx
@onready var win_play: AudioStreamPlayer = $win

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_scene = "res://levels/level_1.tscn"
	level2_playing = false
	level1_playing = true
	pass # Replace with function body.


#pressureplates
@onready var heph_pressure_plate: Node3D = $HephPressurePlate
@onready var yuki_pressure_plate: Node3D = $YukiPressurePlate

@onready var heph_pressed_down: AnimationPlayer = heph_pressure_plate.get_node("AnimationPlayer")
@onready var yuki_pressed_down: AnimationPlayer = yuki_pressure_plate.get_node("AnimationPlayer")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	win_play.play()
	win()
	pass

func restart() -> void:
	get_tree().change_scene_to_file("res://levels/level_1.tscn")

func win() -> void:
	if Hephaestus_entered and yuki_entered:
		get_tree().change_scene_to_file("res://levels/level_2.tscn")
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	pass


#    ==========================================
# ------------------ SIGNALS ----------------------
#    ==========================================
func _on_blue_pressure_plate_body_entered(body: Node3D) -> void:
	yuki_pressed_down.play("ArmatureAction")
	if body.name == "Hephaestus":
		restart()
	animation_player.play("red_bridge_down")


func _on_blue_pressure_plate_body_exited(_body: Node3D) -> void:
	animation_player.play("red_bridge_up")
	pass # Replace with function body.


func _on_red_pressure_plate_body_entered(body: Node3D) -> void:
	heph_pressed_down.play("ArmatureAction")
	if body.name == "yuki":
		restart()
	animation_player.play("blue_bridge_down")
	
	pass # Replace with function body.


func _on_red_pressure_plate_body_exited(_body: Node3D) -> void:
	
	animation_player.play("blue_bridge_up")


func _on_red_door_body_entered(body: Node3D) -> void:
	if body.name == "Hephaestus":
		Hephaestus_entered = true
		print("Hephaetus_entered!!")


func _on_red_door_body_exited(_body: Node3D) -> void:
	Hephaestus_entered = false



func _on_blue_door_body_entered(body: Node3D) -> void:
	if body.name == "yuki":
		yuki_entered = true
		print("yuki entered!!")


func _on_blue_door_body_exited(_body: Node3D) -> void:
	yuki_entered = false
