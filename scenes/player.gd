extends CharacterBody2D


const SPEED: int = 150
var direction: Vector2 = Vector2.ZERO

func move_player () -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * SPEED

func get_player_walking_animation () -> String:
	if direction.x > 0: return 'right'
	if direction.x < 0: return 'left'
	if direction.y > 0: return 'down'
	return 'up'

func animate_player () -> void:
	if direction:
		$AnimatedSprite2D.animation = get_player_walking_animation()
	else:
		$AnimatedSprite2D.frame = 0

func _physics_process(delta: float) -> void:
	animate_player()
	move_player()
	move_and_slide()
