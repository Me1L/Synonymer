extends Node
var synonyms
var words = []



func _init():
	var synonymsfile = FileAccess.open("res://abc_synonyms.json",FileAccess.READ)
	if synonymsfile == null:
		return
	synonyms = JSON.parse_string(synonymsfile.get_as_text())
	words = synonyms.keys()
	synonymsfile.close()

func get_synonyms_list(meaning):
	var synonym_list = {}

	for synonym in meaning["synonyms"]:
		if synonym.has("frequency"):
			synonym_list[synonym["word"]] = snappedf(synonym["frequency"],0.01)

	return synonym_list
	
func get_synonyms(word):
	var senses = synonyms.get(word.to_lower(), [])

	if senses.is_empty():
		return {}

	var meaning = senses.pick_random()
	var synonyms_list = get_synonyms_list(meaning)

	return {
		"meaning": meaning["gloss"],
		"syn_freq": synonyms_list
	}
			
func get_random_word():
	return words.pick_random()
	
