extends Control

@onready var title_label: Label = $Panel/Box/ResultTitle
@onready var subtitle_label: Label = $Panel/Box/ResultSubtitle
@onready var stats_label: Label = $Panel/Box/StatsLabel
@onready var retry_button: Button = $Panel/Box/RetryButton


func _ready() -> void:
	visible = false
	retry_button.pressed.connect(_on_retry_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("action_a"):
		get_viewport().set_input_as_handled()
		_on_retry_pressed()


func show_result(is_victory: bool) -> void:
	visible = true
	get_tree().paused = true
	var total: int = int(ceilf(maxf(0.0, GameManager.time_left)))
	var mins: int = floori(float(total) / 60.0)
	var time_str: String = "%02d:%02d" % [mins, total % 60]
	stats_label.text = "Monedas: %d   |   Tiempo: %s" % [GameManager.coins, time_str]

	if is_victory:
		title_label.text = "VICTORIA"
		title_label.add_theme_color_override("font_color", Color("#F5C542"))
		subtitle_label.text = "Recuperaste El Corazon de Aurelia\ny escapaste del templo."
	else:
		title_label.text = "GAME OVER"
		title_label.add_theme_color_override("font_color", Color("#E63946"))
		subtitle_label.text = "Las arenas del tiempo sellaron\nel templo para siempre."

	retry_button.grab_focus()


func _on_retry_pressed() -> void:
	visible = false
	GameManager.reset_game()
