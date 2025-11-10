extends Node
class_name UnitManager

var unit_limits : Dictionary = {
	"Worker" : 2
}


func _ready() -> void:
	GameManager.update_unit_limit.connect(update_limits)


func update_limits(unit_type : String, limit_change : int):
	unit_limits[unit_type] = clampi(unit_limits[unit_type] + limit_change, 2, 10)
	print(unit_limits[unit_type])


func can_spawn_unit(item : BuildingItem) -> bool:
	if get_tree().has_group(item.name):
		var current_units = get_tree().get_nodes_in_group(item.name)
		if current_units < unit_limits[item.name]:
			return true
	
	return false
