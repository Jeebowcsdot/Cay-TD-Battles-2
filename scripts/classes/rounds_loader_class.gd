## The class that loads and stores all data for all rounds.
class_name roundsLoader extends Node

## loading rounds
var allRounds: Dictionary[int, Array] 
	## Dictionary{int, Array[Dictionary{String, float}]}
const JSON_PATH: String = "res://json/round_list.json"

## round handler
var round: int = 0

func load_rounds() -> void:
	if !FileAccess.file_exists(JSON_PATH):
		push_error("Rounds loader path doesn't exist")
		return
	
	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	
	for d in data.get("rounds"):
		var dict: Dictionary = d as Dictionary
		allRounds.set(dict["round"] as int, dict["data"])
	
	print(allRounds)
		# { 1: [{ "yarn": 0.0, "count": 35.0, "time": 0.0, "spacing": 1.0 }],
		#2: [{ "yarn": 0.0, "count": 35.0, "time": 0.0, "spacing": 1.0 },
			#{ "yarn": 1.0, "count": 18.0, "time": 9.6, "spacing": 0.25 }] }

	file.close()
