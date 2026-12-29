extends Control

@export var isOnLeftSide: bool = false;

@onready var BarSize: Vector2 = $ShaderRect.size

func _ready() -> void:
	if isOnLeftSide:
		$ShaderRect.rotation = PI
		$ShaderRect.position = BarSize
		
		$PlayerName.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		$HpCount.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

func reduce_hp(amount: int) -> void:
	
