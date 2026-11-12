
extends Node
class_name ConsumableManager

signal consumable_used(item_id: String)
signal consumable_failed(item_id: String)

@export var inventory: InventoryManager

# Player survival stats
var hunger: float = 100.0
var thirst: float = 100.0
var health: float = 100.0
var radiation: float = 0.0


func consume_item(item: ItemData) -> bool:
	if item == null:
		return false

	if item.category != ItemData.ItemCategory.CONSUMABLE:
		consumable_failed.emit(item.item_id)
		return false

	if inventory == null:
		return false

	if not inventory.remove_item(item.item_id, 1):
		consumable_failed.emit(item.item_id)
		return false

	# Apply item effects
	hunger = clampf(hunger + item.hunger_restore, 0.0, 100.0)
	thirst = clampf(thirst + item.thirst_restore, 0.0, 100.0)
	health = clampf(health + item.health_restore, 0.0, 100.0)
	radiation = clampf(radiation + item.radiation_increase, 0.0, 100.0)
radiation = clampf(
    radiation - item.radiation_reduction,
    0.0,
    100.0
)

	consumable_used.emit(item.item_id)
	return true
