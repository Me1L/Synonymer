extends Node

func _ready():
	get_window().size = Vector2i(1280, 720)
	get_window().position = Vector2i(100, 100)
	get_window().mode = Window.MODE_MAXIMIZED

func _input(event):
	if event.is_action_pressed("fullscreen_toggle"):
		var window = get_window()

		if window.mode == Window.MODE_FULLSCREEN:
			window.mode = Window.MODE_MAXIMIZED
		else:
			window.mode = Window.MODE_FULLSCREEN
