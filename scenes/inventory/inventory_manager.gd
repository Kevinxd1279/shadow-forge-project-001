
extends Node
class_name InventoryManager

signal inventory_changed
signal item_added(item_id: String, amount: int)
signal item_removed(item_id: String, amount: int)
signal equipment_changed(slot: String, item_id: String)

# Project 001 - Shadow Forge Studios

# Item storage
var inventory: Dictionary = {}

# Equipment slots
var equipment: Dictionary = {
	"primary_weapon": "",
	"secondary_weapon": "",
	"utility": "",
	"medical": ""
}

# Maximum number of individual inventory entries
@export var max_unique_items: int = 30


func add_item(item_id: String, amount: int = 1) -> bool:
	if item_id.is_empty() or amount <= 0:
		return false

	if not inventory.has(item_id):
		if inventory.size() >= max_unique_items:
			return false

		inventory[item_id] = 0

	inventory[item_id] += amount

	item_added.emit(item_id, amount)
	inventory_changed.emit()

	return true


func remove_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0:
		return false

	if not inventory.has(item_id):
		return false

	if inventory[item_id] < amount:
		return false

	inventory[item_id] -= amount

	if inventory[item_id] <= 0:
		inventory.erase(item_id)

	item_removed.emit(item_id, amount)
	inventory_changed.emit()

	return true


func has_item(item_id: String) -> bool:
	return inventory.has(item_id)


func get_item_count(item_id: String) -> int:
	return inventory.get(item_id, 0)


func get_inventory() -> Dictionary:
	return inventory.duplicate()


func equip_item(slot: String, item_id: String) -> bool:
	if not equipment.has(slot):
		return false

	if not inventory.has(item_id):
		return false

	equipment[slot] = item_id

	equipment_changed.emit(slot, item_id)
	inventory_changed.emit()

	return true


func unequip_item(slot: String) -> bool:
	if not equipment.has(slot):
		return false

	equipment[slot] = ""

	equipment_changed.emit(slot, "")
	inventory_changed.emit()

	return true


func get_equipped_item(slot: String) -> String:
	return equipment.get(slot, "")


func clear_inventory() -> void:
	inventory.clear()

	for slot in equipment:
		equipment[slot] = ""

	inventory_changed.emit()
