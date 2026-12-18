extends Node3D

## Provisorische Teststraße für den Nacht-Look.
## 10 Häuser in einer Reihe, davon Kiosk (Nummer 3) und Privathaus (Nummer 7) betretbar.
## Texturen werden im Code erzeugt (scripts/textures.gd).

const Textures := preload("res://scripts/textures.gd")

const ROW_COUNT := 10
const HOUSE_W := 8.0
const HOUSE_D := 8.0
const HOUSE_H := 6.0
const ROW_Z := -12.0
const ROW_START_X := -40.0
const ENTERABLE := [3, 7]

const WARM := Color(1.0, 0.78, 0.45)
const COLD := Color(0.7, 0.85, 1.0)
const NEON := [
	Color(1.0, 0.35, 0.75),
	Color(0.35, 0.85, 1.0),
	Color(0.55, 1.0, 0.45),
	Color(1.0, 0.6, 0.25),
]

var rng := RandomNumberGenerator.new()

var _asphalt_material: StandardMaterial3D
var _concrete_material: StandardMaterial3D


func _ready() -> void:
	rng.seed = 2026
	_build_materials()
	_build_ground()
	_build_row()
	_build_back_row()
	_build_lamps()
	_build_props()


func _build_materials() -> void:
	var asphalt_albedo := Textures.noise_texture(0.06, 0.55, 1.0, 11)
	var asphalt_rough := Textures.noise_texture(0.02, 0.16, 0.55, 12)
	_asphalt_material = StandardMaterial3D.new()
	_asphalt_material.albedo_color = Color(0.3, 0.3, 0.33)
	_asphalt_material.albedo_texture = asphalt_albedo
	_asphalt_material.roughness = 0.4
	_asphalt_material.roughness_texture = asphalt_rough
	_asphalt_material.uv1_scale = Vector3(6.0, 6.0, 1.0)

	var concrete_albedo := Textures.noise_texture(0.09, 0.6, 1.0, 21)
	_concrete_material = StandardMaterial3D.new()
	_concrete_material.albedo_color = Color(0.55, 0.55, 0.56)
	_concrete_material.albedo_texture = concrete_albedo
	_concrete_material.roughness = 0.85
	_concrete_material.uv1_scale = Vector3(8.0, 8.0, 1.0)


