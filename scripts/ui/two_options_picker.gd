extends Control

@export_category("Text")
@export var labelText: String
@export var leftOption: String
@export var rightOption: String

@onready var buttonRight: Button = $ButtonRight
@onready var buttonLeft: Button = $ButtonLeft

func _ready() -> void:
	$Label.text = labelText
	$ButtonLeft.text = leftOption
	$ButtonRight.text = rightOption
	
	buttonLeft.pressed.connect(on_option_picked.bind(true))
	buttonRight.pressed.connect(on_option_picked.bind(false))

func on_option_picked(pressedLeftOption: bool) -> void:
	GameManager.isOnLeftSide = pressedLeftOption
	get_tree().change_scene_to_file("res://scenes/main.tscn")
