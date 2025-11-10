extends NinePatchRect
class_name WorkerLimitUI

@onready var label : Label = $VBoxContainer/Label

var limit : int = 0


func _ready() -> void:
	GameManager.update_unit_limit.connect(on_update_unit_limit)


func on_update_unit_limit(unit_type : String, limit_change : int):
	var new_limit = limit + limit_change
	label.text = "%s/%s" % [limit, new_limit]
