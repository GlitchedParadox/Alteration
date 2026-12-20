extends RayCast3D

@onready var animplayer = $"../../../../AnimationPlayer"
@onready var visiblelaser = $"../MeshInstance3D"

var islockedon:bool = false
var locktimer:float = 0
var killtimer:float = 0

var timetokill:float = 0.1
var frame_offset:float = 0.05

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var im := ImmediateMesh
	
	
	
	animplayer.play("Active")
	collide_with_areas = true
	collide_with_bodies = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if is_colliding():
		var hit:=get_collider()
		if hit:
			if hit.is_in_group('slyph') or hit.is_in_group('hephaestus') or hit.is_in_group('yuki'):
				if hit.is_in_group('yuki'):#let slyph have this special ability only as slpyh is designed as superfast short dasher
					restart()
				if not islockedon:
					print("im not locking on rn")
					islockedon = true
					locktimer = animplayer.current_animation_position
				
				killtimer += delta
				
				var jitter = sin(killtimer * 20) * frame_offset
				var target_time = clamp(locktimer + jitter, 0.0, animplayer.current_animation_position)
				animplayer.seek(target_time, true)
				
				if killtimer >= timetokill:
					playerspotted(hit , delta)
	else:
		if 	islockedon == true:
			islockedon = false
			killtimer = 0.0
			animplayer.play("Active")

func playerspotted(player:Node3D, delta: float) -> void:
	restart()

	
	
func _get_clip(player : Node3D) -> Node:
	if player.is_in_group("hephaestus"): return HephaestusClipboard
	if player.is_in_group("yuki"): return YukiClipboard
	if player.is_in_group("slyph"): return SlyphClipboard
	return null

func restart() -> void:
	#change this
	GlobalClipboard.restart()
	pass
