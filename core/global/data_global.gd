extends Node



enum CHARACTERS {
	NONE,
	BARMAN,
	BARGIRL,
	BUSINESS,
	DETECTIVE,
	SECRETARY,
	WIFE,
	BROTHER,
	COOK,
	BODY
}

const MAX_PHOTO = 5
var ganhou:bool = false
var in_cutsene:bool = false
var photo_list:Array[Texture] = []
var last_room_path:String;

var interact_times:Dictionary = {}

func _ready() -> void:
	DialogueManager.dialogue_started.connect(func(_rsc:DialogueResource): in_cutsene = true)
	DialogueManager.dialogue_ended.connect(func(_rsc:DialogueResource): in_cutsene = false)

func change_scene(path:StringName):
	last_room_path = get_tree().current_scene.scene_file_path
	return get_tree().change_scene_to_file(path)

func get_last_room_name() -> String:
	return last_room_path.get_file().get_basename().to_lower()
