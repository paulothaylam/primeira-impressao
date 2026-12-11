extends Control


func _on_play_pressed() -> void:
	GlobalData.change_scene("uid://uj86tgsa8tmp")


func _on_options_pressed() -> void:
	pass # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit()
