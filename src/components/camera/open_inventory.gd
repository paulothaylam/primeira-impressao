extends CanvasLayer

var inventory = preload("uid://dk0anb00bcfs0").instantiate()
var open_iven = false

func _ready() -> void:
	add_child(inventory)
	move_child(inventory, 0)
	inventory.visible = false


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("open_inventory") and get_tree().current_scene is BaseRoom:
		inventory.visible = !inventory.visible
