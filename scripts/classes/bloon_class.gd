class_name Bloon extends PathFollow2D

# Statistics
@export var hp: float = 1.0
@export var speed: float = 10.0
@export var damage: int = 1

# Setup
@export var HitboxSize: Vector2 = Vector2(120, 120)
@export var HitboxPos: Vector2 = Vector2.ZERO
@onready var Hitbox: CollisionShape2D = $Area2D/CollisionShape2D
@onready var Area: Area2D = $Area2D

func _ready() -> void:
	Hitbox.shape.size = HitboxSize
	Hitbox.position = HitboxPos

func _physics_process(_delta: float) -> void:
	progress_path()

func progress_path() -> void:
	self.progress += speed;

func _on_bloon_body_entered(body: Projectile) -> void:
	if body.is_in_group("Projectile"):
		self.hp -= body.damage
