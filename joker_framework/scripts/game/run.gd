class_name Run
extends Node

var jokerui = preload("res://joker_framework/ui/panels_abilty_jokers/jokerUI.tscn")

#Actual vars that ill need later
signal event_forming(event:Event)

#wow so neatly placed
var jokers:Array[Joker] = []
var classes:Array[int] = [] #Dont need to change since classes are just enums. for now 
var Disabled_Event = DisabledEvent.new()
var parent:Node



# Called when the node enters the scene tree for the first time.

func _init(parentNode:Node) -> void: #Booting up run
	parent = parentNode
	event_forming.connect(change_event)
	


func _start():
	for i in range(1):
		var newJoker = Joker.new(JokersDataStore.JOKERS["Test_Joker"])
		jokers.append(newJoker)
		
func display_jokers(container):
	for joker in jokers:
		var newJokerUI:JokerUI = jokerui.instantiate()
		container.add_child(newJokerUI)
		
		joker.jokerUI = newJokerUI
		newJokerUI.setup(joker)
		
	
func change_event(event:Event):
	pass
	
func has_item(list1,list2):
	for i in list1:
		if i in list2:
			return true
			
	return false
	
#Passing events
	
func pass_events(event:Event):
	event_forming.emit(event)
	
	#Order will be played spells, jokers, hand cards ts important
		
	for joker:Joker in jokers:
		if joker in event.disabledJokers:
			await joker.receive_event(Disabled_Event)
			continue
		await joker.receive_event(event)
		
			
