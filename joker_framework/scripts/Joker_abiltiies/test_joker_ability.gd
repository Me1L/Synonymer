extends Ability
class_name Test_Joker_Ability

func _init(joker) -> void:
	description = """[color=black][center]Shrink in size and grow back again[/center][/color]"""
	
	display_name = "[color=orange][wave][b]Cool Ability[/b][/wave][/color]"
	real_name = "Test_Joker_Ability"
	owner = joker
	
func receive_event(event:Event,joker:Joker):
	await super.receive_event(event,joker)

	if event.name == "test":
		await on_trigger(event,joker)
		
	
	
	
func on_trigger(event,joker:Joker):
	await super.on_trigger(event,joker)

	var jokerui = joker.jokerUI
	jokerui.scale = Vector2(0.7,0.7)
	await joker.jokerUI.get_tree().create_timer(0.3).timeout
	jokerui.scale = Vector2(1,1)
	await joker.jokerUI.get_tree().create_timer(0.3).timeout
