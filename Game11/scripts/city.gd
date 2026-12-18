extends Node3D

## Die Stadt für Version 1. 250 x 250 Meter.
## Nordseite: Häuserreihe mit 10 Häusern, Kiosk (Nr. 4) und Privathaus (Nr. 8) betretbar.
## West: Tankstelle. Ost: Juwelier. Süd: Wohnung und Hehler-Hof.
## Texturen kommen aus scripts/textures.gd.

const Textures := preload("res://scripts/textures.gd")

const MAP_HALF := 125.0
const WALL_HALF := 118.0
const STREET_HALF_LEN := 110.0
const ROW_COUNT := 10
const HOUSE_W := 8.0
const HOUSE_D := 8.0
const HOUSE_H := 6.0
const ROW_Z := -12.0
const ROW_START_X := -44.0
const APARTMENT_CENTER := Vector2(10.0, 20.0)
const FENCE_YARD_CENTER := Vector2(-16.0, 20.0)
const GAS_CENTER := Vector2(-75.0, -18.0)
const JEWELER_CENTER := Vector2(68.0, -18.0)
const POLICE_CENTER := Vector2(20.0, 45.0)

const WARM := Color(1.0, 0.78, 0.45)
const COLD := Color(0.72, 0.86, 1.0)
const NEON := [
	Color(1.0, 0.35, 0.75),
	Color(0.35, 0.85, 1.0),
	Color(0.55, 1.0, 0.45),
	Color(1.0, 0.6, 0.25),
]

var rng := RandomNumberGenerator.new()
var _asphalt: StandardMaterial3D
var _concrete: StandardMaterial3D


func _ready() -> void:
	rng.seed = 4242
	_build_materials()
	_build_ground()
	_build_house_row()
	_build_apartment()
	_build_fence_yard()
	_build_gas_station()
	_build_jeweler()
	_build_police_station()
	_build_lamps()
	_build_props()
	_build_bounds()


# ---------------------------------------------------------------- Materialien

func _build_materials() -> void:
	_asphalt = StandardMaterial3D.new()
	_asphalt.albedo_color = Color(0.3, 0.3, 0.33)
	_asphalt.albedo_texture = Textures.noise_texture(0.06, 0.55, 1.0, 11)
	_asphalt.roughness = 0.42
	_asphalt.roughness_texture = Textures.noise_texture(0.02, 0.16, 0.55, 12)
	_asphalt.uv1_scale = Vector3(14.0, 14.0, 1.0)

	_concrete = StandardMaterial3D.new()
	_concrete.albedo_color = Color(0.55, 0.55, 0.56)
	_concrete.albedo_texture = Textures.noise_texture(0.09, 0.6, 1.0, 21)
	_concrete.roughness = 0.85
	_concrete.uv1_scale = Vector3(10.0, 10.0, 1.0)


