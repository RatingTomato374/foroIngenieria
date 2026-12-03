extends Node2D

## Escena principal de integración ("El Corazón de Aurelia").
## Carga las 3 pantallas y spawnea al jugador en cada SpawnPoint.

const PLAYER_SCENE_PATH: String = "res://diego/player.tscn"
const SCREEN_PATHS: Dictionary = {
	1: "res://diego/screen_1_maze.tscn",
	2: "res://luis/screen_2_challenge.tscn",
	3: "res://angel/screen_3_sanctuary.tscn",
}

@onready var world: Node2D = $World
@onready var hud: Control = $UI/HUD
@onready var title_screen: Control = $UI/TitleScreen
@onready var pause_menu: Control = $UI/PauseMenu
@onready var end_screen: Control = $UI/EndScreen
@onready var bgm_player: AudioStreamPlayer = $BgmPlayer
@onready var sfx_player: AudioStreamPlayer = $SfxPlayer

var _current_screen_node: Node = null
var _player_node: Node2D = null


func _ready() -> void:
	GameManager.screen_requested.connect(_on_screen_requested)
	GameManager.victory.connect(_on_victory)
	GameManager.game_over.connect(_on_game_over)
	GameManager.coins_changed.connect(_on_coins_changed)
	GameManager.hp_changed.connect(_on_hp_changed)

	hud.visible = false
	title_screen.visible = true
	pause_menu.visible = false
	end_screen.visible = false

	_try_start_bgm()


func _on_screen_requested(screen_number: int) -> void:
	title_screen.visible = false
	pause_menu.visible = false
	end_screen.visible = false
	hud.visible = true
	call_deferred("_load_screen", screen_number)


func _load_screen(screen_number: int) -> void:
	if is_instance_valid(_current_screen_node):
		_current_screen_node.queue_free()
		_current_screen_node = null
	if is_instance_valid(_player_node):
		_player_node.queue_free()
		_player_node = null

	var path: String = SCREEN_PATHS.get(screen_number, "")
	if path.is_empty() or not ResourceLoader.exists(path):
		push_warning("Pantalla %d no encontrada en %s" % [screen_number, path])
		return

	var screen_scene: PackedScene = load(path)
	_current_screen_node = screen_scene.instantiate()
	world.add_child(_current_screen_node)

	if ResourceLoader.exists(PLAYER_SCENE_PATH):
		var player_scene: PackedScene = load(PLAYER_SCENE_PATH)
		_player_node = player_scene.instantiate()
		var spawn: Node2D = _current_screen_node.get_node_or_null("SpawnPoint")
		_player_node.position = spawn.global_position if spawn else Vector2(128, 208)
		world.add_child(_player_node)


func _on_victory() -> void:
	_play_sfx("res://shared/assets/audio/sfx_win.wav")
	end_screen.show_result(true)


func _on_game_over() -> void:
	_play_sfx("res://shared/assets/audio/sfx_gameover.wav")
	end_screen.show_result(false)


func _on_coins_changed(new_coins: int) -> void:
	if new_coins > 0:
		_play_sfx("res://shared/assets/audio/sfx_coin.wav")


func _on_hp_changed(new_hp: int) -> void:
	if new_hp < GameManager.MAX_HP and new_hp > 0:
		_play_sfx("res://shared/assets/audio/sfx_damage.wav")


func _try_start_bgm() -> void:
	var bgm_path: String = "res://shared/assets/audio/bgm_temple.ogg"
	if ResourceLoader.exists(bgm_path):
		bgm_player.stream = load(bgm_path)
		bgm_player.play()


func _play_sfx(path: String) -> void:
	if ResourceLoader.exists(path):
		sfx_player.stream = load(path)
		sfx_player.play()
