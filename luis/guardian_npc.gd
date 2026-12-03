extends Area2D

signal interacted()

@onready var question_icon: Sprite2D = $QuestionIcon

var _is_solved: bool = false


func interact() -> void:
	if _is_solved:
		return
	interacted.emit()


func mark_solved() -> void:
	_is_solved = true
	question_icon.visible = false
