extends CanvasLayer

signal riddle_solved()
signal riddle_failed()

@export_multiline var question_text: String = "Guardian: Que corre sin pies por el templo y si se agota te sepulta?"
@export var options: Array[String] = [
	"El agua del rio",
	"La arena del tiempo",
	"El viento nocturno",
]
@export var correct_index: int = 1

@onready var question_label: Label = $Panel/Box/QuestionLabel
@onready var feedback_label: Label = $Panel/Box/FeedbackLabel
@onready var option_buttons: Array[Button] = [
	$Panel/Box/Option1,
	$Panel/Box/Option2,
	$Panel/Box/Option3,
]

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
	_selected_index = 0
	question_label.text = question_text
	feedback_label.text = ""
	for i in range(option_buttons.size()):
		option_buttons[i].text = options[i] if i < options.size() else "Opcion %d" % (i + 1)

	visible = true
	get_tree().paused = true
	option_buttons[0].grab_focus()


func _on_option_selected(index: int) -> void:
	if _locked:
		return

	if index == correct_index:
		_locked = true
		feedback_label.text = "Correcto! El paso se abre."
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
