extends Node
class_name ConstructionManager

@onready var timer : Timer = $Timer

@export var unit_manager : UnitManager
@export var resource_manager : ResourceManager

var resources : Dictionary
var spawn_queue : Array[Dictionary]


func _ready() -> void:
	GameManager.construct_object.connect(on_construct_object)
	resources = resource_manager.resources


func on_construct_object(item : BuildingItem, position : Vector2):
	if not unit_manager.can_spawn_unit(item):
		print("cannot spawn %s, limit reached" % item.name)
		return
	
	var to_pay = check_resources(item)
	if to_pay.is_empty():
		print("not enough resources")
		return
	
	pay_resources(to_pay)
	
	var to_spawn = {
		"scene" : item.scene,
		"position" : position,
		"spawn_delay" : 10.0
	}
	spawn_queue.append(to_spawn)
	if not timer.is_stopped():
		return
	
	start_timer()


func _on_timer_timeout() -> void:
	var first_item = spawn_queue.pop_front()
	spawn_object(first_item["scene"], first_item["position"])
	if spawn_queue.size() == 0:
		return
	
	start_timer()


func start_timer():
	var first_in_queue = spawn_queue.front()
	timer.start(first_in_queue["spawn_delay"])


func check_resources(item : BuildingItem) -> Dictionary:
	var to_pay = {}
	for key in item.cost:
		var resource = resources[key]
		var cost = item.cost[key]
		if cost > resource:
			return {}
		
		to_pay[key] = cost
	
	return to_pay


func pay_resources(resource_array : Dictionary):
	for key in resource_array:
		var cost = resource_array[key]
		GameManager.update_resources.emit(key, -cost)
		print("decreased " + key + " by: " + str(cost))


func spawn_object(scene : PackedScene, position : Vector2):
	var instance = scene.instantiate() as Node2D
	var base_layer = get_tree().get_first_node_in_group("base_layer")
	base_layer.add_child(instance)
	instance.global_position = position
	
	var workers = get_tree().get_node_count_in_group("unit")
	GameManager.update_unit_limit.emit("worker", workers, 0)
