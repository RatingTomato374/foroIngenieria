extends Node2D

## Pantalla 3: El Santuario del Corazón (Angel Francisco).
## Pinta las paredes y el pedestal en TileMapLayer (y = 16..239).
## Al activar Switch1 y Switch2, desaparece Barrier y se puede tomar HeartRelic.

@onready var switch_1: Area2D = $Switch1
@onready var switch_2: Area2D = $Switch2
@onready var barrier: StaticBody2D = $Barrier

var _switches_active: int = 0


func _ready() -> void:
	switch_1.activated.connect(_on_switch_activated)
	switch_2.activated.connect(_on_switch_activated)


func _on_switch_activated() -> void:
	_switches_active += 1
	if _switches_active >= 2 and is_instance_valid(barrier):
		barrier.queue_free()
