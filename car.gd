extends Area2D

@export var car_texture: Texture2D
@onready var sprite: Sprite2D = $Sprite2D

var direction: Vector2 = Vector2.LEFT
const SPEED: int = 150 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = car_texture
	if position.x < 0:
		direction.x = 1
		$Sprite2D.flip_h = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * SPEED * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
