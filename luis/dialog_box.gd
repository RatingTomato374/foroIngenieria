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


func _ready() -> void:
	visible = false
	for i in range(option_buttons.size()):
		var idx: int = i
		option_buttons[i].pressed.connect(func() -> void: _on_option_selected(idx))


func open() -> void:
	question_label.text = question_text
	feedback_label.text = ""
	for i in range(option_buttons.size()):
		option_buttons[i].text = options[i] if i < options.size() else "Opcion %d" % (i + 1)

	visible = true
	get_tree().paused = true
	option_buttons[0].grab_focus()


func _on_option_selected(index: int) -> void:
	if index == correct_index:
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
