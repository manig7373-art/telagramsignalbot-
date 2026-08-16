extends "res://scripts/animals/AnimalAI.gd"

func _ready() -> void:
	predator = true
	aggressive = true
	super._ready()

func _physics_process(delta: float) -> void:
	if species == "tiger" and health > 25.0:
		speed = 5.2
		detect_range = 34.0
	elif species == "lion":
		speed = 4.6
		detect_range = 28.0
	elif species == "bear":
		speed = 3.8
		detect_range = 20.0
		aggressive = health < 55.0 or (GameManager.player != null and global_position.distance_to(GameManager.player.global_position) < 12.0)
	super._physics_process(delta)
