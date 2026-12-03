extends Node

## Autoload global del proyecto ("El Corazón de Aurelia").
## Contrato compartido entre los 4 bloques (ver README.md).

signal hp_changed(new_hp: int)
signal coins_changed(new_coins: int)
signal time_changed(seconds_left: float)
signal screen_requested(screen_number: int)
signal victory()
signal game_over()
signal sfx_requested(sfx_name: String)

const MAX_HP: int = 3
const INITIAL_TIME: float = 180.0

var hp: int = MAX_HP
var coins: int = 0
var time_left: float = INITIAL_TIME
var current_screen: int = 1
var is_running: bool = false

var _last_emitted_second: int = int(INITIAL_TIME)


func _process(delta: float) -> void:
	if not is_running:
		return

	time_left = maxf(0.0, time_left - delta)
	var current_second: int = int(ceilf(time_left))
	if current_second != _last_emitted_second:
		_last_emitted_second = current_second
		time_changed.emit(time_left)

	if time_left <= 0.0:
		is_running = false
		game_over.emit()


func reset_game() -> void:
	get_tree().paused = false
	hp = MAX_HP
	coins = 0
	time_left = INITIAL_TIME
	current_screen = 1
	_last_emitted_second = int(INITIAL_TIME)
	is_running = true

	hp_changed.emit(hp)
	coins_changed.emit(coins)
	time_changed.emit(time_left)
	screen_requested.emit(current_screen)


func damage_player(amount: int = 1) -> void:
	if not is_running or amount <= 0:
		return

	hp = maxi(0, hp - amount)
	hp_changed.emit(hp)

	if hp <= 0:
		is_running = false
		game_over.emit()


func add_coin(amount: int = 1) -> void:
	if amount <= 0:
		return

	coins += amount
	coins_changed.emit(coins)


func go_to_screen(screen_number: int) -> void:
	if not is_running:
		return

	current_screen = clampi(screen_number, 1, 3)
	screen_requested.emit(current_screen)


func win_game() -> void:
	if not is_running:
		return

	is_running = false
	victory.emit()


func play_sfx(sfx_name: String) -> void:
	sfx_requested.emit(sfx_name)
