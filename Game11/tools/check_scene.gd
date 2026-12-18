extends SceneTree

## Automatischer Test für M1. Läuft ohne Fenster:
## godot --headless --path . --script res://tools/check_scene.gd


func _initialize() -> void:
	var packed: PackedScene = load("res://scenes/test_range.tscn")
	if packed == null:
		print("FEHLER: test_range.tscn nicht geladen")
		quit(1)
		return
	var main := packed.instantiate()
	root.add_child(main)
	for i in 4:
		await physics_frame

	var player := get_first_node_in_group("player")
	print("Spieler gefunden: ", player != null)
	if player == null:
		quit(1)
		return
	print("Spielerposition: ", player.global_position)
	print("Eingaben vorhanden: ",
		InputMap.has_action("move_forward"), " ",
		InputMap.has_action("fire"), " ",
		InputMap.has_action("reload"), " ",
		InputMap.has_action("toggle_mask"), " ",
		InputMap.has_action("interact"))

	var targets := main.find_children("*", "RigidBody3D", true, false)
	print("Zielscheiben: ", targets.size())
	if targets.is_empty():
		print("FEHLER: keine Zielscheiben im Testgelände")
		quit(1)
		return

	# Schusstest: vor eine Zielscheibe stellen und feuern.
	var target = targets[0]
	player.global_position = Vector3(target.global_position.x, 0.2, target.global_position.z + 5.0)
	player.rotation.y = 0.0
	await physics_frame
	# Kopf auf die Scheibe richten, sonst fliegt der Schuss darüber.
	player.get_node("Head").look_at(target.global_position, Vector3.UP)
	await physics_frame
	for i in 4:
		player._shoot()
		await physics_frame
	await physics_frame
	print("Munition nach 4 Schüssen: ", player.mag)
	print("Zielscheibe liegt: ", target._down)
	print("Zielscheiben-Lebenspunkte: ", target.health)

	# Treffer am Spieler prüfen.
	player.take_damage(30.0)
	print("Spieler-HP nach 30 Schaden: ", player.health)

	print("TEST FERTIG")
	quit(0)
