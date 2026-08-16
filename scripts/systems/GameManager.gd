extends Node

signal game_started

var player: Node3D
var world: Node
var paused := false
var settings := {
	"graphics_quality": 1,
	"fullscreen": false,
	"master_volume": 0.8,
	"music_volume": 0.6,
	"effects_volume": 0.8,
	"mouse_sensitivity": 0.004,
	"camera_sensitivity": 1.0
}

func new_game() -> void:
	get_tree().change_scene_to_file("res://scenes/JungleWorld.tscn")
	game_started.emit()

func continue_game() -> void:
	get_tree().change_scene_to_file("res://scenes/JungleWorld.tscn")
	call_deferred("_load_after_scene")

func _load_after_scene() -> void:
	SaveSystem.load_game()

func set_paused(value: bool) -> void:
	paused = value
	get_tree().paused = value

func quit_game() -> void:
	get_tree().quit()
