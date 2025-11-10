extends Node
class_name State

var state_machine : StateMachine
var unit : Unit


func timeout():
	pass


func reached_destination():
	pass


func target_lost():
	pass


func hitbox_area_entered(area : Area2D):
	pass


func picked_up_item():
	pass


func dropped_off_item():
	pass


func enter(message = {}):
	pass


func exit():
	pass