func _brick(base: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(1, 1, 1)
	material.albedo_texture = Textures.brick(base, rng.randi_range(1, 9999))
	material.roughness = 0.8
	return material


func _plaster(base: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = base
	material.albedo_texture = Textures.noise_texture(0.12, 0.85, 1.0, rng.randi_range(1, 9999))
	material.roughness = 0.9
	material.uv1_scale = Vector3(3.0, 3.0, 1.0)
	return material


# ---------------------------------------------------------------- Grundstück

func _build_ground() -> void:
	_box(Vector3(0, -0.8, 0), Vector3(MAP_HALF * 2.0, 1.0, MAP_HALF * 2.0), Color(0.2, 0.22, 0.18), true)
	_box(Vector3(0, -0.06, 0), Vector3(STREET_HALF_LEN * 2.0, 0.2, 12.0), Color(0.5, 0.5, 0.5), true, _asphalt)
	_box(Vector3(0, -0.06, -8.5), Vector3(STREET_HALF_LEN * 2.0, 0.2, 5.0), Color(0.5, 0.5, 0.5), true, _concrete)
	_box(Vector3(0, -0.06, 8.5), Vector3(STREET_HALF_LEN * 2.0, 0.2, 5.0), Color(0.5, 0.5, 0.5), true, _concrete)
	# Zwei Nebenstraßen in Nord-Süd-Richtung
	for x in [-60.0, 60.0]:
		_box(Vector3(x, -0.06, 0), Vector3(12.0, 0.2, 160.0), Color(0.5, 0.5, 0.5), true, _asphalt)
		_box(Vector3(x - 8.5, -0.06, 0), Vector3(5.0, 0.2, 160.0), Color(0.5, 0.5, 0.5), true, _concrete)
		_box(Vector3(x + 8.5, -0.06, 0), Vector3(5.0, 0.2, 160.0), Color(0.5, 0.5, 0.5), true, _concrete)
	# Mittelstreifen
	for i in 24:
		_box(Vector3(-100.0 + float(i) * 8.6, -0.15, 0), Vector3(3.2, 0.04, 0.14), Color(0.55, 0.53, 0.4), false)


# ---------------------------------------------------------------- Häuserreihe

func _build_house_row() -> void:
	for i in ROW_COUNT:
		var x := ROW_START_X + float(i) * HOUSE_W + HOUSE_W * 0.5
		match i:
			3:
				_build_kiosk(x)
			7:
				_build_private_house(x)
			_:
				_facade_house(x)


func _facade_house(x: float) -> void:
	var front_z := ROW_Z + HOUSE_D * 0.5
	var wall_color := Color(0.55, 0.42, 0.36).lerp(Color(0.36, 0.38, 0.46), rng.randf())
	var material := _brick(wall_color)
	_box(Vector3(x, HOUSE_H * 0.5, ROW_Z), Vector3(HOUSE_W - 0.2, HOUSE_H, HOUSE_D), wall_color, true, material)
	_box(Vector3(x, HOUSE_H + 0.25, ROW_Z), Vector3(HOUSE_W + 0.2, 0.5, HOUSE_D + 0.2), Color(0.13, 0.13, 0.15), true)
	_box(Vector3(x + 2.2, 1.05, front_z + 0.05), Vector3(1.1, 2.1, 0.12), Color(0.16, 0.12, 0.1), false)
	_add_windows_front(x, front_z + 0.06, 2, 3, 2.6, 1.9)
	if rng.randf() < 0.45:
		var neon: Color = NEON[rng.randi_range(0, NEON.size() - 1)]
		_glow_box(Vector3(x + rng.randf_range(-2.5, 2.5), rng.randf_range(3.6, 4.6), front_z + 0.15), Vector3(0.35, 1.6, 0.12), neon, 4.5)


func _add_windows_front(center_x: float, z: float, floors: int, per_floor: int, spacing: float, base_y: float) -> void:
	for floor_index in floors:
		for col in per_floor:
			var is_lit := rng.randf() < 0.4
			var window_pos := Vector3(center_x - spacing + float(col) * spacing, base_y + float(floor_index) * 2.0, z)
			_box(window_pos, Vector3(1.35, 1.55, 0.06), Color(0.1, 0.1, 0.12), false)
			if is_lit:
				_glow_box(window_pos, Vector3(1.1, 1.3, 0.1), WARM.lerp(COLD, rng.randf() * 0.35), 2.2)
			else:
				_box(window_pos, Vector3(1.1, 1.3, 0.1), Color(0.06, 0.07, 0.1), false)


func _build_kiosk(x: float) -> void:
	var front_z := ROW_Z + HOUSE_D * 0.5
	var back_z := ROW_Z - HOUSE_D * 0.5
	var material := _brick(Color(0.5, 0.44, 0.4))
	var door_w := 1.8
	var side_w := (HOUSE_W - door_w) * 0.5

	_box(Vector3(x - (door_w * 0.5 + side_w * 0.5), HOUSE_H * 0.5, front_z), Vector3(side_w, HOUSE_H, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x + (door_w * 0.5 + side_w * 0.5), HOUSE_H * 0.5, front_z), Vector3(side_w, HOUSE_H, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x, HOUSE_H - 0.65, front_z), Vector3(door_w, 1.3, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x - HOUSE_W * 0.5, HOUSE_H * 0.5, ROW_Z), Vector3(0.3, HOUSE_H, HOUSE_D), Color(1, 1, 1), true, material)
	_box(Vector3(x + HOUSE_W * 0.5, HOUSE_H * 0.5, ROW_Z), Vector3(0.3, HOUSE_H, HOUSE_D), Color(1, 1, 1), true, material)
	_box(Vector3(x, HOUSE_H * 0.5, back_z), Vector3(HOUSE_W, HOUSE_H, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x, -0.06, ROW_Z), Vector3(HOUSE_W, 0.2, HOUSE_D), Color(0.26, 0.24, 0.22), true)
	_box(Vector3(x, HOUSE_H + 0.25, ROW_Z), Vector3(HOUSE_W + 0.2, 0.5, HOUSE_D + 0.2), Color(0.13, 0.13, 0.15), true)

	# Tresen, Regal, Neonreklame, Schaufenster
	_box(Vector3(x, 0.55, ROW_Z + 1.6), Vector3(3.2, 1.1, 0.8), Color(0.35, 0.24, 0.15), true)
	_box(Vector3(x, 1.1, back_z + 0.6), Vector3(4.5, 2.0, 0.5), Color(0.3, 0.26, 0.22), true)
	_glow_box(Vector3(x + 2.4, 1.8, front_z - 0.25), Vector3(3.0, 1.9, 0.1), WARM, 2.8)
	_glow_box(Vector3(x, 4.3, front_z + 0.2), Vector3(3.0, 0.8, 0.12), Color(1.0, 0.35, 0.75), 4.0)
	_room_light(Vector3(x, 3.2, ROW_Z + 0.5), WARM, 2.2, 10.0)


func _build_private_house(x: float) -> void:
	var front_z := ROW_Z + HOUSE_D * 0.5
	var back_z := ROW_Z - HOUSE_D * 0.5
	var material := _brick(Color(0.52, 0.5, 0.44))
	var door_w := 1.6
	var side_w := (HOUSE_W - door_w) * 0.5

	_box(Vector3(x - (door_w * 0.5 + side_w * 0.5), HOUSE_H * 0.5, front_z), Vector3(side_w, HOUSE_H, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x + (door_w * 0.5 + side_w * 0.5), HOUSE_H * 0.5, front_z), Vector3(side_w, HOUSE_H, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x, HOUSE_H - 0.65, front_z), Vector3(door_w, 1.3, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x - HOUSE_W * 0.5, HOUSE_H * 0.5, ROW_Z), Vector3(0.3, HOUSE_H, HOUSE_D), Color(1, 1, 1), true, material)
	_box(Vector3(x + HOUSE_W * 0.5, HOUSE_H * 0.5, ROW_Z), Vector3(0.3, HOUSE_H, HOUSE_D), Color(1, 1, 1), true, material)
	_box(Vector3(x, HOUSE_H * 0.5, back_z), Vector3(HOUSE_W, HOUSE_H, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(x, -0.06, ROW_Z), Vector3(HOUSE_W, 0.2, HOUSE_D), Color(0.3, 0.26, 0.22), true)
	_box(Vector3(x, HOUSE_H + 0.25, ROW_Z), Vector3(HOUSE_W + 0.2, 0.5, HOUSE_D + 0.2), Color(0.2, 0.14, 0.12), true)

	# Wohnzimmer: Sofa, Tisch, Schrank, Teppich
	_box(Vector3(x - 2.0, 0.45, ROW_Z - 2.0), Vector3(2.4, 0.8, 0.9), Color(0.22, 0.28, 0.3), true)
	_box(Vector3(x + 1.6, 0.35, ROW_Z - 1.6), Vector3(1.4, 0.7, 1.0), Color(0.3, 0.24, 0.18), true)
	_box(Vector3(x + 2.6, 1.5, back_z + 0.6), Vector3(1.6, 1.2, 0.5), Color(0.24, 0.2, 0.18), true)
	_box(Vector3(x - 2.4, 1.1, back_z + 0.55), Vector3(1.4, 2.2, 0.4), Color(0.28, 0.2, 0.14), true)
	_box(Vector3(x, 0.02, ROW_Z - 0.5), Vector3(3.4, 0.04, 2.4), Color(0.4, 0.24, 0.2), false)
	_room_light(Vector3(x, 3.2, ROW_Z), WARM, 1.8, 9.0)


# ---------------------------------------------------------------- Wohnung

func _build_apartment() -> void:
	var center := APARTMENT_CENTER
	var w := 7.0
	var d := 5.0
	var h := 3.2
	var front_z := center.y - d * 0.5
	var material := _brick(Color(0.46, 0.4, 0.38))
	var door_w := 1.4
	var side_w := (w - door_w) * 0.5

	_box(Vector3(center.x - (door_w * 0.5 + side_w * 0.5), h * 0.5, front_z), Vector3(side_w, h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + (door_w * 0.5 + side_w * 0.5), h * 0.5, front_z), Vector3(side_w, h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, h - 0.5, front_z), Vector3(door_w, 1.0, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x - w * 0.5, h * 0.5, center.y), Vector3(0.3, h, d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + w * 0.5, h * 0.5, center.y), Vector3(0.3, h, d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, h * 0.5, center.y + d * 0.5), Vector3(w, h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, -0.06, center.y), Vector3(w, 0.2, d), Color(0.34, 0.28, 0.24), true)
	_box(Vector3(center.x, h + 0.2, center.y), Vector3(w + 0.2, 0.4, d + 0.2), Color(0.18, 0.16, 0.16), true)

	# Bett
	_box(Vector3(center.x - 2.2, 0.3, center.y + 1.2), Vector3(2.0, 0.5, 1.4), Color(0.3, 0.32, 0.38), true)
	_box(Vector3(center.x - 2.2, 0.62, center.y + 1.7), Vector3(1.8, 0.2, 0.4), Color(0.75, 0.75, 0.8), false)
	# Spind
	_box(Vector3(center.x + 2.8, 1.0, center.y + 1.6), Vector3(0.9, 2.0, 0.7), Color(0.25, 0.26, 0.3), true)
	# Tisch mit Laptop
	_box(Vector3(center.x + 1.4, 0.38, center.y - 1.4), Vector3(1.6, 0.75, 0.9), Color(0.3, 0.24, 0.18), true)
	_glow_box(Vector3(center.x + 1.4, 0.82, center.y - 1.4), Vector3(0.5, 0.34, 0.06), Color(0.55, 0.8, 1.0), 2.5)
	# Karte an der Wand
	_box(Vector3(center.x - 1.6, 1.9, center.y + 2.3), Vector3(2.2, 1.4, 0.06), Color(0.8, 0.78, 0.68), false)
	# Stuhl
	_box(Vector3(center.x + 1.4, 0.45, center.y - 2.2), Vector3(0.6, 0.9, 0.6), Color(0.2, 0.18, 0.16), true)
	_room_light(Vector3(center.x, 2.8, center.y), Color(1.0, 0.9, 0.75), 1.6, 7.0)


# ---------------------------------------------------------------- Hehler-Hof

func _build_fence_yard() -> void:
	var center := FENCE_YARD_CENTER
	var w := 12.0
	var d := 10.0
	var wall := Color(0.36, 0.34, 0.33)
	var material := _plaster(wall)

	# Hofmauern mit Toröffnung im Süden
	_box(Vector3(center.x - w * 0.5, 1.4, center.y), Vector3(0.4, 2.8, d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + w * 0.5, 1.4, center.y), Vector3(0.4, 2.8, d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, 1.4, center.y + d * 0.5), Vector3(w, 2.8, 0.4), Color(1, 1, 1), true, material)
	_box(Vector3(center.x - 4.0, 1.4, center.y - d * 0.5), Vector3(4.0, 2.8, 0.4), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + 4.0, 1.4, center.y - d * 0.5), Vector3(4.0, 2.8, 0.4), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, -0.06, center.y), Vector3(w, 0.2, d), Color(0.3, 0.29, 0.28), true)

	# Der Hehler: einfache Figur mit Theke
	_box(Vector3(center.x + 1.0, 0.5, center.y + 1.0), Vector3(2.4, 1.0, 0.9), Color(0.28, 0.22, 0.16), true)
	_capsule(Vector3(center.x + 1.0, 0.95, center.y + 2.2), Color(0.25, 0.28, 0.34))
	_box(Vector3(center.x + 1.0, 1.62, center.y + 2.2), Vector3(0.28, 0.28, 0.28), Color(0.7, 0.58, 0.48), false)
	# Kisten
	_box(Vector3(center.x - 3.5, 0.4, center.y + 1.5), Vector3(1.2, 0.8, 1.2), Color(0.35, 0.27, 0.18), true)
	_box(Vector3(center.x - 2.2, 0.3, center.y + 2.2), Vector3(1.0, 0.6, 1.0), Color(0.35, 0.27, 0.18), true)
	_box(Vector3(center.x - 4.0, 1.2, center.y + 2.6), Vector3(1.0, 1.0, 1.0), Color(0.33, 0.26, 0.18), true)
	_room_light(Vector3(center.x, 2.6, center.y), Color(1.0, 0.85, 0.6), 1.8, 10.0)


# ---------------------------------------------------------------- Tankstelle

func _build_gas_station() -> void:
	var center := GAS_CENTER
	var shop_w := 10.0
	var shop_d := 7.0
	var shop_h := 3.6
	var front_z := center.y + shop_d * 0.5
	var material := _plaster(Color(0.72, 0.72, 0.68))
	var door_w := 1.8
	var side_w := (shop_w - door_w) * 0.5

	# Shop
	_box(Vector3(center.x - (door_w * 0.5 + side_w * 0.5), shop_h * 0.5, front_z), Vector3(side_w, shop_h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + (door_w * 0.5 + side_w * 0.5), shop_h * 0.5, front_z), Vector3(side_w, shop_h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, shop_h - 0.6, front_z), Vector3(door_w, 1.2, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x - shop_w * 0.5, shop_h * 0.5, center.y), Vector3(0.3, shop_h, shop_d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + shop_w * 0.5, shop_h * 0.5, center.y), Vector3(0.3, shop_h, shop_d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, shop_h * 0.5, center.y - shop_d * 0.5), Vector3(shop_w, shop_h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, -0.06, center.y), Vector3(shop_w, 0.2, shop_d), Color(0.4, 0.4, 0.4), true)
	_box(Vector3(center.x, shop_h + 0.2, center.y), Vector3(shop_w + 0.4, 0.4, shop_d + 0.4), Color(0.5, 0.5, 0.52), true)

	# Kasse, Regal, Hinterausgang
	_box(Vector3(center.x - 2.5, 0.55, center.y + 2.6), Vector3(2.4, 1.1, 0.8), Color(0.3, 0.3, 0.34), true)
	_box(Vector3(center.x + 2.0, 1.1, center.y - 1.0), Vector3(3.5, 2.0, 0.5), Color(0.34, 0.36, 0.4), true)
	_glow_box(Vector3(center.x + 1.0, 2.6, front_z - 0.2), Vector3(4.0, 1.0, 0.1), Color(0.85, 0.95, 1.0), 3.5)

	# Vordach über den Zapfsäulen
	_box(Vector3(center.x, 5.2, center.y + 9.0), Vector3(16.0, 0.4, 9.0), Color(0.55, 0.56, 0.58), true)
	_glow_box(Vector3(center.x, 4.9, center.y + 13.4), Vector3(16.0, 0.5, 0.15), Color(1.0, 0.95, 0.7), 4.0)
	for dx in [-6.0, 6.0]:
		for dz in [5.0, 13.0]:
			_cylinder(Vector3(center.x + dz * 0.0 + dx, 2.6, center.y + dz), 0.2, 5.0, Color(0.6, 0.6, 0.62))

	# Zapfsäulen
	for i in 2:
		var pump_x := center.x - 3.0 + float(i) * 6.0
		_box(Vector3(pump_x, 0.8, center.y + 9.0), Vector3(1.0, 1.6, 0.7), Color(0.7, 0.2, 0.2), true)
		_glow_box(Vector3(pump_x, 1.3, center.y + 9.36), Vector3(0.6, 0.4, 0.05), Color(0.5, 0.85, 1.0), 2.0)

	_room_light(Vector3(center.x, 3.0, center.y), Color(0.9, 0.95, 1.0), 1.8, 11.0)
	_room_light(Vector3(center.x, 4.6, center.y + 9.0), Color(0.95, 0.95, 0.9), 1.6, 14.0)


# ---------------------------------------------------------------- Juwelier

func _build_jeweler() -> void:
	var center := JEWELER_CENTER
	var w := 9.0
	var d := 7.0
	var h := 3.8
	var front_z := center.y + d * 0.5
	var material := _plaster(Color(0.28, 0.26, 0.3))
	var door_w := 1.6
	var side_w := (w - door_w) * 0.5

	_box(Vector3(center.x - (door_w * 0.5 + side_w * 0.5), h * 0.5, front_z), Vector3(side_w, h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + (door_w * 0.5 + side_w * 0.5), h * 0.5, front_z), Vector3(side_w, h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, h - 0.7, front_z), Vector3(door_w, 1.4, 0.4), Color(0.42, 0.42, 0.46), true)
	_box(Vector3(center.x - w * 0.5, h * 0.5, center.y), Vector3(0.3, h, d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x + w * 0.5, h * 0.5, center.y), Vector3(0.3, h, d), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, h * 0.5, center.y - d * 0.5), Vector3(w, h, 0.3), Color(1, 1, 1), true, material)
	_box(Vector3(center.x, -0.06, center.y), Vector3(w, 0.2, d), Color(0.24, 0.22, 0.24), true)
	_box(Vector3(center.x, h + 0.25, center.y), Vector3(w + 0.4, 0.5, d + 0.4), Color(0.14, 0.13, 0.15), true)

	# Stahltür und Rollladen
	_box(Vector3(center.x, 1.1, front_z + 0.12), Vector3(1.6, 2.2, 0.1), Color(0.35, 0.35, 0.38), true)
	for i in 5:
		_box(Vector3(center.x, 0.4 + float(i) * 0.4, front_z + 0.2), Vector3(1.5, 0.06, 0.06), Color(0.22, 0.22, 0.24), false)

	# Vitrinen mit Beute
	for i in 3:
		var case_x := center.x - 2.6 + float(i) * 2.6
		_box(Vector3(case_x, 0.5, center.y + 0.6), Vector3(2.0, 1.0, 1.0), Color(0.26, 0.24, 0.26), true)
		_glow_box(Vector3(case_x, 1.15, center.y + 0.6), Vector3(1.8, 0.2, 0.8), Color(1.0, 0.92, 0.7), 2.4)
	# Alarmanlage
	_glow_box(Vector3(center.x + 3.9, 3.2, front_z + 0.2), Vector3(0.3, 0.3, 0.2), Color(1.0, 0.2, 0.2), 3.5)
	_room_light(Vector3(center.x, 3.1, center.y), Color(1.0, 0.94, 0.82), 2.0, 9.0)


