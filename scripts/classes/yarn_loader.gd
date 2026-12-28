## The class that reads the data from the json file(s) and stores them in usable variables for the game.
class_name YarnLoader extends Node

#var yarnDict: Dictionary[GameManager.yarns, Yarn]
const JSON_PATH: String = "res://json/yarns_list.json"

func load_yarns() -> void:
	if !FileAccess.file_exists(JSON_PATH):
		push_error("Json file does not exist")
		return
	
	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	
	for d in data.get("yarns"):
		var yarn: Yarn = Yarn.new()
		yarn.assign_variables(d)
		yarn.create_yarn()
		GameManager.yarnDict.set(yarn.type, yarn)
	
	file.close()
