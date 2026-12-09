extends Panel


@onready var canvas: TextureRect = $"../../../Canvas"


func _on_nearest_selected() -> void:
	canvas.texture_filter = TextureRect.TextureFilter.TEXTURE_FILTER_NEAREST


func _on_linear_selected() -> void:
	canvas.texture_filter = TextureRect.TextureFilter.TEXTURE_FILTER_LINEAR
