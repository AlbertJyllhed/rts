extends TextureRect
class_name TexButton

signal clicked(item_to_send : BuildingItem)

@export var item : BuildingItem

var tooltip_scene = preload("res://ui/tooltip.tscn")
var tween : Tween


func set_item(new_item : Item):
	item = new_item
	texture = item.texture
	tooltip_text = item.name
	var stylebox = StyleBoxEmpty.new()
	theme.set_stylebox("panel", "TooltipPanel", stylebox)


func _on_mouse_entered() -> void:
	tween = create_tween().set_loops()
	tween.tween_property(self, "rotation_degrees", 15, 0.4)
	tween.tween_property(self, "rotation_degrees", -15, 0.4)


func _on_mouse_exited() -> void:
	tween.kill()
	tween = create_tween()
	tween.tween_property(self, "rotation_degrees", 0, 0.1)


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		clicked.emit(item)


func _make_custom_tooltip(for_text: String) -> Object:
	var tooltip = tooltip_scene.instantiate() as Tooltip
	tooltip.set_label_text(for_text)
	return tooltip
