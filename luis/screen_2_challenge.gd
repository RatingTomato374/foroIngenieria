extends Node2D

## Pantalla 2: El Desafío del Guardián (Luis Angel).
## Pinta el camino, la fosa (colisión Layer 1) y el puente en TileMapLayer.

const CHEST_OPEN_TEXTURE: Texture2D = preload("res://shared/assets/sprites/chest_open.png")

@onready var guardian: Area2D = $GuardianNPC
@onready var chest: Sprite2D = $Chest
@onready var exit_blocker: StaticBody2D = $ExitBlocker
@onready var exit_area: Area2D = $ExitArea
@onready var dialog_box: CanvasLayer = $DialogBox


func _ready() -> void:
	guardian.interacted.connect(_on_guardian_interacted)
	dialog_box.riddle_solved.connect(_on_riddle_solved)
	exit_area.body_entered.connect(_on_exit_area_body_entered)


func _on_guardian_interacted() -> void:
	dialog_box.open()


func _on_riddle_solved() -> void:
	guardian.mark_solved()
	chest.texture = CHEST_OPEN_TEXTURE
	GameManager.add_coin(5)
	if is_instance_valid(exit_blocker):
		exit_blocker.queue_free()


func _on_exit_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(3)
