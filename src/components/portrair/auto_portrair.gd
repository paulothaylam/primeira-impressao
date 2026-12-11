class_name Portrait
extends Control

@export var character:GlobalData.CHARACTERS = GlobalData.CHARACTERS.NONE:set=_update_portrait

@onready var root = %SubViewport

func _ready() -> void:
	_update_portrait(character)

func _update_portrait(new_char:GlobalData.CHARACTERS):
	
	character = new_char
	if !root: return
	
	root.remove_child(root.get_child(0))
	var char_name:String  = GlobalData.CHARACTERS.find_key(character).to_lower()
	var scene_path = "res://src/actors/%s/%s.tscn" %[char_name, char_name]
	print(scene_path)
	print(ResourceLoader.exists(scene_path))

	if ResourceLoader.exists(scene_path):
		var portrait:PackedScene = load(scene_path)
		var chara = portrait.instantiate()
		var spr_anim = chara.find_children("*", "AnimatedSprite2D")
		var spr_spr = chara.find_children("*", "Sprite2D")
		spr_anim.append_array(spr_spr)
		for spr in spr_anim:
			if spr is AnimatedSprite2D: 
				spr.centered = false
				spr.position.x = root.size.x /-2;
			if spr is Sprite2D:
				spr.centered = false
				spr.position.x = root.size.x /-2;
				
		
		root.add_child(chara)
