extends Control

signal start_requested()

@onready var play_button: Button = $CenterBox/Buttons/PlayButton
@onready var quit_button: Button = $CenterBox/Buttons/QuitButton


func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	play_button.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("move_left"):
		play_button.grab_focus()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("move_right"):
		quit_button.grab_focus()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("action_a"):
		get_viewport().set_input_as_handled()
		if quit_button.has_focus():
			_on_quit_pressed()
		else:
			_on_play_pressed()


func _on_play_pressed() -> void:
	start_requested.emit()
	GameManager.reset_game()


func _on_quit_pressed() -> void:
	get_tree().quit()
