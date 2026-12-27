extends Node2D

var onLeftSide: bool = true
var playerSide: Node2D

func _ready() -> void:
	var yl: YarnLoader = YarnLoader.new()
	yl.load_yarns()
	
	var rl: roundsLoader = roundsLoader.new()
	rl.load_rounds()
	
	var leftMap: Maps
	var rightMap: Maps
	
	leftMap = load(GameManager.ml.allMapsPath[GameManager.selectedMap]).instantiate()
	rightMap = load(GameManager.ml.allMapsPath[GameManager.selectedMap]).instantiate()
	add_child(leftMap)
	add_child(rightMap)
	leftMap.position = Vector2(GameManager.ml.allMapsXPos[GameManager.selectedMap], 130)
	rightMap.position = Vector2(GameManager.ml.allMapsXPos[GameManager.selectedMap]
	+ rightMap.textureFactor.x * rightMap.mapTexture.get_size().x, 130)
	
	if GameManager.ml.allMapsBool[GameManager.selectedMap] == true:
		rightMap.flip_map()
	
	onLeftSide = GameManager.isOnLeftSide
	
	if onLeftSide:
		playerSide = $Map
		$Map.isPlayerSide = true
	else:
		playerSide = $"@Node2D@9"
		$"@Node2D@9".isPlayerSide = true
