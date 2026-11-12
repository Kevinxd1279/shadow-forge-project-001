extends ItemData

func _init() -> void:
    item_id = "medkit"
    item_name = "Medkit"
    description = "A medical kit containing supplies for treating injuries."
    category = ItemCategory.CONSUMABLE
    max_stack = 3
    weight = 0.8

    health_restore = 50.0
    hunger_restore = 0.0
    thirst_restore = 0.0
    radiation_increase = 0.0
    radiation_reduction = 0.0