extends Node
class_name Maps

var points: Array[Vector2] = []
var hp: int = 150

func _ready() -> void:
	pass

func on_exit_bloon_entered(body: Bloon) -> void:
	if body.is_in_group("Bloons"):
		hp -= body.damage
