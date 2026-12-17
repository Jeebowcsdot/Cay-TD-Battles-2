extends PathFollow2D
class_name Bloon

# Statistics
@export var HP: float = 1.0
@export var Speed: float = 10.0

# Setup
@export var HitboxSize: Vector2 = Vector2(120, 120)
@export var HitboxPos: Vector2 = Vector2.ZERO
@onready var Hitbox: CollisionShape2D = $Bloon/CollisionShape2D
@onready var Area: Area2D = $Bloon

func _ready() -> void:
	Hitbox.shape.size = HitboxSize
	Hitbox.position = HitboxPos

func _physics_process(_delta: float) -> void:
	progress_path()

func progress_path() -> void:
	self.progress += Speed;

func _on_bloon_body_entered(body: Projectile) -> void:
	if body.is_in_group("Projectile"):
		self.HP -= body.damage
