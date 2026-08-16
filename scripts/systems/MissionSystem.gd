extends Node

signal changed(text: String)
signal completed(text: String)

var current_index := 0
var missions := [
	{"id": "water", "text": "Find water and drink", "done": false},
	{"id": "food", "text": "Find food and eat", "done": false},
	{"id": "night", "text": "Survive the night", "done": false},
	{"id": "defend", "text": "Defend an elephant from a tiger", "done": false},
	{"id": "predator", "text": "Defeat a predator", "done": false},
	{"id": "herd", "text": "Find the elephant herd", "done": false},
	{"id": "calf", "text": "Protect a calf", "done": false},
	{"id": "safe", "text": "Reach a safe forest area", "done": false}
]

func _ready() -> void:
	changed.emit(get_current_text())

func get_current_text() -> String:
	if current_index < missions.size():
		return missions[current_index].text
	return "Explore and survive YAANAI"

func notify(event: String) -> void:
	if current_index >= missions.size():
		return
	if missions[current_index].id == event:
		missions[current_index].done = true
		completed.emit(missions[current_index].text)
		current_index += 1
		changed.emit(get_current_text())
