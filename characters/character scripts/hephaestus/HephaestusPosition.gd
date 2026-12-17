extends Node

@onready var Playercharacter = get_parent()


@onready var xposition:float  = 0
@onready var yposition:float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(Playercharacter)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	yposition = Playercharacter.position.y
	xposition = Playercharacter.position.x
	HephaestusClipboard.PlrXvalue = xposition
	HephaestusClipboard.PlrYvalue = yposition
	return
