## the class that displays all currently available Yarn-Sends.
class_name yarnSenderDisplay extends Control

@onready var lcontainer: VBoxContainer = $HBoxContainer/LVBoxContainer
@onready var rcontainer: VBoxContainer = $HBoxContainer/RVBoxContainer
@onready var lv: Array[Node] = $HBoxContainer/LVBoxContainer.get_children()
@onready var rv: Array[Node] = $HBoxContainer/RVBoxContainer.get_children()
@onready var arr: Array[Node] = lv + rv

func reload_display() -> void:
	lv = [arr[0], arr[1], arr[2], arr[3], arr[4]]
	rv = [arr[5], arr[6], arr[7], arr[8], arr[9]]
	
	for n in lcontainer.get_children():
		n.queue_free()
	for n in rcontainer.get_children():
		n.queue_free()
	for n in lv:
		lcontainer.add_child(n)
	for n in rv:
		rcontainer.add_child(n)

func update_display() -> void:
	for key in GameManager.yarnSenderDict:
		if key == GameManager.roundNr:
			arr.remove_at(0)
			arr.append(GameManager.yarnSenderDict[key])
			reload_display()
