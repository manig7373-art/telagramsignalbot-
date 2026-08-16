extends Node

signal changed(health: float, hunger: float, thirst: float, stamina: float)
signal died

var health := 100.0
var hunger := 100.0
var thirst := 100.0
var stamina := 100.0

func _process(delta: float) -> void:
	hunger = max(0.0, hunger - delta * 0.55)
	thirst = max(0.0, thirst - delta * 0.75)
	if hunger <= 0.0 or thirst <= 0.0:
		damage(delta * 4.0)
	changed.emit(health, hunger, thirst, stamina)

func eat(value: float = 28.0) -> void:
	hunger = min(100.0, hunger + value)
	MissionSystem.notify("food")

func drink(value: float = 35.0) -> void:
	thirst = min(100.0, thirst + value)
	MissionSystem.notify("water")

func rest(delta: float) -> void:
	stamina = min(100.0, stamina + delta * 22.0)
	health = min(100.0, health + delta * 2.0)

func spend_stamina(value: float) -> bool:
	if stamina >= value:
		stamina -= value
		return true
	return false

func damage(value: float) -> void:
	health = max(0.0, health - value)
	if health <= 0.0:
		died.emit()
