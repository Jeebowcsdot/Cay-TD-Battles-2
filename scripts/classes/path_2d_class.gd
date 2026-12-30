class_name MapPath extends Path2D

@onready var parent: Maps = self.get_parent()
var isLeftSide : bool = false

func assign_side() -> void:
	if parent.isLeftSide:
		isLeftSide = true
	else:
		isLeftSide = false
