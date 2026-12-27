class_name MapLoader extends Node

const JSON_PATH := "res://json/map_list.json"
var allMapsPath: Dictionary[GameManager.maps, String]
var allMapsXPos: Dictionary[GameManager.maps, float]
var allMapsTexture: Dictionary[GameManager.maps, String]
var allMapsDescription: Dictionary[GameManager.maps, String]
var allMapsName: Dictionary[GameManager.maps, String]
var allMapsBool: Dictionary[GameManager.maps, bool]

func load_maps() -> void:
	if !FileAccess.file_exists(JSON_PATH):
		push_error("Map loader path doesn't exist")
		return

	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())

	for i in data.get("maps"):
		var dict: Dictionary = i as Dictionary
		allMapsPath.set(
			dict["id"] as GameManager.maps, dict["path"])
		allMapsBool.set(
			dict["id"] as GameManager.maps, dict["mirrored"])
		allMapsTexture.set(
			dict["id"] as GameManager.maps, dict["texture"])
		allMapsDescription.set(
			dict["id"] as GameManager.maps, dict["description"])
		allMapsName.set(
			dict["id"] as GameManager.maps, dict["name"])
		allMapsXPos.set(
			dict["id"] as GameManager.maps, dict["xPos"])
	
	print(allMapsTexture)
	if allMapsPath.keys() == [] or allMapsBool.keys() == []:
		push_error("The Dictionaries are empty")
	
	file.close()
