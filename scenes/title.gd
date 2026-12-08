extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func set_highest_score ():
	$Label2.text = 'High Score: ' + str(Global.score)
	
func try_again ():
	if Input.is_action_just_pressed('confirm'):
		get_tree().change_scene_to_file("res://scenes/game.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	set_highest_score()
	try_again()
	
