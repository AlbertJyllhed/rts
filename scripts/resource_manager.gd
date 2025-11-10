extends Node
class_name ResourceManager

@export var tilemap : TileMapLayer

var resources : Dictionary = {
	"wood" : 0,
	"stone" : 0,
	"gold" : 0,
	"food" : 0,
	"magic" : 0
}

var building_placer = preload("res://components/building_placer.tscn")


func _ready() -> void:
	GameManager.update_resources.connect(on_resources_updated)
	GameManager.set_building.connect(on_set_building)


func on_resources_updated(resource : String, amount : int):
	resources[resource] = max(resources[resource] + amount, 0)
	#print(resources)


func on_set_building(building_item : BuildingItem):
	var instance = building_placer.instantiate() as BuildingPlacer
	add_child(instance)
	instance.setup(building_item, resources, tilemap)
