class_name ViewModel
extends Node3D

@export var zoom:float = 1.0

func _ready() -> void:
	for audio in find_children("*", "AudioStreamPlayer", true):
		if audio is AudioStreamPlayer:
			audio.play()
