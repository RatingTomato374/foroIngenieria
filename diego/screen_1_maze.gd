extends Node2D

## Pantalla 1: El Laberinto del Templo (Diego / Avelino).
## Pinta el mapa en TileMapLayer (y = 16..239) dejando y = 0..15 libre para el HUD.
## Agrega monedas y picos dentro de Objects, y 2 caminos secretos (A y B).

@onready var exit_area: Area2D = $ExitArea


func _ready() -> void:
	exit_area.body_entered.connect(_on_exit_area_body_entered)


func _on_exit_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(2)
