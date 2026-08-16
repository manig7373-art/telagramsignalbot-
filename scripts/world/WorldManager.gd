extends Node3D

const AnimalAI := preload("res://scripts/animals/AnimalAI.gd")
const PredatorAI := preload("res://scripts/animals/PredatorAI.gd")

func _ready() -> void:
	GameManager.world = self
	randomize()
	build_world()
	spawn_player()
	spawn_animals()

func make_mat(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	return material

func add_mesh(mesh_name: String, mesh: Mesh, pos: Vector3, material: Material, group_name: String = "") -> StaticBody3D:
	var node := StaticBody3D.new()
	node.name = mesh_name
	node.position = pos
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	node.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	collision.shape = BoxShape3D.new()
	collision.shape.size = Vector3(3.0, 3.0, 3.0)
	node.add_child(collision)
	add_child(node)
	if group_name != "":
		node.add_to_group(group_name)
	return node

func build_world() -> void:
	var ground := PlaneMesh.new()
	ground.size = Vector2(420.0, 420.0)
	add_mesh("OpenGrassland", ground, Vector3.ZERO, make_mat(Color.DARK_GREEN))
	for i in 170:
		var trunk := CylinderMesh.new()
		trunk.height = randf_range(5.0, 12.0)
		trunk.top_radius = 0.35
		trunk.bottom_radius = 0.6
		var pos := Vector3(randf_range(-190.0, 190.0), trunk.height / 2.0, randf_range(-190.0, 190.0))
		add_mesh("LargeTree", trunk, pos, make_mat(Color.SADDLE_BROWN))
		var leaves := SphereMesh.new()
		leaves.radius = randf_range(2.5, 4.5)
		var leaf_node := add_mesh("Leaves", leaves, pos + Vector3(0.0, trunk.height / 2.0 + 2.0, 0.0), make_mat(Color.FOREST_GREEN), "food")
		leaf_node.set_meta("nutrition", 18.0)
	for i in 120:
		var bush := SphereMesh.new()
		bush.radius = randf_range(0.7, 1.7)
		var bush_node := add_mesh("BushFood", bush, Vector3(randf_range(-180.0, 180.0), 0.8, randf_range(-180.0, 180.0)), make_mat(Color.GREEN), "food")
		bush_node.set_meta("nutrition", 25.0)
	for i in 45:
		var rock := SphereMesh.new()
		rock.radius = randf_range(1.0, 3.0)
		add_mesh("RockHill", rock, Vector3(randf_range(-190.0, 190.0), 1.0, randf_range(-190.0, 190.0)), make_mat(Color.DIM_GRAY))
	var river := BoxMesh.new()
	river.size = Vector3(20.0, 0.15, 360.0)
	add_mesh("RiverWater", river, Vector3(65.0, 0.05, 0.0), make_mat(Color(0.1, 0.35, 0.7, 0.75)), "water")
	var pond := CylinderMesh.new()
	pond.top_radius = 22.0
	pond.bottom_radius = 22.0
	pond.height = 0.2
	add_mesh("PondWater", pond, Vector3(-75.0, 0.08, -55.0), make_mat(Color(0.05, 0.25, 0.55, 0.8)), "water")
	var waterfall := BoxMesh.new()
	waterfall.size = Vector3(12.0, 30.0, 1.0)
	add_mesh("Waterfall", waterfall, Vector3(65.0, 15.0, -175.0), make_mat(Color(0.6, 0.8, 1.0, 0.7)), "water")
	for mountain_pos in [Vector3(-110.0, 0.0, 80.0), Vector3(120.0, 0.0, 95.0), Vector3(-120.0, 0.0, -130.0)]:
		var mountain := SphereMesh.new()
		mountain.radius = 18.0
		add_mesh("Mountain", mountain, mountain_pos + Vector3(0.0, 8.0, 0.0), make_mat(Color.DARK_OLIVE_GREEN))

func spawn_player() -> void:
	var player := preload("res://scenes/PlayerElephant.tscn").instantiate()
	player.position = Vector3(0.0, 3.0, 20.0)
	add_child(player)

func spawn_animals() -> void:
	var animal_specs := [["tiger", true], ["lion", true], ["bear", true], ["deer", false], ["monkey", false], ["boar", false], ["bird", false]]
	for spec in animal_specs:
		var count := 3 if spec[1] else 8
		for i in count:
			make_animal(spec[0], spec[1], Vector3(randf_range(-150.0, 150.0), 2.0, randf_range(-150.0, 150.0)))
	for i in 5:
		var elephant := make_animal("wild_elephant", false, Vector3(-120.0 + randf_range(-8.0, 8.0), 2.0, 40.0 + randf_range(-8.0, 8.0)))
		elephant.add_to_group("herd_elephants")
		elephant.health = 120.0
		elephant.speed = 2.8
	MissionSystem.notify("herd")

func make_animal(species_name: String, is_predator: bool, pos: Vector3) -> CharacterBody3D:
	var animal := CharacterBody3D.new()
	animal.name = species_name.capitalize()
	animal.set_script(PredatorAI if is_predator else AnimalAI)
	animal.species = species_name
	animal.predator = is_predator
	animal.position = pos
	var mesh_instance := MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = 1.2 if species_name.contains("elephant") else 0.7
	mesh.height = 3.0 if species_name.contains("elephant") else 1.6
	mesh_instance.mesh = mesh
	mesh_instance.material_override = make_mat(Color.ORANGE_RED if is_predator else Color.BURLYWOOD)
	animal.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = mesh.radius
	shape.height = mesh.height
	collision.shape = shape
	animal.add_child(collision)
	add_child(animal)
	return animal
