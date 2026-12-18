extends Node

# --- Tunable Stats (Change here to balance everywhere!) ---
var max_health: float = 100.0
var health: float = 100.0
var max_energy: float = 100.0
var energy: float = 100.0
var energy_drain_rate: float = 23.0 # Drains while steering fireball
var energy_regen_rate: float = 10.0 # Recharges when not steering

#Postions
var PlrYvalue: float = 0.0
var PlrXvalue: float = 0.0

var firewall_duration: float = 5.0
var firewall_max_cd: float = 4.0

# --- Live Cooldowns & States (Read by your HUD & Ability scripts!) ---
var fireball_cd: float = 0.0
var firewall_cd: float = 0.0
#Is holding..
var is_holding_fireball: bool = false
var is_holding_firewall: bool = false
#Is actively using..
var isactivelyusingfirewall: bool = false
var isactivelyusingfireball: bool = false

var inventory: Array = []

# Automatically ticks down cooldowns & updates energy globally even when swapped!
func _process(delta: float) -> void:
	if fireball_cd > 0.0:
		fireball_cd = max(0.0, fireball_cd - delta)
	if firewall_cd > 0.0:
		firewall_cd = max(0.0, firewall_cd - delta)
	
	if isactivelyusingfireball:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta)
		
	if isactivelyusingfirewall:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta)
