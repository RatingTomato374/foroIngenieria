extends Node2D

## Pantalla 11: Camino Secreto A — Cámara de las Arenas (Diego / Avelino).
## Esquiva los picos y el escarabajo guardián para tomar el Tablón #2 en el pedestal izquierdo.

@onready var exit_right: Area2D = $ExitRight


func _ready() -> void:
	exit_right.body_entered.connect(_on_exit_right_body_entered)
	if not GameManager.has_collected_plank("plank_2"):
		GameManager.show_message("Camino Secreto A descubierto!")


func _on_exit_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(1, "SpawnFromLeft")
