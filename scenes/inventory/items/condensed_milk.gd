
extends ItemData

@export var hunger_restore: float = 20.0

func _init() -> void:
	item_id = "condensed_milk"
	item_name = "Condensed Milk"

	description = "A can of sweetened condensed milk. A preserved food item recovered from an abandoned storage room."

	category = "consumable"
	max_stack = 5
	weight = 0.38
	hunger_restore = 20.0
