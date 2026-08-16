extends CharacterBody3D

@onready var needs: Node = $Needs
@onready var combat: Node3D = $Combat

var walk_speed := 5.0
var run_speed := 9.0
var sprint_speed := 14.0
var turn_speed := 1.9
var gravity := 20.0

func _ready() -> void:
	GameManager.player = self

func _physics_process(delta: float) -> void:
	var forward := Input.get_action_strength("move_forward") - Input.get_action_strength("move_back")
	var turning := Input.get_action_strength("turn_right") - Input.get_action_strength("turn_left")
	rotate_y(-turning * turn_speed * delta)
	var speed := walk_speed
	if Input.is_action_pressed("run") and needs.stamina > 1.0:
		speed = run_speed
		needs.spend_stamina(delta * 8.0)
	if Input.is_action_pressed("charge") and needs.stamina > 5.0:
		speed = sprint_speed
		needs.spend_stamina(delta * 16.0)
	velocity = -global_transform.basis.z * forward * speed
	velocity.y -= gravity * delta
	move_and_slide()
	if Input.is_action_just_pressed("attack_primary"):
		combat.attack("tusk")
	if Input.is_action_just_pressed("attack_secondary"):
		combat.attack("trunk")
	if Input.is_action_just_pressed("stomp"):
		combat.attack("stomp")
	if Input.is_action_just_pressed("interact"):
		interact()
	if Input.is_action_pressed("rest"):
		needs.rest(delta)
		MissionSystem.notify("night")

func interact() -> void:
	var best: Node3D = null
	var dist := 999.0
	var candidates := []
	candidates.append_array(get_tree().get_nodes_in_group("food"))
	candidates.append_array(get_tree().get_nodes_in_group("water"))
	for node in candidates:
		if node is Node3D:
			var d := global_position.distance_to(node.global_position)
			if d < dist and d < 7.0:
				best = node
				dist = d
	if best == null:
		return
	if best.is_in_group("food"):
		needs.eat(float(best.get_meta("nutrition", 25.0)))
	if best.is_in_group("water"):
		needs.drink(40.0)
