extends Node
class_name FlashlightManager

signal flashlight_toggled(is_on: bool)
signal battery_changed(charge: float)
signal battery_empty

@export var inventory: InventoryManager

@export_group("Battery Settings")
@export var maximum_charge: float = 100.0
@export var drain_per_second: float = 0.15
@export var battery_restore: float = 50.0

var battery_charge: float = 100.0
var flashlight_on: bool = false

func _process(delta: float) -> void:
    if not flashlight_on:
        return

    battery_charge = maxf(
        battery_charge - drain_per_second * delta,
        0.0
    )

    battery_changed.emit(battery_charge)

    if battery_charge <= 0.0:
        flashlight_on = false
        flashlight_toggled.emit(false)
        battery_empty.emit()

func toggle_flashlight() -> void:
    if flashlight_on:
        flashlight_on = false
        flashlight_toggled.emit(false)
        return

    if battery_charge <= 0.0:
        battery_empty.emit()
        return

    flashlight_on = true
    flashlight_toggled.emit(true)

func replace_battery() -> bool:
    if inventory == null:
        return false

    if battery_charge >= maximum_charge:
        return false

    if not inventory.remove_item("battery", 1):
        return false

    battery_charge = minf(
        battery_charge + battery_restore,
        maximum_charge
    )

    battery_changed.emit(battery_charge)
    return true

func get_battery_charge() -> float:
    return battery_charge