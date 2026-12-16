extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func interact(player: Node3D) -> void:
	print("interacted with!")
	print(player.name)
