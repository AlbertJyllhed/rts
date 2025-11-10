extends State

@export var state_change_time : float = 2.0


func timeout():
	if state_machine.pickup_area.has_item():
		state_machine.transition_to("Return")
		return
	
	if state_machine.priority_manager.has_priorities() or \
	state_machine.priority_manager.get_random_object("pickups") != null:
		state_machine.transition_to("Gather")
		return
	
	state_machine.transition_to("Wander")


func enter(message = {}):
	state_machine.timer.start(state_change_time)


func exit():
	state_machine.timer.stop()
