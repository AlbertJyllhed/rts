extends Node
class_name HealthComponent

signal health_changed(health)
signal died

@export var max_health : int = 6

var health : int


func _ready() -> void:
	health = max_health


func take_damage(amount : int):
	health = max(health - amount, 0)
	health_changed.emit(health)
	Callable(check_death).call_deferred()


func check_death():
	if health > 0:
		return
	
	died.emit()
	owner.queue_free()
