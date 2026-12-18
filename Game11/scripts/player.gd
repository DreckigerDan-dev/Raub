extends CharacterBody3D

signal health_changed(value: float, max_value: float)
signal ammo_changed(mag: int, reserve: int)
signal died()

const WALK_SPEED := 5.2
const SPRINT_SPEED := 8.2
const JUMP_VELOCITY := 6.8
const GRAVITY := 24.0
const MOUSE_SENSITIVITY := 0.0022
const MAX_HEALTH := 100.0
const SHOT_DAMAGE := 26.0
const FIRE_INTERVAL := 0.105
const MAG_SIZE := 12
const RELOAD_TIME := 1.9
const MAX_RANGE := 150.0
const SPREAD := 0.006
const GROUND_LAYER := 1
const ENEMY_LAYER := 4

var health := MAX_HEALTH
var mag := MAG_SIZE
var reserve := 60
var dead := false

var _pitch := 0.0
var _fire_timer := 0.0
var _reload_timer := 0.0
var _spawn_point := Vector3.ZERO
var _tracer_material: StandardMaterial3D

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D


func _ready() -> void:
	add_to_group("player")
	_spawn_point = global_position
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_tracer_material = StandardMaterial3D.new()
	_tracer_material.albedo_color = Color(1.0, 0.86, 0.45)
	_tracer_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
			_pitch = clampf(_pitch - event.relative.y * MOUSE_SENSITIVITY, -1.5, 1.5)
			head.rotation.x = _pitch
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	_tick_timers(delta)
	if not dead:
		_handle_movement(delta)
		_handle_shooting()
	move_and_slide()


func _tick_timers(delta: float) -> void:
	_fire_timer = maxf(0.0, _fire_timer - delta)
	if _reload_timer > 0.0:
		_reload_timer -= delta
		if _reload_timer <= 0.0:
			_reload_timer = 0.0
			_finish_reload()


func _handle_movement(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	var speed := SPRINT_SPEED if Input.is_action_pressed("sprint") else WALK_SPEED
	var target := direction * speed
	var accel := 14.0 if is_on_floor() else 4.0
	var blend := clampf(accel * delta, 0.0, 1.0)
	velocity.x = lerpf(velocity.x, target.x, blend)
	velocity.z = lerpf(velocity.z, target.z, blend)


func _handle_shooting() -> void:
	if Input.is_action_just_pressed("reload"):
		_start_reload()
	if Input.is_action_pressed("fire") and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if _fire_timer <= 0.0 and _reload_timer <= 0.0:
			_shoot()


func _shoot() -> void:
	if mag <= 0:
		_start_reload()
		return
	mag -= 1
	_fire_timer = FIRE_INTERVAL
	ammo_changed.emit(mag, reserve)

	var from := camera.global_position
	var basis := camera.global_transform.basis
	var direction := -basis.z
	direction = direction.rotated(basis.y, randf_range(-SPREAD, SPREAD))
	direction = direction.rotated(basis.x, randf_range(-SPREAD, SPREAD))
	var to := from + direction * MAX_RANGE

	var query := PhysicsRayQueryParameters3D.create(from, to, GROUND_LAYER | ENEMY_LAYER)
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	var end := to
	if not hit.is_empty():
		end = hit["position"]
		var collider = hit["collider"]
		if collider != null and collider.has_method("take_damage"):
			collider.take_damage(SHOT_DAMAGE)
	_spawn_tracer(_muzzle_position(), end)


func _muzzle_position() -> Vector3:
	return camera.global_position + camera.global_transform.basis * Vector3(0.22, -0.16, -0.4)


func _spawn_tracer(from: Vector3, to: Vector3) -> void:
	var length := from.distance_to(to)
	if length < 0.3:
		return
	var scene := get_tree().current_scene
	if scene == null:
		return
	var mesh := BoxMesh.new()
	mesh.size = Vector3(0.02, 0.02, length)
	var node := MeshInstance3D.new()
	node.mesh = mesh
	node.material_override = _tracer_material
	scene.add_child(node)
	node.global_position = (from + to) * 0.5
	node.look_at(to, Vector3.UP)
	get_tree().create_timer(0.05).timeout.connect(node.queue_free)


func _start_reload() -> void:
	if _reload_timer > 0.0 or mag >= MAG_SIZE or reserve <= 0:
		return
	_reload_timer = RELOAD_TIME


func _finish_reload() -> void:
	var needed := MAG_SIZE - mag
	var take := mini(needed, reserve)
	mag += take
	reserve -= take
	ammo_changed.emit(mag, reserve)


func take_damage(amount: float, _from = null) -> void:
	if dead:
		return
	health = maxf(0.0, health - amount)
	health_changed.emit(health, MAX_HEALTH)
	if health <= 0.0:
		_die()


func _die() -> void:
	dead = true
	died.emit()
	await get_tree().create_timer(2.5).timeout
	_respawn()


func _respawn() -> void:
	global_position = _spawn_point
	velocity = Vector3.ZERO
	health = MAX_HEALTH
	mag = MAG_SIZE
	dead = false
	health_changed.emit(health, MAX_HEALTH)
	ammo_changed.emit(mag, reserve)
