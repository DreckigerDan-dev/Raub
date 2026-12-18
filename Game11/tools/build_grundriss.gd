extends SceneTree

## Baut den grauen Grundriss (Grau-Vorlage) für die eigene Karte.
## Aufruf: godot --headless --path . --script res://tools/build_grundriss.gd
## Ergebnis: scenes/city_grundriss.tscn und docs/grundriss.svg
## Die Daten hier sind die einzige Quelle. Szene und Bild kommen aus denselben Werten.

const SCENE_PATH := "res://scenes/city_grundriss.tscn"
const SVG_PATH := "res://docs/grundriss.svg"

const C_WATER := Color(0.16, 0.3, 0.42)
const C_LAND := Color(0.24, 0.28, 0.22)
const C_ASPHALT := Color(0.28, 0.28, 0.31)
const C_SIDEWALK := Color(0.52, 0.52, 0.54)
const C_BRIDGE := Color(0.36, 0.36, 0.39)
const C_RAIL := Color(0.72, 0.72, 0.74)
const C_BARRIER := Color(0.8, 0.3, 0.2)
const C_HOUSE := Color(0.58, 0.6, 0.64)
const C_KIOSK := Color(0.78, 0.68, 0.45)
const C_PRIVATE := Color(0.75, 0.6, 0.52)
const C_HOME := Color(0.55, 0.68, 0.8)
const C_FENCE := Color(0.6, 0.52, 0.42)
const C_GAS := Color(0.8, 0.55, 0.4)
const C_GAS_ROOF := Color(0.85, 0.85, 0.87)
const C_PUMP := Color(0.62, 0.34, 0.3)
const C_JEWEL := Color(0.72, 0.52, 0.78)
const C_POLICE := Color(0.42, 0.58, 0.85)
const C_IND := Color(0.62, 0.6, 0.56)
const C_VILLA := Color(0.74, 0.66, 0.6)

const M_SCALE := 4.0
const M_X := 100.0
const M_Y := 240.0
const INSET_X := 880.0
const INSET_Y := 44.0
const INSET_SCALE := 0.4

const PLUS := Vector2(1.0, 1.0)

var _parts: Array[Dictionary] = []
var _markers: Array[Dictionary] = []


func _initialize() -> void:
	_build_layout()
	_build_scene()
	_write_svg()
	quit(0)


# ---------------------------------------------------------------- Daten

func _part(grp: String, part_name: String, pos: Vector3, size: Vector3, color: Color, collide := true) -> void:
	_parts.append({"group": grp, "name": part_name, "pos": pos, "size": size, "color": color, "collide": collide})


func _marker(marker_name: String, pos: Vector3, off: Vector2, note: String) -> void:
	_markers.append({"name": marker_name, "pos": pos, "off": off, "note": note})


