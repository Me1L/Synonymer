extends Button
func change():
	print("changing")
	get_tree().change_scene_to_file("main.tscn")

func _ready():
	self.pressed.connect(change)
	
