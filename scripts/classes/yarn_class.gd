class_name Yarn extends PathFollow2D

## Data from JSON
var type: GameManager.yarns
var damage: int = 1
var hp: int = 1
const speedRedYarn: float = 3.5
var speed: float = 1.0 
	## = How many red bloons its speed is equivalent to

const DIVISOR: Vector2 = Vector2(10.0, 10.0)

var texture: Texture2D = load("res://icon.svg")
var collisionRadius: float = 1.0
var collisionHeight: float = 1.0
var collisionPosition: Vector2 = Vector2.ZERO
var scalar: Vector2 = Vector2.ONE
var children: Dictionary[GameManager.yarns, int]

var variablesSet: bool = false

var d: Dictionary

## HP Reduction
var isLeftSide: bool = false
@onready var parent: MapPath = self.get_parent()

func _ready() -> void:
	loop = false
	
	if parent.isLeftSide:
		isLeftSide = true
	else:
		isLeftSide = false

func assign_variables(dict: Dictionary) -> void:
	type = dict["id"] as GameManager.yarns
	speed = dict["speed"]
	hp = dict["hp"]
	damage = int(dict["damage"])
	texture = load(dict["texture"])
	collisionRadius = dict["collisionRadius"]
	collisionHeight = dict["collisionHeight"]
	collisionPosition = Vector2(dict["collisionPosition"][0],
	 dict["collisionPosition"][1])

	if dict.has("scale"):
		scalar = Vector2(dict["scale"][0],
		dict["scale"][1])
	else:
		scalar = Vector2.ONE
	
	for i in dict["children"].keys():
		children.set(i as GameManager.yarns,
		dict["children"][i] as int)
	
	variablesSet = true

func create_yarn() -> void:
	if !variablesSet:
		push_error("variables for this yarn aren't set yet.")
		return
	
	self.scale = scale / DIVISOR
	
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

func _physics_process(_delta: float) -> void:
	progress_path()
	if progress_ratio == 1.0:
		on_path_finished()

func progress_path() -> void:
	self.progress += speed * speedRedYarn;

func on_path_finished() -> void:
	self.call_deferred("queue_free")
	
	var hpBar: HpBar
	for bar in GameManager.hpBars:
		if (bar.isOnLeftSide and self.isLeftSide) or (!bar.isOnLeftSide and !self.isLeftSide) :
			hpBar = bar
	hpBar.reduce_hp(damage)
