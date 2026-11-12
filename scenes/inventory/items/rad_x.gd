
extends ItemData

func _init() -> void:
    item_id = "rad_x"
    item_name = "Rad-X"
    description = "A pharmaceutical radiation treatment."
    category = ItemCategory.CONSUMABLE
    max_stack = 5
    weight = 0.15

    health_restore = 0.0
    hunger_restore = 0.0
    thirst_restore = 0.0
    radiation_increase = 0.0
		radiation_reduction = 35.0

