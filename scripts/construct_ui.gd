extends NinePatchRect
class_name ConstructUI

@onready var container : GridContainer = $CenterContainer/GridContainer

var tex_button_scene = preload("res://ui/tex_button.tscn")
var spawn_position : Vector2


func set_constructibles(constructibles : Array[BuildingItem], new_position : Vector2):
	for constructible in constructibles:
		spawn_position = new_position
		var instance = tex_button_scene.instantiate() as TexButton
		container.add_child(instance)
		instance.set_item(constructible)
		instance.clicked.connect(on_construct_button_clicked)


func on_construct_button_clicked(item : BuildingItem):
	GameManager.construct_object.emit(item, spawn_position)


func _on_close_button_clicked(_item : BuildingItem) -> void:
	queue_free()