func _build_layout() -> void:
	# --- Umgebung: Wasser, Inseln, Brücken, Sperren
	_part("Umgebung", "Wasser", Vector3(0.0, -0.18, 0.0), Vector3(700.0, 0.2, 400.0), C_WATER, false)
	_part("Umgebung", "Insel_Haupt", Vector3(0.0, -0.27, 0.0), Vector3(250.0, 0.5, 250.0), C_LAND)
	_part("Umgebung", "Insel_Industrie", Vector3(-250.0, -0.27, 0.0), Vector3(160.0, 0.5, 200.0), C_LAND)
	_part("Umgebung", "Insel_Villen", Vector3(250.0, -0.27, 0.0), Vector3(160.0, 0.5, 200.0), C_LAND)
	for side in [-1.0, 1.0]:
		var bridge_x: float = side * 147.5
		var label := "West" if side < 0.0 else "Ost"
		_part("Umgebung", "Bruecke_%s_Belag" % label, Vector3(bridge_x, -0.04, 0.0), Vector3(45.0, 0.1, 12.0), C_BRIDGE)
		_part("Umgebung", "Bruecke_%s_Gelaender_N" % label, Vector3(bridge_x, 0.45, -6.15), Vector3(45.0, 0.9, 0.3), C_RAIL)
		_part("Umgebung", "Bruecke_%s_Gelaender_S" % label, Vector3(bridge_x, 0.45, 6.15), Vector3(45.0, 0.9, 0.3), C_RAIL)
		_part("Umgebung", "Absperrung_%s" % label, Vector3(side * 123.5, 0.55, 0.0), Vector3(1.2, 1.1, 12.0), C_BARRIER)

	# --- Äußere Inseln nur als Andeutung für Stufe 2 und 3
	_part("Umgebung/Industrie_Insel", "Lagerhalle", Vector3(-235.0, 2.0, -45.0), Vector3(40.0, 4.0, 25.0), C_IND)
	_part("Umgebung/Industrie_Insel", "Werkstatt", Vector3(-285.0, 1.6, 40.0), Vector3(22.0, 3.2, 16.0), C_IND)
	_part("Umgebung/Industrie_Insel", "Hafenkisten", Vector3(-190.0, 1.0, 55.0), Vector3(8.0, 2.0, 8.0), C_IND)
	_part("Umgebung/Villen_Insel", "Villa_1", Vector3(215.0, 2.5, -50.0), Vector3(12.0, 5.0, 10.0), C_VILLA)
	_part("Umgebung/Villen_Insel", "Villa_2", Vector3(285.0, 2.5, -45.0), Vector3(12.0, 5.0, 10.0), C_VILLA)
	_part("Umgebung/Villen_Insel", "Villa_3", Vector3(225.0, 2.5, 55.0), Vector3(12.0, 5.0, 10.0), C_VILLA)
	_part("Umgebung/Villen_Insel", "Boutique", Vector3(285.0, 1.8, 35.0), Vector3(9.0, 3.6, 8.0), C_VILLA)

	# --- Straßen
	_part("Strassen", "Hauptstrasse", Vector3(0.0, -0.038, 0.0), Vector3(250.0, 0.1, 12.0), C_ASPHALT)
	_part("Strassen", "Gehweg_Nord", Vector3(0.0, -0.028, -8.5), Vector3(250.0, 0.1, 5.0), C_SIDEWALK)
	_part("Strassen", "Gehweg_Sued", Vector3(0.0, -0.028, 8.5), Vector3(250.0, 0.1, 5.0), C_SIDEWALK)
	for side in [-1.0, 1.0]:
		var sx: float = side * 60.0
		var label := "West" if side < 0.0 else "Ost"
		_part("Strassen", "Nebenstrasse_%s" % label, Vector3(sx, -0.04, 0.0), Vector3(12.0, 0.1, 160.0), C_ASPHALT)
		_part("Strassen", "Gehweg_%s_A" % label, Vector3(sx - 8.5, -0.031, 0.0), Vector3(5.0, 0.1, 160.0), C_SIDEWALK)
		_part("Strassen", "Gehweg_%s_B" % label, Vector3(sx + 8.5, -0.031, 0.0), Vector3(5.0, 0.1, 160.0), C_SIDEWALK)

	# --- Häuserreihe Nord, 10 Häuser, 8 x 8 m, Mitte z = -12
	for i in 10:
		var x := -40.0 + float(i) * 8.0
		if i == 3:
			_part("Gebaeude/Kiosk", "Baukoerper", Vector3(x, 3.0, -12.0), Vector3(8.0, 6.0, 8.0), C_KIOSK)
		elif i == 7:
			_part("Gebaeude/Privathaus", "Baukoerper", Vector3(x, 3.0, -12.0), Vector3(8.0, 6.0, 8.0), C_PRIVATE)
		else:
			_part("Gebaeude/Haus_%02d" % (i + 1), "Baukoerper", Vector3(x, 3.0, -12.0), Vector3(8.0, 6.0, 8.0), C_HOUSE)

	# --- Wohnung und Hehler-Hof
	_part("Gebaeude/Wohnung", "Baukoerper", Vector3(10.0, 1.6, 20.0), Vector3(7.0, 3.2, 5.0), C_HOME)
	_part("Gebaeude/HehlerHof", "Mauer_West", Vector3(-22.0, 1.4, 20.0), Vector3(0.4, 2.8, 10.0), C_FENCE)
	_part("Gebaeude/HehlerHof", "Mauer_Ost", Vector3(-10.0, 1.4, 20.0), Vector3(0.4, 2.8, 10.0), C_FENCE)
	_part("Gebaeude/HehlerHof", "Mauer_Sued", Vector3(-16.0, 1.4, 25.0), Vector3(12.0, 2.8, 0.4), C_FENCE)
	_part("Gebaeude/HehlerHof", "Mauer_Nord_Links", Vector3(-20.0, 1.4, 15.0), Vector3(4.0, 2.8, 0.4), C_FENCE)
	_part("Gebaeude/HehlerHof", "Mauer_Nord_Rechts", Vector3(-12.0, 1.4, 15.0), Vector3(4.0, 2.8, 0.4), C_FENCE)

	# --- Tankstelle
	_part("Gebaeude/Tankstelle", "Shop", Vector3(-75.0, 1.8, -18.0), Vector3(10.0, 3.6, 7.0), C_GAS)
	_part("Gebaeude/Tankstelle", "Dach", Vector3(-75.0, 5.2, -9.0), Vector3(16.0, 0.4, 9.0), C_GAS_ROOF)
	for px in [-81.0, -69.0]:
		for pz in [-13.0, -5.0]:
			_part("Gebaeude/Tankstelle", "Stuetze_%d_%d" % [int(px), int(-pz)], Vector3(px, 2.6, pz), Vector3(0.4, 5.0, 0.4), C_GAS_ROOF)
	_part("Gebaeude/Tankstelle", "Zapfsaeule_1", Vector3(-78.0, 0.8, -9.0), Vector3(1.0, 1.6, 0.7), C_PUMP)
	_part("Gebaeude/Tankstelle", "Zapfsaeule_2", Vector3(-72.0, 0.8, -9.0), Vector3(1.0, 1.6, 0.7), C_PUMP)

	# --- Juwelier und Polizeiwache
	_part("Gebaeude/Juwelier", "Baukoerper", Vector3(68.0, 1.9, -18.0), Vector3(9.0, 3.8, 7.0), C_JEWEL)
	_part("Gebaeude/Polizeiwache", "Baukoerper", Vector3(20.0, 4.0, 45.0), Vector3(18.0, 8.0, 10.0), C_POLICE)

	# --- Marker
	_marker("ApartmentStart", Vector3(10.0, 0.2, 20.4), Vector2(0.0, 26.0), "Spielerstart in der Wohnung")
	_marker("HehlerHof", Vector3(-16.0, 0.2, 20.0), Vector2(0.0, 0.0), "Beute verkaufen und kaufen")
	_marker("KioskTheke", Vector3(-16.0, 0.2, -10.4), Vector2(-16.0, 26.0), "Tresen im Kiosk")
	_marker("KioskKasse", Vector3(-14.8, 0.2, -10.4), Vector2(16.0, 26.0), "Kasse Kiosk (150 Geld)")
	_marker("TankstelleKasse", Vector3(-77.5, 0.2, -15.4), Vector2(0.0, 24.0), "Kasse Tankstelle (300 Geld)")
	_marker("JuwelierVitrine", Vector3(68.0, 0.2, -17.4), Vector2(22.0, 20.0), "Vitrine Juwelier")
	_marker("PrivathausBeute", Vector3(16.0, 0.2, -15.0), Vector2(24.0, 8.0), "Beute im Privathaus")
	_marker("CopSpawn_1", Vector3(14.0, 0.2, 39.4), Vector2(0.0, -22.0), "Polizei startet hier")
	_marker("CopSpawn_2", Vector3(20.0, 0.2, 39.4), Vector2(0.0, -22.0), "Polizei startet hier")
	_marker("CopSpawn_3", Vector3(26.0, 0.2, 39.4), Vector2(0.0, -22.0), "Polizei startet hier")
	_marker("Sperre_West", Vector3(-123.5, 0.2, 0.0), Vector2(0.0, 26.0), "Bruecke West, offen ab Stufe 2")
	_marker("Sperre_Ost", Vector3(123.5, 0.2, 0.0), Vector2(0.0, 26.0), "Bruecke Ost, offen ab Stufe 3")


