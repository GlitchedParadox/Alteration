extends Node

# --- Tunable Stats (Change here to balance everywhere!) ---
var max_health: float = 80.0
var health: float = 80.0
var max_energy: float = 80.0
var energy: float = 80.0
var energy_drain_rate: float = 13.0 # Drains while steering fireball
var energy_regen_rate: float = 20.0 # Recharges when not steering


var Updraft_duration: float = 5.0
var Updraft_max_cd: float = 3.0

# --- Live Cooldowns & States (Read by your HUD & Ability scripts!) ---

var Dash_cd: float = 0.0
var Updraft_cd: float = 0.0
var is_preppingUpdraft: bool = false

# Automatically ticks down cooldowns & updates energy globally even when swapped!
func _process(delta: float) -> void:
	if Dash_cd > 0.0:
		Dash_cd = max(0.0, Dash_cd - delta)
	if Updraft_cd > 0.0:
		Updraft_cd = max(0.0, Updraft_cd - delta)
	
