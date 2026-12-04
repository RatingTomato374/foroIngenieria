extends Node2D

## Pantalla 2: El Puente Roto y El Desafío del Guardián (Luis Angel).
## Repara el puente con los 3 tablones, cruza la fosa y resuelve los acertijos del Guardián.

const CHEST_OPEN_TEXTURE: Texture2D = preload("res://shared/assets/sprites/chest_open.png")

@onready var guardian: Area2D = $GuardianNPC
@onready var chest: Sprite2D = $Chest
@onready var exit_blocker: StaticBody2D = $ExitBlocker
@onready var exit_area: Area2D = $ExitArea
@onready var back_area: Area2D = $BackArea
@onready var dialog_box: CanvasLayer = $DialogBox


func _ready() -> void:
	guardian.interacted.connect(_on_guardian_interacted)
	dialog_box.riddle_solved.connect(_on_riddle_solved)
	exit_area.body_entered.connect(_on_exit_area_body_entered)
	back_area.body_entered.connect(_on_back_area_body_entered)

	if GameManager.guardian_solved:
		guardian.mark_solved()
		chest.texture = CHEST_OPEN_TEXTURE
		if is_instance_valid(exit_blocker):
			exit_blocker.queue_free()
	elif not GameManager.bridge_repaired:
		if GameManager.planks >= GameManager.PLANKS_REQUIRED:
			GameManager.show_message("Pulsa Z o Espacio frente al puente!")
		else:
			GameManager.show_message("Puente roto! Necesitas %d/%d tablones." % [GameManager.planks, GameManager.PLANKS_REQUIRED])


func _on_guardian_interacted() -> void:
	dialog_box.open()


func _on_riddle_solved() -> void:
	if GameManager.guardian_solved:
		return
	GameManager.guardian_solved = true
	guardian.mark_solved()
	chest.texture = CHEST_OPEN_TEXTURE
	GameManager.add_coin(5)
	GameManager.play_sfx("door")
	GameManager.show_message("Puerta del Santuario abierta!")
	if is_instance_valid(exit_blocker):
		exit_blocker.queue_free()


func _on_exit_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(3, "SpawnPoint")


func _on_back_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.go_to_screen(1, "SpawnFromTop")
