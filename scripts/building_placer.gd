extends Sprite2D
class_name BuildingPlacer

@onready var area : Area2D = $Area2D

var building : BuildingItem
var resources : Dictionary
var tilemap : TileMapLayer

var construction_scene = preload("res://components/objects/construction.tscn")


func setup(new_building : BuildingItem, new_resources : Dictionary, new_tilemap : TileMapLayer):
	building = new_building
	texture = building.texture
	resources = new_resources
	tilemap = new_tilemap


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(tilemap):
		return
	
	var mouse_tile = tilemap.local_to_map(get_global_mouse_position())
	var local_pos = tilemap.map_to_local(mouse_tile)
	global_position = tilemap.to_global(local_pos)
	
	if can_place():
		modulate = Color.LIME_GREEN
		return
	
	modulate = Color.ORANGE_RED


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		place_building()
	
	if event.is_action_pressed("right_click"):
		queue_free()


func can_place() -> bool:
	if area.has_overlapping_bodies():
		return false
	
	return true


func place_building():
	if not can_place():
		return
	
	var to_pay = check_resources(building)
	if to_pay.is_empty():
		print("empty")
		return
	
	pay_resources(to_pay)
	
	var base_layer = get_tree().get_first_node_in_group("base_layer")
	var instance = construction_scene.instantiate() as Construction
	base_layer.add_child(instance)
	instance.global_position = global_position
	instance.set_building(building)
	queue_free()


func check_resources(item : BuildingItem) -> Dictionary:
	var to_pay = {}
	for key in item.cost:
		var resource = resources[key]
		var cost = item.cost[key]
		if cost > resource:
			return {}
		
		to_pay[key] = cost
	
	return to_pay


func pay_resources(resource_array : Dictionary):
	for key in resource_array:
		var cost = resource_array[key]
		GameManager.update_resources.emit(key, -cost)
		print("decreased " + key + " by: " + str(cost))
