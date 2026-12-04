extends Area2D

## Puente roto interactuable (Luis Angel).
## Al pulsar Z / Espacio: si hay 3 tablones, construye el puente de madera sobre la fosa.

@onready var broken_visuals: Node2D = $BrokenVisuals
@onready var repaired_visuals: Node2D = $RepairedVisuals
@onready var blocker: StaticBody2D = $BridgeBlocker


func _ready() -> void:
	repaired_visuals.visible = false
	if GameManager.bridge_repaired:
		_apply_repaired_state()


func interact() -> void:
	if GameManager.bridge_repaired:
		return
	if GameManager.repair_bridge():
		_apply_repaired_state()


func _apply_repaired_state() -> void:
	broken_visuals.visible = false
	repaired_visuals.visible = true
	if is_instance_valid(blocker):
		blocker.queue_free()
