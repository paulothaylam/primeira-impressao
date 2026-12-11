extends Control

var rope_up:Rope;
var rope_down:RopeHandle;

var suspeita:String = ""
var arma:String = ""

func _ready() -> void:
	var susp = get_tree().get_nodes_in_group("suspeitos")
	var fts = get_tree().get_nodes_in_group("fotos")
	update_suspect()
	for sus in susp:
		var button = sus.get_child(0)
		if button is Button:
			button.toggled.connect(
				func(to_on:bool):
					
					var marker = button.find_children("*", "Marker2D", true)[0]
					for mark in marker.get_children():
						if rope_down: rope_down.queue_free()
						mark.queue_free.call_deferred()
						rope_up = null

					if to_on:
						suspeita = sus.name
						if marker is Marker2D:
							var rope = Rope.new()
							rope.rope_length = randf_range(130, 230)
							rope.name = sus.name
							rope.color = Color.RED
							rope.z_index = 9999
							marker.add_child(rope)
							rope_up = rope
						update_suspect()
			)		
	
	for sus in fts:
		var button = sus.get_child(0)
		if button is Button:
			button.toggled.connect(
				func(to_on:bool):
					
					var marker = button.find_children("*", "Marker2D", true)[0]
					for mark in marker.get_children():
						mark.queue_free()
					if to_on:
						var img = button.find_children('*', "TextureRect", true)[0]
						if img is TextureRect and  img.texture:
							arma = img.texture.resource_name
						if marker is Marker2D and rope_up:
							var rope = RopeHandle.new()
							rope.name = sus.name
							rope.strength = 1.0
							marker.add_child(rope)
							rope.rope_path = rope_up.get_path()
							rope_down = rope
						update_suspect()
			)		

func update_suspect():
	%SusTxt.text = "Suspeito: " + suspeita.capitalize()
	%ArmaTxt.text = ""
	#%ArmaTxt.text = "Arma: " + arma.capitalize()

var old_pl = 0
# Called when the node enters the scene tree for the first time.
func _process(_delta:float) -> void:
	#if old_pl != len(GlobalData.photo_list):
	if len(GlobalData.photo_list) > 0:
		var photos = get_tree().get_nodes_in_group("photo_list")
		var i = 0
		for photo in GlobalData.photo_list:
			var pola = photos[i]
			if pola is TextureRect:
				pola.texture = photo
			i += 1
	#old_pl = len(GlobalData.photo_list)


func _on_button_pressed() -> void:
	#print(arma)
	if suspeita == 'Empresaria' and arma == 'Tie':
		GlobalData.ganhou 	= true
	visible = false	
	GlobalData.change_scene("uid://cbd5nxr2e7him")
