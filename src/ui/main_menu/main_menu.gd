extends Node

@onready var flashlight = %Flashlight

func _process(delta: float) -> void:
	var mouse:Vector2 = get_viewport().get_mouse_position()
	flashlight.global_position = lerp(flashlight.global_position, mouse, 0.5)


func _on_play_pressed() -> void:
	GlobalData.change_scene("uid://uj86tgsa8tmp")


func _on_options_pressed() -> void:
	pass # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit()
