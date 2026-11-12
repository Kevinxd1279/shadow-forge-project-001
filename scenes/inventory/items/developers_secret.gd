extends ItemData

func _init() -> void:
    item_id = "rsh_12"
    item_name = "RSh-12"
    description = "A classified developer-only weapon. Its origins are unknown."
    category = ItemCategory.WEAPON
    max_stack = 1
    weight = 2.8

    weapon_type = "special"
    damage = 90.0
    magazine_capacity = 6
    fire_rate = 1.0