extends Node

@export var herd_radius := 18.0

func _process(_delta: float) -> void:
	var elephants := get_tree().get_nodes_in_group("herd_elephants")
	for elephant in elephants:
		if not elephant is Node3D:
			continue
		for animal in get_tree().get_nodes_in_group("animals"):
			if not animal is Node3D:
				continue
			if bool(animal.get("predator")) and elephant.global_position.distance_to(animal.global_position) < herd_radius:
				elephant.aggressive = true
				elephant.target = animal
				elephant.state = "attack"
				MissionSystem.notify("defend")
