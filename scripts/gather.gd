extends State

var pickup : Pickup


func reached_destination():
	state_machine.hitbox.disable_collision(false)
	#print("reached destination")


func target_lost():
	#when the target object is destroyed transition to idle and decide what to do from there
	state_machine.hitbox.disable_collision(true)
	state_machine.transition_to("Idle")


func picked_up_item():
	state_machine.transition_to("Idle")


func enter(message = {}):
	#pick either a pickup or a set priority for the unit to move towards
	var target : Node2D
	pickup = state_machine.priority_manager.get_random_object("pickups")
	if pickup:
		target = pickup
	else:
		target = state_machine.priority_manager.get_random_priority()
	
	unit.set_target_node(target)
