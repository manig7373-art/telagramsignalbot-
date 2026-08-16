extends Camera3D

var target: Node3D
var yaw := 0.0
var pitch := -0.28
var distance := 14.0
var trauma := 0.0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		yaw -= event.relative.x * GameManager.settings.mouse_sensitivity
		pitch = clamp(pitch - event.relative.y * GameManager.settings.mouse_sensitivity, -0.8, 0.25)
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_UP:
		distance = max(7.0, distance - 1.0)
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
		distance = min(24.0, distance + 1.0)

func _process(delta: float) -> void:
	if target == null:
		target = GameManager.player
	if target != null:
		var offset := Vector3(sin(yaw) * cos(pitch), sin(pitch), cos(yaw) * cos(pitch)) * distance
		global_position = global_position.lerp(target.global_position + Vector3(0.0, 5.0, 0.0) + offset, delta * 7.0)
		look_at(target.global_position + Vector3(0.0, 3.0, 0.0), Vector3.UP)
	trauma = max(0.0, trauma - delta * 1.8)
	if trauma > 0.0:
		h_offset = randf_range(-trauma, trauma)
		v_offset = randf_range(-trauma, trauma)
	else:
		h_offset = 0.0
		v_offset = 0.0

func add_trauma(value: float) -> void:
	trauma = clamp(trauma + value, 0.0, 1.0)
