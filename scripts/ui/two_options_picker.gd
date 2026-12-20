extends Control

@export_category("Picker Info")
@export var labelText: String
@export var leftOption: String
@export var rightOption: String
@export var launchToGame: bool
@export var nextNode: Control

@onready var buttonRight: Button = $ButtonRight
@onready var buttonLeft: Button = $ButtonLeft

func _ready() -> void:
	$Label.text = labelText
	$ButtonLeft.text = leftOption
	$ButtonRight.text = rightOption
	
	buttonLeft.pressed.connect(on_option_picked.bind(true))
	buttonRight.pressed.connect(on_option_picked.bind(false))

func on_option_picked(pressedLeftOption: bool) -> void:
	if !launchToGame:
		self.hide()
		nextNode.show()
		if pressedLeftOption:
			GameManager.selectedMap = GameManager.maps.Glade
		else:
			GameManager.selectedMap = GameManager.maps.GodotFactory
		return
	
	GameManager.isOnLeftSide = pressedLeftOption
	print(GameManager.selectedMap)
	get_tree().change_scene_to_file("res://scenes/main.tscn")
