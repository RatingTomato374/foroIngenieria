extends Control

const HEART_FULL: Texture2D = preload("res://shared/assets/sprites/hud_heart.png")
const HEART_EMPTY: Texture2D = preload("res://shared/assets/sprites/hud_heart_empty.png")

@onready var hearts: Array[TextureRect] = [
	$Bar/Left/Heart1,
	$Bar/Left/Heart2,
	$Bar/Left/Heart3,
]
@onready var coins_label: Label = $Bar/Center/CoinsLabel
@onready var screen_label: Label = $Bar/ScreenLabel
@onready var time_label: Label = $Bar/TimeLabel


func _ready() -> void:
	GameManager.hp_changed.connect(_on_hp_changed)
	GameManager.coins_changed.connect(_on_coins_changed)
	GameManager.time_changed.connect(_on_time_changed)
	GameManager.screen_requested.connect(_on_screen_changed)
	_refresh_all()


func _refresh_all() -> void:
	_on_hp_changed(GameManager.hp)
	_on_coins_changed(GameManager.coins)
	_on_time_changed(GameManager.time_left)
	_on_screen_changed(GameManager.current_screen)


func _on_hp_changed(new_hp: int) -> void:
	for i in range(hearts.size()):
		hearts[i].texture = HEART_FULL if i < new_hp else HEART_EMPTY


func _on_coins_changed(new_coins: int) -> void:
	coins_label.text = "%02d" % new_coins


func _on_screen_changed(screen_number: int) -> void:
	screen_label.text = "%d/3" % screen_number


func _on_time_changed(seconds_left: float) -> void:
	var total: int = int(ceilf(maxf(0.0, seconds_left)))
	var mins: int = total / 60
	var secs: int = total % 60
	time_label.text = "%02d:%02d" % [mins, secs]
	time_label.modulate = Color("#E63946") if total <= 30 else Color("#FFF4D2")
