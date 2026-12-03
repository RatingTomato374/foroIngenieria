extends Node2D

## Pantalla 0: Lobby / Entrada Sellada del Templo (Diego / Avelino).
## Pinta el lobby en TileMapLayer (y = 16..239) con la puerta sellada abajo, antorchas y decoración.

@onready var exit_area: Area2D = $ExitArea


func _ready() -> void:
	exit_area.body_entered.connect(_on_exit_area_body_entered)
	GameManager.show_message("La entrada se sello! Busca El Corazon.")


func _on_exit_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(1, "SpawnPoint")
