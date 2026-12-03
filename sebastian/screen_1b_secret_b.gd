extends Node2D

## Pantalla 12: Camino Secreto B (Sebastian).
## Cuarto lateral a la derecha del Laberinto: activar Switch1 quita Barrier para recoger Tablón #3.

@onready var exit_left: Area2D = $ExitLeft
@onready var switch_1: Area2D = $Switch1
@onready var barrier: StaticBody2D = $Barrier


func _ready() -> void:
	exit_left.body_entered.connect(_on_exit_left_body_entered)
	switch_1.activated.connect(_on_switch_activated)


func _on_switch_activated() -> void:
	GameManager.play_sfx("door")
	if is_instance_valid(barrier):
		barrier.queue_free()


func _on_exit_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(1, "SpawnFromRight")
