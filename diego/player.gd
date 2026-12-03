extends CharacterBody2D

## Jugador (Avelino): pon tu sprite en el nodo Sprite2D.
## Cuando Sprite2D tenga una textura asignada, Placeholder se oculta solo.

@export var speed: float = 70.0
@export var invincibility_duration: float = 1.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var placeholder: ColorRect = $Placeholder
@onready var interact_area: Area2D = $InteractArea

var _is_invincible: bool = false


func _ready() -> void:
	if sprite.texture != null:
		placeholder.visible = false


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()

	if Input.is_action_just_pressed("action_a"):
		_try_interact()


func _try_interact() -> void:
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
 
