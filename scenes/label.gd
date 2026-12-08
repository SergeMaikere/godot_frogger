extends Label

var elapsed: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$label.text = elapsed
	

func _on_game_timer_timeout() -> void:
	elapsed += 1
	print(elapsed)
