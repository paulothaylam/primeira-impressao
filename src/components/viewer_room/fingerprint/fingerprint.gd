class_name FingerPrint
extends Decal

@export var finger_alpha:float = 0.3
@export var finger_owner:GlobalData.CHARACTERS = 0

var mouse_enter:bool = false
var fp_founded:bool = false

signal finger_print_found()

func fp_enter():
	modulate.a = 1.0
	#emission_energy = 10.0
	
func fp_out():
	modulate.a = finger_alpha
	emission_energy = 0.1
	

func _ready() -> void:
	fp_out()
	
func _input(event: InputEvent) -> void:
	if !fp_founded and mouse_enter and event is InputEventMouseButton:
		
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			finger_print_found.emit()
			fp_founded = true
			fp_enter()

func _on_area_3d_mouse_entered() -> void:
	fp_enter()
	mouse_enter = true


func _on_area_3d_mouse_exited() -> void:
	if !fp_founded: fp_out()
	mouse_enter = false
	
