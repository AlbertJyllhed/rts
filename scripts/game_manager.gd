extends Node

signal update_resources(resource : String, amount : int)
signal set_building(building_item : BuildingItem)
signal update_priority(object : GameObject, modifier : String)
signal remove_object(object : GameObject)
signal construct_object(scene : PackedScene, position : Vector2)
signal move_camera_to_position(position : Vector2)
signal update_unit_limit(unit : String, limit_change : int)