# ---------------------------------------------------------------- Polizeiwache

func _build_police_station() -> void:
	var center := POLICE_CENTER
	_box(Vector3(center.x, 4.0, center.y), Vector3(18.0, 8.0, 10.0), Color(0.62, 0.63, 0.66), true, _plaster(Color(0.62, 0.63, 0.66)))
	_box(Vector3(center.x, 8.2, center.y), Vector3(18.4, 0.5, 10.4), Color(0.3, 0.3, 0.33), true)
	_box(Vector3(center.x, 1.1, center.y - 5.1), Vector3(2.2, 2.2, 0.2), Color(0.2, 0.25, 0.35), true)
	for i in 6:
		var window_x := center.x - 7.5 + float(i) * 3.0
		for floor_y in [2.6, 5.6]:
			_glow_box(Vector3(window_x, floor_y, center.y - 5.15), Vector3(1.6, 1.2, 0.08), Color(0.6, 0.85, 1.0), 1.8)
	_glow_box(Vector3(center.x, 6.8, center.y - 5.2), Vector3(4.0, 0.7, 0.12), Color(0.4, 0.6, 1.0), 3.0)


# ---------------------------------------------------------------- Licht und Zeug

func _build_lamps() -> void:
	var index := 0
	for x in [-96.0, -72.0, -48.0, -24.0, 0.0, 24.0, 48.0, 72.0, 96.0]:
		for side in [8.6, -8.6]:
			var lamp_x: float = x
			var lamp_z: float = side
			_cylinder(Vector3(lamp_x, 3.2, lamp_z), 0.12, 6.4, Color(0.2, 0.2, 0.22))
			_cylinder(Vector3(lamp_x, 6.4, lamp_z), 0.45, 0.25, Color(0.15, 0.15, 0.17))
			_glow_box(Vector3(lamp_x, 6.2, lamp_z), Vector3(0.8, 0.16, 0.8), Color(1.0, 0.85, 0.6), 4.5)
			var light := OmniLight3D.new()
			light.position = Vector3(lamp_x, 6.0, lamp_z)
			light.light_color = Color(1.0, 0.84, 0.62)
			light.light_energy = 2.4
			light.omni_range = 18.0
			light.omni_attenuation = 1.2
			light.shadow_enabled = index < 4
			add_child(light)
			index += 1