# ---------------------------------------------------------------- Szene

func _ensure_group(scene_root: Node3D, groups: Dictionary, path: String) -> Node3D:
	if groups.has(path):
		return groups[path]
	var parent: Node3D = scene_root
	var current_path := ""
	for segment in path.split("/"):
		current_path = segment if current_path == "" else current_path + "/" + segment
		if not groups.has(current_path):
			var node := Node3D.new()
			node.name = segment
			parent.add_child(node)
			node.owner = scene_root
			groups[current_path] = node
		parent = groups[current_path]
	return parent


func _material(cache: Dictionary, color: Color) -> StandardMaterial3D:
	var key := color.to_html(false)
	if cache.has(key):
		return cache[key]
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.85
	cache[key] = material
	return material


func _build_scene() -> void:
	var scene_root := Node3D.new()
	scene_root.name = "Grundriss"
	var groups := {}
	var materials := {}
	var mesh_count := 0
	var body_count := 0

	for part in _parts:
		var parent := _ensure_group(scene_root, groups, part.group)
		var body := StaticBody3D.new()
		body.name = part.name
		body.position = part.pos
		body.collision_layer = 1
		body.collision_mask = 0
		parent.add_child(body)
		body.owner = scene_root
		body_count += 1
		var mesh_instance := MeshInstance3D.new()
		mesh_instance.name = "Mesh"
		var box_mesh := BoxMesh.new()
		box_mesh.size = part.size
		mesh_instance.mesh = box_mesh
		mesh_instance.material_override = _material(materials, part.color)
		body.add_child(mesh_instance)
		mesh_instance.owner = scene_root
		mesh_count += 1
		if part.collide:
			var shape := CollisionShape3D.new()
			shape.name = "Form"
			var box_shape := BoxShape3D.new()
			box_shape.size = part.size
			shape.shape = box_shape
			body.add_child(shape)
			shape.owner = scene_root

	var marker_parent := _ensure_group(scene_root, groups, "Marker")
	for marker_data in _markers:
		var marker := Marker3D.new()
		marker.name = marker_data.name
		marker.position = marker_data.pos
		marker_parent.add_child(marker)
		marker.owner = scene_root

	var hilfe := _ensure_group(scene_root, groups, "Hilfe")
	var player_scene: PackedScene = load("res://scenes/player.tscn")
	var player: Node3D = player_scene.instantiate()
	player.name = "Player"
	player.position = Vector3(10.0, 0.2, 13.5)
	hilfe.add_child(player)
	player.owner = scene_root

	var sun := DirectionalLight3D.new()
	sun.name = "Sonne"
	sun.rotation_degrees = Vector3(-50.0, -35.0, 0.0)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	hilfe.add_child(sun)
	sun.owner = scene_root

	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	sky.sky_material = ProceduralSkyMaterial.new()
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	environment.ambient_light_energy = 1.0
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	var world_environment := WorldEnvironment.new()
	world_environment.name = "Umwelt"
	world_environment.environment = environment
	hilfe.add_child(world_environment)
	world_environment.owner = scene_root

	var packed := PackedScene.new()
	var pack_err := packed.pack(scene_root)
	if pack_err != OK:
		push_error("Szene konnte nicht gepackt werden: %d" % pack_err)
	var save_err := ResourceSaver.save(packed, SCENE_PATH)
	print("Szene gespeichert: ", SCENE_PATH, " (Fehler: ", save_err, ")")
	print("Teile: ", _parts.size(), " | Meshes: ", mesh_count, " | Feste Koerper: ", body_count, " | Marker: ", _markers.size())
	scene_root.free()


