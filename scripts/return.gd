extends State


func target_lost():
	#if the building is destroyed while unit is returning, pick another building or drop the item
	state_machine.transition_to("Idle")
	print("target lost")


func dropped_off_item():
	#when entering the dropoff area transition to idle
	state_machine.transition_to("Idle")


func enter(message = {}):
	#get the nearest building and move towards it
	var buildings = state_machine.priority_manager.get_objects_of_group("buildings")
	var closest_building = buildings.front()
	for building in buildings:
		if building.position.distance_to(unit.position) < closest_building.position.distance_to(unit.position):
			closest_building = building
	
	unit.set_target_node(closest_building)
