extends Node3D

const SPEED_INSPECT := 100

@export var ZOOM_MIN_MAX := 4

@onready var inspect_model:Node3D = $ModelInspect

var click_mouse:bool = false
var motion_speed:Vector2 = Vector2.ZERO
var zoom_scroll:int = 0

var _timer_motion:float = 0.
var can_inspect:bool = false

func _ready() -> void: play_anim()

signal exit_menu

func change_item(item:Node3D):
	inspect_model.remove_child(inspect_model.get_child(0))
	inspect_model.add_child(item)
	play_anim()

func play_anim(intro:bool = true):
	var tween_in:Vector3 = Vector3.ZERO if intro else Vector3.ONE
	var tween_out:Vector3 = Vector3.ONE if intro else Vector3.ZERO
	
	var tween = create_tween().set_parallel()
	tween.tween_property(inspect_model, "scale", tween_out, 0.2).from(tween_in)

	await tween.finished
	if intro: can_inspect = true
	else: exit_menu.emit()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP:
				var val:int = 1 if event.button_index != MOUSE_BUTTON_WHEEL_DOWN	 else -1
				
				zoom_scroll = clamp(zoom_scroll + val, -ZOOM_MIN_MAX, ZOOM_MIN_MAX)
			MOUSE_BUTTON_LEFT: click_mouse = event.pressed; 
			
	elif event is InputEventMouseMotion:
		_timer_motion = 0
		motion_speed = event.screen_velocity
	elif event is InputEventKey:
		if event.is_action_pressed("ui_cancel"):
			play_anim(false)
			

func _process(delta: float) -> void:
	if !can_inspect: return
	_timer_motion += delta
		
	inspect_model.position.z = lerp(inspect_model.position.z, zoom_scroll * 0.2, 0.2)
	
	if _timer_motion > 0.05: return
	if !click_mouse: return
		
	var spd:Vector2 = motion_speed * SPEED_INSPECT

	inspect_model.rotate_x(spd.y)
	inspect_model.rotate_y(spd.x)
