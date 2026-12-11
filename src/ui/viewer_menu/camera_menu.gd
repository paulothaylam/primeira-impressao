extends Control

@onready var button_camera = $CameraButton

@onready var camera_menu = $CameraMenu
@onready var take_photo_btn = $CameraMenu/TakePhoto

var in_camera_menu:bool = false
var photo_texture:Texture;

signal show_camera_menu()
signal took_photo_in()
signal took_photo_out(texture:Texture)

func _ready() -> void:
	button_camera.pressed.connect(func(): camera_menu_toggle(!in_camera_menu))
	take_photo_btn.pressed.connect(func(): take_photo())
	
	
func camera_menu_toggle(show_menu:bool = false):
	in_camera_menu = show_menu
	camera_menu.visible = show_menu
	show_camera_menu.emit(show_camera_menu)

func take_photo():
	took_photo_in.emit()
	await RenderingServer.frame_post_draw
	
	var viewport = get_viewport()
	var image = viewport.get_texture().get_image()
	var texture = ImageTexture.create_from_image(image)
	
	took_photo_out.emit(texture)
	
#func camera_mode_toggle(active:bool = true):
	#inspect_room.camera_mode = active
	#camera_menu.visible = active
