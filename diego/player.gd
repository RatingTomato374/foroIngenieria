extends CharacterBody2D

@export var speed: float = 200.0

@export var anim: AnimatedSprite2D

# Guarda la última dirección hacia donde miraba el personaje ("down", "up", "left", "right")
var facing_direction: String = "down"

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
