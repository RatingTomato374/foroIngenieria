extends Control

const HEART_FULL: Texture2D = preload("res://shared/assets/sprites/hud_heart.png")
const HEART_EMPTY: Texture2D = preload("res://shared/assets/sprites/hud_heart_empty.png")
const SCREEN_LABELS: Dictionary = {
	0: "LOB",
	1: "LAB",
	11: "S-A",
	12: "S-B",
	2: "PTE",
	3: "SNT",
}

@onready var hearts: Array[TextureRect] = [
	$Bar/Left/Heart1,
	$Bar/Left/Heart2,
	$Bar/Left/Heart3,
]
@onready var coins_label: Label = $Bar/CoinsBox/CoinsLabel
@onready var planks_label: Label = $Bar/PlanksBox/PlanksLabel
@onready var screen_label: Label = $Bar/ScreenLabel
@onready var time_label: Label = $Bar/TimeLabel
@onready var message_banner: ColorRect = $MessageBanner
@onready var message_label: Label = $MessageBanner/MessageLabel
@onready var message_timer: Timer = $MessageTimer


func _ready() -> void:
	GameManager.hp_changed.connect(_on_hp_changed)
	GameManager.coins_changed.connect(_on_coins_changed)
	GameManager.planks_changed.connect(_on_planks_changed)
	GameManager.time_changed.connect(_on_time_changed)
	GameManager.screen_requested.connect(_on_screen_changed)
	GameManager.message_requested.connect(_on_message_requested)
	message_timer.timeout.connect(_on_message_timeout)
	message_banner.visible = false
	_refresh_all()


func _refresh_all() -> void:
	_on_hp_changed(GameManager.hp)
	_on_coins_changed(GameManager.coins)
	_on_planks_changed(GameManager.planks)
	_on_time_changed(GameManager.time_left)
	_on_screen_changed(GameManager.current_screen)


func _on_hp_changed(new_hp: int) -> void:
	for i in range(hearts.size()):
		hearts[i].texture = HEART_FULL if i < new_hp else HEART_EMPTY


func _on_coins_changed(new_coins: int) -> void:
	coins_label.text = "%02d" % new_coins


func _on_planks_changed(new_planks: int) -> void:
	planks_label.text = "%d/%d" % [new_planks, GameManager.PLANKS_REQUIRED]
	planks_label.modulate = Color("#52B788") if new_planks >= GameManager.PLANKS_REQUIRED else Color("#F2CE85")


func _on_screen_changed(screen_number: int) -> void:
	screen_label.text = SCREEN_LABELS.get(screen_number, str(screen_number))


func _on_time_changed(seconds_left: float) -> void:
	var total: int = int(ceilf(maxf(0.0, seconds_left)))
	var mins: int = floori(float(total) / 60.0)
	var secs: int = total % 60
	time_label.text = "%02d:%02d" % [mins, secs]
	time_label.modulate = Color("#E63946") if total <= 30 else Color("#FFF4D2")


func _on_message_requested(text: String) -> void:
	message_label.text = text
	message_banner.visible = true
	message_timer.start(2.5)


func _on_message_timeout() -> void:
	message_banner.visible = false
