## The base class for all projectiles in the game. Their only purpose is damaging yarns.  
class_name Projectile extends Area2D

@export var damage: int = 1
@export var speed: float = 25.0
@export var pierce: int = 1

func _ready() -> void:
	self.area_entered.connect(on_area_entered)

func on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Yarns"):
		var yarn: Yarn = area.get_parent()
		yarn.hp -= damage
