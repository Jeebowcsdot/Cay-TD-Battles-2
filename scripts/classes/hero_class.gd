## The base class for all heroes in the game.
class_name Hero extends CharacterBody2D

## Stats
var direction: Vector2

var speed: int # SET
var damage: int # SET
var pierce: int # SET

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("a", "d", "s", "w")
	velocity = speed * direction
	move_and_slide()

func damage_bloon(bl: Array[Bloon]) -> void:
	var p = pierce
	for b in bl:
		if p >= 0:
			b.hp -= damage
			p -= 1
