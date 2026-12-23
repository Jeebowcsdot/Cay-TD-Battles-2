class_name Maps extends Node2D

# Information
var exitAreaPos: Vector2 # SET
var exitAreaSize: Vector2 # SET
var textureFactor: Vector2 = Vector2.ONE # SET
var mapFactor: Vector2 = Vector2.ONE # SET
var mapEnum: GameManager.maps # SET
var isPlayerSide: bool = false

# Stats
var hp: int = 150

# Nodes
var mapTexture: Texture2D # SET
var mapSprites: Array[Sprite2D] # SET
var NodesToMirror: Array[Node2D] # SET
var ForbiddenControl: Control

func _ready() -> void:
	## Spawn Exit Area
	var a_e: Area2D = Area2D.new()
	a_e.position = exitAreaPos
	a_e.area_entered.connect(on_exit_bloon_entered)
	add_child(a_e)
	
	var cs_e: CollisionShape2D = CollisionShape2D.new()
	cs_e.shape = RectangleShape2D.new()
	cs_e.shape.size = exitAreaSize
	a_e.add_child(cs_e)
	
	## Spawn Forbidden Indicator
	var c: Control = Control.new()
	ForbiddenControl = c
	c.scale = Vector2(2.0, 2.0) - mapFactor
	add_child(c)
	
	var cr: ColorRect = ColorRect.new()
	cr.size = mapTexture.get_size() * textureFactor
	cr.color = Color(1.0, 0.098, 0.059, 0.451)
	c.add_child(cr)
	c.hide()
	
	var l: Label = Label.new()
	l.add_theme_font_override("font", load("res://fonts/LuckiestGuy.ttf"))
	l.add_theme_font_size_override("font_size", 150)
	l.add_theme_constant_override("outline_size", 40)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.size = Vector2(cr.size.x, 1000.0)
	l.position = Vector2(0, cr.size.y / 2 - l.size.y / 2)
	l.text = "Wrong \n Side"
	c.add_child(l)
	
	var a_f: Area2D = Area2D.new()
	a_f.mouse_entered.connect(on_mouse_hovered)
	a_f.mouse_exited.connect(on_mouse_hovered)
	add_child(a_f)
	
	var cs_f: CollisionShape2D = CollisionShape2D.new()
	cs_f.shape = RectangleShape2D.new()
	cs_f.shape.size = cr.size
	cs_f.position = cr.size / 2
	cs_f.scale = Vector2(2.0, 2.0) - mapFactor
	a_f.add_child(cs_f)

func flip_map() -> void:
	for s in mapSprites:
		s.flip_h = true
	for n in NodesToMirror:
		n.scale = Vector2(- abs(n.scale.x), n.scale.y)
		n.position.x += mapTexture.get_size().x
	

func on_exit_bloon_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Bloons") and isPlayerSide:
		var b : Bloon = area.get_parent()
		print("entered")
		hp -= b.damage
		b.call_deferred("queue_free")

func on_mouse_hovered() -> void:
	if !isPlayerSide:
		ForbiddenControl.visible = !ForbiddenControl.visible
