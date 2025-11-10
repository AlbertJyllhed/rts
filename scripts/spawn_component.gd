extends Node2D
class_name SpawnComponent

@export var health_component : HealthComponent

@export_category("Spawn Objects")
@export var spawnables : Array[PackedScene]
@export var item : Item

@export_category("Spawn Settings")
@export var min_spawn_amount : int = 1
@export var max_spawn_amount : int = 1
@export var spawn_chance : float = 1.0

var spawn_amount : int


func _ready() -> void:
	spawn_amount = randi_range(min_spawn_amount, max_spawn_amount)
	if not health_component:
		return
	
	health_component.died.connect(spawn)


func spawn():
	var rand = randf()
	if rand > spawn_chance:
		return
	
	var scene = spawnables.pick_random() as PackedScene
	var instance = scene.instantiate() as Node2D
	
	var base_layer = get_tree().get_first_node_in_group("base_layer")
	base_layer.add_child(instance)
	
	if item:
		instance.set_item(item, spawn_amount)
	
	var spawn_position = (owner as Node2D).global_position
	instance.global_position = spawn_position
