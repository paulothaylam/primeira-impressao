extends CanvasLayer

@onready var inspect_room = %InspectRoom
@onready var view_menu = %ViewMenu
@onready var bg_panel = $Control/Background
@onready var polaroid = %Polaroid

@onready var fc_menu = %FullScreenMenu
@onready var camera_flash = %CameraFlash
@onready var polaroid_photo = %Photo

@onready var fp_menu = %FingerPrintMenu

var current_photo:Texture = null
var already_took_photo:bool = false
var item_name:String = ""
var style_background:StyleBoxFlat = StyleBoxFlat.new()

func _ready() -> void:
	ViewerManager.viewer_mode_started.connect(open_viewer_menu)
	ViewerManager.viewer_mode_ended.connect(close_viewer_menu)
	#fp_menu.add_photo(GlobalData.CHARACTERS.BARMAN)
	#var fp_list = inspect_room.inspect_model.find_children("*", "FingerPrint", true)
	update_fp_check()
	set_bg_opacity()
	
func finger_print_founded(fp:FingerPrint):
	fp_menu.add_photo(fp.finger_owner)
	
	pass

func _exit_tree() -> void:
	if current_photo and len(GlobalData.photo_list) <= GlobalData.MAX_PHOTO: 
		GlobalData.photo_list.append(current_photo.duplicate(true))

func disable_camera_mode():
	already_took_photo = true
	add_child(polaroid_photo.duplicate())
	view_menu.queue_free()
	inspect_room.camera_mode = false
	pass

## Show photo in fullscreen
func _on_photo_button_pressed() -> void:
	fc_menu.visible = true
	

func set_bg_opacity(color:Color = Color(0.0, 0.0, 0.0, 0.5)):
	style_background.bg_color = color
	#style_background.bg_color.a = alpha
	bg_panel.add_theme_stylebox_override("panel", style_background)

## Preparando para tirar a foto
func _on_view_menu_took_photo_in() -> void:
	set_bg_opacity(Color(0.337, 0.337, 0.337, 1.0))
	view_menu.visible = false
	fp_menu.visible = false

## Foto tirada e voltando ao normal
func _on_view_menu_took_photo_out(photo: Texture) -> void:
	set_bg_opacity()
	current_photo = photo
	current_photo.resource_name = item_name 
	view_menu.visible = true
	fc_menu.change_photo(photo)
	polaroid.texture = photo
	%AudioStreamPlayer.play()

	var tween = create_tween()
	tween.tween_property(camera_flash, "color:a", 0.0, 0.5).from(1.0)
	inspect_room.camera_mode = false
	fp_menu.visible = true
	disable_camera_mode()
	
func open_viewer_menu(model:Node3D):
	GlobalData.in_cutsene = true
	inspect_room.change_item(model)
	inspect_room.play_anim(true)
	item_name = model.name
	update_fp_check()

func update_fp_check():
	var fp_list = inspect_room.get_finger_prints()

	if len(fp_list) > 0:
		for fp in fp_list:
			if fp is FingerPrint:
				fp.finger_print_found.connect(func(): finger_print_founded(fp))

func close_viewer_menu():
	GlobalData.in_cutsene = false
	await inspect_room.play_anim(false).finished
	queue_free()

## Esse botao ativa o modo camera
func _on_camera_button_pressed() -> void:
	inspect_room.camera_mode = !inspect_room.camera_mode
