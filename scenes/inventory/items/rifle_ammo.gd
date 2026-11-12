extends ItemData

func _init() -> void:
	item_id = "rifle_ammo"
	item_name = "Rifle Ammunition"

	description = "A box containing rifle ammunition."

	category = ItemCategory.AMMUNITION
	max_stack = 10
	weight = 0.45

	ammo_type = "rifle"
	ammo_amount = 30