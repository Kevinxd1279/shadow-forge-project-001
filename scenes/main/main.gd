
extends Node2D

# Project 001 - Main Scene
# Shadow Forge Studios

@onready var dialogue_box = $DialogueBox

func _ready() -> void:
    start_opening()

func start_opening() -> void:
    var lines = OpeningDialogue.get_lines()
    dialogue_box.start_dialogue(lines)
