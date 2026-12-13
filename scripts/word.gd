extends HBoxContainer
@onready var single_letter = $SingleLetter

func init(word):
	print(word)
	for i in word:
		var letter = single_letter.duplicate()
		letter.text = "__"
		letter.set_meta("Letter",i)
		add_child(letter)
		
		
	single_letter.queue_free()


func show_all():
	for i in self.get_children():
		i.text = i.get_meta("Letter")

func show_random_word():
	var shown = false
	while shown == false:
		var random_child = get_children().pick_random()
		if random_child.text != "__":
			continue
			
		shown = true
		random_child.text = random_child.get_meta("Letter")
	
	
