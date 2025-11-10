extends Control

var values : Array[int] = [-5, 5]
var tween : Tween


func _ready() -> void:
	pivot_offset = size / 2


func _on_mouse_entered() -> void:
	tween = create_tween().set_loops()
	var value : int = values.pick_random()
	tween.parallel().tween_property(self, "scale", Vector2(1.5, 1.5), 0.1)
	tween.tween_property(self, "rotation_degrees", value, 0.4)
	tween.tween_property(self, "rotation_degrees", -value, 0.4)


func _on_mouse_exited() -> void:
	tween.kill()
	tween = create_tween()
	tween.parallel().tween_property(self, "rotation_degrees", 0, 0.1)
	tween.tween_property(self, "scale", Vector2.ONE, 0.1)


func _on_button_down() -> void:
	var press_tween = create_tween()
	press_tween.tween_property(self, "scale", Vector2(0.5, 0.5), 0.1)


func _on_button_up() -> void:
	var press_tween = create_tween()
	press_tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.2)
