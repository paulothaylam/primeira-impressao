extends Node

var viewer_menu := preload("uid://d3ljo20yc1qm0")

signal viewer_mode_started(model:Node3D)
signal viewer_mode_ended(model:Node3D)

var in_menu:bool = false

func show_viewer_menu(model:Node3D):
	viewer_mode_started.emit()
	
	var menu:ViewerMenu = viewer_menu.instantiate()
	get_tree().current_scene.add_child(menu)

func _input(event: InputEvent) -> void:
	if !in_menu: return
	if event.is_action_pressed("ui_cancel"):
		in_menu = false
		viewer_mode_ended.emit()
		
