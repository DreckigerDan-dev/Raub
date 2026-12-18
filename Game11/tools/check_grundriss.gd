extends SceneTree

## Prüft den grauen Grundriss: lädt die Szene, zählt Bauteile und prüft Marker und Spieler.
## godot --headless --path . --script res://tools/check_grundriss.gd

const MARKER_NAMES := [
	"ApartmentStart", "HehlerHof", "KioskTheke", "KioskKasse", "TankstelleKasse",
	"JuwelierVitrine", "PrivathausBeute", "CopSpawn_1", "CopSpawn_2", "CopSpawn_3",
	"Sperre_West", "Sperre_Ost",
]
const REQUIRED_GROUPS := [
	"Kiosk", "Privathaus", "Wohnung", "HehlerHof", "Tankstelle", "Juwelier",
	"Polizeiwache", "Haus_01", "Haus_10",
]


func _initialize() -> void:
	var packed: PackedScene = load("res://scenes/city_grundriss.tscn")
	if packed == null:
		print("FEHLER: city_grundriss.tscn fehlt")
		quit(1)
		return
	var scene := packed.instantiate()
	root.add_child(scene)
	for i in 6:
		await process_frame
	await create_timer(0.3).timeout

	var meshes := scene.find_children("*", "MeshInstance3D", true, false)
	var bodies := scene.find_children("*", "StaticBody3D", true, false)
	var markers := scene.find_children("*", "Marker3D", true, false)
	print("Meshes: ", meshes.size())
	print("Feste Körper: ", bodies.size())
	print("Marker: ", markers.size())

	var missing: Array[String] = []
	for marker_name in MARKER_NAMES:
		if scene.find_child(marker_name, true, false) == null:
			missing.append("Marker " + marker_name)
	for group_name in REQUIRED_GROUPS:
		if scene.find_child(group_name, true, false) == null:
			missing.append("Gruppe " + group_name)
	print("Fehlt: ", missing)

	var player := get_first_node_in_group("player")
	print("Spieler: ", player != null)
	if player != null:
		await physics_frame
		await physics_frame
		print("Spieler steht bei y = ", player.global_position.y, " (Boden erreicht, wenn y < 0.5)")

	print("TEST FERTIG")
	quit(0 if missing.is_empty() else 1)
