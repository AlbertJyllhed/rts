extends StaticBody2D
class_name Pickup

@onready var sprite : SpriteSwayComponent = $SpriteSwayComponent
@onready var label : Label = $Label

@export var item : Item

var amount : int


func _ready() -> void:
	add_to_group("pickups")
	
	if not item:
		return
	
	sprite.texture = item.texture
	update_label()
	label.hide()


func set_item(new_item : Item, new_amount : int):
	item = new_item
	sprite.texture = item.texture
	amount = new_amount
	update_label()


func update_label():
	label.text = str(amount)


func _on_mouse_entered() -> void:
	label.show()


func _on_mouse_exited() -> void:
	label.hide()
