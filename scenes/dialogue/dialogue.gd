
extends Control

signal dialogue_finished
signal choice_made(choice_text: String)

@onready var speaker_label: Label = $Panel/VBoxContainer/SpeakerLabel
@onready var dialogue_label: Label = $Panel/VBoxContainer/DialogueLabel
@onready var continue_button: Button = $Panel/VBoxContainer/ContinueButton
@onready var choices_container: VBoxContainer = $Panel/VBoxContainer/ChoicesContainer

var dialogue_lines: Array[Dictionary] = []
var current_index: int = 0


func _ready() -> void:
    continue_button.pressed.connect(_on_continue_pressed)
    hide()


func start_dialogue(lines: Array[Dictionary]) -> void:
    dialogue_lines = lines
    current_index = 0
    show()
    show_current_entry()


func show_current_entry() -> void:
    clear_choices()

    if current_index >= dialogue_lines.size():
        finish_dialogue()
        return

    var entry = dialogue_lines[current_index]

    speaker_label.text = entry.get("speaker", "")
    dialogue_label.text = entry.get("text", "")

    if entry.get("type", "line") == "choice":
        continue_button.hide()

        for option in entry.get("options", []):
            var button := Button.new()
            button.text = option["text"]
            choices_container.add_child(button)

            button.pressed.connect(
                _on_choice_pressed.bind(option)
            )
    else:
        continue_button.show()


func _on_continue_pressed() -> void:
    current_index += 1
    show_current_entry()


func _on_choice_pressed(option: Dictionary) -> void:
    choice_made.emit(option["text"])
    current_index = option["next"]
    show_current_entry()


func clear_choices() -> void:
    for child in choices_container.get_children():
        child.queue_free()


func finish_dialogue() -> void:
    hide()
    dialogue_lines.clear()
    dialogue_finished.emit()
