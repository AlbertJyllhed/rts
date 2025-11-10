extends TextureRect
class_name ResourceSlot

@onready var sprite : Sprite2D = $Sprite2D
@onready var label : Label = $Label

@export var item : Item
@export var amount : int = 0


func setup():
	sprite.texture = item.texture
	label.text = str(amount)


func check_name():
	return item.name


func update_amount(new_amount : int):
	amount = max(amount + new_amount, 0)
	label.text = str(amount)
