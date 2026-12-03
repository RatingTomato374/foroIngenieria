extends Area2D

const TEXTURE_OFF: Texture2D = preload("res://shared/assets/sprites/spikes_off.png")
const TEXTURE_ON: Texture2D = preload("res://shared/assets/sprites/spikes_on.png")

@export var toggle_interval: float = 1.5
@export var start_active: bool = false

@onready var sprite: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer

var is_active: bool = false


func _ready() -> void:
	is_active = start_active
	_update_visual()
	timer.wait_time = toggle_interval
	timer.timeout.connect(_on_timer_timeout)
	body_entered.connect(_on_body_entered)


func _on_timer_timeout() -> void:
	is_active = not is_active
	_update_visual()
	if is_active:
		for body in get_overlapping_bodies():
			_damage_if_player(body)


func _on_body_entered(body: Node2D) -> void:
	if is_active:
		_damage_if_player(body)


func _damage_if_player(body: Node2D) -> void:
	if body.is_in_group("player") and body.has_method("take_damage"):
		body.take_damage(1)


func _update_visual() -> void:
	sprite.texture = TEXTURE_ON if is_active else TEXTURE_OFF
