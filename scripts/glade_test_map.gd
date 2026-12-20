extends Maps

func _ready() -> void:
	exitArea = $ExitArea
	super()

func _on_hover_area_mouse_entered() -> void:
	if !isPlayerSide:
		$ForbiddenControl.visible = true
		return

func _on_hover_area_mouse_exited() -> void:
	if !isPlayerSide:
		$ForbiddenControl.visible = false
