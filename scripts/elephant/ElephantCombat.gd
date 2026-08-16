extends Node3D

@export var hit_radius := 5.0

var cooldown := 0.0
@onready var needs: Node = $"../Needs"

func _process(delta: float) -> void:
	cooldown = max(0.0, cooldown - delta)

func attack(kind: String) -> bool:
	if cooldown > 0.0:
		return false
	var costs := {"tusk": 14.0, "trunk": 10.0, "stomp": 22.0, "charge": 28.0, "push": 12.0}
	var damage_values := {"tusk": 26.0, "trunk": 16.0, "stomp": 34.0, "charge": 42.0, "push": 12.0}
	var cost := float(costs.get(kind, 10.0))
	if not needs.spend_stamina(cost):
		return false
	cooldown = 1.4 if kind == "stomp" else 0.8
	if kind == "charge":
		cooldown = 2.0
	var damage := float(damage_values.get(kind, 12.0))
	for animal in get_tree().get_nodes_in_group("animals"):
		if animal is Node3D and global_position.distance_to(animal.global_position) <= hit_radius:
			var direction := (animal.global_position - global_position).normalized()
			if animal.has_method("take_damage"):
				animal.take_damage(damage, direction * 8.0)
	var camera := get_viewport().get_camera_3d()
	if kind in ["stomp", "charge"] and camera != null and camera.has_method("add_trauma"):
		camera.add_trauma(0.45)
	return true
