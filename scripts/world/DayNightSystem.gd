extends Node

@export var day_length := 900.0

var time_of_day := 0.28

@onready var sun: DirectionalLight3D = $Sun
@onready var moon: DirectionalLight3D = $Moon
@onready var world_environment: WorldEnvironment = $WorldEnvironment

func _process(delta: float) -> void:
	time_of_day = fmod(time_of_day + delta / day_length, 1.0)
	var angle := time_of_day * TAU
	sun.rotation_degrees = Vector3(rad_to_deg(angle) - 90.0, 35.0, 0.0)
	moon.rotation_degrees = Vector3(rad_to_deg(angle) + 90.0, 0.0, 0.0)
	var night := time_of_day < 0.22 or time_of_day > 0.78
	sun.light_energy = 0.25 if night else 1.3
	moon.light_energy = 0.45 if night else 0.05
	if world_environment.environment != null:
		world_environment.environment.fog_enabled = true
		world_environment.environment.fog_density = 0.045 if night else 0.018
