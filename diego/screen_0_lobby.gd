extends Node2D

## Pantalla 0: Lobby — Entrada al Templo de Aurelia (Diego / Avelino).
## Sube por el sendero del bosque hasta la puerta oscura del templo para entrar al Laberinto.

@onready var exit_area: Area2D = $ExitArea


func _ready() -> void:
	exit_area.body_entered.connect(_on_exit_area_body_entered)
	GameManager.show_message("Entra al Templo de las Arenas Perdidas!")


func _on_exit_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(1, "SpawnPoint")
