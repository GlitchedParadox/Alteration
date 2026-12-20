extends Node

#GLOBAL CLIPBOARD
const levels = {
	"level1":"res://levels/level_1.tscn",
	"level2":"res://levels/level_2.tscn",
	"level3":"res://levels/level_3.tscn",
	"testlevel":"res://levels/test_level.tscn",
}
# get_tree().change_scene_to_file()
@onready var currentlevel:String = "nolevel"

func setlevel(level:String):
	print("set level to" + level )
	if levels.has(level):
		print("has level")
		currentlevel = str(level)
		get_tree().change_scene_to_file(levels[currentlevel])
	else:
		push_error("INVALID LEVEL" + level)

func setleveldeath(level:String):
	print("set leveldeath to" + level )
	if levels.has(level):
		print("has level")
		currentlevel = str(level)
	else:
		push_error("INVALID LEVEL" + level)

func restart():
	get_tree().change_scene_to_file(levels[currentlevel])

func _physics_process(delta: float) -> void:
	if HephaestusClipboard.health <= 0 or YukiClipboard.health <= 0 or SlyphClipboard.health <= 0:
		print("restart")
		get_tree().change_scene_to_file(levels[currentlevel])

func _ready():
	print("ready by globalclipboard")
	setleveldeath("level1")
	#change this
