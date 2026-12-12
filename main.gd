extends Node2D

@onready var synonym_label = $CanvasLayer/UI/SynonymLabel
@onready var meaning_label = $CanvasLayer/UI/Meaning

var current_synfreq
var current_asked:
	set(value):
		current_synfreq = synonyms.get_synonyms(value)
		current_asked = value
		
func _ready():
	current_asked = synonyms.get_random_word()
	synonym_label.text = "Write the synonyms for: [color=red]%s[/color]"%current_asked
	meaning_label.text = current_synfreq["meaning"]
	print(current_synfreq["syn_freq"])
	
func get_rarity_score(frequency):
	var rarity = 1.0 - (frequency / 7.41)
	return pow(rarity, 2) * 100.0
	
	


func _on_line_edit_text_submitted(text):
	text = text.to_lower()
	if not current_synfreq["syn_freq"].has(text):
		return
	var current_score = (current_synfreq["syn_freq"])[text]
	var rarity = get_rarity_score(current_score)
	print(text+": "+str(rarity))
	
