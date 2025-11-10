extends TextureRect


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN


func _process(_delta: float) -> void:
	global_position = get_global_mouse_position()
	
	if Input.is_action_just_pressed("left_click") or Input.is_action_just_pressed("right_click"):
		rotation_degrees = -15
	
	if Input.is_action_just_released("left_click") or Input.is_action_just_released("right_click"):
		rotation_degrees = 0
