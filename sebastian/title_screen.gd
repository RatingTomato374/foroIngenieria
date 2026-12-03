extends Control

signal start_requested()

@onready var play_button: Button = $CenterBox/PlayButton


func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	play_button.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("action_a"):
		_on_play_pressed()


func _on_play_pressed() -> void:
	start_requested.emit()
	GameManager.reset_game()
