extends NinePatchRect

@onready var container : HBoxContainer = $HBoxContainer

@export var priority_manager : PriorityManager

var priority_slot_scene = preload("res://ui/priority_slot.tscn")
var priority_slots = []
var tween : Tween


func _ready() -> void:
	if not priority_manager:
		return
	
	priority_manager.priorities_updated.connect(on_priorities_updated)
	animate(Vector2(96, -100), 0.2)


func on_priorities_updated(priorities : Array[GameObject]):
	if priority_slots.size() < priorities.size():
		create_slot()
	
	if priority_slots.size() > priorities.size():
		remove_slot()
	
	for i in priorities.size():
		priority_slots[i].set_object(priorities[i])


func create_slot():
	if priority_slots.size() == 0:
		animate(Vector2(96, 0), 0.2)
	
	var instance = priority_slot_scene.instantiate() as PrioritySlot
	container.add_child(instance)
	priority_slots.append(instance)


func remove_slot():
	var last = priority_slots.pop_back() as Node
	last.queue_free()
	
	if priority_slots.size() == 0:
		animate(Vector2(96, -100), 0.2)


func animate(end_position : Vector2, time : float):
	tween = create_tween()
	tween.tween_property(self, "position", end_position, time)
