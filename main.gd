extends Control

@onready var svp_container: SubViewportContainer = $SubViewportContainer
@onready var svp: SubViewport = $SubViewportContainer/SubViewport

const BASE_SIZE := Vector2i(720, 1280)

# Called when the node enters the scene tree for the first time.
func _ready():
	svp.size = BASE_SIZE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var win := get_viewport_rect().size
	var need_scale = min(win.x / float(BASE_SIZE.x), win.y / float(BASE_SIZE.y))
	var target_size = Vector2(BASE_SIZE) * need_scale
	
	if svp_container:
		svp_container.size = target_size
		svp_container.position = (win - target_size) * 0.5

	$MainBG.position = Vector2(win.x/2, win.y/2)
