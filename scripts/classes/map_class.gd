class_name Maps extends Node2D

var points: Array[Vector2] = []
var hp: int = 150
var exitArea: Area2D
var isPlayerSide: bool = false

func _ready() -> void:
	exitArea.area_entered.connect(on_exit_bloon_entered)

func on_exit_bloon_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Bloons") and isPlayerSide:
		var b : Bloon = area.get_parent()
		print("entered") # currently prints twice! have to fix
		hp -= b.damage
		b.call_deferred("queue_free")
