extends Control

@export var labelText: String
@export var leftOption: String
@export var rightOption: String

func _ready() -> void:
	$Label.text = labelText
	$ButtonLeft.text = leftOption
	$ButtonRight.text = rightOption

func _on_button_left_pressed(isOnLeftSide: bool) -> void:
	pass # Replace with function body.
