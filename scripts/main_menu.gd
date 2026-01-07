extends Control

var game_title_container
var game_title
var camera
var camera_scroll_speed = 800

# Called when the node enters the scene tree for the first time.
func _ready():
	game_title_container = get_node("CanvasLayer/MarginContainer2")
	game_title = get_node("CanvasLayer/MarginContainer2/GameTitle")
	camera = get_node("ParallaxTest/Camera2D")
	
	game_title_container.rotation = 50
	game_title_container.position = Vector2(1200, -300)
	game_title.size = Vector2(-1, -1)
	
	_slide_into_view() 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	camera.position.x += camera_scroll_speed * delta

func _slide_into_view():
	var tween = get_tree().create_tween()
	
	tween.tween_property(game_title, "size", Vector2(0, 0), 0.2)
	tween.tween_property(game_title_container, "position", Vector2(80, 100), 0.2)
