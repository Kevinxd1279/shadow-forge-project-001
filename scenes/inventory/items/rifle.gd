
extends ItemData

func _init() -> void:
	item_id = "rifle"
	item_name = "Rifle"
	description = "An old rifle recovered from an abandoned location."

	category = ItemCategory.WEAPON
	max_stack = 1
	weight = 3.5

	weapon_type = "firearm"
	damage = 30.0
	magazine_capacity = 30
	fire_rate = 5.0
