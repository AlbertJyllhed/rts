extends Node
class_name UnitManager

var unit_limits : Dictionary = {
	"worker" : 0
}


func _ready() -> void:
	GameManager.update_unit_limit.connect(update_limits)


func update_limits(unit_type : String, new_limit : int):
	unit_limits[unit_type] = new_limit
	print(unit_limits[unit_type])
