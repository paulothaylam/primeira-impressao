class_name BaseRoom
extends Node2D

@export var components_node:Node
@export var player:CharacterBody2D

var components_list:Array[Node];

func _ready() -> void:
	if !components_node: return
	components_list = components_node.find_children("*", "Node2D", true)

func _process(_delta: float) -> void:
	if !components_node: return
	for node in components_list:
		if node is Node2D: node.z_index = node.position.y
