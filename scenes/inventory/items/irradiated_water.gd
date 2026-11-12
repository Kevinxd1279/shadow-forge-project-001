
extends ItemData

func _init() -> void:
	item_id = "irradiated_water"
	item_name = "Irradiated Water"

	description = "Water collected from a contaminated source. Drinking it restores thirst but increases radiation exposure."

	category = ItemCategory.CONSUMABLE
	max_stack = 3
	weight = 0.55

	hunger_restore = 0.0
	thirst_restore = 35.0
	health_restore = 0.0
	radiation_increase = 20.0
