
extends ItemData

func _init() -> void:
	item_id = "combat_knife"
	item_name = "Combat Knife"
	description = "A worn combat knife. Its handle shows signs of extensive use."

	category = ItemCategory.WEAPON
	max_stack = 1
	weight = 0.45

	weapon_type = "melee"
	damage = 25.0
	magazine_capacity = 0
	fire_rate = 1.0
