extends Area3D

@export var linger_time:float = 12
@export var fadeduration:float = 0.6

@onready var mesh:MeshInstance3D = $FireWALLMESH
@onready var col:CollisionShape3D = $CollisionShape3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group('fire')
	add_to_group('active_firewall')
	
	var mat := mesh.get_active_material(0).duplicate() as StandardMaterial3D
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mesh.material_override = mat
	
	var tween := create_tween()
	tween.tween_properly(mat,'albedo_color:a',0.5,fadeduration * 0.5)
	
	tween.tween_interval(linger_time)
	
	tween.tween_property(mat, "albedo_color:a" , 0.5, fadeduration * 0.5)
	
	tween.tween_callback(func(): col.disabled = true)
	
	tween.tween_property(mat ,"albedo_color:a" ,0.0,fadeduration * 0.5)
	tween.tween_callback(queue_free)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
