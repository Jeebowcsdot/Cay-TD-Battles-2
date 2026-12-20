extends Maps

func _ready() -> void:
	exitAreaPos = Vector2(0, 1607)
	exitAreaSize = Vector2(4, 151)
	mapTexture = $Glade.texture
	textureFactor = 4.5
	mapEnum = GameManager.maps.Glade
	super()

#func _on_hover_area_mouse_entered() -> void:
#	if !isPlayerSide:
#		$ForbiddenControl.visible = true
#		return
#
#func _on_hover_area_mouse_exited() -> void:
#	if !isPlayerSide:
#		$ForbiddenControl.visible = false
