extends Control

@onready var resume_button: Button = find_child("ResumeButton", true, false)
@onready var restart_button: Button = find_child("RestartButton", true, false)
@onready var quit_button: Button = find_child("QuitButton", true, false)


func _ready() -> void:
	visible = false
	if resume_button:
		resume_button.pressed.connect(_on_resume_pressed)
	if restart_button:
		restart_button.pressed.connect(_on_restart_pressed)
	if quit_button:
		quit_button.pressed.connect(_on_quit_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if "is_running" in GameManager and not GameManager.is_running:
		return
	if event.is_action_pressed("pause"):
		toggle_pause()
		get_viewport().set_input_as_handled()


func toggle_pause() -> void:
	visible = not visible
	get_tree().paused = visible
	if visible and resume_button:
		resume_button.grab_focus()


func _on_resume_pressed() -> void:
	visible = false
	get_tree().paused = false


func _on_restart_pressed() -> void:
	visible = false
	get_tree().paused = false
	GameManager.reset_game()


func _on_quit_pressed() -> void:
	get_tree().quit()
