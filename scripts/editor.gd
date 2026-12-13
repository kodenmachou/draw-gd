extends Control


@onready var tool_bar: Panel = $UI/UI/ToolBar
@onready var color_picker: ColorPicker = $UI/UI/ColorPicker/ColorPicker
@onready var canvas: TextureRect = $Canvas

var drawable_texture: DrawableTexture2D = DrawableTexture2D.new()


func _ready() -> void:
	#OS.alert(
	#		"This app is just an experiment for now.
	#		The fate of this project is unknown.
	#		Please do not complain about the lack of features.",
	#		"Warning!"
	#)
	create_image(Vector2i(640, 480))


func _process(_delta: float) -> void:
	handle_drawing()


func create_image(image_size: Vector2i) -> void:
	drawable_texture.setup(image_size.x, image_size.y, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8)
	canvas.texture = drawable_texture
	

func handle_drawing() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var brush_image
		
		match tool_bar.selected_tool:
			tool_bar.Tools.PENCIL:
				brush_image = Image.create_empty(1, 1, false, Image.FORMAT_RGBA8)
			tool_bar.Tools.PAINTBRUSH:
				brush_image = load("res://textures/brushes/paintbrush.png")
		
		
		drawable_texture.blit_rect(Rect2i(
				int(get_global_mouse_position().x - canvas.global_position.x) - tool_bar.brush_size / 2,
				int(get_global_mouse_position().y - canvas.global_position.y) - tool_bar.brush_size / 2,
				tool_bar.brush_size,
				tool_bar.brush_size
		), brush_image, color_picker.color)


func _on_new_pressed() -> void:
	var setup_dialog: ConfirmationDialog = $UI/UI/MenuBar/Container/New/SetupDialog
	setup_dialog.visible = true


func _on_image_setup_dialog_confirmed() -> void:
	var width_spinbox: SpinBox = $UI/UI/MenuBar/Container/New/SetupDialog/Container/Width
	var height_spinbox: SpinBox = $UI/UI/MenuBar/Container/New/SetupDialog/Container/Height
	
	create_image(Vector2i(int(width_spinbox.value), int(height_spinbox.value)))


func _on_copy_pressed() -> void:
	print(canvas.texture.resource_scene_unique_id)
	DisplayServer.clipboard_set(canvas.texture.resource_scene_unique_id)


func _on_paste_pressed() -> void:
	var image_in_clipboard: Image = DisplayServer.clipboard_get_image()
	
	if image_in_clipboard:
		drawable_texture.blit_rect(Rect2i(
				int(get_global_mouse_position().x - canvas.global_position.x) - tool_bar.brush_size / 2,
				int(get_global_mouse_position().y - canvas.global_position.y) - tool_bar.brush_size / 2,
				image_in_clipboard.get_size().x,
				image_in_clipboard.get_size().y
		), ImageTexture.create_from_image(image_in_clipboard))
		
