extends Maps

func _ready() -> void:
	exitAreaPos = Vector2(0, 1607)
	exitAreaSize = Vector2(4, 151)
	mapTexture = $Glade.texture
	textureFactor = Vector2(4.5, 4.5)
	mapEnum = GameManager.maps.Glade
	
	mapSprites = [$Glade]
	NodesToMirror = [$Path2D]
	
	super()
