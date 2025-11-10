extends Area2D
class_name Hurtbox

@onready var timer : Timer = $Timer

@export var health_component : HealthComponent
@export_range(0, 1.0) var damage_tick_delay : float = 0.5

var hitbox : Hitbox


func _on_area_entered(area: Area2D) -> void:
	if not health_component:
		return
	
	if area is not Hitbox:
		return
	
	hitbox = area
	check_damage()


func check_damage():
	if not has_overlapping_areas():
		return
	
	if not timer.is_stopped():
		return
	
	#print(owner.name + " took " + str(hitbox.damage) + " damage")
	health_component.take_damage(hitbox.damage)
	timer.start(damage_tick_delay)


func _on_timer_timeout() -> void:
	check_damage()
