extends Control
#ENERGYBAR AND HEALTHBARS
@onready var EnergyBar = $EnergyBar
@onready var HealthBar = $HealthBar
#CD TIMERS
@onready var AbilityTwoCD = $AbilityTwo/CD
@onready var AbilityOneCD = $AbilityOne/CD

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		EnergyBar.value = YukiClipboard.energy
		HealthBar.value = YukiClipboard.health
		if YukiClipboard.IceThrow_cd <= 0.0:
			AbilityOneCD.text = "READY!!!"
		else:
			AbilityOneCD.text =  "In "+ str(int(YukiClipboard.IceThrow_cd)) + "s"
		
		if YukiClipboard.IceSkating_cd  <= 0.0:
			AbilityTwoCD.text = "READY!!!"
		else:
			AbilityTwoCD.text = "In "+ str(int(YukiClipboard.IceSkating_cd)) + "s"
			
