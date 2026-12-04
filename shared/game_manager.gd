extends Node

## Autoload global del proyecto ("El Corazón de Aurelia").
## Soporta 6 pantallas:
##   0  = Lobby (Entrada del Templo)
##   1  = Laberinto Central
##   11 = Camino Secreto A
##   12 = Camino Secreto B
##   2  = Puente Roto y Guardián
##   3  = Santuario del Corazón

signal hp_changed(new_hp: int)
signal coins_changed(new_coins: int)
signal planks_changed(new_planks: int)
signal bridge_repaired_changed(is_repaired: bool)
signal time_changed(seconds_left: float)
signal screen_requested(screen_number: int)
signal message_requested(text: String)
signal sfx_requested(sfx_name: String)
signal victory()
signal game_over()

const MAX_HP: int = 3
const INITIAL_TIME: float = 180.0
const PLANKS_REQUIRED: int = 3
const HEAL_COST: int = 3

var hp: int = MAX_HP
var coins: int = 0
var planks: int = 0
var collected_planks: Dictionary = {}
var collected_coins: Dictionary = {}
var bridge_repaired: bool = false
var guardian_solved: bool = false
var time_left: float = INITIAL_TIME
var current_screen: int = 0
var next_spawn_name: String = "SpawnPoint"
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


func _unhandled_input(event: InputEvent) -> void:
	if not is_running or get_tree().paused:
		return
	if event.is_action_pressed("action_b"):
		try_heal_with_coins()
		get_viewport().set_input_as_handled()


func reset_game() -> void:
	get_tree().paused = false
	hp = MAX_HP
	coins = 0
	planks = 0
	collected_planks.clear()
	collected_coins.clear()
	bridge_repaired = false
	guardian_solved = false
	time_left = INITIAL_TIME
	current_screen = 0
	next_spawn_name = "SpawnPoint"
	_last_emitted_second = int(INITIAL_TIME)
	is_running = true

	hp_changed.emit(hp)
	coins_changed.emit(coins)
	planks_changed.emit(planks)
	bridge_repaired_changed.emit(bridge_repaired)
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
	elif coins >= HEAL_COST:
		show_message("X/Shift: +1 corazon (%d monedas)" % HEAL_COST)


func try_heal_with_coins() -> bool:
	if not is_running:
		return false
	if hp >= MAX_HP:
		show_message("Corazones llenos (%d/%d)!" % [hp, MAX_HP])
		play_sfx("click")
		return false
	if coins < HEAL_COST:
		show_message("Faltan monedas para curar (%d/%d)" % [coins, HEAL_COST])
		play_sfx("click")
		return false

	coins -= HEAL_COST
	hp = mini(MAX_HP, hp + 1)
	coins_changed.emit(coins)
	hp_changed.emit(hp)
	play_sfx("heal")
	show_message("+1 Corazon! (-%d monedas)" % HEAL_COST)
	return true


func add_coin(amount: int = 1) -> void:
	if amount <= 0:
		return

	coins += amount
	coins_changed.emit(coins)


func collect_coin(coin_id: String, amount: int = 1) -> void:
	if not coin_id.is_empty():
		if collected_coins.has(coin_id):
			return
		collected_coins[coin_id] = true
	add_coin(amount)


func has_collected_coin(coin_id: String) -> bool:
	return not coin_id.is_empty() and collected_coins.has(coin_id)


func add_plank(amount: int = 1, plank_id: String = "") -> void:
	if amount <= 0:
		return
	if not plank_id.is_empty():
		if collected_planks.has(plank_id):
			return
		collected_planks[plank_id] = true

	planks = mini(PLANKS_REQUIRED, planks + amount)
	planks_changed.emit(planks)
	play_sfx("coin")
	if planks >= PLANKS_REQUIRED:
		show_message("Tablones listos (%d/%d)! Repara el puente." % [planks, PLANKS_REQUIRED])
	else:
		show_message("Tablon encontrado (%d/%d)" % [planks, PLANKS_REQUIRED])


func has_collected_plank(plank_id: String) -> bool:
	return not plank_id.is_empty() and collected_planks.has(plank_id)


func repair_bridge() -> bool:
	if bridge_repaired:
		return true
	if planks < PLANKS_REQUIRED:
		show_message("Faltan tablones (%d/%d). Busca en el laberinto." % [planks, PLANKS_REQUIRED])
		play_sfx("click")
		return false

	bridge_repaired = true
	bridge_repaired_changed.emit(true)
	play_sfx("door")
	show_message("Puente reparado! Habla con el Guardian.")
	return true


func go_to_screen(screen_number: int, spawn_name: String = "SpawnPoint") -> void:
	if not is_running:
		return

	current_screen = screen_number
	next_spawn_name = spawn_name
	screen_requested.emit(current_screen)


func show_message(text: String) -> void:
	message_requested.emit(text)


func win_game() -> void:
	if not is_running:
		return

	is_running = false
	victory.emit()


func play_sfx(sfx_name: String) -> void:
	sfx_requested.emit(sfx_name)
