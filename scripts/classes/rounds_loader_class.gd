## The class that loads and stores all data for all rounds.
class_name roundsLoader extends Node

## loading rounds
var allRounds: Dictionary[int, Array]
var counter: Dictionary[GameManager.yarns, int]
	## Dictionary{int, Array[Dictionary{String, float}]}
const JSON_PATH: String = "res://json/round_list.json"

## round handler
var roundNr: int = 0
var path: Array[Path2D]

func handle_round_yarns() -> void:
	var info: Array = allRounds[roundNr]
	for i : Dictionary in info:
		var t: Timer = Timer.new()
		t.wait_time = i["time"]
		t.timeout.connect(on_timeout.bind(i ,t))
		self.add_child(t)

func on_timeout(dict: Dictionary, t: Timer) -> void:
	var y: Yarn = GameManager.yarnDict[dict["yarn"]].instantiate()
	for p in path:
		p.add_child(y)
	
	t.call_deferred("queue_free")
	
	var st: Timer = Timer.new()
	st.timeout.connect(on_spacing_timeout.bind(dict, st))
	st.wait_time = dict["spacing"]
	st.start()
	
	counter.set(dict["yarn"] as GameManager.yarns,
		dict["count"])

func on_spacing_timeout(dict: Dictionary, st: Timer) -> void:
	var y: Yarn = GameManager.yarnDict[dict["yarn"]].instantiate()
	counter[y.type] -= 1
	
	if counter[y.type] >= 0:
		st.call_deferred("queue_free")

func load_rounds() -> void:
	if !FileAccess.file_exists(JSON_PATH):
		push_error("Rounds loader path doesn't exist")
		return
	
	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	
	for d in data.get("rounds"):
		var dict: Dictionary = d as Dictionary
		allRounds.set(dict["round"] as int, dict["data"])

	file.close()
