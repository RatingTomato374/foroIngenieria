extends Node2D

## Pantalla 3: El Santuario del Corazón (Angel Francisco).
## Al activar Switch1 y Switch2, desaparece Barrier y se puede tomar El Corazón de Aurelia.

@onready var switch_1: Area2D = $Switch1
@onready var switch_2: Area2D = $Switch2
@onready var barrier: StaticBody2D = $Barrier

var _switches_active: int = 0


func _ready() -> void:
	switch_1.activated.connect(_on_switch_activated)
	switch_2.activated.connect(_on_switch_activated)
	GameManager.show_message("Activa los 2 interruptores del Santuario!")


func _on_switch_activated() -> void:
	_switches_active += 1
	if _switches_active < 2:
		GameManager.show_message("Interruptor 1/2 activado!")
	elif is_instance_valid(barrier):
		GameManager.play_sfx("door")
		GameManager.show_message("Barrera abierta! Toma El Corazon!")
		barrier.queue_free()