func _build_props() -> void:
	# Mülltonnen an der Häuserreihe
	for i in 7:
		var x := -42.0 + float(i) * 13.0 + rng.randf_range(-1.5, 1.5)
		_cylinder(Vector3(x, 0.6, -7.2), 0.35, 1.2, Color(0.15, 0.18, 0.15))
	# Bäume hinter der Häuserreihe
	for i in 8:
		var x := -50.0 + float(i) * 13.0
		var z := -24.0 + rng.randf_range(-3.0, 3.0)
		_cylinder(Vector3(x, 1.6, z), 0.22, 3.2, Color(0.16, 0.13, 0.1))
		_sphere(Vector3(x, 4.4, z), 1.9, Color(0.1, 0.16, 0.11))
	# Parkende Autos
	for i in 4:
		var x := -30.0 + float(i) * 24.0
		_box(Vector3(x, 0.55, 6.6), Vector3(4.2, 0.7, 1.9), Color(0.14, 0.16, 0.2), true)
		_box(Vector3(x - 0.2, 1.15, 6.6), Vector3(2.2, 0.6, 1.8), Color(0.1, 0.12, 0.15), true)
	# Bänke am Gehweg
	for i in 2:
		var x := -12.0 + float(i) * 30.0
		_box(Vector3(x, 0.45, 9.6), Vector3(2.0, 0.1, 0.6), Color(0.3, 0.22, 0.16), true)
	# Poster als Leuchten an zwei Häusern
	_glow_box(Vector3(-30.0, 2.6, -7.9), Vector3(1.2, 1.8, 0.08), Color(1.0, 0.5, 0.2), 3.0)
	_glow_box(Vector3(20.0, 2.6, -7.9), Vector3(1.2, 1.8, 0.08), Color(0.4, 0.75, 1.0), 3.0)


