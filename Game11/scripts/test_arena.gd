extends Node3D

## Testgelände für M1: Boden, Wände, Kisten und drei Zielscheiben.
## Wird in M2 durch die echte Karte ersetzt.

const TARGET_SCENE := preload("res://scenes/target.tscn")


func _ready() -> void:
	_add_box(Vector3(0, -0.5, 0), Vector3(60, 1, 60), Color(0.34, 0.37, 0.31))
	_add_box(Vector3(0, 2, -18), Vector3(40, 4, 1), Color(0.52, 0.52, 0.54))
	_add_box(Vector3(-20, 2, 0), Vector3(1, 4, 40), Color(0.52, 0.52, 0.54))
	_add_box(Vector3(20, 2, 0), Vector3(1, 4, 40), Color(0.52, 0.52, 0.54))
	_add_box(Vector3(0, 1.5, 6), Vector3(6, 3, 1), Color(0.58, 0.47, 0.32))
	_add_box(Vector3(-7, 0.5, 10), Vector3(2, 1, 2), Color(0.42, 0.36, 0.3))
	_add_box(Vector3(8, 0.75, 12), Vector3(1.5, 1.5, 1.5), Color(0.42, 0.36, 0.3))
	for i in 3:
		var target := TARGET_SCENE.instantiate()
		target.position = Vector3(-4.0 + float(i) * 4.0, 0.85, -8.0)
		add_child(target)


func _add_box(center: Vector3, size: Vector3, color: Color) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = 1
	body.collision_mask = 0

	var shape := CollisionShape3D.new()
	var box_shape := BoxShape3D.new()
	box_shape.size = size
	shape.shape = box_shape
	body.add_child(shape)

	var mesh_instance := MeshInstance3D.new()
	var box_mesh := BoxMesh.new()
	box_mesh.size = size
	mesh_instance.mesh = box_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.9
	mesh_instance.material_override = material
	body.add_child(mesh_instance)

	body.position = center
	add_child(body)
