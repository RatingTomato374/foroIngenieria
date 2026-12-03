extends Node2D

## Pantalla 11: Camino Secreto A (Diego / Avelino).
## Cuarto lateral a la izquierda del Laberinto con trampas y el Tablón #2.

@onready var exit_right: Area2D = $ExitRight


func _ready() -> void:
	exit_right.body_entered.connect(_on_exit_right_body_entered)


func _on_exit_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(1, "SpawnFromLeft")
