extends Node
class_name PriorityManager

signal priorities_updated(priorities)

var priorities : Array[GameObject]


func _ready() -> void:
	GameManager.update_priority.connect(on_update_priority)
	GameManager.remove_object.connect(on_remove_object)
	add_to_group("priority_manager")


func on_update_priority(object : GameObject, modifier : String):
	if modifier == "+":
		if priorities.has(object):
			priorities.erase(object)
		
		if priorities.size() >= 6:
			var last = priorities.pop_back() as GameObject
			last.notice_sprite.hide()
		
		object.notice_sprite.show()
		priorities.push_front(object)
	
	elif modifier == "-":
		object.notice_sprite.hide()
		priorities.erase(object)
	
	priorities_updated.emit(priorities)


func on_remove_object(object : GameObject):
	if not priorities.has(object):
		return
	
	priorities.erase(object)
	priorities_updated.emit(priorities)


func has_priorities() -> bool:
	if priorities.size() == 0:
		return false
	
	return true


func get_random_priority():
	var priority = priorities.pick_random() as GameObject
	return priority


func get_objects_of_group(group : String = "pickups"):
	var objects = get_tree().get_nodes_in_group(group)
	return objects


func get_random_object(group : String = "pickups"):
	var objects = get_tree().get_nodes_in_group(group)
	if objects.size() == 0:
		return null
	
	var object = objects.pick_random()
	return object
