extends Panel


func _on_english_pressed() -> void:
	TranslationServer.set_locale("en")


func _on_ukrainian_pressed() -> void:
	TranslationServer.set_locale("uk")


func _on_spanish_pressed() -> void:
	TranslationServer.set_locale("es")


func _on_danish_pressed() -> void:
	TranslationServer.set_locale("da")


func _on_latvian_pressed() -> void:
	TranslationServer.set_locale("lv")
