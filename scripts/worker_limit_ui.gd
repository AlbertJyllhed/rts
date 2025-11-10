extends NinePatchRect

@onready var label : Label = $VBoxContainer/Label

#var max_limit : int = 0


func _ready() -> void:
	GameManager.update_unit_limit.connect(on_update_unit_limit)


func on_update_unit_limit(unit_type : String, new_limit : int):
	label.text = str(0) + "/" + str(new_limit)
	#max_limit = max(max_limit + limit, 0)
	#label.text = str(workers) + "/" + str(max_limit)
