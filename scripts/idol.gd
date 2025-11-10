extends GameObject

var magic_pickup_scene = preload("res://components/magic_pickup.tscn")
var spawn_amount : int = 3

var magic_pickups : Array[Node2D]


func _on_timer_timeout() -> void:
	magic_pickups = clean_array(magic_pickups)
	if magic_pickups.size() > 0:
		return
	
	for i in spawn_amount:
		var instance = magic_pickup_scene.instantiate() as Node2D
		var base_layer = get_tree().get_first_node_in_group("base_layer")
		base_layer.add_child(instance)
		var offset = Vector2(randi_range(-8, 8), randi_range(-8, 8))
		instance.global_position = global_position + offset
		magic_pickups.append(instance)


func clean_array(dirty_array : Array[Node2D]) -> Array[Node2D]:
	var cleaned_array : Array[Node2D] = []
	for item in dirty_array:
		if is_instance_valid(item):
			cleaned_array.push_back(item)
	
	return cleaned_array
