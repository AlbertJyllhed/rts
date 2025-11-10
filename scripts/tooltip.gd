extends PanelContainer
class_name Tooltip

@onready var label : Label = $MarginContainer/Label


func set_label_text(new_text):
	await ready
	label.text = new_text
	custom_minimum_size = Vector2(32, 16)
