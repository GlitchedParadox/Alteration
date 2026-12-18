extends Node

# --- Tunable Stats (Change here to balance everywhere!) ---
var max_health: float = 100.0
var health: float = 100.0
var max_energy: float = 100.0
var energy: float = 100.0
var energy_drain_rate: float = 23.0 # Drains while steering fireball
var energy_regen_rate: float = 10.0 # Recharges when not steering

#Postions
var PlrYvalue:float = 0
var PlrXvalue:float = 0

var IceSkating_duration: float = 5.0
var IceSkating_max_cd: float = 13.0

# --- Live Cooldowns & States (Read by your HUD & Ability scripts!) ---
var IceThrow_cd: float = 0.0
var IceSkating_cd: float = 0.0
#Is holding..
var is_holding_icethrow: bool = false
var is_holding_iceskating: bool = false
#Is actively using..
var isactivelyusingicethrow: bool = false
var isactivelyusingiceskating: bool = false

var inventory: Array = []


# Automatically ticks down cooldowns & updates energy globally even when swapped!
func _process(delta: float) -> void:
	if IceThrow_cd > 0.0:
		IceThrow_cd = max(0.0, IceThrow_cd - delta)
	if IceSkating_cd > 0.0:
		IceSkating_cd = max(0.0, IceSkating_cd - delta)
	
	if isactivelyusingiceskating:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta)
		
	if is_holding_icethrow:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta)
