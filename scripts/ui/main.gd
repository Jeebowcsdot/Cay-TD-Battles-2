extends Node2D

var onLeftSide: bool = true
var playerSide: Node2D

func _ready() -> void:
	var ml: MapLoader = MapLoader.new()
	ml.load_maps()
	
	var leftMap: Maps
	var rightMap: Maps
	
	match GameManager.selectedMap:
		
		GameManager.maps.Glade:
			
			leftMap = load("res://scenes/maps/test_map.tscn").instantiate()
			rightMap = load("res://scenes/maps/test_map.tscn").instantiate()
			add_child(leftMap)
			add_child(rightMap)
			
			leftMap.position = Vector2(273, 143)
			rightMap.position = Vector2(1909, 108)
		
		GameManager.maps.GodotFactory:
			
			leftMap = load("res://scenes/maps/godot_factory_map.tscn").instantiate()
			rightMap = load("res://scenes/maps/godot_factory_map.tscn").instantiate()
			add_child(leftMap)
			add_child(rightMap)
			
			leftMap.position = Vector2(413, 141)
			leftMap.scale = Vector2(0.92, 0.935)
			rightMap.position = Vector2(3441, 141)
			rightMap.scale = Vector2(0.92, 0.935)
			rightMap.flip_map()
	
	onLeftSide = GameManager.isOnLeftSide
	
	if onLeftSide:
		playerSide = $Map
		$Map.isPlayerSide = true
	else:
		playerSide = $"@Node2D@9"
		$"@Node2D@9".isPlayerSide = true
