@tool class_name RoundDisplay extends Control

@export var radius: float = 500
@export var circleColor: Color = Color.ANTIQUE_WHITE
@export var lineColor: Color = Color.BLACK
@export var lineWidth: float = 7.5
@export var pos: Vector2 = Vector2(1920, 1080)
@export var waitTime: float = 1.2

func _draw() -> void:
	draw_circle(pos, radius, circleColor, true)
	draw_arc(pos, radius, 0, 2 * PI, 120, lineColor, lineWidth, true)

func _physics_process(_delta: float) -> void:
	queue_redraw()

func show_new_round() -> void:
	$Label.text = "ROUND\n" + str(GameManager.roundNr)
	var t: Timer = Timer.new()
	t.wait_time = waitTime
	t.timeout.connect(on_show_new_round_timeout.bind(t))
	add_child(t)
	t.start()
	get_parent().show()

func on_show_new_round_timeout(t: Timer) -> void:
	get_parent().hide()
	t.queue_free()
