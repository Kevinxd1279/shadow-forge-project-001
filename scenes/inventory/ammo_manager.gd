
extends Node
class_name AmmoManager

signal ammunition_changed

# Current magazine ammunition
var magazines: Dictionary = {
	"handgun": 12,
	"rifle": 0,
	"shotgun": 0
}

# Reserve ammunition
var reserves: Dictionary = {
	"handgun": 48,
	"rifle": 0,
	"shotgun": 0
}


func get_magazine(weapon: String) -> int:
	return magazines.get(weapon, 0)


func get_reserve(weapon: String) -> int:
	return reserves.get(weapon, 0)


func add_ammo(weapon: String, amount: int) -> void:
	if amount <= 0 or not reserves.has(weapon):
		return

	reserves[weapon] += amount
	ammunition_changed.emit()


func fire_weapon(weapon: String) -> bool:
	if not magazines.has(weapon):
		return false

	if magazines[weapon] <= 0:
		return false

	magazines[weapon] -= 1
	ammunition_changed.emit()

	return true


func reload_weapon(weapon: String, magazine_capacity: int) -> bool:
	if not magazines.has(weapon):
		return false

	if not reserves.has(weapon):
		return false

	if magazine_capacity <= 0:
		return false

	var needed: int = magazine_capacity - magazines[weapon]
	var available: int = mini(needed, reserves[weapon])

	if available <= 0:
		return false

	magazines[weapon] += available
	reserves[weapon] -= available

	ammunition_changed.emit()

	return true
