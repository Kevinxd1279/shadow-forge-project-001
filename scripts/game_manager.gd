
extends Node

# Project 001 - Game Manager
# Shadow Forge Studios

var current_level: String = ""
var game_paused: bool = false

func set_current_level(level_name: String) -> void:
    current_level = level_name
    print("Current level: ", current_level)

func pause_game() -> void:
    game_paused = true
    get_tree().paused = true

func resume_game() -> void:
    game_paused = false
    get_tree().paused = false
