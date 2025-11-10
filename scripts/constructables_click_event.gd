extends ClickEventComponent

@export var spawnables : Array[BuildingItem]

var construct_ui_scene = preload("res://ui/construct_ui.tscn")
var object : GameObject


func _ready() -> void:
	if owner is not GameObject:
		queue_free()
		return
	
	object = owner as GameObject


func left_click():
	if spawnables.size() == 0:
		print("no spawnable items set")
		return
	
	var instance = construct_ui_scene.instantiate() as ConstructUI
	var canvas_layer = get_tree().get_first_node_in_group("canvas_layer")
	canvas_layer.add_child(instance)
	var offset = Vector2(0, 16)
	instance.set_constructibles(spawnables, object.global_position + offset)
