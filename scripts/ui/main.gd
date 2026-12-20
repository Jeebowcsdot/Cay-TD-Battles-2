extends Node2D

var onLeftSide: bool = true
var playerSide: Node2D

func _ready() -> void:
	onLeftSide = GameManager.isOnLeftSide
	
	if onLeftSide:
		playerSide = $TestMapLeft
		$TestMapLeft.isPlayerSide = true
	else:
		playerSide = $TestMapRight
		$TestMapRight.isPlayerSide = true
