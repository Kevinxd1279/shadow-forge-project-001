
extends ItemData

func _init() -> void:
	item_id = "condensed_milk"
	item_name = "Condensed Milk"
	description = "A preserved can of sweetened condensed milk."

	category = ItemCategory.CONSUMABLE
	max_stack = 5
	weight = 0.38

	hunger_restore = 20.0
	thirst_restore = 0.0
	health_restore = 0.0
