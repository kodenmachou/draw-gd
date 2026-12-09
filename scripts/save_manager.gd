extends Button


@onready var canvas: TextureRect = $"../../../../../Canvas"
@onready var file_dialog: FileDialog = $FileDialog


func _on_pressed() -> void:
	canvas.texture.get_image().save_png("res://imageeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee.png")
