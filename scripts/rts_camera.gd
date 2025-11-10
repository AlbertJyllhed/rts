extends Camera2D

@export var move_speed : float = 100.0

var can_control : bool = true
var mouse_position : Vector2


func _ready() -> void:
	GameManager.move_camera_to_position.connect(on_move_camera_to_position)


func _process(delta: float) -> void:
	if not can_control:
		return
	
	var direction  = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	global_position = lerp(global_position, global_position + direction, move_speed * delta)
	
	mouse_position = get_global_mouse_position()


func on_move_camera_to_position(target_position : Vector2):
	set_camera_control(false)
	var tween = create_tween()
	tween.tween_property(self, "global_position", target_position, 0.5)
	tween.tween_callback(set_camera_control.bind(true))


func set_camera_control(value : bool):
	can_control = value
