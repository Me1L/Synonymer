extends Control
class_name JokerUI
var ability_desc = preload("res://joker_framework/ui/panels_abilty_jokers/ability_description.tscn")

#components
@onready var joker_art = $ArtContainer/Joker_Art
	
@onready var description_panel = $Description_Panel
@onready var main_container = description_panel.get_node("MarginContainer/MainContainer")
@onready var name_label = main_container.get_node("Name")
@onready var ability_container = main_container.get_node("ScrollBox/AbilityContainer")
@onready var rarity_label = main_container.get_node("Rarity")

var relatedJoker:Joker
#tweens
var size_tween:Tween
var pop_tween: Tween

#setup




#states

var hovered:= false
# Called when the node enters the scene tree for the first time.

func pop():
	if pop_tween:
		pop_tween.kill()
			
	pop_tween = create_tween()
	pop_tween.set_trans(Tween.TRANS_ELASTIC)
	pop_tween.set_ease(Tween.EASE_OUT)
	pop_tween.tween_property(self,"scale",Vector2(1.15,1.15),0.1)
	
func unpop():
	if pop_tween:
		pop_tween.kill()
		
	pop_tween = create_tween()
	pop_tween.set_trans(Tween.TRANS_ELASTIC)
	pop_tween.tween_property(self,"scale",Vector2(1.1,1.1),0.1)
	
	
	
func size_tween_change(xS,yS):
		if size_tween:
			size_tween.kill()
			
		size_tween = create_tween()
		size_tween.set_trans(Tween.TRANS_BACK)
		size_tween.tween_property(self,"scale",Vector2(xS,yS),0.05)
	
func _ready() -> void:

	joker_art.mouse_entered.connect(_on_mouse_entered)
	joker_art.mouse_exited.connect(_on_mouse_exited)
	joker_art.gui_input.connect(guiInput)
	
	
func guiInput(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				
				
					if CardState.joker_focused == null:
						
						pop()
						CardState.joker_focused = self
		
					elif CardState.joker_focused == self:
			
						unpop()
						CardState.joker_focused = null
				
				
			
			


func update_abilities():
	
	
	for ability in relatedJoker.abilities:
		var ability_desc_obj = ability_desc.instantiate()
		ability_container.add_child(ability_desc_obj)
		ability_desc_obj.setup(ability)
		

func setup(joker:Joker):
	relatedJoker = joker
	
	joker_art.texture = joker.texture
	
	rarity_label.text = "[center][b]"+Enums.Rarity.keys()[joker.rarity]+"[/b][/center]"
	
	var rarity_color = Enums.RARITY_COLORS[joker.rarity]
	var border_color = rarity_color.darkened(0.4)
	var style = rarity_label.get_theme_stylebox("normal").duplicate()
	
	style.bg_color = rarity_color
	style.border_color = border_color
	
	rarity_label.add_theme_stylebox_override("normal",style)
	
	name_label.text = joker.display_name
	update_abilities()


func _on_mouse_entered() -> void:
	
	if not CardState.joker_focused: # if the size isnt already big then set it to 1.1
		hovered = true
		size_tween_change(1.1,1.1)
		await size_tween.finished
		
		
		var sizeScreen = get_viewport().size
		var aboveDiff = int(self.position.y-self.size.y/2) 
		var belowDiff = sizeScreen.y - int((self.position.y+self.size.y/2))
		if aboveDiff>belowDiff:
			$Description_Panel.position.y -= 160
		else:
			$Description_Panel.position.y += 160
		$Description_Panel.visible = true
		
func _on_mouse_exited() -> void:
	
	if not CardState.joker_focused: #Only change visibility to false if the card isnt focused
		
		hovered = false
		size_tween_change(1,1)
		await size_tween.finished
		$Description_Panel.visible = false
		$Description_Panel.position.y = $ArtContainer.position.y
		
	
