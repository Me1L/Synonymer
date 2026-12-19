extends HBoxContainer
@onready var single_letter = $SingleLetter
var self_word
var self_points

func get_rarity_score(frequency):
	var rarity = 1.0 - (frequency / 7.41)
	return snappedf(pow(rarity, 2) * 100.0,0.01)
	

func init(word,point):
	self_word = word
	self_points = point
	for i in word:
		var letter = single_letter.duplicate()
		letter.text = "_"
		letter.set_meta("Letter",i)
		if i == " ":
			letter.text = " "
		elif i == "-":
			letter.text = "-"
		add_child(letter)
		
	var points = single_letter.duplicate()
	points.text = str(get_rarity_score(point))
	points.add_theme_color_override("font_color",Color.RED)
	points.name = "points"
	add_child(points)
		
	single_letter.queue_free()


func show_all(won):
	
	for i in self.get_children():
		var letter = i.get_meta("Letter")
		if letter:
			change_text(i,won)
			
func change_text(word,type):

		word.text = word.get_meta("Letter")
		var style = word.get_theme_stylebox("normal").duplicate() as StyleBoxFlat
		if type=="found":
			style.bg_color = Color(0,1,0,1)
			word.add_theme_stylebox_override("normal",style)
		elif type=="lost":
			style.bg_color = Color(1,0,0,1)
			word.add_theme_stylebox_override("normal",style)
		elif type == "common":
			style.bg_color = Color(1,1,0,1)
			word.add_theme_stylebox_override("normal",style)
			
			
func show_common_letters(text):
	var index = 0
	var max_index = min(self_word.length()-1,text.length()-1)
	if text == self.self_word:
		return 
	
	for i in self.get_children():#here i is the childrn letter obj
		
		
		if index>max_index:
			print('returning')
			return
		
		var i_text = i.get_meta("Letter")
		
		if i_text == text[index] and i.text == "_":
				
			print("yea lettert is same as texts let"+ i_text+" "+text[index])
			self.change_text(i,"common")
		
		index+=1
	
func show_random_word():
	var shown = false
	while shown == false:
		var random_child = get_children().pick_random()
		if random_child.text != "_":
			continue
			
		shown = true
		self.change_text(random_child,"found")
	
	
	
