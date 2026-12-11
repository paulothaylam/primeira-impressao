class_name Player
extends CharacterBody2D

const SPEED:float = 150

@onready var animator = $Animation
@onready var sprite = $Sprite2D
@onready var act_area = $Area

@onready var warn_act = $WarningAct

static var instance:Player = self;

var input_dir:Vector2 = Vector2.ZERO
var in_act_area:bool = false

func _physics_process(_delta: float) -> void:	
	input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down") * int(!GlobalData.in_cutsene)
	velocity = input_dir * SPEED 
	 
	_animation_process()
	move_and_slide()
	
func _input(event: InputEvent) -> void:
	if !GlobalData.in_cutsene and event.is_action_pressed("act_1"):
		var interact_area:Array[Area2D] = act_area.get_overlapping_areas()
		for area in interact_area:
			if area is InteractArea and area.needs_enter:
				area.player_interacted()
				break
				

func _process(delta: float) -> void:
	var can_act = act_area.get_overlapping_areas().any(func(area):
		return area is InteractArea and area.needs_enter
	)
	warn_act.visible = can_act
	
	#if input_dir.x != 0 and input_dir.y != 0:
		#if !%AudioStreamPlayer.playing:
			#%AudioStreamPlayer.play()
	#else:
		#%AudioStreamPlayer.stop()

func _animation_process():
	if input_dir == Vector2.ZERO:
		animator.play("idle")
	else:
		sprite.flip_h = input_dir.x < 0
		animator.play("walk")


#func _on_area_area_entered(area: Area2D) -> void:
	#if area is InteractArea and area.needs_enter:
		#warn_act.visible = true
#
#
#func _on_area_area_exited(area: Area2D) -> void:
	#if area is InteractArea and area.needs_enter:
		#warn_act.visible = false
