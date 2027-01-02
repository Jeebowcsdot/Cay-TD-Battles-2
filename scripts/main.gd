extends Node2D

var onLeftSide: bool = true
var playerSide: Node2D

func _ready() -> void:
	var yl: YarnLoader = YarnLoader.new()
	yl.load_yarns()
	
	var rl: roundsLoader = roundsLoader.new()
	rl.set_main(self, $RoundDisplayUI/Control, $BorderUI/YarnSenderUI)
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
		playerSide = leftMap
		leftMap.isPlayerSide = true
	else:
		playerSide = rightMap
		rightMap.isPlayerSide = true
	
	leftMap.isLeftSide = true
	rightMap.isLeftSide = false
	
	leftMap.get_node("Path2D").assign_side()
	rightMap.get_node("Path2D").assign_side()
	
	rl.path = [
		leftMap.get_node("Path2D"),
		rightMap.get_node("Path2D")
	]
	GameManager.roundNr += 1
	$RoundDisplayUI/Control.show_new_round()
	rl.handle_round_yarns()
	
	var ysl: YarnSendLoader = YarnSendLoader.new()
	ysl.load_yarn_sends(playerSide.get_node("Path2D"))
