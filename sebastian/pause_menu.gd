extends Control

@onready var resume_button: Button = $Panel/Box/ResumeButton
@onready var restart_button: Button = $Panel/Box/RestartButton
@onready var quit_button: Button = $Panel/Box/QuitButton
@onready var menu_buttons: Array[Button] = [
	$Panel/Box/ResumeButton,
	$Panel/Box/RestartButton,
	$Panel/Box/QuitButton,
]

var _selected_index: int = 0


func _ready() -> void:
	visible = false
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	for i in range(menu_buttons.size()):
		var idx: int = i
		menu_buttons[i].focus_entered.connect(func() -> void: _selected_index = idx)


func _unhandled_input(event: InputEvent) -> void:
	if not GameManager.is_running:
		return

	if event.is_action_pressed("pause"):
		# Evita abrir la pausa encima de otro modal que ya pauso el juego (p. ej. acertijos del Guardian).
		if not visible and get_tree().paused:
			return
		toggle_pause()
		get_viewport().set_input_as_handled()
		return

	if not visible:
		return

	if event.is_action_pressed("move_up"):
		_selected_index = posmod(_selected_index - 1, menu_buttons.size())
		menu_buttons[_selected_index].grab_focus()
		GameManager.play_sfx("click")
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("move_down"):
		_selected_index = posmod(_selected_index + 1, menu_buttons.size())
		menu_buttons[_selected_index].grab_focus()
		GameManager.play_sfx("click")
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("action_a"):
		get_viewport().set_input_as_handled()
		menu_buttons[_selected_index].pressed.emit()


func toggle_pause() -> void:
	visible = not visible
	get_tree().paused = visible
	GameManager.play_sfx("click")
	if visible:
		_selected_index = 0
		resume_button.grab_focus()


func _on_resume_pressed() -> void:
	visible = false
	get_tree().paused = false
	GameManager.play_sfx("click")


func _on_restart_pressed() -> void:
	visible = false
	get_tree().paused = false
	GameManager.reset_game()


func _on_quit_pressed() -> void:
	get_tree().quit()
