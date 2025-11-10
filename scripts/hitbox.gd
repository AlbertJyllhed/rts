extends Area2D
class_name Hitbox

@onready var collision_shape : CollisionShape2D = $CollisionShape2D

@export var damage : int = 1


func _ready() -> void:
	disable_collision(true)


func disable_collision(value : bool):
	collision_shape.set_deferred("disabled", value)
