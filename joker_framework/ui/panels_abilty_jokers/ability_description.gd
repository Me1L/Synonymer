
extends Control
class_name AbilityDesc

func setup(ability):

	var description = $Description_Panel/MarginContainer/VBoxContainer/Description
	var display_name = $Description_Panel/MarginContainer/VBoxContainer/Name
	description.text = ability.description
	display_name.text = ability.display_name
