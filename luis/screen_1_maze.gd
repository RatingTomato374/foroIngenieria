extends Node2D

## Pantalla 1: El Laberinto Central (Luis Angel).
## Conecta con: arriba (Puente/Guardián), izquierda (Secreto A) y derecha (Secreto B).

@onready var exit_top: Area2D = $ExitTop
@onready var exit_left: Area2D = $ExitLeft
@onready var exit_right: Area2D = $ExitRight

func _ready() -> void:
	exit_top.body_entered.connect(_on_exit_top_body_entered)
	exit_left.body_entered.connect(_on_exit_left_body_entered)
	exit_right.body_entered.connect(_on_exit_right_body_entered)
	if GameManager.planks == 0 and not GameManager.bridge_repaired:
		GameManager.show_message("La entrada se sello! Junta 3 tablones.")


func _on_exit_top_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(2, "SpawnPoint")


func _on_exit_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(11, "SpawnPoint")


func _on_exit_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(12, "SpawnPoint")
