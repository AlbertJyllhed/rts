extends SpriteSwayComponent
class_name MagicPickup

@export var resource : String = "magic"


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("left_click"):
		collect()


func collect():
	GameManager.update_resources.emit(resource, 1)
	queue_free()
