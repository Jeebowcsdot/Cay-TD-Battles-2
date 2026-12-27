extends Control

func _ready() -> void:
	GameManager.ml = MapLoader.new()
	GameManager.ml.load_maps()

func _on_button_pressed() -> void:
	$MapDisplayUI.visible = true
	$MapDisplayUI.load_map_ui()