func _build_bounds() -> void:
	var material := _brick(Color(0.42, 0.36, 0.32))
	_box(Vector3(0, 1.6, -WALL_HALF), Vector3(WALL_HALF * 2.0, 3.2, 0.5), Color(1, 1, 1), true, material)
	_box(Vector3(0, 1.6, WALL_HALF), Vector3(WALL_HALF * 2.0, 3.2, 0.5), Color(1, 1, 1), true, material)
	_box(Vector3(-WALL_HALF, 1.6, 0), Vector3(0.5, 3.2, WALL_HALF * 2.0), Color(1, 1, 1), true, material)
	_box(Vector3(WALL_HALF, 1.6, 0), Vector3(0.5, 3.2, WALL_HALF * 2.0), Color(1, 1, 1), true, material)


# ---------------------------------------------------------------- Bausteine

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
		simple.roughness = 0.85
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


func _capsule(center: Vector3, color: Color) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = 1
	body.collision_mask = 0
	var shape := CollisionShape3D.new()
	var capsule_shape := CapsuleShape3D.new()
	capsule_shape.radius = 0.3
	capsule_shape.height = 1.7
	shape.shape = capsule_shape
	body.add_child(shape)
	var mesh_instance := MeshInstance3D.new()
	var capsule_mesh := CapsuleMesh.new()
	capsule_mesh.radius = 0.3
	capsule_mesh.height = 1.7
	mesh_instance.mesh = capsule_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.85
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	body.position = center
	add_child(body)


func _room_light(center: Vector3, color: Color, energy: float, light_range: float) -> void:
	var light := OmniLight3D.new()
	light.position = center
	light.light_color = color
	light.light_energy = energy
	light.omni_range = light_range
	add_child(light)
