extends Area2D

## Enemigo patrullero (escarabajo guardián de Aurelia).
## Patrulla ida y vuelta entre su posición inicial y (posición inicial + move_offset).

@export var move_offset: Vector2 = Vector2(48, 0)
@export var speed: float = 35.0

@onready var sprite: Sprite2D = $Sprite2D

var _start_pos: Vector2
var _end_pos: Vector2
var _going_forward: bool = true


func _ready() -> void:
	_start_pos = global_position
	_end_pos = _start_pos + move_offset
	body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	var target: Vector2 = _end_pos if _going_forward else _start_pos
	var prev_x: float = global_position.x
	global_position = global_position.move_toward(target, speed * delta)

	if absf(global_position.x - prev_x) > 0.01:
		sprite.flip_h = global_position.x < prev_x

	if global_position.distance_to(target) < 1.0:
		_going_forward = not _going_forward


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body.has_method("take_damage"):
		body.take_damage(1)
