

extends Resource
class_name ItemData

enum ItemCategory {
	WEAPON,
	AMMUNITION,
	CONSUMABLE,
	EQUIPMENT,
	COLLECTIBLE,
	MATERIAL
}

@export var item_id: String = ""
@export var item_name: String = ""
@export_multiline var description: String = ""

@export var category: ItemCategory = ItemCategory.MATERIAL
@export var max_stack: int = 1
@export var weight: float = 0.0
@export var icon: Texture2D

# Consumable properties
@export var hunger_restore: float = 0.0
@export var thirst_restore: float = 0.0
@export var health_restore: float = 0.0
@export var radiation_increase: float = 0.0
@export var radiation_reduction: float = 0.0

# Weapon properties 
@export_group("Weapon Properties")
@export var weapon_type: String = ""
@export var damage: float = 0.0
@export var magazine_capacity: int = 0
@export var fire_rate: float = 0.0
@export var ammo_type: String = ""


# Ammunition properties 
@export_group("Ammunition Properties")
@export var ammo_type: String = ""
@export var ammo_amount: int = 0