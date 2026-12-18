extends SceneTree

## Prüft, ob die Teststraße Texturen und Lichter aufbaut.
## godot --headless --path . --script res://tools/check_textures.gd


func _initialize() -> void:
	var packed: PackedScene = load("res://scenes/street_test.tscn")
	if packed == null:
		print("FEHLER: street_test.tscn fehlt")
		quit(1)
		return
	var main := packed.instantiate()
	root.add_child(main)
	for i in 6:
		await process_frame
	await create_timer(0.5).timeout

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
	var lights := main.find_children("*", "OmniLight3D", true, false).size()
	var bodies := main.find_children("*", "StaticBody3D", true, false).size()

	print("Meshes: ", meshes.size())
	print("Mit Textur: ", textured)
	print("Leuchtend: ", emissive)
	print("Lampen: ", lights)
	print("Feste Körper: ", bodies)
	print("TEST FERTIG")
	quit(0)
