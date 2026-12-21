extends Resource
class_name Ability
var description: String
var display_name: String
var real_name: String
var owner: Joker
func receive_event(event:Event,joker:Joker):
	pass
	

	
func on_trigger(event:Event,joker:Joker):
	await joker.ability_triggered(self)
	
	
	
	
