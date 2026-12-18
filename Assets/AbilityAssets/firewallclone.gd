extends Area3D

@export var linger_time:float = 12
@export var fadeduration:float = 0.6

@onready var mesh:MeshInstance3D = $FireWALLMESH
@onready var col:CollisionShape3D = $CollisionShape3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group('fire')
	add_to_group('active_firewall')
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
