extends CanvasLayer

signal riddle_solved()
signal riddle_failed()

const RIDDLES: Array[Dictionary] = [
	{
		"q": "1/2 Guardian: Que cae sin hacer ruido y sepulta imperios enteros?",
		"opts": ["El agua del rio", "La arena del tiempo", "La sombra nocturna"],
		"ans": 1,
	},
	{
		"q": "2/2 Guardian: Que reliquia guarda el alma eterna de Aurelia?",
		"opts": ["La Corona Solar", "El Cetro Dorado", "El Corazon de Aurelia"],
		"ans": 2,
	},
]

@onready var question_label: Label = $Panel/Box/QuestionLabel
@onready var feedback_label: Label = $Panel/Box/FeedbackLabel
@onready var option_buttons: Array[Button] = [
	$Panel/Box/Option1,
	$Panel/Box/Option2,
	$Panel/Box/Option3,
]

var _riddle_step: int = 0
var _selected_index: int = 0
var _locked: bool = false


func _ready() -> void:
	visible = false
	for i in range(option_buttons.size()):
		var idx: int = i
		option_buttons[i].pressed.connect(func() -> void: _on_option_selected(idx))
		option_buttons[i].focus_entered.connect(func() -> void: _selected_index = idx)


func _unhandled_input(event: InputEvent) -> void:
	if not visible or _locked:
		return

	if event.is_action_pressed("move_up"):
		_selected_index = posmod(_selected_index - 1, option_buttons.size())
		option_buttons[_selected_index].grab_focus()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("move_down"):
		_selected_index = posmod(_selected_index + 1, option_buttons.size())
		option_buttons[_selected_index].grab_focus()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("action_a"):
		get_viewport().set_input_as_handled()
		_on_option_selected(_selected_index)


func open() -> void:
	_locked = false
	_riddle_step = 0
	visible = true
	get_tree().paused = true
	_load_current_riddle()


func _load_current_riddle() -> void:
	var data: Dictionary = RIDDLES[_riddle_step]
	question_label.text = data["q"]
	feedback_label.text = ""
	var opts: Array = data["opts"]
	for i in range(option_buttons.size()):
		option_buttons[i].text = str(opts[i])
	_selected_index = 0
	option_buttons[0].grab_focus()


func _on_option_selected(index: int) -> void:
	if _locked:
		return

	var correct_idx: int = RIDDLES[_riddle_step]["ans"]
	if index == correct_idx:
		GameManager.play_sfx("switch")
		if _riddle_step + 1 < RIDDLES.size():
			_riddle_step += 1
			_load_current_riddle()
			feedback_label.text = "Bien! Segunda pregunta..."
		else:
			_locked = true
			feedback_label.text = "Sabio! El santuario se abre."
			await get_tree().create_timer(0.5).timeout
			visible = false
			get_tree().paused = false
			riddle_solved.emit()
	else:
		GameManager.damage_player(1)
		feedback_label.text = "Incorrecto! Pierdes 1 corazon."
		riddle_failed.emit()
		if GameManager.hp <= 0:
			visible = false
