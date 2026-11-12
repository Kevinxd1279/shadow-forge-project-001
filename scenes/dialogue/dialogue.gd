
extends Node

# Project 001 - Dialogue System
# Shadow Forge Studios

signal dialogue_started
signal dialogue_finished
signal line_changed(text: String, speaker: String)

var dialogue_lines: Array[Dictionary] = []
var current_line: int = 0
var is_active: bool = false


func start_dialogue(lines: Array[Dictionary]) -> void:
    if lines.is_empty():
        return

    dialogue_lines = lines
    current_line = 0
    is_active = true

    dialogue_started.emit()
    show_current_line()


func show_current_line() -> void:
    if current_line >= dialogue_lines.size():
        end_dialogue()
        return

    var line: Dictionary = dialogue_lines[current_line]

    line_changed.emit(
        str(line.get("text", "")),
        str(line.get("speaker", "Unknown"))
    )


func next_line() -> void:
    if not is_active:
        return

    current_line += 1
    show_current_line()


func end_dialogue() -> void:
    is_active = false
    dialogue_lines.clear()
    current_line = 0

    dialogue_finished.emit()
