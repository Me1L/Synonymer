extends Node2D

@onready var synonym_label = $CanvasLayer/UI/SynonymLabel
@onready var meaning_label = $CanvasLayer/UI/Meaning
@onready var text_box = $CanvasLayer/UI/LineEdit
@onready var grid = $CanvasLayer/UI/ScrollContainer/Grid


@onready var letter = preload("res://scenes/letters.tscn")

var current_synfreq
var current_asked:
	set(value):
		current_synfreq = synonyms.get_synonyms(value)
		current_asked = value
		
func _ready():
	text_box.keep_editing_on_text_submit = true
	text_box.grab_focus()
	choose_new()
	
func choose_new():
	current_asked = synonyms.get_random_word()
	synonym_label.text = "Write the synonyms for: [color=red]%s[/color]"%current_asked
	meaning_label.text = current_synfreq["meaning"]
	
	print(current_synfreq["syn_freq"])
	show_incomplete_words()
	
	
func show_incomplete_words():
	for i in current_synfreq["syn_freq"].keys():
		var word = letter.instantiate()
		grid.add_child(word)
		word.init(i)
		word.show_random_word()
		word.name = i
		
	
	
	
func get_rarity_score(frequency):
	var rarity = 1.0 - (frequency / 7.41)
	return pow(rarity, 2) * 100.0
	
	
func show_full_word(text):
	var letter_to_show = grid.get_node(text)
	letter_to_show.show_all()

func _on_line_edit_text_submitted(text):
	text = text.to_lower()
	text_box.clear()
	text_box.grab_focus.call_deferred()
	
	
	if not current_synfreq["syn_freq"].has(text):
		return
	var current_score = (current_synfreq["syn_freq"])[text]
	var rarity = get_rarity_score(current_score)
	print(text+": "+str(rarity))
	
	show_full_word(text)
	
	


func _on_line_edit_focus_exited():
	print('focus exited')
	text_box.grab_focus.call_deferred()
