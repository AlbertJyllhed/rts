extends Node
class_name StateMachine

@export var timer : Timer
@export var hitbox : Hitbox
@export var pickup_area : PickupArea

var current_state : State
var unit : Unit

var priority_manager : PriorityManager


func _ready():
	if owner is not Unit:
		return
	
	unit = owner as Unit
	
	timer.timeout.connect(on_timeout)
	unit.reached_destination.connect(on_reached_destination)
	unit.target_lost.connect(on_target_lost)
	hitbox.area_entered.connect(on_hitbox_area_entered)
	pickup_area.picked_up_item.connect(on_picked_up_item)
	pickup_area.dropped_off_item.connect(on_dropped_off_item)
	
	priority_manager = get_tree().get_first_node_in_group("priority_manager")
	
	for child in get_children():
		child.state_machine = self
		child.unit = unit
	
	current_state = get_child(0)
	current_state.enter()


func on_timeout():
	current_state.timeout()


func on_reached_destination():
	current_state.reached_destination()


func on_target_lost():
	current_state.target_lost()


func on_hitbox_area_entered(area):
	current_state.hitbox_area_entered(area)


func on_picked_up_item():
	current_state.picked_up_item()


func on_dropped_off_item():
	current_state.dropped_off_item()


func transition_to(target_state_name : String, message : Dictionary = {}):
	if not has_node(target_state_name):
		return
	
	current_state.exit()
	current_state = get_node(target_state_name)
	current_state.enter(message)
	#print(target_state_name)
