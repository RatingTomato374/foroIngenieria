extends Area2D

## Tablón de madera recolectable (para reparar el puente de Pantalla 2).
## Cambia plank_id en el Inspector para cada tablón ("plank_1", "plank_2", "plank_3").

@export var plank_id: String = "plank_1"


func _ready() -> void:
	if GameManager.has_collected_plank(plank_id):
		queue_free()
		return
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.add_plank(1, plank_id)
		queue_free()
