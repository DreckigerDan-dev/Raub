extends SceneTree

## Prüft die echte Karte: lädt sie, zählt Bauteile und prüft Grenzen.
## godot --headless --path . --script res://tools/check_city.gd


func _initialize() -> void:
	var packed: PackedScene = load("res://scenes/main.tscn")
	if packed == null:
		print("FEHLER: main.tscn fehlt")
		quit(1)
		return
	var main := packed.instantiate()
	root.add_child(main)
	for i in 8:
		await process_frame
	await create_timer(0.5).timeout

	var player := get_first_node_in_group("player")
	print("Spieler: ", player != null, " bei ", player.global_position if player else "n/a")

	var meshes := main.find_children("*", "MeshInstance3D", true, false)
	var textured := 0
	var emissive := 0
	for node in meshes:
		var mesh_instance: MeshInstance3D = node
		var material := mesh_instance.material_override
		if material is StandardMaterial3D:
			var standard: StandardMaterial3D = material
			if standard.albedo_texture != null:
				textured += 1
			if standard.emission_enabled:
				emissive += 1

	print("Meshes: ", meshes.size())
	print("Mit Textur: ", textured)
	print("Leuchtend: ", emissive)
	print("Feste Körper: ", main.find_children("*", "StaticBody3D", true, false).size())
	print("Lichter: ", main.find_children("*", "OmniLight3D", true, false).size())

	# Grenzen prüfen: kein Bauteil außerhalb 125 Meter
	var out_of_bounds := 0
	for node in main.find_children("*", "Node3D", true, false):
		var spatial: Node3D = node
		if absf(spatial.global_position.x) > 126.0 or absf(spatial.global_position.z) > 126.0:
			out_of_bounds += 1
	print("Außerhalb der Karte: ", out_of_bounds)

	# Boden unter dem Spieler prüfen
	if player != null:
		await physics_frame
		await physics_frame
		print("Spieler steht bei y = ", player.global_position.y, " (Boden ist erreicht, wenn y < 0.5)")

	print("TEST FERTIG")
	quit(0)
