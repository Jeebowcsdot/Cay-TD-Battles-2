## The class for the yarn sender button used to raise your economy and send yarns to your opponent.
class_name YarnSender extends Control

const bgColor: Color = Color(1.0, 0.22, 0.094, 0.4)
const mgColor: Color = Color(0.502, 0.039, 0.0, 0.275)

## Data for init
var isGrouped: bool
@export var initiate: bool = true
var opponentPath: MapPath
#var dict: Dictionary

## Functionality
var id: GameManager.yarns
var amount: int
var spacing: float
var unlockRound: int
var eco: float
var key: String

## Nodes
var bgRect: ColorRect
var mgRect: ColorRect
var groupedRects: Array[TextureRect]
var spacedRect: TextureRect

func setup(d: Dictionary) -> void:
	if !initiate:
		return
	
	var b: Button = Button.new()
	b.size = Vector2(300, 360)
	b.pressed.connect(on_yarn_button_pressed)
	b.pressed.connect(on_yarn_button_released)
	self.add_child(b)
	
	var bgr: ColorRect = ColorRect.new()
	bgr.color = bgColor
	bgr.size = Vector2(300, 360)
	bgr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bgRect = bgr
	self.add_child(bgr)
	
	var mgr: ColorRect = ColorRect.new()
	mgr.color = mgColor
	mgr.size = Vector2(270, 330)
	mgr.position = Vector2(15, 15)
	mgr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mgRect = mgr
	self.add_child(mgr)
	
	if d["grouped"]:
		var rgr: TextureRect = TextureRect.new()
		rgr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		rgr.position = Vector2(80, 30)
		rgr.size = Vector2(60, 60)
		rgr.texture = load(d["texture"])
		rgr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		self.add_child(rgr)
		
		var lgr: TextureRect = TextureRect.new()
		lgr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		lgr.position = Vector2(30, 30)
		lgr.size = Vector2(60, 60)
		lgr.texture = load(d["texture"])
		lgr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		self.add_child(lgr)
		
		groupedRects = [rgr, lgr]
	
	else:
		var sr: TextureRect = TextureRect.new()
		sr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		sr.position = Vector2(60, 30)
		sr.size = Vector2(60, 60)
		sr.texture = load(d["texture"])
		sr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		spacedRect = sr
		self.add_child(sr)
	
	var nl: Label = Label.new() # name label
	var gl: Label = Label.new() # grouped label
	var cl: Label = Label.new() # cost label
	var el: Label = Label.new() # economy label
	
	var arr: Array[Label] = [
		nl, gl, cl, el]
	
	for i in range(arr.size()):
		var l: Label = arr[i]
		l.add_theme_font_override("font", load("res://fonts/LuckiestGuy.ttf"))
		l.add_theme_font_size_override("font_size", 32)
		l.add_theme_constant_override("outline_size", 10)
		l.size = Vector2(285, 33)
		l.position = Vector2(15, 215 + 33 * i)
		add_child(l)
	
	nl.text = d["name"]
	
	if d["grouped"]:
		gl.text = "(grouped)"
	else:
		gl.text = "(spaced)"
	
	cl.text = str(d["cost"])
	cl.add_theme_color_override("font_color", Color(1.0, 0.867, 0.0, 1.0))
	cl.add_theme_color_override("font_outline_color", Color(0.8, 0.424, 0.0, 1.0))
	
	el.text = str(d["eco"])
	el.add_theme_color_override("font_color", Color(0.086, 0.867, 0.0, 1.0))
	el.add_theme_color_override("font_outline_color", Color(0.0, 0.294, 0.0, 1.0))
	
	isGrouped = d["grouped"]
	id = d["id"]
	amount = d["amount"]
	spacing = d["spacing"]
	unlockRound = d["unlockRound"]
	eco = d["eco"]

func set_path(p: MapPath) -> void:
	opponentPath = p

func on_yarn_button_pressed() -> void:
	bgRect.color = bgColor + Color(50, 50, 50, 0)
	mgRect.color = mgColor + Color(50, 50, 50, 0)
	queue_yarn()

func on_yarn_button_released() -> void:
	bgRect.color = bgColor
	mgRect.color = mgColor

func queue_yarn() -> void:
	var yarn: Yarn = GameManager.yarnDict[id].duplicate()
	opponentPath.add_child(yarn)
