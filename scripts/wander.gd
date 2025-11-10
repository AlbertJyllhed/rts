extends State

@export var wander_range : float = 32.0

@export_category("Wander Time")
@export var min_wander_time : float = 1.0
@export var max_wander_time : float = 3.0


func timeout():
	if state_machine.priority_manager.has_priorities():
		state_machine.transition_to("Gather")
		return
	
	state_machine.transition_to("Idle")


func enter(message = {}):
	var wander_direction = Vector2(randf_range(-wander_range, wander_range), randf_range(-wander_range, wander_range))
	unit.set_direction(unit.global_position - wander_direction)
	state_machine.timer.start(randf_range(min_wander_time, max_wander_time))


func exit():
	state_machine.timer.stop()
