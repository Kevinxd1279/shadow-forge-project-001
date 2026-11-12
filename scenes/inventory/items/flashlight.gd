extends ItemData

func _init() -> void:
    item_id = "flashlight"
    item_name = "Flashlight"
    description = "A portable flashlight for exploring dark areas."
    category = ItemCategory.EQUIPMENT
    max_stack = 1
    weight = 0.45