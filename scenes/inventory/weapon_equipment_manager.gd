
extends Node
class_name WeaponEquipmentManager

signal weapon_equipped(slot: String, item_id: String)
signal weapon_unequipped(slot: String)
signal weapon_switched(item_id: String)
signal magazine_changed(item_id: String, current: int, capacity: int)
signal reload_completed(item_id: String)
signal reload_failed(item_id: String, reason: String)

@export_group("Connections")
@export var inventory: InventoryManager
@export var ammunition: AmmoManager
@export var hud: Control

@export_group("Item Database")
@export var item_scripts: Array[Script] = []

var item_database: Dictionary = {}

const PRIMARY_SLOT := "primary_weapon"
const SECONDARY_SLOT := "secondary_weapon"

var current_slot: String = PRIMARY_SLOT

# Magazine contents are stored separately for each weapon.
var magazines: Dictionary = {}


func _ready() -> void:
    if inventory == null:
        push_warning("Weapon manager: InventoryManager is missing.")

    if ammunition == null:
        push_warning("Weapon manager: AmmoManager is missing.")

    update_hud()


func get_item_data(item_id: String) -> ItemData:
    for item in item_database:
        if item != null and item.item_id == item_id:
            return item

    return null


func equip_weapon(item_id: String, slot: String) -> bool:
    if inventory == null:
        return false

    if slot != PRIMARY_SLOT and slot != SECONDARY_SLOT:
        return false

    var item := get_item_data(item_id)

    if item == null:
        push_warning("Weapon item not found: " + item_id)
        return false

    if item.category != ItemData.ItemCategory.WEAPON:
        return false

    if not inventory.equip_item(slot, item_id):
        return false

    if not magazines.has(item_id):
        magazines[item_id] = 0

    current_slot = slot

    weapon_equipped.emit(slot, item_id)
    update_hud()

    return true


func unequip_weapon(slot: String) -> bool:
    if inventory == null:
        return false

    if slot != PRIMARY_SLOT and slot != SECONDARY_SLOT:
        return false

    var item_id := inventory.get_equipped_item(slot)

    if item_id.is_empty():
        return false

    inventory.unequip_item(slot)

    weapon_unequipped.emit(slot)
    update_hud()

    return true


func switch_weapon() -> void:
    if inventory == null:
        return

    if current_slot == PRIMARY_SLOT:
        current_slot = SECONDARY_SLOT
    else:
        current_slot = PRIMARY_SLOT

    var item_id := get_current_weapon_id()

    if not item_id.is_empty():
        weapon_switched.emit(item_id)

    update_hud()


func get_current_weapon_id() -> String:
    if inventory == null:
        return ""

    return inventory.get_equipped_item(current_slot)


func get_current_weapon() -> ItemData:
    var item_id := get_current_weapon_id()

    if item_id.is_empty():
        return null

    return get_item_data(item_id)


func get_magazine_ammo(item_id: String) -> int:
    return magazines.get(item_id, 0)


func get_magazine_capacity(item_id: String) -> int:
    var item := get_item_data(item_id)

    if item == null:
        return 0

    return item.magazine_capacity


func reload_current_weapon() -> bool:
    if ammunition == null:
        return false

    var item := get_current_weapon()

    if item == null:
        reload_failed.emit("", "NO WEAPON EQUIPPED")
        return false

    if item.ammo_type.is_empty():
        reload_failed.emit(item.item_id, "NO AMMUNITION TYPE")
        return false

    var current_ammo := get_magazine_ammo(item.item_id)
    var capacity := item.magazine_capacity

    if capacity <= 0:
        reload_failed.emit(item.item_id, "WEAPON CANNOT BE RELOADED")
        return false

    var needed := capacity - current_ammo

    if needed <= 0:
        reload_failed.emit(item.item_id, "MAGAZINE FULL")
        return false

    var available := ammunition.get_reserve(item.ammo_type)

    if available <= 0:
        reload_failed.emit(item.item_id, "NO RESERVE AMMUNITION")
        return false

    var amount_to_load := mini(needed, available)

    if not ammunition.use_ammo(item.ammo_type, amount_to_load):
        reload_failed.emit(item.item_id, "RELOAD FAILED")
        return false

    magazines[item.item_id] = current_ammo + amount_to_load

    magazine_changed.emit(
        item.item_id,
        magazines[item.item_id],
        capacity
    )

    reload_completed.emit(item.item_id)

    update_hud()

    return true


func update_hud() -> void:
    if hud == null:
        return

    var item := get_current_weapon()

    if item == null:
        hud.update_weapon("UNARMED", 0, 0)
        return

    var current_ammo := get_magazine_ammo(item.item_id)
    var reserve_ammo := 0

    if ammunition != null and not item.ammo_type.is_empty():
        reserve_ammo = ammunition.get_reserve(item.ammo_type)

    hud.update_weapon(
        item.item_name,
        current_ammo,
        reserve_ammo
    )
