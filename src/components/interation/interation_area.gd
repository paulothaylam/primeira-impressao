class_name InteractArea
extends Area2D

@export var needs_enter:bool = true
@export var act_name:String = ""

var interact_times:int = 0

func _ready() -> void:
	interact_times = GlobalData.interact_times.get(get_script().get_instance_id(), 0)

func player_interacted():
	interact_times += 1
	GlobalData.interact_times.set(get_script().get_instance_id(), interact_times)
	pass
