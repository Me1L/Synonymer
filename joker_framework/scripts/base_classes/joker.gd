extends Resource
class_name Joker

var display_name: String
var texture: Texture2D
var cost: int
var abilities: Array[Ability]
var real_name: String
var specifics: Dictionary
var rarity: int #Enums are int
var sell : int

var jokerUI:JokerUI

signal event_processing_finished



func _init(data:Dictionary) -> void:
	display_name = data["display_name"]
	texture = data["texture"]
	cost = data["cost"]
	
	
	real_name = data["real_name"]
	specifics = data["specifics"]
	
	rarity = data["rarity"]
	@warning_ignore("integer_division")
	sell = floor(cost/2)
	for abilityName in data["abilities"]:
		abilities.append(JokersAbilityDataStore.ABILITIES[abilityName].new(self))
	
	
@warning_ignore("unused_parameter")
func ability_triggered(ability:Ability):
	pass
	
func _to_string() -> String:
	return self.real_name


func receive_event(event:Event):	
	await self.pass_event(event)
	
	
func pass_event(event:Event):
	for ability in self.abilities:
		await ability.receive_event(event,self)
	event_processing_finished.emit()
