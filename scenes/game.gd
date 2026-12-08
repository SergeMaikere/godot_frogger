extends Node2D

var car_scene: PackedScene = preload("res://scenes/car.tscn")
const CAR_TEXTURES: Array[Texture2D] = [
	preload("res://graphics/cars/green.png"),
	preload("res://graphics/cars/red.png"),
	preload("res://graphics/cars/yellow.png")
]

var elapsed: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func go_to_title () -> void:
	get_tree().change_scene_to_file("res://scenes/title.tscn")

func game_over ( _body: Node2D ) -> void:
	call_deferred('go_to_title')

func _on_car_timer_timeout() -> void:
	var new_car = car_scene.instantiate()
	new_car.car_texture = CAR_TEXTURES.pick_random()
	new_car.position = $CarSpawnPositions.get_children().pick_random().position
	new_car.connect('body_entered', game_over)
	$Objects.add_child(new_car)

func _on_game_timer_timeout() -> void:
	elapsed += 1
	$CanvasLayer/Label.text = 'Score: ' + str(elapsed)
	
func update_highest_score ():
	if Global.score < elapsed:
		Global.score = elapsed

func _on_finish_line_body_entered(body: Node2D) -> void:
	print('Player Reached Finish line')
	update_highest_score()
	call_deferred('go_to_title')
