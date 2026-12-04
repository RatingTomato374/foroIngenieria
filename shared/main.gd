extends Node2D

## Escena principal de integración ("El Corazón de Aurelia").
## Carga cualquiera de las 6 pantallas, spawnea a Kami en el Marker2D indicado y controla UI + Audio.

const PLAYER_SCENE_PATH: String = "res://diego/player.tscn"
const SCREEN_PATHS: Dictionary = {
	0: ["res://diego/screen_0_lobby.tscn", "res://luis/screen_1_maze.tscn"],
	1: ["res://luis/screen_1_maze.tscn"],
	11: ["res://diego/screen_1a_secret_a.tscn"],
	12: ["res://sebastian/screen_1b_secret_b.tscn"],
	2: ["res://luis/screen_2_challenge.tscn"],
	3: ["res://angel/screen_3_sanctuary.tscn"],
}
const BGM_PATH: String = "res://shared/assets/audio/bgm_temple.ogg"
const SFX_MAP: Dictionary = {
	"coin": {"path": "res://shared/assets/audio/sfx_coin.wav", "pitch": 1.0},
	"damage": {"path": "res://shared/assets/audio/sfx_damage.wav", "pitch": 1.0},
	"switch": {"path": "res://shared/assets/audio/sfx_switch.wav", "pitch": 1.0},
	"click": {"path": "res://shared/assets/audio/sfx_click.wav", "pitch": 1.0},
	"door": {"path": "res://shared/assets/audio/sfx_win.wav", "pitch": 0.9},
	"heal": {"path": "res://shared/assets/audio/sfx_win.wav", "pitch": 1.25},
	"win": {"path": "res://shared/assets/audio/sfx_win.wav", "pitch": 1.1},
	"gameover": {"path": "res://shared/assets/audio/sfx_damage.wav", "pitch": 0.6},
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
var _prev_coins: int = 0
var _prev_hp: int = GameManager.MAX_HP


func _ready() -> void:
	GameManager.screen_requested.connect(_on_screen_requested)
	GameManager.victory.connect(_on_victory)
	GameManager.game_over.connect(_on_game_over)
	GameManager.coins_changed.connect(_on_coins_changed)
	GameManager.hp_changed.connect(_on_hp_changed)
	GameManager.sfx_requested.connect(_play_sfx_by_name)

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
	if screen_number == 0:
		_play_sfx_by_name("click")
	else:
		_play_sfx_by_name("door")
	call_deferred("_load_screen", screen_number)


func _resolve_screen_path(screen_number: int) -> String:
	var candidates: Array = SCREEN_PATHS.get(screen_number, [])
	for candidate in candidates:
		if ResourceLoader.exists(candidate):
			return candidate
	return ""


func _load_screen(screen_number: int) -> void:
	if is_instance_valid(_current_screen_node):
		_current_screen_node.queue_free()
		_current_screen_node = null
	if is_instance_valid(_player_node):
		_player_node.queue_free()
		_player_node = null

	var path: String = _resolve_screen_path(screen_number)
	if path.is_empty():
		push_warning("Pantalla %d no encontrada." % screen_number)
		return

	var screen_scene: PackedScene = load(path)
	_current_screen_node = screen_scene.instantiate()
	world.add_child(_current_screen_node)

	if ResourceLoader.exists(PLAYER_SCENE_PATH):
		var player_scene: PackedScene = load(PLAYER_SCENE_PATH)
		_player_node = player_scene.instantiate()
		var spawn: Node2D = _current_screen_node.get_node_or_null(GameManager.next_spawn_name)
		if spawn == null:
			spawn = _current_screen_node.get_node_or_null("SpawnPoint")
		_player_node.position = spawn.global_position if spawn else Vector2(128, 208)
		world.add_child(_player_node)


func _on_victory() -> void:
	_play_sfx_by_name("win")
	end_screen.show_result(true)


func _on_game_over() -> void:
	_play_sfx_by_name("gameover")
	end_screen.show_result(false)


func _on_coins_changed(new_coins: int) -> void:
	if new_coins > _prev_coins:
		_play_sfx_by_name("coin")
	_prev_coins = new_coins


func _on_hp_changed(new_hp: int) -> void:
	if new_hp < _prev_hp and new_hp > 0:
		_play_sfx_by_name("damage")
	_prev_hp = new_hp


func _try_start_bgm() -> void:
	if not ResourceLoader.exists(BGM_PATH):
		return
	var stream: AudioStream = load(BGM_PATH)
	if stream is AudioStreamOggVorbis:
		stream.loop = true
	bgm_player.stream = stream
	bgm_player.volume_db = -6.0
	bgm_player.finished.connect(bgm_player.play)
	bgm_player.play()


func _play_sfx_by_name(sfx_name: String) -> void:
	if not SFX_MAP.has(sfx_name):
		return
	var entry: Dictionary = SFX_MAP[sfx_name]
	var path: String = entry["path"]
	if not ResourceLoader.exists(path):
		return
	sfx_player.stream = load(path)
	sfx_player.pitch_scale = entry.get("pitch", 1.0)
	sfx_player.play()
