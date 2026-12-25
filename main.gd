extends Node2D

#gui however yes labels
@onready var timer_label = $CanvasLayer/UI/TimerLabel
@onready var synonym_label = $CanvasLayer/UI/SynonymLabel
@onready var meaning_label = $CanvasLayer/UI/Meaning
@onready var score_label = $CanvasLayer/UI/Score

#gui however not labels
@onready var text_box = $CanvasLayer/UI/LineEdit
@onready var grid = $CanvasLayer/UI/ScrollContainer/Grid
@onready var joker_holder = $CanvasLayer/UI/JokerThings/JokerHolder
@onready var play_again = $CanvasLayer/UI/PlayAgain

#preloads
@onready var letter = preload("res://scenes/letters.tscn")

#idk, things
@onready var game_timer = $Timer

#buttons
@onready var skip = $CanvasLayer/UI/Skip



#SOOOUNDS
@onready var got_wrong_sfx = $Sounds/GotWrong
@onready var got_right_sfx = $Sounds/GotRight

#Eh
var said = []
var current_pitch = 0.8:
	set(value):
		current_pitch = min(value,1.5)
var score = 0:
	set(value):
		score=value
		score_label.text = str(value)


var current_synfreq
var current_asked:
	set(value):
		current_synfreq = synonyms.get_synonyms(value)
		current_asked = value
		
		
		
		
var skip_loop = false
func skip_func():
	print('skipped')
	if skip_loop == false:
		show_failed()
		skip_loop = true
		
	elif skip_loop:
		choose_new()
		text_box.grab_focus.call_deferred()
		skip_loop = false
		
		
func show_failed():
	for i in grid.get_children():
		i.show_all("lost")

func time_finished():
	synonym_label.text = "Your Final Score Is " + str(score)
	show_failed()
	play_again.show()
	
func _process(_delta):
	timer_label.text = str(snappedf(game_timer.time_left,0.1))
	
	
func play_again_func():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	
func _ready():
	game_timer.timeout.connect(time_finished)
	game_timer.start()
	score = 0
	
	text_box.keep_editing_on_text_submit = true
	text_box.grab_focus()
	
	skip.pressed.connect(skip_func)
	play_again.pressed.connect(play_again_func)
	choose_new()
	
	

	
func choose_new():
	said = []
	for i in grid.get_children():
		i.free()
		
	current_asked = synonyms.get_random_word()
	while current_synfreq["syn_freq"].is_empty():
		print("choosing new wrod")
		current_asked = synonyms.get_random_word()
	
	synonym_label.text = "Write the synonyms for: [color=red]%s[/color]"%current_asked
	meaning_label.text = current_synfreq["meaning"]
	
	print(current_synfreq["syn_freq"])
	
	
	show_incomplete_words()
	
	
func show_incomplete_words():
	for i in current_synfreq["syn_freq"]:
		var word = letter.instantiate()
		grid.add_child(word)
		word.init(i,current_synfreq["syn_freq"][i])
		word.show_random_word()
		word.show_random_word()
		word.name = i
		
	
	
	
func get_rarity_score(frequency):
	var rarity = 1.0 - (frequency / 7.41)
	return snappedf(pow(rarity, 2) * 100.0,0.01)
	
	
func show_full_word(text):
	var tween = create_tween()
	tween.set_parallel(true)
	
	var letter_to_show = grid.get_node(text)
		
	letter_to_show.show_all("found")
	letter_to_show.set_meta("Found",true)
	 
	var rarity_label = letter_to_show.get_node("points")

	rarity_label.add_theme_stylebox_override("normal",StyleBox.new()) 
	

	var old_pos = rarity_label.global_position

	rarity_label.reparent(self)
	rarity_label.global_position = old_pos
	var score_pos = score_label.global_position
	
	tween.tween_property(
		rarity_label,
		"scale",
		Vector2(1.5,1.5),
		0.08
	)
	
	var target_pos = score_pos+Vector2(15,0) 
	target_pos = target_pos
	tween.tween_property(
		rarity_label,
		"global_position",
		target_pos,
		0.3
	)
	
	
	
	await tween.finished
	rarity_label.queue_free()
	
func show_common_letters(text):
	for word in grid.get_children():
		word.show_common_letters(text)
	
func got_wrong():# function only for playing one sound
		got_wrong_sfx.play()
		got_wrong_sfx.pitch_scale = randf_range(0.9, 1.1) 
		current_pitch = 0.8
	
func _on_line_edit_text_submitted(text): # text submitted, main part i always forget wt this is caled long comment helps find it easier
	if text in said: 
		got_wrong()
		return
		
	if game_timer.time_left == 0.0:
		got_wrong() 
		return
		
	said.append(text)
	text = text.to_lower()
	text_box.clear()
	text_box.grab_focus.call_deferred()
	
	
	if not current_synfreq["syn_freq"].has(text):
		got_wrong()
		return
		
		
	var current_score = (current_synfreq["syn_freq"])[text]
	var rarity = get_rarity_score(current_score)
	score+=rarity
	
	got_right_sfx.play()
	got_right_sfx.pitch_scale = current_pitch
	current_pitch += 0.1
	show_full_word(text)
	show_common_letters(text)
	if check_found_all():
		choose_new()


func check_found_all():
	for i in grid.get_children():
		if i.get_meta("Found") == false:
			return false
			
	return true


func _on_line_edit_focus_exited():
	print('focus exited')
