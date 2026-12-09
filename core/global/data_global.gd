extends Node

var in_cutsene:bool = false

func _ready() -> void:
	DialogueManager.dialogue_started.connect(func(_rsc:DialogueResource): in_cutsene = true)
	DialogueManager.dialogue_ended.connect(func(_rsc:DialogueResource): in_cutsene = false)
