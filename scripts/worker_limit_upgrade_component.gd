extends Node

@export var health_component : HealthComponent
@export var limit_increase : int = 2


func _ready() -> void:
	var worker_amount = get_tree().get_node_count_in_group("unit")
	var new_limit = worker_amount + limit_increase
	GameManager.update_unit_limit.emit("worker", new_limit)
	
	if not health_component:
		return
	
	health_component.died.connect(on_died)


func on_died():
	var worker_amount = get_tree().get_node_count_in_group("unit")
	var new_limit = worker_amount - limit_increase
	GameManager.update_unit_limit.emit("worker", new_limit)
