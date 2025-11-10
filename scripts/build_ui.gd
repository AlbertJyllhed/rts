extends Control

@onready var menu : NinePatchRect = $Menu
@onready var container : HBoxContainer = $Menu/HBoxContainer

@export var building_items : Array[BuildingItem]

var tex_button_scene = preload("res://ui/tex_button.tscn")
var tween : Tween
var hide_menu : bool


func _ready() -> void:
	for building_item in building_items:
		var instance = tex_button_scene.instantiate() as TexButton
		container.add_child(instance)
		instance.set_item(building_item)
		instance.clicked.connect(on_building_button_clicked)
	
	animate(Vector2(96, 256), 0.2)


func on_building_button_clicked(item : BuildingItem):
	GameManager.set_building.emit(item)


func _on_tex_button_clicked(_item : BuildingItem) -> void:
	hide_menu = !hide_menu
	if hide_menu:
		animate(Vector2(96, 156), 0.2)
		return
	
	animate(Vector2(96, 256), 0.2)


func animate(end_position : Vector2, time : float):
	tween = create_tween()
	tween.tween_property(menu, "position", end_position, time)
