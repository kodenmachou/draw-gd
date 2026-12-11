extends Panel


@onready var about_window: Window = $"../../../Windows/About"


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_about_pressed() -> void:
	about_window.visible = true
