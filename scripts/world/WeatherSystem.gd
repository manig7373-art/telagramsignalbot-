extends Node3D

var raining := false
var timer := 0.0

func _process(delta: float) -> void:
	timer += delta
	if timer > 45.0:
		timer = 0.0
		raining = randf() < 0.45
		if has_node("Rain"):
			$Rain.emitting = raining
