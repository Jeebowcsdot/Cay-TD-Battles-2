## Loads all data for the class 'YarnSender'.
class_name YarnSendLoader extends Node

const JSON_PATH: String = "res://json/yarns_send_list.json"

func load_yarn_sends(p: MapPath) -> void:
	if !FileAccess.file_exists(JSON_PATH):
		push_error("JSON file not found.")
		return
	
	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	
	for d in data.get("yarns"):
		var ys: YarnSender = YarnSender.new()
		ys.setup(d)
		ys.set_path(p)
		GameManager.yarnSenderDict.set(
		d["unlockRound"], ys)
	
	print(GameManager.yarnSenderDict)
	file.close()
