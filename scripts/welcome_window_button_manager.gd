extends Node


@onready var window: Window = $".."


func _on_ok_pressed() -> void:
	window.visible = false


func _on_discord_pressed() -> void:
	OS.shell_open("https://discord.gg/Xz599VeUhF")
