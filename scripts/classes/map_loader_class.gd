class_name MapLoader extends Node

const JSON_PATH := "res://json/map_list.json"
var allMapPaths: Array[String] = []
var allMapsDict: Dictionary{GameManager.maps: String}

func load_maps() -> void:
	if !FileAccess.file_exists(JSON_PATH):
		push_error("Map loader path doesn't exist")
		return

	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())

	for i in data.get("maps"):
		var mapDict: Dictionary = i as Dictionary
		allMapPaths.append(mapDict["path"])
	
	file.close()
