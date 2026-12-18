extends RigidBody3D

## Zielscheibe für M1. Fällt um und steht nach ein paar Sekunden wieder auf.

const ALIVE_COLOR := Color(0.85, 0.3, 0.2)
const HIT_COLOR := Color(1.0, 0.78, 0.2)
const DEAD_COLOR := Color(0.25, 0.25, 0.25)

@export var max_health := 100.0

var health := 0.0

var _start_position := Vector3.ZERO
var _material: StandardMaterial3D
var _down := false

@onready var _mesh: MeshInstance3D = $Mesh


func _ready() -> void:
	health = max_health
	_start_position = global_position
	_material = StandardMaterial3D.new()
	_material.albedo_color = ALIVE_COLOR
	_material.roughness = 0.7
	_mesh.material_override = _material


func take_damage(amount: float, _from = null) -> void:
	if _down:
		return
	health -= amount
	if health > 0.0:
		_material.albedo_color = HIT_COLOR
		await get_tree().create_timer(0.15).timeout
		if not _down:
			_material.albedo_color = ALIVE_COLOR
		return
	_knock_down()


func _knock_down() -> void:
	_down = true
	_material.albedo_color = DEAD_COLOR
	apply_central_impulse(Vector3(randf_range(-1.5, 1.5), 1.0, randf_range(-1.5, 1.5)) * 10.0)
	await get_tree().create_timer(4.0).timeout
	global_position = _start_position
	linear_velocity = Vector3.ZERO
	angular_velocity = Vector3.ZERO
	rotation = Vector3.ZERO
	health = max_health
	_down = false
	_material.albedo_color = ALIVE_COLOR
