extends Item
class_name BuildingItem

@export var scene : PackedScene
@export var cost : Dictionary = {
	"wood" : 0,
	"stone" : 0,
	"gold" : 0,
	"food" : 0
}
