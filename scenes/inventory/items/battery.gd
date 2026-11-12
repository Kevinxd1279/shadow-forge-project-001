extends ItemData

func _init() -> void:
    item_id = "battery"
    item_name = "Battery"
    description = "A replacement battery for portable equipment."
    category = ItemCategory.CONSUMABLE
    max_stack = 10
    weight = 0.08