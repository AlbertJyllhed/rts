extends Node
class_name ClickHandlerComponent

@export var area : Area2D

var click_events = []


func _ready() -> void:
	if not area:
		return
	
	area.input_event.connect(on_input_event)
	
	#get all children and check if they are click events, else remove them
	if get_child_count() == 0:
		print("error: no click events present")
		queue_free()
		return
	
	click_events = get_children()
	
	for event in click_events:
		if event is ClickEventComponent:
			continue
		
		event.queue_free()


@warning_ignore("unused_parameter")
func on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	#when clicking the area calls the activate function in all children
	if event.is_action_pressed("left_click"):
		for click_event in click_events:
			click_event.left_click()
	
	if event.is_action_pressed("right_click"):
		for click_event in click_events:
			click_event.right_click()
