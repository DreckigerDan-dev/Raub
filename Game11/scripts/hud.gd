extends CanvasLayer

## Kleine Anzeige für M1: Lebenspunkte, Munition, Hinweis.

@onready var health_label: Label = $Health
@onready var ammo_label: Label = $Ammo
@onready var hint_label: Label = $Hint


func _ready() -> void:
	var player := get_tree().get_first_node_in_group("player")
	if player == null:
		return
	player.health_changed.connect(_on_health)
	player.ammo_changed.connect(_on_ammo)
	player.died.connect(_on_died)
	_on_health(player.health, 100.0)
	_on_ammo(player.mag, player.reserve)
	hint_label.text = "WASD laufen · Shift sprinten · Space springen · LMB schießen · R nachladen · Esc Maus frei"


func _on_health(value: float, maximum: float) -> void:
	health_label.text = "HP %d / %d" % [int(value), int(maximum)]


func _on_ammo(mag: int, reserve: int) -> void:
	ammo_label.text = "%d / %d" % [mag, reserve]


func _on_died() -> void:
	health_label.text = "TOT – Neustart ..."