# ---------------------------------------------------------------- Bild (SVG)

func _px(x: float) -> float:
	return M_X + (x + 125.0) * M_SCALE


func _py(z: float) -> float:
	return M_Y + (z + 125.0) * M_SCALE


func _rect(x: float, y: float, w: float, h: float, fill: String, extra := "") -> String:
	return '<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" fill="%s"%s/>' % [x, y, w, h, fill, extra]


func _text(x: float, y: float, content: String, size_px: float, fill: String, anchor := "middle", extra := "") -> String:
	return '<text x="%.1f" y="%.1f" font-size="%.1f" fill="%s" text-anchor="%s" font-family="Segoe UI, Arial, sans-serif"%s>%s</text>' % [x, y, size_px, fill, anchor, extra, content]


func _num(value: float) -> String:
	if absf(value - roundf(value)) < 0.01:
		return str(int(roundf(value)))
	return str(snappedf(value, 0.1))


func _part_rect_main(part: Dictionary, extra: String) -> String:
	var pos: Vector3 = part.pos
	var size: Vector3 = part.size
	return _rect(_px(pos.x - size.x * 0.5), _py(pos.z - size.z * 0.5), size.x * M_SCALE, size.z * M_SCALE, part.color.to_html(false), extra)


func _write_svg() -> void:
	var lines: Array[String] = []
	lines.append('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 1500" width="1200" height="1500">')
	lines.append(_rect(0.0, 0.0, 1200.0, 1500.0, "#f4f1e8"))
	lines.append(_text(100.0, 52.0, "Kleinstadt – Grundriss Stufe 1 (Grau-Vorlage)", 28.0, "#1f2328", "start", ' font-weight="bold"'))
	lines.append(_text(100.0, 80.0, "Stadt 250 × 250 m · Raster 10 m · Norden ist oben · Koordinaten in Metern, Mitte = 0/0", 14.0, "#3a3f47", "start"))

	# --- Übersicht ganze Welt (oben rechts)
	lines.append(_text(INSET_X, 34.0, "Ganze Welt: 700 × 400 m", 12.0, "#1f2328", "start", ' font-weight="bold"'))
	for part in _parts:
		if not String(part.group).begins_with("Umgebung"):
			continue
		var pos: Vector3 = part.pos
		var size: Vector3 = part.size
		var ix := INSET_X + (pos.x - size.x * 0.5 + 350.0) * INSET_SCALE
		var iy := INSET_Y + (pos.z - size.z * 0.5 + 200.0) * INSET_SCALE
		lines.append(_rect(ix, iy, size.x * INSET_SCALE, size.z * INSET_SCALE, part.color.to_html(false), ' stroke="#000000" stroke-opacity="0.2" stroke-width="0.5"'))
	lines.append(_text(INSET_X + 140.0, INSET_Y + 172.0, "Mitte: Stufe 1 · West: Stufe 2 · Ost: Stufe 3", 11.0, "#3a3f47", "middle"))

	# --- Hauptkarte: Stadt
	lines.append(_rect(100.0, 240.0, 1000.0, 1000.0, C_LAND.to_html(false), ' stroke="#1f2328" stroke-opacity="0.5" stroke-width="2"'))
	for k in 26:
		var gx := 100.0 + float(k) * 40.0
		var gy := 240.0 + float(k) * 40.0
		lines.append('<line x1="%.1f" y1="240.0" x2="%.1f" y2="1240.0" stroke="#ffffff" stroke-opacity="0.07" stroke-width="1"/>' % [gx, gx])
		lines.append('<line x1="100.0" y1="%.1f" x2="1100.0" y2="%.1f" stroke="#ffffff" stroke-opacity="0.07" stroke-width="1"/>' % [gy, gy])

	# Straßen: erst Gehwege, dann Asphalt
	for pass_sidewalk in [true, false]:
		for part in _parts:
			if part.group != "Strassen":
				continue
			var is_sidewalk: bool = String(part.name).contains("Gehweg")
			if is_sidewalk != pass_sidewalk:
				continue
			lines.append(_part_rect_main(part, ""))

	# Gebäude
	for part in _parts:
		if not String(part.group).begins_with("Gebaeude/"):
			continue
		lines.append(_part_rect_main(part, ' stroke="#000000" stroke-opacity="0.35" stroke-width="1"'))

	# Hausnummern der Kulissenhäuser
	for i in 10:
		if i == 3 or i == 7:
			continue
		var hx := _px(-40.0 + float(i) * 8.0)
		var hy := _py(-12.0) + 3.0
		lines.append(_text(hx, hy, str(i + 1), 9.0, "#2a2e35", "middle", ' font-weight="bold"'))

	# Gebäude-Beschriftung
	var halo := ' paint-order="stroke" stroke="#f4f1e8" stroke-width="4" stroke-linejoin="round" font-weight="bold"'
	var building_labels := [
		{"text": "Kiosk", "x": -16.0, "z": -21.0, "size": 14.0},
		{"text": "Privathaus", "x": 16.0, "z": -21.0, "size": 14.0},
		{"text": "Tankstelle", "x": -75.0, "z": -27.0, "size": 14.0},
		{"text": "Juwelier", "x": 68.0, "z": -27.0, "size": 14.0},
		{"text": "Wohnung", "x": 10.0, "z": 12.6, "size": 13.0},
		{"text": "Hehler-Hof", "x": -16.0, "z": 30.2, "size": 13.0},
		{"text": "Polizeiwache", "x": 20.0, "z": 55.0, "size": 14.0},
	]
	for label in building_labels:
		lines.append(_text(_px(label.x), _py(label.z), label.text, label.size, "#1f2328", "middle", halo))

	# Straßen-Beschriftung
	var road_halo := ' paint-order="stroke" stroke="#1c1c20" stroke-width="3" stroke-linejoin="round" font-weight="bold"'
	lines.append(_text(_px(-121.0), _py(0.0) + 4.0, "Hauptstraße 12 m", 12.0, "#e8e8ee", "start", road_halo))
	lines.append(_text(_px(-60.0), _py(83.0), "Nebenstraße 12 m", 11.0, "#e8e8ee", "middle", road_halo))
	lines.append(_text(_px(60.0), _py(83.0), "Nebenstraße 12 m", 11.0, "#e8e8ee", "middle", road_halo))

	# Nordpfeil
	lines.append('<polygon points="1140,258 1130,286 1140,279 1150,286" fill="#1f2328"/>')
	lines.append(_text(1140.0, 250.0, "N", 14.0, "#1f2328", "middle", ' font-weight="bold"'))

	# Marker
	for i in _markers.size():
		var marker_data: Dictionary = _markers[i]
		var mpos: Vector3 = marker_data.pos
		var off: Vector2 = marker_data.off
		var mx := _px(mpos.x)
		var my := _py(mpos.z)
		var bx := mx + off.x
		var by := my + off.y
		lines.append('<circle cx="%.1f" cy="%.1f" r="2.5" fill="#ffd54a" stroke="#1f2328" stroke-width="1"/>' % [mx, my])
		if off != Vector2.ZERO:
			lines.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="#ffd54a" stroke-width="1.5"/>' % [mx, my, bx, by])
		lines.append('<circle cx="%.1f" cy="%.1f" r="9" fill="#ffd54a" stroke="#1f2328" stroke-width="1.5"/>' % [bx, by])
		lines.append(_text(bx, by + 3.5, str(i + 1), 10.0, "#1f2328", "middle", ' font-weight="bold"'))

	# Legende
	lines.append(_text(100.0, 1292.0, "Marker (Marker3D in der Szene)", 16.0, "#1f2328", "start", ' font-weight="bold"'))
	for i in _markers.size():
		var marker_data: Dictionary = _markers[i]
		var mpos: Vector3 = marker_data.pos
		var col := 0 if i < 6 else 1
		var row := i if i < 6 else i - 6
		var lx := 100.0 + float(col) * 520.0
		var ly := 1324.0 + float(row) * 28.0
		var item := "M%d  %s  (%s, %s) – %s" % [i + 1, marker_data.name, _num(mpos.x), _num(mpos.z), marker_data.note]
		lines.append(_text(lx, ly, item, 13.0, "#1f2328", "start"))

	lines.append('</svg>')

	var file := FileAccess.open(SVG_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Bild konnte nicht geschrieben werden: %s" % SVG_PATH)
		return
	file.store_string("\n".join(lines) + "\n")
	file.close()
	print("Bild gespeichert: ", SVG_PATH)
