extends CharacterBody3D

@export var species := "deer"
@export var predator := false
@export var health := 60.0
@export var speed := 3.0
@export var detect_range := 22.0
@export var aggressive := false
@export var food_preferences := PackedStringArray(["grass", "plants"])

var target: Node3D
var state := "wander"
var wander_target := Vector3.ZERO
var active := true

func _ready() -> void:
	add_to_group("animals")
	choose_wander()

func _physics_process(delta: float) -> void:
	var player := GameManager.player
	active = player == null or global_position.distance_to(player.global_position) < 120.0
	visible = active
	if not active:
		return
	if player != null and global_position.distance_to(player.global_position) < detect_range:
		if predator or aggressive:
			state = "attack"
			target = player
		else:
			state = "flee"
			target = player
	match state:
		"attack":
			if target != null:
				move_towards(target.global_position, speed * 1.4, delta)
				if global_position.distance_to(target.global_position) < 4.0 and target.has_node("Needs"):
					target.get_node("Needs").damage(delta * 12.0)
		"flee":
			if target != null:
				var flee_pos := global_position + (global_position - target.global_position).normalized() * 20.0
				move_towards(flee_pos, speed * 1.8, delta)
		_:
			if global_position.distance_to(wander_target) < 2.0:
				choose_wander()
			move_towards(wander_target, speed, delta)

func choose_wander() -> void:
	wander_target = global_position + Vector3(randf_range(-25.0, 25.0), 0.0, randf_range(-25.0, 25.0))

func move_towards(pos: Vector3, move_speed: float, delta: float) -> void:
	var direction := pos - global_position
	direction.y = 0.0
	if direction.length() > 0.1:
		velocity = direction.normalized() * move_speed
		look_at(global_position + direction.normalized(), Vector3.UP)
	velocity.y -= 20.0 * delta
	move_and_slide()

func take_damage(damage: float, knockback: Vector3 = Vector3.ZERO) -> void:
	health -= damage
	velocity += knockback
	if health <= 0.0:
		if predator:
			MissionSystem.notify("predator")
		queue_free()
	elif health < 25.0 and predator:
		state = "flee"
		target = GameManager.player
