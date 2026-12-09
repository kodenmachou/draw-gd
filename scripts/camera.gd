extends Camera2D


@onready var zoom_label: Label = $"../UI/UI/CameraOptions/Container/ZoomLabel"

var speed: float = 1.0


func _process(_delta: float) -> void:
	zoom_label.text = str(snapped(zoom.x, 0.1)) + "x"


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE):
		position += -event.relative * speed
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_UP):
		zoom += Vector2(0.1, 0.1)
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_DOWN):
		zoom -= Vector2(0.1, 0.1)
	
	zoom = clamp(zoom, Vector2(0.2, 0.2), Vector2(24.0, 24.0))
	
	if Input.is_key_pressed(KEY_CTRL):
		speed = 0.125
	else:
		speed = 1.0


func _on_zoom_in_pressed() -> void:
	zoom += Vector2(0.1, 0.1)


func _on_zoom_out_pressed() -> void:
	zoom -= Vector2(0.1, 0.1)
