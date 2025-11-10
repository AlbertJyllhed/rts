extends NinePatchRect

@onready var container : VBoxContainer = $VBoxContainer

@export var resources : Array[Item]

var resource_slot_scene = preload("res://ui/resource_slot.tscn")


func _ready() -> void:
	GameManager.update_resources.connect(on_update_resources)
	
	for resource in resources:
		var instance = resource_slot_scene.instantiate() as ResourceSlot
		container.add_child(instance)
		instance.item = resource
		instance.setup()


func on_update_resources(resource : String, amount : int):
	if container.get_child_count() == 0:
		return
	
	var slots = container.get_children()
	for slot in slots:
		if slot is not ResourceSlot:
			continue
		
		if slot.check_name() != resource:
			print(resource + " not correct")
			continue
		
		slot.update_amount(amount)
