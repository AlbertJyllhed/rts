extends GameObject
class_name Construction

@onready var spawn_component : SpawnComponent = $SpawnComponent

var building_item : BuildingItem


func set_building(new_building_item : BuildingItem):
	building_item = new_building_item
	spawn_component.spawnables.append(building_item.scene)
