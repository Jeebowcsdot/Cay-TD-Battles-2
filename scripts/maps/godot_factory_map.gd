extends Maps

func _ready() -> void:
	exitAreaPos = Vector2(1700, 1590)
	exitAreaSize = Vector2(11, 190)
	mapTexture = $BgFactory.texture
	mapFactor = Vector2(0.91, 0.94)
	textureFactor = Vector2(0.91, 0.94)
	mapEnum = GameManager.maps.GodotFactory
	
	mapSprites = [$BgFactory, $MgFactory, $FgFactory, 
		$AlGodotFactoryMap, $LiGodotFactoryMap]
	NodesToMirror = [$CollisionBlocking, $Path2D]
	
	super()
