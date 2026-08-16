extends Node

const SAVE_PATH := "user://yaanai_save.json"

func save_game() -> void:
	var player := GameManager.player
	var world := GameManager.world
	var data := {
		"player_position": [0.0, 3.0, 0.0],
		"health": 100.0,
		"hunger": 100.0,
		"thirst": 100.0,
		"stamina": 100.0,
		"mission": MissionSystem.current_index,
		"time": 0.25,
		"world_state": {}
	}
	if player != null:
		data.player_position = [player.global_position.x, player.global_position.y, player.global_position.z]
		if player.has_node("Needs"):
			var needs := player.get_node("Needs")
			data.health = needs.health
			data.hunger = needs.hunger
			data.thirst = needs.thirst
			data.stamina = needs.stamina
	if world != null and world.has_node("DayNightSystem"):
		data.time = world.get_node("DayNightSystem").time_of_day
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))
	file.close()

func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false
	var data = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if typeof(data) != TYPE_DICTIONARY:
		return false
	await get_tree().process_frame
	var player := GameManager.player
	var world := GameManager.world
	if player != null:
		var position_array: Array = data.get("player_position", [0.0, 3.0, 0.0])
		player.global_position = Vector3(position_array[0], position_array[1], position_array[2])
		if player.has_node("Needs"):
			var needs := player.get_node("Needs")
			needs.health = data.get("health", 100.0)
			needs.hunger = data.get("hunger", 100.0)
			needs.thirst = data.get("thirst", 100.0)
			needs.stamina = data.get("stamina", 100.0)
	MissionSystem.current_index = data.get("mission", 0)
	MissionSystem.changed.emit(MissionSystem.get_current_text())
	if world != null and world.has_node("DayNightSystem"):
		world.get_node("DayNightSystem").time_of_day = data.get("time", 0.25)
	return true
