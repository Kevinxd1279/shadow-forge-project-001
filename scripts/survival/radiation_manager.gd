
extends Node
class_name RadiationManager

signal radiation_changed(level: float, status: String)
signal geiger_changed(reading: float, status: String)
signal filter_changed(condition: float)
signal warning_raised(message: String)

# All values below are fictional gameplay-balancing values.
@export_group("Radiation Settings")
@export var maximum_radiation: float = 100.0
@export var recovery_per_second: float = 0.25

@export_group("Gas Mask Settings")
@export_range(0.0, 1.0) var mask_exposure_multiplier: float = 0.15
@export var filter_drain_per_second: float = 0.5

var radiation_level: float = 0.0

var gas_mask_equipped: bool = false
var filter_condition: float = 100.0

# Each active zone has its own exposure rate and Geiger reading.
var active_zones: Dictionary = {}

var current_geiger_reading: float = 0.0
var previous_status: String = ""
var filter_empty_warning_sent: bool = false


func _ready() -> void:
    add_to_group("radiation_manager")
    update_status()


func _process(delta: float) -> void:
    var total_exposure: float = 0.0
    var highest_reading: float = 0.0

    for zone_data in active_zones.values():
        total_exposure += zone_data["exposure"]
        highest_reading = maxf(
            highest_reading,
            zone_data["reading"]
        )

    current_geiger_reading = highest_reading

    var protection: float = 1.0

    if gas_mask_equipped and filter_condition > 0.0:
        protection = mask_exposure_multiplier

        if total_exposure > 0.0:
            filter_condition = maxf(
                0.0,
                filter_condition - filter_drain_per_second * delta
            )
            filter_changed.emit(filter_condition)

    if filter_condition <= 0.0 and gas_mask_equipped:
        if not filter_empty_warning_sent:
            warning_raised.emit("GAS MASK FILTER DEPLETED")
            filter_empty_warning_sent = true

    if total_exposure > 0.0:
        radiation_level += total_exposure * protection * delta
    else:
        radiation_level -= recovery_per_second * delta

    radiation_level = clampf(
        radiation_level,
        0.0,
        maximum_radiation
    )

    update_status()


func enter_zone(
    zone_id: int,
    exposure: float,
    geiger_reading: float
) -> void:
    active_zones[zone_id] = {
        "exposure": maxf(0.0, exposure),
        "reading": maxf(0.0, geiger_reading)
    }


func exit_zone(zone_id: int) -> void:
    active_zones.erase(zone_id)


func set_gas_mask_equipped(equipped: bool) -> void:
    gas_mask_equipped = equipped

    if not equipped:
        filter_empty_warning_sent = false


func set_filter_condition(value: float) -> void:
    filter_condition = clampf(value, 0.0, 100.0)
    filter_empty_warning_sent = false
    filter_changed.emit(filter_condition)


func replace_filter() -> void:
    set_filter_condition(100.0)


func apply_treatment(reduction: float) -> void:
    radiation_level = clampf(
        radiation_level - reduction,
        0.0,
        maximum_radiation
    )
    update_status()


func get_radiation_status() -> String:
    if radiation_level >= 75.0:
        return "CRITICAL"
    elif radiation_level >= 50.0:
        return "HIGH"
    elif radiation_level >= 25.0:
        return "ELEVATED"

    return "NORMAL"


func get_geiger_status() -> String:
    if current_geiger_reading >= 2.0:
        return "HIGH SIGNAL"
    elif current_geiger_reading >= 0.75:
        return "MODERATE SIGNAL"
    elif current_geiger_reading > 0.0:
        return "LOW SIGNAL"

    return "NO SIGNAL"


func update_status() -> void:
    var status := get_radiation_status()

    radiation_changed.emit(radiation_level, status)
    geiger_changed.emit(current_geiger_reading, get_geiger_status())

    if status != previous_status:
        previous_status = status

        if status == "HIGH":
            warning_raised.emit("RADIATION LEVEL HIGH")
        elif status == "CRITICAL":
            warning_raised.emit("CRITICAL RADIATION LEVEL")
