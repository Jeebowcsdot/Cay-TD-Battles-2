## The class that loads and stores all data for all rounds.
class_name roundsLoader extends Node

## loading rounds
var allRounds: Dictionary[int, Array]
var counter: Dictionary[GameManager.yarns, int]
	## Dictionary{int, Array[Dictionary{String, float}]}
const JSON_PATH: String = "res://json/round_list.json"

var main: Node2D
var roundDisplay: RoundDisplay
var ysd: yarnSenderDisplay

## round handler
var path: Array[Path2D]
var lastSet: Dictionary
const endTime: float = 8.0 

func handle_round_yarns() -> void:
	if !allRounds.has(GameManager.roundNr):
		return
	
	var info: Array = allRounds[GameManager.roundNr]
	for i : Dictionary in info:
		if i == info.back():
			lastSet = i
		var t: Timer = Timer.new()
		if i["time"] <= 0:
			on_timeout(i, t)
		else:
			t.wait_time = i["time"]
			t.timeout.connect(on_timeout.bind(i ,t))
			main.add_child(t)
			t.start()

func on_timeout(dict: Dictionary, t: Timer) -> void:
	var y: Yarn = GameManager.yarnDict[dict["yarn"]]
	for p in path:
		var copy: Yarn = y.duplicate()
		p.add_child(copy)
	
	t.call_deferred("queue_free")
	
	var st: Timer = Timer.new()
	st.timeout.connect(on_spacing_timeout.bind(dict, st))
	st.wait_time = dict["spacing"]
	main.add_child(st)
	st.start()
	
	counter.set(dict["yarn"] as GameManager.yarns,
		dict["count"])

func on_spacing_timeout(dict: Dictionary, st: Timer) -> void:
	var y: Yarn = GameManager.yarnDict[dict["yarn"]]
	for p in path:
		var copy: Yarn = y.duplicate()
		p.add_child(copy)
	counter[y.type] -= 1
	
	if counter[y.type] <= 0:
		st.call_deferred("queue_free")
		if dict == lastSet:
			end_of_round()

func end_of_round() -> void:
	var t: Timer = Timer.new()
	t.wait_time = endTime
	main.add_child(t)
	t.timeout.connect(on_end_of_round_timeout.bind(t))
	t.start()

func on_end_of_round_timeout(t: Timer) -> void:
	t.queue_free()
	GameManager.roundNr += 1
	roundDisplay.show_new_round()
	ysd.update_display()
	handle_round_yarns()

func set_main(n: Node2D, rd: RoundDisplay, dis: yarnSenderDisplay) -> void:
	main = n
	roundDisplay = rd
	ysd = dis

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
