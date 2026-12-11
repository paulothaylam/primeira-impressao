extends Node

var viewer_menu := preload("uid://d3ljo20yc1qm0")

signal viewer_mode_started(model:Node3D)
signal viewer_mode_ended()

var in_menu:bool = false

func show_viewer_menu(model_resource:PackedScene):
	var menu = viewer_menu.instantiate()
	var model_inst = model_resource.instantiate()
	
	get_tree().current_scene.add_child(menu)
	
	in_menu = true
	
	viewer_mode_started.emit(model_inst)
	
#func _process(delta: float) -> void:
	#print(GlobalData.in_cutsene )
	
func _input(event: InputEvent) -> void:
	if !in_menu: return
	
	if event.is_action_pressed("exit"):
		in_menu = false
		
		viewer_mode_ended.emit()
