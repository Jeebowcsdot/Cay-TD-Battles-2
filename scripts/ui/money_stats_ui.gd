class_name EcoSystem extends Control

## In-Game stats
var eco: int = 250
var money: int = 500
var ecoTime: float = 6.0

func _ready() -> void:
	money = 500
	eco = 250
	$EcoCountLabel.text = str(eco)
	$MoneyCountLabel.text = str(money)

	var t: Timer = Timer.new()
	t.wait_time = ecoTime
	t.timeout.connect(on_timer_timeout)
	add_child(t)
	t.start()

func on_timer_timeout() -> void:
	money += eco
	$MoneyCountLabel.text = str(money)
