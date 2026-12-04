extends Area2D

@export var value: int = 1
@export var coin_id: String = ""


func _get_effective_id() -> String:
	if not coin_id.is_empty():
		return coin_id
	return "%d:%d_%d_%s" % [GameManager.current_screen, roundi(position.x), roundi(position.y), name]


func _ready() -> void:
	if GameManager.has_collected_coin(_get_effective_id()):
		queue_free()
		return
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.collect_coin(_get_effective_id(), value)
		queue_free()
