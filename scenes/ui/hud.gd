
extends Control

# Project 001 - Gameplay HUD
# Shadow Forge Studios

@export var fade_delay: float = 4.0

@onready var health_bar: ProgressBar = $TopLeft/HealthBar
@onready var health_value: Label = $TopLeft/HealthRow/HealthValue

@onready var radiation_bar: ProgressBar = $TopLeft/RadiationBar
@onready var radiation_value: Label = $TopLeft/RadiationRow/RadiationValue

@onready var geiger_value: Label = $BottomLeft/GeigerValue
@onready var geiger_status: Label = $BottomLeft/GeigerStatus

@onready var weapon_name: Label = $BottomRight/WeaponName
@onready var ammo_value: Label = $BottomRight/AmmoValue
@onready var equipment_label: Label = $BottomRight/EquipmentLabel



var fade_tween: Tween


func _ready() -> void:
    health_bar.max_value = 100
    radiation_bar.max_value = 100

    modulate.a = 1.0
    schedule_fade()


func update_health(value: float) -> void:
    health_bar.value = clampf(value, 0.0, 100.0)
    health_value.text = "%d / 100" % int(value)
    show_hud()


func update_radiation(value: float) -> void:
    radiation_bar.value = clampf(value, 0.0, 100.0)
    radiation_value.text = "%d / 100" % int(value)
    show_hud()


func update_geiger(reading: float, status: String) -> void:
    geiger_value.text = "%.2f mSv/h" % reading
    geiger_status.text = status
    show_hud()


func update_weapon(
    name: String,
    current_ammo: int,
    reserve_ammo: int
) -> void:
    weapon_name.text = name
    ammo_value.text = "%d / %d" % [
        current_ammo,
        reserve_ammo
    ]
    show_hud()


func update_equipment(description: String) -> void:
    equipment_label.text = description
    show_hud()


func show_hud() -> void:
    if fade_tween and fade_tween.is_running():
        fade_tween.kill()

    modulate.a = 1.0
    schedule_fade()


func connect_radiation_system() -> void:
    var manager := get_tree().get_first_node_in_group(
        "radiation_manager"
    ) as RadiationManager

    if manager == null:
        push_warning("RadiationManager not found.")
        return

    manager.radiation_changed.connect(_on_radiation_changed)
    manager.geiger_changed.connect(_on_geiger_changed)

    # Display the initial values.
    _on_radiation_changed(
        manager.radiation_level,
        manager.get_radiation_status()
    )

    _on_geiger_changed(
        manager.current_geiger_reading,
        manager.get_geiger_status()
    )


func _on_radiation_changed(level: float, status: String) -> void:
    update_radiation(level)


func _on_geiger_changed(reading: float, status: String) -> void:
    update_geiger(reading, status)



func schedule_fade() -> void:
    fade_tween = create_tween()
    fade_tween.tween_interval(fade_delay)
    fade_tween.tween_property(
        self,
        "modulate:a",
        0.0,
        1.0
    )
