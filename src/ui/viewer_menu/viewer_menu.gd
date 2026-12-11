extends CanvasLayer

@onready var inspect_room = %InspectRoom


@onready var viewer_menu = %Menu

@onready var take_photo_button = %TakePhoto
@onready var camera_menu = %CameraMenu
@onready var photo = %Photo
@onready var camera_button = viewer_menu.get_node("CameraButton")
@onready var full_screen_photo = $Control/MainPhoto

#
func _ready() -> void:
	#camera_mode_toggle(false)
	ViewerManager.viewer_mode_started.connect(func(model:Node3D):
		GlobalData.in_cutsene = true
		inspect_room.change_item(model)
		inspect_room.play_anim(true)
	)
	
	ViewerManager.viewer_mode_ended.connect(func():
		GlobalData.in_cutsene = false
		inspect_room.play_anim(false).finished.connect(func(): queue_free())
	)
	#
	#photo.get_node('Button').pressed.connect(show_full_photo)
	#take_photo_button.pressed.connect(take_photo)
	#camera_button.pressed.connect(func(): camera_mode_toggle(!inspect_room.camera_mode))
	#
#func camera_mode_toggle(active:bool = true):
	#inspect_room.camera_mode = active
	#camera_menu.visible = active
#
#func show_full_photo():
	#pass
	##photo.set_anchors_preset()
	##photo.set_anchors_preset(Control.PRESET_TOP_LEFT)
	##photo.set_anchors_preset(Control.PRESET_FULL_RECT, false)
	#
#func take_photo():
	##viewer_menu.visible = false
	#await RenderingServer.frame_post_draw
	#
	#var viewport = get_viewport()
	#var image = viewport.get_texture().get_image()
	#var texture = ImageTexture.create_from_image(image)
	#photo_texture = texture
	#
	##%Polaroid.texture = photo_texture
	##viewer_menu.visible = true
	##$Control/MainPhoto.texture = photo_texture
	#pass
