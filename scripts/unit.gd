extends CharacterBody2D
class_name Unit

signal reached_destination
signal target_lost

@export var unit_group : String = "unit"
@export var speed : float = 25.0

var target_position : Vector2
var reached_target : bool = false


func _ready() -> void:
	add_to_group(unit_group)


func _physics_process(_delta: float) -> void:
	velocity = global_position.direction_to(target_position) * speed
	if global_position.distance_to(target_position) < 16:
		velocity = Vector2.ZERO
		if not reached_target:
			reached_destination.emit()
			reached_target = true
	
	move_and_slide()


func set_direction(new_target_position : Vector2):
	#used when moving the unit to a set location
	target_position = new_target_position
	reached_target = false


func set_target_node(target_node : Node2D):
	#used when moving the unit to a specific node
	if not target_node.tree_exited.is_connected(on_target_lost):
		target_node.tree_exited.connect(on_target_lost)
	
	set_direction(target_node.global_position)


func on_target_lost():
	target_lost.emit()
