extends Button
func change():
	print("changing")
	GameSession.start_new_run()

func _ready():
	self.pressed.connect(change)
	
