extends TextureRect
class_name PrioritySlot

@onready var sprite : Sprite2D = $Sprite2D

var object : GameObject
var tween : Tween


func set_object(new_object : GameObject):
	object = new_object
	set_sprite_details(object.get_sprite_details())
	tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(1.5, 1.5), 0.1)
	tween.tween_property(sprite, "scale", Vector2.ONE, 0.1)


func set_sprite_details(details : Dictionary):
	sprite.hframes = details["hframes"]
	sprite.vframes = details["vframes"]
	sprite.frame = details["frame"]
	sprite.region_rect = details["region"]


func _on_mouse_entered() -> void:
	tween = create_tween().set_loops()
	tween.tween_property(sprite, "rotation_degrees", 15, 0.4)
	tween.tween_property(sprite, "rotation_degrees", -15, 0.4)


func _on_mouse_exited() -> void:
	tween.kill()
	tween = create_tween()
	tween.tween_property(sprite, "rotation_degrees", 0, 0.1)


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		GameManager.move_camera_to_position.emit(object.global_position)
	
	if event.is_action_pressed("right_click"):
		GameManager.update_priority.emit(object, "-")
