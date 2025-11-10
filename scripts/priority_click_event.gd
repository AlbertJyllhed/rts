extends ClickEventComponent

var object : GameObject


func _ready() -> void:
	if not owner is GameObject:
		queue_free()
		return
	
	object = owner as GameObject


func left_click():
	GameManager.update_priority.emit(object, "+")


func right_click():
	GameManager.update_priority.emit(object, "-")
