extends Area2D
class_name PickupArea

signal picked_up_item
signal dropped_off_item

@onready var sprite : Sprite2D = $Sprite2D

var item : Item
var carried_amount : int


func _on_body_entered(body: Node2D) -> void:
	#handle picking up resources
	if item:
		return
	
	var pickup = body as Pickup
	carried_amount = min(carried_amount + 10, pickup.amount)
	pickup.amount = max(pickup.amount - 10, 0)
	pickup.update_label()
	set_carried_item(pickup.item)
	
	if pickup.amount <= 0:
		body.queue_free()


func _on_area_entered(area: Area2D) -> void:
	#handle dropping off resources
	if area is not DropoffArea:
		return
	
	var dropoff = area as DropoffArea
	if not dropoff.accepted_resources.has(item):
		return
	
	GameManager.update_resources.emit(item.name, carried_amount)
	drop_item()


func set_carried_item(new_item : Item):
	item = new_item
	sprite.texture = item.texture
	sprite.show()
	picked_up_item.emit()


func drop_item():
	carried_amount = 0
	sprite.hide()
	item = null
	dropped_off_item.emit()


func has_item() -> bool:
	if not item:
		return false
	
	return true
