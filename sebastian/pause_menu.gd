extends Control

@onready var resume_button: Button = $Panel/Box/ResumeButton
@onready var restart_button: Button = $Panel/Box/RestartButton


func _ready() -> void:
	visible = false
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if not GameManager.is_running:
		return
	if event.is_action_pressed("pause"):
		toggle_pause()
		get_viewport().set_input_as_handled()


func toggle_pause() -> void:
	visible = not visible
	get_tree().paused = visible
	if visible:
		resume_button.grab_focus()


func _on_resume_pressed() -> void:
	visible = false
	get_tree().paused = false


func _on_restart_pressed() -> void:
	visible = false
	GameManager.reset_game()
