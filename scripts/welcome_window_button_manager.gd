extends Node


@onready var window: Window = $".."


func _on_ok_pressed() -> void:
	window.queue_free()


func _on_discord_pressed() -> void:
	OS.shell_open("https://discord.gg/Xz599VeUhF")
