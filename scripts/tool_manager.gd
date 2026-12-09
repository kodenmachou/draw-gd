extends Panel


enum Tools {
	PENCIL = 0,
	ERASER = 1,
	PAINTBRUSH = 2,
}
var selected_tool: Tools = Tools.PENCIL

var brush_size: int = 1


func _on_brush_size_changed(value: int) -> void:
	brush_size = value


func _on_pencil_selected() -> void:
	selected_tool = Tools.PENCIL


func _on_paintbrush_selected() -> void:
	selected_tool = Tools.PAINTBRUSH
