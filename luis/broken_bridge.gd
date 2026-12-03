extends Area2D

## Puente roto interactuable (Luis): arrastra esta escena sobre el puente en screen_2_challenge.tscn.
## Al pulsar Z / Espacio: si hay 3 tablones, repara el puente y elimina el bloqueo.

@onready var broken_sprite: Sprite2D = $BrokenSprite
@onready var blocker: StaticBody2D = $BridgeBlocker


func _ready() -> void:
	if GameManager.bridge_repaired:
		_apply_repaired_state()


func interact() -> void:
	if GameManager.bridge_repaired:
		return
	if GameManager.repair_bridge():
		_apply_repaired_state()


func _apply_repaired_state() -> void:
	broken_sprite.visible = false
	if is_instance_valid(blocker):
		blocker.queue_free()
