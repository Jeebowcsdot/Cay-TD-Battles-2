class_name Maps extends Node2D

# Information
var points: Array[Vector2] = []
var hp: int = 150
var isPlayerSide: bool = false

# Nodes
var exitArea: Area2D
var forbiddenControl: Control
var forbiddenRect: ColorRect
var forbiddenLabel: Label

func _ready() -> void:
	# Signals
	exitArea.area_entered.connect(on_exit_bloon_entered)
	
	# Nodes
	forbiddenRect = forbiddenControl.get_child(0)
	forbiddenLabel = forbiddenControl.get_child(1)

func on_exit_bloon_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Bloons") and isPlayerSide:
		var b : Bloon = area.get_parent()
		print("entered")
		hp -= b.damage
		b.call_deferred("queue_free")
