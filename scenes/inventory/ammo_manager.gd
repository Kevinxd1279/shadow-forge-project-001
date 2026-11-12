
extends Node
class_name AmmoManager

signal ammunition_changed(ammo_type: String)

@export var inventory: InventoryManager

var reserves: Dictionary = {
    "handgun": 48,
    "rifle": 0,
    "shotgun": 0,
    "special": 0
}
}


func add_ammo(ammo_type: String, amount: int) -> bool:
	if amount <= 0 or not reserves.has(ammo_type):
		return false

	reserves[ammo_type] += amount
	ammunition_changed.emit(ammo_type)
	return true


func load_ammo_pack(item: ItemData, packs: int = 1) -> bool:
	if item == null or inventory == null:
		return false

	if item.category != ItemData.ItemCategory.AMMUNITION:
		return false

	if not reserves.has(item.ammo_type):
		return false

	if packs <= 0 or item.ammo_amount <= 0:
		return false

	if not inventory.remove_item(item.item_id, packs):
		return false

	reserves[item.ammo_type] += item.ammo_amount * packs
	ammunition_changed.emit(item.ammo_type)

	return true


func get_reserve(ammo_type: String) -> int:
	return reserves.get(ammo_type, 0)


func use_ammo(ammo_type: String, amount: int = 1) -> bool:
	if amount <= 0 or not reserves.has(ammo_type):
		return false

	if reserves[ammo_type] < amount:
		return false

	reserves[ammo_type] -= amount
	ammunition_changed.emit(ammo_type)

	return true
