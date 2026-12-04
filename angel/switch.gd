extends Area2D

signal activated()

const TEXTURE_ON: Texture2D = preload("res://shared/assets/sprites/switch_on.png")

@onready var sprite: Sprite2D = $Sprite2D

var _is_pressed: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if _is_pressed or not body.is_in_group("player"):
		return

	_is_pressed = true
	sprite.texture = TEXTURE_ON
	GameManager.play_sfx("switch")
	activated.emit()
