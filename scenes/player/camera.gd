
extends Camera2D

# Project 001 - Camera Controller
# Shadow Forge Studios

@export var follow_smoothing: float = 5.0

func _ready() -> void:
    position_smoothing_enabled = true
    position_smoothing_speed = follow_smoothing
    enabled = true
