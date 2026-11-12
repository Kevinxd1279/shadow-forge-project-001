
extends Area2D
class_name RadiationZone

@export_group("Zone Settings")
@export var exposure_per_second: float = 1.5
@export var geiger_intensity: float = 1.0

var radiation_manager: RadiationManager


func _ready() -> void:
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
    if not body.is_in_group("player"):
        return

    radiation_manager = (
        get_tree().get_first_node_in_group(
            "radiation_manager"
        ) as RadiationManager
    )

    if radiation_manager == null:
        push_warning("RadiationManager was not found.")
        return

    radiation_manager.enter_zone(
        get_instance_id(),
        exposure_per_second,
        geiger_intensity
    )


func _on_body_exited(body: Node2D) -> void:
    if not body.is_in_group("player"):
        return

    if radiation_manager != null:
        radiation_manager.exit_zone(get_instance_id())
