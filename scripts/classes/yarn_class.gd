class_name Yarn extends PathFollow2D

## Data from JSON
var type: GameManager.yarns
var maxHp: int = 1
var hp: int = 1
const speedRedYarn: float = 10.0
var speed: float = 1.0 
	## = How many red bloons its speed is equivalent to

var texture: Texture2D = load("res://icon.svg")
var collisionRadius: float = 1.0
var collisionHeight: float = 1.0
var collisionPosition: Vector2 = Vector2.ZERO
var scalar: Vector2 = Vector2.ONE
var children: Dictionary[GameManager.yarns, int]

var variablesSet: bool = false
## Setup
@export var HitboxSize: Vector2 = Vector2(120, 120)
@export var HitboxPos: Vector2 = Vector2.ZERO
@onready var Hitbox: CollisionShape2D = $Area2D/CollisionShape2D
@onready var Area: Area2D = $Area2D

		#{
		#    "id": 1,
		#    "speed": 1.4,
		#    "hp": 1,
		#    "texture": "res://sprites/yarns/blueYarn.png",
		#    "collisionRadius": 561.0,
		#    "collisionHeight": 1122.0,
		#    "collisionPosition": [-20.0, 15.0],
		#    "children": {
		#        "0": 1
		#    }
		#}

func assign_variables(dict: Dictionary) -> void:
	type = dict["id"] as GameManager.yarns
	speed = dict["speed"]
	maxHp = dict["hp"]
	hp = maxHp
	texture = load(dict["texture"])
	collisionRadius = dict["collisionRadius"]
	collisionHeight = dict["collisionHeight"]
	print(collisionPosition)
	collisionPosition = Vector2(dict["collisionPosition"][0],
	 dict["collisionPosition"][1])

	if dict.has("scale"):
		scalar = Vector2(dict["scale"][0],
		dict["scale"][1])
	else:
		scalar = Vector2.ONE
	
	print(dict["children"])
	for i in dict["children"].keys():
		children.set(i as GameManager.yarns,
		dict["children"][i] as int)
	
	variablesSet = true

func create_yarn() -> void:
	if !variablesSet:
		push_error("variables for this yarn aren't set yet.")
		return
	
	var a: Area2D = Area2D.new()
	add_child(a)
	
	var cs: CollisionShape2D = CollisionShape2D.new()
	cs.shape = CapsuleShape2D.new()
	cs.position = collisionPosition
	cs.shape.radius = collisionRadius
	cs.shape.height = collisionHeight
	a.add_child(cs)
	
	var s: Sprite2D = Sprite2D.new()
	s.texture = texture
	a.add_child(s)
	
	add_to_group("Yarns")

func _ready() -> void:
	Hitbox.shape.size = HitboxSize
	Hitbox.position = HitboxPos

func _physics_process(_delta: float) -> void:
	progress_path()

func progress_path() -> void:
	self.progress += speed * speedRedYarn;

func _on_yarn_body_entered(body: Projectile) -> void:
	if body.is_in_group("Projectile"):
		self.hp -= body.damage
