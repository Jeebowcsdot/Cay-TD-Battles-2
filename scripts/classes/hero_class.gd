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

func damage_yarn(yarn: Array[Yarn]) -> void:
	var p = pierce
	for y in yarn:
		if p >= 0:
			y.hp -= damage
			p -= 1
