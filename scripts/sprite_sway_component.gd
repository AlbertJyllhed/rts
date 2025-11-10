extends Sprite2D
class_name SpriteSwayComponent

var values : Array[int] = [-15, 15]
var tween : Tween


func _ready() -> void:
	var max_frames = (hframes * vframes) - 1
	frame = randi_range(0, max_frames)


func _on_area_2d_mouse_entered() -> void:
	tween = create_tween().set_loops()
	var value : int = values.pick_random()
	tween.tween_property(self, "rotation_degrees", value, 0.4)
	tween.tween_property(self, "rotation_degrees", -value, 0.4)


func _on_area_2d_mouse_exited() -> void:
	tween.kill()
	tween = create_tween()
	tween.parallel().tween_property(self, "rotation_degrees", 0, 0.1)
