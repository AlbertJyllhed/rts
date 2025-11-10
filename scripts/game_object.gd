extends StaticBody2D
class_name GameObject

@onready var health_component : HealthComponent = $HealthComponent
@onready var sprite : SpriteSwayComponent = $SpriteSwayComponent
@onready var notice_sprite : Sprite2D = $NoticeSprite

@export var object_group : String = ""


func _ready() -> void:
	add_to_group(object_group)
	health_component.died.connect(on_died)


func get_sprite_details():
	var details = {
		"hframes" : sprite.hframes,
		"vframes" : sprite.vframes,
		"frame" : sprite.frame,
		"region" : sprite.region_rect
	}
	return details


func on_died():
	GameManager.remove_object.emit(self)
