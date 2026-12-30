## The class for the player's HP-bar.
class_name HpBar extends Control

@export var isOnLeftSide: bool = false;
@onready var BarSize: Vector2 = $ShaderRect.size
@onready var subtractionFactor: float = $ShaderRect.size.x / 150
var shaderParam: float = 13.75
const SHADER_C: float = 13.75


func _ready() -> void:
	if isOnLeftSide:
		$ShaderRect.rotation = PI
		$ShaderRect.position = BarSize * 4 # Scale = 4
		
		$PlayerName.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		$HpCount.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		
		$SubtractionRect.rotation = PI
		$SubtractionRect.position = BarSize * 4
	
	GameManager.hpBars.append(self)

func reduce_hp(amount: int) -> void:
	if int($HpCount.text) - amount < 0:
		$SubtractionRect.size.x = 150 * subtractionFactor
		shaderParam = SHADER_C
		$SubtractionRect.material.set("shader_parameter/c", shaderParam)
		$HpCount.text = str(0)
		return
	
	$SubtractionRect.size.x += amount * subtractionFactor
	shaderParam = SHADER_C * ($ShaderRect.size.x / $SubtractionRect.size.x)
	$SubtractionRect.material.set("shader_parameter/c", shaderParam)
	var n = int($HpCount.text) - amount
	$HpCount.text = str(n) 