func _brick_material(base: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(1, 1, 1)
	material.albedo_texture = Textures.brick(base, rng.randi_range(1, 9999))
	material.roughness = 0.8
	return material


func _build_ground() -> void:
	_box(Vector3(0, -0.7, 0), Vector3(170, 1, 180), Color(0.07, 0.08, 0.1), true)
	_box(Vector3(0, -0.05, 0), Vector3(120, 0.2, 12), Color(0.5, 0.5, 0.5), true, _asphalt_material)
	_box(Vector3(0, -0.05, -8.5), Vector3(120, 0.2, 5), Color(0.5, 0.5, 0.5), true, _concrete_material)
	_box(Vector3(0, -0.05, 8.5), Vector3(120, 0.2, 5), Color(0.5, 0.5, 0.5), true, _concrete_material)
	for i in 12:
		_box(Vector3(-44.0 + float(i) * 8.0, -0.14, 0), Vector3(3.0, 0.04, 0.14), Color(0.55, 0.53, 0.4), false)


func _build_row() -> void:
	for i in ROW_COUNT:
		var x := ROW_START_X + float(i) * HOUSE_W + HOUSE_W * 0.5
		if i == 3:
			_enterable_house(x, true)
		elif i == 7:
			_enterable_house(x, false)
		else:
			_facade_house(x)


func _facade_house(x: float) -> void:
	var front_z := ROW_Z + HOUSE_D * 0.5
	var wall_color := Color(0.55, 0.42, 0.36).lerp(Color(0.36, 0.38, 0.46), rng.randf())
	var material := _brick_material(wall_color)
	_box(Vector3(x, HOUSE_H * 0.5, ROW_Z), Vector3(HOUSE_W - 0.2, HOUSE_H, HOUSE_D), wall_color, true, material)
	_box(Vector3(x, HOUSE_H + 0.25, ROW_Z), Vector3(HOUSE_W + 0.2, 0.5, HOUSE_D + 0.2), Color(0.13, 0.13, 0.15), true)
	_box(Vector3(x + 2.2, 1.05, front_z + 0.05), Vector3(1.1, 2.1, 0.12), Color(0.16, 0.12, 0.1), false)
	for floor_index in 2:
		for col in 3:
			var is_lit := rng.randf() < 0.45
			var window_pos := Vector3(x - 2.6 + float(col) * 2.6, 1.9 + float(floor_index) * 2.0, front_z + 0.06)
			_box(window_pos, Vector3(1.35, 1.55, 0.06), Color(0.1, 0.1, 0.12), false)
			if is_lit:
				_glow_box(window_pos, Vector3(1.1, 1.3, 0.1), WARM.lerp(COLD, rng.randf() * 0.35), 2.2)
			else:
				_box(window_pos, Vector3(1.1, 1.3, 0.1), Color(0.06, 0.07, 0.1), false)
	if rng.randf() < 0.4:
		var neon: Color = NEON[rng.randi_range(0, NEON.size() - 1)]
		_glow_box(Vector3(x + rng.randf_range(-2.5, 2.5), rng.randf_range(3.6, 4.6), front_z + 0.15), Vector3(0.35, 1.6, 0.12), neon, 4.5)


func _enterable_house(x: float, is_shop: bool) -> void:
	var front_z := ROW_Z + HOUSE_D * 0.5
	var back_z := ROW_Z - HOUSE_D * 0.5
	var wall_color := Color(0.5, 0.44, 0.4)
	var material := _brick_material(wall_color)
	var door_w := 1.6
	var side_w := (HOUSE_W - door_w) * 0.5

	_box(Vector3(x - (door_w * 0.5 + side_w * 0.5), HOUSE_H * 0.5, front_z), Vector3(side_w, HOUSE_H, 0.3), wall_color, true, material)
	_box(Vector3(x + (door_w * 0.5 + side_w * 0.5), HOUSE_H * 0.5, front_z), Vector3(side_w, HOUSE_H, 0.3), wall_color, true, material)
	_box(Vector3(x, HOUSE_H - 0.65, front_z), Vector3(door_w, 1.3, 0.3), wall_color, true, material)
	_box(Vector3(x - HOUSE_W * 0.5, HOUSE_H * 0.5, ROW_Z), Vector3(0.3, HOUSE_H, HOUSE_D), wall_color, true, material)
	_box(Vector3(x + HOUSE_W * 0.5, HOUSE_H * 0.5, ROW_Z), Vector3(0.3, HOUSE_H, HOUSE_D), wall_color, true, material)
	_box(Vector3(x, HOUSE_H * 0.5, back_z), Vector3(HOUSE_W, HOUSE_H, 0.3), wall_color, true, material)
	_box(Vector3(x, 0.05, ROW_Z), Vector3(HOUSE_W, 0.2, HOUSE_D), Color(0.2, 0.19, 0.18), false)
	_box(Vector3(x, HOUSE_H + 0.25, ROW_Z), Vector3(HOUSE_W + 0.2, 0.5, HOUSE_D + 0.2), Color(0.13, 0.13, 0.15), true)
	_glow_box(Vector3(x + 2.4, 1.8, front_z - 0.2), Vector3(3.0, 1.9, 0.1), WARM, 2.8)

	if is_shop:
		_box(Vector3(x, 0.55, ROW_Z + 1.6), Vector3(3.2, 1.1, 0.8), Color(0.35, 0.24, 0.15), true)
		_box(Vector3(x, 1.1, back_z + 0.6), Vector3(4.5, 2.0, 0.5), Color(0.3, 0.26, 0.22), true)
		_glow_box(Vector3(x, 4.2, front_z + 0.2), Vector3(3.0, 0.8, 0.12), Color(1.0, 0.35, 0.75), 4.0)
	else:
		_box(Vector3(x - 2.0, 0.45, ROW_Z - 2.0), Vector3(2.4, 0.8, 0.9), Color(0.22, 0.28, 0.3), true)
		_box(Vector3(x + 1.6, 0.35, ROW_Z - 1.6), Vector3(1.4, 0.7, 1.0), Color(0.3, 0.24, 0.18), true)
		_box(Vector3(x + 2.6, 1.6, back_z + 0.6), Vector3(1.6, 1.2, 0.4), Color(0.24, 0.2, 0.18), true)

	var light := OmniLight3D.new()
	light.position = Vector3(x, 3.3, ROW_Z + 0.5)
	light.light_color = WARM
	light.light_energy = 2.2
	light.omni_range = 9.0
	add_child(light)


func _build_back_row() -> void:
	for i in 5:
		var x := -36.0 + float(i) * 16.0
		_box(Vector3(x, 4.0, 24.0), Vector3(11, 8, 10), Color(0.13, 0.14, 0.17), true)
		_box(Vector3(x, 8.2, 24.0), Vector3(11.4, 0.5, 10.4), Color(0.1, 0.1, 0.12), true)
		for col in 3:
			var lit := rng.randf() < 0.4
			var pos := Vector3(x - 3.4 + float(col) * 3.4, 3.2 + rng.randf() * 2.0, 18.9)
			if lit:
				_glow_box(pos, Vector3(1.2, 1.4, 0.08), WARM, 1.8)
			else:
				_box(pos, Vector3(1.2, 1.4, 0.08), Color(0.07, 0.08, 0.1), false)


func _build_lamps() -> void:
	var index := 0
	for x in [-40.0, -26.0, -12.0, 2.0, 16.0, 30.0]:
		var lamp_x: float = x
		_cylinder(Vector3(lamp_x, 3.0, 9.0), 0.12, 6.0, Color(0.2, 0.2, 0.22))
		_cylinder(Vector3(lamp_x, 6.05, 8.4), 0.5, 0.25, Color(0.15, 0.15, 0.17))
		_glow_box(Vector3(lamp_x, 5.85, 8.4), Vector3(0.9, 0.16, 0.9), Color(1.0, 0.85, 0.6), 5.0)
		var light := OmniLight3D.new()
		light.position = Vector3(lamp_x, 5.6, 8.4)
		light.light_color = Color(1.0, 0.83, 0.6)
		light.light_energy = 4.0
		light.omni_range = 20.0
		light.omni_attenuation = 1.2
		light.shadow_enabled = index < 4
		add_child(light)
		index += 1


func _build_props() -> void:
	for i in 6:
		var x := -38.0 + float(i) * 13.0 + rng.randf_range(-2.0, 2.0)
		_cylinder(Vector3(x, 0.6, -7.0), 0.35, 1.2, Color(0.15, 0.18, 0.15))
	for i in 5:
		var x := -30.0 + float(i) * 15.0
		var z := 14.0 + rng.randf_range(-1.0, 1.0)
		_cylinder(Vector3(x, 1.6, z), 0.22, 3.2, Color(0.16, 0.13, 0.1))
		_sphere(Vector3(x, 4.2, z), 1.8, Color(0.1, 0.16, 0.11))
	for i in 3:
		var x := -22.0 + float(i) * 20.0
		_box(Vector3(x, 0.55, 6.5), Vector3(4.2, 0.7, 1.9), Color(0.14, 0.16, 0.2), true)
		_box(Vector3(x - 0.2, 1.15, 6.5), Vector3(2.2, 0.6, 1.8), Color(0.1, 0.12, 0.15), true)


func _box(center: Vector3, size: Vector3, color: Color, collide := true, material: Material = null) -> Node3D:
	var root: Node3D
	if collide:
		var body := StaticBody3D.new()
		body.collision_layer = 1
		body.collision_mask = 0
		var shape := CollisionShape3D.new()
		var box_shape := BoxShape3D.new()
		box_shape.size = size
		shape.shape = box_shape
		body.add_child(shape)
		root = body
	else:
		root = Node3D.new()
	var mesh_instance := MeshInstance3D.new()
	var box_mesh := BoxMesh.new()
	box_mesh.size = size
	mesh_instance.mesh = box_mesh
	if material != null:
		mesh_instance.material_override = material
	else:
		var simple := StandardMaterial3D.new()
		simple.albedo_color = color
		simple.roughness = 0.8
		mesh_instance.material_override = simple
	root.add_child(mesh_instance)
	root.position = center
	add_child(root)
	return root


func _glow_box(center: Vector3, size: Vector3, glow: Color, strength: float) -> void:
	var root := Node3D.new()
	var mesh_instance := MeshInstance3D.new()
	var box_mesh := BoxMesh.new()
	box_mesh.size = size
	mesh_instance.mesh = box_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = glow.darkened(0.65)
	material.emission_enabled = true
	material.emission = glow
	material.emission_energy_multiplier = strength
	material.roughness = 0.4
	mesh_instance.material_override = material
	root.add_child(mesh_instance)
	root.position = center
	add_child(root)


func _cylinder(center: Vector3, radius: float, height: float, color: Color) -> void:
	var mesh_instance := MeshInstance3D.new()
	var cylinder := CylinderMesh.new()
	cylinder.top_radius = radius
	cylinder.bottom_radius = radius
	cylinder.height = height
	mesh_instance.mesh = cylinder
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.9
	mesh_instance.material_override = material
	add_child(mesh_instance)
	mesh_instance.position = center


func _sphere(center: Vector3, radius: float, color: Color) -> void:
	var mesh_instance := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = radius
	sphere.height = radius * 2.0
	mesh_instance.mesh = sphere
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 1.0
	mesh_instance.material_override = material
	add_child(mesh_instance)
	mesh_instance.position = center
