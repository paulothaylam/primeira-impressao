extends Node3D

const SPEED_INSPECT := 0.01
	
@onready var inspect_model:Node3D = $ModelInspect
@onready var camera = $Camera3D

var click_mouse:bool = false
var motion_speed:Vector2 = Vector2.ZERO

var zoom:float = 1.0
var max_zoom:float = 1.
var camera_mode:bool = false

var _timer_motion:float = 0.
var can_inspect:bool = false

func _ready() -> void: 

	play_anim()
	
func get_finger_prints() -> Array:
	return inspect_model.find_children("*", "FingerPrint", true, false)

func change_item(item:ViewModel):
	camera_mode = false
	inspect_model.remove_child(inspect_model.get_child(0))
	inspect_model.add_child(item)
	max_zoom = item.zoom
	inspect_model.rotation_degrees = Vector3.ZERO
	inspect_model.position.z = 0
	
	play_anim()

func play_anim(intro:bool = true) -> Tween:
	var tween_in:Vector3 = Vector3.ZERO if intro else Vector3.ONE
	var tween_out:Vector3 = Vector3.ONE if intro else Vector3.ZERO
	
	var tween:Tween = create_tween().set_parallel()
	tween.tween_property(inspect_model, "scale", tween_out, 0.2).from(tween_in)
	tween.finished.connect(func(): if intro: can_inspect=true, CONNECT_ONE_SHOT)
	
	return tween
	
func _input(event: InputEvent) -> void:
	if !camera_mode:
		if event is InputEventMouseButton:
			match event.button_index:
				MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP:
					var val:int = 1 if event.button_index != MOUSE_BUTTON_WHEEL_DOWN else -1
					zoom = clampf(zoom + (0.1 * val), 0.1, 2.0)
				MOUSE_BUTTON_LEFT: click_mouse = event.pressed; 
				
		elif event is InputEventMouseMotion:
			_timer_motion = 0
			motion_speed = event.relative
			
		
	#if event.is_action_pressed("act_1"):
		#camera_mode = !camera_mode

func _process(delta: float) -> void:
	if !can_inspect: return

	if !camera_mode: _inspect_process(delta)
	else: _camera_process(delta)
	
	inspect_model.position.z = lerp( inspect_model.position.z, lerp(max_zoom, 0.0, zoom), 0.5)
	
func _camera_process(_udelta:float) -> void:
	#if !click_mouse: return
	var dir_input:Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var spd = dir_input * 0.1

	inspect_model.position.x -= spd.x 
	inspect_model.position.y += spd.y 
	pass

func _inspect_process(delta:float) -> void:
	
	_timer_motion += delta
	
	if _timer_motion > 0.05: return
	if !click_mouse: return
		
	var spd:Vector2 = motion_speed * SPEED_INSPECT
#
	inspect_model.rotate_x(spd.y)
	inspect_model.rotate_y(spd.x)
