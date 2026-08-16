extends CanvasLayer

@onready var bars := {
	"health": $HUD/Health,
	"hunger": $HUD/Hunger,
	"thirst": $HUD/Thirst,
	"stamina": $HUD/Stamina
}

func _ready() -> void:
	MissionSystem.changed.connect(_on_mission_changed)
	MissionSystem.completed.connect(_on_mission_completed)
	call_deferred("bind")

func bind() -> void:
	if GameManager.player != null and GameManager.player.has_node("Needs"):
		GameManager.player.get_node("Needs").changed.connect(update)

func update(health: float, hunger: float, thirst: float, stamina: float) -> void:
	bars.health.value = health
	bars.hunger.value = hunger
	bars.thirst.value = thirst
	bars.stamina.value = stamina
	if thirst < 25.0:
		$HUD/Message.text = "THIRSTY - Find water"
	elif stamina < 20.0:
		$HUD/Message.text = "LOW STAMINA - Rest"
	else:
		$HUD/Message.text = ""
	var warning := false
	for animal in get_tree().get_nodes_in_group("animals"):
		if bool(animal.get("predator")) and GameManager.player != null and animal.global_position.distance_to(GameManager.player.global_position) < 30.0:
			warning = true
	$HUD/Warning.text = "PREDATOR NEARBY" if warning else ""

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("pause"):
		$Pause.visible = not $Pause.visible
		GameManager.set_paused($Pause.visible)

func _on_mission_changed(text: String) -> void:
	$HUD/Objective.text = "Objective: " + text

func _on_mission_completed(text: String) -> void:
	$HUD/Message.text = "Completed: " + text

func _on_resume_pressed() -> void:
	$Pause.visible = false
	GameManager.set_paused(false)

func _on_save_pressed() -> void:
	SaveSystem.save_game()

func _on_main_menu_pressed() -> void:
	GameManager.set_paused(false)
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
