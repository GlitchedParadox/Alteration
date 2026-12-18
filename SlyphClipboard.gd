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

var DashDuration: float = 5.0
var DashMAXCD: float = 13.0

# --- Live Cooldowns & States (Read by your HUD & Ability scripts!) ---
var Updraft_cd: float = 0.0
var Dash_cd: float = 0.0
#Is holding..
var HasProcdash: bool = false
var HasProcUpdraft: bool = false

var inventory: Array = []

# Automatically ticks down cooldowns & updates energy globally even when swapped!
func _process(delta: float) -> void:
	if Updraft_cd > 0.0:
		Updraft_cd = max(0.0, Updraft_cd - delta)
	if Dash_cd > 0.0:
		Dash_cd = max(0.0, Dash_cd - delta)
	
	if HasProcdash:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta)
		
	if HasProcUpdraft:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta)
