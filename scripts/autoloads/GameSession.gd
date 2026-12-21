extends Node
var run

func _ready() -> void:
	pass 
	
	
func show_jokers(container):
	run.display_jokers(container)
	
func start_new_run():
	get_tree().change_scene_to_file("main.tscn")
	
	run = Run.new(self)
	add_child(run)
	await run._start()
	
	
	await get_tree().create_timer(1).timeout
	var event = Event.new()
	event.name = "test"
	
	
	await run.pass_events(event)	




	
