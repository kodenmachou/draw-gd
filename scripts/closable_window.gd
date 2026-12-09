extends Window
class_name ClosableWindow


func _on_close_requested() -> void:
	queue_free()
