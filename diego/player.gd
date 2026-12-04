extends CharacterBody2D

@export var speed: float = 100.0
@export var invincibility_duration: float = 1.0
@export var anim: AnimatedSprite2D

@onready var placeholder: ColorRect = $Placeholder
@onready var interact_area: Area2D = $InteractArea

# Guarda la última dirección hacia donde miraba el personaje ("down", "up", "left", "right")
var facing_direction: String = "down"
var _is_invincible: bool = false


func _ready() -> void:
	if anim != null and placeholder != null:
		placeholder.visible = false


func _physics_process(_delta: float) -> void:
	# 1. Leer movimiento en las 4 direcciones
	var input_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_vector * speed
	move_and_slide()

	# 2. Actualizar dirección y apariencia
	if velocity.length() > 0.0:
		_update_facing_direction(input_vector)
		_play_walk_animation()
	else:
		_play_idle_animation()

	# 3. Interactuar con NPC / objetos (Espacio / Z / J)
	if Input.is_action_just_pressed("action_a"):
		_try_interact()


func _try_interact() -> void:
	if interact_area == null:
		return
	for area in interact_area.get_overlapping_areas():
		if area.has_method("interact"):
			area.interact()
			return


func take_damage(amount: int = 1) -> void:
	if _is_invincible or amount <= 0:
		return

	GameManager.damage_player(amount)
	_start_invincibility()


func _start_invincibility() -> void:
	_is_invincible = true
	var elapsed: float = 0.0
	var blink_step: float = 0.1
	while elapsed < invincibility_duration and is_inside_tree():
		modulate.a = 0.35 if int(elapsed / blink_step) % 2 == 0 else 1.0
		await get_tree().create_timer(blink_step).timeout
		elapsed += blink_step
	modulate.a = 1.0
	_is_invincible = false


func _update_facing_direction(dir: Vector2) -> void:
	# Prioriza el eje con mayor movimiento (útil para diagonales)
	if abs(dir.x) > abs(dir.y):
		if dir.x < 0.0:
			facing_direction = "left"
		else:
			facing_direction = "right"
	else:
		if dir.y < 0.0:
			facing_direction = "up"
		else:
			facing_direction = "down"


func _play_walk_animation() -> void:
	if anim == null:
		return
	match facing_direction:
		"down":
			anim.flip_h = false
			anim.play("volver")
		"up":
			anim.flip_h = false
			anim.play("correr")
		"left":
			anim.flip_h = false
			anim.play("correr_izquierda")
		"right":
			anim.flip_h = false
			anim.play("correr_derecha")


func _play_idle_animation() -> void:
	if anim == null:
		return
	match facing_direction:
		"down":
			anim.flip_h = false
			anim.play("volver")
		"up":
			anim.flip_h = false
			anim.play("idle")
		"left":
			anim.flip_h = false
			anim.play("idle_izquierda")
		"right":
			anim.flip_h = false
			anim.play("idle_derecha")
