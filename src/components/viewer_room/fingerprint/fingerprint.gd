class_name FingerPrint
extends Decal

@export var finger_alpha:float = 0.3
@export var finger_owner:GlobalData.CHARACTERS = 0

var mouse_enter:bool = false
var fp_founded:bool = false

signal finger_print_found()

func _ready() -> void:
	modulate.a = finger_alpha
	
func _input(event: InputEvent) -> void:
	if !fp_founded and mouse_enter and event is InputEventMouseButton:
		
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			finger_print_found.emit()
			fp_founded = true
			modulate.a = 1.0

func _on_area_3d_mouse_entered() -> void:
	modulate.a = 1.0
	mouse_enter = true


func _on_area_3d_mouse_exited() -> void:
	if !fp_founded: modulate.a = finger_alpha
	mouse_enter = false
	
