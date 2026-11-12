
extends ItemData

func _init() -> void:
	item_id = "filtered_water"
	item_name = "Filtered Water"

	description = "A bottle of filtered drinking water. A valuable resource in the abandoned world."

	category = ItemCategory.CONSUMABLE
	max_stack = 5
	weight = 0.55

	hunger_restore = 0.0
	thirst_restore = 35.0
	health_restore = 0.0
