extends Node

@export var health_component : HealthComponent
@export var limit_change : int = 2


func _ready() -> void:
	var worker_amount = get_tree().get_node_count_in_group("unit")
	GameManager.update_unit_limit.emit("Worker", limit_change)
	
	if not health_component:
		return
	
	health_component.died.connect(on_died)


func on_died():
	var worker_amount = get_tree().get_node_count_in_group("unit")
	GameManager.update_unit_limit.emit("Worker", -limit_change)
