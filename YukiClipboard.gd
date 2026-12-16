extends Node

# --- Tunable Stats (Change here to balance everywhere!) ---
var max_health: float = 120.0
var health: float = 120.0
var max_energy: float = 80.0
var energy: float = 80.0
var energy_drain_rate: float = 13.0 # Drains while steering fireball
var energy_regen_rate: float = 20.0 # Recharges when not steering


var IceSkating_duration: float = 5.0
var IceSkating_max_cd: float = 14.0

# --- Live Cooldowns & States (Read by your HUD & Ability scripts!) ---

var Ice_Throw_cd: float = 0.0
var Ice_Skating_cd: float = 0.0
var is_holding_IceThrow: bool = false

# Automatically ticks down cooldowns & updates energy globally even when swapped!
func _process(delta: float) -> void:
	if Ice_Throw_cd > 0.0:
		Ice_Throw_cd = max(0.0, Ice_Throw_cd - delta)
	if Ice_Skating_cd > 0.0:
		Ice_Skating_cd = max(0.0, Ice_Skating_cd - delta)
	
