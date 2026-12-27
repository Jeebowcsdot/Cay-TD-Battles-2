extends Control

enum Dir {
	Left,
	Right
}

var i: int = 0
var lastMap: int
@export var sp: Control

func _ready() -> void:
	$LeftButton.pressed.connect(next_map.bind(Dir.Left))
	$RightButton.pressed.connect(next_map.bind(Dir.Right))
	$PlayButton.pressed.connect(switch_to_game)

func switch_to_game() -> void:
	sp.show()
	self.hide()
	GameManager.selectedMap = i as GameManager.maps

func next_map(d: Dir) -> void:
	lastMap = GameManager.ml.allMapsPath.size() - 1
	
	if d == Dir.Left:
		if i == 0:
			i = lastMap
		else:
			i -= 1
	else:
		if i == lastMap:
			i = 0
		else:
			i += 1
	
	load_map_ui()

func load_map_ui() -> void:
	$MapTextureRect.texture = load(GameManager.ml.allMapsTexture[i])
	$HeaderLabel.text = GameManager.ml.allMapsName[i]
	$DescriptionLabel.text = GameManager.ml.allMapsDescription[i]
